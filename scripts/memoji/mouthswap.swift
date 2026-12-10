// Blend the mouth from another aligned 320px frame onto the still face.
// Aligns locally (±6 px, using the skin ring around the box), matches colour,
// then blends only the pixels that differ, inside a soft oval round the mouth.
// Usage: mouthswap <base.png> <frame.png> <out.png> <x0> <y0> <x1> <y1>
import CoreGraphics; import ImageIO; import UniformTypeIdentifiers; import Foundation
let a = CommandLine.arguments
let srgb = CGColorSpace(name: CGColorSpace.sRGB)!
func load(_ p: String) -> [UInt8] {
  let img = CGImageSourceCreateImageAtIndex(CGImageSourceCreateWithURL(URL(fileURLWithPath: p) as CFURL, nil)!, 0, nil)!
  var b = [UInt8](repeating: 0, count: 320 * 320 * 4)
  b.withUnsafeMutableBytes { p in
    CGContext(data: p.baseAddress, width: 320, height: 320, bitsPerComponent: 8, bytesPerRow: 1280, space: srgb, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
      .draw(img, in: CGRect(x: 0, y: 0, width: 320, height: 320)) }
  return b }
var base = load(a[1]); let fr = load(a[2])
let x0 = Int(a[4])!, y0 = Int(a[5])!, x1 = Int(a[6])!, y1 = Int(a[7])!, ring = 10
func ringPts() -> [(Int, Int)] { var p = [(Int, Int)]()
  for y in (y0 - ring)...(y1 + ring) { for x in (x0 - ring)...(x1 + ring) where !(x >= x0 && x <= x1 && y >= y0 && y <= y1) { p.append((x, y)) } }
  return p }
let pts = ringPts()
var best = (0, 0), bc = Double.infinity
for dy in -6...6 { for dx in -6...6 { var c = 0.0
  for (x, y) in pts { let i = (y * 320 + x) * 4, j = ((y - dy) * 320 + (x - dx)) * 4
    for ch in 0..<3 { let d = Double(base[i + ch]) - Double(fr[j + ch]); c += d * d } }
  if c < bc { bc = c; best = (dx, dy) } } }
var off = [0.0, 0.0, 0.0]
for (x, y) in pts { let i = (y * 320 + x) * 4, j = ((y - best.1) * 320 + (x - best.0)) * 4
  for ch in 0..<3 { off[ch] += Double(base[i + ch]) - Double(fr[j + ch]) } }
off = off.map { $0 / Double(pts.count) }
let W = x1 - x0 + 1, H = y1 - y0 + 1
var m = [Double](repeating: 0, count: W * H), col = [[Double]](repeating: [0, 0, 0], count: W * H)
for y in y0...y1 { for x in x0...x1 {
  let i = (y * 320 + x) * 4, j = ((y - best.1) * 320 + (x - best.0)) * 4, k = (y - y0) * W + (x - x0)
  var d = 0.0
  for ch in 0..<3 { let v = min(255, max(0, Double(fr[j + ch]) + off[ch])); col[k][ch] = v; d = max(d, abs(v - Double(base[i + ch]))) }
  m[k] = min(1, max(0, (d - 6) / 12)) } }
func pass(_ a: [Double], _ f: ([Double]) -> Double, _ r: Int) -> [Double] {
  var o = a
  for y in 0..<H { for x in 0..<W { var v = [Double]()
    for dy in -r...r { for dx in -r...r { let xx = x + dx, yy = y + dy; if xx >= 0 && yy >= 0 && xx < W && yy < H { v.append(a[yy * W + xx]) } } }
    o[y * W + x] = f(v) } }
  return o }
m = pass(pass(m, { $0.max()! }, 6), { $0.min()! }, 3)       // close holes, grow a little
for _ in 0..<3 { m = pass(m, { $0.reduce(0, +) / Double($0.count) }, 2) } // soften
let cx = Double(x0 + x1) / 2, cy = Double(y0 + y1) / 2, rx = Double(W) / 2, ry = Double(H) / 2
for y in y0...y1 { for x in x0...x1 {
  let k = (y - y0) * W + (x - x0)
  let r = (pow((Double(x) - cx) / rx, 2) + pow((Double(y) - cy) / ry, 2)).squareRoot()
  let t = min(1, max(0, (1 - r) / 0.35)), al = m[k] * t * t * (3 - 2 * t) // fades out before the box edge
  let i = (y * 320 + x) * 4
  for ch in 0..<3 { base[i + ch] = UInt8((Double(base[i + ch]) * (1 - al) + col[k][ch] * al).rounded()) } } }
print("shift \(best.0),\(best.1)  colour offset", off.map { String(format: "%.1f", $0) })
let img = base.withUnsafeMutableBytes { p in
  CGContext(data: p.baseAddress, width: 320, height: 320, bitsPerComponent: 8, bytesPerRow: 1280, space: srgb, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!.makeImage()! }
let d = CGImageDestinationCreateWithURL(URL(fileURLWithPath: a[3]) as CFURL, UTType.png.identifier as CFString, 1, nil)!
CGImageDestinationAddImage(d, img, nil); CGImageDestinationFinalize(d)
