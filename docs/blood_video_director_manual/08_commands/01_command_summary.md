# Command, MCP & Shortcut Reference Overview

Blood Video Director exposes every editing, color grading, AI Director, and export operation across three synchronized interfaces: the **`hvideo`** CLI, the built-in **`hvideo --mcp`** JSON-RPC 2.0 agent server, and **`hvideo_ui`** desktop keyboard shortcuts.

| Interface | Invocation | Best For |
|---|---|---|
| Headless CLI | `hvideo <subcommand> ...` | Batch pipelines, CI checks, CapCut migration, and headless FFmpeg renders |
| MCP Agent Server | `hvideo --mcp` | Driving timeline edits, transcript cutting, and Shorts creation from AI agents |
| OSchema Binary RPC | `hvideo --server` | Calling `project`, `timeline`, `export`, and `system` domains over `rpc_bin.sock` |
| Desktop Studio | `hvideo_ui [project.bvideo]` | Interactive timeline cutting, live scopes, and real-time 30 fps review |
