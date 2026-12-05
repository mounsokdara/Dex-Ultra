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
	local queue = {}
	local host
	local spacing = 6
	local lifetime = 3.2

	local function ensureHost()
		if host and host.Parent then return host end
		host = Instance.new("Frame")
		host.Name = "DexNotifyHost"
		host.BackgroundTransparency = 1
		host.Size = UDim2.new(1, 0, 1, 0)
		host.Position = UDim2.new(0, 0, 0, 0)
		host.ZIndex = 100
		host.Active = false
		local layout = Instance.new("UIListLayout")
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
		layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
		layout.Padding = UDim.new(0, spacing)
		layout.Parent = host
		local pad = Instance.new("UIPadding")
		pad.PaddingBottom = UDim.new(0, 48)
		pad.Parent = host
		Main.SecureGui(host)
		return host
	end

	local function push(text, opts)
		opts = opts or {}
		local duration = opts.Duration or lifetime
		local tone = opts.Tone or "info" -- info | ok | warn | error
		local colors = {
			info = Color3.fromRGB(255, 255, 255),
			ok = Color3.fromRGB(232, 245, 233),
			warn = Color3.fromRGB(255, 248, 225),
			error = Color3.fromRGB(255, 235, 238),
		}
		local accent = {
			info = Color3.fromRGB(11, 90, 175),
			ok = Color3.fromRGB(46, 125, 50),
			warn = Color3.fromRGB(245, 166, 35),
			error = Color3.fromRGB(200, 40, 40),
		}

		local h = ensureHost()
		local card = Instance.new("Frame")
		card.Name = "Toast"
		card.BackgroundColor3 = colors[tone] or colors.info
		card.BorderSizePixel = 0
		card.Size = UDim2.new(0, 280, 0, 0)
		card.AutomaticSize = Enum.AutomaticSize.Y
		card.BackgroundTransparency = 0
		card.ZIndex = 101
		card.Active = false
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 6)
		corner.Parent = card
		local stroke = Instance.new("UIStroke")
		stroke.Color = accent[tone] or accent.info
		stroke.Thickness = 1
		stroke.Transparency = 0.35
		stroke.Parent = card
		local bar = Instance.new("Frame")
		bar.BackgroundColor3 = accent[tone] or accent.info
		bar.BorderSizePixel = 0
		bar.Size = UDim2.new(0, 3, 1, 0)
		bar.ZIndex = 102
		bar.Parent = card
		local label = Instance.new("TextLabel")
		label.BackgroundTransparency = 1
		label.Font = Enum.Font.SourceSans
		label.TextSize = 14
		label.TextColor3 = Color3.fromRGB(0, 0, 0)
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.TextYAlignment = Enum.TextYAlignment.Center
		label.TextWrapped = true
		label.Text = tostring(text)
		label.Size = UDim2.new(1, -18, 0, 0)
		label.Position = UDim2.new(0, 12, 0, 0)
		label.AutomaticSize = Enum.AutomaticSize.Y
		label.ZIndex = 102
		label.Parent = card
		local pad = Instance.new("UIPadding")
		pad.PaddingTop = UDim.new(0, 8)
		pad.PaddingBottom = UDim.new(0, 8)
		pad.PaddingLeft = UDim.new(0, 8)
		pad.PaddingRight = UDim.new(0, 8)
		pad.Parent = card
		card.Parent = h

		table.insert(queue, card)
		task.delay(duration, function()
			if not card.Parent then return end
			service.TweenService:Create(card, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
			service.TweenService:Create(label, TweenInfo.new(0.2), {TextTransparency = 1}):Play()
			task.wait(0.22)
			card:Destroy()
			local i = table.find(queue, card)
			if i then table.remove(queue, i) end
		end)
		return card
	end

	return {
		Show = push,
		Info = function(text, opts) opts = opts or {}; opts.Tone = "info"; return push(text, opts) end,
		Ok = function(text, opts) opts = opts or {}; opts.Tone = "ok"; return push(text, opts) end,
		Warn = function(text, opts) opts = opts or {}; opts.Tone = "warn"; return push(text, opts) end,
		Error = function(text, opts) opts = opts or {}; opts.Tone = "error"; return push(text, opts) end,
	}
end

return {InitDeps = initDeps, InitAfterMain = initAfterMain, Main = main}
