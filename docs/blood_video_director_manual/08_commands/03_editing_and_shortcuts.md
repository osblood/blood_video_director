# Desktop Keyboard Shortcuts & Capture Scenes

## Keyboard Shortcuts (`hvideo_ui`)

| Shortcut | Action |
|---|---|
| `Space` | Play / Pause 30 fps monitor playback and synchronized `ffplay` audio |
| `S` | Split selected clip at the current playhead frame |
| `J` / `K` / `L` | Step backward, pause, or step forward along the timeline |
| `←` / `→` | Nudge playhead by ±1 exact rational frame |
| `⌘N` | Open New Project dialog |
| `⌘E` | Open 4K FFmpeg Export modal |
| `⌘Z` / `⇧⌘Z` | Undo / Redo across the 64-step immutable `History` stack |
| `?` | Open Keyboard Shortcuts overlay |
| `Escape` | Close active modal or popover |

## Deterministic Headless Capture Scenes (`--scene`)

Run `target/hvideo_ui --scene <NAME> --theme dark|light --size 1280x820 --snap <OUT.png>` for any built-in scene: `editor`, `empty`, `effects`, `transcript`, `color`, `export_modal`, `new_modal`, or `shortcuts_modal`.
