# Blood Video Director (`blood_video_director` / `hvideo` + `hvideo_ui`)

**Native frame-accurate non-linear video editor and headless OSchema RPC + MCP video engine written in pure Blood (`0.0.29`), ported from [Concat](https://github.com/jub0t/concat) and built on [PoraUI / BloodHeroUI](https://porabuild.com/poraui).**

Two cleanly separated Hero binaries:
- **`hvideo`** (`server/`) — **100% headless** OSchema binary RPC daemon (`--server`, `--start`, `--stop`, `--restart`, `--status`, `--logs`, `--meta`, `--version`), built-in **stdio MCP server (`--mcp`)** for AI agents, and full video CLI (`new`, `info`, `probe`, `catalogue`, `capcut-import`, `srt`, `render-frame`, `export`). Links **zero** X11/Wayland/Vulkan/GUI libraries.
- **`hvideo_ui`** (`ui/`) — Native GPU desktop video editor built on PoraUI (`poraui`) with real-time 30fps playback, synchronized `ffplay` audio playback, live GPU-composited preview monitor (`ui_debug.Wish`), direct drag-on-canvas transform & drag-on-ruler scrubbing, multi-track timeline, 169 searchable Concat effects/filters/transitions/audio FX, `.cube` 3D LUTs, masks, chroma key, keyframes, styled bitmap titles, animated word-by-word captions, vector stickers, AI Director (transcript cutting, filler removal, auto-transcribe, beat-cut, 9:16 Auto-Shorts, offline TTS voiceover), CapCut project import, project templates, Light/Dark themes, headless `poraui.capture` scenes, and hostless `poraui.scene.Harness` tests.

## Architecture

One-way pure Blood library stack in `lib/` (tracked via `lib.own`):
- **`lib/video_core`** — Exact rational time (`Rational`), NTSC/PAL/cinema `FrameRate`, SMPTE timecode & SRT timestamps, `Transform2D`, `BlendMode`, `ColorGrade`, `ClipMask`, `ChromaKey`, `SpeedRampPoint`, `StickerKind`, `WordStyle`, `Easing`, and keyframe interpolation.
- **`lib/video_effects`** — Complete **169-effect** Concat catalogue (57 filters, 47 visual effects, 29 transitions, 25 audio FX, 6 clip animations), `.cube` 3D LUT parser & trilinear sampler + cinema LUT presets, 8 Text Style presets, FFmpeg `-vf`/`-af` chain compiler, and SubRip `.srt` parser/serializer.
- **`lib/video_doc`** — Immutable project model (`Project`, `Track`, `Clip`, `MediaAsset`, `TranscriptWord`, `Marker`), full validated `EditCommand` engine (split, Q/W trim, copy/paste, ripple delete, keyframes, masks, chroma key, LUTs, stickers, beat-cut, auto-shorts), undo/redo `History`, 5 built-in project templates, **CapCut `draft_content.json` importer**, and `.bvideo` JSON persistence.
- **`lib/video_render`** — Pure Blood RGBA software compositor with Transform2D, animated keyframes, spatial masks (rect/circle/linear + feather/invert), green-screen chroma key, 3D `.cube` LUT lookup, color grading, blend modes, transitions, crisp 5×7 bitmap styled Titles, word-by-word Karaoke/Highlight/Pop Captions, vector Stickers, Safe-Area Guides (`S`), and binary PPM export.
- **`lib/video_media`** — `ffprobe` media inspection, multi-clip FFmpeg `filter_complex` H.264/HEVC/AV1/ProRes 4K export compiler, live RGBA frame decoder, audio waveform peak extractor, BPM beat estimator, offline TTS voiceover generator, and speech segmenter.
- **`lib/video_engine`** — High-level `Session` managing playhead snapping, cut navigation, split-at-playhead, SRT import/export, CapCut file loading, and `.bvideo` file I/O.

## Build, Test, and Install

```bash
make gen          # mirror shared libs and generate server/gen/* from services/blood_video_director/
make check        # type-check, gen-check, lint, and all unit/RPC/harness tests
make test-libs    # run unit tests for all 6 pure Blood video libraries
make test-server  # run headless OSchema RPC server tests
make test-app     # run hostless PoraUI harness tests for hvideo_ui
make install      # build and install both hvideo (headless) and hvideo_ui (desktop) into ~/hero/bin
make snap         # capture and verify 16 dark/light headless PNG scenes in target/snaps/
make ui-run       # launch the native GPU desktop Blood Video Director window
```

## Quick Headless CLI & MCP Examples

```bash
# Run headless OSchema binary RPC daemon
hvideo --server

# Run stdio MCP JSON-RPC 2.0 server for AI agents (Concat --mcp parity)
hvideo --mcp

# CLI workflows
hvideo new demo.bvideo --demo
hvideo info demo.bvideo
hvideo catalogue glitch
hvideo capcut-import draft_content.json imported.bvideo
hvideo srt demo.bvideo
hvideo render-frame demo.bvideo frame.ppm --ms 1500
hvideo export demo.bvideo out.mp4 --dry-run
```
