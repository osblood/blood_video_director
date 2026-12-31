# Blood Video Director (`blood_video_director` / `hvideo` + `hvideo_ui`)

**Native frame-accurate non-linear video editor and headless OSchema RPC video engine written in pure Blood (`0.0.28`), ported from [Concat](https://github.com/jub0t/concat) and built on [PoraUI / BloodHeroUI](https://porabuild.com/poraui).**

Two cleanly separated Hero binaries:
- **`hvideo`** (`server/`) — **100% headless** OSchema binary RPC daemon (`--server`, `--start`, `--stop`, `--restart`, `--status`, `--logs`, `--meta`, `--version`) + video editing CLI (`new`, `info`, `probe`, `catalogue`, `srt`, `render-frame`, `export`). Links **zero** X11/Wayland/Vulkan/GUI libraries.
- **`hvideo_ui`** (`ui/`) — Native GPU desktop video editor built on PoraUI (`poraui`) with live GPU-composited preview monitor (`ui_debug.Wish`), multi-track timeline, transcript editing, Light/Dark themes, headless `poraui.capture` PNG scenes, and hostless `poraui.scene.Harness` tests.

## Architecture

One-way pure Blood library stack in `lib/` (tracked via `lib.own`):
- **`lib/video_core`** — Exact rational time (`Rational`), NTSC/PAL/cinema `FrameRate`, SMPTE timecode & SRT timestamps, `Transform2D`, `BlendMode`, `ColorGrade`, `Easing`, and keyframe interpolation.
- **`lib/video_effects`** — Built-in Concat-inspired catalogue of 25 filters, visual effects, transitions, audio effects, and clip animations, FFmpeg `-vf`/`-af` chain compiler, and SubRip `.srt` parser/serializer.
- **`lib/video_doc`** — Immutable project model (`Project`, `Track`, `Clip`, `MediaAsset`, `TranscriptWord`, `Marker`), validated `EditCommand` engine, undo/redo `History`, and `.bvideo` JSON persistence.
- **`lib/video_render`** — Pure Blood RGBA software compositor with color grading, blend modes, transitions, title/caption overlays, and binary PPM export.
- **`lib/video_media`** — `ffprobe` media inspection and FFmpeg H.264 / HEVC / AV1 / ProRes 4K export pipeline compiler.
- **`lib/video_engine`** — High-level `Session` managing playhead snapping, cut navigation, split-at-playhead, SRT import/export, and `.bvideo` file I/O.

## Build, Test, and Install

```bash
make gen          # mirror shared libs and generate server/gen/* from services/blood_video_director/
make check        # type-check, gen-check, lint, and unit tests
make test-libs    # run unit tests for all 6 pure Blood video libraries
make test-server  # run headless OSchema RPC server tests
make test-app     # run hostless PoraUI harness tests for hvideo_ui
make install      # build and install both hvideo (headless) and hvideo_ui (desktop) into ~/hero/bin
make snap         # capture and verify 16 dark/light headless PNG scenes in target/snaps/
make ui-run       # launch the native GPU desktop Blood Video Director window
```

## Quick Headless CLI Examples

```bash
# Run headless OSchema binary RPC daemon
hvideo --server

# Create a studio demo project, inspect it, export captions, render a frame, and plan an FFmpeg export
hvideo new demo.bvideo --demo
hvideo info demo.bvideo
hvideo srt demo.bvideo
hvideo render-frame demo.bvideo frame.ppm --ms 1500
hvideo export demo.bvideo out.mp4 --dry-run
```
