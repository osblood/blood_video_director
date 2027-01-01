# Install and start

**You build both apps from the source with `make install`, and then you start `hvideo_ui`.** You also need `ffmpeg`.

## Install

You need Linux or macOS, and the folder `blood_video_director` with `blood_lib` and `blood_oschema` beside it.

```bash
cd ~/hero/code/blood_video_director
make setup         # looks what is missing, such as Blood itself, and installs it
make install       # builds both apps and puts them in ~/hero/bin
```

Install `ffmpeg` in the usual way of your computer. Three commands come with it:

| Command | Used for |
|---|---|
| `ffmpeg` | shows the pictures of your clips, and writes the new video |
| `ffprobe` | finds out how long and how large a file is |
| `ffplay` | lets you hear the sound |

## Start

```bash
hvideo_ui                     # opens with an example
hvideo_ui holiday.bvideo      # opens a project
hvideo --help                 # all commands
```

If your computer does not find `hvideo_ui`, use the whole path: `~/hero/bin/hvideo_ui`.

The example that opens is called *Launch Reel*. Its video files do not exist, so you see drawn pictures in their place. It is there to try the buttons.
