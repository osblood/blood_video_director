# Editing, Timeline, and Canvas Controls

Blood Video Director provides a frame-accurate multi-track timeline paired with direct manipulation on both the preview monitor and the time ruler.

## Multi-Track Timeline

Projects support unlimited tracks across five semantic kinds, each distinguished by a colored 3px left accent stripe and soft tinted glass surface on its clip cards:

| Track Kind | Badge | Accent Stripe | Typical Content |
|---|---|---|---|
| **Title** | `T` | Amber | Styled title plates, lower-thirds, vector stickers |
| **Video** | `V` | Indigo | Primary footage, B-roll, images, transitions |
| **Caption** | `C` | Violet | Synced word-by-word captions (SRT-exportable) |
| **Audio** | `A` | Emerald | Music beds, sound effects, TTS voiceovers |
| **Adjustment** | `FX` | Slate | Shared look/filter spans |

Each track header exposes **Mute (`M`)** and **Lock (`L`)** toggles; locked tracks refuse edits safely without mutating the document.

## Direct Manipulation & Playback

- **Live 30fps Playback:** Press **`Space`** or click **Play** in the transport bar to play continuously across clips, transitions, titles, and animated captions. When playing imported local audio or video files, `ffplay` automatically streams synchronized audio.
- **Drag-on-Ruler Scrubbing:** Drag horizontally anywhere across the timeline ruler—or drag the **Playhead (s)** slider directly under the monitor—to scrub smoothly to any timestamp.
- **Drag-on-Canvas Positioning:** Click and drag directly on the video preview monitor to reposition the selected video clip, title plate, or sticker (`Transform2D.x`, `Transform2D.y`) in real time. Toggle **Guides (`S`)** in the header to display broadcast 10% safe-area margins and center crosshairs.
- **Magnetic & Snapping Modes:** Toggle **Magnetic** to automatically close gaps on delete/trim, and **Snap (`N`)** to align playhead seeks onto exact frame boundaries.
- **Keyframes & Speed:** In the **Video** inspector tab, record animated keyframes at the current playhead (`+Op`, `+Scale`, `+Pos`, `Clear`), switch playback speed (`0.5×`, `1.0×`, `1.25×`, `2.0×`) via the segmented control, or toggle **Reverse** and **Freeze (`F`)**.

## Keyboard Shortcuts

Blood Video Director follows Concat's desktop shortcut layout (on macOS, `Cmd` replaces `Ctrl`). Single-key shortcuts automatically yield while typing inside text inputs.

<!-- mdbooklet:image width="100%" align="center" caption="Built-in Keyboard Shortcuts modal matching Concat's NLE keybindings." -->
![Keyboard Shortcuts Reference](./img/shortcuts_modal_dark.png)

<!-- mdbooklet:avoid-break-start -->
| Shortcut | Action |
|---|---|
| `Space` | Play / Pause real-time preview |
| `Left` / `Right` | Step 1 frame backward / forward |
| `Up` / `Down` | Jump to previous / next clip cut boundary |
| `Home` / `End` | Jump to start / end of timeline |
| `Q` / `W` | Trim clip left / right directly to playhead |
| `Cmd+B` / `B` | Split clip at playhead / Toggle Razor split tool |
| `F` / `M` / `N` / `S` | Freeze frame / Mute clip / Toggle Snap / Toggle Safe Guides |
| `Cmd+C` / `Cmd+V` / `Cmd+D` | Copy / Paste at playhead / Duplicate selected clip |
| `Delete` / `Shift+Backspace` | Delete / Ripple delete selected clip |
| `Cmd+Z` / `Cmd+Shift+Z` | Undo / Redo (64-step history) |
| `Cmd+I` / `Cmd+E` | Open Import Media modal / Open FFmpeg Export modal |
<!-- mdbooklet:avoid-break-end -->
