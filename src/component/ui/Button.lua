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
	-- Hover / press color animation used by themed buttons.
	local function buttonAnim(button, data)
		local holding = false
		local disabled = false
		local mode = data and data.Mode or 1
		local control = {}

		if mode == 2 then
			local lerpTo = data.LerpTo or Color3.new(0, 0, 0)
			local delta = data.LerpDelta or 0.2
			control.StartColor = data.StartColor or button.BackgroundColor3
			control.PressColor = data.PressColor or control.StartColor:lerp(lerpTo, delta)
			control.HoverColor = data.HoverColor or control.StartColor:lerp(control.PressColor, 0.6)
			control.OutlineColor = data.OutlineColor
			control.HoverTransparency = data.HoverTransparency or 0
		end

		button.InputBegan:Connect(function(input)
			if disabled or Lib.IsDisabled(button) then return end
			local t = input.UserInputType
			if t == Enum.UserInputType.MouseMovement or t == Enum.UserInputType.Touch then
				if not holding then
					if mode == 1 then
						button.BackgroundTransparency = 0.4
					elseif mode == 2 then
						button.BackgroundColor3 = control.HoverColor
						button.BackgroundTransparency = control.HoverTransparency
					end
				end
			elseif t == Enum.UserInputType.MouseButton1 then
				holding = true
				if mode == 1 then
					button.BackgroundTransparency = 0
				elseif mode == 2 then
					button.BackgroundColor3 = control.PressColor
					button.BackgroundTransparency = 0
					if control.OutlineColor then button.BorderColor3 = control.PressColor end
				end
			end
		end)

		button.InputEnded:Connect(function(input)
			if disabled then return end
			local t = input.UserInputType
			if t == Enum.UserInputType.MouseMovement or t == Enum.UserInputType.Touch then
				if not holding then
					if mode == 1 then
						button.BackgroundTransparency = 1
					elseif mode == 2 then
						button.BackgroundColor3 = control.StartColor
						button.BackgroundTransparency = 0
					end
				end
			elseif t == Enum.UserInputType.MouseButton1 then
				holding = false
				if mode == 1 then
					button.BackgroundTransparency = Lib.CheckMouseInGui(button) and 0.4 or 1
				elseif mode == 2 then
					local over = Lib.CheckMouseInGui(button)
					button.BackgroundColor3 = over and control.HoverColor or control.StartColor
					button.BackgroundTransparency = over and control.HoverTransparency or 0
					if control.OutlineColor then button.BorderColor3 = control.OutlineColor end
				end
			end
		end)

		control.Disable = function()
			disabled = true
			holding = false
			if mode == 1 then
				button.BackgroundTransparency = 1
			elseif mode == 2 then
				button.BackgroundColor3 = control.StartColor
				button.BackgroundTransparency = 0
			end
		end
		control.Enable = function()
			disabled = false
		end
		return control
	end

	local funcs = {}

	funcs.Trigger = function(self, event, button)
		if self.Disabled then return end
		if not table.find(self.AllowedButtons, button) then return end
		local sig = self["On" .. event]
		if sig then sig:Fire(button) end
	end

	funcs.SetDisabled = function(self, dis)
		self.Disabled = dis and true or false
		if self.Disabled then
			if self.Anim then self.Anim:Disable() end
			self.Gui.TextTransparency = 0.5
		else
			if self.Anim then self.Anim.Enable() end
			self.Gui.TextTransparency = 0
		end
	end

	funcs.SetText = function(self, text)
		self.Gui.Text = text or ""
	end

	-- Proxy GUI properties (Text, Position, Size, ...) to the TextButton, same as Label.
	local mt = {
		__index = function(self, k)
			if funcs[k] then return funcs[k] end
			local gui = rawget(self, "Gui")
			if gui then
				local ok, v = pcall(function() return gui[k] end)
				if ok then return v end
			end
		end,
		__newindex = function(self, k, v)
			local gui = rawget(self, "Gui")
			if gui and pcall(function() gui[k] = v end) then return end
			rawset(self, k, v)
		end,
	}

	local function new(opts)
		opts = opts or {}
		local b = Instance.new("TextButton")
		b.Name = opts.Name or "Button"
		b.AutoButtonColor = false
		b.TextColor3 = Settings.Theme.Text
		b.TextTransparency = 0.1
		b.Size = opts.Size or UDim2.new(0, 100, 0, 20)
		b.Font = Enum.Font.SourceSans
		b.TextSize = opts.TextSize or 14
		b.Text = opts.Text or ""
		b.BackgroundColor3 = Settings.Theme.Button
		b.BorderColor3 = Settings.Theme.Outline2

		local obj = setmetatable({
			Gui = b,
			Disabled = false,
			OnClick = Lib.Signal.new(),
			OnDown = Lib.Signal.new(),
			OnUp = Lib.Signal.new(),
			AllowedButtons = opts.AllowedButtons or {1},
		}, mt)

		obj.Anim = buttonAnim(b, {
			Mode = 2,
			StartColor = Settings.Theme.Button,
			HoverColor = Settings.Theme.ButtonHover,
			HoverTransparency = 0.7,
			PressColor = Settings.Theme.ButtonPress,
			OutlineColor = Settings.Theme.Outline2,
		})

		-- Activated covers mouse + touch; BindTap as mobile fallback; debounce shared.
		local last = 0
		local function click(btn)
			local now = os.clock()
			if now - last < 0.1 then return end
			last = now
			obj:Trigger("Click", btn or 1)
		end
		b.Activated:Connect(function() click(1) end)
		Lib.BindTapClick(b, function() click(1) end)
		b.MouseButton1Down:Connect(function() obj:Trigger("Down", 1) end)
		b.MouseButton1Up:Connect(function() obj:Trigger("Up", 1) end)
		b.MouseButton2Click:Connect(function() obj:Trigger("Click", 2) end)
		b.MouseButton2Down:Connect(function() obj:Trigger("Down", 2) end)
		b.MouseButton2Up:Connect(function() obj:Trigger("Up", 2) end)

		return obj
	end

	return {new = new, Anim = buttonAnim}
end

return {InitDeps = initDeps, InitAfterMain = initAfterMain, Main = main}
