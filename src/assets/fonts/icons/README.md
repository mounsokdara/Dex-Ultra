# DexIcons

Icon font built from the Dex UI icons (checkbox, gear, info, search, window controls). Glyphs are monochrome, so color them with `TextColor3`.

## Glyphs

| Name | Codepoint |
|---|---|
| `checkbox_check` | `U+E000` |
| `checkbox_middle` | `U+E001` |
| `gear` | `U+E002` |
| `info` | `U+E003` |
| `search_refresh` | `U+E004` |
| `search_reset` | `U+E005` |
| `window_close` | `U+E006` |
| `window_docked` | `U+E007` |
| `window_minimize` | `U+E008` |
| `window_restore` | `U+E009` |

## Load from GitHub (executor)

```lua
local base = "https://raw.githubusercontent.com/mounsokdara/Dex-Ultra/main/src/assets/fonts/icons/"
local httpService = game:GetService("HttpService")

writefile("DexIcons.ttf", game:HttpGet(base .. "DexIcons.ttf"))
writefile("DexIcons.json", httpService:JSONEncode({
	name = "DexIcons",
	faces = {{name = "Regular", weight = 400, style = "normal", assetId = getcustomasset("DexIcons.ttf")}},
}))

local iconFont = Font.new(getcustomasset("DexIcons.json"))

local label = Instance.new("TextLabel")
label.FontFace = iconFont
label.Text = utf8.char(0xE002) -- gear
label.TextSize = 16
```
