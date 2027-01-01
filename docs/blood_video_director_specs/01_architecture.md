# Architecture

**Six libraries hold the whole editor; `hvideo` is the service and the command line on top of them, and `hvideo_ui` is the window.** This book is for who works on Blood Video Director. Who uses it reads the *Blood Video Director Manual*.

Blood Video Director mirrors Concat's strict one-way dependency graph in pure Blood: six repo-owned libraries under `lib/` (tracked via `lib.own`) power both the headless RPC/MCP server (`server/`) and the native GPU PoraUI desktop window (`ui/`). Shared Hero and PoraUI libraries are mirrored from `../blood_lib` and `../poraui` by `make libs`.

<!-- mdbooklet:image width="100%" align="center" caption="Blood Video Director architecture showing hvideo_ui (GPU desktop), hvideo (headless RPC/MCP/CLI), video_engine, and the five lower-level pure-Blood media libraries." -->
![Blood Video Director Architecture](images/architecture.svg)

```mindmap
# blood_video_director
  - Pure Blood Engine (lib/)
    - video_core (Rational, FrameRate, Transform2D, ColorGrade, Mask, Keyframe)
    - video_effects (169 Concat FX, .cube 3D LUTs, Text Styles, SRT Codec)
    - video_doc (Project, Track, Clip, EditCommand, History, Templates, CapCut)
    - video_render (RGBA Compositor, Bitmap Font, Stickers, Guides, PPM)
    - video_media (ffprobe, FFmpeg filter_complex, Waveforms, Beat BPM, TTS)
    - video_engine (Session, Playhead, Cut Jump, File I/O)
  - Headless Binary (server/ -> hvideo)
    - OSchema Binary RPC (34 typed methods across 4 domains)
    - Built-in MCP Stdio Server (--mcp)
    - Scriptable Video CLI
  - Native GPU Desktop (ui/ -> hvideo_ui)
    - Broadcast PoraUI ThemeDocument (4px Dark & Light)
    - GPU Filmstrips, Waveforms, Scopes & Stereo VU Meter
    - 30fps Live Playback + Synchronized ffplay Audio
    - Direct Canvas & Ruler Drag Gestures
    - 3-Layer Testing (Harness, Headless Capture, --debug)
```

## Library Dependency Layers

Every library in `lib/` compiles independently with zero UI or windowing dependencies:

| Library | Responsibility | Depends On |
|---|---|---|
| `lib/video_core` | Exact `Rational` seconds, `FrameRate` presets, SMPTE timecode, SRT timestamps, `Transform2D`, `BlendMode`, `ColorGrade`, `ClipMask`, `ChromaKey`, `StickerKind`, `Easing`, `Keyframe` sampling. | `std` only |
| `lib/video_effects` | All 158 upstream Concat packages + animations (169 total), `.cube` 3D LUT parser & trilinear RGB sampler, 8 Text Styles, FFmpeg `-vf`/`-af` chain compiler, SubRip `.srt` parser/encoder. | `video_core` |
| `lib/video_doc` | Immutable `Project` document, multi-track `Track`/`Clip`/`MediaAsset`/`TranscriptWord`/`Marker` schema, validated `EditCommand` reducer, 64-step undo/redo `History`, 5 templates, CapCut `draft_content.json` importer. | `video_core`, `video_effects` |
| `lib/video_render` | Pure Blood software RGBA frame compositor with transforms, keyframes, spatial masks, chroma key, 3D LUTs, color grading, transitions, crisp 5×7 bitmap styled titles, animated Karaoke/Highlight/Pop captions, vector stickers, safe guides, and PPM output. | `video_core`, `video_effects`, `video_doc` |
| `lib/video_media` | `ffprobe` inspection, multi-clip FFmpeg `filter_complex` export compiler, live RGBA frame decoder (`std.sys.run_bytes`), PCM audio waveform peak extractor, BPM estimator, speech segmenter, and offline TTS voiceover synthesizer. | `video_core`, `video_effects`, `video_doc` |
| `lib/video_engine` | High-level `Session` wrapping `History`, frame-snapped playhead, cut-boundary jumping, split-at-playhead, SRT import, CapCut file loading, and `.bvideo` persistence. | all 5 above |

Counted in `lib/video_effects/catalogue_builtin.blood`, the 169 entries are 59 filters, 47 visual effects, 31 transitions, 26 audio effects and 6 clip animations.

```chart
type = "bar"
title = "169 built-in effects by kind"
x = ["Color Filters", "Visual Effects", "Transitions", "Audio FX", "Animations"]

[[series]]
name = "Packages"
values = [59, 47, 31, 26, 6]
```

## Exact Rational Time

Video editing mixes rates like NTSC `29.97 fps` (`30000/1001`) and `23.976 fps` (`24000/1001`) that cannot be represented exactly in binary floating point. `video_core.Rational` performs exact integer GCD reduction (`TICKS_PER_SEC = 705,600,000`), ensuring frame indices round-trip cleanly without cumulative drift.

## PoraUI Desktop Architecture

`hvideo_ui` follows PoraUI's Elm-style `Model` / `draw` / `on` architecture:

- **Theme & surface hierarchy:** Resolved once via `poraui.theme.ThemeDocument` (`radius: 4.0`, `field_radius: 4.0`, Broadcast Blue accent, true linear sRGB dark/light chrome) in `ui/theme.blood` and stored in `Model`.
- **Native PoraUI controls & studio instruments:** Combines PoraUI controls (`poraui.tabs`, `poraui.card`, `poraui.toggle_button_group`, `poraui.slider`, `poraui.switch`, `poraui.search_field`, `poraui.modal`, `poraui.toast`) with GPU textures (`ui/textures.blood`: 2-column Media Bin thumbnails, tiled video filmstrips, audio waveforms, live Phosphor-Green Luma Waveform and YUV Vectorscope) and precision `ui.canvas_static` instruments (`ui/canvas_widgets.blood`: hairline monitor scrubber, exact-scale timecode ruler with continuous playhead needle, and right-docked Stereo Audio VU Meter).
- **Live GPU frame upload & audio sync:** `ui/main.blood` drives a wall-clock 30fps playback ticker inside `ui_debug.run_with_window`, uploading live composited or FFmpeg-decoded RGBA frames, filmstrip thumbnails, waveforms, and scopes via `ui_debug.Wish` while synchronizing `ffplay` detached audio playback on play, pause, and seek.

## Preview and export are two paths

`video_render` draws the preview, with everything that is in the project. `video_media.build_ffmpeg_export_args_for` makes the command for `ffmpeg`, and covers less:

| Number of inputs | What the command has |
|---|---|
| none | `testsrc2` and a 440 Hz tone. The window uses this when no file of the project exists |
| one | scale and pad, speed, chroma key, grade and the effects with an `ffmpeg_expr`. The sound of the input goes along |
| more | for each input scale and pad, grade and effects, then `concat` with `v=1:a=0`. There is no sound, trim, speed, chroma key or `xfade` |

The inputs are the files of the video and image clips in the order of `proj.clips`, once for each clip. So both halves of a split clip give the whole file. The comment above the function promises more than it does.
