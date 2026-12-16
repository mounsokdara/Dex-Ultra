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
	local funcs = {}
	local c3 = Color3.fromRGB
	local v2 = Vector2.new
	local ud2s = UDim2.fromScale
	local ud2o = UDim2.fromOffset
	local ud = UDim.new
	local max = math.max
	local new = Instance.new
	local TweenSize = new("Frame").TweenSize
	local ti = TweenInfo.new

	local function ripple(object, color)
		local circle = new("Frame")
		circle.BackgroundColor3 = color
		circle.BackgroundTransparency = 0.75
		circle.BorderSizePixel = 0
		circle.AnchorPoint = v2(0.5, 0.5)
		circle.Size = ud2o()
		circle.Position = ud2s(0.5, 0.5)
		circle.Parent = object
		local rounding = new("UICorner")
		rounding.CornerRadius = ud(1)
		rounding.Parent = circle

		local abssz = object.AbsoluteSize
		local size = max(abssz.X, abssz.Y) * 5 / 3
		TweenSize(circle, ud2o(size, size), "Out", "Quart", 0.4)
		service.TweenService:Create(circle, ti(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {BackgroundTransparency = 1}):Play()
		service.Debris:AddItem(circle, 0.4)
	end

	local function initGui(self, frame)
		-- Root Frame + exclusive Hit TextButton (visuals never steal input).
		local checkbox = frame or create({
			{1,"Frame",{BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=1,BorderSizePixel=0,Name="Checkbox",Position=UDim2.new(0,3,0,3),Size=UDim2.new(0,16,0,16),}},
			{2,"Frame",{BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=1,BorderSizePixel=0,Name="ripples",Parent={1},Size=UDim2.new(1,0,1,0),}},
			{3,"Frame",{BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Name="outline",Parent={1},Size=UDim2.new(1,0,1,0),}},
			{4,"Frame",{BackgroundColor3=Color3.new(0.980392,0.980392,0.980392),BorderSizePixel=0,Name="filler",Parent={3},Position=UDim2.new(0,1,0,1),Size=UDim2.new(1,-2,1,-2),}},
			{5,"Frame",{BackgroundColor3=Color3.new(0.90196084976196,0.90196084976196,0.90196084976196),BorderSizePixel=0,Name="top",Parent={4},Size=UDim2.new(1,0,0,0),}},
			{6,"Frame",{AnchorPoint=Vector2.new(0,1),BackgroundColor3=Color3.new(0.90196084976196,0.90196084976196,0.90196084976196),BorderSizePixel=0,Name="bottom",Parent={4},Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,0),}},
			{7,"Frame",{BackgroundColor3=Color3.new(0.90196084976196,0.90196084976196,0.90196084976196),BorderSizePixel=0,Name="left",Parent={4},Size=UDim2.new(0,0,1,0),}},
			{8,"Frame",{AnchorPoint=Vector2.new(1,0),BackgroundColor3=Color3.new(0.90196084976196,0.90196084976196,0.90196084976196),BorderSizePixel=0,Name="right",Parent={4},Position=UDim2.new(1,0,0,0),Size=UDim2.new(0,0,1,0),}},
			{9,"Frame",{AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,Name="checkmark",Parent={4},Position=UDim2.new(0.5,0,0.5,0),Size=UDim2.new(0,0,0,20),}},
			{10,"ImageLabel",{AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=1,BorderSizePixel=0,Image="rbxassetid://6234266378",Parent={9},Position=UDim2.new(0.5,0,0.5,0),ScaleType=3,Size=UDim2.new(0,15,0,11),}},
			{11,"TextLabel",{Text="",RichText=true,AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=1,TextColor3=Color3.new(0.20784313976765,0.69803923368454,0.98431372642517),Name="checkmark2",Parent={4},Position=UDim2.new(0.5,0,0.5,0),Size=UDim2.new(0,12,0,12),Visible=false,}},
			{12,"TextLabel",{Text="",RichText=true,AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=1,TextColor3=Color3.new(0.20784313976765,0.69803923368454,0.98431372642517),Name="middle",Parent={4},Position=UDim2.new(0.5,0,0.5,0),Size=UDim2.new(0,12,0,12),Visible=false,}},
			{13,"UICorner",{CornerRadius=UDim.new(0,2),Parent={3},}},
		})

		local outline = checkbox:FindFirstChild("outline")
		local filler = outline.filler
		local ripples_container = checkbox:FindFirstChild("ripples")

		local hit = checkbox:FindFirstChild("Hit")
		if not hit then
			hit = new("TextButton")
			hit.Name = "Hit"
			hit.BackgroundTransparency = 1
			hit.BorderSizePixel = 0
			hit.Text = ""
			hit.TextTransparency = 1
			hit.AutoButtonColor = false
			hit.Selectable = false
			hit.Size = ud2s(1, 1)
			hit.Position = ud2o(0, 0)
			hit.ZIndex = (checkbox.ZIndex or 1) + 25
			hit.Parent = checkbox
		end
		hit.Active = true

		checkbox.Active = false
		for _, desc in ipairs(checkbox:GetDescendants()) do
			if desc ~= hit and desc:IsA("GuiObject") then
				desc.Active = false
			end
		end

		Lib.GlyphIcon.Set(filler.checkmark2, "checkbox_check")
		Lib.GlyphIcon.Set(filler.middle, "checkbox_middle")
		self.Gui = checkbox
		self.GuiElems = {
			Top = filler.top,
			Bottom = filler.bottom,
			Left = filler.left,
			Right = filler.right,
			Outline = outline,
			Filler = filler,
			Checkmark = filler.checkmark,
			Checkmark2 = filler.checkmark2,
			Middle = filler.middle,
			Hit = hit,
		}

		local lastToggleAt = 0
		local function toggle()
			if self.Disabled or Lib.IsDisabled(checkbox) or Lib.IsDisabled(hit) then
				self:Paint()
				return
			end
			local now = os.clock()
			if now - lastToggleAt < 0.12 then return end
			lastToggleAt = now
			if self.Style == 0 then
				ripple(ripples_container, self.Colors.Primary)
			end
			self:SetState(not self.Toggled, true)
			self.OnInput:Fire(self.Toggled)
		end
		self.Toggle = toggle
		hit.Activated:Connect(toggle)
		Lib.BindTapClick(hit, toggle)
		self:Paint()
	end

	funcs.Collapse = function(self, anim)
		local g = self.GuiElems
		local target = ud2o(14, 14)
		if anim then
			TweenSize(g.Top, target, "In", "Quart", 4 / 15, true)
			TweenSize(g.Bottom, target, "In", "Quart", 4 / 15, true)
			TweenSize(g.Left, target, "In", "Quart", 4 / 15, true)
			TweenSize(g.Right, target, "In", "Quart", 4 / 15, true)
		else
			g.Top.Size, g.Bottom.Size, g.Left.Size, g.Right.Size = target, target, target, target
		end
	end

	funcs.Expand = function(self, anim)
		local g = self.GuiElems
		if anim then
			TweenSize(g.Top, ud2o(14, 0), "InOut", "Quart", 4 / 15, true)
			TweenSize(g.Bottom, ud2o(14, 0), "InOut", "Quart", 4 / 15, true)
			TweenSize(g.Left, ud2o(0, 14), "InOut", "Quart", 4 / 15, true)
			TweenSize(g.Right, ud2o(0, 14), "InOut", "Quart", 4 / 15, true)
		else
			g.Top.Size = ud2o(14, 0)
			g.Bottom.Size = ud2o(14, 0)
			g.Left.Size = ud2o(0, 14)
			g.Right.Size = ud2o(0, 14)
		end
	end

	funcs.Paint = function(self)
		local g = self.GuiElems
		if self.Style == 0 then
			local base = self.Disabled and self.Colors.Disabled
			g.Outline.BackgroundColor3 = base or (self.Toggled and self.Colors.Primary) or self.Colors.Secondary
			local wall = base or self.Colors.Primary
			g.Top.BackgroundColor3 = wall
			g.Bottom.BackgroundColor3 = wall
			g.Left.BackgroundColor3 = wall
			g.Right.BackgroundColor3 = wall
		else
			g.Outline.BackgroundColor3 = self.Disabled and self.Colors.Disabled or self.Colors.Secondary
			g.Filler.BackgroundColor3 = self.Disabled and self.Colors.DisabledBackground or self.Colors.Background
			g.Checkmark2.TextColor3 = self.Disabled and self.Colors.DisabledCheck or self.Colors.Primary
		end
	end

	funcs.SetState = function(self, val, anim)
		self.Toggled = val
		if self.OutlineColorTween then self.OutlineColorTween:Cancel() end
		local stamp = tick()
		self.LastSetStateTime = stamp
		if self.Toggled then
			if self.Style == 0 then
				if anim then
					self.OutlineColorTween = service.TweenService:Create(self.GuiElems.Outline, ti(4 / 15, Enum.EasingStyle.Circular, Enum.EasingDirection.Out), {BackgroundColor3 = self.Colors.Primary})
					self.OutlineColorTween:Play()
					delay(0.15, function()
						if stamp ~= self.LastSetStateTime then return end
						self:Paint()
						TweenSize(self.GuiElems.Checkmark, ud2o(14, 20), "Out", "Bounce", 2 / 15, true)
					end)
				else
					self.GuiElems.Outline.BackgroundColor3 = self.Colors.Primary
					self:Paint()
					self.GuiElems.Checkmark.Size = ud2o(14, 20)
				end
				self:Collapse(anim)
			else
				self:Paint()
				self.GuiElems.Checkmark2.Visible = true
				self.GuiElems.Middle.Visible = false
			end
		else
			if self.Style == 0 then
				if anim then
					self.OutlineColorTween = service.TweenService:Create(self.GuiElems.Outline, ti(4 / 15, Enum.EasingStyle.Circular, Enum.EasingDirection.In), {BackgroundColor3 = self.Colors.Secondary})
					self.OutlineColorTween:Play()
					delay(0.15, function()
						if stamp ~= self.LastSetStateTime then return end
						self:Paint()
						TweenSize(self.GuiElems.Checkmark, ud2o(0, 20), "Out", "Quad", 1 / 15, true)
					end)
				else
					self.GuiElems.Outline.BackgroundColor3 = self.Colors.Secondary
					self:Paint()
					self.GuiElems.Checkmark.Size = ud2o(0, 20)
				end
				self:Expand(anim)
			else
				self:Paint()
				self.GuiElems.Checkmark2.Visible = false
				self.GuiElems.Middle.Visible = self.Toggled == nil
			end
		end
	end

	local mt = {__index = funcs}

	local function new(style)
		local obj = setmetatable({
			Toggled = false,
			Disabled = false,
			OnInput = Lib.Signal.new(),
			Style = style or 0,
			Colors = {
				Background = c3(255, 255, 255),
				Primary = c3(11, 90, 175), -- Studio selection blue
				Secondary = c3(200, 200, 200),
				Disabled = c3(180, 180, 180),
				DisabledBackground = c3(240, 240, 240),
				DisabledCheck = c3(160, 160, 160),
			},
		}, mt)
		initGui(obj)
		return obj
	end

	local function fromFrame(frame)
		local obj = setmetatable({
			Toggled = false,
			Disabled = false,
			OnInput = Lib.Signal.new(),
			Style = 0,
			Colors = {
				Background = c3(255, 255, 255),
				Primary = c3(11, 90, 175), -- Studio selection blue
				Secondary = c3(200, 200, 200),
				Disabled = c3(180, 180, 180),
				DisabledBackground = c3(240, 240, 240),
				DisabledCheck = c3(160, 160, 160),
			},
		}, mt)
		initGui(obj, frame)
		return obj
	end

	return {new = new, fromFrame = fromFrame}
end

return {InitDeps = initDeps, InitAfterMain = initAfterMain, Main = main}
