print("[THE WORLD STAND] loading...")
local __ok, __err = xpcall(function()
local ASSET_ID = 94319928767945
local FACE_ASSET_ID = 88878750879333
local CFG = {
ToolName     = "THE WORLD STAND",
RunSpeed     = 95,
ForwardDot   = 0.5,
HealRate     = 0.03,
JumpBoost    = 2.50,
SenseRange   = 100,
SenseMax     = 30,
SenseColor   = Color3.fromRGB(235, 55, 55),
StaminaMax   = 100,
StaminaDrain = 4,
JumpCost     = 5,
StaminaRegen = 18,
StaminaDelay = 0.6,
StaminaRecover = 1,
StaminaColor = Color3.fromRGB(220, 40, 40),
BarSide      = 3.0,
BarHeight    = 0.6,
BarLength    = 3.2,
BarThickness = 0.3,
BarBob       = 0.1,
BarBobSpeed  = 1.8,
AnimId       = 103523185058762,
BoostSpeed   = 140,
BoostDrainMult = 3.5,
BoostFov     = 6,
BoostAfterImageEvery = 0.035,
BoostKeys    = { Enum.KeyCode.X, Enum.KeyCode.ButtonX },
BoostSoundId = 100028253760589,
BoostSoundVolume = 1.2,
BoostSoundGap = 0.8,
TimeStopKeys = { Enum.KeyCode.Z, Enum.KeyCode.ButtonY },
RoomKeys = { Enum.KeyCode.H, Enum.KeyCode.DPadDown },
RoomCooldown = 10,
PortalLife = 8,
PortalDistance = 9,
PortalOpenId = 99884084405206,
PortalCloseId = 131166851865703,
PortalVolume = 1.3,
ThemeId = 138110306129389,
ThemeVolume = 0.7,
TimeStopOnId = 119688469417636,
TimeStopOffId = 77041878337625,
TimeStopVolume = 1.3,
TimeStopDuration = 8,
TimeStopCooldown = 10,
TimeStopRange = 250,
TimeStopFreezeOthers = true,
TimeStopRemote = "TheWorldStand_TimeStop",
TimeStopMarks = 24,
ClockWindup  = 1.2,
ClockHold    = 0.35,
ClockResume  = 0.95,
ClockResumeBeat = 0.4,
HudOffset    = 84,
Offset       = Vector3.new(-1.2, 1.1, 2.4),
Center       = 0.5,
Scale        = 1,
BobHeight    = 0.4,
BobSpeed     = 2.2,
Stiffness    = 55,
Damping      = 9,
MaxDrag      = 3.2,
Trail        = 1,
LeanBack     = math.rad(1.5),
EyeHeight    = 0.3,
HeadTilt     = math.rad(2),
TurnSpeed    = 6,
TiltAmount   = 0.03,
MaxTilt      = math.rad(8),
Sway         = 0.25,
SummonTime   = 0.85,
UnsummonTime = 0.6,
ScreenFX     = true,
DashFov      = 7,
AfterImage   = true,
AfterImageEvery = 0.06,
AfterImageLife  = 0.4,
AuraPulse    = true,
AuraPulseEvery = 2.6,
SoundIds     = { 4580055317, 1079408535 },
SoundVolume  = 1,
SoundMinDistance = 25,
SoundMaxDistance = 300,
Sand         = Color3.fromRGB(226, 190, 128),
SandLight    = Color3.fromRGB(252, 232, 184),
SandDark     = Color3.fromRGB(168, 129, 74),
}
local Players          = game:GetService("Players")
local RunService       = game:GetService("RunService")
local InsertService    = game:GetService("InsertService")
local Lighting         = game:GetService("Lighting")
local Debris           = game:GetService("Debris")
local SoundService     = game:GetService("SoundService")
local ContentProvider  = game:GetService("ContentProvider")
local TweenService     = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local env = (getgenv and getgenv()) or _G
if env.__DiosCleanup then
pcall(env.__DiosCleanup)
end
local function loadAccessory(id)
local ok, result = pcall(function()
return game:GetObjects("rbxassetid://" .. id)
end)
local obj = ok and type(result) == "table" and result[1]
if not obj then
ok, result = pcall(function()
return InsertService:LoadAsset(id)
end)
obj = ok and result
end
if not obj then
return nil
end
if obj:IsA("Accessory") then
return obj
end
return obj:FindFirstChildWhichIsA("Accessory", true)
end
local accessory = loadAccessory(ASSET_ID)
local handle = accessory and accessory:FindFirstChild("Handle")
if not (handle and handle:IsA("BasePart")) then
return warn("[THE WORLD STAND] Could not load the accessory.")
end
local parts = {}
for _, d in ipairs(accessory:GetDescendants()) do
if d:IsA("BasePart") then
d.CanCollide = false
d.CanTouch = false
d.CanQuery = false
d.CastShadow = false
d.Massless = true
table.insert(parts, { part = d, base = d.Transparency })
end
end
handle.Anchored = true
if CFG.Scale ~= 1 then
handle.Size = handle.Size * CFG.Scale
for _, a in ipairs(handle:GetChildren()) do
if a:IsA("Attachment") then
a.Position = a.Position * CFG.Scale
end
end
end
local baseSize = handle.Size
local span = math.max(baseSize.X, baseSize.Y, baseSize.Z)
local k = math.clamp(span / 4, 0.6, 3)
local animateSize = #parts == 1
local folder = Instance.new("Folder")
folder.Name = "TheWorldStand_Client"
accessory.Parent = folder
local faceTemplate = loadAccessory(FACE_ASSET_ID)
if not faceTemplate then
warn("[THE WORLD STAND] Face accessory did not load on startup - will retry when you equip.")
end
local SPARKLE = "rbxasset://textures/particles/sparkles_main.dds"
local SMOKE   = "rbxasset://textures/particles/smoke_main.dds"
local WHITE   = Color3.new(1, 1, 1)
local dead = false
local function ns(points)
local keys = {}
for i, p in ipairs(points) do
keys[i] = NumberSequenceKeypoint.new(p[1], p[2])
end
return NumberSequence.new(keys)
end
local function ghostPart(name, size)
local p = Instance.new("Part")
p.Name = name
p.Anchored = true
p.CanCollide = false
p.CanTouch = false
p.CanQuery = false
p.CastShadow = false
p.Transparency = 1
p.Size = size
p.Parent = folder
return p
end
local fx = ghostPart("StandFX", Vector3.new(span * 2, span * 2, span * 2))
local sandGradient = ColorSequence.new({
ColorSequenceKeypoint.new(0, CFG.SandLight),
ColorSequenceKeypoint.new(0.5, CFG.Sand),
ColorSequenceKeypoint.new(1, CFG.SandDark),
})
local function emitter(name, parent, props)
local e = Instance.new("ParticleEmitter")
e.Name = name
e.Color = sandGradient
e.LightInfluence = 0
e.Shape = Enum.ParticleEmitterShape.Sphere
e.ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume
for prop, value in pairs(props) do
e[prop] = value
end
e.Parent = parent
return e
end
local glow = emitter("SandGlow", handle, {
Texture = SMOKE,
Rate = 0,
Lifetime = NumberRange.new(1.4, 2),
Speed = NumberRange.new(0, 0),
Rotation = NumberRange.new(0, 360),
RotSpeed = NumberRange.new(-12, 12),
LightEmission = 0.8,
LockedToPart = true,
Size = ns({ { 0, 4.5 * k }, { 1, 6.5 * k } }),
Transparency = ns({ { 0, 1 }, { 0.3, 0.8 }, { 1, 1 } }),
})
local haze = emitter("SandHaze", handle, {
Texture = SMOKE,
Rate = 0,
Lifetime = NumberRange.new(1.4, 2.6),
Speed = NumberRange.new(0.4, 1.4),
Acceleration = Vector3.new(0, 0.8, 0),
Drag = 1,
Rotation = NumberRange.new(0, 360),
RotSpeed = NumberRange.new(-30, 30),
LightEmission = 0.35,
LockedToPart = false,
Size = ns({ { 0, 1.2 * k }, { 1, 3.2 * k } }),
Transparency = ns({ { 0, 1 }, { 0.2, 0.68 }, { 1, 1 } }),
})
local grains = emitter("SandGrains", handle, {
Texture = SPARKLE,
Rate = 0,
Lifetime = NumberRange.new(1.6, 3),
Speed = NumberRange.new(0.8, 2.6),
Acceleration = Vector3.new(0, 1.2, 0),
Drag = 1.2,
Rotation = NumberRange.new(0, 360),
RotSpeed = NumberRange.new(-90, 90),
LightEmission = 0.7,
LockedToPart = false,
Size = ns({ { 0, 0.3 * k }, { 1, 0.05 * k } }),
Transparency = ns({ { 0, 1 }, { 0.15, 0.1 }, { 0.8, 0.4 }, { 1, 1 } }),
})
local glints = emitter("SandGlints", handle, {
Texture = SPARKLE,
Rate = 0,
Lifetime = NumberRange.new(0.5, 1.1),
Speed = NumberRange.new(0.2, 1.2),
Acceleration = Vector3.new(0, 0.6, 0),
Rotation = NumberRange.new(0, 90),
RotSpeed = NumberRange.new(-45, 45),
LightEmission = 1,
LockedToPart = false,
Size = ns({ { 0, 0 }, { 0.25, 1.1 * k }, { 1, 0 } }),
Transparency = ns({ { 0, 1 }, { 0.2, 0 }, { 0.8, 0.3 }, { 1, 1 } }),
})
local burst = emitter("SandBurst", handle, {
Texture = SPARKLE,
Rate = 0,
Lifetime = NumberRange.new(0.5, 1.1),
Speed = NumberRange.new(9 * k, 22 * k),
Drag = 3.2,
Rotation = NumberRange.new(0, 360),
RotSpeed = NumberRange.new(-180, 180),
LightEmission = 0.8,
LockedToPart = false,
Size = ns({ { 0, 0.7 * k }, { 1, 0.06 * k } }),
Transparency = ns({ { 0, 1 }, { 0.1, 0 }, { 0.7, 0.35 }, { 1, 1 } }),
})
local puff = emitter("SandPuff", handle, {
Texture = SMOKE,
Rate = 0,
Lifetime = NumberRange.new(0.7, 1.3),
Speed = NumberRange.new(10 * k, 24 * k),
Drag = 4,
Rotation = NumberRange.new(0, 360),
RotSpeed = NumberRange.new(-60, 60),
LightEmission = 0.5,
LockedToPart = false,
Size = ns({ { 0, 2 * k }, { 1, 9 * k } }),
Transparency = ns({ { 0, 0.35 }, { 0.4, 0.6 }, { 1, 1 } }),
})
local scatter = emitter("SandScatter", handle, {
Texture = SPARKLE,
Rate = 0,
Lifetime = NumberRange.new(0.6, 1.3),
Speed = NumberRange.new(3 * k, 9 * k),
Acceleration = Vector3.new(0, 2, 0),
Drag = 1.5,
Rotation = NumberRange.new(0, 360),
RotSpeed = NumberRange.new(-120, 120),
LightEmission = 0.7,
LockedToPart = false,
Size = ns({ { 0, 0.5 * k }, { 1, 0.04 * k } }),
Transparency = ns({ { 0, 1 }, { 0.15, 0.1 }, { 0.75, 0.4 }, { 1, 1 } }),
})
local gather = emitter("SandGather", fx, {
Texture = SPARKLE,
Rate = 0,
Lifetime = NumberRange.new(0.3, 0.45),
Speed = NumberRange.new(span / 0.45, span / 0.3),
Rotation = NumberRange.new(0, 360),
RotSpeed = NumberRange.new(-200, 200),
LightEmission = 0.85,
LockedToPart = false,
ShapeStyle = Enum.ParticleEmitterShapeStyle.Surface,
ShapeInOut = Enum.ParticleEmitterShapeInOut.Inward,
Size = ns({ { 0, 0.15 * k }, { 0.5, 0.42 * k }, { 1, 0.04 * k } }),
Transparency = ns({ { 0, 1 }, { 0.2, 0.05 }, { 0.85, 0.25 }, { 1, 1 } }),
})
local dustPart = ghostPart("StandDust", Vector3.new(5, 0.4, 5))
local dust = emitter("SandDust", dustPart, {
Texture = SMOKE,
Rate = 0,
Shape = Enum.ParticleEmitterShape.Box,
ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
EmissionDirection = Enum.NormalId.Top,
SpreadAngle = Vector2.new(78, 78),
Lifetime = NumberRange.new(0.8, 1.5),
Speed = NumberRange.new(14, 30),
Drag = 3.4,
Rotation = NumberRange.new(0, 360),
RotSpeed = NumberRange.new(-40, 40),
LightEmission = 0.15,
LockedToPart = false,
Size = ns({ { 0, 2.5 }, { 1, 9 } }),
Transparency = ns({ { 0, 0.45 }, { 0.35, 0.62 }, { 1, 1 } }),
})
local trailTop = Instance.new("Attachment")
trailTop.Name = "VfxTrailTop"
trailTop.Position = Vector3.new(0, baseSize.Y * 0.42, 0)
trailTop.Parent = handle
local trailBottom = Instance.new("Attachment")
trailBottom.Name = "VfxTrailBottom"
trailBottom.Position = Vector3.new(0, -baseSize.Y * 0.42, 0)
trailBottom.Parent = handle
local standTrail = Instance.new("Trail")
standTrail.Name = "StandTrail"
standTrail.Attachment0 = trailTop
standTrail.Attachment1 = trailBottom
standTrail.Lifetime = 0.55
standTrail.MinLength = 0.05
standTrail.FaceCamera = true
standTrail.LightEmission = 0.75
standTrail.Color = sandGradient
standTrail.Transparency = ns({ { 0, 0.45 }, { 0.6, 0.8 }, { 1, 1 } })
standTrail.WidthScale = ns({ { 0, 1 }, { 1, 0.3 } })
standTrail.Enabled = false
standTrail.Parent = handle
local aura = Instance.new("Highlight")
aura.Name = "SandAura"
aura.Adornee = handle
aura.FillColor = CFG.Sand
aura.OutlineColor = CFG.SandLight
aura.DepthMode = Enum.HighlightDepthMode.Occluded
aura.Enabled = false
aura.Parent = folder
local light = Instance.new("PointLight")
light.Color = CFG.Sand
light.Range = 8 + 3 * k
light.Brightness = 0
light.Shadows = false
light.Parent = handle
local cc = Instance.new("ColorCorrectionEffect")
cc.Name = "TheWorldStand_Grade"
cc.Enabled = false
cc.Parent = Lighting
local blur = Instance.new("BlurEffect")
blur.Name = "TheWorldStand_Blur"
blur.Size = 0
blur.Enabled = false
blur.Parent = Lighting
local gui, flashFrame
do
local pg = player:FindFirstChildOfClass("PlayerGui") or player:WaitForChild("PlayerGui", 5)
if pg then
gui = Instance.new("ScreenGui")
gui.Name = "TheWorldStand_FX"
gui.IgnoreGuiInset = true
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.Parent = pg
flashFrame = Instance.new("Frame")
flashFrame.Name = "Flash"
flashFrame.Size = UDim2.new(1, 0, 1, 0)
flashFrame.BackgroundColor3 = CFG.SandLight
flashFrame.BackgroundTransparency = 1
flashFrame.BorderSizePixel = 0
flashFrame.Visible = false
flashFrame.Parent = gui
end
end
local fxFlash, fxBlur, fxShake, fxFov, fxGray = 0, 0, 0, 0, 0
local dashFov = 0
local fovBase, shakeHum, offsetBase
local function impact(flashAmt, blurAmt, shakeAmt, fovAmt, grayAmt)
if not CFG.ScreenFX then
return
end
fxFlash = math.max(fxFlash, flashAmt)
fxBlur = math.max(fxBlur, blurAmt)
fxShake = math.max(fxShake, shakeAmt)
fxGray = math.max(fxGray, grayAmt or 0)
if math.abs(fovAmt) > math.abs(fxFov) then
fxFov = fovAmt
end
end
local function resetScreenFx()
fxFlash, fxBlur, fxShake, fxFov, fxGray = 0, 0, 0, 0, 0
dashFov = 0
if flashFrame then
flashFrame.Visible = false
end
cc.Enabled = false
blur.Enabled = false
blur.Size = 0
local cam = workspace.CurrentCamera
if fovBase and cam then
cam.FieldOfView = fovBase
end
fovBase = nil
if shakeHum and offsetBase then
shakeHum.CameraOffset = offsetBase
end
shakeHum, offsetBase = nil, nil
end
local function updateScreenFx(ad, char, dashing, boostAmt)
local decay = function(rate)
return math.exp(-rate * ad)
end
fxFlash = fxFlash * decay(6.5)
fxBlur = fxBlur * decay(9)
fxShake = fxShake * decay(7)
fxFov = fxFov * decay(8)
fxGray = fxGray * decay(2.4)
local dashGoal = (CFG.ScreenFX and dashing) and (CFG.DashFov + CFG.BoostFov * (boostAmt or 0)) or 0
dashFov = dashFov + (dashGoal - dashFov) * (1 - math.exp(-6 * ad))
local f, g = math.min(fxFlash, 1), math.min(fxGray, 1)
if fxFlash > 0.01 or fxGray > 0.01 then
if flashFrame then
flashFrame.Visible = fxFlash > 0.01
flashFrame.BackgroundTransparency = 1 - f * 0.55
end
cc.Enabled = true
cc.Brightness = f * 0.16 - g * 0.03
cc.Contrast = f * 0.45 + g * 0.3
cc.Saturation = f * 0.35 - g * 1.0
cc.TintColor = WHITE:Lerp(CFG.SandLight, f * 0.8 + g * 0.25)
else
if flashFrame and flashFrame.Visible then
flashFrame.Visible = false
end
if cc.Enabled then
cc.Enabled = false
end
end
if fxBlur > 0.3 then
blur.Enabled = true
blur.Size = math.min(fxBlur, 24)
elseif blur.Enabled then
blur.Enabled = false
blur.Size = 0
end
local totalFov = fxFov + dashFov
local cam = workspace.CurrentCamera
if cam then
if math.abs(totalFov) > 0.05 then
if not fovBase then
fovBase = cam.FieldOfView
end
cam.FieldOfView = fovBase + totalFov
elseif fovBase then
cam.FieldOfView = fovBase
fovBase = nil
fxFov = 0
dashFov = 0
end
end
local hum = char and char:FindFirstChildOfClass("Humanoid")
if hum and fxShake > 0.01 then
if not offsetBase then
shakeHum, offsetBase = hum, hum.CameraOffset
end
local st = os.clock() * 23
shakeHum.CameraOffset = offsetBase
+ Vector3.new(math.noise(st, 0.37), math.noise(0.71, st), math.noise(st, st * 0.53) * 0.4) * 2.4 * fxShake
elseif offsetBase then
if shakeHum then
shakeHum.CameraOffset = offsetBase
end
shakeHum, offsetBase = nil, nil
end
end
local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.IgnoreWater = true
local trackedChar, rel
local pos, vel, rot
local target, appear, lastTarget = 0, 0, 0
local flash, pulse = 0, 0
local materialized, hiddenFor = false, 0
local pendingSummon, pendingUnsummon = false, false
local startTime = os.clock()
local function fxPart(shape, size, cf, color, transparency)
local p = Instance.new("Part")
p.Shape = shape
p.Anchored = true
p.CanCollide = false
p.CanTouch = false
p.CanQuery = false
p.CastShadow = false
p.Material = Enum.Material.Neon
p.Color = color
p.Transparency = transparency
p.Size = size
p.CFrame = cf
p.Parent = folder
return p
end
task.spawn(function()
local list = {}
for _, id in ipairs({ CFG.TimeStopOnId, CFG.TimeStopOffId, CFG.BoostSoundId, CFG.PortalOpenId, CFG.PortalCloseId, CFG.ThemeId, table.unpack(CFG.SoundIds) }) do
local s = Instance.new("Sound")
s.SoundId = "rbxassetid://" .. id
table.insert(list, s)
end
pcall(function()
ContentProvider:PreloadAsync(list)
end)
for _, s in ipairs(list) do
s:Destroy()
end
end)
local liveSfx = {}
local function playSfx(source, ids, volume)
if dead then
return
end
local emitterPart = (source and source.Parent) and source or nil
for _, id in ipairs(ids or CFG.SoundIds) do
local s = Instance.new("Sound")
s.Name = "TheWorldStand_Sfx"
s.SoundId = "rbxassetid://" .. id
s.Volume = volume or CFG.SoundVolume
s.RollOffMode = Enum.RollOffMode.InverseTapered
s.RollOffMinDistance = CFG.SoundMinDistance
s.RollOffMaxDistance = CFG.SoundMaxDistance
s.Parent = emitterPart or SoundService
liveSfx[s] = true
s.Ended:Connect(function()
liveSfx[s] = nil
s:Destroy()
end)
Debris:AddItem(s, 20)
s:Play()
end
end
local bolts = {}
local function rnd(a, b)
return a + (b - a) * math.random()
end
local function randomUnit()
local v = Vector3.new(rnd(-1, 1), rnd(-1, 1), rnd(-1, 1))
if v.Magnitude < 0.05 then
return Vector3.new(0, 1, 0)
end
return v.Unit
end
local function boltPoints(a, b, segs, jitter)
local dir = b - a
local fwd = dir.Unit
local ref = math.abs(fwd.Y) > 0.9 and Vector3.new(1, 0, 0) or Vector3.new(0, 1, 0)
local right = fwd:Cross(ref).Unit
local up = fwd:Cross(right)
local pts = { a }
for i = 1, segs - 1 do
local f = i / segs
local amp = jitter * (0.25 + 0.75 * math.sin(f * math.pi))
pts[#pts + 1] = a + dir * f + right * rnd(-amp, amp) + up * rnd(-amp, amp)
end
pts[#pts + 1] = b
return pts
end
local function addBolt(list, a, b, width, segs, jitter, halo)
local pts = boltPoints(a, b, segs, jitter)
for i = 1, #pts - 1 do
local p0, p1 = pts[i], pts[i + 1]
local len = (p1 - p0).Magnitude
if len > 0.01 then
local cf = CFrame.lookAt(p0, p1) * CFrame.new(0, 0, -len / 2)
if halo then
local hw = width * 9
local haloSeg = fxPart(Enum.PartType.Block, Vector3.new(hw, hw, len + hw * 0.4), cf, CFG.Sand, 0.88)
list[#list + 1] = { part = haloSeg, base = 0.88, size = haloSeg.Size }
end
local gw = width * 3.4
local glowSeg = fxPart(Enum.PartType.Block, Vector3.new(gw, gw, len + gw * 0.5), cf, CFG.Sand, 0.55)
local coreSeg = fxPart(Enum.PartType.Block, Vector3.new(width, width, len + width * 0.5), cf, CFG.SandLight, 0.05)
list[#list + 1] = { part = glowSeg, base = 0.55, size = glowSeg.Size }
list[#list + 1] = { part = coreSeg, base = 0.05, size = coreSeg.Size }
end
end
return pts
end
local function bolt(a, b, width, life, jitter, forks)
if dead then
return
end
local dist = (b - a).Magnitude
if dist < 1 then
return
end
local list = {}
local segs = math.clamp(math.floor(dist / 5), 5, 20)
local pts = addBolt(list, a, b, width, segs, jitter, true)
local fwd = (b - a).Unit
for _ = 1, forks do
local i = math.random(2, #pts - 2)
local len = dist * rnd(0.12, 0.28)
local dir = (fwd * 0.6 + randomUnit() * 0.8).Unit
addBolt(list, pts[i], pts[i] + dir * len, width * 0.5, math.clamp(math.floor(len / 4), 3, 8), jitter * 0.4, false)
end
bolts[#bolts + 1] = { parts = list, age = 0, life = life }
end
local function updateBolts(ad)
for i = #bolts, 1, -1 do
local b = bolts[i]
b.age = b.age + ad
local a = b.age / b.life
if a >= 1 then
for _, e in ipairs(b.parts) do
e.part:Destroy()
end
table.remove(bolts, i)
else
local strength = 1 - a
if math.random() < 0.3 then
strength = strength * 0.2
end
local s = 1 - a * 0.5
for _, e in ipairs(b.parts) do
e.part.Transparency = 1 - (1 - e.base) * strength
e.part.Size = Vector3.new(e.size.X * s, e.size.Y * s, e.size.Z)
end
end
end
end
local function groundAt(root)
rayParams.FilterDescendantsInstances = { trackedChar, folder }
local hit = workspace:Raycast(root.Position, Vector3.new(0, -16, 0), rayParams)
local p = hit and hit.Position or (root.Position - Vector3.new(0, 3, 0))
return CFrame.new(p.X, p.Y + 0.12, p.Z)
end
local function later(seconds, fn)
task.delay(seconds, function()
if not dead then
fn()
end
end)
end
local function strikeAround(center, minR, maxR, width, life)
local ang = rnd(0, math.pi * 2)
local r = rnd(minR, maxR)
local p = center + Vector3.new(math.cos(ang) * r, 0, math.sin(ang) * r)
bolt(p + Vector3.new(rnd(-8, 8), 100, rnd(-8, 8)), p, width, life, 6, 3)
end
local function arcs(origin, count)
for _ = 1, count do
bolt(origin, origin + randomUnit() * rnd(span * 1.4, span * 2.8), 0.14 * k, 0.28, span * 0.15, 0)
end
end
local function tween(inst, time, props, style, dir)
pcall(function()
TweenService:Create(inst, TweenInfo.new(time, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props):Play()
end)
end
local function anchorPart(position, size, life)
local p = ghostPart("FxAnchor", size)
p.CFrame = CFrame.new(position)
Debris:AddItem(p, life)
return p
end
local function strikeFlash(position, range, brightness, life)
local p = anchorPart(position, Vector3.new(0.2, 0.2, 0.2), life + 0.1)
local l = Instance.new("PointLight")
l.Color = CFG.SandLight
l.Range = range
l.Brightness = brightness
l.Shadows = false
l.Parent = p
tween(l, life, { Brightness = 0 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
end
local function pillar(base, height, width, life)
local cf = CFrame.new(base + Vector3.new(0, height / 2, 0)) * CFrame.Angles(0, 0, math.pi / 2)
local core = fxPart(Enum.PartType.Cylinder, Vector3.new(height, width, width), cf, CFG.SandLight, 0.1)
local halo = fxPart(Enum.PartType.Cylinder, Vector3.new(height, width * 2.4, width * 2.4), cf, CFG.Sand, 0.6)
tween(core, life, { Size = Vector3.new(height, width * 0.1, width * 0.1), Transparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
tween(halo, life * 1.3, { Size = Vector3.new(height, width * 0.5, width * 0.5), Transparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
Debris:AddItem(core, life + 0.2)
Debris:AddItem(halo, life * 1.3 + 0.2)
end
local function dome(center, r0, r1, life, color, material, startT)
local p = fxPart(Enum.PartType.Ball, Vector3.new(r0 * 2, r0 * 2, r0 * 2), CFrame.new(center), color, startT)
p.Material = material
tween(p, life, { Size = Vector3.new(r1 * 2, r1 * 2, r1 * 2) }, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
tween(p, life, { Transparency = 1 }, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
Debris:AddItem(p, life + 0.1)
end
local function rays(origin, count, r0, len, life, width, inward)
for _ = 1, count do
local dir = randomUnit()
local l = len * rnd(0.55, 1.15)
local travel = len * rnd(0.9, 1.6)
local startPos, moveDir
if inward then
startPos = origin + dir * (r0 + travel)
moveDir = -dir
else
startPos = origin + dir * r0
moveDir = dir
end
local cf = CFrame.lookAt(startPos, startPos + moveDir) * CFrame.new(0, 0, -l / 2)
local w = width * rnd(0.7, 1.4)
local color = (math.random() < 0.5) and CFG.SandLight or CFG.Sand
local p = fxPart(Enum.PartType.Block, Vector3.new(w, w, l), cf, color, 0.05)
tween(p, life, {
CFrame = cf * CFrame.new(0, 0, -travel),
Size = Vector3.new(w * 0.15, w * 0.15, l * 0.35),
Transparency = 1,
}, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
Debris:AddItem(p, life + 0.1)
end
end
local function surfaceCanvas(part, brightness)
local sg = Instance.new("SurfaceGui")
sg.Name = "FxCanvas"
sg.Face = Enum.NormalId.Top
sg.SizingMode = Enum.SurfaceGuiSizingMode.FixedSize
sg.CanvasSize = Vector2.new(512, 512)
sg.LightInfluence = 0
sg.Brightness = brightness
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
sg.Parent = part
return sg
end
local function groundRing(cf, diameter, life, thick, startT)
local part = ghostPart("GroundRing", Vector3.new(diameter, 0.1, diameter))
part.CFrame = cf
Debris:AddItem(part, life + 0.2)
local sg = surfaceCanvas(part, 2)
local f = Instance.new("Frame")
f.AnchorPoint = Vector2.new(0.5, 0.5)
f.Position = UDim2.fromScale(0.5, 0.5)
f.Size = UDim2.fromScale(0.12, 0.12)
f.BackgroundTransparency = 1
f.BorderSizePixel = 0
f.Parent = sg
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0.5, 0)
c.Parent = f
local s = Instance.new("UIStroke")
s.Color = CFG.SandLight
s.Thickness = thick
s.Transparency = startT or 0
s.Parent = f
tween(f, life, { Size = UDim2.fromScale(0.96, 0.96) }, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
tween(s, life, { Thickness = 1, Transparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
end
local ROMAN = { "XII", "I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX", "X", "XI" }
local function sigil(cf, diameter, life, dir)
local part = ghostPart("TimeSigil", Vector3.new(diameter, 0.1, diameter))
part.CFrame = cf
Debris:AddItem(part, life + 0.2)
local sg = surfaceCanvas(part, 2.2)
local group = Instance.new("CanvasGroup")
group.AnchorPoint = Vector2.new(0.5, 0.5)
group.Position = UDim2.fromScale(0.5, 0.5)
group.Size = UDim2.fromScale(0.3, 0.3)
group.BackgroundTransparency = 1
group.BorderSizePixel = 0
group.GroupTransparency = 1
group.Parent = sg
local function holder(parent, scale, rotation)
local f = Instance.new("Frame")
f.AnchorPoint = Vector2.new(0.5, 0.5)
f.Position = UDim2.fromScale(0.5, 0.5)
f.Size = UDim2.fromScale(scale, scale)
f.Rotation = rotation or 0
f.BackgroundTransparency = 1
f.BorderSizePixel = 0
f.Parent = parent
return f
end
local function circle(f)
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0.5, 0)
c.Parent = f
end
local function ring(parent, scale, thick, color, transparency)
local f = holder(parent, scale)
circle(f)
local s = Instance.new("UIStroke")
s.Color = color
s.Thickness = thick
s.Transparency = transparency
s.Parent = f
return f
end
local function stick(parent, atTop, w, h, color, transparency)
local f = Instance.new("Frame")
f.AnchorPoint = Vector2.new(0.5, atTop and 0 or 1)
f.Position = UDim2.fromScale(0.5, atTop and 0 or 0.5)
f.Size = UDim2.fromScale(w, h)
f.BackgroundColor3 = color
f.BackgroundTransparency = transparency or 0
f.BorderSizePixel = 0
f.Parent = parent
return f
end
ring(group, 0.98, 3, CFG.SandLight, 0)
ring(group, 0.93, 1.5, CFG.Sand, 0.35)
ring(group, 0.62, 2, CFG.SandLight, 0.15)
ring(group, 0.2, 2, CFG.SandLight, 0)
local spinOuter = holder(group, 1)
for i = 0, 47 do
local h = holder(spinOuter, 0.92, i * 7.5)
local major = i % 4 == 0
stick(h, true, 0.005, major and 0.055 or 0.026, CFG.SandLight, major and 0 or 0.3)
end
for i = 0, 11 do
local h = holder(spinOuter, 0.78, i * 30)
local t = Instance.new("TextLabel")
t.AnchorPoint = Vector2.new(0.5, 0)
t.Position = UDim2.fromScale(0.5, 0)
t.Size = UDim2.fromScale(0.16, 0.12)
t.BackgroundTransparency = 1
t.Font = Enum.Font.Garamond
t.TextScaled = true
t.Text = ROMAN[i + 1]
t.TextColor3 = CFG.SandLight
t.Parent = h
end
local spinInner = holder(group, 1)
for i = 0, 2 do
local h = holder(spinInner, 0.62, i * 60)
local l = Instance.new("Frame")
l.AnchorPoint = Vector2.new(0.5, 0.5)
l.Position = UDim2.fromScale(0.5, 0.5)
l.Size = UDim2.fromScale(0.004, 1)
l.BackgroundColor3 = CFG.Sand
l.BackgroundTransparency = 0.35
l.BorderSizePixel = 0
l.Parent = h
end
for i = 0, 11 do
local h = holder(spinInner, 0.62, i * 30)
local dot = Instance.new("Frame")
dot.AnchorPoint = Vector2.new(0.5, 0.5)
dot.Position = UDim2.fromScale(0.5, 0)
dot.Size = UDim2.fromScale(0.03, 0.03)
dot.BackgroundColor3 = CFG.SandLight
dot.BorderSizePixel = 0
dot.Parent = h
circle(dot)
end
local hour = holder(group, 1)
stick(hour, false, 0.014, 0.2, CFG.Sand, 0)
local minute = holder(group, 1)
stick(minute, false, 0.009, 0.34, CFG.SandLight, 0)
local hub = holder(group, 0.05)
hub.BackgroundTransparency = 0
hub.BackgroundColor3 = CFG.SandLight
circle(hub)
local t1 = life * 0.3
tween(group, t1, { Size = UDim2.fromScale(1, 1) }, Enum.EasingStyle.Back, Enum.EasingDirection.Out)
tween(group, t1, { GroupTransparency = 0.04 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
later(life * 0.62, function()
tween(group, life * 0.38, { GroupTransparency = 1, Size = UDim2.fromScale(1.15, 1.15) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
end)
tween(spinOuter, life, { Rotation = 80 * dir }, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
tween(spinInner, life, { Rotation = -120 * dir }, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
tween(minute, life * 0.75, { Rotation = 1440 * dir }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
tween(hour, life * 0.75, { Rotation = 360 * dir }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
end
local function flare(position, size, life)
local p = anchorPart(position, Vector3.new(0.2, 0.2, 0.2), life + 0.4)
local bb = Instance.new("BillboardGui")
bb.Name = "ImpactFlare"
bb.Adornee = p
bb.Size = UDim2.fromScale(size, size)
bb.AlwaysOnTop = true
bb.LightInfluence = 0
bb.Parent = p
local function circle(f)
local c = Instance.new("UICorner")
c.CornerRadius = UDim.new(0.5, 0)
c.Parent = f
end
local function disc(scale, color, transparency)
local f = Instance.new("Frame")
f.AnchorPoint = Vector2.new(0.5, 0.5)
f.Position = UDim2.fromScale(0.5, 0.5)
f.Size = UDim2.fromScale(scale, scale)
f.BackgroundColor3 = color
f.BackgroundTransparency = transparency
f.BorderSizePixel = 0
f.Parent = bb
circle(f)
tween(f, life, { BackgroundTransparency = 1, Size = UDim2.fromScale(scale * 1.7, scale * 1.7) }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
end
disc(0.95, CFG.Sand, 0.93)
disc(0.66, CFG.Sand, 0.86)
disc(0.4, CFG.SandLight, 0.72)
disc(0.18, WHITE, 0.3)
local function ringFrame(startScale, endScale, thick, delay)
local f = Instance.new("Frame")
f.AnchorPoint = Vector2.new(0.5, 0.5)
f.Position = UDim2.fromScale(0.5, 0.5)
f.Size = UDim2.fromScale(startScale, startScale)
f.BackgroundTransparency = 1
f.BorderSizePixel = 0
f.Parent = bb
circle(f)
local s = Instance.new("UIStroke")
s.Color = CFG.SandLight
s.Thickness = thick
s.Transparency = 1
s.Parent = f
later(delay, function()
s.Transparency = 0.05
tween(f, life, { Size = UDim2.fromScale(endScale, endScale) }, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
tween(s, life, { Thickness = 1, Transparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
end)
end
ringFrame(0.15, 1.6, 9, 0)
ringFrame(0.1, 1.05, 5, 0.07)
local function streak(w, h, rotation, color)
local f = Instance.new("Frame")
f.AnchorPoint = Vector2.new(0.5, 0.5)
f.Position = UDim2.fromScale(0.5, 0.5)
f.Size = UDim2.fromScale(w * 0.25, h)
f.Rotation = rotation
f.BackgroundColor3 = color
f.BackgroundTransparency = 0
f.BorderSizePixel = 0
f.Parent = bb
local g = Instance.new("UIGradient")
g.Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(0.5, 0),
NumberSequenceKeypoint.new(1, 1),
})
g.Parent = f
tween(f, life, { Size = UDim2.fromScale(w, h * 0.35), BackgroundTransparency = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
end
streak(3.2, 0.05, 0, WHITE)
streak(1.5, 0.035, 90, CFG.SandLight)
streak(1.9, 0.03, 35, CFG.SandLight)
streak(1.9, 0.03, -35, CFG.SandLight)
end
local function afterImage(char, from, to)
if not char then
return
end
for _, p in ipairs(char:GetChildren()) do
if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" and p.Transparency < 0.9 then
local ok, c = pcall(function()
return p:Clone()
end)
if ok and c then
for _, d in ipairs(c:GetChildren()) do
if not d:IsA("DataModelMesh") then
d:Destroy()
end
end
c.Anchored = true
c.CanCollide = false
c.CanTouch = false
c.CanQuery = false
c.CastShadow = false
c.Massless = true
c.Material = Enum.Material.Neon
c.Color = from or CFG.SandLight
c.Transparency = 0.5
pcall(function()
c.TextureID = ""
end)
c.CFrame = p.CFrame
c.Parent = folder
tween(c, CFG.AfterImageLife, { Transparency = 1, Color = to or CFG.Sand }, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
Debris:AddItem(c, CFG.AfterImageLife + 0.1)
end
end
end
end
-- extra effects: 3D shockwaves, ground cracks, flying rubble, spiral streaks, wisps, speed lines
local FX = (function()
local rings, chunks, helices = {}, {}, {}
local wisps, lineHolder
local lines = {}
local windTimer = 0
local api = {}
local function rand(a, b)
return a + (b - a) * math.random()
end
local function trailOn(p, color, half, life)
local a0 = Instance.new("Attachment")
a0.Position = Vector3.new(0, half, 0)
a0.Parent = p
local a1 = Instance.new("Attachment")
a1.Position = Vector3.new(0, -half, 0)
a1.Parent = p
local tr = Instance.new("Trail")
tr.Attachment0 = a0
tr.Attachment1 = a1
tr.Lifetime = life
tr.MinLength = 0.02
tr.FaceCamera = true
tr.LightEmission = 1
tr.LightInfluence = 0
tr.Color = ColorSequence.new(color)
tr.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.15), NumberSequenceKeypoint.new(1, 1) })
tr.WidthScale = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) })
tr.Parent = p
return tr
end
-- a ring in the XY plane of cf that grows (or shrinks) from r0 to r1
function api.ring(cf, r0, r1, life, color, thick, count)
count = count or 30
local segs = {}
for i = 1, count do
segs[i] = fxPart(Enum.PartType.Block, Vector3.new(0.05, 0.05, 0.05), cf, color, 1)
end
rings[#rings + 1] = { segs = segs, cf = cf, r0 = r0, r1 = r1, born = os.clock(), life = life, thick = thick or 0.4 }
end
function api.flatRing(position, r0, r1, life, color, thick, count)
api.ring(CFrame.new(position) * CFrame.Angles(math.pi / 2, 0, 0), r0, r1, life, color, thick, count)
end
function api.cracks(groundCF, length, count, life, color)
local base = groundCF.Position
color = color or CFG.SandLight
for i = 1, count do
local ang = i / count * math.pi * 2 + rand(-0.3, 0.3)
local p = base
for j = 1, 4 do
ang = ang + rand(-0.55, 0.55)
local step = length / 4 * rand(0.65, 1.15)
local q = p + Vector3.new(math.cos(ang) * step, 0, math.sin(ang) * step)
local w = 0.55 * (1 - (j - 1) / 4) + 0.08
local cf = CFrame.lookAt(p, q) * CFrame.new(0, 0, -step / 2)
local seg = fxPart(Enum.PartType.Block, Vector3.new(w, 0.08, step + w * 0.4), cf, color, 1)
later(0.025 * j, function()
seg.Transparency = 0.05
tween(seg, life, { Transparency = 1, Color = CFG.SandDark, Size = Vector3.new(0.05, 0.08, step) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
end)
Debris:AddItem(seg, life + 0.4)
p = q
end
end
end
-- rubble thrown from the ground; it hangs in mid-air while time is stopped
function api.rubble(position, count, power)
rayParams.FilterDescendantsInstances = { trackedChar, folder }
local hit = workspace:Raycast(position + Vector3.new(0, 4, 0), Vector3.new(0, -20, 0), rayParams)
local color, material = CFG.SandDark, Enum.Material.Slate
if hit then
pcall(function()
if hit.Instance:IsA("Terrain") then
color = hit.Instance:GetMaterialColor(hit.Material)
else
color = hit.Instance.Color
end
material = hit.Material
end)
end
local floor = hit and hit.Position.Y or position.Y
for _ = 1, count do
local s = rand(0.3, 1.1) * power
local ang = rand(0, math.pi * 2)
local start = position + Vector3.new(math.cos(ang) * rand(2, 9), 0.3, math.sin(ang) * rand(2, 9))
local p = fxPart(Enum.PartType.Block, Vector3.new(s, s * rand(0.6, 1.4), s), CFrame.new(start), color, 0)
pcall(function()
p.Material = material
end)
chunks[#chunks + 1] = {
p = p, size = p.Size, pos = start, floor = floor, age = 0, life = rand(1.4, 2.2), air = 0,
vel = Vector3.new(math.cos(ang) * rand(3, 14), rand(22, 46), math.sin(ang) * rand(3, 14)) * power,
rot = CFrame.Angles(rand(0, 6), rand(0, 6), rand(0, 6)), spin = Vector3.new(rand(-6, 6), rand(-6, 6), rand(-6, 6)),
}
end
while #chunks > 140 do
table.remove(chunks, 1).p:Destroy()
end
end
-- glowing streaks that spiral around whatever getCenter returns
function api.helix(getCenter, radius, y0, y1, life, color, strands)
for i = 1, strands do
local p = fxPart(Enum.PartType.Ball, Vector3.new(0.4, 0.4, 0.4), CFrame.new(getCenter() + Vector3.new(0, y0, 0)), color, 1)
local tr = trailOn(p, color, 0.3, 0.3)
helices[#helices + 1] = { p = p, trail = tr, center = getCenter, r = radius, y0 = y0, y1 = y1, born = os.clock(), life = life, phase = i / strands * math.pi * 2 }
end
end
function api.wisps(center, alpha, t, radius)
if not wisps then
if alpha <= 0.01 then
return
end
wisps = {}
for i = 1, 3 do
local p = fxPart(Enum.PartType.Ball, Vector3.new(0.3, 0.3, 0.3), CFrame.new(center), CFG.SandLight, 1)
wisps[i] = { p = p, trail = trailOn(p, CFG.Sand, 0.16, 0.45) }
end
end
for i, w in ipairs(wisps) do
local a = t * 2.1 + i * 2.094
w.p.CFrame = CFrame.new(center + Vector3.new(math.cos(a) * radius, math.sin(t * 1.7 + i * 2) * radius * 0.7, math.sin(a) * radius))
w.p.Transparency = 1 - 0.9 * alpha
w.trail.Enabled = alpha > 0.5
end
end
function api.wind(root, ad)
windTimer = windTimer - ad
if windTimer > 0 then
return
end
windTimer = 0.035
local v = root.AssemblyLinearVelocity
local flat = Vector3.new(v.X, 0, v.Z)
if flat.Magnitude < 10 then
return
end
local dir = flat.Unit
local side = Vector3.new(-dir.Z, 0, dir.X)
for _, s in ipairs({ -1, 1 }) do
local len = rand(4, 10)
local start = root.Position + side * (s * rand(3, 9)) + Vector3.new(0, rand(-2, 5), 0) + dir * rand(4, 22)
local cf = CFrame.lookAt(start, start + dir)
local p = fxPart(Enum.PartType.Block, Vector3.new(0.09, 0.09, len), cf, CFG.SandLight, 0.45)
tween(p, 0.22, { CFrame = cf * CFrame.new(0, 0, 14), Transparency = 1, Size = Vector3.new(0.03, 0.03, len * 1.6) }, Enum.EasingStyle.Linear)
Debris:AddItem(p, 0.25)
end
end
function api.speedLines(amount)
if not gui then
return
end
if not lineHolder then
lineHolder = Instance.new("Frame")
lineHolder.Name = "SpeedLines"
lineHolder.Size = UDim2.fromScale(1, 1)
lineHolder.BackgroundTransparency = 1
lineHolder.Visible = false
lineHolder.Parent = gui
for i = 1, 36 do
local f = Instance.new("Frame")
f.AnchorPoint = Vector2.new(0.5, 0.5)
f.BorderSizePixel = 0
f.BackgroundColor3 = (i % 4 == 0) and CFG.Sand or WHITE
f.BackgroundTransparency = 1
f.Parent = lineHolder
local g = Instance.new("UIGradient")
g.Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) })
g.Parent = f
lines[i] = f
end
end
local cam = workspace.CurrentCamera
if amount < 0.05 or not cam or not CFG.ScreenFX then
lineHolder.Visible = false
return
end
lineHolder.Visible = true
local vp = cam.ViewportSize
for _, f in ipairs(lines) do
if math.random() < 0.28 or f.Size.X.Offset == 0 then
local a = rand(0, math.pi * 2)
local c, s = math.cos(a), math.sin(a)
local edge = math.min(vp.X / 2 / math.max(math.abs(c), 0.001), vp.Y / 2 / math.max(math.abs(s), 0.001))
local len = edge * rand(0.18, 0.5)
f.Position = UDim2.new(0.5, c * (edge - len * 0.4), 0.5, s * (edge - len * 0.4))
f.Size = UDim2.fromOffset(len, rand(1, 3.5))
f.Rotation = math.deg(a)
end
f.BackgroundTransparency = 1 - 0.6 * math.min(amount, 1)
end
end
function api.update(ad, frozen)
local now = os.clock()
for i = #rings, 1, -1 do
local r = rings[i]
local a = (now - r.born) / r.life
if a >= 1 then
for _, p in ipairs(r.segs) do
p:Destroy()
end
table.remove(rings, i)
else
local radius = r.r0 + (r.r1 - r.r0) * (1 - (1 - a) ^ 3)
local thick = math.max(0.05, r.thick * (1 - a))
local len = math.max(0.05, math.pi * 2 * radius / #r.segs * 1.08)
for j, p in ipairs(r.segs) do
local ang = j / #r.segs * math.pi * 2
p.Size = Vector3.new(len, thick, thick)
p.CFrame = r.cf * CFrame.new(math.cos(ang) * radius, math.sin(ang) * radius, 0) * CFrame.Angles(0, 0, ang + math.pi / 2)
p.Transparency = 0.08 + 0.92 * a * a
end
end
end
for i = #chunks, 1, -1 do
local c = chunks[i]
c.air = c.air + ad
if not (frozen and c.air > 0.3) then
c.age = c.age + ad
c.vel = c.vel - Vector3.new(0, 90 * ad, 0)
c.pos = c.pos + c.vel * ad
c.rot = c.rot * CFrame.Angles(c.spin.X * ad, c.spin.Y * ad, c.spin.Z * ad)
if c.pos.Y < c.floor and c.vel.Y < 0 then
c.pos = Vector3.new(c.pos.X, c.floor, c.pos.Z)
c.vel = Vector3.new(0, 0, 0)
c.spin = Vector3.new(0, 0, 0)
end
end
if c.age >= c.life then
c.p:Destroy()
table.remove(chunks, i)
else
local shrink = math.clamp((c.life - c.age) / 0.4, 0.05, 1)
c.p.Size = c.size * shrink
c.p.CFrame = CFrame.new(c.pos) * c.rot
end
end
for i = #helices, 1, -1 do
local h = helices[i]
local a = (now - h.born) / h.life
if a >= 1 then
h.p.Transparency = 1
h.trail.Enabled = false
Debris:AddItem(h.p, 0.4)
table.remove(helices, i)
else
local ang = h.phase + a * 11
local radius = h.r * (1 - 0.55 * a)
h.p.CFrame = CFrame.new(h.center() + Vector3.new(math.cos(ang) * radius, h.y0 + (h.y1 - h.y0) * a, math.sin(ang) * radius))
h.p.Transparency = 0.1 + 0.8 * a * a
end
end
end
return api
end)()
local lastGround = CFrame.new()
local function dustBurst(cf, amount)
dustPart.CFrame = cf
dust:Emit(amount)
end
-- jump, landing, boost and time stop effects
FX.RED_LIGHT = Color3.fromRGB(255, 142, 126)
function FX.jumpBurst(root)
local ground = groundAt(root)
local gp = ground.Position
groundRing(ground, 24, 0.5, 11, 0.1)
FX.flatRing(gp + Vector3.new(0, 0.4, 0), 2, 13, 0.45, CFG.SandLight, 0.55, 28)
for _ = 1, 10 do
local ang = rnd(0, math.pi * 2)
local start = gp + Vector3.new(math.cos(ang) * rnd(1.5, 4), rnd(1, 3), math.sin(ang) * rnd(1.5, 4))
local len = rnd(3, 6)
local streak = fxPart(Enum.PartType.Block, Vector3.new(0.14, len, 0.14), CFrame.new(start), CFG.SandLight, 0.2)
tween(streak, 0.35, { CFrame = CFrame.new(start + Vector3.new(0, rnd(7, 13), 0)), Size = Vector3.new(0.03, len * 1.5, 0.03), Transparency = 1 })
Debris:AddItem(streak, 0.4)
end
dustBurst(ground, 18)
impact(0, 0, 0.18, 4)
end
function FX.landing(root, speed)
local power = math.clamp((speed - 60) / 100, 0, 1)
local ground = groundAt(root)
local gp = ground.Position
groundRing(ground, 22 + 30 * power, 0.6, 10 + 8 * power, 0)
FX.flatRing(gp + Vector3.new(0, 0.5, 0), 2, 12 + 16 * power, 0.5, CFG.SandLight, 0.5 + 0.4 * power, 36)
dustBurst(ground, math.floor(16 + 30 * power))
FX.cracks(ground, 8 + 14 * power, 7 + math.floor(4 * power), 1.4)
FX.rubble(gp, 6 + math.floor(16 * power), 0.5 + 0.5 * power)
strikeFlash(gp + Vector3.new(0, 3, 0), 25 + 30 * power, 4 + 4 * power, 0.3)
impact(0.1 + 0.25 * power, 2 + 5 * power, 0.3 + 0.6 * power, -3 - 5 * power)
end
-- a short crackle of red lightning around the body
function FX.zap(center)
local pts = boltPoints(center + randomUnit() * rnd(1.8, 3.2), center + randomUnit() * rnd(1.8, 3.2), 3, 1.1)
for i = 1, #pts - 1 do
local p0, p1 = pts[i], pts[i + 1]
local len = (p1 - p0).Magnitude
if len > 0.01 then
local seg = fxPart(Enum.PartType.Block, Vector3.new(0.11, 0.11, len), CFrame.lookAt(p0, p1) * CFrame.new(0, 0, -len / 2), i == 2 and FX.RED_LIGHT or CFG.StaminaColor, 0.05)
Debris:AddItem(seg, 0.09)
end
end
end
function FX.boostIgnite(root)
local look = root.CFrame.LookVector
local flat = Vector3.new(look.X, 0, look.Z)
flat = flat.Magnitude > 0.01 and flat.Unit or Vector3.new(0, 0, -1)
for i = 0, 2 do
later(i * 0.07, function()
local c = root.Position - flat * (i * 3)
FX.ring(CFrame.lookAt(c, c + flat), 1.5, 9 + i * 3, 0.38, i == 1 and CFG.SandLight or CFG.StaminaColor, 0.6, 30)
end)
end
for _ = 1, 6 do
FX.zap(root.Position)
end
dome(root.Position, 2, 13, 0.35, CFG.StaminaColor, Enum.Material.ForceField, 0.2)
end
function FX.boostEnd(root)
FX.ring(CFrame.new(root.Position) * CFrame.Angles(math.pi / 2, 0, 0), 9, 1, 0.3, CFG.StaminaColor, 0.45, 28)
dustBurst(groundAt(root), 8)
end
-- every frame while boosting: crackle, plus two burning tracks on the ground
function FX.boostTick(root, ad, grounded)
FX.zapTimer = (FX.zapTimer or 0) - ad
if FX.zapTimer <= 0 then
FX.zapTimer = 0.07
FX.zap(root.Position)
end
FX.trackTimer = (FX.trackTimer or 0) - ad
if not grounded or FX.trackTimer > 0 then
return
end
FX.trackTimer = 0.04
local v = root.AssemblyLinearVelocity
local flat = Vector3.new(v.X, 0, v.Z)
if flat.Magnitude < 20 then
return
end
local ground = groundAt(root).Position
local dir = flat.Unit
local side = Vector3.new(-dir.Z, 0, dir.X)
local len = math.clamp(flat.Magnitude * 0.05, 2, 8)
for _, sgn in ipairs({ -1, 1 }) do
local at = ground + side * (sgn * 0.8) - dir * (len / 2)
local track = fxPart(Enum.PartType.Block, Vector3.new(0.35, 0.06, len), CFrame.lookAt(at, at + dir), FX.RED_LIGHT, 0.15)
tween(track, 0.55, { Transparency = 1, Color = CFG.StaminaColor, Size = Vector3.new(0.05, 0.06, len) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
Debris:AddItem(track, 0.6)
end
end
-- one pulse per second of stopped time; the last three turn red and hit harder
function FX.timeTick(root, urgent)
local color = urgent and CFG.StaminaColor or CFG.SandLight
local at = root.Position
FX.flatRing(at - Vector3.new(0, 2.4, 0), 2, urgent and 34 or 22, 0.55, color, urgent and 0.6 or 0.3, 40)
if urgent then
FX.ring(CFrame.lookAt(at, at + root.CFrame.LookVector), 2, 14, 0.4, color, 0.35, 32)
impact(0.08, 2, 0.15, -2.5)
else
impact(0, 0, 0, -1.2)
end
end
local function summonFx(root)
local ground = groundAt(root)
lastGround = ground
local gp = ground.Position
bolt(gp + Vector3.new(rnd(-10, 10), 110, rnd(-10, 10)), gp, 0.9, 0.5, 7, 5)
for i = 1, 3 do
later(0.06 * i, function()
strikeAround(gp, 14, 34, 0.6, 0.4)
end)
end
pillar(gp, 240, 4.5, 0.55)
strikeFlash(gp + Vector3.new(0, 5, 0), 70, 10, 0.45)
sigil(ground, 30, 1.8, 1)
groundRing(ground, 46, 0.7, 20, 0)
later(0.12, function()
groundRing(ground, 66, 0.95, 12, 0.3)
end)
dustBurst(ground, 34)
FX.cracks(ground, 22, 10, 1.6)
FX.rubble(gp, 18, 1)
FX.flatRing(gp + Vector3.new(0, 0.6, 0), 2, 26, 0.75, CFG.SandLight, 0.7, 40)
fx.CFrame = CFrame.new(handle.Position)
gather:Emit(math.floor(70 * k))
flash = math.max(flash, 0.6)
impact(0.8, 6, 0.6, 8, 0.95)
later(0.1, function()
impact(0.5, 3, 0.4, 4)
end)
playSfx(root)
end
local function standEcho(scale, life)
local c = handle:Clone()
if not c then
return
end
for _, d in ipairs(c:GetChildren()) do
if not d:IsA("DataModelMesh") then
d:Destroy()
end
end
c.Anchored = true
c.Material = Enum.Material.Neon
c.Color = CFG.SandLight
c.Transparency = 0.45
pcall(function()
c.TextureID = ""
end)
local mesh = c:FindFirstChildOfClass("SpecialMesh")
if mesh then
mesh.TextureId = ""
tween(mesh, life, { Scale = mesh.Scale * scale })
end
c.Parent = folder
tween(c, life, { Size = c.Size * scale, Transparency = 1 })
Debris:AddItem(c, life + 0.1)
end
local function materializeFx()
local sp = handle.Position
standEcho(1.8, 0.45)
later(0.1, function()
standEcho(1.45, 0.4)
end)
burst:Emit(math.floor(90 * k))
puff:Emit(math.floor(16 * k))
haze:Emit(14)
glints:Emit(math.floor(16 * k))
bolt(sp + Vector3.new(rnd(-6, 6), 100, rnd(-6, 6)), sp, 0.7, 0.45, 6, 4)
arcs(sp, 6)
flare(sp, span * 3.4, 0.6)
dome(sp, span * 0.25, span * 4.5, 0.5, CFG.SandLight, Enum.Material.Neon, 0.3)
dome(sp, span * 0.25, span * 6.5, 0.7, CFG.Sand, Enum.Material.ForceField, 0.45)
rays(sp, 18, span * 0.35, span * 3, 0.45, 0.1 * k, false)
groundRing(lastGround, 40, 0.85, 16, 0.2)
FX.helix(function()
return handle.Position
end, span * 1.1, -span * 0.9, span * 1.1, 1.1, CFG.SandLight, 5)
FX.ring(CFrame.lookAt(sp, sp + handle.CFrame.LookVector), span * 0.3, span * 3.2, 0.55, CFG.SandLight, 0.5, 34)
strikeFlash(sp, 40, 8, 0.4)
flash = 1
pulse = 1
impact(0.3, 4, 0.7, -6)
end
local function unsummonFx(root)
local ground = groundAt(root)
local gp = ground.Position
local sp = handle.Position
burst:Emit(math.floor(90 * k))
puff:Emit(math.floor(14 * k))
haze:Emit(10)
glints:Emit(math.floor(12 * k))
bolt(sp + Vector3.new(rnd(-6, 6), 100, rnd(-6, 6)), sp, 0.8, 0.5, 6, 5)
arcs(sp, 4)
flare(sp, span * 3, 0.55)
dome(sp, span * 0.3, span * 5.5, 0.55, CFG.SandLight, Enum.Material.Neon, 0.35)
rays(sp, 16, span * 0.4, span * 3.2, 0.45, 0.1 * k, false)
rays(sp, 10, span * 0.2, span * 2.4, 0.4, 0.08 * k, true)
pillar(gp, 240, 3.2, 0.45)
strikeFlash(gp + Vector3.new(0, 5, 0), 60, 9, 0.4)
sigil(ground, 26, 1.3, -1)
groundRing(ground, 52, 0.8, 16, 0)
dustBurst(ground, 24)
FX.cracks(ground, 18, 8, 1.2)
FX.rubble(gp, 10, 0.75)
FX.flatRing(gp + Vector3.new(0, 0.6, 0), 24, 1, 0.55, CFG.SandLight, 0.6, 40)
FX.helix(function()
return sp
end, span * 1.3, span, -span, 0.8, CFG.Sand, 4)
for i = 1, 3 do
later(0.07 * i, function()
strikeAround(gp, 14, 34, 0.6, 0.4)
end)
end
flash = 1
pulse = 1
impact(0.8, 6, 0.55, -8)
later(0.1, function()
impact(0.5, 3, 0.4, -4)
end)
playSfx(root)
end
local function findPair(char)
local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso")
if not torso then
return
end
for _, a in ipairs(handle:GetChildren()) do
if a:IsA("Attachment") then
local t = torso:FindFirstChild(a.Name)
if t and t:IsA("Attachment") then
return t, a
end
end
end
end
local function setup(char)
trackedChar, rel = char, nil
local root = char:WaitForChild("HumanoidRootPart", 10)
if not root then
return
end
local deadline = os.clock() + 4
local a0, a1 = findPair(char)
while not a0 and os.clock() < deadline and trackedChar == char do
task.wait(0.1)
a0, a1 = findPair(char)
end
if trackedChar ~= char then
return
end
rel = a0 and root.CFrame:ToObjectSpace(a0.WorldCFrame * a1.CFrame:Inverse())
or CFrame.new(0, 0.3, 0.8)
end
local function fade(base, v)
return 1 - (1 - math.clamp(base, 0, 1)) * v
end
local animation = Instance.new("Animation")
animation.Name = "TheWorldStandAnim"
animation.AnimationId = "rbxassetid://" .. CFG.AnimId
local active, runId = false, 0
local track, runAnimator, lockedAnimator, animateScript
local runningForward = false
local animLocked = false
local activeChar, diedConn, moveConn, jumpConn, tool
local jumpHum, jumpProp, jumpOrig, jumpFast, jumpIsFast
local dashFx
local function enforceAnimation()
if not (animLocked and track and lockedAnimator) then
return
end
for _, other in ipairs(lockedAnimator:GetPlayingAnimationTracks()) do
if other ~= track then
other:Stop(0)
end
end
if not track.IsPlaying then
track:Play(0.1, 1, 1)
end
end
local function lockAnimations(char, animator)
lockedAnimator = animator
animLocked = true
local a = char:FindFirstChild("Animate")
if a and a:IsA("BaseScript") and not a.Disabled then
a.Disabled = true
animateScript = a
end
enforceAnimation()
end
local function endRunAnim()
animLocked = false
lockedAnimator = nil
if track then
pcall(function()
track:Stop(0.15)
end)
end
if animateScript then
pcall(function()
animateScript.Disabled = false
end)
animateScript = nil
end
end
local function stopAnimation()
endRunAnim()
track = nil
runAnimator = nil
end
local function keyframeId()
local ok, result = pcall(function()
local ks = game:GetObjects("rbxassetid://" .. CFG.AnimId)[1]
if ks and ks:IsA("KeyframeSequence") then
return game:GetService("KeyframeSequenceProvider"):RegisterKeyframeSequence(ks)
end
end)
return ok and result or nil
end
local function beginRunAnim()
if not (activeChar and track and runAnimator) then
return
end
track:Play(0.1, 1, 1)
lockAnimations(activeChar, runAnimator)
end
local function prepareAnimation(hum, id)
local animator = hum:FindFirstChildOfClass("Animator")
if not animator then
animator = Instance.new("Animator")
animator.Parent = hum
end
local function load()
local tr = animator:LoadAnimation(animation)
tr.Priority = Enum.AnimationPriority.Action4
tr.Looped = true
return tr
end
local function loaded(tr, seconds)
local deadline = os.clock() + seconds
while tr.Length <= 0 and os.clock() < deadline and active and runId == id do
task.wait()
end
return tr.Length > 0
end
local tr = load()
local ok = loaded(tr, 3)
if not (active and runId == id) then
return
end
if not ok then
local alt = keyframeId()
if alt and active and runId == id then
pcall(function()
animation.AnimationId = alt
end)
tr = load()
ok = loaded(tr, 3)
if not (active and runId == id) then
return
end
end
end
if not ok then
warn("[THE WORLD STAND] Animation " .. CFG.AnimId .. " would not load - default animations left alone.")
return
end
track = tr
runAnimator = animator
if runningForward then
beginRunAnim()
end
end
local function destroyDashFx()
if dashFx then
for _, inst in ipairs(dashFx.items) do
pcall(function()
inst:Destroy()
end)
end
dashFx = nil
end
end
local function buildDashFx(root, hum)
destroyDashFx()
local top = Instance.new("Attachment")
top.Name = "DashTop"
top.Position = Vector3.new(0, 2.3, 0)
top.Parent = root
local bottom = Instance.new("Attachment")
bottom.Name = "DashBottom"
bottom.Position = Vector3.new(0, -2.5, 0)
bottom.Parent = root
local feet = Instance.new("Attachment")
feet.Name = "DashFeet"
feet.Position = Vector3.new(0, -2.7, 0)
feet.Parent = root
local tr = Instance.new("Trail")
tr.Name = "DashTrail"
tr.Attachment0 = top
tr.Attachment1 = bottom
tr.Lifetime = 0.38
tr.MinLength = 0.04
tr.FaceCamera = true
tr.LightEmission = 0.85
tr.Color = sandGradient
tr.Transparency = ns({ { 0, 0.3 }, { 0.5, 0.65 }, { 1, 1 } })
tr.WidthScale = ns({ { 0, 1 }, { 1, 0.15 } })
tr.Enabled = false
tr.Parent = root
local dst = emitter("DashDust", feet, {
Texture = SMOKE,
Rate = 0,
Lifetime = NumberRange.new(0.5, 1),
Speed = NumberRange.new(2, 6),
Acceleration = Vector3.new(0, 1.5, 0),
Drag = 2,
Rotation = NumberRange.new(0, 360),
RotSpeed = NumberRange.new(-45, 45),
LightEmission = 0.2,
LockedToPart = false,
Size = ns({ { 0, 1.2 }, { 1, 4.5 } }),
Transparency = ns({ { 0, 0.55 }, { 0.4, 0.7 }, { 1, 1 } }),
})
local spk = emitter("DashSparks", feet, {
Texture = SPARKLE,
Rate = 0,
Lifetime = NumberRange.new(0.3, 0.6),
Speed = NumberRange.new(3, 9),
Acceleration = Vector3.new(0, 4, 0),
Drag = 1.5,
Rotation = NumberRange.new(0, 360),
RotSpeed = NumberRange.new(-180, 180),
LightEmission = 1,
LockedToPart = false,
Size = ns({ { 0, 0.55 }, { 1, 0.04 } }),
Transparency = ns({ { 0, 1 }, { 0.1, 0 }, { 0.7, 0.4 }, { 1, 1 } }),
})
dashFx = { items = { top, bottom, feet, tr }, trail = tr, dust = dst, sparks = spk, hum = hum, timer = 0 }
end
local senseFolder = Instance.new("Folder")
senseFolder.Name = "TheWorldStand_Sense"
senseFolder.Parent = workspace
local sensed = {}
local senseTimer = 0
local humModels = {}
local function trackHumanoid(inst)
if inst:IsA("Humanoid") and inst.Parent and inst.Parent:IsA("Model") then
humModels[inst.Parent] = inst
end
end
local senseConns = {
workspace.DescendantAdded:Connect(trackHumanoid),
workspace.DescendantRemoving:Connect(function(inst)
if inst:IsA("Humanoid") and humModels[inst.Parent] == inst then
humModels[inst.Parent] = nil
end
end),
}
task.spawn(function()
local n = 0
for _, inst in ipairs(workspace:GetDescendants()) do
if dead then
return
end
trackHumanoid(inst)
n = n + 1
if n % 2000 == 0 then
task.wait()
end
end
end)
local function removeSense(model)
local e = sensed[model]
if e then
e.hl:Destroy()
sensed[model] = nil
end
end
local function scanSenses(root)
for _, e in pairs(sensed) do
e.want = 0
end
local range = CFG.SenseRange
local found = {}
for model, hum in pairs(humModels) do
if not model.Parent or hum.Parent ~= model then
humModels[model] = nil
elseif model ~= trackedChar and hum.Health > 0 then
local mroot = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
if mroot then
local dist = (mroot.Position - root.Position).Magnitude
if dist <= range then
found[#found + 1] = { model = model, dist = dist }
end
end
end
end
table.sort(found, function(a, b)
return a.dist < b.dist
end)
for i = 1, math.min(#found, CFG.SenseMax) do
local model, dist = found[i].model, found[i].dist
local e = sensed[model]
if not e then
local hl = Instance.new("Highlight")
hl.Name = "SenseOutline"
hl.Adornee = model
hl.FillColor = CFG.SenseColor
hl.OutlineColor = CFG.SenseColor
hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
hl.FillTransparency = 1
hl.OutlineTransparency = 1
hl.Parent = senseFolder
e = { hl = hl, alpha = 0, want = 0 }
sensed[model] = e
end
e.want = math.clamp(1 - dist / (range * 1.4), 0.6, 1)
end
end
local function updateSenses(ad)
local beat = 0.88 + 0.12 * math.sin(os.clock() * 5)
for model, e in pairs(sensed) do
if not model.Parent then
removeSense(model)
else
local rate = e.want > e.alpha and 8 or 4
e.alpha = e.alpha + (e.want - e.alpha) * (1 - math.exp(-rate * ad))
if e.want == 0 and e.alpha < 0.02 then
removeSense(model)
else
e.hl.OutlineTransparency = 1 - e.alpha * 0.95 * beat
e.hl.FillTransparency = 1 - e.alpha * 0.25
end
end
end
end
local faceAcc
local function removeMask()
if faceAcc then
faceAcc:Destroy()
faceAcc = nil
end
end
local stamina, exhausted, regenWait = CFG.StaminaMax, false, 0
local barShow, shownStamina, ghostStamina, barAng, fadeBody = 0, CFG.StaminaMax, CFG.StaminaMax, nil, 1
local prevStamina, barHit = CFG.StaminaMax, 0
local ui = (function()
local L, T = CFG.BarLength, CFG.BarThickness
local W = T + 0.7
local edge, headH, labelH, gap = 0.16, 0.34, 0.3, 0.1
local H = edge + headH + gap + L + gap + labelH + edge
local trackY = edge + headH + gap
local labelY = trackY + L + gap
local emY = (edge + headH / 2) / H
local red = CFG.StaminaColor
local hot = Color3.fromRGB(255, 128, 114)
local deep = Color3.fromRGB(118, 14, 28)
local ice = Color3.fromRGB(255, 228, 224)
local CENTER = Vector2.new(0.5, 0.5)
local function new(class, props, parent)
local o = Instance.new(class)
for key, value in pairs(props) do
o[key] = value
end
o.Parent = parent
return o
end
local function round(inst, r)
new("UICorner", { CornerRadius = UDim.new(r or 0.5, 0) }, inst)
end
local board = new("BillboardGui", {
Name = "TheWorldStand_Stamina",
Size = UDim2.fromScale(W, H),
AlwaysOnTop = true,
LightInfluence = 0,
ResetOnSpawn = false,
Enabled = false,
}, (gui and gui.Parent) or workspace)
local halo = new("Frame", {
Name = "Halo",
AnchorPoint = CENTER,
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromScale(1.16, 1.05),
BackgroundTransparency = 1,
BorderSizePixel = 0,
}, board)
round(halo, 0.22)
local haloStroke = new("UIStroke", { Color = red, Thickness = 6, Transparency = 1 }, halo)
local card = new("Frame", {
Name = "Card",
AnchorPoint = CENTER,
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromScale(1, 1),
BackgroundColor3 = WHITE,
BackgroundTransparency = 1,
BorderSizePixel = 0,
}, board)
round(card, 0.2)
new("UIGradient", {
Color = ColorSequence.new(Color3.fromRGB(36, 12, 17), Color3.fromRGB(8, 3, 5)),
Rotation = 90,
}, card)
local stroke = new("UIStroke", { Color = WHITE, Thickness = 1.6, Transparency = 1 }, card)
local strokeGrad = new("UIGradient", {
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, Color3.fromRGB(96, 16, 24)),
ColorSequenceKeypoint.new(0.35, Color3.fromRGB(236, 70, 66)),
ColorSequenceKeypoint.new(0.5, ice),
ColorSequenceKeypoint.new(0.65, Color3.fromRGB(236, 70, 66)),
ColorSequenceKeypoint.new(1, Color3.fromRGB(96, 16, 24)),
}),
Rotation = 90,
}, stroke)
local dsz = 0.2
local diamond = new("Frame", {
Name = "Emblem",
AnchorPoint = CENTER,
Position = UDim2.fromScale(0.5, emY),
Size = UDim2.fromScale(dsz / W, dsz / H),
Rotation = 45,
BackgroundTransparency = 1,
BorderSizePixel = 0,
}, card)
local dStroke = new("UIStroke", { Color = hot, Thickness = 1.6, Transparency = 1 }, diamond)
local dCore = new("Frame", {
AnchorPoint = CENTER,
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromScale(0.42, 0.42),
BackgroundColor3 = ice,
BackgroundTransparency = 1,
BorderSizePixel = 0,
}, diamond)
local crossA = new("Frame", {
AnchorPoint = CENTER,
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromScale(0.8, 0.12),
BackgroundColor3 = Color3.fromRGB(255, 80, 80),
BackgroundTransparency = 1,
BorderSizePixel = 0,
}, diamond)
local crossB = new("Frame", {
AnchorPoint = CENTER,
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromScale(0.12, 0.8),
BackgroundColor3 = Color3.fromRGB(255, 80, 80),
BackgroundTransparency = 1,
BorderSizePixel = 0,
}, diamond)
local wings = {}
for _, side in ipairs({ -1, 1 }) do
local wing = new("Frame", {
Name = "Wing",
AnchorPoint = CENTER,
Position = UDim2.fromScale(0.5 + side * 0.26 / W, emY),
Size = UDim2.fromScale(0.18 / W, 0.022 / H),
BackgroundColor3 = ice,
BackgroundTransparency = 1,
BorderSizePixel = 0,
}, card)
new("UIGradient", {
Transparency = NumberSequence.new(side < 0
and { NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0) }
or { NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1) }),
}, wing)
wings[#wings + 1] = wing
end
local ruler = {}
local tickLen = (W - T) / 2 - 0.16
for _, p in ipairs({ 0, 0.25, 0.5, 0.75, 1 }) do
for _, side in ipairs({ -1, 1 }) do
local len = (p == 0.5) and tickLen or tickLen * 0.6
local tk = new("Frame", {
AnchorPoint = CENTER,
Position = UDim2.fromScale(0.5 + side * (T / 2 + 0.06 + len / 2) / W, (trackY + L * (1 - p)) / H),
Size = UDim2.fromScale(len / W, 0.022 / H),
BackgroundColor3 = hot,
BackgroundTransparency = 1,
BorderSizePixel = 0,
}, card)
ruler[#ruler + 1] = { f = tk, p = p }
end
end
local pctColor = Color3.fromRGB(255, 226, 226)
local pctLabel = new("TextLabel", {
Name = "Percent",
Position = UDim2.fromScale(0.04, labelY / H),
Size = UDim2.fromScale(0.92, labelH / H),
BackgroundTransparency = 1,
Font = Enum.Font.GothamBlack,
TextScaled = true,
TextXAlignment = Enum.TextXAlignment.Center,
TextColor3 = pctColor,
TextTransparency = 1,
TextStrokeColor3 = Color3.fromRGB(20, 2, 4),
TextStrokeTransparency = 1,
Text = "100%",
}, card)
local trackFrame = new("Frame", {
Name = "Track",
AnchorPoint = Vector2.new(0.5, 0),
Position = UDim2.fromScale(0.5, trackY / H),
Size = UDim2.fromScale(T / W, L / H),
BackgroundColor3 = Color3.fromRGB(6, 2, 4),
BackgroundTransparency = 1,
BorderSizePixel = 0,
}, card)
round(trackFrame)
local trackStroke = new("UIStroke", { Color = Color3.fromRGB(120, 24, 30), Thickness = 1, Transparency = 1 }, trackFrame)
new("UIPadding", {
PaddingLeft = UDim.new(0.14, 0),
PaddingRight = UDim.new(0.14, 0),
PaddingTop = UDim.new(0.012, 0),
PaddingBottom = UDim.new(0.012, 0),
}, trackFrame)
local ghost = new("Frame", {
Name = "Ghost",
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.fromScale(0, 1),
Size = UDim2.fromScale(1, 1),
BackgroundColor3 = Color3.fromRGB(255, 214, 206),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 1,
}, trackFrame)
round(ghost)
local fill = new("Frame", {
Name = "Fill",
AnchorPoint = Vector2.new(0, 1),
Position = UDim2.fromScale(0, 1),
Size = UDim2.fromScale(1, 1),
BackgroundColor3 = WHITE,
BackgroundTransparency = 1,
BorderSizePixel = 0,
ClipsDescendants = true,
ZIndex = 2,
}, trackFrame)
round(fill)
new("UIGradient", {
Color = ColorSequence.new({
ColorSequenceKeypoint.new(0, hot),
ColorSequenceKeypoint.new(0.45, red),
ColorSequenceKeypoint.new(1, deep),
}),
Rotation = 90,
}, fill)
local gloss = new("Frame", {
Name = "Gloss",
Position = UDim2.fromScale(0.16, 0.02),
Size = UDim2.fromScale(0.22, 0.96),
BackgroundColor3 = WHITE,
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 3,
}, fill)
round(gloss)
local band = new("Frame", {
Name = "Shimmer",
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.fromScale(0, 1),
Size = UDim2.fromScale(1, 0.22),
BackgroundColor3 = WHITE,
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 3,
}, fill)
new("UIGradient", {
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(0.5, 0),
NumberSequenceKeypoint.new(1, 1),
}),
Rotation = 90,
}, band)
local ticks = {}
for i = 1, 9 do
ticks[i] = new("Frame", {
Name = "Tick" .. i,
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.fromScale(0, i / 10),
Size = UDim2.fromScale(1, 0.014),
BackgroundColor3 = Color3.fromRGB(10, 4, 6),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 4,
}, trackFrame)
end
local capGlow = new("Frame", {
Name = "CapGlow",
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.fromScale(0, 0),
Size = UDim2.fromScale(1, 0.07),
BackgroundColor3 = hot,
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 4,
}, trackFrame)
new("UIGradient", {
Transparency = NumberSequence.new({
NumberSequenceKeypoint.new(0, 1),
NumberSequenceKeypoint.new(0.5, 0),
NumberSequenceKeypoint.new(1, 1),
}),
Rotation = 90,
}, capGlow)
local cap = new("Frame", {
Name = "Cap",
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.fromScale(0, 0),
Size = UDim2.fromScale(1, 0.016),
BackgroundColor3 = ice,
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 5,
}, trackFrame)
round(cap)
local mark = new("Frame", {
Name = "RecoverMark",
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.fromScale(0, 1 - CFG.StaminaRecover),
Size = UDim2.fromScale(1, 0.014),
BackgroundColor3 = WHITE,
BackgroundTransparency = 1,
BorderSizePixel = 0,
Visible = false,
ZIndex = 5,
}, trackFrame)
return {
board = board, halo = halo, haloStroke = haloStroke, card = card, stroke = stroke, strokeGrad = strokeGrad,
halfWidth = W / 2, red = red, hot = hot, ice = ice,
diamond = diamond, dStroke = dStroke, dCore = dCore, crossA = crossA, crossB = crossB, wings = wings,
ruler = ruler,
track = trackFrame, trackStroke = trackStroke, ghost = ghost,
fill = fill, gloss = gloss, band = band, cap = cap, capGlow = capGlow, ticks = ticks, mark = mark,
pct = pctLabel, pctColor = pctColor,
}
end)()
local BODY_HALF = 2
local function updateStamina(ad, root)
if regenWait > 0 then
regenWait = regenWait - ad
elseif stamina < CFG.StaminaMax then
stamina = math.min(CFG.StaminaMax, stamina + CFG.StaminaRegen * ad)
end
if exhausted and stamina >= CFG.StaminaMax * CFG.StaminaRecover then
exhausted = false
end
local drop = prevStamina - stamina
prevStamina = stamina
if drop > 2.5 then
barHit = 1
end
barHit = barHit * math.exp(-7 * ad)
local cam = workspace.CurrentCamera
local usable = cam ~= nil and root ~= nil and (cam.CFrame.Position - root.Position).Magnitude > 3
local show = (usable and (active or stamina < CFG.StaminaMax - 0.05)) and 1 or 0
barShow = barShow + (show - barShow) * (1 - math.exp(-8 * ad))
if not usable or barShow < 0.02 then
ui.board.Enabled = false
shownStamina, ghostStamina = stamina, stamina
return
end
local rv = cam.CFrame.RightVector
local goalAng = (rv.X * rv.X + rv.Z * rv.Z > 1e-4) and math.atan2(rv.Z, rv.X) or (barAng or 0)
barAng = barAng or goalAng
barAng = barAng + ((goalAng - barAng + math.pi) % (2 * math.pi) - math.pi) * (1 - math.exp(-16 * ad))
local offset = Vector3.new(math.cos(barAng) * CFG.BarSide, CFG.BarHeight + math.sin(os.clock() * CFG.BarBobSpeed) * CFG.BarBob, math.sin(barAng) * CFG.BarSide)
if ui.board.Adornee ~= root then
ui.board.Adornee = root
end
ui.board.StudsOffsetWorldSpace = offset
ui.board.Enabled = true
local gp = cam:WorldToViewportPoint(root.Position + offset)
local rp = cam:WorldToViewportPoint(root.Position)
local fadeGoal = 1
if gp.Z > 0 and rp.Z > 0 then
local pxPerStud = cam.ViewportSize.Y / (2 * math.tan(math.rad(cam.FieldOfView) * 0.5))
local halfBody = BODY_HALF * pxPerStud / rp.Z
local halfGauge = ui.halfWidth * pxPerStud / gp.Z
local overlap = math.clamp((halfBody + halfGauge - math.abs(gp.X - rp.X)) / (2 * halfGauge), 0, 1)
fadeGoal = 1 - 0.8 * overlap
end
fadeBody = fadeBody + (fadeGoal - fadeBody) * (1 - math.exp(-12 * ad))
shownStamina = shownStamina + (stamina - shownStamina) * (1 - math.exp(-14 * ad))
if ghostStamina > shownStamina then
ghostStamina = ghostStamina + (shownStamina - ghostStamina) * (1 - math.exp(-2.4 * ad))
else
ghostStamina = shownStamina
end
local frac = math.clamp(shownStamina / CFG.StaminaMax, 0, 1)
local gfrac = math.clamp(ghostStamina / CFG.StaminaMax, 0, 1)
local t = os.clock()
local a = barShow * fadeBody
local low = not exhausted and frac < 0.25
local lowPulse = low and (0.5 + 0.5 * math.sin(t * 7)) or 0
local throb = exhausted and (0.5 + 0.5 * math.sin(t * 8)) or 0
local hit = barHit
local greyed = WHITE:Lerp(Color3.fromRGB(105, 105, 118), throb)
local jit = (exhausted and 0.01 or 0) + hit * 0.012
if jit > 0 then
ui.card.Position = UDim2.fromScale(0.5 + (math.random() - 0.5) * 2 * jit, 0.5 + (math.random() - 0.5) * jit)
else
ui.card.Position = UDim2.fromScale(0.5, 0.5)
end
ui.haloStroke.Color = ui.red:Lerp(ui.ice, throb * 0.6)
ui.haloStroke.Transparency = 1 - a * (0.12 + 0.22 * lowPulse + 0.3 * hit + 0.2 * throb)
ui.card.BackgroundTransparency = 1 - 0.72 * a
ui.stroke.Color = greyed
ui.stroke.Transparency = 1 - 0.85 * a
ui.strokeGrad.Rotation = (t * 70) % 360
ui.track.BackgroundTransparency = 1 - 0.88 * a
ui.trackStroke.Transparency = 1 - 0.8 * a
local ghostGap = math.clamp((gfrac - frac) * 14, 0, 1)
ui.ghost.Size = UDim2.fromScale(1, gfrac)
ui.ghost.BackgroundTransparency = 1 - 0.6 * a * ghostGap
ui.fill.Size = UDim2.fromScale(1, frac)
ui.fill.BackgroundTransparency = 1 - a * (1 - 0.3 * lowPulse)
ui.fill.BackgroundColor3 = greyed
ui.gloss.BackgroundTransparency = 1 - 0.2 * a
ui.band.Position = UDim2.fromScale(0, 1.15 - ((t * 0.55) % 1) * 1.3)
ui.band.BackgroundTransparency = 1 - 0.5 * a * ((frac > 0.04 and not exhausted) and 1 or 0)
for _, tk in ipairs(ui.ticks) do
tk.BackgroundTransparency = 1 - 0.8 * a
end
local capOn = frac > 0.02 and frac < 0.985
ui.cap.Visible = capOn
ui.capGlow.Visible = capOn
ui.cap.Position = UDim2.fromScale(0, 1 - frac)
ui.capGlow.Position = UDim2.fromScale(0, 1 - frac)
ui.cap.BackgroundTransparency = 1 - math.min(1, (exhausted and 0.4 or 0.9) + hit * 0.3) * a
ui.capGlow.BackgroundTransparency = 1 - (0.35 + 0.4 * hit) * a
for _, r in ipairs(ui.ruler) do
local lit = frac + 0.001 >= r.p
r.f.BackgroundTransparency = 1 - a * (lit and 0.9 or 0.28)
end
ui.mark.Visible = exhausted and CFG.StaminaRecover < 1
ui.mark.BackgroundTransparency = 1 - (0.5 + 0.4 * throb) * a
ui.dStroke.Color = exhausted and ui.ice:Lerp(Color3.fromRGB(255, 70, 70), throb) or ui.hot
ui.dStroke.Transparency = 1 - 0.9 * a
local coreSize = 0.42 * (1 + 0.18 * math.sin(t * 3) + 0.6 * hit)
ui.dCore.Size = UDim2.fromScale(coreSize, coreSize)
ui.dCore.BackgroundTransparency = 1 - a * (exhausted and 0 or 0.9)
local crossAlpha = 1 - a * (exhausted and (0.5 + 0.5 * throb) or 0)
ui.crossA.BackgroundTransparency = crossAlpha
ui.crossB.BackgroundTransparency = crossAlpha
for _, wing in ipairs(ui.wings) do
wing.BackgroundTransparency = 1 - 0.7 * a
end
ui.pct.Text = string.format("%d%%", math.floor(stamina / CFG.StaminaMax * 100 + 0.5))
ui.pct.TextTransparency = 1 - a
ui.pct.TextStrokeTransparency = 1 - 0.55 * a
if exhausted then
ui.pct.TextColor3 = ui.pctColor:Lerp(Color3.fromRGB(255, 70, 70), throb)
else
ui.pct.TextColor3 = low and Color3.fromRGB(255, 120, 120) or ui.pctColor
end
end
local X = {
boosting = false,
curSpeed = CFG.RunSpeed,
boostAmt = 0,
setBoost = function() end,
playBoostSfx = function() end,
endTimeStop = function() end,
reset = function() end,
update = function() end,
destroy = function() end,
denyRoom = function() end,
timeFrozen = false,
}
local Room
do
local function buildRoomSystem()
local W, L, H = 150, 280, 90
local HW, HL = W / 2, L / 2
local TY, TZ = 7.2, -124
local V3, CF, ANG, C3 = Vector3.new, CFrame.new, CFrame.Angles, Color3.fromRGB
local MAT, PI = Enum.Material, math.pi
local NSK = NumberSequenceKeypoint.new
local CENTER = Vector2.new(0.5, 0.5)
local GOLD, GOLD_HI = C3(205, 162, 70), C3(255, 224, 150)
local STONE, STONE_HI = C3(38, 30, 46), C3(60, 49, 72)
local MARBLE, MARBLE_HI = C3(22, 17, 28), C3(48, 39, 60)
local CRIMSON, VIOLET = C3(122, 12, 32), C3(168, 108, 255)
local LIGHT = {
Ambient = C3(96, 78, 108), OutdoorAmbient = C3(96, 78, 108), Brightness = 1, ClockTime = 0,
FogStart = 9000, FogEnd = 100000, ExposureCompensation = 0.1,
EnvironmentDiffuseScale = 0, EnvironmentSpecularScale = 0.5,
}
local model, origin, spawnCF, seatPart, prompt
local state, token, moveToken, clock = "outside", 0, 0, 0
local returnCF, returnCam, savedLight, anchoredRoot, sitting
local gui, veil, emblem, spinner, title, tunnel
local animators = {}

local function new(class, props, parent)
local o = Instance.new(class)
for key, value in pairs(props) do
o[key] = value
end
o.Parent = parent
return o
end
local function body()
local char = player.Character
local hum = char and char:FindFirstChildOfClass("Humanoid")
local root = char and char:FindFirstChild("HumanoidRootPart")
if hum and root then
return char, hum, root
end
return nil, nil, nil
end

-- building blocks (all coordinates are relative to the middle of the floor)
local function part(size, cf, color, material, solid, class)
local p = Instance.new(class or "Part")
p.Anchored = true
p.CanCollide = solid == true
p.CanQuery = solid == true
p.CanTouch = false
p.CastShadow = false
p.TopSurface = Enum.SurfaceType.Smooth
p.BottomSurface = Enum.SurfaceType.Smooth
p.Size = size
p.CFrame = origin * cf
p.Color = color
p.Material = material or MAT.SmoothPlastic
p.Parent = model
return p
end
local function box(x, y, z, sx, sy, sz, color, material, solid)
return part(V3(sx, sy, sz), CF(x, y, z), color, material, solid)
end
local function gold(size, cf, solid)
local p = part(size, cf, GOLD, MAT.Metal, solid)
p.Reflectance = 0.12
return p
end
local function goldBox(x, y, z, sx, sy, sz)
return gold(V3(sx, sy, sz), CF(x, y, z))
end
local function cyl(x, y, z, d, h, color, material, solid)
local p = part(V3(h, d, d), CF(x, y, z) * ANG(0, 0, PI / 2), color, material, solid)
p.Shape = Enum.PartType.Cylinder
p.Size = V3(h, d, d)
return p
end
local function ball(x, y, z, d, color, material)
local p = part(V3(d, d, d), CF(x, y, z), color, material)
p.Shape = Enum.PartType.Ball
p.Size = V3(d, d, d)
return p
end
local function hidden(x, y, z, sx, sy, sz)
local p = box(x, y, z, sx, sy, sz, MARBLE)
p.Transparency = 1
return p
end
local function gable(cf, width, height, thick, color, material)
for _, s in ipairs({ -1, 1 }) do
part(V3(thick, height, width / 2), cf * CF(s * width / 4, height / 2, 0) * ANG(0, -s * PI / 2, 0), color, material or MAT.Metal, false, "WedgePart")
end
end
local flickers = {}
local function light(parent, color, range, brightness, flicker)
local l = new("PointLight", { Color = color, Range = range, Brightness = brightness, Shadows = false }, parent)
if flicker then
flickers[#flickers + 1] = { l = l, base = brightness, seed = math.random() * 10 }
end
return l
end
local function fire(parent, scale)
emitter("RoomFire", parent, {
Texture = SMOKE,
Color = ColorSequence.new(C3(255, 205, 110), C3(230, 60, 30)),
Rate = 22,
Lifetime = NumberRange.new(0.5, 1),
Speed = NumberRange.new(0.3, 1),
Acceleration = V3(0, 6 * scale, 0),
Rotation = NumberRange.new(0, 360),
RotSpeed = NumberRange.new(-60, 60),
LightEmission = 1,
Size = ns({ { 0, 1.6 * scale }, { 1, 0.2 } }),
Transparency = ns({ { 0, 0.35 }, { 0.6, 0.65 }, { 1, 1 } }),
})
emitter("RoomEmbers", parent, {
Texture = SPARKLE,
Color = ColorSequence.new(C3(255, 190, 90)),
Rate = 5,
Lifetime = NumberRange.new(1, 2.2),
Speed = NumberRange.new(0.5, 2),
Acceleration = V3(0, 4, 0),
LightEmission = 1,
Size = ns({ { 0, 0.3 * scale }, { 1, 0 } }),
})
end
local function spinRing(x, y, z, radius, count, size, color, material, speed)
local list = {}
for i = 1, count do
local off = ANG(0, 0, i / count * PI * 2) * CF(0, radius, 0)
list[i] = { p = part(size, CF(x, y, z) * off, color, material), off = off }
end
animators[#animators + 1] = function(t)
local base = origin * CF(x, y, z) * ANG(0, 0, t * speed)
for _, e in ipairs(list) do
e.p.CFrame = base * e.off
end
end
end

-- flat GUI art on parts
local function canvas(p, face, px, py)
return new("SurfaceGui", {
Face = face, SizingMode = Enum.SurfaceGuiSizingMode.FixedSize,
CanvasSize = Vector2.new(px, py), LightInfluence = 0, Brightness = 2,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, p)
end
local function holder(parent, scale, rotation)
return new("Frame", {
AnchorPoint = CENTER, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(scale, scale),
Rotation = rotation or 0, BackgroundTransparency = 1, BorderSizePixel = 0,
}, parent)
end
local function hoop(parent, scale, thick, color, transparency)
local f = holder(parent, scale)
new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, f)
new("UIStroke", { Color = color, Thickness = thick, Transparency = transparency or 0 }, f)
return f
end
local function bar(parent, x, y, w, h, color)
return new("Frame", {
AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.fromScale(x, y), Size = UDim2.fromScale(w, h),
BackgroundColor3 = color, BorderSizePixel = 0,
}, parent)
end
local function dial(parent, color)
hoop(parent, 0.98, 8, color)
hoop(parent, 0.9, 3, color, 0.3)
hoop(parent, 0.6, 3, color, 0.3)
for i = 0, 59 do
local major = i % 5 == 0
bar(holder(parent, 0.89, i * 6), 0.5, 0, major and 0.012 or 0.005, major and 0.055 or 0.028, color)
end
for i = 0, 11 do
local a = math.rad(i * 30)
new("TextLabel", {
AnchorPoint = CENTER, Position = UDim2.fromScale(0.5 + math.sin(a) * 0.36, 0.5 - math.cos(a) * 0.36),
Size = UDim2.fromScale(0.12, 0.08), BackgroundTransparency = 1, Font = Enum.Font.Garamond,
TextScaled = true, Text = ROMAN[i + 1], TextColor3 = color,
}, parent)
end
local hour = holder(parent, 1)
bar(hour, 0.5, 0.27, 0.022, 0.25, color)
local minute = holder(parent, 1)
bar(minute, 0.5, 0.15, 0.013, 0.37, color)
local hub = holder(parent, 0.05)
hub.BackgroundTransparency = 0
hub.BackgroundColor3 = color
new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, hub)
return hour, minute
end
local function pulse(x, y, z, diameter, color)
if not (model and model.Parent) then
return
end
local p = hidden(x, y, z, diameter, 0.1, diameter)
Debris:AddItem(p, 1.3)
local f = hoop(canvas(p, Enum.NormalId.Top, 512, 512), 0.1, 14, color)
local s = f:FindFirstChildOfClass("UIStroke")
tween(f, 1.1, { Size = UDim2.fromScale(0.95, 0.95) }, Enum.EasingStyle.Quart)
tween(s, 1.1, { Transparency = 1, Thickness = 1 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
end


-- portals and the castle theme
local rifts, readyAt, theme = {}, 0, nil
local RW, RH, RN = 4.2, 5.8, 36
local RIFT_ARM = 0.4
local CSK = ColorSequenceKeypoint.new

local function stopTheme(fade)
local s = theme
if not s then
return
end
theme = nil
if fade and not dead then
tween(s, 1.1, { Volume = 0 })
Debris:AddItem(s, 1.2)
else
s:Destroy()
end
end
local function startTheme()
stopTheme(false)
local s = new("Sound", { Name = "TheWorldStand_Theme", SoundId = "rbxassetid://" .. CFG.ThemeId, Looped = true, Volume = 0 }, SoundService)
theme = s
s:Play()
tween(s, 1.6, { Volume = CFG.ThemeVolume })
task.delay(8, function()
if theme == s and not s.IsLoaded then
warn("[THE WORLD STAND] Castle theme " .. CFG.ThemeId .. " has not loaded - check the audio's permissions for this game.")
end
end)
end
-- position = nil plays it in your ears instead of in the world
local function riftSound(id, position)
local source
if position then
source = ghostPart("PortalSfx", V3(0.5, 0.5, 0.5))
source.CFrame = CF(position)
source.Parent = workspace
Debris:AddItem(source, 15)
end
playSfx(source, { id }, CFG.PortalVolume)
end

local function rimPoint(r, a, w, h, k)
return r.cf:PointToWorldSpace(V3(math.cos(a) * w * k, math.sin(a) * h * k, 0))
end
local function placeRim(p, cf, a, w, h, thick)
local dx, dy = -math.sin(a) * w, math.cos(a) * h
p.Size = V3(math.max(0.05, math.sqrt(dx * dx + dy * dy) * PI * 2 / RN * 1.12), thick, thick)
p.CFrame = cf * CF(math.cos(a) * w, math.sin(a) * h, 0) * ANG(0, 0, math.atan2(dy, dx))
end

local function buildFace(sheet, face)
local sg = canvas(sheet, face, 512, 512)
local layer = 0
local function disc(scale, color, transparency)
local f = holder(sg, scale)
layer = layer + 1
f.ZIndex = layer
f.BackgroundColor3 = color
f.BackgroundTransparency = transparency
new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, f)
end
disc(0.97, C3(16, 6, 36), 0.04)
disc(0.8, C3(52, 18, 98), 0.45)
disc(0.6, C3(14, 5, 34), 0.25)
disc(0.4, C3(84, 36, 150), 0.6)
disc(0.22, C3(2, 0, 6), 0)
local arms = holder(sg, 1)
arms.ZIndex = 6
for a = 0, 4 do
for j = 1, 13 do
local f = j / 13
local ang = a / 5 * PI * 2 + f * 3.9
local rad = 0.1 + f * 0.35
local dash = holder(arms, 1, math.deg(ang) - 18)
dash.Size = UDim2.fromScale(0.012 + 0.022 * f, 0.04 + 0.07 * f)
dash.Position = UDim2.fromScale(0.5 + math.cos(ang) * rad, 0.5 + math.sin(ang) * rad)
dash.BackgroundColor3 = VIOLET:Lerp(GOLD_HI, f * f)
dash.BackgroundTransparency = 0.55 - 0.45 * f
new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, dash)
end
end
local dialFrame = holder(sg, 0.52)
dialFrame.ZIndex = 7
for i = 0, 11 do
local a = math.rad(i * 30)
new("TextLabel", {
AnchorPoint = CENTER, Position = UDim2.fromScale(0.5 + math.sin(a) * 0.4, 0.5 - math.cos(a) * 0.4),
Size = UDim2.fromScale(0.17, 0.11), BackgroundTransparency = 1, Font = Enum.Font.Garamond,
TextScaled = true, Text = ROMAN[i + 1], TextColor3 = GOLD_HI, TextTransparency = 0.2,
}, dialFrame)
end
local hour = holder(dialFrame, 1)
bar(hour, 0.5, 0.28, 0.026, 0.22, GOLD_HI)
local minute = holder(dialFrame, 1)
bar(minute, 0.5, 0.17, 0.015, 0.33, C3(255, 255, 255))
hoop(sg, 0.55, 3, GOLD_HI, 0.3).ZIndex = 8
hoop(sg, 0.86, 5, VIOLET, 0.35).ZIndex = 8
local rim = hoop(sg, 0.95, 16, C3(255, 255, 255))
rim.ZIndex = 9
local grad = new("UIGradient", {
Color = ColorSequence.new({ CSK(0, GOLD_HI), CSK(0.35, VIOLET), CSK(0.65, C3(60, 20, 120)), CSK(1, GOLD_HI) }),
}, rim:FindFirstChildOfClass("UIStroke"))
return { arms = arms, hour = hour, minute = minute, grad = grad }
end

-- main = the walk-in portal you cast; otherwise it is just a short "you came out of here" effect
local function openRift(cf, life, main, groundPos)
local parent = new("Folder", { Name = "TheWorldStand_Portal" }, workspace)
local function piece(size, color, material, transparency)
return new("Part", {
Anchored = true, CanCollide = false, CanTouch = false, CanQuery = false, CastShadow = false,
Size = size, CFrame = cf, Color = color, Material = material or MAT.Neon, Transparency = transparency or 0,
}, parent)
end
local r = { folder = parent, cf = cf, life = life, main = main, born = os.clock(), rim = {}, marks = {}, shards = {}, pulls = {}, emitters = {}, arc = 0 }
local sheet = piece(V3(0.05, 0.05, 0.05), C3(0, 0, 0), MAT.SmoothPlastic, 1)
r.sheet = sheet
r.faces = { buildFace(sheet, Enum.NormalId.Front), buildFace(sheet, Enum.NormalId.Back) }
for i = 1, RN do
r.rim[i] = { glow = piece(V3(0.05, 0.05, 0.05), VIOLET, MAT.Neon, 0.4), core = piece(V3(0.05, 0.05, 0.05), C3(255, 236, 200)) }
end
for i = 1, 12 do
r.marks[i] = piece(V3(0.36, 0.36, 0.2), GOLD, MAT.Metal)
end
for i = 1, 10 do
r.shards[i] = { p = piece(V3(0.2, rnd(0.6, 1.4), 0.2), i % 2 == 0 and VIOLET or GOLD_HI), phase = i / 10 * PI * 2, orbit = rnd(1.2, 1.45), z = rnd(-0.8, 0.8) }
end
for i = 1, 16 do
local at = new("Attachment", {}, sheet)
r.pulls[i] = at
r.emitters[#r.emitters + 1] = emitter("PortalPull", at, {
Texture = SPARKLE, Color = ColorSequence.new(GOLD_HI, VIOLET), Shape = Enum.ParticleEmitterShape.Box,
EmissionDirection = Enum.NormalId.Front, Orientation = Enum.ParticleOrientation.VelocityParallel,
Rate = 9, Lifetime = NumberRange.new(0.45, 0.7), Speed = NumberRange.new(4, 7), SpreadAngle = Vector2.new(10, 10),
LightEmission = 1, LockedToPart = true, Squash = ns({ { 0, 1.8 }, { 1, 1.8 } }),
Size = ns({ { 0, 0.1 }, { 0.4, 0.55 }, { 1, 0 } }), Transparency = ns({ { 0, 1 }, { 0.2, 0.05 }, { 1, 1 } }),
})
end
r.emitters[#r.emitters + 1] = emitter("PortalDrift", sheet, {
Texture = SPARKLE, Color = ColorSequence.new(GOLD_HI, VIOLET), Shape = Enum.ParticleEmitterShape.Box,
Rate = 26, Lifetime = NumberRange.new(0.8, 1.6), Speed = NumberRange.new(0.5, 3), SpreadAngle = Vector2.new(180, 180),
LightEmission = 1, Size = ns({ { 0, 0 }, { 0.3, 0.4 }, { 1, 0 } }),
})
r.emitters[#r.emitters + 1] = emitter("PortalSmoke", sheet, {
Texture = SMOKE, Color = ColorSequence.new(C3(120, 70, 200), C3(30, 10, 60)), Shape = Enum.ParticleEmitterShape.Box,
Rate = 9, Lifetime = NumberRange.new(1, 1.8), Speed = NumberRange.new(0.5, 2), SpreadAngle = Vector2.new(180, 180),
Rotation = NumberRange.new(0, 360), RotSpeed = NumberRange.new(-40, 40), LightEmission = 0.5,
Size = ns({ { 0, 2 }, { 1, 5 } }), Transparency = ns({ { 0, 1 }, { 0.3, 0.75 }, { 1, 1 } }),
})
r.light = light(sheet, VIOLET, 30, 0)
if groundPos then
local plate = piece(V3(13, 0.05, 13), C3(0, 0, 0), MAT.SmoothPlastic, 1)
plate.CFrame = CF(groundPos + V3(0, 0.12, 0))
local spin = holder(canvas(plate, Enum.NormalId.Top, 512, 512), 0.05)
hoop(spin, 0.96, 6, GOLD_HI)
hoop(spin, 0.7, 3, VIOLET, 0.2)
for i = 0, 23 do
local major = i % 2 == 0
bar(holder(spin, 0.93, i * 15), 0.5, 0, major and 0.014 or 0.006, major and 0.09 or 0.05, GOLD_HI)
end
for i = 0, 11 do
local a = math.rad(i * 30)
new("TextLabel", {
AnchorPoint = CENTER, Position = UDim2.fromScale(0.5 + math.sin(a) * 0.29, 0.5 - math.cos(a) * 0.29),
Size = UDim2.fromScale(0.1, 0.07), BackgroundTransparency = 1, Font = Enum.Font.Garamond,
TextScaled = true, Text = ROMAN[i + 1], TextColor3 = GOLD_HI, Rotation = i * 30,
}, spin)
end
r.ground = spin
end
rifts[#rifts + 1] = r

folder.Parent = workspace
hiddenFor = 0
local c = cf.Position
flare(c, main and 16 or 10, 0.55)
FX.ring(cf, 1, 14, 0.65, VIOLET, 0.55, 36)
later(0.12, function()
FX.ring(cf, 1, 10, 0.55, GOLD_HI, 0.35, 32)
end)
if main then
strikeFlash(c, 45, 9, 0.5)
rays(c, 22, 2, 14, 0.5, 0.13, false)
for i = 1, 4 do
local from = c + V3(rnd(-12, 12), rnd(18, 40), rnd(-12, 12))
bolt(from, rimPoint(r, i * PI / 2 + rnd(-0.4, 0.4), RW, RH, 1), 0.4, 0.35, 3, 2)
end
impact(0.45, 5, 0.5, 6)
end
if groundPos then
local gcf = CF(groundPos + V3(0, 0.15, 0))
FX.cracks(gcf, 13, 9, 1.5, GOLD_HI)
FX.rubble(groundPos, 16, 0.8)
dustBurst(gcf, 22)
end
return r
end

local function animateRift(r, ad)
local age = os.clock() - r.born
local closing = age - r.life
local sx, sy
if closing >= 0 then
-- fold into a slit, then snap shut
sx = 1 - 0.96 * math.min(closing / 0.3, 1) ^ 2
sy = 1 - math.clamp((closing - 0.3) / 0.22, 0, 1) ^ 2
else
-- tear open top to bottom, then stretch wide with a little overshoot
sy = 1 - (1 - math.min(age / 0.2, 1)) ^ 3
local p = math.clamp((age - 0.16) / 0.45, 0, 1) - 1
sx = 0.04 + 0.96 * (1 + 2.7 * p ^ 3 + 1.7 * p ^ 2)
end
sy = math.max(sy, 0.02)
local w, h = RW * sx, RH * sy
r.sheet.Size = V3(math.max(0.05, w * 2), math.max(0.05, h * 2), 0.05)
-- the rim gets unstable during the last 2 seconds
local unstable = 0
if r.main and closing < 0 and age > r.life - 2 then
unstable = 0.03 + 0.04 * (age - (r.life - 2))
end
for i, s in ipairs(r.rim) do
local a = i / RN * PI * 2
local wob = 1 + math.noise(i * 0.73, age * 3) * 0.09 + math.sin(a * 5 + age * 7) * 0.025 + rnd(-unstable, unstable)
placeRim(s.glow, r.cf, a, w * wob * 1.02, h * wob * 1.02, 0.45)
placeRim(s.core, r.cf, a, w, h, 0.15)
end
for i, m in ipairs(r.marks) do
local a = i / 12 * PI * 2 + age * 0.55
m.CFrame = r.cf * CF(math.cos(a) * w * 1.24, math.sin(a) * h * 1.17, 0) * ANG(0, 0, a + PI / 4)
end
for i, s in ipairs(r.shards) do
local a = s.phase + age * (1.1 + (i % 3) * 0.35)
s.p.CFrame = r.cf * CF(math.cos(a) * w * s.orbit, math.sin(a) * h * s.orbit * 0.92, s.z + math.sin(age * 2 + i) * 0.3) * ANG(a, age * 2 + i, a)
end
for i, at in ipairs(r.pulls) do
local a = i / 16 * PI * 2 + age * 1.6
at.CFrame = CFrame.lookAt(V3(math.cos(a) * w * 1.2, math.sin(a) * h * 1.15, 0), Vector3.zero)
end
for _, f in ipairs(r.faces) do
f.arms.Rotation = (age * -95) % 360
f.hour.Rotation = (age * 60) % 360
f.minute.Rotation = (age * 420) % 360
f.grad.Rotation = (age * 140) % 360
end
r.light.Brightness = (3.5 + math.noise(age * 9, 1.3) * 1.5) * math.clamp(sx, 0, 1) * sy
if r.ground then
local k = math.clamp(sx, 0.05, 1.08) * sy
r.ground.Size = UDim2.fromScale(k, k)
r.ground.Rotation = (age * 35) % 360
end
if closing < 0 and age > 0.55 then
r.arc = r.arc - ad
if r.arc <= 0 then
r.arc = rnd(0.12, 0.35)
local a = rnd(0, PI * 2)
bolt(rimPoint(r, a, w, h, 1.05), rimPoint(r, a + rnd(0.6, 1.4), w, h, 1.05), 0.1, 0.18, 0.7, 0)
end
end
end

local function updateRifts(ad)
for i = #rifts, 1, -1 do
local r = rifts[i]
local age = os.clock() - r.born
local c = r.cf.Position
if age >= r.life and not r.closing then
r.closing = true
if r.main then
riftSound(CFG.PortalCloseId, state == "outside" and c or nil)
rays(c, 16, 2, 10, 0.3, 0.11, true)
FX.ring(r.cf, 12, 0.5, 0.45, VIOLET, 0.45, 36)
end
end
if age >= r.life + 0.52 then
table.remove(rifts, i)
flare(c, r.main and 10 or 6, 0.35)
FX.ring(r.cf, 0.5, 9, 0.45, GOLD_HI, 0.4, 32)
if r.main then
strikeFlash(c, 35, 7, 0.35)
rays(c, 14, 0.5, 8, 0.35, 0.1, false)
end
for _, e in ipairs(r.emitters) do
e.Enabled = false
end
for _, d in ipairs(r.folder:GetDescendants()) do
if d:IsA("SurfaceGui") or d:IsA("PointLight") then
d:Destroy()
elseif d:IsA("BasePart") then
d.Transparency = 1
end
end
Debris:AddItem(r.folder, 1.6)
else
animateRift(r, ad)
end
end
end
local function closeRifts()
for _, r in ipairs(rifts) do
r.folder:Destroy()
end
table.clear(rifts)
end
local function mainRift()
for _, r in ipairs(rifts) do
if r.main and not r.closing then
return r
end
end
return nil
end

local function stand()
local s = sitting
if not s then
return
end
sitting = nil
pcall(function()
s.weld:Destroy()
s.hum.Sit = false
s.hum:ChangeState(Enum.HumanoidStateType.Jumping)
end)
if prompt then
prompt.Enabled = true
end
end
local function sit()
local _, hum, root = body()
if sitting or state ~= "inside" or not root or hum.Health <= 0 then
return
end
local cf = origin * CF(0, 12.4, TZ + 0.6) * ANG(0, PI, 0)
root.CFrame = cf
local weld = new("Weld", { Part0 = seatPart, Part1 = root, C0 = seatPart.CFrame:ToObjectSpace(cf) }, seatPart)
hum.Sit = true
sitting = { weld = weld, hum = hum, since = os.clock() }
prompt.Enabled = false
FX.helix(function()
return root.Position
end, 6, -3, 9, 1.8, GOLD_HI, 6)
FX.flatRing(origin:PointToWorldSpace(V3(0, TY + 2, TZ)), 3, 30, 0.9, GOLD_HI, 0.6, 44)
impact(0.25, 3, 0.25, -5)
for i = 0, 2 do
later(i * 0.18, function()
pulse(0, TY + 1.4, TZ, 30 + i * 12, GOLD_HI)
end)
end
end

-- the room itself
local function buildShell()
box(0, -3, 0, W + 20, 6, L + 20, MARBLE, MAT.Marble, true)
for col = 0, 5 do
for row = 0, 10 do
if (col + row) % 2 == 0 then
box(-62.5 + col * 25, 0.02, -125 + row * 25, 25, 0.1, 25, MARBLE_HI, MAT.Marble)
end
end
end
for col = 0, 6 do
goldBox(-75 + col * 25, 0.04, 0, 0.3, 0.1, L)
end
for row = 0, 11 do
goldBox(0, 0.045, -137.5 + row * 25, W, 0.1, 0.3)
end
box(0, 0.14, 24, 24, 0.16, 220, CRIMSON, MAT.Fabric)
for _, s in ipairs({ -1, 1 }) do
goldBox(s * 12.5, 0.15, 24, 1, 0.18, 220)
box(s * (HW + 5), H / 2, 0, 10, H, L + 20, STONE, MAT.Slate, true)
box(0, H / 2, s * (HL + 5), W, H, 10, STONE, MAT.Slate, true)
for _, y in ipairs({ 2, 66, 86 }) do
goldBox(s * (HW - 0.3), y, 0, 0.8, 1.2, L)
goldBox(0, y, s * (HL - 0.3), W, 1.2, 0.8)
end
for _, z in ipairs({ -105, -63, -21, 21, 63, 105 }) do
box(s * (HW - 1.5), H / 2, z, 3, H, 12, STONE_HI, MAT.Marble, true)
goldBox(s * (HW - 1.7), 66, z, 3.6, 2.4, 13)
end
box(s * 46, 88, 21, 4, 4, 180, STONE_HI, MAT.Marble)
end
box(0, H + 3, 0, W + 20, 6, L + 20, MARBLE, MAT.SmoothPlastic, true)
for _, z in ipairs({ -105, -63, -21, 21, 63, 105 }) do
box(0, 88.6, z, W, 2.8, 4, STONE_HI, MAT.Marble)
goldBox(0, 87, z, W, 0.5, 1)
end
for _ = 1, 110 do
ball(rnd(-70, 70), 89.8, rnd(-135, 135), rnd(0.3, 0.9), GOLD_HI, MAT.Neon)
end
end

local function buildWalls()
local anchor = hidden(0, 0, 0, 1, 1, 1)
local tints = { C3(190, 30, 55), VIOLET, C3(240, 160, 50), VIOLET, C3(190, 30, 55) }
for _, s in ipairs({ -1, 1 }) do
for i, z in ipairs({ -84, -42, 0, 42, 84 }) do
local tint = tints[i]
goldBox(s * (HW - 0.4), 32, z, 0.8, 42, 18)
local pane = box(s * (HW - 0.9), 32, z, 0.4, 40, 16, tint, MAT.Neon)
pane.Transparency = 0.4
light(pane, tint, 34, 1.2)
goldBox(s * (HW - 1.2), 32, z, 0.4, 40, 0.6)
for _, y in ipairs({ 22, 33, 44 }) do
goldBox(s * (HW - 1.2), y, z, 0.4, 0.6, 16)
end
goldBox(s * (HW - 1.2), 11, z, 2.4, 1, 20)
gable(CF(s * (HW - 0.4), 53, z) * ANG(0, PI / 2, 0), 18, 10, 0.8, GOLD)
gable(CF(s * (HW - 0.95), 53, z) * ANG(0, PI / 2, 0), 13, 7, 0.4, tint, MAT.Neon)
local a0 = new("Attachment", { Position = V3(s * (HW - 2), 40, z) }, anchor)
local a1 = new("Attachment", { Position = V3(s * 30, 0.5, z + 8) }, anchor)
local beam = new("Beam", {
Attachment0 = a0, Attachment1 = a1, Width0 = 14, Width1 = 26, FaceCamera = true,
LightEmission = 1, LightInfluence = 0, Color = ColorSequence.new(tint),
Transparency = ns({ { 0, 0.82 }, { 0.6, 0.93 }, { 1, 1 } }),
}, anchor)
animators[#animators + 1] = function(t)
beam.Width1 = 26 + math.sin(t * 0.7 + i + s) * 4
end
end
for i, z in ipairs({ -63, -21, 21, 63 }) do
local pivot = CF(s * (HW - 3.5), 60, z)
local rod = part(V3(11, 0.7, 0.7), pivot * ANG(0, PI / 2, 0), GOLD, MAT.Metal)
rod.Shape = Enum.PartType.Cylinder
local cloth = {}
local function hang(size, off, color, material)
cloth[#cloth + 1] = { p = part(size, pivot * off, color, material), off = off }
end
hang(V3(0.3, 30, 9), CF(0, -15, 0), CRIMSON, MAT.Fabric)
hang(V3(0.28, 6.36, 6.36), CF(0, -30, 0) * ANG(PI / 4, 0, 0), CRIMSON, MAT.Fabric)
hang(V3(0.36, 0.8, 9), CF(0, -2, 0), GOLD, MAT.Metal)
hang(V3(0.36, 0.8, 9), CF(0, -28, 0), GOLD, MAT.Metal)
hang(V3(0.4, 4.4, 4.4), CF(0, -14, 0) * ANG(PI / 4, 0, 0), GOLD, MAT.Metal)
hang(V3(0.5, 10, 0.5), CF(0, -14, 0), GOLD, MAT.Metal)
hang(V3(0.5, 0.5, 7), CF(0, -14, 0), GOLD, MAT.Metal)
hang(V3(0.7, 1.6, 1.6), CF(0, -14, 0) * ANG(PI / 4, 0, 0), VIOLET, MAT.Neon)
animators[#animators + 1] = function(t)
local swing = origin * pivot * ANG(0, 0, -s * (0.5 + 0.5 * math.sin(t * 0.9 + i * 1.3)) * 0.03)
for _, e in ipairs(cloth) do
e.p.CFrame = swing * e.off
end
end
end
for _, z in ipairs({ -63, -21, 21, 63, 105 }) do
local x = s * 46
box(x, 1.5, z, 13, 3, 13, STONE_HI, MAT.Marble, true)
cyl(x, 4, z, 11, 2, GOLD, MAT.Metal)
cyl(x, 44, z, 8, 80, STONE_HI, MAT.Marble, true)
for _, y in ipairs({ 9, 40, 76 }) do
cyl(x, y, z, 9, 1.4, GOLD, MAT.Metal)
end
box(x, 85.5, z, 12, 3, 12, GOLD, MAT.Metal)
box(x, 88.5, z, 10, 3, 10, STONE_HI, MAT.Marble)
goldBox(s * 41.2, 14, z, 2.4, 0.6, 0.6)
cyl(s * 40, 15, z, 2.6, 1.6, GOLD, MAT.Metal)
local flame = ball(s * 40, 16.2, z, 1.2, C3(255, 150, 60), MAT.Neon)
fire(flame, 0.8)
light(flame, C3(255, 170, 90), 36, 1.5, true)
end
end
end

local function buildChandeliers()
for _, z in ipairs({ -42, 21, 84 }) do
cyl(0, 76, z, 0.6, 28, GOLD, MAT.Metal)
for j = 1, 20 do
gold(V3(3.6, 0.8, 0.8), CF(0, 62, z) * ANG(0, j / 20 * PI * 2, 0) * CF(0, 0, -11))
end
for j = 1, 12 do
gold(V3(3.3, 0.6, 0.6), CF(0, 66, z) * ANG(0, j / 12 * PI * 2, 0) * CF(0, 0, -6))
end
for j = 1, 4 do
gold(V3(0.35, 0.35, 22), CF(0, 62, z) * ANG(0, j * PI / 4, 0))
end
for j = 1, 10 do
local a = j / 10 * PI * 2
local x, cz = math.cos(a) * 11, z + math.sin(a) * 11
cyl(x, 63.4, cz, 0.7, 2.2, C3(240, 230, 208))
ball(x, 65, cz, 0.8, C3(255, 196, 100), MAT.Neon)
end
light(ball(0, 60, z, 2.6, VIOLET, MAT.Neon), C3(255, 208, 145), 60, 1.9, true)
end
end

local function buildThrone()
for i = 1, 6 do
local width, front = 92 - (i - 1) * 6, -86 - (i - 1) * 3.5
local depth = front + HL
box(0, (i - 0.5) * 1.2, front - depth / 2, width, 1.2, depth, i % 2 == 0 and MARBLE_HI or STONE_HI, MAT.Marble, true)
goldBox(0, i * 1.2 - 0.15, front - 0.1, width, 0.34, 0.45)
box(0, (i - 0.5) * 1.2, front + 0.08, 24, 1.2, 0.1, CRIMSON, MAT.Fabric)
if i < 6 then
box(0, i * 1.2 + 0.06, front - 1.75, 24, 0.12, 3.5, CRIMSON, MAT.Fabric)
else
box(0, i * 1.2 + 0.06, (front - 116) / 2, 24, 0.12, front + 116, CRIMSON, MAT.Fabric)
end
end
box(0, TY + 0.6, TZ, 20, 1.2, 16, MARBLE_HI, MAT.Marble, true)
goldBox(0, TY + 1.15, TZ + 8, 20, 0.35, 0.4)
gold(V3(9, 2, 7), CF(0, 9.4, TZ), true)
seatPart = box(0, 10.6, TZ + 0.2, 7.4, 0.4, 6, CRIMSON, MAT.Fabric, true)
box(0, 19.4, TZ - 4.2, 12, 22, 1.4, C3(66, 44, 24), MAT.Metal, true)
box(0, 20, TZ - 3.4, 8.4, 17, 0.3, CRIMSON, MAT.Fabric)
for _, s in ipairs({ -1, 1 }) do
goldBox(s * 4.4, 20, TZ - 3.3, 0.5, 17.6, 0.45)
goldBox(0, 20 + s * 8.7, TZ - 3.3, 9.3, 0.5, 0.45)
cyl(s * 6.6, 21, TZ - 4.2, 1.8, 27, GOLD, MAT.Metal)
ball(s * 6.6, 35.6, TZ - 4.2, 2.6, VIOLET, MAT.Neon)
gable(CF(s * 4.4, 30.4, TZ - 4.2), 3, 6, 1.2, GOLD)
gold(V3(1.6, 1, 7.4), CF(s * 5.2, 12.2, TZ - 0.2), true)
cyl(s * 5.2, 10, TZ + 3, 1.4, 3.4, GOLD, MAT.Metal)
ball(s * 5.2, 12.9, TZ + 3.6, 2, GOLD_HI, MAT.Metal)
box(s * 5.2, 10, TZ - 1, 1, 3.4, 5, C3(66, 44, 24), MAT.Metal)
for j = 1, 8 do
local len = 14 + math.sin(j / 9 * PI) * 16
local pivot = CF(s * 5, 20, TZ - 5 - j * 0.05) * ANG(0, 0, -s * math.rad(8 + j * 10))
gold(V3(1.1, len, 0.4), pivot * CF(0, len / 2 + 3, 0))
gable(pivot * CF(0, len + 3, 0), 1.1, 3, 0.4, GOLD_HI)
end
end
for x = -1, 1 do
for y = 0, 4 do
ball(x * 2.4, 14 + y * 3, TZ - 3.2, 0.45, GOLD_HI, MAT.Metal)
end
end
gable(CF(0, 30.4, TZ - 4.2), 7, 10, 1.2, GOLD)
local gem = ball(0, 33.4, TZ - 3.5, 2.4, VIOLET, MAT.Neon)
light(gem, VIOLET, 34, 2)
spinRing(0, 26, TZ - 6.2, 10.5, 32, V3(2.1, 0.35, 0.35), GOLD_HI, MAT.Neon, 0.35)

local aura = emitter("ThroneAura", hidden(0, 11.4, TZ + 0.5, 8, 0.6, 6), {
Texture = SPARKLE,
Color = ColorSequence.new(GOLD_HI, VIOLET),
Shape = Enum.ParticleEmitterShape.Box,
Rate = 0,
Lifetime = NumberRange.new(1, 2),
Speed = NumberRange.new(0.5, 2),
Acceleration = V3(0, 5, 0),
LightEmission = 1,
Size = ns({ { 0, 0 }, { 0.3, 0.9 }, { 1, 0 } }),
})
local nextPulse = 0
animators[#animators + 1] = function(t)
aura.Rate = sitting and 55 or 4
if sitting and t > nextPulse then
nextPulse = t + 1.1
pulse(0, TY + 1.4, TZ, 34, VIOLET)
end
end
prompt = new("ProximityPrompt", {
ActionText = "Sit", ObjectText = "Throne", HoldDuration = 0,
MaxActivationDistance = 14, RequiresLineOfSight = false,
}, seatPart)
prompt.Triggered:Connect(sit)

local shards = {}
for i = 1, 8 do
shards[i] = part(V3(0.9, 3.6, 0.9), CF(0, 44, TZ), VIOLET, MAT.Neon)
end
animators[#animators + 1] = function(t)
for i, p in ipairs(shards) do
local a = t * 0.5 + i / 8 * PI * 2
p.CFrame = origin * CF(math.cos(a) * 12, 44 + math.sin(t * 1.6 + i) * 1.4, TZ + math.sin(a) * 12) * ANG(0.6, t + i, 0.6)
end
end
end

local function buildClocks()
local disc = part(V3(0.6, 60, 60), CF(0, 54, -139.5) * ANG(0, PI / 2, 0), C3(14, 9, 22))
disc.Shape = Enum.PartType.Cylinder
local face = hidden(0, 54, -138.9, 56, 56, 0.2)
local hour, minute = dial(canvas(face, Enum.NormalId.Back, 900, 900), GOLD_HI)
light(face, VIOLET, 60, 1.4)
spinRing(0, 54, -138.6, 31, 44, V3(2.2, 3, 0.8), GOLD, MAT.Metal, 0.12)
spinRing(0, 54, -138.3, 28.6, 36, V3(3.2, 0.4, 0.4), GOLD_HI, MAT.Neon, -0.2)
for _, s in ipairs({ -1, 1 }) do
spinRing(s * 52, 56, -138.8, 11, 18, V3(2, 3, 0.8), GOLD, MAT.Metal, s * 0.5)
spinRing(s * 52, 56, -138.5, 6, 12, V3(2.6, 0.5, 0.5), VIOLET, MAT.Neon, -s * 0.8)
end
animators[#animators + 1] = function(t)
hour.Rotation = (t * 4) % 360
minute.Rotation = (t * 48) % 360
end
end

local function buildFloorFx()
for _, z in ipairs({ -80, 100 }) do
for _, s in ipairs({ -1, 1 }) do
local x = s * 26
cyl(x, 0.8, z, 5, 1.6, STONE_HI, MAT.Marble, true)
cyl(x, 4.4, z, 2.2, 5.6, GOLD, MAT.Metal, true)
cyl(x, 8, z, 7.5, 1.8, GOLD, MAT.Metal, true)
cyl(x, 9, z, 6.2, 0.4, C3(255, 112, 40), MAT.Neon)
local bed = hidden(x, 9.6, z, 4, 0.4, 4)
fire(bed, 2.2)
light(bed, C3(255, 165, 85), 46, 2, true)
end
end
local runes = {}
for z = -78, 118, 14 do
for _, s in ipairs({ -1, 1 }) do
local p = part(V3(2.2, 0.16, 2.2), CF(s * 15.5, 0.16, z) * ANG(0, PI / 4, 0), VIOLET, MAT.Neon)
runes[#runes + 1] = { p = p, x = s * 15.5, z = z, glow = 0 }
end
end
local dim = C3(70, 44, 110)
animators[#animators + 1] = function(t, ad, lp)
for _, r in ipairs(runes) do
local near = math.clamp(1 - math.sqrt((lp.X - r.x) ^ 2 + (lp.Z - r.z) ^ 2) / 34, 0, 1)
r.glow = r.glow + (near - r.glow) * (1 - math.exp(-6 * ad))
local wave = 0.12 * (0.5 + 0.5 * math.sin(t * 3 + r.z * 0.08))
r.p.Color = dim:Lerp(GOLD_HI, math.min(1, r.glow * 1.4 + wave))
r.p.Transparency = 0.35 - 0.35 * r.glow
end
for _, f in ipairs(flickers) do
f.l.Brightness = f.base * (1 + math.noise(t * 7, f.seed) * 0.5)
end
end
emitter("RoomMotes", hidden(0, 40, 0, W - 24, 70, L - 24), {
Texture = SPARKLE,
Shape = Enum.ParticleEmitterShape.Box,
Rate = 60,
Lifetime = NumberRange.new(6, 10),
Speed = NumberRange.new(0.1, 0.9),
SpreadAngle = Vector2.new(180, 180),
LightEmission = 1,
Size = ns({ { 0, 0 }, { 0.3, 0.45 }, { 1, 0 } }),
Transparency = ns({ { 0, 1 }, { 0.2, 0.2 }, { 0.8, 0.4 }, { 1, 1 } }),
})
emitter("RoomMist", hidden(0, 1, 0, W - 12, 0.4, L - 12), {
Texture = SMOKE,
Color = ColorSequence.new(C3(126, 92, 178)),
Shape = Enum.ParticleEmitterShape.Box,
Rate = 12,
Lifetime = NumberRange.new(7, 10),
Speed = NumberRange.new(0.1, 0.8),
Rotation = NumberRange.new(0, 360),
RotSpeed = NumberRange.new(-8, 8),
LightEmission = 0.5,
Size = ns({ { 0, 10 }, { 1, 18 } }),
Transparency = ns({ { 0, 1 }, { 0.4, 0.9 }, { 1, 1 } }),
})
end

local function buildPortal()
for _, s in ipairs({ -1, 1 }) do
goldBox(s * 10.5, 11, HL - 1.5, 2.6, 22, 3)
end
gable(CF(0, 22, HL - 1.5), 23.6, 11, 3, GOLD)
gable(CF(0, 22.2, HL - 3.1), 16, 7, 0.3, VIOLET, MAT.Neon)
local door = box(0, 11, HL - 0.6, 18.4, 22, 0.3, VIOLET, MAT.Neon)
door.Transparency = 0.5
light(door, VIOLET, 42, 2.4)
local sg = canvas(door, Enum.NormalId.Front, 500, 600)
local rings = {}
for i = 1, 4 do
local h = holder(sg, 1)
h.Size = UDim2.fromOffset(500 - i * 90, 500 - i * 90)
hoop(h, 1, 6, GOLD_HI, 0.15)
for j = 0, 5 do
bar(holder(h, 1, j * 60), 0.5, 0, 0.04, 0.1, GOLD_HI)
end
rings[i] = h
end
new("TextLabel", {
AnchorPoint = CENTER, Position = UDim2.fromScale(0.5, 0.9), Size = UDim2.fromScale(0.8, 0.12),
BackgroundTransparency = 1, Font = Enum.Font.Garamond, TextScaled = true, Text = "L E A V E",
TextColor3 = C3(255, 255, 255), TextStrokeTransparency = 0.2,
}, sg)
emitter("PortalSparks", hidden(0, 11, HL - 2.4, 17, 20, 1), {
Texture = SPARKLE,
Color = ColorSequence.new(GOLD_HI, VIOLET),
Shape = Enum.ParticleEmitterShape.Box,
Rate = 40,
Lifetime = NumberRange.new(0.8, 1.8),
Speed = NumberRange.new(0.4, 2),
SpreadAngle = Vector2.new(180, 180),
LightEmission = 1,
Size = ns({ { 0, 0 }, { 0.3, 0.7 }, { 1, 0 } }),
})
animators[#animators + 1] = function(t)
for i, h in ipairs(rings) do
h.Rotation = (t * 25 * i * (i % 2 == 0 and -1 or 1)) % 360
end
door.Transparency = 0.5 + math.sin(t * 2.2) * 0.1
end
end

-- castle mechanisms: drifting stair, gravity orb, Trial of Hours, and time stop holding it all still
local mech = {}
function mech.sign(anchor, text, height)
local bb = new("BillboardGui", { Size = UDim2.fromScale(14, 3.4), StudsOffsetWorldSpace = V3(0, height, 0), LightInfluence = 0, MaxDistance = 90 }, anchor)
return new("TextLabel", { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Font = Enum.Font.Garamond, TextScaled = true, Text = text, TextColor3 = GOLD_HI, TextStrokeTransparency = 0.2 }, bb)
end
function mech.prompt(anchor, object, action, fn)
local pp = new("ProximityPrompt", { ObjectText = object, ActionText = action, HoldDuration = 0, MaxActivationDistance = 12, RequiresLineOfSight = false }, anchor)
pp.Triggered:Connect(fn)
return pp
end
-- low gravity is a force on your own character, so nobody else and nothing else is affected
function mech.setLift(on)
if mech.lift then
mech.lift.force:Destroy()
mech.lift.at:Destroy()
mech.lift = nil
end
local _, _, root = body()
if on and root then
local at = new("Attachment", {}, root)
local force = new("VectorForce", {
Attachment0 = at, RelativeTo = Enum.ActuatorRelativeTo.World, ApplyAtCenterOfMass = true,
Force = V3(0, root.AssemblyMass * workspace.Gravity * 0.7, 0),
}, root)
mech.lift = { at = at, force = force }
end
if mech.orbPrompt then
mech.orbPrompt.ActionText = mech.lift and "Restore gravity" or "Defy gravity"
end
end
function mech.freeze(on)
on = on == true
if mech.frozen == on or not model then
return
end
mech.frozen = on
for _, d in ipairs(model:GetDescendants()) do
if d:IsA("ParticleEmitter") then
d.TimeScale = on and 0 or 1
end
end
end
function mech.buildStair()
local stones = {}
for i = 1, 12 do
local y, z = 3 + (i - 1) * 4.5, 93 - (i - 1) * 13
stones[i] = {
x = 61, y = y, z = z,
slab = part(V3(8, 1.4, 8), CF(61, y, z), i % 2 == 0 and STONE_HI or MARBLE_HI, MAT.Marble, true),
trim = part(V3(8.4, 0.3, 8.4), CF(61, y - 0.6, z), GOLD, MAT.Metal),
glow = part(V3(5, 0.2, 5), CF(61, y - 0.85, z), VIOLET, MAT.Neon),
}
end
mech.sign(stones[1].slab, "THE DRIFTING STAIR\nstop time to still it", 4.5)
animators[#animators + 1] = function(t)
local _, hum, root = body()
local lp = root and origin:PointToObjectSpace(root.Position)
local grounded = lp ~= nil and hum.FloorMaterial ~= Enum.Material.Air
for i, st in ipairs(stones) do
local x = 61 + math.sin(t * 0.9 + i * 1.5) * 6
-- carry whoever is standing on this stone
if grounded and math.abs(lp.X - st.x) < 5 and math.abs(lp.Z - st.z) < 5 and lp.Y - st.y > 1 and lp.Y - st.y < 6 then
root.CFrame = root.CFrame + origin:VectorToWorldSpace(V3(x - st.x, 0, 0))
grounded = false
end
st.x = x
st.slab.CFrame = origin * CF(x, st.y, st.z)
st.trim.CFrame = origin * CF(x, st.y - 0.6, st.z)
st.glow.CFrame = origin * CF(x, st.y - 0.85, st.z)
end
end
box(61, 57, -67, 18, 1.6, 18, MARBLE_HI, MAT.Marble, true)
goldBox(61, 56.1, -67, 18.6, 0.4, 18.6)
cyl(61, 59.3, -70, 2.4, 3, GOLD, MAT.Metal, true)
local orb = ball(61, 62.6, -70, 3, VIOLET, MAT.Neon)
light(orb, VIOLET, 30, 2)
spinRing(61, 62.6, -70, 3, 10, V3(1.1, 0.25, 0.25), GOLD_HI, MAT.Neon, 1.2)
mech.orbPrompt = mech.prompt(orb, "Orb of Weightlessness", "Defy gravity", function()
if state ~= "inside" then
return
end
mech.setLift(not mech.lift)
pulse(61, 58, -67, 18, VIOLET)
impact(0.2, 3, 0.2, mech.lift and 8 or -6)
end)
end
function mech.round(n)
local trial = mech.trial
trial.round, trial.seq = n, {}
local prev
for k = 1, n + 2 do
local pick
repeat
pick = math.random(1, 4)
until pick ~= prev
trial.seq[k], prev = pick, pick
end
trial.step, trial.i, trial.wait = "show", 1, 1.1
mech.label.Text = "ROUND " .. n .. "/3\nwatch the runes"
end
function mech.press(i)
local trial = mech.trial
mech.plates[i].lit = 1
if i ~= trial.seq[trial.i] then
trial.step = "idle"
trial.prompt.Enabled = true
mech.label.Text = "WRONG RUNE\nbegin again"
impact(0.15, 3, 0.35, 0)
return
end
mech.label.Text = "YOUR TURN\n" .. trial.i .. " / " .. #trial.seq
trial.i = trial.i + 1
if trial.i <= #trial.seq then
return
end
if trial.round < 3 then
mech.round(trial.round + 1)
return
end
trial.step = "won"
mech.endless = true
mech.label.Text = "TRIAL COMPLETE\nendless stamina"
for _, plate in ipairs(mech.plates) do
plate.lit = 1
end
pulse(-59, 0.7, 42, 30, GOLD_HI)
local _, _, root = body()
if root then
FX.helix(function()
return root.Position
end, 5, -3, 8, 1.6, GOLD_HI, 6)
end
impact(0.3, 3, 0.3, -5)
end
function mech.buildTrial()
local colors = { C3(235, 50, 70), VIOLET, GOLD_HI, C3(70, 200, 230) }
local plates = {}
for i, spot in ipairs({ { -59, 33 }, { -50, 42 }, { -59, 51 }, { -68, 42 } }) do
goldBox(spot[1], 0.15, spot[2], 7, 0.3, 7)
local top = box(spot[1], 0.35, spot[2], 6, 0.3, 6, colors[i], MAT.Neon)
top.Transparency = 0.65
plates[i] = { p = top, l = light(top, colors[i], 16, 0), x = spot[1], z = spot[2], lit = 0 }
end
mech.plates = plates
cyl(-40, 1.6, 42, 3, 3.2, STONE_HI, MAT.Marble, true)
local gem = ball(-40, 4.2, 42, 1.8, GOLD_HI, MAT.Neon)
light(gem, GOLD_HI, 18, 1.4)
mech.label = mech.sign(gem, "TRIAL OF HOURS\nrepeat the runes", 3.5)
local trial = { step = "idle", seq = {}, round = 0, i = 1, wait = 0 }
mech.trial = trial
trial.prompt = mech.prompt(gem, "Trial of Hours", "Begin", function()
if state == "inside" and trial.step == "idle" then
trial.prompt.Enabled = false
mech.round(1)
end
end)
animators[#animators + 1] = function(_, ad, lp)
local over
for i, plate in ipairs(plates) do
plate.lit = math.max(0, plate.lit - ad * 2.4)
plate.p.Transparency = 0.65 - 0.65 * plate.lit
plate.l.Brightness = 3 * plate.lit
if math.abs(lp.X - plate.x) < 3.4 and math.abs(lp.Z - plate.z) < 3.4 then
over = i
end
end
-- a press is stepping onto a rune; hopping in place does not count twice
if not over then
trial.on = nil
elseif lp.Y < 7 and over ~= trial.on then
trial.on = over
if trial.step == "input" then
mech.press(over)
end
end
if trial.step == "show" then
trial.wait = trial.wait - ad
if trial.wait <= 0 then
local pick = trial.seq[trial.i]
if pick then
plates[pick].lit = 1
trial.i, trial.wait = trial.i + 1, 0.75
else
trial.step, trial.i = "input", 1
mech.label.Text = "YOUR TURN\n0 / " .. #trial.seq
end
end
end
end
end
function mech.build()
mech.frozen = false
mech.buildStair()
mech.buildTrial()
end
-- everything a visit gave you ends when the visit ends
function mech.reset()
mech.setLift(false)
mech.endless = false
X.precise = false
mech.freeze(false)
local trial = mech.trial
if trial then
trial.step, trial.on = "idle", nil
trial.prompt.Enabled = true
mech.label.Text = "TRIAL OF HOURS\nrepeat the runes"
for _, plate in ipairs(mech.plates) do
plate.lit = 0
plate.p.Transparency = 0.65
plate.l.Brightness = 0
end
end
end

local function build(pos)
origin = CF(pos.X, math.max(pos.Y, 0) + 5000, pos.Z)
spawnCF = origin * CF(0, 3.5, HL - 12)
model = Instance.new("Folder")
model.Name = "TheWorldStand_HiddenRoom"
table.clear(animators)
table.clear(flickers)
local ok, err = pcall(function()
buildShell()
buildWalls()
buildChandeliers()
buildThrone()
buildClocks()
buildFloorFx()
buildPortal()
mech.build()
end)
if not ok then
model:Destroy()
model = nil
error(err)
end
end

-- lighting (only changed on your screen, put back when you leave)
local function applyLighting()
if savedLight then
return
end
savedLight = { props = {}, atmos = {}, fx = {} }
for key, value in pairs(LIGHT) do
savedLight.props[key] = Lighting[key]
Lighting[key] = value
end
for _, c in ipairs(Lighting:GetChildren()) do
if c:IsA("Atmosphere") then
table.insert(savedLight.atmos, c)
c.Parent = nil
end
end
savedLight.fx[1] = new("BloomEffect", { Name = "TheWorldStand_RoomBloom", Intensity = 0.45, Size = 24, Threshold = 1.3 }, Lighting)
savedLight.fx[2] = new("ColorCorrectionEffect", { Name = "TheWorldStand_RoomGrade", Contrast = 0.1, Saturation = 0.08, TintColor = C3(255, 242, 232) }, Lighting)
end
local function restoreLighting()
local s = savedLight
if not s then
return
end
savedLight = nil
for key, value in pairs(s.props) do
Lighting[key] = value
end
for _, c in ipairs(s.atmos) do
pcall(function()
c.Parent = Lighting
end)
end
for _, fx in ipairs(s.fx) do
fx:Destroy()
end
end

local function teleport(root, cf)
moveToken = moveToken + 1
local mine = moveToken
anchoredRoot = root
root.Anchored = true
root.CFrame = cf
root.AssemblyLinearVelocity = Vector3.zero
root.AssemblyAngularVelocity = Vector3.zero
task.spawn(function()
pcall(function()
player:RequestStreamAroundAsync(cf.Position)
end)
end)
task.spawn(function()
-- hold still until there is ground underneath, so a streaming map cannot drop you
local params = RaycastParams.new()
params.FilterType = Enum.RaycastFilterType.Exclude
params.FilterDescendantsInstances = { root.Parent, folder }
local deadline = os.clock() + 3
task.wait(0.2)
while mine == moveToken and os.clock() < deadline and not workspace:Raycast(cf.Position, V3(0, -500, 0), params) do
task.wait(0.1)
end
if mine == moveToken then
root.Anchored = false
anchoredRoot = nil
end
end)
end

local function hideVeil()
if veil then
veil.BackgroundTransparency = 1
emblem.GroupTransparency = 1
tunnel.GroupTransparency = 1
end
end
local function restore(goBack)
token = token + 1
stand()
stopTheme(false)
closeRifts()
mech.reset()
local _, _, root = body()
if anchoredRoot then
moveToken = moveToken + 1
anchoredRoot.Anchored = false
anchoredRoot = nil
end
if goBack and root and origin and returnCF and origin:PointToObjectSpace(root.Position).Magnitude < 600 then
root.CFrame = returnCF
root.AssemblyLinearVelocity = Vector3.zero
end
restoreLighting()
if model then
model.Parent = nil
end
state = "outside"
hideVeil()
end

local leave
local function ensureGui()
if gui and gui.Parent then
return
end
local pg = player:FindFirstChildOfClass("PlayerGui") or player:WaitForChild("PlayerGui", 5)
gui = new("ScreenGui", { Name = "TheWorldStand_Room", IgnoreGuiInset = true, ResetOnSpawn = false, DisplayOrder = 1001, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, pg)
veil = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = C3(8, 4, 14), BackgroundTransparency = 1, BorderSizePixel = 0 }, gui)
veil.ZIndex = 1
tunnel = new("CanvasGroup", {
AnchorPoint = CENTER, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(300, 300),
BackgroundTransparency = 1, BorderSizePixel = 0, GroupTransparency = 1, ZIndex = 2,
}, gui)
for i = 0, 47 do
local streak = bar(holder(tunnel, 1, i * 7.5), 0.5, rnd(0, 0.2), rnd(0.003, 0.011), rnd(0.1, 0.27), i % 3 == 0 and GOLD_HI or VIOLET)
new("UIGradient", { Rotation = 90, Transparency = ns({ { 0, 0 }, { 1, 1 } }) }, streak)
end
emblem = new("CanvasGroup", {
AnchorPoint = CENTER, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(340, 340),
BackgroundTransparency = 1, BorderSizePixel = 0, GroupTransparency = 1, ZIndex = 3,
}, gui)
spinner = holder(emblem, 1)
hoop(spinner, 0.97, 3, GOLD_HI)
hoop(spinner, 0.84, 2, VIOLET, 0.2)
for i = 0, 23 do
bar(holder(spinner, 0.96, i * 15), 0.5, 0, 0.008, i % 2 == 0 and 0.06 or 0.03, GOLD_HI)
end
title = new("TextLabel", {
AnchorPoint = CENTER, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.72, 0.14),
BackgroundTransparency = 1, Font = Enum.Font.Garamond, TextScaled = true, Text = "",
TextColor3 = GOLD_HI,
}, emblem)
end
local function transition(text, middle)
token = token + 1
local mine = token
ensureGui()
title.Text = text
spinner.Rotation = 0
tween(spinner, 1.5, { Rotation = 270 }, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
tween(veil, 0.35, { BackgroundTransparency = 0 })
tunnel.Size = UDim2.fromOffset(300, 300)
tunnel.Rotation = 0
tween(tunnel, 0.25, { GroupTransparency = 0.05 })
tween(tunnel, 1.4, { Size = UDim2.fromOffset(1900, 1900), Rotation = 70 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
tween(emblem, 0.3, { GroupTransparency = 0 })
task.delay(0.42, function()
if dead or token ~= mine then
return
end
local ok, err = pcall(middle)
if not ok then
warn("[THE WORLD STAND] Hidden Room error: " .. tostring(err))
restore(true)
return
end
task.delay(0.3, function()
if token == mine then
tween(veil, 0.6, { BackgroundTransparency = 1 })
tween(emblem, 0.45, { GroupTransparency = 1 })
tween(tunnel, 0.5, { GroupTransparency = 1 })
end
end)
end)
end
local function warpFx(root)
folder.Parent = workspace
hiddenFor = 0
local ground = groundAt(root)
pillar(ground.Position, 60, 3, 0.6)
sigil(ground, 24, 1.3, 1)
groundRing(ground, 42, 0.8, 16, 0)
dome(root.Position, 2, 18, 0.5, VIOLET, MAT.Neon, 0.35)
rays(root.Position, 20, 3, 14, 0.5, 0.14, false)
strikeFlash(root.Position, 40, 6, 0.5)
FX.flatRing(ground.Position + V3(0, 0.5, 0), 2, 20, 0.7, GOLD_HI, 0.5, 36)
FX.helix(function()
return root.Position
end, 5, -3, 7, 1.1, VIOLET, 4)
end

local function enterRift(r, char, root)
X.endTimeStop()
X.setBoost(false)
state = "entering"
returnCF = r.returnCF
local cam = workspace.CurrentCamera
returnCam = cam and root.CFrame:ToObjectSpace(cam.CFrame)
anchoredRoot = root
root.Anchored = true
playSfx(root)
flare(r.cf.Position, 18, 0.5)
rays(r.cf.Position, 28, 1, 14, 0.4, 0.14, true)
FX.ring(r.cf, 14, 0.5, 0.4, GOLD_HI, 0.6, 36)
impact(0.7, 12, 0.45, 16)
transition("HIDDEN ROOM", function()
local now, h, rt = body()
if now ~= char or h.Health <= 0 then
pcall(function()
root.Anchored = false
end)
anchoredRoot = nil
state = "outside"
return
end
if not model then
build(returnCF.Position)
end
model.Parent = workspace
applyLighting()
teleport(rt, spawnCF)
local c = workspace.CurrentCamera
if c then
c.CFrame = CFrame.lookAt(origin:PointToWorldSpace(V3(0, 12, HL - 1.5)), origin:PointToWorldSpace(V3(0, 9, 60)))
end
state = "inside"
startTheme()
end)
end

-- where the portal goes: in front of you, further out if you are running, never through a wall
local function placeRift(root)
local look = root.CFrame.LookVector
local flat = V3(look.X, 0, look.Z)
flat = flat.Magnitude > 0.01 and flat.Unit or V3(0, 0, -1)
local v = root.AssemblyLinearVelocity
local dist = CFG.PortalDistance + math.min(V3(v.X, 0, v.Z).Magnitude * 0.42, 52)
rayParams.FilterDescendantsInstances = { player.Character, folder }
local wall = workspace:Raycast(root.Position, flat * (dist + 1.5), rayParams)
if wall then
dist = math.max(4, (wall.Position - root.Position).Magnitude - 1.5)
end
local spot = root.Position + flat * dist
local down = workspace:Raycast(spot + V3(0, 6, 0), V3(0, -30, 0), rayParams)
local feet = root.Position.Y - 3
local gy = down and down.Position.Y or feet
if math.abs(gy - feet) > 8 then
gy = feet
end
local center = V3(spot.X, gy + RH + 0.25, spot.Z)
return CFrame.lookAt(center, center - flat), V3(spot.X, gy, spot.Z)
end

local function cast()
local _, hum, root = body()
if not root or hum.Health <= 0 or hum.SeatPart or not active then
return
end
if os.clock() < readyAt then
X.denyRoom()
return
end
readyAt = os.clock() + CFG.RoomCooldown
local cf, ground = placeRift(root)
local r = openRift(cf, CFG.PortalLife, true, ground)
-- you come back to where you cast it, facing away from the portal
r.returnCF = CFrame.lookAt(root.Position, root.Position + cf.LookVector)
riftSound(CFG.PortalOpenId, cf.Position)
end

local function checkRiftEntry()
local r = mainRift()
if not r or os.clock() - r.born < RIFT_ARM then
return
end
local char, hum, root = body()
if not root or hum.Health <= 0 or hum.SeatPart then
return
end
local lp = r.cf:PointToObjectSpace(root.Position)
local prev = r.prev
r.prev = lp
local function inside(x, y)
return (x / (RW + 0.6)) ^ 2 + (y / (RH + 1)) ^ 2 <= 1
end
local hit = math.abs(lp.Z) < 1.6 and inside(lp.X, lp.Y)
-- at run speed you can skip past the plane in one frame, so check the path too
if not hit and prev and prev.Z * lp.Z < 0 and (prev - lp).Magnitude < 30 then
local a = prev.Z / (prev.Z - lp.Z)
hit = inside(prev.X + (lp.X - prev.X) * a, prev.Y + (lp.Y - prev.Y) * a)
end
if hit then
r.prev = nil
enterRift(r, char, root)
end
end

leave = function()
if state ~= "inside" then
return
end
local char, _, root = body()
if not root then
return
end
stand()
state = "leaving"
playSfx(root)
stopTheme(true)
transition("RETURNING", function()
local now, _, r = body()
if now ~= char then
restore(false)
return
end
mech.reset()
restoreLighting()
model.Parent = nil
teleport(r, returnCF)
local cam = workspace.CurrentCamera
if cam and returnCam then
cam.CFrame = returnCF * returnCam
end
state = "outside"
impact(0.5, 6, 0.4, -8)
if not mainRift() then
local back = returnCF:PointToWorldSpace(V3(0, 3, 4))
openRift(CFrame.lookAt(back, back + returnCF.LookVector), 0.8, false)
end
warpFx(r)
end)
end

local function toggle()
if dead or not active then
return
end
if state == "outside" then
cast()
elseif state == "inside" then
leave()
end
end

local function update(ad)
updateRifts(ad)
if #rifts > 0 then
hiddenFor = 0
if folder.Parent ~= workspace then
folder.Parent = workspace
end
end
if state == "outside" then
checkRiftEntry()
end
if state ~= "inside" then
return
end
local _, hum, root = body()
if not root or hum.Health <= 0 then
return
end
local lp = origin:PointToObjectSpace(root.Position)
if lp.Magnitude > 600 then
restore(false) -- something else moved you out (the game or another script)
return
end
if lp.Y < -25 then
teleport(root, spawnCF)
end
if not sitting and lp.Z > HL - 4.5 and math.abs(lp.X) < 9.2 and lp.Y < 22 then
leave()
return
end
if sitting and os.clock() - sitting.since > 0.6 and hum.MoveDirection.Magnitude > 0.1 then
stand()
end
for key, value in pairs(LIGHT) do
if Lighting[key] ~= value then
Lighting[key] = value
end
end
if mech.endless then
stamina, exhausted = CFG.StaminaMax, false
end
X.precise = math.abs(lp.X) > 36 and lp.Z > -80 and lp.Z < 100
mech.freeze(X.timeFrozen)
if X.timeFrozen then
return
end
clock = clock + ad
for _, animate in ipairs(animators) do
animate(clock, ad, lp)
end
end

local conns = {
UserInputService.InputBegan:Connect(function(input, processed)
if processed or dead or input.KeyCode == Enum.KeyCode.Unknown then
return
end
if table.find(CFG.RoomKeys, input.KeyCode) and active then
toggle()
end
end),
UserInputService.JumpRequest:Connect(function()
if sitting and os.clock() - sitting.since > 0.4 then
stand()
end
end),
}

return {
state = function()
return state
end,
toggle = toggle,
update = update,
cooldownLeft = function()
return math.max(0, readyAt - os.clock())
end,
portalLeft = function()
local r = mainRift()
return r and math.max(0, r.life - (os.clock() - r.born)) or 0
end,
reset = function()
restore(false)
readyAt = 0
end,
destroy = function()
restore(true)
for _, c in ipairs(conns) do
c:Disconnect()
end
if model then
model:Destroy()
model = nil
end
if gui then
gui:Destroy()
end
end,
}
end
local ok, result = pcall(buildRoomSystem)
if ok then
Room = result
else
warn("[THE WORLD STAND] Hidden Room failed to start: " .. tostring(result))
end
end
do
local function install()
local pg = player:FindFirstChildOfClass("PlayerGui") or player:WaitForChild("PlayerGui", 5)
local CENTER = Vector2.new(0.5, 0.5)
local GOLD, GOLD_LIGHT, GOLD_DARK = CFG.Sand, CFG.SandLight, CFG.SandDark
local INK = Color3.fromRGB(16, 12, 7)
local DIM = Color3.fromRGB(206, 192, 156)
local RED = CFG.StaminaColor
local RED_LIGHT = Color3.fromRGB(255, 142, 126)
local NSK, CSK = NumberSequenceKeypoint.new, ColorSequenceKeypoint.new
local EASE, DIR = Enum.EasingStyle, Enum.EasingDirection
local function new(class, props, parent)
local o = Instance.new(class)
for key, value in pairs(props) do
o[key] = value
end
o.Parent = parent
return o
end
local function round(inst, r)
new("UICorner", { CornerRadius = UDim.new(r or 0.5, 0) }, inst)
end
local function mkGui(name, order)
return new("ScreenGui", {
Name = name,
IgnoreGuiInset = true,
ResetOnSpawn = false,
DisplayOrder = order,
ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, pg)
end
local function worldRoot()
return trackedChar and trackedChar:FindFirstChild("HumanoidRootPart")
end
local clockGui = mkGui("TheWorldStand_Clock", 1000)
local hudGui = mkGui("TheWorldStand_HUD", 20)
local vigGui = mkGui("TheWorldStand_Vignette", 15)
hudGui.Enabled = false
local tsState, tsToken, tsEnd, tsCool = "idle", 0, 0, 0
local worldFrozen, tsGrade = false, 0
local frozen, frozenTracks = {}, {}
local hudDeny = function() end
local ccTS = new("ColorCorrectionEffect", { Name = "TheWorldStand_TimeStop", Enabled = false }, Lighting)
local bloomTS = new("BloomEffect", { Name = "TheWorldStand_Bloom", Enabled = false, Intensity = 0, Size = 28, Threshold = 0.9 }, Lighting)
local vig = new("CanvasGroup", {
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
BorderSizePixel = 0,
GroupTransparency = 1,
}, vigGui)
local function vigEdge(anchor, position, size, rotation)
local f = new("Frame", {
AnchorPoint = anchor,
Position = position,
Size = size,
BackgroundColor3 = Color3.fromRGB(38, 24, 6),
BorderSizePixel = 0,
}, vig)
new("UIGradient", { Rotation = rotation, Transparency = NumberSequence.new({ NSK(0, 0.15), NSK(1, 1) }) }, f)
end
vigEdge(Vector2.new(0, 0), UDim2.fromScale(0, 0), UDim2.fromScale(1, 0.3), 90)
vigEdge(Vector2.new(0, 1), UDim2.fromScale(0, 1), UDim2.fromScale(1, 0.3), 270)
vigEdge(Vector2.new(0, 0), UDim2.fromScale(0, 0), UDim2.fromScale(0.22, 1), 0)
vigEdge(Vector2.new(1, 0), UDim2.fromScale(1, 0), UDim2.fromScale(0.22, 1), 180)
local motePart = ghostPart("TimeMotes", Vector3.new(80, 36, 80))
local motes = emitter("TimeMotes", motePart, {
Texture = SPARKLE,
Rate = 0,
Shape = Enum.ParticleEmitterShape.Box,
ShapeStyle = Enum.ParticleEmitterShapeStyle.Volume,
Lifetime = NumberRange.new(3, 5),
Speed = NumberRange.new(0.2, 1.2),
Acceleration = Vector3.new(0, 0.3, 0),
Drag = 1,
Rotation = NumberRange.new(0, 360),
RotSpeed = NumberRange.new(-40, 40),
LightEmission = 0.9,
LockedToPart = false,
Size = ns({ { 0, 0 }, { 0.2, 0.55 }, { 1, 0 } }),
Transparency = ns({ { 0, 1 }, { 0.2, 0.15 }, { 0.8, 0.4 }, { 1, 1 } }),
})
local markCount, scanTimer = 0, 0
local holdConn
local serverStunned = false
local function setServerStun(on)
if on == serverStunned then
return
end
local remote = game:GetService("ReplicatedStorage"):FindFirstChild(CFG.TimeStopRemote)
if remote and remote:IsA("RemoteEvent") then
serverStunned = on
remote:FireServer(on)
end
end
local function lockMark(hum, mroot)
if markCount >= CFG.TimeStopMarks then
return nil
end
markCount = markCount + 1
local drop = (hum.RigType == Enum.HumanoidRigType.R6) and 3 or (hum.HipHeight + mroot.Size.Y / 2)
local part = ghostPart("TimeLock", Vector3.new(8, 0.1, 8))
part.CFrame = CFrame.new(mroot.Position - Vector3.new(0, drop - 0.15, 0))
local sg = surfaceCanvas(part, 2.2)
local face = new("Frame", { AnchorPoint = CENTER, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.3, 0.3), BackgroundTransparency = 1 }, sg)
round(face)
new("UIStroke", { Color = GOLD_LIGHT, Thickness = 9, Transparency = 0.1 }, face)
for _, hand in ipairs({ { 0.42, 0 }, { 0.3, 115 } }) do
local holder = new("Frame", { AnchorPoint = CENTER, Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(1, 1), Rotation = hand[2], BackgroundTransparency = 1 }, face)
new("Frame", { AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromScale(0.04, hand[1]), BackgroundColor3 = GOLD_LIGHT, BorderSizePixel = 0 }, holder)
end
tween(face, 0.4, { Size = UDim2.fromScale(0.9, 0.9) }, EASE.Back, DIR.Out)
return part
end
local function capture(model, hum, mroot)
local e = {
hum = hum, root = mroot, cf = mroot.CFrame,
anchored = mroot.Anchored and not model:GetAttribute("TimeStopped"),
joints = {}, paused = {}, sounds = {}, resume = {},
}
local function hold(inst, prop, value)
e.paused[#e.paused + 1] = { inst, prop, inst[prop] }
inst[prop] = value
end
for _, d in ipairs(model:GetDescendants()) do
if d:IsA("Motor6D") or d:IsA("Bone") or d:IsA("AnimationConstraint") then
e.joints[#e.joints + 1] = { joint = d, pose = d.Transform, c0 = d:IsA("Motor6D") and d.C0 or nil }
elseif d:IsA("ParticleEmitter") then
hold(d, "TimeScale", 0)
elseif d:IsA("Beam") then
hold(d, "TextureSpeed", 0)
elseif d:IsA("Sound") then
e.sounds[#e.sounds + 1] = d
end
end
mroot.Anchored = true
e.mark = lockMark(hum, mroot)
frozen[model] = e
end
local function release(model)
local e = frozen[model]
if not e then
return
end
frozen[model] = nil
pcall(function()
e.root.Anchored = e.anchored
end)
for _, p in ipairs(e.paused) do
pcall(function()
p[1][p[2]] = p[3]
end)
end
for sound in pairs(e.resume) do
pcall(function()
sound:Resume()
end)
end
if e.mark then
groundRing(e.mark.CFrame, 14, 0.5, 8, 0.1)
e.mark:Destroy()
markCount = markCount - 1
end
end
local function freezeWorld(root)
if not CFG.TimeStopFreezeOthers then
return
end
for model, hum in pairs(humModels) do
if not frozen[model] and model ~= trackedChar and model.Parent and hum.Parent == model and hum.Health > 0 then
local mroot = model:FindFirstChild("HumanoidRootPart") or model.PrimaryPart
if mroot and (mroot.Position - root.Position).Magnitude <= CFG.TimeStopRange then
capture(model, hum, mroot)
end
end
end
end
local function updateFrozen()
for model, e in pairs(frozen) do
local mroot = e.root
if not (model.Parent and mroot.Parent) or e.hum.Health <= 0 then
release(model)
else
mroot.Anchored = true
mroot.CFrame = e.cf
mroot.AssemblyLinearVelocity = Vector3.zero
mroot.AssemblyAngularVelocity = Vector3.zero
for _, j in ipairs(e.joints) do
j.joint.Transform = j.pose
if j.c0 then
j.joint.C0 = j.c0
end
end
local animator = e.hum:FindFirstChildOfClass("Animator")
if animator then
for _, tr in ipairs(animator:GetPlayingAnimationTracks()) do
if tr.Speed ~= 0 then
if frozenTracks[tr] == nil then
frozenTracks[tr] = tr.Speed
end
tr:AdjustSpeed(0)
end
end
end
for _, sound in ipairs(e.sounds) do
if sound.IsPlaying then
sound:Pause()
e.resume[sound] = true
end
end
end
end
end
local function startFreeze(root)
freezeWorld(root)
setServerStun(true)
motes.TimeScale = 1
motes:Emit(220)
later(0.6, function()
if worldFrozen then
motes.TimeScale = 0.02
end
end)
if holdConn then
holdConn:Disconnect()
end
scanTimer = 0.25
-- Stepped runs after the animator, so the saved pose wins every frame
holdConn = RunService.Stepped:Connect(function(_, stepDt)
scanTimer = scanTimer - stepDt
if scanTimer <= 0 then
scanTimer = 0.25
local r = worldRoot()
if r then
freezeWorld(r)
end
end
updateFrozen()
end)
end
local function unfreezeWorld()
if holdConn then
holdConn:Disconnect()
holdConn = nil
end
for model in pairs(frozen) do
release(model)
end
for tr, speed in pairs(frozenTracks) do
pcall(function()
tr:AdjustSpeed(speed)
end)
end
frozenTracks = {}
motes.TimeScale = 1
setServerStun(false)
end
local ccInvert = new("ColorCorrectionEffect", { Name = "TheWorldStand_Invert", Enabled = false }, Lighting)
local function invertPulse(life)
if not CFG.ScreenFX then
return
end
ccInvert.Saturation, ccInvert.Contrast, ccInvert.Enabled = -2, 0.35, true
tween(ccInvert, life, { Saturation = 0, Contrast = 0 }, EASE.Quad, DIR.In)
later(life + 0.05, function()
ccInvert.Enabled = false
end)
end
local clockSeq = 0
local function buildClock()
local cam = workspace.CurrentCamera
local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
local S = math.clamp(math.floor(math.min(vp.X, vp.Y) * 0.56), 220, 560)
local group = new("CanvasGroup", {
Name = "Clock",
AnchorPoint = CENTER,
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(S * 0.55, S * 0.55),
BackgroundTransparency = 1,
BorderSizePixel = 0,
GroupTransparency = 1,
}, clockGui)
local function holder(parent, scale, rotation)
return new("Frame", {
AnchorPoint = CENTER,
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromScale(scale, scale),
Rotation = rotation or 0,
BackgroundTransparency = 1,
BorderSizePixel = 0,
}, parent)
end
local function ring(scale, thick, color, transparency)
local f = holder(group, scale)
round(f)
new("UIStroke", { Color = color, Thickness = thick, Transparency = transparency }, f)
return f
end
local function stick(parent, w, h, color, tail)
local f = new("Frame", {
AnchorPoint = Vector2.new(0.5, tail and 0 or 1),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromScale(w, h),
BackgroundColor3 = color,
BorderSizePixel = 0,
}, parent)
round(f)
return f
end
local face = holder(group, 0.94)
face.BackgroundColor3 = INK
face.BackgroundTransparency = 0.25
round(face)
ring(0.95, 10, GOLD, 0.86)
ring(0.94, 4, GOLD_LIGHT, 0)
ring(0.85, 2, GOLD, 0.45)
for i = 0, 59 do
local h = holder(group, 0.9, i * 6)
local major = i % 5 == 0
new("Frame", {
AnchorPoint = Vector2.new(0.5, 0),
Position = UDim2.fromScale(0.5, 0),
Size = UDim2.fromScale(major and 0.012 or 0.005, major and 0.06 or 0.03),
BackgroundColor3 = major and GOLD_LIGHT or GOLD,
BackgroundTransparency = major and 0 or 0.25,
BorderSizePixel = 0,
}, h)
end
for i = 0, 11 do
local a = math.rad(i * 30)
new("TextLabel", {
AnchorPoint = CENTER,
Position = UDim2.fromScale(0.5 + math.sin(a) * 0.335, 0.5 - math.cos(a) * 0.335),
Size = UDim2.fromScale(0.15, 0.1),
BackgroundTransparency = 1,
Font = Enum.Font.Garamond,
TextScaled = true,
Text = ROMAN[i + 1],
TextColor3 = GOLD_LIGHT,
}, group)
end
local sec = holder(group, 1)
stick(sec, 0.006, 0.4, Color3.fromRGB(255, 96, 84))
stick(sec, 0.006, 0.08, Color3.fromRGB(255, 96, 84), true)
local minute = holder(group, 1)
stick(minute, 0.016, 0.33, GOLD_LIGHT)
local hour = holder(group, 1)
stick(hour, 0.026, 0.22, GOLD)
local hub = holder(group, 0.06)
hub.BackgroundColor3 = GOLD_LIGHT
hub.BackgroundTransparency = 0
round(hub)
local pin = holder(group, 0.024)
pin.BackgroundColor3 = Color3.fromRGB(255, 96, 84)
pin.BackgroundTransparency = 0
round(pin)
local flashDisc = holder(group, 0.94)
flashDisc.BackgroundColor3 = WHITE
flashDisc.BackgroundTransparency = 1
round(flashDisc)
return { group = group, S = S, minute = minute, hour = hour, sec = sec, flash = flashDisc }
end
local function clockShock(S, thick, life)
local f = new("Frame", {
AnchorPoint = CENTER,
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromOffset(S * 0.9, S * 0.9),
BackgroundTransparency = 1,
BorderSizePixel = 0,
}, clockGui)
round(f)
local st = new("UIStroke", { Color = GOLD_LIGHT, Thickness = thick, Transparency = 0.05 }, f)
tween(f, life, { Size = UDim2.fromOffset(S * 2.1, S * 2.1) }, EASE.Exponential, DIR.Out)
tween(st, life, { Thickness = 1, Transparency = 1 }, EASE.Quad, DIR.Out)
Debris:AddItem(f, life + 0.1)
end
local function playClock(mode, onBeat)
if dead then
return
end
clockSeq = clockSeq + 1
local clk = buildClock()
local g, S = clk.group, clk.S
local full = UDim2.fromOffset(S, S)
Debris:AddItem(g, 5)
tween(g, 0.22, { Size = full, GroupTransparency = 0 }, EASE.Back, DIR.Out)
local function vanish()
tween(g, 0.32, { Size = UDim2.fromOffset(S * 1.3, S * 1.3), GroupTransparency = 1 }, EASE.Quad, DIR.In)
end
if mode == "stop" then
local run = CFG.ClockWindup
tween(clk.minute, run, { Rotation = 1080 }, EASE.Linear, DIR.Out)
tween(clk.hour, run, { Rotation = 360 }, EASE.Linear, DIR.Out)
tween(clk.sec, run, { Rotation = 4320 }, EASE.Linear, DIR.Out)
later(run, function()
clk.flash.BackgroundTransparency = 0.4
tween(clk.flash, 0.35, { BackgroundTransparency = 1 }, EASE.Quad, DIR.Out)
tween(g, 0.07, { Size = UDim2.fromOffset(S * 1.08, S * 1.08) }, EASE.Quad, DIR.Out)
later(0.07, function()
tween(g, 0.2, { Size = full }, EASE.Back, DIR.Out)
end)
clockShock(S, 10, 0.7)
later(0.09, function()
clockShock(S, 5, 0.6)
end)
if onBeat then
onBeat()
end
later(CFG.ClockHold, vanish)
end)
else
local run = CFG.ClockResume
tween(clk.minute, run, { Rotation = 1080 }, EASE.Linear, DIR.Out)
tween(clk.hour, run, { Rotation = 360 }, EASE.Linear, DIR.Out)
tween(clk.sec, run, { Rotation = 4320 }, EASE.Linear, DIR.Out)
later(CFG.ClockResumeBeat, function()
clk.flash.BackgroundTransparency = 0.55
tween(clk.flash, 0.3, { BackgroundTransparency = 1 }, EASE.Quad, DIR.Out)
clockShock(S, 7, 0.6)
if onBeat then
onBeat()
end
end)
later(run, vanish)
end
end
local function stopBeat(root)
local ground = groundAt(root)
local gp = ground.Position
local sp = root.Position
impact(1, 12, 1, -12, 1)
invertPulse(0.55)
dome(sp, 6, 160, 0.9, CFG.SandLight, Enum.Material.ForceField, 0.1)
later(0.08, function()
impact(0.5, 4, 0.5, 6)
end)
sigil(ground, 60, 2.2, 1)
groundRing(ground, 150, 0.9, 22, 0)
later(0.1, function()
groundRing(ground, 230, 1.3, 14, 0.25)
end)
later(0.22, function()
groundRing(ground, 120, 1.1, 9, 0.4)
end)
pillar(gp, 260, 5, 0.6)
dome(sp, 4, 70, 0.7, CFG.SandLight, Enum.Material.Neon, 0.55)
rays(sp, 28, 6, 26, 0.7, 0.18, false)
strikeFlash(sp, 90, 10, 0.5)
dustBurst(ground, 40)
FX.cracks(ground, 36, 13, 2.6)
FX.rubble(gp, 40, 1.3)
FX.ring(CFrame.new(sp) * CFrame.Angles(math.pi / 2, 0, 0), 3, 48, 0.8, CFG.SandLight, 0.8, 48)
FX.ring(CFrame.new(sp), 3, 36, 0.75, CFG.Sand, 0.6, 44)
FX.ring(CFrame.new(sp) * CFrame.Angles(0, math.pi / 2, 0), 3, 36, 0.75, CFG.Sand, 0.6, 44)
flash = math.max(flash, 0.9)
end
local function resumeBeat(root)
local ground = groundAt(root)
local sp = root.Position
impact(0.7, 8, 0.7, 10, 0.4)
invertPulse(0.35)
dome(sp, 150, 4, 0.7, CFG.SandLight, Enum.Material.ForceField, 0.1)
sigil(ground, 50, 1.6, -1)
groundRing(ground, 170, 0.9, 18, 0)
dome(sp, 70, 4, 0.6, CFG.SandLight, Enum.Material.Neon, 0.5)
rays(sp, 22, 40, 22, 0.55, 0.14, true)
FX.flatRing(sp, 55, 2, 0.6, CFG.SandLight, 0.8, 48)
FX.ring(CFrame.new(sp), 40, 2, 0.55, CFG.Sand, 0.6, 44)
FX.cracks(ground, 24, 9, 1.4)
strikeFlash(sp, 70, 8, 0.4)
flash = math.max(flash, 0.8)
end
local function startTimeStop()
if tsState ~= "idle" or not active then
return
end
local root = worldRoot()
if not root then
return
end
if os.clock() < tsCool then
hudDeny("time")
return
end
tsState = "winding"
tsToken = tsToken + 1
local token = tsToken
playSfx(root, { CFG.TimeStopOnId }, CFG.TimeStopVolume)
impact(0.2, 3, 0.25, 3)
sigil(groundAt(root), 24, CFG.ClockWindup + 0.4, 1)
rays(root.Position, 14, 18, 16, CFG.ClockWindup, 0.12, true)
playClock("stop", function()
if tsToken ~= token then
return
end
local r = worldRoot()
if not r then
return
end
tsState = "stopped"
tsEnd = os.clock() + CFG.TimeStopDuration
worldFrozen = true
startFreeze(r)
stopBeat(r)
end)
end
local function endTimeStop()
if tsState == "winding" then
tsToken = tsToken + 1
tsState = "idle"
return
end
if tsState ~= "stopped" then
return
end
tsState = "resuming"
tsToken = tsToken + 1
local token = tsToken
local root = worldRoot()
if root then
playSfx(root, { CFG.TimeStopOffId }, CFG.TimeStopVolume)
end
playClock("resume", function()
if tsToken ~= token then
return
end
worldFrozen = false
unfreezeWorld()
local r = worldRoot()
if r then
resumeBeat(r)
end
end)
later(CFG.ClockResume + 0.05, function()
if tsToken == token then
tsState = "idle"
tsCool = os.clock() + CFG.TimeStopCooldown
end
end)
end
local function resetTimeStop()
tsToken = tsToken + 1
tsState = "idle"
tsCool = 0
worldFrozen = false
unfreezeWorld()
X.boosting = false
end
local lastBoostSfx = -10
local function boostSfx()
if os.clock() - lastBoostSfx < CFG.BoostSoundGap then
return
end
local root = worldRoot()
if not root then
return
end
lastBoostSfx = os.clock()
playSfx(root, { CFG.BoostSoundId }, CFG.BoostSoundVolume)
end
local function setBoost(on)
if on == X.boosting then
return
end
if not on then
X.boosting = false
local root = active and worldRoot()
if root then
FX.boostEnd(root)
end
return
end
if not active then
return
end
if exhausted then
hudDeny("boost")
return
end
X.boosting = true
boostSfx()
impact(0.12, 2, 0.3, 5)
local root = worldRoot()
if root then
local ground = groundAt(root)
groundRing(ground, 20, 0.55, 9, 0.3)
dustBurst(ground, 16)
FX.cracks(ground, 11, 7, 0.8)
FX.rubble(ground.Position, 9, 0.6)
FX.boostIgnite(root)
end
end
local function toggleTimeStop()
if not active then
return
end
if tsState == "stopped" then
endTimeStop()
else
startTimeStop()
end
end
local function toggleBoost()
if not active then
return
end
setBoost(not X.boosting)
end
local touchOnly = UserInputService.TouchEnabled and not UserInputService.KeyboardEnabled
local function keyLabel(keys)
if touchOnly then
return "TAP"
end
return keys[1] and keys[1].Name or "?"
end
local dock = new("CanvasGroup", {
Name = "AbilityBar",
AnchorPoint = Vector2.new(0.5, 1),
Position = UDim2.new(0.5, 0, 1, -CFG.HudOffset),
Size = UDim2.fromOffset(696, 112),
BackgroundTransparency = 1,
BorderSizePixel = 0,
GroupTransparency = 1,
}, hudGui)
local hudScale = new("UIScale", { Scale = 1 }, dock)
new("TextLabel", {
AnchorPoint = Vector2.new(0.5, 0),
Position = UDim2.new(0.5, 0, 0, 0),
Size = UDim2.fromOffset(220, 22),
BackgroundTransparency = 1,
Font = Enum.Font.Garamond,
TextSize = 20,
Text = "T H E   W O R L D",
TextColor3 = GOLD_LIGHT,
TextTransparency = 0.1,
TextStrokeColor3 = INK,
TextStrokeTransparency = 0.5,
}, dock)
for _, side in ipairs({ -1, 1 }) do
local line = new("Frame", {
AnchorPoint = Vector2.new(side < 0 and 1 or 0, 0.5),
Position = UDim2.new(0.5, side * 118, 0, 11),
Size = UDim2.fromOffset(120, 2),
BackgroundColor3 = GOLD,
BorderSizePixel = 0,
}, dock)
new("UIGradient", {
Transparency = NumberSequence.new(side < 0 and { NSK(0, 1), NSK(1, 0.1) } or { NSK(0, 0.1), NSK(1, 1) }),
}, line)
end
local row = new("Frame", {
Position = UDim2.fromOffset(0, 30),
Size = UDim2.new(1, 0, 0, 74),
BackgroundTransparency = 1,
}, dock)
new("UIListLayout", {
FillDirection = Enum.FillDirection.Horizontal,
HorizontalAlignment = Enum.HorizontalAlignment.Center,
VerticalAlignment = Enum.VerticalAlignment.Center,
Padding = UDim.new(0, 14),
SortOrder = Enum.SortOrder.LayoutOrder,
}, row)
local function clockIcon(c, disc)
local face = new("Frame", {
AnchorPoint = CENTER,
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromScale(0.64, 0.64),
BackgroundTransparency = 1,
BorderSizePixel = 0,
}, disc)
round(face)
new("UIStroke", { Color = GOLD_LIGHT, Thickness = 1.5 }, face)
local function hand(w, h, rotation)
local holder = new("Frame", {
AnchorPoint = CENTER,
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromScale(0.64, 0.64),
Rotation = rotation,
BackgroundTransparency = 1,
BorderSizePixel = 0,
}, disc)
new("Frame", {
AnchorPoint = Vector2.new(0.5, 1),
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.new(0, w, h, 0),
BackgroundColor3 = GOLD_LIGHT,
BorderSizePixel = 0,
}, holder)
return holder
end
hand(2, 0.28, 120)
c.hand = hand(2, 0.42, 0)
end
local function boostIcon(c, disc)
new("TextLabel", {
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
Font = Enum.Font.GothamBlack,
TextScaled = true,
Text = ">>",
TextColor3 = RED_LIGHT,
}, disc)
new("UIPadding", {
PaddingTop = UDim.new(0.22, 0),
PaddingBottom = UDim.new(0.22, 0),
PaddingLeft = UDim.new(0.14, 0),
PaddingRight = UDim.new(0.14, 0),
}, disc:FindFirstChildOfClass("TextLabel"))
end
local function makeCard(titleText, keys, order, accent, accentLight, click, icon)
local c = { shake = 0, deny = 0, accent = accent, lit = 0, angle = 0, press = 0 }
c.holder = new("Frame", { LayoutOrder = order, Size = UDim2.fromOffset(212, 70), BackgroundTransparency = 1 }, row)
c.frame = new("Frame", {
AnchorPoint = CENTER,
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromScale(1, 1),
BackgroundColor3 = INK,
BackgroundTransparency = 0.15,
BorderSizePixel = 0,
ClipsDescendants = true,
}, c.holder)
round(c.frame, 0.16)
c.scale = new("UIScale", { Scale = 1 }, c.frame)
c.stroke = new("UIStroke", { Color = WHITE, Thickness = 1.6, Transparency = 0.3 }, c.frame)
c.strokeGrad = new("UIGradient", {
Color = ColorSequence.new({ CSK(0, accent:Lerp(INK, 0.55)), CSK(0.5, accentLight), CSK(1, accent:Lerp(INK, 0.55)) }),
}, c.stroke)
local sheen = new("Frame", { Size = UDim2.fromScale(1, 1), BackgroundColor3 = WHITE, BorderSizePixel = 0 }, c.frame)
round(sheen, 0.16)
new("UIGradient", { Rotation = 90, Transparency = NumberSequence.new({ NSK(0, 0.88), NSK(0.55, 1), NSK(1, 1) }) }, sheen)
local disc = new("Frame", {
AnchorPoint = Vector2.new(0, 0.5),
Position = UDim2.new(0, 10, 0.5, 0),
Size = UDim2.fromOffset(44, 44),
BackgroundColor3 = Color3.fromRGB(8, 6, 3),
BackgroundTransparency = 0.2,
BorderSizePixel = 0,
}, c.frame)
round(disc)
c.discStroke = new("UIStroke", { Color = accentLight, Thickness = 1.5, Transparency = 0.2 }, disc)
icon(c, disc)
new("TextLabel", {
Position = UDim2.fromOffset(64, 9),
Size = UDim2.new(1, -108, 0, 18),
BackgroundTransparency = 1,
Font = Enum.Font.GothamBlack,
TextScaled = true,
TextXAlignment = Enum.TextXAlignment.Left,
Text = titleText,
TextColor3 = accentLight,
}, c.frame)
new("UITextSizeConstraint", { MaxTextSize = 14, MinTextSize = 8 }, c.frame:FindFirstChildOfClass("TextLabel"))
local badge = new("Frame", {
AnchorPoint = Vector2.new(1, 0),
Position = UDim2.new(1, -8, 0, 8),
Size = UDim2.fromOffset(32, 20),
BackgroundColor3 = accent:Lerp(INK, 0.7),
BorderSizePixel = 0,
}, c.frame)
round(badge, 0.25)
new("UIStroke", { Color = accentLight, Thickness = 1, Transparency = 0.35 }, badge)
new("TextLabel", {
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
Font = Enum.Font.GothamBold,
TextSize = 11,
Text = keyLabel(keys),
TextColor3 = WHITE,
}, badge)
c.status = new("TextLabel", {
Position = UDim2.fromOffset(64, 30),
Size = UDim2.new(1, -72, 0, 16),
BackgroundTransparency = 1,
Font = Enum.Font.GothamMedium,
TextScaled = true,
TextXAlignment = Enum.TextXAlignment.Left,
Text = "",
TextColor3 = DIM,
}, c.frame)
new("UITextSizeConstraint", { MaxTextSize = 12, MinTextSize = 6 }, c.status)
c.track = new("Frame", {
Position = UDim2.new(0, 64, 1, -15),
Size = UDim2.new(1, -76, 0, 5),
BackgroundColor3 = Color3.fromRGB(34, 26, 14),
BorderSizePixel = 0,
}, c.frame)
round(c.track)
c.fill = new("Frame", { Size = UDim2.fromScale(0, 1), BackgroundColor3 = accentLight, BorderSizePixel = 0 }, c.track)
round(c.fill)
c.shade = new("Frame", {
Size = UDim2.fromScale(1, 1),
BackgroundColor3 = Color3.new(0, 0, 0),
BackgroundTransparency = 1,
BorderSizePixel = 0,
ZIndex = 5,
}, c.frame)
round(c.shade, 0.16)
local btn = new("TextButton", {
Size = UDim2.fromScale(1, 1),
BackgroundTransparency = 1,
Text = "",
AutoButtonColor = false,
ZIndex = 9,
}, c.frame)
btn.MouseButton1Down:Connect(function()
c.press = 1
end)
btn.Activated:Connect(click)
return c
end
local cardTime = makeCard("TIME STOP", CFG.TimeStopKeys, 1, GOLD, GOLD_LIGHT, toggleTimeStop, clockIcon)
local cardBoost = makeCard("BOOST", CFG.BoostKeys, 2, RED, RED_LIGHT, toggleBoost, boostIcon)
local ROOM, ROOM_LIGHT = Color3.fromRGB(150, 96, 230), Color3.fromRGB(214, 184, 255)
local function roomIcon(_, disc)
local door = new("Frame", {
AnchorPoint = CENTER,
Position = UDim2.fromScale(0.5, 0.5),
Size = UDim2.fromScale(0.44, 0.66),
BackgroundTransparency = 1,
BorderSizePixel = 0,
}, disc)
round(door, 0.45)
new("UIStroke", { Color = ROOM_LIGHT, Thickness = 1.6 }, door)
local knob = new("Frame", {
AnchorPoint = CENTER,
Position = UDim2.fromScale(0.72, 0.55),
Size = UDim2.fromOffset(4, 4),
BackgroundColor3 = ROOM_LIGHT,
BorderSizePixel = 0,
}, door)
round(knob)
end
local cardRoom = makeCard("HIDDEN ROOM", CFG.RoomKeys, 3, ROOM, ROOM_LIGHT, function()
if Room then
Room.toggle()
end
end, roomIcon)
hudDeny = function(which)
local c = (which == "boost") and cardBoost or (which == "room") and cardRoom or cardTime
c.shake = 1
c.deny = 1
end
local function applyCard(c, o, now, ad)
c.deny = math.max(0, c.deny - ad * 2.2)
c.shake = c.shake * math.exp(-8 * ad)
c.press = c.press * math.exp(-11 * ad)
c.lit = c.lit + (o.lit - c.lit) * (1 - math.exp(-12 * ad))
local dx = c.shake > 0.02 and math.sin(now * 55) * 7 * c.shake or 0
c.frame.Position = UDim2.new(0.5, dx, 0.5, 0)
c.scale.Scale = 1 - 0.07 * c.press
local lit = c.lit
c.stroke.Thickness = 1.6 + 1.6 * lit + 0.8 * c.deny
c.stroke.Transparency = 0.35 - 0.35 * lit
c.stroke.Color = WHITE:Lerp(Color3.fromRGB(255, 70, 60), c.deny)
c.angle = (c.angle + ad * (40 + 120 * lit)) % 360
c.strokeGrad.Rotation = c.angle
c.frame.BackgroundColor3 = INK:Lerp(c.accent:Lerp(INK, 0.55), lit * (0.5 + 0.25 * (0.5 + 0.5 * math.sin(now * 6))))
c.discStroke.Transparency = 0.5 - 0.5 * lit
c.status.Text = o.text
c.status.TextColor3 = o.textColor
if o.bar then
c.track.Visible = true
c.fill.Size = UDim2.fromScale(math.clamp(o.bar, 0, 1), 1)
c.fill.BackgroundColor3 = o.barColor
else
c.track.Visible = false
end
c.shade.BackgroundTransparency = 1 - o.shade
end
local oTime = { text = "", textColor = DIM, bar = nil, barColor = GOLD_LIGHT, lit = 0, shade = 0 }
local oBoost = { text = "", textColor = DIM, bar = nil, barColor = RED_LIGHT, lit = 0, shade = 0 }
local oRoom = { text = "", textColor = DIM, bar = nil, barColor = ROOM_LIGHT, lit = 0, shade = 0 }
local boostPct = (CFG.BoostSpeed / CFG.RunSpeed - 1) * 100
local hudShow = 0
local function updateHud(ad)
local want = active and 1 or 0
hudShow = hudShow + (want - hudShow) * (1 - math.exp(-9 * ad))
if want == 0 and hudShow < 0.01 then
if hudGui.Enabled then
hudGui.Enabled = false
end
return
end
if not hudGui.Enabled then
hudGui.Enabled = true
end
local now = os.clock()
local cam = workspace.CurrentCamera
if cam then
hudScale.Scale = math.clamp(math.min(cam.ViewportSize.Y / 900, cam.ViewportSize.X / 760), 0.55, 1.15)
end
dock.GroupTransparency = 1 - hudShow
dock.Position = UDim2.new(0.5, 0, 1, -CFG.HudOffset + (1 - hudShow) * 60)
local beat = 0.5 + 0.5 * math.sin(now * 6)
local o = oTime
o.bar, o.shade, o.barColor, o.textColor, o.lit = nil, 0, GOLD_LIGHT, DIM, 0
if tsState == "winding" then
o.text, o.lit, o.textColor = "TIME IS STOPPING...", 1, GOLD_LIGHT
elseif tsState == "stopped" then
local left = math.max(0, tsEnd - now)
local count = 0
for _ in pairs(frozen) do
count = count + 1
end
o.text = string.format("ACTIVE %.1fs | %d FROZEN", left, count)
o.bar, o.lit, o.textColor = left / CFG.TimeStopDuration, 1, GOLD_LIGHT
elseif tsState == "resuming" then
o.text, o.lit, o.textColor = "TIME RESUMES", 0.6, GOLD_LIGHT
elseif tsCool > now then
local cool = tsCool - now
o.text = string.format("COOLDOWN  %.1fs", cool)
o.bar, o.shade, o.barColor = 1 - cool / CFG.TimeStopCooldown, 0.5, GOLD_DARK
else
o.text, o.lit = "READY", 0.25 + 0.2 * beat
end
if tsState ~= "stopped" then
cardTime.hand.Rotation = (cardTime.hand.Rotation + ad * 50) % 360
end
applyCard(cardTime, o, now, ad)
o = oBoost
o.bar, o.shade, o.lit, o.textColor, o.barColor = stamina / CFG.StaminaMax, 0, 0, DIM, RED_LIGHT
if exhausted then
o.text, o.shade, o.textColor = "EXHAUSTED", 0.55, RED_LIGHT
o.barColor = RED:Lerp(WHITE, 0.35 * beat)
elseif X.boosting then
o.text = string.format("ON  +%.0f%%  x%.1f DRAIN", boostPct, CFG.BoostDrainMult)
o.lit, o.textColor = 1, RED_LIGHT
else
o.text = string.format("OFF  +%.0f%% SPEED", boostPct)
end
applyCard(cardBoost, o, now, ad)
o = oRoom
local where = Room and Room.state()
local hum = trackedChar and trackedChar:FindFirstChildOfClass("Humanoid")
o.lit, o.shade, o.textColor, o.bar = 0, 0, DIM, nil
local open = Room and Room.portalLeft() or 0
local cool = Room and Room.cooldownLeft() or 0
if not where then
o.text, o.shade = "UNAVAILABLE", 0.55
elseif where == "entering" then
o.text, o.lit, o.textColor = "STEPPING THROUGH...", 1, ROOM_LIGHT
elseif where == "leaving" then
o.text, o.lit, o.textColor = "RETURNING...", 0.6, ROOM_LIGHT
elseif where == "inside" then
o.text, o.lit, o.textColor = "INSIDE - TAP TO LEAVE", 0.8, ROOM_LIGHT
elseif open > 0 then
o.text, o.lit, o.textColor = string.format("PORTAL OPEN  %.1fs", open), 1, ROOM_LIGHT
o.bar, o.barColor = open / CFG.PortalLife, ROOM_LIGHT
elseif cool > 0 then
o.text, o.shade = string.format("COOLDOWN  %.1fs", cool), 0.5
o.bar, o.barColor = 1 - cool / CFG.RoomCooldown, ROOM
elseif hum and hum.SeatPart then
o.text = "STAND UP FIRST"
else
o.text, o.lit = "OPEN A PORTAL", 0.2 + 0.15 * beat
end
applyCard(cardRoom, o, now, ad)
end
local function update(ad, root)
local want = (X.boosting and runningForward) and 1 or 0
X.timeFrozen = worldFrozen
X.boostAmt = X.boostAmt + (want - X.boostAmt) * (1 - math.exp(-7 * ad))
if tsState == "stopped" and os.clock() >= tsEnd then
endTimeStop()
end
if tsState == "stopped" and root then
local sec = math.ceil(tsEnd - os.clock())
if sec ~= X.lastTick then
X.lastTick = sec
if sec < CFG.TimeStopDuration then
FX.timeTick(root, sec <= 3)
end
end
else
X.lastTick = nil
end
updateFrozen()
local goal = (worldFrozen and CFG.ScreenFX) and 1 or 0
tsGrade = tsGrade + (goal - tsGrade) * (1 - math.exp(-6 * ad))
if tsGrade > 0.01 then
ccTS.Enabled = true
ccTS.Saturation = -0.9 * tsGrade
ccTS.Contrast = 0.22 * tsGrade
ccTS.Brightness = -0.02 * tsGrade
ccTS.TintColor = WHITE:Lerp(Color3.fromRGB(255, 238, 200), 0.4 * tsGrade)
bloomTS.Enabled = true
bloomTS.Intensity = 0.35 * tsGrade
vig.GroupTransparency = 1 - 0.85 * tsGrade
elseif ccTS.Enabled then
ccTS.Enabled = false
bloomTS.Enabled = false
vig.GroupTransparency = 1
end
if root then
motePart.CFrame = CFrame.new(root.Position + Vector3.new(0, 7, 0))
end
updateHud(ad)
end
local function matches(list, keyCode)
for _, kc in ipairs(list) do
if kc == keyCode then
return true
end
end
return false
end
local inputConn = UserInputService.InputBegan:Connect(function(input, processed)
if processed or dead or not active then
return
end
local kc = input.KeyCode
if kc == Enum.KeyCode.Unknown then
return
end
if matches(CFG.TimeStopKeys, kc) then
cardTime.press = 1
toggleTimeStop()
elseif matches(CFG.BoostKeys, kc) then
cardBoost.press = 1
toggleBoost()
elseif matches(CFG.RoomKeys, kc) then
cardRoom.press = 1
end
end)
X.setBoost = setBoost
X.denyRoom = function()
hudDeny("room")
end
X.playBoostSfx = boostSfx
X.endTimeStop = endTimeStop
X.reset = resetTimeStop
X.update = update
X.destroy = function()
inputConn:Disconnect()
worldFrozen = false
unfreezeWorld()
for _, o in ipairs({ clockGui, hudGui, vigGui, ccTS, bloomTS, ccInvert }) do
pcall(function()
o:Destroy()
end)
end
end
end
local ok, err = pcall(install)
if not ok then
warn("[THE WORLD STAND] Ability bar / time stop failed to start: " .. tostring(err))
end
end
local function weldAccessory(char, acc)
local fh = acc:FindFirstChild("Handle")
if not (fh and fh:IsA("BasePart")) then
return false
end
fh.Anchored = false
fh.CanCollide = false
fh.Massless = true
for _, a1 in ipairs(fh:GetChildren()) do
if a1:IsA("Attachment") then
for _, part in ipairs(char:GetChildren()) do
local a0 = part:IsA("BasePart") and part:FindFirstChild(a1.Name)
if a0 and a0:IsA("Attachment") then
local weld = Instance.new("Weld")
weld.Name = "AccessoryWeld"
weld.Part0 = part
weld.Part1 = fh
weld.C0 = a0.CFrame
weld.C1 = a1.CFrame
weld.Parent = fh
acc.Parent = char
return true
end
end
end
end
local head = char:FindFirstChild("Head")
if head and head:IsA("BasePart") then
local weld = Instance.new("Weld")
weld.Name = "AccessoryWeld"
weld.Part0 = head
weld.Part1 = fh
weld.C0 = CFrame.new(0, 0, -head.Size.Z / 2)
weld.Parent = fh
acc.Parent = char
return true
end
return false
end
local function wearFace(char, hum, id)
if not faceTemplate then
faceTemplate = loadAccessory(FACE_ASSET_ID)
end
if not (active and runId == id) then
return
end
if not faceTemplate then
warn("[THE WORLD STAND] Face accessory " .. FACE_ASSET_ID .. " could not be loaded (it may not be an Accessory, or the asset isn't available to you).")
return
end
local acc = faceTemplate:Clone()
if not acc then
warn("[THE WORLD STAND] Face accessory could not be cloned.")
return
end
for _, d in ipairs(acc:GetDescendants()) do
if d:IsA("LuaSourceContainer") then
d:Destroy()
end
end
local fh = acc:FindFirstChild("Handle")
if not (fh and fh:IsA("BasePart")) then
acc:Destroy()
warn("[THE WORLD STAND] Face accessory has no Handle part.")
return
end
local ok, err = pcall(function()
hum:AddAccessory(acc)
end)
if not (ok and acc.Parent == char and fh:FindFirstChildWhichIsA("JointInstance")) then
if not ok then
warn("[THE WORLD STAND] AddAccessory failed (" .. tostring(err) .. ") - welding the face accessory manually.")
end
if not weldAccessory(char, acc) then
acc:Destroy()
warn("[THE WORLD STAND] Could not attach the face accessory.")
return
end
end
removeMask()
faceAcc = acc
end
local function deactivate()
if not active then
return
end
active = false
X.setBoost(false)
X.endTimeStop()
runId = runId + 1
target = 0
if diedConn then
diedConn:Disconnect()
diedConn = nil
end
if moveConn then
moveConn:Disconnect()
moveConn = nil
end
if jumpConn then
jumpConn:Disconnect()
jumpConn = nil
end
if jumpHum and jumpProp then
pcall(function()
jumpHum[jumpProp] = jumpOrig
end)
end
jumpHum, jumpProp, jumpOrig = nil, nil, nil
removeMask()
destroyDashFx()
for _, e in pairs(sensed) do
e.want = 0
end
local root = activeChar and activeChar:FindFirstChild("HumanoidRootPart")
activeChar = nil
if root and runningForward then
local v = root.AssemblyLinearVelocity
root.AssemblyLinearVelocity = Vector3.new(0, v.Y, 0)
end
runningForward = false
stopAnimation()
end
local function activate(char)
if active or not char then
return
end
local hum = char:FindFirstChildOfClass("Humanoid")
local root = char:FindFirstChild("HumanoidRootPart")
if not (hum and root) then
return
end
active = true
runId = runId + 1
local id = runId
activeChar = char
runningForward = false
target = 1
diedConn = hum.Died:Connect(deactivate)
X.boosting = false
X.curSpeed = CFG.RunSpeed
task.spawn(wearFace, char, hum, id)
buildDashFx(root, hum)
jumpHum = hum
if hum.UseJumpPower then
jumpProp, jumpOrig = "JumpPower", hum.JumpPower
jumpFast = jumpOrig * CFG.JumpBoost
else
jumpProp, jumpOrig = "JumpHeight", hum.JumpHeight
jumpFast = jumpOrig * CFG.JumpBoost ^ 2
end
jumpIsFast = not exhausted
hum[jumpProp] = jumpIsFast and jumpFast or jumpOrig
local fallSpeed = 0
jumpConn = hum.StateChanged:Connect(function(_, new)
if not (active and runId == id) then
return
end
if new == Enum.HumanoidStateType.Freefall then
fallSpeed = 0
elseif new == Enum.HumanoidStateType.Landed then
if fallSpeed > 60 then
FX.landing(root, fallSpeed)
end
fallSpeed = 0
elseif new == Enum.HumanoidStateType.Jumping and not exhausted then
FX.jumpBurst(root)
stamina = math.max(0, stamina - CFG.JumpCost)
regenWait = CFG.StaminaDelay
if stamina <= 0 then
exhausted = true
end
end
end)
moveConn = RunService.Stepped:Connect(function(_, stepDt)
if not (active and runId == id) or not root.Parent then
return
end
enforceAnimation()
if hum.FloorMaterial == Enum.Material.Air then
fallSpeed = math.max(fallSpeed, -root.AssemblyLinearVelocity.Y)
end
if hum.Health > 0 and hum.Health < hum.MaxHealth then
hum.Health = math.min(hum.MaxHealth, hum.Health + hum.MaxHealth * CFG.HealRate * stepDt)
end
local wantFast = not exhausted
if wantFast ~= jumpIsFast then
jumpIsFast = wantFast
pcall(function()
hum[jumpProp] = wantFast and jumpFast or jumpOrig
end)
end
local md = hum.MoveDirection
local fwd = 0
local cam = workspace.CurrentCamera
if cam and md.Magnitude > 0.1 then
local cl = cam.CFrame.LookVector
local camFlat = Vector3.new(cl.X, 0, cl.Z)
if camFlat.Magnitude > 0.001 then
fwd = md.Unit:Dot(camFlat.Unit)
end
end
local forward = fwd > (runningForward and CFG.ForwardDot * 0.5 or CFG.ForwardDot)
if exhausted then
forward = false
X.setBoost(false)
end
if X.precise then
forward = false
end
if forward ~= runningForward then
runningForward = forward
if forward then
beginRunAnim()
X.curSpeed = CFG.RunSpeed
if X.boosting then
X.playBoostSfx()
end
else
endRunAnim()
local v = root.AssemblyLinearVelocity
local w = md * hum.WalkSpeed
root.AssemblyLinearVelocity = Vector3.new(w.X, v.Y, w.Z)
end
end
if not forward then
return
end
stamina = stamina - CFG.StaminaDrain * (X.boosting and CFG.BoostDrainMult or 1) * math.min(stepDt, 0.1)
regenWait = CFG.StaminaDelay
if stamina <= 0 then
stamina = 0
exhausted = true
end
local flat = Vector3.new(md.X, 0, md.Z)
if flat.Magnitude < 0.001 then
return
end
local speedGoal = X.boosting and CFG.BoostSpeed or CFG.RunSpeed
X.curSpeed = X.curSpeed + (speedGoal - X.curSpeed) * (1 - math.exp(-9 * math.min(stepDt, 0.1)))
flat = flat.Unit * X.curSpeed
local st = hum:GetState()
local airborne = st == Enum.HumanoidStateType.Freefall or st == Enum.HumanoidStateType.Jumping
local vy = airborne and root.AssemblyLinearVelocity.Y or 0
root.AssemblyLinearVelocity = Vector3.new(flat.X, vy, flat.Z)
end)
task.spawn(prepareAnimation, hum, id)
end
local function makeTool()
local t = Instance.new("Tool")
t.Name = CFG.ToolName
t.RequiresHandle = false
t.CanBeDropped = false
t.Equipped:Connect(function()
activate(t.Parent)
end)
t.Unequipped:Connect(deactivate)
t.Parent = player:WaitForChild("Backpack")
return t
end
local pulseTimer = 1
local conn = RunService.RenderStepped:Connect(function(rawDt)
local char = player.Character
if char and char ~= trackedChar then
task.spawn(setup, char)
end
local root = trackedChar and trackedChar:FindFirstChild("HumanoidRootPart")
local ready = root ~= nil and rel ~= nil
local ad = math.min(rawDt, 0.1)
local dt = math.min(rawDt, 1 / 30)
local t = os.clock() - startTime
local move = 0
enforceAnimation()
if target ~= lastTarget then
lastTarget = target
if target == 1 then
materialized = false
pendingUnsummon = false
pendingSummon = true
if appear <= 0 then
pos = nil
end
else
pendingSummon = false
pendingUnsummon = appear > 0.1
end
end
if target == 1 then
if ready then
appear = math.min(appear + ad / CFG.SummonTime, 1)
end
else
appear = math.max(appear - ad / CFG.UnsummonTime, 0)
end
local materializeNow = false
if target == 1 and not materialized and appear >= 0.45 then
materialized = true
materializeNow = true
end
local ease = appear * appear * (3 - 2 * appear)
local vis = math.clamp((appear - 0.1) / 0.6, 0, 1)
vis = vis * vis * (3 - 2 * vis)
local visEff = vis
if vis > 0 and vis < 1 and math.random() < 0.38 then
visEff = vis * 0.2
end
local hidden = appear <= 0 and target == 0
if hidden then
hiddenFor = hiddenFor + ad
if hiddenFor > 4 and folder.Parent then
folder.Parent = nil
end
elseif ready then
hiddenFor = 0
if folder.Parent ~= workspace then
folder.Parent = workspace
end
local look = root.CFrame.LookVector
local frame = CFrame.new(root.Position) * CFrame.Angles(0, math.atan2(-look.X, -look.Z), 0)
local gv = root.AssemblyLinearVelocity
local run = math.clamp(Vector3.new(gv.X, 0, gv.Z).Magnitude / CFG.RunSpeed, 0, 1)
local bob = math.sin(t * CFG.BobSpeed) * CFG.BobHeight
+ math.sin(t * CFG.BobSpeed * 0.5 + 1.3) * CFG.BobHeight * 0.3
local goal = frame * CFrame.new(CFG.Offset + Vector3.new(-rel.X * CFG.Center, bob, run * CFG.Trail + X.boostAmt * 1.2)) * rel
local goalPos = goal.Position
if not pos or (pos - goalPos).Magnitude > 40 then
pos, vel, rot = goalPos, Vector3.new(0, 0, 0), goal.Rotation
end
vel = vel + ((goalPos - pos) * CFG.Stiffness + (gv - vel) * CFG.Damping) * dt
pos = pos + vel * dt
local off = pos - goalPos
local dist = off.Magnitude
if dist > CFG.MaxDrag then
local n = off / dist
pos = goalPos + n * CFG.MaxDrag
local outward = (vel - gv):Dot(n)
if outward > 0 then
vel = vel - n * outward
end
off = pos - goalPos
end
local lag = frame:VectorToObjectSpace(off)
move = math.max(math.clamp(lag.Magnitude / CFG.MaxDrag, 0, 1), run)
local tilt = CFrame.Angles(
math.clamp(lag.Z * CFG.TiltAmount + run * CFG.LeanBack, -CFG.MaxTilt, CFG.MaxTilt) + math.sin(t * 1.3) * 0.05 * CFG.Sway,
math.sin(t * 0.8) * 0.08 * CFG.Sway,
math.clamp(-lag.X * CFG.TiltAmount, -CFG.MaxTilt, CFG.MaxTilt) + math.cos(t * 1.7) * 0.04 * CFG.Sway - CFG.HeadTilt
)
local head = trackedChar:FindFirstChild("Head")
local headPos = (head and head:IsA("BasePart")) and head.Position or (root.Position + Vector3.new(0, 1.5, 0))
local toHead = headPos - (pos + Vector3.new(0, baseSize.Y * CFG.EyeHeight, 0))
local aim = toHead.Magnitude > 0.5 and CFrame.lookAt(Vector3.zero, toHead.Unit).Rotation or frame.Rotation
rot = rot:Lerp(aim * tilt * rel.Rotation, 1 - math.exp(-CFG.TurnSpeed * dt))
if animateSize then
local scaleF = (0.4 + 0.6 * ease) * (1 + math.sin(pulse * math.pi) * 0.22)
handle.Size = baseSize * scaleF
end
handle.CFrame = CFrame.new(pos) * rot
if pendingSummon then
pendingSummon = false
summonFx(root)
end
if pendingUnsummon then
pendingUnsummon = false
unsummonFx(root)
end
if materializeNow then
materializeFx()
end
end
flash = math.max(0, flash - ad * 3.2)
pulse = math.max(0, pulse - ad / 0.4)
for _, entry in ipairs(parts) do
entry.part.Transparency = fade(entry.base, visEff)
end
local breathe = math.sin(t * 2.4)
glow.Rate = 7 * vis
haze.Rate = (16 + 44 * move) * vis
grains.Rate = (30 + 90 * move) * vis
glints.Rate = (3 + 8 * move) * vis
gather.Rate = (target == 1 and appear < 0.45) and 260 or 0
scatter.Rate = (target == 0 and appear > 0.02) and 240 or 0
local wantTrail = vis > 0.3 and move > 0.12
if standTrail.Enabled ~= wantTrail then
standTrail.Enabled = wantTrail
end
aura.Enabled = vis > 0.01
aura.FillColor = CFG.Sand:Lerp(WHITE, math.clamp(flash, 0, 1) * 0.75)
aura.FillTransparency = fade(0.8 + breathe * 0.06 - flash * 0.7, visEff)
aura.OutlineTransparency = fade(0.3 + breathe * 0.1 - flash * 0.3, visEff)
light.Brightness = (1.2 + breathe * 0.25 + move * 0.6) * visEff + flash * 14
light.Range = 8 + 3 * k + flash * 16
fx.CFrame = CFrame.new(handle.Position)
updateScreenFx(ad, trackedChar, runningForward, X.boostAmt)
updateBolts(ad)
FX.update(ad, X.timeFrozen)
FX.wisps(handle.Position, (target == 1 and ready) and vis or 0, t, math.clamp(span * 0.75, 2, 4))
FX.speedLines(runningForward and X.boostAmt or 0)
if runningForward and X.boostAmt > 0.3 and root then
FX.wind(root, ad)
local hum = trackedChar:FindFirstChildOfClass("Humanoid")
if hum then
FX.boostTick(root, ad, hum.FloorMaterial ~= Enum.Material.Air)
end
end
if dashFx then
local d = dashFx
if d.trail.Enabled ~= runningForward then
d.trail.Enabled = runningForward
end
d.trail.Lifetime = 0.38 + 0.3 * X.boostAmt
local grounded = runningForward and d.hum.FloorMaterial ~= Enum.Material.Air
d.dust.Rate = grounded and (34 + 40 * X.boostAmt) or 0
d.sparks.Rate = runningForward and (45 + 90 * X.boostAmt) or 0
local cam = workspace.CurrentCamera
local far = cam ~= nil and root ~= nil and (cam.CFrame.Position - root.Position).Magnitude > 4
if runningForward and CFG.AfterImage and far and trackedChar then
d.timer = d.timer - ad
if d.timer <= 0 then
local boosted = X.boostAmt > 0.5
d.timer = boosted and CFG.BoostAfterImageEvery or CFG.AfterImageEvery
afterImage(trackedChar, boosted and FX.RED_LIGHT or nil, boosted and CFG.StaminaColor or nil)
end
else
d.timer = 0
end
end
if CFG.AuraPulse and target == 1 and materialized and ready then
pulseTimer = pulseTimer - ad
if pulseTimer <= 0 then
pulseTimer = CFG.AuraPulseEvery
groundRing(groundAt(root), 18, 1.5, 7, 0.6)
end
end
if target == 1 and materialized and ready then
senseTimer = senseTimer - ad
if senseTimer <= 0 then
senseTimer = 0.12
scanSenses(root)
end
end
updateSenses(ad)
updateStamina(ad, root)
if not X.failed then
local ok, err = pcall(X.update, ad, root)
if not ok then
X.failed = true
warn("[THE WORLD STAND] Ability update error: " .. tostring(err))
end
end
if Room then
local ok, err = pcall(Room.update, ad)
if not ok and not X.roomFailed then
X.roomFailed = true
warn("[THE WORLD STAND] Hidden Room update error: " .. tostring(err))
end
end
end)
tool = makeTool()
local charConn = player.CharacterAdded:Connect(function()
deactivate()
stamina, exhausted, regenWait = CFG.StaminaMax, false, 0
X.reset()
if Room then
Room.reset()
end
task.wait(0.75)
if not tool:IsDescendantOf(game) then
tool = makeTool()
end
end)
env.__DiosCleanup = function()
dead = true
if Room then
pcall(Room.destroy)
end
conn:Disconnect()
charConn:Disconnect()
deactivate()
stopAnimation()
destroyDashFx()
removeMask()
resetScreenFx()
for s in pairs(liveSfx) do
s:Destroy()
end
if tool then
tool:Destroy()
end
for model in pairs(sensed) do
removeSense(model)
end
for _, c in ipairs(senseConns) do
c:Disconnect()
end
senseFolder:Destroy()
X.destroy()
folder:Destroy()
cc:Destroy()
blur:Destroy()
if ui then
ui.board:Destroy()
end
if gui then
gui:Destroy()
end
end
print("[THE WORLD STAND] ready - equip THE WORLD STAND from your hotbar.")
end, function(e)
return (debug and debug.traceback) and debug.traceback(tostring(e), 2) or tostring(e)
end)
if not __ok then
warn("[THE WORLD STAND] failed to start: " .. tostring(__err))
end
