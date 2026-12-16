local Main,Lib,Apps,Settings
local Explorer, Properties, ScriptViewer, Notebook
local API,RMD,env,service,plr,create,createSimple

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
	Explorer = Apps.Explorer
	Properties = Apps.Properties
	ScriptViewer = Apps.ScriptViewer
	Notebook = Apps.Notebook
end

local function main()
	local HttpLog = {}

	local HttpService = game:GetService("HttpService")
	local UserInputService = game:GetService("UserInputService")
	local TweenService = game:GetService("TweenService")
	local touch = UserInputService.TouchEnabled

	local window
	local entries = {}
	local entryById = {}
	local rows = {}
	local nextId = 0
	local function cfg()
		local c = Settings.HttpLog
		if type(c) ~= "table" then
			c = {}
			Settings.HttpLog = c
		end
		if c.MaxEntries == nil then c.MaxEntries = 400 end
		if c.MaxBodyKB == nil then c.MaxBodyKB = 512 end
		if c.AutoScroll == nil then c.AutoScroll = true end
		if c.Redact == nil then c.Redact = true end
		if c.PrettyJson == nil then c.PrettyJson = true end
		if c.CaptureWebSocket == nil then c.CaptureWebSocket = true end
		if c.AutoHook == nil then c.AutoHook = false end
		return c
	end
	local paused = false
	local autoScroll = true
	local redact = true
	local prettyJson = true
	local blockedHosts = {}
	local ignoredHosts = {}
	local filterText = ""
	local kindIndex = 1
	local kinds = {"All", "request", "HttpGet", "HttpPost", "HttpService", "WebSocket", "Errors", "Blocked"}
	local selected
	local tab = "Overview"
	local hookInfo = {}
	local ui = {}
	local dirty = {}
	local refreshAll = false
	local refreshQueued = false
	local newRows = false
	local flashToken = 0
	local scheduleRefresh
	local doRefresh
	local showDetail
	local updateRow
	local updateStats

	local function theme(name, fallback)
		local t = Settings and Settings.Theme
		return t and t[name] or fallback
	end

	local colors = {
		bar = theme("Main2", Color3.fromRGB(45,45,45)),
		bg = theme("Main1", Color3.fromRGB(52,52,52)),
		deep = Color3.fromRGB(252,252,252),
		button = theme("Button", Color3.fromRGB(60,60,60)),
		hover = theme("ButtonHover", Color3.fromRGB(68,68,68)),
		press = theme("ButtonPress", Color3.fromRGB(40,40,40)),
		selected = theme("ListSelection", Color3.fromRGB(11,90,175)),
		text = theme("Text", Color3.new(0,0,0)),
		dim = Color3.fromRGB(160,160,160),
		row = Color3.fromRGB(247,247,247),
		rowHover = Color3.fromRGB(237,237,237),
		ok = Color3.fromRGB(98,200,105),
		warn = Color3.fromRGB(235,200,80),
		orange = Color3.fromRGB(240,150,70),
		bad = Color3.fromRGB(240,90,90),
		info = Color3.fromRGB(110,170,255),
		blocked = Color3.fromRGB(190,110,235),
		pending = Color3.fromRGB(150,150,150),
	}

	local methodColors = {
		GET = Color3.fromRGB(110,170,255),
		POST = Color3.fromRGB(120,220,130),
		PUT = Color3.fromRGB(240,190,90),
		PATCH = Color3.fromRGB(240,190,90),
		DELETE = Color3.fromRGB(240,100,100),
		WS = Color3.fromRGB(190,110,235),
	}

	local function tween(obj, props, time)
		pcall(function()
			TweenService:Create(obj, TweenInfo.new(time or 0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), props):Play()
		end)
	end

	local function make(class, props, parent)
		local obj = Instance.new(class)
		for k, v in pairs(props) do
			obj[k] = v
		end
		obj.Parent = parent
		return obj
	end

	local function hostOf(url)
		local host = tostring(url):match("^%a[%w%+%.%-]*://([^/%?#]*)")
		if not host then return "" end
		host = host:gsub("^.*@", "")
		return host:lower()
	end

	local function pathOf(url)
		local rest = tostring(url):match("^%a[%w%+%.%-]*://[^/%?#]*(.*)$")
		if not rest or rest == "" then return "/" end
		return rest
	end

	local function formatBytes(n)
		n = tonumber(n) or 0
		if n < 1024 then return n .. " B" end
		if n < 1048576 then return string.format("%.1f KB", n / 1024) end
		return string.format("%.2f MB", n / 1048576)
	end

	local function scrub(text)
		text = tostring(text)
		if not redact then return text end
		return (text:gsub("_|WARNING:.-|_%w+", "[REDACTED .ROBLOSECURITY]"))
	end

	local sensitive = {
		authorization = true,
		cookie = true,
		["set-cookie"] = true,
		["proxy-authorization"] = true,
		["x-api-key"] = true,
		["roblox-api-key"] = true,
	}

	local function sortedHeaders(headers)
		local list = {}
		if type(headers) ~= "table" then return list end
		for k, v in pairs(headers) do
			local shown = tostring(v)
			if redact and sensitive[tostring(k):lower()] then
				shown = "[REDACTED]"
			else
				shown = scrub(shown)
			end
			list[#list + 1] = {tostring(k), shown}
		end
		table.sort(list, function(a, b) return a[1] < b[1] end)
		return list
	end

	local function headerLines(headers)
		local list = sortedHeaders(headers)
		if #list == 0 then return "(none)" end
		local out = {}
		for i = 1, #list do
			out[i] = list[i][1] .. ": " .. list[i][2]
		end
		return table.concat(out, "\n")
	end

	local escapes = {['"'] = '\\"', ['\\'] = '\\\\', ['\n'] = '\\n', ['\r'] = '\\r', ['\t'] = '\\t'}

	local function jsonString(s)
		local escaped = tostring(s):gsub('[%c"\\]', function(c)
			return escapes[c] or string.format("\\u%04x", c:byte())
		end)
		return '"' .. escaped .. '"'
	end

	local function pretty(value, indent)
		local kind = typeof(value)
		if kind == "table" then
			local count, n = 0, #value
			for _ in pairs(value) do count = count + 1 end
			if count == 0 then return "[]" end
			local inner = indent .. "  "
			local parts = {}
			if count == n then
				for i = 1, n do
					parts[#parts + 1] = inner .. pretty(value[i], inner)
				end
				return "[\n" .. table.concat(parts, ",\n") .. "\n" .. indent .. "]"
			end
			local keys = {}
			for k in pairs(value) do keys[#keys + 1] = k end
			table.sort(keys, function(a, b) return tostring(a) < tostring(b) end)
			for _, k in ipairs(keys) do
				parts[#parts + 1] = inner .. jsonString(k) .. ": " .. pretty(value[k], inner)
			end
			return "{\n" .. table.concat(parts, ",\n") .. "\n" .. indent .. "}"
		elseif kind == "string" then
			return jsonString(value)
		elseif kind == "number" or kind == "boolean" then
			return tostring(value)
		end
		return "null"
	end

	local function formatBody(body)
		if body == nil then return "(empty)" end
		body = tostring(body)
		if body == "" then return "(empty)" end
		body = scrub(body)
		if prettyJson and #body <= 200000 then
			local first = body:match("^%s*(.)")
			if first == "{" or first == "[" then
				local ok, decoded = pcall(HttpService.JSONDecode, HttpService, body)
				if ok and type(decoded) == "table" then
					local ok2, text = pcall(pretty, decoded, "")
					if ok2 then return text end
				end
			end
		end
		return body
	end

	local function displayText(text)
		text = tostring(text)
		if #text > 40000 then
			text = text:sub(1, 40000) .. "\n\n... (" .. (#text - 40000) .. " more characters, use the copy buttons for everything)"
		end
		return (text:gsub("[%z\1-\8\11\12\14-\31]", "."))
	end

	local function shellQuote(s)
		return "'" .. tostring(s):gsub("'", "'\\''") .. "'"
	end

	local function toCurl(e)
		local parts = {"curl -X " .. e.Method .. " " .. shellQuote(scrub(e.Url))}
		local list = sortedHeaders(e.ReqHeaders)
		for i = 1, #list do
			parts[#parts + 1] = "-H " .. shellQuote(list[i][1] .. ": " .. list[i][2])
		end
		if e.ReqBody and tostring(e.ReqBody) ~= "" then
			parts[#parts + 1] = "--data-raw " .. shellQuote(scrub(e.ReqBody))
		end
		return table.concat(parts, " \\\n  ")
	end

	local function toLua(e)
		local lines = {
			"local response = request({",
			"\tUrl = " .. string.format("%q", scrub(e.Url)) .. ",",
			"\tMethod = " .. string.format("%q", e.Method) .. ",",
		}
		local list = sortedHeaders(e.ReqHeaders)
		if #list > 0 then
			lines[#lines + 1] = "\tHeaders = {"
			for i = 1, #list do
				lines[#lines + 1] = "\t\t[" .. string.format("%q", list[i][1]) .. "] = " .. string.format("%q", list[i][2]) .. ","
			end
			lines[#lines + 1] = "\t},"
		end
		if e.ReqBody and tostring(e.ReqBody) ~= "" then
			lines[#lines + 1] = "\tBody = " .. string.format("%q", scrub(e.ReqBody)) .. ","
		end
		lines[#lines + 1] = "})"
		lines[#lines + 1] = "print(response.StatusCode, response.Body)"
		return table.concat(lines, "\n")
	end

	local function flash(text)
		flashToken = flashToken + 1
		local token = flashToken
		if ui.stats then ui.stats.Text = text end
		task.delay(2.5, function()
			if token == flashToken and updateStats then updateStats() end
		end)
	end

	local function copy(text, label)
		local fn = setclipboard or toclipboard
		if type(fn) == "function" then
			local ok = pcall(fn, text)
			flash(ok and (label .. " copied") or "Copy failed")
		else
			flash("Your executor doesn't support setclipboard")
		end
	end

	local function newEntry(info)
		nextId = nextId + 1
		local e = {
			Id = nextId,
			Source = info.Source,
			Via = info.Via or info.Source,
			Method = info.Method or "GET",
			Url = tostring(info.Url or ""),
			ReqHeaders = info.ReqHeaders,
			ReqBody = info.ReqBody,
			Clock = os.clock(),
			Stamp = os.date("%H:%M:%S"),
			Pending = true,
		}
		e.Host = hostOf(e.Url)
		e.ReqSize = e.ReqBody and #tostring(e.ReqBody) or 0
		return e
	end

	local function addEntry(e)
		if paused then
			e.Hidden = true
			return
		end
		entries[#entries + 1] = e
		entryById[e.Id] = e
		while #entries > math.max(10, tonumber(cfg().MaxEntries) or 400) do
			local old = table.remove(entries, 1)
			entryById[old.Id] = nil
			local row = rows[old.Id]
			if row then
				row:Destroy()
				rows[old.Id] = nil
			end
			if selected == old then selected = nil end
		end
		scheduleRefresh(e)
	end

	local function finishEntry(e, res, err)
		e.Duration = math.floor((os.clock() - e.Clock) * 1000)
		e.Pending = false
		if err ~= nil then
			e.Failed = true
			e.Error = tostring(err)
		elseif type(res) == "table" then
			e.Status = tonumber(res.StatusCode or res.status_code or res.Status)
			e.StatusText = res.StatusMessage or res.StatusText
			e.ResHeaders = res.Headers or res.headers
			e.ResBody = res.Body or res.body
			local cap = math.max(1, tonumber(cfg().MaxBodyKB) or 512) * 1024
			if type(e.ResBody) == "string" and #e.ResBody > cap then
				e.ResBody = e.ResBody:sub(1, cap) .. "\n... (truncated by HTTP Log body cap)"
			end
			e.Success = res.Success
			if e.Success == nil and e.Status then
				e.Success = e.Status >= 200 and e.Status < 300
			end
		elseif type(res) == "string" then
			e.Status = 200
			e.StatusText = "OK"
			e.ResBody = res
			e.Success = true
		end
		e.ResSize = e.ResBody and #tostring(e.ResBody) or 0
		if not e.Hidden then scheduleRefresh(e) end
	end

	local function blockedResult()
		return {Success = false, StatusCode = 0, StatusMessage = "Blocked by Dex HTTP Log", Body = "", Headers = {}}
	end

	local function blockEntry(e)
		e.Blocked = true
		e.Hidden = false
		local wasPaused = paused
		paused = false
		addEntry(e)
		paused = wasPaused
		finishEntry(e, blockedResult())
	end

	local inHook = setmetatable({}, {__mode = "k"})

	local function wrapRequest(name, getOld)
		return function(opts, ...)
			local old = getOld()
			local co = coroutine.running()
			if type(opts) ~= "table" or inHook[co] then
				return old(opts, ...)
			end
			local e = newEntry({
				Source = "request",
				Via = name,
				Method = string.upper(tostring(opts.Method or opts.method or "GET")),
				Url = opts.Url or opts.url,
				ReqHeaders = opts.Headers or opts.headers,
				ReqBody = opts.Body or opts.body,
			})
			if blockedHosts[e.Host] then
				blockEntry(e)
				return blockedResult()
			end
			addEntry(e)
			inHook[co] = true
			local ok, res = pcall(old, opts, ...)
			inHook[co] = nil
			if ok then
				finishEntry(e, res)
				return res
			end
			finishEntry(e, nil, res)
			error(res, 0)
		end
	end

	local function wrapCall(buildInfo, getOld)
		return function(self, ...)
			local old = getOld()
			local args = table.pack(...)
			local co = coroutine.running()
			if inHook[co] then return old(self, ...) end
			local okInfo, info = pcall(buildInfo, self, args)
			if not okInfo or type(info) ~= "table" then
				return old(self, ...)
			end
			local e = newEntry(info)
			if blockedHosts[e.Host] then
				blockEntry(e)
				error("Blocked by Dex HTTP Log: " .. tostring(e.Host), 0)
			end
			if paused then
				return old(self, ...)
			end
			addEntry(e)
			inHook[co] = true
			local results = table.pack(pcall(old, self, ...))
			inHook[co] = nil
			if results[1] then
				finishEntry(e, results[2])
				return table.unpack(results, 2, results.n)
			end
			finishEntry(e, nil, results[2])
			error(results[2], 0)
		end
	end

	local function upper(v)
		return string.upper(tostring(v or "GET"))
	end

	local builders = {
		HttpGet = function(self, a) return {Source = "HttpGet", Via = "game:HttpGet", Method = "GET", Url = a[1]} end,
		HttpGetAsync = function(self, a) return {Source = "HttpGet", Via = "game:HttpGetAsync", Method = "GET", Url = a[1]} end,
		HttpPost = function(self, a)
			return {Source = "HttpPost", Via = "game:HttpPost", Method = "POST", Url = a[1], ReqBody = a[2], ReqHeaders = {["Content-Type"] = a[3] or "application/json"}}
		end,
		HttpPostAsync = function(self, a)
			return {Source = "HttpPost", Via = "game:HttpPostAsync", Method = "POST", Url = a[1], ReqBody = a[2], ReqHeaders = {["Content-Type"] = a[3] or "application/json"}}
		end,
		RequestAsync = function(self, a)
			local o = a[1]
			if type(o) ~= "table" then return nil end
			return {Source = "HttpService", Via = "HttpService:RequestAsync", Method = upper(o.Method), Url = o.Url, ReqHeaders = o.Headers, ReqBody = o.Body}
		end,
		GetAsync = function(self, a)
			return {Source = "HttpService", Via = "HttpService:GetAsync", Method = "GET", Url = a[1], ReqHeaders = a[3]}
		end,
		PostAsync = function(self, a)
			return {Source = "HttpService", Via = "HttpService:PostAsync", Method = "POST", Url = a[1], ReqBody = a[2], ReqHeaders = {["Content-Type"] = tostring(a[3] or "Enum.HttpContentType.ApplicationJson")}}
		end,
	}

	local function hookMethod(holder, name, label)
		local ok, fn = pcall(function() return holder[name] end)
		if not ok or type(fn) ~= "function" then return false end
		if type(hookfunction) ~= "function" then return false end
		local old
		local wrapped = wrapCall(builders[name], function() return old end)
		local hooked, result = pcall(hookfunction, fn, wrapped)
		if hooked and type(result) == "function" then
			old = result
			hookInfo[#hookInfo + 1] = label or name
			return true
		end
		return false
	end

	local function installRequestHooks()
		local g = (type(getgenv) == "function" and getgenv()) or _G
		local candidates = {}
		local function add(name, holder, key)
			local fn = holder and holder[key]
			if type(fn) == "function" then
				candidates[#candidates + 1] = {name = name, fn = fn, holder = holder, key = key}
			end
		end
		add("request", g, "request")
		add("http_request", g, "http_request")
		if type(g.syn) == "table" then add("syn.request", g.syn, "request") end
		if type(g.http) == "table" then add("http.request", g.http, "request") end
		if type(g.fluxus) == "table" then add("fluxus.request", g.fluxus, "request") end

		local done = {}
		for _, c in ipairs(candidates) do
			if done[c.fn] then
				done[c.fn].names[#done[c.fn].names + 1] = c.name
				if done[c.fn].wrapper then
					pcall(function() c.holder[c.key] = done[c.fn].wrapper end)
				end
			else
				local record = {names = {c.name}}
				done[c.fn] = record
				local hooked = false
				if type(hookfunction) == "function" then
					local old
					local wrapped = wrapRequest(c.name, function() return old end)
					local ok, result = pcall(hookfunction, c.fn, wrapped)
					if ok and type(result) == "function" then
						old = result
						hooked = true
					end
				end
				if not hooked then
					local original = c.fn
					local wrapper = wrapRequest(c.name, function() return original end)
					local ok = pcall(function() c.holder[c.key] = wrapper end)
					if ok then
						record.wrapper = wrapper
						hooked = true
					end
				end
				record.hooked = hooked
			end
		end
		for _, record in pairs(done) do
			if record.hooked then
				hookInfo[#hookInfo + 1] = table.concat(record.names, " / ")
			end
		end
	end

	local function installNamecall()
		if type(getnamecallmethod) ~= "function" or type(newcclosure) ~= "function" then return end
		local hs = game:GetService("HttpService")
		local watch = {HttpGet = true, HttpGetAsync = true, HttpPost = true, HttpPostAsync = true, RequestAsync = true, GetAsync = true, PostAsync = true}
		local old
		local function handler(self, ...)
			local method = getnamecallmethod()
			if watch[method] and (self == game or self == hs) and not inHook[coroutine.running()] then
				local fakeOld = function(s2, ...)
					setnamecallmethod(method)
					return old(s2, ...)
				end
				local wrapped = wrapCall(builders[method], function() return fakeOld end)
				return wrapped(self, ...)
			end
			return old(self, ...)
		end
		local repl = newcclosure(handler)
		if type(hookmetamethod) == "function" then
			local ok, res = pcall(hookmetamethod, game, "__namecall", repl)
			if ok and type(res) == "function" then
				old = res
				hookInfo[#hookInfo + 1] = "namecall"
				return
			end
		end
		if type(getrawmetatable) == "function" then
			local ok, mt = pcall(getrawmetatable, game)
			if ok and type(mt) == "table" then
				local orig = mt.__namecall
				local ro = type(setreadonly) == "function" and pcall(setreadonly, mt, false)
				if type(make_writeable) == "function" then pcall(make_writeable, mt) end
				old = orig
				local set = pcall(function() mt.__namecall = repl end)
				if set then
					hookInfo[#hookInfo + 1] = "namecall"
					if type(setreadonly) == "function" then pcall(setreadonly, mt, true) end
				end
			end
		end
	end

	local function pushMessage(e, dir, text)
		e.Messages = e.Messages or {}
		local list = e.Messages
		list[#list + 1] = {dir = dir, text = tostring(text), stamp = os.date("%H:%M:%S")}
		if #list > 300 then table.remove(list, 1) end
		e.ResSize = (e.ResSize or 0) + #tostring(text)
		if not e.Hidden then
			scheduleRefresh(e)
		end
	end

	local function installWebSocket()
		local g = (type(getgenv) == "function" and getgenv()) or _G
		local ws = g.WebSocket
		if type(ws) ~= "table" or type(ws.connect) ~= "function" then return end
		local oldConnect = ws.connect
		local wrapper = function(url, ...)
			local e = newEntry({Source = "WebSocket", Via = "WebSocket.connect", Method = "WS", Url = url})
			e.IsSocket = true
			e.Messages = {}
			if blockedHosts[e.Host] then
				blockEntry(e)
				error("Blocked by Dex HTTP Log: " .. tostring(e.Host), 0)
			end
			addEntry(e)
			local ok, sock = pcall(oldConnect, url, ...)
			if not ok then
				finishEntry(e, nil, sock)
				error(sock, 0)
			end
			e.Pending = false
			e.Success = true
			e.Status = 101
			e.StatusText = "Switching Protocols"
			e.Duration = math.floor((os.clock() - e.Clock) * 1000)
			e.ResSize = 0
			pcall(function()
				sock.OnMessage:Connect(function(msg) pushMessage(e, "<", msg) end)
			end)
			pcall(function()
				sock.OnClose:Connect(function()
					e.Closed = true
					pushMessage(e, "x", "connection closed")
				end)
			end)
			pcall(function()
				local oldSend = sock.Send
				sock.Send = function(selfSock, msg, ...)
					pushMessage(e, ">", msg)
					return oldSend(selfSock, msg, ...)
				end
			end)
			if not e.Hidden then scheduleRefresh(e) end
			return sock
		end
		local ok = pcall(function() ws.connect = wrapper end)
		if ok then hookInfo[#hookInfo + 1] = "WebSocket.connect" end
	end

	local function statusColor(e)
		if e.Blocked then return colors.blocked end
		if e.IsSocket then return colors.info end
		if e.Pending then return colors.pending end
		if e.Failed then return colors.bad end
		local s = e.Status
		if not s then return colors.pending end
		if s >= 200 and s < 300 then return colors.ok end
		if s < 400 then return colors.warn end
		if s < 500 then return colors.orange end
		return colors.bad
	end

	local function badgeText(e)
		if e.Blocked then return "BLK" end
		if e.IsSocket then return "WS" end
		if e.Pending then return "..." end
		if e.Failed then return "ERR" end
		return tostring(e.Status or "?")
	end

	local function matches(e)
		if ignoredHosts[e.Host] then return false end
		local kind = kinds[kindIndex]
		if kind ~= "All" then
			if kind == "Errors" then
				if not (e.Failed or e.Success == false) then return false end
			elseif kind == "Blocked" then
				if not e.Blocked then return false end
			elseif e.Source ~= kind then
				return false
			end
		end
		if filterText ~= "" then
			local hay = (e.Method .. " " .. e.Url .. " " .. tostring(e.Status or "") .. " " .. tostring(e.Error or "")):lower()
			if hay:find(filterText, 1, true) then return true end
			if e.ReqBody and tostring(e.ReqBody):sub(1, 4000):lower():find(filterText, 1, true) then return true end
			if e.ResBody and tostring(e.ResBody):sub(1, 4000):lower():find(filterText, 1, true) then return true end
			return false
		end
		return true
	end

	local rowH = touch and 34 or 24
	local btnH = touch and 30 or 22

	local function styleToggle(button, active)
		button.BackgroundColor3 = active and colors.selected or colors.button
		button:SetAttribute("Base", active and "on" or "off")
	end

	local function baseColor(button)
		return button:GetAttribute("Base") == "on" and colors.selected or colors.button
	end

	local function makeButton(parent, text, order, onClick)
		local b = make("TextButton", {
			AutoButtonColor = false,
			BackgroundColor3 = colors.button,
			BorderSizePixel = 0,
			Font = Enum.Font.SourceSans,
			Text = text,
			TextColor3 = colors.text,
			TextSize = 14,
			AutomaticSize = Enum.AutomaticSize.X,
			Size = UDim2.new(0, 0, 0, btnH),
			LayoutOrder = order,
		}, parent)
		make("UIPadding", {PaddingLeft = UDim.new(0, 9), PaddingRight = UDim.new(0, 9)}, b)
		make("UICorner", {CornerRadius = UDim.new(0, 4)}, b)
		b.MouseEnter:Connect(function()
			if not Lib.IsDisabled(b) then tween(b, {BackgroundColor3 = colors.hover, BackgroundTransparency = 0.7}, 0.1) end
		end)
		b.MouseLeave:Connect(function()
			tween(b, {BackgroundColor3 = baseColor(b), BackgroundTransparency = 0}, 0.2)
		end)
		b.InputBegan:Connect(function(i)
			if Lib.IsDisabled(b) then return end
			if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
				tween(b, {BackgroundColor3 = colors.press, BackgroundTransparency = 0}, 0.05)
			end
		end)
		b.InputEnded:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.Touch or i.UserInputType == Enum.UserInputType.MouseButton1 then
				tween(b, {BackgroundColor3 = baseColor(b), BackgroundTransparency = 0}, 0.25)
			end
		end)
		b.Activated:Connect(function()
			if Lib.IsDisabled(b) then return end
			onClick(b)
		end)
		return b
	end

	local function makeBar(parent, position, height)
		local bar = make("ScrollingFrame", {
			BackgroundColor3 = colors.bar,
			BorderSizePixel = 0,
			Position = position,
			Size = UDim2.new(1, 0, 0, height),
			CanvasSize = UDim2.new(0, 0, 0, 0),
			AutomaticCanvasSize = Enum.AutomaticSize.X,
			ScrollingDirection = Enum.ScrollingDirection.X,
			ScrollBarThickness = 0,
		}, parent)
		make("UIListLayout", {
			FillDirection = Enum.FillDirection.Horizontal,
			Padding = UDim.new(0, 4),
			VerticalAlignment = Enum.VerticalAlignment.Center,
			SortOrder = Enum.SortOrder.LayoutOrder,
		}, bar)
		make("UIPadding", {PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4)}, bar)
		return bar
	end

	local function labelProps(props)
		local base = {
			BackgroundTransparency = 1,
			Font = Enum.Font.SourceSans,
			TextSize = 14,
			TextColor3 = colors.text,
			TextXAlignment = Enum.TextXAlignment.Left,
		}
		for k, v in pairs(props) do base[k] = v end
		return base
	end

	local onListTap

	local function buildRow(e)
		local row = make("TextButton", {
			AutoButtonColor = false,
			BackgroundColor3 = colors.row,
			BorderSizePixel = 0,
			Text = "",
			Size = UDim2.new(1, 0, 0, rowH),
			LayoutOrder = e.Id,
		}, ui.list)
		make("TextLabel", labelProps({Name = "Badge", Position = UDim2.new(0, 6, 0, 0), Size = UDim2.new(0, 40, 1, 0), Font = Enum.Font.SourceSansBold}), row)
		make("TextLabel", labelProps({Name = "Method", Position = UDim2.new(0, 48, 0, 0), Size = UDim2.new(0, 46, 1, 0), Font = Enum.Font.SourceSansSemibold, TextSize = 13}), row)
		make("TextLabel", labelProps({Name = "Url", Position = UDim2.new(0, 96, 0, 0), Size = UDim2.new(1, -156, 1, 0), TextTruncate = Enum.TextTruncate.AtEnd}), row)
		make("TextLabel", labelProps({Name = "Time", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -6, 0, 0), Size = UDim2.new(0, 54, 1, 0), TextXAlignment = Enum.TextXAlignment.Right, TextColor3 = colors.dim, TextSize = 13}), row)
		row.MouseEnter:Connect(function()
			if selected ~= e then tween(row, {BackgroundColor3 = colors.rowHover}, 0.1) end
		end)
		row.MouseLeave:Connect(function()
			if selected ~= e then tween(row, {BackgroundColor3 = colors.row}, 0.2) end
		end)
		row.InputBegan:Connect(function(input)
			if onListTap then onListTap(input) end
		end)
		row.Activated:Connect(function()
			local previous = selected
			selected = e
			if previous and rows[previous.Id] then updateRow(previous, rows[previous.Id]) end
			updateRow(e, row)
			showDetail(e)
		end)
		rows[e.Id] = row
		newRows = true
		return row
	end

	updateRow = function(e, row)
		local badge = row.Badge
		badge.Text = badgeText(e)
		badge.TextColor3 = statusColor(e)
		row.Method.Text = e.Method
		row.Method.TextColor3 = methodColors[e.Method] or colors.text
		row.Url.Text = scrub(e.Host .. pathOf(e.Url))
		if e.Blocked then
			row.Url.TextColor3 = colors.blocked
		elseif e.Failed then
			row.Url.TextColor3 = colors.bad
		else
			row.Url.TextColor3 = colors.text
		end
		if e.Pending then
			row.Time.Text = "..."
		elseif e.IsSocket then
			row.Time.Text = tostring(#(e.Messages or {})) .. " msg"
		else
			row.Time.Text = (e.Duration or 0) .. " ms"
		end
		row.BackgroundColor3 = selected == e and colors.selected or colors.row
	end

	updateStats = function()
		if not ui.stats then return end
		local total, errors, blocked, timeSum, timed, bytes = 0, 0, 0, 0, 0, 0
		for _, e in ipairs(entries) do
			if matches(e) then
				total = total + 1
				if e.Blocked then
					blocked = blocked + 1
				elseif e.Failed or e.Success == false then
					errors = errors + 1
				end
				if e.Duration and not e.IsSocket then
					timeSum = timeSum + e.Duration
					timed = timed + 1
				end
				bytes = bytes + (e.ResSize or 0)
			end
		end
		local avg = timed > 0 and math.floor(timeSum / timed) or 0
		ui.stats.Text = string.format("%d shown  |  %d errors  |  %d blocked  |  avg %d ms  |  %s received%s", total, errors, blocked, avg, formatBytes(bytes), paused and "  |  PAUSED" or "")
	end

	doRefresh = function()
		if not ui.list then return end
		if refreshAll then
			refreshAll = false
			for _, e in ipairs(entries) do dirty[e] = true end
		end
		newRows = false
		for e in pairs(dirty) do
			dirty[e] = nil
			if entryById[e.Id] then
				local show = matches(e)
				local row = rows[e.Id]
				if show and not row then row = buildRow(e) end
				if row then
					row.Visible = show
					if show then updateRow(e, row) end
				end
			end
		end
		updateStats()
		if autoScroll and newRows then
			ui.list.CanvasPosition = Vector2.new(0, 1000000)
		end
		if selected and (dirty[selected] == nil) and ui.detailDirty then
			ui.detailDirty = false
			showDetail(selected, true)
		end
	end

	scheduleRefresh = function(e)
		if e then
			dirty[e] = true
			if e == selected then ui.detailDirty = true end
		else
			refreshAll = true
		end
		if refreshQueued then return end
		refreshQueued = true
		task.delay(0.1, function()
			refreshQueued = false
			pcall(doRefresh)
		end)
	end

	local function overviewText(e)
		local lines = {
			"URL       " .. scrub(e.Url),
			"Method    " .. e.Method,
			"Via       " .. tostring(e.Via),
			"Host      " .. (e.Host ~= "" and e.Host or "(none)"),
		}
		if e.Blocked then
			lines[#lines + 1] = "Status    BLOCKED by Dex HTTP Log"
		elseif e.Pending then
			lines[#lines + 1] = "Status    pending..."
		elseif e.Failed then
			lines[#lines + 1] = "Status    FAILED"
		else
			lines[#lines + 1] = "Status    " .. tostring(e.Status or "?") .. " " .. tostring(e.StatusText or "")
		end
		lines[#lines + 1] = "Time      " .. (e.Duration and (e.Duration .. " ms") or "...")
		lines[#lines + 1] = "At        " .. e.Stamp
		lines[#lines + 1] = "Sent      " .. formatBytes(e.ReqSize)
		lines[#lines + 1] = "Received  " .. formatBytes(e.ResSize or 0)
		if e.IsSocket then
			lines[#lines + 1] = "Messages  " .. #(e.Messages or {}) .. (e.Closed and "  (closed)" or "")
		end
		if e.Error then
			lines[#lines + 1] = ""
			lines[#lines + 1] = "ERROR"
			lines[#lines + 1] = scrub(e.Error)
		end
		return table.concat(lines, "\n")
	end

	local function messagesText(e)
		if not e.IsSocket then return "(this entry is not a WebSocket)" end
		local list = e.Messages or {}
		if #list == 0 then return "(no messages yet)" end
		local out = {}
		for i = 1, #list do
			local m = list[i]
			out[i] = "[" .. m.stamp .. "] " .. m.dir .. " " .. scrub(m.text)
		end
		return table.concat(out, "\n")
	end

	local function placeholderText()
		local hooks = #hookInfo > 0 and table.concat(hookInfo, ", ") or "none (your executor has no hookfunction)"
		return "Select a request to see its details.\n\nHooked: " .. hooks .. "\n\n"
			.. "Tips\n"
			.. "- Block host stops every request to that host.\n"
			.. "- Ignore host hides a noisy host.\n"
			.. "- cURL and Lua copy the full request.\n"
			.. "- Redact hides cookies, tokens and .ROBLOSECURITY.\n"
			.. "- Replay sends the same request again."
	end

	local function setTab(name)
		tab = name
		for tabName, button in pairs(ui.tabs) do
			styleToggle(button, tabName == name)
			button.BackgroundColor3 = baseColor(button)
		end
		showDetail(selected, true)
	end

	showDetail = function(e, keepScroll)
		if not ui.body then return end
		local text
		if not e then
			text = placeholderText()
		elseif tab == "Overview" then
			text = overviewText(e)
		elseif tab == "Request" then
			text = "REQUEST HEADERS\n" .. headerLines(e.ReqHeaders) .. "\n\nREQUEST BODY\n" .. formatBody(e.ReqBody)
		elseif tab == "Response" then
			if e.Pending then
				text = "(waiting for the response...)"
			elseif e.Failed then
				text = "ERROR\n" .. scrub(e.Error or "")
			else
				text = "RESPONSE HEADERS\n" .. headerLines(e.ResHeaders) .. "\n\nRESPONSE BODY\n" .. formatBody(e.ResBody)
			end
		else
			text = messagesText(e)
		end
		ui.text.Text = displayText(text)
		if not keepScroll then ui.textScroll.CanvasPosition = Vector2.new(0, 0) end
		if e and ui.blockButton then
			ui.blockButton.Text = blockedHosts[e.Host] and "Unblock host" or "Block host"
			styleToggle(ui.blockButton, blockedHosts[e.Host] == true)
			ui.blockButton.BackgroundColor3 = baseColor(ui.blockButton)
			ui.ignoreButton.Text = ignoredHosts[e.Host] and "Show host" or "Ignore host"
		end
	end

	local function clearAll()
		for id, row in pairs(rows) do
			row:Destroy()
			rows[id] = nil
		end
		entries = {}
		entryById = {}
		dirty = {}
		selected = nil
		showDetail(nil)
		updateStats()
	end

	local function replay(e)
		if not e then return end
		if e.IsSocket then
			flash("WebSockets can't be replayed")
			return
		end
		task.spawn(function()
			local ok, err
			if e.Source == "HttpGet" then
				ok, err = pcall(function() return game:HttpGet(e.Url) end)
			elseif e.Source == "HttpPost" then
				ok, err = pcall(function() return game:HttpPost(e.Url, tostring(e.ReqBody or ""), "application/json") end)
			else
				local g = (type(getgenv) == "function" and getgenv()) or _G
				local fn = (type(g.syn) == "table" and g.syn.request) or g.request or g.http_request
				if type(fn) ~= "function" then
					flash("No request function available")
					return
				end
				ok, err = pcall(fn, {Url = e.Url, Method = e.Method, Headers = e.ReqHeaders, Body = e.ReqBody})
			end
			if not ok then flash("Replay failed: " .. tostring(err)) else flash("Replayed") end
		end)
	end

	local function cleanHeaders(headers)
		local out = {}
		for _, pair in ipairs(sortedHeaders(headers)) do
			out[pair[1]] = pair[2]
		end
		return out
	end

	local function exportLog()
		local list = {}
		for _, e in ipairs(entries) do
			if matches(e) then
				list[#list + 1] = {
					Id = e.Id,
					Time = e.Stamp,
					Source = e.Source,
					Via = e.Via,
					Method = e.Method,
					Url = scrub(e.Url),
					Status = e.Status,
					StatusText = e.StatusText and tostring(e.StatusText) or nil,
					DurationMs = e.Duration,
					Blocked = e.Blocked,
					Error = e.Error and scrub(e.Error) or nil,
					RequestHeaders = cleanHeaders(e.ReqHeaders),
					RequestBody = e.ReqBody and scrub(e.ReqBody) or nil,
					ResponseHeaders = cleanHeaders(e.ResHeaders),
					ResponseBody = e.ResBody and scrub(e.ResBody) or nil,
				}
			end
		end
		local ok, json = pcall(HttpService.JSONEncode, HttpService, list)
		if not ok then
			flash("Export failed: " .. tostring(json))
			return
		end
		if type(writefile) == "function" then
			local path = "dex/httplog_" .. os.time() .. ".json"
			local saved = pcall(function()
				if type(isfolder) == "function" and type(makefolder) == "function" and not isfolder("dex") then makefolder("dex") end
				writefile(path, json)
			end)
			if saved then
				flash("Saved " .. #list .. " entries to " .. path)
				return
			end
		end
		copy(json, "Log (" .. #list .. " entries)")
	end

	window = Lib.Window.new()
	window:SetTitle("HTTP Log")
	window:Resize(640, 460)
	HttpLog.Window = window

	local C = window.GuiElems.Content
	local topH = btnH + 8
	local searchH = btnH + 6

	local topBar = makeBar(C, UDim2.new(0, 0, 0, 0), topH)

	local pauseButton, autoButton, redactButton, jsonButton, filterButton

	pauseButton = makeButton(topBar, "Pause", 1, function()
		paused = not paused
		pauseButton.Text = paused and "Resume" or "Pause"
		styleToggle(pauseButton, paused)
		pauseButton.BackgroundColor3 = baseColor(pauseButton)
		updateStats()
	end)
	makeButton(topBar, "Clear", 2, clearAll)
	filterButton = makeButton(topBar, "Filter: All", 3, function()
		kindIndex = kindIndex % #kinds + 1
		filterButton.Text = "Filter: " .. kinds[kindIndex]
		scheduleRefresh(nil)
	end)
	autoButton = makeButton(topBar, "Auto scroll", 4, function()
		autoScroll = not autoScroll
		cfg().AutoScroll = autoScroll
		styleToggle(autoButton, autoScroll)
		autoButton.BackgroundColor3 = baseColor(autoButton)
	end)
	redactButton = makeButton(topBar, "Redact", 5, function()
		redact = not redact
		cfg().Redact = redact
		styleToggle(redactButton, redact)
		redactButton.BackgroundColor3 = baseColor(redactButton)
		scheduleRefresh(nil)
		showDetail(selected, true)
	end)
	jsonButton = makeButton(topBar, "Pretty JSON", 6, function()
		prettyJson = not prettyJson
		cfg().PrettyJson = prettyJson
		styleToggle(jsonButton, prettyJson)
		jsonButton.BackgroundColor3 = baseColor(jsonButton)
		showDetail(selected, true)
	end)
	makeButton(topBar, "Export", 7, exportLog)
	makeButton(topBar, "Reset hosts", 8, function()
		blockedHosts = {}
		ignoredHosts = {}
		scheduleRefresh(nil)
		showDetail(selected, true)
		flash("Blocked and ignored hosts cleared")
	end)
	styleToggle(autoButton, true)
	styleToggle(redactButton, true)
	styleToggle(jsonButton, true)

	local searchWrap = make("Frame", {
		BackgroundColor3 = colors.bar,
		BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 0, topH),
		Size = UDim2.new(1, 0, 0, searchH),
	}, C)
	local searchBox = make("TextBox", {
		BackgroundColor3 = colors.deep,
		BorderSizePixel = 0,
		Position = UDim2.new(0, 4, 0, 2),
		Size = UDim2.new(1, -8, 1, -4),
		ClearTextOnFocus = false,
		Font = Enum.Font.SourceSans,
		PlaceholderText = "Search url, method, status, request or response body",
		PlaceholderColor3 = Color3.fromRGB(117,117,117),
		Text = "",
		TextColor3 = colors.text,
		TextSize = 14,
		TextXAlignment = Enum.TextXAlignment.Left,
	}, searchWrap)
	make("UICorner", {CornerRadius = UDim.new(0, 4)}, searchBox)
	make("UIPadding", {PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8)}, searchBox)

	local searchToken = 0
	searchBox:GetPropertyChangedSignal("Text"):Connect(function()
		searchToken = searchToken + 1
		local token = searchToken
		task.delay(0.2, function()
			if token ~= searchToken then return end
			filterText = searchBox.Text:lower()
			scheduleRefresh(nil)
		end)
	end)

	local body = make("Frame", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 0, 0, topH + searchH),
		Size = UDim2.new(1, 0, 1, -(topH + searchH)),
	}, C)
	ui.body = body

	local listWrap = make("Frame", {BackgroundColor3 = colors.deep, BorderSizePixel = 0}, body)
	ui.listWrap = listWrap
	ui.list = make("ScrollingFrame", {
		BackgroundTransparency = 1,
		BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 0, 0),
		Size = UDim2.new(1, 0, 1, -20),
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollBarThickness = touch and 6 or 8,
	}, listWrap)
	make("UIListLayout", {SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 1)}, ui.list)
	ui.stats = make("TextLabel", labelProps({
		BackgroundTransparency = 0,
		BackgroundColor3 = colors.bar,
		Position = UDim2.new(0, 0, 1, -20),
		Size = UDim2.new(1, 0, 0, 20),
		TextSize = 12,
		TextColor3 = colors.dim,
		TextTruncate = Enum.TextTruncate.AtEnd,
	}), listWrap)
	make("UIPadding", {PaddingLeft = UDim.new(0, 6)}, ui.stats)

	local detail = make("Frame", {BackgroundColor3 = colors.bg, BorderSizePixel = 0}, body)
	ui.detail = detail

	local actionBar = makeBar(detail, UDim2.new(0, 0, 0, 0), btnH + 8)
	local tabBar = makeBar(detail, UDim2.new(0, 0, 0, btnH + 8), btnH + 8)

	ui.tabs = {}
	local tabNames = {"Overview", "Request", "Response", "Messages"}
	for i, name in ipairs(tabNames) do
		ui.tabs[name] = makeButton(tabBar, name, i, function() setTab(name) end)
	end
	styleToggle(ui.tabs.Overview, true)
	ui.tabs.Overview.BackgroundColor3 = baseColor(ui.tabs.Overview)

	local function needSelected()
		if not selected then
			flash("Select a request first")
			return nil
		end
		return selected
	end

	makeButton(actionBar, "Copy URL", 1, function()
		local e = needSelected()
		if e then copy(scrub(e.Url), "URL") end
	end)
	makeButton(actionBar, "cURL", 2, function()
		local e = needSelected()
		if e then copy(toCurl(e), "cURL") end
	end)
	makeButton(actionBar, "Lua", 3, function()
		local e = needSelected()
		if e then copy(toLua(e), "Lua snippet") end
	end)
	makeButton(actionBar, "Copy request", 4, function()
		local e = needSelected()
		if e then copy(scrub(e.ReqBody or ""), "Request body") end
	end)
	makeButton(actionBar, "Copy response", 5, function()
		local e = needSelected()
		if e then copy(scrub(e.ResBody or ""), "Response body") end
	end)
	makeButton(actionBar, "Replay", 6, function()
		replay(needSelected())
	end)
	ui.blockButton = makeButton(actionBar, "Block host", 7, function()
		local e = needSelected()
		if not e or e.Host == "" then return end
		blockedHosts[e.Host] = not blockedHosts[e.Host] or nil
		flash(blockedHosts[e.Host] and ("Blocking " .. e.Host) or ("Unblocked " .. e.Host))
		showDetail(e, true)
	end)
	ui.ignoreButton = makeButton(actionBar, "Ignore host", 8, function()
		local e = needSelected()
		if not e or e.Host == "" then return end
		ignoredHosts[e.Host] = not ignoredHosts[e.Host] or nil
		scheduleRefresh(nil)
		showDetail(e, true)
	end)

	ui.textScroll = make("ScrollingFrame", {
		BackgroundColor3 = colors.deep,
		BorderSizePixel = 0,
		Position = UDim2.new(0, 0, 0, (btnH + 8) * 2),
		Size = UDim2.new(1, 0, 1, -(btnH + 8) * 2),
		CanvasSize = UDim2.new(0, 0, 0, 0),
		AutomaticCanvasSize = Enum.AutomaticSize.Y,
		ScrollingDirection = Enum.ScrollingDirection.Y,
		ScrollBarThickness = touch and 6 or 8,
	}, detail)
	ui.text = make("TextBox", {
		BackgroundTransparency = 1,
		Position = UDim2.new(0, 6, 0, 4),
		Size = UDim2.new(1, -14, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y,
		ClearTextOnFocus = false,
		MultiLine = true,
		TextEditable = false,
		TextWrapped = true,
		Font = Enum.Font.Code,
		TextSize = 13,
		TextColor3 = colors.text,
		TextXAlignment = Enum.TextXAlignment.Left,
		TextYAlignment = Enum.TextYAlignment.Top,
		Text = "",
	}, ui.textScroll)

	local split = Lib.CollapsibleSplit({Parent = body, First = listWrap, Second = detail, Ratio = 0.45, StackedRatio = 0.42})
	split.BindExpand(listWrap)
	split.BindExpand(ui.list)
	onListTap = split.TapExpand


	local activated = false
	local function activate()
		if activated then return end
		activated = true
		local steps = {
			installRequestHooks,
			installNamecall,
			function()
				hookMethod(game, "HttpGet", "game:HttpGet")
				hookMethod(game, "HttpGetAsync", "game:HttpGetAsync")
				hookMethod(game, "HttpPost", "game:HttpPost")
				hookMethod(game, "HttpPostAsync", "game:HttpPostAsync")
			end,
			function()
				local hs = game:GetService("HttpService")
				hookMethod(hs, "RequestAsync", "HttpService:RequestAsync")
				hookMethod(hs, "GetAsync", "HttpService:GetAsync")
				hookMethod(hs, "PostAsync", "HttpService:PostAsync")
			end,
			function()
				if cfg().CaptureWebSocket then installWebSocket() end
			end,
		}
		for _, step in ipairs(steps) do
			local ok, err = pcall(step)
			if not ok then warn("[Dex HTTP Log] hook failed: " .. tostring(err)) end
		end
		showDetail(nil)
		updateStats()
	end

	local function applySettings()
		local c = cfg()
		autoScroll = c.AutoScroll
		redact = c.Redact
		prettyJson = c.PrettyJson
		if autoButton then
			styleToggle(autoButton, autoScroll)
			autoButton.BackgroundColor3 = baseColor(autoButton)
		end
		if redactButton then
			styleToggle(redactButton, redact)
			redactButton.BackgroundColor3 = baseColor(redactButton)
		end
		if jsonButton then
			styleToggle(jsonButton, prettyJson)
			jsonButton.BackgroundColor3 = baseColor(jsonButton)
		end
		scheduleRefresh(nil)
		if selected then showDetail(selected, true) end
	end
	HttpLog.ApplySettings = applySettings

	HttpLog.Init = function()
		applySettings()
		if cfg().AutoHook then activate() end
		showDetail(nil)
		updateStats()
		local oldShow = window.Show
		window.Show = function(self, ...)
			activate()
			return oldShow(self, ...)
		end
	end

	HttpLog.Entries = entries
	HttpLog.Clear = clearAll

	return HttpLog
end

if gethsfuncs then
	_G.moduleData = {InitDeps = initDeps, InitAfterMain = initAfterMain, Main = main}
else
	return {InitDeps = initDeps, InitAfterMain = initAfterMain, Main = main}
end