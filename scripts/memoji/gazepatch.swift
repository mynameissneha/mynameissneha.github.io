// Build blink tiles from aligned 320px frames.
// Each tile is the eye/brow rect cropped from a frame after a small local
// alignment and colour match against the base (using the skin around the eyes).
// mask.png holds one soft mask per tile: only the pixels that changed (eyes,
// lids, brows), limited to two ovals inside the face, so no edges show.
// Usage: gazepatch <base.png> <outDir> <x> <y> <w> <h> <frame.png>...
import CoreGraphics; import ImageIO; import UniformTypeIdentifiers; import Foundation
let a = CommandLine.arguments
let srgb = CGColorSpace(name: CGColorSpace.sRGB)!
func load(_ p: String) -> CGImage { CGImageSourceCreateImageAtIndex(CGImageSourceCreateWithURL(URL(fileURLWithPath: p) as CFURL, nil)!, 0, nil)! }
func px(_ img: CGImage) -> [UInt8] {
  var b = [UInt8](repeating: 0, count: 320 * 320 * 4)
  b.withUnsafeMutableBytes { p in
    let c = CGContext(data: p.baseAddress, width: 320, height: 320, bitsPerComponent: 8, bytesPerRow: 1280, space: srgb, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
    c.draw(img, in: CGRect(x: 0, y: 0, width: 320, height: 320)) }
  return b }
func image(_ bytes: inout [UInt8], _ w: Int, _ h: Int) -> CGImage {
  bytes.withUnsafeMutableBytes { p in
    CGContext(data: p.baseAddress, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4, space: srgb, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!.makeImage()! } }
func write(_ img: CGImage, _ path: String) {
  let d = CGImageDestinationCreateWithURL(URL(fileURLWithPath: path) as CFURL, UTType.png.identifier as CFString, 1, nil)!
  CGImageDestinationAddImage(d, img, nil); CGImageDestinationFinalize(d) }
let base = px(load(a[1])); let out = a[2]
let X = Int(a[3])!, Y = Int(a[4])!, W = Int(a[5])!, H = Int(a[6])!
let files = Array(a.dropFirst(7)); let ring = 14
// inner box (eyes + brows) is excluded from the alignment cost
let ix0 = 80, ix1 = 242, iy0 = 132, iy1 = 202
let lum = { (p: [UInt8], i: Int) -> Int in (Int(p[i]) * 3 + Int(p[i+1]) * 6 + Int(p[i+2])) / 10 }
var tiles = [UInt8](repeating: 255, count: W * H * files.count * 4)
var masks = [UInt8](repeating: 0, count: W * H * files.count * 4)
func grow(_ a: [Double], _ w: Int, _ h: Int, _ r: Int) -> [Double] {
  var o = a
  for y in 0..<h { for x in 0..<w { var v = 0.0
    for dy in -r...r { for dx in -r...r { let xx = x + dx, yy = y + dy
      if xx >= 0 && yy >= 0 && xx < w && yy < h { v = max(v, a[yy * w + xx]) } } }
    o[y * w + x] = v } }
  return o }
func shrink(_ a: [Double], _ w: Int, _ h: Int, _ r: Int) -> [Double] {
  var o = a
  for y in 0..<h { for x in 0..<w { var v = 1.0
    for dy in -r...r { for dx in -r...r { let xx = x + dx, yy = y + dy
      if xx >= 0 && yy >= 0 && xx < w && yy < h { v = min(v, a[yy * w + xx]) } } }
    o[y * w + x] = v } }
  return o }
func blur(_ a: [Double], _ w: Int, _ h: Int, _ r: Int) -> [Double] {
  var t = a, o = a
  for y in 0..<h { for x in 0..<w { var s = 0.0, n = 0.0
    for dx in -r...r { let xx = x + dx; if xx >= 0 && xx < w { s += a[y * w + xx]; n += 1 } }
    t[y * w + x] = s / n } }
  for y in 0..<h { for x in 0..<w { var s = 0.0, n = 0.0
    for dy in -r...r { let yy = y + dy; if yy >= 0 && yy < h { s += t[yy * w + x]; n += 1 } }
    o[y * w + x] = s / n } }
  return o }
// 1 inside the ellipse, easing to 0 over its outer 30%
func oval(_ x: Double, _ y: Double, _ cx: Double, _ cy: Double, _ rx: Double, _ ry: Double) -> Double {
  let d = ((x - cx) / rx) * ((x - cx) / rx) + ((y - cy) / ry) * ((y - cy) / ry)
  let r = d.squareRoot(); if r <= 0.7 { return 1 }; if r >= 1 { return 0 }
  let t = (1 - r) / 0.3; return t * t * (3 - 2 * t) }
for (k, f) in files.enumerated() {
  let fp = px(load(f)); var best = (0, 0), bc = Int.max
  for dy in -6...6 { for dx in -6...6 {
    var c = 0
    for y in (Y - ring)..<(Y + H + ring) { for x in (X - ring)..<(X + W + ring) {
      if x >= ix0 && x < ix1 && y >= iy0 && y < iy1 { continue }
      let sx = x - dx, sy = y - dy
      c += abs(lum(base, (y * 320 + x) * 4) - lum(fp, (sy * 320 + sx) * 4))
    } }
    if c < bc { bc = c; best = (dx, dy) } } }
  let n = Double((W + 2 * ring) * (H + 2 * ring) - (ix1 - ix0) * (iy1 - iy0))
  print(String(format: "%@ shift %d,%d  ring diff %.1f", URL(fileURLWithPath: f).lastPathComponent, best.0, best.1, Double(bc) / n))
  // colour-match: mean per-channel offset against the base on the skin ring
  var off = [0.0, 0.0, 0.0]; var cnt = 0.0
  for y in (Y - ring)..<(Y + H + ring) { for x in (X - ring)..<(X + W + ring) {
    if x >= ix0 && x < ix1 && y >= iy0 && y < iy1 { continue }
    let i = (y * 320 + x) * 4, j = ((y - best.1) * 320 + (x - best.0)) * 4
    for ch in 0..<3 { off[ch] += Double(base[i + ch]) - Double(fp[j + ch]) }; cnt += 1 } }
  off = off.map { $0 / cnt }
  // copy the tile, and measure how far each pixel is from the base
  var diff = [Double](repeating: 0, count: W * H)
  for y in 0..<H { for x in 0..<W {
    let j = ((Y + y - best.1) * 320 + (X + x - best.0)) * 4, o = ((k * H + y) * W + x) * 4
    let bi = ((Y + y) * 320 + (X + x)) * 4
    var d = 0.0
    for ch in 0..<3 {
      let v = min(255, max(0, Double(fp[j + ch]) + off[ch])); tiles[o + ch] = UInt8(v)
      d = max(d, abs(v - Double(base[bi + ch])))
    }
    tiles[o + 3] = 255; diff[y * W + x] = d } }
  // mask: changed pixels (soft threshold), grown and blurred, inside two eye ovals
  var m = diff.map { min(1, max(0, ($0 - 10) / 14)) }
  // close small holes (where old and new iris overlap) before softening
  m = shrink(grow(m, W, H, 8), W, H, 5); for _ in 0..<3 { m = blur(m, W, H, 3) }
  for y in 0..<H { for x in 0..<W {
    let gx = Double(X + x), gy = Double(Y + y)
    m[y * W + x] *= max(oval(gx, gy, 116, 167, 44, 40), oval(gx, gy, 203, 168, 44, 40))
    let o = ((k * H + y) * W + x) * 4, v = UInt8(min(1, m[y * W + x]) * 255)
    masks[o] = v; masks[o + 1] = v; masks[o + 2] = v; masks[o + 3] = v } }
}
write(image(&tiles, W, H * files.count), out + "/tiles.png")
write(image(&masks, W, H * files.count), out + "/mask.png")
