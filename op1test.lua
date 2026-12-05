-- language: luau / file: Op1Complete.luau / target: Operation One
-- SilentFOV: スライダー変更 + 画面中央円で可視化。判定も画面中央基準に統一。
-- Actor Silent は workspace Attribute 経由で動的制御。NameCall 撤去済み。

-- =========================================================
-- 0. 旧ツール撤収
-- =========================================================
if getgenv then
    for _, k in ipairs({"_FastReload","_Op1Core","_Op1Silent","_Op1ESP","_Op1Full","_Op1Complete","_Op1FovVisualizer"}) do
        local p = getgenv()[k]
        if p then
            if type(p.conns) == "table" then for _, c in ipairs(p.conns) do pcall(function() c:Disconnect() end) end end
            if p.spamConn then pcall(function() p.spamConn:Disconnect() end) end
            if p.conn then pcall(function() p.conn:Disconnect() end) end
            if p.destroy then pcall(p.destroy) end
            if type(p.drawn) == "table" then for _, d in pairs(p.drawn) do pcall(function() d:Remove() end) end end
            if type(p.boxes) == "table" then for _, ad in pairs(p.boxes) do pcall(function() ad:Destroy() end) end end
            if type(p.billboards) == "table" then for _, bb in pairs(p.billboards) do pcall(function() bb:Destroy() end) end end
            if type(p.highlights) == "table" then for _, h in pairs(p.highlights) do pcall(function() h:Destroy() end) end end
            if type(p.hidden) == "table" then
                for obj, orig in pairs(p.hidden) do
                    pcall(function()
                        if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Smoke") or obj:IsA("ScreenGui") then obj.Enabled = orig
                        elseif obj:IsA("Decal") or obj:IsA("BasePart") then obj.Transparency = orig
                        elseif obj:IsA("ColorCorrectionEffect") and type(orig) == "table" then obj.Brightness = orig.B; obj.Contrast = orig.C; obj.TintColor = orig.T
                        elseif obj:IsA("Sound") then obj.Volume = orig end
                    end)
                end
            end
            if type(p.collideOrig) == "table" then
                for part, orig in pairs(p.collideOrig) do if part.Parent then pcall(function() part.CanCollide = orig end) end end
            end
            if type(p.watched) == "table" then
                for nv, orig in pairs(p.watched) do if nv.Parent then pcall(function() nv.Value = orig end) end end
            end
            if type(p.antiLagOrig) == "table" then
                for obj, orig in pairs(p.antiLagOrig) do
                    pcall(function()
                        if obj:IsA("MeshPart") and type(orig) == "table" and orig.kind == "mesh" then obj.RenderFidelity = orig.rf
                        elseif obj:IsA("BasePart") and orig == "shadow" then obj.CastShadow = true
                        elseif obj:IsA("ParticleEmitter") and type(orig) == "table" and orig.kind == "particle" then obj.Rate = orig.r; obj.MaxParticles = orig.m
                        elseif orig == "fx" then obj.Enabled = true
                        end
                    end)
                end
            end
            if p.Library then pcall(function() p.Library:Unload() end) end
        end
        getgenv()[k] = nil
    end
    pcall(function() workspace:SetAttribute("_Op1SilentEnabled", nil) end)
    pcall(function() workspace:SetAttribute("_Op1SilentFov", nil) end)
    local pg = game:GetService("Players").LocalPlayer:FindFirstChild("PlayerGui")
    if pg then
        for _, g in ipairs(pg:GetChildren()) do
            if g.Name:find("Op1") or g.Name == "Obsidian" or g.Name == "Fast Reload" then
                pcall(function() g:Destroy() end)
            end
        end
    end
end
local INSTANCE = {
    conns = {}, drawn = {}, boxes = {}, billboards = {}, highlights = {},
    watched = {}, hidden = {}, collideOrig = {}, antiLagOrig = {},
    espFolder = nil, fovGui = nil, fovConn = nil, spamConn = nil,
    Library = nil, actorHook = false,
    vmHighlights = {}, vmBillboards = {}, vmBoxes = {},
}
if getgenv then getgenv()._Op1Complete = INSTANCE end

-- =========================================================
-- 1. Library
-- =========================================================
local function tryHttpGet(url)
    local ok, body = pcall(function() return game:HttpGet(url, true) end)
    if ok and type(body) == "string" and #body > 100 then return body end
    if syn and syn.request then
        local ok2, r = pcall(syn.request, {Url = url, Method = "GET"})
        if ok2 and r and r.Body and #r.Body > 100 then return r.Body end
    end
    if request then
        local ok3, r = pcall(request, {Url = url, Method = "GET"})
        if ok3 and r and r.Body and #r.Body > 100 then return r.Body end
    end
end
local function loadModule(path)
    for _, u in ipairs({
        "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/" .. path,
        "https://cdn.jsdelivr.net/gh/deividcomsono/Obsidian@main/" .. path,
        "https://raw.githack.com/deividcomsono/Obsidian/main/" .. path,
    }) do
        local body = tryHttpGet(u)
        if body then
            local chunk = loadstring(body)
            if chunk then
                local ok, res = pcall(chunk)
                if ok and res then return res end
            end
        end
    end
end
local Library = loadModule("Library.lua")
if type(Library) ~= "table" then warn("[Op1C] Library unavailable"); return end
INSTANCE.Library = Library
local ThemeManager = loadModule("addons/ThemeManager.lua")
local SaveManager  = loadModule("addons/SaveManager.lua")
Library.ForceCheckbox = false
Library.ShowToggleFrameInKeybinds = true
local Options = Library.Options

-- =========================================================
-- 2. サービス
-- =========================================================
local Players           = game:GetService("Players")
local RunService        = game:GetService("RunService")
local UserInputService  = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Workspace         = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting          = game:GetService("Lighting")
local Camera            = Workspace.CurrentCamera
local LP = Players.LocalPlayer
local IS_MOBILE = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled

local function bind(sig, fn)
    local c = sig:Connect(fn); INSTANCE.conns[#INSTANCE.conns+1] = c; return c
end
local function log(tag, msg) print(("[Op1C/%s] %s"):format(tag, tostring(msg))) end

local function ensureEspFolder()
    if INSTANCE.espFolder and INSTANCE.espFolder.Parent then return INSTANCE.espFolder end
    local f = Instance.new("Folder")
    f.Name = "_Op1ESP"
    local pg = LP:FindFirstChild("PlayerGui")
    if pg then f.Parent = pg else f.Parent = Camera end
    INSTANCE.espFolder = f
    return f
end

-- =========================================================
-- 3. CONFIG / STATE
-- =========================================================
local CONFIG = {
    aimEnabled = false, aimPart = "collision",
    aimFov = 100, aimSmooth = 0.35, aimMaxDist = 500, aimTeamCheck = true,
    silentEnabled = false,
    silentFov = 250,        -- px 半径（画面中央基準）
    fovVisible = true,      -- FOV 可視化表示
    fovColor = Color3.fromRGB(0, 255, 140),
    triggerEnabled = false, triggerFov = 8, triggerDelayMs = 60,
    noRecoil = false, noSpread = false,
    reloadMode = "off", reloadInstant = 0.01, reloadMult = 10,
    fireMode = "off", fireInstant = 0.01, fireMult = 10,
    spamReload = false, spamReloadMs = 100,
    autoReload = false, autoReloadMs = 500,
    espEnabled = true, espMaxDist = 500, espHighlight = true,
    espName = true, espDistance = true, esp3DBox = false,
    espEnemyColor = Color3.fromRGB(255,80,80),
    espBoxTransparency = 0.4, espTextSize = 14,
    noClipEnabled = false, noClipMode = "collision",
    antiMuzzleSmoke = true, antiGrenadeSmoke = true, antiWorldSmoke = true,
    antiMuzzleFlash = true, antiScreenFlash = true, antiColorFlash = true,
    antiGrenadeFlash = true, antiWorldFlash = true, muteFlashSound = false,
    lagEnabled = false, lagGlobalShadows = true, lagMeshPerf = true,
    lagNoCastShadow = true, lagParticleThrottle = true,
    lagParticleRateScale = 0.3, lagParticleMaxScale = 0.5,
    lagPostFX = true, lagLightingSimplify = true, lagViewmodelSimplify = true,
    espUpdateHz = 30, fullbright = false,
}
local state = {
    watched = INSTANCE.watched,
    reloadOrig = setmetatable({}, {__mode="k"}),
    fireOrig = setmetatable({}, {__mode="k"}),
    hidden = INSTANCE.hidden, collideOrig = INSTANCE.collideOrig,
    antiLagOrig = INSTANCE.antiLagOrig,
    vmHighlights = INSTANCE.vmHighlights, vmBillboards = INSTANCE.vmBillboards, vmBoxes = INSTANCE.vmBoxes,
    zeroWrites = 0, reloadFires = 0, culledTotal = 0, noClipParts = 0,
    aimCount = 0, triggerCount = 0, espCount = 0,
    lagCulled = 0, lagMesh = 0, lagParts = 0, lagParticles = 0,
    currentTarget = nil, aimActive = false,
    lastReload = 0, lastTrigger = 0, lastEsp = 0, lastTick = 0,
}

-- =========================================================
-- 4. FOV 属性同期
-- =========================================================
local function syncSilentAttrs()
    pcall(function()
        workspace:SetAttribute("_Op1SilentEnabled", CONFIG.silentEnabled and true or nil)
        workspace:SetAttribute("_Op1SilentFov", CONFIG.silentFov)
    end)
end

-- =========================================================
-- 5. FOV 可視化 GUI（ScreenGui + Frame、Drawing 不要）
-- =========================================================
local function buildFovGui()
    local pg = LP:FindFirstChild("PlayerGui")
    if not pg then return end
    local old = pg:FindFirstChild("_Op1FovCircle")
    if old then old:Destroy() end

    local gui = Instance.new("ScreenGui")
    gui.Name = "_Op1FovCircle"
    gui.ResetOnSpawn = false
    gui.IgnoreGuiInset = true
    gui.DisplayOrder = 100
    gui.Parent = pg

    local container = Instance.new("Frame")
    container.Name = "FovContainer"
    container.AnchorPoint = Vector2.new(0.5, 0.5)
    container.Position = UDim2.fromScale(0.5, 0.5)
    container.BackgroundTransparency = 1
    container.Size = UDim2.fromOffset(500, 500)
    container.Parent = gui

    local circle = Instance.new("Frame")
    circle.Name = "Circle"
    circle.AnchorPoint = Vector2.new(0.5, 0.5)
    circle.Position = UDim2.fromScale(0.5, 0.5)
    circle.BackgroundTransparency = 1
    circle.Size = UDim2.fromScale(1, 1)
    circle.Parent = container
    Instance.new("UICorner", circle).CornerRadius = UDim.new(1, 0)

    local stroke = Instance.new("UIStroke")
    stroke.Name = "_stroke"
    stroke.Color = CONFIG.fovColor
    stroke.Thickness = 2
    stroke.Transparency = 0.15
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = circle

    local dot = Instance.new("Frame")
    dot.Name = "CenterDot"
    dot.AnchorPoint = Vector2.new(0.5, 0.5)
    dot.Position = UDim2.fromScale(0.5, 0.5)
    dot.Size = UDim2.fromOffset(4, 4)
    dot.BackgroundColor3 = CONFIG.fovColor
    dot.BorderSizePixel = 0
    dot.Parent = gui
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    local label = Instance.new("TextLabel")
    label.Name = "FovLabel"
    label.AnchorPoint = Vector2.new(0, 0)
    label.Position = UDim2.new(0.5, 10, 0.5, -60)
    label.Size = UDim2.fromOffset(140, 20)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.GothamBold
    label.TextSize = IS_MOBILE and 16 or 13
    label.TextColor3 = CONFIG.fovColor
    label.TextStrokeTransparency = 0
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Text = "FOV: " .. CONFIG.silentFov
    label.Parent = gui

    gui.Enabled = CONFIG.fovVisible
    INSTANCE.fovGui = gui

    -- 毎フレーム FOV を反映
    if INSTANCE.fovConn then pcall(function() INSTANCE.fovConn:Disconnect() end) end
    INSTANCE.fovConn = RunService.RenderStepped:Connect(function()
        if not INSTANCE.fovGui or not INSTANCE.fovGui.Parent then return end
        local fov = CONFIG.silentFov
        if type(fov) ~= "number" or fov < 1 then fov = 250 end
        local d = math.floor(fov * 2)
        container.Size = UDim2.fromOffset(d, d)
        label.Text = ("FOV: %d"):format(math.floor(fov))
        local strokeObj = circle:FindFirstChild("_stroke")
        if strokeObj then strokeObj.Color = CONFIG.fovColor end
        dot.BackgroundColor3 = CONFIG.fovColor
        label.TextColor3 = CONFIG.fovColor
    end)
end

local function setFovVisible(v)
    CONFIG.fovVisible = v
    if INSTANCE.fovGui then INSTANCE.fovGui.Enabled = v end
end

-- =========================================================
-- 6. キャラ構造ヘルパー
-- =========================================================
local ANCHOR_PARTS = { "torso","Torso","legs","collision","head","Head","hip1","hip2" }
local AIM_PART_NAMES = {
    Head = { "head","Head" }, Torso = { "torso","Torso" },
    Collision = { "collision" }, Hip = { "hip1","hip2" },
}
local function getPlayerModel(plr)
    if not plr then return nil end
    local m = Workspace:FindFirstChild(plr.Name)
    if m and (m:IsA("Model") or m:IsA("Folder") or m:IsA("Configuration")) then return m end
    if plr.Character then return plr.Character end
    return nil
end
local function getPartByName(model, name)
    if not model then return nil end
    local p = model:FindFirstChild(name)
    if p and p:IsA("BasePart") then return p end
    return nil
end
local function getHead(plr)
    local m = getPlayerModel(plr); if not m then return nil end
    return getPartByName(m, "head") or getPartByName(m, "Head")
end
local function getTorso(plr)
    local m = getPlayerModel(plr); if not m then return nil end
    return getPartByName(m, "torso") or getPartByName(m, "Torso")
end
local function getAimPart(plr, partName)
    local model = getPlayerModel(plr); if not model then return nil end
    local names = AIM_PART_NAMES[partName] or { partName, partName:lower() }
    for _, n in ipairs(names) do
        local p = getPartByName(model, n)
        if p then return p end
    end
    return getHead(plr) or getTorso(plr)
end
local function getHumanoid(plr)
    local m = getPlayerModel(plr); if not m then return nil end
    return m:FindFirstChildOfClass("Humanoid")
end
local function isAlive(plr)
    local m = getPlayerModel(plr); if not m then return false end
    local hum = m:FindFirstChildOfClass("Humanoid")
    if hum then return hum.Health > 0 end
    local head = m:FindFirstChild("head") or m:FindFirstChild("Head")
    local torso = m:FindFirstChild("torso") or m:FindFirstChild("Torso")
    return head ~= nil and torso ~= nil
end
local function isSameTeam(plr)
    if plr == LP then return true end
    local mt, pt = LP.Team, plr.Team
    if mt and pt then return mt == pt end
    local a = LP:GetAttribute("Team") or LP:GetAttribute("TeamId")
    local b = plr:GetAttribute("Team") or plr:GetAttribute("TeamId")
    return a ~= nil and a == b
end
local function worldToScreen(pos)
    local sp, onScreen = Camera:WorldToViewportPoint(pos)
    return Vector2.new(sp.X, sp.Y), sp.Z, onScreen
end
local function fovRadius(deg)
    local vp = Camera.ViewportSize
    return math.tan(math.rad(deg)/2) / math.tan(math.rad(Camera.FieldOfView)/2) * (vp.Y/2)
end
local function screenDist(sp)
    local vp = Camera.ViewportSize
    return (sp - Vector2.new(vp.X/2, vp.Y/2)).Magnitude
end

-- =========================================================
-- 7. NoClip
-- =========================================================
local function findCollisionParts()
    local list, seen = {}, {}
    local pm = Workspace:FindFirstChild(LP.Name)
    if pm then
        for _, d in ipairs(pm:GetDescendants()) do
            if d:IsA("BasePart") and d.Name:lower():find("collision") and not seen[d] then
                seen[d] = true; table.insert(list, d)
            end
        end
    end
    return list
end
local function enableNoClip()
    for _, p in ipairs(findCollisionParts()) do
        if state.collideOrig[p] == nil then state.collideOrig[p] = p.CanCollide end
        p.CanCollide = false
        state.noClipParts = state.noClipParts + 1
    end
    if CONFIG.noClipMode == "all" then
        for _, d in ipairs(Workspace:GetDescendants()) do
            if d:IsA("BasePart") and d.CanCollide then
                if state.collideOrig[d] == nil then state.collideOrig[d] = d.CanCollide end
                d.CanCollide = false
                state.noClipParts = state.noClipParts + 1
            end
        end
    end
end
local function disableNoClip()
    for p, orig in pairs(state.collideOrig) do
        if p.Parent then pcall(function() p.CanCollide = orig end) end
    end
    table.clear(state.collideOrig)
    state.noClipParts = 0
end

-- =========================================================
-- 8. Anti Smoke / Flash
-- =========================================================
local function saveOrig(obj)
    if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Smoke") or obj:IsA("ScreenGui") then return obj.Enabled
    elseif obj:IsA("Decal") or obj:IsA("BasePart") then return obj.Transparency
    elseif obj:IsA("ColorCorrectionEffect") then return {B=obj.Brightness, C=obj.Contrast, T=obj.TintColor}
    elseif obj:IsA("Sound") then return obj.Volume end
    return nil
end
local function applyHide(obj)
    if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Smoke") or obj:IsA("ScreenGui") then obj.Enabled = false
    elseif obj:IsA("Decal") or obj:IsA("BasePart") then obj.Transparency = 1
    elseif obj:IsA("ColorCorrectionEffect") then obj.Brightness=0; obj.Contrast=0; obj.TintColor=Color3.new(1,1,1)
    elseif obj:IsA("Sound") then obj.Volume = 0
    else return false end
    return true
end
local function applyRestore(obj, orig)
    if orig == nil then return end
    pcall(function()
        if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Smoke") or obj:IsA("ScreenGui") then obj.Enabled = orig
        elseif obj:IsA("Decal") or obj:IsA("BasePart") then obj.Transparency = orig
        elseif obj:IsA("ColorCorrectionEffect") and type(orig) == "table" then obj.Brightness = orig.B; obj.Contrast = orig.C; obj.TintColor = orig.T
        elseif obj:IsA("Sound") then obj.Volume = orig end
    end)
end
local function classify(obj)
    local lower = obj.Name:lower()
    local path = obj:GetFullName():lower()
    if obj:IsA("ScreenGui") and lower == "flash" and path:find("playergui") then return "screen_flash" end
    if obj:IsA("ColorCorrectionEffect") and lower == "flashed" then return "color_flash" end
    if obj:IsA("Sound") and lower == "flash" and path:find("modules/effects") then return "sound_flash" end
    if obj:IsA("ParticleEmitter") and lower == "flash" and path:find("/shot/flash") then return "muzzle_flash" end
    if lower == "flash" and (path:find("stungrenade") or path:find("empgrenade")) then return "grenade_flash" end
    if lower == "flash" and (path:find("explosion") or path:find("fireexplosion")) then return "world_flash" end
    if lower:find("smoke") or path:find("/smoke") then
        if path:find("/shot/smoke") and (path:find("viewmodel") or path:find("items")) then return "muzzle_smoke" end
        if path:find("smokegrenade") or path:find("smokepart") then return "grenade_smoke" end
        return "world_smoke"
    end
    return nil
end
local function shouldHide(cat)
    if cat == "muzzle_smoke" then return CONFIG.antiMuzzleSmoke end
    if cat == "grenade_smoke" then return CONFIG.antiGrenadeSmoke end
    if cat == "world_smoke" then return CONFIG.antiWorldSmoke end
    if cat == "muzzle_flash" then return CONFIG.antiMuzzleFlash end
    if cat == "screen_flash" then return CONFIG.antiScreenFlash end
    if cat == "color_flash" then return CONFIG.antiColorFlash end
    if cat == "grenade_flash" then return CONFIG.antiGrenadeFlash end
    if cat == "world_flash" then return CONFIG.antiWorldFlash end
    if cat == "sound_flash" then return CONFIG.muteFlashSound end
    return false
end
local function hideObj(obj)
    if not obj or state.hidden[obj] ~= nil then return false end
    local cat = classify(obj)
    if not cat or not shouldHide(cat) then return false end
    state.hidden[obj] = saveOrig(obj)
    if applyHide(obj) then state.culledTotal = state.culledTotal + 1; return true end
    state.hidden[obj] = nil
    return false
end
local function restoreObj(obj)
    if state.hidden[obj] == nil then return end
    applyRestore(obj, state.hidden[obj])
    state.hidden[obj] = nil
end
local function scanAll(root)
    if not root then return 0 end
    local n = 0
    for _, d in ipairs(root:GetDescendants()) do if hideObj(d) then n = n + 1 end end
    return n
end
local function scanAllCullable()
    local n = 0
    n = n + scanAll(Workspace); n = n + scanAll(LP)
    for _, plr in ipairs(Players:GetPlayers()) do n = n + scanAll(plr) end
    local pg = LP:FindFirstChild("PlayerGui"); if pg then n = n + scanAll(pg) end
    n = n + scanAll(ReplicatedStorage)
    return n
end
local function unhideCategory(cat)
    for obj in pairs(state.hidden) do if classify(obj) == cat then restoreObj(obj) end end
end
local function unhideAll()
    for obj in pairs(state.hidden) do restoreObj(obj) end
end
local function watchCulling(root)
    if not root then return end
    bind(root.DescendantAdded, function(d) hideObj(d) end)
end
watchCulling(Workspace); watchCulling(LP); watchCulling(ReplicatedStorage)
bind(Players.PlayerAdded, function(p) watchCulling(p) end)
bind(LP.ChildAdded, function(c)
    if c.Name == "PlayerGui" then task.wait(1); scanAll(c); watchCulling(c) end
end)

-- =========================================================
-- 9. Anti-Lag
-- =========================================================
local function applyAntiLagSingle(obj)
    if not obj or state.antiLagOrig[obj] ~= nil then return false end
    if obj:IsA("MeshPart") and CONFIG.lagMeshPerf then
        state.antiLagOrig[obj] = { kind = "mesh", rf = obj.RenderFidelity }
        obj.RenderFidelity = Enum.RenderFidelity.Performance
        state.lagMesh = state.lagMesh + 1; return true
    end
    if obj:IsA("BasePart") and CONFIG.lagNoCastShadow then
        state.antiLagOrig[obj] = "shadow"
        obj.CastShadow = false
        state.lagParts = state.lagParts + 1; return true
    end
    if obj:IsA("ParticleEmitter") and CONFIG.lagParticleThrottle then
        state.antiLagOrig[obj] = { kind = "particle", r = obj.Rate, m = obj.MaxParticles }
        obj.Rate = obj.Rate * CONFIG.lagParticleRateScale
        obj.MaxParticles = math.max(1, math.floor(obj.MaxParticles * CONFIG.lagParticleMaxScale))
        state.lagParticles = state.lagParticles + 1; return true
    end
    if CONFIG.lagPostFX then
        if obj:IsA("BlurEffect") or obj:IsA("SunRaysEffect") or obj:IsA("BloomEffect") or obj:IsA("DepthOfFieldEffect") then
            obj.Enabled = false
            state.antiLagOrig[obj] = "fx"
            state.lagCulled = state.lagCulled + 1; return true
        end
    end
    return false
end
local function applyAntiLag()
    if CONFIG.lagGlobalShadows then
        pcall(function() Lighting.GlobalShadows = false end)
        pcall(function() Lighting.ShadowSoftness = 0 end)
    end
    if CONFIG.lagLightingSimplify then
        pcall(function()
            Lighting.EnvironmentDiffuseScale = 0
            Lighting.EnvironmentSpecularScale = 0
        end)
    end
    if CONFIG.lagViewmodelSimplify then
        local vm = Workspace:FindFirstChild("Viewmodels")
        if vm then for _, d in ipairs(vm:GetDescendants()) do if d:IsA("ParticleEmitter") then applyAntiLagSingle(d) end end end
    end
    for _, d in ipairs(Workspace:GetDescendants()) do applyAntiLagSingle(d) end
    for _, d in ipairs(Lighting:GetDescendants()) do applyAntiLagSingle(d) end
end
local function restoreAntiLag()
    for obj, orig in pairs(state.antiLagOrig) do
        if obj.Parent then
            pcall(function()
                if obj:IsA("MeshPart") and type(orig) == "table" and orig.kind == "mesh" then obj.RenderFidelity = orig.rf
                elseif obj:IsA("BasePart") and orig == "shadow" then obj.CastShadow = true
                elseif obj:IsA("ParticleEmitter") and type(orig) == "table" and orig.kind == "particle" then
                    obj.Rate = orig.r; obj.MaxParticles = orig.m
                elseif orig == "fx" then obj.Enabled = true
                end
            end)
        end
    end
    table.clear(state.antiLagOrig)
    state.lagCulled = 0; state.lagMesh = 0; state.lagParts = 0; state.lagParticles = 0
    pcall(function()
        Lighting.GlobalShadows = true
        Lighting.ShadowSoftness = 0.2
        Lighting.EnvironmentDiffuseScale = 0.5
        Lighting.EnvironmentSpecularScale = 0.5
    end)
end

-- =========================================================
-- 10. Recoil / Spread / reload / firerate / reload spam
-- =========================================================
local ZERO_NAMES = { recoil_up = true, recoil_side = true, spread = true }
local function watchZero(nv)
    if state.watched[nv] then return end
    state.watched[nv] = nv.Value
    bind(nv.Changed, function(v)
        if not (CONFIG.noRecoil or CONFIG.noSpread) then return end
        if ZERO_NAMES[nv.Name] and v ~= 0 then nv.Value = 0; state.zeroWrites = state.zeroWrites + 1 end
    end)
    if (CONFIG.noRecoil or CONFIG.noSpread) and nv.Value ~= 0 then nv.Value = 0; state.zeroWrites = state.zeroWrites + 1 end
end
local function scanZeroTargets()
    local n = 0
    local function visit(root)
        if not root then return end
        for _, d in ipairs(root:GetDescendants()) do
            if d:IsA("NumberValue") and ZERO_NAMES[d.Name] then watchZero(d); n = n + 1 end
        end
    end
    visit(Workspace:FindFirstChild("Viewmodels")); visit(LP:FindFirstChild("Items"))
    for _, plr in ipairs(Players:GetPlayers()) do visit(plr:FindFirstChild("Items")) end
    return n
end
local function watchGunValue(nv)
    if state.watched[nv] then return end
    state.watched[nv] = nv.Value
    local tbl = (nv.Name == "reload_speed") and state.reloadOrig or state.fireOrig
    tbl[nv] = nv.Value
    bind(nv.Changed, function(v)
        local mode, val, mult
        if nv.Name == "reload_speed" then mode, val, mult = CONFIG.reloadMode, CONFIG.reloadInstant, CONFIG.reloadMult
        else mode, val, mult = CONFIG.fireMode, CONFIG.fireInstant, CONFIG.fireMult end
        if mode == "instant" then
            if v ~= val then nv.Value = val; state.zeroWrites = state.zeroWrites + 1 end
        elseif mode == "multi" then
            local o = tbl[nv] or v
            if v ~= o * mult then nv.Value = o * mult; state.zeroWrites = state.zeroWrites + 1 end
        end
    end)
end
local function scanGunValues()
    local n = 0
    local function visit(root)
        if not root then return end
        for _, d in ipairs(root:GetDescendants()) do
            if d:IsA("NumberValue") and (d.Name == "reload_speed" or d.Name == "firerate") then watchGunValue(d); n = n + 1 end
        end
    end
    visit(Workspace:FindFirstChild("Viewmodels")); visit(LP:FindFirstChild("Items"))
    for _, plr in ipairs(Players:GetPlayers()) do visit(plr:FindFirstChild("Items")) end
    return n
end
local function applyGunValues()
    for nv in pairs(state.watched) do
        if nv.Parent then
            local tbl, mode, val, mult
            if nv.Name == "reload_speed" then tbl, mode, val, mult = state.reloadOrig, CONFIG.reloadMode, CONFIG.reloadInstant, CONFIG.reloadMult
            elseif nv.Name == "firerate" then tbl, mode, val, mult = state.fireOrig, CONFIG.fireMode, CONFIG.fireInstant, CONFIG.fireMult end
            if tbl then
                if mode == "instant" then
                    if nv.Value ~= val then nv.Value = val; state.zeroWrites = state.zeroWrites + 1 end
                elseif mode == "multi" then
                    local o = tbl[nv] or nv.Value; tbl[nv] = o
                    if nv.Value ~= o * mult then nv.Value = o * mult; state.zeroWrites = state.zeroWrites + 1 end
                end
            end
        end
    end
end
local function getCurrentGunConfig()
    local vm = Workspace:FindFirstChild("Viewmodels")
    local lv = vm and vm:FindFirstChild("LocalViewmodel")
    if not lv then return nil end
    for _, d in ipairs(lv:GetDescendants()) do
        if d:IsA("Configuration") and d.Name == "Gun" then return d end
    end
    return nil
end
local function fireReload()
    local gun = getCurrentGunConfig(); if not gun then return false end
    local r = gun:FindFirstChild("reload")
    if r and r:IsA("RemoteEvent") then
        pcall(function() r:FireServer() end)
        state.reloadFires = state.reloadFires + 1
        state.lastReload = os.clock()
        return true
    end
    return false
end
local function startSpam()
    if INSTANCE.spamConn then pcall(function() INSTANCE.spamConn:Disconnect() end); INSTANCE.spamConn = nil end
    if not (CONFIG.spamReload or CONFIG.autoReload) then return end
    INSTANCE.spamConn = RunService.Heartbeat:Connect(function()
        local now = os.clock()
        if CONFIG.spamReload and now - state.lastReload >= CONFIG.spamReloadMs/1000 then fireReload() end
        if CONFIG.autoReload and now - state.lastReload >= CONFIG.autoReloadMs/1000 then fireReload() end
    end)
end

-- =========================================================
-- 11. Silent Aim — Actor 方式（画面中央基準 FOV）
-- =========================================================
local ACTOR_SILENT_CODE = [==[
local W = workspace
local okG, G = pcall(require, game.ReplicatedStorage.Modules.Items.Item.Gun)
if not okG or type(G) ~= "table" or not G.send_shoot then return end
local C = W.CurrentCamera
local D = debug
local okUp, R = pcall(D.getupvalue, G.send_shoot, 1)
if not okUp or type(R) ~= "table" or type(R.validate_position) ~= "function" then return end
local UV = D.setupvalue

UV(G.send_shoot, 1, setmetatable({}, {
    __index = function(_, k)
        if k ~= "validate_position" then return R[k] end
        return function(o, t, r)
            if not W:GetAttribute("_Op1SilentEnabled") then
                return R.validate_position(o, t, r)
            end
            if not D.traceback():find("send_shoot") then
                return R.validate_position(o, t, r)
            end
            local fov = W:GetAttribute("_Op1SilentFov")
            if type(fov) ~= "number" or fov < 1 then fov = 250 end
            local vp = C.ViewportSize
            local cx, cy = vp.X / 2, vp.Y / 2
            local c, b = nil, math.huge
            local V = W:FindFirstChild("Viewmodels")
            if V then
                for _, x in ipairs(V:GetChildren()) do
                    if x.Name ~= "LocalViewmodel" then
                        local h = x:FindFirstChild("head")
                        if h and h:IsA("BasePart") and h.Transparency < 1 then
                            local sp = C:WorldToViewportPoint(h.Position)
                            if sp.Z > 0 then
                                local dx = sp.X - cx
                                local dy = sp.Y - cy
                                local d = math.sqrt(dx*dx + dy*dy)
                                if d < fov and d < b then b, c = d, h.Position end
                            end
                        end
                    end
                end
            end
            if c then
                local cf = D.getstack(2, 3)
                if typeof(cf) == "CFrame" then
                    D.setstack(2, 5, CFrame.lookAt(cf.Position, c))
                end
            end
            return R.validate_position(o, t, r)
        end
    end
}))
]==]

local function installActorSilent()
    if INSTANCE.actorHook then return true, "already installed" end
    if type(run_on_actor) ~= "function" then return false, "run_on_actor unavailable" end
    if type(getactors) ~= "function" then return false, "getactors unavailable" end
    local actors = getactors()
    if not actors or #actors == 0 then return false, "no actors" end
    syncSilentAttrs()
    local ok, err = pcall(run_on_actor, actors[1], ACTOR_SILENT_CODE)
    if not ok then return false, "actor exec: " .. tostring(err) end
    INSTANCE.actorHook = true
    return true, "actor hook installed"
end

-- =========================================================
-- 12. ESP — Viewmodel ハイライト
-- =========================================================
local VM_COLOR = { enemy = Color3.fromRGB(255,80,80) }
local function isLocalViewmodel(name)
    return name == "LocalViewmodel" or name:lower():find("local")
end
local function clearVmESPFor(vmModel)
    for _, tbl in ipairs({state.vmHighlights, state.vmBillboards, state.vmBoxes}) do
        if tbl[vmModel] then pcall(function() tbl[vmModel]:Destroy() end); tbl[vmModel] = nil end
    end
end
local function clearAllVmESP()
    for vm in pairs(state.vmHighlights) do clearVmESPFor(vm) end
    for vm in pairs(state.vmBillboards) do clearVmESPFor(vm) end
    for vm in pairs(state.vmBoxes) do clearVmESPFor(vm) end
    state.espCount = 0
end
local function ensureVmHighlight(vmModel, color)
    local hl = state.vmHighlights[vmModel]
    if not hl then
        hl = Instance.new("Highlight")
        hl.Name = "_vmESP_" .. vmModel.Name
        hl.FillTransparency = 0.6; hl.OutlineTransparency = 0.0
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.Adornee = vmModel; hl.Parent = Camera
        state.vmHighlights[vmModel] = hl
    end
    hl.Adornee = vmModel; hl.FillColor = color; hl.OutlineColor = color
end
local function ensureVmBillboard(vmModel, head, dist, color)
    local bb = state.vmBillboards[vmModel]
    if not bb then
        bb = Instance.new("BillboardGui")
        bb.Name = "_vmBB_" .. vmModel.Name
        bb.Size = UDim2.new(0, 200, 0, 40)
        bb.StudsOffset = Vector3.new(0, 1.5, 0)
        bb.AlwaysOnTop = true; bb.LightInfluence = 0
        bb.Adornee = head; bb.Parent = Camera
        state.vmBillboards[vmModel] = bb
        for i, nm in ipairs({"name","dist"}) do
            local lbl = Instance.new("TextLabel")
            lbl.Name = nm
            lbl.Size = UDim2.new(1, 0, 0, 18)
            lbl.Position = UDim2.new(0, 0, 0, (i-1) * 18)
            lbl.BackgroundTransparency = 1
            lbl.Font = i == 1 and Enum.Font.GothamBold or Enum.Font.Gotham
            lbl.TextColor3 = color
            lbl.TextStrokeTransparency = i == 1 and 0 or 0.4
            lbl.TextSize = i == 1 and CONFIG.espTextSize or 12
            lbl.Parent = bb
        end
    end
    bb.Adornee = head
    local nameLbl = bb:FindFirstChild("name")
    local distLbl = bb:FindFirstChild("dist")
    if nameLbl then nameLbl.Visible = CONFIG.espName; nameLbl.Text = vmModel.Name; nameLbl.TextColor3 = color end
    if distLbl then distLbl.Visible = CONFIG.espDistance; distLbl.Text = ("[%dm]"):format(math.floor(dist)); distLbl.TextColor3 = color end
end
local function ensureVmBox(vmModel, head, color)
    local box = state.vmBoxes[vmModel]
    if not box then
        box = Instance.new("BoxHandleAdornment")
        box.AlwaysOnTop = true; box.ZIndex = 5
        box.Name = "_vmBox_" .. vmModel.Name
        box.Adornee = head; box.Parent = Camera
        state.vmBoxes[vmModel] = box
    end
    box.Adornee = head
    box.Size = Vector3.new(3, 6, 2)
    box.Color3 = color
    box.Transparency = CONFIG.espBoxTransparency
end
local function renderViewmodelsESP()
    if not CONFIG.espEnabled then clearAllVmESP(); return end
    local V = Workspace:FindFirstChild("Viewmodels")
    if not V then state.espCount = 0; return end
    local present = {}
    local count = 0
    for _, vm in ipairs(V:GetChildren()) do
        if vm:IsA("Model") and not isLocalViewmodel(vm.Name) then
            local head = vm:FindFirstChild("head")
            if head and head:IsA("BasePart") and head.Transparency < 1 then
                local dist = (head.Position - Camera.CFrame.Position).Magnitude
                if dist <= CONFIG.espMaxDist then
                    present[vm] = true
                    count = count + 1
                    local color = VM_COLOR.enemy
                    if CONFIG.espHighlight then ensureVmHighlight(vm, color) end
                    if CONFIG.esp3DBox then ensureVmBox(vm, head, color)
                    elseif state.vmBoxes[vm] then pcall(function() state.vmBoxes[vm]:Destroy() end); state.vmBoxes[vm] = nil end
                    if CONFIG.espName or CONFIG.espDistance then
                        ensureVmBillboard(vm, head, dist, color)
                    end
                end
            end
        end
    end
    for vm in pairs(state.vmHighlights) do if not present[vm] then clearVmESPFor(vm) end end
    for vm in pairs(state.vmBillboards) do if not present[vm] then clearVmESPFor(vm) end end
    for vm in pairs(state.vmBoxes) do if not present[vm] then clearVmESPFor(vm) end end
    state.espCount = count
end

-- =========================================================
-- 13. Aimbot
-- =========================================================
local function findAimTarget(fovDeg, maxDist, teamCheck, partName)
    local best, bestScore = nil, math.huge
    local radius = fovRadius(fovDeg)
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and isAlive(plr) then
            if not (teamCheck and isSameTeam(plr)) then
                local part = getAimPart(plr, partName)
                if part then
                    local sp, _, on = worldToScreen(part.Position)
                    if on then
                        local sd = screenDist(sp)
                        if sd <= radius then
                            local model = getPlayerModel(plr)
                            local ref = model and (model:FindFirstChild("torso") or model:FindFirstChild("legs")) or part
                            local wd = (ref.Position - Camera.CFrame.Position).Magnitude
                            if wd <= maxDist then
                                local score = sd + wd * 0.01
                                if score < bestScore then best = { player = plr, part = part }; bestScore = score end
                            end
                        end
                    end
                end
            end
        end
    end
    return best
end
local function aimStep()
    if not CONFIG.aimEnabled or not state.aimActive then return end
    if not isAlive(LP) then return end
    local t = findAimTarget(CONFIG.aimFov, CONFIG.aimMaxDist, CONFIG.aimTeamCheck, CONFIG.aimPart)
    if t then
        state.currentTarget = t
        local goal = CFrame.new(Camera.CFrame.Position, t.part.Position)
        Camera.CFrame = Camera.CFrame:Lerp(goal, 1 - CONFIG.aimSmooth)
        state.aimCount = state.aimCount + 1
    else
        state.currentTarget = nil
    end
end
local function triggerStep()
    if not CONFIG.triggerEnabled then return end
    if os.clock() - state.lastTrigger < CONFIG.triggerDelayMs/1000 then return end
    local t = findAimTarget(CONFIG.triggerFov, CONFIG.aimMaxDist, true, "collision")
    if t then
        state.lastTrigger = os.clock()
        state.triggerCount = state.triggerCount + 1
        local vp = Camera.ViewportSize
        pcall(function()
            VirtualInputManager:SendMouseButtonEvent(vp.X/2, vp.Y/2, 0, true, game, 0)
            task.wait(0.005)
            VirtualInputManager:SendMouseButtonEvent(vp.X/2, vp.Y/2, 0, false, game, 0)
        end)
    end
end
local function applyVisuals()
    if CONFIG.fullbright then
        Lighting.Ambient = Color3.fromRGB(180,180,180)
        Lighting.OutdoorAmbient = Color3.fromRGB(180,180,180)
        Lighting.Brightness = 3
    end
end

-- =========================================================
-- 14. UI
-- =========================================================
local okW, Window = pcall(function()
    return Library:CreateWindow({
        Title = "Op1 Complete", Footer = "operation one · fov",
        Icon = 95816097006870, NotifySide = "Right",
        ShowCustomCursor = not IS_MOBILE, Resizable = false,
    })
end)
if not okW or not Window then warn("[Op1C] CreateWindow failed"); return end
INSTANCE.Window = Window

local Tabs = {
    Combat  = Window:AddTab("Combat", "crosshair"),
    ESP     = Window:AddTab("ESP (Viewmodel)", "eye"),
    Weapon  = Window:AddTab("Weapon", "target"),
    NoClip  = Window:AddTab("NoClip", "ghost"),
    AntiFX  = Window:AddTab("Anti-FX", "sun"),
    AntiLag = Window:AddTab("Anti-Lag", "zap-off"),
    Debug   = Window:AddTab("Debug", "terminal"),
    ["UI Settings"] = Window:AddTab("UI Settings", "settings"),
}

local uiRefs = {}
local function updateLabels()
    if uiRefs.target then uiRefs.target:SetText("Target: " .. (state.currentTarget and state.currentTarget.player.Name or "-")) end
    if uiRefs.aims then uiRefs.aims:SetText("Aim ticks: " .. state.aimCount) end
    if uiRefs.trigs then uiRefs.trigs:SetText("Triggers: " .. state.triggerCount) end
    if uiRefs.sActor then uiRefs.sActor:SetText("Actor hook: " .. (INSTANCE.actorHook and "installed" or "off")) end
    if uiRefs.sFov then uiRefs.sFov:SetText("Silent FOV: " .. CONFIG.silentFov .. "px") end
    if uiRefs.esp then uiRefs.esp:SetText("Viewmodels shown: " .. state.espCount) end
    if uiRefs.writes then uiRefs.writes:SetText("Value writes: " .. state.zeroWrites) end
    if uiRefs.reloads then uiRefs.reloads:SetText("Reload fires: " .. state.reloadFires) end
    if uiRefs.culled then uiRefs.culled:SetText("Culled: " .. state.culledTotal) end
    if uiRefs.noclip then uiRefs.noclip:SetText("NoClip parts: " .. state.noClipParts) end
    if uiRefs.lagMesh then uiRefs.lagMesh:SetText("Mesh perf: " .. state.lagMesh) end
    if uiRefs.lagParts then uiRefs.lagParts:SetText("Shadows off: " .. state.lagParts) end
    if uiRefs.lagParticles then uiRefs.lagParticles:SetText("Particles throttled: " .. state.lagParticles) end
    if uiRefs.lagFx then uiRefs.lagFx:SetText("PostFX off: " .. state.lagCulled) end
end

-- Combat
local St = Tabs.Combat:AddGroupbox({ Side = "Left", Name = "Status", IconName = "activity" })
uiRefs.target = St:AddLabel("Target: -", false)
uiRefs.aims = St:AddLabel("Aim ticks: 0", false)
uiRefs.trigs = St:AddLabel("Triggers: 0", false)
uiRefs.sActor = St:AddLabel("Actor hook: off", false)
uiRefs.sFov = St:AddLabel("Silent FOV: 250px", false)

local AimG = Tabs.Combat:AddGroupbox({ Side = "Right", Name = "Aimbot", IconName = "move" })
AimG:AddToggle("AimEnabled", { Text = "Aimbot", Default = CONFIG.aimEnabled, Callback = function(v) CONFIG.aimEnabled = v; state.aimActive = v end })
AimG:AddDropdown("AimPart", { Values = { "collision", "Head", "Torso", "Hip" }, Default = "collision", Text = "部位", Callback = function(v) CONFIG.aimPart = v end })
AimG:AddSlider("AimFov", { Text = "Aimbot FOV (deg)", Default = 100, Min = 10, Max = 360, Rounding = 0, Suffix = "deg", Callback = function(v) CONFIG.aimFov = v end })
AimG:AddSlider("AimSmooth", { Text = "スムージング", Default = 35, Min = 0, Max = 100, Rounding = 0, Suffix = "%", Callback = function(v) CONFIG.aimSmooth = v/100 end })
AimG:AddSlider("AimMaxDist", { Text = "最大距離", Default = 500, Min = 50, Max = 3000, Rounding = 0, Suffix = " studs", Callback = function(v) CONFIG.aimMaxDist = v end })
AimG:AddToggle("AimTeamChk", { Text = "チーム除外", Default = CONFIG.aimTeamCheck, Callback = function(v) CONFIG.aimTeamCheck = v end })
AimG:AddLabel("Aimbot 起動キー")
    :AddKeyPicker("AimKey", { Default = "Q", NoUI = false, Text = "Aimbot キー", Mode = "Hold", Callback = function(v) state.aimActive = v end })

local SilG = Tabs.Combat:AddGroupbox({ Side = "Right", Name = "Silent Aim (Actor)", IconName = "crosshair" })
SilG:AddToggle("SilentEnabled", { Text = "Silent Aim 有効", Default = CONFIG.silentEnabled, Callback = function(v) CONFIG.silentEnabled = v; syncSilentAttrs() end })
SilG:AddSlider("SilentFov", {
    Text = "Silent FOV (px)",
    Default = 250, Min = 50, Max = 1200, Rounding = 0, Suffix = "px",
    Callback = function(v)
        CONFIG.silentFov = v
        syncSilentAttrs()
    end,
})
SilG:AddToggle("FovVisible", {
    Text = "FOV 円を表示",
    Default = CONFIG.fovVisible,
    Callback = function(v) setFovVisible(v) end,
})
SilG:AddLabel("FOV 色")
    :AddColorPicker("FovColor", {
        Default = CONFIG.fovColor,
        Title = "FOV 円の色",
        Callback = function(c) CONFIG.fovColor = c end,
    })
SilG:AddButton({ Text = "Actor フックをインストール", Func = function()
    INSTANCE.actorHook = false
    local ok, msg = installActorSilent()
    Library:Notify({Title = "Actor", Description = tostring(msg), Time = 3})
end })
SilG:AddButton({ Text = "状態確認", Func = function()
    local attr = workspace:GetAttribute("_Op1SilentEnabled")
    local fov = workspace:GetAttribute("_Op1SilentFov")
    Library:Notify({Title = "Silent",
        Description = ("hook=%s attr=%s fov=%s"):format(tostring(INSTANCE.actorHook), tostring(attr), tostring(fov)), Time = 3})
end })

local TrigG = Tabs.Combat:AddGroupbox({ Side = "Left", Name = "Triggerbot", IconName = "mouse-pointer-click" })
TrigG:AddToggle("TriggerEnabled", { Text = "Triggerbot", Default = CONFIG.triggerEnabled, Callback = function(v) CONFIG.triggerEnabled = v end })
TrigG:AddSlider("TriggerFov", { Text = "トリガーFOV (deg)", Default = 8, Min = 1, Max = 50, Rounding = 0, Suffix = "deg", Callback = function(v) CONFIG.triggerFov = v end })
TrigG:AddSlider("TriggerDelay", { Text = "遅延", Default = 60, Min = 0, Max = 500, Rounding = 0, Suffix = "ms", Callback = function(v) CONFIG.triggerDelayMs = v end })

-- ESP
local ESPSt = Tabs.ESP:AddGroupbox({ Side = "Left", Name = "Status", IconName = "activity" })
uiRefs.esp = ESPSt:AddLabel("Viewmodels shown: 0", false)
ESPSt:AddButton({ Text = "Viewmodel 一覧をログ", Func = function()
    local V = Workspace:FindFirstChild("Viewmodels")
    if not V then print("[Op1C/VM] no Viewmodels"); return end
    for _, vm in ipairs(V:GetChildren()) do
        if vm:IsA("Model") then
            local head = vm:FindFirstChild("head")
            print(("[Op1C/VM] %s local=%s head=%s transp=%s")
                :format(vm.Name, tostring(isLocalViewmodel(vm.Name)),
                        tostring(head ~= nil), tostring(head and head.Transparency)))
        end
    end
end })
ESPSt:AddButton({ Text = "全 VM ESP 再構築", Func = function() clearAllVmESP(); Library:Notify({Title = "ESP", Description = "rebuilt", Time = 2}) end })

local ESPMain = Tabs.ESP:AddGroupbox({ Side = "Right", Name = "Main", IconName = "eye" })
ESPMain:AddToggle("EspEnabled", { Text = "Viewmodel ESP 有効", Default = CONFIG.espEnabled, Callback = function(v) CONFIG.espEnabled = v; if not v then clearAllVmESP() end end })
ESPMain:AddSlider("EspMaxDist", { Text = "最大距離", Default = 500, Min = 50, Max = 3000, Rounding = 0, Suffix = " studs", Callback = function(v) CONFIG.espMaxDist = v end })

local ESPElem = Tabs.ESP:AddGroupbox({ Side = "Left", Name = "Elements", IconName = "layers" })
ESPElem:AddToggle("EspHighlight", { Text = "Highlight", Default = CONFIG.espHighlight, Callback = function(v) CONFIG.espHighlight = v; if not v then for vm, h in pairs(state.vmHighlights) do pcall(function() h:Destroy() end); state.vmHighlights[vm] = nil end end end })
ESPElem:AddToggle("Esp3DBox", { Text = "3D Box", Default = CONFIG.esp3DBox, Callback = function(v) CONFIG.esp3DBox = v end })
ESPElem:AddToggle("EspName", { Text = "名前", Default = CONFIG.espName, Callback = function(v) CONFIG.espName = v end })
ESPElem:AddToggle("EspDist", { Text = "距離", Default = CONFIG.espDistance, Callback = function(v) CONFIG.espDistance = v end })

local ESPStyle = Tabs.ESP:AddGroupbox({ Side = "Right", Name = "Style", IconName = "palette" })
ESPStyle:AddLabel("敵の色"):AddColorPicker("EspEnemyColor", { Default = CONFIG.espEnemyColor, Title = "敵の色", Callback = function(c) CONFIG.espEnemyColor = c; VM_COLOR.enemy = c end })
ESPStyle:AddSlider("EspBoxTrans", { Text = "Box 透明度", Default = 40, Min = 0, Max = 90, Rounding = 0, Suffix = "%", Callback = function(v) CONFIG.espBoxTransparency = v/100 end })
ESPStyle:AddSlider("EspTextSize", { Text = "テキストサイズ", Default = 14, Min = 8, Max = 24, Rounding = 0, Callback = function(v) CONFIG.espTextSize = v end })

-- Weapon
local WSt = Tabs.Weapon:AddGroupbox({ Side = "Left", Name = "Status", IconName = "activity" })
uiRefs.writes = WSt:AddLabel("Value writes: 0", false)
uiRefs.reloads = WSt:AddLabel("Reload fires: 0", false)

local WRecoil = Tabs.Weapon:AddGroupbox({ Side = "Right", Name = "Recoil / Spread", IconName = "crosshair" })
WRecoil:AddToggle("NoRecoil", { Text = "No Recoil", Default = CONFIG.noRecoil, Callback = function(v) CONFIG.noRecoil = v; if v then scanZeroTargets(); for nv in pairs(state.watched) do if nv.Parent and ZERO_NAMES[nv.Name] then nv.Value = 0 end end end end })
WRecoil:AddToggle("NoSpread", { Text = "No Spread", Default = CONFIG.noSpread, Callback = function(v) CONFIG.noSpread = v; if v then scanZeroTargets(); for nv in pairs(state.watched) do if nv.Parent and nv.Name == "spread" then nv.Value = 0 end end end end })
WRecoil:AddButton({ Text = "ゼロ化即実行", Func = function() scanZeroTargets(); for nv in pairs(state.watched) do if nv.Parent and ZERO_NAMES[nv.Name] then nv.Value = 0 end end; Library:Notify({Title = "Zero", Description = "applied", Time = 2}) end })

local WRel = Tabs.Weapon:AddGroupbox({ Side = "Right", Name = "Reload / Fire Rate", IconName = "refresh-cw" })
WRel:AddDropdown("ReloadMode", { Values = { "off", "instant", "multi" }, Default = "off", Text = "reload_speed モード", Callback = function(v) CONFIG.reloadMode = v; applyGunValues() end })
WRel:AddSlider("ReloadInstant", { Text = "instant 値", Default = 1, Min = 1, Max = 100, Rounding = 0, Suffix = " x0.01", Callback = function(v) CONFIG.reloadInstant = v*0.01; if CONFIG.reloadMode == "instant" then applyGunValues() end end })
WRel:AddSlider("ReloadMult", { Text = "multi 倍率", Default = 10, Min = 2, Max = 100, Rounding = 0, Callback = function(v) CONFIG.reloadMult = v; if CONFIG.reloadMode == "multi" then applyGunValues() end end })
WRel:AddDivider()
WRel:AddDropdown("FireMode", { Values = { "off", "instant", "multi" }, Default = "off", Text = "firerate モード", Callback = function(v) CONFIG.fireMode = v; applyGunValues() end })
WRel:AddSlider("FireInstant", { Text = "firerate instant", Default = 1, Min = 1, Max = 100, Rounding = 0, Suffix = " x0.01", Callback = function(v) CONFIG.fireInstant = v*0.01; if CONFIG.fireMode == "instant" then applyGunValues() end end })
WRel:AddSlider("FireMult", { Text = "firerate multi", Default = 10, Min = 2, Max = 100, Rounding = 0, Callback = function(v) CONFIG.fireMult = v; if CONFIG.fireMode == "multi" then applyGunValues() end end })
WRel:AddDivider()
WRel:AddToggle("SpamReload", { Text = "reload 連射", Default = CONFIG.spamReload, Callback = function(v) CONFIG.spamReload = v; startSpam() end })
WRel:AddSlider("SpamReloadMs", { Text = "連射間隔", Default = 100, Min = 20, Max = 1000, Rounding = 0, Suffix = "ms", Callback = function(v) CONFIG.spamReloadMs = v end })
WRel:AddToggle("AutoReload", { Text = "自動リロード", Default = CONFIG.autoReload, Callback = function(v) CONFIG.autoReload = v; startSpam() end })
WRel:AddSlider("AutoReloadMs", { Text = "自動リロード間隔", Default = 500, Min = 100, Max = 3000, Rounding = 0, Suffix = "ms", Callback = function(v) CONFIG.autoReloadMs = v end })
WRel:AddButton({ Text = "今すぐリロード", Func = function() local ok = fireReload(); Library:Notify({Title = "Reload", Description = ok and "sent" or "no gun", Time = 2}) end })

-- NoClip
local NcG = Tabs.NoClip:AddGroupbox({ Side = "Left", Name = "NoClip", IconName = "ghost" })
uiRefs.noclip = NcG:AddLabel("NoClip parts: 0", false)
NcG:AddToggle("NoClipEnabled", { Text = "NoClip（壁抜け）", Default = CONFIG.noClipEnabled, Callback = function(v) CONFIG.noClipEnabled = v; if v then enableNoClip() else disableNoClip() end end })
NcG:AddDropdown("NoClipMode", { Values = { "collision", "all" }, Default = "collision", Text = "NoClip モード", Callback = function(v) CONFIG.noClipMode = v; if CONFIG.noClipEnabled then disableNoClip(); enableNoClip() end end })
NcG:AddButton({ Text = "collision パーツを列挙", Func = function()
    local parts = findCollisionParts()
    print(("[Op1C/NoClip] %d parts"):format(#parts))
    for i, p in ipairs(parts) do print(("  %d) %s"):format(i, p:GetFullName())) end
end })

-- Anti-FX
local AFXSt = Tabs.AntiFX:AddGroupbox({ Side = "Left", Name = "Status", IconName = "activity" })
uiRefs.culled = AFXSt:AddLabel("Culled objects: 0", false)
AFXSt:AddButton({ Text = "全カリング即実行", Func = function() local n = scanAllCullable(); Library:Notify({Title = "Cull", Description = ("hid %d"):format(n), Time = 2}) end })
AFXSt:AddButton({ Text = "カリング全解除", Func = function() unhideAll(); Library:Notify({Title = "Cull", Description = "restored", Time = 2}) end })

local AFXSmoke = Tabs.AntiFX:AddGroupbox({ Side = "Right", Name = "Anti Smoke", IconName = "wind" })
AFXSmoke:AddToggle("AntiMuzzleSmoke", { Text = "マズルスモーク非表示", Default = CONFIG.antiMuzzleSmoke, Callback = function(v) CONFIG.antiMuzzleSmoke = v; if v then scanAllCullable() else unhideCategory("muzzle_smoke") end end })
AFXSmoke:AddToggle("AntiGrenadeSmoke", { Text = "スモークグレネード非表示", Default = CONFIG.antiGrenadeSmoke, Callback = function(v) CONFIG.antiGrenadeSmoke = v; if v then scanAllCullable() else unhideCategory("grenade_smoke") end end })
AFXSmoke:AddToggle("AntiWorldSmoke", { Text = "爆発/環境スモーク非表示", Default = CONFIG.antiWorldSmoke, Callback = function(v) CONFIG.antiWorldSmoke = v; if v then scanAllCullable() else unhideCategory("world_smoke") end end })

local AFXFlash = Tabs.AntiFX:AddGroupbox({ Side = "Right", Name = "Anti Flash", IconName = "sun" })
AFXFlash:AddToggle("AntiMuzzleFlash", { Text = "マズルフラッシュ非表示", Default = CONFIG.antiMuzzleFlash, Callback = function(v) CONFIG.antiMuzzleFlash = v; if v then scanAllCullable() else unhideCategory("muzzle_flash") end end })
AFXFlash:AddToggle("AntiScreenFlash", { Text = "フラッシュバン白画面非表示", Default = CONFIG.antiScreenFlash, Callback = function(v) CONFIG.antiScreenFlash = v; if v then scanAllCullable() else unhideCategory("screen_flash") end end })
AFXFlash:AddToggle("AntiColorFlash", { Text = "ColorCorrection Flashed 無効化", Default = CONFIG.antiColorFlash, Callback = function(v) CONFIG.antiColorFlash = v; if v then scanAllCullable() else unhideCategory("color_flash") end end })
AFXFlash:AddToggle("AntiGrenadeFlash", { Text = "スタン/EMPグレフラッシュ非表示", Default = CONFIG.antiGrenadeFlash, Callback = function(v) CONFIG.antiGrenadeFlash = v; if v then scanAllCullable() else unhideCategory("grenade_flash") end end })
AFXFlash:AddToggle("AntiWorldFlash", { Text = "爆発系フラッシュ非表示", Default = CONFIG.antiWorldFlash, Callback = function(v) CONFIG.antiWorldFlash = v; if v then scanAllCullable() else unhideCategory("world_flash") end end })
AFXFlash:AddToggle("MuteFlashSound", { Text = "フラッシュ音ミュート", Default = CONFIG.muteFlashSound, Callback = function(v) CONFIG.muteFlashSound = v; if v then scanAllCullable() else unhideCategory("sound_flash") end end })

-- Anti-Lag
local ALSt = Tabs.AntiLag:AddGroupbox({ Side = "Left", Name = "Status", IconName = "activity" })
uiRefs.lagMesh = ALSt:AddLabel("Mesh perf: 0", false)
uiRefs.lagParts = ALSt:AddLabel("Shadows off: 0", false)
uiRefs.lagParticles = ALSt:AddLabel("Particles throttled: 0", false)
uiRefs.lagFx = ALSt:AddLabel("PostFX off: 0", false)
ALSt:AddButton({ Text = "Anti-Lag 即実行", Func = function() applyAntiLag(); Library:Notify({Title = "AntiLag", Description = "applied", Time = 2}) end })
ALSt:AddButton({ Text = "Anti-Lag 全解除", Func = function() restoreAntiLag(); Library:Notify({Title = "AntiLag", Description = "restored", Time = 2}) end })

local ALMain = Tabs.AntiLag:AddGroupbox({ Side = "Right", Name = "Main", IconName = "zap-off" })
ALMain:AddToggle("LagEnabled", { Text = "Anti-Lag 有効", Default = CONFIG.lagEnabled, Callback = function(v) CONFIG.lagEnabled = v; if v then applyAntiLag() else restoreAntiLag() end end })
ALMain:AddDivider()
ALMain:AddToggle("LagShadows", { Text = "GlobalShadows OFF", Default = CONFIG.lagGlobalShadows, Callback = function(v) CONFIG.lagGlobalShadows = v; if v and CONFIG.lagEnabled then applyAntiLag() end end })
ALMain:AddToggle("LagMeshPerf", { Text = "MeshPart → Performance", Default = CONFIG.lagMeshPerf, Callback = function(v) CONFIG.lagMeshPerf = v; if v and CONFIG.lagEnabled then applyAntiLag() end end })
ALMain:AddToggle("LagNoCastShadow", { Text = "全パーツ CastShadow OFF", Default = CONFIG.lagNoCastShadow, Callback = function(v) CONFIG.lagNoCastShadow = v; if v and CONFIG.lagEnabled then applyAntiLag() end end })
ALMain:AddToggle("LagParticleThrottle", { Text = "Particle スロットル", Default = CONFIG.lagParticleThrottle, Callback = function(v) CONFIG.lagParticleThrottle = v; if v and CONFIG.lagEnabled then applyAntiLag() end end })
ALMain:AddSlider("LagRateScale", { Text = "Rate 倍率", Default = 30, Min = 5, Max = 100, Rounding = 0, Suffix = "%", Callback = function(v) CONFIG.lagParticleRateScale = v/100 end })
ALMain:AddSlider("LagMaxScale", { Text = "Max 倍率", Default = 50, Min = 5, Max = 100, Rounding = 0, Suffix = "%", Callback = function(v) CONFIG.lagParticleMaxScale = v/100 end })
ALMain:AddDivider()
ALMain:AddToggle("LagPostFX", { Text = "PostFX 除去", Default = CONFIG.lagPostFX, Callback = function(v) CONFIG.lagPostFX = v; if v and CONFIG.lagEnabled then applyAntiLag() end end })
ALMain:AddToggle("LagLightingSimplify", { Text = "Lighting 簡略化", Default = CONFIG.lagLightingSimplify, Callback = function(v) CONFIG.lagLightingSimplify = v; if v and CONFIG.lagEnabled then applyAntiLag() end end })
ALMain:AddToggle("LagViewmodelSimplify", { Text = "Viewmodel Particle スロットル", Default = CONFIG.lagViewmodelSimplify, Callback = function(v) CONFIG.lagViewmodelSimplify = v; if v and CONFIG.lagEnabled then applyAntiLag() end end })

-- Debug
local Dbg = Tabs.Debug:AddGroupbox({ Side = "Left", Name = "Diagnostics", IconName = "bug" })
Dbg:AddButton({ Text = "Viewmodel 一覧ダンプ", Func = function()
    local V = Workspace:FindFirstChild("Viewmodels")
    if not V then print("[Op1C/VM] no Viewmodels"); return end
    for _, vm in ipairs(V:GetChildren()) do
        if vm:IsA("Model") then
            local head = vm:FindFirstChild("head")
            print(("[Op1C/VM] %s local=%s head=%s transp=%s")
                :format(vm.Name, tostring(isLocalViewmodel(vm.Name)),
                        tostring(head ~= nil), tostring(head and head.Transparency)))
        end
    end
end })
Dbg:AddButton({ Text = "Silent Actor 状態ダンプ", Func = function()
    print(("[Op1C/Silent] actorHook=%s attr=%s fovAttr=%s fovCfg=%d")
        :format(tostring(INSTANCE.actorHook), tostring(workspace:GetAttribute("_Op1SilentEnabled")),
                tostring(workspace:GetAttribute("_Op1SilentFov")), CONFIG.silentFov))
    print(("[Op1C/Silent] run_on_actor=%s getactors=%s")
        :format(tostring(type(run_on_actor)), tostring(type(getactors))))
end })
Dbg:AddButton({ Text = "Actor フック再インストール", Func = function()
    INSTANCE.actorHook = false
    local ok, msg = installActorSilent()
    Library:Notify({Title = "Actor", Description = tostring(msg), Time = 3})
end })

-- UI Settings
local MenuG = Tabs["UI Settings"]:AddGroupbox({ Side = "Left", Name = "Menu", IconName = "wrench" })
MenuG:AddToggle("CursorTog", { Text = "カスタムカーソル", Default = Library.ShowCustomCursor, Callback = function(v) Library.ShowCustomCursor = v end })
MenuG:AddDropdown("NotifSide", { Values = { "Left", "Right" }, Default = "Right", Text = "通知位置", Callback = function(v) Library:SetNotifySide(v) end })
MenuG:AddDropdown("DPI", { Values = { "75%", "100%", "125%", "150%", "175%", "200%" }, Default = IS_MOBILE and "125%" or "100%", Text = "DPI", Callback = function(v)
    local dpi = tonumber((v:gsub("%%", ""))); if dpi then Library:SetDPIScale(dpi) end
end })
MenuG:AddLabel("メニュー開閉キー")
    :AddKeyPicker("MenuKeybind", { Default = "RightShift", NoUI = true, Text = "menu keybind" })
MenuG:AddButton({ Text = "アンロード", Func = function() Library:Unload() end })
Library.ToggleKeybind = Options.MenuKeybind

-- =========================================================
-- 15. 初期化 + メインループ
-- =========================================================
ensureEspFolder()
buildFovGui()
syncSilentAttrs()

local zN = scanZeroTargets()
local gN = scanGunValues()
local actorOk, actorMsg = installActorSilent()
log("Silent", ("actor=%s %s"):format(tostring(actorOk), tostring(actorMsg)))
scanAllCullable()
applyVisuals()

bind(LP.CharacterAdded, function()
    task.wait(1)
    ensureEspFolder()
    buildFovGui()
    scanZeroTargets(); scanGunValues(); scanAllCullable()
    if CONFIG.noClipEnabled then disableNoClip(); enableNoClip() end
end)

task.spawn(function()
    while not Library.Unloaded do
        task.wait(1/60)
        local now = os.clock()
        if CONFIG.aimEnabled and state.aimActive then pcall(aimStep) end
        pcall(triggerStep)
        if now - state.lastEsp >= 1/CONFIG.espUpdateHz then
            state.lastEsp = now
            pcall(renderViewmodelsESP)
        end
        if now - state.lastTick >= 1/4 then
            state.lastTick = now
            updateLabels()
        end
    end
end)

pcall(function()
    if ThemeManager then ThemeManager:SetLibrary(Library); ThemeManager:SetFolder("Op1Complete") end
    if SaveManager then
        SaveManager:SetLibrary(Library); SaveManager:IgnoreThemeSettings()
        SaveManager:SetIgnoreIndexes({ "MenuKeybind" })
        SaveManager:SetFolder("Op1Complete"); SaveManager:BuildConfigSection(Tabs["UI Settings"])
    end
    if ThemeManager then ThemeManager:ApplyToTab(Tabs["UI Settings"]) end
end)

Library:OnUnload(function()
    for _, c in ipairs(INSTANCE.conns) do pcall(function() c:Disconnect() end) end
    table.clear(INSTANCE.conns)
    if INSTANCE.spamConn then pcall(function() INSTANCE.spamConn:Disconnect() end) end
    if INSTANCE.fovConn then pcall(function() INSTANCE.fovConn:Disconnect() end) end
    if INSTANCE.fovGui then pcall(function() INSTANCE.fovGui:Destroy() end) end
    clearAllVmESP(); unhideAll(); disableNoClip(); restoreAntiLag()
    if INSTANCE.espFolder then pcall(function() INSTANCE.espFolder:Destroy() end) end
    pcall(function() workspace:SetAttribute("_Op1SilentEnabled", nil) end)
    pcall(function() workspace:SetAttribute("_Op1SilentFov", nil) end)
    if getgenv then getgenv()._Op1Complete = nil end
    warn("[Op1C] unloaded")
end)

log("Ready", ("Op1 Complete v8. zero=%d gun=%d actor=%s fov=%d")
    :format(zN, gN, tostring(INSTANCE.actorHook), CONFIG.silentFov))
