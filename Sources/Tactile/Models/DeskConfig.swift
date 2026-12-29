import Foundation

/// What a device looks like on the desk in 3D. macOS says what a thing is, not what it looks like, so everything here is the owner's. An empty colour means as it comes.
struct ThingLook: Codable, Equatable {
    enum Board: String, Codable, CaseIterable, Identifiable { case auto, magic, mechanical, low, flat, round; var id: String { rawValue }
        var label: String { switch self { case .auto: "Automatic"; case .magic: "Slim metal"; case .mechanical: "Mechanical"; case .low: "Low profile"; case .flat: "Flat membrane"; case .round: "Round caps" } } }
    enum Layout: String, Codable, CaseIterable, Identifiable { case auto, full, tkl, compact, small, tiny; var id: String { rawValue }
        var label: String { switch self { case .auto: "Automatic"; case .full: "Full size"; case .tkl: "No numbers"; case .compact: "75%"; case .small: "65%"; case .tiny: "60%" } } }
    enum Mouse: String, Codable, CaseIterable, Identifiable { case auto, magic, office, gaming, vertical, trackball; var id: String { rawValue }
        var label: String { switch self { case .auto: "Automatic"; case .magic: "Flat"; default: rawValue.capitalized } } }
    enum Stand: String, Codable, CaseIterable, Identifiable { case auto, foot, block, legs, arm; var id: String { rawValue }
        var label: String { switch self { case .auto: "Automatic"; case .block: "Metal block"; case .legs: "Two legs"; default: rawValue.capitalized } } }

    var board = Board.auto, layout = Layout.auto, mouse = Mouse.auto, stand = Stand.auto
    /// Another shape for headphones, speakers and the like: a MacGadget.Shape.
    var shape = ""
    /// The keys, or the thing itself; then the other keys, the ones that stand out, and the case or the front edge.
    var main = "", second = "", accent = "", body = ""
    /// How wide the frame of a monitor is, in cm, and how far it bends, 0 to 1.
    var frame = 0.0, curve = 0.0
    var letters = true, knob = true, glow = false, bar = false

    init() {}
    init(from d: Decoder) throws {
        let c = try d.container(keyedBy: CodingKeys.self)
        board = c.get(.board, .auto); layout = c.get(.layout, .auto); mouse = c.get(.mouse, .auto); stand = c.get(.stand, .auto); shape = c.get(.shape, "")
        main = c.get(.main, ""); second = c.get(.second, ""); accent = c.get(.accent, ""); body = c.get(.body, ""); frame = c.get(.frame, 0); curve = c.get(.curve, 0)
        letters = c.get(.letters, true); knob = c.get(.knob, true); glow = c.get(.glow, false); bar = c.get(.bar, false)
    }
}

extension KeyedDecodingContainer {
    /// What is there and can be read, else the standard value: things in lists have to survive a newer version.
    func get<T: Decodable>(_ k: Key, _ none: T) -> T { ((try? decodeIfPresent(T.self, forKey: k)) ?? nil) ?? none }
}

/// Where something was put on the desk: from the middle of the Mac, in cm, and how it is turned.
struct DeskSpot: Codable, Equatable { var x = 0.0, z = 0.0, turn = 0.0 }

enum DeskTop: String, Codable, CaseIterable, Identifiable { case none, oak, walnut, birch, white, black, glass, own; var id: String { rawValue }
    var label: String { self == .none ? "No desk" : self == .own ? "My colour" : rawValue.capitalized } }
enum DeskMat: String, Codable, CaseIterable, Identifiable { case none, felt, leather, cork, sunrise, waves, grid, peaks, own, picture; var id: String { rawValue }
    var label: String { switch self { case .none: "No mat"; case .own: "My colour"; case .picture: "My picture"; default: rawValue.capitalized } } }

/// Something nice for the desk that has no plug to know it by.
struct DeskExtra: Codable, Equatable, Identifiable {
    enum Kind: String, Codable, CaseIterable, Identifiable { case plant, cactus, lamp, lava, mug, books, frame, clock, candle, speaker, mic, tower, pens, duck, stand, cat; var id: String { rawValue }
        var label: String { switch self { case .lava: "Lava lamp"; case .frame: "Picture"; case .mic: "Microphone"; case .tower: "PC tower"; case .duck: "Rubber duck"; case .stand: "Headphone stand"; case .cat: "Sleeping cat"; default: rawValue.capitalized } }
        var symbol: String { switch self { case .plant: "leaf.fill"; case .cactus: "camera.macro"; case .lamp: "lamp.desk.fill"; case .lava: "flame.circle.fill"; case .mug: "mug.fill"; case .books: "books.vertical.fill"; case .frame: "photo.artframe"; case .clock: "clock.fill"
            case .candle: "flame.fill"; case .speaker: "hifispeaker.fill"; case .mic: "mic.fill"; case .tower: "xserve"; case .pens: "pencil.and.ruler.fill"; case .duck: "bird.fill"; case .stand: "headphones"; case .cat: "cat.fill" } }
        /// How much room it takes, from its middle, in cm.
        var room: Double { switch self { case .tower: 17; case .cat: 15; case .plant: 11; case .speaker, .stand: 9; case .lamp, .frame, .books: 10; default: 6 } } }
    var id = UUID(), kind = Kind.plant, x = 0.0, z = 0.0, turn = 0.0, size = 1.0, colour = "", picture = ""
    init(_ k: Kind, x: Double = 0, z: Double = 0, turn: Double = 0) { kind = k; self.x = x; self.z = z; self.turn = turn }
    init(from d: Decoder) throws {
        let c = try d.container(keyedBy: CodingKeys.self); kind = try c.decode(Kind.self, forKey: .kind)
        id = c.get(.id, UUID()); x = c.get(.x, 0); z = c.get(.z, 0); turn = c.get(.turn, 0); size = c.get(.size, 1); colour = c.get(.colour, ""); picture = c.get(.picture, "")
    }
    var node: String { "extra:" + id.uuidString }
}

struct MacSticker: Codable, Equatable, Identifiable {
    enum Kind: String, Codable { case art, emoji, words, picture }
    /// Its middle, in parts of the lid from the top left as one sees it from behind; its size in cm.
    var id = UUID(), kind = Kind.art, value = "", x = 0.5, y = 0.5, size = 5.0, turn = 0.0, colour = ""
    init(_ k: Kind, _ v: String, x: Double = 0.5, y: Double = 0.5, size: Double = 5, turn: Double = 0, colour: String = "") { kind = k; value = v; self.x = x; self.y = y; self.size = size; self.turn = turn; self.colour = colour }
    init(from d: Decoder) throws {
        let c = try d.container(keyedBy: CodingKeys.self); id = c.get(.id, UUID()); kind = c.get(.kind, .art); value = c.get(.value, "")
        x = c.get(.x, 0.5); y = c.get(.y, 0.5); size = c.get(.size, 5); turn = c.get(.turn, 0); colour = c.get(.colour, "")
    }
}

struct DeskConfig: Codable, Equatable {
    /// By the id of the device (DeskNote.id).
    var looks: [String: ThingLook] = [:]
    /// By the name of its place on the desk: keyboard, mouse, gadget:speaker.
    var places: [String: DeskSpot] = [:]
    /// Devices that stay on the desk while they are away, and ones that are not shown at all.
    var kept: [String] = [], hidden: [String] = []
    var top = DeskTop.none, topColour = "#2B62F5"
    var mat = DeskMat.none, matColour = "#FF5A1F", matPicture = "", matWide = true
    var extras: [DeskExtra] = [], stickers: [MacSticker] = []

    /// Somebody has made it their own, so the page and the wallpaper show the whole desk.
    var furnished: Bool { top != .none || mat != .none || !extras.isEmpty }
    func look(_ id: String?) -> ThingLook { id.flatMap { looks[$0] } ?? ThingLook() }

    init() {}
    init(from d: Decoder) throws {
        let c = try d.container(keyedBy: CodingKeys.self); let n = DeskConfig()
        looks = c.get(.looks, [:]); places = c.get(.places, [:]); kept = c.get(.kept, []); hidden = c.get(.hidden, [])
        top = c.get(.top, n.top); topColour = c.get(.topColour, n.topColour); mat = c.get(.mat, n.mat); matColour = c.get(.matColour, n.matColour); matPicture = c.get(.matPicture, ""); matWide = c.get(.matWide, true)
        extras = c.get(.extras, [Loose<DeskExtra>]()).compactMap(\.it); stickers = c.get(.stickers, [])
    }
    /// One thing in a list that may be unknown to this version.
    private struct Loose<T: Decodable>: Decodable { let it: T?; init(from d: Decoder) throws { it = try? T(from: d) } }
}
