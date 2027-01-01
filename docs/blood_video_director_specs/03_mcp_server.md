# The MCP server

**`hvideo --mcp` speaks JSON-RPC 2.0 over stdio with an AI agent, for now only about the demo project in memory.**

## Connect a client

```json
{
  "mcpServers": {
    "blood_video_director": {
      "command": "hvideo",
      "args": ["--mcp"]
    }
  }
}
```

When the client does not find `hvideo`, give the whole path of the program file in `~/hero/bin`.

The methods are `initialize` (`protocolVersion: 2025-11-25`), `ping`, `tools/list` and `tools/call`.

## Tools

| Tool Name | Purpose |
|---|---|
| `timeline_read` | Read tracks, clips, playhead, markers, and active duration |
| `effects_list` | Search the 169-effect catalogue by name or category |
| `clip_split` | Split a clip cleanly at a frame-accurate rational timestamp |
| `transcript_cut_fillers` | Remove `um`/`uh` filler words and tighten dialogue gaps |
| `cut_to_beat` | Align clip edit points to detected audio beat transients |
| `auto_shorts` | Reframe a 16:9 edit into a 9:16 vertical Short with Karaoke captions |
| `captions_export_srt` | Export project captions as `.srt` text |

## Gaps

- It works on the demo project. There is no tool to open a project of a person.
- It reads its input to the end before it answers. A client that waits for the answer to `initialize` waits forever.
- Every answer has the id 1.
- `clip_split` reads back a summary, and splits nothing that is kept.
