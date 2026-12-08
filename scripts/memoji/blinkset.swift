// Build a still Memoji + an aligned blink sprite from a recording.
// 1. Pull frames [start, end) at fps, crop, cut out with Vision.
// 2. Align every frame to the first (open-eyed) one by searching the x/y shift
//    that best matches the silhouettes, so only the eyelids change.
// 3. Centre the head on a square canvas, write base.png and blink.png (sprite).
// Usage: blinkset <video> <outDir> <start> <fps> <count> <size>
import AVFoundation
import Vision
import CoreImage
import CoreImage.CIFilterBuiltins
import ImageIO
import UniformTypeIdentifiers

let a = CommandLine.arguments
let start = Double(a[3])!, fps = Double(a[4])!, count = Int(a[5])!, S = Int(a[6])!
let crop = CGRect(x: 213, y: 660, width: 780, height: 780)
let ci = CIContext()
let srgb = CGColorSpace(name: CGColorSpace.sRGB)!

func cutout(_ cg: CGImage) throws -> CGImage {
  let req = VNGenerateForegroundInstanceMaskRequest()
  let h = VNImageRequestHandler(cgImage: cg)
  try h.perform([req])
  let r = req.results!.first!
  let mask = CIImage(cvPixelBuffer: try r.generateScaledMaskForImage(forInstances: r.allInstances, from: h))
  let f = CIFilter.blendWithMask()
  f.inputImage = CIImage(cgImage: cg); f.backgroundImage = CIImage.empty(); f.maskImage = mask
  return ci.createCGImage(f.outputImage!, from: CGRect(x: 0, y: 0, width: cg.width, height: cg.height))!
}

func rgba(_ img: CGImage, _ w: Int, _ h: Int) -> [UInt8] {
  var buf = [UInt8](repeating: 0, count: w * h * 4)
  let ctx = CGContext(data: &buf, width: w, height: h, bitsPerComponent: 8, bytesPerRow: w * 4, space: srgb,
                      bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
  ctx.interpolationQuality = .high
  ctx.draw(img, in: CGRect(x: 0, y: 0, width: w, height: h))
  return buf
}

// Cost of shifting `b` by (dx,dy) against `a`: luminance+alpha SAD, ignoring the eye band
// (rows 38%–58% from the top), since eyelids are exactly what we expect to differ.
func cost(_ a: [UInt8], _ b: [UInt8], _ w: Int, _ h: Int, _ dx: Int, _ dy: Int) -> Int {
  var c = 0
  let e0 = Int(Double(h) * 0.38), e1 = Int(Double(h) * 0.58)
  for y in stride(from: 8, to: h - 8, by: 1) where y < e0 || y > e1 {
    let sy = y - dy; if sy < 0 || sy >= h { continue }
    for x in stride(from: 8, to: w - 8, by: 1) {
      let sx = x - dx; if sx < 0 || sx >= w { continue }
      let i = (y * w + x) * 4, j = (sy * w + sx) * 4
      c += abs(Int(a[i + 3]) - Int(b[j + 3])) + abs(Int(a[i + 1]) - Int(b[j + 1]))
    }
  }
  return c
}

func bestShift(_ ref: CGImage, _ img: CGImage) -> (Int, Int) {
  // coarse at 1/4 res, then refine at full res
  let qw = ref.width / 4, qh = ref.height / 4
  let ra = rgba(ref, qw, qh), rb = rgba(img, qw, qh)
  var best = (0, 0), bc = Int.max
  for dy in -12...12 { for dx in -12...12 {
    let c = cost(ra, rb, qw, qh, dx, dy); if c < bc { bc = c; best = (dx, dy) } } }
  let fw = ref.width, fh = ref.height
  let fa = rgba(ref, fw, fh), fb = rgba(img, fw, fh)
  var fbest = (best.0 * 4, best.1 * 4); bc = Int.max
  let cx = fbest.0, cy = fbest.1
  for dy in (cy - 4)...(cy + 4) { for dx in (cx - 4)...(cx + 4) {
    let c = cost(fa, fb, fw, fh, dx, dy); if c < bc { bc = c; fbest = (dx, dy) } } }
  return fbest
}

func alphaBox(_ img: CGImage) -> CGRect {
  let w = img.width, h = img.height, buf = rgba(img, w, h)
  var minX = w, minY = h, maxX = 0, maxY = 0
  for y in 0..<h { for x in 0..<w where buf[(y * w + x) * 4 + 3] > 40 {
    minX = min(minX, x); maxX = max(maxX, x); minY = min(minY, y); maxY = max(maxY, y) } }
  // CGContext memory rows run top-down, so these are already top-left coords
  return CGRect(x: minX, y: minY, width: maxX - minX, height: maxY - minY)
}

func write(_ img: CGImage, _ path: String) {
  let d = CGImageDestinationCreateWithURL(URL(fileURLWithPath: path) as CFURL, UTType.png.identifier as CFString, 1, nil)!
  CGImageDestinationAddImage(d, img, nil); CGImageDestinationFinalize(d)
}

let asset = AVURLAsset(url: URL(fileURLWithPath: a[1]))
let gen = AVAssetImageGenerator(asset: asset)
gen.requestedTimeToleranceBefore = .zero; gen.requestedTimeToleranceAfter = .zero
gen.appliesPreferredTrackTransform = true

let sem = DispatchSemaphore(value: 0)
Task {
  do {
    var cuts: [CGImage] = []
    for i in 0..<count {
      let (full, _) = try await gen.image(at: CMTime(seconds: start + Double(i) / fps, preferredTimescale: 600))
      cuts.append(try cutout(full.cropping(to: crop)!))
    }
    let ref = cuts[0]
    var shifts: [(Int, Int)] = [(0, 0)]
    for c in cuts.dropFirst() { shifts.append(bestShift(ref, c)) }
    print("shifts (px, source res):", shifts)

    let box = alphaBox(ref)
    let s = CGFloat(S)
    let scale = (s * 0.9) / max(box.width, box.height)
    let ox = s / 2 - box.midX * scale
    let oyTop = s * 0.5 - box.midY * scale
    let dw = CGFloat(ref.width) * scale, dh = CGFloat(ref.height) * scale

    func place(_ img: CGImage, _ sh: (Int, Int)) -> CGContext {
      let ctx = CGContext(data: nil, width: S, height: S, bitsPerComponent: 8, bytesPerRow: 0, space: srgb,
                          bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
      ctx.interpolationQuality = .high
      // shift dx right, dy down (top-left coords) → CG y is flipped
      ctx.draw(img, in: CGRect(x: ox + CGFloat(sh.0) * scale, y: s - oyTop - dh - CGFloat(sh.1) * scale, width: dw, height: dh))
      return ctx
    }
    write(place(ref, (0, 0)).makeImage()!, a[2] + "/base.png")

    let sprite = CGContext(data: nil, width: S * (count - 1), height: S, bitsPerComponent: 8, bytesPerRow: 0, space: srgb,
                           bitmapInfo: CGImageAlphaInfo.premultipliedLast.rawValue)!
    for i in 1..<count {
      let f = place(cuts[i], shifts[i]).makeImage()!
      write(f, a[2] + String(format: "/frame%02d.png", i))
      sprite.draw(f, in: CGRect(x: (i - 1) * S, y: 0, width: S, height: S))
    }
    write(sprite.makeImage()!, a[2] + "/blink.png")
    print("frames:", count - 1)
  } catch { print("error:", error) }
  sem.signal()
}
sem.wait()
