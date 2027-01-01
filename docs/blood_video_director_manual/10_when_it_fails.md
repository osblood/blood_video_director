# When it fails

**Look for what you see in the left column.**

| What you see | What to do |
|---|---|
| "FFmpeg export failed" | install `ffmpeg`. Then look whether the folder of the new file exists, and whether you may write there |
| The export went well, and you do not find the file | you gave only a name. It is in the folder from which the app was started. Write the whole path |
| The new video shows a test picture with a tone | the app found none of your video files. This happens with the example and with the templates, and when you moved your files |
| The new video has no sound | this is so with two clips or more: see [What is not ready](11_what_is_not_ready.md) |
| A clip is in the new video twice | you split it. The file then has the whole clip for each part |
| Titles, captions or cuts are not in the new video | they are not in the file yet |
| The window stands still | it is exporting. Wait |
| No sound when you play | install `ffplay`. It comes with `ffmpeg` |
| You see drawn pictures in place of your video | `ffmpeg` is not there, or the file was moved |
| "Edit Refused" | the track is locked. Press the lock beside it |
| "Cannot Split" | go to a moment inside the chosen clip, and not at its edge |
| "TTS Unavailable" | a spoken text needs a Mac and `ffmpeg` |
| "Cannot read folder" | you may not read that folder. Choose another, or write the path of the file |
| "CapCut Import Failed" | choose the file `draft_content.json` of the project |
| "Could not open", and the example is there | the project file is not there or is damaged. `hvideo info FILE` says more |
| Your work is gone after closing | the window cannot save yet |
| `hvideo probe` fails | install `ffprobe`. It comes with `ffmpeg` |
