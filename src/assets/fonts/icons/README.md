# DexIcons

Icon font for the Dex UI. Glyphs are monochrome, so color them with `TextColor3`.

Icons are used **by name**: the font turns the typed name into the glyph (OpenType ligature), so no special characters are needed. Names are case-insensitive.

| Name | Short name | Codepoint |
|---|---|---|
| `checkbox_check` | `check` | `U+E000` |
| `checkbox_middle` | `middle` | `U+E001` |
| `gear` |  | `U+E002` |
| `info` |  | `U+E003` |
| `search_refresh` | `refresh` | `U+E004` |
| `search_reset` | `reset` | `U+E005` |
| `window_close` | `close` | `U+E006` |
| `window_docked` | `docked` | `U+E007` |
| `window_minimize` | `minimize` | `U+E008` |
| `window_restore` | `restore` | `U+E009` |

## Load from GitHub (executor)

```lua
local base = "https://raw.githubusercontent.com/mounsokdara/Dex-Ultra/main/src/assets/fonts/icons/"

writefile("DexIcons.ttf", game:HttpGet(base .. "DexIcons.ttf"))
writefile("DexIcons.json", game:GetService("HttpService"):JSONEncode({
	name = "DexIcons",
	faces = {{name = "Regular", weight = 400, style = "normal", assetId = getcustomasset("DexIcons.ttf")}},
}))
local familyPath = getcustomasset("DexIcons.json")
```

## Use with RichText

```lua
local label = Instance.new("TextLabel")
label.RichText = true
label.TextSize = 16
label.Text = '<font family="' .. familyPath .. '">gear</font> Settings'
```

Or set the whole label to the font and type only the name:

```lua
label.FontFace = Font.new(familyPath)
label.Text = "window_close" -- or "close"
```
