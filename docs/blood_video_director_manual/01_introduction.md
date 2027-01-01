# What Blood Video Director is

**With Blood Video Director you put short videos together on your own machine.** There is no account, no watermark and no upload.

> **Part of Hero OS.** [Hero OS](https://bloodos.twin.tf/hero-os/) is all our apps together: one place to work for people and agents, on a machine that is yours. `hvideo` is one of them.

> **Read this before you begin.** The window shows more than the file that you get. Titles, captions, cuts and music are not in the exported video yet, and the window cannot save your project. The page [What is not ready](11_what_is_not_ready.md) has the whole list.

## Why we made it

You have three clips of a holiday on your phone, and you want one short video of them, with the same colours. For that you should not have to send your family to somebody else's computer, or make an account, or find a name over the picture that is not yours. So this app works with the files on your own disk, and everything that it makes stays there.

It must also be possible without the window. A script can then look what is in a project, take the captions out, or export it.

It is a port of [Concat](https://github.com/jub0t/concat), which is open source. We thank its makers. Ours is written in Blood, the language of our apps.

## What it does

| You can | With |
|---|---|
| put clips, titles, captions and sound on tracks | [the timeline](04_editing_and_timeline.md) |
| use 169 effects, filters and transitions, and search in them | [the list of effects](05_effects_color_and_titles.md) |
| change the colours, with two instruments beside them | [the colour settings](05_effects_color_and_titles.md) |
| add titles in eight styles, captions in six, and stickers | [titles and captions](05_effects_color_and_titles.md) |
| begin with one of five templates | [templates](06_ai_director_and_formats.md) |
| open a project of CapCut | [Import](06_ai_director_and_formats.md) |
| make one new video of your clips | [Export](06_ai_director_and_formats.md) |

At the left are your files and the effects. In the middle is the picture. At the right are the settings of the clip that you chose. The timeline is at the bottom.

<!-- mdbooklet:image width="100%" align="center" caption="The editor, dark." -->
![The editor, dark](./img/editor_dark.png)

The button with the sun or the moon changes between light and dark. The other windows of Blood OS follow.

<!-- mdbooklet:image width="100%" align="center" caption="The same window, light." -->
![The editor, light](./img/editor_light.png)

## How it fits together

<!-- mdbooklet:image width="100%" align="center" caption="The app keeps a list of your edits. ffmpeg makes the new video from it" -->
![You, the two apps, the list of edits, ffmpeg and your files](svg/parts.svg)

1. There are two apps. `hvideo_ui` is the window. `hvideo` works from the command line, for a script, and can run as a service for other apps. The window does not need it.
2. Both keep a list of what you did. Your own clips are never changed.
3. For the new video the app turns that list into one order for `ffmpeg`. That is a free program that you install beside ours. It reads your clips and writes the file.
4. In the window the app draws the picture itself, with everything in it. The order for `ffmpeg` does not hold everything yet. That is why the window shows more than the file.
5. A project is a `.bvideo` file: the list, as text. Your videos are not in it.

More in [How it works](09_how_it_works.md).

## What makes it different

- **Nothing leaves your computer.** There is no account and no upload.
- **Your clips stay as they are.** The app only notes what you did, and makes a new file.
- **A project is text.** A script can read it, and you can keep it in Git.
- **You see the order for `ffmpeg`** before you export. `hvideo export --dry-run` prints it, so that you can run or change it yourself.

Other video apps do more: what you see in them is also what you get. Here it is not so yet.

## How far it is

- **It works:** open your videos, play them, put them one after the other, change their colours, add filters, and export as H.264, HEVC, AV1 or ProRes.
- **Not in the file yet:** titles, captions, stickers, cuts, transitions and music. With two clips or more the file has no sound at all.
- **The window cannot save a project.** When you close it, your edits are gone. Export first.
- **It does not write down speech.** The button puts example words in the list.
- **An agent cannot work on your project yet.** `hvideo --mcp` is there for that, but it knows only the example.
- A spoken voice is made by a Mac. On Linux there is none.

All of it is in [What is not ready](11_what_is_not_ready.md).

## Where to go

| You want to | Read |
|---|---|
| install it | [Install and start](02_install_and_start.md) |
| make your first video | [Your first video](03_walkthrough.md) |
| cut and move | [The timeline](04_editing_and_timeline.md), [Keys](07_shortcuts.md) |
| use effects, colours and titles | [Effects, colour and titles](05_effects_color_and_titles.md) |
| use templates, CapCut or the AI Director, or export | [AI Director, templates and export](06_ai_director_and_formats.md) |
| write a script | [Commands](08_commands.md) |
| know why something goes wrong | [When it fails](10_when_it_fails.md), [What is not ready](11_what_is_not_ready.md) |
