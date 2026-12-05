# Dex-Ultra

# Loader:
```lua
loadstring(
	game:HttpGet(
    "https://github.com/mounsokdara/Dex-Ultra/releases/latest/download/main.lua"
  )
)()
```

A fork of [Dex++](https://github.com/AZYsGithub/DexPlusPlus) (itself a continuation of [Moon's Dex](https://github.com/LorekeeperZinnia/Dex)), a Roblox instance explorer / debugging toolkit. The source is split into a header, one file per app/widget/module, and an entrypoint, and `build.py` combines them back into a single standalone script for distribution.

> Use is at your own risk — see [LICENSE](LICENSE).

## Structure

```
src/
  SaveInstnaceHeader.lua   # bootstrap (prepended raw)
  main.lua                 # entry
  module/                  # logic (Explorer, Properties, Lib, …)
  component/ui/            # UI widgets (Checkbox, Button, Window, …)
```

## Layout

| Path | What it is |
|---|---|
| `src/main.lua` | Entrypoint: settings, UI shell, API/RMD loading, embedded-module dispatch (`Main.LoadModule`). `Main.Version` is a `{{VERSION}}` placeholder filled in at build time — see [Versioning](#versioning) |
| `version.txt` | Single line, the current version (e.g. `1.0.0`). Edited by hand; read by `build.py` and by CI |
| `src/SaveInstnaceHeader.lua` | Bootstrap header: `cloneref` polyfill, the `game:SaveInstance` implementation and the Roblox class/property table it's built from. Prepended raw by `build.py` (not embedded as a named module) |
| `src/module/Explorer.lua` | Instance tree explorer |
| `src/module/Properties.lua` | Property editor |
| `src/module/ScriptViewer.lua` | Script source viewer / decompiler fallback chain |
| `src/module/Console.lua` | In-game console/output |
| `src/module/ModelViewer.lua` | 3D instance preview |
| `src/module/SaveInstance.lua` | Save-instance panel (UI around `src/SaveInstnaceHeader.lua`) |
| `src/module/SettingsWindow.lua` | Settings UI |
| `src/module/HttpLog.lua` | HTTP/WebSocket request log and replay panel (redacts auth headers / `.ROBLOSECURITY` by default) |
| `src/component/ui/Input.lua` | **Input module** — mouse/touch tracking, occlusion testing, disabled-gui state, tap binding, and down/up/move/drag handling (see below) |
| `src/component/ui/Window.lua` | Draggable/resizable window chrome used by every panel |
| `src/component/ui/CodeFrame.lua` | Code editor widget: syntax highlighting, line numbers, selection, undo integration |
| `src/component/ui/IconMap.lua` | Sprite-sheet icon widget used throughout the UI |
| `src/component/ui/ScrollBar.lua` | Scroll bar widget |
| `src/component/ui/ContextMenu.lua` | Right-click context menu widget |
| `src/module/Lib.lua` | Shared UI/widget library (remaining widgets, undo/redo, XML parsing, misc helpers). Loads `Input.lua`, `Window.lua`, `CodeFrame.lua`, `IconMap.lua`, `ScrollBar.lua` and `ContextMenu.lua` itself and re-exposes them on `Lib`, so existing call sites (`Lib.BindDrag`, `Lib.Window.new`, `Lib.CodeFrame.new`, …) are unaffected |

Every file under `src/module/` and `src/component/ui/` follows the same contract, which is what lets `main.lua` load any of them by name at runtime:

```lua
local function initDeps(data)   -- wire up shared references (Main, Lib, Apps, Settings, services, …)
local function initAfterMain()  -- wire up references that only exist once every module has loaded
local function main()           -- build and return this module's public table
return {InitDeps = initDeps, InitAfterMain = initAfterMain, Main = main}
```

`Lib.lua` was ~8,300 lines before this split; pulling out the six modules above (all of them self-contained — no shared private state left behind) brings it to ~3,100. It's still the biggest file in the repo. The remaining candidates that are just as self-contained and could be split the same way next: `ColorPicker`, `NumberSequenceEditor`, `ColorSequenceEditor`, `BrickColorPicker`, `Checkbox`, `Set`, `Signal`, `ParseXML`, `History`/`CreateHistoryBar`. A different cluster — `ViewportTextBox`, `Label`, `Frame`, `Button`, `DropDown`, `ClickSystem` — shares a small set of private helpers (`initObj`, `getGuiMT`, a couple of sentinel values) that currently only exist as locals inside `Lib.lua`'s `main()`; splitting those out cleanly means exposing those helpers on `Lib` first (the same trick used for `Input.lua`'s own internal state), then moving the widgets.

### Input module

`src/component/ui/Input.lua` is a dedicated module (previously an untitled block inside `Lib.lua`). It owns:

- **Trackers** — `NewTracker`, `TrackerMoved`, `TrackerEnded`, `TrackerPos`, `TrackerInGui`: a single abstraction over "a touch point" vs. "the mouse", used by every other input function.
- **Down / up / move primitives** — `InputDown(gui, callback, filter)`, `InputUp(tracker, callback)`, `InputMove(tracker, callback)`.
- **Drag** — `BindDrag(gui, opts)`, composed from the three primitives above, with `OnBegin` / `OnMove` / `OnEnd` / `Alive` / `Condition` hooks.
- **Tap binding** — `BindTap`, `BindTapClick`, `BindTapUp`: click/touch-tap unification that ignores a tap if the finger moved more than 12px (i.e. it was a drag, not a tap).
- **Hit testing** — `CheckMouseInGui`, `PointInGui`, `IsOccluded`, `IsOverFrame`, `IsGuiShown` (occlusion-aware, so a widget behind another `ScreenGui` doesn't see clicks meant for the gui on top).
- **Disabled state** — `IsDisabled` / `SetDisabled`, a weak-keyed set any widget can use to opt out of input while hidden or busy.
- **Modifier keys** — `IsShiftDown`, `IsCtrlDown`.

It's loaded like any other module (`Main.LoadModule("Input")`) and `Lib.lua` merges its table onto `Lib` on load, so nothing elsewhere in the codebase had to change.

## Versioning

`Main.Version` in `src/main.lua` is the placeholder string `{{VERSION}}`, not a hardcoded value. `build.py` reads `version.txt` and substitutes it in at build time, so bumping the version is a one-line edit to `version.txt` — nothing in the Lua source changes.

## Build

```sh
python3 build.py                     # writes dist/main.lua, version from version.txt
python3 build.py -o dist/dev.lua     # custom output path
python3 build.py -v version-dev.txt  # custom version file
```

`build.py` reads `src/SaveInstnaceHeader.lua` (prepended raw as the bootstrap), embeds every `src/module/*.lua` and `src/component/ui/*.lua` file as a named loader function (the header itself is skipped so it is not double-included), substitutes the version from `version.txt` into `main.lua`, and appends it, producing a single file — named `main.lua`, matching how it's distributed in Releases, but written under `dist/` so it never collides with the source `src/main.lua`. Load it with:

```lua
loadstring(game:HttpGet("<raw URL to the release's main.lua>"))()
```

## Continuous integration

`.github/workflows/build.yml`:

- **Builds** `dist/main.lua` on every push to `main` and every pull request that touches `src/**`, `build.py` or `version.txt`, and uploads it as a workflow artifact so you can sanity-check a PR's build without merging it.
- **Releases** automatically: the tag is `v<version.txt>` unless you type a different one. Two ways to cut a release:
  - **Automatic** — bump `version.txt` and push to `main`. The workflow diffs the push against its previous commit; if `version.txt` changed, it builds, tags `v<new version>`, and publishes `dist/main.lua` to a new GitHub Release.
  - **Manual** — Actions → Build → Run workflow. Leave the `tag` input blank to use `v<version.txt>` anyway, or type any tag to publish under that name instead (handy for a one-off build, a pre-release, or re-publishing without touching `version.txt`).

If this repo is private, GitHub Actions minutes are metered; the free-tier workaround is to temporarily flip the repo to public, trigger the run, and flip it back once it finishes.

## Credits

Upstream: [Chillz/AZYsGithub](https://github.com/AZYsGithub/DexPlusPlus) · [Moon](https://github.com/LorekeeperZinnia/Dex) (original Dex). License: MIT (see [LICENSE](LICENSE)).
