--[[
	Input.lua

	Dedicated input module for Dex-Ultra: mouse/touch tracking, occlusion
	testing, disabled-gui state, tap binding, and drag (down/up/move)
	handling used by every window, widget and panel in the project.

	This was previously a block of Lib.lua (the shared widget library).
	It is split out here so input handling has one clear owner and can be
	read, tested and extended on its own. Lib.lua loads this module and
	re-exposes every function below on the Lib table, so existing call
	sites such as Lib.BindDrag(...) or Lib.InputDown(...) continue to
	work unchanged.

	Follows the same module contract as every other Dex-Ultra module:
	InitDeps(data) -> wire up shared references
	InitAfterMain() -> wire up references that only exist after all
	                   modules have loaded
	Main() -> build and return the module's public table
]]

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
	local Input = {}

	-- // Occlusion-aware mouse hit testing -------------------------------

	Input.CheckMouseInGui = function(gui)
		if gui == nil then return false end
		local mouse = Main.Mouse
		local guiPosition = gui.AbsolutePosition
		local guiSize = gui.AbsoluteSize

		if not (mouse.X >= guiPosition.X and mouse.X < guiPosition.X + guiSize.X and mouse.Y >= guiPosition.Y and mouse.Y < guiPosition.Y + guiSize.Y) then
			return false
		end
		return not Input.IsOccluded(gui, mouse.X, mouse.Y)
	end

	Input.PointInGui = function(gui, pos)
		local p, s = gui.AbsolutePosition, gui.AbsoluteSize
		return pos.X >= p.X and pos.X < p.X + s.X and pos.Y >= p.Y and pos.Y < p.Y + s.Y
	end

	local occCache = {t = 0}
	Input.IsOccluded = function(gui, x, y)
		local root = gui:FindFirstAncestorWhichIsA("ScreenGui")
		if not root or not root.Parent then return false end
		local parent, order = root.Parent, root.DisplayOrder
		local now = os.clock()
		if occCache.x ~= x or occCache.y ~= y or occCache.parent ~= parent or now - occCache.t > 0.1 then
			occCache = {x = x, y = y, parent = parent, t = now, byRoot = {}}
		end
		local cached = occCache.byRoot[root]
		if cached ~= nil then return cached end

		local result = false
		local guis = parent:GetChildren()
		for i = 1,#guis do
			local g = guis[i]
			if g ~= root and g:IsA("ScreenGui") and g.Enabled and g.DisplayOrder > order and not g:GetAttribute("DexNoOcclude") then
				local kids = g:GetChildren()
				for k = 1,#kids do
					local o = kids[k]
					if o:IsA("GuiObject") and o.Active and o.Visible then
						local p, s = o.AbsolutePosition, o.AbsoluteSize
						if x >= p.X and x < p.X + s.X and y >= p.Y and y < p.Y + s.Y then
							result = true
							break
						end
					end
				end
				if result then break end
			end
		end
		occCache.byRoot[root] = result
		return result
	end

	-- // Input trackers (abstracts mouse vs. a single touch point) -------

	Input.NewTracker = function(input)
		if input.UserInputState ~= Enum.UserInputState.Begin then return nil end
		local t = input.UserInputType
		if t == Enum.UserInputType.Touch then
			return {Touch = input}
		elseif t == Enum.UserInputType.MouseButton1 then
			return {}
		end
		return nil
	end

	Input.TrackerMoved = function(tracker, input)
		if tracker.Touch then return input == tracker.Touch end
		return input.UserInputType == Enum.UserInputType.MouseMovement
	end

	Input.TrackerEnded = function(tracker, input)
		if tracker.Touch then return input == tracker.Touch end
		return input.UserInputType == Enum.UserInputType.MouseButton1
	end

	Input.TrackerPos = function(tracker, axis)
		if tracker.Touch then return tracker.Touch.Position[axis] end
		return Main.Mouse[axis]
	end

	Input.TrackerInGui = function(tracker, gui)
		if not tracker.Touch then return Input.CheckMouseInGui(gui) end
		local p, s, pos = gui.AbsolutePosition, gui.AbsoluteSize, tracker.Touch.Position
		if not (pos.X >= p.X and pos.X < p.X + s.X and pos.Y >= p.Y and pos.Y < p.Y + s.Y) then return false end
		return not Input.IsOccluded(gui, pos.X, pos.Y)
	end

	-- // Disabled-gui state (lets widgets opt out of input while hidden) --

	local disabledObjects = setmetatable({}, {__mode = "k"})
	Input.DisabledObjects = disabledObjects

	Input.IsDisabled = function(gui)
		local p = gui
		while p and p ~= game do
			if disabledObjects[p] then return true end
			if p:IsA("LayerCollector") then break end
			p = p.Parent
		end
		return false
	end

	Input.SetDisabled = function(gui, state)
		disabledObjects[gui] = state and true or nil
	end

	-- // Tap binding (click/touch-tap unification with drag-cancel) ------
	-- On desktop, MouseButton1* events drive the callback. On touch, we
	-- prefer the InputBegan/InputEnded path so we can cancel if the finger
	-- moves more than 12px (drag). Some mobile executors only surface the
	-- MouseButton1* events, so those are still allowed unless we just
	-- handled the same gesture via the touch path (short debounce).

	local function bindTap(gui, fn, evName)
		local user = service.UserInputService
		local lastTouchHandled = 0
		gui[evName]:Connect(function(...)
			if Input.IsDisabled(gui) then return end
			if user:GetLastInputType() == Enum.UserInputType.Touch and (os.clock() - lastTouchHandled) < 0.35 then
				return
			end
			fn(false, ...)
		end)
		gui.InputBegan:Connect(function(input)
			if input.UserInputType ~= Enum.UserInputType.Touch or input.UserInputState ~= Enum.UserInputState.Begin then return end
			if Input.IsDisabled(gui) then return end
			local startPos = input.Position
			Input.InputUp({Touch = input}, function(inp)
				if (inp.Position - startPos).Magnitude <= 12 then
					lastTouchHandled = os.clock()
					fn(true)
				end
			end)
		end)
	end
	Input.BindTap = function(gui, fn) bindTap(gui, fn, "MouseButton1Down") end
	Input.BindTapClick = function(gui, fn) bindTap(gui, fn, "MouseButton1Click") end
	Input.BindTapUp = function(gui, fn) bindTap(gui, fn, "MouseButton1Up") end

	Input.IsGuiShown = function(gui)
		local p = gui
		while p and p ~= game do
			if p:IsA("GuiObject") and not p.Visible then return false end
			if p:IsA("LayerCollector") and not p.Enabled then return false end
			p = p.Parent
		end
		return p == game
	end

	Input.IsOverFrame = function(frame, position)
		local p, sz = frame.AbsolutePosition, frame.AbsoluteSize
		return position.X >= p.X and position.X <= p.X + sz.X and position.Y >= p.Y and position.Y <= p.Y + sz.Y
	end

	-- // Down / up / move primitives --------------------------------------

	-- Fires `callback(input, tracker)` on the gui's InputBegan, for the
	-- first touch point or left mouse button press that passes `filter`.
	Input.InputDown = function(gui, callback, filter)
		return gui.InputBegan:Connect(function(input)
			local tracker = Input.NewTracker(input)
			if not tracker then return end
			if filter and not filter(input, tracker) then return end
			callback(input, tracker)
		end)
	end

	-- Fires `callback(input)` once, the next time the given tracker (or
	-- any mouse/touch release, if tracker is nil) ends, then disconnects.
	Input.InputUp = function(tracker, callback)
		local con
		con = service.UserInputService.InputEnded:Connect(function(input)
			local released
			if tracker then
				released = Input.TrackerEnded(tracker, input)
			else
				released = input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch
			end
			if released then
				con:Disconnect()
				callback(input)
			end
		end)
		return con
	end

	-- Fires `callback(input)` on every movement that matches the tracker
	-- (mouse movement, or movement of the same touch point).
	Input.InputMove = function(tracker, callback)
		return service.UserInputService.InputChanged:Connect(function(input)
			if Input.TrackerMoved(tracker, input) then
				callback(input)
			end
		end)
	end

	-- Full down -> move -> up drag gesture built on the three primitives
	-- above. `opts` is:
	--   Condition(input, tracker) -> bool   optional filter on InputDown
	--   Alive() -> bool                     optional: stop the drag early
	--   OnBegin(input, tracker) -> state     optional, state defaults to true;
	--                                        returning false cancels the drag
	--   OnMove(input, delta, tracker, state) called on every matching move
	--   OnEnd(input, tracker, state)         called once, on release
	Input.BindDrag = function(gui, opts)
		return Input.InputDown(gui, function(input, tracker)
			local state = true
			if opts.OnBegin then state = opts.OnBegin(input, tracker) end
			if state == false then return end
			local startPos = input.Position
			local finished = false
			local moveCon, upCon
			local function finish(endInput)
				if finished then return end
				finished = true
				if moveCon then moveCon:Disconnect() end
				if upCon then upCon:Disconnect() end
				if opts.OnEnd then opts.OnEnd(endInput, tracker, state) end
			end
			upCon = Input.InputUp(tracker, finish)
			moveCon = Input.InputMove(tracker, function(i)
				if opts.Alive and not opts.Alive() then finish(i) return end
				if opts.OnMove then opts.OnMove(i, i.Position - startPos, tracker, state) end
			end)
		end, opts.Condition)
	end

	-- // Modifier keys ------------------------------------------------------

	Input.IsShiftDown = function()
		return service.UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or service.UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
	end

	Input.IsCtrlDown = function()
		return service.UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or service.UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
	end

	return Input
end

return {InitDeps = initDeps, InitAfterMain = initAfterMain, Main = main}
