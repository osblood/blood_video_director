# Five-Minute Walkthrough: Cut, Grade, Caption & Export

This guided walkthrough takes you from opening `hvideo_ui` to cutting a multi-track timeline, applying a film grade and 169-effect stack, cleaning transcript filler words, and exporting a 4K MP4.

## Step 1 — Create or Open a Project

Launch `hvideo_ui` from `~/hero/bin/hvideo_ui`. Click **New** (`⌘N`) to choose a project preset (`16:9 YouTube 4K`, `9:16 Vertical Shorts`, `1:1 Square`, or `Cinema 24fps`) or load the built-in studio demo sequence directly from the Media Bin.

<!-- mdbooklet:image width="100%" align="center" caption="New Project dialog with aspect ratio, frame rate, and starter template selection." -->
![New Project Modal](./img/new_modal_dark.png)

## Step 2 — Trim & Split on the Filmstrip Timeline

Scrub the hairline monitor scrubber or drag the timeline ruler playhead directly to any cut point. Press **`S`** (or click **Split**) to slice the active clip with exact rational frame timing, **`Space`** to preview real-time 30 fps playback with synchronized `ffplay` audio, and **`⌘Z` / `⇧⌘Z`** for instant 64-step undo/redo.

## Step 3 — Stack Concat Effects & Grade Color

Open the **Effects** inspector tab to search all 169 built-in Concat filters, transitions, audio FX, and animations. Then switch to **Color** to dial in exposure, contrast, saturation, temperature, 3D `.cube` LUTs, and spatial masks while watching the live Phosphor-Green Luma Waveform and YUV Vectorscope.

<!-- mdbooklet:image width="100%" align="center" caption="Concat 169-effect catalogue and live stack controls in Light studio theme." -->
![Effects Inspector in Light Theme](./img/effects_light.png)

<!-- mdbooklet:image width="100%" align="center" caption="Color grading panel with 3D LUTs and live broadcast scopes in Light theme." -->
![Color Grading in Light Theme](./img/color_light.png)

## Step 4 — Edit Like a Document with AI Director

Switch to the **Transcript** tab to cut video by toggling spoken words directly, click **Strip Fillers** (`um`, `uh`) to tighten pacing automatically, click **Cut to Beat** to snap cuts to 120 BPM transients, or click **Auto 9:16 Shorts** to reframe with animated Karaoke captions.

<!-- mdbooklet:image width="100%" align="center" caption="Document-style transcript cutting and AI Director actions in Light theme." -->
![Transcript and AI Director in Light Theme](./img/transcript_light.png)

## Step 5 — Export to 4K MP4, ProRes, or SRT

Press **`⌘E`** (or click **Export**) to open the FFmpeg export modal, choose your codec (`H.264`, `HEVC 10-bit`, `AV1`, `ProRes`) and resolution (`1080p` / `4K`), and render your full multi-clip `filter_complex` timeline.

<!-- mdbooklet:image width="100%" align="center" caption="4K FFmpeg export modal supporting H.264, HEVC, AV1, ProRes, and SRT sidecar subtitles." -->
![Export Modal in Light Theme](./img/export_modal_light.png)
