# CLI Subcommands & MCP Tools

## Headless CLI (`hvideo`)

| Command | Arguments | Description |
|---|---|---|
| `hvideo new` | `<OUT.bvideo> [--demo]` | Create a blank or demo `.bvideo` project |
| `hvideo info` | `<IN.bvideo> [--json]` | Print resolution, rational FPS, duration, tracks, and clip counts |
| `hvideo probe` | `<MEDIA_FILE>` | Inspect any video/audio file via `ffprobe` |
| `hvideo catalogue` | `[QUERY]` | Search all 169 built-in Concat effects, transitions, and audio FX |
| `hvideo capcut-import` | `<DRAFT.json> <OUT.bvideo>` | Import a CapCut `draft_content.json` project |
| `hvideo srt` | `<IN.bvideo>` | Export timed captions as SubRip (`.srt`) |
| `hvideo render-frame` | `<IN.bvideo> <OUT.ppm> [--ms N]` | Render a composited frame at timestamp `N` ms |
| `hvideo export` | `<IN.bvideo> <OUT.mp4> [--dry-run]` | Plan or run multi-clip FFmpeg `filter_complex` export |

## Built-In MCP Agent Tools (`hvideo --mcp`)

| Tool Name | Purpose |
|---|---|
| `timeline_read` | Read tracks, clips, playhead, markers, and active duration |
| `effects_list` | Search the 169-effect catalogue by name or category |
| `clip_split` | Split a clip cleanly at a frame-accurate rational timestamp |
| `transcript_cut_fillers` | Remove `um`/`uh` filler words and tighten dialogue gaps |
| `cut_to_beat` | Align clip edit points to detected audio beat transients |
| `auto_shorts` | Reframe a 16:9 edit into a 9:16 vertical Short with Karaoke captions |
| `captions_export_srt` | Export project captions as `.srt` text |
