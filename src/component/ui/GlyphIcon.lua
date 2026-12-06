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

		-- Used when the font can't be loaded (no filesystem / custom asset support, or no network).
		local fallbackImages = {
			checkbox_check = "rbxassetid://6401617475",
			gear = "rbxassetid://6578871732",
			info = "rbxassetid://6578933307",
			search_refresh = "rbxassetid://5642310344",
			search_reset = "rbxassetid://5034718129",
			window_close = "rbxassetid://5054663650",
			window_docked = "rbxassetid://5448127505",
			window_minimize = "rbxassetid://5034768003",
			window_restore = "rbxassetid://5060023708",
		}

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

		-- Icons are typed by name; the font turns the name into the glyph (ligature).
		funcs.Rich = function(name, fontName)
			return '<font family="' .. getFamily(fontName or "DexIcons") .. '">' .. name .. '</font>'
		end

		local function sizeGlyph(obj, label)
			local height = obj.AbsoluteSize.Y
			if height <= 0 then
				height = obj.Size.Y.Offset
			end
			label.TextSize = math.max(8, math.floor(height * 1.1 + 0.5))
		end

		-- Shows the named icon on an ImageLabel/ImageButton. Color and transparency keep following the Image properties.
		funcs.Set = function(obj, name)
			local label = obj:FindFirstChild("Glyph")
			if not getFamily("DexIcons") then
				obj.Image = fallbackImages[name] or obj.Image
				if label then
					label.Visible = false
				end
				return
			end

			obj.Image = ""
			if not label then
				label = Instance.new("TextLabel")
				label.Name = "Glyph"
				label.BackgroundTransparency = 1
				label.BorderSizePixel = 0
				label.Size = UDim2.fromScale(1, 1)
				label.RichText = true
				label.TextWrapped = false
				label.TextXAlignment = Enum.TextXAlignment.Center
				label.TextYAlignment = Enum.TextYAlignment.Center
				label.TextColor3 = obj.ImageColor3
				label.TextTransparency = obj.ImageTransparency
				label.ZIndex = obj.ZIndex
				label.Parent = obj

				obj:GetPropertyChangedSignal("ImageColor3"):Connect(function()
					label.TextColor3 = obj.ImageColor3
				end)
				obj:GetPropertyChangedSignal("ImageTransparency"):Connect(function()
					label.TextTransparency = obj.ImageTransparency
				end)
				obj:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
					sizeGlyph(obj, label)
				end)
			end
			label.Visible = true
			label.Text = funcs.Rich(name)
			sizeGlyph(obj, label)
		end

		local classFonts = {NewDark = "DexClassNewDark", Vanilla3 = "DexClassVanilla3"}
		local outlineColor = Color3.fromRGB(78, 88, 106)
		local decoded = {NewDark = {}, Vanilla3 = {}}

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
			label.RichText = true
			label.TextWrapped = false
			label.TextXAlignment = Enum.TextXAlignment.Center
			label.TextYAlignment = Enum.TextYAlignment.Center
			label.ZIndex = holder.ZIndex + order
			label.Parent = holder
			return label
		end

		-- Draws a class icon cell from its color font: a dark silhouette (outline) and one label per color layer.
		-- Returns false when the sheet has no font or the font couldn't be loaded, so the caller keeps the image.
		funcs.SetClass = function(obj, sheet, cell)
			local fontName = classFonts[sheet]
			if not fontName or not getFamily(fontName) then
				return false
			end
			local info = decodeCell(sheet, cell)
			if not info then
				local staleHolder = obj:FindFirstChild("ClassGlyph")
				if staleHolder then
					staleHolder.Visible = false
					staleHolder:SetAttribute("Cell", nil)
				end
				obj.Image = obj:GetAttribute("OrigImage") or obj.Image
				return false
			end

			local holder = obj:FindFirstChild("ClassGlyph")
			if not holder then
				holder = Instance.new("Frame")
				holder.Name = "ClassGlyph"
				holder.BackgroundTransparency = 1
				holder.Size = UDim2.fromScale(1, 1)
				holder.ZIndex = obj.ZIndex
				holder.Parent = obj
			end
			holder.Visible = true
			if obj.Image ~= "" then
				obj:SetAttribute("OrigImage", obj.Image)
			end
			obj.Image = ""
			local layerHolder = obj:FindFirstChild("GlyphLayers")
			if layerHolder then
				layerHolder.Visible = false
			end

			local key = sheet .. cell
			if holder:GetAttribute("Cell") == key then
				return true
			end
			holder:SetAttribute("Cell", key)

			local textSize = math.max(8, math.floor((obj.AbsoluteSize.Y > 0 and obj.AbsoluteSize.Y or obj.Size.Y.Offset) + 0.5))
			for order = 0, #info.Layers do
				local label = holder:FindFirstChild("L" .. order) or newGlyphLabel(holder, order)
				label.Visible = true
				label.TextSize = textSize
				label.Text = funcs.Rich(info.Name .. "_" .. order, fontName)
				if order == 0 then
					label.TextColor3 = outlineColor
					label.TextTransparency = 0
					local stroke = label:FindFirstChildOfClass("UIStroke") or Instance.new("UIStroke", label)
					stroke.Color = outlineColor
					stroke.Thickness = 1.5
				else
					label.TextColor3 = info.Layers[order].Color
					label.TextTransparency = info.Layers[order].Transparency
				end
			end
			for _, child in ipairs(holder:GetChildren()) do
				local order = tonumber(string.match(child.Name, "^L(%d+)$"))
				if order and order > #info.Layers then
					child.Visible = false
				end
			end
			return true
		end

		return funcs
	end)()
end

return {InitDeps = initDeps, InitAfterMain = initAfterMain, Main = main}
