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

-- Floating action strip (Copy / Select All / Paste) shown near a text selection on mobile.
local function main()
	local function new(opts)
		opts = opts or {}
		local actions = opts.Actions or {
			{Id = "copy", Label = "Copy"},
			{Id = "selectAll", Label = "Select All"},
		}

		local bar = Instance.new("Frame")
		bar.Name = "FloatingTextSelection"
		bar.BackgroundColor3 = Color3.fromRGB(253,253,253)
		bar.BorderSizePixel = 0
		bar.Visible = false
		bar.ZIndex = opts.ZIndex or 80
		bar.AutomaticSize = Enum.AutomaticSize.XY
		bar.Active = true
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(0, 8)
		corner.Parent = bar
		local stroke = Instance.new("UIStroke")
		stroke.Color = Color3.fromRGB(221,221,221)
		stroke.Thickness = 1
		stroke.Parent = bar
		local layout = Instance.new("UIListLayout")
		layout.FillDirection = Enum.FillDirection.Horizontal
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.Padding = UDim.new(0, 0)
		layout.Parent = bar
		local pad = Instance.new("UIPadding")
		pad.PaddingLeft = UDim.new(0, 4)
		pad.PaddingRight = UDim.new(0, 4)
		pad.PaddingTop = UDim.new(0, 4)
		pad.PaddingBottom = UDim.new(0, 4)
		pad.Parent = bar

		local onAction = Lib.Signal.new()
		local buttons = {}

		for i, act in ipairs(actions) do
			local btn = Instance.new("TextButton")
			btn.Name = act.Id
			btn.AutoButtonColor = false
			btn.BackgroundTransparency = 1
			btn.Text = act.Label
			btn.Font = Enum.Font.SourceSans
			btn.TextSize = 14
			btn.TextColor3 = Color3.fromRGB(0,0,0)
			btn.Size = UDim2.fromOffset(0, 28)
			btn.AutomaticSize = Enum.AutomaticSize.X
			btn.ZIndex = bar.ZIndex + 1
			btn.LayoutOrder = i
			local bpad = Instance.new("UIPadding")
			bpad.PaddingLeft = UDim.new(0, 10)
			bpad.PaddingRight = UDim.new(0, 10)
			bpad.Parent = btn
			btn.Parent = bar
			buttons[act.Id] = btn

			local last = 0
			local function fire()
				local now = os.clock()
				if now - last < 0.12 then return end
				last = now
				onAction:Fire(act.Id)
			end
			btn.Activated:Connect(fire)
			Lib.BindTapClick(btn, fire)
		end

		if opts.Parent then
			bar.Parent = opts.Parent
		end

		return {
			Gui = bar,
			OnAction = onAction,
			Buttons = buttons,
			ShowAt = function(_, pos)
				bar.Position = pos
				bar.Visible = true
			end,
			Hide = function()
				bar.Visible = false
			end,
			SetParent = function(_, parent)
				bar.Parent = parent
			end,
			Destroy = function()
				bar:Destroy()
			end,
		}
	end

	return {new = new}
end

return {InitDeps = initDeps, InitAfterMain = initAfterMain, Main = main}
