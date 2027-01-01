# Interfaces

**The same engine is reached in four ways: the command line, MCP over stdio, the binary RPC socket, and the window.** The commands and keys that a person uses are in the *Blood Video Director Manual*.

| Interface | Invocation | Best For |
|---|---|---|
| Headless CLI | `hvideo <subcommand> ...` | Batch pipelines, CI checks, CapCut migration, and headless FFmpeg renders |
| MCP Agent Server | `hvideo --mcp` | Driving timeline edits, transcript cutting, and Shorts creation from AI agents |
| OSchema Binary RPC | `hvideo --server` | Calling `project`, `timeline`, `export`, and `system` domains over `rpc_bin.sock` |
| Desktop Studio | `hvideo_ui [project.bvideo]` | Interactive timeline cutting, live scopes, and real-time 30 fps review |
