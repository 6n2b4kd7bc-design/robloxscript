-- language: luau / file: Op1Complete.luau / target: Operation One
-- v13: grapple fly + rappel speed multiplier (class override)

--[[
   _    _    _    ___   _    _
  /_\  | \  | |  / _ \ | \  | |
 / _ \ |  \ | | | | | | |  \ | |
/_/ \_\|_|\__|_|  |_|  |_|\__|

         < A N O N >
            🦈
     v13 · crafted for dj
]]

local TweenService = game:GetService("TweenService")
local LoadingPlayer = game:GetService("Players").LocalPlayer
local LoadGui, LoadFill, LoadStatus
do
    local pg = LoadingPlayer:FindFirstChild("PlayerGui")
    if not pg then pcall(function() LoadingPlayer:WaitForChild("PlayerGui", 5) end); pg = LoadingPlayer:FindFirstChild("PlayerGui") end
    local parent = pg or game:GetService("CoreGui")
    local old = parent:FindFirstChild("_Op1Loading"); if old then pcall(function() old:Destroy() end) end
    LoadGui = Instance.new("ScreenGui"); LoadGui.Name = "_Op1Loading"; LoadGui.ResetOnSpawn = false; LoadGui.IgnoreGuiInset = true; LoadGui.DisplayOrder = 999; LoadGui.Parent = parent
    local bg = Instance.new("Frame"); bg.Size = UDim2.fromScale(1,1); bg.BackgroundColor3 = Color3.fromRGB(8,8,12); bg.BorderSizePixel = 0; bg.Parent = LoadGui
    local title = Instance.new("TextLabel"); title.Size = UDim2.new(0,560,0,120); title.Position = UDim2.new(0.5,-280,0.5,-150); title.BackgroundTransparency = 1; title.Font = Enum.Font.Code; title.TextSize = 18; title.TextColor3 = Color3.fromRGB(0,255,140); title.TextXAlignment = Enum.TextXAlignment.Left; title.Text = "   _    _    _    ___   _    _\n  /_\\  | \\  | |  / _ \\ | \\  | |\n / _ \\ |  \\ | | | | | | |  \\ | |\n/_/ \\_\\|_|\\__|_|  |_|  |_|\\__|"; title.Parent = LoadGui
    local emoji = Instance.new("TextLabel"); emoji.Size = UDim2.new(0,560,0,40); emoji.Position = UDim2.new(0.5,-280,0.5,-15); emoji.BackgroundTransparency = 1; emoji.Font = Enum.Font.GothamBold; emoji.TextSize = 32; emoji.TextColor3 = Color3.fromRGB(0,255,140); emoji.Text = "🦈"; emoji.Parent = LoadGui
    local sub = Instance.new("TextLabel"); sub.Size = UDim2.new(0,560,0,18); sub.Position = UDim2.new(0.5,-280,0.5,35); sub.BackgroundTransparency = 1; sub.Font = Enum.Font.Gotham; sub.TextSize = 13; sub.TextColor3 = Color3.fromRGB(120,130,150); sub.Text = "operation one · v13"; sub.Parent = LoadGui
    local barBg = Instance.new("Frame"); barBg.Size = UDim2.new(0,500,0,6); barBg.Position = UDim2.new(0.5,-250,0.5,65); barBg.BackgroundColor3 = Color3.fromRGB(25,25,32); barBg.BorderSizePixel = 0; barBg.Parent = LoadGui
    Instance.new("UICorner", barBg).CornerRadius = UDim.new(0,3)
    LoadFill = Instance.new("Frame"); LoadFill.Size = UDim2.fromScale(0,1); LoadFill.BackgroundColor3 = Color3.fromRGB(0,255,140); LoadFill.BorderSizePixel = 0; LoadFill.Parent = barBg
    Instance.new("UICorner", LoadFill).CornerRadius = UDim.new(0,3)
    LoadStatus = Instance.new("TextLabel"); LoadStatus.Size = UDim2.new(0,500,0,18); LoadStatus.Position = UDim2.new(0.5,-250,0.5,80); LoadStatus.BackgroundTransparency = 1; LoadStatus.Font = Enum.Font.Gotham; LoadStatus.TextSize = 12; LoadStatus.TextColor3 = Color3.fromRGB(100,110,130); LoadStatus.Text = "initializing"; LoadStatus.Parent = LoadGui
end
local function setProgress(pct, msg)
    if not LoadFill or not LoadFill.Parent then return end
    pcall(function() TweenService:Create(LoadFill, TweenInfo.new(0.18, Enum.EasingStyle.Quad), {Size = UDim2.fromScale(pct/100,1)}):Play() end)
    if msg and LoadStatus then LoadStatus.Text = msg end
end
setProgress(3, "banner")

if getgenv then
    for _, k in ipairs({"_FastReload","_Op1Core","_Op1Silent","_Op1ESP","_Op1Full","_Op1Complete","_Op1FovVisualizer","_Op1GrappleHook"}) do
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
            if type(p.collideOrig) == "table" then for part, orig in pairs(p.collideOrig) do if part.Parent then pcall(function() part.CanCollide = orig end) end end end
            if type(p.watched) == "table" then for nv, orig in pairs(p.watched) do if nv.Parent then pcall(function() nv.Value = orig end) end end end
            if type(p.antiLagOrig) == "table" then
                for obj, orig in pairs(p.antiLagOrig) do
                    pcall(function()
                        if obj:IsA("MeshPart") and type(orig) == "table" and orig.kind == "mesh" then obj.RenderFidelity = orig.rf
                        elseif obj:IsA("BasePart") and orig == "shadow" then obj.CastShadow = true
                        elseif obj:IsA("ParticleEmitter") and type(orig) == "table" and orig.kind == "particle" then obj.Rate = orig.r; obj.MaxParticles = orig.m
                        elseif orig == "fx" then obj.Enabled = true end
                    end)
                end
            end
            if type(p.lnOrig) == "table" then for part, o in pairs(p.lnOrig) do if part and part.Parent then pcall(function() part.Size = o.size; part.CFrame = o.cframe; part.Anchored = o.anchored end) end end end
            if type(p.wmOrig) == "table" then for part, o in pairs(p.wmOrig) do if part and part.Parent then pcall(function() part.Material = o.mat; part.Color = o.color end) end end end
            if p.ghRestore then pcall(p.ghRestore) end
            if p.hlContainer then pcall(function() p.hlContainer:Destroy() end) end
            if p.Library then pcall(function() p.Library:Unload() end) end
        end
        getgenv()[k] = nil
    end
    for _, a in ipairs({"_Op1SilentEnabled","_Op1SilentFov","_Op1WallbangEnabled","_Op1FireRateMult","_Op1SilentTeamCheck","_Op1ShotTime","_Op1ShotFrom","_Op1ShotTo","_Op1ActorV5Status","_Op1MyTeam"}) do pcall(function() workspace:SetAttribute(a, nil) end) end
    for _, parent in ipairs({(gethui and gethui()) or nil, game:GetService("CoreGui")}) do
        if parent then local old = parent:FindFirstChild("_Op1HL"); if old then pcall(function() old:Destroy() end) end end
    end
    local pg = LoadingPlayer:FindFirstChild("PlayerGui")
    if pg then
        for _, g in ipairs(pg:GetChildren()) do
            if g.Name:find("Op1") and g.Name ~= "_Op1Loading" then pcall(function() g:Destroy() end) end
            if g.Name == "Obsidian" or g.Name == "Fast Reload" then pcall(function() g:Destroy() end) end
        end
    end
end
setProgress(10, "cleanup done")

local INSTANCE = {
    conns = {}, drawn = {}, boxes = {}, billboards = {}, highlights = {},
    watched = {}, hidden = {}, collideOrig = {}, antiLagOrig = {},
    espFolder = nil, fovGui = nil, fovConn = nil, spamConn = nil,
    Library = nil, actorHook = false, hlContainer = nil,
    vmHighlights = {}, vmBillboards = {}, vmBoxes = {},
    lnOrig = {}, wmOrig = {}, _lastHitSound = 0, hitsoundBound = {},
    ghHook = false, ghClass = nil, ghOrigStep = nil, ghOrigInput = nil,
}
if getgenv then getgenv()._Op1Complete = INSTANCE end
if getgenv then getgenv()._Op1GrappleHook = INSTANCE end

setProgress(15, "loading library")
local function tryHttpGet(url)
    local ok, body = pcall(function() return game:HttpGet(url, true) end)
    if ok and type(body) == "string" and #body > 100 then return body end
    if syn and syn.request then local ok2, r = pcall(syn.request, {Url=url,Method="GET"}); if ok2 and r and r.Body and #r.Body>100 then return r.Body end end
    if request then local ok3, r = pcall(request, {Url=url,Method="GET"}); if ok3 and r and r.Body and #r.Body>100 then return r.Body end end
end
local function loadModule(path)
    for _, u in ipairs({
        "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/" .. path,
        "https://cdn.jsdelivr.net/gh/deividcomsono/Obsidian@main/" .. path,
        "https://raw.githack.com/deividcomsono/Obsidian/main/" .. path,
    }) do
        local body = tryHttpGet(u)
        if body then local chunk = loadstring(body); if chunk then local ok, res = pcall(chunk); if ok and res then return res end end end
    end
end
local Library = loadModule("Library.lua")
if type(Library) ~= "table" then
    if LoadStatus then LoadStatus.Text = "library load FAILED"; LoadStatus.TextColor3 = Color3.fromRGB(255,80,80) end
    warn("[Op1C] Library unavailable"); return
end
INSTANCE.Library = Library
local ThemeManager = loadModule("addons/ThemeManager.lua")
local SaveManager  = loadModule("addons/SaveManager.lua")
Library.ForceCheckbox = false
Library.ShowToggleFrameInKeybinds = true
local Options = Library.Options
setProgress(35, "library ready")

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local SoundService = game:GetService("SoundService")
local Camera = Workspace.CurrentCamera
local LP = Players.LocalPlayer
local IS_MOBILE = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
setProgress(40, "services ready")

local function bind(sig, fn) local c = sig:Connect(fn); INSTANCE.conns[#INSTANCE.conns+1] = c; return c end
local function log(tag, msg) print(("[Op1C/%s] %s"):format(tag, tostring(msg))) end
local function ensureEspFolder()
    if INSTANCE.espFolder and INSTANCE.espFolder.Parent then return INSTANCE.espFolder end
    local f = Instance.new("Folder"); f.Name = "_Op1ESP"
    local pg = LP:FindFirstChild("PlayerGui"); if pg then f.Parent = pg else f.Parent = Camera end
    INSTANCE.espFolder = f; return f
end
local function ensureHLContainer()
    if INSTANCE.hlContainer and INSTANCE.hlContainer.Parent then return INSTANCE.hlContainer end
    local parent = (gethui and gethui()) or game:GetService("CoreGui")
    local old = parent:FindFirstChild("_Op1HL"); if old then pcall(function() old:Destroy() end) end
    local sg = Instance.new("ScreenGui"); sg.Name = "_Op1HL"; sg.ResetOnSpawn = false; sg.DisplayOrder = 90; sg.Parent = parent
    INSTANCE.hlContainer = sg; return sg
end

local CONFIG = {
    aimEnabled=false, aimPart="collision", aimFov=100, aimSmooth=0.35, aimMaxDist=500, aimTeamCheck=true,
    silentEnabled=false, silentFov=250, fovVisible=true, fovColor=Color3.fromRGB(0,255,140),
    wallbangEnabled=false, silentTeamCheck=true,
    fireRateEnabled=false, fireRateMult=3,
    triggerEnabled=false, triggerFov=8, triggerDelayMs=60,
    noRecoil=false, noSpread=false,
    reloadMode="off", reloadInstant=0.01, reloadMult=10,
    fireMode="off", fireInstant=0.01, fireMult=10,
    spamReload=false, spamReloadMs=100, autoReload=false, autoReloadMs=500,
    espEnabled=true, espMaxDist=500, espHighlight=true, espName=true, espDistance=true, esp3DBox=false,
    espWallCheck=true, espShowHidden=true,
    espVisibleColor=Color3.fromRGB(255,60,60), espHiddenColor=Color3.fromRGB(0,255,150),
    espFillTransparency=0.4, espOutlineTransparency=0.1,
    espHiddenFillTransparency=0.85, espHiddenOutlineTransparency=0.6,
    espBoxTransparency=0.4, espTextSize=14,
    noClipEnabled=false, noClipMode="collision",
    antiMuzzleSmoke=true, antiGrenadeSmoke=true, antiWorldSmoke=true,
    antiMuzzleFlash=true, antiScreenFlash=true, antiColorFlash=true, antiGrenadeFlash=true, antiWorldFlash=true, muteFlashSound=false,
    lagEnabled=false, lagGlobalShadows=true, lagMeshPerf=true, lagNoCastShadow=true, lagParticleThrottle=true,
    lagParticleRateScale=0.3, lagParticleMaxScale=0.5, lagPostFX=true, lagLightingSimplify=true, lagViewmodelSimplify=true,
    espUpdateHz=30, fullbright=false,
    aimWallCheck=false,
    hitsoundEnabled=true, hitsoundId="rbxassetid://5952120301", hitsoundVolume=0.6, hitsoundThrottleMs=40,
    trailEnabled=true, trailColor=Color3.fromRGB(255, 230, 120), trailThickness=0.12, trailFadeTime=0.15, trailMaxDist=500,
    weaponMaterialEnabled=false, weaponMaterial=Enum.Material.Neon, weaponColor=Color3.fromRGB(0,255,150),
    fovLockEnabled=true, fovLockValue=120,
    longNeckEnabled=false, longNeckMode="lift", longNeckHeight=8,
    ghFlyEnabled=false, ghFlySpeed=60, ghFlyUseCamera=true, ghFlyVerticalBoost=0,
    ghSpeedMult=1,
}
local state = {
    watched=INSTANCE.watched, reloadOrig=setmetatable({},{__mode="k"}), fireOrig=setmetatable({},{__mode="k"}),
    hidden=INSTANCE.hidden, collideOrig=INSTANCE.collideOrig, antiLagOrig=INSTANCE.antiLagOrig,
    vmHighlights=INSTANCE.vmHighlights, vmBillboards=INSTANCE.vmBillboards, vmBoxes=INSTANCE.vmBoxes,
    zeroWrites=0, reloadFires=0, culledTotal=0, noClipParts=0, aimCount=0, triggerCount=0, espCount=0,
    lagCulled=0, lagMesh=0, lagParts=0, lagParticles=0,
    currentTarget=nil, aimActive=false, visibleTargets=0,
    lastReload=0, lastTrigger=0, lastEsp=0, lastTick=0,
    actorVersion=0, ghFires=0,
}
setProgress(45, "config")

local function syncSilentAttrs()
    pcall(function()
        workspace:SetAttribute("_Op1SilentEnabled", CONFIG.silentEnabled and true or false)
        workspace:SetAttribute("_Op1SilentFov", CONFIG.silentFov)
        workspace:SetAttribute("_Op1WallbangEnabled", CONFIG.wallbangEnabled and true or false)
        workspace:SetAttribute("_Op1FireRateMult", CONFIG.fireRateEnabled and CONFIG.fireRateMult or 1)
        workspace:SetAttribute("_Op1SilentTeamCheck", CONFIG.silentTeamCheck and true or false)
    end)
end

local function buildFovGui()
    local pg = LP:FindFirstChild("PlayerGui"); if not pg then return end
    local old = pg:FindFirstChild("_Op1FovCircle"); if old then old:Destroy() end
    local gui = Instance.new("ScreenGui")
    gui.Name="_Op1FovCircle"; gui.ResetOnSpawn=false; gui.IgnoreGuiInset=true; gui.DisplayOrder=100; gui.Parent=pg
    local container = Instance.new("Frame")
    container.Name="FovContainer"; container.AnchorPoint=Vector2.new(0.5,0.5); container.Position=UDim2.fromScale(0.5,0.5)
    container.BackgroundTransparency=1; container.Size=UDim2.fromOffset(CONFIG.silentFov*2, CONFIG.silentFov*2); container.Parent=gui
    local circle = Instance.new("Frame")
    circle.Name="Circle"; circle.AnchorPoint=Vector2.new(0.5,0.5); circle.Position=UDim2.fromScale(0.5,0.5)
    circle.BackgroundTransparency=1; circle.Size=UDim2.fromScale(1,1); circle.Parent=container
    Instance.new("UICorner", circle).CornerRadius = UDim.new(1,0)
    local stroke = Instance.new("UIStroke")
    stroke.Name="_stroke"; stroke.Color=CONFIG.fovColor; stroke.Thickness=2; stroke.Transparency=0.15
    stroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; stroke.Parent=circle
    local dot = Instance.new("Frame")
    dot.Name="CenterDot"; dot.AnchorPoint=Vector2.new(0.5,0.5); dot.Position=UDim2.fromScale(0.5,0.5)
    dot.Size=UDim2.fromOffset(4,4); dot.BackgroundColor3=CONFIG.fovColor; dot.BorderSizePixel=0; dot.Parent=gui
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1,0)
    local label = Instance.new("TextLabel")
    label.Name="FovLabel"; label.AnchorPoint=Vector2.new(0,0); label.Position=UDim2.new(0.5,10,0.5,-60)
    label.Size=UDim2.fromOffset(140,20); label.BackgroundTransparency=1
    label.Font=Enum.Font.GothamBold; label.TextSize = IS_MOBILE and 16 or 13
    label.TextColor3=CONFIG.fovColor; label.TextStrokeTransparency=0
    label.TextXAlignment=Enum.TextXAlignment.Left; label.Text="FOV: "..CONFIG.silentFov; label.Parent=gui
    gui.Enabled = CONFIG.fovVisible and CONFIG.silentEnabled
    INSTANCE.fovGui = gui
    if INSTANCE.fovConn then pcall(function() INSTANCE.fovConn:Disconnect() end) end
    INSTANCE.fovConn = RunService.RenderStepped:Connect(function()
        local g = INSTANCE.fovGui; if not g then return end
        if not g.Parent then
            INSTANCE.fovGui=nil
            if INSTANCE.fovConn then pcall(function() INSTANCE.fovConn:Disconnect() end); INSTANCE.fovConn=nil end
            task.defer(buildFovGui); return
        end
        g.Enabled = CONFIG.fovVisible and CONFIG.silentEnabled
        local fov = CONFIG.silentFov; if type(fov) ~= "number" or fov < 1 then fov = 250 end
        local cont = g:FindFirstChild("FovContainer")
        if cont then cont.Size = UDim2.fromOffset(math.floor(fov*2), math.floor(fov*2)) end
        local lbl = g:FindFirstChild("FovLabel")
        if lbl then lbl.Text=("FOV: %d"):format(math.floor(fov)); lbl.TextColor3=CONFIG.fovColor end
        local circ = cont and cont:FindFirstChild("Circle")
        if circ then local s = circ:FindFirstChild("_stroke"); if s then s.Color=CONFIG.fovColor end end
        local dt = g:FindFirstChild("CenterDot"); if dt then dt.BackgroundColor3=CONFIG.fovColor end
    end)
end
local function setFovVisible(v)
    CONFIG.fovVisible = v
    if not INSTANCE.fovGui or not INSTANCE.fovGui.Parent then buildFovGui() end
    if INSTANCE.fovGui then INSTANCE.fovGui.Enabled = v and CONFIG.silentEnabled end
end
setProgress(50, "fov circle")

-- helpers
local AIM_PART_NAMES = { Head={"head","Head"}, Torso={"torso","Torso"}, Collision={"collision"}, Hip={"hip1","hip2"} }
local function getPlayerModel(plr)
    if not plr then return nil end
    local m = Workspace:FindFirstChild(plr.Name)
    if m and (m:IsA("Model") or m:IsA("Folder") or m:IsA("Configuration")) then return m end
    if plr.Character then return plr.Character end
end
local function getPartByName(model, name)
    if not model then return nil end
    local p = model:FindFirstChild(name); if p and p:IsA("BasePart") then return p end
end
local function getHead(plr) local m=getPlayerModel(plr); if not m then return nil end; return getPartByName(m,"head") or getPartByName(m,"Head") end
local function getTorso(plr) local m=getPlayerModel(plr); if not m then return nil end; return getPartByName(m,"torso") or getPartByName(m,"Torso") end
local function getAimPart(plr, partName)
    local model = getPlayerModel(plr); if not model then return nil end
    local names = AIM_PART_NAMES[partName] or {partName, partName:lower()}
    for _, n in ipairs(names) do local p=getPartByName(model,n); if p then return p end end
    return getHead(plr) or getTorso(plr)
end
local function isAlive(plr)
    local m = getPlayerModel(plr); if not m then return false end
    local hum = m:FindFirstChildOfClass("Humanoid"); if hum then return hum.Health > 0 end
    local head = m:FindFirstChild("head") or m:FindFirstChild("Head")
    local torso = m:FindFirstChild("torso") or m:FindFirstChild("Torso")
    return head ~= nil and torso ~= nil
end
local function getTeamIdFromHighlight(char)
    if not char then return nil end
    for _, d in ipairs(char:GetDescendants()) do
        if d:IsA("Highlight") then
            local c = d.FillColor
            if c.R > c.G and c.R > c.B and c.R > 0.3 then return "HL:Red" end
            if c.B > c.R and c.B > c.G and c.B > 0.3 then return "HL:Blue" end
            if c.G > c.R and c.G > c.B and c.G > 0.3 then return "HL:Green" end
        end
    end
    return nil
end
local function getTeamId(plr)
    if not plr then return nil end
    if plr.Team then return "Team:" .. plr.Team.Name end
    local tc = plr.TeamColor
    if tc and tc.Number ~= 194 then return "Color:" .. tc.Number end
    for _, a in ipairs({"Team","TeamId","team","teamId","TeamName"}) do
        local v = plr:GetAttribute(a)
        if v ~= nil then return "PAttr:" .. a .. ":" .. tostring(v) end
    end
    local char = plr.Character
    if char then
        for _, a in ipairs({"Team","TeamId","team","teamId","TeamName"}) do
            local v = char:GetAttribute(a)
            if v ~= nil then return "CAttr:" .. a .. ":" .. tostring(v) end
        end
        for _, child in ipairs(char:GetChildren()) do
            if (child:IsA("StringValue") or child:IsA("IntValue") or child:IsA("NumberValue")) and child.Name:lower():find("team") then
                return "CChild:" .. child.Name .. ":" .. tostring(child.Value)
            end
        end
        local hl = getTeamIdFromHighlight(char)
        if hl then return hl end
    end
    return nil
end
local function isSameTeam(plr)
    if plr == LP then return true end
    local a = getTeamId(LP); local b = getTeamId(plr)
    if a and b then return a == b end
    if LP.Team and plr.Team then return LP.Team == plr.Team end
    return false
end
local function refreshFriendList()
    local myTeam = getTeamId(LP)
    pcall(function() workspace:SetAttribute("_Op1MyTeam", myTeam) end)
    for _, plr in ipairs(Players:GetPlayers()) do
        local friend = (plr == LP) or isSameTeam(plr)
        pcall(function() workspace:SetAttribute("_Op1Friend_" .. plr.Name, friend) end)
    end
end
local function worldToScreen(pos) local sp,on= Camera:WorldToViewportPoint(pos); return Vector2.new(sp.X,sp.Y), sp.Z, on end
local function fovRadius(deg) local vp=Camera.ViewportSize; return math.tan(math.rad(deg)/2)/math.tan(math.rad(Camera.FieldOfView)/2)*(vp.Y/2) end
local function screenDist(sp) local vp=Camera.ViewportSize; return (sp-Vector2.new(vp.X/2,vp.Y/2)).Magnitude end
local function isVisible(targetPart)
    if not targetPart or not targetPart.Parent then return false end
    local lpChar = LP.Character
    if lpChar and targetPart:IsDescendantOf(lpChar) then return false end
    local lpItems = LP:FindFirstChild("Items")
    if lpItems and targetPart:IsDescendantOf(lpItems) then return false end
    local V = Workspace:FindFirstChild("Viewmodels")
    local ignore = {Camera}
    if lpChar then ignore[#ignore+1] = lpChar end
    if lpItems then ignore[#ignore+1] = lpItems end
    if V then for _, child in ipairs(V:GetChildren()) do
        local cnm = child.Name:lower()
        if cnm:find("local") or child.Name == LP.Name or child.Name == "Items" then ignore[#ignore+1] = child end
    end end
    local rp = RaycastParams.new()
    rp.FilterType = Enum.RaycastFilterType.Exclude
    rp.FilterDescendantsInstances = ignore
    local origin = Camera.CFrame.Position
    local result = Workspace:Raycast(origin, targetPart.Position - origin, rp)
    if not result then return true end
    if result.Instance == targetPart then return true end
    if result.Instance:IsDescendantOf(targetPart.Parent) then return true end
    if lpChar and result.Instance:IsDescendantOf(lpChar) then return true end
    if lpItems and result.Instance:IsDescendantOf(lpItems) then return true end
    if V then for _, child in ipairs(V:GetChildren()) do
        local cnm = child.Name:lower()
        if cnm:find("local") or child.Name == LP.Name then
            if result.Instance:IsDescendantOf(child) then return true end
        end
    end end
    return false
end
local FAKE_PATTERNS = { "decoy", "fake", "trap", "bait", "honeypot", "anticheat", "phantom", "hologram" }
local function isRealEnemyModel(vm)
    if not vm or not vm:IsA("Model") then return false end
    local lname = vm.Name:lower()
    for _, pat in ipairs(FAKE_PATTERNS) do if lname:find(pat) then return false end end
    local head = vm:FindFirstChild("head") or vm:FindFirstChild("Head") or vm:FindFirstChild("Root")
    return head ~= nil and head:IsA("BasePart")
end
local function isVisibleMulti(model)
    if not model then return false end
    for _, n in ipairs({"head","Head","torso","Torso","collision","Root","hip1","hip2"}) do
        local p = model:FindFirstChild(n)
        if p and p:IsA("BasePart") and isVisible(p) then return true end
    end
    return false
end
local function findCollisionParts()
    local list, seen = {}, {}
    local pm = Workspace:FindFirstChild(LP.Name)
    if pm then for _, d in ipairs(pm:GetDescendants()) do if d:IsA("BasePart") and d.Name:lower():find("collision") and not seen[d] then seen[d]=true; table.insert(list,d) end end end
    return list
end
local function enableNoClip()
    for _, p in ipairs(findCollisionParts()) do
        if state.collideOrig[p]==nil then state.collideOrig[p]=p.CanCollide end
        p.CanCollide=false; state.noClipParts=state.noClipParts+1
    end
    if CONFIG.noClipMode=="all" then
        for _, d in ipairs(Workspace:GetDescendants()) do
            if d:IsA("BasePart") and d.CanCollide then
                if state.collideOrig[d]==nil then state.collideOrig[d]=d.CanCollide end
                d.CanCollide=false; state.noClipParts=state.noClipParts+1
            end
        end
    end
end
local function disableNoClip()
    for p, orig in pairs(state.collideOrig) do if p.Parent then pcall(function() p.CanCollide=orig end) end end
    table.clear(state.collideOrig); state.noClipParts=0
end
local function saveOrig(obj)
    if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Smoke") or obj:IsA("ScreenGui") then return obj.Enabled
    elseif obj:IsA("Decal") or obj:IsA("BasePart") then return obj.Transparency
    elseif obj:IsA("ColorCorrectionEffect") then return {B=obj.Brightness,C=obj.Contrast,T=obj.TintColor}
    elseif obj:IsA("Sound") then return obj.Volume end
end
local function applyHide(obj)
    if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Smoke") or obj:IsA("ScreenGui") then obj.Enabled=false
    elseif obj:IsA("Decal") or obj:IsA("BasePart") then obj.Transparency=1
    elseif obj:IsA("ColorCorrectionEffect") then obj.Brightness=0; obj.Contrast=0; obj.TintColor=Color3.new(1,1,1)
    elseif obj:IsA("Sound") then obj.Volume=0 else return false end
    return true
end
local function applyRestore(obj, orig)
    if orig==nil then return end
    pcall(function()
        if obj:IsA("ParticleEmitter") or obj:IsA("Beam") or obj:IsA("Smoke") or obj:IsA("ScreenGui") then obj.Enabled=orig
        elseif obj:IsA("Decal") or obj:IsA("BasePart") then obj.Transparency=orig
        elseif obj:IsA("ColorCorrectionEffect") and type(orig)=="table" then obj.Brightness=orig.B; obj.Contrast=orig.C; obj.TintColor=orig.T
        elseif obj:IsA("Sound") then obj.Volume=orig end
    end)
end
local function classify(obj)
    local lower= obj.Name:lower(); local path = obj:GetFullName():lower()
    if obj:IsA("ScreenGui") and lower=="flash" and path:find("playergui") then return "screen_flash" end
    if obj:IsA("ColorCorrectionEffect") and lower=="flashed" then return "color_flash" end
    if obj:IsA("Sound") and lower=="flash" and path:find("modules/effects") then return "sound_flash" end
    if obj:IsA("ParticleEmitter") and lower=="flash" and path:find("/shot/flash") then return "muzzle_flash" end
    if lower=="flash" and (path:find("stungrenade") or path:find("empgrenade")) then return "grenade_flash" end
    if lower=="flash" and (path:find("explosion") or path:find("fireexplosion")) then return "world_flash" end
    if lower:find("smoke") or path:find("/smoke") then
        if path:find("/shot/smoke") and (path:find("viewmodel") or path:find("items")) then return "muzzle_smoke" end
        if path:find("smokegrenade") or path:find("smokepart") then return "grenade_smoke" end
        return "world_smoke"
    end
end
local function shouldHide(cat)
    if cat=="muzzle_smoke" then return CONFIG.antiMuzzleSmoke end
    if cat=="grenade_smoke" then return CONFIG.antiGrenadeSmoke end
    if cat=="world_smoke" then return CONFIG.antiWorldSmoke end
    if cat=="muzzle_flash" then return CONFIG.antiMuzzleFlash end
    if cat=="screen_flash" then return CONFIG.antiScreenFlash end
    if cat=="color_flash" then return CONFIG.antiColorFlash end
    if cat=="grenade_flash" then return CONFIG.antiGrenadeFlash end
    if cat=="world_flash" then return CONFIG.antiWorldFlash end
    if cat=="sound_flash" then return CONFIG.muteFlashSound end
    return false
end
local function hideObj(obj)
    if not obj or state.hidden[obj]~=nil then return false end
    local cat = classify(obj); if not cat or not shouldHide(cat) then return false end
    state.hidden[obj]=saveOrig(obj)
    if applyHide(obj) then state.culledTotal=state.culledTotal+1; return true end
    state.hidden[obj]=nil; return false
end
local function restoreObj(obj) if state.hidden[obj]==nil then return end; applyRestore(obj,state.hidden[obj]); state.hidden[obj]=nil end
local function scanAll(root) if not root then return 0 end; local n=0; for _,d in ipairs(root:GetDescendants()) do if hideObj(d) then n=n+1 end end; return n end
local function scanAllCullable()
    local n=0; n=n+scanAll(Workspace); n=n+scanAll(LP)
    for _,plr in ipairs(Players:GetPlayers()) do n=n+scanAll(plr) end
    local pg = LP:FindFirstChild("PlayerGui"); if pg then n=n+scanAll(pg) end
    return n + scanAll(ReplicatedStorage)
end
local function unhideCategory(cat) for obj in pairs(state.hidden) do if classify(obj)==cat then restoreObj(obj) end end end
local function unhideAll() for obj in pairs(state.hidden) do restoreObj(obj) end end
local function watchCulling(root) if not root then return end; bind(root.DescendantAdded, function(d) hideObj(d) end) end
watchCulling(Workspace); watchCulling(LP); watchCulling(ReplicatedStorage)
bind(Players.PlayerAdded, function(p) watchCulling(p) end)
bind(LP.ChildAdded, function(c) if c.Name=="PlayerGui" then task.wait(1); scanAll(c); watchCulling(c) end end)
local function applyAntiLagSingle(obj)
    if not obj or state.antiLagOrig[obj]~=nil then return false end
    if obj:IsA("MeshPart") and CONFIG.lagMeshPerf then state.antiLagOrig[obj]={kind="mesh",rf=obj.RenderFidelity}; obj.RenderFidelity=Enum.RenderFidelity.Performance; state.lagMesh=state.lagMesh+1; return true end
    if obj:IsA("BasePart") and CONFIG.lagNoCastShadow then state.antiLagOrig[obj]="shadow"; obj.CastShadow=false; state.lagParts=state.lagParts+1; return true end
    if obj:IsA("ParticleEmitter") and CONFIG.lagParticleThrottle then
        state.antiLagOrig[obj]={kind="particle",r=obj.Rate,m=obj.MaxParticles}
        obj.Rate = obj.Rate * CONFIG.lagParticleRateScale
        obj.MaxParticles = math.max(1, math.floor(obj.MaxParticles * CONFIG.lagParticleMaxScale))
        state.lagParticles=state.lagParticles+1; return true
    end
    if CONFIG.lagPostFX and (obj:IsA("BlurEffect") or obj:IsA("SunRaysEffect") or obj:IsA("BloomEffect") or obj:IsA("DepthOfFieldEffect")) then
        obj.Enabled=false; state.antiLagOrig[obj]="fx"; state.lagCulled=state.lagCulled+1; return true
    end
    return false
end
local function applyAntiLag()
    if CONFIG.lagGlobalShadows then pcall(function() Lighting.GlobalShadows=false; Lighting.ShadowSoftness=0 end) end
    if CONFIG.lagLightingSimplify then pcall(function() Lighting.EnvironmentDiffuseScale=0; Lighting.EnvironmentSpecularScale=0 end) end
    if CONFIG.lagViewmodelSimplify then local vm=Workspace:FindFirstChild("Viewmodels"); if vm then for _,d in ipairs(vm:GetDescendants()) do if d:IsA("ParticleEmitter") then applyAntiLagSingle(d) end end end end
    for _,d in ipairs(Workspace:GetDescendants()) do applyAntiLagSingle(d) end
    for _,d in ipairs(Lighting:GetDescendants()) do applyAntiLagSingle(d) end
end
local function restoreAntiLag()
    for obj,orig in pairs(state.antiLagOrig) do if obj.Parent then pcall(function()
        if obj:IsA("MeshPart") and type(orig)=="table" and orig.kind=="mesh" then obj.RenderFidelity=orig.rf
        elseif obj:IsA("BasePart") and orig=="shadow" then obj.CastShadow=true
        elseif obj:IsA("ParticleEmitter") and type(orig)=="table" and orig.kind=="particle" then obj.Rate=orig.r; obj.MaxParticles=orig.m
        elseif orig=="fx" then obj.Enabled=true end
    end) end end
    table.clear(state.antiLagOrig)
    state.lagCulled=0; state.lagMesh=0; state.lagParts=0; state.lagParticles=0
    pcall(function() Lighting.GlobalShadows=true; Lighting.ShadowSoftness=0.2; Lighting.EnvironmentDiffuseScale=0.5; Lighting.EnvironmentSpecularScale=0.5 end)
end
local ZERO_NAMES = { recoil_up=true, recoil_side=true, spread=true }
local function watchZero(nv)
    if state.watched[nv] then return end
    state.watched[nv]=nv.Value
    bind(nv.Changed, function(v)
        if not (CONFIG.noRecoil or CONFIG.noSpread) then return end
        if ZERO_NAMES[nv.Name] and v~=0 then nv.Value=0; state.zeroWrites=state.zeroWrites+1 end
    end)
    if (CONFIG.noRecoil or CONFIG.noSpread) and nv.Value~=0 then nv.Value=0; state.zeroWrites=state.zeroWrites+1 end
end
local function scanZeroTargets()
    local n=0
    local function visit(root)
        if not root then return end
        for _,d in ipairs(root:GetDescendants()) do if d:IsA("NumberValue") and ZERO_NAMES[d.Name] then watchZero(d); n=n+1 end end
    end
    visit(Workspace:FindFirstChild("Viewmodels")); visit(LP:FindFirstChild("Items"))
    for _,plr in ipairs(Players:GetPlayers()) do visit(plr:FindFirstChild("Items")) end
    return n
end
local function watchGunValue(nv)
    if state.watched[nv] then return end
    state.watched[nv]=nv.Value
    local tbl = (nv.Name=="reload_speed") and state.reloadOrig or state.fireOrig
    tbl[nv]=nv.Value
    bind(nv.Changed, function(v)
        local mode,val,mult
        if nv.Name=="reload_speed" then mode,val,mult = CONFIG.reloadMode, CONFIG.reloadInstant, CONFIG.reloadMult
        else mode,val,mult = CONFIG.fireMode, CONFIG.fireInstant, CONFIG.fireMult end
        if mode=="instant" then if v~=val then nv.Value=val; state.zeroWrites=state.zeroWrites+1 end
        elseif mode=="multi" then local o=tbl[nv] or v; if v~=o*mult then nv.Value=o*mult; state.zeroWrites=state.zeroWrites+1 end end
    end)
end
local function scanGunValues()
    local n=0
    local function visit(root)
        if not root then return end
        for _,d in ipairs(root:GetDescendants()) do if d:IsA("NumberValue") and (d.Name=="reload_speed" or d.Name=="firerate") then watchGunValue(d); n=n+1 end end
    end
    visit(Workspace:FindFirstChild("Viewmodels")); visit(LP:FindFirstChild("Items"))
    for _,plr in ipairs(Players:GetPlayers()) do visit(plr:FindFirstChild("Items")) end
    return n
end
local function applyGunValues()
    for nv in pairs(state.watched) do
        if nv.Parent then
            local tbl,mode,val,mult
            if nv.Name=="reload_speed" then tbl,mode,val,mult = state.reloadOrig, CONFIG.reloadMode, CONFIG.reloadInstant, CONFIG.reloadMult
            elseif nv.Name=="firerate" then tbl,mode,val,mult = state.fireOrig, CONFIG.fireMode, CONFIG.fireInstant, CONFIG.fireMult end
            if tbl then
                if mode=="instant" then if nv.Value~=val then nv.Value=val; state.zeroWrites=state.zeroWrites+1 end
                elseif mode=="multi" then local o=tbl[nv] or nv.Value; tbl[nv]=o; if nv.Value~=o*mult then nv.Value=o*mult; state.zeroWrites=state.zeroWrites+1 end end
            end
        end
    end
end
local function getCurrentGunConfig()
    local vm=Workspace:FindFirstChild("Viewmodels"); local lv=vm and vm:FindFirstChild("LocalViewmodel"); if not lv then return nil end
    for _,d in ipairs(lv:GetDescendants()) do if d:IsA("Configuration") and d.Name=="Gun" then return d end end
end
local function fireReload()
    local gun = getCurrentGunConfig(); if not gun then return false end
    local lb = gun:FindFirstChild("load_bullet")
    if lb and lb:IsA("RemoteEvent") then pcall(function() lb:FireServer() end); state.reloadFires=state.reloadFires+1; state.lastReload=os.clock(); return true end
    local r = gun:FindFirstChild("reload")
    if r and r:IsA("RemoteEvent") then pcall(function() r:FireServer() end); state.reloadFires=state.reloadFires+1; state.lastReload=os.clock(); return true end
    return false
end
local function startSpam()
    if INSTANCE.spamConn then pcall(function() INSTANCE.spamConn:Disconnect() end); INSTANCE.spamConn=nil end
    if not (CONFIG.spamReload or CONFIG.autoReload) then return end
    INSTANCE.spamConn = RunService.Heartbeat:Connect(function()
        local now = os.clock()
        if CONFIG.spamReload and now-state.lastReload >= CONFIG.spamReloadMs/1000 then fireReload() end
        if CONFIG.autoReload and now-state.lastReload >= CONFIG.autoReloadMs/1000 then fireReload() end
    end)
end
setProgress(55, "helpers ready")

-- Actor V5
setProgress(60, "installing actor")
local ACTOR_V5 = [==[
local W = workspace
local P = game.Players
local LP = P.LocalPlayer
W:SetAttribute("_Op1ActorV5Status", "init")
local okG, G = pcall(require, game.ReplicatedStorage.Modules.Items.Item.Gun)
if not okG or type(G) ~= "table" or not G.send_shoot then W:SetAttribute("_Op1ActorV5Status", "no_gun_module"); return end
local U = game:GetService("UserInputService")
local C = W.CurrentCamera
local D = debug
local original_send = G.send_shoot
local R = nil
for i = 1, 20 do
    local ok, val = pcall(D.getupvalue, original_send, i)
    if ok and type(val) == "table" and type(val.validate_position) == "function" then R = val; break end
end
if not R then W:SetAttribute("_Op1ActorV5Status", "no_validate_table"); return end
local UV = D.setupvalue
local IS_MOBILE = U.TouchEnabled and not U.KeyboardEnabled
local FAKE_PATTERNS = { "decoy", "fake", "trap", "bait", "honeypot", "anticheat", "phantom", "hologram" }
local function getTeamId(plr)
    if not plr then return nil end
    if plr.Team then return "Team:" .. plr.Team.Name end
    local tc = plr.TeamColor
    if tc and tc.Number ~= 194 then return "Color:" .. tc.Number end
    for _, a in ipairs({"Team","TeamId","team","teamId","TeamName"}) do
        local v = plr:GetAttribute(a); if v ~= nil then return "PAttr:" .. a .. ":" .. tostring(v) end
    end
    local char = plr.Character
    if char then
        for _, a in ipairs({"Team","TeamId","team","teamId","TeamName"}) do
            local v = char:GetAttribute(a); if v ~= nil then return "CAttr:" .. a .. ":" .. tostring(v) end
        end
        for _, d in ipairs(char:GetDescendants()) do
            if d:IsA("Highlight") then
                local c = d.FillColor
                if c.R > c.G and c.R > c.B and c.R > 0.3 then return "HL:Red" end
                if c.B > c.R and c.B > c.G and c.B > 0.3 then return "HL:Blue" end
            end
        end
    end
    return nil
end
local function findPlayerForModel(vm)
    local plr = P:FindFirstChild(vm.Name); if plr then return plr end
    for _, p in ipairs(P:GetPlayers()) do if p.Name == vm.Name then return p end end
    for _, p in ipairs(P:GetPlayers()) do if p.Name:len() >= 3 and vm.Name:find(p.Name) then return p end end
    return nil
end
local function isEnemy(vm)
    if not vm then return false end
    local lname = vm.Name:lower()
    for _, pat in ipairs(FAKE_PATTERNS) do if lname:find(pat) then return false end end
    if W:GetAttribute("_Op1SilentTeamCheck") == false then return true end
    local friend = W:GetAttribute("_Op1Friend_" .. vm.Name)
    if friend == true then return false end
    if friend == false then return true end
    local plr = findPlayerForModel(vm)
    if not plr then return true end
    if plr == LP then return false end
    local a = getTeamId(LP); local b = getTeamId(plr)
    if a and b then return a ~= b end
    return true
end
local function collectEnemies()
    local out = {}
    local V = W:FindFirstChild("Viewmodels"); if not V then return out end
    local lpName = LP.Name:lower(); local seen = {}
    for _, x in ipairs(V:GetDescendants()) do
        if x:IsA("Model") and not seen[x] then
            local nm = x.Name:lower()
            if not nm:find("local") and not nm:find(lpName) then
                local h = x:FindFirstChild("head") or x:FindFirstChild("Head") or x:FindFirstChild("Root")
                if h and h:IsA("BasePart") and isEnemy(x) then
                    seen[x] = true
                    table.insert(out, {model = x, part = h})
                end
            end
        end
    end
    return out
end
local function getFovAnchor()
    if IS_MOBILE then local vp = C.ViewportSize; return Vector2.new(vp.X/2, vp.Y/2) end
    local m = U:GetMouseLocation()
    if m.X <= 0 and m.Y <= 0 then local vp = C.ViewportSize; return Vector2.new(vp.X/2, vp.Y/2) end
    return m
end
local function recordShot(toPos)
    if not toPos then return end
    local from = C.CFrame.Position + C.CFrame.LookVector * 3
    W:SetAttribute("_Op1ShotFrom", from); W:SetAttribute("_Op1ShotTo", toPos); W:SetAttribute("_Op1ShotTime", os.clock())
end
UV(original_send, 1, setmetatable({}, {
    __index = function(_, k)
        if k ~= "validate_position" then return R[k] end
        return function(o, t, r)
            if W:GetAttribute("_Op1SilentEnabled") == false then return R.validate_position(o, t, r) end
            local fovPx = W:GetAttribute("_Op1SilentFov"); if type(fovPx) ~= "number" or fovPx < 1 then fovPx = 250 end
            local anchor = getFovAnchor(); local c, b = nil, math.huge
            for _, e in ipairs(collectEnemies()) do
                local sp = C:WorldToViewportPoint(e.part.Position)
                if sp.Z > 0 then
                    local dx, dy = sp.X - anchor.X, sp.Y - anchor.Y
                    local d = math.sqrt(dx*dx + dy*dy)
                    if d <= fovPx and d < b then b, c = d, e.part.Position end
                end
            end
            if c then
                local cf = D.getstack(2, 3)
                if typeof(cf) == "CFrame" then D.setstack(2, 5, CFrame.lookAt(cf.Position, c)) end
                recordShot(c)
            end
            return R.validate_position(o, t, r)
        end
    end
}))
local function fireMult()
    local n = W:GetAttribute("_Op1FireRateMult"); if type(n) ~= "number" or n < 1 then n = 1 end; if n > 20 then n = 20 end
    return math.floor(n)
end
local function fallbackTrail()
    local lastT = W:GetAttribute("_Op1ShotTime") or 0; if os.clock() - lastT < 0.05 then return end
    local origin = C.CFrame.Position + C.CFrame.LookVector * 3
    local rp = RaycastParams.new(); rp.FilterType = Enum.RaycastFilterType.Exclude
    local ign = {C}; if LP.Character then ign[#ign+1] = LP.Character end
    local V = W:FindFirstChild("Viewmodels")
    if V then for _, ch in ipairs(V:GetChildren()) do local cnm = ch.Name:lower(); if cnm:find("local") or ch.Name == LP.Name then ign[#ign+1] = ch end end end
    rp.FilterDescendantsInstances = ign
    local res = W:Raycast(origin, C.CFrame.LookVector * 500, rp)
    local hit = res and res.Position or (origin + C.CFrame.LookVector * 500)
    recordShot(hit)
end
G.send_shoot = function(...)
    local n = fireMult(); local args = table.pack(...)
    pcall(fallbackTrail)
    local first = table.pack(original_send(table.unpack(args, 1, args.n)))
    for i = 2, n do pcall(original_send, table.unpack(args, 1, args.n)) end
    return table.unpack(first, 1, first.n)
end
W:SetAttribute("_Op1ActorV5Status", "ok")
]==]

local function installActorSilent()
    if type(run_on_actor) ~= "function" then return false, "run_on_actor unavailable" end
    if type(getactors) ~= "function" then return false, "getactors unavailable" end
    local actors = getactors(); if not actors or #actors == 0 then return false, "no actors" end
    INSTANCE.actorHook = false; syncSilentAttrs()
    pcall(function() workspace:SetAttribute("_Op1ActorV5Status", "pending") end)
    local ok, err = pcall(run_on_actor, actors[1], ACTOR_V5)
    if not ok then
        pcall(function() workspace:SetAttribute("_Op1ActorV5Status", "exec_fail: "..tostring(err)) end)
        return false, "actor exec: " .. tostring(err)
    end
    INSTANCE.actorHook = true; state.actorVersion = 5
    task.wait(0.1)
    local status = workspace:GetAttribute("_Op1ActorV5Status")
    return true, "actor v5 installed (status="..tostring(status)..")"
end

-- =========================================================
-- GrapplingHook override (step_render = fly / input_render = speed)
-- =========================================================
setProgress(62, "grapple setup")
local function installGrappleHook()
    local ok, mod = pcall(require, ReplicatedStorage.Modules.Items.Item.Utility.GrapplingHook)
    if not ok or type(mod) ~= "table" then return false, "require failed: " .. tostring(mod) end
    if not INSTANCE.ghOrigStep then INSTANCE.ghOrigStep = mod.step_render end
    if not INSTANCE.ghOrigInput then INSTANCE.ghOrigInput = mod.input_render end
    INSTANCE.ghClass = mod
    local origStep = INSTANCE.ghOrigStep
    local origInput = INSTANCE.ghOrigInput

    mod.step_render = function(self, dt)
        if not CONFIG.ghFlyEnabled then
            if origStep then return origStep(self, dt) end
            return
        end
        if not self or not self.states or not self.states.rappeling or not self.states.rappeling:get() then
            if origStep then return origStep(self, dt) end
            return
        end
        local owner = self.owner
        if not owner then return end
        local char = owner.instance
        if not char then return end
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return end
        if not self.move_position or not self.move_position.Parent then return end
        local cam = Workspace.CurrentCamera
        local dir
        if CONFIG.ghFlyUseCamera and cam then dir = cam.CFrame.LookVector
        else dir = root.CFrame.LookVector end
        dir = Vector3.new(dir.X, dir.Y + (CONFIG.ghFlyVerticalBoost or 0), dir.Z)
        if dir.Magnitude < 0.01 then return end
        dir = dir.Unit
        local step = CONFIG.ghFlySpeed * dt
        local newPos = self.move_position.Position + dir * step
        pcall(function() self.move_position.Position = newPos end)
        pcall(function() self.states.hook:set(CFrame.new(newPos)) end)
        state.ghFires = state.ghFires + 1
    end

    mod.input_render = function(self, owner, dt, up, right)
        if not origInput then return end
        if not CONFIG.ghSpeedMult or CONFIG.ghSpeedMult <= 1 then
            return origInput(self, owner, dt, up, right)
        end
        return origInput(self, owner, dt, up * CONFIG.ghSpeedMult, right * CONFIG.ghSpeedMult)
    end

    INSTANCE.ghHook = true
    return true, "gh installed"
end

local function restoreGrappleHook()
    if INSTANCE.ghClass then
        if INSTANCE.ghOrigStep then pcall(function() INSTANCE.ghClass.step_render = INSTANCE.ghOrigStep end) end
        if INSTANCE.ghOrigInput then pcall(function() INSTANCE.ghClass.input_render = INSTANCE.ghOrigInput end) end
    end
    INSTANCE.ghHook = false
end
INSTANCE.ghRestore = restoreGrappleHook

local ghOk, ghMsg = installGrappleHook()
log("GH", tostring(ghMsg))
-- =========================================================
-- Bullet Trail
-- =========================================================
local lastTrailTime = 0
local function spawnBulletTrail(from, to)
    if not CONFIG.trailEnabled then return end
    local delta = to - from; local dist = delta.Magnitude
    if dist < 2 then return end
    if dist > CONFIG.trailMaxDist then to = from + delta.Unit * CONFIG.trailMaxDist; dist = CONFIG.trailMaxDist end
    local mid = from + (to - from) * 0.5
    local part = Instance.new("Part")
    part.Name = "_Op1Trail"; part.Anchored = true; part.CanCollide = false; part.CanQuery = false; part.CanTouch = false; part.Massless = true
    part.Material = Enum.Material.Neon; part.Color = CONFIG.trailColor
    part.Size = Vector3.new(CONFIG.trailThickness, CONFIG.trailThickness, dist)
    part.CFrame = CFrame.lookAt(mid, to); part.Transparency = 0.1; part.Parent = Workspace.CurrentCamera
    local steps = 8
    task.spawn(function()
        for i = 1, steps do
            if not part.Parent then return end
            part.Transparency = 0.1 + (i / steps) * 0.9
            task.wait(CONFIG.trailFadeTime / steps)
        end
        pcall(function() part:Destroy() end)
    end)
end
bind(RunService.Heartbeat, function()
    if not CONFIG.trailEnabled then return end
    local t = Workspace:GetAttribute("_Op1ShotTime")
    if type(t) ~= "number" or t == lastTrailTime then return end
    lastTrailTime = t
    local from = Workspace:GetAttribute("_Op1ShotFrom"); local to = Workspace:GetAttribute("_Op1ShotTo")
    if typeof(from) == "Vector3" and typeof(to) == "Vector3" then spawnBulletTrail(from, to) end
end)
setProgress(65, "trail ready")

-- =========================================================
-- ESP
-- =========================================================
setProgress(70, "esp")
local function isLocalViewmodel(name) return name=="LocalViewmodel" or name:lower():find("local") end
local function clearVmESPFor(vmModel)
    for _,tbl in ipairs({state.vmHighlights,state.vmBillboards,state.vmBoxes}) do
        if tbl[vmModel] then pcall(function() tbl[vmModel]:Destroy() end); tbl[vmModel]=nil end
    end
end
local function clearAllVmESP()
    for vm in pairs(state.vmHighlights) do clearVmESPFor(vm) end
    for vm in pairs(state.vmBillboards) do clearVmESPFor(vm) end
    for vm in pairs(state.vmBoxes) do clearVmESPFor(vm) end
    state.espCount=0; state.visibleTargets=0
end
local function ensureVmHighlight(vmModel, color, fillT, outlineT)
    local hl = state.vmHighlights[vmModel]
    if not hl or not hl.Parent then
        hl = Instance.new("Highlight")
        hl.Name = "_vmHL_" .. vmModel.Name
        hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        hl.Parent = ensureHLContainer()
        state.vmHighlights[vmModel] = hl
    end
    hl.Adornee = vmModel; hl.FillColor = color; hl.OutlineColor = color
    hl.FillTransparency = fillT; hl.OutlineTransparency = outlineT
    hl.Enabled = CONFIG.espEnabled
end
local function ensureVmBillboard(vmModel, head, dist, color)
    local bb = state.vmBillboards[vmModel]
    if not bb or not bb.Parent then
        bb = Instance.new("BillboardGui")
        bb.Name = "_vmBB_" .. vmModel.Name
        bb.Size = UDim2.new(0, 200, 0, 40); bb.StudsOffset = Vector3.new(0, 1.5, 0)
        bb.AlwaysOnTop = true; bb.LightInfluence = 0
        bb.Adornee = head; bb.Parent = Camera
        state.vmBillboards[vmModel] = bb
        for i, nm in ipairs({"name","dist"}) do
            local lbl = Instance.new("TextLabel")
            lbl.Name = nm; lbl.Size = UDim2.new(1, 0, 0, 18)
            lbl.Position = UDim2.new(0, 0, 0, (i-1) * 18)
            lbl.BackgroundTransparency = 1
            lbl.Font = i == 1 and Enum.Font.GothamBold or Enum.Font.Gotham
            lbl.TextColor3 = color
            lbl.TextStrokeTransparency = i == 1 and 0 or 0.4
            lbl.TextSize = i == 1 and CONFIG.espTextSize or 12
            lbl.Parent = bb
        end
    end
    bb.Adornee = head; bb.Enabled = true
    local nameLbl = bb:FindFirstChild("name"); local distLbl = bb:FindFirstChild("dist")
    if nameLbl then nameLbl.Visible = CONFIG.espName; nameLbl.Text = vmModel.Name; nameLbl.TextColor3 = color end
    if distLbl then distLbl.Visible = CONFIG.espDistance; distLbl.Text = ("[%dm]"):format(math.floor(dist)); distLbl.TextColor3 = color end
end
local function ensureVmBox(vmModel, head, color)
    local box = state.vmBoxes[vmModel]
    if not box or not box.Parent then
        box = Instance.new("BoxHandleAdornment")
        box.AlwaysOnTop = true; box.ZIndex = 5
        box.Name = "_vmBox_" .. vmModel.Name
        box.Adornee = head; box.Parent = Camera
        state.vmBoxes[vmModel] = box
    end
    box.Adornee = head; box.Size = Vector3.new(3, 6, 2)
    box.Color3 = color; box.Transparency = CONFIG.espBoxTransparency; box.Visible = true
end
local VM_STATE = setmetatable({}, {__mode = "k"})
local function renderViewmodelsESP()
    if not CONFIG.espEnabled then clearAllVmESP(); return end
    local V = Workspace:FindFirstChild("Viewmodels")
    if not V then state.espCount = 0; return end
    local present, count, visibleCount = {}, 0, 0
    local lpName = LP.Name:lower()
    local now = os.clock()
    for _, vm in ipairs(V:GetChildren()) do
        if vm:IsA("Model") then
            local nm = vm.Name:lower()
            if not nm:find("local") and not nm:find(lpName) and isRealEnemyModel(vm) then
                local enemyOk = true
                if CONFIG.silentTeamCheck then
                    local friend = workspace:GetAttribute("_Op1Friend_" .. vm.Name)
                    if friend == true then enemyOk = false end
                end
                if enemyOk then
                    present[vm] = true; count = count + 1
                    local head = vm:FindFirstChild("head") or vm:FindFirstChild("Head") or vm:FindFirstChild("Root")
                    local visible = true
                    if CONFIG.espWallCheck and head then visible = isVisibleMulti(vm) end
                    local vs = VM_STATE[vm]
                    if not vs then vs = {lastVisible = 0}; VM_STATE[vm] = vs end
                    if visible then vs.lastVisible = now end
                    local effVisible = visible or (now - vs.lastVisible < 0.2)
                    local color, fillT, outlineT, showIt
                    if CONFIG.espWallCheck then
                        if effVisible then
                            if visible then visibleCount = visibleCount + 1 end
                            color = CONFIG.espVisibleColor; fillT = CONFIG.espFillTransparency; outlineT = CONFIG.espOutlineTransparency; showIt = true
                        else
                            if CONFIG.espShowHidden then
                                color = CONFIG.espHiddenColor; fillT = CONFIG.espHiddenFillTransparency; outlineT = CONFIG.espHiddenOutlineTransparency; showIt = true
                            else showIt = false end
                        end
                    else
                        color = CONFIG.espVisibleColor; fillT = CONFIG.espFillTransparency; outlineT = CONFIG.espOutlineTransparency; showIt = true
                        if visible then visibleCount = visibleCount + 1 end
                    end
                    if showIt then
                        if CONFIG.espHighlight then ensureVmHighlight(vm, color, fillT, outlineT) end
                        if head and head:IsA("BasePart") then
                            local dist = (head.Position - Camera.CFrame.Position).Magnitude
                            if dist <= CONFIG.espMaxDist then
                                if CONFIG.esp3DBox then ensureVmBox(vm, head, color)
                                elseif state.vmBoxes[vm] then pcall(function() state.vmBoxes[vm]:Destroy() end); state.vmBoxes[vm] = nil end
                                if CONFIG.espName or CONFIG.espDistance then ensureVmBillboard(vm, head, dist, color) end
                            end
                        end
                    else
                        local hl = state.vmHighlights[vm]; if hl then hl.Enabled = false end
                        local bb = state.vmBillboards[vm]; if bb then bb.Enabled = false end
                        local box = state.vmBoxes[vm]; if box then box.Visible = false end
                    end
                end
            end
        end
    end
    for vm in pairs(state.vmHighlights) do if not present[vm] then clearVmESPFor(vm) end end
    for vm in pairs(state.vmBillboards) do if not present[vm] then clearVmESPFor(vm) end end
    for vm in pairs(state.vmBoxes) do if not present[vm] then clearVmESPFor(vm) end end
    state.espCount = count; state.visibleTargets = visibleCount
end

-- =========================================================
-- Aimbot / Trigger / Visuals / Movement
-- =========================================================
local function findAimTarget(fovDeg, maxDist, teamCheck, partName)
    local best, bestScore = nil, math.huge; local radius = fovRadius(fovDeg)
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
                                if not CONFIG.aimWallCheck or isVisible(part) then
                                    local score = sd+wd*0.01
                                    if score<bestScore then best={player=plr,part=part}; bestScore=score end
                                end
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
    if t then state.currentTarget=t; local goal=CFrame.new(Camera.CFrame.Position,t.part.Position); Camera.CFrame=Camera.CFrame:Lerp(goal,1-CONFIG.aimSmooth); state.aimCount=state.aimCount+1
    else state.currentTarget=nil end
end
local function triggerStep()
    if not CONFIG.triggerEnabled then return end
    if os.clock()-state.lastTrigger < CONFIG.triggerDelayMs/1000 then return end
    local t = findAimTarget(CONFIG.triggerFov, CONFIG.aimMaxDist, true, "collision")
    if t then
        state.lastTrigger=os.clock(); state.triggerCount=state.triggerCount+1
        local vp=Camera.ViewportSize
        pcall(function() VirtualInputManager:SendMouseButtonEvent(vp.X/2,vp.Y/2,0,true,game,0); task.wait(0.005); VirtualInputManager:SendMouseButtonEvent(vp.X/2,vp.Y/2,0,false,game,0) end)
    end
end
local function applyVisuals()
    if CONFIG.fullbright then
        Lighting.Ambient=Color3.fromRGB(180,180,180); Lighting.OutdoorAmbient=Color3.fromRGB(180,180,180); Lighting.Brightness=3
    end
end
local MoveState = { speedEnabled=false, speedValue=32, jumpEnabled=false, jumpValue=50, useJumpHeight=false, infJumpEnabled=false, applyConn=nil }
local function moveGetHum() local c=LP.Character; return c and c:FindFirstChildOfClass("Humanoid") end
local function applyMovementValues()
    local hum=moveGetHum(); if not hum then return end
    if MoveState.speedEnabled then hum.WalkSpeed=MoveState.speedValue end
    if MoveState.jumpEnabled then
        if MoveState.useJumpHeight then pcall(function() hum.UseJumpPower=false; hum.JumpHeight=MoveState.jumpValue end)
        else pcall(function() hum.UseJumpPower=true; hum.JumpPower=MoveState.jumpValue end) end
    end
end
local function startMovementApply()
    if MoveState.applyConn then pcall(function() MoveState.applyConn:Disconnect() end); MoveState.applyConn=nil end
    if not (MoveState.speedEnabled or MoveState.jumpEnabled) then return end
    MoveState.applyConn = RunService.Heartbeat:Connect(function()
        local hum=moveGetHum(); if not hum then return end
        if MoveState.speedEnabled and math.abs(hum.WalkSpeed-MoveState.speedValue)>0.01 then hum.WalkSpeed=MoveState.speedValue end
        if MoveState.jumpEnabled then
            if MoveState.useJumpHeight then if hum.UseJumpPower then hum.UseJumpPower=false end; if math.abs(hum.JumpHeight-MoveState.jumpValue)>0.01 then hum.JumpHeight=MoveState.jumpValue end
            else if not hum.UseJumpPower then hum.UseJumpPower=true end; if math.abs(hum.JumpPower-MoveState.jumpValue)>0.01 then hum.JumpPower=MoveState.jumpValue end end
        end
    end)
end
bind(UserInputService.JumpRequest, function()
    if not MoveState.infJumpEnabled then return end
    local hum=moveGetHum(); if not hum then return end
    pcall(function() hum:ChangeState(Enum.HumanoidStateType.Jumping) end)
end)
bind(LP.CharacterAdded, function() task.wait(0.6); pcall(applyMovementValues); pcall(startMovementApply) end)

-- =========================================================
-- Hitsound
-- =========================================================
setProgress(76, "hitsound")
local hitsoundBound = INSTANCE.hitsoundBound
local HIT_REMOTE_NAMES = { hit=true, damage=true, confirm=true, hitmark=true, hitmarker=true, register=true, onhit=true, hitconfirmed=true, dealt=true, takedamage=true, damageconfirm=true }
local function isHitRemoteName(name)
    local lname = name:lower()
    if HIT_REMOTE_NAMES[lname] then return true end
    if lname:find("hit") or lname:find("damage") or lname:find("confirm") then return true end
    return false
end
local function getHitRemotes()
    local out, seen = {}, {}
    local function addRemote(d)
        if not d or seen[d] then return end
        if d:IsA("RemoteEvent") and isHitRemoteName(d.Name) then seen[d] = true; out[#out+1] = d end
    end
    local lpItems = LP:FindFirstChild("Items")
    if lpItems then for _, d in ipairs(lpItems:GetDescendants()) do addRemote(d) end end
    local vm = Workspace:FindFirstChild("Viewmodels")
    local lv = vm and vm:FindFirstChild("LocalViewmodel")
    if lv then for _, d in ipairs(lv:GetDescendants()) do addRemote(d) end end
    local gun = getCurrentGunConfig()
    if gun then for _, d in ipairs(gun:GetDescendants()) do addRemote(d) end end
    local rsMods = ReplicatedStorage:FindFirstChild("Modules")
    if rsMods then
        local items = rsMods:FindFirstChild("Items")
        if items then for _, d in ipairs(items:GetDescendants()) do
            if d:IsA("RemoteEvent") and isHitRemoteName(d.Name) then
                local path = d:GetFullName():lower()
                if path:find("gun") or path:find("weapon") or path:find("shot") or path:find("bullet") or path:find("utility") then addRemote(d) end
            end
        end end
    end
    return out
end
local function playHitSound()
    if not CONFIG.hitsoundEnabled then return end
    local s = Instance.new("Sound")
    s.SoundId = CONFIG.hitsoundId; s.Volume = CONFIG.hitsoundVolume; s.Parent = SoundService
    s:Play()
    task.delay(2, function() if s then pcall(function() s:Destroy() end) end end)
end
local function bindOneHitRemote(r)
    if not r or hitsoundBound[r] then return end
    hitsoundBound[r] = true
    bind(r.OnClientEvent, function()
        local now = os.clock()
        if now - (INSTANCE._lastHitSound or 0) < CONFIG.hitsoundThrottleMs/1000 then return end
        INSTANCE._lastHitSound = now; playHitSound()
    end)
end
local function bindHitsound() for _, r in ipairs(getHitRemotes()) do bindOneHitRemote(r) end end
local function rebindHitsoundOnTargets()
    bindHitsound()
    local lpItems = LP:FindFirstChild("Items")
    if lpItems and not INSTANCE._itemsWatch then
        INSTANCE._itemsWatch = bind(lpItems.DescendantAdded, function(d)
            if d:IsA("RemoteEvent") and isHitRemoteName(d.Name) then bindOneHitRemote(d) end
        end)
    end
    local vm = Workspace:FindFirstChild("Viewmodels")
    local lv = vm and vm:FindFirstChild("LocalViewmodel")
    if lv and not INSTANCE._lvWatch then
        INSTANCE._lvWatch = bind(lv.DescendantAdded, function(d)
            if d:IsA("RemoteEvent") and isHitRemoteName(d.Name) then bindOneHitRemote(d) end
        end)
    end
end
rebindHitsoundOnTargets(); bindHitsound()
bind(LP.CharacterAdded, function() task.wait(1); rebindHitsoundOnTargets() end)
task.spawn(function() while not Library.Unloaded do task.wait(3); pcall(bindHitsound) end end)

-- =========================================================
-- Weapon Skin / FOV Lock / Long Neck
-- =========================================================
local function applyWeaponMaterial()
    if not CONFIG.weaponMaterialEnabled then return end
    local vm = Workspace:FindFirstChild("Viewmodels")
    local lv = vm and vm:FindFirstChild("LocalViewmodel")
    if not lv then return end
    for _, d in ipairs(lv:GetDescendants()) do
        if d:IsA("BasePart") then
            if INSTANCE.wmOrig[d] == nil then INSTANCE.wmOrig[d] = { mat = d.Material, color = d.Color } end
            pcall(function() d.Material = CONFIG.weaponMaterial; d.Color = CONFIG.weaponColor end)
        end
    end
end
local function restoreWeaponMaterial()
    for part, o in pairs(INSTANCE.wmOrig) do
        if part and part.Parent then pcall(function() part.Material = o.mat; part.Color = o.color end) end
    end
    table.clear(INSTANCE.wmOrig)
end
bind(LP.CharacterAdded, function() task.wait(1); applyWeaponMaterial() end)

local function applyFovLock()
    if not CONFIG.fovLockEnabled then return end
    local cam = Workspace.CurrentCamera
    if cam and math.abs(cam.FieldOfView - CONFIG.fovLockValue) > 0.01 then cam.FieldOfView = CONFIG.fovLockValue end
end
bind(RunService.Heartbeat, applyFovLock)

local function lnRestorePart(part)
    local o = INSTANCE.lnOrig[part]; if not o then return end
    if part and part.Parent then pcall(function() part.Size = o.size; part.CFrame = o.cframe; part.Anchored = o.anchored end) end
    INSTANCE.lnOrig[part] = nil
end
local function lnRestoreAll() for part in pairs(INSTANCE.lnOrig) do lnRestorePart(part) end end
local function lnApplyOne(part)
    if not part or not part.Parent then return end
    if INSTANCE.lnOrig[part] == nil then
        INSTANCE.lnOrig[part] = { size = part.Size, cframe = part.CFrame, anchored = part.Anchored }
    end
    local o = INSTANCE.lnOrig[part]; local baseSize = o.size; local baseCF = o.cframe
    local h = CONFIG.longNeckHeight; local mode = CONFIG.longNeckMode
    if mode == "stretch" then
        local newSize = Vector3.new(baseSize.X, baseSize.Y + h, baseSize.Z)
        pcall(function() part.Size = newSize; part.CFrame = baseCF * CFrame.new(0, h/2, 0) end)
    elseif mode == "lift" then pcall(function() part.CFrame = baseCF * CFrame.new(0, h, 0) end)
    elseif mode == "lower" then pcall(function() part.CFrame = baseCF * CFrame.new(0, -h, 0) end)
    elseif mode == "squash" then
        local newSize = Vector3.new(baseSize.X, baseSize.Y * 0.4, baseSize.Z)
        pcall(function() part.Size = newSize; part.CFrame = baseCF * CFrame.new(0, (baseSize.Y - newSize.Y)/2 + h, 0) end)
    end
end
local function lnApplyAll() if not CONFIG.longNeckEnabled then return end; for _, part in ipairs(findCollisionParts()) do lnApplyOne(part) end end
local lnConn = nil
local function lnStartLoop()
    if lnConn then pcall(function() lnConn:Disconnect() end); lnConn = nil end
    lnConn = RunService.Heartbeat:Connect(function()
        if not CONFIG.longNeckEnabled then return end
        lnApplyAll()
    end)
end
bind(LP.CharacterAdded, function() task.wait(0.8); if CONFIG.longNeckEnabled then table.clear(INSTANCE.lnOrig); lnApplyAll() end end)

-- =========================================================
-- UI
-- =========================================================
setProgress(85, "building ui")
local okW, Window = pcall(function()
    return Library:CreateWindow({ Title="Op1 Complete", Footer="ANON v13 · grapple fly", Icon=95816097006870, NotifySide="Right", ShowCustomCursor=not IS_MOBILE, Resizable=false })
end)
if not okW or not Window then
    if LoadStatus then LoadStatus.Text = "UI build FAILED"; LoadStatus.TextColor3 = Color3.fromRGB(255,80,80) end
    warn("[Op1C] CreateWindow failed"); return
end
INSTANCE.Window = Window
local Tabs = {
    Combat=Window:AddTab("Combat","crosshair"), ESP=Window:AddTab("ESP (Viewmodel)","eye"), Weapon=Window:AddTab("Weapon","target"),
    Movement=Window:AddTab("Movement","move"), LongNeck=Window:AddTab("Long Neck","arrow-up"),
    Grapple=Window:AddTab("Grapple","anchor"),
    NoClip=Window:AddTab("NoClip","ghost"),
    AntiFX=Window:AddTab("Anti-FX","sun"), AntiLag=Window:AddTab("Anti-Lag","zap-off"),
    Debug=Window:AddTab("Debug","terminal"), ["UI Settings"]=Window:AddTab("UI Settings","settings"),
}
local uiRefs = {}
local function updateLabels()
    if uiRefs.target then uiRefs.target:SetText("Target: "..(state.currentTarget and state.currentTarget.player.Name or "-")) end
    if uiRefs.aims then uiRefs.aims:SetText("Aim ticks: "..state.aimCount) end
    if uiRefs.trigs then uiRefs.trigs:SetText("Triggers: "..state.triggerCount) end
    if uiRefs.sActor then
        local st = workspace:GetAttribute("_Op1ActorV5Status")
        uiRefs.sActor:SetText(("Actor v%d: %s [%s]"):format(state.actorVersion, INSTANCE.actorHook and "hook" or "off", tostring(st or "?")))
    end
    if uiRefs.sFov then uiRefs.sFov:SetText("Silent FOV: "..CONFIG.silentFov.."px") end
    if uiRefs.wb then uiRefs.wb:SetText("Wallbang: "..tostring(CONFIG.wallbangEnabled)) end
    if uiRefs.fr then uiRefs.fr:SetText("Fire rate: "..(CONFIG.fireRateEnabled and (CONFIG.fireRateMult.."x") or "off")) end
    if uiRefs.esp then uiRefs.esp:SetText(("Viewmodels: %d | visible: %d"):format(state.espCount, state.visibleTargets)) end
    if uiRefs.writes then uiRefs.writes:SetText("Value writes: "..state.zeroWrites) end
    if uiRefs.reloads then uiRefs.reloads:SetText("Reload fires: "..state.reloadFires) end
    if uiRefs.culled then uiRefs.culled:SetText("Culled: "..state.culledTotal) end
    if uiRefs.noclip then uiRefs.noclip:SetText("NoClip parts: "..state.noClipParts) end
    if uiRefs.lagMesh then uiRefs.lagMesh:SetText("Mesh perf: "..state.lagMesh) end
    if uiRefs.lagParts then uiRefs.lagParts:SetText("Shadows off: "..state.lagParts) end
    if uiRefs.lagParticles then uiRefs.lagParticles:SetText("Particles throttled: "..state.lagParticles) end
    if uiRefs.lagFx then uiRefs.lagFx:SetText("PostFX off: "..state.lagCulled) end
    if uiRefs.lnParts then local n=0; for _ in pairs(INSTANCE.lnOrig) do n=n+1 end; uiRefs.lnParts:SetText("LN parts: "..n) end
    if uiRefs.hsBound then local n=0; for _ in pairs(hitsoundBound) do n=n+1 end; uiRefs.hsBound:SetText("Hit remotes: "..n) end
    if uiRefs.myTeam then uiRefs.myTeam:SetText("My team: "..tostring(workspace:GetAttribute("_Op1MyTeam") or "?")) end
    if uiRefs.ghStatus then uiRefs.ghStatus:SetText("GH hook: "..tostring(INSTANCE.ghHook).." | fires: "..state.ghFires) end
    if uiRefs.ghSpeed then uiRefs.ghSpeed:SetText("GH speed: "..tostring(CONFIG.ghSpeedMult).."x") end
    if uiRefs.ghFly then uiRefs.ghFly:SetText("GH fly: "..tostring(CONFIG.ghFlyEnabled)) end
end

-- Combat
local St = Tabs.Combat:AddGroupbox({Side="Left", Name="Status", IconName="activity"})
uiRefs.target=St:AddLabel("Target: -", false); uiRefs.aims=St:AddLabel("Aim ticks: 0", false); uiRefs.trigs=St:AddLabel("Triggers: 0", false)
uiRefs.sActor=St:AddLabel("Actor: off", false); uiRefs.sFov=St:AddLabel("Silent FOV: 250px", false)
uiRefs.wb=St:AddLabel("Wallbang: false", false); uiRefs.fr=St:AddLabel("Fire rate: off", false)
uiRefs.myTeam=St:AddLabel("My team: ?", false)

local AimG = Tabs.Combat:AddGroupbox({Side="Right", Name="Aimbot", IconName="move"})
AimG:AddToggle("AimEnabled",{Text="Aimbot", Default=CONFIG.aimEnabled, Callback=function(v) CONFIG.aimEnabled=v; state.aimActive=v end})
AimG:AddDropdown("AimPart",{Values={"collision","Head","Torso","Hip"}, Default="collision", Text="部位", Callback=function(v) CONFIG.aimPart=v end})
AimG:AddSlider("AimFov",{Text="Aimbot FOV (deg)", Default=100, Min=10, Max=360, Rounding=0, Suffix="deg", Callback=function(v) CONFIG.aimFov=v end})
AimG:AddSlider("AimSmooth",{Text="スムージング", Default=35, Min=0, Max=100, Rounding=0, Suffix="%", Callback=function(v) CONFIG.aimSmooth=v/100 end})
AimG:AddSlider("AimMaxDist",{Text="最大距離", Default=500, Min=50, Max=3000, Rounding=0, Suffix=" studs", Callback=function(v) CONFIG.aimMaxDist=v end})
AimG:AddToggle("AimTeamChk",{Text="チーム除外", Default=CONFIG.aimTeamCheck, Callback=function(v) CONFIG.aimTeamCheck=v end})
AimG:AddToggle("AimWallCheck",{Text="壁越しエイム無効", Default=CONFIG.aimWallCheck, Callback=function(v) CONFIG.aimWallCheck=v end})
AimG:AddLabel("Aimbot 起動キー"):AddKeyPicker("AimKey",{Default="Q", NoUI=false, Text="Aimbot キー", Mode="Hold", Callback=function(v) state.aimActive=v end})

local SilG = Tabs.Combat:AddGroupbox({Side="Right", Name="Silent Aim (Actor V5)", IconName="crosshair"})
SilG:AddToggle("SilentEnabled",{Text="Silent Aim 有効", Default=CONFIG.silentEnabled, Callback=function(v)
    CONFIG.silentEnabled=v; syncSilentAttrs()
    if v and (not INSTANCE.fovGui or not INSTANCE.fovGui.Parent) then buildFovGui() end
    if INSTANCE.fovGui then INSTANCE.fovGui.Enabled = v and CONFIG.fovVisible end
end})
SilG:AddToggle("SilentTeamCheck",{Text="Team Check（多源検出）", Default=CONFIG.silentTeamCheck, Callback=function(v) CONFIG.silentTeamCheck=v; syncSilentAttrs(); refreshFriendList() end})
SilG:AddSlider("SilentFov",{Text="Silent FOV (px)", Default=250, Min=50, Max=2000, Rounding=0, Suffix="px", Callback=function(v) CONFIG.silentFov=v; syncSilentAttrs() end})
SilG:AddToggle("FovVisible",{Text="FOV 円を表示", Default=CONFIG.fovVisible, Callback=function(v) setFovVisible(v) end})
SilG:AddLabel("FOV 色"):AddColorPicker("FovColor",{Default=CONFIG.fovColor, Title="FOV 円の色", Callback=function(c) CONFIG.fovColor=c end})
SilG:AddDivider()
SilG:AddToggle("WallbangEnabled",{Text="Wallbang（敵のみ貫通）", Default=CONFIG.wallbangEnabled, Callback=function(v) CONFIG.wallbangEnabled=v; syncSilentAttrs() end})
SilG:AddButton({Text="チーム情報リフレッシュ", Func=function() refreshFriendList(); Library:Notify({Title="Team", Description="refreshed · "..tostring(workspace:GetAttribute("_Op1MyTeam") or "?"), Time=3}) end})
SilG:AddButton({Text="Actor V5 インストール", Func=function() local ok,msg=installActorSilent(); Library:Notify({Title="Actor V5", Description=tostring(msg), Time=4}) end})
SilG:AddButton({Text="状態確認", Func=function()
    Library:Notify({Title="Silent", Description=("hook=%s v%d sm=%s wb=%s fov=%s fr=%s tc=%s status=%s team=%s"):format(
        tostring(INSTANCE.actorHook), state.actorVersion,
        tostring(workspace:GetAttribute("_Op1SilentEnabled")),
        tostring(workspace:GetAttribute("_Op1WallbangEnabled")),
        tostring(workspace:GetAttribute("_Op1SilentFov")),
        tostring(workspace:GetAttribute("_Op1FireRateMult")),
        tostring(workspace:GetAttribute("_Op1SilentTeamCheck")),
        tostring(workspace:GetAttribute("_Op1ActorV5Status")),
        tostring(workspace:GetAttribute("_Op1MyTeam"))), Time=5})
end})

local TrigG = Tabs.Combat:AddGroupbox({Side="Left", Name="Triggerbot", IconName="mouse-pointer-click"})
TrigG:AddToggle("TriggerEnabled",{Text="Triggerbot", Default=CONFIG.triggerEnabled, Callback=function(v) CONFIG.triggerEnabled=v end})
TrigG:AddSlider("TriggerFov",{Text="トリガーFOV (deg)", Default=8, Min=1, Max=50, Rounding=0, Suffix="deg", Callback=function(v) CONFIG.triggerFov=v end})
TrigG:AddSlider("TriggerDelay",{Text="遅延", Default=60, Min=0, Max=500, Rounding=0, Suffix="ms", Callback=function(v) CONFIG.triggerDelayMs=v end})

local FovG = Tabs.Combat:AddGroupbox({Side="Left", Name="Camera", IconName="video"})
FovG:AddToggle("FovLockEnabled",{Text="FOV 120 固定", Default=CONFIG.fovLockEnabled, Callback=function(v) CONFIG.fovLockEnabled=v end})
FovG:AddSlider("FovLockValue",{Text="FOV", Default=120, Min=70, Max=120, Rounding=0, Callback=function(v) CONFIG.fovLockValue=v end})

-- ESP
local ESPSt = Tabs.ESP:AddGroupbox({Side="Left", Name="Status", IconName="activity"})
uiRefs.esp=ESPSt:AddLabel("Viewmodels: 0 | visible: 0", false)
ESPSt:AddButton({Text="Viewmodel 一覧をログ", Func=function()
    local V=Workspace:FindFirstChild("Viewmodels"); if not V then print("[Op1C/VM] no Viewmodels"); return end
    for _,vm in ipairs(V:GetDescendants()) do if vm:IsA("Model") then
        local head=vm:FindFirstChild("head") or vm:FindFirstChild("Head") or vm:FindFirstChild("Root")
        local friend = workspace:GetAttribute("_Op1Friend_"..vm.Name)
        print(("[Op1C/VM] %s local=%s real=%s friend=%s head=%s transp=%s"):format(vm.Name,tostring(isLocalViewmodel(vm.Name)),tostring(isRealEnemyModel(vm)),tostring(friend),tostring(head~=nil),tostring(head and head.Transparency)))
    end end
end})
ESPSt:AddButton({Text="全 VM ESP 再構築", Func=function() clearAllVmESP(); Library:Notify({Title="ESP", Description="rebuilt", Time=2}) end})
local ESPMain = Tabs.ESP:AddGroupbox({Side="Right", Name="Main", IconName="eye"})
ESPMain:AddToggle("EspEnabled",{Text="Viewmodel ESP 有効", Default=CONFIG.espEnabled, Callback=function(v) CONFIG.espEnabled=v; if not v then clearAllVmESP() end end})
ESPMain:AddToggle("EspWallCheck",{Text="射線で色分け（可視=赤 / 不可視=緑）", Default=CONFIG.espWallCheck, Callback=function(v) CONFIG.espWallCheck=v end})
ESPMain:AddToggle("EspShowHidden",{Text="不可視も表示", Default=CONFIG.espShowHidden, Callback=function(v) CONFIG.espShowHidden=v end})
ESPMain:AddSlider("EspMaxDist",{Text="最大距離", Default=500, Min=50, Max=3000, Rounding=0, Suffix=" studs", Callback=function(v) CONFIG.espMaxDist=v end})
local ESPElem = Tabs.ESP:AddGroupbox({Side="Left", Name="Elements", IconName="layers"})
ESPElem:AddToggle("EspHighlight",{Text="Highlight", Default=CONFIG.espHighlight, Callback=function(v) CONFIG.espHighlight=v; if not v then for vm,h in pairs(state.vmHighlights) do pcall(function() h:Destroy() end); state.vmHighlights[vm]=nil end end end})
ESPElem:AddToggle("Esp3DBox",{Text="3D Box", Default=CONFIG.esp3DBox, Callback=function(v) CONFIG.esp3DBox=v end})
ESPElem:AddToggle("EspName",{Text="名前", Default=CONFIG.espName, Callback=function(v) CONFIG.espName=v end})
ESPElem:AddToggle("EspDist",{Text="距離", Default=CONFIG.espDistance, Callback=function(v) CONFIG.espDistance=v end})
local ESPStyle = Tabs.ESP:AddGroupbox({Side="Right", Name="Colors", IconName="palette"})
ESPStyle:AddLabel("可視の色（射線あり）"):AddColorPicker("EspVisibleColor",{Default=CONFIG.espVisibleColor, Title="可視の色", Callback=function(c) CONFIG.espVisibleColor=c end})
ESPStyle:AddLabel("不可視の色（射線なし）"):AddColorPicker("EspHiddenColor",{Default=CONFIG.espHiddenColor, Title="不可視の色", Callback=function(c) CONFIG.espHiddenColor=c end})
ESPStyle:AddDivider()
ESPStyle:AddSlider("EspFillTrans",{Text="可視 Fill 透明度", Default=40, Min=0, Max=100, Rounding=0, Suffix="%", Callback=function(v) CONFIG.espFillTransparency=v/100 end})
ESPStyle:AddSlider("EspOutlineTrans",{Text="可視 Outline 透明度", Default=10, Min=0, Max=100, Rounding=0, Suffix="%", Callback=function(v) CONFIG.espOutlineTransparency=v/100 end})
ESPStyle:AddDivider()
ESPStyle:AddSlider("EspHiddenFillTrans",{Text="不可視 Fill 透明度", Default=85, Min=0, Max=100, Rounding=0, Suffix="%", Callback=function(v) CONFIG.espHiddenFillTransparency=v/100 end})
ESPStyle:AddSlider("EspHiddenOutlineTrans",{Text="不可視 Outline 透明度", Default=60, Min=0, Max=100, Rounding=0, Suffix="%", Callback=function(v) CONFIG.espHiddenOutlineTransparency=v/100 end})
ESPStyle:AddDivider()
ESPStyle:AddSlider("EspBoxTrans",{Text="Box 透明度", Default=40, Min=0, Max=90, Rounding=0, Suffix="%", Callback=function(v) CONFIG.espBoxTransparency=v/100 end})
ESPStyle:AddSlider("EspTextSize",{Text="テキストサイズ", Default=14, Min=8, Max=24, Rounding=0, Callback=function(v) CONFIG.espTextSize=v end})

-- Weapon
local WSt = Tabs.Weapon:AddGroupbox({Side="Left", Name="Status", IconName="activity"})
uiRefs.writes=WSt:AddLabel("Value writes: 0", false); uiRefs.reloads=WSt:AddLabel("Reload fires: 0", false)
local WRecoil = Tabs.Weapon:AddGroupbox({Side="Right", Name="Recoil / Spread", IconName="crosshair"})
WRecoil:AddToggle("NoRecoil",{Text="No Recoil", Default=CONFIG.noRecoil, Callback=function(v) CONFIG.noRecoil=v; if v then scanZeroTargets(); for nv in pairs(state.watched) do if nv.Parent and ZERO_NAMES[nv.Name] then nv.Value=0 end end end end})
WRecoil:AddToggle("NoSpread",{Text="No Spread", Default=CONFIG.noSpread, Callback=function(v) CONFIG.noSpread=v; if v then scanZeroTargets(); for nv in pairs(state.watched) do if nv.Parent and nv.Name=="spread" then nv.Value=0 end end end end})
WRecoil:AddButton({Text="ゼロ化即実行", Func=function() scanZeroTargets(); for nv in pairs(state.watched) do if nv.Parent and ZERO_NAMES[nv.Name] then nv.Value=0 end end; Library:Notify({Title="Zero", Description="applied", Time=2}) end})
local FRB = Tabs.Weapon:AddGroupbox({Side="Left", Name="Fire Rate (Actor V5)", IconName="zap"})
FRB:AddToggle("FireRateEnabled",{Text="発射速度倍化", Default=CONFIG.fireRateEnabled, Callback=function(v)
    CONFIG.fireRateEnabled=v; syncSilentAttrs()
    if v and not INSTANCE.actorHook then local ok,msg=installActorSilent(); Library:Notify({Title="FireRate", Description=tostring(msg), Time=3}) end
end})
FRB:AddSlider("FireRateMult",{Text="倍率", Default=3, Min=1, Max=20, Rounding=0, Suffix="x", Callback=function(v) CONFIG.fireRateMult=v; syncSilentAttrs() end})
FRB:AddButton({Text="Actor V5 インストール", Func=function() local ok,msg=installActorSilent(); Library:Notify({Title="Actor V5", Description=tostring(msg), Time=4}) end})
local WRel = Tabs.Weapon:AddGroupbox({Side="Right", Name="Reload / Fire Rate", IconName="refresh-cw"})
WRel:AddDropdown("ReloadMode",{Values={"off","instant","multi"}, Default="off", Text="reload_speed モード", Callback=function(v) CONFIG.reloadMode=v; applyGunValues() end})
WRel:AddDropdown("FireMode",{Values={"off","instant","multi"}, Default="off", Text="firerate モード", Callback=function(v) CONFIG.fireMode=v; applyGunValues() end})
WRel:AddDivider()
WRel:AddToggle("SpamReload",{Text="reload 連射（load_bullet）", Default=CONFIG.spamReload, Callback=function(v) CONFIG.spamReload=v; startSpam() end})
WRel:AddSlider("SpamReloadMs",{Text="連射間隔", Default=100, Min=20, Max=1000, Rounding=0, Suffix="ms", Callback=function(v) CONFIG.spamReloadMs=v end})
WRel:AddToggle("AutoReload",{Text="自動リロード", Default=CONFIG.autoReload, Callback=function(v) CONFIG.autoReload=v; startSpam() end})
WRel:AddButton({Text="今すぐリロード", Func=function() local ok=fireReload(); Library:Notify({Title="Reload", Description=ok and "sent" or "no gun", Time=2}) end})

local HS = Tabs.Weapon:AddGroupbox({Side="Left", Name="Hitsound", IconName="music"})
uiRefs.hsBound=HS:AddLabel("Hit remotes: 0", false)
HS:AddToggle("HitsoundEnabled",{Text="Hitsound", Default=CONFIG.hitsoundEnabled, Callback=function(v) CONFIG.hitsoundEnabled=v end})
HS:AddSlider("HitsoundVolume",{Text="音量", Default=60, Min=0, Max=100, Rounding=0, Suffix="%", Callback=function(v) CONFIG.hitsoundVolume=v/100 end})
HS:AddSlider("HitsoundThrottle",{Text="最小間隔", Default=40, Min=0, Max=500, Rounding=0, Suffix="ms", Callback=function(v) CONFIG.hitsoundThrottleMs=v end})
HS:AddButton({Text="テスト再生", Func=function() playHitSound(); Library:Notify({Title="Hitsound", Description="played", Time=2}) end})
HS:AddButton({Text="hit リモート再スキャン", Func=function() rebindHitsoundOnTargets(); local n=0; for _ in pairs(hitsoundBound) do n=n+1 end; Library:Notify({Title="Hitsound", Description=("bound %d"):format(n), Time=3}) end})
HS:AddButton({Text="ヒットリモート一覧をログ", Func=function()
    local list = getHitRemotes()
    print(("[Op1C/HS] %d hit remotes"):format(#list))
    for i, r in ipairs(list) do print(("  %d) %s"):format(i, r:GetFullName())) end
end})

local TR = Tabs.Weapon:AddGroupbox({Side="Left", Name="Bullet Trail", IconName="zap"})
TR:AddToggle("TrailEnabled",{Text="弾道エフェクト", Default=CONFIG.trailEnabled, Callback=function(v) CONFIG.trailEnabled=v end})
TR:AddLabel("色"):AddColorPicker("TrailColor",{Default=CONFIG.trailColor, Title="弾道の色", Callback=function(c) CONFIG.trailColor=c end})
TR:AddSlider("TrailThick",{Text="太さ", Default=12, Min=1, Max=50, Rounding=0, Suffix=" x0.01", Callback=function(v) CONFIG.trailThickness=v/100 end})
TR:AddSlider("TrailFade",{Text="消えるまで", Default=15, Min=3, Max=100, Rounding=0, Suffix=" x0.01s", Callback=function(v) CONFIG.trailFadeTime=v/100 end})
TR:AddSlider("TrailMaxDist",{Text="最大距離", Default=500, Min=50, Max=2000, Rounding=0, Suffix=" studs", Callback=function(v) CONFIG.trailMaxDist=v end})

local WM = Tabs.Weapon:AddGroupbox({Side="Right", Name="Weapon Skin", IconName="palette"})
WM:AddToggle("WeaponMatEnabled",{Text="自武器の素材変更", Default=CONFIG.weaponMaterialEnabled, Callback=function(v) CONFIG.weaponMaterialEnabled=v; if v then applyWeaponMaterial() else restoreWeaponMaterial() end end})
WM:AddDropdown("WeaponMat",{Values={"Neon","ForceField","Glass","Plastic","Metal","DiamondPlate","Marble","Granite"}, Default="Neon", Text="素材", Callback=function(v) CONFIG.weaponMaterial = Enum.Material[v] or Enum.Material.Neon; if CONFIG.weaponMaterialEnabled then restoreWeaponMaterial(); applyWeaponMaterial() end end})
WM:AddLabel("色"):AddColorPicker("WeaponColor",{Default=CONFIG.weaponColor, Title="色", Callback=function(c) CONFIG.weaponColor=c; if CONFIG.weaponMaterialEnabled then restoreWeaponMaterial(); applyWeaponMaterial() end end})
WM:AddButton({Text="即適用", Func=function() restoreWeaponMaterial(); applyWeaponMaterial(); Library:Notify({Title="Skin", Description="applied", Time=2}) end})
WM:AddButton({Text="元に戻す", Func=function() restoreWeaponMaterial(); Library:Notify({Title="Skin", Description="restored", Time=2}) end})

-- Movement
local MovSpeed = Tabs.Movement:AddGroupbox({Side="Left", Name="Speed / Jump", IconName="activity"})
MovSpeed:AddToggle("SpeedEnabled",{Text="WalkSpeed 上書き", Default=false, Callback=function(v) MoveState.speedEnabled=v; startMovementApply(); applyMovementValues() end})
MovSpeed:AddSlider("SpeedValue",{Text="WalkSpeed", Default=32, Min=1, Max=500, Rounding=0, Callback=function(v) MoveState.speedValue=v; applyMovementValues() end})
MovSpeed:AddDivider()
MovSpeed:AddToggle("JumpEnabled",{Text="Jump 上書き", Default=false, Callback=function(v) MoveState.jumpEnabled=v; startMovementApply(); applyMovementValues() end})
MovSpeed:AddSlider("JumpValue",{Text="JumpPower / JumpHeight", Default=50, Min=10, Max=500, Rounding=0, Callback=function(v) MoveState.jumpValue=v; applyMovementValues() end})
MovSpeed:AddToggle("UseJumpHeight",{Text="JumpHeight を使う", Default=false, Callback=function(v) MoveState.useJumpHeight=v; applyMovementValues() end})
MovSpeed:AddToggle("InfJump",{Text="無限ジャンプ", Default=false, Callback=function(v) MoveState.infJumpEnabled=v end})
MovSpeed:AddButton({Text="即適用", Func=function() applyMovementValues(); Library:Notify({Title="Movement", Description="applied", Time=2}) end})

-- Long Neck
local LNSt = Tabs.LongNeck:AddGroupbox({Side="Left", Name="Status", IconName="activity"})
uiRefs.lnParts=LNSt:AddLabel("LN parts: 0", false)
LNSt:AddButton({Text="collision 列挙", Func=function()
    local p = findCollisionParts()
    print(("[Op1C/LN] %d collision parts"):format(#p))
    for i,x in ipairs(p) do print(("  %d) %s size=%s"):format(i, x:GetFullName(), tostring(x.Size))) end
end})
LNSt:AddButton({Text="即適用（1回）", Func=function() lnApplyAll(); Library:Notify({Title="LongNeck", Description="applied", Time=2}) end})
LNSt:AddButton({Text="元に戻す", Func=function() lnRestoreAll(); Library:Notify({Title="LongNeck", Description="restored", Time=2}) end})
local LNMain = Tabs.LongNeck:AddGroupbox({Side="Right", Name="Config", IconName="arrow-up"})
LNMain:AddToggle("LNEnabled",{Text="Long Neck 有効", Default=CONFIG.longNeckEnabled, Callback=function(v) CONFIG.longNeckEnabled=v; if v then lnStartLoop(); lnApplyAll() else lnRestoreAll(); if lnConn then pcall(function() lnConn:Disconnect() end); lnConn=nil end end end})
LNMain:AddDropdown("LNMode",{Values={"lift","stretch","lower","squash"}, Default="lift", Text="モード", Callback=function(v) CONFIG.longNeckMode=v; if CONFIG.longNeckEnabled then lnRestoreAll(); lnApplyAll() end end})
LNMain:AddSlider("LNHeight",{Text="高さ", Default=8, Min=1, Max=100, Rounding=1, Callback=function(v) CONFIG.longNeckHeight=v; if CONFIG.longNeckEnabled then lnRestoreAll(); lnApplyAll() end end})
LNMain:AddDivider()
LNMain:AddLabel("lift = 浮かせる / stretch = サイズ伸ばす / lower = 下げる / squash = 潰す")

-- Grapple
local GHSt = Tabs.Grapple:AddGroupbox({Side="Left", Name="Status", IconName="activity"})
uiRefs.ghStatus=GHSt:AddLabel("GH hook: false | fires: 0", false)
uiRefs.ghSpeed=GHSt:AddLabel("GH speed: 1x", false)
uiRefs.ghFly=GHSt:AddLabel("GH fly: false", false)
GHSt:AddButton({Text="GrappleHook hook 再インストール", Func=function()
    local ok,msg = installGrappleHook()
    Library:Notify({Title="GH", Description=tostring(msg), Time=4})
end})
GHSt:AddButton({Text="GrappleHook 状態ダンプ", Func=function()
    print(("[Op1C/GH] hook=%s fires=%d speed=%.2f fly=%s"):format(
        tostring(INSTANCE.ghHook), state.ghFires, CONFIG.ghSpeedMult, tostring(CONFIG.ghFlyEnabled)))
    local ok, mod = pcall(require, ReplicatedStorage.Modules.Items.Item.Utility.GrapplingHook)
    if ok and type(mod) == "table" then
        print(("[Op1C/GH] step_render overridden=%s"):format(tostring(mod.step_render ~= INSTANCE.ghOrigStep)))
        print(("[Op1C/GH] input_render overridden=%s"):format(tostring(mod.input_render ~= INSTANCE.ghOrigInput)))
    end
end})

local GHFly = Tabs.Grapple:AddGroupbox({Side="Right", Name="Fly", IconName="anchor"})
GHFly:AddToggle("GHFlyEnabled",{Text="Grapple Fly（rappeling 中にカメラ方向へ飛ぶ）", Default=CONFIG.ghFlyEnabled, Callback=function(v) CONFIG.ghFlyEnabled=v end})
GHFly:AddSlider("GHFlySpeed",{Text="Fly 速度 (studs/s)", Default=60, Min=10, Max=300, Rounding=0, Callback=function(v) CONFIG.ghFlySpeed=v end})
GHFly:AddSlider("GHFlyVertBoost",{Text="垂直ブースト (-1 〜 1)", Default=0, Min=-100, Max=100, Rounding=0, Suffix=" x0.01", Callback=function(v) CONFIG.ghFlyVerticalBoost=v/100 end})
GHFly:AddToggle("GHFlyUseCamera",{Text="カメラ方向に飛ぶ（OFF でキャラ前方）", Default=CONFIG.ghFlyUseCamera, Callback=function(v) CONFIG.ghFlyUseCamera=v end})
GHFly:AddDivider()
GHFly:AddSlider("GHSpeedMult",{Text="Rappel 速度倍率 (1x = 通常)", Default=1, Min=1, Max=10, Rounding=1, Suffix="x", Callback=function(v) CONFIG.ghSpeedMult=v end})
GHFly:AddDivider()
GHFly:AddLabel("使い方: GrapplingHook を装備 → Rappel で壁に張り付く → Fly 有効なら Space/WASD でカメラ方向へ移動。速度倍率は通常移動の倍率。")

-- NoClip
local NcG = Tabs.NoClip:AddGroupbox({Side="Left", Name="NoClip", IconName="ghost"})
uiRefs.noclip=NcG:AddLabel("NoClip parts: 0", false)
NcG:AddToggle("NoClipEnabled",{Text="NoClip（壁抜け）", Default=CONFIG.noClipEnabled, Callback=function(v) CONFIG.noClipEnabled=v; if v then enableNoClip() else disableNoClip() end end})
NcG:AddDropdown("NoClipMode",{Values={"collision","all"}, Default="collision", Text="NoClip モード", Callback=function(v) CONFIG.noClipMode=v; if CONFIG.noClipEnabled then disableNoClip(); enableNoClip() end end})
NcG:AddButton({Text="collision パーツを列挙", Func=function() local parts=findCollisionParts(); print(("[Op1C/NoClip] %d parts"):format(#parts)); for i,p in ipairs(parts) do print(("  %d) %s"):format(i,p:GetFullName())) end end})

-- Anti-FX
local AFXSt = Tabs.AntiFX:AddGroupbox({Side="Left", Name="Status", IconName="activity"})
uiRefs.culled=AFXSt:AddLabel("Culled objects: 0", false)
AFXSt:AddButton({Text="全カリング即実行", Func=function() local n=scanAllCullable(); Library:Notify({Title="Cull", Description=("hid %d"):format(n), Time=2}) end})
AFXSt:AddButton({Text="カリング全解除", Func=function() unhideAll(); Library:Notify({Title="Cull", Description="restored", Time=2}) end})
local AFXSmoke = Tabs.AntiFX:AddGroupbox({Side="Right", Name="Anti Smoke", IconName="wind"})
AFXSmoke:AddToggle("AntiMuzzleSmoke",{Text="マズルスモーク", Default=CONFIG.antiMuzzleSmoke, Callback=function(v) CONFIG.antiMuzzleSmoke=v; if v then scanAllCullable() else unhideCategory("muzzle_smoke") end end})
AFXSmoke:AddToggle("AntiGrenadeSmoke",{Text="スモークグレネード", Default=CONFIG.antiGrenadeSmoke, Callback=function(v) CONFIG.antiGrenadeSmoke=v; if v then scanAllCullable() else unhideCategory("grenade_smoke") end end})
AFXSmoke:AddToggle("AntiWorldSmoke",{Text="爆発/環境スモーク", Default=CONFIG.antiWorldSmoke, Callback=function(v) CONFIG.antiWorldSmoke=v; if v then scanAllCullable() else unhideCategory("world_smoke") end end})
local AFXFlash = Tabs.AntiFX:AddGroupbox({Side="Right", Name="Anti Flash", IconName="sun"})
AFXFlash:AddToggle("AntiMuzzleFlash",{Text="マズルフラッシュ", Default=CONFIG.antiMuzzleFlash, Callback=function(v) CONFIG.antiMuzzleFlash=v; if v then scanAllCullable() else unhideCategory("muzzle_flash") end end})
AFXFlash:AddToggle("AntiScreenFlash",{Text="フラッシュバン", Default=CONFIG.antiScreenFlash, Callback=function(v) CONFIG.antiScreenFlash=v; if v then scanAllCullable() else unhideCategory("screen_flash") end end})
AFXFlash:AddToggle("AntiColorFlash",{Text="ColorCorrection", Default=CONFIG.antiColorFlash, Callback=function(v) CONFIG.antiColorFlash=v; if v then scanAllCullable() else unhideCategory("color_flash") end end})
AFXFlash:AddToggle("AntiGrenadeFlash",{Text="スタン/EMP", Default=CONFIG.antiGrenadeFlash, Callback=function(v) CONFIG.antiGrenadeFlash=v; if v then scanAllCullable() else unhideCategory("grenade_flash") end end})
AFXFlash:AddToggle("AntiWorldFlash",{Text="爆発系", Default=CONFIG.antiWorldFlash, Callback=function(v) CONFIG.antiWorldFlash=v; if v then scanAllCullable() else unhideCategory("world_flash") end end})
AFXFlash:AddToggle("MuteFlashSound",{Text="音ミュート", Default=CONFIG.muteFlashSound, Callback=function(v) CONFIG.muteFlashSound=v; if v then scanAllCullable() else unhideCategory("sound_flash") end end})

-- Anti-Lag
local ALSt = Tabs.AntiLag:AddGroupbox({Side="Left", Name="Status", IconName="activity"})
uiRefs.lagMesh=ALSt:AddLabel("Mesh perf: 0", false); uiRefs.lagParts=ALSt:AddLabel("Shadows off: 0", false)
uiRefs.lagParticles=ALSt:AddLabel("Particles throttled: 0", false); uiRefs.lagFx=ALSt:AddLabel("PostFX off: 0", false)
ALSt:AddButton({Text="Anti-Lag 即実行", Func=function() applyAntiLag(); Library:Notify({Title="AntiLag", Description="applied", Time=2}) end})
ALSt:AddButton({Text="Anti-Lag 全解除", Func=function() restoreAntiLag(); Library:Notify({Title="AntiLag", Description="restored", Time=2}) end})
local ALMain = Tabs.AntiLag:AddGroupbox({Side="Right", Name="Main", IconName="zap-off"})
ALMain:AddToggle("LagEnabled",{Text="Anti-Lag 有効", Default=CONFIG.lagEnabled, Callback=function(v) CONFIG.lagEnabled=v; if v then applyAntiLag() else restoreAntiLag() end end})
ALMain:AddDivider()
ALMain:AddToggle("LagShadows",{Text="GlobalShadows OFF", Default=CONFIG.lagGlobalShadows, Callback=function(v) CONFIG.lagGlobalShadows=v; if v and CONFIG.lagEnabled then applyAntiLag() end end})
ALMain:AddToggle("LagMeshPerf",{Text="MeshPart → Performance", Default=CONFIG.lagMeshPerf, Callback=function(v) CONFIG.lagMeshPerf=v; if v and CONFIG.lagEnabled then applyAntiLag() end end})
ALMain:AddToggle("LagNoCastShadow",{Text="全パーツ CastShadow OFF", Default=CONFIG.lagNoCastShadow, Callback=function(v) CONFIG.lagNoCastShadow=v; if v and CONFIG.lagEnabled then applyAntiLag() end end})
ALMain:AddToggle("LagParticleThrottle",{Text="Particle スロットル", Default=CONFIG.lagParticleThrottle, Callback=function(v) CONFIG.lagParticleThrottle=v; if v and CONFIG.lagEnabled then applyAntiLag() end end})
ALMain:AddSlider("LagRateScale",{Text="Rate 倍率", Default=30, Min=5, Max=100, Rounding=0, Suffix="%", Callback=function(v) CONFIG.lagParticleRateScale=v/100 end})
ALMain:AddSlider("LagMaxScale",{Text="Max 倍率", Default=50, Min=5, Max=100, Rounding=0, Suffix="%", Callback=function(v) CONFIG.lagParticleMaxScale=v/100 end})
ALMain:AddDivider()
ALMain:AddToggle("LagPostFX",{Text="PostFX 除去", Default=CONFIG.lagPostFX, Callback=function(v) CONFIG.lagPostFX=v; if v and CONFIG.lagEnabled then applyAntiLag() end end})
ALMain:AddToggle("LagLightingSimplify",{Text="Lighting 簡略化", Default=CONFIG.lagLightingSimplify, Callback=function(v) CONFIG.lagLightingSimplify=v; if v and CONFIG.lagEnabled then applyAntiLag() end end})
ALMain:AddToggle("LagViewmodelSimplify",{Text="Viewmodel Particle スロットル", Default=CONFIG.lagViewmodelSimplify, Callback=function(v) CONFIG.lagViewmodelSimplify=v; if v and CONFIG.lagEnabled then applyAntiLag() end end})

-- Debug
local Dbg = Tabs.Debug:AddGroupbox({Side="Left", Name="Diagnostics", IconName="bug"})
Dbg:AddButton({Text="Viewmodel 一覧ダンプ", Func=function()
    local V=Workspace:FindFirstChild("Viewmodels"); if not V then print("[Op1C/VM] no Viewmodels"); return end
    for _,vm in ipairs(V:GetDescendants()) do if vm:IsA("Model") then
        local head=vm:FindFirstChild("head") or vm:FindFirstChild("Head") or vm:FindFirstChild("Root")
        local friend = workspace:GetAttribute("_Op1Friend_"..vm.Name)
        print(("[Op1C/VM] %s local=%s real=%s friend=%s head=%s transp=%s"):format(vm.Name,tostring(isLocalViewmodel(vm.Name)),tostring(isRealEnemyModel(vm)),tostring(friend),tostring(head~=nil),tostring(head and head.Transparency)))
    end end
end})
Dbg:AddButton({Text="チーム検出ダンプ", Func=function()
    refreshFriendList()
    print(("[Op1C/Team] myTeam="..tostring(workspace:GetAttribute("_Op1MyTeam"))))
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP then
            local tid = getTeamId(plr)
            local friend = workspace:GetAttribute("_Op1Friend_"..plr.Name)
            print(("[Op1C/Team] %s teamId=%s friend=%s Team=%s TeamColor=%s"):format(plr.Name, tostring(tid), tostring(friend), tostring(plr.Team), tostring(plr.TeamColor)))
        end
    end
end})
Dbg:AddButton({Text="装備 Gun 構造ダンプ", Func=function()
    local vm=Workspace:FindFirstChild("Viewmodels"); local lv=vm and vm:FindFirstChild("LocalViewmodel"); if not lv then print("[Op1C] no LocalViewmodel"); return end
    for _,child in ipairs(lv:GetChildren()) do if child:IsA("Model") then
        print(("[Op1C/Gun] model=%s"):format(child:GetFullName()))
        for _,d in ipairs(child:GetDescendants()) do
            local tag = d:IsA("NumberValue") and ("val="..tostring(d.Value)) or ""
            print(("  %s [%s] %s"):format(d:GetFullName(), d.ClassName, tag))
        end
        break
    end end
end})
Dbg:AddButton({Text="Silent 状態ダンプ", Func=function()
    print(("[Op1C/Silent] hook=%s v%d sm=%s wb=%s fov=%s fr=%s tc=%s actorV5=%s team=%s"):format(
        tostring(INSTANCE.actorHook), state.actorVersion,
        tostring(workspace:GetAttribute("_Op1SilentEnabled")),
        tostring(workspace:GetAttribute("_Op1WallbangEnabled")),
        tostring(workspace:GetAttribute("_Op1SilentFov")),
        tostring(workspace:GetAttribute("_Op1FireRateMult")),
        tostring(workspace:GetAttribute("_Op1SilentTeamCheck")),
        tostring(workspace:GetAttribute("_Op1ActorV5Status")),
        tostring(workspace:GetAttribute("_Op1MyTeam"))))
end})
Dbg:AddButton({Text="GrappleHook ダンプ", Func=function()
    print(("[Op1C/GH] hook=%s fires=%d speed=%.2f fly=%s flySpeed=%d"):format(
        tostring(INSTANCE.ghHook), state.ghFires, CONFIG.ghSpeedMult, tostring(CONFIG.ghFlyEnabled), CONFIG.ghFlySpeed))
    local ok, mod = pcall(require, ReplicatedStorage.Modules.Items.Item.Utility.GrapplingHook)
    if ok and type(mod) == "table" then
        print(("[Op1C/GH] step_render overridden=%s"):format(tostring(mod.step_render ~= INSTANCE.ghOrigStep)))
        print(("[Op1C/GH] input_render overridden=%s"):format(tostring(mod.input_render ~= INSTANCE.ghOrigInput)))
        print(("[Op1C/GH] methods: step_render=%s input_render=%s"):format(typeof(mod.step_render), typeof(mod.input_render)))
    else
        print("[Op1C/GH] require failed: "..tostring(mod))
    end
end})
Dbg:AddButton({Text="Actor V5 再インストール", Func=function() local ok,msg=installActorSilent(); Library:Notify({Title="Actor V5", Description=tostring(msg), Time=4}) end})
Dbg:AddButton({Text="Long Neck リストア", Func=function() lnRestoreAll(); Library:Notify({Title="LongNeck", Description="cleared", Time=2}) end})
Dbg:AddButton({Text="isVisible テスト（最寄り敵）", Func=function()
    local best, bd = nil, math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LP and isAlive(plr) then
            local h = getHead(plr)
            if h then local d = (h.Position - Camera.CFrame.Position).Magnitude; if d<bd then best=h; bd=d end end
        end
    end
    if not best then print("[Op1C/Vis] no target"); return end
    print(("[Op1C/Vis] %s dist=%.1f visible=%s"):format(best:GetFullName(), bd, tostring(isVisible(best))))
end})
Dbg:AddButton({Text="弾道テスト（正面500stud）", Func=function()
    local from = Camera.CFrame.Position + Camera.CFrame.LookVector * 3
    local to = from + Camera.CFrame.LookVector * 500
    spawnBulletTrail(from, to); Library:Notify({Title="Trail", Description="spawned", Time=2})
end})
Dbg:AddButton({Text="ヒットリモート一覧", Func=function()
    local list = getHitRemotes()
    print(("[Op1C/HS] %d hit remotes"):format(#list))
    for i, r in ipairs(list) do print(("  %d) %s"):format(i, r:GetFullName())) end
end})

-- UI Settings
local MenuG = Tabs["UI Settings"]:AddGroupbox({Side="Left", Name="Menu", IconName="wrench"})
MenuG:AddToggle("CursorTog",{Text="カスタムカーソル", Default=Library.ShowCustomCursor, Callback=function(v) Library.ShowCustomCursor=v end})
MenuG:AddDropdown("NotifSide",{Values={"Left","Right"}, Default="Right", Text="通知位置", Callback=function(v) Library:SetNotifySide(v) end})
MenuG:AddLabel("メニュー開閉キー"):AddKeyPicker("MenuKeybind",{Default="RightShift", NoUI=true, Text="menu keybind"})
MenuG:AddButton({Text="アンロード", Func=function() Library:Unload() end})
Library.ToggleKeybind = Options.MenuKeybind

-- =========================================================
-- Init + Loading 完了
-- =========================================================
setProgress(90, "init")
ensureEspFolder(); ensureHLContainer(); buildFovGui(); syncSilentAttrs()
refreshFriendList()

local zN = scanZeroTargets()
setProgress(93, "scanning gun values")
local gN = scanGunValues()
setProgress(95, "installing actor")
local actorOk, actorMsg = installActorSilent()
log("Silent", ("actor=%s %s"):format(tostring(actorOk), tostring(actorMsg)))
scanAllCullable(); applyVisuals(); applyFovLock(); rebindHitsoundOnTargets()
setProgress(100, "ready")

task.delay(0.5, function()
    if LoadGui then
        pcall(function()
            for _, d in ipairs(LoadGui:GetDescendants()) do
                if d:IsA("Frame") or d:IsA("TextLabel") then
                    pcall(function() TweenService:Create(d, TweenInfo.new(0.3), {BackgroundTransparency=1, TextTransparency=1}):Play() end)
                end
            end
            task.wait(0.45)
            if LoadGui then LoadGui:Destroy() end
        end)
    end
end)

bind(Players.PlayerAdded, function() task.wait(0.5); refreshFriendList() end)
bind(Players.PlayerRemoving, function() task.wait(0.1); refreshFriendList() end)
task.spawn(function()
    while not Library.Unloaded do
        task.wait(2); pcall(refreshFriendList)
    end
end)

bind(LP.CharacterAdded, function()
    task.wait(1)
    ensureEspFolder(); ensureHLContainer(); buildFovGui()
    scanZeroTargets(); scanGunValues(); scanAllCullable()
    if CONFIG.noClipEnabled then disableNoClip(); enableNoClip() end
    if CONFIG.weaponMaterialEnabled then applyWeaponMaterial() end
    if CONFIG.longNeckEnabled then table.clear(INSTANCE.lnOrig); lnApplyAll() end
    rebindHitsoundOnTargets(); refreshFriendList()
end)

task.spawn(function()
    while not Library.Unloaded do
        task.wait(1/60)
        local now = os.clock()
        if CONFIG.aimEnabled and state.aimActive then pcall(aimStep) end
        pcall(triggerStep)
        if now - state.lastEsp >= 1/CONFIG.espUpdateHz then state.lastEsp=now; pcall(renderViewmodelsESP) end
        if now - state.lastTick >= 1/4 then state.lastTick=now; pcall(updateLabels) end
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
    for _,c in ipairs(INSTANCE.conns) do pcall(function() c:Disconnect() end) end
    table.clear(INSTANCE.conns)
    if INSTANCE.spamConn then pcall(function() INSTANCE.spamConn:Disconnect() end) end
    if INSTANCE.fovConn then pcall(function() INSTANCE.fovConn:Disconnect() end) end
    if INSTANCE.fovGui then pcall(function() INSTANCE.fovGui:Destroy() end) end
    if INSTANCE.hlContainer then pcall(function() INSTANCE.hlContainer:Destroy() end) end
    if MoveState.applyConn then pcall(function() MoveState.applyConn:Disconnect() end) end
    if lnConn then pcall(function() lnConn:Disconnect() end); lnConn=nil end
    if INSTANCE._itemsWatch then pcall(function() INSTANCE._itemsWatch:Disconnect() end) end
    if INSTANCE._lvWatch then pcall(function() INSTANCE._lvWatch:Disconnect() end) end
    CONFIG.fovLockEnabled = false
    restoreGrappleHook()
    clearAllVmESP(); unhideAll(); disableNoClip(); restoreAntiLag()
    restoreWeaponMaterial(); lnRestoreAll()
    if INSTANCE.espFolder then pcall(function() INSTANCE.espFolder:Destroy() end) end
    if LoadGui then pcall(function() LoadGui:Destroy() end) end
    for _,a in ipairs({"_Op1SilentEnabled","_Op1SilentFov","_Op1WallbangEnabled","_Op1FireRateMult","_Op1SilentTeamCheck","_Op1ShotTime","_Op1ShotFrom","_Op1ShotTo","_Op1ActorV5Status","_Op1MyTeam"}) do pcall(function() workspace:SetAttribute(a, nil) end) end
    if getgenv then getgenv()._Op1Complete = nil end
    warn("[Op1C] unloaded")
end)

log("Ready", ("ANON v13 ready · zero=%d gun=%d actor=%s fov=%d gh=%s")
    :format(zN, gN, tostring(INSTANCE.actorHook), CONFIG.fovLockValue, tostring(INSTANCE.ghHook)))
