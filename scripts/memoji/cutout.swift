// Crop a square around the Memoji, remove the background with Vision, save a transparent PNG.
// Usage: swift cutout.swift <in.png> <out.png> <cropX> <cropY> <cropSize> <outSize>
import Foundation
import Vision
import CoreImage
import CoreImage.CIFilterBuiltins
import ImageIO
import UniformTypeIdentifiers

let a = CommandLine.arguments
guard a.count == 7, let cx = Double(a[3]), let cy = Double(a[4]), let cs = Double(a[5]), let os = Double(a[6]) else {
  fputs("usage: cutout in out x y size outSize\n", stderr); exit(1)
}
let input = CIImage(contentsOf: URL(fileURLWithPath: a[1]))!
let h = input.extent.height
// CoreImage origin is bottom-left; convert from top-left crop coordinates.
let rect = CGRect(x: cx, y: h - cy - cs, width: cs, height: cs)
let cropped = input.cropped(to: rect).transformed(by: CGAffineTransform(translationX: -rect.minX, y: -rect.minY))

let ctx = CIContext()
let cg = ctx.createCGImage(cropped, from: cropped.extent)!
let req = VNGenerateForegroundInstanceMaskRequest()
let handler = VNImageRequestHandler(cgImage: cg)
try handler.perform([req])
guard let result = req.results?.first else { fputs("no foreground found\n", stderr); exit(2) }
let maskBuf = try result.generateScaledMaskForImage(forInstances: result.allInstances, from: handler)
let mask = CIImage(cvPixelBuffer: maskBuf)

let blend = CIFilter.blendWithMask()
blend.inputImage = cropped
blend.backgroundImage = CIImage.empty()
blend.maskImage = mask
var out = blend.outputImage!.cropped(to: cropped.extent)

let scale = os / cs
let lanczos = CIFilter.lanczosScaleTransform()
lanczos.inputImage = out
lanczos.scale = Float(scale)
lanczos.aspectRatio = 1
out = lanczos.outputImage!.cropped(to: CGRect(x: 0, y: 0, width: os, height: os))

let cgOut = ctx.createCGImage(out, from: out.extent, format: .RGBA8, colorSpace: CGColorSpace(name: CGColorSpace.sRGB)!)!
let dest = CGImageDestinationCreateWithURL(URL(fileURLWithPath: a[2]) as CFURL, UTType.png.identifier as CFString, 1, nil)!
CGImageDestinationAddImage(dest, cgOut, nil)
CGImageDestinationFinalize(dest)
print("wrote", a[2])
