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
	local mt = {
		__index = function(self, k)
			local gui = rawget(self, "Gui")
			if gui then
				local ok, v = pcall(function() return gui[k] end)
				if ok then return v end
			end
		end,
		__newindex = function(self, k, v)
			if k == "Gui" then
				rawset(self, k, v)
				return
			end
			local gui = rawget(self, "Gui")
			if gui then
				pcall(function() gui[k] = v end)
			else
				rawset(self, k, v)
			end
		end,
	}

	local function new(opts)
		opts = opts or {}
		local fr = Instance.new("Frame")
		fr.Name = opts.Name or "Frame"
		fr.BackgroundColor3 = opts.BackgroundColor3 or Settings.Theme.Main1
		fr.BorderColor3 = opts.BorderColor3 or Settings.Theme.Outline1
		fr.Size = opts.Size or UDim2.new(0, 50, 0, 50)
		fr.BorderSizePixel = opts.BorderSizePixel or 1
		return setmetatable({Gui = fr}, mt)
	end

	return {new = new}
end

return {InitDeps = initDeps, InitAfterMain = initAfterMain, Main = main}
