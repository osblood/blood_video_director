# Effects, Color Grading, LUTs, and Overlays

Blood Video Director bundles all **158 upstream Concat effect packages** plus 11 built-in clip animations and legacy aliases—**169 effects total**—alongside real-time 3D `.cube` LUTs, spatial masks, green-screen chroma keying, styled titles, animated captions, and vector stickers.

## Built-In Effect Catalogue Breakdown

```chart
type = "bar"
title = "169 Built-In Concat Effects by Kind"
x = ["Color Filters", "Visual Effects", "Transitions", "Audio FX", "Animations"]

[[series]]
name = "Packages"
values = [61, 47, 31, 24, 6]
```

Open the **Sparkles (FX)** icon on the left navigation rail to search all 169 packages live by name, category, or ID (for example `glitch`, `noir`, `blur`, `cinema`, or `bass`). Click **Apply** to stack an effect onto the selected clip, then toggle or remove effects from the **FX** tab in the right inspector.

<!-- mdbooklet:image width="100%" align="center" caption="Live searchable 169-effect browser (left) and active clip effect stack (right FX tab)." -->
![Effects and Filters Browser](./img/effects_dark.png)

## 3D `.cube` LUTs, Masks, Chroma Key, and Grading

The **Color** tab in the right inspector opens with live broadcast video scopes and organizes every visual finishing tool into crisp PoraUI cards:

- **Live Video Scopes (IRE / YUV):** Real-time Phosphor-Green Luma Waveform Scope (`0..100 IRE` graticule) and circular YUV Chroma Vectorscope computed directly from the active composited frame.
- **3D `.cube` LUTs:** Select built-in cinema LUTs (`Kodak 2383`, `Fuji Eterna`, `Cyber Neon`) or load any standard `.cube` file through `video_effects.parse_cube_lut` with trilinear RGB interpolation.
- **Spatial Masks:** Apply **Rectangle**, **Circle / Oval**, or **Linear Split** masks with adjustable **Feather** softness and **Invert** toggle.
- **Green-Screen Chroma Key & AI Background Cutout:** Key out green-screen backgrounds with tunable **Key Similarity** in both live preview and FFmpeg export (`chromakey`), or toggle **AI Background Cutout**.
- **Color Grading & Stabilization:** Non-destructive Exposure, Contrast, Saturation, Temperature, Tint, Vignette, and Stabilization sliders with one-click **Reset Color Grade**.

<!-- mdbooklet:image width="100%" align="center" caption="Color inspector tab with live Luma Waveform and YUV Vectorscope, 3D .cube LUT and Spatial Mask selectors, Chroma Key, and live grading sliders." -->
![Color, LUT, Mask, and Chroma Key Inspector](./img/color_dark.png)

## Titles, Word-by-Word Captions, and Vector Stickers

Open the **Text (`T`)** icon on the left rail to insert overlays directly at the playhead:

- **8 Styled Title Presets:** `Cinema Gold`, `Viral Pop Yellow`, `Neon Cyber`, `Minimal White`, `Breaking News`, `Retro VHS Green`, `Podcast Pill`, and `Paper & Ink`—rendered directly onto the video frame with plate fill, border, and crisp drop-shadowed typography.
- **6 Animated Caption Styles:** `Classic`, `Karaoke` (gold active-word sweep), `Highlight` (accent pill behind the spoken word), `Pop`, `Cinema`, and `Neon Box`. Captions import and export as standard SubRip (`.srt`) files.
- **8 Vector Stickers:** `Subscribe` pill, `LIVE` badge, `Arrow` pointer, `Callout` box, `Star`, `Heart`, `Sparkle`, and `Cinema Frame`, all draggable directly on the monitor canvas.
