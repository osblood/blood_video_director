# AI Director, CapCut Import, and 4K FFmpeg Export

Blood Video Director brings Concat's signature AI-assisted workflows and multi-format compatibility into a single offline desktop and headless workflow.

## AI Director & Document-Style Transcript Editing

Select the **AI Director (`MessageSquare`)** icon on the left navigation rail to access all automated editing tools:

- **Edit Video Like a Document:** Click any word in the synced transcript stream to cut or restore it, or click **Cut All Filler Words** to remove flagged filler words (`um`, `uh`) in one atomic undoable step.
- **Auto-Transcribe Speech:** Runs local speech segmentation (`ffmpeg silencedetect`) over the active video/audio clip to populate timestamped transcript words.
- **9:16 Auto-Shorts:** Automatically reframes the timeline canvas to `1080×1920` vertical aspect ratio, scales footage to fill the vertical frame, and switches captions to animated **Karaoke** styling.
- **Cut to the Beat (120 BPM):** Snaps video clip cuts onto musical beat bars and drops beat markers across the timeline.
- **Offline Text-to-Speech Voiceover:** Type narration text and click **Generate Voiceover WAV** to synthesize a local 48 kHz stereo voiceover clip (`say` + `ffmpeg`), extract its PCM audio waveform, and place it directly onto track `A1`.

<!-- mdbooklet:image width="100%" align="center" caption="AI Director & Script drawer showing 9:16 Shorts, Beat Cut, Auto-Transcribe, local Text-to-Speech Voiceover, and Document Transcript filler-word cutting." -->
![AI Director and Transcript Panel](./img/transcript_dark.png)

## Project Templates & CapCut Import

- **5 Built-In Project Templates (`LayoutGrid` rail icon):** `Launch Reel — 4K Cut (16:9)`, `Viral Short / TikTok (9:16)`, `Podcast Highlight Clip (1:1)`, `120 BPM Beat Montage (16:9)`, and `YouTube Tutorial (16:9)`.
- **CapCut `draft_content.json` Importer:** Open any CapCut project JSON via **Import** in the desktop app, `hvideo capcut-import <draft_content.json> <out.bvideo>` on the CLI, or the `capcut_import` RPC method. Microsecond timestamps, video/audio/text materials, tracks, speed, and volume map directly into native `.bvideo` projects.

## Multi-Clip FFmpeg Export (Up to 4K 60fps)

Click **Export** (`Cmd+E`) to choose output path, resolution/FPS preset (`720p 30`, `1080p 30`, `1080p 60`, `4K 60`), and video codec (`H.264`, `HEVC 10-bit`, `AV1`, `Apple ProRes 422`). The modal displays the exact compiled `ffmpeg` command—including multi-clip `filter_complex` concatenation, scale/pad, speed, color grades, chroma key, and enabled effects—before writing the final playable file to disk.

<!-- mdbooklet:image width="100%" align="center" caption="FFmpeg Export modal with resolution/FPS presets, H.264/HEVC/AV1/ProRes codec selection, and live compiled command preview." -->
![FFmpeg Export Modal](./img/export_modal_dark.png)
