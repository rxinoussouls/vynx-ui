local cloneref = (cloneref or function(o) return o end)
local ps = cloneref(game:GetService "Players")
local tw = cloneref(game:GetService "TweenService")
local run = cloneref(game:GetService "RunService")
local http = cloneref(game:GetService "HttpService")
local uis = cloneref(game:GetService "UserInputService")
local gui = cloneref(game:GetService "GuiService")
local ms = cloneref(game:GetService "MarketplaceService")
local cp = cloneref(game:GetService "ContentProvider")
local lp = ps.LocalPlayer
while not lp do
	lp = ps.LocalPlayer
	task.wait(0.05)
end
local rgb = Color3.fromRGB
local v2 = Vector2.new
local u2 = UDim2.new
local u2o = UDim2.fromOffset
local tins = table.insert

local VER = "v2.4.18"
local DISC = "https://discord.gg/f7ZJXEXFKP"
local FALLBACK = "https://jnkie.com/get-key/vynx"
local PROVS = {
	{
		id = "VYNX 12 HS",
		brand = "lv",
		tag = "Linkvertise",
		ttl = 43200,
		info = "Get key: Linkvertise / LootLabs ยท Active: Linkvertise ยท 1 HWID",
	},
	{
		id = "VYNX 12 HS LLS",
		brand = "ll",
		tag = "LootLabs",
		ttl = 43200,
		info = "Get key: Linkvertise / LootLabs ยท Active: LootLabs ยท 1 HWID",
	},
}

local function hasClip() return type(getclipboard or (Clipboard and Clipboard.get)) == "function" end
local function rdClip()
	local fn = getclipboard or (Clipboard and Clipboard.get) or nil
	if type(fn) ~= "function" then
		return nil, true
	end
	local ok, res = pcall(fn)
	if ok and type(res) == "string" then
		return res:match "^%s*(.-)%s*$", false
	end
	return nil, false
end

local cfn = type(clonefunction) == "function" and clonefunction or nil
local rEnv = type(getgenv) == "function" and ((cfn and cfn(getgenv)) or getgenv) or nil
local env = (rEnv and rEnv()) or _G
local function getgenv() return env end

pcall(function()
	local fn = setthreadidentity or set_thread_identity or setidentity
	if fn then
		fn(8)
	end
end)

local pKey = type(env.SCRIPT_KEY) == "string" and env.SCRIPT_KEY or nil
env.SCRIPT_KEY = nil
env.__VYNX_GUARD = nil
if _G and _G ~= env then
	_G.SCRIPT_KEY = nil
end

if env.ConfigManager then
	pcall(function()
		env.ConfigManager.Ready = false
		env.ConfigManager.AutoSave = false
		env.ConfigManager.SavePending = true
	end)
end
if env.VynxToggles then
	pcall(function()
		for _, tg in pairs(env.VynxToggles) do
			if tg and tg.Value == true and tg.SetValue then
				pcall(tg.SetValue, tg, false)
			end
		end
	end)
end
if env.VynxLibrary and env.VynxLibrary.Unload then
	pcall(env.VynxLibrary.Unload, env.VynxLibrary)
end

pcall(function()
	if _G.__VYNX_KeyCleanup then
		_G.__VYNX_KeyCleanup()
		_G.__VYNX_KeyCleanup = nil
	end
	if _G.__VYNX_ToggleGui and _G.__VYNX_ToggleGui.Parent then
		_G.__VYNX_ToggleGui:Destroy()
	end
	_G.__VYNX_ToggleGui = nil
	if env.__VYNX_ToggleGui and env.__VYNX_ToggleGui.Parent then
		env.__VYNX_ToggleGui:Destroy()
	end
	env.__VYNX_ToggleGui = nil
	local tgs = {}
	if gethui then
		pcall(function() tins(tgs, gethui()) end)
	end
	pcall(function() tins(tgs, cloneref(game:GetService "CoreGui")) end)
	pcall(function()
		local c = ps.LocalPlayer
		if c and c:FindFirstChild "PlayerGui" then
			tins(tgs, c.PlayerGui)
		end
	end)
	local killNames = {
		VYNX_ToggleGui = true,
		VYNX_MinimizeButton = true,
		Obsidian = true,
		ObsidianLoading = true,
		VYNX_BlackOverlayGui = true,
	}
	for _, par in ipairs(tgs) do
		if par then
			local doomed = {}
			for _, ch in ipairs(par:GetChildren()) do
				if killNames[ch.Name] then
					tins(doomed, ch)
				end
			end
			for _, d in ipairs(doomed) do
				pcall(function()
					if d and d.Parent then
						d.Parent = nil
					end
				end)
				pcall(d.Destroy, d)
			end
		end
	end
end)
task.wait(0.12)

local vk, vSeal = nil, nil
local closed = false
local pFail = false
local uRun = {}
env.__VYNX_UI_RUN = uRun
env.UI_CLOSED = false
pcall(function()
	if table and table.freeze then
		pcall(table.freeze, uRun)
	end
end)

local rHui = (type(gethui) == "function" and gethui) or nil
local function sHui()
	local ok, t = pcall(function()
		local h = rHui and rHui()
		if h and h:IsA "Instance" then
			return h
		end
	end)
	if ok and t then
		return t
	end
	local c = ps.LocalPlayer
	local pg = c and (c:FindFirstChild "PlayerGui" or c:WaitForChild("PlayerGui", 2))
	return pg or cloneref(game:GetService "CoreGui")
end
local gethui = sHui
pcall(function() env.gethui = sHui end)

local sLs = (cfn and cfn(loadstring)) or loadstring
local sPc = (cfn and cfn(pcall)) or pcall
local sXp = (cfn and cfn(xpcall)) or xpcall
local sIsC = type(iscclosure) == "function" and ((cfn and cfn(iscclosure)) or iscclosure) or nil
local sIsL = type(islclosure) == "function" and ((cfn and cfn(islclosure)) or islclosure) or nil
local sIfh = type(isfunctionhooked) == "function" and ((cfn and cfn(isfunctionhooked)) or isfunctionhooked) or nil
local sRaweq = type(rawequal) == "function" and ((cfn and cfn(rawequal)) or rawequal) or rawequal
local sHg = game and game.HttpGet and ((cfn and cfn(game.HttpGet)) or game.HttpGet) or nil
local sDi = debug and type(debug.info) == "function" and ((cfn and cfn(debug.info)) or debug.info) or nil
local sDu = debug and type(debug.getupvalue) == "function" and ((cfn and cfn(debug.getupvalue)) or debug.getupvalue)
	or nil
local sDt = debug and type(debug.traceback) == "function" and ((cfn and cfn(debug.traceback)) or debug.traceback) or nil
local sGrm = type(getrawmetatable) == "function" and ((cfn and cfn(getrawmetatable)) or getrawmetatable) or nil
local sBxor = bit32 and type(bit32.bxor) == "function" and ((cfn and cfn(bit32.bxor)) or bit32.bxor) or nil
local sBand = bit32 and type(bit32.band) == "function" and ((cfn and cfn(bit32.band)) or bit32.band) or nil
local sHf = type(hookfunction) == "function" and ((cfn and cfn(hookfunction)) or hookfunction) or nil
local sRf = type(restorefunction) == "function" and ((cfn and cfn(restorefunction)) or restorefunction) or nil
local sReq = (function()
	local r = request or http_request or (syn and syn.request) or (http and http.request) or (Fluxus and Fluxus.request)
	return (cfn and r and cfn(r)) or r
end)()
local baseC = {}
for _, fn in ipairs { sLs, sPc, sXp, sHg, sReq, sIsC, sIsL, sIfh, cfn, sDi, sDu, sDt, sGrm, sBxor } do
	if type(fn) == "function" then
		baseC[fn] = (not sIsC) or (sIsC(fn) == true)
	end
end

local function shaRaw(msg)
	local b32 = bit32
	if not b32 then
		return nil
	end
	local K = {
		0x428a2f98,
		0x71374491,
		0xb5c0fbcf,
		0xe9b5dba5,
		0x3956c25b,
		0x59f111f1,
		0x923f82a4,
		0xab1c5ed5,
		0xd807aa98,
		0x12835b01,
		0x243185be,
		0x550c7dc3,
		0x72be5d74,
		0x80deb1fe,
		0x9bdc06a7,
		0xc19bf174,
		0xe49b69c1,
		0xefbe4786,
		0x0fc19dc6,
		0x240ca1cc,
		0x2de92c6f,
		0x4a7484aa,
		0x5cb0a9dc,
		0x76f988da,
		0x983e5152,
		0xa831c66d,
		0xb00327c8,
		0xbf597fc7,
		0xc6e00bf3,
		0xd5a79147,
		0x06ca6351,
		0x14292967,
		0x27b70a85,
		0x2e1b2138,
		0x4d2c6dfc,
		0x53380d13,
		0x650a7354,
		0x766a0abb,
		0x81c2c92e,
		0x92722c85,
		0xa2bfe8a1,
		0xa81a664b,
		0xc24b8b70,
		0xc76c51a3,
		0xd192e819,
		0xd6990624,
		0xf40e3585,
		0x106aa070,
		0x19a4c116,
		0x1e376c08,
		0x2748774c,
		0x34b0bcb5,
		0x391c0cb3,
		0x4ed8aa4a,
		0x5b9cca4f,
		0x682e6ff3,
		0x748f82ee,
		0x78a5636f,
		0x84c87814,
		0x8cc70208,
		0x90befffa,
		0xa4506ceb,
		0xbef9a3f7,
		0xc67178f2,
	}
	local H = { 0x6a09e667, 0xbb67ae85, 0x3c6ef372, 0xa54ff53a, 0x510e527f, 0x9b05688c, 0x1f83d9ab, 0x5be0cd19 }
	msg = tostring(msg or "")
	local len = #msg
	local function u32(n)
		return string.char(
			b32.band(b32.rshift(n, 24), 255),
			b32.band(b32.rshift(n, 16), 255),
			b32.band(b32.rshift(n, 8), 255),
			b32.band(n, 255)
		)
	end
	local pad = msg
		.. string.char(128)
		.. string.rep(string.char(0), (56 - (len + 1) % 64) % 64)
		.. u32(math.floor(len / 536870912))
		.. u32((len * 8) % 4294967296)
	local w = {}
	for i = 1, #pad, 64 do
		for t = 1, 16 do
			local j = i + (t - 1) * 4
			local b1, b2, b3, b4 = string.byte(pad, j, j + 3)
			w[t] = b1 * 16777216 + b2 * 65536 + b3 * 256 + b4
		end
		for t = 17, 64 do
			local s0 = b32.bxor(b32.rrotate(w[t - 15], 7), b32.rrotate(w[t - 15], 18), b32.rshift(w[t - 15], 3))
			local s1 = b32.bxor(b32.rrotate(w[t - 2], 17), b32.rrotate(w[t - 2], 19), b32.rshift(w[t - 2], 10))
			w[t] = (w[t - 16] + s0 + w[t - 7] + s1) % 4294967296
		end
		local a, b, c, d, e, f, g, h = H[1], H[2], H[3], H[4], H[5], H[6], H[7], H[8]
		for t = 1, 64 do
			local S1 = b32.bxor(b32.rrotate(e, 6), b32.rrotate(e, 11), b32.rrotate(e, 25))
			local ch = b32.bxor(b32.band(e, f), b32.band(b32.bnot(e), g))
			local t1 = (h + S1 + ch + K[t] + w[t]) % 4294967296
			local S0 = b32.bxor(b32.rrotate(a, 2), b32.rrotate(a, 13), b32.rrotate(a, 22))
			local mj = b32.bxor(b32.band(a, b), b32.band(a, c), b32.band(b, c))
			local t2 = (S0 + mj) % 4294967296
			h = g
			g = f
			f = e
			e = (d + t1) % 4294967296
			d = c
			c = b
			b = a
			a = (t1 + t2) % 4294967296
		end
		H[1] = (H[1] + a) % 4294967296
		H[2] = (H[2] + b) % 4294967296
		H[3] = (H[3] + c) % 4294967296
		H[4] = (H[4] + d) % 4294967296
		H[5] = (H[5] + e) % 4294967296
		H[6] = (H[6] + f) % 4294967296
		H[7] = (H[7] + g) % 4294967296
		H[8] = (H[8] + h) % 4294967296
	end
	return string.format("%08x%08x%08x%08x%08x%08x%08x%08x", H[1], H[2], H[3], H[4], H[5], H[6], H[7], H[8])
end

local function sha(str)
	local out = nil
	sPc(function()
		if type(crypt) == "table" and type(crypt.hash) == "function" then
			out = crypt.hash(str, "sha256")
		elseif syn and syn.crypt and type(syn.crypt.hash) == "function" then
			out = syn.crypt.hash(str, "sha256")
		elseif type(sha256) == "function" then
			out = sha256(str)
		end
	end)
	if type(out) == "string" and #out == 64 then
		return string.lower(out)
	end
	local okF, fb = sPc(shaRaw, str)
	if okF and type(fb) == "string" and #fb == 64 then
		return fb
	end
	return nil
end

local function getHwid()
	local id = ""
	pcall(function()
		if type(gethwid) == "function" then
			id = tostring(gethwid() or "")
		end
	end)
	if id == "" then
		pcall(function()
			local ras = cloneref(game:GetService "RbxAnalyticsService")
			id = tostring(ras:GetClientId() or "")
		end)
	end
	return id
end

local curProv = PROVS[1]
local keyExp = nil
local bxor = (bit32 and bit32.bxor)
	or (bit and bit.bxor)
	or function(a, b)
		local r, m = 0, 1
		while a > 0 or b > 0 do
			if (a % 2) ~= (b % 2) then
				r = r + m
			end
			a = math.floor(a / 2)
			b = math.floor(b / 2)
			m = m * 2
		end
		return r
	end

local function kSec()
	local raw = getHwid() .. ":" .. tostring(lp.UserId) .. ":VYNX_KEY_V2"
	local d = sha(raw)
	if d then
		return d
	end
	local h = 2166136261
	for i = 1, #raw do
		h = (bxor(h, string.byte(raw, i)) * 16777619) % 4294967296
	end
	return string.format("%08x%08x", h, (#raw * 2654435761) % 4294967296)
end

local function dTag(msg)
	local full = kSec() .. "|" .. msg
	local d = sha(full)
	if d then
		return d
	end
	local s = 5381
	for i = 1, #full do
		s = (s * 33 + string.byte(full, i)) % 4294967296
	end
	return string.format("%08x", s)
end

local isMob = (function()
	if env.FORCE_MOBILE_UI or _G.FORCE_MOBILE_UI then
		return true
	end
	local ok, p = pcall(uis.GetPlatform, uis)
	if ok and (p == Enum.Platform.Android or p == Enum.Platform.IOS) then
		return true
	end
	local ten = false
	pcall(function() ten = gui:IsTenFootInterface() end)
	return (uis.TouchEnabled and not uis.KeyboardEnabled) or (ten == false and uis.TouchEnabled)
end)()

local sIcons = {
	["move"] = {
		Url = "rbxassetid://136111683851629",
		ImageRectOffset = Vector2.new(775, 450),
		ImageRectSize = Vector2.new(24, 24),
		Custom = true,
	},
	["move-diagonal-2"] = {
		Url = "rbxassetid://136111683851629",
		ImageRectOffset = Vector2.new(300, 900),
		ImageRectSize = Vector2.new(24, 24),
		Custom = true,
	},
	["gem"] = {
		Url = "rbxassetid://136111683851629",
		ImageRectOffset = Vector2.new(850, 750),
		ImageRectSize = Vector2.new(24, 24),
		Custom = true,
	},
	["key"] = {
		Url = "rbxassetid://136111683851629",
		ImageRectOffset = Vector2.new(600, 900),
		ImageRectSize = Vector2.new(24, 24),
		Custom = true,
	},
	["shield-check"] = {
		Url = "rbxassetid://136111683851629",
		ImageRectOffset = Vector2.new(600, 900),
		ImageRectSize = Vector2.new(24, 24),
		Custom = true,
	},
	["shield"] = {
		Url = "rbxassetid://136111683851629",
		ImageRectOffset = Vector2.new(750, 775),
		ImageRectSize = Vector2.new(24, 24),
		Custom = true,
	},
	["shield-alert"] = {
		Url = "rbxassetid://136111683851629",
		ImageRectOffset = Vector2.new(650, 850),
		ImageRectSize = Vector2.new(24, 24),
		Custom = true,
	},
	["users"] = {
		Url = "rbxassetid://135883070486325",
		ImageRectOffset = Vector2.new(325, 125),
		ImageRectSize = Vector2.new(24, 24),
		Custom = true,
	},
	["settings"] = {
		Url = "rbxassetid://136111683851629",
		ImageRectOffset = Vector2.new(825, 675),
		ImageRectSize = Vector2.new(24, 24),
		Custom = true,
	},
	["search"] = {
		Url = "rbxassetid://136111683851629",
		ImageRectOffset = Vector2.new(75, 675),
		ImageRectSize = Vector2.new(24, 24),
		Custom = true,
	},
}

local function cpIcon(ic)
	return {
		Url = ic.Url,
		ImageRectOffset = ic.ImageRectOffset,
		ImageRectSize = ic.ImageRectSize,
		Custom = true,
	}
end

local function hReq(opt)
	if sReq then
		local ok, res = pcall(sReq, opt)
		if ok and res then
			return res
		end
	end
	if opt and opt.Method == "GET" and sHg and game then
		local ok, body = sPc(sHg, game, opt.Url)
		if ok and body then
			return { StatusCode = 200, Status = 200, StatusMessage = "OK", Body = body }
		end
	end
	return nil
end

local repo = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"
local HASHES = {
	["Library.lua"] = {
		["00f396db6f7783723b8b97455e24e0bfa2e672fc854f37e7aa6fa8783201ca7c"] = true,
		["a5b21740a7c90d52e9731a3a41c0e5a8bf8550279e2cb6c90ad590bb88f0400a"] = true,
	},
}

local function vMod(path, rel)
	if not (isfile and readfile and isfile(path)) then
		return nil
	end
	local ok, raw = pcall(readfile, path)
	if not ok or type(raw) ~= "string" or #raw < 1000 then
		return nil
	end
	local allow = HASHES[rel]
	local dig = sha(raw)
	if allow and dig and allow[dig] then
		return raw
	end
	local sigP = path .. ".sig"
	if dig and isfile(sigP) then
		local okS, sigR = pcall(readfile, sigP)
		local cs = okS and type(sigR) == "string" and sigR:gsub("%s+", "") or ""
		if cs ~= "" and cs == dTag("obsidian:" .. rel .. ":" .. dig) then
			return raw
		end
	end
	return nil
end

local function ldMod(rel)
	local loc = vMod(rel, rel) or vMod("Obsidian/" .. rel, rel)
	if loc then
		local fn = sLs(loc)
		if fn then
			return fn()
		end
	end
	local res = hReq { Url = repo .. rel, Method = "GET" }
	local body = res and (res.StatusCode == nil or res.StatusCode == 200) and type(res.Body) == "string" and res.Body
		or nil
	if body and #body > 0 then
		local dig = sha(body)
		if writefile and makefolder and dig then
			pcall(function()
				if not (isfolder and isfolder "Obsidian") then
					makefolder "Obsidian"
				end
				if not (isfolder and isfolder "Obsidian/addons") then
					makefolder "Obsidian/addons"
				end
				writefile("Obsidian/" .. rel, body)
				writefile("Obsidian/" .. rel .. ".sig", dTag("obsidian:" .. rel .. ":" .. dig))
			end)
		end
		local fn = sLs(body)
		if fn then
			return fn()
		end
	end
	return nil
end

do
	local b64c = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
	local B64_EMB = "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"
	local B64_DSC = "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"
	pcall(function()
		if makefolder and not (isfolder and isfolder "VYNX") then
			pcall(makefolder, "VYNX")
		end
		for _, asset in ipairs {
			{ "VYNX/vynx_emblem_white_hd.png", B64_EMB, 5363 },
			{ "VYNX/discord_server_icon.png", B64_DSC, 1940 },
		} do
			local ep, encoded, length = asset[1], asset[2], asset[3]
			local need = true
			if isfile and isfile(ep) and readfile then
				local okR, cur = pcall(readfile, ep)
				if okR and type(cur) == "string" and #cur == length then
					need = false
				end
			end
			if need and writefile then
				local b = {}
				for i = 1, 64 do
					b[b64c:sub(i, i)] = i - 1
				end
				local out = {}
				for i = 1, #encoded, 4 do
					local c1, c2, c3, c4 =
						encoded:sub(i, i),
						encoded:sub(i + 1, i + 1),
						encoded:sub(i + 2, i + 2),
						encoded:sub(i + 3, i + 3)
					local chunk = ((b[c1] or 0) * 262144) + ((b[c2] or 0) * 4096) + ((b[c3] or 0) * 64) + (b[c4] or 0)
					tins(out, string.char(math.floor(chunk / 65536) % 256))
					if c3 ~= "=" then
						tins(out, string.char(math.floor(chunk / 256) % 256))
					end
					if c4 ~= "=" then
						tins(out, string.char(chunk % 256))
					end
				end
				local raw = table.concat(out)
				if #raw == length then
					pcall(writefile, ep, raw)
				end
			end
		end
	end)
end
local KFILE = "VYNX/Key/verified_key.dat"
local function ensDir()
	if makefolder then
		for _, d in ipairs { "VYNX", "VYNX/Configs", "VYNX/Key" } do
			if not (isfolder and isfolder(d)) then
				pcall(makefolder, d)
			end
		end
	end
end
ensDir()

local function safeGA(path)
	local ga = getcustomasset or getsynasset
	if not (ga and isfile and isfile(path)) then
		return nil
	end
	local ok, res = pcall(ga, path)
	if ok and type(res) == "string" and #res > 0 and (res:match "^rbxasset://" or res:match "^rbxassetid://" or res:match "^content://" or res:match "^file://") then
		return res
	end
	return nil
end

local imgCache = {}
local function resImg(id)
	if not id then
		return ""
	end
	local sid = tostring(id):gsub("%D", "")
	local ck = "__VYNX_RESOLVED_" .. (sid ~= "" and sid or tostring(id))
	local cached = imgCache[ck]
	if type(cached) == "string" and #cached > 0 then
		return cached
	end
	local lmap = {
		["89681834796147"] = "VYNX/vynx_emblem_white_hd.png",
		["88687035410708"] = "VYNX/discord_server_icon.png",
	}
	local lpth = lmap[sid]
	if lpth and isfile and isfile(lpth) then
		local cust = safeGA(lpth)
		if cust then
			imgCache[ck] = cust
			return cust
		end
	end
	if #sid > 0 then
		if sid == "88687035410708" then
			return resImg "89681834796147"
		end
		local url = "rbxassetid://" .. sid
		imgCache[ck] = url
		return url
	end
	return tostring(id)
end

local function isPngOrJpg(b)
	if type(b) ~= "string" or #b < 32 then
		return false
	end
	return b:sub(2, 4) == "PNG" or (string.byte(b, 1) == 0xFF and string.byte(b, 2) == 0xD8)
end

local function bindWebImg(im, fbLbl, path, url)
	local function applyCust()
		local cust = safeGA(path)
		if not cust or not (im and im.Parent) then
			return false
		end
		im.Image = cust
		task.spawn(function()
			pcall(cp.PreloadAsync, cp, { im })
			if im.Parent and im.IsLoaded and fbLbl and fbLbl.Parent then
				fbLbl.Visible = false
			end
		end)
		if im.IsLoaded or im.ContentImageSize.X > 0 then
			if fbLbl and fbLbl.Parent then
				fbLbl.Visible = false
			end
			return true
		end
		task.delay(0.35, function()
			if im and im.Parent and (im.IsLoaded or im.ContentImageSize.X > 0) and fbLbl and fbLbl.Parent then
				fbLbl.Visible = false
			end
		end)
		return true
	end
	if isfile and readfile and isfile(path) then
		local okR, raw = pcall(readfile, path)
		if okR and isPngOrJpg(raw) and applyCust() then
			return
		end
	end
	task.spawn(function()
		local r = hReq { Url = url, Method = "GET" }
		local b = r and (r.StatusCode == nil or r.StatusCode == 200) and r.Body or nil
		if isPngOrJpg(b) and writefile then
			ensDir()
			pcall(writefile, path, b)
			applyCust()
		end
	end)
end

task.spawn(function()
	local webAssets = {
		{ "VYNX/lv_logo.png", "https://icon.horse/icon/linkvertise.com" },
		{ "VYNX/ll_logo.png", "https://icon.horse/icon/lootlabs.gg" },
	}
	for _, wa in ipairs(webAssets) do
		if writefile and not (isfile and isfile(wa[1])) then
			task.spawn(function()
				local r = hReq { Url = wa[2], Method = "GET" }
				local b = r and (r.StatusCode == nil or r.StatusCode == 200) and r.Body or nil
				if isPngOrJpg(b) then
					ensDir()
					pcall(writefile, wa[1], b)
				end
			end)
		end
	end
	local pre = {
		"rbxassetid://89681834796147",
		resImg "88687035410708",
		"rbxassetid://135883070486325",
		"rbxassetid://136111683851629",
	}
	local emb = safeGA "VYNX/vynx_emblem_white_hd.png"
	if emb then
		tins(pre, emb)
	end
	local dsc = safeGA "VYNX/discord_server_icon.png"
	if dsc then
		tins(pre, dsc)
	end
	pcall(cp.PreloadAsync, cp, pre)
end)

local function xEnc(str, sec)
	local out = {}
	for i = 1, #str do
		local kb = string.byte(sec, ((i - 1) % #sec) + 1)
		tins(out, string.format("%02x", bxor(string.byte(str, i), (kb + i * 17) % 256)))
	end
	return table.concat(out)
end

local function xDec(hex, sec)
	if type(hex) ~= "string" or #hex == 0 or (#hex % 2 ~= 0) then
		return nil
	end
	local out = {}
	for i = 1, #hex / 2 do
		local bv = tonumber(hex:sub((i - 1) * 2 + 1, i * 2), 16)
		if not bv then
			return nil
		end
		local kb = string.byte(sec, ((i - 1) % #sec) + 1)
		local o = bxor(bv, (kb + i * 17) % 256)
		if o < 32 or o > 126 then
			return nil
		end
		tins(out, string.char(o))
	end
	return table.concat(out)
end

local LEGACY = {
	"VYNX/Key/license.dat",
	"VYNX/Key/verified_key.txt",
	"VYNX/verified_key.txt",
	"verified_key.txt",
	"VYNX/ๅฏๅ_่ฎค่ฏ.dat",
}
local function wipLeg()
	if isfile and delfile then
		for _, p in ipairs(LEGACY) do
			if isfile(p) then
				pcall(delfile, p)
			end
		end
	end
end

local function clrKey()
	keyExp = nil
	ensDir()
	if delfile and isfile then
		if isfile(KFILE) then
			pcall(delfile, KFILE)
		end
		wipLeg()
	elseif writefile then
		pcall(writefile, KFILE, "")
	end
end

local function saveKey(k, ttl)
	if not (k and #k > 0) then
		return
	end
	local ck = k:gsub("%s+", "")
	if #ck == 0 then
		return
	end
	ensDir()
	if writefile then
		local enc = xEnc(ck, kSec())
		local exp = os.time() + (ttl or curProv.ttl or 43200)
		keyExp = exp
		local hh = dTag "hwid"
		local okJ, js = pcall(http.JSONEncode, http, {
			v = 2,
			h = hh,
			e = exp,
			d = enc,
			s = dTag(hh .. ":" .. tostring(exp) .. ":" .. enc),
		})
		if okJ and type(js) == "string" then
			pcall(writefile, KFILE, js)
		end
		wipLeg()
	end
end

local function loadKey()
	wipLeg()
	keyExp = nil
	if isfile and readfile and isfile(KFILE) then
		local ok, raw = pcall(readfile, KFILE)
		if ok and type(raw) == "string" and #raw > 0 then
			local okD, o = pcall(http.JSONDecode, http, raw)
			if okD and type(o) == "table" and o.v == 2 and type(o.d) == "string" and type(o.e) == "number" then
				local hh = dTag "hwid"
				if o.h == hh and o.s == dTag(hh .. ":" .. tostring(o.e) .. ":" .. o.d) and os.time() < o.e then
					local dec = xDec(o.d, kSec())
					if dec and #dec > 0 then
						keyExp = o.e
						return dec
					end
				end
			end
			clrKey()
		end
	end
	if pKey and #pKey > 0 then
		local mk = pKey:gsub("%s+", "")
		if #mk > 0 then
			return mk
		end
	end
	return nil
end

local CF_EVENT_URL = "https://vynx-delivery.vynx-studio-auth.workers.dev/event"
local tamperSent = false
local function getExecName()
	local n = "unknown"
	pcall(function()
		local fn = env.identifyexecutor or _G.identifyexecutor or env.getexecutorname or _G.getexecutorname
		if type(fn) == "function" then
			local a, b = fn()
			if type(a) == "string" and #a > 0 then
				n = b and (a .. " " .. tostring(b)) or a
			end
		end
	end)
	return tostring(n):sub(1, 48)
end

local function sendEvent(evName, extra, sync)
	if type(sReq) ~= "function" then
		return nil
	end
	local hRaw = getHwid()
	local hHash = (hRaw ~= "" and (sha(hRaw) or hRaw)) or ""
	local payload = {
		event = evName,
		username = lp and lp.Name or "",
		userId = lp and tostring(lp.UserId) or "",
		placeId = tostring(game.PlaceId),
		jobId = tostring(game.JobId or ""),
		executor = getExecName(),
		hwidHash = hHash,
	}
	if type(extra) == "table" then
		for k, v in pairs(extra) do
			payload[k] = v
		end
	end
	local okJ, bodyStr = pcall(http.JSONEncode, http, payload)
	if not okJ or type(bodyStr) ~= "string" then
		return nil
	end
	local reqOpts = {
		Url = CF_EVENT_URL,
		Method = "POST",
		Headers = {
			["Content-Type"] = "application/json",
			["x-vynx-exec"] = payload.executor,
			["x-vynx-user"] = payload.username,
			["x-vynx-uid"] = payload.userId,
			["x-vynx-pid"] = payload.placeId,
			["x-vynx-job"] = payload.jobId,
			["x-vynx-hwid"] = payload.hwidHash,
		},
		Body = bodyStr,
	}
	if sync then
		local okR, res = pcall(sReq, reqOpts)
		if okR and type(res) == "table" and type(res.Body) == "string" then
			local okD, dec = pcall(http.JSONDecode, http, res.Body)
			if okD and type(dec) == "table" then
				return dec
			end
		end
		return nil
	end
	task.spawn(function() pcall(sReq, reqOpts) end)
	return nil
end

local JHASH = {
	["393b8926b06b31e3f6ec51d6e4f60541bdd462fb976b9806ad0bcc0b17d2a551"] = true,
}
local jMod, jChk, jLnk = nil, nil, nil
local function repTamper(why)
	if not tamperSent then
		tamperSent = true
		sendEvent("tamper_alert", { reason = tostring(why or "tamper"), anomaly = 95 }, false)
	end
	return false
end

local ishCanaryDone, lsWrapDone = false, false
local function chkTamper()
	if closed or env.__VYNX_UI_RUN ~= uRun then
		return false
	end
	local function luaProbe() return 1 end
	if (sIsC and sIsC(luaProbe)) or (sIsL and not sIsL(luaProbe)) or (sDi and sDi(luaProbe, "s") == "[C]") then
		return repTamper "isc_spoofed"
	end
	if not ishCanaryDone then
		ishCanaryDone = true
		if sIfh and sHf and cfn and sBand then
			local _probe = cfn(sBand)
			if type(_probe) == "function" and not sIfh(_probe) then
				local _okP = sPc(sHf, _probe, function(a) return a end)
				local _seen = sIfh(_probe)
				if sRf then
					sPc(sRf, _probe)
				end
				_probe = nil
				if _okP and _seen ~= true then
					return repTamper "ish_spoofed"
				end
			end
		end
	end
	if not lsWrapDone then
		lsWrapDone = true
		if sIfh and newcclosure and sXp and sDi and type(sLs) == "function" then
			local _f2s
			local _okL = sXp(function() return sLs() end, function() _f2s = sDi(2, "s") end)
			if not _okL and _f2s ~= "[C]" then
				return repTamper "ls_wrapped"
			end
		end
	end
	if sIfh then
		for fn in pairs(baseC) do
			local okH, hk = sPc(sIfh, fn)
			if okH and hk == true then
				return repTamper "hook_core"
			end
		end
		if type(jChk) == "function" then
			local okH, hk = sPc(sIfh, jChk)
			if okH and hk == true then
				return repTamper "hook_check_key"
			end
		end
	end
	for fn, wasC in pairs(baseC) do
		if wasC then
			if (sIsC and sIsC(fn) ~= true) or (sIsL and sIsL(fn) == true) then
				return repTamper "cclosure_replaced"
			end
			if sDi then
				local okI, src, ln = sPc(sDi, fn, "sl")
				if okI and (src ~= "[C]" or ln ~= -1) then
					return repTamper "cclosure_replaced"
				end
			end
		end
	end
	if jMod then
		if not sRaweq(jMod.check_key, jChk) or jMod.service ~= "VYNX" or jMod.identifier ~= "1116299" then
			return repTamper "junkie_sdk_tamper"
		end
	end
	return true
end

local function ensJunk()
	if isfile and delfile and isfile "VYNX/junkie_sdk.lua" then
		sPc(delfile, "VYNX/junkie_sdk.lua")
	end
	if jMod and type(jMod.check_key) == "function" and sRaweq(jMod.check_key, jChk) then
		jMod.provider = curProv.id
		return jMod
	end
	for _ = 1, 3 do
		local ok, sdk = sPc(function()
			local body = nil
			local res = hReq { Url = "https://jnkie.com/sdk/library.lua", Method = "GET" }
			if res and (res.StatusCode == nil or res.StatusCode == 200) and type(res.Body) == "string" then
				body = res.Body
			end
			if (not body or #body <= 1000) and sHg and game then
				local okG, gb = sPc(sHg, game, "https://jnkie.com/sdk/library.lua")
				if okG and type(gb) == "string" then
					body = gb
				end
			end
			if type(body) == "string" and #body > 1000 then
				local dig = sha(body)
				if dig and JHASH[dig] then
					local fn = sLs(body)
					if fn then
						return fn()
					end
				end
			end
		end)
		if ok and sdk and type(sdk) == "table" and type(sdk.check_key) == "function" then
			jMod = sdk
			jMod.service = "VYNX"
			jMod.identifier = "1116299"
			jMod.provider = curProv.id
			jChk = sdk.check_key
			jLnk = sdk.get_key_link
			return jMod
		end
		task.wait(0.2)
	end
	return jMod
end
task.spawn(function() sPc(ensJunk) end)

local KERR = {
	KEY_INVALID = "Key not found. Check for typos.",
	KEY_EXPIRED = "Key expired. Grab a new one.",
	HWID_BANNED = "Hardware banned.",
	KEY_INVALIDATED = "Key was disabled.",
	ALREADY_USED = "One-time key already used.",
	HWID_MISMATCH = "HWID limit hit. Reset it on the dashboard.",
	SERVICE_NOT_FOUND = "Service unavailable.",
	SERVICE_MISMATCH = "Wrong service for this key.",
	PREMIUM_REQUIRED = "Premium key required.",
	ERROR = "Network failed. Try again.",
}

local function verKey(k)
	if not chkTamper() then
		return false, "Integrity check failed."
	end
	if not k then
		return false, "Enter a key first."
	end
	local ck = k:gsub("%s+", "")
	if #ck == 0 then
		return false, "Enter a key first."
	end
	ensJunk()
	if not jMod or type(jMod.check_key) ~= "function" or not chkTamper() then
		return false, "Key server didn't load. Try again."
	end
	local ok, res = sPc(jChk, ck)
	if not chkTamper() then
		return false, "Integrity check failed."
	end
	local kfp = sha(ck) or ""
	if not ok or type(res) ~= "table" then
		sendEvent("key_fail", { key = ck, keyFp = kfp, reason = "network_or_sdk_err" }, false)
		return false, "Check failed. Try again."
	end
	if res.valid == true or res.success == true then
		env.__VYNX_KEYFP = kfp
		local evRes = sendEvent("key_ok", { key = ck, keyFp = kfp, reason = tostring(res.message or "valid") }, true)
		if type(evRes) == "table" and type(evRes.session) == "string" and #evRes.session > 0 then
			env.__VYNX_SESSION = evRes.session
		end
		return true, "Key accepted"
	end
	local err = tostring(res.error or res.message or "Bad or expired key")
	sendEvent("key_fail", { key = ck, keyFp = kfp, reason = err }, false)
	if KERR[err] then
		return false, KERR[err]
	end
	if err:match "^http %d+" then
		return false, "Server returned " .. err
	end
	return false, err
end

local function getUrl(pvId)
	local chosen = pvId or curProv.id
	sendEvent("get_key", { reason = "provider:" .. tostring(chosen) }, false)
	ensJunk()
	if jMod and type(jMod.get_key_link) == "function" then
		jMod.provider = chosen
		local ok, res = pcall(jMod.get_key_link)
		if ok and type(res) == "string" and res:match "^https?://" then
			return res
		elseif ok and type(res) == "table" and type(res.link) == "string" and res.link:match "^https?://" then
			return res.link
		end
	end
	return FALLBACK
end

local function fmtTtl()
	if keyExp and keyExp > os.time() then
		local rem = keyExp - os.time()
		return string.format("SAVED TTL: %dh %02dm", math.floor(rem / 3600), math.floor((rem % 3600) / 60))
	end
	return string.format("KEY: %s ยท HWID 1/1", string.upper(curProv.tag))
end

local GNAMES = {
	[97289366402005] = "Fake an Egg",
	[122969114308489] = "Find Animal Bones",
	[107192230357786] = "Fish for Secret Animals!",
	[129081220403721] = "Throw a Seed",
	[120105249098353] = "Glue Sea",
	[75687962646869] = "+1 Gun Forge",
	[124780003623150] = "Realistic Ragdoll MMA",
	[128828638194450] = "[UPD 1] STAND OUT",
	[83048653078891] = "Criminal Simulator",
	[73251213967624] = "Criminal Simulator",
	[105289952443776] = "A Bizarre Run",
	[108055619068945] = "A Bizarre Run",
	[85829558919037] = "Anime Nexus RNG X",
	[125730095621404] = "Break and Steal",
}

local CAT = {
	{
		placeId = 97289366402005,
		universeId = 10769384180,
		name = "Fake an Egg",
		ver = VER,
		st = "WORKING",
		feats = {
			"Offline Cash + Egg Auto Collect",
			"Egg Sniping & Live ESP",
			"Mutation Machine Auto Run",
			"Auto Like, Pets & Index Shop",
		},
	},
	{
		placeId = 129081220403721,
		universeId = 10775182046,
		name = "Throw a Seed",
		ver = VER,
		st = "WORKING",
		feats = {
			"Auto Throw + Perfect Timing",
			"Best Plants & Garden Auto Place",
			"Harvest, Fuse & Strength Farm",
			"Seed Shop & Code Redeemer",
		},
	},
	{
		placeId = 107192230357786,
		universeId = 10774303559,
		name = "Fish for Secret Animals!",
		ver = VER,
		st = "WORKING",
		feats = {
			"Auto Fish (25-Pt Perfect Lock)",
			"Fast Catch + Rod/Bait Buyer",
			"Pens, Beasts & Nest Filler",
			"Workout Gym & Daily Claims",
		},
	},
	{
		placeId = 124780003623150,
		universeId = 10774810800,
		name = "Realistic Ragdoll MMA",
		ver = VER,
		st = "WORKING",
		feats = {
			"Auto Combat AI + Auto Slip/Block",
			"Auto Replay Bot & PvP Queue/Invite",
			"Style/Move Auto Spin & Safe PvP",
			"Auto Quests, Season & Codes",
		},
	},
}

local LOGS = {
	{
		ver = VER,
		game = "Realistic Ragdoll MMA",
		notes = "Added ROFC combat AI, auto replay, PvP tools, and style/move auto spin.",
	},
	{ ver = VER, game = "Fake an Egg", notes = "Switched to Obsidian menu with egg sniping and mutation runs." },
	{ ver = VER, game = "Throw a Seed", notes = "Timing-locked throws with garden auto-place and fuse." },
	{ ver = VER, game = "Fish for Secret Animals!", notes = "25-pt catch lock plus pen and gym loops." },
}

local curCat = nil
for _, e in ipairs(CAT) do
	if e.placeId == game.PlaceId then
		curCat = e
		break
	end
end

local UCACHE = {}
local function iconUrl(pid, onUrl)
	for _, e in ipairs(CAT) do
		if e.placeId == pid and e.universeId then
			return "rbxthumb://type=GameIcon&id=" .. tostring(e.universeId) .. "&w=150&h=150"
		end
	end
	if UCACHE[pid] then
		return UCACHE[pid]
	end
	if type(onUrl) == "function" then
		task.spawn(function()
			local resUrl = nil
			pcall(function()
				local r = hReq {
					Url = "https://apis.roblox.com/universes/v1/places/" .. tostring(pid) .. "/universe",
					Method = "GET",
				}
				if r and (r.StatusCode == nil or r.StatusCode == 200) and type(r.Body) == "string" then
					local okD, d = pcall(http.JSONDecode, http, r.Body)
					if okD and type(d) == "table" and tonumber(d.universeId) then
						resUrl = "rbxthumb://type=GameIcon&id=" .. tostring(d.universeId) .. "&w=150&h=150"
					end
				end
			end)
			if resUrl then
				UCACHE[pid] = resUrl
				pcall(onUrl, resUrl)
			end
		end)
	end
	return "rbxthumb://type=Asset&id=" .. tostring(pid) .. "&w=150&h=150"
end

local function tgtName()
	local n = GNAMES[game.PlaceId]
	if not n then
		local ok, info = pcall(ms.GetProductInfo, ms, game.PlaceId)
		n = (ok and type(info) == "table" and type(info.Name) == "string" and #info.Name > 0 and info.Name)
			or ("Place " .. tostring(game.PlaceId))
	end
	return n
end

local function launchKey()
	if env.__VYNX_KeyWindowOpen then
		return
	end
	env.__VYNX_KeyWindowOpen = true
	if _G.__VYNX_KeyCleanup then
		pcall(_G.__VYNX_KeyCleanup)
		_G.__VYNX_KeyCleanup = nil
	end
	pcall(function()
		for _, c in ipairs(sHui():GetChildren()) do
			if c.Name == "Obsidian" then
				c:Destroy()
			end
		end
	end)
	pcall(function()
		uis.MouseIconEnabled = true
		uis.MouseBehavior = Enum.MouseBehavior.Default
	end)

	local L = ldMod "Library.lua"
	if not L then
		return
	end
	local O = L.Options
	sendEvent("ui_open", { reason = "key_window" }, false)
	local kAcc = false
	local grads, flows, logos = {}, {}, {}
	local div, beam, wStroke, rConn, fConn = nil, nil, nil, nil, nil

	local function disConns()
		if rConn then
			pcall(rConn.Disconnect, rConn)
			rConn = nil
		end
		if fConn then
			pcall(fConn.Disconnect, fConn)
			fConn = nil
		end
	end

	pcall(L.OnUnload, L, function()
		disConns()
		if not kAcc and env.__VYNX_UI_RUN == uRun then
			closed = true
			env.UI_CLOSED = true
		end
	end)

	local c1 = rgb(125, 85, 255)
	local c2 = rgb(69, 196, 255)
	local PEAK = rgb(255, 255, 255)
	local PAL = ColorSequence.new {
		ColorSequenceKeypoint.new(0.00, c1),
		ColorSequenceKeypoint.new(0.30, c2),
		ColorSequenceKeypoint.new(0.50, PEAK),
		ColorSequenceKeypoint.new(0.70, c2),
		ColorSequenceKeypoint.new(1.00, c1),
	}

	L.Scheme.AccentColor = c1
	L.Scheme.BackgroundColor = rgb(9, 7, 14)
	L.Scheme.MainColor = rgb(14, 12, 21)
	L.Scheme.OutlineColor = rgb(62, 50, 92)
	if not keyExp then
		pcall(loadKey)
	end

	local function unreg(x)
		if L and L.Registry then
			L.Registry[x] = nil
		end
	end
	local function mkCorner(p, r)
		local c = Instance.new "UICorner"
		c.CornerRadius = UDim.new(0, r)
		c.Parent = p
		return c
	end
	local function mkStroke(p, col, th, tr)
		local s = Instance.new "UIStroke"
		s.Color = col
		s.Thickness = th or 1.0
		s.Transparency = tr or 0
		s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		s.Parent = p
		return s
	end
	local function mkGrad(p, rot, col, tr)
		local g = Instance.new "UIGradient"
		g.Rotation = rot or 0
		g.Color = col
		if tr then
			g.Transparency = tr
		end
		g.Parent = p
		return g
	end

	local function appG(el)
		if not el then
			return
		end
		pcall(function()
			if el:IsA "ImageLabel" or el:IsA "ImageButton" then
				el.ImageColor3 = rgb(255, 255, 255)
				el.ImageTransparency = 0
				el.BackgroundTransparency = 1
			elseif el:IsA "TextLabel" or el:IsA "TextButton" then
				el.TextColor3 = rgb(255, 255, 255)
				el.TextTransparency = 0
			end
			unreg(el)
			local seen = false
			for _, v in ipairs(logos) do
				if v == el then
					seen = true
					break
				end
			end
			if not seen then
				tins(logos, el)
			end
			local g = el:FindFirstChild "KeyLogoGradient"
			if not g then
				g = mkGrad(el, 45, PAL)
				g.Name = "KeyLogoGradient"
				tins(grads, g)
			end
			g.Color = PAL
			if not el:GetAttribute "VYNX_KeyGradBound" then
				el:SetAttribute("VYNX_KeyGradBound", true)
				el.ChildAdded:Connect(function(ch)
					if ch:IsA "TextLabel" and ch.Name == "__IconFont" then
						appG(ch)
					end
				end)
			end
			for _, ch in ipairs(el:GetChildren()) do
				if ch:IsA "TextLabel" and ch.Name == "__IconFont" then
					appG(ch)
				end
			end
		end)
	end

	local function styleEmblem(im, px)
		if not im or not im.Parent then
			return
		end
		pcall(function()
			local s = px or 22
			im.Size = u2o(s, s)
			im.AnchorPoint = v2(0.5, 0.5)
			im.Position = UDim2.fromScale(0.5, 0.5)
			im.BackgroundTransparency = 1
			im.ClipsDescendants = false
			if im:IsA "ImageLabel" or im:IsA "ImageButton" then
				im.ScaleType = Enum.ScaleType.Fit
				im.ImageColor3 = rgb(255, 255, 255)
				im.ImageTransparency = 0
				im.SizeConstraint = Enum.SizeConstraint.RelativeXY
				im.ImageRectOffset = v2(0, 0)
				im.ImageRectSize = v2(0, 0)
			end
			appG(im)
		end)
	end

	local function tabIc(ic)
		if not ic or not (ic:IsA "ImageLabel" or ic:IsA "TextLabel") or ic.Name == "DiscordGuildIcon" then
			return
		end
		ic.AnchorPoint = v2(0.5, 0.5)
		ic.Position = UDim2.fromScale(0.5, 0.5)
		ic.Size = u2o(22, 22)
		ic.BackgroundTransparency = 1
		if ic:IsA "ImageLabel" then
			ic.ScaleType = Enum.ScaleType.Fit
			ic.ImageColor3 = rgb(255, 255, 255)
			ic.ImageTransparency = 0
		end
		unreg(ic)
		local pad = ic.Parent and ic.Parent:IsA "GuiObject" and ic.Parent:FindFirstChildWhichIsA "UIPadding"
		if pad then
			pad.PaddingLeft = UDim.new(0, 0)
			pad.PaddingRight = UDim.new(0, 0)
			pad.PaddingTop = UDim.new(0, 0)
			pad.PaddingBottom = UDim.new(0, 0)
		end
		appG(ic)
	end

	local skipImgs = {
		DiscordGuildIcon = true,
		GameThumbImage = true,
		AvatarThumbImage = true,
		VYNX_Logo_LV = true,
		VYNX_Logo_LL = true,
	}
	local function regLogo(d)
		if not (d:IsA "ImageLabel" or d:IsA "ImageButton" or d:IsA "TextLabel") then
			return
		end
		task.defer(function()
			if not d or not d.Parent then
				return
			end
			local p = d.Parent
			if skipImgs[d.Name] or (p and (p.Name == "VYNX_GuildCard" or p.Name:match "^VYNX_Badge_")) then
				return
			end
			local img = ""
			if d:IsA "ImageLabel" or d:IsA "ImageButton" then
				pcall(function() img = tostring(d.Image) end)
			end
			local isTextIcon = d:IsA "TextLabel"
				and (
					d.Name == "MoveIconImage"
					or d.Name == "WindowResizeIcon"
					or d.Name == "TabIcon"
					or (d.AnchorPoint.X == 1 and d.SizeConstraint == Enum.SizeConstraint.RelativeYY and p and p.Name == "TopBar")
					or (p and p.Name == "ResizeButton")
					or (p and p.Name == "GroupboxTop" and d.Size.X.Offset == 22)
					or (p and p.Name == "ButtonHolder" and d.SizeConstraint == Enum.SizeConstraint.RelativeXY)
				)
			if d:IsA "TextLabel" and not isTextIcon then
				return
			end
			local isMv = d.Name == "MoveIconImage"
				or img:find "10734900011"
				or (d.AnchorPoint.X == 1 and d.SizeConstraint == Enum.SizeConstraint.RelativeYY and p and p:IsA "Frame")
				or (p and p.Name == "TopBar" and d.AnchorPoint.X == 1)
			if isMv then
				d.Name = "MoveIconImage"
				if d:IsA "ImageLabel" or d:IsA "ImageButton" then
					d.Image = "rbxassetid://136111683851629"
					d.ImageRectOffset = Vector2.new(775, 450)
					d.ImageRectSize = Vector2.new(24, 24)
					d.ImageColor3 = rgb(255, 255, 255)
					d.ImageTransparency = 0
				end
				d.BackgroundTransparency = 1
				d.ClipsDescendants = false
				appG(d)
				return
			end
			local isRs = d.Name == "WindowResizeIcon"
				or d.Name == "ResizeGrabberIcon"
				or img:find "10734898934"
				or (p and p:IsA "TextButton" and p.SizeConstraint == Enum.SizeConstraint.RelativeYY)
				or (p and p.Name == "ResizeButton")
			if isRs then
				d.Name = "WindowResizeIcon"
				if d:IsA "ImageLabel" or d:IsA "ImageButton" then
					d.Image = "rbxassetid://136111683851629"
					d.ImageRectOffset = Vector2.new(300, 900)
					d.ImageRectSize = Vector2.new(24, 24)
					d.ImageColor3 = rgb(255, 255, 255)
					d.ImageTransparency = 0
				end
				d.BackgroundTransparency = 1
				d.ClipsDescendants = false
				appG(d)
				return
			end
			local isGb = d.Name == "GroupboxHeaderIcon"
				or (p and (p.Name == "TitleHolder" or p.Name == "GroupboxTitleHolder" or p.Name == "GroupboxTop"))
				or (p and p.Parent and p.Parent.Name == "GroupboxHolder")
			if isGb and (d:IsA "ImageLabel" or isTextIcon) then
				if d.Size.X.Offset == 22 or d.Name == "GroupboxHeaderIcon" then
					d.BackgroundTransparency = 1
					appG(d)
					return
				end
			end
			local isTab = d.Name == "TabIcon"
				or (p and p:IsA "TextButton" and p.Parent and p.Parent:IsA "ScrollingFrame")
				or (p and p.Parent and p.Parent:IsA "TextButton" and p.Parent.Parent and p.Parent.Parent:IsA "ScrollingFrame")
				or (p and p.Name == "ButtonHolder")
			if isTab then
				tabIc(d)
				return
			end
			local inTop = p
				and (
					p.Name == "TopBar"
					or p.Name == "TitleHolder"
					or (p.Parent and (p.Parent.Name == "TopBar" or p.Parent.Name == "TitleHolder"))
				)
			if
				(inTop and (d:IsA "ImageLabel" or d:IsA "ImageButton"))
				or img:find "89681834796147"
				or img:find "liquid_glass"
				or img:find "white_hd"
			then
				d.Size = u2o(22, 22)
				d.ScaleType = Enum.ScaleType.Fit
				d.BackgroundTransparency = 1
				appG(d)
			end
		end)
	end

	local function getMappedIcon(name)
		if typeof(name) ~= "string" then
			return nil
		end
		local e = sIcons[string.lower(name:match "^%s*(.-)%s*$" or name)]
		if e then
			return cpIcon(e)
		end
		return nil
	end

	local origGI = L.GetIcon
	L.GetIcon = function(self, name)
		local mapped = getMappedIcon(name)
		if mapped then
			return mapped
		end
		if origGI then
			return origGI(self, name)
		end
		return nil
	end

	local origGCI = L.GetCustomIcon
	if origGCI then
		L.GetCustomIcon = function(self, name)
			local mapped = getMappedIcon(name)
			if mapped then
				return mapped
			end
			return origGCI(self, name)
		end
	end

	local origALI = L.ApplyLucideIcon
	if origALI then
		L.ApplyLucideIcon = function(self, ig, ic, rot)
			if ig and ig:IsA "GuiObject" then
				local p = ig.Parent
				local isMv = ig.Name == "MoveIconImage"
					or (
						ig.AnchorPoint.X == 1
						and ig.SizeConstraint == Enum.SizeConstraint.RelativeYY
						and p
						and p:IsA "Frame"
					)
				local isRs = ig.Name == "WindowResizeIcon"
					or ig.Name == "ResizeGrabberIcon"
					or (p and p:IsA "TextButton" and p.SizeConstraint == Enum.SizeConstraint.RelativeYY)
					or (p and p.Name == "ResizeButton")
				if isMv then
					ic = cpIcon(sIcons["move"])
				elseif isRs then
					ic = cpIcon(sIcons["move-diagonal-2"])
				end
			end
			local r = origALI(self, ig, ic, rot)
			task.defer(function()
				if ig and ig.Parent then
					regLogo(ig)
				end
			end)
			return r
		end
	end

	local origCI = L.CreateIcon
	if origCI then
		L.CreateIcon = function(self, ic, props, isBtn)
			local obj = origCI(self, ic, props, isBtn)
			task.defer(function()
				if obj and obj.Parent then
					regLogo(obj)
				end
			end)
			return obj
		end
	end

	if L.UpdateColorsUsingRegistry then
		local origReg = L.UpdateColorsUsingRegistry
		L.UpdateColorsUsingRegistry = function(self)
			origReg(self)
			for _, lg in ipairs(logos) do
				if lg and lg.Parent then
					unreg(lg)
					if lg:IsA "ImageLabel" or lg:IsA "ImageButton" then
						lg.ImageColor3 = rgb(255, 255, 255)
						lg.ImageTransparency = 0
					elseif lg:IsA "TextLabel" or lg:IsA "TextButton" then
						lg.TextColor3 = rgb(255, 255, 255)
						lg.TextTransparency = 0
					end
				end
			end
			if wStroke and wStroke.Parent then
				unreg(wStroke)
				wStroke.Color = rgb(255, 255, 255)
				wStroke.Transparency = 0.04
				wStroke.Thickness = 1.6
			end
		end
	end

	local FOOTER = '<font color="#7DD3FC"><b>VYNX</b></font> <font color="#4B4660">|</font> <font color="#FB7185"><b>'
		.. VER
		.. "</b></font>"
	local W = L:CreateWindow {
		Title = "VYNX Hub",
		Font = Enum.Font.SourceSans,
		Footer = FOOTER,
		Icon = resImg "89681834796147",
		IconSize = u2o(20, 20),
		NotifySide = "Right",
		ShowCustomCursor = false,
		SidebarCompacted = true,
		SidebarCompactWidth = 48,
		ShowMobileButtons = false,
		DisableSearch = true,
		CornerRadius = 8,
		Size = isMob and u2o(560, 380) or u2o(650, 476),
		Animations = {
			ToggleWindow = true,
			TabSwitch = true,
			Groupbox = true,
			Dropdown = true,
			KeyPicker = true,
		},
		TabTransitionTime = 0.25,
		TabSwipeOffset = 18,
		TabSwipeFrom = "bottom",
	}
	local uiSg = W and W.MainFrame and W.MainFrame:FindFirstAncestorOfClass "ScreenGui"
	if uiSg then
		uiSg.Enabled = false
	end
	if L.SetFont then
		pcall(L.SetFont, L, Enum.Font.SourceSans)
	end

	local function styleWindowIcon()
		if not (W and W.MainFrame and W.MainFrame.Parent) then
			return
		end
		pcall(function()
			local top = W.MainFrame:FindFirstChild "TopBar"
			if not top then
				return
			end
			for _, ch in ipairs(top:GetChildren()) do
				if
					(ch:IsA "ImageLabel" or ch:IsA "ImageButton")
					and ch.Name ~= "MoveIconImage"
					and ch.Name ~= "WindowResizeIcon"
					and ch.Size.X.Offset <= 30
					and ch.Size.Y.Offset <= 30
				then
					styleEmblem(ch, 20)
				end
			end
		end)
	end
	styleWindowIcon()

	local function stGb(gb)
		if not gb then
			return gb
		end
		pcall(function()
			local hd = gb.Holder
			if not hd then
				return
			end
			for _, ch in ipairs(hd:GetChildren()) do
				if ch:IsA "Frame" then
					if
						ch.LayoutOrder == 1
						and ch.Size.Y.Scale == 0
						and ch.Size.Y.Offset == 1
						and ch.AutomaticSize == Enum.AutomaticSize.None
					then
						unreg(ch)
						ch.BackgroundColor3 = rgb(255, 255, 255)
						ch.BackgroundTransparency = 0.2
						for _, g in ipairs(ch:GetChildren()) do
							if g:IsA "UIGradient" then
								g:Destroy()
							end
						end
						local fg = mkGrad(
							ch,
							0,
							PAL,
							NumberSequence.new {
								NumberSequenceKeypoint.new(0, 0.55),
								NumberSequenceKeypoint.new(0.5, 0),
								NumberSequenceKeypoint.new(1, 0.55),
							}
						)
						fg.Name = "VYNX_KeyFlowGradient"
						tins(flows, fg)
					else
						for _, ic in ipairs(ch:GetChildren()) do
							if
								ic:IsA "ImageLabel"
								or ic:IsA "ImageButton"
								or (ic:IsA "TextLabel" and ic.Size.X.Offset == 22)
							then
								appG(ic)
							end
						end
					end
				end
			end
			if gb.HeaderIcon then
				appG(gb.HeaderIcon)
			end
			if gb.Top then
				for _, ic in ipairs(gb.Top:GetChildren()) do
					if ic:IsA "ImageLabel" or ic:IsA "ImageButton" then
						appG(ic)
					end
				end
			end
		end)
		return gb
	end

	pcall(function()
		if W and W.MainFrame then
			local stks = {}
			for _, ch in ipairs(W.MainFrame:GetChildren()) do
				if ch:IsA "UIStroke" then
					tins(stks, ch)
				end
			end
			for i = 2, #stks do
				unreg(stks[i])
				stks[i].Enabled = false
				stks[i]:Destroy()
			end
			if stks[1] then
				local ch = stks[1]
				wStroke = ch
				ch.Color = rgb(255, 255, 255)
				ch.Thickness = 1.6
				ch.Transparency = 0.04
				ch.ZIndex = 10
				ch.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
				unreg(ch)
				for _, g in ipairs(ch:GetChildren()) do
					if g:IsA "UIGradient" then
						g:Destroy()
					end
				end
				local fg = mkGrad(ch, 0, PAL)
				fg.Name = "KeyWindowFrameGradient"
				tins(grads, fg)
			end
			local sbW = (W.GetSidebarWidth and W:GetSidebarWidth()) or 48
			for _, ch in ipairs(W.MainFrame:GetChildren()) do
				if
					ch:IsA "Frame"
					and (
						ch.Position.X.Offset == sbW
						or ch.Name == "DividerLine"
						or (ch.Size.X.Scale == 0 and ch.Size.Y.Scale >= 0.8)
					)
				then
					ch.Name = "VYNX_LightDivider"
					ch.AnchorPoint = v2(0, 0)
					ch.Position = u2(0, sbW - 1, 0, 0)
					ch.Size = u2(0, 4, ch.Size.Y.Scale, ch.Size.Y.Offset)
					ch.BackgroundTransparency = 1
					ch.BorderSizePixel = 0
					ch.ClipsDescendants = true
					ch.ZIndex = 6
					div = ch
					for _, g in ipairs(ch:GetChildren()) do
						g:Destroy()
					end
					local trk = Instance.new "Frame"
					trk.Name = "VYNX_LaserTrack"
					trk.AnchorPoint = v2(0.5, 0)
					trk.Position = u2(0.5, 0, 0, 0)
					trk.Size = u2(0, 2, 1, 0)
					trk.BackgroundColor3 = rgb(26, 23, 36)
					trk.BackgroundTransparency = 0.25
					trk.BorderSizePixel = 0
					trk.ZIndex = 6
					trk.Parent = ch
					local bh = Instance.new "Frame"
					bh.Name = "VYNX_LaserHead"
					bh.AnchorPoint = v2(0.5, 0)
					bh.Position = u2(0.5, 0, -0.22, 0)
					bh.Size = u2(0, 2, 0.22, 0)
					bh.BackgroundColor3 = rgb(255, 255, 255)
					bh.BorderSizePixel = 0
					bh.ZIndex = 7
					bh.Parent = ch
					beam = bh
					local lTr = NumberSequence.new {
						NumberSequenceKeypoint.new(0, 1),
						NumberSequenceKeypoint.new(0.2, 0.35),
						NumberSequenceKeypoint.new(0.5, 0),
						NumberSequenceKeypoint.new(0.8, 0.35),
						NumberSequenceKeypoint.new(1, 1),
					}
					local hg = mkGrad(bh, 90, PAL, lTr)
					hg.Name = "LaserGradient"
					tins(grads, hg)
					local ga = Instance.new "Frame"
					ga.Name = "VYNX_LaserGlow"
					ga.AnchorPoint = v2(0.5, 0)
					ga.Position = u2(0.5, 0, 0, 0)
					ga.Size = u2(0, 4, 1, 0)
					ga.BackgroundColor3 = rgb(255, 255, 255)
					ga.BackgroundTransparency = 0.35
					ga.BorderSizePixel = 0
					ga.ZIndex = 6
					ga.Parent = bh
					mkCorner(ga, 4)
					local gg = hg:Clone()
					gg.Parent = ga
					tins(grads, gg)
					break
				end
			end
			for _, d in ipairs(W.MainFrame:GetDescendants()) do
				if d:IsA "ImageLabel" or d:IsA "ImageButton" or d:IsA "TextLabel" then
					regLogo(d)
				end
				if
					d:IsA "TextBox"
					and d.PlaceholderText:lower():find "search"
					and d.Parent
					and d.Parent:IsA "GuiObject"
				then
					d.Parent.Visible = false
				elseif d:IsA "TextLabel" and d.Parent and d.Parent.Name == "BottomBar" then
					d.RichText = true
					d.TextTransparency = 0
					d.Text = FOOTER
				end
			end
			W.MainFrame.DescendantAdded:Connect(function(d)
				if d:IsA "ImageLabel" or d:IsA "ImageButton" or d:IsA "TextLabel" then
					regLogo(d)
				end
				if
					d:IsA "TextBox"
					and d.PlaceholderText:lower():find "search"
					and d.Parent
					and d.Parent:IsA "GuiObject"
				then
					d.Parent.Visible = false
				end
			end)
		end
	end)

	local rot = 0
	local lastAnim = 0
	local wStrokeStyled = false
	rConn = run.RenderStepped:Connect(function()
		if not (W and W.MainFrame and W.MainFrame.Parent) then
			disConns()
			return
		end
		if W.MainFrame.Visible == false or (uiSg and not uiSg.Enabled) then
			return
		end
		local nowClk = os.clock()
		local dt = nowClk - lastAnim
		if dt < 0.033 then
			return
		end
		if lastAnim == 0 then
			dt = 0.033
		end
		lastAnim = nowClk
		rot = (rot + dt * 160) % 360
		if not wStrokeStyled and wStroke and wStroke.Parent then
			wStrokeStyled = true
			wStroke.Enabled = true
			wStroke.Thickness = 1.6
			wStroke.Transparency = 0.04
			wStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
			wStroke.Color = rgb(255, 255, 255)
		end
		if beam and div and div.Parent then
			beam.Position = u2(0.5, 0, -0.22 + ((nowClk * 0.42) % 1) * 1.44, 0)
		end
		for _, g in ipairs(grads) do
			if g and g.Parent and g.Name ~= "LaserGradient" then
				g.Rotation = rot
			end
		end
		local sx = math.sin(nowClk * 1.1) * 0.55
		for i = #flows, 1, -1 do
			local g = flows[i]
			if g and g.Parent then
				g.Offset = v2(sx, 0)
			else
				table.remove(flows, i)
			end
		end
	end)

	local rsAll = nil
	local function hookTab(t)
		if not t then
			return
		end
		local orig = t.AddGroupbox
		if orig then
			t.AddGroupbox = function(self, ...) return stGb(orig(self, ...)) end
		end
		local oSh = t.Show
		if oSh then
			t.Show = function(self, ...)
				local res = oSh(self, ...)
				if rsAll then
					rsAll()
					task.defer(rsAll)
				end
				return res
			end
		end
	end

	local kTab = W:AddTab("Key", "shield-check")
	local gTab = W:AddTab("Games", "gem")
	hookTab(kTab)
	hookTab(gTab)

	local function fixIc()
		pcall(function()
			if L and L.TabButtons then
				for _, tb in ipairs(L.TabButtons) do
					if tb and tb.Icon then
						tabIc(tb.Icon)
					end
				end
			end
			if W and W.MainFrame then
				for _, d in ipairs(W.MainFrame:GetDescendants()) do
					if d:IsA "TextButton" and d.Parent and d.Parent:IsA "ScrollingFrame" then
						local ic = d:FindFirstChildWhichIsA("ImageLabel", true) or d:FindFirstChild("TabIcon", true)
						if ic then
							tabIc(ic)
						end
					elseif
						(d:IsA "ImageLabel" or d.Name == "TabIcon")
						and d.Parent
						and d.Parent.Name == "ButtonHolder"
					then
						tabIc(d)
					end
				end
			end
		end)
	end
	fixIc()
	task.defer(fixIc)

	local uStat, stL = nil, nil
	local lastUrl, lastClip = nil, nil

	local function mkCard(p, nm, h)
		local f = Instance.new "Frame"
		f.Name = nm
		f.Size = u2(1, 0, 0, h)
		f.BackgroundColor3 = rgb(255, 255, 255)
		f.BorderSizePixel = 0
		f.Parent = p
		local bg = mkGrad(
			f,
			90,
			ColorSequence.new {
				ColorSequenceKeypoint.new(0, rgb(22, 19, 36)),
				ColorSequenceKeypoint.new(1, rgb(12, 11, 20)),
			}
		)
		bg.Name = "CardBgGrad"
		mkCorner(f, 8)
		local sheen = Instance.new "Frame"
		sheen.Name = "CardSheen"
		sheen.Size = u2(1, -16, 0, 1)
		sheen.Position = u2(0, 8, 0, 1)
		sheen.BackgroundColor3 = rgb(255, 255, 255)
		sheen.BackgroundTransparency = 0.9
		sheen.BorderSizePixel = 0
		sheen.ZIndex = 2
		sheen.Parent = f
		local s = mkStroke(f, rgb(255, 255, 255), 1.0, 0.2)
		s.Name = "CardStroke"
		local sg = mkGrad(s, 0, PAL)
		sg.Name = "CardStrokeGrad"
		tins(grads, sg)
		return f
	end

	local function mkTxt(p, txt, fnt, sz, col, pos, ssz, rich, al)
		local l = Instance.new "TextLabel"
		l.Size = ssz
		l.Position = pos
		l.BackgroundTransparency = 1
		l.Font = fnt
		pcall(function() l.FontFace = Font.fromEnum(fnt) end)
		l.TextSize = sz
		l.TextColor3 = col
		l.TextXAlignment = al or Enum.TextXAlignment.Left
		l.RichText = rich == true
		l.Text = txt
		l.Parent = p
		return l
	end

	local function mkPill(p, txt, fill, tc, sc, pos, ssz)
		local b = Instance.new "Frame"
		b.Size = ssz
		b.Position = pos
		b.BackgroundColor3 = fill
		b.BorderSizePixel = 0
		b.Parent = p
		mkCorner(b, 6)
		mkStroke(b, sc, 1.0, 0)
		mkTxt(b, txt, Enum.Font.Arcade, 11, tc, u2(0, 0, 0, 0), u2(1, 0, 1, 0), false, Enum.TextXAlignment.Center)
		return b
	end

	local function mkThumb(p, url, px, pos)
		local hd = Instance.new "Frame"
		hd.Size = u2o(px, px)
		hd.Position = pos
		hd.BackgroundColor3 = rgb(14, 12, 22)
		hd.BorderSizePixel = 0
		hd.Parent = p
		mkCorner(hd, 8)
		mkStroke(hd, rgb(74, 64, 110), 1.0, 0)
		local im = Instance.new "ImageLabel"
		im.Name = "GameThumbImage"
		im.Size = UDim2.fromScale(1, 1)
		im.BackgroundTransparency = 1
		im.BorderSizePixel = 0
		im.ScaleType = Enum.ScaleType.Crop
		im.Image = url
		im.Parent = hd
		mkCorner(im, 8)
		return hd, im
	end

	local function cpDisc()
		if setclipboard then
			setclipboard(DISC)
			L:Notify { Title = "Invite copied", Description = DISC, Time = 3 }
			if stL then
				stL:SetText "Status: Discord invite copied."
			end
		else
			L:Notify { Title = "Discord", Description = DISC, Time = 6 }
		end
	end

	local kg = kTab:AddLeftGroupbox("Key System", "key", true, false, true)
	local provCard = mkCard(kg.Container, "VYNX_StepsCard", 62)
	local provCap = mkTxt(
		provCard,
		curProv.info,
		Enum.Font.SourceSans,
		11,
		rgb(168, 178, 196),
		u2(0, 8, 0, 42),
		u2(1, -16, 0, 14),
		false
	)
	provCap.TextTruncate = Enum.TextTruncate.AtEnd

	local provBtns = {}
	local function setProv(idx)
		curProv = PROVS[idx] or PROVS[1]
		if jMod then
			jMod.provider = curProv.id
		end
		provCap.Text = curProv.info
		for i, pb in ipairs(provBtns) do
			local on = i == idx
			pb.b.BackgroundColor3 = on and rgb(26, 22, 42) or rgb(14, 13, 22)
			pb.lbl.TextColor3 = on and rgb(245, 247, 255) or rgb(148, 163, 184)
			pb.lbl.TextTransparency = on and 0 or 0.25
			pb.s.Color = on and c1 or rgb(44, 38, 60)
			pb.s.Transparency = on and 0 or 0.35
		end
		if uStat and (not keyExp or keyExp <= os.time()) then
			uStat.Text = fmtTtl()
		end
	end

	local function mkProvBtn(idx, pos, ssz, name, tagTxt, plateBg, plateSt, fbCol, imName, path, url)
		local b = Instance.new "TextButton"
		b.Name = "VYNX_ProvBtn_" .. idx
		b.Size = ssz
		b.Position = pos
		b.BackgroundColor3 = rgb(14, 13, 22)
		b.BorderSizePixel = 0
		b.AutoButtonColor = false
		b.Text = ""
		b.Parent = provCard
		mkCorner(b, 6)
		local s = mkStroke(b, rgb(44, 38, 60), 1.0, 0.35)
		local bdg = Instance.new "Frame"
		bdg.Name = "VYNX_Badge_" .. tagTxt
		bdg.Size = u2o(18, 18)
		bdg.Position = u2(0, 6, 0.5, -9)
		bdg.BackgroundColor3 = plateBg
		bdg.BorderSizePixel = 0
		bdg.Parent = b
		mkCorner(bdg, 4)
		mkStroke(bdg, plateSt, 1.0, 0.2)
		local fb = mkTxt(
			bdg,
			tagTxt,
			Enum.Font.SourceSansBold,
			9,
			fbCol,
			u2(0, 0, 0, 0),
			u2(1, 0, 1, 0),
			false,
			Enum.TextXAlignment.Center
		)
		fb.ZIndex = 2
		local im = Instance.new "ImageLabel"
		im.Name = imName
		im.Size = u2(1, -4, 1, -4)
		im.Position = u2(0, 2, 0, 2)
		im.BackgroundTransparency = 1
		im.BorderSizePixel = 0
		im.ScaleType = Enum.ScaleType.Fit
		im.ImageColor3 = rgb(255, 255, 255)
		im.ZIndex = 3
		im.Parent = bdg
		mkCorner(im, 3)
		bindWebImg(im, fb, path, url)
		local lbl = mkTxt(
			b,
			name,
			Enum.Font.SourceSansSemibold,
			13,
			rgb(235, 238, 248),
			u2(0, 29, 0, 0),
			u2(1, -34, 1, 0),
			false
		)
		lbl.TextTruncate = Enum.TextTruncate.AtEnd
		b.MouseButton1Click:Connect(function() setProv(idx) end)
		provBtns[idx] = { b = b, s = s, lbl = lbl }
	end

	mkProvBtn(
		1,
		u2(0, 8, 0, 7),
		u2(0.5, -11, 0, 30),
		"Linkvertise",
		"LV",
		rgb(245, 246, 250),
		rgb(249, 115, 22),
		rgb(234, 88, 12),
		"VYNX_Logo_LV",
		"VYNX/lv_logo.png",
		"https://icon.horse/icon/linkvertise.com"
	)
	mkProvBtn(
		2,
		u2(0.5, 3, 0, 7),
		u2(0.5, -11, 0, 30),
		"LootLabs",
		"LL",
		rgb(28, 18, 48),
		rgb(168, 85, 247),
		rgb(250, 204, 21),
		"VYNX_Logo_LL",
		"VYNX/ll_logo.png",
		"https://icon.horse/icon/lootlabs.gg"
	)
	setProv(1)

	stL = kg:AddLabel("Status: Waiting for key", true)
	local defBox = (not pFail and pKey and #pKey > 0) and pKey or ""
	kg:AddInput("InputKeyField", {
		Default = defBox,
		Numeric = false,
		Finished = false,
		AllowEmpty = true,
		Text = "License Key",
		Tooltip = "Paste key here",
		Placeholder = "Paste key here...",
	})

	local busyV, lastV, fails, penT = false, 0, 0, 0
	local function trigKey()
		if busyV then
			return
		end
		local now = os.clock()
		if now - lastV < 1.0 then
			L:Notify { Title = "Slow down", Description = "Wait a second before trying again.", Time = 2 }
			return
		end
		if fails >= 5 and now - penT < 5.0 then
			local rem = math.ceil(5.0 - (now - penT))
			L:Notify {
				Title = "Locked briefly",
				Description = string.format("Too many bad tries. Wait %ds.", rem),
				Time = 3,
			}
			stL:SetText(string.format("Status: Wait %ds", rem))
			return
		end
		local k = O.InputKeyField and O.InputKeyField.Value
		if not k or #k:gsub("%s+", "") == 0 then
			L:Notify { Title = "No key", Description = "Paste a key in the box first.", Time = 3 }
			stL:SetText "Status: Box is empty"
			return
		end
		k = k:gsub("%s+", "")
		local pv = curProv
		busyV = true
		lastV = os.clock()
		stL:SetText "Status: Checking key..."
		task.spawn(function()
			local ok, msg = verKey(k)
			busyV = false
			if closed or kAcc or env.__VYNX_UI_RUN ~= uRun then
				return
			end
			if ok then
				fails = 0
				saveKey(k, pv.ttl)
				kAcc = true
				env.__VYNX_KeyWindowOpen = nil
				stL:SetText "Status: Unlocked. Loading script..."
				L:Notify { Title = "Unlocked", Description = "Key works. Loading script...", Time = 3 }
				task.wait(0.6)
				if not chkTamper() then
					stL:SetText "Status: Integrity check failed."
					return
				end
				disConns()
				sPc(L.Unload, L)
				task.wait(0.15)
				vSeal = dTag("vk:" .. k .. ":" .. tostring(uRun))
				vk = k
			else
				fails = fails + 1
				if fails >= 5 then
					penT = os.clock()
				end
				stL:SetText("Status: " .. tostring(msg))
				L:Notify { Title = "Key rejected", Description = tostring(msg), Time = 4 }
			end
		end)
	end

	local function keyShape(s)
		if type(s) ~= "string" or s:find "[\r\n]" then
			return false
		end
		local c = s:gsub("%s+", "")
		if #c < 6 or #c > 128 then
			return false
		end
		if c:match "^https?://" or c:find("jnkie%.com", 1, true) or c:find("discord%.gg", 1, true) then
			return false
		end
		if lastUrl and c == lastUrl then
			return false
		end
		return c:match "^[%w%-_]+$" ~= nil
	end

	local busyL = false
	local r1Btn = kg:AddButton { Text = "Verify Key", Func = trigKey }
	r1Btn:AddButton {
		Text = "Get Key Link",
		Func = function()
			if busyL then
				return
			end
			local pv = curProv
			busyL = true
			if stL then
				stL:SetText("Status: Getting " .. pv.tag .. " link...")
			end
			task.spawn(function()
				local lnk = getUrl(pv.id)
				busyL = false
				if closed or kAcc or env.__VYNX_UI_RUN ~= uRun or not (W and W.MainFrame and W.MainFrame.Parent) then
					return
				end
				lastUrl = lnk:gsub("%s+", "")
				lastClip = lastUrl
				if setclipboard then
					setclipboard(lnk)
					L:Notify {
						Title = pv.tag .. " link copied",
						Description = "Finish the steps in your browser, then paste the key here.",
						Time = 4,
					}
					if stL then
						stL:SetText("Status: " .. pv.tag .. " link copied.")
					end
				else
					L:Notify { Title = "Key Link", Description = lnk, Time = 10 }
					if stL then
						stL:SetText "Status: Copy link from notification."
					end
				end
			end)
		end,
	}

	local r2Btn = kg:AddButton {
		Text = "Paste & Verify",
		Func = function()
			local clip, noRd = rdClip()
			if noRd then
				L:Notify {
					Title = "Paste manually",
					Description = "Your executor blocks clipboard reads. Use Ctrl+V in the box.",
					Time = 3,
				}
				if stL then
					stL:SetText "Status: Use Ctrl+V in the key box."
				end
				return
			end
			local c = clip and clip:gsub("%s+", "") or ""
			if #c == 0 or c:match "^https?://" then
				L:Notify {
					Title = "Nothing usable",
					Description = "Clipboard is empty or still holds the link.",
					Time = 3,
				}
				return
			end
			if O.InputKeyField and O.InputKeyField.SetValue then
				O.InputKeyField:SetValue(c)
			end
			lastClip = c
			trigKey()
		end,
	}
	r2Btn:AddButton {
		Text = "Clear Saved",
		Risky = true,
		Func = function()
			clrKey()
			pKey = nil
			lastClip = nil
			if O.InputKeyField and O.InputKeyField.SetValue then
				O.InputKeyField:SetValue ""
			end
			if uStat then
				uStat.Text = fmtTtl()
			end
			if stL then
				stL:SetText "Status: Saved key cleared."
			end
			L:Notify { Title = "Cleared", Description = "Removed local key cache.", Time = 3 }
		end,
	}

	pcall(function()
		if not (env.FORCE_KEY_UI or _G.FORCE_KEY_UI) and #defBox:gsub("%s+", "") > 0 then
			task.defer(function()
				task.wait(0.25)
				if not kAcc and not busyV then
					trigKey()
				end
			end)
		end
		task.defer(function()
			if W and W.MainFrame then
				for _, d in ipairs(W.MainFrame:GetDescendants()) do
					if d:IsA "TextBox" then
						d.FocusLost:Connect(function(enter)
							if enter then
								trigKey()
							end
						end)
					end
				end
			end
		end)
		if hasClip() then
			fConn = uis.WindowFocused:Connect(function()
				if
					kAcc
					or closed
					or busyV
					or env.__VYNX_UI_RUN ~= uRun
					or not (W and W.MainFrame and W.MainFrame.Parent)
				then
					return
				end
				local clip = rdClip()
				local c = clip and clip:gsub("%s+", "") or nil
				if not c or c == lastClip then
					return
				end
				if keyShape(c) then
					lastClip = c
					if O.InputKeyField and O.InputKeyField.SetValue then
						O.InputKeyField:SetValue(c)
					end
					if stL then
						stL:SetText "Status: Key filled from clipboard. Hit Verify."
					end
					L:Notify {
						Title = "Key filled",
						Description = "Grabbed your key from clipboard. Hit Verify.",
						Time = 3,
					}
				end
			end)
		end
	end)

	kg:AddDivider()
	local uClicks, uTimer = 0, nil
	local uBtn = nil
	uBtn = kg:AddButton {
		Text = "Unload Script",
		Func = function()
			if closed or kAcc then
				return
			end
			uClicks = uClicks + 1
			if uClicks == 1 then
				uBtn:SetText "Confirm Unload"
				if uBtn.Base then
					uBtn.Base.TextColor3 = L.Scheme.RedColor
				end
				uTimer = task.delay(3, function()
					uTimer = nil
					uClicks = 0
					if not closed and uBtn and uBtn.Base and uBtn.Base.Parent then
						uBtn:SetText "Unload Script"
						uBtn.Base.TextColor3 = L.Scheme.FontColor
					end
				end)
			elseif uClicks >= 2 then
				if uTimer then
					pcall(task.cancel, uTimer)
					uTimer = nil
				end
				uBtn:SetText "Closing..."
				env.__VYNX_KeyWindowOpen = nil
				env.__VYNX_LoaderRunning = nil
				closed = true
				env.UI_CLOSED = true
				L:Notify { Title = "Closed", Description = "Unloaded key window.", Time = 2 }
				task.spawn(function()
					task.wait(0.05)
					if _G.__VynxCleanup then
						pcall(_G.__VynxCleanup)
					end
					if _G.__EggESPCleanup then
						pcall(_G.__EggESPCleanup)
					end
					disConns()
					pcall(L.Unload, L)
				end)
			end
		end,
	}

	local dg = kTab:AddRightGroupbox("Overview", "users", true, false, true)
	local gCard = mkCard(dg.Container, "VYNX_GuildCard", 52)
	local icImg = Instance.new "ImageLabel"
	icImg.Name = "DiscordGuildIcon"
	icImg.Size = u2(0, 38, 0, 38)
	icImg.Position = u2(0, 8, 0.5, 0)
	icImg.AnchorPoint = v2(0, 0.5)
	icImg.BackgroundTransparency = 1
	icImg.BorderSizePixel = 0
	icImg.ScaleType = Enum.ScaleType.Fit
	icImg.Image = resImg "88687035410708"
	icImg.ZIndex = 5
	icImg.ImageColor3 = rgb(255, 255, 255)
	icImg.Parent = gCard
	mkCorner(icImg, 8)

	local gTitle = mkTxt(
		gCard,
		"VYNX Discord",
		Enum.Font.SourceSansBold,
		15,
		rgb(240, 240, 255),
		u2(0, 54, 0, 6),
		u2(1, -60, 0, 19),
		false
	)
	gTitle.TextTruncate = Enum.TextTruncate.AtEnd
	mkTxt(
		gCard,
		"discord.gg/f7ZJXEXFKP",
		Enum.Font.SourceSans,
		12,
		rgb(148, 163, 184),
		u2(0, 54, 0, 26),
		u2(1, -60, 0, 16),
		false
	)

	local sRow = Instance.new "Frame"
	sRow.Name = "VYNX_StatsRow"
	sRow.Size = u2(1, 0, 0, 24)
	sRow.BackgroundTransparency = 1
	sRow.Parent = dg.Container
	local function mkStat(txt, fill, sc, pos)
		local b = Instance.new "Frame"
		b.Size = u2(0.5, -3, 1, 0)
		b.Position = pos
		b.BackgroundColor3 = fill
		b.BorderSizePixel = 0
		b.Parent = sRow
		mkCorner(b, 6)
		mkStroke(b, sc, 1.0, 0)
		return mkTxt(
			b,
			txt,
			Enum.Font.Arcade,
			11,
			rgb(226, 232, 240),
			u2(0, 0, 0, 0),
			u2(1, 0, 1, 0),
			true,
			Enum.TextXAlignment.Center
		)
	end
	local memL = mkStat("MEMBERS: ...", rgb(28, 18, 48), rgb(139, 92, 246), u2(0, 0, 0, 0))
	local onL = mkStat("ONLINE: ...", rgb(14, 46, 35), rgb(16, 185, 129), u2(0.5, 3, 0, 0))

	local pCard = mkCard(dg.Container, "VYNX_ProfileCard", 56)
	local avImg = Instance.new "ImageLabel"
	avImg.Name = "AvatarThumbImage"
	avImg.Size = u2(0, 38, 0, 38)
	avImg.Position = u2(0, 9, 0.5, 0)
	avImg.AnchorPoint = v2(0, 0.5)
	avImg.BackgroundTransparency = 1
	avImg.Parent = pCard
	mkCorner(avImg, 99)
	task.spawn(function()
		pcall(
			function()
				avImg.Image =
					ps:GetUserThumbnailAsync(lp.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
			end
		)
	end)
	local uL = mkTxt(
		pCard,
		lp.DisplayName .. " (@" .. lp.Name .. ")",
		Enum.Font.Arcade,
		12,
		rgb(56, 189, 248),
		u2(0, 56, 0, 5),
		u2(1, -62, 0, 16),
		false
	)
	uL.TextTruncate = Enum.TextTruncate.AtEnd
	local exL = mkTxt(
		pCard,
		"EXEC: " .. tostring(identifyexecutor and identifyexecutor() or "Unknown"),
		Enum.Font.SourceSans,
		12,
		rgb(148, 163, 184),
		u2(0, 56, 0, 21),
		u2(1, -62, 0, 14),
		false
	)
	exL.TextTruncate = Enum.TextTruncate.AtEnd
	uStat = mkTxt(pCard, fmtTtl(), Enum.Font.Arcade, 11, rgb(52, 211, 153), u2(0, 56, 0, 37), u2(1, -62, 0, 15), false)
	uStat.TextTruncate = Enum.TextTruncate.AtEnd

	local gCard2 = mkCard(dg.Container, "VYNX_GameCard", 54)
	local _, tImg = mkThumb(gCard2, "", 38, u2(0, 8, 0.5, -19))
	tImg.Image = iconUrl(game.PlaceId, function(u)
		if tImg and tImg.Parent then
			tImg.Image = u
		end
	end)
	local gmL = mkTxt(
		gCard2,
		tgtName(),
		Enum.Font.SourceSansBold,
		14,
		rgb(240, 240, 255),
		u2(0, 54, 0, 6),
		u2(1, -62, 0, 18),
		false
	)
	gmL.TextTruncate = Enum.TextTruncate.AtEnd
	if curCat then
		mkPill(
			gCard2,
			"WORKING " .. curCat.ver,
			rgb(16, 68, 48),
			rgb(52, 211, 153),
			rgb(16, 185, 129),
			u2(0, 54, 0, 27),
			u2(0, 118, 0, 18)
		)
	else
		mkPill(
			gCard2,
			"UNLISTED PLACE",
			rgb(25, 25, 35),
			rgb(148, 163, 184),
			rgb(55, 55, 78),
			u2(0, 54, 0, 27),
			u2(0, 118, 0, 18)
		)
	end

	local prevHtml = curCat and ('<font color="#7DD3FC"><b>Included:</b></font> ' .. table.concat(curCat.feats, ", "))
		or '<font color="#94A3B8">Supported: Fake an Egg, Throw a Seed, Fish for Secret Animals!</font>'
	dg:AddLabel { Text = prevHtml, DoesWrap = true, Size = 12 }

	local navB = dg:AddButton {
		Text = "Games & Updates",
		Func = function()
			if gTab and gTab.Show then
				gTab:Show()
			end
		end,
	}
	navB:AddButton { Text = "Discord Invite", Func = cpDisc }

	local gg = gTab:AddLeftGroupbox("Supported Games (" .. tostring(#CAT) .. ")", "gem", true, false, true)
	for i, e in ipairs(CAT) do
		local isCur = e.placeId == game.PlaceId
		local card = mkCard(gg.Container, "VYNX_CatalogCard_" .. i, 114)
		mkThumb(card, iconUrl(e.placeId), 48, u2(0, 8, 0, 8))
		local tl = mkTxt(
			card,
			e.name,
			Enum.Font.SourceSansBold,
			14,
			isCur and rgb(125, 211, 252) or rgb(240, 240, 255),
			u2(0, 64, 0, 6),
			u2(1, -132, 0, 18),
			false
		)
		tl.TextTruncate = Enum.TextTruncate.AtEnd
		mkPill(
			card,
			e.st .. " " .. e.ver,
			rgb(16, 68, 48),
			rgb(52, 211, 153),
			rgb(16, 185, 129),
			u2(0, 64, 0, 28),
			u2(0, 116, 0, 17)
		)
		if isCur then
			mkPill(
				card,
				"ACTIVE",
				rgb(20, 44, 68),
				rgb(125, 211, 252),
				rgb(56, 189, 248),
				u2(1, -64, 0, 8),
				u2(0, 56, 0, 20)
			)
		else
			mkPill(
				card,
				"READY",
				rgb(25, 25, 35),
				rgb(148, 163, 184),
				rgb(55, 55, 78),
				u2(1, -64, 0, 8),
				u2(0, 56, 0, 20)
			)
		end
		local fl = mkTxt(
			card,
			"- " .. table.concat(e.feats, "\n- "),
			Enum.Font.SourceSans,
			11,
			rgb(203, 213, 225),
			u2(0, 8, 0, 61),
			u2(1, -16, 1, -65),
			false
		)
		fl.TextWrapped = true
		fl.TextYAlignment = Enum.TextYAlignment.Top
	end

	local ug = gTab:AddRightGroupbox("Updates", "users", true, false, true)
	local iCard = mkCard(ug.Container, "VYNX_InfoCard", 50)
	mkPill(iCard, VER, rgb(76, 18, 38), rgb(255, 168, 186), rgb(244, 63, 94), u2(0, 8, 0, 6), u2(0, 64, 0, 19))
	mkPill(
		iCard,
		"12H / 24H",
		rgb(16, 74, 50),
		rgb(118, 248, 196),
		rgb(16, 185, 129),
		u2(0, 76, 0, 6),
		u2(0, 84, 0, 19)
	)
	local icCap = mkTxt(
		iCard,
		"Keys bind to 1 HWID until expiry.",
		Enum.Font.SourceSans,
		12,
		rgb(203, 213, 225),
		u2(0, 8, 0, 28),
		u2(1, -16, 0, 16),
		false
	)
	icCap.TextTruncate = Enum.TextTruncate.AtEnd
	ug:AddDivider()
	ug:AddLabel { Text = '<font color="#7DD3FC"><b>Changelog (' .. VER .. ")</b></font>", DoesWrap = true, Size = 13 }
	for _, ch in ipairs(LOGS) do
		ug:AddLabel {
			Text = '<font color="#F8FAFC"><b>'
				.. ch.game
				.. '</b></font> <font color="#FB7185">['
				.. ch.ver
				.. ']</font>\n<font color="#94A3B8">'
				.. ch.notes
				.. "</font>",
			DoesWrap = true,
			Size = 12,
		}
	end
	ug:AddDivider()
	local bkB = ug:AddButton {
		Text = "Back to Key",
		Func = function()
			if kTab and kTab.Show then
				kTab:Show()
			end
		end,
	}
	bkB:AddButton { Text = "Discord Invite", Func = cpDisc }

	rsAll = function()
		pcall(function()
			for _, g in ipairs { kg, dg, gg, ug } do
				if g and g.Resize then
					g:Resize()
				end
			end
		end)
	end
	if kTab and kTab.Show then
		kTab:Show()
	end
	rsAll()
	do
		local imgs, seenImg = {}, {}
		if W and W.MainFrame then
			for _, d in ipairs(W.MainFrame:GetDescendants()) do
				if
					(d:IsA "ImageLabel" or d:IsA "ImageButton")
					and type(d.Image) == "string"
					and #d.Image > 0
					and not seenImg[d.Image]
				then
					seenImg[d.Image] = true
					tins(imgs, d)
				end
			end
		end
		for _, u in ipairs {
			"rbxassetid://89681834796147",
			resImg "88687035410708",
			"rbxassetid://135883070486325",
			"rbxassetid://136111683851629",
		} do
			if not seenImg[u] then
				seenImg[u] = true
				tins(imgs, u)
			end
		end
		if #imgs > 0 then
			local donePre = false
			task.spawn(function()
				pcall(cp.PreloadAsync, cp, imgs)
				donePre = true
			end)
			local t0 = os.clock()
			while not donePre and os.clock() - t0 < 0.25 do
				task.wait(0.03)
			end
		end
		if uiSg and uiSg.Parent then
			uiSg.Enabled = true
		end
	end
	task.defer(function()
		if kTab and kTab.Show then
			kTab:Show()
		end
		rsAll()
		styleWindowIcon()
	end)

	task.spawn(function()
		pcall(function()
			local r = hReq { Url = "https://discord.com/api/v10/invites/f7ZJXEXFKP?with_counts=true", Method = "GET" }
			if not (r and (r.StatusCode == 200 or r.Status == 200) and r.Body) then
				return
			end
			local d = http:JSONDecode(r.Body)
			if not (d and d.guild and not closed and not kAcc and W and W.MainFrame and W.MainFrame.Parent) then
				return
			end
			if gTitle then
				gTitle.Text = (d.guild.name or "VYNX") .. " Discord"
			end
			if memL then
				memL.Text = string.format('MEMBERS: <font color="#C4B5FD">%d</font>', d.approximate_member_count or 42)
			end
			if onL then
				onL.Text = string.format('ONLINE: <font color="#73F5AF">%d</font>', d.approximate_presence_count or 5)
			end
			local ap = "VYNX/discord_server_icon.png"
			if d.guild.id and d.guild.icon and icImg and icImg.Parent and not (isfile and isfile(ap)) then
				local iUrl = string.format(
					"https://cdn.discordapp.com/icons/%s/%s.png?size=256",
					tostring(d.guild.id),
					tostring(d.guild.icon)
				)
				pcall(function()
					local ir = hReq { Url = iUrl, Method = "GET" }
					local id = (ir and (ir.StatusCode == nil or ir.StatusCode == 200) and ir.Body)
						or (not ir and game and game.HttpGet and game:HttpGet(iUrl))
					if isPngOrJpg(id) and writefile then
						writefile(ap, id)
					end
					local cust = safeGA(ap)
					if cust then
						icImg.Image = cust
						icImg.ImageColor3 = rgb(255, 255, 255)
					end
				end)
			end
		end)
	end)

	_G.__VYNX_KeyCleanup = function()
		env.__VYNX_KeyWindowOpen = nil
		disConns()
		pcall(function()
			if L and L.Unload then
				L:Unload()
			end
		end)
		pcall(function()
			for _, c in ipairs(sHui():GetChildren()) do
				if c.Name == "Obsidian" then
					c:Destroy()
				end
			end
		end)
	end
end

if _G.__VYNX_KeyCleanup then
	pcall(_G.__VYNX_KeyCleanup)
	_G.__VYNX_KeyCleanup = nil
end
env.__VYNX_KeyWindowOpen = nil
env.__VYNX_UI_RUN = uRun
env.UI_CLOSED = false

local ck = nil
local sv = loadKey()
if sv and type(sv) == "string" then
	sv = sv:gsub("%s+", "")
	if #sv == 0 then
		sv = nil
	end
end
if pKey and #pKey:gsub("%s+", "") > 0 then
	ck = pKey:gsub("%s+", "")
	if sv ~= ck then
		keyExp = nil
	end
else
	ck = sv
end

if ck and not (env.FORCE_KEY_UI or _G.FORCE_KEY_UI) then
	ensJunk()
	if verKey(ck) and chkTamper() then
		if not keyExp or keyExp <= os.time() then
			saveKey(ck, curProv.ttl)
		end
		vSeal = dTag("vk:" .. ck .. ":" .. tostring(uRun))
		vk = ck
	else
		pFail = true
		clrKey()
		launchKey()
	end
else
	launchKey()
end

while not vk do
	if closed or env.__VYNX_UI_RUN ~= uRun then
		return
	end
	task.wait(0.1)
end
if closed or env.__VYNX_UI_RUN ~= uRun or not chkTamper() or vSeal ~= dTag("vk:" .. vk .. ":" .. tostring(uRun)) then
	vk = nil
	return
end
local SCRIPT_KEY = vk
env.__VYNX_KEYFP = sha(SCRIPT_KEY) or SCRIPT_KEY
env.SCRIPT_KEY = SCRIPT_KEY
if _G ~= env then
	_G.SCRIPT_KEY = SCRIPT_KEY
end
