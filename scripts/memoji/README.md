# Memoji assets

How the desktop eye-tracking assets in `public/images/memoji/desktop/` were made from a screen recording of my Memoji (eyes moving, head still). macOS only: Swift with Vision and AVFoundation.

| Step | Command | Output |
|---|---|---|
| 1. Extract, cut out and align frames at 10 fps; frame `a005` is the reference the blink frames are aligned to | `swift gazeset.swift rec.mp4 aligned 0 10 276 320` | `aligned/a###.png` |
| 2. Extract the blink at 60 fps, aligned to the same frame | `swift gazeset.swift rec.mp4 blink 2.2 60 42 320 0` | `blink/a###.png` |
| 3. Build the half-closed and closed tiles, colour-matched, with one soft mask each (only the lids that move) | `swift gazepatch.swift ../../public/images/memoji/memoji.png out 62 124 196 88 blink/a015.png blink/a016.png blink/a017.png` | `tiles.png`, `mask.png` |
| 4. Split the still face's eyes (`memoji.png`, the same face phones use) into layers: eye whites (alpha = the eye opening), the iris, and 12 eyelid steps that carry the lash line down to the closed tile's (row 1) | `swift eyerig.swift ../../public/images/memoji/memoji.png eyes.png 62 124 196 88 out/tiles.png 1` | `eyes.png`, plus the iris centres and how far they can move |
| 5. Compress | `sips -s format jpeg -s formatOptions 80 out/tiles.png --out blink.jpg` | `blink.jpg` |
| 6. Desktop face: the same face with the flatter mouth from the new recording | `swift mouthswap.swift ../../public/images/memoji/memoji.png aligned/a005.png face.png 96 214 224 262` | `face.png` |


Then copy `face.png` to `desktop/face.png`, `eyes.png` to `desktop/eyes.png`, `blink.jpg` to `desktop/blink.jpg`, and `mask.png` to `desktop/blink-mask.png`. The eye rectangle (62, 124, 196 × 88) must match `RECT` in `src/pages/index.astro`, and `RANGE` there should stay within the travel step 2 prints.

Phones and tablets keep the original blink-only Memoji: `memoji.png` and `eyes.png`, made by `cutout.swift`, `blinkset.swift` and `eyes.swift`.
