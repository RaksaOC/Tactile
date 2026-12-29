import AppKit
import Metal
import SceneKit

/// `--mac-shots DIR [part…]`: the 3D MacBook at every part, and on its way there, drawn without a window.
enum MacShots {
    /// `--desk` the sample, `--my-desk` the real one, `--with airpods,ipad-26.48,…` those things only, `--shut` with the lid closed.
    private static func desk() -> MacDesk {
        let a = CommandLine.arguments; if a.contains("--my-desk") {
            let done = DispatchSemaphore(value: 0); MacNearby.shared.scan { }; DispatchQueue.global().async { usleep(2_500_000); done.signal() }; done.wait(); let d = MacDesk.now(plain: true)
            print("shut", d.shut, "keys", d.keyboard, d.numpad, "mouse", d.mouse, "pad", d.trackpad, "drive", d.drive); for s in d.displays { print("screen", s.inches, s.tall, s.main, s.pad.map { "\($0)" } ?? "monitor") }; for g in d.gadgets { print("gadget", g.shape, g.title, g.cm, g.tint as Any, g.watts) }
            return d
        }
        var d = a.contains("--desk") ? MacDesk.sample : MacDesk(); d.shut = a.contains("--shut")
        if let i = a.firstIndex(of: "--with"), i + 1 < a.count { for n in a[i + 1].split(separator: ",").map(String.init) {
            if n.hasPrefix("ipad"), let cm = Double(n.dropFirst(5)) { let tall = n.hasPrefix("ipad|"), h = MacPad.find(cm: cm, home: nil), low = cm * (h.home ? 0.75 : 0.72); d.displays.append(.init(id: 900 + UInt32(d.displays.count), name: h.title, frame: CGRect(x: 3000, y: 0, width: 1180, height: 820), cm: tall ? CGSize(width: low, height: cm) : CGSize(width: cm, height: low), main: false, pad: h)) }
            else if n.hasPrefix("iPhone") { d.gadgets.append(.iphone(n)) } else if n.hasPrefix("w"), let w = Int(n.dropFirst()) { d.gadgets.append(.charger(watts: w, name: w == 45 ? "" : "Apple", maker: "")) } else if n == "numpad" { d.numpad = true } else if let s = MacGadget.Shape(rawValue: n) { d.gadgets.append(MacGadget(shape: s, title: n)) } } }
        return d
    }
    /// `--style FILE`: a desk from a file, its looks by the name of the thing (keyboard, mouse, screen).
    private static func styled(_ d: MacDesk) -> MacDesk {
        let a = CommandLine.arguments; guard let i = a.firstIndex(of: "--style"), i + 1 < a.count, let j = try? Data(contentsOf: URL(fileURLWithPath: a[i + 1])), let c = try? JSONDecoder().decode(DeskConfig.self, from: j) else { return d }
        var d = d; d.style = c; d.ids = ["keyboard": "keyboard", "mouse": "mouse", "trackpad": "trackpad"]; for s in d.displays { d.ids["screen:\(s.id)"] = "screen" }; for g in d.gadgets { d.ids[g.id] = g.shape.rawValue }; return d
    }
    static func run(_ dir: URL, _ names: [String]) {
        try? FileManager.default.createDirectory(at: dir, withIntermediateDirectories: true)
        let t0 = CACurrentMediaTime()
        guard let s = MacStage(calm: false, desk: styled(Self.desk())) else { print("no model"); exit(1) }
        MacScreen.dress(s); print(String(format: "ready in %.0f ms", (CACurrentMediaTime() - t0) * 1000))
        let r = SCNRenderer(device: MTLCreateSystemDefaultDevice(), options: nil); r.scene = s.scene; r.pointOfView = s.eye
        let size = CGSize(width: 1080, height: 800); s.resized(size); s.start()
        func run(_ t: Double) { for _ in 0..<Int(t * 60) { s.advance(1 / 60) } }
        func shot(_ n: String) {
            let i = r.snapshot(atTime: 0, with: size, antialiasingMode: .multisampling4X)
            let c = CGContext(data: nil, width: 1080, height: 800, bitsPerComponent: 8, bytesPerRow: 0, space: CGColorSpace(name: CGColorSpace.sRGB)!, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
            c.setFillColor(CGColor(srgbRed: 1, green: 0.86, blue: 0.66, alpha: 1)); c.fill(CGRect(origin: .zero, size: size))
            if let g = i.cgImage(forProposedRect: nil, context: nil, hints: nil) { c.draw(g, in: CGRect(origin: .zero, size: size)) }
            try? NSBitmapImageRep(cgImage: c.makeImage()!).representation(using: .png, properties: [:])?.write(to: dir.appendingPathComponent(n + ".png"))
        }
        let spots = names.compactMap(MacSpot.init(rawValue:))
        if CommandLine.arguments.contains("--count") { // what a frame consists of, and what it costs
            run(4); if names.contains("desk") { s.show(.desk); run(2) }; var all: [String: Int] = [:]
            func walk(_ n: SCNNode, _ k: String) { if n.isHidden || n.opacity < 0.01 { return }; let k = n.parent === s.mac.root || n.parent === s.mac.gear || n.parent === s.mac.screens || n.parent === s.mac.lid || n.parent === s.mac.deck || n.parent === s.mac.base ? k + "/" + String((n.name ?? "-").prefix(16)) : k; if n.geometry != nil { all[k, default: 0] += n.geometry!.elementCount }; n.childNodes.forEach { walk($0, k) } }
            walk(s.scene.rootNode, ""); func tell(_ n: SCNNode, _ d: Int) { if n.isHidden || n.opacity < 0.01 || d > 3 { return }; var c = 0; n.enumerateHierarchy { k, _ in if !k.isHidden { c += k.geometry?.elementCount ?? 0 } }; if c > 3 { print(String(repeating: " ", count: d * 2), n === s.mac.base ? "base" : n === s.mac.deck ? "deck" : n === s.mac.lid ? "lid" : n === s.mac.gear ? "gear" : n === s.mac.screens ? "screens" : n === s.mac.ground ? "ground" : n === s.mac.inside ? "inside" : n.name ?? "-", c, n.geometry?.materials.count ?? 0) }; n.childNodes.forEach { tell($0, d + 1) } }; if names.contains("tree") { tell(s.scene.rootNode, 0) }; print("pieces", all.values.reduce(0, +)); for (k, v) in all.sorted(by: { $0.value > $1.value }).prefix(24) { print(" ", v, k) }
            let t = CACurrentMediaTime(); for i in 0..<60 { s.advance(1 / 60); _ = i }; let a = CACurrentMediaTime(); for i in 0..<60 { s.advance(1 / 60); let c = r.commandQueue!.makeCommandBuffer()!, q = MTLRenderPassDescriptor(), td = MTLTextureDescriptor.texture2DDescriptor(pixelFormat: .bgra8Unorm, width: 1080, height: 800, mipmapped: false); td.usage = .renderTarget; td.storageMode = .private; q.colorAttachments[0].texture = c.device.makeTexture(descriptor: td); q.colorAttachments[0].loadAction = .clear; r.render(atTime: Double(i) / 60, viewport: CGRect(origin: .zero, size: size), commandBuffer: c, passDescriptor: q); c.commit() }
            let b = CACurrentMediaTime(); print(String(format: "moving %.2f ms, drawing %.2f ms a frame", (a - t) / 60 * 1000, ((b - a) - (a - t)) / 60 * 1000)); exit(0) }
        if names.contains("one") { // `--as BODY,FINISH … one [part or place…]`: a few pictures of one Mac
            run(4); let tag = "\(s.mac.kind.body.rawValue)-\(s.mac.kind.finish.rawValue)"; shot(tag + "-all")
            for n in names where n != "one" { if let p = MacSpot(rawValue: n) { s.go(p); run(3); shot("\(tag)-\(n)") } else if let p = Place(rawValue: n) { s.go(MacSpot.allCases.first { $0.places.contains(p) }); s.show(p); if p == .displays { MacScreen.faces(s) }; if p != .displays || s.mac.dock == nil { MacScreen.show(MacDemo(place: p, c: Config(), t: 1, live: MacLive()), on: s) }; run(3); shot("\(tag)-\(n)") } }
            // `--focus a,b`: what the camera shows while that thing is being edited
            if let i = CommandLine.arguments.firstIndex(of: "--focus"), i + 1 < CommandLine.arguments.count { s.go(nil); s.show(.desk); run(3); shot("desk"); for n in CommandLine.arguments[i + 1].split(separator: ",").map(String.init) { s.focus(on: n); run(3); shot("focus-" + n.replacingOccurrences(of: ":", with: "-").prefix(18)) } }
            // `--near`: every thing on the desk from close by
            if CommandLine.arguments.contains("--near") { s.go(MacSpot.ports); s.show(.connections); run(3)
                for n in s.mac.gear.childNodes + s.mac.screens.childNodes where !n.isHidden { let b = n.boundingBox, m = SCNVector3((b.min.x + b.max.x) / 2, (b.min.y + b.max.y) / 2, (b.min.z + b.max.z) / 2), c = n.convertPosition(m, to: nil), far = max(Double(max(b.max.x - b.min.x, b.max.y - b.min.y, b.max.z - b.min.z)) * 2.3, 14)
                    s.eye.position = SCNVector3(Double(c.x) + far * 0.35, Double(c.y) + far * 0.42, Double(c.z) + far * 0.86); s.eye.look(at: c, up: SCNVector3(0, 1, 0), localFront: SCNVector3(0, 0, -1)); shot("near-" + (n.name ?? "screen").replacingOccurrences(of: ":", with: "-") + "-\(Int(b.max.x * 10))") } }
            exit(0)
        }
        if names.isEmpty || names.contains("start") { for i in 0..<6 { shot("start-\(i)"); run(0.4) } }
        run(4); shot("all")
        for p in spots.isEmpty ? MacSpot.around : spots { s.covered = 0.33; s.go(p); for i in 0..<3 { run(0.35); if names.contains("moves") { shot("\(p.rawValue)-\(i)") } }; run(2.6); shot(p.rawValue) }
        exit(0)
    }
}
