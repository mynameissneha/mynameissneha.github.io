// Split the still face's eyes into layers so the iris can move on its own:
//   row 0: the eye whites with the iris painted out (alpha = the eye opening)
//   row 1: the iris + pupil as a separate disc (hidden parts filled by mirroring)
//   rows 2…13: the upper eyelid closing in 12 steps. Each carries the still face's
//          lash line down from where it is to the closed frame's lash line, with
//          closed-lid skin filling in above it; below the lash line it's
//          transparent, so the moving iris shows until the lid covers it
// The page draws row 0, then row 1 shifted by the gaze offset with
// source-atop, so the iris slides inside a fixed eye opening and the lids
// never change. Prints each eye's iris centre/radius and how far it can travel.
// Usage: eyerig <memoji.png (320px)> <out.png> <x> <y> <w> <h> <blink tiles.png> <closed row>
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
func write(_ bytes: inout [UInt8], _ w: Int, _ h: Int, _ path: String) {
  let img = bytes.withUnsafeMutableBytes { p in
    CGContext(data: p.baseAddress, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4, space: srgb, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!.makeImage()! }
  let d = CGImageDestinationCreateWithURL(URL(fileURLWithPath: path) as CFURL, UTType.png.identifier as CFString, 1, nil)!
  CGImageDestinationAddImage(d, img, nil); CGImageDestinationFinalize(d) }

let base = px(load(a[1])); let outPath = a[2]
let X = Int(a[3])!, Y = Int(a[4])!, W = Int(a[5])!, H = Int(a[6])!
func rgb(_ x: Int, _ y: Int) -> [Double] { let i = (y * 320 + x) * 4; return [Double(base[i]), Double(base[i+1]), Double(base[i+2])] }
func lum(_ x: Int, _ y: Int) -> Double { let c = rgb(x, y); return c[0] * 0.3 + c[1] * 0.6 + c[2] * 0.1 }
func isWhite(_ x: Int, _ y: Int) -> Bool { let c = rgb(x, y); return lum(x, y) >= 190 && (c.max()! - c.min()!) <= 50 }
func clamp(_ v: Double) -> Double { min(1, max(0, v)) }

let K = 12
var out = [UInt8](repeating: 0, count: W * H * (2 + K) * 4)
// closed-eye tile (already aligned and colour-matched by gazepatch)
let tilesImg = load(a[7]); let crow = Int(a[8])!
var tl = [UInt8](repeating: 0, count: W * tilesImg.height * 4)
tl.withUnsafeMutableBytes { p in
  CGContext(data: p.baseAddress, width: W, height: tilesImg.height, bitsPerComponent: 8, bytesPerRow: W * 4, space: srgb, bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
    .draw(tilesImg, in: CGRect(x: 0, y: 0, width: W, height: tilesImg.height)) }
func tc(_ x: Int, _ y: Int) -> [Double] { let i = ((crow * H + y - Y) * W + x - X) * 4; return [Double(tl[i]), Double(tl[i+1]), Double(tl[i+2])] }
func put(_ row: Int, _ x: Int, _ y: Int, _ c: [Double], _ al: Double) {
  let o = ((row * H + (y - Y)) * W + (x - X)) * 4
  for ch in 0..<3 { out[o + ch] = UInt8(min(255, max(0, c[ch] * al)).rounded()) }
  out[o + 3] = UInt8((al * 255).rounded()) }

let boxes = [(88, 146), (174, 234)]; let by0 = 146, by1 = 206
for (bx0, bx1) in boxes {
  // eye whites: connected white regions of real size (drops the iris highlight)
  var white = Set<Int>(); var seen = Set<Int>()
  for y in by0...by1 { for x in bx0...bx1 where isWhite(x, y) && !seen.contains(y * 320 + x) {
    var comp = [y * 320 + x]; var q = [y * 320 + x]; seen.insert(y * 320 + x)
    while let k = q.popLast() { let kx = k % 320, ky = k / 320
      for (dx, dy) in [(1, 0), (-1, 0), (0, 1), (0, -1)] { let nx = kx + dx, ny = ky + dy
        if nx >= bx0 && nx <= bx1 && ny >= by0 && ny <= by1 && isWhite(nx, ny) && !seen.contains(ny * 320 + nx) {
          seen.insert(ny * 320 + nx); q.append(ny * 320 + nx); comp.append(ny * 320 + nx) } } }
    if comp.count >= 25 { white.formUnion(comp) } } }
  // iris: widest gap between eye whites on a row
  var best = (w: 0, y: 0, x0: 0, x1: 0)
  for y in by0...by1 {
    let xs = (bx0...bx1).filter { white.contains(y * 320 + $0) }
    for i in 1..<max(1, xs.count) where xs[i] - xs[i - 1] - 1 > best.w { best = (xs[i] - xs[i - 1] - 1, y, xs[i - 1] + 1, xs[i] - 1) } }
  // iris: centre and radius from its horizontal and vertical extent (to where it turns light)
  let cx = Double(best.x0 + best.x1) / 2
  var yt = best.y, yb = best.y
  while yt > by0 && lum(Int(cx), yt - 1) < 150 { yt -= 1 }
  while yb < by1 && lum(Int(cx), yb + 1) < 150 { yb += 1 }
  let cy = Double(yt + yb) / 2
  let r = (Double(best.w) / 2 + Double(yb - yt + 1) / 2) / 2 - 0.3
  // lids: per column, from an eye-white pixel go up to the dark lid line and down to skin
  var top = [Int: Double](), bot = [Int: Double]()
  for x in bx0...bx1 {
    guard let ys = (by0...by1).first(where: { white.contains($0 * 320 + x) }) else { continue }
    let outside = abs(Double(x) - cx) > r + 1.5
    if outside || Double(ys) < cy - r + 3 { var t = ys; while t > by0 && lum(x, t - 1) > 120 { t -= 1 }; top[x] = Double(t) }
    let yl = (by0...by1).last(where: { white.contains($0 * 320 + x) })!
    var b = yl; while b < by1 && lum(x, b + 1) > 175 { b += 1 }
    if outside || abs(Double(x) - cx) < r - 3 { bot[x] = Double(b) } }
  // fill the lid curves across the iris with a quadratic fit
  func fit(_ pts: [Int: Double]) -> (Double) -> Double {
    var s = [Double](repeating: 0, count: 7)
    for (x, y) in pts { let t = Double(x) - cx; s[0] += 1; s[1] += t; s[2] += t*t; s[3] += t*t*t; s[4] += t*t*t*t; s[5] += y; s[6] += y*t }
    var s7 = 0.0; for (x, y) in pts { let t = Double(x) - cx; s7 += y*t*t }
    // solve [[s4 s3 s2][s3 s2 s1][s2 s1 s0]] [A B C] = [s7 s6 s5]
    let m = [[s[4], s[3], s[2], s7], [s[3], s[2], s[1], s[6]], [s[2], s[1], s[0], s[5]]]
    var g = m
    for i in 0..<3 { for j in (i+1)..<3 { let f = g[j][i] / g[i][i]; for k in i..<4 { g[j][k] -= f * g[i][k] } } }
    var v = [0.0, 0.0, 0.0]
    for i in (0..<3).reversed() { var t = g[i][3]; for k in (i+1)..<3 { t -= g[i][k] * v[k] }; v[i] = t / g[i][i] }
    return { x in let t = x - cx; return v[0]*t*t + v[1]*t + v[2] } }
  let ft = fit(top), fb = fit(bot)
  let xmin = top.keys.min()!, xmax = top.keys.max()!
  func T(_ x: Int) -> Double { top[x] ?? ft(Double(x)) }
  func B(_ x: Int) -> Double { bot[x] ?? fb(Double(x)) }
  func open(_ x: Int, _ y: Int) -> Double {
    guard x >= xmin && x <= xmax else { return 0 }
    return clamp(Double(y) - T(x)) * clamp(B(x) - Double(y)) } // edge pixels stay the still face's
  // row 0: whites with the iris painted out (row-wise interpolation across the disc)
  let rr = r + 2.5; var painted = [(Int, Int)]()
  for y in by0...by1 { for x in bx0...bx1 {
    let al = open(x, y); if al <= 0 { continue }
    let d = hypot(Double(x) - cx, Double(y) - cy)
    var c = rgb(x, y)
    if d <= rr {
      let ref = { (dir: Int) -> (Int, [Double])? in
        var xx = x; while xx >= bx0 && xx <= bx1 {
          if hypot(Double(xx) - cx, Double(y) - cy) > rr && open(xx, y) >= 1 && lum(xx, y) > 150 { return (xx, rgb(xx, y)) }
          xx += dir }
        return nil }
      let l = ref(-1), rt = ref(1)
      if let l = l, let rt = rt { let t = Double(x - l.0) / Double(rt.0 - l.0); c = (0..<3).map { l.1[$0] * (1 - t) + rt.1[$0] * t } }
      else if let s = l ?? rt { c = s.1 }
      else { c = [236, 233, 230] } }
    put(0, x, y, c, al); if d <= rr { painted.append((x, y)) } } }
  for _ in 0..<2 { for (x, y) in painted where y > by0 && y < by1 {
    let o = ((y - Y) * W + (x - X)) * 4, u = o - W * 4, dn = o + W * 4
    if out[u + 3] == 255 && out[dn + 3] == 255 && out[o + 3] == 255 { for ch in 0..<3 { out[o + ch] = UInt8((Int(out[u + ch]) + 2 * Int(out[o + ch]) + Int(out[dn + ch])) / 4) } } } }
  // row 1: iris disc; colour sampled just inside its edge; hidden parts mirrored
  func visible(_ x: Int, _ y: Int) -> Bool { open(x, y) >= 1 && hypot(Double(x) - cx, Double(y) - cy) <= r - 1.5 }
  for y in Int(cy - r - 2)...Int(cy + r + 2) { for x in Int(cx - r - 2)...Int(cx + r + 2) {
    let dx = Double(x) - cx, dy = Double(y) - cy, d = hypot(dx, dy)
    let al = clamp(r + 0.5 - d); if al <= 0 { continue }
    var sx = x, sy = y
    if d > r - 2 { let k = (r - 2) / d; sx = Int((cx + dx * k).rounded()); sy = Int((cy + dy * k).rounded()) }
    if !visible(sx, sy) { let my = Int((2 * cy - Double(sy)).rounded()); if visible(sx, my) { sy = my } }
    if !visible(sx, sy) { // nearest visible pixel at the same radius
      let rs = hypot(Double(sx) - cx, Double(sy) - cy); var bestD = 1e9
      for k in 0..<72 { let th = Double(k) * .pi / 36
        let qx = Int((cx + rs * cos(th)).rounded()), qy = Int((cy + rs * sin(th)).rounded())
        let dd = hypot(Double(qx - sx), Double(qy - sy)); if visible(qx, qy) && dd < bestD { bestD = dd; sx = qx; sy = qy } } }
    put(1, x, y, rgb(sx, sy), al) } }
  // rows 2…: lid frames
  let band = 5 // the still face's upper lid line, just above the opening
  var cls = [Int: Double]() // closed lash line: darkest pixel low in each column
  for x in xmin...xmax { var lmin = 1e9
    for y in 165...by1 { let c = tc(x, y), l = c[0] * 0.3 + c[1] * 0.6 + c[2] * 0.1; if l < lmin { lmin = l; cls[x] = Double(y) } } }
  // the lashes: dark pixels joined to the lid line, outside the opening (the
  // flicks at the corners stick out past it), so they travel with the lid
  var lash = Set<Int>(); var q = [Int]()
  let lx0 = bx0 - 14, lx1 = bx1 + 14, ly0 = 150, ly1 = Int(cy) + 6
  func dark(_ x: Int, _ y: Int) -> Bool { x >= lx0 && x <= lx1 && y >= ly0 && y <= ly1 && open(x, y) <= 0 && lum(x, y) < 70 }
  for x in xmin...xmax { for y in (Int(T(x)) - 3)...(Int(T(x)) - 1) where dark(x, y) { lash.insert(y * 320 + x); q.append(y * 320 + x) } }
  while let k = q.popLast() { let kx = k % 320, ky = k / 320
    for dy in -1...1 { for dx in -1...1 where dark(kx + dx, ky + dy) && !lash.contains((ky + dy) * 320 + kx + dx) {
      lash.insert((ky + dy) * 320 + kx + dx); q.append((ky + dy) * 320 + kx + dx) } } }
  for k in Array(lash) { let kx = k % 320, ky = k / 320 // include their soft edges
    for dy in -1...1 { for dx in -1...1 where open(kx + dx, ky + dy) <= 0 { lash.insert((ky + dy) * 320 + kx + dx) } } }
  var lt = [Int: Int](), lb = [Int: Int]()
  for k in lash { let kx = k % 320, ky = k / 320; lt[kx] = min(lt[kx] ?? 999, ky); lb[kx] = max(lb[kx] ?? 0, ky) }
  // how far each column's lid edge travels when shut
  var drop = [Int: Double]()
  for x in xmin...xmax {
    let near = (x - 3...x + 3).compactMap { cls[$0] }.sorted(), cl = near[near.count / 2] // median: smooth line
    drop[x] = max(0, cl - 1 - T(x)) }
  let cols = Set(Array(xmin...xmax) + Array(lt.keys))
  for x in cols {
    let inEye = x >= xmin && x <= xmax
    let nearest = min(max(x, xmin), xmax), dist = Double(abs(x - nearest))
    let full = drop[nearest]! * (inEye ? 1 : max(0.4, 1 - dist / 16)) // corner lashes move a little less
    let t = inEye ? T(x) : Double(lb[x]! + 1)
    let top = min(lt[x] ?? Int(t) - band, Int(t) - band)
    for k in 1...K {
      let c = Double(k) / Double(K), sh = c * full, e = t + sh
      for y in (top - 1)...min(Y + H - 1, Int(e.rounded(.up)) + 1) {
        let al = clamp(e - Double(y)); if al <= 0 { continue }
        var col: [Double]
        if Double(y) >= Double(top) + sh - 0.5 { // the lid line and lashes, moved down (linear between rows)
          let sy = min(Double(y) - sh, inEye ? t - 1.5 : t - 1), y0 = Int(sy.rounded(.down)), f = sy - Double(y0)
          let p0 = rgb(x, y0), p1 = rgb(x, y0 + 1); col = (0..<3).map { p0[$0] * (1 - f) + p1[$0] * f }
        } else { // skin above it: closed-lid skin, blended at the top into the skin just above the lashes
          let sk = rgb(x, top - 2), cs = inEye ? tc(x, y) : sk
          let w = clamp((Double(y) - Double(top - 1)) / 8)
          col = (0..<3).map { sk[$0] * (1 - w) + cs[$0] * w } }
        put(1 + k, x, y, col, al) } } }
  var row = [Double](); for x in xmin...xmax where Double(x) >= cx - 40 { if open(x, Int(cy)) >= 1 { row.append(Double(x)) } }
  print(String(format: "eye cx %.1f cy %.1f r %.1f  opening x %d–%d at cy %.0f–%.0f  room left %.1f right %.1f",
    cx, cy, r, xmin, xmax, row.min()!, row.max()!, cx - r - row.min()!, row.max()! - cx - r))
}
write(&out, W, H * (2 + K), outPath)
