# Commands

**`hvideo` makes, reads and exports a project from the command line.** A project is a text file that ends in `.bvideo`. It holds the list of edits, and not the video itself.

```bash
hvideo new demo.bvideo --demo                # an example to try
hvideo info demo.bvideo                      # what is in it
hvideo srt demo.bvideo > demo.srt            # its captions, as a file
hvideo catalogue glitch                      # look for an effect
hvideo export demo.bvideo out.mp4 --dry-run  # show the ffmpeg command, and write nothing
```

<!-- mdbooklet:avoid-break-start -->
| Command | What it does |
|---|---|
| `hvideo new OUT.bvideo` | makes an empty project. `--title NAME` names it, `--demo` fills it with the example |
| `hvideo info PROJECT` | the size, the length, the tracks and the clips. `--json` for a script |
| `hvideo probe FILE` | what kind of video or sound a file is |
| `hvideo catalogue WORD` | looks in the 169 effects. Without a word it shows all |
| `hvideo capcut-import DRAFT.json OUT.bvideo` | makes a project from one of CapCut |
| `hvideo srt PROJECT` | prints the captions |
| `hvideo render-frame PROJECT OUT.ppm` | one picture, as the window draws it. `--ms 1500` says at which moment |
| `hvideo export PROJECT OUT.mp4` | writes the video, with the size of the project, as H.264. `--dry-run` only shows how |
<!-- mdbooklet:avoid-break-end -->

**The example cannot be exported**, because its video files do not exist. Use `--dry-run` with it.

## The service

`hvideo` can also run as a service, for other apps. The window does not need it.

| Command | What it does |
|---|---|
| `hvideo --start`, `--stop`, `--restart` | starts it, stops it, or both |
| `hvideo --status` | does it run? |
| `hvideo --logs -n 50` | the last 50 lines that it wrote |
| `hvideo --version` | which version it is |
| `hvideo --help` | all commands |
