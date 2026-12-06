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
		local fontVersion = "2"
		local fontFile = "DexIcons_v" .. fontVersion .. ".ttf"
		local familyFile = "DexIcons_v" .. fontVersion .. ".json"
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

		local familyPath

		local function loadFont()
			local customAsset = getcustomasset or getsynasset
			if not (customAsset and writefile and isfile) then
				return
			end
			pcall(function()
				if not isfile(fontFile) then
					local data = game:HttpGet(baseUrl .. "DexIcons.ttf")
					assert(#data > 0, "empty font")
					writefile(fontFile, data)
				end
				writefile(familyFile, service.HttpService:JSONEncode({
					name = "DexIcons",
					faces = {{name = "Regular", weight = 400, style = "normal", assetId = customAsset(fontFile)}},
				}))
				familyPath = customAsset(familyFile)
			end)
		end
		loadFont()

		-- Icons are typed by name; the font turns the name into the glyph (ligature).
		funcs.Rich = function(name)
			return '<font family="' .. familyPath .. '">' .. name .. '</font>'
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
			if not familyPath then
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

		return funcs
	end)()
end

return {InitDeps = initDeps, InitAfterMain = initAfterMain, Main = main}
