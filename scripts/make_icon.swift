import AppKit

// Tactile app icon: a MacBook whose notch glows as a live island, with impact ripples for slaps.
let size: CGFloat = 1024
let img = NSImage(size: NSSize(width: size, height: size))
img.lockFocus()

let bg = NSBezierPath(roundedRect: NSRect(x: 100, y: 100, width: 824, height: 824), xRadius: 185, yRadius: 185)
NSGradient(colors: [NSColor(calibratedRed: 0.20, green: 0.16, blue: 0.36, alpha: 1),
                    NSColor(calibratedRed: 0.04, green: 0.05, blue: 0.10, alpha: 1)])!.draw(in: bg, angle: -90)

let accent = NSColor(calibratedRed: 0.36, green: 0.66, blue: 1.0, alpha: 1)

// Impact ripples
for (i, r) in [CGFloat(330), 390].enumerated() {
    let arc = NSBezierPath()
    arc.appendArc(withCenter: NSPoint(x: 512, y: 470), radius: r, startAngle: 160, endAngle: 200)
    let arc2 = NSBezierPath()
    arc2.appendArc(withCenter: NSPoint(x: 512, y: 470), radius: r, startAngle: -20, endAngle: 20)
    for a in [arc, arc2] {
        a.lineWidth = 22; a.lineCapStyle = .round
        NSColor(white: 1, alpha: i == 0 ? 0.5 : 0.25).setStroke(); a.stroke()
    }
}

// Screen
let screen = NSRect(x: 252, y: 360, width: 520, height: 340)
let screenPath = NSBezierPath(roundedRect: screen, xRadius: 30, yRadius: 30)
NSColor(white: 0.85, alpha: 1).setFill(); screenPath.fill()
let inner = screen.insetBy(dx: 18, dy: 18)
NSGradient(colors: [NSColor(calibratedRed: 0.15, green: 0.22, blue: 0.45, alpha: 1),
                    NSColor(calibratedRed: 0.06, green: 0.08, blue: 0.18, alpha: 1)])!
    .draw(in: NSBezierPath(roundedRect: inner, xRadius: 16, yRadius: 16), angle: -90)

// Notch, expanded as a live island
let island = NSBezierPath(roundedRect: NSRect(x: 372, y: inner.maxY - 64, width: 280, height: 64), xRadius: 32, yRadius: 32)
NSColor.black.setFill(); island.fill()
NSColor(calibratedRed: 1, green: 0.55, blue: 0.3, alpha: 1).setFill()
NSBezierPath(roundedRect: NSRect(x: 396, y: inner.maxY - 50, width: 36, height: 36), xRadius: 9, yRadius: 9).fill()
for (i, h) in [CGFloat(18), 30, 22, 34].enumerated() {
    accent.setFill()
    NSBezierPath(roundedRect: NSRect(x: 570 + CGFloat(i) * 16, y: inner.maxY - 32 - h / 2, width: 9, height: h), xRadius: 4.5, yRadius: 4.5).fill()
}

// Slider on screen
NSColor(white: 1, alpha: 0.18).setFill()
NSBezierPath(roundedRect: NSRect(x: 320, y: 430, width: 384, height: 22), xRadius: 11, yRadius: 11).fill()
accent.setFill()
NSBezierPath(roundedRect: NSRect(x: 320, y: 430, width: 250, height: 22), xRadius: 11, yRadius: 11).fill()

// Base
let base = NSBezierPath(roundedRect: NSRect(x: 190, y: 318, width: 644, height: 42), xRadius: 21, yRadius: 21)
NSColor(white: 0.75, alpha: 1).setFill(); base.fill()
NSColor(white: 0.55, alpha: 1).setFill()
NSBezierPath(roundedRect: NSRect(x: 452, y: 340, width: 120, height: 14), xRadius: 7, yRadius: 7).fill()

img.unlockFocus()
let rep = NSBitmapImageRep(data: img.tiffRepresentation!)!
try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: CommandLine.arguments[1]))
