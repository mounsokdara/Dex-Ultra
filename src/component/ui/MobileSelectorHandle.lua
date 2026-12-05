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

-- Draggable circular selection handles for mobile text / list selection.
local function main()
	local DEFAULT_SIZE = 28
	local HIT_PAD = 12

	local function makeHandle(parent, isStart, opts)
		opts = opts or {}
		local size = opts.Size or DEFAULT_SIZE
		local color = opts.Color or Color3.fromRGB(49, 176, 230)

		local wrap = Instance.new("Frame")
		wrap.Name = isStart and "SelHandleStart" or "SelHandleEnd"
		wrap.BackgroundTransparency = 1
		wrap.Size = UDim2.fromOffset(size + HIT_PAD * 2, size + HIT_PAD * 2)
		wrap.AnchorPoint = Vector2.new(0.5, 0.5)
		wrap.Visible = false
		wrap.ZIndex = (opts.ZIndex or 50)
		wrap.Parent = parent

		local visual = Instance.new("Frame")
		visual.Name = "Visual"
		visual.BackgroundColor3 = color
		visual.BorderSizePixel = 0
		visual.AnchorPoint = Vector2.new(0.5, 0.5)
		visual.Position = UDim2.fromScale(0.5, 0.5)
		visual.Size = UDim2.fromOffset(size, size)
		visual.ZIndex = wrap.ZIndex + 1
		visual.Active = false
		visual.Parent = wrap
		local corner = Instance.new("UICorner")
		corner.CornerRadius = UDim.new(1, 0)
		corner.Parent = visual
		local stroke = Instance.new("UIStroke")
		stroke.Color = Color3.new(1, 1, 1)
		stroke.Thickness = 1.5
		stroke.Transparency = 0.2
		stroke.Parent = visual

		local hit = Instance.new("TextButton")
		hit.Name = "Hit"
		hit.BackgroundTransparency = 1
		hit.Text = ""
		hit.AutoButtonColor = false
		hit.Size = UDim2.fromScale(1, 1)
		hit.ZIndex = wrap.ZIndex + 2
		hit.Active = true
		hit.Parent = wrap

		local dragging = false
		local onDrag = opts.OnDrag -- function(inputPosition)
		local onEnd = opts.OnEnd

		local function beginDrag(input)
			if dragging then return end
			dragging = true
			local moveCon, endCon
			moveCon = service.UserInputService.InputChanged:Connect(function(inp)
				if not dragging then return end
				if inp.UserInputType ~= Enum.UserInputType.MouseMovement
					and inp.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				if onDrag then onDrag(inp.Position) end
			end)
			endCon = service.UserInputService.InputEnded:Connect(function(inp)
				if inp.UserInputType ~= Enum.UserInputType.MouseButton1
					and inp.UserInputType ~= Enum.UserInputType.Touch then
					return
				end
				dragging = false
				if moveCon then moveCon:Disconnect() end
				if endCon then endCon:Disconnect() end
				if onEnd then onEnd(inp.Position) end
			end)
			if onDrag then onDrag(input.Position) end
		end

		hit.InputBegan:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1
				or input.UserInputType == Enum.UserInputType.Touch then
				beginDrag(input)
			end
		end)

		return {
			Gui = wrap,
			Hit = hit,
			Visual = visual,
			SetPosition = function(_, pos)
				wrap.Position = pos
			end,
			SetVisible = function(_, v)
				wrap.Visible = v and true or false
			end,
			SetColor = function(_, c)
				visual.BackgroundColor3 = c
			end,
			Destroy = function()
				wrap:Destroy()
			end,
		}
	end

	local function pair(parent, opts)
		opts = opts or {}
		local startH = makeHandle(parent, true, opts.Start or opts)
		local endH = makeHandle(parent, false, opts.End or opts)
		return {Start = startH, End = endH}
	end

	return {new = makeHandle, pair = pair}
end

return {InitDeps = initDeps, InitAfterMain = initAfterMain, Main = main}
