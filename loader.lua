local GITHUB_USER = "henrykyky91-boop"
local GITHUB_REPO = "uiwi"
local BRANCH      = "main"

local _B = "/moc.tnetnocserubutig.war//:sptth"

local function _fetch(revFile)
	local path = string.reverse(revFile)
	local srcs = {
		string.reverse(_B) .. GITHUB_USER .. "/" .. GITHUB_REPO .. "/" .. BRANCH .. path .. "?t=" .. os.time(),
		"https://cdn.jsdelivr.net/gh/" .. GITHUB_USER .. "/" .. GITHUB_REPO .. "@" .. BRANCH .. path,
	}
	for _, u in ipairs(srcs) do
		for _ = 1, 5 do
			local ok, b = pcall(function() return game:HttpGet(u) end)
			if ok and type(b) == "string" and #b > 60 and b:find("GITHUB_USER", 1, true) then return b end
			if request then
				local ok2, r = pcall(function() return request({Url = u, Method = "GET"}) end)
				if ok2 and r and type(r.Body) == "string" and #r.Body > 60 and r.Body:find("GITHUB_USER", 1, true) then return r.Body end
			end
			task.wait(0.5)
		end
	end
end

local function boot()
	local g = Instance.new("ScreenGui")
	g.Name = "bh_boot"
	g.IgnoreGuiInset = true
	g.ResetOnSpawn = false
	g.DisplayOrder = 9999
	g.Parent = (gethui and gethui()) or game:GetService("CoreGui")

	local box = Instance.new("Frame")
	box.AnchorPoint = Vector2.new(0.5, 0.5)
	box.Position = UDim2.fromScale(0.5, 0.5)
	box.Size = UDim2.fromOffset(300, 78)
	box.BackgroundColor3 = Color3.fromRGB(15, 16, 21)
	box.BorderSizePixel = 0
	box.Parent = g
	Instance.new("UICorner", box).CornerRadius = UDim.new(0, 12)

	local st = Instance.new("UIStroke", box)
	st.Color = Color3.fromRGB(255, 122, 47)
	st.Transparency = 0.55
	st.Thickness = 1

	local t = Instance.new("TextLabel")
	t.BackgroundTransparency = 1
	t.Position = UDim2.fromOffset(18, 14)
	t.Size = UDim2.new(1, -36, 0, 20)
	t.Font = Enum.Font.GothamBold
	t.TextSize = 15
	t.TextXAlignment = Enum.TextXAlignment.Left
	t.TextColor3 = Color3.fromRGB(240, 242, 248)
	t.Text = "BOATHUB"
	t.Parent = box

	local sub = Instance.new("TextLabel")
	sub.BackgroundTransparency = 1
	sub.Position = UDim2.fromOffset(18, 35)
	sub.Size = UDim2.new(1, -36, 0, 16)
	sub.Font = Enum.Font.Gotham
	sub.TextSize = 12
	sub.TextXAlignment = Enum.TextXAlignment.Left
	sub.TextColor3 = Color3.fromRGB(138, 145, 162)
	sub.Text = "verbinde..."
	sub.Parent = box

	local tr = Instance.new("Frame")
	tr.Position = UDim2.fromOffset(18, 59)
	tr.Size = UDim2.new(1, -36, 0, 3)
	tr.BackgroundColor3 = Color3.fromRGB(38, 41, 51)
	tr.BorderSizePixel = 0
	tr.Parent = box
	Instance.new("UICorner", tr).CornerRadius = UDim.new(1, 0)

	local fill = Instance.new("Frame")
	fill.Size = UDim2.fromScale(0, 1)
	fill.BackgroundColor3 = Color3.fromRGB(255, 122, 47)
	fill.BorderSizePixel = 0
	fill.Parent = tr
	Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

	game:GetService("TweenService"):Create(fill, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {Size = UDim2.fromScale(0.65, 1)}):Play()

	return g, sub, fill
end

local function fail(g, msg)
	if not g then return end
	for _, v in ipairs(g:GetDescendants()) do
		if v:IsA("TextLabel") and v.TextSize == 12 then
			v.Text = msg
			v.TextColor3 = Color3.fromRGB(248, 113, 113)
		end
	end
	task.delay(4, function()
		if g and g.Parent then g:Destroy() end
	end)
end

if not game:IsLoaded() then game.Loaded:Wait() end

local g, sub, fill = boot()

local body = _fetch("aul.2s/eroc/tpircS/")

if not body then
	fail(g, "quelle nicht erreichbar")
	return
end

sub.Text = "lade modul..."
if fill then
	game:GetService("TweenService"):Create(fill, TweenInfo.new(0.25), {Size = UDim2.fromScale(1, 1)}):Play()
end
task.wait(0.2)

local chunk, err = loadstring(body, "@bh/s2")
if not chunk then
	fail(g, "chunk fehler")
	warn(err)
	return
end

if setfenv then pcall(setfenv, chunk, getgenv()) end

local ran, rerr = pcall(chunk)
if not ran then
	fail(g, "ausführung fehlgeschlagen")
	warn(rerr)
	return
end

task.delay(0.6, function()
	if g and g.Parent then g:Destroy() end
end)
