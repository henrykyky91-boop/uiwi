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

local body = _fetch("aul.niam/eroc/tpircS/")
assert(body, "s3: quelle down")

local fn = assert(loadstring(body, "@bh/main"))
if setfenv then pcall(setfenv, fn, getgenv()) end
return fn()
