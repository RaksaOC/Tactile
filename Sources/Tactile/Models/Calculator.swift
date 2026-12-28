import Foundation

/// Sums, percentages, units and world time, typed the way people say them.
enum Calculator {
    struct Answer: Equatable {
        let text: String     // for reading: 1,234.5 km
        let plain: String    // for pasting: 1234.5
        let detail: String
    }

    static func answer(_ raw: String, now: Date = Date()) -> Answer? {
        let q = raw.trimmingCharacters(in: .whitespaces).lowercased()
        guard !q.isEmpty, q.count < 200 else { return nil }
        return convert(q) ?? time(q, now) ?? sum(q)
    }

    // MARK: Sums

    private static let functions: [String: (Double) -> Double] = [
        "sqrt": { $0.squareRoot() }, "abs": { abs($0) }, "round": { $0.rounded() }, "floor": { $0.rounded(.down) }, "ceil": { $0.rounded(.up) },
        "sin": { sin($0) }, "cos": { cos($0) }, "tan": { tan($0) }, "ln": { log($0) }, "log": { log10($0) },
    ]

    private static func sum(_ q: String) -> Answer? {
        guard q.contains(where: \.isNumber) || q.contains("pi"), q.range(of: #"^\d{4}-\d{1,2}-\d{1,2}$"#, options: .regularExpression) == nil else { return nil }
        var text = q.hasSuffix("=") ? String(q.dropLast()) : q
        for (a, b) in [("×", "*"), ("÷", "/"), ("−", "-"), ("**", "^"), ("π", "pi"), ("% of ", "%*"), ("√", "sqrt")] { text = text.replacingOccurrences(of: a, with: b) }
        text = text.replacingOccurrences(of: #"(?<=[\d)%])\s*x\s*(?=[\d(])"#, with: "*", options: .regularExpression)
        var p = Parser(text)
        guard let v = p.run(), p.operations > 0, v.isFinite else { return nil }
        return Answer(text: format(v), plain: format(v, grouped: false), detail: raw(text))
    }
    private static func raw(_ s: String) -> String { s.replacingOccurrences(of: "*", with: " × ").replacingOccurrences(of: "/", with: " ÷ ").replacingOccurrences(of: "  ", with: " ") }

    private struct Parser {
        private let s: [Character]
        private var i = 0
        private var depth = 0
        private(set) var operations = 0
        init(_ t: String) { s = t.filter { $0 != " " }.map { $0 } }

        mutating func run() -> Double? { guard let v = add(), i == s.count else { return nil }; return v }
        private var c: Character? { i < s.count ? s[i] : nil }
        private mutating func eat(_ x: Character) -> Bool { if c == x { i += 1; return true }; return false }

        private mutating func add() -> Double? {
            depth += 1; defer { depth -= 1 }
            guard depth < 40, var v = mul()?.0 else { return nil }
            while let o = c, o == "+" || o == "-" {
                i += 1; operations += 1
                guard let (r, percent) = mul() else { return nil }
                let x = percent ? v * r : r    // 200 + 10% is 220
                v = o == "+" ? v + x : v - x
            }
            return v
        }
        private mutating func mul() -> (Double, Bool)? {
            guard var (v, percent) = unary() else { return nil }
            while let o = c, o == "*" || o == "/" {
                i += 1; operations += 1
                guard let (r, _) = unary() else { return nil }
                v = o == "*" ? v * r : v / r
                percent = false
            }
            return (v, percent)
        }
        private mutating func unary() -> (Double, Bool)? {
            depth += 1; defer { depth -= 1 }
            guard depth < 40 else { return nil }
            if eat("-") { return unary().map { (-$0.0, $0.1) } }
            if eat("+") { return unary() }
            guard var v = atom() else { return nil }
            if eat("^") { operations += 1; guard let (e, _) = unary() else { return nil }; v = pow(v, e) }
            if eat("%") { operations += 1; return (v / 100, true) }
            return (v, false)
        }
        private mutating func atom() -> Double? {
            if eat("(") { guard let v = add() else { return nil }; if c != nil, !eat(")") { return nil }; return v } // a missing last bracket is fine
            if let x = c, x.isNumber || x == "." {
                var t = ""
                while let x = c, x.isNumber || x == "." || x == "," { if x != "," { t.append(x) }; i += 1 }
                return Double(t)
            }
            var name = ""
            while let x = c, x.isLetter { name.append(x); i += 1 }
            if name == "pi" { return .pi }
            if name == "e" { return M_E }
            guard let f = Calculator.functions[name] else { return nil }
            operations += 1
            guard eat("(") else { return atom().map(f) }
            guard let v = add() else { return nil }
            if c != nil, !eat(")") { return nil }
            return f(v)
        }
    }

    // MARK: Units

    private static let units: [(names: [String], unit: Dimension, other: Dimension?)] = [
        (["km", "kilometer", "kilometers", "kilometre", "kilometres"], UnitLength.kilometers, UnitLength.miles), (["m", "meter", "meters", "metre", "metres"], UnitLength.meters, UnitLength.feet),
        (["cm", "centimeters", "centimetres"], UnitLength.centimeters, UnitLength.inches), (["mm", "millimeters", "millimetres"], UnitLength.millimeters, UnitLength.inches),
        (["mi", "mile", "miles"], UnitLength.miles, UnitLength.kilometers), (["ft", "foot", "feet"], UnitLength.feet, UnitLength.meters), (["in", "inch", "inches", "\""], UnitLength.inches, UnitLength.centimeters),
        (["yd", "yard", "yards"], UnitLength.yards, UnitLength.meters), (["nmi", "nautical miles"], UnitLength.nauticalMiles, UnitLength.kilometers), (["au"], UnitLength.astronomicalUnits, UnitLength.kilometers), (["ly", "light years", "lightyears"], UnitLength.lightyears, UnitLength.kilometers),
        (["kg", "kilo", "kilos", "kilogram", "kilograms"], UnitMass.kilograms, UnitMass.pounds), (["g", "gram", "grams"], UnitMass.grams, UnitMass.ounces), (["mg"], UnitMass.milligrams, UnitMass.grams),
        (["lb", "lbs", "pound", "pounds"], UnitMass.pounds, UnitMass.kilograms), (["oz", "ounce", "ounces"], UnitMass.ounces, UnitMass.grams), (["t", "ton", "tons", "tonnes"], UnitMass.metricTons, UnitMass.kilograms),
        (["c", "°c", "celsius"], UnitTemperature.celsius, UnitTemperature.fahrenheit), (["f", "°f", "fahrenheit"], UnitTemperature.fahrenheit, UnitTemperature.celsius), (["k", "kelvin"], UnitTemperature.kelvin, UnitTemperature.celsius),
        (["l", "liter", "liters", "litre", "litres"], UnitVolume.liters, UnitVolume.gallons), (["ml"], UnitVolume.milliliters, UnitVolume.fluidOunces), (["gal", "gallon", "gallons"], UnitVolume.gallons, UnitVolume.liters), (["cup", "cups"], UnitVolume.cups, UnitVolume.milliliters), (["fl oz"], UnitVolume.fluidOunces, UnitVolume.milliliters),
        (["km/h", "kmh", "kph"], UnitSpeed.kilometersPerHour, UnitSpeed.milesPerHour), (["mph"], UnitSpeed.milesPerHour, UnitSpeed.kilometersPerHour), (["m/s"], UnitSpeed.metersPerSecond, UnitSpeed.kilometersPerHour), (["knot", "knots", "kn"], UnitSpeed.knots, UnitSpeed.kilometersPerHour),
        (["m2", "m²", "sqm"], UnitArea.squareMeters, UnitArea.squareFeet), (["ft2", "ft²", "sqft"], UnitArea.squareFeet, UnitArea.squareMeters), (["km2", "km²"], UnitArea.squareKilometers, UnitArea.squareMiles), (["ha", "hectare", "hectares"], UnitArea.hectares, UnitArea.acres), (["acre", "acres"], UnitArea.acres, UnitArea.hectares),
        (["b", "byte", "bytes"], UnitInformationStorage.bytes, nil), (["kb"], UnitInformationStorage.kilobytes, UnitInformationStorage.megabytes), (["mb"], UnitInformationStorage.megabytes, UnitInformationStorage.gigabytes), (["gb"], UnitInformationStorage.gigabytes, UnitInformationStorage.megabytes), (["tb"], UnitInformationStorage.terabytes, UnitInformationStorage.gigabytes),
        (["mib"], UnitInformationStorage.mebibytes, UnitInformationStorage.megabytes), (["gib"], UnitInformationStorage.gibibytes, UnitInformationStorage.gigabytes), (["tib"], UnitInformationStorage.tebibytes, UnitInformationStorage.terabytes), (["mbit", "mbps"], UnitInformationStorage.megabits, UnitInformationStorage.megabytes), (["gbit", "gbps"], UnitInformationStorage.gigabits, UnitInformationStorage.megabytes),
        (["s", "sec", "secs", "second", "seconds"], UnitDuration.seconds, nil), (["min", "mins", "minute", "minutes"], UnitDuration.minutes, nil), (["h", "hr", "hrs", "hour", "hours"], UnitDuration.hours, nil), (["day", "days"], UnitDuration(symbol: "days", converter: UnitConverterLinear(coefficient: 86400)), nil), (["week", "weeks"], UnitDuration(symbol: "weeks", converter: UnitConverterLinear(coefficient: 604800)), nil),
        (["j", "joule", "joules"], UnitEnergy.joules, UnitEnergy.calories), (["kj"], UnitEnergy.kilojoules, UnitEnergy.kilocalories), (["kcal"], UnitEnergy.kilocalories, UnitEnergy.kilojoules), (["kwh"], UnitEnergy.kilowattHours, UnitEnergy.kilojoules),
        (["w", "watt", "watts"], UnitPower.watts, nil), (["kw"], UnitPower.kilowatts, UnitPower.horsepower), (["hp", "horsepower"], UnitPower.horsepower, UnitPower.kilowatts),
        (["bar", "bars"], UnitPressure.bars, UnitPressure.poundsForcePerSquareInch), (["psi"], UnitPressure.poundsForcePerSquareInch, UnitPressure.bars), (["kpa"], UnitPressure.kilopascals, UnitPressure.poundsForcePerSquareInch), (["hpa", "mbar"], UnitPressure.hectopascals, UnitPressure.kilopascals),
        (["deg", "degree", "degrees", "°"], UnitAngle.degrees, UnitAngle.radians), (["rad", "radian", "radians"], UnitAngle.radians, UnitAngle.degrees),
    ]
    private static func unit(_ n: String) -> (unit: Dimension, other: Dimension?)? { units.first { $0.names.contains(n.trimmingCharacters(in: .whitespaces)) }.map { ($0.unit, $0.other) } }

    private static func convert(_ q: String) -> Answer? {
        guard let m = q.wholeMatch(of: #/(-?[\d.,]+)\s*([a-z°"²/2]+(?: (?:oz|miles|years))?)(?:\s+(?:to|in|into|as)\s+(.+))?/#),
              let v = Double(m.1.replacingOccurrences(of: ",", with: "")), let from = unit(String(m.2)) else { return nil }
        let to: Dimension
        if let t = m.3 {
            guard let u = unit(String(t)) else { return nil }
            to = u.unit
        } else {
            guard let o = from.other else { return nil }
            to = o
        }
        guard type(of: to) == type(of: from.unit) else { return nil }
        let r = Measurement(value: v, unit: from.unit).converted(to: to).value
        guard r.isFinite else { return nil }
        return Answer(text: "\(format(r, digits: 4)) \(to.symbol)", plain: format(r, grouped: false, digits: 4), detail: "\(format(v)) \(from.unit.symbol)")
    }

    // MARK: World time

    private static func time(_ q: String, _ now: Date) -> Answer? {
        guard let m = q.wholeMatch(of: #/(?:what )?time (?:is it )?(?:in )?(.{3,})/#) else { return nil }
        let city = m.1.trimmingCharacters(in: CharacterSet(charactersIn: " ?")).replacingOccurrences(of: " ", with: "_")
        guard let id = TimeZone.knownTimeZoneIdentifiers.first(where: { $0.lowercased().split(separator: "/").last.map(String.init) == city })
                ?? TimeZone.knownTimeZoneIdentifiers.first(where: { $0.lowercased().split(separator: "/").last?.hasPrefix(city) ?? false }), let z = TimeZone(identifier: id) else { return nil }
        let f = DateFormatter(); f.timeZone = z; f.dateStyle = .none; f.timeStyle = .short
        let d = DateFormatter(); d.timeZone = z; d.dateFormat = "EEEE d MMMM"
        return Answer(text: f.string(from: now), plain: f.string(from: now), detail: "\(id.split(separator: "/").last!.replacingOccurrences(of: "_", with: " ")) · \(d.string(from: now))")
    }

    static func format(_ v: Double, grouped: Bool = true, digits: Int = 8) -> String {
        if v != 0, abs(v) >= 1e15 || abs(v) < 1e-6 { return String(format: "%.6g", v) }
        let f = NumberFormatter()
        f.locale = Locale(identifier: "en_US"); f.numberStyle = .decimal; f.usesGroupingSeparator = grouped; f.maximumFractionDigits = digits
        return f.string(from: NSNumber(value: v == 0 ? 0 : v)) ?? "\(v)"
    }

    /// "10", "10 min", "1h 30m", "90s" in minutes.
    static func minutes(_ s: String) -> Double? {
        let t = s.lowercased().trimmingCharacters(in: .whitespaces)
        if let v = Double(t) { return v > 0 && v <= 1440 ? v : nil }
        var rest = t[...], total = 0.0
        while let m = rest.prefixMatch(of: #/\s*(\d+(?:\.\d+)?)\s*(hours|hour|hrs|hr|h|minutes|minute|mins|min|m|seconds|second|secs|sec|s)/#) {
            total += (Double(m.1) ?? 0) * (m.2.hasPrefix("h") ? 60 : m.2.hasPrefix("m") ? 1 : 1.0 / 60)
            rest = rest[m.range.upperBound...]
        }
        return rest.allSatisfy { $0 == " " } && total > 0 && total <= 1440 ? total : nil
    }
}
