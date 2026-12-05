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
	funcs.SetText = function(self, text)
		self.Gui.Text = text or ""
	end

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
			if k == "Gui" or k == "TextTruncate" then
				rawset(self, k, v)
				if k == "TextTruncate" and self.Gui then
					self.Gui.TextTruncate = v
				end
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
		local label = Instance.new("TextLabel")
		label.Name = opts.Name or "Label"
		label.BackgroundTransparency = 1
		label.TextXAlignment = opts.TextXAlignment or Enum.TextXAlignment.Left
		label.TextColor3 = Settings.Theme.Text
		label.TextTransparency = 0.1
		label.Size = opts.Size or UDim2.new(0, 100, 0, 20)
		label.Font = Enum.Font.SourceSans
		label.TextSize = opts.TextSize or 14
		label.Text = opts.Text or ""
		return setmetatable({Gui = label}, mt)
	end

	return {new = new}
end

return {InitDeps = initDeps, InitAfterMain = initAfterMain, Main = main}
