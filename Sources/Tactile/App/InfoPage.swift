import SwiftUI

/// The last tab of the settings: what to know, what happens with your data, and the licence.
struct InfoPage: View {
    @State private var whole = false
    static let know: [(String, String, String)] = [
        ("shield.lefthalf.filled", "No warranty", "Tactile is free and comes as it is. You use it at your own risk."),
        ("fan.fill", "Your hardware", "Fans, charging, brightness and working with the lid shut change how your Mac runs. Keep an eye on the heat."),
        ("lock.fill", "Not a lock", "The alarm and the app locks do not replace your password, FileVault or a backup."),
        ("heart.fill", "Not medical", "Heartbeat, posture and eye distance are for fun."),
        ("scalemass.fill", "Not a real scale", "Weights are a guess. Nothing wet, sharp or heavy on the trackpad."),
    ]
    static let data: [(String, String, String)] = [
        ("laptopcomputer", "Stays on this Mac", "No account, no tracking, no ads. Camera and microphone are only used by features you switch on."),
        ("network", "Goes online for two things", "New versions, from GitHub. Weather like outside, from Open‑Meteo, only when you switch it on."),
    ]
    static let licence = """
    MIT License

    Copyright (c) 2026 RaksaOC

    Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

    The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

    THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.
    """

    var body: some View {
        PageForm(heroHeight: 150) {
            HStack(alignment: .bottom) {
                VStack(alignment: .leading, spacing: 4) { Text("TACTILE").font(.giant(52)).tracking(-2); Text("Version \(ConfigStore.pretend ? "1.7.0" : Updates.current.description) · © 2026 RaksaOC").font(.system(size: 13, weight: .semibold)).opacity(0.65) }
                Spacer(); HeroButton(title: "Source code", symbol: "chevron.left.forwardslash.chevron.right", main: true) { NSWorkspace.shared.open(URL(string: "https://github.com/RaksaOC/Tactile")!) }
            }
            .foregroundStyle(.white).padding(8)
        } content: {
            Section("Good to know") { ForEach(Self.know, id: \.1) { row($0) } }
            Section("Your data") { ForEach(Self.data, id: \.1) { row($0) } }
            Section("Names") { Text("Mac, MacBook, AirPods and macOS are trademarks of Apple Inc. Tactile is not made or approved by Apple. Other names belong to their owners.").fixedSize(horizontal: false, vertical: true) }
            Section("Licence") {
                Button { withAnimation(.spring(duration: 0.3)) { whole.toggle() } } label: { HStack { Text("MIT License"); Spacer(); Image(systemName: "chevron.right").font(.system(size: 11, weight: .bold)).rotationEffect(.degrees(whole ? 90 : 0)).opacity(0.6) }.contentShape(Rectangle()) }.buttonStyle(.plain)
                if whole { Text(Self.licence).font(.system(size: 11.5)).textSelection(.enabled).fixedSize(horizontal: false, vertical: true) }
            }
        }
    }
    private func row(_ r: (String, String, String)) -> some View {
        HStack(alignment: .top, spacing: 14) {
            Image(systemName: r.0).font(.system(size: 15, weight: .bold)).foregroundStyle(Dawn.tangerine).frame(width: 24, height: 19)
            VStack(alignment: .leading, spacing: 2) { Text(r.1).fontWeight(.semibold); Text(r.2).opacity(0.7).fixedSize(horizontal: false, vertical: true) }
        }.padding(.vertical, 3).accessibilityElement(children: .combine)
    }
}
