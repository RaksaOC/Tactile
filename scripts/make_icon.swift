import AppKit

// Tactile's mark: a T, and the fingertip that presses a dent into it and sends out a wave.
// usage: make_icon.swift OUT.png [pixels] [tile]   ("tile": the square alone, without the margin that Mac icons have)
let args = CommandLine.arguments
let px = args.count > 2 ? Int(args[2])! : 1024, bare = args.count > 3
let rep = NSBitmapImageRep(bitmapDataPlanes: nil, pixelsWide: px, pixelsHigh: px, bitsPerSample: 8, samplesPerPixel: 4,
                           hasAlpha: true, isPlanar: false, colorSpaceName: .deviceRGB, bytesPerRow: 0, bitsPerPixel: 0)!
let c = NSGraphicsContext(bitmapImageRep: rep)!.cgContext
func rgb(_ hex: Int) -> CGColor {
    CGColor(srgbRed: CGFloat(hex >> 16 & 255) / 255, green: CGFloat(hex >> 8 & 255) / 255, blue: CGFloat(hex & 255) / 255, alpha: 1)
}

// The mark is drawn on a 512 square with y down; a Mac icon's tile is 824 of 1024.
let tile: CGFloat = bare ? CGFloat(px) : CGFloat(px) * 824 / 1024, inset = (CGFloat(px) - tile) / 2
c.translateBy(x: inset, y: CGFloat(px) - inset)
c.scaleBy(x: tile / 512, y: -tile / 512)
c.addPath(CGPath(roundedRect: CGRect(x: 0, y: 0, width: 512, height: 512), cornerWidth: 115, cornerHeight: 115, transform: nil))
c.clip()
c.drawLinearGradient(CGGradient(colorsSpace: CGColorSpace(name: CGColorSpace.sRGB), colors: [rgb(0xfff8ec), rgb(0xffe7c4)] as CFArray, locations: nil)!,
                     start: .zero, end: CGPoint(x: 0, y: 512), options: [])

// the T, with the dent
let dot = CGPoint(x: 362, y: 172)
c.beginTransparencyLayer(auxiliaryInfo: nil)
c.setFillColor(rgb(0x0b0c0d))
c.addPath(CGPath(roundedRect: CGRect(x: 80, y: 116, width: 316, height: 116), cornerWidth: 36, cornerHeight: 36, transform: nil))
c.addPath(CGPath(roundedRect: CGRect(x: 194, y: 180, width: 124, height: 240), cornerWidth: 36, cornerHeight: 36, transform: nil))
c.fillPath(using: .winding)
c.setBlendMode(.clear)
c.fillEllipse(in: CGRect(x: dot.x - 76, y: dot.y - 76, width: 152, height: 152))
c.endTransparencyLayer()

// the fingertip and its wave
c.setFillColor(rgb(0xff5a1f)); c.setStrokeColor(rgb(0xff5a1f))
c.fillEllipse(in: CGRect(x: dot.x - 52, y: dot.y - 52, width: 104, height: 104))
c.setLineWidth(24); c.setLineCap(.round)
c.addArc(center: dot, radius: 98, startAngle: -0.96, endAngle: 0.96, clockwise: false)
c.strokePath()
c.flush()
try! rep.representation(using: .png, properties: [:])!.write(to: URL(fileURLWithPath: args[1]))
