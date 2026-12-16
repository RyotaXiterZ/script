local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local Lighting = game:GetService("Lighting")
local HttpService = game:GetService("HttpService")

local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local BRAND = "Cryzen.LoL Prem"
local AIM_BIND = "CryzenPrem_Aim"
local FRAME_BIND = "CryzenPrem_Frame"
local CONFIG_FILE = "CryzenPrem_Slot1.json"

local Config = {
	MenuOpen = true,
	ActiveCategory = "Aimbot",
	ThemeAccent = Color3.fromRGB(115, 205, 255),
	WindowAlpha = 0.22,
	PanelAlpha = 0.34,

	-- Aimbot & Combat
	AimEnabled = false,
	SilentAimSnap = false, -- Fast snap on fire/hold without persistent lock
	AimHoldKey = Enum.UserInputType.MouseButton2,
	AimToggleMode = false,
	AimToggled = false,
	AimTeamCheck = true,
	AimAliveCheck = true,
	AimWallCheck = false,
	AimTargetPart = "Head", -- "Head", "HumanoidRootPart", "UpperTorso"
	AimPriority = "FOV", -- "FOV", "Distance", "LowestHP"
	AimSmoothing = 0.32,
	AimCurveExponent = 1.0,
	AimFovRadius = 165,
	AimShowFov = true,
	AimFovColor = Color3.fromRGB(120, 205, 255),
	AimFovThickness = 1.5,
	AimPrediction = 0.06,
	AimStickyTarget = true,
	AimDeadzone = 2,
	AimMaxDistance = 900,
	AimTriggerBot = false,
	AimTriggerDelay = 0.08,
	AimTriggerTeamCheck = true,
	AimTriggerWallCheck = true,
	AimTriggerHeadOnly = false,
	AimAutoFire = false,
	AimAutoFireRate = 0.09,
	AimLockCursorCenter = true,
	AimIgnoreForceField = true,
	AimIgnoreInvisible = false,
	AimMinHealth = 1,
	AimMaxHealth = 500,
	AimResetOnDeath = true,
	RivalsKatanaNoShoot = true,

	-- Visuals & ESP
	EspMaster = true,
	EspBoxes = true,
	EspBoxStyle = "Full", -- "Full", "Corner"
	EspBoxThickness = 1.5,
	EspBoxFill = false,
	EspBoxFillAlpha = 0.85,
	EspHealthBar = true,
	EspHealthText = true,
	EspHealthDynamicColor = true,
	EspTracers = false,
	EspTracerOrigin = "Bottom", -- "Bottom", "Center", "Top"
	EspTracerThickness = 1.5,
	EspNames = true,
	EspDistance = true,
	EspTeamCheck = true,
	EspShowTeammates = false,
	EspTeammateColor = Color3.fromRGB(120, 235, 175),
	EspEnemyColor = Color3.fromRGB(120, 205, 255),
	EspHealthColor = Color3.fromRGB(95, 235, 155),
	EspTextColor = Color3.fromRGB(238, 248, 255),
	EspMaxDistance = 1200,
	EspTextSize = 11,
	EspOutline = true,
	EspHighlight3D = false,
	EspHighlightAlpha = 0.65,
	EspShowDead = false,
	EspTracerMaxDist = 800,
	EspBoxStudsW = 4.2,
	EspBoxStudsH = 5.8,
	EspStudsOffsetY = -0.3,

	-- Movement & Character
	FlyEnabled = false,
	FlySpeed = 55,
	FlyVerticalSpeed = 45,
	FlyCameraRelative = true,
	WalkSpeedEnabled = false,
	WalkSpeed = 28,
	JumpPowerEnabled = false,
	JumpPower = 60,
	NoclipEnabled = false,
	NoclipAutoRestore = true,
	InfiniteJump = false,
	SpinBot = false,
	SpinSpeed = 12,
	AntiRagdoll = false,
	AutoRespawn = false,
	SprintBoost = false,
	SprintSpeed = 36,
	SprintKey = Enum.KeyCode.LeftShift,
	CrouchSlow = false,
	CrouchSpeed = 10,
	PlatformStandGuard = true,

	-- World & UI
	CamFovEnabled = false,
	CamFovValue = 85,
	Fullbright = false,
	NoFog = false,
	CrosshairEnabled = false,
	CrosshairSize = 8,
	CrosshairGap = 4,
	CrosshairColor = Color3.fromRGB(120, 205, 255),
	AntiAfk = true,
	WatermarkVisible = true,
	ProfileSlot = 1,
	SavedProfiles = {},
}

local FeatureRegistry = {}
local function registerFeature(cat, id, label, kind, key, extra)
	table.insert(FeatureRegistry, {
		category = cat,
		id = id,
		label = label,
		kind = kind,
		key = key,
		extra = extra,
	})
end

do
	-- Aimbot
	registerFeature("Aimbot", "AIM_01", "Aimbot Master", "toggle", "AimEnabled")
	registerFeature("Aimbot", "AIM_02", "Quick-Snap Aim (Silent Style)", "toggle", "SilentAimSnap")
	registerFeature("Aimbot", "AIM_03", "Toggle Mode (vs Hold)", "toggle", "AimToggleMode")
	registerFeature("Aimbot", "AIM_04", "Team Check", "toggle", "AimTeamCheck")
	registerFeature("Aimbot", "AIM_05", "Alive Check", "toggle", "AimAliveCheck")
	registerFeature("Aimbot", "AIM_06", "Wall / Line-of-Sight Check", "toggle", "AimWallCheck")
	registerFeature("Aimbot", "AIM_07", "Target Bone", "cycle", "AimTargetPart", { "Head", "HumanoidRootPart", "UpperTorso" })
	registerFeature("Aimbot", "AIM_08", "Target Priority", "cycle", "AimPriority", { "FOV", "Distance", "LowestHP" })
	registerFeature("Aimbot", "AIM_09", "Smoothing", "slider", "AimSmoothing", { 0.04, 1.0, "%.2f" })
	registerFeature("Aimbot", "AIM_10", "Curve Exponent", "slider", "AimCurveExponent", { 0.5, 2.5, "%.2f" })
	registerFeature("Aimbot", "AIM_11", "FOV Radius", "slider", "AimFovRadius", { 25, 500, "%.0f" })
	registerFeature("Aimbot", "AIM_12", "Show FOV Circle", "toggle", "AimShowFov")
	registerFeature("Aimbot", "AIM_13", "FOV Thickness", "slider", "AimFovThickness", { 1, 4, "%.1f" })
	registerFeature("Aimbot", "AIM_14", "Velocity Prediction", "slider", "AimPrediction", { 0, 0.30, "%.3f" })
	registerFeature("Aimbot", "AIM_15", "Sticky Target Lock", "toggle", "AimStickyTarget")
	registerFeature("Aimbot", "AIM_16", "Aim Deadzone (px)", "slider", "AimDeadzone", { 0, 20, "%.0f" })
	registerFeature("Aimbot", "AIM_17", "Max Aim Distance", "slider", "AimMaxDistance", { 50, 2000, "%.0f" })
	registerFeature("Aimbot", "AIM_18", "TriggerBot (Exact Raycast)", "toggle", "AimTriggerBot")
	registerFeature("Aimbot", "AIM_19", "TriggerBot Delay", "slider", "AimTriggerDelay", { 0.02, 0.35, "%.2f" })
	registerFeature("Aimbot", "AIM_20", "TriggerBot Team Check", "toggle", "AimTriggerTeamCheck")
	registerFeature("Aimbot", "AIM_21", "TriggerBot Wall Check", "toggle", "AimTriggerWallCheck")
	registerFeature("Aimbot", "AIM_22", "TriggerBot Head Only", "toggle", "AimTriggerHeadOnly")
	registerFeature("Aimbot", "AIM_23", "Auto Fire", "toggle", "AimAutoFire")
	registerFeature("Aimbot", "AIM_24", "Auto Fire Interval", "slider", "AimAutoFireRate", { 0.05, 0.40, "%.2f" })
	registerFeature("Aimbot", "AIM_25", "Rivals Katana (No Shooting)", "toggle", "RivalsKatanaNoShoot")
	registerFeature("Aimbot", "AIM_26", "Center Cursor on Lock", "toggle", "AimLockCursorCenter")
	registerFeature("Aimbot", "AIM_27", "Ignore ForceField", "toggle", "AimIgnoreForceField")
	registerFeature("Aimbot", "AIM_28", "Ignore Invisible", "toggle", "AimIgnoreInvisible")
	registerFeature("Aimbot", "AIM_29", "Min Target Health", "slider", "AimMinHealth", { 0, 100, "%.0f" })
	registerFeature("Aimbot", "AIM_30", "Max Target Health", "slider", "AimMaxHealth", { 50, 1000, "%.0f" })
	registerFeature("Aimbot", "AIM_31", "Reset Target on Death", "toggle", "AimResetOnDeath")
	registerFeature("Aimbot", "AIM_32", "FOV Palette", "cycle", "AimFovColor", {
		Color3.fromRGB(120, 205, 255),
		Color3.fromRGB(95, 235, 155),
		Color3.fromRGB(255, 195, 90),
		Color3.fromRGB(255, 115, 145),
	})

	-- ESP
	registerFeature("ESP", "ESP_01", "ESP Master", "toggle", "EspMaster")
	registerFeature("ESP", "ESP_02", "ESP Boxes", "toggle", "EspBoxes")
	registerFeature("ESP", "ESP_03", "Box Style", "cycle", "EspBoxStyle", { "Full", "Corner" })
	registerFeature("ESP", "ESP_04", "Box Border Thickness", "slider", "EspBoxThickness", { 1, 4, "%.1f" })
	registerFeature("ESP", "ESP_05", "Box Fill Tint", "toggle", "EspBoxFill")
	registerFeature("ESP", "ESP_06", "Box Width (Studs)", "slider", "EspBoxStudsW", { 2.5, 7.0, "%.1f" })
	registerFeature("ESP", "ESP_07", "Box Height (Studs)", "slider", "EspBoxStudsH", { 3.5, 8.5, "%.1f" })
	registerFeature("ESP", "ESP_08", "ESP Health Bar", "toggle", "EspHealthBar")
	registerFeature("ESP", "ESP_09", "ESP Health Text", "toggle", "EspHealthText")
	registerFeature("ESP", "ESP_10", "Dynamic Health Color", "toggle", "EspHealthDynamicColor")
	registerFeature("ESP", "ESP_11", "ESP Tracers", "toggle", "EspTracers")
	registerFeature("ESP", "ESP_12", "Tracer Origin", "cycle", "EspTracerOrigin", { "Bottom", "Center", "Top" })
	registerFeature("ESP", "ESP_13", "Tracer Thickness", "slider", "EspTracerThickness", { 1, 4, "%.1f" })
	registerFeature("ESP", "ESP_14", "Player Names", "toggle", "EspNames")
	registerFeature("ESP", "ESP_15", "Distance Readout", "toggle", "EspDistance")
	registerFeature("ESP", "ESP_16", "Team Check", "toggle", "EspTeamCheck")
	registerFeature("ESP", "ESP_17", "Show Teammates", "toggle", "EspShowTeammates")
	registerFeature("ESP", "ESP_18", "3D Highlight", "toggle", "EspHighlight3D")
	registerFeature("ESP", "ESP_19", "Max ESP Distance", "slider", "EspMaxDistance", { 100, 3000, "%.0f" })
	registerFeature("ESP", "ESP_20", "Label Text Size", "slider", "EspTextSize", { 9, 16, "%.0f" })
	registerFeature("ESP", "ESP_21", "ESP Color Theme", "cycle", "EspEnemyColor", {
		Color3.fromRGB(120, 205, 255),
		Color3.fromRGB(95, 235, 155),
		Color3.fromRGB(255, 195, 90),
		Color3.fromRGB(255, 115, 145),
	})

	-- Movement
	registerFeature("Movement", "MOV_01", "Fly", "toggle", "FlyEnabled")
	registerFeature("Movement", "MOV_02", "Fly Speed", "slider", "FlySpeed", { 15, 220, "%.0f" })
	registerFeature("Movement", "MOV_03", "Fly Vertical Speed", "slider", "FlyVerticalSpeed", { 15, 180, "%.0f" })
	registerFeature("Movement", "MOV_04", "Fly Camera-Relative", "toggle", "FlyCameraRelative")
	registerFeature("Movement", "MOV_05", "Walk Speed", "toggle", "WalkSpeedEnabled")
	registerFeature("Movement", "MOV_06", "Walk Speed Value", "slider", "WalkSpeed", { 16, 150, "%.0f" })
	registerFeature("Movement", "MOV_07", "Jump Power", "toggle", "JumpPowerEnabled")
	registerFeature("Movement", "MOV_08", "Jump Power Value", "slider", "JumpPower", { 35, 160, "%.0f" })
	registerFeature("Movement", "MOV_09", "Noclip", "toggle", "NoclipEnabled")
	registerFeature("Movement", "MOV_10", "Noclip Restore on Off", "toggle", "NoclipAutoRestore")
	registerFeature("Movement", "MOV_11", "Infinite Jump", "toggle", "InfiniteJump")
	registerFeature("Movement", "MOV_12", "SpinBot", "toggle", "SpinBot")
	registerFeature("Movement", "MOV_13", "SpinBot Speed", "slider", "SpinSpeed", { 2, 40, "%.0f" })
	registerFeature("Movement", "MOV_14", "Anti-Ragdoll", "toggle", "AntiRagdoll")
	registerFeature("Movement", "MOV_15", "Auto Respawn", "toggle", "AutoRespawn")
	registerFeature("Movement", "MOV_16", "Sprint Boost (LShift)", "toggle", "SprintBoost")
	registerFeature("Movement", "MOV_17", "Sprint Speed", "slider", "SprintSpeed", { 20, 140, "%.0f" })
	registerFeature("Movement", "MOV_18", "Crouch Slowdown", "toggle", "CrouchSlow")
	registerFeature("Movement", "MOV_19", "Crouch Speed", "slider", "CrouchSpeed", { 4, 20, "%.0f" })

	-- World & UI
	registerFeature("World & UI", "WRL_01", "Custom Camera FOV", "toggle", "CamFovEnabled")
	registerFeature("World & UI", "WRL_02", "Camera FOV Value", "slider", "CamFovValue", { 50, 120, "%.0f" })
	registerFeature("World & UI", "WRL_03", "Fullbright", "toggle", "Fullbright")
	registerFeature("World & UI", "WRL_04", "Remove Fog", "toggle", "NoFog")
	registerFeature("World & UI", "WRL_05", "Crosshair Overlay", "toggle", "CrosshairEnabled")
	registerFeature("World & UI", "WRL_06", "Crosshair Size", "slider", "CrosshairSize", { 4, 24, "%.0f" })
	registerFeature("World & UI", "WRL_07", "Crosshair Gap", "slider", "CrosshairGap", { 0, 16, "%.0f" })
	registerFeature("World & UI", "WRL_08", "Anti-AFK", "toggle", "AntiAfk")
	registerFeature("World & UI", "WRL_09", "Watermark", "toggle", "WatermarkVisible")
	registerFeature("World & UI", "WRL_10", "Menu Transparency", "slider", "WindowAlpha", { 0.05, 0.65, "%.2f" })
	registerFeature("World & UI", "WRL_11", "Save Config Slot 1", "action", "SaveProfile")
	registerFeature("World & UI", "WRL_12", "Load Config Slot 1", "action", "LoadProfile")
	registerFeature("World & UI", "WRL_13", "Reset All Settings", "action", "ResetConfig")
	registerFeature("World & UI", "WRL_14", "Unload Menu", "action", "PanicUnload")
end

local EspEntries = {}
local SavedCollide = {}
local LockedTargetPart = nil
local LastShotTime = 0
local LastNoclipTick = 0
local LastAutoRespawnTick = 0

local DefaultConfigSnapshot = {}
for k, v in pairs(Config) do
	if type(v) ~= "table" then
		DefaultConfigSnapshot[k] = v
	end
end

local function refreshCamera()
	if not Camera or not Camera.Parent then
		Camera = Workspace.CurrentCamera
	end
	return Camera
end

local function getPlayerGui()
	return LocalPlayer:WaitForChild("PlayerGui")
end

local function getAimOrigin2D()
	local cam = refreshCamera()
	if not cam then
		return Vector2.new(0, 0)
	end
	if Config.AimLockCursorCenter and UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
		local vp = cam.ViewportSize
		return Vector2.new(vp.X * 0.5, vp.Y * 0.5)
	end
	return UserInputService:GetMouseLocation()
end

local function isHoldingKatana()
	if not Config.RivalsKatanaNoShoot then
		return false
	end
	local char = LocalPlayer.Character
	if not char then
		return false
	end
	for _, child in ipairs(char:GetChildren()) do
		if (child:IsA("Tool") or child:IsA("Model")) and string.find(string.lower(child.Name), "katana", 1, true) then
			return true
		end
	end
	local equippedAttr = char:GetAttribute("EquippedWeapon") or char:GetAttribute("Weapon") or char:GetAttribute("Item")
	if type(equippedAttr) == "string" and string.find(string.lower(equippedAttr), "katana", 1, true) then
		return true
	end
	return false
end

local function isSameTeam(player)
	if LocalPlayer.Team and player.Team then
		return LocalPlayer.Team == player.Team
	end
	if LocalPlayer.TeamColor and player.TeamColor and LocalPlayer.TeamColor ~= BrickColor.new("White") then
		return LocalPlayer.TeamColor == player.TeamColor
	end
	return false
end

local function getTargetBone(char)
	if not char then
		return nil
	end
	if Config.AimTargetPart == "Head" then
		return char:FindFirstChild("Head") or char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
	elseif Config.AimTargetPart == "UpperTorso" then
		return char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart
	end
	return char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("Head") or char.PrimaryPart
end

local function hasLineOfSight(cam, part, targetChar)
	if not cam or not part then
		return true
	end
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local filter = {}
	if LocalPlayer.Character then
		table.insert(filter, LocalPlayer.Character)
	end
	if targetChar then
		table.insert(filter, targetChar)
	end
	params.FilterDescendantsInstances = filter
	local origin = cam.CFrame.Position
	local delta = part.Position - origin
	if delta.Magnitude <= 0.05 then
		return true
	end
	local hit = Workspace:Raycast(origin, delta, params)
	return hit == nil
end

local function isPlayerValidForAim(player, checkTeam, checkWall)
	if not player or player == LocalPlayer then
		return false, nil, nil
	end
	if checkTeam and isSameTeam(player) then
		return false, nil, nil
	end
	local char = player.Character
	if not char or not char.Parent then
		return false, nil, nil
	end
	if Config.AimIgnoreForceField and char:FindFirstChildOfClass("ForceField") then
		return false, nil, nil
	end
	local hum = char:FindFirstChildOfClass("Humanoid")
	if Config.AimAliveCheck and (not hum or hum.Health <= 0) then
		return false, nil, nil
	end
	if hum and (hum.Health < Config.AimMinHealth or hum.Health > Config.AimMaxHealth) then
		return false, nil, nil
	end
	local bone = getTargetBone(char)
	if not bone or not bone:IsA("BasePart") then
		return false, nil, nil
	end
	if Config.AimIgnoreInvisible and bone.Transparency >= 0.85 then
		return false, nil, nil
	end
	local cam = refreshCamera()
	if cam then
		local dist = (bone.Position - cam.CFrame.Position).Magnitude
		if dist > Config.AimMaxDistance then
			return false, nil, nil
		end
		if checkWall and not hasLineOfSight(cam, bone, char) then
			return false, nil, nil
		end
	end
	return true, bone, hum
end

local function pickAimTarget()
	local cam = refreshCamera()
	if not cam then
		return nil
	end

	if Config.AimStickyTarget and LockedTargetPart and LockedTargetPart.Parent then
		local owner = Players:GetPlayerFromCharacter(LockedTargetPart.Parent)
		if owner then
			local ok, bone = isPlayerValidForAim(owner, Config.AimTeamCheck, Config.AimWallCheck)
			if ok and bone then
				local sp, onScreen = cam:WorldToViewportPoint(bone.Position)
				if onScreen and sp.Z > 0 then
					local d = (Vector2.new(sp.X, sp.Y) - getAimOrigin2D()).Magnitude
					if d <= Config.AimFovRadius * 1.25 then
						return bone
					end
				end
			end
		end
		LockedTargetPart = nil
	end

	local origin2D = getAimOrigin2D()
	local bestPart = nil
	local bestScore = math.huge

	for _, plr in ipairs(Players:GetPlayers()) do
		local ok, bone, hum = isPlayerValidForAim(plr, Config.AimTeamCheck, Config.AimWallCheck)
		if not ok or not bone then
			continue
		end
		local sp, onScreen = cam:WorldToViewportPoint(bone.Position)
		if not onScreen or sp.Z <= 0 then
			continue
		end
		local screenDist = (Vector2.new(sp.X, sp.Y) - origin2D).Magnitude
		if screenDist > Config.AimFovRadius then
			continue
		end

		local score = screenDist
		if Config.AimPriority == "Distance" then
			score = (bone.Position - cam.CFrame.Position).Magnitude
		elseif Config.AimPriority == "LowestHP" and hum then
			score = hum.Health
		end

		if score < bestScore then
			bestScore = score
			bestPart = bone
		end
	end

	if Config.AimStickyTarget then
		LockedTargetPart = bestPart
	end
	return bestPart
end

-- Exact raycast under the crosshair for TriggerBot precision
local function getCrosshairEnemyHit()
	local cam = refreshCamera()
	if not cam then
		return nil
	end
	local origin2D = getAimOrigin2D()
	local unitRay = cam:ViewportPointToRay(origin2D.X, origin2D.Y)

	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local ignore = {}
	if LocalPlayer.Character then
		table.insert(ignore, LocalPlayer.Character)
	end
	params.FilterDescendantsInstances = ignore

	local result = Workspace:Raycast(unitRay.Origin, unitRay.Direction * Config.AimMaxDistance, params)
	if not result or not result.Instance then
		return nil
	end

	local hitPart = result.Instance
	local model = hitPart:FindFirstAncestorOfClass("Model")
	while model do
		local plr = Players:GetPlayerFromCharacter(model)
		if plr then
			if Config.AimTriggerHeadOnly and hitPart.Name ~= "Head" then
				return nil
			end
			local ok = isPlayerValidForAim(plr, Config.AimTriggerTeamCheck, false)
			if ok then
				return hitPart
			end
			return nil
		end
		model = model.Parent and model.Parent:FindFirstAncestorOfClass("Model")
	end

	return nil
end

local function predictPos(part)
	local vel = part.AssemblyLinearVelocity or Vector3.zero
	return part.Position + (vel * Config.AimPrediction)
end

local function pulseFire()
	if isHoldingKatana() then
		return
	end
	local now = os.clock()
	local minGap = Config.AimAutoFire and Config.AimAutoFireRate or Config.AimTriggerDelay
	if (now - LastShotTime) < math.max(minGap, 0.03) then
		return
	end
	LastShotTime = now

	local char = LocalPlayer.Character
	local tool = char and char:FindFirstChildOfClass("Tool")
	if tool then
		pcall(function()
			tool:Activate()
		end)
	end
	if mouse1click then
		pcall(mouse1click)
	end
end

local function clearEspEntry(plr)
	local e = EspEntries[plr]
	if not e then
		return
	end
	for _, c in ipairs(e.Conns) do
		c:Disconnect()
	end
	if e.Gui then e.Gui:Destroy() end
	if e.Tracer then e.Tracer:Destroy() end
	if e.Highlight then e.Highlight:Destroy() end
	EspEntries[plr] = nil
end

local function createCornerBars(parent)
	local bars = {}
	local specs = {
		{ pos = UDim2.fromScale(0, 0), size = UDim2.new(0.28, 0, 0, 2) },
		{ pos = UDim2.fromScale(0, 0), size = UDim2.new(0, 2, 0.22, 0) },
		{ pos = UDim2.fromScale(0.72, 0), size = UDim2.new(0.28, 0, 0, 2) },
		{ pos = UDim2.new(1, -2, 0, 0), size = UDim2.new(0, 2, 0.22, 0) },
		{ pos = UDim2.new(0, 0, 1, -2), size = UDim2.new(0.28, 0, 0, 2) },
		{ pos = UDim2.fromScale(0, 0.78), size = UDim2.new(0, 2, 0.22, 0) },
		{ pos = UDim2.new(0.72, 0, 1, -2), size = UDim2.new(0.28, 0, 0, 2) },
		{ pos = UDim2.new(1, -2, 0.78, 0), size = UDim2.new(0, 2, 0.22, 0) },
	}
	for i, sp in ipairs(specs) do
		local f = Instance.new("Frame")
		f.Name = "Corner_" .. i
		f.Position = sp.pos
		f.Size = sp.size
		f.BorderSizePixel = 0
		f.BackgroundColor3 = Config.EspEnemyColor
		f.Visible = false
		f.Parent = parent
		table.insert(bars, f)
	end
	return bars
end

local function createEspEntry(plr, overlay)
	clearEspEntry(plr)
	local e = {
		Gui = nil,
		Box = nil,
		BoxStroke = nil,
		Corners = {},
		HpBg = nil,
		HpFill = nil,
		HpText = nil,
		MetaText = nil,
		Tracer = nil,
		Highlight = nil,
		Conns = {},
	}

	if overlay then
		local tr = Instance.new("Frame")
		tr.Name = "CryzenPremTracer_" .. plr.Name
		tr.AnchorPoint = Vector2.new(0.5, 0.5)
		tr.BorderSizePixel = 0
		tr.Visible = false
		tr.Parent = overlay
		e.Tracer = tr
	end

	local function bindChar(char)
		local root = char:FindFirstChild("HumanoidRootPart") or char:WaitForChild("HumanoidRootPart", 5)
		if not root then
			return
		end
		if e.Gui then e.Gui:Destroy() end
		if e.Highlight then e.Highlight:Destroy() end

		-- Stud-based BillboardGui sizing scales naturally with distance (never inverts)
		local bb = Instance.new("BillboardGui")
		bb.Name = "CryzenPremEsp"
		bb.Adornee = root
		bb.AlwaysOnTop = true
		bb.Size = UDim2.fromScale(Config.EspBoxStudsW + 1.2, Config.EspBoxStudsH + 1.4)
		bb.StudsOffset = Vector3.new(0, Config.EspStudsOffsetY, 0)
		bb.Parent = getPlayerGui()

		local box = Instance.new("Frame")
		box.Name = "Box"
		box.Size = UDim2.fromScale(0.76, 0.82)
		box.Position = UDim2.fromScale(0.14, 0.09)
		box.BackgroundColor3 = Config.EspEnemyColor
		box.BackgroundTransparency = 1
		box.BorderSizePixel = 0
		box.Parent = bb

		local stroke = Instance.new("UIStroke", box)
		stroke.Thickness = Config.EspBoxThickness
		stroke.Color = Config.EspEnemyColor

		local corners = createCornerBars(box)

		local hpBg = Instance.new("Frame")
		hpBg.Name = "HpBg"
		hpBg.Size = UDim2.fromScale(0.04, 0.82)
		hpBg.Position = UDim2.fromScale(0.06, 0.09)
		hpBg.BackgroundColor3 = Color3.fromRGB(18, 22, 28)
		hpBg.BorderSizePixel = 0
		hpBg.Parent = bb

		local hpFill = Instance.new("Frame")
		hpFill.Name = "HpFill"
		hpFill.Size = UDim2.fromScale(1, 1)
		hpFill.BackgroundColor3 = Config.EspHealthColor
		hpFill.BorderSizePixel = 0
		hpFill.Parent = hpBg

		local hpTxt = Instance.new("TextLabel")
		hpTxt.Name = "HpTxt"
		hpTxt.Size = UDim2.fromScale(1.0, 0.08)
		hpTxt.Position = UDim2.fromScale(0, 0)
		hpTxt.BackgroundTransparency = 1
		hpTxt.Font = Enum.Font.Code
		hpTxt.TextSize = Config.EspTextSize
		hpTxt.TextColor3 = Config.EspTextColor
		hpTxt.TextStrokeTransparency = Config.EspOutline and 0.25 or 1
		hpTxt.Parent = bb

		local metaTxt = Instance.new("TextLabel")
		metaTxt.Name = "MetaTxt"
		metaTxt.Size = UDim2.fromScale(1.0, 0.08)
		metaTxt.Position = UDim2.fromScale(0, 0.92)
		metaTxt.BackgroundTransparency = 1
		metaTxt.Font = Enum.Font.GothamMedium
		metaTxt.TextSize = Config.EspTextSize
		metaTxt.TextColor3 = Config.EspTextColor
		metaTxt.TextStrokeTransparency = Config.EspOutline and 0.25 or 1
		metaTxt.Parent = bb

		local hl = Instance.new("Highlight")
		hl.Name = "CryzenPremHighlight"
		hl.Enabled = false
		hl.FillColor = Config.EspEnemyColor
		hl.OutlineColor = Config.EspEnemyColor
		hl.FillTransparency = Config.EspHighlightAlpha
		hl.OutlineTransparency = 0.2
		hl.Parent = char

		e.Gui = bb
		e.Box = box
		e.BoxStroke = stroke
		e.Corners = corners
		e.HpBg = hpBg
		e.HpFill = hpFill
		e.HpText = hpTxt
		e.MetaText = metaTxt
		e.Highlight = hl
	end

	if plr.Character then
		bindChar(plr.Character)
	end
	table.insert(e.Conns, plr.CharacterAdded:Connect(bindChar))
	table.insert(e.Conns, plr.CharacterRemoving:Connect(function()
		if e.Gui then e.Gui:Destroy(); e.Gui = nil end
		if e.Highlight then e.Highlight:Destroy(); e.Highlight = nil end
	end))
	EspEntries[plr] = e
end

local function restoreCollisions()
	for part, old in pairs(SavedCollide) do
		if part and part.Parent then
			part.CanCollide = old
		end
	end
	table.clear(SavedCollide)
end

local function saveConfigSlot(slot)
	local snap = {}
	for k, v in pairs(Config) do
		if k ~= "SavedProfiles" and typeof(v) ~= "table" then
			snap[k] = v
		end
	end
	Config.SavedProfiles[slot] = snap

	if writefile then
		local serial = {}
		for k, v in pairs(snap) do
			local t = typeof(v)
			if t == "number" or t == "boolean" or t == "string" then
				serial[k] = { type = t, val = v }
			elseif t == "Color3" then
				serial[k] = { type = "Color3", r = v.R, g = v.G, b = v.B }
			end
		end
		pcall(function()
			writefile(CONFIG_FILE, HttpService:JSONEncode(serial))
		end)
	end
end

local function loadConfigSlot(slot)
	local prof = Config.SavedProfiles[slot]
	if type(prof) == "table" then
		for k, v in pairs(prof) do
			if k ~= "SavedProfiles" and Config[k] ~= nil then
				Config[k] = v
			end
		end
		return
	end

	if readfile and isfile and isfile(CONFIG_FILE) then
		local ok, raw = pcall(readfile, CONFIG_FILE)
		if ok and type(raw) == "string" then
			local okDec, decoded = pcall(function()
				return HttpService:JSONDecode(raw)
			end)
			if okDec and type(decoded) == "table" then
				for k, item in pairs(decoded) do
					if Config[k] ~= nil and type(item) == "table" then
						if item.type == "Color3" then
							Config[k] = Color3.new(item.r, item.g, item.b)
						else
							Config[k] = item.val
						end
					end
				end
			end
		end
	end
end

local function runAction(actionName, screenGui)
	if actionName == "SaveProfile" then
		saveConfigSlot(Config.ProfileSlot)
	elseif actionName == "LoadProfile" then
		loadConfigSlot(Config.ProfileSlot)
	elseif actionName == "ResetConfig" then
		for k, v in pairs(DefaultConfigSnapshot) do
			Config[k] = v
		end
		restoreCollisions()
	elseif actionName == "PanicUnload" then
		pcall(function() RunService:UnbindFromRenderStep(AIM_BIND) end)
		pcall(function() RunService:UnbindFromRenderStep(FRAME_BIND) end)
		restoreCollisions()
		for plr in pairs(EspEntries) do
			clearEspEntry(plr)
		end
		if screenGui then
			screenGui:Destroy()
		end
	end
end

local function buildMegaMenu()
	local pg = getPlayerGui()
	local old = pg:FindFirstChild("CryzenLoL_PremGui")
	if old then old:Destroy() end

	local sg = Instance.new("ScreenGui")
	sg.Name = "CryzenLoL_PremGui"
	sg.ResetOnSpawn = false
	sg.IgnoreGuiInset = true
	sg.Parent = pg

	local fovRing = Instance.new("Frame")
	fovRing.Name = "FovRing"
	fovRing.AnchorPoint = Vector2.new(0.5, 0.5)
	fovRing.BackgroundTransparency = 1
	fovRing.Visible = false
	fovRing.Parent = sg
	Instance.new("UICorner", fovRing).CornerRadius = UDim.new(1, 0)
	local fovStroke = Instance.new("UIStroke", fovRing)
	fovStroke.Color = Config.AimFovColor
	fovStroke.Thickness = Config.AimFovThickness
	fovStroke.Transparency = 0.2

	local crosshairH = Instance.new("Frame")
	crosshairH.Name = "CrosshairH"
	crosshairH.AnchorPoint = Vector2.new(0.5, 0.5)
	crosshairH.BackgroundColor3 = Config.CrosshairColor
	crosshairH.BorderSizePixel = 0
	crosshairH.Visible = false
	crosshairH.Parent = sg

	local crosshairV = Instance.new("Frame")
	crosshairV.Name = "CrosshairV"
	crosshairV.AnchorPoint = Vector2.new(0.5, 0.5)
	crosshairV.BackgroundColor3 = Config.CrosshairColor
	crosshairV.BorderSizePixel = 0
	crosshairV.Visible = false
	crosshairV.Parent = sg

	local watermark = Instance.new("TextLabel")
	watermark.Name = "Watermark"
	watermark.Size = UDim2.fromOffset(260, 22)
	watermark.Position = UDim2.fromOffset(14, 14)
	watermark.BackgroundColor3 = Color3.fromRGB(16, 24, 38)
	watermark.BackgroundTransparency = 0.35
	watermark.Text = string.format(" %s  |  %d Features", BRAND, #FeatureRegistry)
	watermark.TextXAlignment = Enum.TextXAlignment.Left
	watermark.Font = Enum.Font.GothamBold
	watermark.TextSize = 11
	watermark.TextColor3 = Color3.fromRGB(238, 248, 255)
	watermark.Parent = sg
	Instance.new("UICorner", watermark).CornerRadius = UDim.new(0, 6)

	local win = Instance.new("Frame")
	win.Name = "MainWindow"
	win.Size = UDim2.fromOffset(500, 390)
	win.Position = UDim2.fromOffset(150, 105)
	win.BackgroundColor3 = Color3.fromRGB(18, 28, 42)
	win.BackgroundTransparency = Config.WindowAlpha
	win.BorderSizePixel = 0
	win.Active = true
	win.Draggable = true
	win.Parent = sg
	Instance.new("UICorner", win).CornerRadius = UDim.new(0, 10)
	local winStroke = Instance.new("UIStroke", win)
	winStroke.Color = Color3.fromRGB(135, 208, 255)
	winStroke.Thickness = 1.1
	winStroke.Transparency = 0.45

	local header = Instance.new("TextLabel")
	header.Size = UDim2.new(1, -24, 0, 26)
	header.Position = UDim2.fromOffset(12, 8)
	header.BackgroundTransparency = 1
	header.Text = BRAND .. "  //  MEGA MENU  [RightShift]"
	header.TextXAlignment = Enum.TextXAlignment.Left
	header.Font = Enum.Font.GothamBold
	header.TextSize = 14
	header.TextColor3 = Color3.fromRGB(238, 248, 255)
	header.Parent = win

	local catBar = Instance.new("Frame")
	catBar.Size = UDim2.new(1, -24, 0, 28)
	catBar.Position = UDim2.fromOffset(12, 38)
	catBar.BackgroundTransparency = 1
	catBar.Parent = win

	local catLayout = Instance.new("UIListLayout", catBar)
	catLayout.FillDirection = Enum.FillDirection.Horizontal
	catLayout.Padding = UDim.new(0, 6)
	catLayout.SortOrder = Enum.SortOrder.LayoutOrder

	local listScroll = Instance.new("ScrollingFrame")
	listScroll.Size = UDim2.new(1, -24, 1, -78)
	listScroll.Position = UDim2.fromOffset(12, 72)
	listScroll.BackgroundTransparency = 1
	listScroll.ScrollBarThickness = 3
	listScroll.ScrollBarImageColor3 = Config.ThemeAccent
	listScroll.CanvasSize = UDim2.fromOffset(0, 0)
	listScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
	listScroll.Parent = win

	local pages = {}
	local catButtons = {}
	local categories = { "Aimbot", "ESP", "Movement", "World & UI" }
	local refreshFunctions = {}

	local function buildControlsForCategory(catName, page)
		local order = 0
		for _, item in ipairs(FeatureRegistry) do
			if item.category ~= catName then
				continue
			end
			order += 1

			if item.kind == "toggle" then
				local btn = Instance.new("TextButton")
				btn.LayoutOrder = order
				btn.Size = UDim2.new(1, -4, 0, 28)
				btn.Font = Enum.Font.GothamMedium
				btn.TextSize = 12
				btn.TextColor3 = Color3.fromRGB(238, 248, 255)
				btn.BorderSizePixel = 0
				btn.Parent = page
				Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

				local function syncToggle()
					local val = Config[item.key]
					btn.Text = string.format("[%s] %s : %s", item.id, item.label, val and "ON" or "OFF")
					btn.BackgroundColor3 = val and Config.ThemeAccent or Color3.fromRGB(30, 46, 68)
					btn.BackgroundTransparency = val and 0.35 or Config.PanelAlpha
				end
				syncToggle()
				table.insert(refreshFunctions, syncToggle)

				btn.MouseButton1Click:Connect(function()
					Config[item.key] = not Config[item.key]
					if item.key == "NoclipEnabled" and not Config.NoclipEnabled and Config.NoclipAutoRestore then
						restoreCollisions()
					end
					syncToggle()
				end)

			elseif item.kind == "cycle" then
				local opts = item.extra
				local btn = Instance.new("TextButton")
				btn.LayoutOrder = order
				btn.Size = UDim2.new(1, -4, 0, 28)
				btn.BackgroundColor3 = Color3.fromRGB(30, 46, 68)
				btn.BackgroundTransparency = Config.PanelAlpha
				btn.Font = Enum.Font.GothamMedium
				btn.TextSize = 12
				btn.TextColor3 = Color3.fromRGB(238, 248, 255)
				btn.BorderSizePixel = 0
				btn.Parent = page
				Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

				local function syncCycle()
					local cur = Config[item.key]
					local disp = (typeof(cur) == "Color3") and string.format("RGB(%d,%d,%d)", math.floor(cur.R * 255), math.floor(cur.G * 255), math.floor(cur.B * 255)) or tostring(cur)
					btn.Text = string.format("[%s] %s : %s", item.id, item.label, disp)
				end
				syncCycle()
				table.insert(refreshFunctions, syncCycle)

				btn.MouseButton1Click:Connect(function()
					local cur = Config[item.key]
					local nextIdx = 1
					for i, opt in ipairs(opts) do
						if opt == cur then
							nextIdx = (i % #opts) + 1
							break
						end
					end
					Config[item.key] = opts[nextIdx]
					syncCycle()
				end)

			elseif item.kind == "slider" then
				local minV, maxV, fmt = item.extra[1], item.extra[2], item.extra[3]
				local wrap = Instance.new("Frame")
				wrap.LayoutOrder = order
				wrap.Size = UDim2.new(1, -4, 0, 38)
				wrap.BackgroundColor3 = Color3.fromRGB(30, 46, 68)
				wrap.BackgroundTransparency = Config.PanelAlpha
				wrap.BorderSizePixel = 0
				wrap.Parent = page
				Instance.new("UICorner", wrap).CornerRadius = UDim.new(0, 6)

				local lbl = Instance.new("TextLabel")
				lbl.Size = UDim2.new(1, -16, 0, 16)
				lbl.Position = UDim2.fromOffset(8, 4)
				lbl.BackgroundTransparency = 1
				lbl.TextXAlignment = Enum.TextXAlignment.Left
				lbl.Font = Enum.Font.GothamMedium
				lbl.TextSize = 11
				lbl.TextColor3 = Color3.fromRGB(238, 248, 255)
				lbl.Parent = wrap

				local bar = Instance.new("TextButton")
				bar.Size = UDim2.new(1, -16, 0, 6)
				bar.Position = UDim2.fromOffset(8, 25)
				bar.BackgroundColor3 = Color3.fromRGB(55, 72, 95)
				bar.BorderSizePixel = 0
				bar.Text = ""
				bar.Parent = wrap
				Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

				local fill = Instance.new("Frame")
				fill.Size = UDim2.fromScale(0.5, 1)
				fill.BackgroundColor3 = Config.ThemeAccent
				fill.BorderSizePixel = 0
				fill.Parent = bar
				Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

				local function syncSlider()
					local val = Config[item.key]
					local pct = math.clamp((val - minV) / math.max(maxV - minV, 0.0001), 0, 1)
					fill.Size = UDim2.fromScale(pct, 1)
					lbl.Text = string.format("[%s] %s : " .. fmt, item.id, item.label, val)
				end
				syncSlider()
				table.insert(refreshFunctions, syncSlider)

				local dragging = false
				bar.MouseButton1Down:Connect(function() dragging = true end)
				UserInputService.InputEnded:Connect(function(inp)
					if inp.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
				end)
				UserInputService.InputChanged:Connect(function(inp)
					if dragging and inp.UserInputType == Enum.UserInputType.MouseMovement then
						local pct = math.clamp((inp.Position.X - bar.AbsolutePosition.X) / math.max(bar.AbsoluteSize.X, 1), 0, 1)
						Config[item.key] = minV + (maxV - minV) * pct
						syncSlider()
					end
				end)

			elseif item.kind == "action" then
				local btn = Instance.new("TextButton")
				btn.LayoutOrder = order
				btn.Size = UDim2.new(1, -4, 0, 28)
				btn.BackgroundColor3 = Color3.fromRGB(36, 58, 86)
				btn.BackgroundTransparency = Config.PanelAlpha
				btn.Text = string.format("[%s] %s", item.id, item.label)
				btn.Font = Enum.Font.GothamBold
				btn.TextSize = 12
				btn.TextColor3 = Color3.fromRGB(238, 248, 255)
				btn.BorderSizePixel = 0
				btn.Parent = page
				Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)

				btn.MouseButton1Click:Connect(function()
					runAction(item.key, sg)
					for _, fn in ipairs(refreshFunctions) do
						fn()
					end
					if item.key == "SaveProfile" then
						btn.Text = string.format("[%s] %s (Saved!)", item.id, item.label)
						task.delay(1.2, function()
							if btn and btn.Parent then
								btn.Text = string.format("[%s] %s", item.id, item.label)
							end
						end)
					elseif item.key == "LoadProfile" then
						btn.Text = string.format("[%s] %s (Loaded!)", item.id, item.label)
						task.delay(1.2, function()
							if btn and btn.Parent then
								btn.Text = string.format("[%s] %s", item.id, item.label)
							end
						end)
					end
				end)
			end
		end
	end

	for idx, cat in ipairs(categories) do
		local page = Instance.new("Frame")
		page.Name = cat .. "Page"
		page.Size = UDim2.new(1, 0, 0, 0)
		page.AutomaticSize = Enum.AutomaticSize.Y
		page.BackgroundTransparency = 1
		page.Visible = (cat == Config.ActiveCategory)
		page.Parent = listScroll

		local layout = Instance.new("UIListLayout", page)
		layout.Padding = UDim.new(0, 6)
		layout.SortOrder = Enum.SortOrder.LayoutOrder

		buildControlsForCategory(cat, page)
		pages[cat] = page

		local tabBtn = Instance.new("TextButton")
		tabBtn.LayoutOrder = idx
		tabBtn.Size = UDim2.new(1 / #categories, -5, 1, 0)
		tabBtn.BackgroundColor3 = (cat == Config.ActiveCategory) and Config.ThemeAccent or Color3.fromRGB(30, 46, 68)
		tabBtn.BackgroundTransparency = (cat == Config.ActiveCategory) and 0.35 or Config.PanelAlpha
		tabBtn.Text = cat
		tabBtn.Font = Enum.Font.GothamBold
		tabBtn.TextSize = 12
		tabBtn.TextColor3 = Color3.fromRGB(238, 248, 255)
		tabBtn.BorderSizePixel = 0
		tabBtn.Parent = catBar
		Instance.new("UICorner", tabBtn).CornerRadius = UDim.new(0, 6)
		catButtons[cat] = tabBtn

		tabBtn.MouseButton1Click:Connect(function()
			Config.ActiveCategory = cat
			for k, p in pairs(pages) do
				local on = (k == cat)
				p.Visible = on
				catButtons[k].BackgroundColor3 = on and Config.ThemeAccent or Color3.fromRGB(30, 46, 68)
				catButtons[k].BackgroundTransparency = on and 0.35 or Config.PanelAlpha
			end
		end)
	end

	UserInputService.InputBegan:Connect(function(inp, processed)
		if processed then return end
		if inp.KeyCode == Enum.KeyCode.RightShift then
			Config.MenuOpen = not Config.MenuOpen
			win.Visible = Config.MenuOpen
		elseif Config.AimToggleMode and inp.UserInputType == Config.AimHoldKey then
			Config.AimToggled = not Config.AimToggled
		elseif Config.InfiniteJump and inp.KeyCode == Enum.KeyCode.Space then
			local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
			if hum then
				hum:ChangeState(Enum.HumanoidStateType.Jumping)
			end
		end
	end)

	return sg, fovRing, fovStroke, crosshairH, crosshairV, watermark, win
end

local screenGui, fovRing, fovStroke, chH, chV, watermark, mainWin = buildMegaMenu()

for _, plr in ipairs(Players:GetPlayers()) do
	if plr ~= LocalPlayer then createEspEntry(plr, screenGui) end
end
Players.PlayerAdded:Connect(function(plr)
	if plr ~= LocalPlayer then createEspEntry(plr, screenGui) end
end)
Players.PlayerRemoving:Connect(clearEspEntry)

LocalPlayer.Idled:Connect(function()
	if Config.AntiAfk and VirtualUser then
		pcall(function()
			VirtualUser:CaptureController()
			VirtualUser:ClickButton2(Vector2.new())
		end)
	end
end)

pcall(function() RunService:UnbindFromRenderStep(AIM_BIND) end)
pcall(function() RunService:UnbindFromRenderStep(FRAME_BIND) end)

RunService:BindToRenderStep(AIM_BIND, Enum.RenderPriority.Camera.Value + 1, function(dt)
	local cam = refreshCamera()
	if not cam then return end

	local origin2D = getAimOrigin2D()
	fovRing.Visible = (Config.AimEnabled or Config.SilentAimSnap) and Config.AimShowFov
	fovRing.Size = UDim2.fromOffset(Config.AimFovRadius * 2, Config.AimFovRadius * 2)
	fovRing.Position = UDim2.fromOffset(origin2D.X, origin2D.Y)
	fovStroke.Color = Config.AimFovColor
	fovStroke.Thickness = Config.AimFovThickness

	if Config.CamFovEnabled then
		cam.FieldOfView = Config.CamFovValue
	end

	local holdingKey = UserInputService:IsMouseButtonPressed(Config.AimHoldKey)
	local firingKey = UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)
	local aimActive = Config.AimEnabled and (Config.AimToggleMode and Config.AimToggled or holdingKey)
	local snapActive = Config.SilentAimSnap and firingKey and not isHoldingKatana()

	if aimActive or snapActive then
		local target = pickAimTarget()
		if target then
			local sp = cam:WorldToViewportPoint(target.Position)
			local delta2D = (Vector2.new(sp.X, sp.Y) - origin2D).Magnitude
			if delta2D > Config.AimDeadzone or snapActive then
				local goal = CFrame.lookAt(cam.CFrame.Position, predictPos(target))
				local rawAlpha = snapActive and 1 or math.clamp(Config.AimSmoothing * math.clamp(dt * 60, 0.25, 2.0), 0.02, 1)
				local alpha = snapActive and 1 or math.clamp(rawAlpha ^ Config.AimCurveExponent, 0.02, 1)
				cam.CFrame = cam.CFrame:Lerp(goal, alpha)
			end
			if Config.AimAutoFire and not isHoldingKatana() then
				pulseFire()
			end
		elseif Config.AimResetOnDeath then
			LockedTargetPart = nil
		end
	end

	-- Exact crosshair raycast TriggerBot (respects Rivals Katana check)
	if Config.AimTriggerBot and not isHoldingKatana() then
		local exactHit = getCrosshairEnemyHit()
		if exactHit then
			pulseFire()
		end
	end
end)

RunService:BindToRenderStep(FRAME_BIND, Enum.RenderPriority.Last.Value, function(dt)
	local cam = refreshCamera()
	mainWin.BackgroundTransparency = Config.WindowAlpha
	watermark.Visible = Config.WatermarkVisible

	if cam then
		local center = getAimOrigin2D()
		chH.Visible = Config.CrosshairEnabled
		chV.Visible = Config.CrosshairEnabled
		if Config.CrosshairEnabled then
			local len = Config.CrosshairSize
			local gap = Config.CrosshairGap
			chH.Size = UDim2.fromOffset(len * 2 + gap * 2, 2)
			chH.Position = UDim2.fromOffset(center.X, center.Y)
			chV.Size = UDim2.fromOffset(2, len * 2 + gap * 2)
			chV.Position = UDim2.fromOffset(center.X, center.Y)
		end
	end

	if Config.Fullbright then
		Lighting.Brightness = 2
		Lighting.GlobalShadows = false
	end
	if Config.NoFog then
		Lighting.FogEnd = 1e6
	end

	local char = LocalPlayer.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local root = char and (char:FindFirstChild("HumanoidRootPart") or char.PrimaryPart)

	if hum then
		if Config.AutoRespawn and hum.Health <= 0 then
			local now = os.clock()
			if (now - LastAutoRespawnTick) > 1.5 then
				LastAutoRespawnTick = now
				pcall(function() LocalPlayer:LoadCharacter() end)
			end
		end

		local speed = 16
		if Config.WalkSpeedEnabled then
			speed = Config.WalkSpeed
		end
		if Config.SprintBoost and UserInputService:IsKeyDown(Config.SprintKey) then
			speed = math.max(speed, Config.SprintSpeed)
		end
		if Config.CrouchSlow and UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
			speed = math.min(speed, Config.CrouchSpeed)
		end
		if Config.WalkSpeedEnabled or Config.SprintBoost or Config.CrouchSlow then
			hum.WalkSpeed = speed
		end

		if Config.JumpPowerEnabled then
			hum.UseJumpPower = true
			hum.JumpPower = Config.JumpPower
		end
		if Config.AntiRagdoll then
			hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false)
			hum:SetStateEnabled(Enum.HumanoidStateType.FallingDown, false)
		end
	end

	if Config.NoclipEnabled and char then
		local now = os.clock()
		if (now - LastNoclipTick) >= 0.15 then
			LastNoclipTick = now
			for _, d in ipairs(char:GetDescendants()) do
				if d:IsA("BasePart") then
					if SavedCollide[d] == nil then SavedCollide[d] = d.CanCollide end
					d.CanCollide = false
				end
			end
		end
	elseif next(SavedCollide) ~= nil and Config.NoclipAutoRestore then
		restoreCollisions()
	end

	if hum and root and root:IsA("BasePart") then
		if Config.FlyEnabled then
			hum.PlatformStand = true
			local dir = Vector3.zero
			if cam and Config.FlyCameraRelative then
				if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += cam.CFrame.LookVector end
				if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= cam.CFrame.LookVector end
				if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += cam.CFrame.RightVector end
				if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= cam.CFrame.RightVector end
			else
				if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += Vector3.zAxis end
				if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= Vector3.zAxis end
				if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += Vector3.xAxis end
				if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= Vector3.xAxis end
			end
			local vMove = 0
			if UserInputService:IsKeyDown(Enum.KeyCode.Space) then vMove += 1 end
			if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then vMove -= 1 end

			root.AssemblyLinearVelocity = Vector3.zero
			local nextPos = root.Position
			if dir.Magnitude > 0 then
				nextPos += dir.Unit * Config.FlySpeed * dt
			end
			if vMove ~= 0 then
				nextPos += Vector3.new(0, vMove * Config.FlyVerticalSpeed * dt, 0)
			end
			root.CFrame = CFrame.new(nextPos)
		elseif Config.PlatformStandGuard and hum.PlatformStand then
			hum.PlatformStand = false
		end

		if Config.SpinBot then
			root.CFrame = root.CFrame * CFrame.Angles(0, Config.SpinSpeed * dt, 0)
		end
	end

	if cam then
		local vp = cam.ViewportSize
		local tracerStart = Vector2.new(vp.X * 0.5, vp.Y)
		if Config.EspTracerOrigin == "Center" then
			tracerStart = Vector2.new(vp.X * 0.5, vp.Y * 0.5)
		elseif Config.EspTracerOrigin == "Top" then
			tracerStart = Vector2.new(vp.X * 0.5, 0)
		end

		for _, plr in ipairs(Players:GetPlayers()) do
			local e = EspEntries[plr]
			if not e then continue end
			local charP = plr.Character
			local humP = charP and charP:FindFirstChildOfClass("Humanoid")
			local rootP = charP and (charP:FindFirstChild("HumanoidRootPart") or charP.PrimaryPart)
			local sameTeam = isSameTeam(plr)
			local allowedTeam = (not Config.EspTeamCheck) or (not sameTeam) or Config.EspShowTeammates
			local aliveOk = Config.EspShowDead or (humP and humP.Health > 0)
			local dist = (cam and rootP) and (rootP.Position - cam.CFrame.Position).Magnitude or math.huge

			if not Config.EspMaster or not charP or not humP or not rootP or not allowedTeam or not aliveOk or dist > Config.EspMaxDistance then
				if e.Gui then e.Gui.Enabled = false end
				if e.Tracer then e.Tracer.Visible = false end
				if e.Highlight then e.Highlight.Enabled = false end
				continue
			end

			local colorToUse = sameTeam and Config.EspTeammateColor or Config.EspEnemyColor
			if e.Gui then
				e.Gui.Enabled = Config.EspBoxes or Config.EspHealthBar or Config.EspHealthText or Config.EspNames or Config.EspDistance
				e.Gui.Size = UDim2.fromScale(Config.EspBoxStudsW + 1.2, Config.EspBoxStudsH + 1.4)
			end
			if e.Box then
				local isCorner = (Config.EspBoxStyle == "Corner")
				e.Box.Visible = Config.EspBoxes
				e.Box.BackgroundColor3 = colorToUse
				e.Box.BackgroundTransparency = Config.EspBoxFill and Config.EspBoxFillAlpha or 1
				if e.BoxStroke then
					e.BoxStroke.Enabled = Config.EspBoxes and not isCorner
					e.BoxStroke.Color = colorToUse
					e.BoxStroke.Thickness = Config.EspBoxThickness
				end
				for _, cornerBar in ipairs(e.Corners) do
					cornerBar.Visible = Config.EspBoxes and isCorner
					cornerBar.BackgroundColor3 = colorToUse
				end
			end

			local ratio = math.clamp(humP.Health / math.max(humP.MaxHealth, 1), 0, 1)
			if e.HpBg then e.HpBg.Visible = Config.EspHealthBar end
			if e.HpFill then
				e.HpFill.Size = UDim2.fromScale(1, ratio)
				e.HpFill.Position = UDim2.fromScale(0, 1 - ratio)
				if Config.EspHealthDynamicColor then
					e.HpFill.BackgroundColor3 = Color3.fromRGB(math.floor(255 * (1 - ratio)), math.floor(225 * ratio), 95)
				else
					e.HpFill.BackgroundColor3 = Config.EspHealthColor
				end
			end
			if e.HpText then
				e.HpText.Visible = Config.EspHealthText
				e.HpText.Text = string.format("%d HP", math.floor(humP.Health))
				e.HpText.TextSize = Config.EspTextSize
			end
			if e.MetaText then
				local showMeta = Config.EspNames or Config.EspDistance
				e.MetaText.Visible = showMeta
				local namePart = Config.EspNames and plr.DisplayName or ""
				local distPart = Config.EspDistance and string.format(" [%dm]", math.floor(dist)) or ""
				e.MetaText.Text = namePart .. distPart
				e.MetaText.TextSize = Config.EspTextSize
			end
			if e.Highlight then
				e.Highlight.Enabled = Config.EspHighlight3D
				e.Highlight.FillColor = colorToUse
				e.Highlight.OutlineColor = colorToUse
			end
			if e.Tracer then
				local pt, onScreen = cam:WorldToViewportPoint(rootP.Position)
				local delta = Vector2.new(pt.X, pt.Y) - tracerStart
				if Config.EspTracers and onScreen and pt.Z > 0 and dist <= Config.EspTracerMaxDist and delta.Magnitude >= 2 then
					e.Tracer.Visible = true
					e.Tracer.BackgroundColor3 = colorToUse
					e.Tracer.Size = UDim2.fromOffset(delta.Magnitude, Config.EspTracerThickness)
					e.Tracer.Position = UDim2.fromOffset((tracerStart.X + pt.X) * 0.5, (tracerStart.Y + pt.Y) * 0.5)
					e.Tracer.Rotation = math.deg(math.atan2(delta.Y, delta.X))
				else
					e.Tracer.Visible = false
				end
			end
		end
	end
end)
