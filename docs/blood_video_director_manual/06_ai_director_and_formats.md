# AI Director, templates and export

**The AI Director has five helpers, and only some of them do the real work yet.** This page says of each what it does today.

## AI Director

Press the button with the speech bubble, at the far left.

<!-- mdbooklet:image width="100%" align="center" caption="The AI Director: helpers at the top, and the spoken words below." -->
![The AI Director](./img/transcript_dark.png)

| Button | What it does today |
|---|---|
| **9:16 Shorts** | makes the picture upright, makes the clips larger to fill it, and sets the captions to Karaoke |
| **Beat Cut** | puts the cuts on the beat of 120 BPM. It does not listen to your music |
| **Auto-Transcribe Speech** | puts example words in the list. It does not hear what is said |
| **Cut All Filler Words** | marks words such as *um* as cut, in the list only. The video stays as it is |
| **Generate Voiceover WAV** | a Mac says your text, and the sound comes on the track A1. There is no voice on Linux |

Click a word in the list to mark it as cut. Click it again to bring it back.

<!-- mdbooklet:image width="100%" align="center" caption="The same screen, light." -->
![The AI Director, light](./img/transcript_light.png)

## Templates

Press the last button at the far left. There are five examples: a launch film, an upright short, a part of a podcast, a film on a beat, and a lesson. **Load Template** opens one. The clips in it are examples without a real file.

**A template takes the place of what you have open.**

## Projects of CapCut

Press **Import** and choose the file `draft_content.json` of a CapCut project. Or make a project file of it:

```bash
hvideo capcut-import draft_content.json holiday.bvideo
```

It takes over the clips, the sound, the texts, the speed and how loud each is.

## Export

Press **Export**, or Cmd+E.

<!-- mdbooklet:image width="100%" align="center" caption="Export, with the command for ffmpeg at the bottom." -->
![The export window](./img/export_modal_dark.png)

| Choice | What there is |
|---|---|
| Size | 720p and 1080p at 30 pictures a second, 1080p and 4K at 60 |
| Kind | H.264, which plays everywhere. HEVC and AV1 make smaller files. ProRes is for more editing |

**Always write the whole path of the new file.** A name alone goes to the folder from which the app was started. A file that is there already is written over.
