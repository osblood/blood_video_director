# Building and testing

**`make check` is the gate: it makes the bindings, lints, checks types and runs the unit tests.**

## Targets

Blood Video Director uses the standard Hero Blood `Makefile` paired with `repo.mk`:

| Target | What It Verifies |
|---|---|
| `make check` | Generates OSchema bindings (`make gen`), validates `gen-check` + `libs-check`, runs `blood lint` (0 warnings), runs unit tests, and runs `blood check` |
| `make test-libs` | Runs guarded unit tests across all 6 pure Blood libraries (`video_core` through `video_engine`) |
| `make test-server` | Runs in-memory OSchema RPC workflow tests against `ProjectApi`, `TimelineApi`, and `SystemApi` |
| `make test-app` | Runs hostless `poraui.scene.Harness` UI interaction tests (Play/Pause playback advance, split/undo/theme, AI Director beat-cut & 9:16 Shorts, Export modal) |
| `make snap` | Renders and verifies 16 full-resolution (`1280×820`) headless GPU PNG captures across 8 scenes in both Dark and Light `.Poracode` themes |
| `make docs-build` | Compiles this manual into PDF and standalone interactive HTML ebook with `hdocs --strict` |

`make docs-check` and `make docs-build` work on the manual only. This book is built with `hdocs build docs/blood_video_director_specs --strict`.

## Capture scenes

```bash
hvideo_ui --list-scenes
hvideo_ui --scene editor --theme dark --size 1280x820 --snap editor.png
```

The scenes are `editor`, `empty`, `effects`, `transcript`, `color`, `export_modal`, `new_modal` and `shortcuts_modal`. Each can be `dark` or `light`.

## Running the service

`hvideo --server [NAME]` runs it in the foreground, for tests under another name. `hvideo --meta` prints the schemas, the manifest and the commit that are in the binary, as JSON.
