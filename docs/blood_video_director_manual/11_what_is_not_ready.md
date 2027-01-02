# What is not ready

**The window shows more than the exported file has, and it cannot save your work.** Keep this in mind before you put an evening into a film.

## Saving

- **The window has no way to save a project.** When you close it, your edits are gone. Export before you close.
- It can open a project that `hvideo` made.

## What is in the exported file

| What you did | In the file |
|---|---|
| Your clips, one after the other | yes, each from its beginning to its end, in the order in which you added them |
| Exposure, contrast, saturation, warm or cold, vignette | yes |
| Filters and effects that `ffmpeg` has too | yes |
| Speed, and green screen | only when there is one clip |
| Sound of the clip itself | only when there is one clip |
| Music, spoken text, loudness, silent, sound effects | no |
| Cuts, trims and gaps | no. A clip that you split is there twice |
| Titles, captions and stickers | no |
| Transitions | no |
| Position, scale, opacity, blend, masks, LUT and tint | no |
| Stabilise, and AI Background Cutout | no |
| A picture, such as a PNG | only for a moment, and not for the time on the timeline |

For captions there is another way: `hvideo srt` prints those of a project file, and most players can show such a file.

## The AI Director

- **Auto-Transcribe** does not hear your video. It puts example words in the list.
- Words that you cut are only marked. The video is not cut.
- **Beat Cut** always uses 120 BPM.
- **AI Background Cutout** does not recognise a person.
- There is no spoken voice on Linux. On a Mac its clip is always 4 seconds long on the timeline.

## Other things

- You cannot load a LUT file of your own in the window. There are three to choose from.
- **Stabilise** does nothing yet.
- New projects always have 30 pictures a second.
- An AI agent cannot work on your project yet. `hvideo --mcp` is there for that, but it knows only the example.
- Open projects of the service stay open over a stop. Only what you could undo is gone then.
