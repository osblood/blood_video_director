# How it works

**The app never changes your files: it keeps a list of what you did, and `ffmpeg` makes a new file from it.**

![Your files, the list of edits, and the new video](svg/01_how_it_works.svg)

1. **Import.** The app notes where your file is, how long it is and how large. It makes no copy. So do not move or delete the file while you work with it.
2. **Edit.** Each thing that you do is one line in the list. That is why you can go back 64 steps.
3. **Export.** The app turns the list into one command for `ffmpeg`, and `ffmpeg` writes the new file. You can read that command in the export window.

## Why the window shows more than the file

There are two ways to make a picture. In the window the app draws it itself, with the titles, the masks and everything else. For the file, `ffmpeg` has to do the same work, and our app does not yet tell it everything. So what you see is further than what you get. We list the difference in [What is not ready](11_what_is_not_ready.md).

## What a project is

A project, such as `holiday.bvideo`, is the list of edits as text. It is small, and your videos are not in it. When you take it to another computer, take the videos too.

Today only the command `hvideo` makes a project file. The window can open one, and cannot save it.

## What leaves your computer

Nothing. The app works with files on your own disk.

Who wants to know more, such as the packages, the methods of the service and the tests, finds it in the book *Blood Video Director Specifications*.
