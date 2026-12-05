## Dex-Ultra

Roblox instance explorer / debugging toolkit (fork of Dex++ / Moon's Dex).

### Load

```lua
loadstring(
	game:HttpGet(
		"https://github.com/mounsokdara/Dex-Ultra/releases/latest/download/main.lua"
	)
)()
```

Or pin this release by replacing `latest` with the tag name (e.g. `v1.0.0`).

### Notes

- Single-file build: `modules/SaveInstnaceHeader.lua` + `modules/*.lua` + `main.lua` → `dist/main.lua` via `build.py`.
- Mobile input: mouse/touch taps (BindTap, CodeFrame edit, ModelViewer, window focus) accept Touch as well as MouseButton1.
- Use at your own risk — see [LICENSE](https://github.com/mounsokdara/Dex-Ultra/blob/main/LICENSE).

---

**Dex Ultra vs original Dex++ (what was broken, what changed)**

Developed by Dara Moun, Version 1. None of this was compile tested on a device by me, only syntax checked, so test on your phone.

## Input and touch
| Original problem | Dex Ultra |
|---|---|
| Touch input felt delayed when spamming taps | Input detector rewritten, selection changes debounced, occlusion scan only checks depth 1 |
| Dragging and resizing windows broke on touch | Resize and drag use the start values, window clamped on screen, 16px touch resize hitbox with the original 5px visual |
| Every drag and release had its own copy of input code (about 17 release blocks) | One set of helpers: `Lib.InputDown`, `Lib.InputUp`, `Lib.InputMove`, `Lib.BindDrag`. Window drag, window resize, side resize and HTTP Log split use them |
| Checkbox missed taps | Checkbox uses `MouseButton1Click` and respects the Disabled tag |
| Context menu sometimes could not scroll | Auto canvas size on Y plus height cap to the screen |
| Bad Mobile experience | Mobile Improved: Scroll without bar, Better touch detections, Make it imposible to accidentally move/drag objects |

## Code pad
- Selection handles and soft keyboard fixed (backspace works, caret parked at end).
- Cut / Copy / Paste popup with fade and highlight. Paste uses `readclipboard` and tells you when the executor does not support it.
- Custom toast notify (scale position, auto size) instead of guessing sizes.

## Explorer and Properties
- Shared Undo / Redo for Explorer and Properties (buttons next to the Dex button, Ctrl+Z and Ctrl+Y).
- Undo cap setting, default 50, enabled by default (Settings, History).
- `Disabled` tag stored in a weak table (not an attribute) that blocks interact effects.
- Teleport To no longer errors on a nil offset.
- Properties refresh is debounced so spamming selection does not lag.

## New: HTTP Log
- Hooks request, http_request, syn.request, http.request, game:HttpGet, HttpGetAsync, HttpPost, HttpPostAsync, HttpService calls, namecall and WebSocket.
- Hooks only install the first time you open the window (or when Hook On Startup is on), to avoid bans at execute.
- Filters, search, pause, clear, export, redact secrets, pretty JSON, block host, ignore host, replay, copy URL, cURL, Lua snippet.
- Draggable and collapsible list and detail panes with an arrow, double tap to expand.
- Settings section for auto scroll, redact, pretty JSON, websocket capture, startup hook, max entries and body cap.
- Limit: it only sees calls made after it is hooked, and hooking can behave differently per executor.

## Save Instance
- Green progress text at the top right (small), shows collecting, decompiling and writing percent.
- You said you fixed Save Instance yourself, so keep your version of that part if it conflicts.

## Branding and cleanup
- Renamed to Dex Ultra, developed by Dara Moun, Version 1.
