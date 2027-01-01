# Blood Video Director

**Blood Video Director** (`blood_video_director`) is a local-first, frame-accurate non-linear video editor and headless video processing service written in pure Blood (`0.0.29`), ported from [Concat](https://github.com/jub0t/concat) and built natively on **PoraUI / BloodHeroUI** (`poraui`).

> **Part of Hero OS.** [Hero OS](https://bloodos.twin.tf/hero-os/) is all our apps together: one place to work for people and agents, on a machine that is yours. `hvideo` is one of them.

Everything runs locally on your machine with no watermark, no account, and no cloud subscription. The repository ships two cleanly separated binaries following Hero's one-binary architecture:

| Binary | Package | Role |
|---|---|---|
| **`hvideo`** | `server/` (`video_server`) | 100% headless OSchema binary RPC daemon (`--server`), built-in stdio MCP agent server (`--mcp`), and scriptable video editing CLI (`new`, `info`, `probe`, `catalogue`, `capcut-import`, `srt`, `render-frame`, `export`). Links zero GUI/GPU libraries. |
| **`hvideo_ui`** | `ui/` (`hvideo_ui`) | Native GPU desktop video editor built on PoraUI (`ThemeDocument` 4px broadcast studio theme) with 2-column Media Bin thumbnails, tiled filmstrips, audio waveforms, live Luma/Vectorscope scopes, Stereo VU meter, real-time 30fps playback, synchronized `ffplay` audio, 169 Concat effects, 3D `.cube` LUTs, masks, keyframes, AI Director, and Dark/Light themes. |

<!-- mdbooklet:image width="100%" align="center" caption="Blood Video Director (hvideo_ui) in Dark Studio theme: 2-column Media Bin thumbnails, edge-to-edge 16:9 GPU monitor, hairline scrubber, underlined PoraUI inspector, filmstrip timeline with continuous playhead needle, audio waveforms, and Stereo VU meter." -->
![Blood Video Director Dark Studio](./img/editor_dark.png)

## Key Capabilities

- **Exact rational timing:** All frame rates (`23.976`, `24`, `25`, `29.97`, `30`, `50`, `59.94`, `60 fps`) use exact integer `Rational` arithmetic (`705,600,000` ticks/sec) with zero floating-point drift.
- **Complete 169-effect Concat catalogue:** 57 color/film filters, 47 visual effects, 29 clip transitions, 25 audio effects, and 6 clip animations, searchable live in the UI and CLI.
- **Non-destructive editing & history:** Every edit is a validated `EditCommand` committed through an immutable undo/redo `History` stack and persisted in `.bvideo` JSON project files.
- **AI Director & document-style transcript cutting:** Cut video by toggling transcript words, strip filler words (`um`, `uh`) in one click, reframe to 9:16 vertical Shorts with Karaoke captions, align clips to 120 BPM beats, and generate offline text-to-speech voiceovers.
- **Pro compositing & FFmpeg 4K export:** 3D `.cube` LUTs, spatial masks (Rectangle, Circle, Linear Split), green-screen Chroma Key, AI Background Cutout, animated Keyframes, styled bitmap Titles, word-by-word Captions, vector Stickers, CapCut `draft_content.json` import, and multi-clip FFmpeg `filter_complex` export (H.264, HEVC 10-bit, AV1, ProRes).

<!-- mdbooklet:image width="100%" align="center" caption="Blood Video Director in Light Studio theme showing full light-mode parity across Media Bin thumbnails, monitor controls, filmstrips, waveforms, and stereo VU meters." -->
![Blood Video Director Light Studio](./img/editor_light.png)

## Quick Start

Install both binaries into `~/hero/bin` and launch the desktop editor:

```bash
cd ~/hero/code/blood_video_director
make check       # generate bindings, lint, type-check, and run unit/RPC/UI tests
make install     # build and install both hvideo and hvideo_ui into ~/hero/bin
hvideo_ui        # open the native GPU desktop studio
```

To drive the headless engine from the command line or connect an AI agent over MCP:

```bash
hvideo new demo.bvideo --demo
hvideo info demo.bvideo
hvideo export demo.bvideo output.mp4 --dry-run
hvideo --mcp     # stdio JSON-RPC 2.0 MCP server for AI agents
```
