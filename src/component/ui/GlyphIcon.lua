local Main, Lib, Apps, Settings
local API, RMD, env, service, plr, create, createSimple

local function initDeps(data)
	Main = data.Main
	Lib = data.Lib
	Apps = data.Apps
	Settings = data.Settings

	API = data.API
	RMD = data.RMD
	env = data.env
	service = data.service
	plr = data.plr
	create = data.create
	createSimple = data.createSimple
end

local function initAfterMain()
end

local function main()
	return (function()
		local funcs = {}

		-- Bump when src/assets/fonts/icons/DexIcons.ttf changes so executors don't keep a stale cached copy.
		local fontVersion = "3"
		local baseUrl = "https://raw.githubusercontent.com/" .. Main.GitRepoName .. "/main/src/assets/fonts/icons/"

		local families = {}
		local failed = {}

		-- Downloads <fontName>.ttf from GitHub once, caches it on disk and returns its custom asset family path (nil if unsupported).
		local function getFamily(fontName)
			if families[fontName] then
				return families[fontName]
			end
			local customAsset = getcustomasset or getsynasset
			if failed[fontName] or not (customAsset and writefile and isfile) then
				return nil
			end
			local fontFile = fontName .. "_v" .. fontVersion .. ".ttf"
			local familyFile = fontName .. "_v" .. fontVersion .. ".json"
			local ok = pcall(function()
				if not isfile(fontFile) then
					local data = game:HttpGet(baseUrl .. fontName .. ".ttf")
					assert(#data > 0, "empty font")
					writefile(fontFile, data)
				end
				writefile(familyFile, service.HttpService:JSONEncode({
					name = fontName,
					faces = {{name = "Regular", weight = 400, style = "normal", assetId = customAsset(fontFile)}},
				}))
				families[fontName] = customAsset(familyFile)
			end)
			if not ok then
				failed[fontName] = true
			end
			return families[fontName]
		end

		-- The font is applied through FontFace (a <font family> rich-text tag doesn't pick up custom font files),
		-- and icons are typed by name: the font turns the name into the glyph (ligature).
		local faces = {}
		local function getFace(fontName)
			if not faces[fontName] then
				local family = getFamily(fontName)
				if not family then
					return nil
				end
				faces[fontName] = Font.new(family)
			end
			return faces[fontName]
		end

		-- Darkens only icons that are light all over; icons with any darker layer keep their colors.
		local maxBrightness = 0.6
		local function darken(color)
			local brightness = 0.299 * color.R + 0.587 * color.G + 0.114 * color.B
			if brightness <= maxBrightness then return color end
			local scale = maxBrightness / brightness
			return Color3.new(color.R * scale, color.G * scale, color.B * scale)
		end

		local function isLight(color)
			return 0.299 * color.R + 0.587 * color.G + 0.114 * color.B > maxBrightness
		end

		local function sizeGlyph(obj)
			local height = obj.AbsoluteSize.Y
			if height <= 0 then
				height = obj.Size.Y.Offset
			end
			obj.TextSize = math.max(8, math.floor(height * 1.1 + 0.5))
		end

		-- Shows the named icon on a TextLabel/TextButton. Color and transparency are the label's own TextColor3/TextTransparency.
		funcs.Set = function(obj, name)
			if not getFamily("DexIcons") then
				obj.Text = ""
				return
			end

			obj.RichText = false
			obj.TextWrapped = false
			obj.FontFace = getFace("DexIcons")
			obj.Text = name
			sizeGlyph(obj)
			if not obj:GetAttribute("GlyphSized") then
				obj:SetAttribute("GlyphSized", true)
				obj:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
					sizeGlyph(obj)
				end)
			end
		end

		local sheetFonts = {NewDark = "DexClassNewDark", Vanilla3 = "DexClassVanilla3", Misc = "DexMisc", Large = "DexLarge"}
		local cellSizes = {NewDark = 16, Vanilla3 = 16, Misc = 16, Large = 32}
		local decoded = {NewDark = {}, Vanilla3 = {}, Misc = {}, Large = {}}
		local hostState = setmetatable({}, {__mode = "k"})

		local function decodeCell(sheet, cell)
			local info = decoded[sheet][cell]
			if info then
				return info
			end
			local raw = Lib.ClassGlyphs[sheet][cell]
			if not raw then
				return nil
			end
			local name, layerText = string.match(raw, "^(.-)|(.*)$")
			info = {Name = name, Layers = {}}
			for hex, opacity in string.gmatch(layerText, "(%x+):([%d.]+)") do
				local r, g, b = tonumber(string.sub(hex, 1, 2), 16), tonumber(string.sub(hex, 3, 4), 16), tonumber(string.sub(hex, 5, 6), 16)
				table.insert(info.Layers, {Color = Color3.fromRGB(r, g, b), Transparency = 1 - tonumber(opacity)})
			end
			decoded[sheet][cell] = info
			return info
		end

		local function newGlyphLabel(holder, order)
			local label = Instance.new("TextLabel")
			label.Name = "L" .. order
			label.BackgroundTransparency = 1
			label.BorderSizePixel = 0
			label.Size = UDim2.fromScale(1, 1)
			label.RichText = false
			label.TextWrapped = false
			label.TextXAlignment = Enum.TextXAlignment.Center
			label.TextYAlignment = Enum.TextYAlignment.Center
			label.ZIndex = holder.ZIndex + order
			label.Parent = holder
			return label
		end

		-- The icon layers keep their own colors, multiplied by the host's ImageColor3 / ImageTransparency like the old bitmap icons were.
		local function applyColors(obj, holder)
			local state = hostState[holder]
			if not state then
				return
			end
			local tint, fade = obj:GetAttribute("GlyphTint") or Color3.new(1, 1, 1), 0
			-- GlyphColor replaces the layer colors outright (used by the expand arrows so every state is the same gray).
			local override = obj:GetAttribute("GlyphColor")
			if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
				tint, fade = obj.ImageColor3, obj.ImageTransparency
			end
			local lightIcon = true
			for _, layer in ipairs(state.Layers) do
				if layer.Transparency < 0.9 and not isLight(layer.Color) then
					lightIcon = false
				end
			end
			for order, layer in ipairs(state.Layers) do
				local label = holder:FindFirstChild("L" .. order)
				if label then
					if override then
						label.TextColor3 = override
					else
						local color = Color3.new(layer.Color.R * tint.R, layer.Color.G * tint.G, layer.Color.B * tint.B)
						label.TextColor3 = lightIcon and darken(color) or color
					end
					label.TextTransparency = 1 - (1 - layer.Transparency) * (1 - fade)
				end
			end
		end

		-- Draws an icon cell of a sheet from its color font: one label per color layer.
		-- obj is any GuiObject. Returns false when the sheet has no font, the font couldn't be loaded, or the cell is empty.
		funcs.SetCell = function(obj, sheet, cell)
			local fontName = sheetFonts[sheet]
			if not fontName or not getFamily(fontName) then
				return false
			end
			local info = decodeCell(sheet, cell)
			if not info then
				local staleHolder = obj:FindFirstChild("GlyphCell")
				if staleHolder then
					staleHolder.Visible = false
					staleHolder:SetAttribute("Cell", nil)
				end
				return false
			end

			local holder = obj:FindFirstChild("GlyphCell")
			if not holder then
				holder = Instance.new("Frame")
				holder.Name = "GlyphCell"
				holder.BackgroundTransparency = 1
				holder.Size = UDim2.fromScale(1, 1)
				holder.ZIndex = obj.ZIndex
				holder.Parent = obj
				if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
					obj:GetPropertyChangedSignal("ImageColor3"):Connect(function()
						applyColors(obj, holder)
					end)
					obj:GetPropertyChangedSignal("ImageTransparency"):Connect(function()
						applyColors(obj, holder)
					end)
				end
			end
			holder.Visible = true
			hostState[holder] = info

			local key = sheet .. cell
			if holder:GetAttribute("Cell") ~= key then
				holder:SetAttribute("Cell", key)
				local textSize = obj.AbsoluteSize.Y > 0 and math.floor(obj.AbsoluteSize.Y + 0.5) or cellSizes[sheet]
				for order = 1, #info.Layers do
					local label = holder:FindFirstChild("L" .. order) or newGlyphLabel(holder, order)
					label.Visible = true
					label.TextSize = textSize
					label.FontFace = getFace(fontName)
					label.Text = info.Name .. "_" .. order
				end
				for _, child in ipairs(holder:GetChildren()) do
					local order = tonumber(string.match(child.Name, "^L(%d+)$"))
					if order and order > #info.Layers then
						child.Visible = false
					end
				end
			end
			applyColors(obj, holder)
			return true
		end

		return funcs
	end)()
end

return {InitDeps = initDeps, InitAfterMain = initAfterMain, Main = main}
