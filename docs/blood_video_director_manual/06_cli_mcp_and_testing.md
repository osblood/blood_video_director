# Headless CLI, MCP Agent Server, and Testing

`hvideo` runs completely headlessly with zero windowing or GPU dependencies, making it suitable for Linux servers, CI pipelines, Hero services, and AI agents.

## Headless CLI Reference (`hvideo`)

| Command | Purpose |
|---|---|
| `hvideo --server [NAME]` | Start the OSchema binary RPC daemon (default service `blood_video_director`) |
| `hvideo --start \| --stop \| --restart \| --status \| --logs` | Manage daemon lifecycle via `hero_proc` |
| `hvideo --meta` | Print embedded OSchema, service manifest, and build commit metadata as JSON |
| `hvideo --mcp` | Start the built-in stdio MCP JSON-RPC 2.0 server (`concat --mcp` parity) |
| `hvideo new <OUT.bvideo> [--demo]` | Create a blank or studio demo `.bvideo` project file |
| `hvideo info <PROJECT.bvideo> [--json]` | Inspect resolution, frame rate, duration, tracks, and clips |
| `hvideo probe <MEDIA_FILE>` | Probe any local video or audio file via `ffprobe` |
| `hvideo catalogue [QUERY]` | Search all 169 built-in Concat effects, filters, transitions, and audio FX |
| `hvideo capcut-import <DRAFT.json> <OUT.bvideo>` | Convert a CapCut `draft_content.json` into a `.bvideo` project |
| `hvideo srt <PROJECT.bvideo>` | Export the project's caption track as SubRip (`.srt`) |
| `hvideo render-frame <IN.bvideo> <OUT.ppm> [--ms N]` | Composite a software preview frame at timestamp `N` ms |
| `hvideo export <IN.bvideo> <OUT.mp4> [--dry-run]` | Plan or execute a multi-clip FFmpeg export |

## Built-In MCP Server for AI Agents (`hvideo --mcp`)

Connect Claude Code, Claude Desktop, or any MCP client directly to `hvideo --mcp`:

```json
{
  "mcpServers": {
    "blood_video_director": {
      "command": "/Users/you/hero/bin/hvideo",
      "args": ["--mcp"]
    }
  }
}
```

Supported JSON-RPC 2.0 methods: `initialize` (`protocolVersion: 2025-11-25`), `ping`, `tools/list`, and `tools/call` (`timeline_read`, `effects_list`, `clip_split`, `transcript_cut_fillers`, `cut_to_beat`, `auto_shorts`, `captions_export_srt`).

## Build & 3-Layer Verification

Blood Video Director uses the standard Hero Blood `Makefile` paired with `repo.mk`:

| Target | What It Verifies |
|---|---|
| `make check` | Generates OSchema bindings (`make gen`), validates `gen-check` + `libs-check`, runs `blood lint` (0 warnings), runs unit tests, and runs `blood check` |
| `make test-libs` | Runs guarded unit tests across all 6 pure Blood libraries (`video_core` through `video_engine`) |
| `make test-server` | Runs in-memory OSchema RPC workflow tests against `ProjectApi`, `TimelineApi`, and `SystemApi` |
| `make test-app` | Runs hostless `poraui.scene.Harness` UI interaction tests (Play/Pause playback advance, split/undo/theme, AI Director beat-cut & 9:16 Shorts, Export modal) |
| `make snap` | Renders and verifies 16 full-resolution (`1280×820`) headless GPU PNG captures across 8 scenes in both Dark and Light `.Poracode` themes |
| `make docs-build` | Compiles this manual into PDF and standalone interactive HTML ebook with `hdocs --strict` |
