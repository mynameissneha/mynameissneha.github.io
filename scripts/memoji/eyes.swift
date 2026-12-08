// Make feathered eye patches from blink frames, aligned to the base image using
// the eyebrows/nose bridge, so they can be blended over the still Memoji.
// Usage: eyes <base.png> <outDir> <frame1.png> ...
import CoreGraphics
import ImageIO
import UniformTypeIdentifiers
import Foundation
let a = CommandLine.arguments
let srgb = CGColorSpace(name: CGColorSpace.sRGB)!
func load(_ p: String) -> CGImage { CGImageSourceCreateImageAtIndex(CGImageSourceCreateWithURL(URL(fileURLWithPath: p) as CFURL, nil)!, 0, nil)! }
func px(_ img: CGImage) -> [UInt8] {
  let w = img.width, h = img.height
  var b = [UInt8](repeating: 0, count: w * h * 4)
  let c = CGContext(data: &b, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4, space: srgb, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
  c.draw(img, in: CGRect(x: 0, y: 0, width: w, height: h)); return b
}
func write(_ img: CGImage, _ path: String) {
  let d = CGImageDestinationCreateWithURL(URL(fileURLWithPath: path) as CFURL, UTType.png.identifier as CFString, 1, nil)!
  CGImageDestinationAddImage(d, img, nil); CGImageDestinationFinalize(d)
}
let base = load(a[1]); let W = base.width, H = base.height; let bp = px(base)
let lum = { (p: [UInt8], i: Int) -> Int in (Int(p[i]) * 3 + Int(p[i+1]) * 6 + Int(p[i+2])) / 10 }
// anchor: brows band (top-left coords, at 320px). Re-measure if the base image
// placement changes: these were set for blinkset's 0.9 head scale.
let ax0 = 74, ax1 = 246, ay0 = 128, ay1 = 159
// patch: the eyes, below the brows
let px0 = 62, px1 = 257, py0 = 153, py1 = 216, feather = 14.0
let frames = a.dropFirst(3).map(load)
var patches: [CGImage] = []
for f in frames {
  let fp = px(f)
  var best = (0, 0), bc = Int.max
  for dy in -24...24 { for dx in -24...24 {
    var c = 0
    for y in ay0..<ay1 { for x in ax0..<ax1 {
      let sx = x - dx, sy = y - dy
      if sx < 0 || sy < 0 || sx >= W || sy >= H { c += 255; continue }
      c += abs(lum(bp, (y * W + x) * 4) - lum(fp, (sy * W + sx) * 4))
    } }
    if c < bc { bc = c; best = (dx, dy) }
  } }
  print("shift", best)
  // build patch: shifted frame pixels inside the eye rect, alpha feathered at the rect edges
  let pw = px1 - px0, ph = py1 - py0
  var out = [UInt8](repeating: 0, count: pw * ph * 4)
  for y in 0..<ph { for x in 0..<pw {
    let gx = px0 + x, gy = py0 + y
    let sx = gx - best.0, sy = gy - best.1
    guard sx >= 0, sy >= 0, sx < W, sy < H else { continue }
    let j = (sy * W + sx) * 4, o = (y * pw + x) * 4
    let e = min(Double(x), Double(pw - 1 - x), Double(y), Double(ph - 1 - y))
    let t = min(1, e / feather); let k = t * t * (3 - 2 * t) // smoothstep
    // also fade where the base itself is transparent (outside the head)
    let ba = Double(bp[(gy * W + gx) * 4 + 3]) / 255
    let m = k * ba
    for ch in 0..<4 { out[o + ch] = UInt8(Double(fp[j + ch]) * m) }
  } }
  let ctx = CGContext(data: &out, width: pw, height: ph, bitsPerComponent: 8, bytesPerRow: pw * 4, space: srgb, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
  patches.append(ctx.makeImage()!)
}
let pw = px1 - px0, ph = py1 - py0
let sprite = CGContext(data: nil, width: pw, height: ph * patches.count, bitsPerComponent: 8, bytesPerRow: 0, space: srgb, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
for (i, p) in patches.enumerated() { sprite.draw(p, in: CGRect(x: 0, y: ph * (patches.count - 1 - i), width: pw, height: ph)) }
write(sprite.makeImage()!, a[2] + "/eyes.png")
// previews: base with each patch on top
for (i, p) in patches.enumerated() {
  let c = CGContext(data: nil, width: W, height: H, bitsPerComponent: 8, bytesPerRow: 0, space: srgb, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
  c.draw(base, in: CGRect(x: 0, y: 0, width: W, height: H))
  c.draw(p, in: CGRect(x: px0, y: H - py1, width: pw, height: ph))
  write(c.makeImage()!, a[2] + String(format: "/preview%02d.png", i + 1))
}
print("{\"x\":\(px0),\"y\":\(py0),\"w\":\(pw),\"h\":\(ph),\"frames\":\(patches.count),\"size\":\(W)}")
