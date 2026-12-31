# blood_video_director: headless OSchema RPC server & CLI (hvideo, server/) and native GPU desktop window (hvideo_ui, ui/).
NAME     = hvideo
CONTRACT = blood_video_director
DIR      = server
PKG      = video_server
UI_HOME ?= $(if $(wildcard $(HOME)/.local/blood-ui-0.0.28),$(HOME)/.local/blood-ui-0.0.28,$(HOME)/.local/blood-ui)
OWN_LIBS := $(addprefix lib/,$(shell cat lib.own))

##@ Desktop Window (ui/)
.PHONY: ui app install-ui ui-run test-libs test-server test-app snap docs-check docs-build
ui: libs ## Build the desktop video director window in target/hvideo_ui
	@mkdir -p target
	@$(BLOOD_LIB)/scripts/build_window.py hvideo_ui.main target/hvideo_ui.new && mv -f target/hvideo_ui.new target/hvideo_ui

app: ui

install-ui: ui ## Build and install hvideo_ui into ~/hero/bin
	@mkdir -p $(BIN) && cp target/hvideo_ui $(BIN)/hvideo_ui.new && mv -f $(BIN)/hvideo_ui.new $(BIN)/hvideo_ui

install: install-ui

ui-run: ui ## Launch the desktop Blood Video Director window
	@exec $(wildcard $(UI_HOME)/bin/ui-run) target/hvideo_ui

##@ Additional Checks & Visual QA
test-libs: libs ## Run unit tests for all 6 pure Blood video libraries
	@$(BLOOD) test --guard $(OWN_LIBS)

test-server: gen ## Run unit tests for the headless OSchema RPC server
	@$(BLOOD) test --guard server

test-app: ui ## Run hostless PoraUI harness tests for hvideo_ui
	@if [ "$$(uname -s)" = Darwin ]; then $(BLOOD) test --guard ui; \
	else cd "target/window-$$(sed -n 's/.*toolchain: *"\([^"]*\)".*/\1/p' workspace.blood)" && $(BLOOD) test --guard ui; fi

snap: ui ## Capture and verify headless PNG screenshots of hvideo_ui scenes
	@mkdir -p target/snaps
	@for s in editor empty effects transcript color export_modal new_modal shortcuts_modal; do \
	  for th in dark light; do echo "$$s $$th"; done; \
	done | xargs -P 4 -L 1 sh -c '$(wildcard $(UI_HOME)/bin/ui-run) target/hvideo_ui --scene $$0 --theme $$1 --size 1280x820 --snap target/snaps/$${0}_$$1.png'
	@python3 -c 'import pathlib, struct; files = [f"target/snaps/{s}_{t}.png" for s in ("editor","empty","effects","transcript","color","export_modal","new_modal","shortcuts_modal") for t in ("dark","light")]; bad = [f for f in files if not pathlib.Path(f).read_bytes().startswith(b"\x89PNG\r\n\x1a\n") or len(pathlib.Path(f).read_bytes()) <= 2048 or struct.unpack(">II", pathlib.Path(f).read_bytes()[16:24])[0] < 1280]; assert not bad, f"invalid pngs: {bad}"; print(f"OK: verified {len(files)} PNG captures in target/snaps/")'

docs-check: ## Validate manual chapter ordering with hdocs
	@hdocs check docs/blood_video_director_manual

docs-build: ## Build PDF and ebook manual with hdocs
	@hdocs build docs/blood_video_director_manual --strict
