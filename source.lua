local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")
local Lighting = game:GetService("Lighting")
local TweenService = game:GetService("TweenService")

local LocalPlayer = Players.LocalPlayer
local Mouse = LocalPlayer:GetMouse()

local Auth = {
    authorized = false,
    invalid = false,
    invalidReason = nil,
    token = nil,
    heartbeatSeconds = 15,
    timeoutSeconds = 45,
    lastServerOk = 0,
    heartbeatRunning = false,
    logoutSent = false,
}
local authRequest

local Gui = Game.CoreGui
local clock = os.clock
local sqrt = math.sqrt
local abs = math.abs

local Config = {

	AimMaster = false,
	Enabled = false,
	AimMode = "Toggle",
	ToggleKey = Enum.KeyCode.Unknown,

	ShowFOV = false,
	FOVRadius = 150,
	FOVOrigin = "Cursor",
	OnlyInFOV = true,
	FOVThickness = 2,
	FOVTransparency = 0,
	FOVFilled = false,
	FOVFillTransparency = 0.85,
	FOVR = 0, FOVG = 255, FOVB = 140,
	FOVColor = Color3.fromRGB(0, 255, 140),
	MarkerColor = Color3.fromRGB(255, 70, 70),
	HitboxAreaColor = Color3.fromRGB(120, 200, 255),

	Priority = "Closest",
	IgnoreFading = false,
	FadeThreshold = 0.5,
	IgnoreStale = false,
	StaleTime = 0.5,
	Sticky = false,
	LimitNoTrack = false,
	LimitHold = 0,
	LimitRadius = 60,
	AdjustFlick = false,
	AdjustFlickRadius = 150,
	AdjustFlickSpeed = 54,
	LimitShow = false,
	SwitchThreshold = 0,
	MaxDistance = 0,

	TargetName = "Target",
	NameMatch = "Exact",
	MinSize = 4,
	MaxSize = 0,

	ReactionDelay = 0,
	SmoothMode = "Exponential",
	Speed = 30,
	Factor = 0.3,
	PixelsPerSecond = 2000,
	SmoothnessEnabled = false,
	SmoothnessX = 0,
	SmoothnessY = 0,
	Strength = 1,
	MaxStep = 0,
	Deadzone = 0,
	Jitter = 0,
	RoundOutput = true,

	FlickEnabled = false,
	FlickOnSwitch = true,
	FlickMinDistance = 0,
	FlickFinishRadius = 6,
	FlickMaxTime = 0.6,
	FlickBlendTime = 0.25,
	FlickSmoothMode = "Exponential",
	FlickSpeed = 50,
	FlickFactor = 0.3,
	FlickPixelsPerSecond = 2000,
	FlickSmoothness = 0,
	FlickSmoothnessEnabled = false,
	FlickSmoothnessX = 0,
	FlickSmoothnessY = 0,
	FlickStrength = 1,
	FlickMaxStep = 0,
	FlickDeadzone = 0,
	FlickJitter = 0,
	FlickRoundOutput = true,

	AimOffsetX = 0,
	AimOffsetY = 0,
	ShowMarker = false,
	SelMarker = true,
	HoverHighlight = true,
	SelMarkerPoint = "Selected Point",
	SelMarkerColor = Color3.fromRGB(0, 220, 90),

	CursorSource = "MouseLocation",
	CursorOffsetX = 0,
	CursorOffsetY = 0,
	AutoInset = true,
	ManualInsetY = 36,

	HitboxSelection = false,
	HitboxKey = Enum.KeyCode.T,
	HitboxFamilyMatch = "Balanced",
	HitboxAncestorDepth = 1,
	HitboxOnly = true,
	HitboxMulti = false,
	HitboxAimPoint = "Center",
	RandomPrecision = 60,
	RandomSpread = 100,
	HitboxIgnoreBackdrops = false,
	HitboxIgnoreInvisible = true,
	HitboxArea = false,
	HitboxShape = "Square",
	HitboxWidth = 80,
	HitboxHeight = 80,

	MoveEnabled = false,
	RespectShiftLock = true,
	GroundSpeed = 42,
	AirSpeed = 26,
	MoveThreshold = 0.1,
	KeepFacingIdle = false,
	InfiniteTorque = true,
	MaxTorque = 100000,
	Rigidity = false,
	LimitTurnRate = true,
	MaxAngularVelocity = 50,
	AirSplit = true,
	AirWASDSpeed = 20,
	AirLateralTolerance = 0.25,
	AirSpinLimit = true,
	AirSpinMaxAngVel = 9,
	AirSpinMinAngle = 90,

	A3DMaster = false,
	A3DEnabled = false,
	A3DMode = "Toggle",
	A3DTriggerBotEnabled = false,
	A3DTriggerMode = "Toggle",
	A3DTriggerKey = Enum.KeyCode.H,
	A3DTriggerVisibleCheck = false,
	A3DTriggerTeamCheck = false,
	A3DTriggerHitboxMul = 1,
	A3DTriggerDelay = 1,
	A3DTriggerRelease = 10,
	A3DFlickAnyPart = false,
	A3DKey = Enum.KeyCode.T,
	A3DTrackKey = Enum.KeyCode.Unknown,
	A3DSelectionMethod = "Hybrid",
	A3DTrackingMethod = "Mouse Move",
	A3DTargetSource = "Memory",
	A3DMemoryPart = "Torso",
	A3DCursorPart = "Selected Part",
	A3DGlobalMode = false,
	A3DShowFOV = false,
	A3DHitboxSelection = false,
	A3DHitboxShape = "Square",
	A3DHitboxWidth = 120,
	A3DHitboxHeight = 120,
	A3DFOVRadius = 150,
	A3DFOVOrigin = "Cursor",
	A3DOnlyInFOV = true,
	A3DTrackOffscreen = false,
	A3DFOVThickness = 2,
	A3DFOVTransparency = 0,
	A3DFOVFilled = false,
	A3DFOVFillTransparency = 0.85,
	A3DFOVR = 0, A3DFOVG = 170, A3DFOVB = 255,
	A3DFOVColor = Color3.fromRGB(0, 170, 255),
	A3DMarkerColor = Color3.fromRGB(0, 190, 255),
	A3DHitboxColor = Color3.fromRGB(255, 190, 70),
	A3DPriority = "Closest",
	A3DSticky = false,
	A3DSwitchThreshold = 0,
	A3DScanInterval = 0.05,
	A3DMaxCursorDistance = 0,
	A3DWallCheck = false,
	A3DWallCheckLimitEnabled = false,
	A3DWallCheckLimit = 10,
	A3DHealthCheck = true,
	A3DTeamCheck = false,
	A3DTargetName = "Target",
	A3DNameMatch = "Any",
	A3DMinSize = 0.5,
	A3DMaxSize = 0,
	A3DIgnoreInvisible = true,
	A3DIgnoreFading = false,
	A3DFadeThreshold = 0.5,
	A3DIgnoreStale = false,
	A3DStaleTime = 0.5,
	A3DCheckCanQuery = false,
	A3DRequireCanCollide = false,
	A3DFamilyMatch = "Balanced",
	A3DOnlySelected = false,
	A3DMulti = false,
	A3DSkipBackdrops = false,
	A3DAncestorDepth = 10,
	A3DAimPoint = "HitPoint",
	A3DRandomPrecision = 60,
	A3DRandomSpread = 100,
	A3DOffsetStudsY = 0,
	A3DOffsetX = 0,
	A3DOffsetY = 0,
	A3DMaxStuds = 0,
	A3DStopOffscreen = true,
	A3DShowMarker = true,
	A3DSelMarker = true,
	A3DHoverHighlight = true,
	A3DSelMarkerPoint = "Selected Point",
	A3DSelMarkerMode = "All Targets",
	A3DTargetMarker = true,
	A3DTargetMarkerColor = Color3.fromRGB(255, 196, 92),
	A3DSelectMode = "3D",
	A3DSelMarkerColor = Color3.fromRGB(0, 220, 90),
	A3DReactionDelay = 0,
	A3DSmoothMode = "Exponential",
	A3DSpeed = 8,
	A3DFactor = 0.1,
	A3DPixelsPerSecond = 1200,
	A3DSmoothnessEnabled = false,
	A3DSmoothnessX = 0,
	A3DSmoothnessY = 0,
	A3DPredictionEnabled = false,
	A3DPredictionTime = 0.10,
	A3DPredictionX = 1.00,
	A3DPredictionY = 1.00,
	A3DPredictionPing = false,
	A3DRightClickStop = false,
	A3DLimitNoTrack = false,
	A3DLimitHold = 0,
	A3DAdjustFlick = false,
	A3DAdjustFlickRadius = 150,
	A3DAdjustFlickSpeed = 54,
	A3DLimitShow = false,
	A3DSilhouetteShow = false,
	A3DStartOnTarget = false,
	A3DAdjustSilhouette = false,
	A3DStrength = 1,
	A3DMaxStep = 0,
	A3DDeadzone = 0,
	A3DJitter = 0,
	A3DEaseEnabled = false,
	A3DEasePreset = "Fast Finish",
	A3DEaseX1 = 0.2,
	A3DEaseY1 = 0.9,
	A3DEaseX2 = 0.45,
	A3DEaseY2 = 1,
	A3DEaseRange = 200,
	A3DEaseFloor = 8,
	A3DRoundOutput = true,

	A3DFlickEnabled = false,
	A3DFlickOnSwitch = true,
	A3DFlickMinDistance = 0,
	A3DFlickFinishRadius = 6,
	A3DFlickMaxTime = 0.6,
	A3DFlickBlendTime = 0.25,
	A3DFlickSmoothMode = "Exponential",
	A3DFlickSpeed = 50,
	A3DFlickFactor = 0.3,
	A3DFlickPixelsPerSecond = 2000,
	A3DFlickSmoothness = 0,
	A3DFlickSmoothnessEnabled = false,
	A3DFlickSmoothnessX = 0,
	A3DFlickSmoothnessY = 0,
	A3DFlickStrength = 1,
	A3DFlickMaxStep = 0,
	A3DFlickDeadzone = 0,
	A3DFlickJitter = 0,
	A3DFlickRoundOutput = true,
	A3DShotEnabled = false,
	A3DShotKey = Enum.KeyCode.Unknown,
	A3DShotConfirm = true,
	A3DShotLatency = 0,
	A3DShotTimeout = 2,
	A3DShotOnSwitch = true,
	A3DShotMinDistance = 0,
	A3DShotFinishRadius = 6,
	A3DShotSmoothMode = "Exponential",
	A3DShotSpeed = 50,
	A3DShotFactor = 0.3,
	A3DShotPixelsPerSecond = 2000,
	A3DShotSmoothness = 0,
	A3DShotSmoothnessEnabled = false,
	A3DShotSmoothnessX = 0,
	A3DShotSmoothnessY = 0,
	A3DShotStrength = 1,
	A3DShotMaxStep = 0,
	A3DShotDeadzone = 0,
	A3DShotJitter = 0,
	A3DShotRoundOutput = true,

	A3DFreeDynamic = false,
	A3DDynamicEase = 0,
	A3DDynamicInterval = 0,
	A3DDynamicThreshold = 0,
	A3DDynamicRadius = 0,

	VESPEnabled = false,
	VESPKey = Enum.KeyCode.Unknown,
	VESPMode = "Always",
	VESPPreview = false,
	VESPBots = true,
	VESPSelf = false,
	VESPTeamCheck = false,
	VESPTeamBasedColor = false,
	VESPVisibleCheck = false,
	VESPWallMode = "Hide",
	VESPWallColor = Color3.fromRGB(255, 70, 70),
	VESPRenderDistance = 0,
	VESPBox = false,
	VESPFillBox = false,
	VESPFillColor = Color3.fromRGB(255, 255, 255),
	VESPBoxType = "2D",
	VESPBoxSizing = "Bounding",
	VESPBoxColor = Color3.fromRGB(255, 255, 255),
	VESPOutline = true,
	VESPOutlineThickness = 1.5,
	VESPGlow = false,
	VESPName = false,
	VESPNameType = "Name",
	VESPNameColor = Color3.fromRGB(255, 255, 255),
	VESPTextGradient = false,
	VESPTextBackground = false,
	VESPTextOutline = true,
	VESPSnaplines = false,
	VESPSnaplineColor = Color3.fromRGB(255, 255, 255),
	VESPSnaplineOrigin = "Bottom",
	VESPSnaplineThickness = 1.5,
	VESTargetHud = false,
	VESPFont = "Tahoma",
	VESPDistance = false,
	VESPEquippedItem = false,
	VESPSkeleton = false,
	VESPSkeletonColor = Color3.fromRGB(255, 255, 255),
	VESPSkeletonThickness = 1.5,
	VESPHeadDot = false,
	VESPHeadDotGlow = false,
	VESPProfilePicture = false,
	VESPHealthBar = false,
	VESPHealthBased = false,
	VESPHealthText = false,
	VESPHealthColor = Color3.fromRGB(0, 255, 0),
	VESPTextPos = "Above Box",
	VESPChams = false,
	VESPChamsType = "Mesh",
	VESPChamsMode = "Flat",
	VESPChamsFilled = false,
	VESPChamsColor = Color3.fromRGB(255, 255, 255),
	VESPChamsRendering = "Static",
	VESPTracer = false,
	VESPTracerOrigin = "Top",
	VESPTracerColor = Color3.fromRGB(255, 255, 255),
	VESPTracerThickness = 1.5,
	VESPOOFArrow = false,
	VESPOOFArrowColor = Color3.fromRGB(255, 255, 255),
	VESPOOFArrowSize = 14,
	VESPOOFArrowRadius = 100,
	VESPCrosshair = false,
	VESPCrosshairColor = Color3.fromRGB(255, 255, 255),
	VESPCrosshairStyle = "Static",
	VESPCrosshairFollowTarget = false,
	VESPCrosshairPosition = "Screen Center",
	VESPCrosshairSize = 8,
	VESPCrosshairGap = 4,
	VESPCrosshairThickness = 2,
	VESPCrosshairSegments = 4,
	VESPCrosshairOutline = false,
	VESPCrosshairOutlineThickness = 1,
	VESPCrosshairCenterDot = false,
	VESPShowTeamFlag = false,
	VESPCornerLength = 22,
	VESPOutlineColor = Color3.fromRGB(0, 0, 0),
	VESPOutlineColorAlpha = 100,
	VESPGlowSize = 6,
	VESPGlowIntensity = 22,
	VESPFillGradient = false,
	VESPNameCase = "Normal",
	VESPTextSize = 13,
	VESPInfoColor = Color3.fromRGB(255, 255, 255),
	VESPInfoColorAlpha = 100,
	VESPDistanceUnit = "Studs",
	VESPHealthBarSide = "Left",
	VESPHealthBarWidth = 3,
	VESPHealthLowColor = Color3.fromRGB(255, 40, 40),
	VESPHealthLowColorAlpha = 100,
	VESPHealthTextFormat = "Current/Max",
	VESPSkeletonOutline = false,
	VESPHeadDotColor = Color3.fromRGB(255, 255, 255),
	VESPHeadDotColorAlpha = 100,
	VESPHeadDotSize = 100,
	VESPHeadDotFilled = true,
	VESPChamsOpacity = 60,
	VESPChamsPulseSpeed = 3,
	VESPTracerTarget = "Root",
	VESPOOFArrowDistance = false,
	VESPOOFArrowPulse = false,
	VESPCrosshairRotation = 0,
	VESPCrosshairSpin = 0,
	VESPHudPosition = "Bottom",
	VESPHudUsername = true,
	VESPHudDistance = true,
	VESPHudHealth = true,
	VRadar = false,
	VRadarMode = "2D",
	VRadarSize = 200,
	VRadarRange = 80,
	VRadarZoom = 1,
	VRadarRotate = true,
	VRadarLock = false,
	VRadarX = -1,
	VRadarY = -1,
	VRadarAvatars = true,
	VRadarNames = true,
	VRadarDistance = true,
	VRadarHealth = true,
	VRadarTeamColors = false,
	VRadarTeammates = true,
	VRadarBots = true,
	VRadarClamp = true,
	VRadarObstacles = true,
	VRadarObstacleAlpha = 55,
	VRadarFollowTilt = false,
	VRadarRings = 3,
	VRadarTilt = 60,
	VRadarStyle = "Dark",
	VRadarDetail = "Medium",
	VRadarHideRoofs = true,
	VRadarRoofHeight = 14,
	VRadarCompass = true,
	VRadarCone = true,
	VRadarOpacity = 88,
	VRadarColor = Color3.fromRGB(58, 150, 255),
	VRadarColorAlpha = 100,

	VESPBoxColorAlpha = 100,
	VESPFillColorAlpha = 100,
	VESPNameColorAlpha = 100,
	VESPSnaplineColorAlpha = 100,
	VESPSkeletonColorAlpha = 100,
	VESPHealthColorAlpha = 100,
	VESPChamsColorAlpha = 100,
	VESPTracerColorAlpha = 100,
	VESPOOFArrowColorAlpha = 100,
	VESPCrosshairColorAlpha = 100,
	WAmbienceColorAlpha = 100,
	WFogColorAlpha = 100,

	WCameraFOVEnabled = false,
	WCameraFOV = 70,
	WFreecamEnabled = false,
	WFreecamTeleportOnClick = false,
	WFreecamKey = Enum.KeyCode.Unknown,
	WFreecamMode = "Toggle",
	WFreecamTPKey = Enum.KeyCode.Unknown,
	WFreecamTPMode = "Toggle",
	WXRay = false,
	WXRayKey = Enum.KeyCode.Unknown,
	WXRayMode = "Always",
	WXRayDetail = "Medium",
	WXRayOccludedOnly = true,
	WXRayLayers = "Multi",
	WXRayObstacle = true,
	WXRayObstacleColor = Color3.fromRGB(14, 15, 19),
	WXRayObstacleOpacity = 35,
	WXRayVertices = "Dots",
	WXRayVertexColor = Color3.fromRGB(235, 238, 245),
	WXRayStyle = "Shaded",
	WXRayFade = true,
	WXRayRate = 200,
	WXRayRadius = 80,
	WXRayWalls = true,
	WXRayTransparency = 75,
	WXRayFloor = false,
	WXRayItems = true,
	WXRayItemColor = Color3.fromRGB(255, 255, 255),
	WXRayItemOpacity = 65,
	WXRayWallColor = Color3.fromRGB(150, 160, 175),
	WXRayLabels = true,
	MAntiAFK = false,
	MAntiAFKInterval = 120,
	AvatarUsername = "",
	AvatarAssetId = "",
	AvatarKeep = true,
	WFreecamLockCharacter = false,
	WFreecamSpeed = 1.5,
	WFreecamBoost = 3,
	WFreecamSmooth = false,
	WFreecamSensitivity = 1,
	WFreecamInvertY = false,
	WZoom = false,
	WZoomKey = Enum.KeyCode.Unknown,
	WZoomFOV = 25,
	WZoomSmooth = true,
	WZoomSpeed = 12,
	WMaxZoom = false,
	WMaxZoomDistance = 400,
	WWaypointName = "",
	WWaypointSelected = "No Saved Waypoints",
	WWaypointTween = false,
	WWaypointTweenSpeed = 200,
	WWaypointVisualize = false,
	WWaypointColor = Color3.fromRGB(255, 210, 60),
	WWaypointColorAlpha = 100,
	WWaypointDistance = true,
	WAmbience = false,
	WAmbienceColor = Color3.fromRGB(255, 255, 255),
	WCustomFog = false,
	WFogColor = Color3.fromRGB(255, 255, 255),
	WFogDistance = 500,
	WFogStart = 0,
	WBloomIntensity = 0.6,
	WBloomSize = 24,
	WBloomThreshold = 1,
	WNoShadows = false,
	WColorFilter = false,
	WColorFilterTint = Color3.fromRGB(255, 255, 255),
	WColorFilterTintAlpha = 100,
	WSaturation = 0,
	WContrast = 0,
	WBlur = false,
	WBlurSize = 6,
	WGlow = false,
	WCustomExposure = false,
	WExposureCompensation = 2,
	WCustomBrightness = false,
	WBrightness = 2,
	WCustomTime = false,
	WClockTime = 12,

	MenuKey = Enum.KeyCode.RightControl,
	UIScale = 1,
	WindowOpacity = 0.95,
	CPUMode = "Auto",
	ShowDescriptions = false,
	UIAnim = true,
	UIAnimSpeed = "Normal",
	UIAnimLogin = true,
	UIAnimLoading = true,
	UIAnimWindow = true,
	UIAnimMinimize = true,
	UIAnimMenu = true,
	UILayout = "Frames",
	UIAnimNotify = true,
}
local Defaults = table.clone(Config)

local Perf = {
	mode = nil,
	visual = 0,
	vAccum = 0,
	visualDue = true,
	status = 0.1,
	fpsAvg = 60,
	autoNext = 0,
	autoLevel = 0,
	autoSteps = { 0, 1 / 50, 1 / 35, 1 / 24 },
	Profiles = {
		["Auto"]       = { visual = 0,    status = 0.1 },
		["High CPU"]   = { visual = 0,    status = 0.1 },
		["Medium CPU"] = { visual = 1/60, status = 0.2 },
		["Low CPU"]    = { visual = 1/30, status = 0.5 },
	},
}

local Current = nil
local AcquiredAt = 0
local Target3D = nil
local A3DLostTargetIdentity = nil
local A3DAutoAcquireSuppressed = false
local A3DTrackActive = false
local A3DTrackHeld = false
local KeyHeld = false
local LastCount = nil
local LastStatus = 0
local Camera = workspace.CurrentCamera
local A3DCameraMethodWarned = false
local A3DDependencyWarned = false
local A3DFrameErrorWarned = false
local WindowShown = true
local Minimized = false
local UIDirty = true
local ActiveKeybind = nil
local DragSlider = nil
local WinDrag = nil
local PickJob = nil

local Connections = {}

local Flick3DState = {
	flick3DPending = false, flick3DStarted = 0, flick3DTarget = nil,
}

-- Solara input extension. No weapon remotes are used.
Flick3DState.solara = { syntheticUntil = 0, warned = false, held = false,
	frame = -1, identity = nil, nextClick = 0, lastClick = -math.huge, ray = RaycastParams.new() }
function Flick3DState.solaraClick()
	local st = Flick3DState.solara
	if Perf.uiBlock or UserInputService:GetFocusedTextBox() then return false end
	if type(isrbxactive) == "function" then
		local ok, active = pcall(isrbxactive)
		if ok and not active then return false end
	end
	if type(mouse1click) ~= "function" then
		if not st.warned then st.warned = true; warn("[Logic] Solara mouse1click() unavailable") end
		return false
	end
	st.syntheticUntil = clock() + 0.12
	local ok, err = pcall(mouse1click)
	if ok then st.lastClick = clock() end
	if not ok and not st.warned then st.warned = true; warn("[Logic] mouse1click: " .. tostring(err)) end
	return ok
end
function Flick3DState.resetTrigger()
	local st = Flick3DState.solara
	st.identity, st.nextClick, st.held, st.down, st.frame = nil, 0, false, false, -1
end
function Flick3DState.triggerActive()
	return Config.A3DMaster and Config.A3DTriggerBotEnabled
		and (Config.A3DTriggerMode ~= "Hold" or Flick3DState.solara.held)
end
function Flick3DState.syntheticInput(input)
	return input.UserInputType == Enum.UserInputType.MouseButton1 and clock() < Flick3DState.solara.syntheticUntil
end

local function bind(signal, fn)
	local c = signal:Connect(fn)
	table.insert(Connections, c)
	return c
end

local function isActive()
	if not Config.AimMaster or not Config.Enabled then return false end
	if Config.AimMode == "Hold" then return KeyHeld end
	return true
end

local function getCursorXY()
	local x, y
	if Config.CursorSource == "MouseXY" then
		local inset = GuiService:GetGuiInset()
		x, y = Mouse.X + inset.X, Mouse.Y + inset.Y
	else
		local p = UserInputService:GetMouseLocation()
		x, y = p.X, p.Y
	end
	return x + Config.CursorOffsetX, y + Config.CursorOffsetY
end

local FrameId, CurFrame, CurX, CurY = 0, -1, 0, 0
local function frameCursor()
	if CurFrame ~= FrameId then
		CurX, CurY = getCursorXY()
		CurFrame = FrameId
	end
	return CurX, CurY
end

local warnedMove = false
local function moveCursor(dx, dy)
	if Perf.uiBlock then return false end
	local f = mousemoverel
	if type(f) == "function" then
		local ok, err = pcall(f, dx, dy)
		if not ok and not warnedMove then
			warnedMove = true
			warn("[AimAssist] mousemoverel failed: " .. tostring(err))
		end
		return ok
	elseif not warnedMove then
		warnedMove = true
		warn("[AimAssist] mousemoverel is missing or is not a function")
	end
	return false
end

local character, humanoid, hrp, attachment, alignOrientation
local setupId = 0
local MoveActive = false
local MoveLastCF = nil
local originalAutoRotate = nil

local aoResp, aoTorque, aoRigid, aoAng, lastDX, lastDZ

local function destroyAlign()
	if alignOrientation then
		alignOrientation:Destroy()
		alignOrientation = nil
	end
	if attachment then
		attachment:Destroy()
		attachment = nil
	end
	aoResp, aoTorque, aoRigid, aoAng, lastDX, lastDZ = nil, nil, nil, nil, nil, nil
end

local function releaseMovementControl()
	local ao = alignOrientation
	if ao and ao.Enabled then
		ao.Enabled = false
	end

	if MoveActive and humanoid and originalAutoRotate ~= nil then
		humanoid.AutoRotate = originalAutoRotate
	end

	MoveActive = false
end

local function cleanupMovement()
	setupId += 1
	releaseMovementControl()
	MoveLastCF = nil
	destroyAlign()
	character, humanoid, hrp = nil, nil, nil
	originalAutoRotate = nil
end

local function setupCharacter(newCharacter)
	if not Auth.authorized then return end
	setupId += 1
	local currentSetupId = setupId

	releaseMovementControl()
	destroyAlign()
	MoveLastCF = nil
	character = newCharacter
	humanoid = nil
	hrp = nil
	originalAutoRotate = nil

	local newHumanoid = newCharacter:WaitForChild("Humanoid")
	local newHRP = newCharacter:WaitForChild("HumanoidRootPart")

	if currentSetupId ~= setupId or LocalPlayer.Character ~= newCharacter then
		return
	end

	local newAttachment = Instance.new("Attachment")
	newAttachment.Name = "RotationAttachment"
	newAttachment.Parent = newHRP

	local newAlign = Instance.new("AlignOrientation")
	newAlign.Name = "QuickRotationAlign"
	newAlign.Mode = Enum.OrientationAlignmentMode.OneAttachment
	newAlign.Attachment0 = newAttachment
	newAlign.MaxTorque = math.huge
	newAlign.Responsiveness = Config.GroundSpeed
	newAlign.Enabled = false
	newAlign.Parent = newHRP

	humanoid = newHumanoid
	hrp = newHRP
	attachment = newAttachment
	alignOrientation = newAlign
	originalAutoRotate = newHumanoid.AutoRotate
end

bind(LocalPlayer.CharacterAdded, function(newCharacter)
	setupCharacter(newCharacter)
end)

bind(LocalPlayer.CharacterRemoving, function(oldCharacter)
	if character == oldCharacter then
		setupId += 1
		releaseMovementControl()
		destroyAlign()
		MoveLastCF = nil
		character, humanoid, hrp = nil, nil, nil
		originalAutoRotate = nil
	end
end)

if LocalPlayer.Character then
	task.spawn(setupCharacter, LocalPlayer.Character)
end

local function getTurnTuning(ux, uz)
	local inAir = humanoid.FloorMaterial == Enum.Material.Air
	local resp = inAir and Config.AirSpeed or Config.GroundSpeed
	local maxAng = Config.LimitTurnRate and Config.MaxAngularVelocity or math.huge

	if inAir and (Config.AirSplit or Config.AirSpinLimit) then
		local cx, cz = 0, 0
		local cam = Camera
		if cam then
			local cf = cam.CFrame
			local look = cf.LookVector
			cx, cz = look.X, look.Z
			if sqrt(cx * cx + cz * cz) < 0.1 then
				local up = cf.UpVector
				cx, cz = up.X, up.Z
			end
		end
		local camMag = sqrt(cx * cx + cz * cz)

		local lateral = false
		if camMag > 0.001 then
			lateral = abs((ux * cx + uz * cz) / camMag) <= Config.AirLateralTolerance
		end

		if not lateral then
			if Config.AirSplit then
				resp = Config.AirWASDSpeed
			end
			if Config.AirSpinLimit then
				local lv = hrp.CFrame.LookVector
				local lx, lz = lv.X, lv.Z
				local lm = sqrt(lx * lx + lz * lz)
				local angle = 180
				if lm > 0.001 then
					angle = math.deg(math.acos(math.clamp((lx * ux + lz * uz) / lm, -1, 1)))
				end
				if angle >= Config.AirSpinMinAngle then
					maxAng = math.min(maxAng, Config.AirSpinMaxAngVel)
				end
			end
		end
	end

	return resp, maxAng
end

local function applyAlign(ao, resp, torque, rigid, ang)
	if resp and aoResp ~= resp then ao.Responsiveness = resp; aoResp = resp end
	if aoTorque ~= torque then ao.MaxTorque = torque; aoTorque = torque end
	if aoRigid ~= rigid then ao.RigidityEnabled = rigid; aoRigid = rigid end
	if aoAng ~= ang then ao.MaxAngularVelocity = ang; aoAng = ang end
end

local function movementStep()
	local ao = alignOrientation
	if not (character and humanoid and hrp and ao) then return end

	if not Config.MoveEnabled then
		releaseMovementControl()
		MoveLastCF = nil
		return
	end

	if humanoid.Health <= 0 or not hrp.Parent then
		releaseMovementControl()
		MoveLastCF = nil
		return
	end

	if Config.RespectShiftLock
		and UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
		releaseMovementControl()
		return
	end

	local moveDir = humanoid.MoveDirection
	local fx, fz = moveDir.X, moveDir.Z
	local flatMag = sqrt(fx * fx + fz * fz)
	local thr = Config.MoveThreshold
	local shouldRotate = moveDir.Magnitude > thr and flatMag > thr

	local torque = Config.InfiniteTorque and math.huge or Config.MaxTorque

	if shouldRotate then
		local ux, uz = fx / flatMag, fz / flatMag
		local resp, maxAng = getTurnTuning(ux, uz)
		applyAlign(ao, resp, torque, Config.Rigidity, maxAng)

		if ux ~= lastDX or uz ~= lastDZ or not MoveLastCF then
			lastDX, lastDZ = ux, uz
			MoveLastCF = CFrame.lookAt(Vector3.zero, Vector3.new(ux, 0, uz))
			ao.CFrame = MoveLastCF
		end
	elseif Config.KeepFacingIdle and MoveLastCF then
		applyAlign(ao, nil, torque, Config.Rigidity,
			Config.LimitTurnRate and Config.MaxAngularVelocity or math.huge)
		shouldRotate = true
	end

	if shouldRotate then

		MoveActive = true
		if humanoid.AutoRotate then humanoid.AutoRotate = false end
		if not ao.Enabled then ao.Enabled = true end
	else
		releaseMovementControl()
	end
end

local SMOOTH_FIELDS = {
	"Deadzone", "SmoothMode", "Factor", "PixelsPerSecond", "Speed",
	"Smoothness", "SmoothnessEnabled", "SmoothnessX", "SmoothnessY", "Strength", "Jitter", "MaxStep", "RoundOutput",
}
local SK = {}
for _, prefix in ipairs({ "", "A3D", "Flick", "A3DFlick", "A3DShot" }) do
	local t = {}
	for _, f in ipairs(SMOOTH_FIELDS) do t[f] = prefix .. f end
	SK[prefix] = t
end
local Rem = { [""] = { 0, 0 }, A3D = { 0, 0 }, Flick = { 0, 0 }, A3DFlick = { 0, 0 }, A3DShot = { 0, 0 } }

Flick3DState.easePresets = {
	["Fast Finish"] = { 0.2, 0.9 },
	Balanced = { 0.5, 0.5 },
	["Soft Finish"] = { 0.8, 0.1 },
}
Flick3DState.easeLive = { x = 0, y = 0, t = -math.huge }

function Flick3DState.easePoint()
	local preset = Flick3DState.easePresets[Config.A3DEasePreset]
	if preset then return preset[1], preset[2] end
	return math.clamp(Config.A3DEaseX1, 0, 1), math.clamp(Config.A3DEaseY1, 0, 1)
end

function Flick3DState.easePoints()
	local px, py = Flick3DState.easePoint()
	return px * 2 / 3, py * 2 / 3, 1 + (px - 1) * 2 / 3, 1 + (py - 1) * 2 / 3
end

function Flick3DState.bezier(t, x1, y1, x2, y2)
	local u = 1 - t
	local a, b, c = 3 * u * u * t, 3 * u * t * t, t * t * t
	return a * x1 + b * x2 + c, a * y1 + b * y2 + c
end

function Flick3DState.easeAt(x)
	local x1, y1, x2, y2 = Flick3DState.easePoints()
	x = math.clamp(x, 0, 1)
	local lo, hi = 0, 1
	for _ = 1, 18 do
		local mid = (lo + hi) * 0.5
		local bx = Flick3DState.bezier(mid, x1, y1, x2, y2)
		if bx < x then lo = mid else hi = mid end
	end
	local _, y = Flick3DState.bezier((lo + hi) * 0.5, x1, y1, x2, y2)
	return math.clamp(y, 0, 1)
end

function Flick3DState.easeGain(dist)
	if not Config.A3DEaseEnabled then return 1 end
	local x = math.clamp(dist / math.max(1, Config.A3DEaseRange), 0, 1)
	local y = Flick3DState.easeAt(x)
	local live = Flick3DState.easeLive
	live.x, live.y, live.t = x, y, clock()
	return math.max(math.clamp(Config.A3DEaseFloor, 0, 100) / 100, y)
end

local function computeStep(dx, dy, dt, p, noRound, bypassDeadzone)
	local C, K = Config, SK[p]
	local dist = sqrt(dx * dx + dy * dy)
	if (not bypassDeadzone and dist <= C[K.Deadzone]) or dist < 0.001 then return nil end

	local mode = C[K.SmoothMode]
	local alpha
	if mode == "Instant" then
		alpha = 1
	elseif mode == "Factor" then
		alpha = C[K.Factor]
	elseif mode == "Constant" then
		alpha = math.min(1, C[K.PixelsPerSecond] * dt / dist)
	else
		local speed = C[K.Speed]
		if p == "Flick" or p == "A3DFlick" or p == "A3DShot" then
			speed = 0.4 + 119.6 * (math.clamp(speed, 1, 100) / 100) ^ 2
		end
		alpha = 1 - math.exp(-speed * dt)
	end

	local profileSmoothness = (p == "Flick" or p == "A3DFlick" or p == "A3DShot") and (C[K.Smoothness] or 0) or 0
	alpha = math.clamp(alpha * (1 - profileSmoothness) * C[K.Strength], 0, 1)
	if p == "A3D" or (p == "" and C.A3DMaster) then alpha *= Flick3DState.easeGain(dist) end

	local alphaX, alphaY = alpha, alpha
	if C[K.SmoothnessEnabled] == true then
		alphaX = math.clamp(alpha * (1 - (C[K.SmoothnessX] or 0)), 0, 1)
		alphaY = math.clamp(alpha * (1 - (C[K.SmoothnessY] or 0)), 0, 1)
	end
	local sx, sy = dx * alphaX, dy * alphaY

	local jitter = C[K.Jitter]
	if jitter > 0 then
		sx += (math.random() * 2 - 1) * jitter
		sy += (math.random() * 2 - 1) * jitter
	end

	local maxStep = C[K.MaxStep]
	if maxStep > 0 then
		local m = sqrt(sx * sx + sy * sy)
		if m > maxStep then
			local k = maxStep / m
			sx *= k
			sy *= k
		end
	end

	if C[K.RoundOutput] and not noRound then
		local r = Rem[p]
		sx += r[1]
		sy += r[2]
		local rx, ry = math.round(sx), math.round(sy)
		r[1], r[2] = sx - rx, sy - ry
		sx, sy = rx, ry
	end

	return sx, sy
end

local Flick = {
	s2D = { lastFrame = -1, id = nil, active = false, start = 0 },
	s3D = { lastFrame = -1, id = nil, active = false, start = 0 },
	keys = {},
}
for _, prefix in ipairs({ "Flick", "A3DFlick", "A3DShot" }) do
	Flick.keys[prefix] = {
		OnSwitch = prefix .. "OnSwitch",
		MinDistance = prefix .. "MinDistance",
		FinishRadius = prefix .. "FinishRadius",
	}
end

function Flick.speedOf(prefix)
	local value = Config[SK[prefix].Speed]
	if prefix == "Flick" or prefix == "A3DFlick" or prefix == "A3DShot" then
		return 0.4 + 119.6 * (math.clamp(value, 1, 100) / 100) ^ 2
	end
	return value
end

function Flick.rate(prefix, dist)
	local C, K = Config, SK[prefix]
	local mode = C[K.SmoothMode]
	local isFlick = prefix == "Flick" or prefix == "A3DFlick" or prefix == "A3DShot"
	local gain = (C[K.Strength] or 1) * (1 - (isFlick and (C[K.Smoothness] or 0) or 0))
	local rate
	if mode == "Instant" then
		rate = 60
	elseif mode == "Factor" then
		rate = -math.log(math.max(0.0001, 1 - math.clamp(C[K.Factor], 0, 0.9999))) * 60
	elseif mode == "Constant" then
		rate = C[K.PixelsPerSecond] / math.max(dist or 1, 1)
	else
		rate = Flick.speedOf(prefix)
	end
	return math.max(0.05, rate * math.max(gain, 0.01))
end

function Flick.autoLimit(prefix, dist)
	local C, K = Config, SK[prefix]
	local finish = math.max(1, C[Flick.keys[prefix].FinishRadius])
	local gain = math.max(0.01, (C[K.Strength] or 1) * (1 - (C[K.Smoothness] or 0)))
	local expected
	if C[K.SmoothMode] == "Constant" then
		expected = math.max(0, dist - finish) / math.max(1, C[K.PixelsPerSecond] * gain)
	else
		expected = math.log(math.max(dist / finish, 1.0001)) / Flick.rate(prefix, dist)
	end
	return math.clamp(expected * 2 + 0.2, 0.25, 4)
end

function Flick.autoBlend(prefix, dist)
	if not prefix then return 0 end
	local track = prefix == "Flick" and "" or "A3D"
	local flickRate = Flick.rate(prefix, dist)
	local trackRate = Flick.rate(track, dist)
	return math.clamp(0.1 * math.abs(math.log(trackRate / flickRate)), 0, 0.4)
end

function Flick.alpha(prefix, dist, dt)
	local C, K = Config, SK[prefix]
	local mode = C[K.SmoothMode]
	local alpha
	if mode == "Instant" then
		alpha = 1
	elseif mode == "Factor" then
		alpha = C[K.Factor]
	elseif mode == "Constant" then
		alpha = math.min(1, C[K.PixelsPerSecond] * dt / math.max(dist, 0.001))
	else
		alpha = 1 - math.exp(-Flick.speedOf(prefix) * dt)
	end
	return math.clamp(alpha * (1 - C[K.Smoothness]) * C[K.Strength], 0, 1)
end

function Flick.axisAlpha(prefix, alpha)
	local C, K = Config, SK[prefix]
	if C[K.SmoothnessEnabled] == true then
		return math.clamp(alpha * (1 - (C[K.SmoothnessX] or 0)), 0, 1), math.clamp(alpha * (1 - (C[K.SmoothnessY] or 0)), 0, 1)
	end
	return alpha, alpha
end

function Flick.update(st, prefix, identity, dist, now)
	local C, K = Config, Flick.keys[prefix]
	local continuing = st.lastFrame == FrameId - 1
	st.lastFrame = FrameId
	st.prefix = prefix
	st.dist = dist
	if not continuing then
		st.id = nil
		st.active = false
		st.blendStart = nil
	end
	if st.id ~= identity then
		local fresh = st.id == nil
		st.id = identity
		st.blendStart = nil
		if fresh or C[K.OnSwitch] then
			if dist >= C[K.MinDistance] and dist > C[K.FinishRadius] then
				st.active = true
				st.start = now
				st.limit = Flick.autoLimit(prefix, dist)
				local r = Rem[prefix]
				r[1], r[2] = 0, 0
			else
				st.active = false
			end
		end
	end
	if not st.active then return false end
	if dist <= C[K.FinishRadius] then
		Flick.stop(st, now)
		return false
	end
	local maxTime = st.limit or 0
	if maxTime > 0 and now - st.start > maxTime then
		Flick.stop(st, now)
		return false
	end
	return true
end

function Flick.stop(st, now)
	if st.active then
		st.active = false
		st.blendStart = now
		st.blend = Flick.autoBlend(st.prefix, st.dist or 0)
	end
end

function Flick.trackWeight(st, prefix, now)
	local start = st.blendStart
	if not start then return 1 end
	local duration = st.blend or 0
	if st.lastFrame ~= FrameId or duration <= 0 then
		st.blendStart = nil
		return 1
	end
	local u = (now - start) / duration
	if u >= 1 then
		st.blendStart = nil
		return 1
	end
	return u * u * (3 - 2 * u)
end

function Flick.blendStep(dx, dy, dt, trackPrefix, flickPrefix, w)
	local fx, fy = computeStep(dx, dy, dt, flickPrefix, true)
	local tx, ty = computeStep(dx, dy, dt, trackPrefix, true)
	if not fx and not tx then return nil end
	local sx = (fx or 0) * (1 - w) + (tx or 0) * w
	local sy = (fy or 0) * (1 - w) + (ty or 0) * w
	if Config[SK[trackPrefix].RoundOutput] or Config[SK[flickPrefix].RoundOutput] then
		local r = Rem[trackPrefix]
		sx += r[1]
		sy += r[2]
		local rx, ry = math.round(sx), math.round(sy)
		r[1], r[2] = sx - rx, sy - ry
		sx, sy = rx, ry
	end
	return sx, sy
end

function Flick3DState.finishFlick3D()
	local fromKey = Flick3DState.source == "key"
	Flick3DState.flick3DPending = false
	Flick3DState.flick3DStarted = 0
	Flick3DState.flick3DTarget = nil
	Flick3DState.source = nil
	Flick3DState.moveFrame = nil
	Flick3DState.waitFrames = 0
	if not fromKey then
		A3DTrackActive = false
		A3DTrackHeld = false
	end
	Flick.s3D.lastFrame = -1
	Flick.s3D.id = nil
	Flick.s3D.active = false
	Flick.s3D.start = 0
	Flick.s3D.blendStart = nil
	Rem.A3D[1], Rem.A3D[2] = 0, 0
	Rem.A3DShot[1], Rem.A3DShot[2] = 0, 0
end

local Dyn = { root = nil, list = {}, index = {}, count = 0, conns = {}, lastSwitch = 0 }

function Dyn.add(obj)
	if obj:IsA("BasePart") and not Dyn.index[obj] then
		Dyn.count += 1
		Dyn.list[Dyn.count] = obj
		Dyn.index[obj] = Dyn.count
	end
end

function Dyn.remove(obj)
	local i = Dyn.index[obj]
	if not i then return end
	local n = Dyn.count
	local last = Dyn.list[n]
	if last and i ~= n then
		Dyn.list[i] = last
		Dyn.index[last] = i
	end
	Dyn.list[n] = nil
	Dyn.index[obj] = nil
	Dyn.count = n - 1
end

function Dyn.clear()
	for _, c in ipairs(Dyn.conns) do
		if c.Connected then c:Disconnect() end
	end
	table.clear(Dyn.conns)
	table.clear(Dyn.list)
	table.clear(Dyn.index)
	Dyn.count = 0
	Dyn.root = nil
end

function Dyn.setRoot(root)
	Dyn.clear()
	Dyn.root = root
	for _, d in ipairs(root:GetDescendants()) do Dyn.add(d) end
	Dyn.conns[1] = root.DescendantAdded:Connect(Dyn.add)
	Dyn.conns[2] = root.DescendantRemoving:Connect(Dyn.remove)
end

local TList, TCount, TRec = {}, 0, {}

local H2D = {
	sigs = {}, count = 0,
	members = {},
	classes = {},
	pend = {}, pendIndex = {}, pendCount = 0, pendCursor = 1,
	pendDeadline = {},
	sweepCursor = 1,
	seedJobs = {}, seedCursor = 1, seedBudget = 24,
	byClass = {},
	conns = {},
	fix = {},
	area = {},
	maxFamilies = 8,
	mode = nil, depth = nil,
	nameKeys = {}, nameKeyCount = 0,
	minScore = { Strict = 0.85, Balanced = 0.62 },
	listCap = 48,
	warned = false,
	Collection = game:GetService("CollectionService"),
	playerGui = nil,
	coreGui = game:GetService("CoreGui"),
	order = {},
	under = {},
	seen = {},
	stat = {},
	visualQueue = {}, visualHead = 1, visualTail = 0, visualBudget = 6,
	lastMsg = nil,
	scan = {}, scanN = 0,
	cand = {}, candN = 0,
	young = {}, youngN = 0,
	nameCursor = 1,
	nmMode = nil, nmName = nil,
	job = nil,
}

H2D.randPts = setmetatable({}, { __mode = "k" })

H2D.rng = Random.new()
function H2D.randomPolar(spread)
	local rng = H2D.rng
	local s = math.clamp((spread or 100) / 100, 0, 1)
	local power = 0.5 / math.max(0.05, s)
	return rng:NextNumber() * math.pi * 2, rng:NextNumber() ^ power
end

function H2D.resolvePlayerGui()
	local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
	if not pg then
		local candidate = LocalPlayer:FindFirstChild("PlayerGui")
		if candidate and candidate:IsA("PlayerGui") then pg = candidate end
	end
	if pg and pg:IsA("PlayerGui") then
		if H2D.playerGui ~= pg then
			H2D.playerGui = pg
		end
		return pg
	end
	local cached = H2D.playerGui
	if cached and cached:IsA("PlayerGui") then return cached end
	return nil
end

local function addTarget(obj, knownAncestors, knownKinds)
	if TRec[obj] then return end
	TCount += 1
	local className = obj.ClassName
	local rec = { obj = obj, idx = TCount, className = className, vDirty = true, vN = 0 }

	local ancestors = knownAncestors
	local pg = H2D.playerGui
	if not ancestors then
		ancestors = {}
		local node = obj.Parent
		while node and node ~= pg do
			ancestors[#ancestors + 1] = node
			node = node.Parent
		end
	end
	rec.ancestors = ancestors
	rec.root = pg

	local akind = knownKinds
	if not akind then
		akind = {}
		for i = 1, #ancestors do
			local a = ancestors[i]
			if a:IsA("CanvasGroup") then
				akind[i] = 2
			elseif a:IsA("GuiObject") then
				akind[i] = 1
			elseif a:IsA("LayerCollector") then
				akind[i] = 3
			else
				akind[i] = 0
			end
		end
	end
	rec.akind = akind

	if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
		rec.okind = 1
	elseif obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
		rec.okind = 2
	elseif obj:IsA("ViewportFrame") or obj:IsA("VideoFrame") then
		rec.okind = 3
	else
		rec.okind = 0
	end
	rec.isCanvas = obj:IsA("CanvasGroup")
	rec.isButton = obj:IsA("GuiButton")
	rec.ownStroke = obj:FindFirstChildOfClass("UIStroke")
	TList[TCount] = rec
	TRec[obj] = rec

	local bucket = H2D.byClass[className]
	if not bucket then
		bucket = { list = {}, count = 0, live = 0 }
		H2D.byClass[className] = bucket
	end
	bucket.count += 1
	bucket.live += 1
	bucket.list[bucket.count] = rec
	rec.classBucket = bucket
	rec.classBucketIndex = bucket.count
	H2D.evalName(rec)
end

local function removeTarget(obj)
	local rec = TRec[obj]
	if not rec then return end
	TRec[obj] = nil
	if rec.cA then
		rec.cA:Disconnect()
		rec.cB:Disconnect()
	end
	if rec.candIdx then H2D.candRemove(rec) end

	local bucket = rec.classBucket
	if bucket and bucket.list[rec.classBucketIndex] == rec then
		bucket.list[rec.classBucketIndex] = nil
		bucket.live -= 1
		if bucket.live <= 0 and H2D.byClass[rec.className] == bucket then
			H2D.byClass[rec.className] = nil
		end
	end

	local last = TList[TCount]
	TList[rec.idx] = last
	if last then last.idx = rec.idx end
	TList[TCount] = nil
	TCount -= 1
end

local matchCache, matchCount = {}, 0
local matchMode, matchName = nil, nil

local function nameMatches(name)
	if matchMode ~= Config.NameMatch or matchName ~= Config.TargetName then
		matchMode, matchName = Config.NameMatch, Config.TargetName
		matchCache, matchCount = {}, 0
	end
	local r = matchCache[name]
	if r == nil then
		if matchMode == "Any" then
			r = true
		elseif matchMode == "Contains" then
			r = string.find(string.lower(name), string.lower(matchName), 1, true) ~= nil
		else
			r = name == matchName
		end
		if matchCount >= 512 then
			matchCache, matchCount = {}, 0
		end
		matchCache[name] = r
		matchCount += 1
	end
	return r
end

local function chainVisible(p)
	while p do
		if p:IsA("GuiObject") then
			if not p.Visible then return false end
		elseif p:IsA("LayerCollector") then
			return p.Enabled
		end
		p = p.Parent
	end
	return true
end

local function classify(o)
	if o:IsA("GuiObject") then
		if o:IsA("ImageLabel") or o:IsA("ImageButton") then return 2 end
		if o:IsA("TextLabel") or o:IsA("TextButton") or o:IsA("TextBox") then return 3 end
		return 1
	elseif o:IsA("UIStroke") then
		return 4
	end
	return nil
end

local function rebuildVisuals(rec)
	local obj = rec.obj
	local inst, kind = rec.vInst, rec.vKind
	if not inst then

		inst, kind = {}, {}
		rec.vInst, rec.vKind = inst, kind
	else
		table.clear(inst)
		table.clear(kind)
	end

	local n = 0
	local k = classify(obj)
	if k then
		n += 1
		inst[n], kind[n] = obj, k
	end
	for _, d in ipairs(obj:GetDescendants()) do
		k = classify(d)
		if k then
			n += 1
			inst[n], kind[n] = d, k
		end
	end
	rec.vN = n
	rec.vDirty = false
end

local function visualTransparency(rec, now)

	if now and rec.vtAt and now - rec.vtAt < 0.012 and not rec.vDirty then
		return rec.vt
	end
	if rec.vDirty then

		if not rec.vQueued then
			rec.vQueued = true
			local q = H2D.visualQueue
			H2D.visualTail += 1
			q[H2D.visualTail] = rec
		end
		return nil
	end
	local inst, kind = rec.vInst, rec.vKind
	local best = 1
	for i = 1, rec.vN do
		local o, k = inst[i], kind[i]
		if k == 4 then
			local t = o.Transparency
			if t < best then best = t end
		else
			local t = o.BackgroundTransparency
			if t < best then best = t end
			if k == 2 then
				t = o.ImageTransparency
				if t < best then best = t end
			elseif k == 3 then
				t = o.TextTransparency
				if t < best then best = t end
			end
		end
	end
	if now then rec.vt, rec.vtAt = best, now end
	return best
end

function H2D.processVisualQueue()
	local q, head, tail = H2D.visualQueue, H2D.visualHead, H2D.visualTail
	local budget = H2D.visualBudget
	while budget > 0 and head <= tail do
		local rec = q[head]
		q[head] = nil
		head += 1
		budget -= 1
		if rec then
			rec.vQueued = false
			if TRec[rec.obj] == rec and rec.vDirty then rebuildVisuals(rec) end
		end
	end
	if head > tail then
		table.clear(q)
		H2D.visualHead, H2D.visualTail = 1, 0
	else
		H2D.visualHead = head
	end
end

local Pool, PoolUsed = {}, 0
local gCurC = nil

function H2D.dynamicsOk(rec, now, ax, ay, aw, ah)
	local gap = rec.dynAt
	rec.dynAt = now
	if not gap or now - gap > 0.25 then
		rec.sAt = now
		rec.sX, rec.sY, rec.sW, rec.sH, rec.sT = ax, ay, aw, ah, nil
	end
	local t = visualTransparency(rec, now)

	if t ~= nil and Config.IgnoreFading and t >= Config.FadeThreshold then
		rec.sAt = now
		return false
	end
	if Config.IgnoreStale then
		local changed = abs(ax - rec.sX) > 0.5 or abs(ay - rec.sY) > 0.5
			or abs(aw - rec.sW) > 0.5 or abs(ah - rec.sH) > 0.5
		if t ~= nil then
			if rec.sT and abs(t - rec.sT) > 0.01 then changed = true end
			rec.sT = t
		end
		if changed then
			rec.sX, rec.sY, rec.sW, rec.sH = ax, ay, aw, ah
			rec.sAt = now
		elseif now - rec.sAt > Config.StaleTime then
			return false
		end
	end
	return true
end

local function gather()

	local cx, cy = frameCursor()

	local needCenter = H2D.prio.hasCenter(Config.Priority)
	local originIsCenter = Config.FOVOrigin == "ScreenCenter"
	local centerX, centerY = 0, 0
	if needCenter or originIsCenter then
		local vs = Camera.ViewportSize
		centerX, centerY = vs.X / 2, vs.Y / 2
	end
	local originX, originY = cx, cy
	if originIsCenter then originX, originY = centerX, centerY end

	local fovR = Config.FOVRadius
	local fovR2 = fovR * fovR
	local minSize, maxSize = Config.MinSize, Config.MaxSize
	local maxDist = Config.MaxDistance
	local offX, offY = Config.AimOffsetX, Config.AimOffsetY

	local famOn = H2D.count > 0
	local famOnly = famOn and Config.HitboxOnly
	local selectedPoint = Config.HitboxAimPoint == "Selected Point"
	local randomPoint = Config.HitboxAimPoint == "Random Point"
	local autoInset = Config.AutoInset
	local manualInsetY = Config.ManualInsetY
	local guiInset = GuiService:GetGuiInset()
	local insetX, insetY = guiInset.X, guiInset.Y

	local areaOn = Config.AimMaster and Config.HitboxSelection and Config.HitboxArea
	local areaCircle, areaHW, areaHH = false, 0, 0
	if areaOn then
		areaCircle = Config.HitboxShape == "Circle"
		areaHW = Config.HitboxWidth * 0.5
		areaHH = areaCircle and areaHW or Config.HitboxHeight * 0.5
	end

	local n = 0
	gCurC = nil
	local dynOn = Config.IgnoreFading or Config.IgnoreStale
	local dynNow = dynOn and clock() or 0

	local scanList, scanCount
	if famOnly then
		scanList, scanCount = H2D.scanMembers()
	else
		H2D.candStep()
		scanList, scanCount = H2D.cand, H2D.candN
	end
	for i = 1, scanCount do
		local rec = scanList[i]
		local obj = rec.obj
		local sig = rec.sig
		if (sig or (not famOnly and nameMatches(obj.Name))) and H2D.cachedVisible(rec) then
			local asz = obj.AbsoluteSize
			local aw, ah = asz.X, asz.Y
			local size = aw > ah and aw or ah
			if size > minSize and (maxSize <= 0 or size <= maxSize) then
				local apos = obj.AbsolutePosition
				local ax, ay = apos.X, apos.Y
				if not dynOn or H2D.dynamicsOk(rec, dynNow, ax, ay, aw, ah) then
					local bx, by
					if randomPoint then
						local r = H2D.randPts[obj]
						if not r then
							local angle, ratio = H2D.randomPolar(Config.RandomSpread)
							r = { angle, ratio }
							H2D.randPts[obj] = r
						end
						local k = math.clamp(Config.RandomPrecision, 0, 100) / 100 * r[2]
						bx, by = ax + aw / 2 + math.cos(r[1]) * aw * 0.5 * k, ay + ah / 2 + math.sin(r[1]) * ah * 0.5 * k
					elseif selectedPoint and sig and sig.relX then
						bx, by = ax + aw * sig.relX, ay + ah * sig.relY
					else
						bx, by = ax + aw / 2, ay + ah / 2
					end

					local dX, dY = 0, 0
					if autoInset then

						dX, dY = insetX, insetY
					else
						dY = manualInsetY
					end

					local x = bx + offX + dX
					local y = by + offY + dY

					local ddx, ddy = x - cx, y - cy
					local dCursor = sqrt(ddx * ddx + ddy * ddy)
					if maxDist <= 0 or dCursor <= maxDist then
						n += 1
						local c = Pool[n]
						if not c then
							c = {}
							Pool[n] = c
						end
						c.obj = obj
						c.x = x
						c.y = y
						c.left = ax + dX
						c.top = ay + dY
						c.width = aw
						c.height = ah
						c.size = size
						c.dCursor = dCursor
						if needCenter then
							local ex, ey = x - centerX, y - centerY
							c.dCenter = sqrt(ex * ex + ey * ey)
						end
						if areaOn then
							c.inFOV = H2D.areaHit(ax + dX, ay + dY, aw, ah, obj.AbsoluteRotation, cx, cy, areaCircle, areaHW, areaHH)
						else
							local ox, oy = x - originX, y - originY
							c.inFOV = ox * ox + oy * oy <= fovR2
						end
						if obj == Current then gCurC = c end
					end
				end
			end
		end
	end

	for i = n + 1, PoolUsed do
		Pool[i].obj = nil
	end
	PoolUsed = n

	return n, cx, cy, 0, 0
end

H2D.prio = {
	modes = { Closest = 1, Smallest = 2, Largest = 3, ScreenCenter = 4 },
	cache = {},
	range = {
		["2D"] = { frame = -1, cur = {}, nxt = {} },
		["3D"] = { frame = -1, cur = {}, nxt = {} },
	},
}

function H2D.prio.list(text)
	local prio = H2D.prio
	local cached = prio.cache[text]
	if cached then return cached end
	local list, seen = {}, {}
	for name in string.gmatch(tostring(text or ""), "[^,]+") do
		local mode = prio.modes[name]
		if mode and not seen[mode] then
			seen[mode] = true
			list[#list + 1] = mode
		end
	end
	if #list == 0 then list[1] = 1 end
	prio.cache[text] = list
	return list
end

H2D.prio.meta = {
	__index = function(_, key)
		if type(key) ~= "string" then return nil end
		local list = H2D.prio.list(key)
		if #list > 1 then return 5 end
		if list[1] ~= 1 then return list[1] end
		return nil
	end,
}

function H2D.prio.value(c, mode)
	if mode == 1 then return c.dCursor or 0 end
	if mode == 4 then return c.dCenter or 0 end
	local size = math.log(math.max(c.size or 0, 0.001))
	if mode == 3 then return -size end
	return size
end

function H2D.prio.score(c, side, text)
	local prio = H2D.prio
	local list = prio.list(text)
	local range = prio.range[side]
	if range.frame ~= FrameId then
		range.frame = FrameId
		local old = range.cur
		range.cur = range.nxt
		table.clear(old)
		range.nxt = old
	end
	local cur, nxt = range.cur, range.nxt
	local total = 0
	for k = 1, #list do
		local mode = list[k]
		local value = prio.value(c, mode)
		local lo, hi = mode * 2 - 1, mode * 2
		if not nxt[lo] or value < nxt[lo] then nxt[lo] = value end
		if not nxt[hi] or value > nxt[hi] then nxt[hi] = value end
		local minimum = math.min(cur[lo] or nxt[lo], nxt[lo])
		local maximum = math.max(cur[hi] or nxt[hi], nxt[hi])
		local span = maximum - minimum
		local normalized = span > 0.000001 and math.clamp((value - minimum) / span, 0, 1) or 0
		total += (1 - 0.15 * (k - 1)) * normalized
	end
	return total
end

function H2D.prio.hasCenter(text)
	return string.find(tostring(text or ""), "ScreenCenter", 1, true) ~= nil
end

local PRIORITY = setmetatable({ Smallest = 2, Largest = 3, ScreenCenter = 4 }, H2D.prio.meta)

local function selectMin(n, mode, onlyFOV)
	local best, bestScore = nil, math.huge
	for i = 1, n do
		local c = Pool[i]
		if not onlyFOV or c.inFOV then
			local s
			if mode == 2 then
				s = c.size
			elseif mode == 3 then
				s = -c.size
			elseif mode == 4 then
				s = c.dCenter
			elseif mode == 5 then
				s = H2D.prio.score(c, "2D", Config.Priority)
			else
				s = c.dCursor
			end
			if s < bestScore then
				best, bestScore = c, s
			end
		end
	end
	return best
end

local function pickTarget()
	local n, cx, cy, ix, iy = gather()
	LastCount = n
	local best

	local areaOn = Config.AimMaster and Config.HitboxSelection and Config.HitboxArea
	if areaOn then

		best = selectMin(n, 1, true)
	else
		best = selectMin(n, PRIORITY[Config.Priority] or 1, true)
		if not best and not Config.OnlyInFOV then
			best = selectMin(n, 1, false)
		end
	end

	local cur = gCurC
	if Current and cur then
		local eligible
		if areaOn then
			eligible = cur.inFOV
		else
			eligible = not Config.OnlyInFOV or cur.inFOV
		end
		if eligible then
			if Config.Sticky then

				best = cur
			elseif Config.SwitchThreshold > 0 and best and best.obj ~= cur.obj
				and best.dCursor + Config.SwitchThreshold > cur.dCursor then
				best = cur
			end
		end
	end

	return best, cx, cy, ix, iy
end

local Theme = {
	Window = Color3.fromRGB(87, 88, 95),
	Title = Color3.fromRGB(12, 13, 17),
	Panel = Color3.fromRGB(20, 20, 20),
	Elem = Color3.fromRGB(17, 17, 17),
	Accent = Color3.fromRGB(122, 132, 145),
	Off = Color3.fromRGB(78, 38, 40),
	Warn = Color3.fromRGB(92, 72, 34),
	Text = Color3.fromRGB(210, 210, 210),
	Sub = Color3.fromRGB(161, 161, 166),
	Body = Color3.fromRGB(20, 20, 22),
	Border = Color3.fromRGB(51, 51, 53),
	Section = Color3.fromRGB(154, 157, 174),
	TabBorder = Color3.fromRGB(43, 43, 45),
	TabOn = Color3.fromRGB(17, 17, 17),
	TabOff = Color3.fromRGB(16, 16, 16),
	TabOnText = Color3.fromRGB(161, 161, 166),
	TabOffText = Color3.fromRGB(210, 210, 210),
	Hover = Color3.fromRGB(96, 96, 102),
	TitleText = Color3.fromRGB(200, 198, 197),
	SliderTop = Color3.fromRGB(153, 160, 169),
	SliderBottom = Color3.fromRGB(78, 80, 87),
	Well = Color3.fromRGB(13, 13, 13),
	FrameLine = Color3.fromRGB(36, 36, 38),
	WellLine = Color3.fromRGB(42, 42, 44),
	SectionShade = Color3.fromRGB(70, 74, 85),
	KeyEmpty = Color3.fromRGB(82, 82, 84),
	Corner = UDim.new(0, 0),
	Round = UDim.new(0, 4),
	Font = Enum.Font.SourceSans,
	FontDelta = 0,
	MinHeight = 28,
	chrome = {},
}

function Theme.label(l, size, color)
	l.Font = Theme.Font
	l.TextSize = (size or 15) + Theme.FontDelta
	l.TextColor3 = color or Theme.Text
	l.TextStrokeColor3 = Color3.new(0, 0, 0)
	l.TextStrokeTransparency = 0.3
end

function Theme.border(inst, color, thickness)
	local st = Instance.new("UIStroke")
	st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
	st.Color = color or Theme.Border
	st.Thickness = thickness or 1
	st.Parent = inst
	return st
end

function Theme.closeDD()
	local d = Theme.dd
	if not d then return end
	Theme.dd = nil
	if d.conn then d.conn:Disconnect() end
	if d.positionConn then d.positionConn:Disconnect() end
	if d.popup then d.popup:Destroy() end
	if d.catcher then d.catcher:Destroy() end
	if d.arrow then d.arrow.Text = "+" end
end

function Theme.tab(btn)
	btn.BorderSizePixel = 0
	btn.AutoButtonColor = false
	btn.Selectable = false
	Theme.label(btn, 15, Theme.TabOffText)
	btn.BackgroundColor3 = Theme.TabOff
	Theme.border(btn, Theme.TabBorder)
end

function Theme.paintTab(btn, selected)
	btn.BackgroundColor3 = selected and Theme.TabOn or Theme.TabOff
	btn.TextColor3 = selected and Theme.TabOnText or Theme.TabOffText
	local seam = btn:FindFirstChild("Seam")
	if seam then seam.Visible = selected end
	local mark = btn:FindFirstChild("Mark")
	if mark then mark.Visible = selected end
	local inner = btn:FindFirstChild("Inner")
	if inner then
		btn:SetAttribute("Selected", selected)
		local hover = btn:GetAttribute("Hover") == true
		local ink = selected and Theme.Text or (hover and Theme.TabOffText or Theme.Sub)
		btn.BackgroundColor3 = selected and Theme.TabOn or (hover and Theme.Elem or Theme.TabOff)
		local label = inner:FindFirstChild("Label")
		if label then label.TextColor3 = ink end
		local icon = inner:FindFirstChild("Icon")
		if icon then
			for _, d in ipairs(icon:GetDescendants()) do
				if d:IsA("UIStroke") then d.Color = ink
				elseif d:IsA("Frame") and d.BackgroundTransparency < 1 then d.BackgroundColor3 = ink end
			end
		end
		local cap = btn:FindFirstChild("Cap")
		if cap then
			local was = cap.Visible
			cap.Visible = selected
			if selected and not was and not Theme.snap and Theme.animOn("UIAnimCategory") then
				cap.Size = UDim2.new(0, 0, 0, 2)
				Theme.tween(cap, 0.3, { Size = UDim2.new(1, -8, 0, 2) })
			end
		end
		local stroke = btn:FindFirstChildOfClass("UIStroke")
		if stroke then stroke.Color = selected and Theme.Border or (hover and Theme.Hover or Theme.TabBorder) end
	end
end

function Theme.tabIcon(parent, name)
	local icon = Instance.new("Frame")
	icon.Name = "Icon"
	icon.Size = UDim2.fromOffset(11, 11)
	icon.BackgroundTransparency = 1
	icon.LayoutOrder = 1
	icon.Parent = parent
	local function box(x, y, w, h, round)
		local f = Instance.new("Frame")
		f.Position = UDim2.fromOffset(x, y)
		f.Size = UDim2.fromOffset(w, h)
		f.BorderSizePixel = 0
		f.Parent = icon
		if round then Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0) end
		return f
	end
	local function ring(x, y, w, h, round)
		local f = Instance.new("Frame")
		f.Position = UDim2.fromOffset(x, y)
		f.Size = UDim2.fromOffset(w, h)
		f.BackgroundTransparency = 1
		f.Parent = icon
		if round then Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0) end
		local st = Instance.new("UIStroke")
		st.Thickness = 1
		st.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
		st.Parent = f
		return f
	end
	if name == "Aim" then
		ring(2, 2, 7, 7, true)
		box(5, 0, 1, 2); box(5, 9, 1, 2); box(0, 5, 2, 1); box(9, 5, 2, 1)
		box(5, 5, 1, 1)
	elseif name == "Visuals" then
		box(0, 0, 3, 1); box(0, 0, 1, 3); box(8, 0, 3, 1); box(10, 0, 1, 3)
		box(0, 10, 3, 1); box(0, 8, 1, 3); box(8, 10, 3, 1); box(10, 8, 1, 3)
		box(4, 3, 3, 3, true); box(4, 6, 3, 3)
	elseif name == "Misc" then
		box(0, 0, 4, 4); box(7, 0, 4, 4); box(0, 7, 4, 4); box(7, 7, 4, 4)
	else
		box(0, 1, 11, 1); box(0, 5, 11, 1); box(0, 9, 11, 1)
		box(7, 0, 2, 3); box(2, 4, 2, 3); box(5, 8, 2, 3)
	end
	return icon
end

function Theme.paintCheck(box, fill, on)
	box.BackgroundColor3 = Theme.Border
	local was = fill:GetAttribute("CheckOn")
	fill:SetAttribute("CheckOn", on)
	if was == nil then
		fill:SetAttribute("BaseSize", fill.Size)
		fill:SetAttribute("BasePos", fill.Position)
	end
	fill.BackgroundColor3 = on and Color3.new(1, 1, 1) or Theme.Elem
	local gradient = fill:FindFirstChild("CheckGradient")
	if on and not gradient then
		gradient = Instance.new("UIGradient")
		gradient.Name = "CheckGradient"
		gradient.Rotation = 90
		gradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Theme.SliderTop),
			ColorSequenceKeypoint.new(0.5, Theme.Accent),
			ColorSequenceKeypoint.new(1, Theme.SliderBottom),
		})
		gradient.Parent = fill
	end
	if gradient then gradient.Enabled = on end
	if was ~= nil and was ~= on and not Theme.snap and Theme.animOn("UIAnimToggle") then
		local size, pos = fill:GetAttribute("BaseSize"), fill:GetAttribute("BasePos")
		if typeof(size) == "UDim2" and typeof(pos) == "UDim2" then
			if on then
				fill.Position = pos
				fill.Size = UDim2.fromOffset(0, size.Y.Offset)
				Theme.tween(fill, 0.22, { Size = size }, Enum.EasingStyle.Quart)
			else
				fill.Size, fill.Position = size, pos
				fill.BackgroundColor3 = Theme.Sub
				Theme.tween(fill, 0.2, { BackgroundColor3 = Theme.Elem }, Enum.EasingStyle.Quad)
			end
		end
	end
end

Theme.instTag = "HGInstance"
Theme.killTag = "HGUnload"
Theme.rng = Random.new()
Theme.runId = tostring(Theme.rng:NextInteger(1, 2 ^ 30)) .. "_" .. tostring(math.floor(os.clock() * 1000))
Theme.nameChars = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789"
Theme.legacyNames = { Logic = true, LogicVisuals2D = true, Hydrogen = true, AimAssistUI = true, HydrogenVisuals2D = true }
Theme.promptTag = "HGPrompt"

function Theme.randomName()
	local chars, rng = Theme.nameChars, Theme.rng
	local n = #chars
	local out = table.create(30)
	for i = 1, 30 do
		local k = rng:NextInteger(1, n)
		out[i] = string.sub(chars, k, k)
	end
	return table.concat(out)
end

function Theme.findOtherInstances()
	local found = {}
	for _, child in ipairs(Gui:GetChildren()) do
		if child:IsA("ScreenGui") then
			local tag = child:GetAttribute(Theme.instTag)
			if (tag ~= nil and tag ~= Theme.runId) or Theme.legacyNames[child.Name] then
				found[#found + 1] = child
			end
		end
	end
	return found
end

function Theme.askReplace()

	for _, child in ipairs(Gui:GetChildren()) do
		if child:IsA("ScreenGui") and child:GetAttribute(Theme.promptTag) ~= nil then child:Destroy() end
	end
	local prompt = Instance.new("ScreenGui")
	prompt:SetAttribute(Theme.promptTag, Theme.runId)
	prompt.Name = Theme.randomName()
	prompt.ResetOnSpawn = false
	prompt.IgnoreGuiInset = true
	prompt.DisplayOrder = 1000
	prompt.ZIndexBehavior = Enum.ZIndexBehavior.Global
	local frame = Instance.new("Frame")
	frame.AnchorPoint = Vector2.new(0.5, 0.5)
	frame.Position = UDim2.fromScale(0.5, 0.5)
	frame.Size = UDim2.fromOffset(320, 118)
	frame.BackgroundColor3 = Theme.Body
	frame.BorderSizePixel = 0
	frame.Active = true
	frame.Parent = prompt
	Theme.border(frame, Theme.Accent)
	local title = Instance.new("TextLabel")
	title.Position = UDim2.fromOffset(12, 8)
	title.Size = UDim2.new(1, -24, 0, 20)
	title.BackgroundTransparency = 1
	title.Text = "Logic is already running"
	Theme.label(title, 17, Theme.Accent)
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Parent = frame
	local body = Instance.new("TextLabel")
	body.Position = UDim2.fromOffset(12, 30)
	body.Size = UDim2.new(1, -24, 0, 40)
	body.BackgroundTransparency = 1
	body.Text = "Do you want to replace the previous GUI with this one, or cancel?"
	Theme.label(body, 15, Theme.Text)
	body.TextWrapped = true
	body.TextXAlignment = Enum.TextXAlignment.Left
	body.TextYAlignment = Enum.TextYAlignment.Top
	body.Parent = frame
	local answer = nil
	local function button(text, x, color, value)
		local b = Instance.new("TextButton")
		b.Position = UDim2.new(0, x, 1, -34)
		b.Size = UDim2.new(0.5, -18, 0, 24)
		b.BackgroundColor3 = color
		b.BorderSizePixel = 0
		b.AutoButtonColor = true
		b.Text = text
		Theme.label(b, 15, Theme.Text)
		b.Parent = frame
		Theme.border(b, Theme.Border)
		b.MouseButton1Click:Connect(function() answer = value end)
		return b
	end
	local replaceButton = button("Replace", 12, Theme.Accent, true)
	button("Cancel", 0, Theme.Elem, false).Position = UDim2.new(0.5, 6, 1, -34)
	replaceButton.TextColor3 = Color3.new(1, 1, 1)
	prompt.Parent = Gui
	while answer == nil do
		if not prompt.Parent then answer = false break end
		prompt.Name = Theme.randomName()
		task.wait(0.1)
	end

	if answer and not prompt.Parent then answer = false end
	prompt:Destroy()
	return answer
end

function Theme.singleInstance()
	if #Theme.findOtherInstances() == 0 then return true end
	if not Theme.askReplace() then return false end
	local others = Theme.findOtherInstances()
	for _, g in ipairs(others) do
		pcall(function() g:SetAttribute(Theme.killTag, true) end)
	end

	local deadline = os.clock() + 1
	while os.clock() < deadline do
		local alive = false
		for _, g in ipairs(others) do
			if g.Parent then alive = true break end
		end
		if not alive then break end
		task.wait(0.05)
	end

	for _, g in ipairs(others) do
		if g.Parent then g:Destroy() end
	end
	return true
end

if not Theme.singleInstance() then return end

local Screen = Instance.new("ScreenGui")
Screen.Name = Theme.randomName()
Screen:SetAttribute(Theme.instTag, Theme.runId)
Screen.ResetOnSpawn = false
Screen.IgnoreGuiInset = true
Screen.DisplayOrder = 100
Screen.ZIndexBehavior = Enum.ZIndexBehavior.Global
Screen.Parent = Gui

do
	local function copyTree(from, to)
		local okList, entries = pcall(listfiles, from)
		if not okList or type(entries) ~= "table" then return end
		pcall(makefolder, to)
		for _, entry in ipairs(entries) do
			local name = tostring(entry):match("[^/\\]+$")
			if name then
				local target = to .. "/" .. name
				local okDir, isDir = pcall(isfolder, entry)
				if okDir and isDir == true then
					copyTree(entry, target)
				else
					local okRead, data = pcall(readfile, entry)
					if okRead and type(data) == "string" then pcall(writefile, target, data) end
				end
			end
		end
	end
	if type(isfolder) == "function" and type(listfiles) == "function" and type(readfile) == "function"
		and type(writefile) == "function" and type(makefolder) == "function" then
		local okNew, hasNew = pcall(isfolder, "Logic")
		local okOld, hasOld = pcall(isfolder, "Hydrogen")
		if okNew and hasNew ~= true and okOld and hasOld == true then
			copyTree("Hydrogen", "Logic")
		end
	end
end

Theme.globalKeys = {
	CPUMode = true, UILayout = true, UIAnim = true, UIAnimSpeed = true, UIAnimLogin = true, UIAnimLoading = true,
	UIAnimWindow = true, UIAnimMinimize = true, UIAnimMenu = true, UIAnimNotify = true,
}
Theme.animSpeeds = { Fast = 0.6, Normal = 1, Relaxed = 1.5 }
Theme.prefsPath = "Logic/Interface.json"
Theme.boot = { pending = false, hold = true, queue = {} }
Theme.animState = setmetatable({}, { __mode = "k" })
Theme.fillTargets = setmetatable({}, { __mode = "k" })
Theme.fillTweens = setmetatable({}, { __mode = "k" })

function Theme.animOn(key)
	if Config.UIAnim == false then return false end
	return key == nil or Config[key] ~= false
end

function Theme.animTime(t)
	return t * (Theme.animSpeeds[Config.UIAnimSpeed] or 1)
end

function Theme.tween(obj, t, props, style, direction)
	local tw = TweenService:Create(obj, TweenInfo.new(Theme.animTime(t), style or Enum.EasingStyle.Quint,
		direction or Enum.EasingDirection.Out), props)
	tw:Play()
	return tw
end

function Theme.prefsLoad()
	if type(readfile) ~= "function" then return end
	local ok, raw = pcall(readfile, Theme.prefsPath)
	if not ok or type(raw) ~= "string" then return end
	local okJson, data = pcall(function() return game:GetService("HttpService"):JSONDecode(raw) end)
	if not okJson or type(data) ~= "table" then return end
	if type(data.values) == "table" then
		for k, v in pairs(data.values) do
			if Theme.globalKeys[k] and Defaults[k] ~= nil and type(v) == type(Defaults[k]) then Config[k] = v end
		end
	end
	if not Perf.Profiles[Config.CPUMode] then Config.CPUMode = "Auto" end
	if not Theme.animSpeeds[Config.UIAnimSpeed] then Config.UIAnimSpeed = "Normal" end
	if Config.UILayout ~= "List" then Config.UILayout = "Frames" end
	Theme.prefsLast = raw
end

function Theme.prefsSave()
	if type(writefile) ~= "function" or Auth.wipe then return end
	local values = {}
	for k in pairs(Theme.globalKeys) do values[k] = Config[k] end
	local ok, raw = pcall(function()
		return game:GetService("HttpService"):JSONEncode({ values = values })
	end)
	if not ok or raw == Theme.prefsLast then return end
	Theme.prefsLast = raw
	pcall(makefolder, "Logic")
	pcall(writefile, Theme.prefsPath, raw)
end

function Theme.animCancel(target)
	local st = Theme.animState[target]
	if not st then return end
	Theme.animState[target] = nil
	for _, tw in ipairs(st.tweens) do tw:Cancel() end
	st.finish(true)
end

function Theme.clipWrap(target)
	local holder = target.Parent
	if not holder or not holder:IsA("GuiBase2d") then return nil end
	local tp, ts = target.AbsolutePosition, target.AbsoluteSize
	local x0, y0, x1, y1 = tp.X - 2, tp.Y - 2, tp.X + ts.X + 2, tp.Y + ts.Y + 2
	for _, child in ipairs(target:GetChildren()) do
		if child:IsA("GuiObject") and child.Visible then
			local cp, cs = child.AbsolutePosition, child.AbsoluteSize
			x0, y0 = math.min(x0, cp.X), math.min(y0, cp.Y)
			x1, y1 = math.max(x1, cp.X + cs.X), math.max(y1, cp.Y + cs.Y)
		end
	end
	local origin = holder.AbsolutePosition
	local W, H = math.floor(x1 - x0 + 0.5), math.floor(y1 - y0 + 0.5)
	local center = UDim2.fromOffset((x0 + x1) / 2 - origin.X, (y0 + y1) / 2 - origin.Y)
	local clip = Instance.new("Frame")
	clip.Name = "Shutter"
	clip.BackgroundTransparency = 1
	clip.BorderSizePixel = 0
	clip.ClipsDescendants = true
	clip.Active = false
	clip.AnchorPoint = Vector2.new(0.5, 0.5)
	clip.Position = center
	clip.Size = UDim2.fromOffset(W, H)
	clip.ZIndex = target.ZIndex
	clip.Parent = holder
	local inner = Instance.new("Frame")
	inner.BackgroundTransparency = 1
	inner.BorderSizePixel = 0
	inner.Active = false
	inner.AnchorPoint = Vector2.new(0.5, 0.5)
	inner.Position = UDim2.fromScale(0.5, 0.5)
	inner.Size = UDim2.fromOffset(W, H)
	inner.ZIndex = target.ZIndex
	inner.Parent = clip
	local savedPos, savedAnchor = target.Position, target.AnchorPoint
	target.AnchorPoint = Vector2.new(0, 0)
	target.Position = UDim2.fromOffset(tp.X - x0, tp.Y - y0)
	target.Parent = inner
	local lines = {}
	for i = 1, 2 do
		local line = Instance.new("Frame")
		line.Name = "ShutterLine"
		line.AnchorPoint = Vector2.new(0.5, 0.5)
		line.Position = center
		line.Size = UDim2.fromOffset(0, 1)
		line.BackgroundColor3 = Color3.new(1, 1, 1)
		line.BackgroundTransparency = 1
		line.BorderSizePixel = 0
		line.Active = false
		line.ZIndex = 400
		line.Parent = holder
		local gradient = Instance.new("UIGradient")
		gradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Theme.SliderBottom),
			ColorSequenceKeypoint.new(0.5, Theme.Text),
			ColorSequenceKeypoint.new(1, Theme.SliderBottom),
		})
		gradient.Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 1),
			NumberSequenceKeypoint.new(0.5, 0),
			NumberSequenceKeypoint.new(1, 1),
		})
		gradient.Parent = line
		lines[i] = line
	end
	local shutter = { clip = clip, lines = lines, W = W, H = H, center = center }
	return shutter, function()
		for _, line in ipairs(lines) do line:Destroy() end
		if target.Parent == inner then
			target.Parent = holder
			target.AnchorPoint = savedAnchor
			target.Position = savedPos
		end
		clip:Destroy()
	end
end

function Theme.animShow(target, key, opts)
	opts = opts or {}
	Theme.animCancel(target)
	target.Visible = true
	local sh, restore
	if Theme.animOn(key) then sh, restore = Theme.clipWrap(target) end
	if not sh then
		if opts.done then opts.done() end
		return
	end
	local W, H, c = sh.W, sh.H, sh.center
	local st = { tweens = {} }
	st.finish = function(cancelled)
		restore()
		if not cancelled and opts.done then opts.done() end
	end
	Theme.animState[target] = st
	local function play(obj, t, props, style, direction)
		local tw = Theme.tween(obj, t, props, style, direction)
		table.insert(st.tweens, tw)
		return tw
	end
	sh.clip.Size = UDim2.fromOffset(0, 2)
	for _, line in ipairs(sh.lines) do line.BackgroundTransparency = 0 end
	local first = play(sh.clip, 0.13, { Size = UDim2.fromOffset(W, 2) }, Enum.EasingStyle.Quart)
	for _, line in ipairs(sh.lines) do play(line, 0.13, { Size = UDim2.fromOffset(W, 1) }, Enum.EasingStyle.Quart) end
	first.Completed:Connect(function(state)
		if state ~= Enum.PlaybackState.Completed or Theme.animState[target] ~= st then return end
		local open = play(sh.clip, 0.3, { Size = UDim2.fromOffset(W, H) }, Enum.EasingStyle.Quint)
		play(sh.lines[1], 0.3, { Position = c - UDim2.fromOffset(0, H / 2), BackgroundTransparency = 1 }, Enum.EasingStyle.Quint)
		play(sh.lines[2], 0.3, { Position = c + UDim2.fromOffset(0, H / 2), BackgroundTransparency = 1 }, Enum.EasingStyle.Quint)
		open.Completed:Connect(function(done)
			if done == Enum.PlaybackState.Completed and Theme.animState[target] == st then
				Theme.animState[target] = nil
				st.finish(false)
			end
		end)
	end)
end

function Theme.animHide(target, key, opts)
	opts = opts or {}
	Theme.animCancel(target)
	local sh, restore
	if target.Visible and Theme.animOn(key) then sh, restore = Theme.clipWrap(target) end
	if not sh then
		target.Visible = false
		if opts.done then opts.done() end
		return
	end
	local W, H, c = sh.W, sh.H, sh.center
	local st = { tweens = {} }
	st.finish = function(cancelled)
		if not cancelled then target.Visible = false end
		restore()
		if not cancelled and opts.done then opts.done() end
	end
	Theme.animState[target] = st
	local function play(obj, t, props, style, direction)
		local tw = Theme.tween(obj, t, props, style, direction)
		table.insert(st.tweens, tw)
		return tw
	end
	sh.lines[1].Position = c - UDim2.fromOffset(0, H / 2)
	sh.lines[2].Position = c + UDim2.fromOffset(0, H / 2)
	for _, line in ipairs(sh.lines) do
		line.Size = UDim2.fromOffset(W, 1)
		line.BackgroundTransparency = 0.7
	end
	local fold = play(sh.clip, 0.16, { Size = UDim2.fromOffset(W, 2) }, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
	for _, line in ipairs(sh.lines) do
		play(line, 0.16, { Position = c, BackgroundTransparency = 0 }, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
	end
	fold.Completed:Connect(function(state)
		if state ~= Enum.PlaybackState.Completed or Theme.animState[target] ~= st then return end
		local close = play(sh.clip, 0.11, { Size = UDim2.fromOffset(0, 2) }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		for _, line in ipairs(sh.lines) do
			play(line, 0.11, { Size = UDim2.fromOffset(0, 1), BackgroundTransparency = 0.4 }, Enum.EasingStyle.Quad, Enum.EasingDirection.In)
		end
		close.Completed:Connect(function(done)
			if done == Enum.PlaybackState.Completed and Theme.animState[target] == st then
				Theme.animState[target] = nil
				st.finish(false)
			end
		end)
	end)
end

function Theme.popIn(frame, from, key)
	if not frame or not Theme.animOn(key or "UIAnimMenu") then return end
	local s = frame:FindFirstChild("PopScale")
	if not s then
		s = Instance.new("UIScale")
		s.Name = "PopScale"
		s.Parent = frame
	end
	s.Scale = from and (2 - from) or 1.05
	Theme.tween(s, 0.24, { Scale = 1 })
end

function Theme.slideFill(fill, size)
	local last = Theme.fillTargets[fill]
	if last == size then return end
	Theme.fillTargets[fill] = size
	local running = Theme.fillTweens[fill]
	if running then
		running:Cancel()
		Theme.fillTweens[fill] = nil
	end
	if last == nil or Theme.snap or DragSlider ~= nil or not Theme.animOn("UIAnimSlider") then
		fill.Size = size
		return
	end
	Theme.fillTweens[fill] = Theme.tween(fill, 0.22, { Size = size })
end

function Theme.bootText(value, size, color, align)
	local t = Instance.new("TextLabel")
	t.Size = UDim2.new(1, 0, 0, 0)
	t.AutomaticSize = Enum.AutomaticSize.Y
	t.BackgroundTransparency = 1
	t.TextWrapped = true
	t.TextXAlignment = align or Enum.TextXAlignment.Left
	t.Text = value
	Theme.label(t, size or 15, color or Theme.Text)
	t.ZIndex = 55
	return t
end

function Theme.bootCard(overlay, title, boxTitle, width)
	local function frame(props, parent)
		local f = Instance.new("Frame")
		f.BorderSizePixel = 0
		for k, v in pairs(props) do f[k] = v end
		f.Parent = parent
		return f
	end
	local card = frame({ Name = "Card", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
		Size = UDim2.fromOffset(width, 160), BackgroundColor3 = Theme.Window, Active = true, ZIndex = 51, Visible = false }, overlay)
	local accent = frame({ Position = UDim2.fromOffset(1, 1), Size = UDim2.new(1, -2, 1, -2), BackgroundColor3 = Theme.Title, ZIndex = 51 }, card)
	local body = frame({ Position = UDim2.fromOffset(1, 1), Size = UDim2.new(1, -2, 1, -2), BackgroundColor3 = Theme.Body, ZIndex = 51 }, accent)
	local head = Instance.new("TextLabel")
	head.Position = UDim2.fromOffset(8, 0)
	head.Size = UDim2.new(1, -16, 0, 24)
	head.BackgroundTransparency = 1
	head.Text = title
	head.TextXAlignment = Enum.TextXAlignment.Left
	Theme.label(head, 17, Theme.TitleText)
	head.ZIndex = 52
	head.Parent = body
	local frameBox = frame({ Position = UDim2.fromOffset(1, 24), Size = UDim2.new(1, -2, 1, -25), BackgroundTransparency = 1, ZIndex = 52 }, body)
	Theme.border(frameBox, Theme.FrameLine)
	local well = frame({ Position = UDim2.fromOffset(6, 29), Size = UDim2.new(1, -12, 1, -35), BackgroundColor3 = Theme.Well, ZIndex = 52 }, body)
	Theme.border(well, Theme.WellLine)
	local box = frame({ Position = UDim2.fromOffset(14, 37), Size = UDim2.new(1, -28, 1, -51), BackgroundColor3 = Theme.Panel, ZIndex = 53 }, body)
	Theme.border(box, Theme.Border)
	frame({ Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = Theme.Section, ZIndex = 55 }, box)
	frame({ Position = UDim2.fromOffset(0, 1), Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = Theme.SectionShade, ZIndex = 55 }, box)
	local boxHead = Instance.new("TextLabel")
	boxHead.Position = UDim2.fromOffset(8, 4)
	boxHead.Size = UDim2.new(1, -16, 0, 18)
	boxHead.BackgroundTransparency = 1
	boxHead.Text = boxTitle
	boxHead.TextXAlignment = Enum.TextXAlignment.Left
	Theme.label(boxHead, 15, Theme.Text)
	boxHead.ZIndex = 55
	boxHead.Parent = box
	local content = frame({ Position = UDim2.fromOffset(8, 26), Size = UDim2.new(1, -16, 0, 0),
		AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 54 }, box)
	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, 4)
	layout.Parent = content
	local order = 0
	local function add(inst)
		order += 1
		inst.LayoutOrder = order
		inst.Parent = content
		return inst
	end
	local function fit()
		card.Size = UDim2.fromOffset(width, math.ceil(layout.AbsoluteContentSize.Y) + 26 + 10 + 37 + 14 + 4)
	end
	layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(fit)
	fit()
	return card, add, head
end

function Theme.bootBackdrop(overlay, key)
	if overlay.Visible then return end
	overlay.Visible = true
	if Theme.animOn(key) then
		overlay.BackgroundTransparency = 1
		Theme.tween(overlay, 0.35, { BackgroundTransparency = 0.35 }, Enum.EasingStyle.Quad)
	else
		overlay.BackgroundTransparency = 0.35
	end
end

function Theme.bootReveal(overlay, card)
	if not Theme.animOn("UIAnimLogin") then return end
	overlay.BackgroundTransparency = 1
	Theme.tween(overlay, 0.4, { BackgroundTransparency = 0.35 }, Enum.EasingStyle.Quad)
	Theme.animShow(card, "UIAnimLogin")
end

function Theme.bootSwap(overlay, fromCard, toCard, key, ready)
	local function enter()
		Theme.animShow(toCard, key, { time = 0.34, dx = 26, rise = 0, scale = 0.985, done = ready })
	end
	if fromCard and fromCard.Parent and fromCard.Visible and overlay.Visible then
		Theme.animHide(fromCard, key, { time = 0.18, dx = -26, rise = 0, scale = 0.985, done = enter })
	else
		if fromCard and fromCard.Parent then fromCard.Visible = false end
		Theme.bootBackdrop(overlay, key)
		enter()
	end
end

function Theme.bootAfterLogin(overlay, card)
	local B = Theme.boot
	B.pending = true
	B.overlay = overlay
	Theme.bootLoading(overlay, card)
end

function Theme.bootLoading(overlay, fromCard)
	local B = Theme.boot
	if not Theme.animOn("UIAnimLoading") then
		B.loading = nil
		B.pending = false
		if overlay.Visible and fromCard and fromCard.Parent and fromCard.Visible and Theme.animOn("UIAnimLogin") then
			Theme.tween(overlay, 0.22, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad)
			Theme.animHide(fromCard, "UIAnimLogin", { time = 0.18, done = function() overlay:Destroy() end })
		else
			overlay:Destroy()
		end
		return
	end
	B.pending = true
	local card, add = Theme.bootCard(overlay, "Logic", "Loading", 280)
	local mark = Theme.bootText("Logic", 30, Theme.TitleText, Enum.TextXAlignment.Center)
	mark.AutomaticSize = Enum.AutomaticSize.None
	mark.Size = UDim2.new(1, 0, 0, 32)
	add(mark)
	add(Theme.bootText("Preparing your interface", 13, Theme.Sub, Enum.TextXAlignment.Center))
	local gap = Instance.new("Frame")
	gap.Size = UDim2.new(1, 0, 0, 6)
	gap.BackgroundTransparency = 1
	add(gap)
	local track = Instance.new("Frame")
	track.Size = UDim2.new(1, 0, 0, 4)
	track.BackgroundColor3 = Theme.Elem
	track.BorderSizePixel = 0
	track.ZIndex = 55
	add(track)
	Theme.border(track, Theme.Border)
	local fill = Instance.new("Frame")
	fill.Size = UDim2.fromScale(0, 1)
	fill.BackgroundColor3 = Color3.new(1, 1, 1)
	fill.BorderSizePixel = 0
	fill.ZIndex = 56
	fill.Parent = track
	local shine = Instance.new("UIGradient")
	shine.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Theme.Accent),
		ColorSequenceKeypoint.new(0.4, Theme.Accent),
		ColorSequenceKeypoint.new(0.5, Theme.Text),
		ColorSequenceKeypoint.new(0.6, Theme.Accent),
		ColorSequenceKeypoint.new(1, Theme.Accent),
	})
	shine.Parent = fill
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, 0, 0, 16)
	row.BackgroundTransparency = 1
	add(row)
	local status = Instance.new("TextLabel")
	status.Size = UDim2.new(1, -44, 1, 0)
	status.BackgroundTransparency = 1
	status.Text = "Signing in..."
	status.TextXAlignment = Enum.TextXAlignment.Left
	status.TextTruncate = Enum.TextTruncate.AtEnd
	Theme.label(status, 13, Theme.Sub)
	status.ZIndex = 55
	status.Parent = row
	local percent = Instance.new("TextLabel")
	percent.AnchorPoint = Vector2.new(1, 0)
	percent.Position = UDim2.fromScale(1, 0)
	percent.Size = UDim2.new(0, 44, 1, 0)
	percent.BackgroundTransparency = 1
	percent.Text = "0%"
	percent.TextXAlignment = Enum.TextXAlignment.Right
	Theme.label(percent, 13, Theme.Text)
	percent.ZIndex = 55
	percent.Parent = row
	local L = { card = card, fill = fill, status = status, percent = percent, target = 0.06, shown = 0 }
	B.loading = L
	L.conn = RunService.Heartbeat:Connect(function(dt)
		if not card.Parent then
			L.conn:Disconnect()
			return
		end
		local goal = L.target
		if L.shown < goal then
			L.shown = math.min(goal, L.shown + math.max((goal - L.shown) * math.min(1, dt * 7), dt * 0.12))
		elseif goal < 1 and L.shown < math.min(0.96, goal + 0.06) then
			L.shown += dt * 0.025
		end
		fill.Size = UDim2.fromScale(math.clamp(L.shown, 0, 1), 1)
		percent.Text = tostring(math.floor(math.clamp(L.shown, 0, 1) * 100 + 0.5)) .. "%"
		shine.Offset = Vector2.new((os.clock() * 0.9) % 2 - 1, 0)
	end)
	Theme.bootSwap(overlay, fromCard, card, "UIAnimLoading", function() B.pending = false end)
end

function Theme.loadStep(progress, text)
	local L = Theme.boot.loading
	if not L or not L.card.Parent then return end
	L.target = math.max(L.target, progress)
	if text then L.status.Text = text end
	task.wait()
end

function Theme.bootFinish()
	local B = Theme.boot
	local L = B.loading
	local function open()
		B.loading = nil
		B.hold = false
		if Screen.Parent and not Auth.invalid and Theme.windowToggle then Theme.windowToggle(true) end
		local queued = B.queue
		B.queue = {}
		for _, n in ipairs(queued) do Theme.notify(n[1], n[2], n[3]) end
	end
	if L and L.card.Parent then
		L.target = math.max(L.target, 0.93)
		L.status.Text = "Loading your game config..."
		local started = os.clock()
		while not B.configReady and os.clock() - started < 4 and Screen.Parent do task.wait(0.05) end
		L.target = 1
		L.status.Text = "Ready"
		started = os.clock()
		while L.shown < 0.999 and os.clock() - started < 1.5 and Screen.Parent do task.wait() end
		task.wait(Theme.animTime(0.15))
		if L.conn then L.conn:Disconnect() end
		local overlay = B.overlay
		if overlay and overlay.Parent and Theme.animOn("UIAnimLoading") then
			Theme.tween(overlay, 0.3, { BackgroundTransparency = 1 }, Enum.EasingStyle.Quad)
			Theme.animHide(L.card, "UIAnimLoading", { time = 0.2, rise = -8, scale = 0.98, done = function()
				overlay:Destroy()
				open()
			end })
			return
		end
	end
	if B.overlay and B.overlay.Parent then B.overlay:Destroy() end
	open()
end

Theme.prefsLoad()

function Theme.notifyHost()
	local host = Theme.notifyGui
	if host and host.Parent then return host end
	host = Instance.new("ScreenGui")
	host.Name = Theme.randomName()
	host:SetAttribute(Theme.instTag, Theme.runId)
	host.ResetOnSpawn = false
	host.IgnoreGuiInset = true
	host.DisplayOrder = 150
	host.ZIndexBehavior = Enum.ZIndexBehavior.Global
	host.Parent = Gui
	local stack = Instance.new("Frame")
	stack.Name = "Toasts"
	stack.AnchorPoint = Vector2.new(1, 1)
	stack.Position = UDim2.new(1, -14, 1, -14)
	stack.Size = UDim2.new(0, 270, 1, -28)
	stack.BackgroundTransparency = 1
	stack.Parent = host
	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.VerticalAlignment = Enum.VerticalAlignment.Bottom
	layout.Padding = UDim.new(0, 6)
	layout.Parent = stack
	Theme.notifyGui, Theme.notifyStack, Theme.notifyCount = host, stack, 0
	return host
end

function Theme.noticeCard(parent, width, title, tag, z)
	z = z or 900
	local card = Instance.new("TextButton")
	card.Size = UDim2.fromOffset(width, 0)
	card.AutomaticSize = Enum.AutomaticSize.Y
	card.BackgroundColor3 = Theme.Body
	card.BorderSizePixel = 0
	card.AutoButtonColor = false
	card.Selectable = false
	card.Text = ""
	card.ZIndex = z
	card.Parent = parent
	Theme.border(card, Theme.Border)
	local accent = Instance.new("Frame")
	accent.Size = UDim2.new(1, 0, 0, 2)
	accent.BackgroundColor3 = Theme.Accent
	accent.BorderSizePixel = 0
	accent.ZIndex = z + 1
	accent.Parent = card
	local body = Instance.new("Frame")
	body.Position = UDim2.fromOffset(0, 2)
	body.Size = UDim2.new(1, 0, 0, 0)
	body.AutomaticSize = Enum.AutomaticSize.Y
	body.BackgroundTransparency = 1
	body.ZIndex = z + 1
	body.Parent = card
	local pad = Instance.new("UIPadding")
	pad.PaddingBottom = UDim.new(0, 8)
	pad.PaddingLeft = UDim.new(0, 10)
	pad.PaddingRight = UDim.new(0, 10)
	pad.Parent = body
	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, 5)
	layout.Parent = body
	local head = Instance.new("Frame")
	head.Size = UDim2.new(1, 0, 0, 24)
	head.BackgroundTransparency = 1
	head.LayoutOrder = 1
	head.ZIndex = z + 2
	head.Parent = body
	local titleLabel = Instance.new("TextLabel")
	titleLabel.Size = UDim2.new(1, -80, 1, 0)
	titleLabel.BackgroundTransparency = 1
	titleLabel.TextXAlignment = Enum.TextXAlignment.Left
	titleLabel.TextTruncate = Enum.TextTruncate.AtEnd
	titleLabel.Text = title
	Theme.label(titleLabel, 16, Theme.TitleText)
	titleLabel.ZIndex = z + 2
	titleLabel.Parent = head
	local pill = Instance.new("TextLabel")
	pill.AnchorPoint = Vector2.new(1, 0.5)
	pill.Position = UDim2.new(1, 0, 0.5, 0)
	pill.Size = UDim2.fromOffset(0, 15)
	pill.AutomaticSize = Enum.AutomaticSize.X
	pill.BackgroundColor3 = Theme.Elem
	pill.BorderSizePixel = 0
	pill.Text = tag or "LOGIC"
	Theme.label(pill, 12, Theme.Sub)
	pill.ZIndex = z + 2
	pill.Parent = head
	Theme.border(pill, Theme.Border)
	local pillPad = Instance.new("UIPadding")
	pillPad.PaddingLeft = UDim.new(0, 5)
	pillPad.PaddingRight = UDim.new(0, 5)
	pillPad.Parent = pill
	local line = Instance.new("Frame")
	line.Size = UDim2.new(1, 0, 0, 1)
	line.BackgroundColor3 = Theme.Section
	line.BackgroundTransparency = 0.5
	line.BorderSizePixel = 0
	line.LayoutOrder = 2
	line.ZIndex = z + 2
	line.Parent = body
	local n = 2
	local function add(inst)
		n += 1
		inst.LayoutOrder = n
		inst.ZIndex = z + 2
		inst.Parent = body
		return inst
	end
	local function text(value, size, color, align)
		local t = Instance.new("TextLabel")
		t.Size = UDim2.new(1, 0, 0, 0)
		t.AutomaticSize = Enum.AutomaticSize.Y
		t.BackgroundTransparency = 1
		t.TextWrapped = true
		t.TextXAlignment = align or Enum.TextXAlignment.Left
		t.Text = value
		Theme.label(t, size or 15, color or Theme.Text)
		return add(t)
	end
	local function timer(seconds)
		local track = Instance.new("Frame")
		track.Size = UDim2.new(1, 0, 0, 2)
		track.BackgroundColor3 = Theme.FrameLine
		track.BorderSizePixel = 0
		add(track)
		local fill = Instance.new("Frame")
		fill.Size = UDim2.fromScale(1, 1)
		fill.BackgroundColor3 = Theme.SliderTop
		fill.BorderSizePixel = 0
		fill.ZIndex = z + 3
		fill.Parent = track
		TweenService:Create(fill, TweenInfo.new(seconds, Enum.EasingStyle.Linear), { Size = UDim2.fromScale(0, 1) }):Play()
		return track
	end
	return card, { add = add, text = text, timer = timer, title = titleLabel, pill = pill, accent = accent }
end

function Theme.notify(title, message, opts)
	opts = opts or {}
	if Theme.boot.hold then
		table.insert(Theme.boot.queue, { title, message, opts })
		return
	end
	Theme.notifyHost()
	local stack = Theme.notifyStack
	local live = {}
	for _, child in ipairs(stack:GetChildren()) do
		if child:IsA("Frame") then table.insert(live, child) end
	end
	table.sort(live, function(a, b) return a.LayoutOrder < b.LayoutOrder end)
	for i = 1, #live - 3 do live[i]:Destroy() end
	Theme.notifyCount += 1
	local seconds = opts.duration or 5
	local slot = Instance.new("Frame")
	slot.Size = UDim2.new(1, 0, 0, 0)
	slot.AutomaticSize = Enum.AutomaticSize.Y
	slot.BackgroundTransparency = 1
	slot.LayoutOrder = Theme.notifyCount
	slot.Parent = stack
	local card, ui = Theme.noticeCard(slot, 270, title, opts.tag or "LOGIC")
	if Theme.animOn("UIAnimNotify") then
		ui.accent.Size = UDim2.new(0, 0, 0, 2)
		Theme.tween(ui.accent, 0.7, { Size = UDim2.new(1, 0, 0, 2) }, Enum.EasingStyle.Quart)
	end
	card.Position = UDim2.fromOffset(290, 0)
	ui.text(message, 14, Theme.Text)
	if opts.detail then ui.text(opts.detail, 13, Theme.Sub) end
	ui.timer(seconds)
	if Theme.animOn("UIAnimNotify") then
		Theme.tween(card, 0.32, { Position = UDim2.fromOffset(0, 0) })
	else
		card.Position = UDim2.fromOffset(0, 0)
	end
	local closed = false
	local function close()
		if closed then return end
		closed = true
		if not slot.Parent then return end
		if not Theme.animOn("UIAnimNotify") then
			slot:Destroy()
			return
		end
		local tween = TweenService:Create(card, TweenInfo.new(Theme.animTime(0.18), Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Position = UDim2.fromOffset(290, 0) })
		tween.Completed:Connect(function() slot:Destroy() end)
		tween:Play()
	end
	card.MouseButton1Click:Connect(close)
	task.delay(seconds, close)
	return close
end

function Theme.broadcast(message)
	local host = Theme.notifyHost()
	local old = host:FindFirstChild("LogicBroadcast")
	if old then old:Destroy() end
	local holder = Instance.new("Frame")
	holder.Name = "LogicBroadcast"
	holder.AnchorPoint = Vector2.new(0.5, 0)
	holder.Position = UDim2.new(0.5, 0, 0, -140)
	holder.Size = UDim2.fromOffset(380, 0)
	holder.AutomaticSize = Enum.AutomaticSize.Y
	holder.BackgroundTransparency = 1
	holder.Parent = host
	local card, ui = Theme.noticeCard(holder, 380, "Message from the Logic team", "BROADCAST", 920)
	ui.accent.BackgroundColor3 = Theme.TitleText
	ui.accent.Size = UDim2.new(1, 0, 0, 3)
	if Theme.animOn("UIAnimNotify") then
		ui.accent.Size = UDim2.new(0, 0, 0, 3)
		Theme.tween(ui.accent, 0.8, { Size = UDim2.new(1, 0, 0, 3) }, Enum.EasingStyle.Quart)
	end
	ui.text(message, 16, Color3.new(1, 1, 1))
	ui.text(os.date("%H:%M") .. "   -   Click to close", 13, Theme.Sub, Enum.TextXAlignment.Right)
	ui.timer(20)
	if Theme.animOn("UIAnimNotify") then
		TweenService:Create(holder, TweenInfo.new(Theme.animTime(0.34), Enum.EasingStyle.Back, Enum.EasingDirection.Out), { Position = UDim2.new(0.5, 0, 0, 64) }):Play()
	else
		holder.Position = UDim2.new(0.5, 0, 0, 64)
	end
	local closed = false
	local function close()
		if closed then return end
		closed = true
		if not holder.Parent then return end
		if not Theme.animOn("UIAnimNotify") then
			holder:Destroy()
			return
		end
		local tween = TweenService:Create(holder, TweenInfo.new(Theme.animTime(0.2), Enum.EasingStyle.Quad, Enum.EasingDirection.In), { Position = UDim2.new(0.5, 0, 0, -160) })
		tween.Completed:Connect(function() holder:Destroy() end)
		tween:Play()
	end
	card.MouseButton1Click:Connect(close)
	task.delay(20, close)
end

Theme.alertTitles = {
	banned = "Account Banned",
	closed = "Session Closed",
	replaced = "Session Replaced",
	revoked = "License Revoked",
	expired = "License Expired",
	deleted = "Account Deleted",
	ended = "Session Ended",
	suspended = "License Suspended",
	timeout = "Connection Lost",
}

function Theme.wipeFiles()
	local function wipe(dir)
		local okList, entries = pcall(listfiles, dir)
		if okList and type(entries) == "table" then
			for _, entry in ipairs(entries) do
				local okDir, isDir = pcall(isfolder, entry)
				if okDir and isDir == true then
					wipe(entry)
				else
					pcall(delfile, entry)
				end
			end
		end
		pcall(delfolder, dir)
	end
	for _, root in ipairs({ "Logic", "Hydrogen" }) do
		local ok, exists = pcall(isfolder, root)
		if ok and exists == true then wipe(root) end
	end
end

function Theme.alert(kind, message, reason, footer)
	local host = Theme.notifyHost()
	local old = host:FindFirstChild("LogicAlert")
	if old then old:Destroy() end
	Theme.alertOpen = true
	local shade = Instance.new("TextButton")
	shade.Name = "LogicAlert"
	shade.Size = UDim2.fromScale(1, 1)
	shade.BackgroundColor3 = Color3.new(0, 0, 0)
	shade.BackgroundTransparency = 1
	shade.BorderSizePixel = 0
	shade.AutoButtonColor = false
	shade.Selectable = false
	shade.Text = ""
	shade.ZIndex = 950
	shade.Parent = host
	if Theme.animOn("UIAnimNotify") then
		TweenService:Create(shade, TweenInfo.new(Theme.animTime(0.25)), { BackgroundTransparency = 0.45 }):Play()
	else
		shade.BackgroundTransparency = 0.45
	end
	local holder = Instance.new("Frame")
	holder.AnchorPoint = Vector2.new(0.5, 0.5)
	holder.Position = UDim2.fromScale(0.5, 0.46)
	holder.Size = UDim2.fromOffset(340, 0)
	Theme.popIn(holder, 0.95, "UIAnimNotify")
	holder.AutomaticSize = Enum.AutomaticSize.Y
	holder.BackgroundTransparency = 1
	holder.ZIndex = 951
	holder.Parent = shade
	local card, ui = Theme.noticeCard(holder, 340, Theme.alertTitles[kind] or "Logic", "LOGIC", 952)
	ui.accent.BackgroundColor3 = Theme.Off
	ui.text(message, 16, Color3.new(1, 1, 1))
	if reason and reason ~= "" then ui.text("Reason: " .. reason, 14, Theme.Text) end
	ui.text(footer or "Logic was unloaded from this game. Your settings and configs are kept.", 13, Theme.Sub)
	local button = Instance.new("TextButton")
	button.Size = UDim2.new(1, 0, 0, 24)
	button.BackgroundColor3 = Theme.Elem
	button.BorderSizePixel = 0
	button.AutoButtonColor = false
	button.Selectable = false
	button.Text = "Close"
	Theme.label(button, 15, Theme.Text)
	Theme.border(button, Theme.Border)
	ui.add(button)
	button.MouseEnter:Connect(function() button.BackgroundColor3 = Theme.Hover end)
	button.MouseLeave:Connect(function() button.BackgroundColor3 = Theme.Elem end)
	local function close()
		Theme.alertOpen = false
		if shade.Parent then shade:Destroy() end
		if not Screen.Parent and host.Parent then host:Destroy() end
	end
	button.MouseButton1Click:Connect(close)
	task.delay(60, close)
end

do
    local AUTH_API = "https://keyauth-u56.pages.dev"
    local AuthHttp = game:GetService("HttpService")

    local requestFunction
    local function addRequest(candidate)
        if not requestFunction and type(candidate) == "function" then requestFunction = candidate end
    end
    addRequest(request)
    addRequest(http_request)
    addRequest(httpRequest)
    if type(syn) == "table" then addRequest(syn.request) end
    if type(fluxus) == "table" then addRequest(fluxus.request) end
    if type(krnl) == "table" then addRequest(krnl.request) end
    if type(http) == "table" then addRequest(http.request) end

    local function getDeviceHwid()
        local getters = {}
        local function addGetter(fn)
            if type(fn) == "function" then table.insert(getters, fn) end
        end
        addGetter(gethwid)
        addGetter(get_hwid)
        addGetter(getHardwareId)
        addGetter(gethardwareid)
        local ok, sharedEnv = pcall(function()
            return type(getgenv) == "function" and getgenv() or nil
        end)
        if ok and type(sharedEnv) == "table" then
            addGetter(sharedEnv.gethwid)
            addGetter(sharedEnv.get_hwid)
            addGetter(sharedEnv.getHardwareId)
            addGetter(sharedEnv.gethardwareid)
        end
        for _, getter in ipairs(getters) do
            local success, value = pcall(getter)
            if success and type(value) == "string" then
                value = value:gsub("^%s+", ""):gsub("%s+$", "")
                if #value >= 8 and #value <= 256 and not value:find("[%c]") then return value end
            end
        end
        return nil
    end

    authRequest = function(path, method, payload, bearer)
        if type(requestFunction) ~= "function" then
            return nil, nil, "HTTP request adapter is unavailable"
        end
        local headers = { ["Accept"] = "application/json" }
        if payload ~= nil then headers["Content-Type"] = "application/json" end
        if bearer then headers["Authorization"] = "Bearer " .. bearer end
        local options = { Url = AUTH_API .. path, Method = method or "POST", Headers = headers }
        if payload ~= nil then options.Body = AuthHttp:JSONEncode(payload) end

        local ok, response = pcall(requestFunction, options)
        if not ok then return nil, nil, tostring(response) end
        local responseBody = type(response) == "table" and (response.Body or response.body) or nil
        local responseStatus = type(response) == "table" and tonumber(response.StatusCode or response.Status or response.status_code) or nil
        if type(responseBody) ~= "string" then
            return nil, responseStatus, "Invalid HTTP response"
        end
        local decodedOk, decoded = pcall(function()
            return AuthHttp:JSONDecode(responseBody)
        end)
        if not decodedOk or type(decoded) ~= "table" then
            return nil, responseStatus, "Invalid server response"
        end
        return decoded, responseStatus or 0, nil
    end

    local LOGIN_FOLDER = "Logic"
    local LOGIN_FILE = "Logic/login.json"
    local WEB = {
        button = Theme.Elem,
        buttonHover = Color3.fromRGB(26, 26, 28),
        buttonBusy = Theme.Well,
        input = Theme.Elem,
        inputBorder = Theme.Border,
        focus = Theme.Accent,
        status = {
            info = { Theme.Elem, Theme.Border, Theme.Sub },
            error = { Color3.fromRGB(34, 22, 23), Theme.Off, Color3.fromRGB(235, 176, 180) },
        },
    }
    local gate = { rememberMe = true, saved = nil, destroyed = false, order = 0 }
    local authBusy = false
    local authPermanent = false

    local function mk(className, props, parent)
        local object = Instance.new(className)
        for key, value in pairs(props) do object[key] = value end
        object.Parent = parent
        return object
    end
    local function styled(object, size, color)
        Theme.label(object, size, color)
        return object
    end

    local overlay = mk("Frame", {
        Name = "LogicAuthGate", Size = UDim2.fromScale(1, 1), BackgroundColor3 = Color3.new(0, 0, 0),
        BackgroundTransparency = 0.35, BorderSizePixel = 0, Active = true, ZIndex = 50, Visible = false,
    }, Screen)
    local window = mk("Frame", {
        Name = "Window", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
        Size = UDim2.fromOffset(280, 300), BackgroundColor3 = Theme.Window, BorderSizePixel = 0,
        Active = true, ZIndex = 51,
    }, overlay)
    local accentBorder = mk("Frame", {
        Name = "AccentBorder", Position = UDim2.fromOffset(1, 1), Size = UDim2.new(1, -2, 1, -2),
        BackgroundColor3 = Theme.Title, BorderSizePixel = 0, ZIndex = 51,
    }, window)
    local body = mk("Frame", {
        Name = "Body", Position = UDim2.fromOffset(1, 1), Size = UDim2.new(1, -2, 1, -2),
        BackgroundColor3 = Theme.Body, BorderSizePixel = 0, ZIndex = 51,
    }, accentBorder)
    styled(mk("TextLabel", {
        Name = "Title", Position = UDim2.fromOffset(8, 0), Size = UDim2.new(1, -16, 0, 24),
        BackgroundTransparency = 1, Text = "Logic - Loader", TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 52,
    }, body), 17, Theme.TitleText)
    local frameBox = mk("Frame", {
        Name = "FrameBox", Position = UDim2.fromOffset(1, 24), Size = UDim2.new(1, -2, 1, -25),
        BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 52,
    }, body)
    Theme.border(frameBox, Theme.FrameLine)
    local well = mk("Frame", {
        Name = "Well", Position = UDim2.fromOffset(6, 29), Size = UDim2.new(1, -12, 1, -35),
        BackgroundColor3 = Theme.Well, BorderSizePixel = 0, ZIndex = 52,
    }, body)
    Theme.border(well, Theme.WellLine)
    local box = mk("Frame", {
        Name = "Credentials", Position = UDim2.fromOffset(14, 37), Size = UDim2.new(1, -28, 1, -51),
        BackgroundColor3 = Theme.Panel, BorderSizePixel = 0, ZIndex = 53,
    }, body)
    Theme.border(box, Theme.Border)
    mk("Frame", {
        Name = "Top", Size = UDim2.new(1, 0, 0, 1), BackgroundColor3 = Theme.Section, BorderSizePixel = 0, ZIndex = 55,
    }, box)
    mk("Frame", {
        Name = "TopShade", Position = UDim2.fromOffset(0, 1), Size = UDim2.new(1, 0, 0, 1),
        BackgroundColor3 = Theme.SectionShade, BorderSizePixel = 0, ZIndex = 55,
    }, box)
    styled(mk("TextLabel", {
        Name = "Title", Position = UDim2.fromOffset(8, 4), Size = UDim2.new(1, -16, 0, 18),
        BackgroundTransparency = 1, Text = "Credentials", TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 55,
    }, box), 15, Theme.Text)
    local content = mk("Frame", {
        Name = "Content", Position = UDim2.fromOffset(8, 26), Size = UDim2.new(1, -16, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y, BackgroundTransparency = 1, ZIndex = 54,
    }, box)
    local contentLayout = mk("UIListLayout", {
        SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 4),
    }, content)
    local function place(object)
        gate.order += 1
        object.LayoutOrder = gate.order
        return object
    end
    local function gap(height)
        return place(mk("Frame", {
            Name = "Gap", Size = UDim2.new(1, 0, 0, height), BackgroundTransparency = 1, ZIndex = 54,
        }, content))
    end
    local function webField(name, placeholder, secret)
        styled(place(mk("TextLabel", {
            Name = name .. "Label", Size = UDim2.new(1, 0, 0, 16), BackgroundTransparency = 1, Text = name,
            TextXAlignment = Enum.TextXAlignment.Left, ZIndex = 55,
        }, content)), 15, Theme.Text)
        local holder = place(mk("Frame", {
            Name = name, Size = UDim2.new(1, 0, 0, 22), BackgroundColor3 = WEB.input, BorderSizePixel = 0, ZIndex = 55,
        }, content))
        mk("UICorner", { CornerRadius = Theme.Corner }, holder)
        local stroke = Theme.border(holder, WEB.inputBorder, 1)
        local input = styled(mk("TextBox", {
            Name = "Input", Position = UDim2.fromOffset(6, 0), Size = UDim2.new(1, -12, 1, 0),
            BackgroundTransparency = 1, BorderSizePixel = 0, ClearTextOnFocus = false, Text = "",
            PlaceholderText = placeholder, PlaceholderColor3 = Theme.KeyEmpty, TextXAlignment = Enum.TextXAlignment.Left,
            TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 57,
        }, holder), 15, Theme.Text)
        if secret then
            input.Position = UDim2.fromOffset(6, 0)
            input.Size = UDim2.new(1, -30, 1, 0)
            input.TextTransparency = 1
            input.PlaceholderText = ""
            local mask = styled(mk("TextLabel", {
                Name = "Mask", Position = input.Position, Size = input.Size, BackgroundTransparency = 1, Text = "",
                TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd, ZIndex = 56,
            }, holder), 15, Theme.Text)
            local eye = mk("TextButton", {
                Name = "Eye", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -3, 0, 0), Size = UDim2.fromOffset(18, 22),
                BackgroundTransparency = 1, BorderSizePixel = 0, Text = "", AutoButtonColor = false, Selectable = false, ZIndex = 58,
            }, holder)
            local lid = mk("Frame", {
                Name = "Lid", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(13, 8), BackgroundTransparency = 1, BorderSizePixel = 0, ZIndex = 58,
            }, eye)
            mk("UICorner", { CornerRadius = UDim.new(1, 0) }, lid)
            local lidStroke = Theme.border(lid, Theme.Sub, 1)
            local pupil = mk("Frame", {
                Name = "Pupil", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(4, 4), BackgroundColor3 = Theme.Sub, BorderSizePixel = 0, ZIndex = 59,
            }, eye)
            mk("UICorner", { CornerRadius = UDim.new(1, 0) }, pupil)
            local slash = mk("Frame", {
                Name = "Slash", AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5),
                Size = UDim2.fromOffset(16, 1), Rotation = -35, BackgroundColor3 = Theme.Text, BorderSizePixel = 0,
                Visible = false, ZIndex = 60,
            }, eye)
            local shown, hovered = false, false
            local function paintEye()
                local color = (shown or hovered) and Theme.Text or Theme.Sub
                lidStroke.Color = color
                pupil.BackgroundColor3 = color
                slash.Visible = shown
                input.TextTransparency = shown and 0 or 1
                mask.Visible = not shown
            end
            eye.MouseEnter:Connect(function() hovered = true; paintEye() end)
            eye.MouseLeave:Connect(function() hovered = false; paintEye() end)
            eye.MouseButton1Click:Connect(function()
                shown = not shown
                paintEye()
            end)
            input:GetPropertyChangedSignal("Text"):Connect(function()
                local count = utf8.len(input.Text) or #input.Text
                mask.Text = string.rep("*", math.min(count, 48))
            end)
            paintEye()
        end
        input.Focused:Connect(function() stroke.Color = WEB.focus end)
        input.FocusLost:Connect(function() stroke.Color = WEB.inputBorder end)
        holder.MouseEnter:Connect(function() if not input:IsFocused() then stroke.Color = Theme.Hover end end)
        holder.MouseLeave:Connect(function() if not input:IsFocused() then stroke.Color = WEB.inputBorder end end)
        return input
    end
    local usernameBox = webField("Username", "", false)
    local passwordBox = webField("Password", "", true)
    gap(4)
    local message = styled(place(mk("TextLabel", {
        Name = "Message", Size = UDim2.new(1, 0, 0, 0), AutomaticSize = Enum.AutomaticSize.Y,
        BackgroundColor3 = WEB.status.error[1], BorderSizePixel = 0, Text = "", TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left, Visible = false, ZIndex = 55,
    }, content)), 14, WEB.status.error[3])
    local messageStroke = Theme.border(message, WEB.status.error[2], 1)
    mk("UIPadding", {
        PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4),
        PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6),
    }, message)
    local messageGap = gap(2)
    messageGap.Visible = false
    gap(14)
    local function loaderButton(name, text)
        local b = styled(place(mk("TextButton", {
            Name = name, Size = UDim2.new(1, 0, 0, 22), BackgroundColor3 = Theme.Elem, BorderSizePixel = 0,
            AutoButtonColor = false, Selectable = false, Text = text, ZIndex = 55,
        }, content)), 15, Theme.Text)
        mk("UICorner", { CornerRadius = Theme.Round }, b)
        local stroke = Theme.border(b, Theme.Border, 1)
        b.MouseEnter:Connect(function() stroke.Color = Theme.Hover end)
        b.MouseLeave:Connect(function() stroke.Color = Theme.Border end)
        return b, stroke
    end
    local authButton = loaderButton("LogIn", "Login")
    local destroyButton, destroyStroke = loaderButton("Exit", "Exit")
    destroyButton.MouseEnter:Connect(function()
        destroyStroke.Color = Theme.Off
        destroyButton.TextColor3 = WEB.status.error[3]
    end)
    destroyButton.MouseLeave:Connect(function()
        destroyStroke.Color = Theme.Border
        destroyButton.TextColor3 = Theme.Text
    end)
    authButton.MouseEnter:Connect(function()
        if not authBusy and not authPermanent then authButton.BackgroundColor3 = WEB.buttonHover end
    end)
    authButton.MouseLeave:Connect(function()
        if not authBusy and not authPermanent then authButton.BackgroundColor3 = WEB.button end
    end)
    local function fitWindow()
        window.Size = UDim2.fromOffset(280, math.ceil(contentLayout.AbsoluteContentSize.Y) + 26 + 10 + 37 + 14 + 4)
    end
    contentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(fitWindow)
    fitWindow()

    local function revealGate()
        gate.hidden = false
        if overlay.Parent and not overlay.Visible then
            overlay.Visible = true
            Theme.bootReveal(overlay, window)
        end
    end
    local function setAuthStatus(text, kind)
        if not message.Parent then return end
        if gate.hidden and kind ~= "info" then revealGate() end
        if text == nil or text == "" then
            message.Visible = false
            messageGap.Visible = false
            return
        end
        local style = WEB.status[kind] or WEB.status.error
        message.BackgroundColor3 = style[1]
        messageStroke.Color = style[2]
        message.TextColor3 = style[3]
        message.Text = tostring(text)
        message.Visible = true
        messageGap.Visible = true
    end
    local function setAuthBusy(value, label)
        authBusy = value
        local enabled = not value and not authPermanent
        authButton.Active = enabled
        authButton.BackgroundColor3 = enabled and WEB.button or WEB.buttonBusy
        authButton.Text = label or (value and "Signing in..." or "Login")
        usernameBox.TextEditable = enabled
        passwordBox.TextEditable = enabled
    end
    local function permanentAuthFailure(text)
        authPermanent = true
        Auth.token = nil
        setAuthBusy(false, "Access blocked")
        setAuthStatus(text, "error")
    end

    local function readSavedLogin()
        if type(readfile) ~= "function" then return nil end
        if type(isfile) == "function" then
            local ok, exists = pcall(isfile, LOGIN_FILE)
            if not ok or exists ~= true then return nil end
        end
        local ok, raw = pcall(readfile, LOGIN_FILE)
        if not ok or type(raw) ~= "string" or raw == "" then return nil end
        local decodedOk, data = pcall(function() return AuthHttp:JSONDecode(raw) end)
        if not decodedOk or type(data) ~= "table" then return nil end
        local saved = {}
        if type(data.username) == "string" and #data.username >= 3 and #data.username <= 24
            and data.username:match("^[%w_]+$") then
            saved.username = string.lower(data.username)
        end
        if type(data.remember) == "string" and #data.remember == 64 and data.remember:match("^[a-f0-9]+$") then
            saved.remember = data.remember
        end
        if not saved.username then return nil end
        return saved
    end
    local function writeSavedLogin(username, remember)
        if type(writefile) ~= "function" then return false end
        if type(makefolder) == "function" then
            local exists = false
            if type(isfolder) == "function" then
                local ok, yes = pcall(isfolder, LOGIN_FOLDER)
                exists = ok and yes == true
            end
            if not exists then pcall(makefolder, LOGIN_FOLDER) end
        end
        local encodedOk, raw = pcall(function()
            return AuthHttp:JSONEncode({ v = 1, username = username, remember = remember })
        end)
        if not encodedOk then return false end
        return (pcall(writefile, LOGIN_FILE, raw))
    end
    local function clearSavedLogin()
        if type(delfile) == "function" then
            local exists = true
            if type(isfile) == "function" then
                local ok, yes = pcall(isfile, LOGIN_FILE)
                exists = ok and yes == true
            end
            if exists then pcall(delfile, LOGIN_FILE) end
        elseif type(writefile) == "function" then
            pcall(writefile, LOGIN_FILE, "{}")
        end
    end

    local function sendGateLogout(token)
        if type(token) ~= "string" or Auth.logoutSent then return end
        Auth.logoutSent = true
        task.spawn(function()
            pcall(authRequest, "/api/v1/client/logout", "POST", nil, token)
        end)
    end
    local function destroyGate()
        if gate.destroyed then return end
        gate.destroyed = true
        Auth.authorized = false
        Auth.invalid = true
        Auth.invalidReason = "Destroyed from the login window."
        local token = Auth.token
        Auth.token = nil
        sendGateLogout(token)
        for _, connection in ipairs(Connections) do
            if connection.Connected then connection:Disconnect() end
        end
        table.clear(Connections)
        pcall(cleanupMovement)
        Screen:Destroy()
    end
    destroyButton.MouseButton1Click:Connect(destroyGate)


    local function beginAuthorizedSession(token, data)
        if gate.destroyed or not Screen.Parent then
            Auth.token = nil
            sendGateLogout(token)
            return
        end
        Auth.token = token
        Auth.heartbeatSeconds = math.clamp(tonumber(data.heartbeat_seconds) or 15, 5, 60)
        Auth.timeoutSeconds = math.clamp(tonumber(data.timeout_seconds) or 45, 20, 180)
        Auth.lastServerOk = os.clock()
        Auth.authorized = true
        if overlay and overlay.Parent then
            Theme.bootAfterLogin(overlay, window)
        end

        if not Auth.heartbeatRunning then
            Auth.heartbeatRunning = true
            task.spawn(function()
                while Auth.authorized and not Auth.invalid and Screen.Parent do
                    task.wait(Auth.heartbeatSeconds)
                    if not Auth.authorized or Auth.invalid or not Screen.Parent then break end
                    local heartbeatData, statusCode = authRequest(
                        "/api/v1/client/heartbeat", "POST", nil, Auth.token
                    )
                    if heartbeatData and heartbeatData.state == "suspended" then
                        Auth.invalidReason = "License suspended permanently."
                        pcall(Theme.alert, "suspended", "Your Logic license was suspended.")
                        Auth.invalid = true
                        warn("[Logic Auth] License suspended. A new license is required.")
                        break
                    elseif statusCode == 403 or (heartbeatData and heartbeatData.error == "session_ended") then
                        Auth.invalidReason = "Application session ended."
                        pcall(Theme.alert, "ended", "Your Logic session ended.")
                        Auth.invalid = true
                        warn("[Logic Auth] Session ended by the server.")
                        break
                    elseif heartbeatData and heartbeatData.state == "active" and heartbeatData.authorized == true then
                        Auth.lastServerOk = os.clock()
                    elseif os.clock() - Auth.lastServerOk >= Auth.timeoutSeconds then
                        Auth.invalidReason = "Authentication server timeout."
                        pcall(Theme.alert, "timeout", "Logic could not reach its server for too long, so it was unloaded to stay safe.")
                        Auth.invalid = true
                        warn("[Logic Auth] Server heartbeat timed out; unloading protected features.")
                        break
                    end
                end
                Auth.heartbeatRunning = false
            end)
        end
        if not Auth.statusRunning then
            Auth.statusRunning = true
            task.spawn(function()
                local messages = {
                    banned = "Your Logic account was banned",
                    closed = "Your Logic session was closed.",
                    replaced = "Logic was started again on this device.",
                    revoked = "Your Logic license was revoked.",
                    expired = "Your Logic license has expired.",
                    deleted = "Your Logic account was deleted.",
                    ended = "Your Logic session ended.",
                }
                while Auth.authorized and not Auth.invalid and Screen.Parent do
                    task.wait(3)
                    if not Auth.authorized or Auth.invalid or not Screen.Parent then break end
                    local data = authRequest("/api/v1/client/status", "POST", { since = Auth.lastBroadcast or 0 }, Auth.token)
                    local state = type(data) == "table" and data.state or nil
                    local cast = state == "active" and type(data.broadcast) == "table" and data.broadcast or nil
                    if cast and type(cast.id) == "number" and type(cast.message) == "string" and cast.id > (Auth.lastBroadcast or 0) then
                        Auth.lastBroadcast = cast.id
                        Theme.broadcast(cast.message)
                    end
                    if type(state) == "string" and state ~= "active" and messages[state] then
                        local text = messages[state]
                        local reason = state == "banned" and type(data.reason) == "string" and data.reason ~= "" and data.reason or nil
                        if state == "banned" then
                            text = text .. (reason and (": " .. reason .. ".") or ".")
                        end
                        Auth.invalidReason = text
                        warn("[Logic Auth] " .. text)
                        if state == "deleted" then
                            Auth.wipe = true
                            pcall(Theme.alert, state, "Your Logic account was deleted.", nil,
                                "Logic was removed from this PC: every config and saved file is being deleted. You will be disconnected from this game in a few seconds.")
                            Auth.invalid = true
                            task.spawn(function()
                                local started = os.clock()
                                while Screen.Parent and os.clock() - started < 5 do task.wait(0.1) end
                                task.wait(0.3)
                                pcall(Theme.wipeFiles)
                                task.wait(4)
                                pcall(Theme.wipeFiles)
                                pcall(function() LocalPlayer:Kick("Your Logic account was deleted. All Logic files were removed from this PC.") end)
                            end)
                            break
                        end
                        pcall(Theme.alert, state, state == "banned" and "Your Logic account was banned." or messages[state], reason)
                        Auth.invalid = true
                        break
                    end
                end
                Auth.statusRunning = false
            end)
        end
    end

    local LOGIN_ERRORS = {
        rate_limited = "Too many attempts. Wait a few minutes before trying again.",
        invalid_credentials = "Incorrect username or password.",
        no_active_license = "This account has no active license, or it has expired. Redeem a key in your dashboard on the website.",
        session_limit = "Two sessions are already open on this account. Close them from your dashboard on the website.",
        hwid_mismatch = "This account is linked to another device. Reset HWID from your dashboard on the website.",
        hwid_required = "The server requires a valid device identifier. Check executor compatibility.",
    }

    local function attemptLogin(viaRemember)
        if authBusy or authPermanent or gate.destroyed then return end
        local deviceHwid = getDeviceHwid()
        if not deviceHwid then
            setAuthStatus("This executor does not expose a supported HWID provider. Authentication is unavailable.", "error")
            return
        end
        local username = string.lower((usernameBox.Text or ""):gsub("%s+", ""))
        local password = passwordBox.Text or ""
        local saved = gate.saved
        if not viaRemember and password == "" and saved and saved.remember and saved.username == username then
            viaRemember = true
        end
        local payload
        if viaRemember then
            if not (saved and saved.remember) then return end
            payload = { remember = saved.remember, hwid = deviceHwid }
        else
            if #username < 3 or #username > 24 or not username:match("^[%w_]+$") then
                setAuthStatus("Enter the username of your website account.", "error")
                return
            end
            if #password < 6 or #password > 128 then
                setAuthStatus("Enter your account password.", "error")
                return
            end
            payload = { username = username, password = password, hwid = deviceHwid, remember = gate.rememberMe }
        end
        payload.roblox_id = LocalPlayer.UserId
        payload.roblox_name = LocalPlayer.Name
        payload.place_id = game.PlaceId
        setAuthBusy(true)
        setAuthStatus(viaRemember and ("Signing in as " .. tostring(saved.username) .. "...") or "Signing in...", "info")
        task.spawn(function()
            local data, statusCode, requestError = authRequest("/api/v1/client/login", "POST", payload, nil)
            payload = nil
            if gate.destroyed or not Screen.Parent then
                if data and type(data.token) == "string" then sendGateLogout(data.token) end
                return
            end
            if not data then
                setAuthBusy(false)
                setAuthStatus("Connection error: " .. tostring(requestError or statusCode or "unknown"), "error")
                return
            end
            if data.error then
                setAuthBusy(false)
                if data.error == "remember_invalid" then
                    gate.saved = saved and saved.username and { username = saved.username } or nil
                    if gate.saved then writeSavedLogin(gate.saved.username, nil) else clearSavedLogin() end
                    setAuthStatus("Your saved login expired or was signed out. Enter your password.", "error")
                elseif data.error == "account_suspended" then
                    setAuthStatus("This account is suspended"
                        .. (type(data.reason) == "string" and (": " .. data.reason) or ".")
                        .. " Contact the administrator.", "error")
                else
                    setAuthStatus(LOGIN_ERRORS[data.error] or ("Authentication failed: " .. tostring(data.error)), "error")
                end
                return
            end
            if type(data.token) ~= "string" or #data.token ~= 64 or not data.token:match("^[a-f0-9]+$") then
                setAuthBusy(false)
                setAuthStatus("The server returned an invalid session token.", "error")
                return
            end

            local rememberToken = data.remember_token
            if type(rememberToken) == "string" and #rememberToken == 64 and rememberToken:match("^[a-f0-9]+$") then
                local savedName = type(data.username) == "string" and string.lower(data.username) or username
                gate.saved = { username = savedName, remember = rememberToken }
                if not writeSavedLogin(savedName, rememberToken) then
                    warn("[Logic Auth] This executor cannot save files; the login will not be remembered.")
                end
            elseif not viaRemember and not gate.rememberMe then
                gate.saved = nil
                clearSavedLogin()
            end
            passwordBox.Text = ""
            password = nil
            Auth.token = data.token
            Auth.heartbeatSeconds = math.clamp(tonumber(data.heartbeat_seconds) or 15, 5, 60)
            Auth.timeoutSeconds = math.clamp(tonumber(data.timeout_seconds) or 45, 20, 180)
            Auth.lastServerOk = os.clock()

            if data.state == "active" and data.authorized == true then
                beginAuthorizedSession(data.token, data)
                return
            elseif data.state ~= "conflict_pending" then
                Auth.token = nil
                setAuthBusy(false)
                setAuthStatus("The server did not authorize this session.", "error")
                return
            end

            revealGate()
            setAuthBusy(true, "Waiting for session...")
            setAuthStatus("Another Logic session is open on this account. Waiting for it to close...", "info")

            while Screen.Parent and not Auth.authorized and not Auth.invalid and not gate.destroyed do
                task.wait(math.min(Auth.heartbeatSeconds, 3))
                if not Screen.Parent or gate.destroyed then break end
                local heartbeatData, heartbeatStatus = authRequest(
                    "/api/v1/client/heartbeat", "POST", nil, Auth.token
                )
                if heartbeatData and heartbeatData.state == "active" and heartbeatData.authorized == true then
                    Auth.lastServerOk = os.clock()
                    beginAuthorizedSession(Auth.token, {
                        heartbeat_seconds = Auth.heartbeatSeconds,
                        timeout_seconds = Auth.timeoutSeconds,
                    })
                    return
                elseif heartbeatData and heartbeatData.state == "suspended" then
                    permanentAuthFailure("Account suspended. Contact the administrator.")
                    return
                elseif heartbeatStatus == 403 or (heartbeatData and heartbeatData.error == "session_ended") then
                    Auth.token = nil
                    setAuthBusy(false)
                    setAuthStatus("Session ended. Log in again.", "error")
                    return
                elseif not heartbeatData and os.clock() - Auth.lastServerOk >= Auth.timeoutSeconds then
                    Auth.token = nil
                    setAuthBusy(false)
                    setAuthStatus("Server connection timed out. Check your connection and try again.", "error")
                    return
                else
                    if heartbeatData and heartbeatData.state == "conflict_pending" and heartbeatData.authorized == false then
                        Auth.lastServerOk = os.clock()
                    elseif os.clock() - Auth.lastServerOk >= Auth.timeoutSeconds then
                        Auth.token = nil
                        setAuthBusy(false)
                        setAuthStatus("Server connection timed out. Check your connection and try again.", "error")
                        return
                    end
                    setAuthStatus("Another session is still active. Waiting for server authorization...", "info")
                end
            end
        end)
    end
    authButton.MouseButton1Click:Connect(function() attemptLogin(false) end)
    passwordBox.FocusLost:Connect(function(enterPressed)
        if enterPressed then attemptLogin(false) end
    end)

    gate.saved = readSavedLogin()
    if gate.saved then usernameBox.Text = gate.saved.username end
    if type(requestFunction) == "function" and gate.saved and gate.saved.remember then
        gate.hidden = true
        task.delay(6, function()
            if gate.hidden and not Auth.authorized and not gate.destroyed then revealGate() end
        end)
        task.defer(attemptLogin, true)
    else
        revealGate()
        if type(requestFunction) ~= "function" then
            setAuthStatus("This executor does not expose a supported HTTP request function.", "error")
        end
    end

    while (not Auth.authorized or Theme.boot.pending) and not Auth.invalid and Screen.Parent do
        task.wait(0.05)
    end
    if not Auth.authorized then return end
    if LocalPlayer.Character then
        task.spawn(setupCharacter, LocalPlayer.Character)
    end
end

Theme.loadStep(0.14, "Starting Logic...")

task.spawn(function()
    while Screen.Parent do
		Screen.Name = Theme.randomName()
		local overlay = Theme.overlayRef
		if overlay and overlay.Parent then overlay.Name = Theme.randomName() end
		task.wait(0.1)
	end
end)

local FOVCircle = Instance.new("Frame")
FOVCircle.Name = "FOVCircle"
FOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
FOVCircle.BackgroundTransparency = 1
FOVCircle.Active = false
FOVCircle.Visible = false
FOVCircle.Parent = Screen
Instance.new("UICorner", FOVCircle).CornerRadius = UDim.new(1, 0)
local FOVStroke = Instance.new("UIStroke")
FOVStroke.Parent = FOVCircle

local Marker = Instance.new("Frame")
Marker.Name = "TargetMarker"
Marker.AnchorPoint = Vector2.new(0.5, 0.5)
Marker.Size = UDim2.fromOffset(8, 8)
Marker.BackgroundColor3 = Color3.fromRGB(255, 70, 70)
Marker.BorderSizePixel = 0
Marker.Visible = false
Marker.Active = false
Marker.Parent = Screen
Instance.new("UICorner", Marker).CornerRadius = UDim.new(1, 0)

local MarkerVisible, MarkerX, MarkerY = false, nil, nil
local function setMarker(vis, x, y)
	if vis and H2D.markerColor ~= Config.MarkerColor then
		H2D.markerColor = Config.MarkerColor
		Marker.BackgroundColor3 = Config.MarkerColor
	end
	if vis and (Perf.visualDue or MarkerVisible ~= vis) and (x ~= MarkerX or y ~= MarkerY) then
		Marker.Position = UDim2.fromOffset(x, y)
		MarkerX, MarkerY = x, y
	end
	if MarkerVisible ~= vis then
		Marker.Visible = vis
		MarkerVisible = vis
	end
end

local A3DMarker = Instance.new("Frame")
A3DMarker.Name = "A3DTargetMarker"
A3DMarker.AnchorPoint = Vector2.new(0.5, 0.5)
A3DMarker.Size = UDim2.fromOffset(12, 12)
A3DMarker.BackgroundColor3 = Color3.fromRGB(0, 190, 255)
A3DMarker.BorderSizePixel = 0
A3DMarker.Visible = false
A3DMarker.Active = false
A3DMarker.ZIndex = 20
A3DMarker.Parent = Screen
Instance.new("UICorner", A3DMarker).CornerRadius = UDim.new(1, 0)
local A3DMarkerVisible, A3DMarkerX, A3DMarkerY = false, nil, nil
local function setA3DMarker(vis, x, y)
	if not vis and x == nil and H2D.rings.SelMarker3D then H2D.ring("SelMarker3D", 0, 0, false) end
	if not vis and x == nil and H2D.selAll and H2D.selAll.shown > 0 then H2D.selAllHide() end
	if not vis and x == nil and H2D.targetDiamond and H2D.targetDiamond.Visible then H2D.targetMark(0, 0, false) end
	if vis and H2D.marker3DColor ~= Config.A3DMarkerColor then
		H2D.marker3DColor = Config.A3DMarkerColor
		A3DMarker.BackgroundColor3 = Config.A3DMarkerColor
	end
	if vis and (Perf.visualDue or A3DMarkerVisible ~= vis) and (x ~= A3DMarkerX or y ~= A3DMarkerY) then
		A3DMarker.Position = UDim2.fromOffset(x, y)
		A3DMarkerX, A3DMarkerY = x, y
	end
	if A3DMarkerVisible ~= vis then
		A3DMarker.Visible = vis
		A3DMarkerVisible = vis
	end
end

H2D.rings = {}
function H2D.ring(name, x, y, vis, color)
	local ring = H2D.rings[name]
	if not ring then
		if not vis then return end
		local size = name == "SelMarker2D" and 8 or 12
		ring = Instance.new("Frame")
		ring.Name = name
		ring.AnchorPoint = Vector2.new(0.5, 0.5)
		ring.Size = UDim2.fromOffset(size, size)
		ring.BorderSizePixel = 0
		ring.Active = false
		ring.ZIndex = name == "SelMarker2D" and 1 or 20
		ring.Parent = Screen
		Instance.new("UICorner", ring).CornerRadius = UDim.new(1, 0)
		H2D.rings[name] = ring
	end
	if vis then
		if ring.BackgroundColor3 ~= color then ring.BackgroundColor3 = color end
		ring.Position = UDim2.fromOffset(x, y)
	end
	if ring.Visible ~= vis then ring.Visible = vis end
end

H2D.selAll = { pool = {}, shown = 0 }

function H2D.targetMark(x, y, vis, color)
	local mark = H2D.targetDiamond
	if not mark or not mark.Parent then
		if not vis then return end
		mark = Instance.new("Frame")
		mark.Name = "TargetMarker"
		mark.AnchorPoint = Vector2.new(0.5, 0.5)
		mark.Size = UDim2.fromOffset(11, 11)
		mark.Rotation = 45
		mark.BackgroundTransparency = 1
		mark.BorderSizePixel = 0
		mark.Active = false
		mark.ZIndex = 21
		mark.Parent = Screen
		local edge = Instance.new("UIStroke")
		edge.Thickness = 2
		edge.Parent = mark
		local core = Instance.new("Frame")
		core.Name = "Core"
		core.AnchorPoint = Vector2.new(0.5, 0.5)
		core.Position = UDim2.fromScale(0.5, 0.5)
		core.Size = UDim2.fromOffset(3, 3)
		core.BorderSizePixel = 0
		core.ZIndex = 21
		core.Parent = mark
		H2D.targetDiamond = mark
	end
	if vis then
		local edge = mark:FindFirstChildOfClass("UIStroke")
		if edge and edge.Color ~= color then edge.Color = color end
		local core = mark:FindFirstChild("Core")
		if core and core.BackgroundColor3 ~= color then core.BackgroundColor3 = color end
		mark.Position = UDim2.fromOffset(x, y)
	end
	if mark.Visible ~= vis then mark.Visible = vis end
end

function H2D.selAllHide()
	local S = H2D.selAll
	for i = 1, S.shown do
		local f = S.pool[i]
		if f then f.Visible = false end
	end
	S.shown = 0
end

function H2D.selAllDraw(points, color)
	local S = H2D.selAll
	for i, pt in ipairs(points) do
		local f = S.pool[i]
		if not f or not f.Parent then
			f = Instance.new("Frame")
			f.Name = "SelMarkerAll"
			f.AnchorPoint = Vector2.new(0.5, 0.5)
			f.Size = UDim2.fromOffset(9, 9)
			f.BackgroundTransparency = 1
			f.BorderSizePixel = 0
			f.Active = false
			f.ZIndex = 19
			f.Parent = Screen
			Instance.new("UICorner", f).CornerRadius = UDim.new(1, 0)
			local ring = Instance.new("UIStroke")
			ring.Thickness = 1.5
			ring.Parent = f
			S.pool[i] = f
		end
		local ring = f:FindFirstChildOfClass("UIStroke")
		if ring and ring.Color ~= color then ring.Color = color end
		f.Position = UDim2.fromOffset(pt.X, pt.Y)
		if not f.Visible then f.Visible = true end
	end
	for i = #points + 1, S.shown do
		local f = S.pool[i]
		if f then f.Visible = false end
	end
	S.shown = #points
end

H2D.pred = { obj = nil, x = 0, y = 0, t = 0, vx = 0, vy = 0, acc = 0 }
function H2D.predict(target)
	local st = H2D.pred
	local now = clock()
	local x, y = target.x, target.y
	if st.obj ~= target.obj or now - st.t > 0.4 then
		st.obj, st.x, st.y, st.t, st.vx, st.vy, st.acc = target.obj, x, y, now, 0, 0, 0
		return x, y
	end
	local span = now - st.t
	if span >= 1 / 240 then
		local mvx, mvy = (x - st.x) / span, (y - st.y) / span
		if mvx * mvx + mvy * mvy > 4e8 then mvx, mvy = st.vx, st.vy end
		local blend = 1 - math.exp(-span * 14)
		local nvx, nvy = st.vx + (mvx - st.vx) * blend, st.vy + (mvy - st.vy) * blend
		local ax, ay = (nvx - st.vx) / span, (nvy - st.vy) / span
		st.acc = st.acc + (math.sqrt(ax * ax + ay * ay) - st.acc) * (1 - math.exp(-span * 6))
		st.vx, st.vy, st.x, st.y, st.t = nvx, nvy, x, y, now
	end
	if not Config.A3DPredictionEnabled then return x, y end
	local speed = math.sqrt(st.vx * st.vx + st.vy * st.vy)
	if speed < 5 then return x, y end
	local lead, xDiv, yDiv
	if Config.A3DPredictionPing then
		lead, xDiv, yDiv = 1 / 30, 1, 1
	else
		lead = math.clamp(Config.A3DPredictionTime or 0, 0, 1)
		xDiv, yDiv = math.max(0.01, Config.A3DPredictionX or 1), math.max(0.01, Config.A3DPredictionY or 1)
	end
	local confidence = math.clamp(1 - st.acc / (speed * 6 + 40), 0.35, 1)
	return x + st.vx * lead * confidence / xDiv, y + st.vy * lead * confidence / yDiv
end

function H2D.selMarkerStep(tracking)
	local sel = H2D.lastSel
	local obj = sel and sel.obj
	if tracking or not Config.A3DSelMarker or not Config.SelMarker or not Config.AimMaster or not (obj and obj.Parent and H2D.members[obj]) then
		H2D.ring("SelMarker2D", 0, 0, false)
		return
	end
	local p, sz = obj.AbsolutePosition, obj.AbsoluteSize
	local fx, fy = 0.5, 0.5
	if Config.SelMarkerPoint == "Selected Point" and sel.sig and sel.sig.relX then fx, fy = sel.sig.relX, sel.sig.relY end
	local offX, offY = H2D.selectionOffset()
	H2D.ring("SelMarker2D", p.X + sz.X * fx + offX, p.Y + sz.Y * fy + offY, true, Config.SelMarkerColor)
end

local FOVState = {}
local function updateFOV()
	local S = FOVState

	if not (Config.AimMaster and Config.ShowFOV) then
		if S.visible then
			FOVCircle.Visible = false
			S.visible = false
		end
		return
	end
	if not S.visible then
		FOVCircle.Visible = true
		S.visible = true
	end

	local ox, oy
	if Config.FOVOrigin == "ScreenCenter" then
		local vs = Camera.ViewportSize
		ox, oy = vs.X / 2, vs.Y / 2
	else
		ox, oy = frameCursor()
	end

	local r = Config.FOVRadius
	if S.r ~= r then
		FOVCircle.Size = UDim2.fromOffset(r * 2, r * 2)
		S.r = r
	end
	if S.x ~= ox or S.y ~= oy then
		FOVCircle.Position = UDim2.fromOffset(ox, oy)
		S.x, S.y = ox, oy
	end

	local col = Config.FOVColor
	if S.col ~= col then
		FOVStroke.Color = col
		FOVCircle.BackgroundColor3 = col
		S.col = col
	end
	local th = Config.FOVThickness
	if S.th ~= th then FOVStroke.Thickness = th; S.th = th end
	local tr = Config.FOVTransparency
	if S.tr ~= tr then FOVStroke.Transparency = tr; S.tr = tr end
	local ft = Config.FOVFilled and Config.FOVFillTransparency or 1
	if S.ft ~= ft then FOVCircle.BackgroundTransparency = ft; S.ft = ft end
end

function H2D.nameKey(name)
	local cache = H2D.nameKeys
	local key = cache[name]
	if key then return key end
	local lowered = string.lower(name)
	if #lowered >= 8 and not string.find(lowered, "[^%x%-_{}]") then
		key = "#id"
	else
		key = (string.gsub(lowered, "[%d%s_%-#%.%(%)%[%]{}]", ""))
		if key == "" then key = "#num" end
	end
	if H2D.nameKeyCount >= 4096 then
		table.clear(cache)
		H2D.nameKeyCount = 0
	end
	cache[name] = key
	H2D.nameKeyCount += 1
	return key
end

function H2D.captureTags(instance)
	local tags = H2D.Collection:GetTags(instance)
	if #tags == 0 then return nil end
	return tags
end

function H2D.captureAttributeKeys(instance)
	local keys, n = nil, 0
	for key in pairs(instance:GetAttributes()) do
		if n >= 16 then break end
		keys = keys or {}
		n += 1
		keys[n] = key
	end
	return keys
end

function H2D.captureChildren(parent)
	local names, classes, n = {}, {}, 0
	for _, child in ipairs(parent:GetChildren()) do
		if n >= H2D.listCap then break end
		n += 1
		names[n], classes[n] = child.Name, child.ClassName
	end
	if n == 0 then return nil end
	return { names = names, classes = classes, count = n }
end

function H2D.containment(reference, parent)
	local found = 0
	for i = 1, reference.count do
		local child = parent:FindFirstChild(reference.names[i])
		if child and child.ClassName == reference.classes[i] then found += 1 end
	end
	return found / reference.count
end

function H2D.insetFor(sg, guiInset)
	if not Config.AutoInset then return 0, Config.ManualInsetY end
	if sg and sg.IgnoreGuiInset then return 0, 0 end
	return guiInset.X, guiInset.Y
end

function H2D.selectionOffset()
	if Config.AutoInset then
		local inset = GuiService:GetGuiInset()
		return inset.X, inset.Y
	end
	return 0, Config.ManualInsetY
end

function H2D.screenToCoreUI(sx, sy)
	local offsetX, offsetY = H2D.selectionOffset()
	return sx - offsetX, sy - offsetY
end

function H2D.signature(obj, sx, sy)
	local size = obj.AbsoluteSize
	local pos = obj.AbsolutePosition
	local sig = {
		name = obj.Name,
		key = H2D.nameKey(obj.Name),
		className = obj.ClassName,
		size = size,
		anchor = obj.AnchorPoint,
		active = obj.Active,
		interactable = obj.Interactable,
		color = obj.BackgroundColor3,
		ancestors = {},
		tags = H2D.captureTags(obj),
		attributeKeys = H2D.captureAttributeKeys(obj),
		children = H2D.captureChildren(obj),
		members = 0,
		anchorRef = setmetatable({ obj }, { __mode = "v" }),
	}
	if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then sig.image = obj.Image end
	local corner = obj:FindFirstChildOfClass("UICorner")
	if corner then sig.corner = corner.CornerRadius end

	local ancestor, depth = obj.Parent, 0
	while ancestor and ancestor ~= H2D.playerGui and depth < 12 do
		depth += 1
		sig.ancestors[depth] = { className = ancestor.ClassName, name = ancestor.Name }
		if ancestor:IsA("LayerCollector") then break end
		ancestor = ancestor.Parent
	end

	local pointX, pointY = H2D.screenToCoreUI(sx, sy)
	local rx, ry = 0.5, 0.5

	if size.X > 0 then
		rx = (pointX - pos.X) / size.X
		rx = (rx < -0.02 or rx > 1.02) and 0.5 or math.clamp(rx, 0, 1)
	end
	if size.Y > 0 then
		ry = (pointY - pos.Y) / size.Y
		ry = (ry < -0.02 or ry > 1.02) and 0.5 or math.clamp(ry, 0, 1)
	end
	sig.relX, sig.relY = rx, ry
	return sig
end

function H2D.sizeMatches(ref, size, mode)
	if mode == "Relaxed" then return true end
	local refMax = ref.X > ref.Y and ref.X or ref.Y
	local sizeMax = size.X > size.Y and size.X or size.Y

	if sizeMax < 1 or refMax < 1 then return mode ~= "Strict" end
	local strict = mode == "Strict"
	local tolerance = strict and math.max(2, refMax * 0.03) or math.max(3, refMax * 0.15)
	if abs(size.X - ref.X) <= tolerance and abs(size.Y - ref.Y) <= tolerance then return true end
	if strict then return false end
	local scale = sizeMax / refMax
	if scale < 0.05 or scale > 20 then return false end
	return abs(size.X / sizeMax - ref.X / refMax) <= 0.08 and abs(size.Y / sizeMax - ref.Y / refMax) <= 0.08
end

function H2D.structure(sig, obj)
	if obj.ClassName ~= sig.className then return false, "class" end
	local mode = Config.HitboxFamilyMatch
	if mode == "Strict" and obj.Name ~= sig.name then return false, "name" end
	if mode == "Relaxed" then return true end
	if not H2D.sizeMatches(sig.size, obj.AbsoluteSize, mode) then return false, "size" end

	local ancestors = sig.ancestors
	local levels = #ancestors
	local depth = Config.HitboxAncestorDepth
	if depth < levels then levels = depth end
	local ancestor = obj.Parent
	for i = 1, levels do
		if not ancestor or ancestor == H2D.playerGui then return false, "hierarchy" end
		local expected = ancestors[i]
		if ancestor.ClassName ~= expected.className then return false, "ancestor class" end
		if mode == "Strict" and ancestor.Name ~= expected.name then return false, "ancestor name" end
		ancestor = ancestor.Parent
	end
	return true
end

function H2D.similarity(sig, obj)
	local got, total = 0, 0
	total += 1; if obj.AnchorPoint == sig.anchor then got += 1 end
	total += 1; if obj.Active == sig.active then got += 1 end
	total += 1; if obj.Interactable == sig.interactable then got += 1 end
	total += 2
	local color, reference = obj.BackgroundColor3, sig.color
	if abs(color.R - reference.R) + abs(color.G - reference.G) + abs(color.B - reference.B) <= 0.12 then
		got += 2
	end
	if sig.image ~= nil then
		total += 3
		if obj.Image == sig.image then got += 3 end
	end
	local corner = sig.corner
	if corner then
		total += 2
		local other = obj:FindFirstChildOfClass("UICorner")
		if other then
			local radius = other.CornerRadius
			if abs(radius.Scale - corner.Scale) <= 0.06
				and abs(radius.Offset - corner.Offset) <= math.max(2, abs(corner.Offset) * 0.15) then
				got += 2
			end
		end
	end
	local tags = sig.tags
	if tags then
		local hit = 0
		for i = 1, #tags do
			if H2D.Collection:HasTag(obj, tags[i]) then hit += 1 end
		end
		total += 3
		got += 3 * hit / #tags
	end
	local keys = sig.attributeKeys
	if keys then
		local hit = 0
		for i = 1, #keys do
			if obj:GetAttribute(keys[i]) ~= nil then hit += 1 end
		end
		total += 2
		got += 2 * hit / #keys
	end
	if sig.children then
		total += 4
		got += 4 * H2D.containment(sig.children, obj)
	end
	return got / total
end

function H2D.evaluate(sig, obj)
	local ok, reason = H2D.structure(sig, obj)
	if not ok then return false, reason end
	local mode = Config.HitboxFamilyMatch
	if mode == "Relaxed" then return true end
	local score = H2D.similarity(sig, obj)
	if score < (H2D.minScore[mode] or H2D.minScore.Balanced) then return false, "similarity", score end
	return true, nil, score
end

function H2D.addMember(obj, sig)
	if not H2D.isPlayerGuiObject(obj) then return end
	local rec = TRec[obj]
	if not rec then
		addTarget(obj)
		rec = TRec[obj]
		if not rec then return end
		rec.extra = true
	end
	rec.sig = sig
	if H2D.members[obj] ~= rec then
		if H2D.members[obj] == nil then sig.members += 1 end
		H2D.members[obj] = rec
	end
	H2D.evalName(rec)
	H2D.unqueue(obj)
end

function H2D.dropMember(obj)
	local rec = H2D.members[obj]
	if not rec then return end
	H2D.members[obj] = nil
	local sig = rec.sig
	if sig then sig.members -= 1 end
	rec.sig = nil
	if TRec[obj] == rec then H2D.evalName(rec) end
	if rec.extra and TRec[obj] == rec then
		removeTarget(obj)

		if H2D.cacheOn and H2D.cacheable(obj) then addTarget(obj) end
	end
end

function H2D.enqueue(obj, deadline)
	if H2D.pendIndex[obj] then

		if deadline == nil then H2D.pendDeadline[obj] = nil end
		return
	end
	if H2D.pendCount >= 1536 then return end
	local n = H2D.pendCount + 1
	H2D.pendCount = n
	H2D.pend[n] = obj
	H2D.pendIndex[obj] = n
	H2D.pendDeadline[obj] = deadline
end

function H2D.unqueue(obj)
	local i = H2D.pendIndex[obj]
	if not i then return end
	local n = H2D.pendCount
	local last = H2D.pend[n]
	if i ~= n then
		H2D.pend[i] = last
		H2D.pendIndex[last] = i
	end
	H2D.pend[n] = nil
	H2D.pendIndex[obj] = nil
	H2D.pendDeadline[obj] = nil
	H2D.pendCount = n - 1
end

function H2D.clearPending()
	table.clear(H2D.pend)
	table.clear(H2D.pendIndex)
	table.clear(H2D.pendDeadline)
	H2D.pendCount = 0
	H2D.pendCursor = 1
end

function H2D.rebuildClasses()
	table.clear(H2D.classes)
	for i = 1, H2D.count do
		local class = H2D.sigs[i].className
		H2D.classes[class] = (H2D.classes[class] or 0) + 1
	end
end

function H2D.admissible(obj)
	local pg = H2D.playerGui
	if not pg then return false end
	local sg = obj:FindFirstAncestorOfClass("ScreenGui")
	return sg ~= nil and sg ~= Screen and sg:IsDescendantOf(pg)
end

function H2D.consider(obj, onlySig, fresh)
	if not obj or not obj:IsA("GuiObject") then return nil end
	if H2D.members[obj] then return true end
	local class = obj.ClassName
	if not H2D.classes[class] then return nil end
	local name = obj.Name
	local key = H2D.nameKey(name)
	local mode = Config.HitboxFamilyMatch
	local candidate, transient, admissible = false, false, nil
	for i = 1, H2D.count do
		local sig = H2D.sigs[i]

		if (onlySig == nil or sig == onlySig) and sig.className == class
			and (mode ~= "Strict" or name == sig.name or name == class) then
			local matched, reason, score = H2D.evaluate(sig, obj)
			if matched then
				if admissible == nil then admissible = H2D.admissible(obj) end
				if not admissible then return nil end
				H2D.addMember(obj, sig)
				return true
			end
			local threshold = H2D.minScore[mode] or H2D.minScore.Balanced
			if name == sig.name or key == sig.key
				or (reason == "similarity" and score and score >= threshold - 0.12) then
				candidate = true
			elseif fresh then
				transient = true
			end
		end
	end
	if candidate or transient then
		if admissible == nil then admissible = H2D.admissible(obj) end
		if not admissible then return nil end
		if candidate then
			H2D.enqueue(obj)
		else
			H2D.enqueue(obj, clock() + 2)
		end
		return false
	end
	return nil
end

function H2D.onAdded(d)
	if H2D.count == 0 then return end
	local classes = H2D.classes
	if classes[d.ClassName] then H2D.consider(d, nil, true) end

	local parent = d.Parent
	if parent and classes[parent.ClassName] and not H2D.members[parent] then
		H2D.consider(parent, nil, true)
	end
end

function H2D.onRemoving(d)
	if H2D.members[d] then H2D.dropMember(d) end
	if H2D.pendIndex[d] then H2D.unqueue(d) end
end

function H2D.connect()
	if H2D.conns[1] then return end
	H2D.conns[1] = H2D.playerGui.DescendantAdded:Connect(H2D.onAdded)
	H2D.conns[2] = H2D.playerGui.DescendantRemoving:Connect(H2D.onRemoving)
end

function H2D.disconnect()
	for i = 1, 2 do
		local c = H2D.conns[i]
		if c then
			c:Disconnect()
			H2D.conns[i] = nil
		end
	end
end

function H2D.seed(sig)
	local bucket = H2D.byClass[sig.className]
	if not bucket or bucket.live <= 0 then return end
	H2D.seedJobs[#H2D.seedJobs + 1] = {
		sig = sig,
		bucket = bucket,
		cursor = 1,
		last = bucket.count,
	}
end

function H2D.removeSeedJob(sig)
	local jobs = H2D.seedJobs
	for i = #jobs, 1, -1 do
		if jobs[i].sig == sig then table.remove(jobs, i) end
	end
	if H2D.seedCursor > #jobs then H2D.seedCursor = 1 end
end

function H2D.processSeeds()
	local jobs = H2D.seedJobs
	if #jobs == 0 then return end
	local budget = 256
	local t0 = clock()
	local jobIndex = H2D.seedCursor
	while budget > 0 and #jobs > 0 and (budget % 4 ~= 0 or clock() - t0 < 0.0005) do
		if jobIndex > #jobs then jobIndex = 1 end
		local job = jobs[jobIndex]
		local sig = job.sig
		local active = false
		for i = 1, H2D.count do
			if H2D.sigs[i] == sig then active = true; break end
		end
		if not active then
			table.remove(jobs, jobIndex)
		else
			local bucket = job.bucket
			local last = math.min(job.last, bucket.count)
			if job.cursor > last then
				table.remove(jobs, jobIndex)
			else
				local rec = bucket.list[job.cursor]
				job.cursor += 1
				budget -= 1

				if rec and rec.obj and rec.obj.Parent and rec.className == sig.className then
					H2D.consider(rec.obj, sig)
				end
				jobIndex += 1
			end
		end
	end
	H2D.seedCursor = jobIndex
end

function H2D.addSig(sig)
	H2D.count += 1
	H2D.sigs[H2D.count] = sig
	H2D.rebuildClasses()
	H2D.mode, H2D.depth = Config.HitboxFamilyMatch, Config.HitboxAncestorDepth
	H2D.connect()
	H2D.seed(sig)
end

function H2D.removeSig(sig)
	if H2D.lastSel and H2D.lastSel.sig == sig then H2D.lastSel = nil end
	H2D.removeSeedJob(sig)
	for i = 1, H2D.count do
		if H2D.sigs[i] == sig then
			table.remove(H2D.sigs, i)
			break
		end
	end
	H2D.count = #H2D.sigs
	local fix = H2D.fix
	table.clear(fix)
	for obj, rec in next, H2D.members do
		if rec.sig == sig then fix[#fix + 1] = obj end
	end
	for i = 1, #fix do H2D.dropMember(fix[i]) end
	table.clear(fix)
	H2D.rebuildClasses()
	if H2D.count == 0 then
		H2D.clearPending()
		H2D.disconnect()
	end
end

function H2D.clearAll()
	H2D.lastSel = nil
	local fix = H2D.fix
	table.clear(fix)
	for obj in next, H2D.members do fix[#fix + 1] = obj end
	for i = 1, #fix do H2D.dropMember(fix[i]) end
	table.clear(fix)
	table.clear(H2D.members)
	table.clear(H2D.sigs)
	H2D.count = 0
	table.clear(H2D.classes)
	table.clear(H2D.seedJobs)
	H2D.seedCursor = 1
	H2D.clearPending()
	H2D.disconnect()
end

function H2D.rebuild()
	H2D.mode, H2D.depth = Config.HitboxFamilyMatch, Config.HitboxAncestorDepth
	local fix = H2D.fix
	table.clear(fix)
	for obj in next, H2D.members do fix[#fix + 1] = obj end
	for i = 1, #fix do H2D.dropMember(fix[i]) end
	table.clear(fix)
	H2D.clearPending()
	table.clear(H2D.seedJobs)
	H2D.seedCursor = 1
	for i = 1, H2D.count do
		local sig = H2D.sigs[i]
		H2D.seed(sig)

		local anchor = sig.anchorRef[1]
		if anchor and not H2D.members[anchor] and H2D.isPlayerGuiObject(anchor) then
			H2D.addMember(anchor, sig)
		end
	end
end

function H2D.candAdd(rec)
	local n = H2D.candN + 1
	H2D.candN = n
	H2D.cand[n] = rec
	rec.candIdx = n
end

function H2D.candRemove(rec)
	local idx = rec.candIdx
	if not idx then return end
	local n = H2D.candN
	local last = H2D.cand[n]
	H2D.cand[idx] = last
	last.candIdx = idx
	H2D.cand[n] = nil
	H2D.candN = n - 1
	rec.candIdx = nil
end

function H2D.evalName(rec)
	local ok = nameMatches(rec.obj.Name)
	rec.nameOk = ok
	local want = ok or rec.sig ~= nil
	if want then
		if not rec.candIdx then H2D.candAdd(rec) end
	elseif rec.candIdx then
		H2D.candRemove(rec)
	end
end

function H2D.markYoung(rec)
	rec.youngUntil = clock() + 1
	local n = H2D.youngN + 1
	H2D.youngN = n
	H2D.young[n] = rec
end

function H2D.candStep()

	if H2D.nmMode ~= Config.NameMatch or H2D.nmName ~= Config.TargetName then
		H2D.nmMode, H2D.nmName = Config.NameMatch, Config.TargetName
		for i = 1, TCount do H2D.evalName(TList[i]) end
	end

	local y, now, i = H2D.young, clock(), 1
	while i <= H2D.youngN do
		local r = y[i]
		if TRec[r.obj] ~= r or now > r.youngUntil then
			local n = H2D.youngN
			y[i] = y[n]
			y[n] = nil
			H2D.youngN = n - 1
		else
			H2D.evalName(r)
			i += 1
		end
	end

	local total = TCount
	if total > 0 then
		local c = H2D.nameCursor
		local slice = total < 256 and total or 256
		for _ = 1, slice do
			if c > total then c = 1 end
			H2D.evalName(TList[c])
			c += 1
		end
		H2D.nameCursor = c
	end
end

function H2D.scanMembers()
	local scan, n = H2D.scan, 0
	for obj, rec in next, H2D.members do
		if TRec[obj] == rec then
			n += 1
			scan[n] = rec
		end
	end
	for i = n + 1, H2D.scanN do scan[i] = nil end
	H2D.scanN = n
	return scan, n
end

function H2D.revalidate()
	local fix = H2D.fix
	table.clear(fix)
	for obj, rec in next, H2D.members do

		if TRec[obj] ~= rec then fix[#fix + 1] = obj end
	end
	for i = 1, #fix do
		local obj = fix[i]
		local rec = H2D.members[obj]
		local sig = rec and rec.sig
		H2D.members[obj] = nil
		if sig then
			sig.members -= 1
			if H2D.isPlayerGuiObject(obj) then
				H2D.addMember(obj, sig)
			end
		end
	end
	table.clear(fix)
end

function H2D.processPending()
	if H2D.pendCount == 0 then return end
	local i = H2D.pendCursor
	local budget = H2D.pendCount < 24 and H2D.pendCount or 24
	local t0 = clock()
	local deadlines = H2D.pendDeadline
	for k = 1, budget do
		if k % 4 == 0 and clock() - t0 > 0.0004 then break end
		if H2D.pendCount == 0 then break end
		if i > H2D.pendCount then i = 1 end
		local obj = H2D.pend[i]
		local result = H2D.consider(obj)
		if result == nil then
			local limit = deadlines[obj]
			if limit and t0 < limit and obj.Parent then
				i += 1
			else
				H2D.unqueue(obj)
			end
		elseif result == true then
			H2D.unqueue(obj)
		else
			i += 1
		end
	end
	H2D.pendCursor = i
end

function H2D.sweep()
	local total = TCount
	if total == 0 then return end
	local classes, members, queued = H2D.classes, H2D.members, H2D.pendIndex
	local c = H2D.sweepCursor
	local visit = total < 384 and total or 384
	local checks = 0
	local t0 = clock()
	for _ = 1, visit do
		if c > total then c = 1 end
		local rec = TList[c]
		c += 1
		if rec and classes[rec.className] then
			local obj = rec.obj
			if obj.Parent and not members[obj] and not queued[obj] then
				checks += 1
				H2D.consider(obj)
				if checks >= 48 or (checks % 8 == 0 and clock() - t0 > 0.0005) then break end
			end
		end
	end
	H2D.sweepCursor = c
end

H2D.cacheOn = false
H2D.cacheConns = {}

function H2D.isPlayerGuiObject(obj)
	local pg = H2D.playerGui
	if not obj or not pg then return false end
	local ok, result = pcall(function()
		if not obj:IsA("GuiObject") then return false end
		if H2D.coreGui and (obj == H2D.coreGui or obj:IsDescendantOf(H2D.coreGui)) then return false end
		if not obj:IsDescendantOf(pg) then return false end

		local node = obj
		while node and node ~= pg do node = node.Parent end
		return node == pg
	end)
	return ok and result == true
end

function H2D.cacheable(d)
	return H2D.isPlayerGuiObject(d) and not d:IsDescendantOf(Screen)
		and d:FindFirstAncestorOfClass("ScreenGui") ~= nil
end

function H2D.markAncestors(d)
	local pg = H2D.playerGui
	local node = d.Parent
	while node and node ~= pg do
		local r = TRec[node]
		if r then r.vDirty = true end
		node = node.Parent
	end
end

function H2D.register(d, memo)
	if TRec[d] then return end
	local pg = H2D.playerGui
	local parent = d.Parent
	if not pg or not parent then return end
	local entry = memo and memo[parent]
	if entry == nil then
		local ancestors, n = {}, 0
		local hasScreenGui, foreign = false, false
		local node = parent
		while node and node ~= pg do

			if node == Screen or (node.ClassName == "ScreenGui" and node:GetAttribute(Theme.instTag) ~= nil) then foreign = true; break end
			if node.ClassName == "ScreenGui" then hasScreenGui = true end
			n += 1
			ancestors[n] = node
			node = node.Parent
		end
		if foreign or node ~= pg or not hasScreenGui then
			entry = false
		else
			local kinds = {}
			for i = 1, n do
				local a = ancestors[i]
				if a:IsA("CanvasGroup") then kinds[i] = 2
				elseif a:IsA("GuiObject") then kinds[i] = 1
				elseif a:IsA("LayerCollector") then kinds[i] = 3
				else kinds[i] = 0 end
			end
			entry = { ancestors, kinds }
		end
		if memo then memo[parent] = entry end
	end
	if entry then addTarget(d, entry[1], entry[2]) end
end

function H2D.cacheAdded(d)
	if not H2D.playerGui then return end
	if TCount > 0 then H2D.markAncestors(d) end
	if d:IsA("GuiObject") then
		H2D.register(d)
		local r = TRec[d]
		if r then H2D.markYoung(r) end
	end
end

function H2D.cacheRemoving(d)
	if TCount > 0 then H2D.markAncestors(d) end
	removeTarget(d)
end

function H2D.cacheStart()
	if H2D.cacheOn then return end
	local pg = H2D.resolvePlayerGui()
	if not pg then
		warn("[AimAssist] PlayerGui cache could not start: LocalPlayer has no PlayerGui instance")
		return
	end
	H2D.playerGui = pg
	H2D.cacheRoot = pg
	H2D.cacheOn = true
	H2D.cacheConns[1] = pg.DescendantAdded:Connect(H2D.cacheAdded)
	H2D.cacheConns[2] = pg.DescendantRemoving:Connect(H2D.cacheRemoving)

	H2D.job = { list = pg:GetDescendants(), i = 1, memo = {} }
end

function H2D.buildStep()
	local job = H2D.job
	if not job then return end
	local list, i = job.list, job.i
	local n = #list
	local memo = job.memo
	local t0 = clock()
	while i <= n do
		local d = list[i]
		list[i] = false
		i += 1
		if d and d.Parent and d:IsA("GuiObject") then H2D.register(d, memo) end
		if i % 16 == 0 and clock() - t0 > 0.0015 then break end
	end
	job.i = i
	if i > n then H2D.job = nil end
end

function H2D.cacheStop()
	if not H2D.cacheOn then return end
	H2D.cacheOn = false
	H2D.cacheRoot = nil
	H2D.job = nil
	H2D.clearAll()
	for i = 1, 2 do
		local c = H2D.cacheConns[i]
		if c then
			c:Disconnect()
			H2D.cacheConns[i] = nil
		end
	end
	for i = 1, TCount do
		local rec = TList[i]
		if rec and rec.cA then
			rec.cA:Disconnect()
			rec.cB:Disconnect()
		end
	end
	table.clear(TList)
	table.clear(TRec)
	table.clear(H2D.byClass)
	table.clear(H2D.visualQueue)
	H2D.visualHead, H2D.visualTail = 1, 0
	TCount = 0
	table.clear(H2D.cand)
	H2D.candN = 0
	table.clear(H2D.young)
	H2D.youngN = 0
	H2D.nameCursor = 1
	H2D.nmMode, H2D.nmName = nil, nil
end

function H2D.cacheSync()
	if not Config.AimMaster then
		if H2D.cacheOn then H2D.cacheStop() end
		return
	end

	local root = H2D.cacheRoot
	if H2D.cacheOn and root and root.Parent == LocalPlayer then
		if H2D.job then H2D.buildStep() end
		return
	end
	local pg = H2D.resolvePlayerGui()
	if pg and (not H2D.cacheOn or H2D.cacheRoot ~= pg) then
		H2D.cacheStop()
		H2D.playerGui = pg
		H2D.cacheStart()
		if H2D.job then H2D.buildStep() end
	elseif not pg then
		H2D.cacheStop()
	end
end

function H2D.step()
	if H2D.count == 0 then return end
	if not Config.AimMaster then
		H2D.clearAll()
		return
	end
	if H2D.mode ~= Config.HitboxFamilyMatch or H2D.depth ~= Config.HitboxAncestorDepth then
		H2D.rebuild()
	end
	H2D.revalidate()
	H2D.processSeeds()
	H2D.processPending()
	H2D.sweep()
end

H2D.cursorWords = { "cursor", "pointer", "crosshair", "reticle", "mouse" }

function H2D.areaHit(left, top, w, h, rot, sx, sy, circle, hw, hh)
	local rx, ry = w * 0.5, h * 0.5
	local px, py = sx - (left + rx), sy - (top + ry)
	if rot == 0 then
		if circle then
			local dx = abs(px) - rx
			if dx < 0 then dx = 0 end
			local dy = abs(py) - ry
			if dy < 0 then dy = 0 end
			return dx * dx + dy * dy <= hw * hw
		end
		return abs(px) <= rx + hw and abs(py) <= ry + hh
	end

	local r = math.rad(-rot)
	local c, s = math.cos(r), math.sin(r)
	local x, y = px * c - py * s, px * s + py * c
	if circle then
		local dx = abs(x) - rx
		if dx < 0 then dx = 0 end
		local dy = abs(y) - ry
		if dy < 0 then dy = 0 end
		return dx * dx + dy * dy <= hw * hw
	end
	local ac, as = abs(c), abs(s)
	if abs(x) > rx + hw * ac + hh * as then return false end
	if abs(y) > ry + hw * as + hh * ac then return false end
	if abs(x * c + y * s) > hw + rx * ac + ry * as then return false end
	if abs(-x * s + y * c) > hh + rx * as + ry * ac then return false end
	return true
end

function H2D.selectionHit(obj, sg, guiInset, sx, sy, circle, hw, hh)

	local p, size = obj.AbsolutePosition, obj.AbsoluteSize
	return H2D.areaHit(p.X, p.Y, size.X, size.Y,
		obj.AbsoluteRotation, sx, sy, circle, hw, hh)
end

function H2D.selectionClipOk(obj, sg, guiInset, sx, sy, circle, hw, hh)
	local ancestor = obj.Parent
	while ancestor and ancestor ~= sg do
		if ancestor:IsA("GuiObject") and ancestor.ClipsDescendants then
			if not H2D.selectionHit(ancestor, sg, guiInset, sx, sy, circle, hw, hh) then
				return false
			end
		end
		ancestor = ancestor.Parent
	end
	return true
end

function H2D.hit(obj, sg, gi, sx, sy, circle, hw, hh, relaxed)
	local ix, iy = H2D.insetFor(sg, gi)
	local p, s = obj.AbsolutePosition, obj.AbsoluteSize
	local rot = obj.AbsoluteRotation
	if H2D.areaHit(p.X + ix, p.Y + iy, s.X, s.Y, rot, sx, sy, circle, hw, hh) then return true end
	if relaxed and (ix ~= 0 or iy ~= 0) then
		return H2D.areaHit(p.X, p.Y, s.X, s.Y, rot, sx, sy, circle, hw, hh)
	end
	return false
end

function H2D.paint(obj)
	local o, fill = 0, false
	local bt = obj.BackgroundTransparency
	if bt < 1 then o, fill = 1 - bt, true end
	if obj:IsA("ImageLabel") or obj:IsA("ImageButton") then
		if obj.Image ~= "" then
			local v = 1 - obj.ImageTransparency
			if v > o then o = v end
			if v > 0 then fill = true end
		end
	elseif obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
		if obj.Text ~= "" then
			local v = 1 - obj.TextTransparency
			local strokeV = 1 - obj.TextStrokeTransparency
			if strokeV > v then v = strokeV end
			if v > o then o = v end
		end
	elseif obj:IsA("ViewportFrame") or obj:IsA("VideoFrame") then
		o, fill = 1, true
	end
	local stroke = obj:FindFirstChildOfClass("UIStroke")
	if stroke and stroke.Enabled then
		local v = (1 - stroke.Transparency) * 0.8
		if v > o then o = v end
		if v > 0 then fill = true end
	end
	if obj:IsA("CanvasGroup") then o *= 1 - obj.GroupTransparency end
	return o, (not fill) and o > 0
end

function H2D.cachedVisible(rec)
	local obj = rec and rec.obj
	if not obj or not obj.Parent or rec.root ~= H2D.playerGui then return false end
	if not obj.Visible then return false end
	local alpha = 1
	local ancestors, akind = rec.ancestors, rec.akind
	for i = 1, #ancestors do
		local node, k = ancestors[i], akind[i]
		if k == 3 then
			if not node.Enabled then return false end
		elseif k ~= 0 then
			if not node.Visible then return false end
			if k == 2 then
				alpha *= 1 - node.GroupTransparency
				if alpha <= 0.001 then return false end
			end
		end
	end
	local opacity = 1 - obj.BackgroundTransparency
	local ok = rec.okind
	if ok == 1 then
		if obj.Image ~= "" then
			local v = 1 - obj.ImageTransparency
			if v > opacity then opacity = v end
		end
	elseif ok == 2 then
		if obj.Text ~= "" then
			local v = 1 - obj.TextTransparency
			if v > opacity then opacity = v end
			v = 1 - obj.TextStrokeTransparency
			if v > opacity then opacity = v end
		end
	elseif ok == 3 then
		opacity = 1
	end
	local stroke = rec.ownStroke
	if stroke and stroke.Parent == obj and stroke.Enabled then
		local v = (1 - stroke.Transparency) * 0.8
		if v > opacity then opacity = v end
	end
	if rec.isCanvas then opacity *= 1 - obj.GroupTransparency end
	return opacity * alpha > 0.001
end

function H2D.minT(o, best)
	local k = classify(o)
	if k == 4 then
		local t = o.Transparency
		if t < best then best = t end
	elseif k then
		local t = o.BackgroundTransparency
		if t < best then best = t end
		if k == 2 then
			t = o.ImageTransparency
			if t < best then best = t end
		elseif k == 3 then
			t = o.TextTransparency
			if t < best then best = t end
		end
	end
	return best
end

H2D.cursorTolerance = 6
function H2D.pick(sx, sy)
	local camera = workspace.CurrentCamera
	local vs = camera and camera.ViewportSize
	local vw, vh = vs and vs.X or 1920, vs and vs.Y or 1080
	local areaMode = Config.HitboxSelection and Config.HitboxArea
	local circle = areaMode and Config.HitboxShape == "Circle"
	local ignoreBackdrops = Config.HitboxIgnoreBackdrops
	local minSize, maxSize = Config.MinSize, Config.MaxSize

	local stat = H2D.stat
	stat.playerGuiDescendants = nil
	stat.playerGuiGuiObjects = TCount
	stat.checked, stat.atCursor, stat.visibleAtCursor = 0, 0, 0
	stat.invisible, stat.clipped, stat.backdrops, stat.invalid = 0, 0, 0, 0
	stat.foreign, stat.rootError = 0, nil

	local pg = H2D.resolvePlayerGui()
	if not pg or not pg:IsA("PlayerGui") then
		stat.rootError = "LocalPlayer PlayerGui instance is unavailable"
		return nil
	end
	if not H2D.cacheOn or H2D.cacheRoot ~= pg then

		stat.rootError = "PlayerGui target cache is not ready for the current PlayerGui root; toggle 2D permission off/on"
		return nil
	end
	if H2D.job then
		stat.rootError = "PlayerGui cache is still being built (a few frames); try T again"
		return nil
	end

	local offsetX, offsetY = H2D.selectionOffset()
	local pointX, pointY = sx - offsetX, sy - offsetY
	stat.screenX, stat.screenY = sx, sy
	stat.guiX, stat.guiY = pointX, pointY

	local best, bestArea, bestSide
	local passes = areaMode and 1 or 2
	for pass = 1, passes do
		local hw, hh
		if areaMode then
			hw = Config.HitboxWidth * 0.5
			hh = circle and hw or Config.HitboxHeight * 0.5
		else
			hw = pass == 1 and 1 or H2D.cursorTolerance
			hh = hw
		end
		stat.checked, stat.atCursor, stat.visibleAtCursor = 0, 0, 0
		stat.invisible, stat.clipped, stat.backdrops, stat.invalid = 0, 0, 0, 0
		stat.foreign = 0
		best, bestArea, bestSide = nil, math.huge, math.huge

		for i = 1, TCount do
			local rec = TList[i]
			local obj = rec and rec.obj
			if obj and obj.Parent then
				stat.checked += 1
				local size = obj.AbsoluteSize
				local w, h = size.X, size.Y
				if w > 0 and h > 0 then
					local pos = obj.AbsolutePosition
					if H2D.areaHit(pos.X, pos.Y, w, h, obj.AbsoluteRotation,
						pointX, pointY, circle, hw, hh) then
						stat.atCursor += 1
						if not H2D.cachedVisible(rec) then
							stat.invisible += 1
						else
							local sg = obj:FindFirstAncestorOfClass("ScreenGui")
							if not sg or not sg:IsDescendantOf(pg) then
								stat.foreign += 1
							elseif not H2D.selectionClipOk(obj, sg, nil, pointX, pointY, circle, hw, hh) then
								stat.clipped += 1
							elseif ignoreBackdrops and w >= vw * 0.9 and h >= vh * 0.9 then
								stat.backdrops += 1
							else
								local longest = w > h and w or h
								if longest <= minSize or (maxSize > 0 and longest > maxSize) then

									stat.invalid += 1
								else
									stat.visibleAtCursor += 1
									local area = w * h
									if area < bestArea or (area == bestArea and longest < bestSide) then
										best, bestArea, bestSide = obj, area, longest
									end
								end
							end
						end
					end
				end
			end
		end
		if best then break end
	end

	return best
end

function H2D.tooBig(obj)
	local camera = workspace.CurrentCamera
	local vs = camera and camera.ViewportSize
	if not (obj and vs) then return false end
	local sz = obj.AbsoluteSize
	return sz.X * sz.Y >= vs.X * vs.Y * 0.35
end

function H2D.press()
	if not Config.AimMaster then return false end
	local sx, sy = getCursorXY()
	local obj = H2D.pick(sx, sy)
	if obj and H2D.tooBig(obj) and not H2D.members[obj] then obj = nil end
	if not obj then
		local st = H2D.stat
		H2D.lastMsg = string.format("T: no trackable PlayerGui target under the cursor | cached GuiObjects %d | checked %d | geometric hits %d | visible hits %d | rejected by validation %d",
			st.playerGuiGuiObjects or 0, st.checked or 0,
			st.atCursor or 0, st.visibleAtCursor or 0, st.invalid or 0)
		if st.rootError then H2D.lastMsg = H2D.lastMsg .. " | " .. tostring(st.rootError) end
		H2D.hint = (st.invalid or 0) > 0 and "T: object found but rejected by Target Validation (size)"
			or "T: no visible target under the cursor"
		H2D.hintUntil = clock() + 6
		return false
	end
	H2D.lastMsg = nil
	H2D.hint = nil

	local member = H2D.members[obj]
	if member and member.sig then
		H2D.removeSig(member.sig)
		return true
	end

	if not Config.HitboxMulti then H2D.clearAll() end
	if H2D.count >= H2D.maxFamilies then H2D.removeSig(H2D.sigs[1]) end
	local sig = H2D.signature(obj, sx, sy)
	H2D.addSig(sig)
	H2D.addMember(obj, sig)
	H2D.lastSel = { obj = obj, sig = sig }

	if not (Config.HitboxSelection and Config.HitboxArea) and Config.OnlyInFOV then
		local ox, oy = sx, sy
		if Config.FOVOrigin == "ScreenCenter" then
			local cam = workspace.CurrentCamera
			if cam then ox, oy = cam.ViewportSize.X * 0.5, cam.ViewportSize.Y * 0.5 end
		end
		local offX, offY = H2D.selectionOffset()
		local p, s = obj.AbsolutePosition, obj.AbsoluteSize
		local fx, fy = 0.5, 0.5
		if Config.HitboxAimPoint == "Selected Point" and sig.relX then fx, fy = sig.relX, sig.relY end
		local ddx = p.X + s.X * fx + offX - ox
		local ddy = p.Y + s.Y * fy + offY - oy
		if ddx * ddx + ddy * ddy > Config.FOVRadius * Config.FOVRadius then
			H2D.hint = "Aim point outside FOV: increase FOV radius or disable Only Target Inside FOV"
			H2D.hintUntil = clock() + 6
		end
	end

	return true
end

function H2D.info()
	local total = 0
	for i = 1, H2D.count do total += H2D.sigs[i].members end
	local first = H2D.sigs[1]
	if H2D.count == 1 then
		return string.format("%s x%d", first.name, total)
	end
	return string.format("%d families x%d", H2D.count, total)
end

function H2D.updateArea()
	local S = H2D.area
	if not (Config.AimMaster and Config.HitboxSelection and Config.HitboxArea) then
		if S.visible then
			S.frame.Visible = false
			S.visible = false
		end
		return
	end
	local frame = S.frame
	if not frame then
		frame = Instance.new("Frame")
		frame.Name = "HitboxSelection2D"
		frame.AnchorPoint = Vector2.new(0.5, 0.5)
		frame.BackgroundTransparency = 1
		frame.BorderSizePixel = 0
		frame.Active = false
		frame.Visible = false
		frame.ZIndex = 18
		frame.Parent = Screen
		local stroke = Instance.new("UIStroke")
		stroke.Color = Config.HitboxAreaColor
		stroke.Thickness = 2
		stroke.Transparency = 0.05
		stroke.Parent = frame
		S.stroke, S.color = stroke, Config.HitboxAreaColor
		S.corner = Instance.new("UICorner")
		S.corner.CornerRadius = UDim.new(0, 0)
		S.corner.Parent = frame
		S.frame = frame
	end
	if not S.visible then
		frame.Visible = true
		S.visible = true
	end
	if S.color ~= Config.HitboxAreaColor then
		S.color = Config.HitboxAreaColor
		S.stroke.Color = S.color
	end
	local cx, cy = frameCursor()
	local circle = Config.HitboxShape == "Circle"
	local w = Config.HitboxWidth
	local h = circle and w or Config.HitboxHeight
	if S.circle ~= circle then
		S.corner.CornerRadius = circle and UDim.new(1, 0) or UDim.new(0, 0)
		S.circle = circle
	end
	if S.w ~= w or S.h ~= h then
		frame.Size = UDim2.fromOffset(w, h)
		S.w, S.h = w, h
	end
	if S.x ~= cx or S.y ~= cy then
		frame.Position = UDim2.fromOffset(cx, cy)
		S.x, S.y = cx, cy
	end
end

local A3DGroup = {
	list = {},
	index = {},
	count = 0,
	activeSignature = nil,
	aimOffsetNormalized = nil,
	seedSnapshot = nil,

	syncBudget = 0.0005,
	reconcileBatch = 200,
	auditInterval = 5,
	auditChunk = 400,
	syncCursor = 1,
	reconcileCursor = 1,
	auditList = nil,
	auditIndex = 1,
	auditFound = 0,
	auditSignature = nil,
	auditNext = 0,

	young = {},
	youngTtl = 3,

	nameKeys = {},
	nameKeyCount = 0,

	validCount = 0,
	eligibleCount = 0,
}

function Perf.apply()
	local profile = Perf.Profiles[Config.CPUMode] or Perf.Profiles["High CPU"]
	Perf.mode = Config.CPUMode
	Perf.vAccum = 0
	Perf.visualDue = true
	Perf.visual = profile.visual
	Perf.status = profile.status
end
Perf.apply()

function A3DGroup.nameKey(name)
	local cache = A3DGroup.nameKeys
	local key = cache[name]
	if key then return key end
	local lowered = string.lower(name)
	if #lowered >= 8 and not string.find(lowered, "[^%x%-_{}]") then
		key = "#id"
	else
		key = (string.gsub(lowered, "[%d%s_%-#%.%(%)%[%]{}]", ""))
		if key == "" then key = "#num" end
	end
	if A3DGroup.nameKeyCount >= 8192 then
		table.clear(cache)
		A3DGroup.nameKeyCount = 0
	end
	cache[name] = key
	A3DGroup.nameKeyCount += 1
	return key
end

function A3DGroup.sameName(signature, part)
	if part.Name == signature.partName then return true end
	if Config.A3DFamilyMatch == "Strict" then return false end
	return A3DGroup.nameKey(part.Name) == signature.partKey
end

function A3DGroup.sameAncestorName(expected, actual)
	if expected == actual then return true end
	if Config.A3DFamilyMatch == "Strict" then return false end
	return A3DGroup.nameKey(actual) == A3DGroup.nameKey(expected)
end

function A3DGroup.sizeMatches(reference, size, mode)
	if mode == "Relaxed" then return true end
	local refMax = math.max(reference.X, reference.Y, reference.Z)
	local strict = mode == "Strict"
	local tolerance = strict and math.max(0.05, refMax * 0.03) or math.max(0.1, refMax * 0.15)
	if math.abs(size.X - reference.X) <= tolerance
		and math.abs(size.Y - reference.Y) <= tolerance
		and math.abs(size.Z - reference.Z) <= tolerance then
		return true
	end
	if strict then return false end
	local sizeMax = math.max(size.X, size.Y, size.Z)
	if refMax < 0.0001 or sizeMax < 0.0001 then return false end
	local scale = sizeMax / refMax
	if scale < 0.05 or scale > 20 then return false end
	return math.abs(size.X / sizeMax - reference.X / refMax) <= 0.06
		and math.abs(size.Y / sizeMax - reference.Y / refMax) <= 0.06
		and math.abs(size.Z / sizeMax - reference.Z / refMax) <= 0.06
end

function A3DGroup.queueYoung(part)
	local signature = A3DGroup.activeSignature
	if not signature or A3DGroup.index[part] then return end
	if part.ClassName ~= signature.className then return end
	if A3DGroup.nameKey(part.Name) ~= signature.partKey and part.Name ~= part.ClassName then return end
	local young = A3DGroup.young
	if #young >= 256 then table.remove(young, 1) end
	young[#young + 1] = { part = part, expires = clock() + A3DGroup.youngTtl }
end

local T3DList, T3DCount, T3DRec = {}, 0, {}

local T3DByNameClass = {}
local function get3DBucket(part, create)
	local nameKey = A3DGroup.nameKey(part.Name)
	local byClass = T3DByNameClass[nameKey]
	if not byClass then
		if not create then return nil end
		byClass = {}
		T3DByNameClass[nameKey] = byClass
	end
	local bucket = byClass[part.ClassName]
	if not bucket and create then
		bucket = { list = {}, index = {}, count = 0 }
		byClass[part.ClassName] = bucket
	end
	return bucket
end
local Pool3D, Pool3DUsed = {}, 0
local gCur3D = nil
local Cached3DBest = nil
local Last3DScan = 0
local ShouldStop3DSeed = false
local HasSeeded3D = false
local Is3DSeedRunning = false
local SeedGeneration = 0

local function clear3DPool()
	for i = 1, Pool3DUsed do
		Pool3D[i].part = nil
	end
	Pool3DUsed = 0
	gCur3D = nil
	Cached3DBest = nil
end

local function get3DTransparency(part)

	return 1 - (1 - part.Transparency) * (1 - part.LocalTransparencyModifier)
end

local function add3DTarget(obj)
	if not obj:IsA("BasePart") or not obj:IsDescendantOf(workspace) or T3DRec[obj] then return end
	T3DCount += 1
	local transparency = get3DTransparency(obj)
	local rec = {
		part = obj,
		idx = T3DCount,
		lastPosition = obj.Position,
		lastSize = obj.Size,
		lastTransparency = transparency,
		minTransparency = transparency,
		lastChange = clock(),
	}
	T3DList[T3DCount] = rec
	T3DRec[obj] = rec
	local bucket = get3DBucket(obj, true)
	bucket.count += 1
	bucket.list[bucket.count] = obj
	bucket.index[obj] = bucket.count
	rec.bucket = bucket
	rec.bucketName = A3DGroup.nameKey(obj.Name)
	rec.bucketClass = obj.ClassName
	if A3DGroup.register and not A3DGroup.register(obj) then A3DGroup.queueYoung(obj) end
end

local function remove3DTarget(obj)
	if A3DGroup.remove then A3DGroup.remove(obj) end
	local rec = T3DRec[obj]
	if rec then
		T3DRec[obj] = nil
		local last = T3DList[T3DCount]
		if last then
			T3DList[rec.idx] = last
			last.idx = rec.idx
		end
		T3DList[T3DCount] = nil
		T3DCount -= 1

		local bucket = rec.bucket
		local bucketIndex = bucket and bucket.index[obj]
		if bucketIndex then
			local bucketLast = bucket.list[bucket.count]
			if bucketLast and bucketIndex ~= bucket.count then
				bucket.list[bucketIndex] = bucketLast
				bucket.index[bucketLast] = bucketIndex
			end
			bucket.list[bucket.count] = nil
			bucket.index[obj] = nil
			bucket.count -= 1
			if bucket.count == 0 then
				local byClass = T3DByNameClass[rec.bucketName]
				if byClass then
					byClass[rec.bucketClass] = nil
					if next(byClass) == nil then T3DByNameClass[rec.bucketName] = nil end
				end
			end
		end
	end

	local selectedPart = Target3D and Target3D.part
	if selectedPart and (selectedPart == obj or selectedPart:IsDescendantOf(obj)) then

		local model = selectedPart:FindFirstAncestorOfClass("Model")
		A3DLostTargetIdentity = {
			modelName = model and model.Name or nil,
			partName = selectedPart.Name,
			parentName = selectedPart.Parent and selectedPart.Parent.Name or nil,
			position = selectedPart.Position,
			groupSignature = Target3D.groupSignature or A3DGroup.signature(selectedPart),
		}

		Target3D = nil
		PickJob = nil
		clear3DPool()
		Cached3DBest = nil
		Last3DScan = 0
		A3DAutoAcquireSuppressed = false
		setA3DMarker(false)
	end
end

bind(workspace.DescendantAdded, function(obj)

	if Config.A3DMaster or Is3DSeedRunning then
		if obj:IsA("BasePart") then add3DTarget(obj) end
	end
end)
bind(workspace.DescendantRemoving, function(obj)
	remove3DTarget(obj)
end)

local function stop3DSeed()
	SeedGeneration += 1
	Is3DSeedRunning = false
	A3DGroup.seedSnapshot = nil
end

local function clear3DCache()
	for i = 1, T3DCount do
		local rec = T3DList[i]
		if rec and rec.part then T3DRec[rec.part] = nil end
		T3DList[i] = nil
	end
	T3DCount = 0
	table.clear(T3DByNameClass)
	clear3DPool()
	HasSeeded3D = false
	A3DGroup.seedSnapshot = nil
	Last3DScan = 0
end

local function start3DSeed()
	if HasSeeded3D or Is3DSeedRunning or ShouldStop3DSeed then return end
	SeedGeneration += 1
	local generation = SeedGeneration
	Is3DSeedRunning = true

	local descendants = workspace:GetDescendants()
	A3DGroup.seedSnapshot = descendants
	task.spawn(function()
		local i = 1
		while i <= #descendants do
			if ShouldStop3DSeed or generation ~= SeedGeneration or not Config.A3DMaster then
				if generation == SeedGeneration then Is3DSeedRunning = false end
				return
			end
			local last = math.min(i + 399, #descendants)
			for j = i, last do
				local obj = descendants[j]
				if obj:IsA("BasePart") then add3DTarget(obj) end
			end
			i = last + 1
			task.wait()
		end
		if generation == SeedGeneration then
			Is3DSeedRunning = false
			HasSeeded3D = true
			A3DGroup.seedSnapshot = nil
		end
	end)
end

A3DGroup.CollectionService = game:GetService("CollectionService")
A3DGroup.deep = setmetatable({}, { __mode = "k" })
A3DGroup.appliedMode = nil
A3DGroup.youngWindow = 1.0
A3DGroup.memoTtl = 0.5
A3DGroup.minScore = { Strict = 0.85, Balanced = 0.62 }
A3DGroup.listCap = 48

function A3DGroup.nearestModel(part)
	local ancestor = part.Parent
	while ancestor and ancestor ~= workspace do
		if ancestor:IsA("Model") then return ancestor end
		ancestor = ancestor.Parent
	end
	return nil
end

function A3DGroup.captureTags(instance)
	local tags = A3DGroup.CollectionService:GetTags(instance)
	if #tags == 0 then return nil end
	return tags
end

function A3DGroup.captureAttributeKeys(instance)
	local keys, n = nil, 0
	for key in pairs(instance:GetAttributes()) do
		if n >= 16 then break end
		keys = keys or {}
		n += 1
		keys[n] = key
	end
	return keys
end

function A3DGroup.captureChildren(parent, skip)
	local names, classes, n = {}, {}, 0
	for _, child in ipairs(parent:GetChildren()) do
		if child ~= skip then
			if n >= A3DGroup.listCap then break end
			n += 1
			names[n], classes[n] = child.Name, child.ClassName
		end
	end
	if n == 0 then return nil end
	return { names = names, classes = classes, count = n }
end

function A3DGroup.containment(reference, parent)
	local count = reference.count
	local found = 0
	for i = 1, count do
		local child = parent:FindFirstChild(reference.names[i])
		if child and child.ClassName == reference.classes[i] then found += 1 end
	end
	return found / count
end

function A3DGroup.signature(part)
	if not part or not part:IsA("BasePart") then return nil end
	local signature = {
		partName = part.Name,
		partKey = A3DGroup.nameKey(part.Name),
		className = part.ClassName,
		size = part.Size,
		ancestors = {},
		modelScoped = false,

		deep = true,
		anchored = part.Anchored,
		canCollide = part.CanCollide,
		canQuery = part.CanQuery,
		canTouch = part.CanTouch,
		massless = part.Massless,
		material = part.Material,
		color = part.Color,
		reflectance = part.Reflectance,
		collisionGroup = part.CollisionGroup,
		tags = A3DGroup.captureTags(part),
		attributeKeys = A3DGroup.captureAttributeKeys(part),
		children = A3DGroup.captureChildren(part, nil),
	}
	if part.ClassName == "Part" then signature.shape = part.Shape end
	if part:IsA("MeshPart") then signature.meshId = part.MeshId end
	local special = part:FindFirstChildWhichIsA("SpecialMesh")
	if special then
		signature.specialMesh = { meshType = special.MeshType, meshId = special.MeshId }
	end

	local ancestor = part.Parent
	local depth = 0
	while ancestor and ancestor ~= workspace do
		depth += 1
		local isModel = ancestor:IsA("Model")
		signature.ancestors[depth] = {
			className = ancestor.ClassName,
			name = not isModel and ancestor.Name or nil,
			isModel = isModel,
		}
		if isModel then
			signature.modelScoped = true
			break
		end
		ancestor = ancestor.Parent
	end

	local model = A3DGroup.nearestModel(part)
	if model then
		signature.hasHumanoid = model:FindFirstChildOfClass("Humanoid") ~= nil
		signature.isCharacter = Players:GetPlayerFromCharacter(model) ~= nil
		signature.modelTags = A3DGroup.captureTags(model)
		signature.modelAttributeKeys = A3DGroup.captureAttributeKeys(model)
		if part.Parent == model then
			signature.siblings = A3DGroup.captureChildren(model, part)
		end
	end
	return signature
end

function A3DGroup.evaluateStructure(signature, part)
	if not signature or not part or not part:IsA("BasePart") then return false, "not a BasePart" end
	if not A3DGroup.sameName(signature, part) then return false, "part name" end
	if part.ClassName ~= signature.className then return false, "part class" end
	local referenceSize = signature.size
	if referenceSize and not A3DGroup.sizeMatches(referenceSize, part.Size, Config.A3DFamilyMatch) then
		return false, "size"
	end

	local ancestors = signature.ancestors or {}
	local ancestor = part.Parent
	local levels = math.clamp(math.floor(Config.A3DAncestorDepth or 10), 0, 10)
	if levels < 10 and levels < #ancestors then
		for depth = 1, levels do
			local expected = ancestors[depth]
			if not ancestor or ancestor == workspace then return false, "hierarchy depth" end
			if ancestor.ClassName ~= expected.className then return false, "ancestor class" end
			if not expected.isModel and expected.name and not A3DGroup.sameAncestorName(expected.name, ancestor.Name) then
				return false, "ancestor name"
			end
			if expected.isModel then return true end
			ancestor = ancestor.Parent
		end
		return true
	end
	for depth = 1, #ancestors do
		local expected = ancestors[depth]
		if not ancestor or ancestor == workspace then return false, "hierarchy depth" end
		if ancestor.ClassName ~= expected.className then return false, "ancestor class" end

		if not expected.isModel and expected.name and not A3DGroup.sameAncestorName(expected.name, ancestor.Name) then
			return false, "ancestor name"
		end
		ancestor = ancestor.Parent
		if expected.isModel then

			return true
		end
	end

	if not signature.modelScoped and (ancestor == workspace or ancestor == nil) then return true end
	return false, "hierarchy"
end

function A3DGroup.compare(signature, part, mode)
	local model = A3DGroup.nearestModel(part)

	if signature.isCharacter ~= nil then
		local isCharacter = model ~= nil and Players:GetPlayerFromCharacter(model) ~= nil
		if isCharacter ~= signature.isCharacter then return false, "player character" end
	end
	if signature.shape ~= nil and part.Shape ~= signature.shape then return false, "shape" end
	if signature.meshId ~= nil and part.MeshId ~= signature.meshId then return false, "mesh" end
	local special = signature.specialMesh
	if special then
		local mesh = part:FindFirstChildWhichIsA("SpecialMesh")
		if not mesh or mesh.MeshType ~= special.meshType or mesh.MeshId ~= special.meshId then
			return false, "special mesh"
		end
	end

	local got, total = 0, 0
	total += 3; if part.Anchored == signature.anchored then got += 3 end
	total += 2; if part.CanCollide == signature.canCollide then got += 2 end
	total += 2; if part.CanQuery == signature.canQuery then got += 2 end
	total += 1; if part.CanTouch == signature.canTouch then got += 1 end
	total += 1; if part.Massless == signature.massless then got += 1 end
	total += 2; if part.Material == signature.material then got += 2 end
	total += 2; if part.CollisionGroup == signature.collisionGroup then got += 2 end
	total += 1; if math.abs(part.Reflectance - signature.reflectance) <= 0.05 then got += 1 end
	total += 2
	local color, reference = part.Color, signature.color
	if math.abs(color.R - reference.R) + math.abs(color.G - reference.G) + math.abs(color.B - reference.B) <= 0.12 then
		got += 2
	end

	local collection = A3DGroup.CollectionService
	local tags = signature.tags
	if tags then
		local hit = 0
		for i = 1, #tags do
			if collection:HasTag(part, tags[i]) then hit += 1 end
		end
		total += 3
		got += 3 * hit / #tags
	end
	local modelTags = signature.modelTags
	if modelTags then
		total += 2
		if model then
			local hit = 0
			for i = 1, #modelTags do
				if collection:HasTag(model, modelTags[i]) then hit += 1 end
			end
			got += 2 * hit / #modelTags
		end
	end
	local attributeKeys = signature.attributeKeys
	if attributeKeys then
		local hit = 0
		for i = 1, #attributeKeys do
			if part:GetAttribute(attributeKeys[i]) ~= nil then hit += 1 end
		end
		total += 2
		got += 2 * hit / #attributeKeys
	end
	local modelAttributeKeys = signature.modelAttributeKeys
	if modelAttributeKeys then
		total += 1
		if model then
			local hit = 0
			for i = 1, #modelAttributeKeys do
				if model:GetAttribute(modelAttributeKeys[i]) ~= nil then hit += 1 end
			end
			got += 1 * hit / #modelAttributeKeys
		end
	end
	if signature.children then
		total += 4
		got += 4 * A3DGroup.containment(signature.children, part)
	end
	if signature.siblings then
		total += 4
		if model and part.Parent == model then
			got += 4 * A3DGroup.containment(signature.siblings, model)
		end
	end
	if signature.hasHumanoid ~= nil then
		total += 3
		if model and (model:FindFirstChildOfClass("Humanoid") ~= nil) == signature.hasHumanoid then got += 3 end
	end

	local score = got / total
	if score < (A3DGroup.minScore[mode] or A3DGroup.minScore.Balanced) then
		return false, "similarity", score
	end
	return true, nil, score
end

function A3DGroup.evaluateDeep(signature, part, mode)
	local now = clock()
	local memo = A3DGroup.deep[part]
	if memo and memo.signature == signature and memo.mode == mode then
		if now - memo.checked < A3DGroup.memoTtl and (memo.ok or now - memo.first > A3DGroup.youngWindow) then
			return memo.ok, memo.reason, memo.score
		end
	else
		memo = { first = now, signature = signature, mode = mode }
		A3DGroup.deep[part] = memo
	end
	local ok, reason, score = A3DGroup.compare(signature, part, mode)
	memo.checked, memo.ok, memo.reason, memo.score = now, ok, reason, score
	return ok, reason, score
end

function A3DGroup.evaluate(signature, part)
	local ok, reason = A3DGroup.evaluateStructure(signature, part)
	if not ok then return false, reason end
	local mode = Config.A3DFamilyMatch
	if mode == "Relaxed" or not signature.deep then return true end
	return A3DGroup.evaluateDeep(signature, part, mode)
end

function A3DGroup.matches(signature, part)
	return (A3DGroup.evaluate(signature, part))
end

function A3DGroup.nameMatches(part)
	local mode = Config.A3DNameMatch or "Any"
	if mode == "Any" then return true end
	local wanted = string.lower(tostring(Config.A3DTargetName or ""))
	local function matches(name)
		name = tostring(name or "")
		if mode == "Contains" then
			return string.find(string.lower(name), wanted, 1, true) ~= nil
		end
		return string.lower(name) == wanted
	end
	if matches(part.Name) then return true end
	local ancestor = part.Parent
	while ancestor and ancestor ~= workspace do
		if ancestor:IsA("Model") and matches(ancestor.Name) then return true end
		ancestor = ancestor.Parent
	end
	return false
end

A3DGroup.extra = {}
A3DGroup.sigOf = setmetatable({}, { __mode = "k" })

function A3DGroup.register(part)
	if not A3DGroup.activeSignature or not part or A3DGroup.index[part] then return false end
	if not part.Parent or not part:IsDescendantOf(workspace) then return false end
	local sig = nil
	if A3DGroup.matches(A3DGroup.activeSignature, part) then
		sig = A3DGroup.activeSignature
	else
		for _, extra in ipairs(A3DGroup.extra) do
			if A3DGroup.matches(extra.sig, part) then
				sig = extra.sig
				break
			end
		end
	end
	if not sig then return false end
	local count = A3DGroup.count + 1
	A3DGroup.count = count
	A3DGroup.list[count] = part
	A3DGroup.index[part] = count
	A3DGroup.sigOf[part] = sig
	return true
end

function A3DGroup.scanBucket(sig)
	local byClass = T3DByNameClass[sig.partKey]
	local bucket = byClass and byClass[sig.className]
	if not bucket then return end
	for i = 1, bucket.count do
		local part = bucket.list[i]
		if part and not A3DGroup.index[part] then A3DGroup.register(part) end
	end
end

function A3DGroup.normalized(part, localOffset)
	if not (part and localOffset) then return Vector3.zero end
	local size = part.Size
	return Vector3.new(
		math.abs(size.X) > 0.0001 and math.clamp(localOffset.X / size.X, -0.5, 0.5) or 0,
		math.abs(size.Y) > 0.0001 and math.clamp(localOffset.Y / size.Y, -0.5, 0.5) or 0,
		math.abs(size.Z) > 0.0001 and math.clamp(localOffset.Z / size.Z, -0.5, 0.5) or 0
	)
end

function A3DGroup.addExtra(part, sig, localOffset)
	if not (part and sig) or #A3DGroup.extra >= 7 then return false end
	table.insert(A3DGroup.extra, { sig = sig, norm = A3DGroup.normalized(part, localOffset), cursor = 1 })
	if not T3DRec[part] then add3DTarget(part) end
	A3DGroup.register(part)
	A3DGroup.scanBucket(sig)
	return true
end

function A3DGroup.releaseFamily(sig)
	if not sig then return false end
	if sig == A3DGroup.activeSignature then
		local nextExtra = table.remove(A3DGroup.extra, 1)
		if not nextExtra then return false end
		A3DGroup.rebuild(nextExtra.sig)
		A3DGroup.aimOffsetNormalized = nextExtra.norm
		A3DGroup.scnReset(nil)
		return true
	end
	for i, extra in ipairs(A3DGroup.extra) do
		if extra.sig == sig then
			table.remove(A3DGroup.extra, i)
			break
		end
	end
	local i = 1
	while i <= A3DGroup.count do
		local part = A3DGroup.list[i]
		if part and A3DGroup.sigOf[part] == sig then
			A3DGroup.remove(part)
		else
			i += 1
		end
	end
	return true
end

function A3DGroup.only2D()
	return H2D.count > 0 and not A3DGroup.activeSignature and Config.A3DTargetSource ~= "Memory"
end
Theme.only3D = function() return A3DGroup.only2D() end

function A3DGroup.familyCount()
	return (A3DGroup.activeSignature and 1 or 0) + #A3DGroup.extra
end

function A3DGroup.remove(part)
	local index = A3DGroup.index[part]
	if not index then return end
	local count = A3DGroup.count
	local last = A3DGroup.list[count]
	if last and index ~= count then
		A3DGroup.list[index] = last
		A3DGroup.index[last] = index
	end
	A3DGroup.list[count] = nil
	A3DGroup.index[part] = nil
	A3DGroup.sigOf[part] = nil
	A3DGroup.count = count - 1
end

function A3DGroup.rebuild(signature)
	table.clear(A3DGroup.list)
	table.clear(A3DGroup.index)
	table.clear(A3DGroup.deep)
	table.clear(A3DGroup.young)
	table.clear(A3DGroup.sigOf)
	A3DGroup.count = 0
	A3DGroup.activeSignature = signature
	for i = #A3DGroup.extra, 1, -1 do
		if A3DGroup.extra[i].sig == signature then table.remove(A3DGroup.extra, i) end
	end
	A3DGroup.appliedMode = Config.A3DFamilyMatch
	A3DGroup.syncCursor, A3DGroup.reconcileCursor = 1, 1
	if not signature then return end

	local byClass = T3DByNameClass[signature.partKey]
	local bucket = byClass and byClass[signature.className]
	if bucket then
		for i = 1, bucket.count do
			local part = bucket.list[i]
			if part then A3DGroup.register(part) end
		end
	end

	local snapshot = A3DGroup.seedSnapshot
	if snapshot then
		for i = 1, #snapshot do
			local obj = snapshot[i]
			if obj:IsA("BasePart") and obj.ClassName == signature.className and A3DGroup.nameKey(obj.Name) == signature.partKey then
				if not T3DRec[obj] then
					add3DTarget(obj)
				else
					A3DGroup.register(obj)
				end
			end
		end
	end
	for _, extra in ipairs(A3DGroup.extra) do A3DGroup.scanBucket(extra.sig) end
end

function A3DGroup.begin(part, signature, localOffset, keepScenario)
	if localOffset and Config.A3DAimPoint == "HitPoint" then
		local size = part.Size
		A3DGroup.aimOffsetNormalized = Vector3.new(
			math.abs(size.X) > 0.0001 and math.clamp(localOffset.X / size.X, -0.5, 0.5) or 0,
			math.abs(size.Y) > 0.0001 and math.clamp(localOffset.Y / size.Y, -0.5, 0.5) or 0,
			math.abs(size.Z) > 0.0001 and math.clamp(localOffset.Z / size.Z, -0.5, 0.5) or 0
		)
	else
		A3DGroup.aimOffsetNormalized = Vector3.zero
	end
	A3DGroup.rebuild(signature)
	if part then
		if not T3DRec[part] then add3DTarget(part) end
		A3DGroup.register(part)
	end
	A3DGroup.scnReset(part, keepScenario)
end

function A3DGroup.clear()
	table.clear(A3DGroup.list)
	table.clear(A3DGroup.index)
	table.clear(A3DGroup.deep)
	table.clear(A3DGroup.young)
	A3DGroup.count = 0
	A3DGroup.activeSignature = nil
	table.clear(A3DGroup.extra)
	table.clear(A3DGroup.sigOf)
	A3DGroup.aimOffsetNormalized = nil
	A3DGroup.auditList = nil
	A3DGroup.auditSignature = nil
	A3DGroup.syncCursor, A3DGroup.reconcileCursor = 1, 1
	A3DGroup.scnReset(nil)
end

function A3DGroup.describeSelection()
	local pieces = {}
	local signature = A3DGroup.activeSignature
	if signature then
		local families = A3DGroup.familyCount()
		pieces[#pieces + 1] = string.format("3D: %s%s (%d)", signature.partName or "?",
			families > 1 and (" +" .. (families - 1)) or "", A3DGroup.count or 0)
	end
	if H2D.count > 0 then
		local total = 0
		for i = 1, H2D.count do total += H2D.sigs[i].members end
		pieces[#pieces + 1] = string.format("2D: %s%s (%d)", H2D.sigs[1].name or "?",
			H2D.count > 1 and (" +" .. (H2D.count - 1)) or "", total)
	end
	if #pieces == 0 then return "  Nothing selected" end
	return "  " .. table.concat(pieces, "   |   ")
end

function A3DGroup.isBackdrop(part)
	if not part or part:IsA("Terrain") then return true end
	local size = part.Size
	return math.max(size.X, size.Y, size.Z) >= 60 or (size.X >= 30 and size.Z >= 30 and size.Y <= 4)
end

function A3DGroup.normalizeOffset(part, offset)
	if not (part and offset) then return nil end
	local size = part.Size
	return Vector3.new(offset.X / math.max(size.X, 0.001), offset.Y / math.max(size.Y, 0.001), offset.Z / math.max(size.Z, 0.001))
end

function A3DGroup.selMarker(camera, part, show)
	if Target3D and Target3D.manual and Target3D.part then
		A3DGroup.picked, A3DGroup.pickedNorm = Target3D.part, Target3D.selNorm
	end
	if not A3DGroup.activeSignature and not (Target3D and Target3D.manual) then
		A3DGroup.picked, A3DGroup.pickedNorm = nil, nil
	end
	if not show or not Config.A3DMaster then
		H2D.ring("SelMarker3D", 0, 0, false)
		H2D.selAllHide()
		H2D.targetMark(0, 0, false)
		return
	end
	local function project(p, norm)
		local at = p.Position
		if norm then
			local size = p.Size
			at = p.CFrame:PointToWorldSpace(Vector3.new(norm.X * size.X, norm.Y * size.Y, norm.Z * size.Z))
		end
		local sp, on = camera:WorldToViewportPoint(at)
		if on and sp.Z > 0 then return sp end
		return nil
	end
	local picked = A3DGroup.picked
	if picked and (not picked.Parent or (A3DGroup.count > 0 and not A3DGroup.index[picked])) then picked = nil end
	if Config.A3DSelMarker then
		local norm = Config.A3DSelMarkerPoint == "Selected Point" and A3DGroup.pickedNorm or nil
		if Config.A3DSelMarkerMode == "Selected Only" then
			H2D.selAllHide()
		else
			local points = {}
			for i = 1, A3DGroup.count do
				local other = A3DGroup.list[i]
				if other and other ~= picked and other.Parent then
					local sp = project(other, norm)
					if sp then
						points[#points + 1] = Vector2.new(sp.X, sp.Y)
						if #points >= 80 then break end
					end
				end
			end
			H2D.selAllDraw(points, Config.A3DSelMarkerColor)
		end
		local sp = picked and project(picked, norm)
		if sp then
			H2D.ring("SelMarker3D", sp.X, sp.Y, true, Config.A3DSelMarkerColor)
		else
			H2D.ring("SelMarker3D", 0, 0, false)
		end
	else
		H2D.ring("SelMarker3D", 0, 0, false)
		H2D.selAllHide()
	end
	local tp = Config.A3DTargetMarker and part and part.Parent and project(part, nil)
	if tp then
		H2D.targetMark(tp.X, tp.Y, true, Config.A3DTargetMarkerColor)
	else
		H2D.targetMark(0, 0, false)
	end
end

function A3DGroup.aimOffset(part)
	if Config.A3DAimPoint ~= "HitPoint" or not A3DGroup.aimOffsetNormalized then return nil end
	local normalized = A3DGroup.aimOffsetNormalized
	local own = A3DGroup.sigOf[part]
	if own and own ~= A3DGroup.activeSignature then
		for _, extra in ipairs(A3DGroup.extra) do
			if extra.sig == own then
				normalized = extra.norm
				break
			end
		end
	end
	local size = part.Size
	return Vector3.new(normalized.X * size.X, normalized.Y * size.Y, normalized.Z * size.Z)
end

function A3DGroup.rebucket(rec)
	local obj = rec.part
	local bucket = rec.bucket
	local bucketIndex = bucket and bucket.index[obj]
	if bucketIndex then
		local bucketLast = bucket.list[bucket.count]
		if bucketLast and bucketIndex ~= bucket.count then
			bucket.list[bucketIndex] = bucketLast
			bucket.index[bucketLast] = bucketIndex
		end
		bucket.list[bucket.count] = nil
		bucket.index[obj] = nil
		bucket.count -= 1
		if bucket.count == 0 then
			local byClass = T3DByNameClass[rec.bucketName]
			if byClass then
				byClass[rec.bucketClass] = nil
				if next(byClass) == nil then T3DByNameClass[rec.bucketName] = nil end
			end
		end
	end
	local newBucket = get3DBucket(obj, true)
	newBucket.count += 1
	newBucket.list[newBucket.count] = obj
	newBucket.index[obj] = newBucket.count
	rec.bucket = newBucket
	rec.bucketName = A3DGroup.nameKey(obj.Name)
	rec.bucketClass = obj.ClassName
end

function A3DGroup.audit(now)
	local signature = A3DGroup.activeSignature
	if not signature or A3DGroup.auditInterval <= 0 then return end
	if not Config.A3DMaster or Is3DSeedRunning or not HasSeeded3D then return end

	if A3DGroup.auditSignature ~= signature then

		A3DGroup.auditSignature = signature
		A3DGroup.auditList = nil
		A3DGroup.auditNext = now + 1
		return
	end

	local list = A3DGroup.auditList
	if not list then
		if now < A3DGroup.auditNext then return end
		list = workspace:GetDescendants()
		A3DGroup.auditList = list
		A3DGroup.auditIndex = 1
		A3DGroup.auditFound = 0
	end

	local partKey, className = signature.partKey, signature.className
	local first = A3DGroup.auditIndex
	local total = #list
	local last = math.min(first + A3DGroup.auditChunk - 1, total)
	for j = first, last do
		local obj = list[j]
		if obj.ClassName == className and A3DGroup.nameKey(obj.Name) == partKey and obj:IsDescendantOf(workspace) then
			if not T3DRec[obj] then
				add3DTarget(obj)
				if T3DRec[obj] then A3DGroup.auditFound += 1 end
			elseif not A3DGroup.index[obj] then
				A3DGroup.register(obj)
			end
		end
	end
	A3DGroup.auditIndex = last + 1
	if last >= total then
		A3DGroup.auditList = nil
		A3DGroup.auditNext = now + A3DGroup.auditInterval
	end
end

function A3DGroup.sync(now)
	local signature = A3DGroup.activeSignature
	if not signature then return end
	local partKey, className = signature.partKey, signature.className

	if A3DGroup.appliedMode ~= Config.A3DFamilyMatch then A3DGroup.rebuild(signature) end

	local list, index = A3DGroup.list, A3DGroup.index
	local i = 1
	while i <= A3DGroup.count do
		local part = list[i]
		local own = part and A3DGroup.sigOf[part] or signature
		if part and part.Parent and part.ClassName == own.className and A3DGroup.sameName(own, part)
			and part:IsDescendantOf(workspace) then
			i += 1
		else
			local count = A3DGroup.count
			local lastPart = list[count]
			if part then
				index[part] = nil
				A3DGroup.sigOf[part] = nil
			end
			list[i] = lastPart
			if lastPart and i ~= count then index[lastPart] = i end
			list[count] = nil
			A3DGroup.count = count - 1
		end
	end

	local young = A3DGroup.young
	local y = #young
	while y >= 1 do
		local entry = young[y]
		local part = entry.part
		local drop = false
		if index[part] or not part.Parent or now > entry.expires then
			drop = true
		else
			local rec = T3DRec[part]
			if rec and A3DGroup.nameKey(part.Name) ~= rec.bucketName then A3DGroup.rebucket(rec) end
			if A3DGroup.register(part) then drop = true end
		end
		if drop then
			local last = #young
			young[y] = young[last]
			young[last] = nil
		end
		y -= 1
	end

	local byClass = T3DByNameClass[partKey]
	local bucket = byClass and byClass[className]
	if bucket and bucket.count > A3DGroup.count then
		local n = bucket.count
		local cursor = A3DGroup.syncCursor
		if cursor > n then cursor = 1 end
		local deadline = clock() + A3DGroup.syncBudget
		local scanned = 0
		while scanned < n do
			local part = bucket.list[cursor]
			if part and not index[part] then A3DGroup.register(part) end
			cursor += 1
			if cursor > n then cursor = 1 end
			scanned += 1
			if scanned % 16 == 0 and clock() > deadline then break end
		end
		A3DGroup.syncCursor = cursor
	end

	for _, extra in ipairs(A3DGroup.extra) do
		local byExtra = T3DByNameClass[extra.sig.partKey]
		local extraBucket = byExtra and byExtra[extra.sig.className]
		if extraBucket then
			local n = extraBucket.count
			local cursor = extra.cursor or 1
			for _ = 1, math.min(n, 32) do
				if cursor > n then cursor = 1 end
				local part = extraBucket.list[cursor]
				if part and not index[part] then A3DGroup.register(part) end
				cursor += 1
			end
			extra.cursor = cursor
		end
	end

	if T3DCount > 0 then
		local cursor = A3DGroup.reconcileCursor
		if cursor > T3DCount then cursor = 1 end
		local deadline = clock() + A3DGroup.syncBudget
		local steps = math.min(T3DCount, A3DGroup.reconcileBatch)
		for step = 1, steps do
			local rec = T3DList[cursor]
			local part = rec and rec.part
			local advance = true
			if part then
				if part.Parent == nil then
					remove3DTarget(part)
					advance = false
				elseif A3DGroup.nameKey(part.Name) ~= rec.bucketName then
					A3DGroup.rebucket(rec)
					A3DGroup.register(part)
				end
			end
			if T3DCount == 0 then break end
			if advance then cursor += 1 end
			if cursor > T3DCount then cursor = 1 end
			if step % 32 == 0 and clock() > deadline then break end
		end
		A3DGroup.reconcileCursor = cursor
	end

	A3DGroup.audit(now)
end

A3DGroup.humCache = setmetatable({}, { __mode = "k" })
function A3DGroup.humanoidOf(model, now)
	local cache = A3DGroup.humCache
	local e = cache[model]
	if e and now < e[2] then
		local h = e[1]
		if h == false then return nil end
		if h.Parent == model then return h end
	end
	local h = model:FindFirstChildOfClass("Humanoid")
	if e then
		e[1], e[2] = h or false, now + 0.5
	else
		cache[model] = { h or false, now + 0.5 }
	end
	return h
end

function A3DGroup.visualPart(part)
	if part.Name ~= "HumanoidRootPart" then return part end
	local model = part.Parent
	local torso = model and (model:FindFirstChild("UpperTorso") or model:FindFirstChild("Torso"))
	if torso and torso:IsA("BasePart") then return torso end
	return part
end

A3DGroup.vm = { near = 4.5, far = 15, data = setmetatable({}, { __mode = "k" }) }

function A3DGroup.cameraBound(part)
	local camera = Camera
	if not camera or not part then return false end
	if part:IsDescendantOf(camera) then return true end
	if not part:IsA("BasePart") then return false end
	local cf = camera.CFrame
	local rel = cf:PointToObjectSpace(part.Position)
	local distance = rel.Magnitude
	local vm = A3DGroup.vm
	if distance > vm.far then return false end
	local model = part:FindFirstAncestorOfClass("Model")
	if model and Players:GetPlayerFromCharacter(model) then return false end
	if distance <= vm.near then return true end
	local data = vm.data
	local entry = data[part]
	local now = clock()
	if not entry then
		data[part] = { rel = rel, cam = cf, t = now, hits = 0 }
		return false
	end
	if now - entry.t >= 0.08 then
		local previous = entry.cam
		local cameraMoved = (cf.Position - previous.Position).Magnitude > 0.3
			or cf.LookVector:Dot(previous.LookVector) < 0.9986
		if cameraMoved then
			if (rel - entry.rel).Magnitude < 0.15 then
				entry.hits = math.min(entry.hits + 1, 6)
			else
				entry.hits = 0
			end
		end
		entry.rel, entry.cam, entry.t = rel, cf, now
	end
	return entry.hits >= 3
end

local function validate3DPart(part, now, manualSelection, matchedSelectedGroup)
	if not part or not part:IsA("BasePart") or not part.Parent then
		return false, "invalid or removed part"
	end

	if not part:IsDescendantOf(workspace) then return false, "not in Workspace" end
	local character = LocalPlayer.Character
	if character and part:IsDescendantOf(character) then return false, "local character" end
	if A3DGroup.cameraBound(part) then return false, "camera viewmodel" end

	local ancestor = part.Parent
	while ancestor and ancestor ~= workspace do
		if ancestor:IsA("Model") and Config.A3DHealthCheck then
			local humanoid = A3DGroup.humanoidOf(ancestor, now or clock())
			if humanoid and humanoid.Health <= 0 then return false, "dead humanoid" end
		end
		ancestor = ancestor.Parent
	end

	if Config.A3DTeamCheck then

		local node = part.Parent
		while node and node ~= workspace do
			if node:IsA("Model") then
				local targetPlayer = Players:GetPlayerFromCharacter(node)
				if targetPlayer then
					if targetPlayer ~= LocalPlayer
						and not targetPlayer.Neutral and not LocalPlayer.Neutral
						and targetPlayer.Team ~= nil and targetPlayer.Team == LocalPlayer.Team then
						return false, "same team"
					end
					break
				end
			end
			node = node.Parent
		end
	end

	if not matchedSelectedGroup and not A3DGroup.nameMatches(part) then
		return false, "name mismatch"
	end

	if not manualSelection then
		local size = part.Size
		local maxSize = math.max(size.X, size.Y, size.Z)
		if maxSize < Config.A3DMinSize then return false, "below minimum size" end
		if Config.A3DMaxSize > 0 and maxSize > Config.A3DMaxSize then
			return false, "above maximum size"
		end
		if Config.A3DCheckCanQuery and not part.CanQuery then
			return false, "CanQuery disabled"
		end
		if Config.A3DRequireCanCollide and not A3DGroup.visualPart(part).CanCollide then
			return false, "CanCollide disabled"
		end
	end

	local transparency = get3DTransparency(A3DGroup.visualPart(part))
	local rec = T3DRec[part]

	if Config.A3DIgnoreFading and transparency >= Config.A3DFadeThreshold then
		return false, "fading"
	end
	if Config.A3DIgnoreInvisible and transparency >= 1 then

		if rec then
			rec.minTransparency = transparency
			rec.lastTransparency = transparency
			rec.lastChange = now
		end
		return false, "too transparent"
	end
	if rec then
		if transparency < rec.minTransparency then
			rec.minTransparency = transparency
		end
		if Config.A3DIgnoreStale and not manualSelection then
			local position, currentSize = part.Position, part.Size
			local moved = (position - rec.lastPosition).Magnitude > 0.01
			local resized = (currentSize - rec.lastSize).Magnitude > 0.01
			local transparencyChanged = math.abs(transparency - rec.lastTransparency) > 0.01
			if moved or resized or transparencyChanged then
				rec.lastPosition = position
				rec.lastSize = currentSize
				rec.lastTransparency = transparency
				rec.lastChange = now
			elseif now - rec.lastChange > Config.A3DStaleTime then
				return false, "stale"
			end
		end
	end
	return true
end

local function get3DViewportCursor()

	local camera = Camera
	local x, y
	if Config.CursorSource == "MouseXY" and camera then

		local ok, mouseRay = pcall(function() return camera:ScreenPointToRay(Mouse.X, Mouse.Y) end)
		if ok and mouseRay then
			local projected = camera:WorldToViewportPoint(mouseRay.Origin + mouseRay.Direction * 64)
			if projected.Z > 0 then x, y = projected.X, projected.Y end
		end
	end
	if not x then
		local ok, mouseRay = pcall(function() return Mouse.UnitRay end)
		if ok and mouseRay and camera then
			local probe = mouseRay.Origin + mouseRay.Direction * 64
			local projected = camera:WorldToViewportPoint(probe)
			if projected.Z > 0 then x, y = projected.X, projected.Y end
		end
	end
	if not x then
		local point = UserInputService:GetMouseLocation()
		x, y = point.X, point.Y
	end
	return x + Config.CursorOffsetX, y + Config.CursorOffsetY
end

local function get3DAimWorldPos(part, localOffset)
	local position
	if (Config.A3DAimPoint == "HitPoint" or Config.A3DAimPoint == "Random Point") and localOffset then
		position = part.CFrame:PointToWorldSpace(localOffset)
	else
		position = part.Position
	end
	position += Vector3.new(0, Config.A3DOffsetStudsY, 0)
	return position
end

local function getA3DFOVOrigin(cx, cy)
	if Config.A3DFOVOrigin == "ScreenCenter" then
		local size = Camera.ViewportSize
		return size.X * 0.5, size.Y * 0.5
	end
	return cx, cy
end

local A3DHitbox = {
	near = 0.05,

	invisibleWallThreshold = 1,

	cursorAreaSize = 16,

	edges = {
		1, 2, 3, 4, 5, 6, 7, 8,
		1, 3, 2, 4, 5, 7, 6, 8,
		1, 5, 2, 6, 3, 7, 4, 8,
	},
	cx = table.create(8, 0), cy = table.create(8, 0), cz = table.create(8, 0),
	cw = table.create(8),
}

function A3DHitbox.segmentHitsRect(ax, ay, bx, by, hw, hh)
	local dx, dy = bx - ax, by - ay
	local t0, t1 = 0, 1
	if dx == 0 then
		if ax < -hw or ax > hw then return false end
	else
		local ta, tb = (-hw - ax) / dx, (hw - ax) / dx
		if ta > tb then ta, tb = tb, ta end
		if ta > t0 then t0 = ta end
		if tb < t1 then t1 = tb end
		if t0 > t1 then return false end
	end
	if dy == 0 then
		if ay < -hh or ay > hh then return false end
	else
		local ta, tb = (-hh - ay) / dy, (hh - ay) / dy
		if ta > tb then ta, tb = tb, ta end
		if ta > t0 then t0 = ta end
		if tb < t1 then t1 = tb end
		if t0 > t1 then return false end
	end
	return true
end

function A3DHitbox.segmentHitsCircle(ax, ay, bx, by, r)
	local dx, dy = bx - ax, by - ay
	local len2 = dx * dx + dy * dy
	local t = 0
	if len2 > 0 then
		t = -(ax * dx + ay * dy) / len2
		if t < 0 then t = 0 elseif t > 1 then t = 1 end
	end
	local px, py = ax + dx * t, ay + dy * t
	return px * px + py * py <= r * r
end

function A3DHitbox.cursorInsidePart(camera, part, cx, cy)
	local ok, ray = pcall(camera.ViewportPointToRay, camera, cx, cy)
	if not ok or not ray then return false end
	local cf = part.CFrame
	local o = cf:PointToObjectSpace(ray.Origin)
	local d = cf:VectorToObjectSpace(ray.Direction)
	local half = part.Size * 0.5
	local tmin, tmax = 0, math.huge
	for axis = 1, 3 do
		local oa, da, ha
		if axis == 1 then oa, da, ha = o.X, d.X, half.X
		elseif axis == 2 then oa, da, ha = o.Y, d.Y, half.Y
		else oa, da, ha = o.Z, d.Z, half.Z end
		if abs(da) < 1e-9 then
			if abs(oa) > ha then return false end
		else
			local t1, t2 = (-ha - oa) / da, (ha - oa) / da
			if t1 > t2 then t1, t2 = t2, t1 end
			if t1 > tmin then tmin = t1 end
			if t2 < tmax then tmax = t2 end
			if tmin > tmax then return false end
		end
	end
	return true
end

function A3DHitbox.test(part, cx, cy, shape, width, height)
	local camera = Camera
	if not camera or not part or not part.Parent then return false end
	local circle = shape == "Circle"
	local hw, hh, radius
	if circle then
		radius = width * 0.5
		hw, hh = radius, radius
	else
		hw, hh = width * 0.5, height * 0.5
		radius = sqrt(hw * hw + hh * hh)
	end

	local cf = part.CFrame
	local size = part.Size
	local half = size * 0.5

	local centre, centreOk = camera:WorldToViewportPoint(cf.Position)
	local sphere = size.Magnitude * 0.5
	local depth = centre.Z
	if depth < -sphere then return false end
	if depth > sphere * 2 and camera.FieldOfViewMode == Enum.FieldOfViewMode.Vertical then
		local viewport = camera.ViewportSize
		local focal = viewport.Y * 0.5 / math.tan(math.rad(camera.FieldOfView) * 0.5)
		local offX, offY = centre.X - viewport.X * 0.5, centre.Y - viewport.Y * 0.5
		local off = sqrt(offX * offX + offY * offY)
		local bound = 1.5 * sphere * (focal + off) / (depth - sphere)
		local dx, dy = centre.X - cx, centre.Y - cy
		local limit = bound + radius
		if dx * dx + dy * dy > limit * limit then return false end
	end

	if A3DHitbox.cursorInsidePart(camera, part, cx, cy) then return true end

	local near = A3DHitbox.near
	local px, py, pz, pw = A3DHitbox.cx, A3DHitbox.cy, A3DHitbox.cz, A3DHitbox.cw
	for i = 1, 8 do
		local b = i - 1
		local sx = (b % 2) * 2 - 1
		local sy = (math.floor(b / 2) % 2) * 2 - 1
		local sz = (math.floor(b / 4) % 2) * 2 - 1
		local world = cf:PointToWorldSpace(Vector3.new(half.X * sx, half.Y * sy, half.Z * sz))
		local v = camera:WorldToViewportPoint(world)
		px[i], py[i], pz[i], pw[i] = v.X - cx, v.Y - cy, v.Z, world
	end

	local edges = A3DHitbox.edges
	local segHitsRect, segHitsCircle = A3DHitbox.segmentHitsRect, A3DHitbox.segmentHitsCircle
	for e = 1, 24, 2 do
		local i, j = edges[e], edges[e + 1]
		local zi, zj = pz[i], pz[j]
		local ax, ay, bx, by
		local inI, inJ = zi > near, zj > near
		if inI and inJ then
			ax, ay, bx, by = px[i], py[i], px[j], py[j]
		elseif inI or inJ then

			local front, back = i, j
			if inJ then front, back = j, i end
			local t = (pz[front] - near) / (pz[front] - pz[back])
			local clipped = pw[front]:Lerp(pw[back], t)
			local v = camera:WorldToViewportPoint(clipped)
			ax, ay = px[front], py[front]
			bx, by = v.X - cx, v.Y - cy
		end
		if ax then
			if circle then
				if segHitsCircle(ax, ay, bx, by, radius) then return true end
			elseif segHitsRect(ax, ay, bx, by, hw, hh) then
				return true
			end
		end
	end
	return false
end

function A3DHitbox.dimensions()
	local width = Config.A3DHitboxWidth
	local height = Config.A3DHitboxShape == "Circle" and width or Config.A3DHitboxHeight
	return Config.A3DHitboxShape, width, height
end

A3DGroup.wallCheckParams = RaycastParams.new()
A3DGroup.wallCheckParams.FilterType = Enum.RaycastFilterType.Exclude
A3DGroup.wallCheckParams.IgnoreWater = true
A3DGroup.wallCheckIgnore = {}
A3DGroup.wallDirections = {
	{ 1, 0 }, { -1, 0 }, { 0, 1 }, { 0, -1 },
	{ 0.70710678, 0.70710678 }, { -0.70710678, 0.70710678 },
	{ 0.70710678, -0.70710678 }, { -0.70710678, -0.70710678 },
}

function A3DGroup.cacheWallResult(rec, visible, edgePixels)
	if rec then
		rec.wallFrame = FrameId
		rec.wallVisible = visible
		rec.wallEdgePixels = edgePixels
	end
	return visible
end

function A3DGroup.screenRayBlocked(screenX, screenY, targetDistance, targetModel, targetPart)
	local camera = Camera
	if not camera then return true end
	local ray = camera:ViewportPointToRay(screenX, screenY)
	local ignore = A3DGroup.wallCheckIgnore
	table.clear(ignore)
	local localCharacter = LocalPlayer.Character
	if localCharacter then ignore[#ignore + 1] = localCharacter end
	ignore[#ignore + 1] = camera
	if targetModel then ignore[#ignore + 1] = targetModel end
	local params = A3DGroup.wallCheckParams
	params.FilterDescendantsInstances = ignore
	local direction = ray.Direction * (math.max(0.1, targetDistance) + 0.05)
	for _ = 1, 48 do
		local result = workspace:Raycast(ray.Origin, direction, params)
		if not result then return false end
		local hit = result.Instance
		local transparent = hit:IsA("BasePart") and get3DTransparency(hit) >= A3DHitbox.invisibleWallThreshold
		if transparent or A3DGroup.isTargetBody(hit, targetPart) then
			local skip = hit
			if not transparent then
				local model = hit:FindFirstAncestorOfClass("Model")
				if model and model:FindFirstChildOfClass("Humanoid") then skip = model end
			end
			ignore[#ignore + 1] = skip
			params.FilterDescendantsInstances = ignore
		else
			return true
		end
	end
	return true
end

function A3DGroup.wallEdgeDistance2D(aimWorld, targetModel, maxPixels, targetPart)
	local camera = Camera
	maxPixels = math.max(0, maxPixels or 0)
	if not camera then return math.huge end
	local projected, onScreen = camera:WorldToViewportPoint(aimWorld)
	if projected.Z <= 0 or not onScreen then return math.huge end
	local targetDistance = (aimWorld - camera.CFrame.Position).Magnitude

	if not A3DGroup.screenRayBlocked(projected.X, projected.Y, targetDistance, targetModel, targetPart) then return 0 end
	if maxPixels <= 0 then return math.huge end
	local viewport = camera.ViewportSize
	local directions = A3DGroup.wallDirections
	local best = math.huge
	for i = 1, #directions do
		local dir = directions[i]
		local endX, endY = projected.X + dir[1] * maxPixels, projected.Y + dir[2] * maxPixels
		if endX >= 0 and endY >= 0 and endX <= viewport.X and endY <= viewport.Y
			and not A3DGroup.screenRayBlocked(endX, endY, targetDistance, targetModel, targetPart) then
			local low, high = 0, maxPixels
			for _ = 1, 3 do
				local mid = (low + high) * 0.5
				local testX, testY = projected.X + dir[1] * mid, projected.Y + dir[2] * mid
				if A3DGroup.screenRayBlocked(testX, testY, targetDistance, targetModel, targetPart) then
					low = mid
				else
					high = mid
				end
			end
			if high < best then best = high end
		end
	end
	return best
end

function A3DGroup.hasCursorLineOfSight(part, aimWorld, cx, cy)
	if not Config.A3DWallCheck then return true end
	return A3DGroup.rawLineOfSight(part, aimWorld, cx, cy)
end

function A3DGroup.rawLineOfSight(part, aimWorld, cx, cy)
	local camera = Camera
	if not camera or not part or not part.Parent then return false end

	local rec = T3DRec[part]
	if rec and rec.wallFrame == FrameId then return rec.wallVisible end
	local ray = camera:ViewportPointToRay(cx, cy)
	local direction = aimWorld - ray.Origin
	if direction.Magnitude <= 0.001 then return A3DGroup.cacheWallResult(rec, true) end

	local targetModel = A3DGroup.unitModel(part)
	local wallCheckIgnore = A3DGroup.wallCheckIgnore
	local wallCheckParams = A3DGroup.wallCheckParams
	table.clear(wallCheckIgnore)
	wallCheckIgnore[1] = camera
	local localCharacter = LocalPlayer.Character
	if localCharacter then wallCheckIgnore[2] = localCharacter end
	wallCheckParams.FilterDescendantsInstances = wallCheckIgnore

	for _ = 1, 48 do
		local result = workspace:Raycast(ray.Origin, direction, wallCheckParams)
		if not result then return A3DGroup.cacheWallResult(rec, true) end
		local hit = result.Instance

		if hit == part or A3DGroup.belongsToTarget(hit, part, targetModel) then
			return A3DGroup.cacheWallResult(rec, true)
		end
		local transparency = hit:IsA("BasePart") and get3DTransparency(hit) or 0

		if transparency >= A3DHitbox.invisibleWallThreshold or A3DGroup.isTargetBody(hit, part) then
			table.insert(wallCheckIgnore, hit)
			wallCheckParams.FilterDescendantsInstances = wallCheckIgnore
		else

			if Config.A3DWallCheckLimitEnabled then
				local edgePixels = A3DGroup.wallEdgeDistance2D(aimWorld, targetModel, Config.A3DWallCheckLimit, part)
				return A3DGroup.cacheWallResult(rec, edgePixels <= math.max(0, Config.A3DWallCheckLimit), edgePixels)
			end
			return A3DGroup.cacheWallResult(rec, false)
		end
	end
	return A3DGroup.cacheWallResult(rec, false)
end

A3DGroup.worldMargin = 3
A3DGroup.backdropRatio = 10
A3DGroup.familyModelMemo = {}
A3DGroup.familyModelFrame = -1
A3DGroup.obstructPenalty = 1e5

function A3DGroup.worldOrigin()
	if A3DGroup.originFrame ~= FrameId then
		A3DGroup.originFrame = FrameId
		local character = LocalPlayer.Character
		local root = character and (character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart)
		A3DGroup.originPos = (root and root:IsA("BasePart")) and root.Position or nil
	end
	return A3DGroup.originPos or Camera.CFrame.Position
end

function A3DGroup.prefersClear()
	return not Config.A3DWallCheck and Config.A3DTargetSource ~= "Memory"
end

function A3DGroup.candidateObstructed(candidate, cx, cy)
	local state = candidate.wallState
	if state == 1 then return false end
	if state == 2 then return true end
	local part = candidate.part
	local clear = true
	if part and part.Parent and candidate.aimWorld then
		clear = A3DGroup.rawLineOfSight(part, candidate.aimWorld, cx, cy)
	end
	candidate.wallState = clear and 1 or 2
	return not clear
end

function A3DGroup.wallAdjusted(candidate, score, cx, cy, bestClearScore)
	if candidate.world then return score end
	if score >= bestClearScore then return nil end
	if A3DGroup.candidateObstructed(candidate, cx, cy) then
		return score + A3DGroup.obstructPenalty
	end
	return score
end

function A3DGroup.targetOffScreen(target)
	local part = target and target.part
	local camera = Camera
	if not (part and part.Parent and camera) then return false end
	local offset = target.groupSignature and A3DGroup.aimOffset(part) or target.localOffset
	local _, visible = camera:WorldToViewportPoint(get3DAimWorldPos(part, offset))
	return not visible
end

function A3DGroup.targetInsideFOV(target, cx, cy)
	local part = target and target.part
	local camera = Camera
	if not (part and part.Parent and camera) then return false end
	local offset = target.groupSignature and A3DGroup.aimOffset(part) or target.localOffset
	local projected = camera:WorldToViewportPoint(get3DAimWorldPos(part, offset))
	if projected.Z <= 0 then return false end
	local ox, oy = getA3DFOVOrigin(cx, cy)
	local fx, fy = projected.X - ox, projected.Y - oy
	return fx * fx + fy * fy <= Config.A3DFOVRadius * Config.A3DFOVRadius
end

function A3DGroup.worldFallback()
	return Config.A3DTrackOffscreen and not Config.A3DHitboxSelection
		and (Config.A3DGlobalMode or not Config.A3DOnlyInFOV)
end

function A3DGroup.screenPoint(camera, world)
	local projected, onScreen = camera:WorldToViewportPoint(world)
	local size = camera.ViewportSize
	local mx, my = size.X * 0.5, size.Y * 0.5
	local reach = math.max(size.X, size.Y)
	if projected.Z <= 0 then
		local rel = camera.CFrame:PointToObjectSpace(world)
		local lx, ly = rel.X, -rel.Y
		local len = sqrt(lx * lx + ly * ly)
		if len < 0.0001 then lx, ly, len = 1, 0, 1 end
		return mx + lx / len * reach, my + ly / len * reach, false, true
	end
	local px, py = projected.X, projected.Y
	local ox, oy = px - mx, py - my
	local len = sqrt(ox * ox + oy * oy)
	local cap = reach * 3
	if len > cap then px, py = mx + ox / len * cap, my + oy / len * cap end
	return px, py, onScreen, false
end

A3DGroup.unitMemo = {}
A3DGroup.unitFrame = -1
A3DGroup.unitSizeRatio = 4

function A3DGroup.unitModel(part)
	if not part then return nil end
	local model = part:FindFirstAncestorOfClass("Model")
	if not model then return nil end
	if model:FindFirstChildOfClass("Humanoid") then return model end
	if A3DGroup.unitFrame ~= FrameId then
		table.clear(A3DGroup.unitMemo)
		A3DGroup.unitFrame = FrameId
	end
	local memo = A3DGroup.unitMemo
	local cached = memo[model]
	if cached == nil then
		local members = 0
		local list = A3DGroup.list
		for i = 1, A3DGroup.count do
			local member = list[i]
			if member and member.Parent and member:FindFirstAncestorOfClass("Model") == model then
				members += 1
				if members > 1 then break end
			end
		end
		cached = members <= 1
		memo[model] = cached
	end
	return cached and model or nil
end

function A3DGroup.sizeWithin(hit, referenceSize)
	if not referenceSize or not hit:IsA("BasePart") then return true end
	local a = hit.Size
	local b = referenceSize
	return math.max(a.X, a.Y, a.Z) <= math.max(b.X, b.Y, b.Z) * A3DGroup.unitSizeRatio
end

function A3DGroup.belongsToTarget(hit, part, unit)
	if hit == part then return true end
	if not unit or not hit:IsDescendantOf(unit) then return false end
	if unit:FindFirstChildOfClass("Humanoid") then return true end
	return A3DGroup.sizeWithin(hit, part.Size)
end

function A3DGroup.isTargetBody(hit, part)
	if A3DGroup.index[hit] then return true end
	if A3DGroup.cameraBound(hit) then return true end
	local mem = A3DGroup.mem
	if mem and mem.index[hit] then return true end
	local model = hit:FindFirstAncestorOfClass("Model")
	if not model then return false end
	if model:FindFirstChildOfClass("Humanoid") then return true end
	if A3DGroup.unitModel(hit) ~= model then return false end
	local reference = part and part.Size
	if not reference then
		local signature = A3DGroup.activeSignature
		reference = signature and signature.size
	end
	return A3DGroup.sizeWithin(hit, reference)
end

A3DGroup.scn = {
	state = setmetatable({}, { __mode = "k" }),
	time = setmetatable({}, { __mode = "k" }),
	anchor = nil,
	anchorPos = nil,
	cursor = 1,
	epochTime = 0,
	inCount = 0,
	countNext = 0,
	interval = 1.25,
	rayBudget = 40,
	evalBudget = 24,
	links = 3,
	ignore = {},
	params = RaycastParams.new(),
	srcPart = {},
	srcDist = {},
}
A3DGroup.scn.params.FilterType = Enum.RaycastFilterType.Exclude
A3DGroup.scn.params.IgnoreWater = true

function A3DGroup.scnActive()
	return Config.A3DWallCheck and Config.A3DTargetSource ~= "Memory"
		and A3DGroup.scn.anchorPos ~= nil and A3DGroup.activeSignature ~= nil
end

function A3DGroup.scnAllows(part)
	if not A3DGroup.scnActive() then return true end
	if not A3DGroup.index[part] then return true end
	local own = A3DGroup.sigOf[part]
	if own and own ~= A3DGroup.activeSignature then return true end
	return A3DGroup.scn.state[part] == 1
end

function A3DGroup.scnReset(part, keep)
	local scn = A3DGroup.scn
	if not keep then
		table.clear(scn.state)
		table.clear(scn.time)
		scn.epochTime = 0
	end
	scn.anchor = part
	scn.anchorPos = part and part.Position or nil
	scn.cursor = 1
	scn.inCount = part and 1 or 0
	scn.countNext = 0
	if part then scn.state[part] = 1 end
end

function A3DGroup.scnLink(origin, fromPart, toPart)
	local scn = A3DGroup.scn
	local direction = toPart.Position - origin
	if direction.Magnitude < 0.5 then return true end
	local ignore = scn.ignore
	table.clear(ignore)
	local character = LocalPlayer.Character
	if character then ignore[1] = character end
	local params = scn.params
	params.FilterDescendantsInstances = ignore
	local unitFrom = fromPart and A3DGroup.unitModel(fromPart)
	local unitTo = A3DGroup.unitModel(toPart)
	for _ = 1, 16 do
		local result = workspace:Raycast(origin, direction, params)
		if not result then return true end
		local hit = result.Instance
		if hit == toPart or hit == fromPart then return true end
		if get3DTransparency(hit) >= A3DHitbox.invisibleWallThreshold
			or A3DGroup.index[hit]
			or A3DGroup.cameraBound(hit)
			or A3DGroup.belongsToTarget(hit, toPart, unitTo)
			or (fromPart and A3DGroup.belongsToTarget(hit, fromPart, unitFrom)) then
			ignore[#ignore + 1] = hit
			params.FilterDescendantsInstances = ignore
		elseif A3DGroup.sizeWithin(hit, toPart.Size) then
			ignore[#ignore + 1] = hit
			params.FilterDescendantsInstances = ignore
		else
			return false
		end
	end
	return false
end

function A3DGroup.scnEvaluate(part, now)
	local scn = A3DGroup.scn
	local state = scn.state
	local position = part.Position
	local sourcePart, sourceDist = scn.srcPart, scn.srcDist
	local sources = 0
	local anchor = scn.anchor
	local anchorAlive = anchor and anchor.Parent and anchor ~= part
	local list, count = A3DGroup.list, A3DGroup.count
	local limit = scn.links
	for i = 1, count do
		local other = list[i]
		if other and other ~= part and other ~= anchor and state[other] == 1 and other.Parent then
			local delta = other.Position - position
			local distance = delta.X * delta.X + delta.Y * delta.Y + delta.Z * delta.Z
			if sources < limit or distance < sourceDist[sources] then
				local slot = sources < limit and sources + 1 or sources
				if slot > sources then sources = slot end
				while slot > 1 and sourceDist[slot - 1] > distance do
					sourcePart[slot], sourceDist[slot] = sourcePart[slot - 1], sourceDist[slot - 1]
					slot -= 1
				end
				sourcePart[slot], sourceDist[slot] = other, distance
			end
		end
	end
	local rays = 0
	local linked = false
	if anchorAlive then
		rays += 1
		linked = A3DGroup.scnLink(anchor.Position, anchor, part)
	elseif not anchor and scn.anchorPos then
		rays += 1
		linked = A3DGroup.scnLink(scn.anchorPos, nil, part)
	end
	if not linked then
		for k = 1, sources do
			local source = sourcePart[k]
			rays += 1
			if A3DGroup.scnLink(source.Position, source, part) then
				linked = true
				break
			end
		end
	end
	for k = 1, sources do sourcePart[k] = nil end
	if linked and state[part] ~= 1 then scn.epochTime = now end
	state[part] = linked and 1 or 2
	scn.time[part] = now
	return math.max(rays, 1)
end

function A3DGroup.scnStep(now)
	if not A3DGroup.scnActive() then return end
	local scn = A3DGroup.scn
	local anchor = scn.anchor
	if anchor then
		if anchor.Parent then
			scn.anchorPos = anchor.Position
		else
			scn.anchor = nil
		end
	end
	local state, times = scn.state, scn.time
	local list, count = A3DGroup.list, A3DGroup.count
	if count == 0 then return end
	local rays, evals = scn.rayBudget, scn.evalBudget
	local cursor = scn.cursor
	local scanned = 0
	local interval = scn.interval
	while scanned < count and rays > 0 and evals > 0 do
		if cursor > count then cursor = 1 end
		local part = list[cursor]
		cursor += 1
		scanned += 1
		if part and part.Parent and part ~= scn.anchor then
			local current = state[part]
			local evaluated = times[part] or 0
			local due = current == nil
				or now - evaluated >= interval
				or (current == 2 and evaluated <= scn.epochTime)
			if due then
				evals -= 1
				rays -= A3DGroup.scnEvaluate(part, now)
			end
		end
	end
	scn.cursor = cursor
	if now >= scn.countNext then
		scn.countNext = now + 0.25
		local inside = 0
		for i = 1, count do
			local part = list[i]
			if part and state[part] == 1 then inside += 1 end
		end
		scn.inCount = inside
	end
end

function A3DGroup.statusText()
	local total = A3DGroup.count
	if A3DGroup.scnActive() and A3DGroup.scn.inCount ~= total then
		return string.format(" x%d of %d (%d vis/%d fov)", A3DGroup.scn.inCount, total, A3DGroup.validCount, A3DGroup.eligibleCount)
	end
	return string.format(" x%d (%d vis/%d fov)", total, A3DGroup.validCount, A3DGroup.eligibleCount)
end

function A3DGroup.preferSmall(result, cx, cy)
	local hit = result and result.Instance
	local camera = Camera
	if not hit or not camera or T3DCount == 0 or not hit:IsA("BasePart") then return result end
	local hs = hit.Size
	local hitMax = math.max(hs.X, hs.Y, hs.Z)
	local origin = camera.CFrame.Position
	local hitDistance = (result.Position - origin).Magnitude
	local focal = camera.ViewportSize.Y / (2 * math.tan(math.rad(camera.FieldOfView) * 0.5))
	if hitMax / math.max(hitDistance, 0.1) * focal < camera.ViewportSize.Y * 0.25 then return result end
	local best, bestDistance = nil, A3DGroup.pickRadius() * 0.6
	local now = clock()
	for i = 1, T3DCount do
		local rec = T3DList[i]
		local part = rec and rec.part
		if part and part ~= hit and part.Parent then
			local size = part.Size
			local partMax = math.max(size.X, size.Y, size.Z)
			local depth = (part.Position - origin).Magnitude
			if partMax * A3DGroup.backdropPick <= hitMax and depth <= hitDistance + partMax
				and A3DGroup.inRange(part)
				and validate3DPart(part, now, true) then
				local point, onScreen = camera:WorldToViewportPoint(part.Position)
				if onScreen and point.Z > 0 then
					local dx, dy = point.X - cx, point.Y - cy
					local distance = sqrt(dx * dx + dy * dy)
					if distance < bestDistance then best, bestDistance = part, distance end
				end
			end
		end
	end
	if best then return { Instance = best, Position = A3DGroup.cursorHitOn(best, cx, cy) or best.Position } end
	return result
end
A3DGroup.backdropPick = 5

function A3DGroup.broadReject(part, job)
	local camera = Camera
	if not camera then return false end
	local size = part.Size
	local radius = sqrt(size.X * size.X + size.Y * size.Y + size.Z * size.Z) * 0.5
	local position = part.Position
	local cf = camera.CFrame
	local depth = (position - cf.Position):Dot(cf.LookVector)
	if depth <= radius * 1.05 + 0.5 then return false end
	local center = camera:WorldToViewportPoint(position)
	local edge = camera:WorldToViewportPoint(position + cf.RightVector * radius)
	if center.Z <= 0 or edge.Z <= 0 then return false end
	local pixelRadius = math.abs(edge.X - center.X) * 1.5 + 8
	return math.abs(center.X - job.cx) > job.width * 0.5 + pixelRadius
		or math.abs(center.Y - job.cy) > job.height * 0.5 + pixelRadius
end

function A3DGroup.refinePick(job)
	local cands = job.cands
	local count = cands and #cands or 0
	if count == 0 then return nil end
	local pool = cands
	if Config.A3DWallCheck then
		pool = {}
		for i = 1, count do
			local candidate = cands[i]
			local part = candidate.part
			if part and part.Parent
				and A3DGroup.hasCursorLineOfSight(part, get3DAimWorldPos(part, nil), job.cx, job.cy) then
				pool[#pool + 1] = candidate
			end
		end
		if #pool == 0 then return nil end
	end
	local floorSize = math.max(Config.A3DMinSize, 1)
	local smallest = math.huge
	for i = 1, #pool do
		local size = pool[i].size
		if size >= floorSize and size < smallest then smallest = size end
	end
	local limit = smallest * A3DGroup.backdropRatio

	local preferClear = not Config.A3DWallCheck
	local best, bestScore = nil, math.huge
	local bestClearScore = math.huge
	for i = 1, #pool do
		local candidate = pool[i]
		if candidate.size < limit or smallest == math.huge then
			local score = candidate.dCursor
			if preferClear then
				if score < bestClearScore then
					local part = candidate.part
					if part and part.Parent
						and not A3DGroup.rawLineOfSight(part, get3DAimWorldPos(part, nil), job.cx, job.cy) then
						score += A3DGroup.obstructPenalty
					else
						bestClearScore = score
					end
				else
					score = nil
				end
			end
			if score and score < bestScore then best, bestScore = candidate, score end
		end
	end
	return best
end

local function make3DCandidate(part, now, cx, cy, matchedSelectedGroup, reuse)
	local valid = validate3DPart(part, now, false, matchedSelectedGroup)
	if not valid then return nil end
	if not A3DGroup.inRange(part) then
		return nil
	end

	local familyOffset = matchedSelectedGroup and A3DGroup.aimOffset(part) or nil
	local world = get3DAimWorldPos(part, familyOffset)

	local worldFallback = A3DGroup.worldFallback()
	local projectedX, projectedY, onScreen
	if worldFallback then
		projectedX, projectedY, onScreen = A3DGroup.screenPoint(Camera, world)
	else
		local projected, visible = Camera:WorldToViewportPoint(world)
		if projected.Z <= 0 then return nil end
		projectedX, projectedY, onScreen = projected.X, projected.Y, visible
	end

	local inHitbox = false
	if Config.A3DHitboxSelection then
		local shape, width, height = A3DHitbox.dimensions()
		inHitbox = A3DHitbox.test(part, cx, cy, shape, width, height)
	end

	if not onScreen and not inHitbox and not worldFallback then return nil end

	local dx, dy = projectedX - cx, projectedY - cy
	local distance = sqrt(dx * dx + dy * dy)

	local worldTier = worldFallback and not onScreen

	local inFOV = false
	if not worldTier then
		local ox, oy = getA3DFOVOrigin(cx, cy)
		local fx, fy = projectedX - ox, projectedY - oy
		inFOV = fx * fx + fy * fy <= Config.A3DFOVRadius * Config.A3DFOVRadius
	end

	if Config.A3DHitboxSelection then
		inFOV = inHitbox
	elseif not Config.A3DOnlyInFOV and not worldTier then

		inFOV = onScreen
	end

	if not worldFallback and Config.A3DOnlyInFOV then
		local radiusDistance = Config.A3DMaxCursorDistance
		if radiusDistance > 0 and distance > radiusDistance
			and not (not Config.A3DGlobalMode and inFOV) then
			return nil
		end
	end
	local needsLineOfSight = Config.A3DGlobalMode or Config.A3DHitboxSelection
		or inFOV or not Config.A3DOnlyInFOV
	if needsLineOfSight and not A3DGroup.hasCursorLineOfSight(part, world, cx, cy) then return nil end
	local partSize = part.Size
	local size = math.max(partSize.X, partSize.Y, partSize.Z)
	local candidate = reuse or {}
	candidate.part = part
	candidate.x = projectedX
	candidate.y = projectedY
	candidate.dCursor = distance

	if H2D.prio.hasCenter(Config.A3DPriority) then
		local vs = Camera.ViewportSize
		local ex, ey = projectedX - vs.X * 0.5, projectedY - vs.Y * 0.5
		candidate.dCenter = sqrt(ex * ex + ey * ey)
	else
		candidate.dCenter = 0
	end
	candidate.size = size
	candidate.inFOV = inFOV
	candidate.inHitbox = inHitbox
	candidate.onScreen = onScreen
	candidate.world = worldTier

	candidate.dWorld = worldTier and (world - A3DGroup.worldOrigin()).Magnitude or 0
	candidate.aimWorld = world
	candidate.wallState = 0
	return candidate
end

local A3D_PRIORITY = setmetatable({ Smallest = 2, Largest = 3, ScreenCenter = 4 }, H2D.prio.meta)
local function a3dCandidateScore(candidate, mode)

	if candidate.world then return 1e6 + candidate.dWorld end

	if Config.A3DHitboxSelection then
		return candidate.dCursor
	end
	if mode == 2 then return candidate.size end
	if mode == 3 then return -candidate.size end
	if mode == 4 then return candidate.dCenter end
	if mode == 5 then return H2D.prio.score(candidate, "3D", Config.A3DPriority) end
	return candidate.dCursor
end

local A3DFamilyCandidatePool = {}
local A3DFamilyPoolUsed = 0

function A3DGroup.pickBest(cx, cy, now, currentPart, list, count)
	list = list or A3DGroup.list
	local best, bestScore = nil, math.huge
	local currentCandidate
	local currentEligible = false
	local hitboxMode = Config.A3DHitboxSelection
	local globalMode = Config.A3DGlobalMode

	local requireFOV = Config.A3DOnlyInFOV and not globalMode

	local priority = 1
	if not hitboxMode and not globalMode and list == A3DGroup.list then
		priority = A3D_PRIORITY[Config.A3DPriority] or 1
	end
	local familyCount = count or A3DGroup.count
	local validCount, eligibleCount = 0, 0

	local preferClear = list == A3DGroup.list and A3DGroup.prefersClear()
	local bestClearScore = math.huge
	local scenarioOn = list == A3DGroup.list and A3DGroup.scnActive()
	local scenarioState = A3DGroup.scn.state

	for i = 1, familyCount do
		local part = list[i]
		local cached = A3DFamilyCandidatePool[i]
		if part and part.Parent then
			local candidate = (not scenarioOn or scenarioState[part] == 1)
				and make3DCandidate(part, now, cx, cy, true, cached) or nil
			if candidate then
				A3DFamilyCandidatePool[i] = candidate
				validCount += 1
				if (hitboxMode and candidate.inHitbox) or (not hitboxMode and not candidate.world and (globalMode or candidate.inFOV)) then
					eligibleCount += 1
				end
				local eligible
				if hitboxMode then

					eligible = candidate.inHitbox
				else
					eligible = globalMode or candidate.inFOV or not requireFOV
				end
				if eligible then
					if part == currentPart then
						currentCandidate = candidate
						currentEligible = true
					end
					local score = a3dCandidateScore(candidate, priority)
					if preferClear then
						score = A3DGroup.wallAdjusted(candidate, score, cx, cy, bestClearScore)
						if score and candidate.wallState == 1 and score < bestClearScore then
							bestClearScore = score
						end
					end
					if score and score < bestScore then
						best, bestScore = candidate, score
					end
				end
			else
				if cached then cached.part = nil end
			end
		else
			if cached then cached.part = nil end
		end
	end

	if preferClear and currentCandidate and currentCandidate.wallState == 0 and not currentCandidate.world then
		A3DGroup.candidateObstructed(currentCandidate, cx, cy)
	end
	for i = familyCount + 1, A3DFamilyPoolUsed do
		local cached = A3DFamilyCandidatePool[i]
		if cached then cached.part = nil end
		A3DFamilyCandidatePool[i] = nil
	end
	A3DFamilyPoolUsed = familyCount
	A3DGroup.validCount, A3DGroup.eligibleCount = validCount, eligibleCount

	if A3DGroup.startStrict() then
		local under = A3DGroup.underCursor(A3DFamilyCandidatePool, familyCount, cx, cy)
		if under then
			best = under
		elseif currentCandidate and currentEligible then
			best = currentCandidate
		end
	end
	return best, currentCandidate
end

function A3DGroup.startStrict()
	return Config.A3DLimitNoTrack and Config.A3DStartOnTarget
end

A3DGroup.uc = { params = nil, list = {}, units = {}, cands = {} }

function A3DGroup.underCursor(pool, count, x, y)
	local camera = Camera
	if not camera then return nil end
	if Config.A3DTrackingMethod == "Camera" then
		local vs = camera.ViewportSize
		x, y = vs.X * 0.5, vs.Y * 0.5
	end
	local uc = A3DGroup.uc
	local list, units, cands = uc.list, uc.units, uc.cands
	table.clear(list)
	table.clear(units)
	table.clear(cands)
	local needFOV = Config.A3DOnlyInFOV and not Config.A3DGlobalMode
	local hitboxMode = Config.A3DHitboxSelection
	for i = 1, math.min(count or 0, 160) do
		local c = pool[i]
		local part = c and c.part
		if part and part.Parent and part:IsA("BasePart") then
			local eligible
			if hitboxMode then
				eligible = c.inHitbox
			else
				eligible = not c.world and (not needFOV or c.inFOV)
			end
			if eligible then
				local unit = A3DGroup.unitModel(part) or part
				cands[#cands + 1] = c
				units[#units + 1] = unit
				list[#list + 1] = unit
			end
		end
	end
	if #list == 0 then return nil end
	local ok, ray = pcall(camera.ViewportPointToRay, camera, x, y)
	if not ok or not ray then return nil end
	local params = uc.params
	if not params then
		params = RaycastParams.new()
		params.FilterType = Enum.RaycastFilterType.Include
		uc.params = params
	end
	params.FilterDescendantsInstances = list
	local hit = workspace:Raycast(ray.Origin, ray.Direction * A3DGroup.rayDistance(), params)
	local inst = hit and hit.Instance
	if not inst then return nil end
	for i = 1, #cands do
		if cands[i].part == inst then return cands[i] end
	end
	for i = 1, #cands do
		local unit = units[i]
		if unit ~= cands[i].part and inst:IsDescendantOf(unit) then return cands[i] end
	end
	return nil
end

A3DGroup.mem = {
	list = {}, index = {}, count = 0,
	entries = {},
	conns = {},
	running = false,
	appliedSource = nil,
	appliedPart = nil,
}

A3DGroup.memParts = {
	Head = { r6 = { "Head" }, r15 = { "Head" } },
	Torso = { r6 = { "Torso" }, r15 = { "HumanoidRootPart" } },
	LeftArm = { r6 = { "Left Arm" }, r15 = { "LeftLowerArm", "LeftUpperArm", "LeftHand" } },
	RightArm = { r6 = { "Right Arm" }, r15 = { "RightLowerArm", "RightUpperArm", "RightHand" } },
	LeftLeg = { r6 = { "Left Leg" }, r15 = { "LeftLowerLeg", "LeftUpperLeg", "LeftFoot" } },
	RightLeg = { r6 = { "Right Leg" }, r15 = { "RightLowerLeg", "RightUpperLeg", "RightFoot" } },
}

A3DGroup.memLegacy = { HumanoidRootPart = "Torso", LowerTorso = "Torso", ["Closest Part"] = "Torso" }

function A3DGroup.memResolve(char, name)
	local def = A3DGroup.memParts[A3DGroup.memLegacy[name] or name] or A3DGroup.memParts.Torso
	local r15
	if char:FindFirstChild("UpperTorso") then
		r15 = true
	elseif char:FindFirstChild("Torso") then
		r15 = false
	else
		local humanoid = char:FindFirstChildOfClass("Humanoid")
		if humanoid then r15 = humanoid.RigType == Enum.HumanoidRigType.R15 end
	end

	if r15 == nil then return nil end
	local names = r15 and def.r15 or def.r6
	for i = 1, #names do
		local inst = char:FindFirstChild(names[i])
		if inst and inst:IsA("BasePart") then return inst end
	end
	return nil
end

function A3DGroup.memAdd(part)
	local mem = A3DGroup.mem
	if mem.index[part] then return end
	local n = mem.count + 1
	mem.count = n
	mem.list[n] = part
	mem.index[part] = n
end

function A3DGroup.memRemove(part)
	local mem = A3DGroup.mem
	local i = mem.index[part]
	if not i then return end
	local n = mem.count
	local last = mem.list[n]
	if last and i ~= n then
		mem.list[i] = last
		mem.index[last] = i
	end
	mem.list[n] = nil
	mem.index[part] = nil
	mem.count = n - 1
end

function A3DGroup.memSetPart(entry, part)
	if entry.part == part then return end
	if entry.part then A3DGroup.memRemove(entry.part) end
	entry.part = part
	if part then A3DGroup.memAdd(part) end
end

function A3DGroup.memDropChar(entry)
	for _, c in ipairs(entry.charConns) do c:Disconnect() end
	table.clear(entry.charConns)
	if entry.parts then
		for part in pairs(entry.parts) do A3DGroup.memRemove(part) end
		table.clear(entry.parts)
		entry.parts = nil
	end
	A3DGroup.memSetPart(entry, nil)
	entry.char = nil
end

local function isBodyCharacterPart(part, char)
	local node = part.Parent
	while node and node ~= char do
		if node:IsA("Accessory") or node:IsA("Tool") then return false end
		node = node.Parent
	end
	return node == char
end

function A3DGroup.memSetChar(entry, char)
	A3DGroup.memDropChar(entry)
	if not char then return end
	entry.char = char
	if Config.A3DMemoryPart == "Closest Part" then

		entry.parts = {}
		local function addBodyPart(obj)
			if obj:IsA("BasePart") and isBodyCharacterPart(obj, char) and not entry.parts[obj] then
				entry.parts[obj] = true
				A3DGroup.memAdd(obj)
			end
		end
		for _, descendant in ipairs(char:GetDescendants()) do addBodyPart(descendant) end
		entry.charConns[1] = char.DescendantAdded:Connect(addBodyPart)
		entry.charConns[2] = char.DescendantRemoving:Connect(function(obj)
			if entry.parts and entry.parts[obj] then
				entry.parts[obj] = nil
				A3DGroup.memRemove(obj)
			end
		end)
	else
		A3DGroup.memSetPart(entry, A3DGroup.memResolve(char, Config.A3DMemoryPart))

		entry.charConns[1] = char.ChildAdded:Connect(function()
			if not entry.part and entry.char == char then
				A3DGroup.memSetPart(entry, A3DGroup.memResolve(char, Config.A3DMemoryPart))
			end
		end)
		entry.charConns[2] = char.ChildRemoved:Connect(function(child)
			if child == entry.part then A3DGroup.memSetPart(entry, nil) end
		end)
	end
end

function A3DGroup.memHook(player)
	local mem = A3DGroup.mem
	if player == LocalPlayer or mem.entries[player] then return end
	local entry = { player = player, char = nil, part = nil, charConns = {}, conns = {} }
	mem.entries[player] = entry
	entry.conns[1] = player.CharacterAdded:Connect(function(char) A3DGroup.memSetChar(entry, char) end)
	entry.conns[2] = player.CharacterRemoving:Connect(function() A3DGroup.memSetChar(entry, nil) end)
	if player.Character then A3DGroup.memSetChar(entry, player.Character) end
end

function A3DGroup.memUnhook(player)
	local mem = A3DGroup.mem
	local entry = mem.entries[player]
	if not entry then return end
	mem.entries[player] = nil
	for _, c in ipairs(entry.conns) do c:Disconnect() end
	table.clear(entry.conns)
	A3DGroup.memDropChar(entry)
end

function A3DGroup.memStart()
	local mem = A3DGroup.mem
	if mem.running then return end
	mem.running = true
	mem.appliedPart = Config.A3DMemoryPart
	mem.conns[1] = Players.PlayerAdded:Connect(A3DGroup.memHook)
	mem.conns[2] = Players.PlayerRemoving:Connect(A3DGroup.memUnhook)
	for _, player in ipairs(Players:GetPlayers()) do A3DGroup.memHook(player) end
end

function A3DGroup.memStop()
	local mem = A3DGroup.mem
	for i = 1, 2 do
		local c = mem.conns[i]
		if c then
			c:Disconnect()
			mem.conns[i] = nil
		end
	end
	local players = {}
	for player in pairs(mem.entries) do players[#players + 1] = player end
	for i = 1, #players do A3DGroup.memUnhook(players[i]) end
	table.clear(mem.list)
	table.clear(mem.index)
	mem.count = 0
	mem.running = false
	mem.appliedPart = nil
end

function A3DGroup.memRefreshPart()
	local mem = A3DGroup.mem
	mem.appliedPart = Config.A3DMemoryPart
	for _, entry in pairs(mem.entries) do
		if entry.char then
			local char = entry.char
			A3DGroup.memSetChar(entry, char)
		end
	end
end

function A3DGroup.memSwitchSource()
	Target3D = nil
	A3DLostTargetIdentity = nil
	A3DGroup.clear()
	for i = 1, A3DFamilyPoolUsed do
		local candidate = A3DFamilyCandidatePool[i]
		if candidate then candidate.part = nil end
		A3DFamilyCandidatePool[i] = nil
	end
	A3DFamilyPoolUsed = 0
	Dyn.clear()
	A3DAutoAcquireSuppressed = false
	clear3DPool()
	Last3DScan = 0
	PickJob = nil
	Rem.A3D[1], Rem.A3D[2] = 0, 0
	setA3DMarker(false)
end

function A3DGroup.memSync()
	local mem = A3DGroup.mem
	local source = Config.A3DTargetSource
	if mem.appliedSource ~= source then
		local first = mem.appliedSource == nil
		mem.appliedSource = source
		if not first and Config.A3DMaster then A3DGroup.memSwitchSource() end
	end
	if Config.A3DMaster and source == "Memory" then
		if not mem.running then A3DGroup.memStart() end
		if mem.appliedPart ~= Config.A3DMemoryPart then A3DGroup.memRefreshPart() end
	elseif mem.running then
		A3DGroup.memStop()
	end
end

function A3DGroup.memAcquire()
	if not Camera then return false end
	A3DGroup.memSync()
	local mem = A3DGroup.mem
	local now = clock()
	local cx, cy = get3DViewportCursor()
	local best = A3DGroup.pickBest(cx, cy, now, nil, mem.list, mem.count)
	if not (best and best.part and best.part.Parent) then return false end
	Target3D = { part = best.part, localOffset = nil, acquired = now, manual = false, groupSignature = nil }
	Rem.A3D[1], Rem.A3D[2] = 0, 0
	Cached3DBest = nil
	Last3DScan = now
	return true
end

local function choose3DBest(count, onlyFOV, mode)
	local best, bestScore = nil, math.huge

	local preferClear = A3DGroup.prefersClear()
	local bestClearScore = math.huge
	local cx, cy
	if preferClear then cx, cy = get3DViewportCursor() end
	for i = 1, count do
		local candidate = Pool3D[i]
		local insideHitbox = not Config.A3DHitboxSelection or candidate.inHitbox
		if insideHitbox and (not onlyFOV or candidate.inFOV) then
			local score = a3dCandidateScore(candidate, mode)
			if preferClear then
				score = A3DGroup.wallAdjusted(candidate, score, cx, cy, bestClearScore)
				if score and candidate.wallState == 1 and score < bestClearScore then
					bestClearScore = score
				end
			end
			if score and score < bestScore then
				best, bestScore = candidate, score
			end
		end
	end
	return best
end

local function gather3DTargets()
	local now = clock()
	local cx, cy = get3DViewportCursor()
	local count = 0
	gCur3D = nil

	local groupSignature = (Target3D and Target3D.groupSignature)
		or (A3DLostTargetIdentity and A3DLostTargetIdentity.groupSignature)
		or A3DGroup.activeSignature
	local scanCount = T3DCount
	local scanGroup = false
	if groupSignature then
		if A3DGroup.activeSignature ~= groupSignature then A3DGroup.rebuild(groupSignature) end
		scanCount = A3DGroup.count
		scanGroup = true
	end
	for i = 1, scanCount do
		local part
		if scanGroup then
			part = A3DGroup.list[i]
		else
			local rec = T3DList[i]
			part = rec and rec.part
		end
		local candidate
		if part and part.Parent and (not scanGroup or A3DGroup.scnAllows(part)) then
			candidate = make3DCandidate(part, now, cx, cy, scanGroup)
		end
		if candidate then
			count += 1
			local slot = Pool3D[count]
			if not slot then
				slot = {}
				Pool3D[count] = slot
			end
			for key, value in pairs(candidate) do slot[key] = value end
			if Target3D and Target3D.part == slot.part then gCur3D = slot end
		end
	end
	for i = count + 1, Pool3DUsed do
		Pool3D[i].part = nil
	end
	Pool3DUsed = count
	return count, cx, cy
end

local function pickBest3D()
	local count = Pool3DUsed
	local best
	local lostIdentity = A3DLostTargetIdentity
	if lostIdentity then
		local identityBest, identityScore = nil, math.huge
		local priorityMode = lostIdentity.groupSignature and 1 or (A3D_PRIORITY[Config.A3DPriority] or 1)
		local preferInFOV = Config.A3DOnlyInFOV and not Config.A3DGlobalMode
		for i = 1, count do
			local candidate = Pool3D[i]
			local part = candidate and candidate.part
			if part and part.Parent and (not Config.A3DHitboxSelection or candidate.inHitbox) then
				local model = part:FindFirstAncestorOfClass("Model")
				local matchesIdentity
				local samePartName = part.Name == lostIdentity.partName
				local sameParent = not lostIdentity.parentName or (part.Parent and part.Parent.Name == lostIdentity.parentName)
				local nearLastPosition = lostIdentity.position and (part.Position - lostIdentity.position).Magnitude <= 100
				if lostIdentity.groupSignature then
					matchesIdentity = A3DGroup.matches(lostIdentity.groupSignature, part)
				elseif lostIdentity.modelName then
					matchesIdentity = (model and model.Name == lostIdentity.modelName)
						or (samePartName and (sameParent or nearLastPosition))
				else
					matchesIdentity = samePartName and (sameParent or nearLastPosition)
				end
				if matchesIdentity then

					local score = a3dCandidateScore(candidate, priorityMode)
					local replace
					if not identityBest then
						replace = true
					elseif preferInFOV and candidate.inFOV ~= identityBest.inFOV then
						replace = candidate.inFOV
					else
						replace = score < identityScore
					end
					if replace then
						identityBest, identityScore = candidate, score
					end
				end
			end
		end
		if identityBest then
			A3DLostTargetIdentity = nil
			return identityBest
		end

		return nil
	end
	if Config.A3DGlobalMode then
		best = choose3DBest(count, false, 1)
	else
		local priorityMode = A3D_PRIORITY[Config.A3DPriority] or 1
		if Config.A3DOnlyInFOV then
			best = choose3DBest(count, true, priorityMode)

			if not best then best = choose3DBest(count, false, 1) end
		else

			best = choose3DBest(count, false, priorityMode)
		end
	end

	local current = gCur3D
	if current and not current.world and A3DGroup.prefersClear() and current.wallState == 0 then
		local wallX, wallY = get3DViewportCursor()
		A3DGroup.candidateObstructed(current, wallX, wallY)
	end
	if Target3D and Target3D.groupSignature then
		local requireFOV = Config.A3DOnlyInFOV and not Config.A3DGlobalMode
		local nearestFamilyTarget = choose3DBest(count, requireFOV, 1)

		return nearestFamilyTarget or current
	end
	if current then

		local forceSwitch = best and ((current.world and not best.world)
			or (current.wallState == 2 and best.wallState ~= 2))
		if forceSwitch then

		elseif Config.A3DSticky and (current.inFOV or not best or not best.inFOV) then
			best = current
		elseif Config.A3DSwitchThreshold > 0 and best and best.part ~= current.part
			and best.dCursor + Config.A3DSwitchThreshold > current.dCursor then
			best = current
		end
	end
	if A3DGroup.startStrict() then
		local wx, wy = get3DViewportCursor()
		local under = A3DGroup.underCursor(Pool3D, count, wx, wy)
		if under then
			best = under
		elseif current and current.part and current.part.Parent and not current.world
			and (Config.A3DHitboxSelection and current.inHitbox
				or (not Config.A3DHitboxSelection and (current.inFOV or Config.A3DGlobalMode or not Config.A3DOnlyInFOV))) then
			best = current
		end
	end
	return best
end

local A3DFOVCircle = Instance.new("Frame")
A3DFOVCircle.Name = "A3DFOVCircle"
A3DFOVCircle.AnchorPoint = Vector2.new(0.5, 0.5)
A3DFOVCircle.BackgroundTransparency = 1
A3DFOVCircle.BorderSizePixel = 0
A3DFOVCircle.Active = false
A3DFOVCircle.Visible = false
A3DFOVCircle.Parent = Screen
Instance.new("UICorner", A3DFOVCircle).CornerRadius = UDim.new(1, 0)
local A3DFOVStroke = Instance.new("UIStroke")
A3DFOVStroke.Parent = A3DFOVCircle
local A3DFOVState = {}

local A3DHitboxFrame = Instance.new("Frame")
A3DHitboxFrame.Name = "A3DHitboxSelection"
A3DHitboxFrame.AnchorPoint = Vector2.new(0.5, 0.5)
A3DHitboxFrame.BackgroundTransparency = 1
A3DHitboxFrame.BorderSizePixel = 0
A3DHitboxFrame.Active = false
A3DHitboxFrame.Visible = false
A3DHitboxFrame.ZIndex = 18
A3DHitboxFrame.Parent = Screen
local A3DHitboxStroke = Instance.new("UIStroke")
A3DHitboxStroke.Color = Color3.fromRGB(255, 190, 70)
A3DHitboxStroke.Thickness = 2
A3DHitboxStroke.Transparency = 0.05
A3DHitboxStroke.Parent = A3DHitboxFrame
local A3DHitboxCorner = Instance.new("UICorner")
A3DHitboxCorner.CornerRadius = UDim.new(0, 0)
A3DHitboxCorner.Parent = A3DHitboxFrame
local A3DHitboxVisualState = {}

local function updateA3DHitboxSelection()
	local state = A3DHitboxVisualState
	if not (Config.A3DMaster and Config.A3DHitboxSelection) then
		if state.visible then
			A3DHitboxFrame.Visible = false
			state.visible = false
		end
		return
	end
	if not state.visible then
		A3DHitboxFrame.Visible = true
		state.visible = true
	end
	if state.color ~= Config.A3DHitboxColor then
		state.color = Config.A3DHitboxColor
		A3DHitboxStroke.Color = state.color
	end
	local cx, cy = get3DViewportCursor()
	local shape, width, height = A3DHitbox.dimensions()
	if state.shape ~= shape then
		A3DHitboxCorner.CornerRadius = shape == "Circle" and UDim.new(1, 0) or UDim.new(0, 0)
		state.shape = shape
	end
	if state.width ~= width or state.height ~= height then
		A3DHitboxFrame.Size = UDim2.fromOffset(width, height)
		state.width, state.height = width, height
	end
	if state.x ~= cx or state.y ~= cy then
		A3DHitboxFrame.Position = UDim2.fromOffset(cx, cy)
		state.x, state.y = cx, cy
	end
end

local function updateA3DFOV()
	local state = A3DFOVState

	if not (Config.A3DMaster and Config.A3DShowFOV and not Config.A3DGlobalMode) then
		if state.visible then A3DFOVCircle.Visible = false; state.visible = false end
		return
	end
	if not state.visible then A3DFOVCircle.Visible = true; state.visible = true end

	local cx, cy = get3DViewportCursor()
	local ox, oy = getA3DFOVOrigin(cx, cy)
	local radius = Config.A3DFOVRadius
	if state.radius ~= radius then
		A3DFOVCircle.Size = UDim2.fromOffset(radius * 2, radius * 2)
		state.radius = radius
	end
	if state.x ~= ox or state.y ~= oy then
		A3DFOVCircle.Position = UDim2.fromOffset(ox, oy)
		state.x, state.y = ox, oy
	end
	local color = Config.A3DFOVColor
	if state.color ~= color then
		A3DFOVStroke.Color = color
		A3DFOVCircle.BackgroundColor3 = color
		state.color = color
	end
	local thickness = Config.A3DFOVThickness
	if state.thickness ~= thickness then A3DFOVStroke.Thickness = thickness; state.thickness = thickness end
	local transparency = Config.A3DFOVTransparency
	if state.transparency ~= transparency then A3DFOVStroke.Transparency = transparency; state.transparency = transparency end
	local fill = Config.A3DFOVFilled and Config.A3DFOVFillTransparency or 1
	if state.fill ~= fill then A3DFOVCircle.BackgroundTransparency = fill; state.fill = fill end
end

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Exclude
rayParams.IgnoreWater = true
pcall(function() rayParams.RespectCanCollide = false end)

function A3DGroup.rangeOrigin()
	local character = LocalPlayer.Character
	local root = character and (character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart)
	if root then return root.Position end
	local camera = Camera
	return camera and camera.CFrame.Position or Vector3.zero
end

function A3DGroup.inRange(part)
	local range = Config.A3DMaxStuds
	if not range or range <= 0 then return true end
	return (part.Position - A3DGroup.rangeOrigin()).Magnitude <= range
end

function A3DGroup.rayDistance()
	local limit = 15000
	if Config.A3DMaxStuds > 0 then
		local camera = Camera
		local offset = camera and (camera.CFrame.Position - A3DGroup.rangeOrigin()).Magnitude or 0
		limit = math.min(limit, Config.A3DMaxStuds + offset + 50)
	end
	return limit
end

function A3DGroup.pickRadius()
	local camera = Camera
	local height = camera and camera.ViewportSize.Y or 1080
	return math.clamp(height * 0.08, 48, 120)
end

local function raycastUnderCursor(cx, cy, rayMode)
	local camera = Camera
	if not camera then return nil, false end
	local ray
	if rayMode == "Screen Raycast" then

		local inset = GuiService:GetGuiInset()
		ray = camera:ScreenPointToRay(cx - inset.X, cy - inset.Y)
	elseif rayMode == "Mouse.UnitRay" and Config.CursorSource ~= "MouseXY"
		and Config.CursorOffsetX == 0 and Config.CursorOffsetY == 0 then

		ray = Mouse.UnitRay
	else

		ray = camera:ViewportPointToRay(cx, cy)
	end
	local direction = ray.Direction * A3DGroup.rayDistance()
	local ignore = { camera }
	local character = LocalPlayer.Character
	if character then ignore[2] = character end
	rayParams.FilterDescendantsInstances = ignore

	for _ = 1, 40 do
		local result = workspace:Raycast(ray.Origin, direction, rayParams)
		if not result then return nil, false end
		local instance = result.Instance
		if not instance:IsA("BasePart") then return nil, true end
		local transparency = get3DTransparency(instance)
		if transparency >= A3DHitbox.invisibleWallThreshold or A3DGroup.cameraBound(instance) then
			table.insert(ignore, instance)
			rayParams.FilterDescendantsInstances = ignore
		else

			local valid = validate3DPart(instance, clock(), true)
			if valid then return result, false end

			return nil, true
		end
	end
	return nil, false
end

local function mouseTargetResult()

	if Config.CursorSource == "MouseXY" or Config.CursorOffsetX ~= 0 or Config.CursorOffsetY ~= 0 then return nil end
	local part = Mouse.Target
	if not part or not part:IsA("BasePart") or not part.Parent then return nil end
	local transparency = get3DTransparency(part)
	if transparency >= A3DHitbox.invisibleWallThreshold then return nil end
	local valid = validate3DPart(part, clock(), true)
	if not valid then return nil end
	local hitPosition = Mouse.Hit.Position
	return { Instance = part, Position = hitPosition }
end

A3DGroup.hitParams = RaycastParams.new()
A3DGroup.hitParams.FilterType = Enum.RaycastFilterType.Include

function A3DGroup.cursorHitOn(part, cx, cy)
	local camera = Camera
	if not (camera and part and part.Parent and part:IsA("BasePart")) then return nil end
	local ok, ray = pcall(camera.ViewportPointToRay, camera, cx, cy)
	if not ok or not ray then return nil end
	local params = A3DGroup.hitParams
	params.FilterDescendantsInstances = { part }
	local hit = workspace:Raycast(ray.Origin, ray.Direction * A3DGroup.rayDistance(), params)
	if hit and hit.Instance == part then return hit.Position end
	local cf, half = part.CFrame, part.Size * 0.5
	local origin = cf:PointToObjectSpace(ray.Origin)
	local direction = cf:VectorToObjectSpace(ray.Direction)
	local t = math.max(0, -origin:Dot(direction))
	local point = origin + direction * t
	point = Vector3.new(
		math.clamp(point.X, -half.X, half.X),
		math.clamp(point.Y, -half.Y, half.Y),
		math.clamp(point.Z, -half.Z, half.Z)
	)
	return cf:PointToWorldSpace(point)
end

local function projectedTargetResult(cx, cy)
	local camera = Camera
	if not camera then return nil end
	local bestPart, bestPosition, bestDistance = nil, nil, A3DGroup.pickRadius()
	local now = clock()
	for i = 1, T3DCount do
		local rec = T3DList[i]
		local part = rec and rec.part
		if part and part.Parent and validate3DPart(part, now, true) then
			local distanceFromCamera = (part.Position - camera.CFrame.Position).Magnitude
			if A3DGroup.inRange(part) then
				local point, onScreen = camera:WorldToViewportPoint(part.Position)
				if onScreen and point.Z > 0 then
					local dx, dy = point.X - cx, point.Y - cy
					local distance = sqrt(dx * dx + dy * dy)
					if distance <= bestDistance then
						bestPart, bestPosition, bestDistance = part, part.Position, distance
					end
				end
			end
		end
	end
	if bestPart then return { Instance = bestPart, Position = A3DGroup.cursorHitOn(bestPart, cx, cy) or bestPosition } end
	return nil
end

local function getManual3DSelection(cx, cy)
	local method = Config.A3DSelectionMethod
	local result, blocked, blockedAny = nil, false, false

	if method == "Mouse.UnitRay" or method == "Hybrid" then
		result, blocked = raycastUnderCursor(cx, cy, "Mouse.UnitRay")
		if result then return result end
		blockedAny = blockedAny or blocked
	end
	if method == "Mouse.Target / Mouse.Hit" or method == "Hybrid" then
		result = mouseTargetResult()
		if result then return result end
	end
	if method == "Viewport Raycast" or method == "Hybrid" then
		result, blocked = raycastUnderCursor(cx, cy, "Viewport Raycast")
		if result then return result end
		blockedAny = blockedAny or blocked
	end
	if method == "Screen Raycast" or method == "Hybrid" then
		result, blocked = raycastUnderCursor(cx, cy, "Screen Raycast")
		if result then return result end
		blockedAny = blockedAny or blocked
	end

	if (method == "Screen Projection" or method == "Hybrid") and not blockedAny then
		return projectedTargetResult(cx, cy)
	end
	return nil
end

local function releaseTarget3D()
	Flick3DState.finishFlick3D()
	Target3D = nil
	A3DLostTargetIdentity = nil
	A3DGroup.clear()
	for i = 1, A3DFamilyPoolUsed do
		local candidate = A3DFamilyCandidatePool[i]
		if candidate then candidate.part = nil end
		A3DFamilyCandidatePool[i] = nil
	end
	A3DFamilyPoolUsed = 0
	Dyn.clear()
	A3DAutoAcquireSuppressed = true
	A3DTrackActive = false
	A3DTrackHeld = false
	clear3DPool()
	Last3DScan = 0
	PickJob = nil
	setA3DMarker(false)
end

local function onSelected3D()
	if not HasSeeded3D then start3DSeed() end
	A3DLostTargetIdentity = nil
	A3DAutoAcquireSuppressed = false
	Rem.A3D[1], Rem.A3D[2] = 0, 0
	Cached3DBest = nil
	Last3DScan = 0
end

local function finishPick(job)
	PickJob = nil
	local best
	if job.hitbox then

		best = A3DGroup.refinePick(job)
	else
		best = job.bestInFOV or job.bestAny
	end
	if best and best.part and Config.A3DSkipBackdrops and A3DGroup.isBackdrop(best.part) then best = nil end
	if job.cursorArea and not (best and best.part and best.part.Parent) then

		A3DGroup.selectByRay(job.cx, job.cy, job.previousTarget)
		return
	end
	if best and best.part and best.part.Parent then
		if job.manual and Config.A3DMulti and A3DGroup.activeSignature and A3DGroup.index[best.part] then
			if A3DGroup.releaseFamily(A3DGroup.sigOf[best.part] or A3DGroup.activeSignature) then
				Target3D = nil
				onSelected3D()
			else
				releaseTarget3D()
			end
			return
		end
		if job.hitbox and job.previousTarget == best.part then
			releaseTarget3D()
			return
		end
		if job.manual and Config.A3DMulti and A3DGroup.activeSignature then
			local hitPosition = A3DGroup.cursorHitOn(best.part, job.cx, job.cy)
			local offset = hitPosition and best.part.CFrame:PointToObjectSpace(hitPosition) or nil
			if A3DGroup.addExtra(best.part, A3DGroup.signature(best.part), offset) then
				Target3D = {
					part = best.part,
					localOffset = Config.A3DAimPoint == "HitPoint" and offset or nil,
					acquired = clock(),
					manual = true,
					groupSignature = A3DGroup.activeSignature,
					selNorm = A3DGroup.normalizeOffset(best.part, offset),
				}
				onSelected3D()
			end
			return
		end
		if job.manual then
			if H2D.count > 0 then H2D.clearAll() end
			A3DTrackActive = false
			A3DTrackHeld = false
		end
		local groupSignature = job.manual and A3DGroup.signature(best.part) or nil

		local localOffset = nil
		local selOffset = nil
		if job.cursorArea or job.manual then
			local hitPosition = A3DGroup.cursorHitOn(best.part, job.cx, job.cy)
			if hitPosition then selOffset = best.part.CFrame:PointToObjectSpace(hitPosition) end
			if Config.A3DAimPoint == "HitPoint" then localOffset = selOffset end
		end
		Target3D = {
			part = best.part,
			localOffset = localOffset,
			acquired = clock(),
			manual = job.manual == true,
			groupSignature = groupSignature,
			selNorm = A3DGroup.normalizeOffset(best.part, selOffset),
		}
		if groupSignature then A3DGroup.begin(best.part, groupSignature, localOffset) end
		onSelected3D()
	end
end

H2D.hover = { next = 0, obj = nil, part = nil, list = {} }

function H2D.hoverBox(x, y, w, h)
	local box = H2D.hover.box
	if not x then
		if box and box.Visible then box.Visible = false end
		return
	end
	if not box then
		box = Instance.new("Frame")
		box.Name = "HoverHighlight"
		box.BackgroundTransparency = 1
		box.BorderSizePixel = 0
		box.Active = false
		box.ZIndex = 19
		box.Parent = Screen
		local stroke = Instance.new("UIStroke")
		stroke.Color = Color3.new(1, 1, 1)
		stroke.Thickness = 1
		stroke.Transparency = 0.35
		stroke.Parent = box
		for _, c in ipairs({ { 0, 0 }, { 1, 0 }, { 0, 1 }, { 1, 1 } }) do
			local ax, ay = c[1], c[2]
			for _, horizontal in ipairs({ true, false }) do
				local bar = Instance.new("Frame")
				bar.AnchorPoint = Vector2.new(ax, ay)
				bar.Position = UDim2.new(ax, ax == 0 and -2 or 2, ay, ay == 0 and -2 or 2)
				bar.Size = horizontal and UDim2.fromOffset(10, 3) or UDim2.fromOffset(3, 10)
				bar.BackgroundColor3 = Color3.new(1, 1, 1)
				bar.BorderSizePixel = 0
				bar.Active = false
				bar.ZIndex = 20
				bar.Parent = box
			end
		end
		H2D.hover.box = box
	end
	box.Position = UDim2.fromOffset(x, y)
	box.Size = UDim2.fromOffset(w, h)
	if not box.Visible then box.Visible = true end
end

H2D.hover.corners = {}
H2D.hover.edges = {}
H2D.hover.pts = {}
function H2D.hoverPart(camera, part)
	local hv = H2D.hover
	local dots, edges = hv.corners, hv.edges
	if not part then
		for i = 1, #dots do
			if dots[i].Visible then dots[i].Visible = false end
		end
		for i = 1, #edges do
			if edges[i].Visible then edges[i].Visible = false end
		end
		return
	end
	if #dots == 0 then
		for i = 1, 8 do
			local d = Instance.new("Frame")
			d.Name = "HoverVertex"
			d.AnchorPoint = Vector2.new(0.5, 0.5)
			d.Size = UDim2.fromOffset(5, 5)
			d.Rotation = 45
			d.BackgroundColor3 = Color3.new(1, 1, 1)
			d.BorderSizePixel = 0
			d.Active = false
			d.Visible = false
			d.ZIndex = 20
			d.Parent = Screen
			local stroke = Instance.new("UIStroke")
			stroke.Color = Color3.new(0, 0, 0)
			stroke.Transparency = 0.5
			stroke.Parent = d
			dots[i] = d
		end
		for i = 1, 8 do
			edges[i] = Visuals2D.makeOverlayLine(Screen, "HoverEdge", Color3.new(1, 1, 1), 19)
		end
	end
	local pts = hv.pts
	table.clear(pts)
	local cf, size = part.CFrame, part.Size * 0.5
	local i = 0
	local behind = false
	for xi = 0, 1 do
		local x = xi * 2 - 1
		for yi = 0, 1 do
			local y = yi * 2 - 1
			for zi = 0, 1 do
				local z = zi * 2 - 1
				i += 1
				local point = camera:WorldToViewportPoint(cf:PointToWorldSpace(Vector3.new(x * size.X, y * size.Y, z * size.Z)))
				local d = dots[i]
				if point.Z > 0 then
					d.Position = UDim2.fromOffset(point.X, point.Y)
					if not d.Visible then d.Visible = true end
					pts[#pts + 1] = Vector2.new(point.X, point.Y)
				else
					behind = true
					if d.Visible then d.Visible = false end
				end
			end
		end
	end
	local hull = {}
	if not behind and #pts >= 3 then
		table.sort(pts, function(a, b) return a.X < b.X or (a.X == b.X and a.Y < b.Y) end)
		local function cross(o, a, b) return (a.X - o.X) * (b.Y - o.Y) - (a.Y - o.Y) * (b.X - o.X) end
		for _, pt in ipairs(pts) do
			while #hull >= 2 and cross(hull[#hull - 1], hull[#hull], pt) <= 0 do table.remove(hull) end
			hull[#hull + 1] = pt
		end
		local lower = #hull + 1
		for k = #pts - 1, 1, -1 do
			local pt = pts[k]
			while #hull >= lower and cross(hull[#hull - 1], hull[#hull], pt) <= 0 do table.remove(hull) end
			hull[#hull + 1] = pt
		end
		table.remove(hull)
	end
	for k = 1, #edges do
		local a, b = hull[k], hull[k + 1] or hull[1]
		if a and b and k <= #hull then
			Visuals2D.setOverlayLine(edges[k], a.X, a.Y, b.X, b.Y, 2, Color3.new(1, 1, 1), 0.9)
		elseif edges[k].Visible then
			edges[k].Visible = false
		end
	end
end

H2D.hover.rayParams = RaycastParams.new()
H2D.hover.rayParams.FilterType = Enum.RaycastFilterType.Exclude
H2D.hover.rayIgnore = {}
H2D.hover.lastMouse = Vector2.new(-1, -1)
H2D.hover.lastCam = CFrame.new()

function H2D.hoverRay(camera, cx, cy)
	local hv = H2D.hover
	local ok, ray = pcall(camera.ViewportPointToRay, camera, cx, cy)
	if not ok or not ray then return nil end
	local ignore = hv.rayIgnore
	table.clear(ignore)
	ignore[1] = camera
	if LocalPlayer.Character then ignore[2] = LocalPlayer.Character end
	local params = hv.rayParams
	params.FilterDescendantsInstances = ignore
	local direction = ray.Direction * A3DGroup.rayDistance()
	for _ = 1, 6 do
		local result = workspace:Raycast(ray.Origin, direction, params)
		if not result then return nil end
		local inst = result.Instance
		if inst:IsA("BasePart") and not inst:IsA("Terrain") and inst.Transparency < 0.95 then return inst end
		if inst:IsA("Terrain") then return nil end
		ignore[#ignore + 1] = inst
		params.FilterDescendantsInstances = ignore
	end
	return nil
end

function H2D.hoverStep(camera)
	local hv = H2D.hover
	local now = clock()
	local mouse = UserInputService:GetMouseLocation()
	local camCF = camera and camera.CFrame or hv.lastCam
	local mouseMoved = (mouse - hv.lastMouse).Magnitude > 2
	local camMoved = (camCF.Position - hv.lastCam.Position).Magnitude > 0.05
		or camCF.LookVector:Dot(hv.lastCam.LookVector) < 0.99999
	local refresh = now >= hv.next and (mouseMoved or camMoved or now - (hv.lastRefresh or 0) > 1)
	local refresh2D = now >= (hv.next2D or 0) and (mouseMoved or now - (hv.lastRefresh2D or 0) > 1)
	if refresh then
		hv.next = now + 0.1
		hv.lastRefresh = now
		hv.lastCam = camCF
	end
	if refresh2D then
		hv.next2D = now + 0.2
		hv.lastRefresh2D = now
		hv.lastMouse = mouse
	end
	local overMenu = Perf.uiBlock
	local nothingSelected = Config.A3DMulti or (H2D.count == 0 and not A3DGroup.activeSignature)
	local hovering2D = false
	if Config.HoverHighlight and Config.AimMaster and Config.A3DSelectMode == "2D" and nothingSelected and not overMenu then
		if refresh2D then
			local sx, sy = getCursorXY()
			local ok, obj = pcall(H2D.pick, sx, sy)
			obj = ok and obj or nil
			if obj and H2D.tooBig(obj) then obj = nil end
			hv.obj = obj
			H2D.lastMsg, H2D.hint = nil, nil
		end
		local obj = hv.obj
		if obj and obj.Parent then
			local p, sz = obj.AbsolutePosition, obj.AbsoluteSize
			local offX, offY = H2D.selectionOffset()
			H2D.hoverBox(p.X + offX, p.Y + offY, sz.X, sz.Y)
			hovering2D = true
		else
			H2D.hoverBox(nil)
		end
	else
		hv.obj = nil
		H2D.hoverBox(nil)
	end
	if not (camera and Config.A3DHoverHighlight and Config.A3DMaster and not hovering2D and not overMenu
		and Config.A3DSelectMode ~= "2D"
		and Config.A3DTargetSource ~= "Memory" and nothingSelected) then
		hv.part = nil
		H2D.hoverPart(nil, nil)
		return
	end
	if refresh then
		local cx, cy = get3DViewportCursor()
		local inst = H2D.hoverRay(camera, cx, cy)
		if inst and Config.A3DSkipBackdrops and A3DGroup.isBackdrop(inst) then inst = nil end
		hv.part = inst
	end
	local part = hv.part
	if part and part.Parent then
		H2D.hoverPart(camera, part)
	else
		H2D.hoverPart(nil, nil)
	end
end

function A3DGroup.selectByRay(cx, cy, previousTarget)
	local result = A3DGroup.preferSmall(getManual3DSelection(cx, cy), cx, cy)
	if result and result.Instance and Config.A3DSkipBackdrops and A3DGroup.isBackdrop(result.Instance) then result = nil end
	if result and result.Instance and result.Instance:IsA("BasePart") then
		local hitPart = result.Instance
		if Config.A3DMulti and A3DGroup.activeSignature and A3DGroup.index[hitPart] then
			if A3DGroup.releaseFamily(A3DGroup.sigOf[hitPart] or A3DGroup.activeSignature) then
				Target3D = nil
				onSelected3D()
			else
				releaseTarget3D()
			end
			return
		end
		if previousTarget == hitPart then
			releaseTarget3D()
			return
		end
		if not HasSeeded3D then start3DSeed() end
		local localOffset = hitPart.CFrame:PointToObjectSpace(result.Position)
		if Config.A3DMulti and A3DGroup.activeSignature then
			if A3DGroup.addExtra(hitPart, A3DGroup.signature(hitPart), localOffset) then
				Target3D = {
					part = hitPart,
					localOffset = Config.A3DAimPoint == "HitPoint" and localOffset or nil,
					acquired = clock(),
					manual = true,
					groupSignature = A3DGroup.activeSignature,
					selNorm = A3DGroup.normalizeOffset(hitPart, localOffset),
				}
				onSelected3D()
			end
			return
		end
		if H2D.count > 0 then H2D.clearAll() end
		A3DTrackActive = false
		A3DTrackHeld = false
		local groupSignature = A3DGroup.signature(result.Instance)
		Target3D = {
			part = result.Instance,
			localOffset = localOffset,
			acquired = clock(),
			manual = true,
			groupSignature = groupSignature,
			selNorm = A3DGroup.normalizeOffset(result.Instance, localOffset),
		}
		A3DGroup.begin(result.Instance, groupSignature, localOffset)
		onSelected3D()
	else
		if not HasSeeded3D then start3DSeed() end
		local snapshot
		if HasSeeded3D then
			snapshot = table.create(T3DCount)
			for i = 1, T3DCount do snapshot[i] = T3DList[i] end
		end
		PickJob = {
			list = snapshot,
			n = snapshot and #snapshot or 0,
			i = 1,
			waitingForSeed = not HasSeeded3D,
			cx = cx,
			cy = cy,
			manual = true,
			bestInFOV = nil,
			scoreInFOV = math.huge,
			bestAny = nil,
			scoreAny = math.huge,
		}
	end
end

local function acquireBest3D()
	if not Camera then return false end
	if Config.A3DTargetSource == "Memory" then return A3DGroup.memAcquire() end
	local savedGroupSignature = (A3DLostTargetIdentity and A3DLostTargetIdentity.groupSignature)
		or A3DGroup.activeSignature
	gather3DTargets()
	local best = pickBest3D()
	local scanTime = clock()
	if not best or not best.part or not best.part.Parent then
		Cached3DBest = nil
		Last3DScan = scanTime
		return false
	end
	if savedGroupSignature and A3DGroup.activeSignature ~= savedGroupSignature then
		A3DGroup.rebuild(savedGroupSignature)
	end
	Target3D = {
		part = best.part,
		localOffset = savedGroupSignature and A3DGroup.aimOffset(best.part) or nil,
		acquired = scanTime,
		groupSignature = savedGroupSignature,
	}
	onSelected3D()
	Cached3DBest = best
	Last3DScan = scanTime
	return true
end

local function pickJobStep()
	local job = PickJob
	if not job then return end
	if not Config.A3DMaster or not Camera then PickJob = nil; return end
	if job.hitbox and not job.cursorArea and not Config.A3DHitboxSelection then PickJob = nil; return end

	if job.waitingForSeed then
		if not HasSeeded3D then return end
		job.list = table.create(T3DCount)
		for index = 1, T3DCount do job.list[index] = T3DList[index] end
		job.n = #job.list
		job.i = 1
		job.waitingForSeed = false
	end
	local list, n, i = job.list, job.n, job.i
	local bestInFOV, scoreInFOV = job.bestInFOV, job.scoreInFOV
	local bestAny, scoreAny = job.bestAny, job.scoreAny

	local deadline = clock() + (job.hitbox and 0.006 or 0.0015)
	local count = 0
	while i <= n do
		local rec = list[i]
		i += 1
		if rec and rec.part and rec.part.Parent then
			local candidate
			if job.hitbox then
				local part = rec.part
				if not A3DGroup.broadReject(part, job) and validate3DPart(part, clock(), true) then
					local withinWorldRange = A3DGroup.inRange(part)
					if withinWorldRange and A3DHitbox.test(part, job.cx, job.cy, job.shape, job.width, job.height) then

						local point = Camera:WorldToViewportPoint(get3DAimWorldPos(part, nil))
						if point.Z > 0 then
							local dx, dy = point.X - job.cx, point.Y - job.cy
							candidate = {
								part = part,
								dCursor = sqrt(dx * dx + dy * dy),
								size = math.max(part.Size.X, part.Size.Y, part.Size.Z),
								dCenter = 0,
								inFOV = true,
								inHitbox = true,
							}
						end
					end
				end
			elseif job.manual then
				local part = rec.part
				if validate3DPart(part, clock(), true) then
					local point, onScreen = Camera:WorldToViewportPoint(part.Position)
					if onScreen and point.Z > 0 then
						local dx, dy = point.X - job.cx, point.Y - job.cy
						local distance = sqrt(dx * dx + dy * dy)
						if distance <= A3DGroup.pickRadius() then
							candidate = { part = part, dCursor = distance, size = math.max(part.Size.X, part.Size.Y, part.Size.Z), dCenter = distance, inFOV = true }
						end
					end
				end
			else
				candidate = make3DCandidate(rec.part, clock(), job.cx, job.cy)
			end
			if candidate and job.hitbox and job.cands then job.cands[#job.cands + 1] = candidate end
			local candidateInRange = candidate and (job.hitbox or candidate.dCursor <= A3DGroup.pickRadius())
			if candidateInRange then
				local mode = job.hitbox and 1 or (job.manual and 1 or (Config.A3DGlobalMode and 1 or (A3D_PRIORITY[Config.A3DPriority] or 1)))
				local score = job.hitbox and candidate.dCursor or a3dCandidateScore(candidate, mode)
				if job.manual or Config.A3DGlobalMode or candidate.inFOV then
					if score < scoreInFOV then
						bestInFOV, scoreInFOV = candidate, score
					end
				elseif not Config.A3DOnlyInFOV and score < scoreAny then
					bestAny, scoreAny = candidate, score
				end
			end
		end
		count += 1
		if count >= 96 then
			count = 0
			if clock() > deadline then break end
		end
	end
	job.i = i
	job.bestInFOV, job.scoreInFOV = bestInFOV, scoreInFOV
	job.bestAny, job.scoreAny = bestAny, scoreAny
	if i > n then finishPick(job) end
end

local function toggleTarget3D()

	PickJob = nil
	local previousTarget = Target3D and Target3D.part
	local cx, cy = get3DViewportCursor()

	local cursorArea = not Config.A3DHitboxSelection
	local shape, width, height
	if cursorArea then
		shape, width, height = "Square", A3DHitbox.cursorAreaSize, A3DHitbox.cursorAreaSize
	else
		shape, width, height = A3DHitbox.dimensions()
	end
	if not HasSeeded3D then start3DSeed() end
	local snapshot
	if HasSeeded3D then
		snapshot = table.create(T3DCount)
		for i = 1, T3DCount do snapshot[i] = T3DList[i] end
	end
	PickJob = {
		list = snapshot,
		n = snapshot and #snapshot or 0,
		i = 1,
		waitingForSeed = not HasSeeded3D,
		cx = cx,
		cy = cy,
		manual = true,
		hitbox = true,
		cursorArea = cursorArea,
		cands = {},
		shape = shape,
		width = width,
		height = height,
		previousTarget = previousTarget,
		bestInFOV = nil,
		scoreInFOV = math.huge,
		bestAny = nil,
		scoreAny = math.huge,
	}
end

local function isA3DTrackingActive()
	if Config.A3DMaster and Flick3DState.flick3DPending then return true end
	if not (Config.A3DMaster and Config.A3DEnabled) then return false end
	if Config.A3DMode == "Always" then return true end
	if Config.A3DMode == "Hold" then return A3DTrackHeld end
	if Config.A3DMode == "Flick" then
		return Flick3DState.flick3DPending
	end

	return A3DTrackActive
end

local function toggleA3DTracking()
	if not Config.A3DMaster then return end
	if Config.A3DMode == "Flick" then
		if Flick3DState.flick3DPending then
			Flick3DState.finishFlick3D()
		else
			Config.A3DEnabled = true
			Flick3DState.startShot("mode")
		end
		UIDirty = true
		return
	end
	if Config.A3DMode == "Hold" then

		A3DAutoAcquireSuppressed = false
		Config.A3DEnabled = true
		A3DTrackHeld = true
		A3DTrackActive = true
		if not Target3D or not Target3D.part or not Target3D.part.Parent then acquireBest3D() end
		A3DGroup.armStart()
		UIDirty = true
		return
	end

	Config.A3DEnabled = not Config.A3DEnabled
	if Config.A3DEnabled then
		A3DAutoAcquireSuppressed = false
		if not Target3D or not Target3D.part or not Target3D.part.Parent then acquireBest3D() end
		A3DTrackActive = Config.A3DMode == "Toggle"
		A3DGroup.armStart()
	else
		A3DTrackActive = false
		A3DTrackHeld = false
	end
	UIDirty = true
end

function Flick3DState.startShot(source)
	A3DAutoAcquireSuppressed = false
	if not Target3D or not Target3D.part or not Target3D.part.Parent then
		acquireBest3D()
	end
	Flick3DState.flick3DPending = true
	Flick3DState.source = source
	Flick3DState.flick3DStarted = clock()
	Flick3DState.flick3DTarget = Target3D and Target3D.part and Target3D.part.Parent and Target3D.part or nil
	Flick3DState.moveFrame = nil
	Flick3DState.waitFrames = 0
	Flick.s3D.lastFrame = -1
	Flick.s3D.id = nil
	Flick.s3D.active = false
	Flick.s3D.start = 0
	Flick.s3D.blendStart = nil
	Rem.A3D[1], Rem.A3D[2] = 0, 0
	Rem.A3DShot[1], Rem.A3DShot[2] = 0, 0
	A3DGroup.armStart(true)
end

function Flick3DState.toggleShot()
	if not Config.A3DMaster or not Config.A3DShotEnabled then return end
	if Flick3DState.flick3DPending then
		Flick3DState.finishFlick3D()
	else
		Flick3DState.startShot("key")
	end
	UIDirty = true
end

function Flick3DState.shotAllowed()
	if not Config.A3DMaster then return false end
	if Flick3DState.source == "key" then return Config.A3DShotEnabled == true end
	return Config.A3DEnabled == true and Config.A3DMode == "Flick"
end

H2D.aimPointMap = { HitPoint = "Selected Point", PartCenter = "Center", ["Random Point"] = "Random Point" }
function H2D.unifiedSync()
	local C = Config
	local master = C.A3DMaster and C.A3DTargetSource ~= "Memory"
	if C.AimMaster and not master then
		H2D.clearAll()
	end
	C.AimMaster = master
	C.Enabled = master and isA3DTrackingActive()
	C.AimMode = "Toggle"
	C.ToggleKey = Enum.KeyCode.Unknown
	C.HitboxKey = C.A3DKey
	C.SmoothMode, C.Speed, C.Factor, C.PixelsPerSecond = C.A3DSmoothMode, C.A3DSpeed, C.A3DFactor, C.A3DPixelsPerSecond
	C.SmoothnessEnabled, C.SmoothnessX, C.SmoothnessY = C.A3DSmoothnessEnabled, C.A3DSmoothnessX, C.A3DSmoothnessY
	C.Strength, C.Jitter = C.A3DStrength, C.A3DJitter
	C.FlickEnabled, C.FlickFinishRadius, C.FlickSmoothMode = C.A3DFlickEnabled, C.A3DFlickFinishRadius, C.A3DFlickSmoothMode
	C.FlickSpeed, C.FlickFactor, C.FlickPixelsPerSecond = C.A3DFlickSpeed, C.A3DFlickFactor, C.A3DFlickPixelsPerSecond
	C.FlickSmoothnessEnabled, C.FlickSmoothnessX, C.FlickSmoothnessY = C.A3DFlickSmoothnessEnabled, C.A3DFlickSmoothnessX, C.A3DFlickSmoothnessY
	C.FlickStrength, C.FlickJitter = C.A3DFlickStrength, C.A3DFlickJitter
	C.AdjustFlick, C.AdjustFlickRadius, C.AdjustFlickSpeed = C.A3DAdjustFlick, C.A3DAdjustFlickRadius, C.A3DAdjustFlickSpeed
	C.LimitNoTrack, C.LimitHold, C.LimitRadius, C.LimitShow = C.A3DLimitNoTrack, C.A3DLimitHold, 100, false
	C.Sticky = C.A3DSticky
	C.ShowFOV, C.FOVRadius, C.OnlyInFOV = false, C.A3DFOVRadius, C.A3DOnlyInFOV
	C.Priority = C.A3DPriority
	C.HitboxAimPoint = H2D.aimPointMap[C.A3DAimPoint] or "Center"
	C.RandomPrecision, C.RandomSpread = C.A3DRandomPrecision, C.A3DRandomSpread
	C.ShowMarker, C.MarkerColor = C.A3DShowMarker, C.A3DMarkerColor
	C.SelMarker, C.SelMarkerColor = C.A3DSelMarker, C.A3DSelMarkerColor
	C.SelMarkerPoint = C.A3DSelMarkerPoint == "Part Center" and "Center" or "Selected Point"
	C.HoverHighlight = C.A3DHoverHighlight
	C.HitboxSelection, C.HitboxArea = C.A3DHitboxSelection, C.A3DHitboxSelection
	C.HitboxShape, C.HitboxWidth, C.HitboxHeight, C.HitboxAreaColor = C.A3DHitboxShape, C.A3DHitboxWidth, C.A3DHitboxHeight, C.A3DHitboxColor
	C.HitboxMulti, C.HitboxOnly = C.A3DMulti, true
	C.HitboxIgnoreBackdrops, C.HitboxFamilyMatch = true, C.A3DFamilyMatch
	C.IgnoreFading, C.FadeThreshold = C.A3DIgnoreFading, C.A3DFadeThreshold
	C.IgnoreStale, C.StaleTime = C.A3DIgnoreStale, C.A3DStaleTime
	local only2D = A3DGroup.only2D()
	if only2D ~= H2D.lastOnly2D then
		H2D.lastOnly2D = only2D
		UIDirty = true
	end
end

function A3DGroup.armStart(flick)
	local mode = flick and "Flick" or Config.A3DMode
	H2D.lim.s3D.gate = (A3DGroup.startStrict() and (mode == "Toggle" or mode == "Flick")) and clock() or nil
end

function A3DGroup.rejectStart()
	if Flick3DState.flick3DPending then
		Flick3DState.finishFlick3D()
	elseif Config.A3DMode ~= "Always" and Config.A3DMode ~= "Flick" then
		Config.A3DEnabled = false
		A3DTrackActive = false
		A3DTrackHeld = false
	end
	Rem.A3D[1], Rem.A3D[2] = 0, 0
	UIDirty = true
end

function Dyn.measure(part, cx, cy, now)
	if not part.Parent then return nil end
	if not validate3DPart(part, now, false, true) then return nil end
	if not A3DGroup.inRange(part) then
		return nil
	end
	local point = Camera:WorldToViewportPoint(get3DAimWorldPos(part, nil))
	if point.Z <= 0 then return nil end
	local dx, dy = point.X - cx, point.Y - cy
	local size = part.Size
	local focal = Camera.ViewportSize.Y * 0.5 / math.tan(math.rad(Camera.FieldOfView) * 0.5)
	local radius = math.min(size.X, size.Y, size.Z) * 0.5 * focal / math.max(0.1, point.Z)
	return sqrt(dx * dx + dy * dy), radius
end

function Dyn.step(cx, cy, now)
	local old = Target3D
	local current = old and old.part
	if not current or not current.Parent then return nil end
	if now - Dyn.lastSwitch < Config.A3DDynamicInterval then return nil end
	local root = current:FindFirstAncestorOfClass("Model")
	if not root then return nil end
	if Dyn.root ~= root then Dyn.setRoot(root) end

	local ease = math.clamp(Config.A3DDynamicEase or 0, 0, 100) / 100
	if ease > 0 and now - Dyn.lastSwitch < 0.12 + 0.18 * ease then return nil end
	local currentDistance = Dyn.measure(current, cx, cy, now)
	local best, bestDistance, bestScore = nil, math.huge, math.huge
	local radius = Config.A3DDynamicRadius
	for i = 1, Dyn.count do
		local part = Dyn.list[i]
		if part ~= current then
			local distance, partRadius = Dyn.measure(part, cx, cy, now)
			if distance and (radius <= 0 or distance <= radius) then
				local score = distance - ease * 1.5 * (partRadius or 0)
				if score < bestScore then
					best, bestDistance, bestScore = part, distance, score
				end
			end
		end
	end
	if not best then return nil end
	if currentDistance and bestScore + Config.A3DDynamicThreshold >= currentDistance then return nil end

	local newTarget = {
		part = best,
		localOffset = nil,
		acquired = old.acquired,
		manual = false,
		groupSignature = nil,
		dynamicPart = true,
	}
	if old.groupSignature then

		local signature = A3DGroup.signature(best)
		newTarget.groupSignature = signature
		Target3D = newTarget
		A3DGroup.begin(best, signature, nil, true)
	else
		Target3D = newTarget
	end
	Dyn.lastSwitch = now

	if Flick.s3D.id ~= nil then Flick.s3D.id = best end
	return best
end

A3DGroup.pingValue = 0
A3DGroup.pingNext = 0
function A3DGroup.currentPing(now)
	if now >= A3DGroup.pingNext then
		A3DGroup.pingNext = now + 0.25
		local ok, ping = pcall(function() return LocalPlayer:GetNetworkPing() end)
		if ok and type(ping) == "number" and ping == ping and ping >= 0 then
			ping = math.min(ping, 1)
			local old = A3DGroup.pingValue
			A3DGroup.pingValue = old > 0 and (old + (ping - old) * 0.35) or ping
		end
	end
	return A3DGroup.pingValue
end

function A3DGroup.predictionDivisors(now, leadTime)
	local xDiv = math.max(0.01, Config.A3DPredictionX or 1)
	local yDiv = math.max(0.01, Config.A3DPredictionY or 1)
	if Config.A3DPredictionPing and leadTime > 0 then
		local base = math.clamp(Config.A3DPredictionTime or 0, 0, 1)
		if base > 0 then
			local k = base / (base + A3DGroup.currentPing(now))
			xDiv = math.max(0.01, xDiv * k)
			yDiv = math.max(0.01, yDiv * k)
		end
	end
	A3DGroup.predX, A3DGroup.predY = xDiv, yDiv
	return xDiv, yDiv
end

A3DGroup.randPts = setmetatable({}, { __mode = "k" })
function A3DGroup.randomSample(camera, part)
	local lim = H2D.lim
	local list = lim.silhouette(part, clock())
	if #list == 0 then return nil end
	local distance, minX, minY, maxX, maxY = lim.outline(camera, list, 0, 0)
	if not distance then return nil end
	local center = camera:WorldToViewportPoint(part.Position)
	if center.Z <= 0 then return nil end
	local cx, cy = center.X, center.Y
	local vs = camera.ViewportSize
	minX, minY = math.max(minX, 0), math.max(minY, 0)
	maxX, maxY = math.min(maxX, vs.X), math.min(maxY, vs.Y)
	if maxX - minX < 1 or maxY - minY < 1 then return nil end
	local k = math.clamp(Config.A3DRandomPrecision, 0, 100) / 100
	local spread = math.clamp((Config.A3DRandomSpread or 100) / 100, 0.05, 1)
	local bias = 1 / spread - 1
	local rng = H2D.rng
	local range = A3DGroup.rayDistance()
	for _ = 1, 24 do
		local qx = minX + rng:NextNumber() * (maxX - minX)
		local qy = minY + rng:NextNumber() * (maxY - minY)
		if lim.hitAt(camera, qx, qy) then
			local f = k * (bias > 0 and rng:NextNumber() ^ bias or 1)
			local px, py = cx + (qx - cx) * f, cy + (qy - cy) * f
			local ok, ray = pcall(camera.ViewportPointToRay, camera, px, py)
			if ok and ray then
				local hit = workspace:Raycast(ray.Origin, ray.Direction * range, lim.silParams)
				if hit and hit.Instance then
					return { inst = hit.Instance, offset = hit.Instance.CFrame:PointToObjectSpace(hit.Position) }
				end
			end
		end
	end
	return nil
end

function A3DGroup.randomOffset(camera, part)
	local rec = A3DGroup.randPts[part]
	if rec == nil or (rec.fail and clock() - rec.fail > 0.25) then
		rec = A3DGroup.randomSample(camera, part) or { fail = clock() }
		A3DGroup.randPts[part] = rec
	end
	if rec.fail or not (rec.inst and rec.inst.Parent) then return nil end
	return part.CFrame:PointToObjectSpace(rec.inst.CFrame:PointToWorldSpace(rec.offset))
end

A3DGroup.pp = { part = nil, pos = Vector3.zero, time = 0, vel = Vector3.zero, acc = Vector3.zero }
A3DGroup.ppInfo = { lead = 0, speed = 0, distance = 0, confidence = 1 }
function A3DGroup.pingPredict(camera, part, now, base)
	local G = A3DGroup
	local st = G.pp
	local position = part.Position
	if st.part ~= part or now - st.time > 0.5 then
		st.part, st.pos, st.time = part, position, now
		st.vel, st.acc = part.AssemblyLinearVelocity, Vector3.zero
	end
	local span = now - st.time
	if span >= 1 / 240 then
		local measured = (position - st.pos) / span
		if measured.Magnitude > 300 then measured = part.AssemblyLinearVelocity end
		local physics = part.AssemblyLinearVelocity
		if physics.Magnitude > 0.5 then measured = measured * 0.5 + physics * 0.5 end
		local blend = 1 - math.exp(-span * 14)
		local velocity = st.vel + (measured - st.vel) * blend
		local accel = (velocity - st.vel) / span
		st.acc = st.acc + (accel - st.acc) * (1 - math.exp(-span * 6))
		st.vel, st.pos, st.time = velocity, position, now
	end
	local info = G.ppInfo
	local ping = G.currentPing(now)
	local velocity = st.vel
	local speed = velocity.Magnitude
	local distance = (position - camera.CFrame.Position).Magnitude
	info.speed, info.distance = speed, distance
	if speed < 0.4 then
		info.lead, info.confidence = 0, 1
		return Vector3.zero
	end
	local lead = math.clamp(base + ping * 1.1 + 1 / 60, 0, 1)
	local confidence = math.clamp(1 - st.acc.Magnitude / (speed * 6 + 4), 0.35, 1)
	local nearScale = math.clamp(distance / 18, 0.45, 1)
	local t = lead * confidence * nearScale
	info.lead, info.confidence = t, confidence
	local vy = velocity.Y
	local dy = vy * t
	if math.abs(vy) > 1.5 then
		dy = vy * t - 0.5 * workspace.Gravity * t * t
		dy = math.max(dy, -6)
	end
	local offset = Vector3.new(velocity.X * t, dy, velocity.Z * t)
	local cf = camera.CFrame
	local right, up, look = cf.RightVector, cf.UpVector, cf.LookVector
	return offset
end

A3DGroup.tpTime = -1
A3DGroup.tpUntil = 0
function A3DGroup.tpGuard(camera, part, now, rawDt)
	local G = A3DGroup
	local camPos = camera.CFrame.Position
	local partPos = part.Position
	if now - G.tpTime < 0.25 then
		local limit = math.max(40, 500 * rawDt)
		local camJump = G.tpCamPos ~= nil and (camPos - G.tpCamPos).Magnitude > limit
		local partJump = G.tpPart == part and G.tpPos ~= nil and (partPos - G.tpPos).Magnitude > limit
		if camJump or partJump then
			G.tpUntil = now + 0.25
			Rem.A3D[1], Rem.A3D[2] = 0, 0
			Rem.A3DFlick[1], Rem.A3DFlick[2] = 0, 0
			Rem.A3DShot[1], Rem.A3DShot[2] = 0, 0
			Flick.stop(Flick.s3D, now)
			if Flick3DState.flick3DPending then Flick3DState.finishFlick3D() end
			if Dyn.root then Dyn.clear() end
		end
	end
	G.tpTime, G.tpCamPos, G.tpPart, G.tpPos = now, camPos, part, partPos
	return now < G.tpUntil
end

H2D.lim = {
	s2D = { frame = -1, id = nil, done = false, adj = false, rx = 0, ry = 0 },
	s3D = { frame = -1, id = nil, done = false, adj = false, rx = 0, ry = 0 },
	vis = {},
	drawn = {},
	corners = { -1, 1 },
	limitColor = Color3.fromRGB(58, 150, 255),
	adjustColor = Color3.fromRGB(255, 160, 40),
}
A3DGroup.lim = H2D.lim

function H2D.lim.shape(key, color)
	local lim = H2D.lim
	local f = lim.vis[key]
	if f and f.Parent then return f end
	f = Instance.new("Frame")
	f.BackgroundTransparency = 1
	f.BorderSizePixel = 0
	f.Active = false
	f.Visible = false
	f.ZIndex = 1
	local stroke = Instance.new("UIStroke")
	stroke.Color = color
	stroke.Thickness = 2
	stroke.Transparency = 0.15
	stroke.Parent = f
	local corner = Instance.new("UICorner")
	corner.CornerRadius = UDim.new(0, 0)
	corner.Parent = f
	f.Parent = Screen
	lim.vis[key] = f
	lim.drawn[key] = 0
	return f
end

function H2D.lim.draw(key, color, left, top, width, height, radius)
	local lim = H2D.lim
	local f = lim.shape(key, color)
	f.Position = UDim2.fromOffset(left, top)
	f.Size = UDim2.fromOffset(math.max(1, width), math.max(1, height))
	local corner = f:FindFirstChildOfClass("UICorner")
	if corner then corner.CornerRadius = UDim.new(0, radius) end
	f.Visible = true
	lim.drawn[key] = FrameId
end

function H2D.lim.sweep()
	local lim = H2D.lim
	for key, f in pairs(lim.vis) do
		if f.Visible and (lim.drawn[key] or 0) < FrameId - 1 then f.Visible = false end
	end
end

function H2D.lim.decide(st, identity, inside, deep, beyond, busy, noTrack, adjustOn, strict)
	local continuing = st.frame == FrameId - 1
	st.frame = FrameId
	if not continuing or st.id ~= identity then
		st.id = identity
		st.done = false
		st.adj = false
		st.seen = false
		st.holdX, st.holdY, st.free = nil, nil, false
		st.rx, st.ry = 0, 0
	end
	if strict then
		st.done = true
		if inside then st.seen = true end
		if not st.seen then
			st.adj = false
			return "pause"
		end
	end
	if not noTrack then
		st.done = true
	elseif not st.done and inside and not busy then
		st.done = true
	end
	if adjustOn and st.done and not busy then
		if deep then
			st.adj = false
		elseif not st.adj and beyond then
			st.adj = true
		end
	elseif not adjustOn then
		st.adj = false
	end
	if st.adj and st.done and not busy then return "adjust" end
	if noTrack and st.done and not inside then return "pause" end
	return "track"
end

function H2D.lim.hold(st, mode, inside, cx, cy, refX, refY, band, value)
	if inside then
		st.holdX, st.holdY, st.free = cx - refX, cy - refY, false
		return mode
	end
	if mode ~= "pause" or not st.done or (value or 0) <= 0 or not st.holdX or st.free then return mode end
	local ex, ey = refX + st.holdX, refY + st.holdY
	local dx, dy = ex - cx, ey - cy
	if dx * dx + dy * dy > band * band then
		st.free = true
		return mode
	end
	return "hold", ex, ey
end

function H2D.lim.holdAlpha(value, dt)
	local h = math.clamp((value or 0) / 100, 0, 1)
	if h >= 1 then return 1 end
	return 1 - (1 - h) ^ (dt * 60)
end

function H2D.lim.holdStep(st, dx, dy, alpha)
	if Perf.uiBlock then return end
	local sx, sy = dx * alpha + st.rx, dy * alpha + st.ry
	local ix, iy = math.round(sx), math.round(sy)
	st.rx, st.ry = sx - ix, sy - iy
	if ix ~= 0 or iy ~= 0 then moveCursor(ix, iy) end
end

function H2D.lim.speed(value)
	return 0.4 + 119.6 * (math.clamp(value or 50, 1, 100) / 100) ^ 2
end

function H2D.lim.mouseStep(st, dx, dy, dt, value)
	if Perf.uiBlock then return end
	local alpha = 1 - math.exp(-H2D.lim.speed(value) * dt)
	local sx, sy = dx * alpha + st.rx, dy * alpha + st.ry
	local ix, iy = math.round(sx), math.round(sy)
	st.rx, st.ry = sx - ix, sy - iy
	if ix ~= 0 or iy ~= 0 then moveCursor(ix, iy) end
end

function H2D.lim.step2D(target, cx, cy, busy)
	local noTrack, adjustOn = Config.LimitNoTrack, Config.AdjustFlick
	if not (noTrack or adjustOn) then return "track" end
	local camera = Camera
	if not camera then return "track" end
	local vs = camera.ViewportSize
	local left = math.max(0, target.left or target.x)
	local top = math.max(0, target.top or target.y)
	local right = math.min(vs.X, (target.left or target.x) + (target.width or 0))
	local bottom = math.min(vs.Y, (target.top or target.y) + (target.height or 0))
	local vw, vh = math.max(1, right - left), math.max(1, bottom - top)
	local innerR = math.min(vw, vh) * 0.5
	local r = math.max(0.5, innerR * math.clamp(Config.LimitRadius, 1, 200) / 100)
	local centerX = math.clamp(target.x, left, left + vw)
	local centerY = math.clamp(target.y, top, top + vh)
	local ox, oy = cx - centerX, cy - centerY
	local dc = sqrt(ox * ox + oy * oy)
	local adjR = math.max(r, innerR * math.clamp(Config.AdjustFlickRadius, 1, 500) / 100)
	if Config.LimitShow then
		local lim = H2D.lim
		lim.draw("limit2D", lim.limitColor, centerX - r, centerY - r, r * 2, r * 2, r)
		if adjustOn then lim.draw("adjust2D", lim.adjustColor, centerX - adjR, centerY - adjR, adjR * 2, adjR * 2, adjR) end
	end
	local mode = H2D.lim.decide(H2D.lim.s2D, target.obj, dc <= r, dc <= r * 0.8, dc > adjR, busy, noTrack, adjustOn)
	if mode == "adjust" then
		local k = dc > 0.0001 and (r * 0.5) / dc or 0
		return mode, centerX + ox * k, centerY + oy * k
	end
	if noTrack then
		local hx, hy
		mode, hx, hy = H2D.lim.hold(H2D.lim.s2D, mode, dc <= r, cx, cy, centerX, centerY, math.max(4, r), Config.LimitHold)
		if mode == "hold" then return mode, hx, hy end
	end
	return mode
end

H2D.lim.silParams = RaycastParams.new()
H2D.lim.silParams.FilterType = Enum.RaycastFilterType.Include
H2D.lim.sil = { part = nil, unit = nil, time = 0, list = {}, noQuery = {} }

function H2D.lim.rayBox(origin, direction, cf, size)
	local o = cf:PointToObjectSpace(origin)
	local d = cf:VectorToObjectSpace(direction)
	local tMin, tMax = 0, math.huge
	local oa, da, ha = { o.X, o.Y, o.Z }, { d.X, d.Y, d.Z }, { size.X * 0.5, size.Y * 0.5, size.Z * 0.5 }
	for axis = 1, 3 do
		if math.abs(da[axis]) < 0.000001 then
			if math.abs(oa[axis]) > ha[axis] then return false end
		else
			local t1 = (-ha[axis] - oa[axis]) / da[axis]
			local t2 = (ha[axis] - oa[axis]) / da[axis]
			if t1 > t2 then t1, t2 = t2, t1 end
			if t1 > tMin then tMin = t1 end
			if t2 < tMax then tMax = t2 end
			if tMin > tMax then return false end
		end
	end
	return true
end

function H2D.lim.silhouette(part, now)
	local lim = H2D.lim
	local sil = lim.sil
	if sil.part == part and now - sil.time < 0.5 then return sil.list, sil.unit end
	local list = sil.list
	table.clear(list)
	table.clear(sil.noQuery)
	local model = part:FindFirstAncestorOfClass("Model")
	local unit
	if model and model:FindFirstChildOfClass("Humanoid") then
		unit = model
	else
		unit = A3DGroup.unitModel(part)
	end
	local main = A3DGroup.visualPart(part)
	list[1] = main
	if unit then
		local humanoid = unit:FindFirstChildOfClass("Humanoid") ~= nil
		local threshold = A3DHitbox.invisibleWallThreshold
		local scanned = 0
		for _, d in ipairs(unit:GetDescendants()) do
			scanned += 1
			if scanned > 3000 or #list >= 96 then break end
			if d ~= main and d:IsA("BasePart") and get3DTransparency(d) < threshold
				and (humanoid or A3DGroup.belongsToTarget(d, part, unit)) then
				list[#list + 1] = d
			end
		end
	end
	for i = 1, #list do
		if not list[i].CanQuery then sil.noQuery[#sil.noQuery + 1] = list[i] end
	end
	sil.part, sil.unit, sil.time = part, unit, now
	lim.silParams.FilterDescendantsInstances = list
	return list, unit
end

function H2D.lim.outline(camera, list, ax, ay)
	local corners = H2D.lim.corners
	local vs = camera.ViewportSize
	local best = math.huge
	local uMinX, uMinY, uMaxX, uMaxY = math.huge, math.huge, -math.huge, -math.huge
	for i = 1, #list do
		local p = list[i]
		if p.Parent then
			local cf, size = p.CFrame, p.Size
			local hx, hy, hz = size.X * 0.5, size.Y * 0.5, size.Z * 0.5
			local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
			local behind = false
			for _, a in ipairs(corners) do
				for _, b in ipairs(corners) do
					for _, c in ipairs(corners) do
						local point = camera:WorldToViewportPoint(cf:PointToWorldSpace(Vector3.new(a * hx, b * hy, c * hz)))
						if point.Z <= 0 then behind = true end
						if point.X < minX then minX = point.X end
						if point.X > maxX then maxX = point.X end
						if point.Y < minY then minY = point.Y end
						if point.Y > maxY then maxY = point.Y end
					end
				end
			end
			if behind then minX, minY, maxX, maxY = 0, 0, vs.X, vs.Y end
			local ex = math.max(minX - ax, 0, ax - maxX)
			local ey = math.max(minY - ay, 0, ay - maxY)
			local distance = sqrt(ex * ex + ey * ey)
			if distance < best then best = distance end
			if minX < uMinX then uMinX = minX end
			if minY < uMinY then uMinY = minY end
			if maxX > uMaxX then uMaxX = maxX end
			if maxY > uMaxY then uMaxY = maxY end
		end
	end
	if best == math.huge then return nil end
	return best, uMinX, uMinY, uMaxX, uMaxY
end

H2D.lim.ghost = { vp = nil, cam = nil, parts = {}, clones = {} }
H2D.lim.ghostA = { vp = nil, cam = nil, parts = {}, clones = {} }

function H2D.lim.hitAt(camera, x, y)
	local lim = H2D.lim
	local ok, ray = pcall(camera.ViewportPointToRay, camera, x, y)
	if not ok or not ray then return false end
	if workspace:Raycast(ray.Origin, ray.Direction * A3DGroup.rayDistance(), lim.silParams) ~= nil then return true end
	local noQuery = lim.sil.noQuery
	for i = 1, #noQuery do
		local p = noQuery[i]
		if p.Parent and lim.rayBox(ray.Origin, ray.Direction, p.CFrame, p.Size) then return true end
	end
	return false
end

function H2D.lim.ghostSync(g, list, camera)
	local parts, clones = g.parts, g.clones
	local same = #parts == #list
	if same then
		for i = 1, #list do
			if parts[i] ~= list[i] or not (clones[i] and clones[i].Parent) then same = false break end
		end
	end
	if not same then
		for i = 1, #clones do
			if clones[i] then clones[i]:Destroy() end
		end
		table.clear(parts)
		table.clear(clones)
		for i = 1, #list do
			parts[i] = list[i]
			clones[i] = H2D.lim.ghostClone(list[i], g.vp)
		end
	end
	for i = 1, #parts do
		local p, c = parts[i], clones[i]
		if p.Parent then
			c.CFrame = p.CFrame
			if c.Size ~= p.Size then c.Size = p.Size end
			if c.Transparency ~= 0 then c.Transparency = 0 end
		elseif c.Transparency ~= 1 then
			c.Transparency = 1
		end
	end
	local cam = g.cam
	cam.CFrame = camera.CFrame
	if cam.FieldOfView ~= camera.FieldOfView then cam.FieldOfView = camera.FieldOfView end
end

function H2D.lim.scaledHost()
	local g = H2D.lim.ghostA
	if g.vp and g.vp.Parent then return g.vp end
	local vp = Instance.new("ViewportFrame")
	vp.BackgroundTransparency = 1
	vp.BorderSizePixel = 0
	vp.Active = false
	vp.Visible = false
	vp.ImageTransparency = 0.72
	vp.ImageColor3 = H2D.lim.adjustColor
	vp.Ambient = Color3.new(1, 1, 1)
	vp.LightColor = Color3.new(0, 0, 0)
	vp.ZIndex = 0
	local cam = Instance.new("Camera")
	cam.Parent = vp
	vp.CurrentCamera = cam
	vp.Parent = Screen
	g.vp, g.cam = vp, cam
	table.clear(g.parts)
	table.clear(g.clones)
	H2D.lim.vis.ghostAdj = vp
	H2D.lim.drawn.ghostAdj = 0
	return vp
end

function H2D.lim.showScaled(camera, list, cx, cy, k)
	local lim = H2D.lim
	local vp = lim.scaledHost()
	lim.ghostSync(lim.ghostA, list, camera)
	local vs = camera.ViewportSize
	vp.Size = UDim2.fromOffset(vs.X * k, vs.Y * k)
	vp.Position = UDim2.fromOffset(cx * (1 - k), cy * (1 - k))
	vp.Visible = true
	lim.drawn.ghostAdj = FrameId
end

function H2D.lim.ghostHost()
	local g = H2D.lim.ghost
	if g.vp and g.vp.Parent then return g.vp end
	local vp = Instance.new("ViewportFrame")
	vp.Size = UDim2.fromScale(1, 1)
	vp.BackgroundTransparency = 1
	vp.BorderSizePixel = 0
	vp.Active = false
	vp.Visible = false
	vp.ImageTransparency = 0.45
	vp.Ambient = Color3.new(1, 1, 1)
	vp.LightColor = Color3.new(0, 0, 0)
	vp.ZIndex = 1
	local cam = Instance.new("Camera")
	cam.Parent = vp
	vp.CurrentCamera = cam
	vp.Parent = Screen
	g.vp, g.cam = vp, cam
	table.clear(g.parts)
	table.clear(g.clones)
	H2D.lim.vis.ghost3D = vp
	H2D.lim.drawn.ghost3D = 0
	return vp
end

function H2D.lim.ghostClone(p, vp)
	local ok, c = pcall(p.Clone, p)
	if not ok or not c then
		c = Instance.new("Part")
		c.Size = p.Size
	else
		for _, child in ipairs(c:GetChildren()) do
			if not child:IsA("DataModelMesh") then child:Destroy() end
		end
		local mesh = c:FindFirstChildWhichIsA("SpecialMesh")
		if mesh then pcall(function() mesh.TextureId = "" end) end
		if c:IsA("MeshPart") then pcall(function() c.TextureID = "" end) end
	end
	c.Anchored = true
	c.CanCollide = false
	c.CanQuery = false
	c.CanTouch = false
	c.CastShadow = false
	c.Material = Enum.Material.SmoothPlastic
	c.Color = Color3.new(1, 1, 1)
	c.Transparency = 0
	c.Parent = vp
	return c
end

function H2D.lim.showGhost(camera, list, inside)
	local lim = H2D.lim
	local vp = lim.ghostHost()
	lim.ghostSync(lim.ghost, list, camera)
	vp.ImageColor3 = inside and lim.limitColor or Color3.fromRGB(150, 150, 150)
	vp.Visible = true
	lim.drawn.ghost3D = FrameId
end

function H2D.lim.step3D(camera, part, ax, ay, busy, aimX, aimY)
	local noTrack, adjustOn = Config.A3DLimitNoTrack, Config.A3DAdjustFlick
	if not (noTrack or adjustOn) then return "track" end
	local lim = H2D.lim
	local list, unit = lim.silhouette(part, clock())
	local inside = lim.hitAt(camera, ax, ay)
	local strict = noTrack and Config.A3DStartOnTarget
	local st = lim.s3D
	if st.gate then
		if not strict or clock() - st.gate > 0.35 or inside then
			st.gate = nil
		else
			st.gate = nil
			A3DGroup.rejectStart()
			return "pause"
		end
	end
	if noTrack and Config.A3DSilhouetteShow then lim.showGhost(camera, list, inside) end
	local beyond = false
	if adjustOn then
		local distance, minX, minY, maxX, maxY = lim.outline(camera, list, ax, ay)
		if distance and Config.A3DAdjustSilhouette then
			local k = math.max(1, math.clamp(Config.A3DAdjustFlickRadius, 1, 500) / 100)
			local midX, midY = (minX + maxX) * 0.5, (minY + maxY) * 0.5
			local within = inside or (k > 1 and lim.hitAt(camera, midX + (ax - midX) / k, midY + (ay - midY) / k))
			beyond = not within
			if Config.A3DLimitShow and k > 1 then lim.showScaled(camera, list, midX, midY, k) end
		elseif distance then
			local innerR = math.max(0.5, math.min(maxX - minX, maxY - minY) * 0.5)
			local margin = math.max(0, innerR * (math.clamp(Config.A3DAdjustFlickRadius, 1, 500) - 100) / 100)
			beyond = not inside and distance > margin
			if Config.A3DLimitShow and margin > 0 then
				lim.draw("adjust3D", lim.adjustColor, minX - margin, minY - margin, maxX - minX + margin * 2, maxY - minY + margin * 2, margin)
			end
		else
			beyond = not inside
		end
	end
	local mode = lim.decide(st, unit or part, inside, inside, beyond, busy, noTrack, adjustOn, strict)
	if mode == "adjust" then return mode, aimX, aimY end
	if noTrack and aimX and aimY then
		local band = 8
		if not inside and mode == "pause" and (Config.A3DLimitHold or 0) > 0 and st.holdX and not st.free then
			local distance, minX, minY, maxX, maxY = lim.outline(camera, list, ax, ay)
			if distance then band = math.max(4, math.min(maxX - minX, maxY - minY) * 0.5) end
		end
		local hx, hy
		mode, hx, hy = lim.hold(st, mode, inside, ax, ay, aimX, aimY, band, Config.A3DLimitHold)
		if mode == "hold" then return mode, hx, hy end
	end
	return mode
end

function H2D.lim.adjust3D(camera, tx, ty, ax, ay, dt, holdAlpha)
	local value = Config.A3DAdjustFlickSpeed
	if Config.A3DTrackingMethod ~= "Camera" then
		if holdAlpha then
			H2D.lim.holdStep(H2D.lim.s3D, tx - ax, ty - ay, holdAlpha)
		else
			H2D.lim.mouseStep(H2D.lim.s3D, tx - ax, ty - ay, dt, value)
		end
		return
	end
	if Perf.uiBlock then return end
	local alpha = holdAlpha or (1 - math.exp(-H2D.lim.speed(value) * dt))
	local ok, ray = pcall(camera.ViewportPointToRay, camera, tx, ty)
	if not ok or not ray then return end
	local current = camera.CFrame
	local position = current.Position
	local direction = ray.Direction
	if direction.Magnitude < 0.0001 then return end
	local look = position + direction
	local desired = math.abs(direction.Unit.Y) > 0.9995
		and CFrame.lookAt(position, look, current.UpVector)
		or CFrame.lookAt(position, look)
	local pitch, yaw, roll = current:ToObjectSpace(desired):ToOrientation()
	local updated = current * CFrame.fromOrientation(pitch * alpha, yaw * alpha, roll * alpha)
	if updated.X == updated.X and updated.LookVector.X == updated.LookVector.X then
		camera.CFrame = updated
	end
end

-- Use the existing 3D projection and validated selected target.
function Flick3DState.rayHitsPart(camera, part, x, y, anyPart)
	local model = part:FindFirstAncestorOfClass("Model")
	local params = Flick3DState.solara.ray
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = LocalPlayer.Character and { LocalPlayer.Character } or {}
	local ray = camera:ViewportPointToRay(x, y)
	local hit = workspace:Raycast(ray.Origin, ray.Direction * ((part.Position - ray.Origin).Magnitude + part.Size.Magnitude + 10), params)
	return hit ~= nil and (hit.Instance == part or (anyPart and model ~= nil and hit.Instance:IsDescendantOf(model)))
end
-- Screen-space occupancy of the same target silhouette used by H2D.lim.
-- Inverse-project the actual viewport pixel into the scene. Unlike an AABB or
-- a finish-radius test, only the first visible surface at that pixel qualifies.
-- Keep this separate from the triggerbot's existing visibility check.
function Flick3DState.anyPartReached(camera, part, x, y)
	if not camera or not part or not part.Parent then return false end
	local vs = camera.ViewportSize
	if not (x >= 0 and x < vs.X and y >= 0 and y < vs.Y) then return false end
	local lim = H2D.lim
	local list, unit = lim.silhouette(part, clock())
	if #list == 0 then return Flick3DState.rayHitsPart(camera, part, x, y, true) end
	local ok, ray = pcall(camera.ViewportPointToRay, camera, x, y)
	if not ok or not ray then return false end

	local st = Flick3DState.solara
	local ignore = st.silhouetteIgnore
	if not ignore then
		ignore = {}
		st.silhouetteIgnore = ignore
	end
	table.clear(ignore)
	if LocalPlayer.Character then ignore[#ignore + 1] = LocalPlayer.Character end
	ignore[#ignore + 1] = camera
	local params = st.ray
	params.FilterType = Enum.RaycastFilterType.Exclude
	params.FilterDescendantsInstances = ignore
	local direction = ray.Direction * A3DGroup.rayDistance()
	-- Invisible helper parts (including an invisible HumanoidRootPart) must
	-- not enlarge the silhouette or hide the real visible body underneath.
	for _ = 1, 16 do
		local result = workspace:Raycast(ray.Origin, direction, params)
		if not result then return false end
		local hit = result.Instance
		if not hit or not hit:IsA("BasePart") then return false end
		if get3DTransparency(hit) >= A3DHitbox.invisibleWallThreshold then
			ignore[#ignore + 1] = hit
			params.FilterDescendantsInstances = ignore
		else
			-- Membership in the shared silhouette prevents unrelated parts of
			-- a larger model from triggering a click. An opaque foreground
			-- object blocks the pixel, even if the target is behind it.
			if not table.find(list, hit) then return false end
			if unit and hit ~= part and not hit:IsDescendantOf(unit) then return false end
			return hit.Parent ~= nil
		end
	end
	return false
end

function Flick3DState.leadPixel(camera, part, x, y)
	local lead = (Flick3DState.frameDt or 1 / 60) + math.max(0, Config.A3DShotLatency or 0) / 1000
	local velocity = part.AssemblyLinearVelocity
	local character = LocalPlayer.Character
	local root = character and character:FindFirstChild("HumanoidRootPart")
	if root then velocity -= root.AssemblyLinearVelocity end
	if velocity.Magnitude < 0.05 then return x, y end
	local a = camera:WorldToViewportPoint(part.Position)
	local b = camera:WorldToViewportPoint(part.Position + velocity * lead)
	if a.Z <= 0 or b.Z <= 0 then return x, y end
	return x - (b.X - a.X), y - (b.Y - a.Y)
end

function Flick3DState.reached(camera, part, x, y, finishReached)
	if Config.A3DShotConfirm then
		if not Config.A3DFlickAnyPart and not finishReached then return false end
		if not Flick3DState.anyPartReached(camera, part, x, y) then return false end
		local lx, ly = Flick3DState.leadPixel(camera, part, x, y)
		if math.abs(lx - x) + math.abs(ly - y) >= 0.5 and not Flick3DState.anyPartReached(camera, part, lx, ly) then
			return false
		end
		return true
	end
	if Config.A3DFlickAnyPart then
		return Flick3DState.anyPartReached(camera, part, x, y)
	end
	return finishReached == true
end

function Flick3DState.noteMove(camera, sx, sy)
	if math.abs(sx) + math.abs(sy) < 1 then return end
	Flick3DState.moveFrame = FrameId
	Flick3DState.moveCursor = UserInputService:GetMouseLocation()
	Flick3DState.moveLook = camera.CFrame.LookVector
end

function Flick3DState.cursorStale(camera)
	if Config.A3DTrackingMethod == "Camera" or Flick3DState.moveFrame ~= FrameId - 1 then
		Flick3DState.waitFrames = 0
		return false
	end
	local stale
	if UserInputService.MouseBehavior == Enum.MouseBehavior.Default then
		local pos, prev = UserInputService:GetMouseLocation(), Flick3DState.moveCursor
		stale = prev ~= nil and math.abs(pos.X - prev.X) + math.abs(pos.Y - prev.Y) < 0.5
	else
		local prev = Flick3DState.moveLook
		stale = prev ~= nil and camera.CFrame.LookVector:Dot(prev) > 0.9999999
	end
	if stale and (Flick3DState.waitFrames or 0) < 3 then
		Flick3DState.waitFrames = (Flick3DState.waitFrames or 0) + 1
		Flick3DState.moveFrame = FrameId
		return true
	end
	Flick3DState.waitFrames = 0
	return false
end

function Flick3DState.commitFlick3D(camera, part, anchorX, anchorY, finishReached)
	if not Flick3DState.flick3DPending or Flick3DState.flick3DTarget ~= part
		or not part or not part.Parent or camera ~= workspace.CurrentCamera
		or not Flick3DState.shotAllowed()
		or Perf.uiBlock or UserInputService:GetFocusedTextBox() then return false end
	if Config.A3DRightClickStop and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
		return false
	end
	if Flick3DState.cursorStale(camera) then return true end
	if Config.A3DFlickAnyPart or Config.A3DShotConfirm then
		if Config.A3DTrackingMethod == "Camera" then
			local vs = camera.ViewportSize
			anchorX, anchorY = vs.X * 0.5, vs.Y * 0.5
		else
			local pos = UserInputService:GetMouseLocation()
			anchorX, anchorY = pos.X, pos.Y
		end
	end
	if not Flick3DState.reached(camera, part, anchorX, anchorY, finishReached) then return false end
	if Flick3DState.solaraClick() then
		Flick3DState.finishFlick3D()
	end
	return true
end
function Flick3DState.triggerStep(camera, part, cx, cy, now)
	local st = Flick3DState.solara
	st.frame = FrameId
	local eligible = Flick3DState.triggerActive() and not Perf.uiBlock
		and not UserInputService:GetFocusedTextBox() and not Flick3DState.flick3DPending
		and not UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
	if eligible then
		local point, visible = camera:WorldToViewportPoint(part.Position)
		local focal = camera.ViewportSize.Y / (2 * math.tan(math.rad(camera.FieldOfView) * 0.5))
		local radius = math.max(2, math.max(part.Size.X, part.Size.Y, part.Size.Z) * 0.5 / math.max(point.Z, 0.01) * focal * math.max(0.05, Config.A3DTriggerHitboxMul))
		local dx, dy = cx - point.X, cy - point.Y
		eligible = visible and point.Z > 0 and dx * dx + dy * dy <= radius * radius
	end
	if eligible and Config.A3DTriggerTeamCheck then
		local node = part.Parent
		while node and node ~= workspace do
			if node:IsA("Model") then
				local player = Players:GetPlayerFromCharacter(node)
				if player then
					if player == LocalPlayer or (not player.Neutral and not LocalPlayer.Neutral and player.Team ~= nil and player.Team == LocalPlayer.Team) then eligible = false end
					break
				end
			end
			node = node.Parent
		end
	end
	if eligible and Config.A3DTriggerVisibleCheck then
		eligible = Flick3DState.rayHitsPart(camera, part, cx, cy, true)
	end
	if not eligible then st.identity, st.nextClick = nil, 0; return end
	if st.identity ~= part then
		st.identity = part
		st.nextClick = now + math.max(0, Config.A3DTriggerDelay / 1000)
	end
	if now >= st.nextClick and now - st.lastClick >= math.max(0.001, Config.A3DTriggerRelease / 1000) then
		Flick3DState.solaraClick()
		st.nextClick = now + math.max(0.001, Config.A3DTriggerRelease / 1000)
	end
end

local function aim3DStep(dt)

	local rawDt = dt or 0
	if not dt or dt > 0.05 then dt = 0.05 end
	Flick3DState.frameDt = math.clamp(rawDt > 0 and rawDt or 1 / 60, 1 / 240, 1 / 20)
	A3DGroup.memSync()

	if not Config.A3DMaster then
		setA3DMarker(false)
		if Dyn.root then Dyn.clear() end
		return false
	end

	local camera = Camera
	if not camera or typeof(camera) ~= "Instance" or not camera:IsA("Camera") then
		setA3DMarker(false)
		return isA3DTrackingActive()
	end
	local worldToViewport = camera.WorldToViewportPoint
	if type(worldToViewport) ~= "function" then
		if not A3DCameraMethodWarned then
			A3DCameraMethodWarned = true
			warn("[AimAssist] 3D preview paused: CurrentCamera.WorldToViewportPoint is unavailable")
		end
		setA3DMarker(false)
		return isA3DTrackingActive()
	end

	if not A3DGroup.depsOk and (type(setA3DMarker) ~= "function" or type(clock) ~= "function" or type(sqrt) ~= "function"
		or type(get3DViewportCursor) ~= "function" or type(get3DAimWorldPos) ~= "function"
		or type(getA3DFOVOrigin) ~= "function" or type(validate3DPart) ~= "function"
		or type(gather3DTargets) ~= "function" or type(pickBest3D) ~= "function"
		or type(acquireBest3D) ~= "function" or type(computeStep) ~= "function"
		or type(moveCursor) ~= "function") then
		if not A3DDependencyWarned then
			A3DDependencyWarned = true
			warn("[AimAssist] 3D preview paused: a required helper function is unavailable")
		end
		setA3DMarker(false)
		return isA3DTrackingActive()
	end

	A3DGroup.depsOk = true

	local cx, cy = get3DViewportCursor()
	local now = clock()
	if Flick3DState.flick3DPending then
		local expired = now - Flick3DState.flick3DStarted > math.max(0.2, Config.A3DShotTimeout or 2)
		local disabled = not Flick3DState.shotAllowed()
		local targetGone = Flick3DState.flick3DTarget ~= nil and not Flick3DState.flick3DTarget.Parent
		if expired or disabled or targetGone then
			Flick3DState.finishFlick3D()
		end
	end
	local trackingActive = isA3DTrackingActive()
	local memoryMode = Config.A3DTargetSource == "Memory"

	local rmbHeld = Config.A3DRightClickStop == true and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2)
	local currentPart = Target3D and Target3D.part
	local currentValid, currentInvalidReason = false, nil
	if currentPart and currentPart.Parent then
		local matchedSelectedGroup = (Target3D and Target3D.groupSignature ~= nil) or memoryMode
		currentValid, currentInvalidReason = validate3DPart(
			currentPart, now, Target3D and Target3D.manual, matchedSelectedGroup
		)
		if currentValid and Config.A3DWallCheck then
			local currentOffset = Target3D.groupSignature
				and A3DGroup.aimOffset(currentPart) or Target3D.localOffset
			local currentAimWorld = get3DAimWorldPos(currentPart, currentOffset)
			if not A3DGroup.hasCursorLineOfSight(currentPart, currentAimWorld, cx, cy) then
				currentValid = false
				currentInvalidReason = "wall blocked"
			end
		end
		if currentValid and not memoryMode and Target3D and Target3D.groupSignature
			and not A3DGroup.scnAllows(currentPart) then
			currentValid = false
			currentInvalidReason = "other scenario"
		end
	end

	if not currentValid and Target3D then
		if Flick3DState.flick3DPending and Flick3DState.flick3DTarget == currentPart then
			Flick3DState.finishFlick3D()
		end

		if not memoryMode and currentPart and Target3D.groupSignature then
			local model = currentPart:FindFirstAncestorOfClass("Model")
			A3DLostTargetIdentity = {
				modelName = model and model.Name or nil,
				partName = currentPart.Name,
				parentName = currentPart.Parent and currentPart.Parent.Name or nil,
				position = currentPart.Position,
				groupSignature = Target3D.groupSignature,
			}
		elseif not memoryMode and currentPart and currentPart.Parent and currentInvalidReason == "dead humanoid" then
			local model = currentPart:FindFirstAncestorOfClass("Model")
			A3DLostTargetIdentity = {
				modelName = model and model.Name or nil,
				partName = currentPart.Name,
				parentName = currentPart.Parent and currentPart.Parent.Name or nil,
				position = currentPart.Position,
				groupSignature = A3DGroup.signature(currentPart),
			}
		end

		Target3D = nil
		Rem.A3D[1], Rem.A3D[2] = 0, 0
		setA3DMarker(false)
		Last3DScan = 0
	end

	local groupSignature = (Target3D and Target3D.groupSignature)
		or (A3DLostTargetIdentity and A3DLostTargetIdentity.groupSignature)
		or A3DGroup.activeSignature
	local groupSwitchActive = groupSignature ~= nil
	if memoryMode or (groupSwitchActive and not A3DAutoAcquireSuppressed) then
		local bestFamily, currentFamily
		if memoryMode then

			local mem = A3DGroup.mem
			local dynamicMemoryPart = false
			local dynamicMemoryModel = nil
			if currentPart and not mem.index[currentPart] and Config.A3DFreeDynamic
				and Target3D and Target3D.dynamicPart then

				dynamicMemoryModel = currentPart:FindFirstAncestorOfClass("Model")
				if dynamicMemoryModel then
					for _, entry in pairs(mem.entries) do
						if entry.char == dynamicMemoryModel then
							dynamicMemoryPart = true
							break
						end
					end
				end
			end
			if currentPart and not mem.index[currentPart] and not dynamicMemoryPart then

				currentPart, currentValid = nil, false
				Target3D = nil
				Rem.A3D[1], Rem.A3D[2] = 0, 0
			end
			local memoryCurrentPart = currentPart
			if dynamicMemoryPart and dynamicMemoryModel then

				for i = 1, mem.count do
					local candidate = mem.list[i]
					if candidate and candidate.Parent
						and candidate:FindFirstAncestorOfClass("Model") == dynamicMemoryModel then
						memoryCurrentPart = candidate
						break
					end
				end
			end
			bestFamily, currentFamily = A3DGroup.pickBest(cx, cy, now, currentValid and memoryCurrentPart or nil, mem.list, mem.count)
		else
			if A3DGroup.activeSignature ~= groupSignature then
				A3DGroup.rebuild(groupSignature)
			end

			A3DGroup.sync(now)
			A3DGroup.scnStep(now)
			bestFamily, currentFamily = A3DGroup.pickBest(cx, cy, now, currentValid and currentPart or nil)
		end

		if bestFamily and currentFamily and Config.A3DSticky and trackingActive
			and not A3DGroup.startStrict()
			and bestFamily.part ~= currentPart
			and not (currentFamily.world and not bestFamily.world) then
			bestFamily = currentFamily
		end

		if bestFamily and currentFamily and Config.A3DSwitchThreshold > 0
			and bestFamily.part ~= currentPart
			and (Config.A3DHitboxSelection and currentFamily.inHitbox
				or (not Config.A3DHitboxSelection and (Config.A3DGlobalMode or currentFamily.inFOV)))
			and not (currentFamily.wallState == 2 and bestFamily.wallState ~= 2)
			and bestFamily.dCursor + Config.A3DSwitchThreshold > currentFamily.dCursor then
			bestFamily = currentFamily
		end

		if bestFamily and currentFamily and bestFamily.world and currentFamily.world
			and bestFamily.part ~= currentPart
			and bestFamily.dWorld + A3DGroup.worldMargin > currentFamily.dWorld then
			bestFamily = currentFamily
		end
		local sameDynamicMemoryModel = false
		if memoryMode and Config.A3DFreeDynamic and Target3D and Target3D.dynamicPart
			and currentPart and currentPart.Parent and bestFamily and bestFamily.part then
			sameDynamicMemoryModel = bestFamily.part:FindFirstAncestorOfClass("Model")
				== currentPart:FindFirstAncestorOfClass("Model")
		end
		if bestFamily and bestFamily.part and bestFamily.part.Parent then
			local flickTargetLocked = Flick3DState.flick3DPending and Flick3DState.flick3DTarget == currentPart
			if not flickTargetLocked and not sameDynamicMemoryModel and (not currentValid or bestFamily.part ~= currentPart) then
				A3DLostTargetIdentity = nil
				Target3D = {
					part = bestFamily.part,
					localOffset = A3DGroup.aimOffset(bestFamily.part),
					acquired = now,
					manual = false,
					groupSignature = groupSignature,
				}
				Rem.A3D[1], Rem.A3D[2] = 0, 0
			end
		elseif not currentValid then
			Target3D = nil
		end
	else
		local idleScan = not A3DGroup.activeSignature and not (Target3D and Target3D.manual) and not trackingActive
			and not memoryMode
		local scanDue = not idleScan and now - Last3DScan >= math.max(0.02, Config.A3DScanInterval)
		if idleScan and Target3D and not Target3D.manual then Target3D = nil end
		local flickTargetLocked = Flick3DState.flick3DPending and Flick3DState.flick3DTarget == currentPart
		local keepStickyTarget = currentValid and ((Config.A3DSticky and not A3DGroup.startStrict()) or flickTargetLocked)
		if keepStickyTarget and not flickTargetLocked then

			if A3DGroup.worldFallback() and A3DGroup.targetOffScreen(Target3D) then
				keepStickyTarget = false
			elseif Config.A3DOnlyInFOV and not Config.A3DGlobalMode
				and not A3DGroup.targetInsideFOV(Target3D, cx, cy) then
				keepStickyTarget = false
			elseif not Config.A3DOnlyInFOV and A3DGroup.targetOffScreen(Target3D) then
				keepStickyTarget = false
			end
		end
		local onlySelected = (Config.A3DOnlySelected or H2D.count > 0) and not memoryMode
		if onlySelected and Target3D and not Target3D.manual then Target3D = nil end
		local shouldScan = not A3DAutoAcquireSuppressed
			and scanDue and not keepStickyTarget and not onlySelected
		if shouldScan then
			gather3DTargets()
			local best = pickBest3D()
			Last3DScan = now
			if best and best.part and best.part.Parent then
				if not currentValid or best.part ~= currentPart then
					Target3D = { part = best.part, localOffset = nil, acquired = now, manual = false, groupSignature = nil }
					Rem.A3D[1], Rem.A3D[2] = 0, 0
				end
			elseif not currentValid then
				Target3D = nil
			end
		end
	end

	local part = Target3D and Target3D.part
	if not part or not part.Parent then
		setA3DMarker(false)
		return trackingActive
	end
	local matchedSelectedGroup = (Target3D and Target3D.groupSignature ~= nil) or memoryMode
	local partValid, partInvalidReason = validate3DPart(
		part, now, Target3D and Target3D.manual, matchedSelectedGroup
	)
	if not partValid then
		if Flick3DState.flick3DPending and Flick3DState.flick3DTarget == part then
			Flick3DState.finishFlick3D()
		end
		if not memoryMode and part.Parent and partInvalidReason == "dead humanoid" then
			local model = part:FindFirstAncestorOfClass("Model")
			A3DLostTargetIdentity = {
				modelName = model and model.Name or nil,
				partName = part.Name,
				parentName = part.Parent and part.Parent.Name or nil,
				position = part.Position,
				groupSignature = Target3D.groupSignature or A3DGroup.signature(part),
			}
		end
		Target3D = nil
		setA3DMarker(false)
		Last3DScan = 0
		return trackingActive
	end

	if A3DGroup.tpGuard(camera, part, now, rawDt) then
		setA3DMarker(false)
		return trackingActive
	end

	if Config.A3DFreeDynamic and not Flick3DState.flick3DPending then
		if trackingActive and not rmbHeld then
			local switched = Dyn.step(cx, cy, now)
			if switched then part = switched end
		end
	elseif Dyn.root then
		Dyn.clear()
	end

	local partRemapped = false
	if not memoryMode and not Config.A3DFreeDynamic and Config.A3DCursorPart ~= "Selected Part" then
		local model = part:FindFirstAncestorOfClass("Model")
		local mapped = model and A3DGroup.memResolve(model, Config.A3DCursorPart)
		if mapped and mapped ~= part and mapped.Parent then
			part = mapped
			partRemapped = true
		end
	end

	if not A3DGroup.inRange(part) then
		if Flick3DState.flick3DPending and Flick3DState.flick3DTarget == part then
			Flick3DState.finishFlick3D()
		end
		setA3DMarker(false)
		return trackingActive
	end
	if Flick3DState.flick3DPending and not Flick3DState.flick3DTarget then
		Flick3DState.flick3DTarget = part
	elseif Flick3DState.flick3DPending and Flick3DState.flick3DTarget ~= part then

		Flick3DState.finishFlick3D()
		return false
	end

	local familyAimOffset = nil
	if Config.A3DAimPoint == "Random Point" and not memoryMode then
		if A3DGroup.randLast ~= part or (trackingActive and not A3DGroup.randWasTracking) then
			A3DGroup.randPts[part] = nil
			A3DGroup.randLast = part
		end
		A3DGroup.randWasTracking = trackingActive
		familyAimOffset = A3DGroup.randomOffset(camera, part)
	elseif not partRemapped then
		familyAimOffset = Target3D.groupSignature and A3DGroup.aimOffset(part) or Target3D.localOffset
	end
	local worldPosition = get3DAimWorldPos(part, familyAimOffset)
	if Config.A3DPredictionEnabled and Config.A3DPredictionPing then
		worldPosition += A3DGroup.pingPredict(camera, part, now, 0)
	elseif Config.A3DPredictionEnabled then
		local leadTime = math.clamp(Config.A3DPredictionTime or 0, 0, 1)
		local velocity = part.AssemblyLinearVelocity
		if velocity.Magnitude > 0 and leadTime > 0 then
			local cameraCF = camera.CFrame
			local right, up, look = cameraCF.RightVector, cameraCF.UpVector, cameraCF.LookVector
			local xDiv, yDiv = A3DGroup.predictionDivisors(now, leadTime)
			local vx, vy, vz = velocity:Dot(right), velocity:Dot(up), velocity:Dot(look)
			local predictedVelocity = right * (vx / xDiv) + up * (vy / yDiv) + look * vz
			worldPosition += predictedVelocity * leadTime
		end
	end
	local worldFallback = A3DGroup.worldFallback()
	local projectedX, projectedY, onScreen, behindCamera
	if worldFallback then

		projectedX, projectedY, onScreen, behindCamera = A3DGroup.screenPoint(camera, worldPosition)
	else
		local projected, visible = worldToViewport(camera, worldPosition)
		projectedX, projectedY, onScreen, behindCamera = projected.X, projected.Y, visible, projected.Z <= 0
		if behindCamera or (not onScreen and Config.A3DStopOffscreen) then
			setA3DMarker(false)
			return trackingActive
		end
	end

	local aimX, aimY = projectedX + Config.A3DOffsetX, projectedY + Config.A3DOffsetY
	local cursorDX, cursorDY = aimX - cx, aimY - cy
	local cursorDistance = sqrt(cursorDX * cursorDX + cursorDY * cursorDY)
	local trackAnchorX, trackAnchorY = cx, cy
	if Config.A3DTrackingMethod == "Camera" then
		local viewport = camera.ViewportSize
		trackAnchorX, trackAnchorY = viewport.X * 0.5, viewport.Y * 0.5
	end
	local trackDX, trackDY = aimX - trackAnchorX, aimY - trackAnchorY
	local trackDistance = sqrt(trackDX * trackDX + trackDY * trackDY)
	local markerX, markerY = aimX, aimY
	setA3DMarker(Config.A3DShowMarker and trackingActive and not behindCamera, markerX, markerY)
	A3DGroup.selMarker(camera, part, not trackingActive and not behindCamera)

	if Config.A3DOnlyInFOV and not Config.A3DGlobalMode then
		local originX, originY = getA3DFOVOrigin(cx, cy)
		local fovX, fovY = aimX - originX, aimY - originY
		if fovX * fovX + fovY * fovY > Config.A3DFOVRadius * Config.A3DFOVRadius then
			return trackingActive
		end
	end

	if not worldFallback and Config.A3DOnlyInFOV and Config.A3DGlobalMode
		and Config.A3DMaxCursorDistance > 0 and cursorDistance > Config.A3DMaxCursorDistance then
		return trackingActive
	end
	if onScreen and not behindCamera then
		Flick3DState.triggerStep(camera, part, cx, cy, now)
	end
	if not trackingActive then return false end
	if rmbHeld or Perf.uiBlock then

		Rem.A3D[1], Rem.A3D[2] = 0, 0
		return true
	end
	if now - Target3D.acquired < Config.A3DReactionDelay then return true end

	local shotPending = Flick3DState.flick3DPending and Flick3DState.flick3DTarget == part
	local flickProfile = shotPending and "A3DShot" or "A3DFlick"
	if shotPending and not rmbHeld then
		if Flick3DState.commitFlick3D(camera, part, trackAnchorX, trackAnchorY,
			trackDistance <= math.max(1, Config.A3DShotFinishRadius)) then
			return true
		end
	end

	local flicking = false
	local startStrict = not worldFallback and Config.A3DLimitNoTrack and Config.A3DStartOnTarget
	local forceOneShotFlick = shotPending and not startStrict
	if (Config.A3DFlickEnabled or forceOneShotFlick) and not startStrict then
		local insideFOV = Config.A3DGlobalMode
		if not insideFOV then
			if Config.A3DOnlyInFOV then
				local ox, oy = getA3DFOVOrigin(cx, cy)
				local fx, fy = aimX - ox, aimY - oy
				insideFOV = fx * fx + fy * fy <= Config.A3DFOVRadius * Config.A3DFOVRadius
			else
				insideFOV = onScreen
			end
		end
		if insideFOV then
			flicking = Flick.update(Flick.s3D, flickProfile, part, trackDistance, now)
		end
		if forceOneShotFlick then flicking = true end
	end

	if not worldFallback and (Config.A3DLimitNoTrack or Config.A3DAdjustFlick) then
		local limitMode, limitX, limitY = A3DGroup.lim.step3D(camera, part, trackAnchorX, trackAnchorY, flicking or forceOneShotFlick, aimX, aimY)
		if limitMode == "pause" then
			Rem.A3D[1], Rem.A3D[2] = 0, 0
			return true
		elseif limitMode == "adjust" then
			A3DGroup.lim.adjust3D(camera, limitX, limitY, trackAnchorX, trackAnchorY, dt)
			return true
		elseif limitMode == "hold" then
			A3DGroup.lim.adjust3D(camera, limitX, limitY, trackAnchorX, trackAnchorY, dt, A3DGroup.lim.holdAlpha(Config.A3DLimitHold, rawDt > 0 and rawDt or dt))
			return true
		end
	end

	if Config.A3DTrackingMethod == "Camera" then

		local blendW = flicking and 0 or Flick.trackWeight(Flick.s3D, flickProfile, now)
		local deadzone = Config.A3DDeadzone
		if flicking then
			deadzone = forceOneShotFlick
				and math.min(Config[flickProfile .. "Deadzone"], math.max(1, Config[flickProfile .. "FinishRadius"]))
				or Config[flickProfile .. "Deadzone"]
		elseif blendW < 1 then
			deadzone = Config[flickProfile .. "Deadzone"] + (Config.A3DDeadzone - Config[flickProfile .. "Deadzone"]) * blendW
		end
		if flicking and trackDistance <= deadzone then Flick.stop(Flick.s3D, now) end
		if trackDistance > deadzone and trackDistance >= 0.001 then
			local alpha
			if flicking then
				alpha = Flick.alpha(flickProfile, trackDistance, dt)
			elseif Config.A3DSmoothMode == "Instant" then
				alpha = 1
			elseif Config.A3DSmoothMode == "Factor" then
				alpha = Config.A3DFactor
			elseif Config.A3DSmoothMode == "Constant" then
				alpha = math.min(1, Config.A3DPixelsPerSecond * dt / trackDistance)
			else
				alpha = 1 - math.exp(-Config.A3DSpeed * dt)
			end
			if not flicking then
				alpha = math.clamp(alpha * Config.A3DStrength * Flick3DState.easeGain(trackDistance), 0, 1)
				if blendW < 1 then

					alpha = Flick.alpha(flickProfile, trackDistance, dt) * (1 - blendW) + alpha * blendW
				end
			end

			if alpha > 0 then

				local lookPosition = worldPosition

				if not (worldFallback and (behindCamera or not onScreen)) then
					local rayOk, aimRay = pcall(function()
						return camera:ViewportPointToRay(aimX, aimY)
					end)
					if rayOk and aimRay then
						lookPosition = camera.CFrame.Position + aimRay.Direction
					end
				end

				local cameraPosition = camera.CFrame.Position
				if (lookPosition - cameraPosition).Magnitude > 0.0001 then
					local currentCFrame = camera.CFrame

					local lookDir = (lookPosition - cameraPosition).Unit
					local desiredCFrame = math.abs(lookDir.Y) > 0.9995
						and CFrame.lookAt(cameraPosition, lookPosition, currentCFrame.UpVector)
						or CFrame.lookAt(cameraPosition, lookPosition)
					local relative = currentCFrame:ToObjectSpace(desiredCFrame)
					local pitch, yaw, roll = relative:ToOrientation()
					local alphaX, alphaY = Flick.axisAlpha(flicking and flickProfile or "A3D", alpha)
					local newCFrame = currentCFrame * CFrame.fromOrientation(pitch * alphaY, yaw * alphaX, roll * alpha)

					if newCFrame.X == newCFrame.X and newCFrame.LookVector.X == newCFrame.LookVector.X then
						camera.CFrame = newCFrame
					end
				end
			end
		end
		-- Camera updates are checked on the next tracking frame, after the
		-- engine has had a chance to apply the new view. No speculative click.
	else

		local sx, sy
		if flicking then
			sx, sy = computeStep(trackDX, trackDY, dt, flickProfile, false, forceOneShotFlick)
			if not sx then Flick.stop(Flick.s3D, now) end
		else
			local w = Flick.trackWeight(Flick.s3D, flickProfile, now)
			if w < 1 then
				sx, sy = Flick.blendStep(trackDX, trackDY, dt, "A3D", flickProfile, w)
			else
				sx, sy = computeStep(trackDX, trackDY, dt, "A3D")
			end
		end
		if sx and (sx ~= 0 or sy ~= 0) then
			-- mousemoverel may return before the cursor event reaches Roblox.
			-- Let the next tracking frame read the actual cursor before clicking.
			moveCursor(sx, sy)
			if shotPending then Flick3DState.noteMove(camera, sx, sy) end
		end
	end
	return true
end

local function buildUI()

Theme.loadStep(0.24, "Building the window...")

local FULL_SIZE = UDim2.fromOffset(440, 440)
local Window = Instance.new("Frame")
Window.Name = "Window"
Window.Size = FULL_SIZE
Window.Position = UDim2.fromOffset(40, 60)
Window.BackgroundColor3 = Theme.Window
Window.BorderSizePixel = 0
Window.Parent = Screen
local WindowScale = Instance.new("UIScale")
WindowScale.Parent = Window
Window.Visible = false
WindowShown = false

local Body
do
	local accent = Instance.new("Frame")
	accent.Name = "AccentBorder"
	accent.Position = UDim2.fromOffset(1, 1)
	accent.Size = UDim2.new(1, -2, 1, -2)
	accent.BackgroundColor3 = Theme.Title
	accent.BorderSizePixel = 0
	accent.Parent = Window
	Body = Instance.new("Frame")
	Body.Name = "Body"
	Body.Position = UDim2.fromOffset(2, 2)
	Body.Size = UDim2.new(1, -4, 1, -4)
	Body.BackgroundColor3 = Theme.Body
	Body.BorderSizePixel = 0
	Body.Parent = accent
end

local TitleBar = Instance.new("Frame")
TitleBar.Name = "DragBar"
TitleBar.Size = UDim2.new(1, 0, 0, 24)
TitleBar.BackgroundTransparency = 1
TitleBar.BorderSizePixel = 0
TitleBar.Parent = Body

do
	local t = Instance.new("TextLabel")
	t.Name = "Title"
	t.Position = UDim2.fromOffset(8, 0)
	t.Size = UDim2.new(0, 100, 1, 0)
	t.BackgroundTransparency = 1
	t.Text = "Logic"
	Theme.label(t, 17, Theme.TitleText)
	t.TextXAlignment = Enum.TextXAlignment.Left
	t.Parent = TitleBar
end

local function newPill(xOffset)
	local pill = Instance.new("TextButton")
	pill.AnchorPoint = Vector2.new(1, 0.5)
	pill.Position = UDim2.new(1, xOffset, 0.5, 0)
	pill.Size = UDim2.fromOffset(72, 16)
	pill.BorderSizePixel = 0
	pill.BackgroundColor3 = Theme.Elem
	Theme.label(pill, 14)
	pill.AutoButtonColor = false
	pill.Selectable = false
	Theme.border(pill, Theme.Border)
	pill.Parent = TitleBar
	return pill
end
local PillAim = newPill(-34)

local MinBtn = Instance.new("TextButton")
MinBtn.AnchorPoint = Vector2.new(1, 0.5)
MinBtn.Position = UDim2.new(1, -8, 0.5, 0)
MinBtn.Size = UDim2.fromOffset(20, 16)
MinBtn.BackgroundColor3 = Theme.Elem
MinBtn.BorderSizePixel = 0
MinBtn.Text = "–"
Theme.label(MinBtn, 16)
MinBtn.AutoButtonColor = false
MinBtn.Selectable = false
Theme.border(MinBtn, Theme.Border)
MinBtn.Parent = TitleBar

do
	local frameBox = Instance.new("Frame")
	frameBox.Name = "FrameBox"
	frameBox.Position = UDim2.fromOffset(1, 24)
	frameBox.Size = UDim2.new(1, -2, 1, -25)
	frameBox.BackgroundTransparency = 1
	frameBox.BorderSizePixel = 0
	frameBox.Parent = Body
	Theme.border(frameBox, Theme.FrameLine)
	local well = Instance.new("Frame")
	well.Name = "Well"
	well.Position = UDim2.fromOffset(6, 29)
	well.Size = UDim2.new(1, -12, 1, -35)
	well.BackgroundColor3 = Theme.Well
	well.BorderSizePixel = 0
	well.Parent = Body
	Theme.border(well, Theme.WellLine)
	table.insert(Theme.chrome, frameBox)
	table.insert(Theme.chrome, well)
end

local CatBar = Instance.new("Frame")
CatBar.Name = "Tabs"
CatBar.Position = UDim2.fromOffset(6, 29)
CatBar.Size = UDim2.new(1, -12, 0, 18)
CatBar.BackgroundTransparency = 1
CatBar.Parent = Body
do
	local l = Instance.new("UIListLayout")
	l.FillDirection = Enum.FillDirection.Horizontal
	l.SortOrder = Enum.SortOrder.LayoutOrder
	l.Padding = UDim.new(0, 3)
	l.Parent = CatBar
end

local Content = Instance.new("Frame")
Content.Name = "Content"
Content.Position = UDim2.fromOffset(10, 52)
Content.Size = UDim2.new(1, -20, 1, -61)
Content.BackgroundTransparency = 1
Content.Parent = Body
do
	for _, spec in ipairs({
		{ UDim2.fromOffset(0, -1), UDim2.fromOffset(150, 1), Theme.Section },
		{ UDim2.fromOffset(0, 0), UDim2.fromOffset(150, 1), Theme.SectionShade },
		{ UDim2.fromOffset(158, -1), UDim2.new(1, -158, 0, 1), Theme.Section },
		{ UDim2.fromOffset(158, 0), UDim2.new(1, -158, 0, 1), Theme.SectionShade },
	}) do
		local line = Instance.new("Frame")
		line.Name = "PanelTop"
		line.Position = spec[1]
		line.Size = spec[2]
		line.BackgroundColor3 = spec[3]
		line.BorderSizePixel = 0
		line.Active = false
		line.ZIndex = 2
		line.Parent = Content
	end
end

local PagesHolder = Instance.new("Frame")
PagesHolder.Name = "Pages"
PagesHolder.Position = UDim2.fromOffset(158, 0)
PagesHolder.Size = UDim2.new(1, -158, 1, -24)
PagesHolder.BackgroundColor3 = Theme.Panel
PagesHolder.BorderSizePixel = 0
PagesHolder.ClipsDescendants = true
PagesHolder.Parent = Content
Theme.border(PagesHolder, Theme.TabBorder)

function Theme.navEnter(category)
	if not WindowShown or not Theme.animOn(category and "UIAnimCategory" or "UIAnimTab") then return end
	local veils = Theme.navVeils
	if not veils then
		veils = {}
		for i, spec in ipairs({
			{ PagesHolder, UDim2.fromScale(0, 0), UDim2.fromScale(1, 1) },
			{ Content, UDim2.fromOffset(0, 0), UDim2.new(0, 150, 1, -24) },
		}) do
			local box = Instance.new("Frame")
			box.Name = "Sweep"
			box.Position = spec[2]
			box.Size = spec[3]
			box.BackgroundTransparency = 1
			box.BorderSizePixel = 0
			box.ClipsDescendants = true
			box.Active = false
			box.ZIndex = 30
			box.Parent = spec[1]
			local veil = Instance.new("Frame")
			veil.AnchorPoint = Vector2.new(0, 1)
			veil.Position = UDim2.fromScale(0, 1)
			veil.Size = UDim2.fromScale(1, 1)
			veil.BackgroundColor3 = Theme.Panel
			veil.BorderSizePixel = 0
			veil.Active = false
			veil.ZIndex = 30
			veil.Visible = false
			veil.Parent = box
			local edge = Instance.new("Frame")
			edge.Size = UDim2.new(1, 0, 0, 1)
			edge.BackgroundColor3 = Color3.new(1, 1, 1)
			edge.BorderSizePixel = 0
			edge.ZIndex = 31
			edge.Parent = veil
			local gradient = Instance.new("UIGradient")
			gradient.Color = ColorSequence.new(Theme.Accent, Theme.SliderTop)
			gradient.Transparency = NumberSequence.new({
				NumberSequenceKeypoint.new(0, 1),
				NumberSequenceKeypoint.new(0.3, 0.2),
				NumberSequenceKeypoint.new(0.7, 0.2),
				NumberSequenceKeypoint.new(1, 1),
			})
			gradient.Parent = edge
			veils[i] = veil
		end
		Theme.navVeils = veils
	end
	for i, veil in ipairs(veils) do
		if category or i == 1 then
			veil.Visible = true
			veil.Size = UDim2.fromScale(1, 1)
			veil.BackgroundTransparency = 0.05
			local tw = Theme.tween(veil, i == 1 and 0.34 or 0.28, { Size = UDim2.fromScale(1, 0) }, Enum.EasingStyle.Quart)
			tw.Completed:Connect(function(state)
				if state == Enum.PlaybackState.Completed then veil.Visible = false end
			end)
		end
	end
end

local StatusBar = Instance.new("TextLabel")
StatusBar.Name = "Status"
StatusBar.Position = UDim2.new(0, 0, 1, -20)
StatusBar.Size = UDim2.new(1, 0, 0, 20)
StatusBar.BackgroundColor3 = Theme.Panel
StatusBar.BorderSizePixel = 0
Theme.label(StatusBar, 14, Theme.Sub)
StatusBar.TextXAlignment = Enum.TextXAlignment.Left
StatusBar.TextWrapped = false
StatusBar.TextTruncate = Enum.TextTruncate.AtEnd
StatusBar.ClipsDescendants = true
StatusBar.TextSize = 12
StatusBar.Text = "  —"
StatusBar.Parent = Content
Theme.statusBar = StatusBar
Theme.border(StatusBar, Theme.Border)

local GlobalRefreshers = {}
local Categories = {}
local ActiveCategory = nil

local function refreshAll()
	UIDirty = true
end

local function register(fn, page)
	if page then
		table.insert(page.refreshers, fn)
	else
		table.insert(GlobalRefreshers, fn)
	end
	fn()
end

local function runPage(page)
	if not page then return end
	for _, f in ipairs(page.refreshers) do f() end
end

local function uiStep()
	if not UIDirty or not WindowShown then return end
	UIDirty = false
	Theme.snap = Theme.snapOnce == true
	Theme.snapOnce = nil
	for _, f in ipairs(GlobalRefreshers) do f() end
	local cat = Categories[ActiveCategory]
	if cat then runPage(cat.pages[cat.active]) end
	Theme.snap = false
end

local function selectTab(catName, tabName)
	Theme.closeDD()
	Theme.closeDropdown()
	if Theme.hideDesc then Theme.hideDesc() end
	local cat = Categories[catName]
	if not cat or not tabName then return end
	local changed = cat.active ~= tabName
	cat.active = tabName
	if cat.onSelect then cat.onSelect(tabName, changed) end
	for n, p in pairs(cat.pages) do
		p.frame.Visible = (n == tabName) and (ActiveCategory == catName)
		Theme.paintTab(cat.tabButtons[n], n == tabName)
	end
	if cat.applyGroups then cat.applyGroups() end
	if ActiveCategory == catName then
		Theme.snap = true
		runPage(cat.pages[tabName])
		Theme.snap = false
		if changed then Theme.navEnter(false) end
	end
end

local function selectCategory(name)
	Theme.closeDD()
	Theme.closeDropdown()
	local changed = ActiveCategory ~= name
	ActiveCategory = name
	for n, c in pairs(Categories) do
		c.sidebar.Visible = (n == name)
		Theme.paintTab(c.button, n == name)
		selectTab(n, c.active)
	end
	if changed then Theme.navEnter(true) end
end

local function newCategory(name, width)
	local sidebar = Instance.new("ScrollingFrame")
	sidebar.Position = UDim2.fromOffset(0, 0)
	sidebar.Size = UDim2.new(0, 150, 1, -24)
	sidebar.BackgroundColor3 = Theme.Panel
	sidebar.BorderSizePixel = 0
	sidebar.ScrollBarThickness = 3
	sidebar.ScrollBarImageColor3 = Theme.Accent
	sidebar.ScrollingDirection = Enum.ScrollingDirection.Y
	sidebar.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
	sidebar.CanvasSize = UDim2.new()
	sidebar.AutomaticCanvasSize = Enum.AutomaticSize.Y
	sidebar.ClipsDescendants = true
	sidebar.Visible = false
	sidebar.Parent = Content
	Theme.border(sidebar, Theme.TabBorder)
	local l = Instance.new("UIListLayout")
	l.Padding = UDim.new(0, 3)
	l.Parent = sidebar
	local p = Instance.new("UIPadding")
	p.PaddingTop = UDim.new(0, 5)
	p.PaddingLeft = UDim.new(0, 5)
	p.PaddingRight = UDim.new(0, 5)
	p.PaddingBottom = UDim.new(0, 5)
	p.Parent = sidebar

	local btn = Instance.new("TextButton")
	btn.Size = UDim2.new(1 / 4, -2.25, 1, 0)
	btn.Text = ""
	Theme.tab(btn)
	Instance.new("UICorner", btn).CornerRadius = Theme.Round
	local inner = Instance.new("Frame")
	inner.Name = "Inner"
	inner.AnchorPoint = Vector2.new(0.5, 0.5)
	inner.Position = UDim2.fromScale(0.5, 0.5)
	inner.Size = UDim2.new(0, 0, 1, 0)
	inner.AutomaticSize = Enum.AutomaticSize.X
	inner.BackgroundTransparency = 1
	inner.Parent = btn
	local innerLayout = Instance.new("UIListLayout")
	innerLayout.FillDirection = Enum.FillDirection.Horizontal
	innerLayout.VerticalAlignment = Enum.VerticalAlignment.Center
	innerLayout.SortOrder = Enum.SortOrder.LayoutOrder
	innerLayout.Padding = UDim.new(0, 6)
	innerLayout.Parent = inner
	Theme.tabIcon(inner, name)
	local tabLabel = Instance.new("TextLabel")
	tabLabel.Name = "Label"
	tabLabel.Size = UDim2.new(0, 0, 1, 0)
	tabLabel.AutomaticSize = Enum.AutomaticSize.X
	tabLabel.BackgroundTransparency = 1
	tabLabel.Text = name
	Theme.label(tabLabel, 15, Theme.TabOffText)
	tabLabel.LayoutOrder = 2
	tabLabel.Parent = inner
	local cap = Instance.new("Frame")
	cap.Name = "Cap"
	cap.AnchorPoint = Vector2.new(0.5, 0)
	cap.Position = UDim2.fromScale(0.5, 0)
	cap.Size = UDim2.new(1, -8, 0, 2)
	cap.BackgroundColor3 = Color3.new(1, 1, 1)
	cap.BorderSizePixel = 0
	cap.Visible = false
	cap.ZIndex = 2
	cap.Parent = btn
	local capGradient = Instance.new("UIGradient")
	capGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Theme.SliderBottom),
		ColorSequenceKeypoint.new(0.5, Theme.SliderTop),
		ColorSequenceKeypoint.new(1, Theme.SliderBottom),
	})
	capGradient.Parent = cap
	local flag = Instance.new("Frame")
	flag.Name = "Flag"
	flag.AnchorPoint = Vector2.new(1, 0.5)
	flag.Position = UDim2.new(1, -6, 0.5, 0)
	flag.Size = UDim2.fromOffset(4, 4)
	flag.BackgroundColor3 = Theme.Accent
	flag.BorderSizePixel = 0
	flag.Visible = false
	flag.Parent = btn
	Instance.new("UICorner", flag).CornerRadius = UDim.new(1, 0)
	btn.MouseEnter:Connect(function()
		btn:SetAttribute("Hover", true)
		Theme.paintTab(btn, btn:GetAttribute("Selected") == true)
	end)
	btn.MouseLeave:Connect(function()
		btn:SetAttribute("Hover", false)
		Theme.paintTab(btn, btn:GetAttribute("Selected") == true)
	end)
	local seam = Instance.new("Frame")
	seam.Name = "Seam"
	seam.Position = UDim2.new(0, 4, 1, 0)
	seam.Size = UDim2.new(1, -8, 0, 1)
	seam.BackgroundColor3 = Theme.Well
	seam.BorderSizePixel = 0
	seam.Visible = false
	seam.ZIndex = 2
	seam.Parent = btn
	btn.Parent = CatBar
	btn.MouseButton1Click:Connect(function() selectCategory(name) end)
	btn.MouseButton2Click:Connect(function() Theme.resetMenu(name) end)

	Categories[name] = { sidebar = sidebar, button = btn, pages = {}, tabButtons = {}, active = nil, list = {} }
end

Theme.liveKeys = { A3DEnabled = true, Enabled = true, A3DTriggerBotEnabled = true, WFreecamEnabled = true, WFreecamTeleportOnClick = true }

function Theme.sidebarTab(btn)
	Instance.new("UICorner", btn).CornerRadius = Theme.Round
	btn.TextXAlignment = Enum.TextXAlignment.Left
	btn.TextTruncate = Enum.TextTruncate.AtEnd
	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 8)
	pad.PaddingRight = UDim.new(0, 12)
	pad.Parent = btn
	local mark = Instance.new("Frame")
	mark.Name = "Mark"
	mark.Position = UDim2.new(0, -8, 0, 0)
	mark.Size = UDim2.new(0, 2, 1, 0)
	mark.BackgroundColor3 = Color3.new(1, 1, 1)
	mark.BorderSizePixel = 0
	mark.Visible = false
	mark.ZIndex = 2
	mark.Parent = btn
	local gradient = Instance.new("UIGradient")
	gradient.Rotation = 90
	gradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Theme.SliderTop),
		ColorSequenceKeypoint.new(0.5, Theme.Accent),
		ColorSequenceKeypoint.new(1, Theme.SliderBottom),
	})
	gradient.Parent = mark
	local dot = Instance.new("TextLabel")
	dot.Name = "Dot"
	dot.AnchorPoint = Vector2.new(0, 0.5)
	dot.Position = UDim2.new(1, 2, 0.5, 0)
	dot.Size = UDim2.fromOffset(8, 14)
	dot.BackgroundTransparency = 1
	dot.Text = "•"
	Theme.label(dot, 16, Theme.Accent)
	dot.Visible = false
	dot.Parent = btn
	local stroke = btn:FindFirstChildOfClass("UIStroke")
	if stroke then
		btn.MouseEnter:Connect(function() stroke.Color = Theme.Hover end)
		btn.MouseLeave:Connect(function() stroke.Color = Theme.TabBorder end)
	end
end

function Theme.pageModified(page)
	for _, k in ipairs(page.keys) do
		local d, v = Defaults[k], Config[k]
		if d ~= nil and v ~= nil and type(d) ~= "table" and not Theme.liveKeys[k] and v ~= d then
			if not (type(d) == "number" and type(v) == "number" and math.abs(v - d) < 1e-6) then return true end
		end
	end
	return false
end

local function newPage(catName, name, advancedPage)
	local cat = Categories[catName]

	local sf = Instance.new("ScrollingFrame")
	sf.Name = name
	sf.Size = UDim2.new(1, 0, 1, 0)
	sf.BackgroundTransparency = 1
	sf.BorderSizePixel = 0
	sf.ScrollBarThickness = 3
	sf.ScrollBarImageColor3 = Theme.Accent
	sf.CanvasSize = UDim2.new()
	sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
	sf.Visible = false
	sf.Parent = PagesHolder
	local l = Instance.new("UIListLayout")
	l.Padding = UDim.new(0, 5)
	l.SortOrder = Enum.SortOrder.LayoutOrder
	l.HorizontalAlignment = Enum.HorizontalAlignment.Right
	l.Parent = sf
	local p = Instance.new("UIPadding")
	p.PaddingTop = UDim.new(0, 8)
	p.PaddingLeft = UDim.new(0, 8)
	p.PaddingRight = UDim.new(0, 12)
	p.PaddingBottom = UDim.new(0, 8)
	p.Parent = sf

	sf.ChildAdded:Connect(function(child)
		task.defer(Theme.rowHover, child)
	end)

	local page = { name = name, frame = sf, order = 0, keys = {}, activationKeys = {}, mouseBindings = {}, activationModes = {}, refreshers = {}, advPage = advancedPage == true,
		hideLockedOptions = (catName == "Aim"),
		alwaysDesc = (catName == "Settings") }
	cat.pages[name] = page
	table.insert(cat.list, name)

	local tb = Instance.new("TextButton")
	tb.Size = UDim2.new(1, 0, 0, 18)
	tb.Text = name
	Theme.tab(tb)
	tb.Text = name
	local grp = cat.findGroup and cat.findGroup(name)
	if grp then

		local suffix = string.sub(name, #grp.key + 2)
		tb.Text = grp.label and grp.label[suffix] or suffix
		tb.Size = UDim2.new(1, -10, 0, 18)
		Theme.sidebarTab(tb)
		local parentSuffix = grp.parent and grp.parent[suffix]
		if parentSuffix then
			tb.Size = UDim2.new(1, -22, 0, 18)
			tb.TextSize = 14 + Theme.FontDelta
			tb:SetAttribute("SubOf", grp.key .. " " .. parentSuffix)
			local trunk = Instance.new("Frame")
			trunk.Name = "Trunk"
			trunk.Position = UDim2.new(0, -26, 0, -4)
			trunk.Size = UDim2.new(0, 1, 1, 4)
			trunk.BackgroundColor3 = Theme.TabBorder
			trunk.BorderSizePixel = 0
			trunk.Visible = false
			trunk.Parent = tb
		end
		local stem = Instance.new("Frame")
		stem.Name = "Stem"
		stem.Position = UDim2.new(0, -14, 0, -4)
		stem.Size = UDim2.new(0, 1, 1, 4)
		stem.BackgroundColor3 = Theme.TabBorder
		stem.BorderSizePixel = 0
		stem.Parent = tb
		local tick = Instance.new("Frame")
		tick.Name = "Tick"
		tick.Position = UDim2.new(0, -14, 0.5, 0)
		tick.Size = UDim2.fromOffset(6, 1)
		tick.BackgroundColor3 = Theme.TabBorder
		tick.BorderSizePixel = 0
		tick.Parent = tb
		grp.count += 1
		local slot = grp.count
		if grp.seq then
			for i, v in ipairs(grp.seq) do
				if v == suffix then slot = i break end
			end
		end
		tb.LayoutOrder = grp.order + slot
		table.insert(grp.pages, name)
	end
	tb.Parent = cat.sidebar
	Theme.shrinkText(tb, 11)
	tb.MouseButton1Click:Connect(function()
		local target = name
		if cat.onClick then
			local redirect = cat.onClick(name)
			if redirect == false then return end
			if redirect then target = redirect end
		end
		selectTab(catName, target)
	end)
	cat.tabButtons[name] = tb
	tb.MouseButton2Click:Connect(function() Theme.resetMenu(catName, name) end)
	if cat.applyGroups then cat.applyGroups() end

	if not cat.active then cat.active = name end
	return page
end

local function newSidebarGroups(catName, defs)
	local cat = Categories[catName]
	if not cat then return end
	local layout = cat.sidebar:FindFirstChildOfClass("UIListLayout")
	if layout then
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
	end
	local groups = {}
	cat.groups = groups
	local function applyGroups()
		for _, g in ipairs(groups) do
			g.header.Text = g.title
			Theme.paintTab(g.header, g.expanded)
			local topCount = 0
			for _, pageName in ipairs(g.pages) do
				local b = cat.tabButtons[pageName]
				if b and not b:GetAttribute("SubOf") then topCount += 1 end
			end
			if g.info then g.info.Text = topCount .. "  " .. (g.expanded and "-" or "+") end
			local top = g.header:FindFirstChild("Top")
			if top then top.BackgroundColor3 = g.expanded and Theme.Section or Theme.TabBorder end
			local shade = g.header:FindFirstChild("TopShade")
			if shade then shade.Visible = g.expanded end
			local hasSubs = {}
			for _, pageName in ipairs(g.pages) do
				local b = cat.tabButtons[pageName]
				local parentName = b and b:GetAttribute("SubOf")
				if parentName then hasSubs[parentName] = true end
			end
			local lastTop, lastSub = -math.huge, {}
			for _, pageName in ipairs(g.pages) do
				local b = cat.tabButtons[pageName]
				if b then
					local parentName = b:GetAttribute("SubOf")
					b.Visible = g.expanded and b:GetAttribute("CondHidden") ~= true
						and (not parentName or g.subOpen[parentName] == true)
					if hasSubs[pageName] then
						local suffix = string.sub(pageName, #g.key + 2)
						b.Text = (g.subOpen[pageName] and "- " or "+ ") .. (g.label and g.label[suffix] or suffix)
						if g.expander and g.expander[string.sub(pageName, #g.key + 2)] then
							local childActive = false
							for _, other in ipairs(g.pages) do
								local ob = cat.tabButtons[other]
								if ob and ob:GetAttribute("SubOf") == pageName and cat.active == other then childActive = true end
							end
							Theme.paintTab(b, childActive)
						end
					end
					if b.Visible then
						if parentName then
							lastSub[parentName] = math.max(lastSub[parentName] or -math.huge, b.LayoutOrder)
						else
							lastTop = math.max(lastTop, b.LayoutOrder)
						end
					end
				end
			end
			for _, pageName in ipairs(g.pages) do
				local b = cat.tabButtons[pageName]
				local stem = b and b:FindFirstChild("Stem")
				if stem then
					local parentName = b:GetAttribute("SubOf")
					local last = parentName and lastSub[parentName] or (not parentName and lastTop)
					stem.Size = b.LayoutOrder == last and UDim2.new(0, 1, 0.5, 4) or UDim2.new(0, 1, 1, 4)
					local trunk = b:FindFirstChild("Trunk")
					if trunk then
						local parentButton = cat.tabButtons[parentName]
						trunk.Visible = parentButton ~= nil and parentButton.LayoutOrder < lastTop
					end
				end
			end
		end
	end
	cat.applyGroups = applyGroups
	function cat.findGroup(pageName)
		for _, g in ipairs(groups) do
			if string.sub(pageName, 1, #g.key + 1) == g.key .. " " then return g end
		end
		return nil
	end
	function cat.onClick(pageName)
		local g = cat.findGroup(pageName)
		if not g then return end
		local b = cat.tabButtons[pageName]
		local isParent = false
		for _, other in ipairs(g.pages) do
			local ob = cat.tabButtons[other]
			if ob and ob:GetAttribute("SubOf") == pageName then isParent = true break end
		end
		if isParent and b and g.expander and g.expander[string.sub(pageName, #g.key + 2)] then
			g.subOpen[pageName] = not g.subOpen[pageName]
			applyGroups()
			if not g.subOpen[pageName] then return false end
			local firstChild, firstSlot = nil, math.huge
			for _, other in ipairs(g.pages) do
				local ob = cat.tabButtons[other]
				if ob and ob:GetAttribute("SubOf") == pageName and ob:GetAttribute("CondHidden") ~= true and ob.LayoutOrder < firstSlot then
					firstChild, firstSlot = other, ob.LayoutOrder
				end
			end
			return firstChild or cat.active
		end
		if isParent and b then
			g.subOpen[pageName] = not (g.subOpen[pageName] and cat.active == pageName)
			applyGroups()
		end
	end
	function cat.onSelect(pageName, changed)
		local g = cat.findGroup(pageName)
		if not g then return end
		g.active = pageName
		if not changed then return end
		local b = cat.tabButtons[pageName]
		local parentName = b and b:GetAttribute("SubOf")
		if parentName and not g.subOpen[parentName] then
			g.subOpen[parentName] = true
			applyGroups()
		end
		if not g.expanded then
			g.expanded = true
			applyGroups()
		end
	end
	for i, def in ipairs(defs) do
		local g = { key = def.key, title = def.title, order = (i - 1) * 10, count = 0, pages = {}, expanded = def.open == true,
			seq = def.seq, parent = def.parent, label = def.label, expander = def.expander, subOpen = {} }
		if i > 1 then
			local sep = Instance.new("Frame")
			sep.Name = "GroupSplit"
			sep.Size = UDim2.new(1, 0, 0, 1)
			sep.BackgroundColor3 = Theme.Border
			sep.BorderSizePixel = 0
			sep.LayoutOrder = g.order - 1
			sep.Parent = cat.sidebar
		end
		local header = Instance.new("TextButton")
		header.Name = "Group_" .. def.key
		header.Size = UDim2.new(1, 0, 0, 20)
		Theme.tab(header)
		header.TextXAlignment = Enum.TextXAlignment.Left
		header.LayoutOrder = g.order
		header.Parent = cat.sidebar
		local headerPad = Instance.new("UIPadding")
		headerPad.PaddingLeft = UDim.new(0, 6)
		headerPad.PaddingRight = UDim.new(0, 6)
		headerPad.Parent = header
		for n, color in ipairs({ Theme.Section, Theme.SectionShade }) do
			local line = Instance.new("Frame")
			line.Name = n == 1 and "Top" or "TopShade"
			line.Position = UDim2.new(0, -6, 0, n - 1)
			line.Size = UDim2.new(1, 12, 0, 1)
			line.BackgroundColor3 = color
			line.BorderSizePixel = 0
			line.ZIndex = 2
			line.Parent = header
		end
		local info = Instance.new("TextLabel")
		info.Name = "Info"
		info.AnchorPoint = Vector2.new(1, 0)
		info.Position = UDim2.new(1, 0, 0, 0)
		info.Size = UDim2.new(0, 40, 1, 0)
		info.BackgroundTransparency = 1
		info.TextXAlignment = Enum.TextXAlignment.Right
		Theme.label(info, 14, Theme.Sub)
		info.Parent = header
		g.info = info
		local headerStroke = header:FindFirstChildOfClass("UIStroke")
		if headerStroke then
			header.MouseEnter:Connect(function() headerStroke.Color = Theme.Hover end)
			header.MouseLeave:Connect(function() headerStroke.Color = Theme.TabBorder end)
		end
		g.header = header
		header.MouseButton2Click:Connect(function() Theme.resetMenu(catName, nil, g) end)
		header.MouseButton1Click:Connect(function()
			Theme.closeDD()
			Theme.closeDropdown()
			local willOpen = not g.expanded
			g.expanded = willOpen
			applyGroups()
			if willOpen then selectTab(catName, g.active or g.pages[1]) end
		end)
		groups[i] = g
	end
	applyGroups()
end

function Theme.rowHover(child)
	if not child or not child.Parent or not child:IsA("GuiObject") then return end
	if child:GetAttribute("Section") or child:IsA("TextLabel") or child:IsA("ScrollingFrame") then return end
	if child.AutomaticSize ~= Enum.AutomaticSize.None then return end
	if child:FindFirstChild("Hover") or child:FindFirstChildWhichIsA("UIPadding") or child:FindFirstChildWhichIsA("UIGridStyleLayout") then return end
	local glow = Instance.new("Frame")
	glow.Name = "Hover"
	glow.Position = UDim2.new(0, -3, 0, -2)
	glow.Size = UDim2.new(1, 6, 1, 4)
	glow.BackgroundColor3 = Theme.Accent
	glow.BackgroundTransparency = 1
	glow.BorderSizePixel = 0
	glow.Active = false
	glow.ZIndex = child.ZIndex
	glow.Parent = child
	child.MouseEnter:Connect(function() glow.BackgroundTransparency = 0.9 end)
	child.MouseLeave:Connect(function() glow.BackgroundTransparency = 1 end)
end

local function nextOrder(page)
	page.order += 1
	return page.order
end

local function lockInfo(opts)
	local locked = opts and opts.lock and opts.lock() or false
	return locked, (opts and opts.lockText) or "[LOCKED]"
end

local UIConditions = setmetatable({}, { __mode = "k" })
local UILocks = setmetatable({}, { __mode = "k" })
local function updateUIVisibility(item, page)
	local visible = true
	if page.hideLockedOptions then
		local lock = UILocks[item]
		if lock and lock() and not item:GetAttribute("ShowLocked") then visible = false end
	end
	local conditions = UIConditions[item]
	if visible and conditions then
		for i = 1, #conditions do
			if not conditions[i]() then
				visible = false
				break
			end
		end
	end
	item.Visible = visible
end

Theme.descRows = setmetatable({}, { __mode = "k" })
Theme.rowKeys = setmetatable({}, { __mode = "k" })
Theme.help = {
	VESPEnabled = "Master switch for every ESP drawing. Use it to hide all visuals in one click, for example before a screenshot or a recording, and bring them back later with all your settings untouched.",
	VESPSelf = "Draws the ESP on your own character as well. Useful while you tune colors and sizes, because you can see the result on yourself without needing anyone nearby. Turn it off again for normal play.",
	VESPPreview = "Shows a dummy next to this window with your current ESP applied. Every change you make appears there instantly, so you can design your look without joining a server or waiting for a player to walk by.",
	VESPBots = "Also draws the ESP on bots or NPCs you selected with the 3D select key. Great for aim training maps or PvE games, where the targets are not real players but you still want to track them easily.",
	VESPRenderDistance = "Hides the ESP of anyone farther than this distance. Lower it on big maps to keep the screen clean and focus on nearby threats; for example 500 studs shows only the people who can reach you soon. 0 shows everyone.",
	VESPDistanceUnit = "Picks the unit used for every distance shown by Logic: ESP text, off-screen arrows, radar and the Target HUD. Studs match Roblox; meters are easier to picture if you think in real-world distances.",
	VESPTeamCheck = "Stops drawing your teammates so only enemies stand out. Turn it on in team modes to avoid a cluttered screen; leave it off in free-for-all games where everyone is an enemy.",
	VESPTeamBasedColor = "Colors each player with their team color instead of your chosen colors. Handy in games with several teams, so you can tell at a glance who belongs to which side.",
	VESPVisibleCheck = "Checks whether each target is in your line of sight or hidden behind a wall. Use it to know who you can actually shoot right now versus who is only behind cover.",
	VESPWallMode = "What happens to targets behind walls when Wall Check is on. Hide: only visible targets are drawn, for a clean screen. Tint: everyone stays visible but hidden ones use the Behind-Wall Color, so you still know where they are.",
	VESPWallColor = "The color used for targets hidden behind walls when Behind Walls is set to Tint. Pick something clearly different from your normal color, such as red, so you instantly know who is behind cover.",
	VESPBox = "Draws a box around every target. It is the clearest way to see where a player is and how far away they are, because the box gets smaller with distance.",
	VESPBoxType = "The shape of the box. 2D: a classic flat rectangle. Corner: only the four corners, cleaner and less distracting. 3D: a box that rotates with the target, showing which way it faces.",
	VESPBoxColor = "The color of the box lines. Choose a color that contrasts with the maps you play, for example white or cyan on dark maps.",
	VESPBoxSizing = "How the box is sized. Bounding: wraps the whole model including tools and accessories. Compact: a steady human-sized box that does not jump around when the target swings a sword or holds a big item.",
	VESPCornerLength = "How long the corner marks are when the box style is Corner. Short corners keep the screen cleaner; long ones are easier to see from far away.",
	VESPOutlineThickness = "How thick the box lines are. Thicker lines are easier to see on far targets; thinner lines keep close fights clean.",
	VESPOutline = "Adds a dark edge around the box lines so they stay readable on any background, from bright snow to dark caves.",
	VESPOutlineColor = "The color of the dark edge around the box. Black works on most maps; change it if your box color needs a different contrast.",
	VESPGlow = "Adds a soft glow around the box. Makes targets pop out more in busy scenes, at the cost of a slightly heavier look.",
	VESPGlowSize = "How wide the glow spreads around the box. Small values give a subtle halo; big values make targets very noticeable.",
	VESPGlowIntensity = "How strong the glow is. Raise it if targets get lost in bright maps; lower it for a cleaner screen.",
	VESPFillBox = "Fills the inside of the box with a see-through color. It makes targets much easier to spot at long range, where the box lines alone become thin.",
	VESPFillColor = "The color used to fill the box. Use the transparency slider in the color picker to keep the target itself visible through the fill.",
	VESPFillGradient = "Makes the fill fade from top to bottom, so it covers less of the target while still highlighting it. A softer look than a flat fill.",
	VESPName = "Shows each target's name above or below the box, so you know exactly who you are looking at.",
	VESPNameColor = "The color of the names. Pick one that stays readable on your usual maps.",
	VESPNameType = "Which name is shown. Name: the unique @username. Display Name: the name players chose, which can be duplicated. Both: shows both, useful to tell apart players who copy someone's display name.",
	VESPNameCase = "Changes how names are written: as they are, all upper case or all lower case. Upper case is easier to read at small sizes.",
	VESPDistance = "Shows how far each target is from you. Helps you decide who to deal with first and whether a target is in range of your weapon.",
	VESPEquippedItem = "Shows the tool each target is holding. Lets you see who has a dangerous weapon out before they reach you.",
	VESPShowTeamFlag = "Shows each player's team next to the name. Useful in modes with several teams where colors alone can be confusing.",
	VESPProfilePicture = "Shows each player's avatar picture next to the name, so you can recognise friends or known players instantly.",
	VESPInfoColor = "The color of the extra text (distance, item, team). Keeping it different from the name color makes the name stand out.",
	VESPTextPos = "Where the name and info text sit: above or below the box. Move it if the text covers what you need to see, such as the target's head.",
	VESPFont = "The font used for ESP text. Pick the one you read most comfortably; Code and Tahoma stay sharp at small sizes.",
	VESPTextSize = "How big the ESP text is. Bigger is easier to read from far away; smaller keeps the screen tidy when many players are close.",
	VESPTextOutline = "Adds a dark edge around the text so it stays readable on bright backgrounds.",
	VESPTextBackground = "Puts a dark strip behind the text. The most readable option on very busy or bright maps.",
	VESPTextGradient = "Gives the text a soft color gradient for a more stylish look. Purely visual.",
	VESPHealthBar = "Draws a bar next to the box showing each target's health. Lets you spot weak targets you can finish quickly.",
	VESPHealthText = "Shows the health as a number. More precise than the bar when you need to know exactly how many hits are left.",
	VESPHealthBarSide = "Which side of the box the health bar is drawn on. Choose the side that does not overlap your name text.",
	VESPHealthBarWidth = "How thick the health bar is. Thicker bars are easier to read from far away.",
	VESPHealthTextFormat = "How the health number is written: current and max (75/100), current only (75) or a percentage (75%). Percent is the quickest to read across games with different max health.",
	VESPHealthColor = "The color of a full health bar.",
	VESPHealthBased = "Makes the health color shift toward the Low Health Color as the target gets hurt, so badly wounded enemies stand out without reading numbers.",
	VESPHealthLowColor = "The color the health bar reaches when the target is almost dead. Red is the usual choice because it reads as danger or an easy kill.",
	VESPChams = "Fills the exact shape of every target with color, even through walls. The easiest way to see where enemies are, which way they face and what pose they are in.",
	VESPChamsColor = "The color used to fill the targets' bodies.",
	VESPChamsType = "The shape used to draw each target. Mesh: the real body shape. Cube: a box per body part, blocky but very easy to spot. Convex: smooth rounded shapes that read well from far away. Highlight: Roblox's own glow fill with an outline, the cleanest look (Roblox only draws about 30 at once). Engine: native selection boxes around each body part, thin and light on performance.",
	VESPChamsMode = "How the body fill looks. Flat: one solid color, the easiest to see. Shaded: keeps light and depth, so you can still read the pose and direction of the target.",
	VESPChamsOpacity = "How solid the body fill is. Lower values let you see the real character through the color; higher values make targets stand out more.",
	VESPChamsRendering = "Static: the fill stays the same. Pulse: the fill breathes in and out, drawing your eye to targets in busy scenes.",
	VESPChamsPulseSpeed = "How fast the fill pulses when Animation is set to Pulse. Slow pulses are calm; fast pulses grab attention.",
	VESPSkeleton = "Draws lines along each target's bones. Shows exactly how a player is standing, crouching or turning, even when the body is hidden.",
	VESPSkeletonColor = "The color of the skeleton lines.",
	VESPSkeletonThickness = "How thick the skeleton lines are. Thicker lines are easier to read on far targets.",
	VESPSkeletonOutline = "Adds a dark edge to the skeleton lines so they stay readable on bright backgrounds.",
	VESPHeadDot = "Draws a dot on each target's head. Helps you line up head shots and see where heads are at a distance.",
	VESPHeadDotColor = "The color of the head dot.",
	VESPHeadDotSize = "How big the head dot is compared to the head. Smaller dots are more precise; bigger dots are easier to see.",
	VESPHeadDotFilled = "Filled: a solid dot that is easy to spot. Off: a thin ring that marks the head without hiding it.",
	VESPHeadDotGlow = "Adds a soft glow around the head dot so it stays visible on bright maps.",
	VESPSnaplines = "Draws a line from a point on your screen to every target. Even targets that are tiny or partly hidden become easy to find, because the lines lead your eye to them.",
	VESPSnaplineColor = "The color of the snaplines.",
	VESPSnaplineOrigin = "Where the snaplines start: the top, center or bottom of your screen, or your mouse. Bottom is the classic choice; Mouse shows how far each target is from your aim.",
	VESPSnaplineThickness = "How thick the snaplines are.",
	VESPTracer = "Draws a line from a point on your screen to a chosen point on every target, like a laser pointer. Useful to see exactly where targets stand relative to you.",
	VESPTracerColor = "The color of the tracer lines.",
	VESPTracerOrigin = "Where the tracers start: the top, center or bottom of your screen, or your mouse.",
	VESPTracerTarget = "Which point of the target the tracer ends on: the body, the head or the feet. Head is the most useful for aiming.",
	VESPTracerThickness = "How thick the tracer lines are.",
	VESPOOFArrow = "Shows an arrow at the edge of your view pointing at targets that are off screen. You will know when someone is behind or beside you before they attack.",
	VESPOOFArrowColor = "The color of the off-screen arrows.",
	VESPOOFArrowSize = "How big the off-screen arrows are.",
	VESPOOFArrowRadius = "How far from the center of the screen the arrows are drawn. A small distance keeps them close to your crosshair; a big one puts them near the screen edges.",
	VESPOOFArrowDistance = "Writes the distance next to each arrow, so you know which off-screen target is closest and should be turned to first.",
	VESPOOFArrowPulse = "Makes the arrows pulse so they catch your eye even when you are focused on a fight.",
	VESPCrosshair = "Draws your own crosshair on the screen. Useful in games with no crosshair, with a hard-to-see one, or when you want the same crosshair in every game.",
	VESPCrosshairColor = "The color of the crosshair. Bright colors like green or cyan stay visible on most maps.",
	VESPCrosshairStyle = "The crosshair shape. Static: a still cross. Cross: arms that you can rotate and spin. Dot: a single precise dot.",
	VESPCrosshairPosition = "Where the crosshair sits. Screen Center: for first-person games. Cursor: follows your mouse, for third-person or top-down games. Follow Target: moves onto the nearest target to help you line up.",
	VESPCrosshairSize = "How long each arm of the crosshair is.",
	VESPCrosshairGap = "The empty space in the middle of the crosshair. A small gap is more precise; a bigger gap keeps the target visible in the center.",
	VESPCrosshairThickness = "How thick the arms are. Thick arms are easier to see; thin arms block less of the target.",
	VESPCrosshairSegments = "How many arms the crosshair has (4 or 8).",
	VESPCrosshairRotation = "Rotates the crosshair. 45° turns a plus into an X.",
	VESPCrosshairSpin = "Makes the crosshair rotate continuously for a more noticeable style. 0 keeps it still.",
	VESPCrosshairOutline = "Adds a dark edge around the crosshair so it stays visible on bright backgrounds.",
	VESPCrosshairOutlineThickness = "How thick the dark edge around the crosshair is.",
	VESPCrosshairCenterDot = "Adds a dot in the middle of the crosshair for extra precision.",
	VESTargetHud = "Shows a small panel with the name, distance and health of the target closest to your aim. You get the key information without looking away from the fight.",
	VESPHudPosition = "Puts the Target HUD at the top or the bottom of the screen. Choose the place that does not cover your game's own interface.",
	VESPHudUsername = "Also shows the real @username in the HUD. Helpful when players use display names that look alike.",
	VESPHudDistance = "Shows the target's distance in the HUD.",
	VESPHudHealth = "Shows the target's health in the HUD, so you know how close it is to dying.",
	VRadar = "A mini-map showing the players around you, even behind you and through walls. Perfect for knowing where everyone is without turning around. Drag it to move it; scroll over it to zoom.",
	VRadarMode = "2D: a clean classic radar that is quick to read. 3D: rebuilds the nearby map from above, so you can see where players are compared with walls, buildings and floors.",
	VRadarSize = "How big the radar is on screen. Bigger is easier to read; smaller hides less of the game.",
	VRadarRange = "How far the radar reaches. Small ranges show close fights in detail, for example 100 studs in close-quarters games; big ranges give an overview on open maps.",
	VRadarZoom = "Zooms the radar in or out. You can also scroll over the radar to change it quickly during a match.",
	VRadarRotate = "ON: what is in front of you is always at the top, the most natural way to read it while moving. OFF: north is always up, like a real map, which helps when giving callouts.",
	VRadarLock = "Keeps the radar where it is so you cannot drag it by accident during a fight.",
	VRadarAvatars = "Shows each player's avatar picture on the radar, so you know who is who instantly. Off: simple dots for a minimal look.",
	VRadarNames = "Writes each player's name next to their mark on the radar.",
	VRadarDistance = "Writes how far each player is next to their mark on the radar.",
	VRadarHealth = "Shows each player's health on the radar, so you can spot weak players from anywhere.",
	VRadarTeamColors = "Colors each player's mark with their team color, so you can tell teams apart on the radar.",
	VRadarTeammates = "Also shows your teammates on the radar. Turn it off to see only enemies.",
	VRadarBots = "Also shows the bots you selected with the 3D select key (in orange). Perfect for training sessions on bot maps.",
	VRadarClamp = "Players outside the radar range stay pinned to the edge, faded. You still know which direction they are in, even when they are far away.",
	VRadarRings = "How many distance rings the radar draws. Rings help you judge distance at a glance.",
	VRadarObstacles = "Draws the walls around you on the radar, so you can plan routes and see which players are behind cover.",
	VRadarObstacleAlpha = "How visible the walls are on the radar. Lower it if the walls make the players hard to see.",
	VRadarTilt = "The angle you look at the 3D map from. Low values give a more 3D view; 90 looks straight down, which is the easiest to read.",
	VRadarFollowTilt = "Tilts the 3D map as you look up or down, so it always feels in line with your view.",
	VRadarStyle = "Dark: a plain dark map that keeps players easy to see. Color: uses the real colors of the map parts, closer to what you see in game.",
	VRadarDetail = "How much of the map the 3D radar rebuilds. High looks closest to the real map; Low runs lighter on slower PCs.",
	VRadarHideRoofs = "Removes roofs from the 3D radar so you can see players inside buildings.",
	VRadarRoofHeight = "How high above you a part has to be to count as a roof. Lower it if some roofs still block the view inside buildings.",
	VRadarCompass = "Shows a compass strip with N, E, S and W and your heading. Useful for callouts with friends.",
	VRadarCone = "Draws a cone showing where you are looking, so you can match the radar to your view quickly.",
	VRadarColor = "The accent color of the radar: your mark, the north letter and enemy marks.",
	VRadarOpacity = "How solid the radar background is. Lower it to see the game through the radar.",
	WCameraFOVEnabled = "Changes how wide your view is. A wider view shows more around you, great for spotting flanks; a narrower one makes far targets bigger. Turning it off restores the game's own view.",
	WCameraFOV = "Your field of view in degrees. 70 is the Roblox default; 90 to 100 shows much more of the sides; below 60 feels zoomed in.",
	WZoom = "Hold a key to zoom in like a scope. Perfect for checking far targets in games without scopes. Releasing the key brings your normal view back.",
	WZoomKey = "The key you hold to zoom in.",
	WZoomFOV = "How strong the zoom is. Lower values zoom closer; for example 20 is roughly a 3.5x scope.",
	WZoomSmooth = "Makes the zoom glide in and out instead of snapping, which is easier on the eyes.",
	WZoomSpeed = "How fast the smooth zoom moves. Higher values feel snappier.",
	WMaxZoom = "Lets you pull the camera farther back from your character than the game normally allows. Great for seeing more of your surroundings in third person.",
	WMaxZoomDistance = "How far back the camera can go when Unlock Zoom Out is on.",
	WFreecamEnabled = "Detaches the camera so you can fly around freely while your character stays in place. Useful for scouting a map, finding players or taking cinematic shots.",
	WFreecamSpeed = "How fast the free camera flies. Lower it for precise shots; raise it to cross big maps.",
	WFreecamBoost = "How many times faster you fly while holding Shift, to cross big maps quickly.",
	WFreecamSmooth = "Smooth starts and stops for steady, cinematic camera movement instead of instant moves.",
	WFreecamSensitivity = "How fast the free camera turns with the mouse.",
	WFreecamInvertY = "Inverts up and down for mouse look, if you prefer flight-style controls.",
	WFreecamLockCharacter = "Keeps your character completely still while you fly the camera, so it does not walk off or fall while you are away.",
	WFreecamTeleportOnClick = "Left click anywhere to move your character there instantly, facing where you look. A fast way to get around a map. Clicks on this menu are ignored.",
	WAmbience = "Changes the color of the ambient light. Brightening it makes dark areas easier to see into; a tint can also change the mood of the map.",
	WAmbienceColor = "The ambient light color. Lighter grays brighten shadows; colored tints change the mood.",
	WCustomBrightness = "Overrides how bright the world is. Raise it on dark maps to see enemies in shadows.",
	WBrightness = "The world brightness. Around 2 to 3 makes most dark maps comfortable.",
	WCustomExposure = "Overrides the camera exposure, like a photo camera. Useful when a map is too dark or too washed out.",
	WExposureCompensation = "Positive values brighten the whole image; negative values darken it.",
	WCustomTime = "Sets the time of day yourself. For example, force noon on a night map to see clearly.",
	WClockTime = "The hour of the day: 12 is noon (brightest), 0 is midnight.",
	WNoShadows = "Removes shadows so dark corners are easier to see into. It can also give a small FPS boost.",
	WCustomFog = "Overrides the game's fog. Push it away to see much farther, or add it for atmosphere.",
	WFogColor = "The color of the fog.",
	WFogStart = "How far away the fog starts. Push it out to see farther before the fog begins.",
	WFogDistance = "Where the fog becomes fully thick. A larger value gives a clear view of far areas.",
	WGlow = "Makes bright surfaces glow (bloom) for a more vivid, cinematic look. Purely visual.",
	WBloomIntensity = "How strong the glow is.",
	WBloomSize = "How far the glow spreads around bright objects.",
	WBloomThreshold = "How bright something must be to glow. Lower values make more things glow.",
	WColorFilter = "Applies a color filter over the whole screen to change the look of the game, or to boost contrast so players stand out from the background.",
	WColorFilterTint = "The tint color of the filter. White keeps the original colors.",
	WSaturation = "How colorful the image is. Raise it for vivid colors; lower it toward gray for a calmer look.",
	WContrast = "The difference between dark and bright. More contrast makes players stand out from backgrounds.",
	WBlur = "Blurs the screen. Mostly for screenshots and cinematic shots; keep it off while playing.",
	WBlurSize = "How strong the blur is.",
	WXRay = "See everything an obstacle is hiding. Whatever a wall or object covers gets its silhouette drawn exactly where it is: if a wall hides half of a crate, the hidden half is drawn, and whatever is behind that crate is drawn too. Objects you can already see are left alone. Nothing in the game is changed; it is only drawn for you.",
	WXRayLayers = "Multi (default): silhouettes are see-through, so objects stacked behind each other all show and you can count the layers behind a wall. Single: only the first hidden layer is drawn, solid and clean.",
	WXRayMode = "Always: X-Ray works whenever Enabled is ticked, no key needed. Toggle: your key switches it on and off. Hold: it only shows while you hold the key, great for a quick peek.",
	WXRayRadius = "How far around you X-Ray looks for hidden objects, in studs. A small radius keeps the view clean in busy maps; a big one shows more but can look crowded.",
	WXRayDetail = "How much X-Ray draws. Low: only big objects such as walls, crates and vehicles, very light and clean. Medium: adds furniture and props. High: adds small props. Max: everything, even tiny parts. Higher levels also trace partly hidden objects more finely. Lower levels also skip piles of small parts (foliage, debris, decorations), which is what makes busy maps look cluttered or laggy.",
	WXRayOccludedOnly = "On: only the parts of objects that something is covering get a silhouette, so the view shows exactly what you are missing, even when an object is only half hidden. Off: every object in the radius is drawn whole, visible or not.",
	WXRayRate = "How often X-Ray checks what is hidden, in milliseconds. Lower is more responsive when you move fast; higher is lighter on FPS.",
	WXRayWalls = "Draws silhouettes for hidden walls, props and structures, so you can read rooms, doors and cover behind walls. Turn it off to only show items.",
	WXRayWallColor = "The color of hidden objects' silhouettes. A soft gray keeps them calm; a brighter color makes rooms easier to read.",
	WXRayTransparency = "How see-through the object silhouettes are. Around 60-80% shows the shapes without hiding what is in front of you.",
	WXRayStyle = "Flat: one solid color, the easiest to read at a glance. Shaded: keeps light and depth so you can tell faces, edges and distance apart.",
	WXRayFade = "Makes far silhouettes fainter than close ones, so nearby hidden objects stand out and the background stays quiet.",
	WXRayFloor = "Off: floors are left out so the view stays clean. On: floors are drawn too, useful to read stairs and the level below.",
	WXRayItems = "Makes hidden items glow in their real shape: tools, things you can pick up, and anything with a prompt or click to use it. The closest 40 are shown.",
	WXRayItemColor = "The color items glow in, and the color of their names.",
	WXRayItemOpacity = "How solid the glowing items are. Lower values keep them subtle; higher values make them pop through walls.",
	WXRayObstacle = "Tints the obstacles that are hiding something, so the wall in front reads as a dark backdrop and the silhouettes behind it pop out. Only obstacles that actually cover something are tinted, and the tint stays on the obstacle's surface: your character, other players and anything standing in front of the wall are never covered by it.",
	WXRayObstacleColor = "The tint color for obstacles that hide something. Dark colors make silhouettes stand out the most.",
	WXRayObstacleOpacity = "How strong the obstacle tint is. Low values keep the wall readable; high values turn it into a solid backdrop.",
	WXRayVertices = "Marks the shape of hidden objects. Dots: a point on every corner. Wireframe: corners plus every edge, so you can read the exact size and angle of what is behind the wall. Off: no marks.",
	WXRayVertexColor = "The color of the corner dots and wireframe edges.",
	WXRayLabels = "Shows the item's name and its distance in studs above it, so you know what it is before walking to it.",
	UIAnim = "Master switch for every animation in Logic. Turn it off for an instant, motion-free menu; your choices below are kept for when you turn it back on. Saved for this PC, not inside configs.",
	UIAnimSpeed = "How long animations take. Fast: snappy, almost instant. Normal: smooth and subtle (recommended). Relaxed: slower, softer motion.",
	UIAnimLogin = "The login window opens with the Logic shutter: a thin line of light appears, stretches across and splits open into the window. It closes the same way, folding back into a line.",
	UIAnimLoading = "Shows a short loading screen with a progress bar while Logic builds its menu and loads your game config, then the menu opens with the shutter. Off: the menu appears as soon as it is ready.",
	UIAnimWindow = "Opening the menu draws a line of light that splits open into the window; closing folds the window into that line, which shrinks to a point and fades. Short and quiet, so it never gets in the way.",
	UIAnimMinimize = "The window smoothly shrinks to its title bar when you minimize it and grows back when you restore it.",
	UILayout = "How tabs with many options are arranged. Frames: options are split into boxes side by side, so you see more at once; the boxes stay side by side however narrow you make the window. List: every tab is one scrolling list with its options from top to bottom. The change is instant.",
	UIAnimMenu = "Right-click menus, option descriptions, the color picker and dialogs settle into place from a touch larger, like a lens focusing.",
	UIAnimNotify = "Notifications slide in while their top line draws across, broadcasts drop in from the top and alerts settle into place. Off: they simply appear and disappear.",
	VESPMode = "Always: the ESP shows whenever Enabled is ticked, no key needed. Toggle: your key switches every ESP drawing on and off. Hold: the ESP only shows while you hold the key.",
	MAntiAFK = "Stops Roblox from kicking you after 20 minutes without input. While it is on, Logic sends a harmless virtual click every so often whenever you have not touched your mouse or keyboard, and also right when Roblox marks you as idle. It never clicks while you are playing.",
	MAntiAFKInterval = "How long you have to be idle before Logic sends the next virtual click, in seconds. Anything under 20 minutes keeps you in the game; 2 minutes is a safe default.",
	AvatarUsername = "Type any Roblox username and press Copy Avatar to wear that player's outfit: clothes, accessories, colors and face. Only you can see the change.",
	AvatarAssetId = "Paste the ID of a catalog item (the number in its web link) and press Add Item to wear it: hats, hair, accessories, shirts, pants or faces. Only you can see it.",
	AvatarKeep = "Puts your custom avatar back on automatically every time you respawn.",
	WWaypointName = "The name for the next waypoint you save, for example Spawn or Shop. Clear names make it easy to pick the right one later.",
	WWaypointSelected = "The waypoint used by the travel and delete buttons. Choose a saved spot to go back to it.",
	WWaypointTween = "Glides to the waypoint instead of teleporting instantly, for a smoother and less noticeable trip.",
	WWaypointTweenSpeed = "How fast the glide to a waypoint is. Slower looks more natural; faster gets you there sooner.",
	WWaypointVisualize = "Shows a marker on every saved waypoint in the world, so you can see where your spots are.",
	WWaypointColor = "The color of the waypoint markers.",
	WWaypointDistance = "Shows how far each waypoint is from you next to its marker.",
	A3DMaster = "The main safety switch for 3D Aim. While it is off, nothing can select or track targets, even if you press the keys by accident. Turn it on when you want to use the aim assist.",
	A3DEnabled = "Turns the aim assist on and off with your key. Toggle: press once to start, again to stop. Hold: helps only while you hold the key, so you stay in control. Always: helps whenever 3D Aim is enabled. For a single snap-and-click, use Flick Shot.",
	A3DTrackingMethod = "How the assist moves your aim. Mouse Move: moves your cursor like your own hand would, works in almost every game. Camera: turns the camera directly, smoother in first-person shooters.",
	A3DTargetSource = "Where targets come from. Memory: follows real players automatically, the usual choice in PvP. Select With Cursor: point at a bot, NPC or object and press the select key, and every similar target is tracked; ideal for aim trainers and PvE.",
	A3DMemoryPart = "Which body part to aim at on players. Head: maximum damage, needs precision. Torso: the biggest and steadiest target. Closest Part: aims at whatever part is nearest your cursor, so you choose by moving your aim.",
	A3DCursorPart = "Which part of a selected target to aim at. Selected Part: exactly where you selected it. Any other option, for example Head, always aims at that body part on every similar target.",
	A3DAimPoint = "The exact point aimed at. HitPoint: the spot you clicked when selecting, repeated on every similar target. PartCenter: the middle of the part, the most stable choice. Random Point: a different spot each time, for a more natural look.",
	A3DRandomPrecision = "How big the area for Random Point is, based on the target's real shape on screen. Small values keep shots near the center; large values use most of the body.",
	A3DRandomSpread = "How freely the random spot can move inside that area. Low keeps spots near the center with small variations; 100% can land anywhere inside the area.",
	A3DLimitNoTrack = "Legit Aim: the assist only helps while your cursor is already on the target and lets go the moment you move off it. Why it pays off: you make the flick yourself and the assist only steadies your aim once you are on the target, so it never snaps your camera to someone you weren't looking at. To anyone spectating or watching a clip, it looks like a player with good aim, not a lock-on. You also stay in full control: switching targets, peeking or spraying away from a target is never fought by the assist. Best for ranked or watched matches where looking natural matters more than raw strength.",
	A3DLimitHold = "Adds resistance when you try to leave the target, so small slips do not pull you off it. Higher values feel stickier. A fast, big mouse move always breaks free.",
	A3DStartOnTarget = "Never pulls your aim toward a target by itself: it only starts helping once you put the cursor on the target yourself. Use it if you want the assist to feel like your own aim.",
	A3DSilhouetteShow = "Draws the target's shape that counts as on target: blue while the assist is helping, gray while it is paused. Handy to understand and tune Legit Aim.",
	A3DSticky = "Once a target is being tracked, the assist stays on it and does not jump to another one, so you finish one target before moving to the next.",
	A3DRightClickStop = "Right click to stop the assist immediately. Useful when you need full manual control right away, for example to aim down sights on someone else.",
	A3DFreeDynamic = "Aims at whichever body part is closest to your cursor and switches as you move, so you can pick head or body just by nudging your aim.",
	A3DDynamicEase = "How easily Dynamic Closest Part switches between body parts. Higher switches as soon as you move toward another part; lower stays on the current part longer.",
	A3DMaxStuds = "Only targets closer than this are tracked. Set it to your weapon's range, for example 300 studs, so the assist ignores enemies you cannot hit anyway. 0 means no limit.",
	A3DShowMarker = "Marks the exact point the assist is aiming at, so you always know where it is going.",
	A3DMarkerColor = "The color of the aim point marker.",
	A3DSelMarker = "Shows a marker on the target you selected with the select key. It does not change the selection; it only shows or hides the marker.",
	A3DTargetMarker = "Marks the target the assist would lock onto right now, chosen by your Target Priority and filters, with a small diamond. You see who will be picked before you even start tracking.",
	A3DTargetMarkerColor = "The color of the target marker diamond.",
	A3DSelectMode = "Which kind of target the Select Key grabs. 3D Targets (default): only parts in the 3D world can be selected and 2D screen elements are ignored. 2D Targets: only 2D screen elements can be selected and the 3D world is ignored. Click the button to switch.",
	A3DSelMarkerMode = "All Targets (default): when you select a target, every instance listed in Selection > Current Selection gets a ring marker too, and the one you selected keeps the solid marker. Selected Only: only the target you selected is marked.",
	A3DSelMarkerPoint = "Where the selection marker sits. Selected Point: exactly where you pressed the select key. Part Center: the middle of the selected part.",
	A3DSelMarkerColor = "The color of the selection marker.",
	A3DKey = "Point at a 3D part or a 2D screen element and press this key to select it. Every similar target is then found automatically. Press it on empty space to clear the selection.",
	A3DHoverHighlight = "While nothing is selected, outlines whatever is under your cursor, so you can see exactly what will be selected before you press the key.",
	A3DHitboxSelection = "Shows an area around the cursor: the select key grabs any target touching it. Much easier for small or fast targets than pointing exactly.",
	A3DHitboxShape = "The shape of the selection area: square or circle.",
	A3DHitboxColor = "The color of the selection area.",
	A3DHitboxWidth = "How wide the selection area is (its diameter when it is a circle). Wider is more forgiving.",
	A3DHitboxHeight = "How tall the selection area is (square only).",
	A3DMulti = "Lets you select several different kinds of target at once, for example two types of bots, and track all of them.",
	A3DOnlySelected = "ON: only what you selected, and targets similar to it, is tracked. OFF: when nothing is selected, other valid targets can be picked up automatically.",
	A3DSkipBackdrops = "The select key ignores terrain and huge parts such as floors and big walls, so you never select the scenery by accident.",
	A3DIgnoreInvisible = "Ignores invisible parts, so the assist never aims at something you cannot see.",
	A3DFamilyMatch = "How similar other targets must be to the one you selected. Strict: only identical ones. Balanced: recommended. Relaxed: also catches close variations, for example the same bot with a different hat.",
	A3DAncestorDepth = "How much of the surroundings (the folders and models the part is in) must match when finding similar targets. Raise it if unrelated parts get selected; lower it if real targets are missed.",
	A3DWallCheck = "Ignores targets behind walls, so the assist only helps with targets you can actually hit.",
	A3DWallCheckLimitEnabled = "Still allows a target that is only just behind a wall edge, so you do not lose it when it peeks around a corner.",
	A3DWallCheckLimit = "How many pixels behind a wall edge a target can be and still count as visible.",
	A3DHealthCheck = "Ignores dead targets, so the assist never wastes time on them.",
	A3DTeamCheck = "Ignores your teammates. Bots and NPCs are not affected.",
	A3DPriority = "Which target is chosen first when several are available. Closest: nearest to you. ScreenCenter: nearest to your crosshair, the most natural feel. You can combine options, for example Closest + Smallest.",
	A3DCheckCanQuery = "Ignores parts the game's raycasts cannot detect, which are usually decorations or hidden helper parts.",
	A3DRequireCanCollide = "Ignores parts you can walk through, such as effects and decorations.",
	A3DIgnoreFading = "Ignores targets that are fading out, so you do not waste time on targets that are already disappearing.",
	A3DFadeThreshold = "How faded a target must be to be ignored. Lower values skip targets earlier in their fade.",
	A3DIgnoreStale = "Ignores targets that have not moved for a while. Useful in games full of standing dummies when only moving targets matter.",
	A3DStaleTime = "How many seconds without movement before a target counts as idle.",
	A3DShowFOV = "Draws the FOV circle on screen, so you can see the area where the assist looks for targets.",
	A3DOnlyInFOV = "ON: only helps with targets inside the FOV circle, so you decide which area matters. OFF: can help with targets anywhere on screen.",
	A3DFOVRadius = "The size of the FOV circle. A small circle (around 80 px) only helps when you are already close to the target; a big one reaches far across the screen.",
	A3DTrackOffscreen = "When no target is on screen, turns you toward the nearest one, even behind you. Great for never losing track of enemies.",
	A3DFOVThickness = "How thick the FOV circle line is.",
	A3DFOVTransparency = "How see-through the FOV circle line is.",
	A3DFOVFilled = "Fills the FOV circle with a light color so the area is easier to see.",
	A3DFOVFillTransparency = "How see-through the FOV fill is.",
	A3DFOVColor = "The color of the FOV circle.",
	A3DSmoothMode = "How the aim moves toward the target. Exponential: fast at first and gentle at the end, the most natural (recommended). Factor: steady catch-up. Constant: the same speed at any distance. Instant: jumps straight on.",
	A3DSpeed = "How fast Exponential smoothing moves. Low values feel like a light pull; high values lock on almost instantly. Start around 15 to 25 and adjust.",
	A3DFactor = "How much of the remaining distance is covered every frame with Factor smoothing. 0.1 is gentle; 0.5 is very fast.",
	A3DPixelsPerSecond = "How many pixels per second the aim moves with Constant smoothing. Higher values reach the target sooner.",
	A3DSmoothnessEnabled = "Lets you set different smoothing for horizontal and vertical movement, for example fast side-to-side tracking with steadier up-and-down to avoid shaking.",
	A3DSmoothnessX = "Extra smoothing for left and right movement. Higher values make horizontal tracking calmer.",
	A3DSmoothnessY = "Extra smoothing for up and down movement. Higher values make vertical tracking calmer, useful against jumping targets.",
	A3DStrength = "How strongly the aim follows the target. Low values give a light, subtle help that feels like your own aim; high values give a firm, precise lock.",
	A3DEaseEnabled = "Changes how strong the aim pull is depending on how close you are to the target. Use it for a quick pull from far away that eases off on the target, or the opposite.",
	A3DEasePreset = "Fast Finish: keeps pulling strongly until you are on the target. Balanced: the pull grows evenly with distance. Soft Finish: pulls firmly from far away and gently near the target, so you keep fine control. Dragging the dot switches to Custom.",
	A3DEaseX1 = "The pull curve. Left is on the target, right is the Range away; higher means a stronger pull. Drag the dot up for a snappier finish or down for a softer one. While tracking, a small dot shows where you are on the curve.",
	A3DEaseRange = "How far from the target, in pixels, the right edge of the graph is. Farther targets get full pull. A good value is close to your FOV radius, for example 200 px.",
	A3DEaseFloor = "The weakest pull the curve can give, so the aim never stalls just before the target. 5 to 10% is a good starting point; raise it if tracking feels sticky right next to the target.",
	A3DJitter = "Adds a tiny random shake to the movement so it looks more human (Mouse Move only). Keep it small, 1 to 3 px.",
	A3DFlickEnabled = "Makes the first move to a new target a quick snap, then switches to your normal smooth tracking. You get fast target acquisition and smooth follow-up. Flick Shot has its own separate settings.",
	A3DFlickFinishRadius = "How close to the target the snap must get before smooth tracking takes over. Bigger values give shorter snaps.",
	A3DFlickSmoothMode = "How the snap moves. Exponential: fast but natural (recommended). Factor: steady. Constant: same speed at any distance. Instant: jumps straight onto the target.",
	A3DFlickSpeed = "How fast the snap is. Low values give a gentle glide; high values give a near-instant snap.",
	A3DFlickFactor = "How much of the remaining distance the snap covers every frame with Factor.",
	A3DFlickPixelsPerSecond = "How many pixels per second the snap moves with Constant.",
	A3DFlickSmoothnessEnabled = "Gives the snap its own horizontal and vertical smoothing, separate from tracking.",
	A3DFlickSmoothnessX = "Smooths the left and right part of the snap. Higher values give a softer horizontal snap.",
	A3DFlickSmoothnessY = "Smooths the up and down part of the snap. Higher values give a softer vertical snap.",
	A3DFlickStrength = "How strongly the snap pulls toward the target. Lower values give a lighter, more natural flick.",
	A3DFlickJitter = "Adds a tiny random shake to the snap so it looks more human (Mouse Move only).",
	A3DAdjustFlick = "If your aim drifts too far from the target, a quick correction brings it back on, so you never lose the target completely during a fight.",
	A3DAdjustSilhouette = "Makes the correction area follow the target's real shape instead of a box, for a more natural feel on characters.",
	A3DAdjustFlickRadius = "How far from the target you can drift before the correction starts. Bigger values give you more freedom before it helps.",
	A3DAdjustFlickSpeed = "How fast the correction brings you back. Low is gentle; high is immediate.",
	A3DLimitShow = "Draws the correction area around the target so you can see it and tune it.",
	A3DPredictionEnabled = "Aims slightly ahead of moving targets, so you stay on them instead of always lagging behind. Very useful against fast strafing players and for slow projectiles.",
	A3DPredictionTime = "How far ahead to aim, in seconds. Raise it if you keep falling behind moving targets; lower it if you overshoot.",
	A3DPredictionX = "Reduces the sideways lead. Raise it if you overshoot targets moving left and right.",
	A3DPredictionY = "Reduces the vertical lead. Raise it if you overshoot jumping or falling targets.",
	A3DPredictionPing = "Works out the lead for you using how the target moves, how far it is and your connection lag. The easiest choice on laggy servers or if you do not want to tune the lead by hand.",
	A3DShotEnabled = "A one-press snap-and-click that works together with your Aim Assist mode. Press its key and the aim flicks onto the target and clicks once it is really on it. Great for snipers and one-tap weapons while you keep normal tracking for everything else.",
	A3DFlickAnyPart = "ON: clicks as soon as the real cursor (or the camera center) is over any visible part of the target, the fastest option. OFF: waits until the cursor is within the Finish Radius of the aim point, for precise head shots.",
	A3DShotFinishRadius = "How close to the aim point the cursor must be before clicking, when First Body Part Reached is off. Smaller values are more precise but a little slower.",
	A3DShotConfirm = "Only clicks when the cursor is on the target's visible body now and will still be on it when the click lands, counting your and the target's movement. Prevents wasted shots on empty space.",
	A3DShotLatency = "Extra look-ahead for the hit check, on top of one frame. Raise it a little, for example 10 to 20 ms, if clicks still land just behind fast targets.",
	A3DShotTimeout = "If no confirmed hit happens in this time, the flick is cancelled without clicking, so you never get a random late shot.",
	A3DShotSmoothMode = "How the flick moves. Exponential: fast but natural (recommended). Factor: steady. Constant: same speed at any distance. Instant: jumps straight onto the target.",
	A3DShotSpeed = "How fast the flick is. Low values give a gentle glide; high values give a near-instant snap.",
	A3DShotFactor = "How much of the remaining distance the flick covers every frame with Factor.",
	A3DShotPixelsPerSecond = "How many pixels per second the flick moves with Constant.",
	A3DShotSmoothnessEnabled = "Gives the flick its own horizontal and vertical smoothing.",
	A3DShotSmoothnessX = "Smooths the left and right part of the flick.",
	A3DShotSmoothnessY = "Smooths the up and down part of the flick.",
	A3DShotStrength = "How strongly the flick pulls toward the target. Lower values feel lighter and more natural.",
	A3DShotJitter = "Adds a tiny random shake to the flick so it looks more human (Mouse Move only).",
	A3DTriggerBotEnabled = "Clicks for you automatically whenever your cursor is over a valid target. Lets you focus on aiming while it takes care of the timing. Choose Toggle, Hold or Always with right click on the key.",
	A3DTriggerVisibleCheck = "Only clicks when the target is not behind a wall, so you do not waste shots or give away your position.",
	A3DTriggerTeamCheck = "Never clicks on your teammates.",
	A3DTriggerHitboxMul = "Scales how big the target counts as for the trigger. Below 1 needs a more precise aim; above 1 fires earlier around the edges.",
	A3DTriggerDelay = "Waits this long after reaching a target before the first click. A small delay, like 30 to 60 ms, looks more human.",
	A3DTriggerRelease = "The minimum time between clicks while you stay on a target. Match it to your weapon's fire rate to avoid wasted clicks.",
	MoveEnabled = "Movement Assist makes you move as if you had a better keyboard with lower latency. Normally your character needs a moment to turn toward a new direction, so quick strafes and direction changes lose speed. With it on, every key press turns your character to the new direction instantly, so you keep your speed when you strafe, change direction or dodge, and your movement feels as responsive as a high-end low-latency keyboard. Useful in fights where quick side-to-side movement makes you harder to hit.",
	RespectShiftLock = "Keeps Shift Lock working normally while Movement Assist is on, so you can still use it when you need it.",
	GroundSpeed = "How fast your character turns while on the ground. Higher values feel snappier.",
	AirSpeed = "How fast your character turns in the air. Higher values give better air control.",
	MoveThreshold = "How much you need to move before your character starts turning. Raise it to ignore tiny accidental inputs.",
	KeepFacingIdle = "Keeps facing the last direction when you stop moving, instead of letting the game turn you.",
	InfiniteTorque = "Uses unlimited turning force, so nothing in the game can slow your rotation down.",
	MaxTorque = "The maximum turning force when Infinite Torque is off. Lower values feel heavier.",
	Rigidity = "Turns instantly with no smoothing, for the fastest possible direction changes.",
	LimitTurnRate = "Caps how fast your character can turn, for a smoother, more natural look.",
	MaxAngularVelocity = "The maximum turning speed when Limit Turn Speed is on.",
	AirSplit = "While jumping, A or D alone turns fast for sharp air strafes, while W or S keep the gentler speed below for control.",
	AirWASDSpeed = "Turning speed in the air while you use W or S. Lower values are more stable.",
	AirLateralTolerance = "How much W or S can be mixed in and still count as a pure A or D strafe. Lower is stricter.",
	AirSpinLimit = "Prevents wild spins when you change direction a lot in the air, keeping your movement under control.",
	AirSpinMaxAngVel = "The maximum spin speed in the air when the limit is on.",
	AirSpinMinAngle = "Only direction changes bigger than this angle are limited. 0 limits all of them.",
	MenuKey = "The key that opens and closes this menu. Pick a key you never use in games. Default: Right Control.",
	CPUMode = "How often the visuals refresh. Auto (recommended) watches your FPS and slows the visuals only when the game struggles. Low, Medium and High are fixed rates for slower or faster PCs. Aiming, detection and movement always run at full speed. This is saved for your PC, so configs and game configs do not change it.",
}

local function addDesc(page, opts)
	local base = rawget(page, "base") or page
	local mark = base.descMark or 0
	local keys = {}
	for i = mark + 1, #page.keys do
		local k = page.keys[i]
		if Defaults[k] ~= nil and not table.find(keys, k) then table.insert(keys, k) end
	end
	base.descMark = #page.keys
	local desc = opts and opts.desc
	local help = keys[1] and Theme.help[keys[1]]
	if help then
		local tail = desc and desc:match("(Left click the key to change it.*)$")
		desc = help .. (tail and (" " .. tail) or "")
	end
	if not desc and #keys == 0 then return end
	for _, child in ipairs(page.frame:GetChildren()) do
		if child:IsA("GuiObject") and child.LayoutOrder == page.order then
			if desc then child:SetAttribute("DescText", desc) end
			if #keys > 0 then Theme.rowKeys[child] = keys end
			Theme.descRows[child] = page
			return
		end
	end
end

function Theme.hideDesc()
	local pop = Theme.descPop
	if pop and pop.Visible then pop.Visible = false end
	Theme.descAt = nil
	Theme.descHover = false
end

function Theme.descHost()
	local pop = Theme.descPop
	if pop and pop.Parent then return pop end
	pop = Instance.new("Frame")
	pop.Name = "DescPopup"
	pop.Size = UDim2.fromOffset(280, 0)
	pop.AutomaticSize = Enum.AutomaticSize.Y
	pop.BackgroundColor3 = Theme.Panel
	pop.BorderSizePixel = 0
	pop.Active = true
	pop.Visible = false
	pop.ZIndex = 600
	pop.Parent = Screen
	local stroke = Instance.new("UIStroke")
	stroke.Color = Theme.Accent
	stroke.Thickness = 1
	stroke.Parent = pop
	local pad = Instance.new("UIPadding")
	pad.PaddingTop = UDim.new(0, 6)
	pad.PaddingBottom = UDim.new(0, 7)
	pad.PaddingLeft = UDim.new(0, 8)
	pad.PaddingRight = UDim.new(0, 8)
	pad.Parent = pop
	local list = Instance.new("UIListLayout")
	list.Padding = UDim.new(0, 4)
	list.SortOrder = Enum.SortOrder.LayoutOrder
	list.Parent = pop
	local head = Instance.new("TextLabel")
	head.Name = "Head"
	head.Size = UDim2.new(1, 0, 0, 16)
	head.BackgroundTransparency = 1
	Theme.label(head, 14, Theme.Accent)
	head.TextXAlignment = Enum.TextXAlignment.Left
	head.TextTruncate = Enum.TextTruncate.AtEnd
	head.LayoutOrder = 1
	head.ZIndex = 601
	head.Parent = pop
	local line = Instance.new("Frame")
	line.Size = UDim2.new(1, 0, 0, 1)
	line.BackgroundColor3 = Theme.Section
	line.BorderSizePixel = 0
	line.LayoutOrder = 2
	line.ZIndex = 601
	line.Parent = pop
	local body = Instance.new("TextLabel")
	body.Name = "Body"
	body.Size = UDim2.new(1, 0, 0, 0)
	body.AutomaticSize = Enum.AutomaticSize.Y
	body.BackgroundTransparency = 1
	Theme.label(body, 14, Theme.Text)
	body.TextWrapped = true
	body.TextXAlignment = Enum.TextXAlignment.Left
	body.TextYAlignment = Enum.TextYAlignment.Top
	body.LayoutOrder = 3
	body.ZIndex = 601
	body.Parent = pop
	local reset = Instance.new("TextButton")
	reset.Name = "Reset"
	reset.Size = UDim2.new(1, 0, 0, 20)
	reset.BackgroundColor3 = Theme.Elem
	reset.BorderSizePixel = 0
	reset.AutoButtonColor = false
	reset.Selectable = false
	reset.Text = "Reset to Default"
	Theme.label(reset, 14, Theme.Text)
	reset.LayoutOrder = 4
	reset.ZIndex = 601
	reset.Visible = false
	reset.Parent = pop
	Instance.new("UICorner", reset).CornerRadius = Theme.Round
	local resetStroke = Theme.border(reset, Theme.Border)
	reset.MouseEnter:Connect(function() resetStroke.Color = Theme.Hover end)
	reset.MouseLeave:Connect(function() resetStroke.Color = Theme.Border end)
	reset.MouseButton1Click:Connect(function()
		local keys = Theme.descKeys
		Theme.hideDesc()
		if keys and Theme.resetToDefault then Theme.resetToDefault(keys) end
	end)
	Theme.descPop = pop
	return pop
end

function Theme.overDesc()
	local pop = Theme.descPop
	if not (pop and pop.Visible) then return false end
	local m = UserInputService:GetMouseLocation()
	local inset = GuiService:GetGuiInset()
	local x, y = m.X - inset.X, m.Y - inset.Y
	local p, size = pop.AbsolutePosition, pop.AbsoluteSize
	return x >= p.X and x <= p.X + size.X and y >= p.Y and y <= p.Y + size.Y
end

Theme.hover = { pos = Vector2.zero, moved = 0, done = false }
function Theme.hoverTick()
	local h = Theme.hover
	local m = UserInputService:GetMouseLocation()
	local now = clock()
	if (m - h.pos).Magnitude > 2 then
		h.pos, h.moved, h.done = m, now, false
		if Theme.descHover and not Theme.overDesc() then Theme.hideDesc() end
		return
	end
	if h.done or now - h.moved < 3 then return end
	h.done = true
	if not (WindowShown and Window.Visible and Content.Visible) then return end
	local pop = Theme.descPop
	if pop and pop.Visible then return end
	if Theme.showDesc() then Theme.descHover = true end
end

function Theme.shownOnScreen(gui, mx, my)
	local node = gui
	while node and node ~= Screen do
		if node:IsA("GuiObject") then
			if not node.Visible then return false end
			if mx and node ~= gui and (node:IsA("ScrollingFrame") or node.ClipsDescendants) then
				local p, sz = node.AbsolutePosition, node.AbsoluteSize
				if mx < p.X or mx > p.X + sz.X or my < p.Y or my > p.Y + sz.Y then return false end
			end
		end
		node = node.Parent
	end
	return node == Screen
end

function Theme.showDesc()
	Theme.descHover = false
	if not (Window.Visible and Content.Visible) then
		Theme.hideDesc()
		return false
	end
	local m = UserInputService:GetMouseLocation()
	local inset = GuiService:GetGuiInset()
	local mx, my = m.X - inset.X, m.Y - inset.Y
	for _, owner in ipairs(Theme.rightClickOwners or {}) do
		if owner.Parent and owner.Visible then
			local p, sz = owner.AbsolutePosition, owner.AbsoluteSize
			if mx >= p.X and mx <= p.X + sz.X and my >= p.Y and my <= p.Y + sz.Y and Theme.shownOnScreen(owner) then
				Theme.hideDesc()
				return false
			end
		end
	end
	local found, area = nil, math.huge
	for row in pairs(Theme.descRows) do
		if row.Parent and row.Visible then
			local p, sz = row.AbsolutePosition, row.AbsoluteSize
			if mx >= p.X and mx <= p.X + sz.X and my >= p.Y and my <= p.Y + sz.Y and sz.X * sz.Y < area
				and Theme.shownOnScreen(row, mx, my) then
				found, area = row, sz.X * sz.Y
			end
		end
	end
	if not found then
		Theme.hideDesc()
		return false
	end
	local title
	if found:IsA("TextButton") and found.Text ~= "" then title = found.Text end
	if not title then
		for _, d in ipairs(found:GetChildren()) do
			if d:IsA("TextLabel") and d.Text ~= "" then
				title = d.Text
				break
			end
		end
	end
	local pop = Theme.descHost()
	pop.Head.Text = title or "Description"
	pop.Body.Text = found:GetAttribute("DescText") or ""
	pop.Body.Visible = pop.Body.Text ~= ""
	Theme.descKeys = Theme.rowKeys[found]
	pop.Reset.Visible = Theme.descKeys ~= nil
	local vs = Camera and Camera.ViewportSize or Vector2.new(1920, 1080)
	local fresh = not pop.Visible
	pop.Visible = true
	if fresh then Theme.popIn(pop, 0.96) end
	local h = math.max(pop.AbsoluteSize.Y, 40)
	local x = math.clamp(m.X + 14, 4, math.max(4, vs.X - 284))
	local y = m.Y + 12
	if y + h > vs.Y - 4 then y = math.max(4, m.Y - h - 8) end
	pop.Position = UDim2.fromOffset(x, y)
	Theme.descAt = m
	return true
end

function Theme.buttonRow(page)
	local row = page.btnRow
	if row and row.Parent == page.frame and page.btnRowOrder == page.order then return row end
	row = Instance.new("Frame")
	row.Name = "ButtonRow"
	row.Size = UDim2.new(1, 0, 0, 0)
	row.AutomaticSize = Enum.AutomaticSize.Y
	row.BackgroundTransparency = 1
	row.BorderSizePixel = 0
	row.LayoutOrder = nextOrder(page)
	row.Parent = page.frame
	local layout = Instance.new("UIListLayout")
	layout.FillDirection = Enum.FillDirection.Horizontal
	layout.HorizontalAlignment = Enum.HorizontalAlignment.Right
	layout.VerticalAlignment = Enum.VerticalAlignment.Center
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, 4)
	pcall(function() layout.Wraps = true end)
	layout.Parent = row
	page.btnRow, page.btnRowOrder, page.btnCount = row, page.order, 0
	return row
end

function Theme.roundButton(btn, danger)
	btn.BorderSizePixel = 0
	btn.AutoButtonColor = false
	btn.Selectable = false
	btn.BackgroundColor3 = Theme.Elem
	Instance.new("UICorner", btn).CornerRadius = Theme.Round
	local stroke = Theme.border(btn, danger and Theme.Off or Theme.Border)
	local hovered, fades = false, {}
	local function paint()
		local danger2 = btn:GetAttribute("BaseStroke") == "Off"
		local edge = hovered and (danger2 and Color3.fromRGB(150, 70, 74) or Theme.Hover) or (danger2 and Theme.Off or Theme.Border)
		local fillColor = hovered and Theme.Panel or Theme.Elem
		for _, tw in ipairs(fades) do tw:Cancel() end
		table.clear(fades)
		if Theme.animOn("UIAnimHover") then
			fades[1] = Theme.tween(stroke, 0.14, { Color = edge }, Enum.EasingStyle.Quad)
			fades[2] = Theme.tween(btn, 0.14, { BackgroundColor3 = fillColor }, Enum.EasingStyle.Quad)
		else
			stroke.Color = edge
			btn.BackgroundColor3 = fillColor
		end
	end
	btn.MouseEnter:Connect(function() hovered = true; paint() end)
	btn.MouseLeave:Connect(function() hovered = false; paint() end)
	btn.MouseButton1Down:Connect(function()
		for _, tw in ipairs(fades) do tw:Cancel() end
		table.clear(fades)
		btn.BackgroundColor3 = Theme.Well
	end)
	btn.MouseButton1Up:Connect(paint)
	return stroke
end

local function newButton(page)
	local row = Theme.buttonRow(page)
	page.btnCount = (page.btnCount or 0) + 1
	local btn = Instance.new("TextButton")
	btn.Size = UDim2.fromOffset(0, 18)
	btn.AutomaticSize = Enum.AutomaticSize.X
	Theme.label(btn, 14, Theme.Text)
	btn.TextWrapped = false
	btn.LayoutOrder = page.btnCount
	btn.Parent = row
	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 10)
	pad.PaddingRight = UDim.new(0, 10)
	pad.Parent = btn
	Theme.roundButton(btn)
	Theme.fitButton(btn, row)
	return btn
end

local function createSection(page, text)
	local first = page.order == 0
	local holder = Instance.new("Frame")
	holder.Size = UDim2.new(1, 0, 0, first and 18 or 26)
	holder.BackgroundTransparency = 1
	holder.LayoutOrder = nextOrder(page)
	holder:SetAttribute("Section", true)
	holder.Parent = page.frame
	if not first then
		local split = Instance.new("Frame")
		split.Name = "Split"
		split.Position = UDim2.fromOffset(0, 4)
		split.Size = UDim2.new(1, 0, 0, 1)
		split.BackgroundColor3 = Theme.Section
		split.BorderSizePixel = 0
		split.Parent = holder
		local shade = Instance.new("Frame")
		shade.Name = "Shade"
		shade.Position = UDim2.fromOffset(0, 5)
		shade.Size = UDim2.new(1, 0, 0, 1)
		shade.BackgroundColor3 = Theme.SectionShade
		shade.BorderSizePixel = 0
		shade.Parent = holder
	end
	local l = Instance.new("TextLabel")
	l.Name = "Title"
	l.AnchorPoint = Vector2.new(0, 1)
	l.Position = UDim2.new(0, 0, 1, 0)
	l.Size = UDim2.new(1, 0, 0, 18)
	l.BackgroundTransparency = 1
	l.Text = text
	Theme.label(l, 15, Theme.Text)
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.TextWrapped = false
	l.TextTruncate = Enum.TextTruncate.AtEnd
	l.Parent = holder
	Theme.shrinkText(l, 11)
end

local function createBanner(page, text, showWhen)
	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1, 0, 0, 0)
	l.AutomaticSize = Enum.AutomaticSize.Y
	l.BackgroundColor3 = Theme.Warn
	l.BorderSizePixel = 0
	l.Text = text
	l.TextWrapped = true
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.TextYAlignment = Enum.TextYAlignment.Center
	Theme.label(l, 14, Color3.new(1, 1, 1))
	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 6)
	pad.PaddingRight = UDim.new(0, 6)
	pad.PaddingTop = UDim.new(0, 3)
	pad.PaddingBottom = UDim.new(0, 3)
	pad.Parent = l
	l.LayoutOrder = nextOrder(page)
	l.Parent = page.frame
	Theme.border(l, Theme.Section)
	register(function() l.Visible = showWhen() end, page)
end

function Theme.shrinkText(label, minSize)
	local base = label.TextSize
	local function fit()
		local scale = math.max(WindowScale.Scale, 0.01)
		local pad = label:FindFirstChildOfClass("UIPadding")
		local avail = label.AbsoluteSize.X / scale - (pad and (pad.PaddingLeft.Offset + pad.PaddingRight.Offset) or 0)
		if avail < 8 then return end
		local size = base
		while size > minSize do
			label.TextSize = size
			if Theme.textSize(label).X <= avail then break end
			size -= 1
		end
		if label.TextSize ~= size then label.TextSize = size end
	end
	label:GetPropertyChangedSignal("AbsoluteSize"):Connect(fit)
	label:GetPropertyChangedSignal("Text"):Connect(fit)
	fit()
end

function Theme.fitButton(btn, row)
	local last
	local function relayout()
		local scale = math.max(WindowScale.Scale, 0.01)
		local width = row.AbsoluteSize.X / scale
		if width < 20 then return end
		local wide = Theme.textSize(btn).X + 20 > width
		if wide == last then return end
		last = wide
		if wide then
			btn.AutomaticSize = Enum.AutomaticSize.Y
			btn.Size = UDim2.new(1, 0, 0, 18)
			btn.TextWrapped = true
		else
			btn.TextWrapped = false
			btn.AutomaticSize = Enum.AutomaticSize.X
			btn.Size = UDim2.fromOffset(0, 18)
		end
	end
	row:GetPropertyChangedSignal("AbsoluteSize"):Connect(relayout)
	btn:GetPropertyChangedSignal("Text"):Connect(relayout)
	relayout()
end

function Theme.textSize(label, maxWidth)
	if Theme.statusBar then
		local bar = Theme.statusBar
		Theme.statusBar = nil
		task.defer(Theme.shrinkText, bar, 9)
	end
	local ts = Theme.textService
	if not ts then
		ts = game:GetService("TextService")
		Theme.textService = ts
	end
	local text = label.Text or ""
	local ok, v = pcall(ts.GetTextSize, ts, text, label.TextSize, label.Font, Vector2.new(maxWidth or 10000, 10000))
	if ok and v then return v end
	return Vector2.new(#text * label.TextSize * 0.5, label.TextSize)
end

function Theme.fitRow(row, label, indent, ctrlWidth, layout, watch)
	local last
	local function relayout()
		local scale = math.max(WindowScale.Scale, 0.01)
		local width = math.floor(row.AbsoluteSize.X / scale + 0.5)
		if width < 20 then return end
		local cw = ctrlWidth and math.ceil(ctrlWidth(width)) or 0
		local inline = indent + Theme.textSize(label).X + 8 + cw <= width
		local h = 16
		if not inline then h = math.max(16, math.ceil(Theme.textSize(label, math.max(1, width - indent)).Y)) end
		local stamp = (inline and "i" or "s") .. width .. ":" .. cw .. ":" .. h
		if stamp == last then return end
		last = stamp
		layout(inline, h, cw, width)
	end
	label.TextTruncate = Enum.TextTruncate.None
	label.TextWrapped = true
	row:GetPropertyChangedSignal("AbsoluteSize"):Connect(relayout)
	label:GetPropertyChangedSignal("Text"):Connect(relayout)
	for _, w in ipairs(watch or {}) do w[1]:GetPropertyChangedSignal(w[2]):Connect(relayout) end
	relayout()
	return relayout
end

function Theme.fitSize(holder, h)
	holder.Size = UDim2.new(holder.Size.X.Scale, holder.Size.X.Offset, 0, h)
end

function Theme.fitDropdown(holder, label, field)
	Theme.fitRow(holder, label, 0, function(width)
		local value = Theme.textSize(field).X + 7 + 18
		return math.max(70, value, math.floor(width * 0.42))
	end, function(inline, h, cw)
		if inline then
			label.Size = UDim2.new(1, -(cw + 8), 0, 18)
			field.AnchorPoint = Vector2.new(1, 0.5)
			field.Position = UDim2.new(1, 0, 0, 9)
			field.Size = UDim2.new(0, cw, 0, 16)
			Theme.fitSize(holder, 18)
		else
			label.Size = UDim2.new(1, 0, 0, h)
			field.AnchorPoint = Vector2.new(0, 0)
			field.Position = UDim2.fromOffset(0, h + 2)
			field.Size = UDim2.new(1, 0, 0, 16)
			Theme.fitSize(holder, h + 18)
		end
	end, { { field, "Text" } })
end

local function createToggle(page, text, key, opts)
	table.insert(page.keys, key)
	local row = Instance.new("TextButton")
	row.Size = UDim2.new(1, 0, 0, 16)
	row.AutomaticSize = Enum.AutomaticSize.Y
	row.BackgroundTransparency = 1
	row.BorderSizePixel = 0
	row.Text = ""
	row.AutoButtonColor = false
	row.LayoutOrder = nextOrder(page)
	row.Parent = page.frame
	if opts and opts.clickOnly then
		row.Selectable = false
	end

	local box = Instance.new("Frame")
	box.Position = UDim2.fromOffset(0, 2)
	box.Size = UDim2.fromOffset(12, 12)
	box.BackgroundColor3 = Theme.Border
	box.BorderSizePixel = 0
	box.Parent = row
	local fill = Instance.new("Frame")
	fill.Position = UDim2.fromOffset(1, 1)
	fill.Size = UDim2.fromOffset(10, 10)
	fill.BackgroundColor3 = Theme.Elem
	fill.BorderSizePixel = 0
	fill.Parent = box

	local label = Instance.new("TextLabel")
	label.Position = UDim2.fromOffset(20, 0)
	label.Size = UDim2.new(1, -20, 0, 16)
	label.AutomaticSize = Enum.AutomaticSize.Y
	label.BackgroundTransparency = 1
	Theme.label(label, 15, Theme.Sub)
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextWrapped = true
	label.Parent = row

	UILocks[row] = opts and opts.lock or nil
	if opts and opts.showLocked then row:SetAttribute("ShowLocked", true) end
	register(function()
		local locked, lt = lockInfo(opts)
		updateUIVisibility(row, page)
		local on = Config[key]
		Theme.paintCheck(box, fill, on == true)
		label.TextColor3 = Theme.Text
		label.Text = text .. (locked and (not page.hideLockedOptions or (opts and opts.showLocked)) and ("   " .. lt) or "")
		label.TextTransparency = locked and (not page.hideLockedOptions or (opts and opts.showLocked)) and 0.5 or 0
		fill.BackgroundTransparency = locked and (not page.hideLockedOptions or (opts and opts.showLocked)) and 0.6 or 0
		box.BackgroundTransparency = locked and (not page.hideLockedOptions or (opts and opts.showLocked)) and 0.6 or 0
	end, page)
	row.MouseButton1Click:Connect(function()
		if lockInfo(opts) then return end
		Config[key] = not Config[key]
		if opts and opts.onChange then opts.onChange(Config[key]) end
		refreshAll()
	end)
	addDesc(page, opts)
end

function Theme.closeDropdown()
	Theme.closeDD()
end

Theme.uiRoots = setmetatable({}, { __mode = "k" })

function Theme.pointerOverUI()
	if not (Screen and Screen.Parent) then return false end
	local m = UserInputService:GetMouseLocation()
	local inset = GuiService:GetGuiInset()
	local mx, my = m.X - inset.X, m.Y - inset.Y
	local function inside(g)
		if not (g and g.Parent and g.Visible) then return false end
		local p, s = g.AbsolutePosition, g.AbsoluteSize
		return mx >= p.X and mx <= p.X + s.X and my >= p.Y and my <= p.Y + s.Y
	end
	if Window.Visible then
		if inside(Window) then return true end
		for _, child in ipairs(Window:GetChildren()) do
			if child:IsA("GuiObject") and inside(child) then return true end
		end
	end
	for g in pairs(Theme.uiRoots) do
		if g:IsA("GuiObject") and inside(g) then return true end
	end
	return false
end

function Theme.openDD(field, arrow, options, current, onPick)
	Theme.closeDD()
	if not (field and field.Parent and Screen and Screen.Parent) then return end

	local scale = WindowScale.Scale
	local rowH = math.max(14, math.floor(18 * scale + 0.5))
	local visibleRows = math.min(#options, 8)
	local fullH = visibleRows * rowH + 2
	local offsetY = math.max(4, math.floor(6 * scale + 0.5))

	local function popupGeometry()
		local screenOrigin = Screen.AbsolutePosition
		local fieldPos = field.AbsolutePosition
		local fieldSize = field.AbsoluteSize
		local screenSize = Screen.AbsoluteSize
		local x = fieldPos.X - screenOrigin.X
		local y = fieldPos.Y + fieldSize.Y - screenOrigin.Y + offsetY
		local screenW = math.max(1, screenSize.X)
		local screenH = math.max(1, screenSize.Y)
		local width = math.min(math.max(fieldSize.X, math.floor(150 * scale + 0.5)), screenW)
		x = math.clamp(x + fieldSize.X - width, 0, math.max(0, screenW - width))
		local availableH = math.max(0, screenH - y - 4)
		local popupH = math.min(fullH, availableH)
		return x, y, width, popupH
	end
	local x, y, width, popupH = popupGeometry()
	if popupH < 1 then return end

	local popup = Instance.new("ScrollingFrame")
	popup.Name = "DropdownPopup"
	popup.Position = UDim2.fromOffset(x, y)
	popup.Size = UDim2.fromOffset(width, popupH)
	popup.BackgroundColor3 = Theme.Elem
	popup.BorderSizePixel = 0
	popup.ScrollBarThickness = 3
	popup.ScrollBarImageColor3 = Theme.Accent
	popup.CanvasSize = UDim2.fromOffset(0, #options * rowH + 2)
	popup.ClipsDescendants = true
	popup.ZIndex = 120
	popup.Parent = Screen
	Theme.uiRoots[popup] = true
	Theme.border(popup, Theme.Accent)

	local state = { popup = popup, field = field, arrow = arrow, t0 = clock(),
		dur = Theme.animOn("UIAnimDropdown") and Theme.animTime(0.18) or 0 }
	Theme.dd = state
	if state.dur > 0 then popup.Size = UDim2.fromOffset(width, 0) end
	state.positionConn = RunService.RenderStepped:Connect(function()
		if Theme.dd ~= state then return end
		if not field.Parent or not field:IsDescendantOf(Screen) or not popup.Parent then
			Theme.closeDD()
			return
		end
		local nx, ny, nw, nh = popupGeometry()
		popup.Position = UDim2.fromOffset(nx, ny)
		local k = 1
		if state.dur > 0 then
			k = math.clamp((clock() - state.t0) / state.dur, 0, 1)
			k = 1 - (1 - k) ^ 3
		end
		popup.Size = UDim2.fromOffset(nw, math.floor(math.max(0, nh) * k + 0.5))
		popup.Visible = nh >= rowH
	end)

	local function choose(opt)
		if state.done or Theme.dd ~= state then return end
		state.done = true
		Theme.closeDD()
		onPick(opt)
	end

	local function pressed(input)
		local t = input.UserInputType
		return t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch
	end

	for i, opt in ipairs(options) do
		local row = Instance.new("TextButton")
		row.Position = UDim2.fromOffset(0, (i - 1) * rowH + 1)
		row.Size = UDim2.new(1, 0, 0, rowH)
		row.BackgroundColor3 = Theme.TabOn
		row.BackgroundTransparency = 1
		row.BorderSizePixel = 0
		row.AutoButtonColor = false
		row.Selectable = false
		row.Text = tostring(opt)
		Theme.label(row, math.max(9, math.floor(15 * scale + 0.5)), opt == current and Theme.Accent or Theme.Text)
		row.TextXAlignment = Enum.TextXAlignment.Left
		row.TextWrapped = false
		row.TextTruncate = Enum.TextTruncate.AtEnd
		row.ClipsDescendants = true
		row.ZIndex = 121
		local pad = Instance.new("UIPadding")
		pad.PaddingLeft = UDim.new(0, math.max(4, math.floor(6 * scale + 0.5)))
		pad.Parent = row
		row.MouseEnter:Connect(function() row.BackgroundTransparency = 0 end)
		row.MouseLeave:Connect(function() row.BackgroundTransparency = 1 end)
		row.InputBegan:Connect(function(input)
			if pressed(input) then
				state.inside = true
				choose(opt)
			end
		end)
		row.Activated:Connect(function()
			choose(opt)
		end)
		row.Parent = popup
	end

	arrow.Text = "-"
	popup.InputBegan:Connect(function(input)
		if pressed(input) then state.inside = true end
	end)

	state.conn = UserInputService.InputBegan:Connect(function(input)
		if not pressed(input) then return end
		local isTouch = input.UserInputType == Enum.UserInputType.Touch

		local mx, my
		if isTouch then
			mx, my = input.Position.X, input.Position.Y
		else
			local m = UserInputService:GetMouseLocation()
			local inset = GuiService:GetGuiInset()
			mx, my = m.X - inset.X, m.Y - inset.Y
		end
		local function contains(guiObject)
			if not guiObject or not guiObject.Parent then return false end
			local p, sz = guiObject.AbsolutePosition, guiObject.AbsoluteSize
			return mx >= p.X and mx <= p.X + sz.X and my >= p.Y and my <= p.Y + sz.Y
		end
		local geometryInside = contains(field) or contains(popup)

		task.defer(function()
			if Theme.dd ~= state or state.done then return end
			if state.inside or geometryInside or Theme.pressedField == state.field then
				state.inside = nil
				Theme.pressedField = nil
				return
			end
			Theme.closeDD()
		end)
	end)
end

local function createCycle(page, text, key, options, opts)
	table.insert(page.keys, key)
	local holder = Instance.new("Frame")
	holder.Size = UDim2.new(1, 0, 0, 18)
	holder.BackgroundTransparency = 1
	holder.LayoutOrder = nextOrder(page)
	holder.Parent = page.frame

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.5, -6, 1, 0)
	label.BackgroundTransparency = 1
	Theme.label(label, 15)
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextWrapped = false
	label.TextTruncate = Enum.TextTruncate.AtEnd
	label.Text = text
	label.Parent = holder

	local field = Instance.new("TextButton")
	field.AnchorPoint = Vector2.new(1, 0.5)
	field.Position = UDim2.new(1, 0, 0.5, 0)
	field.Size = UDim2.new(0.5, 0, 0, 16)
	field.Text = ""
	field.Parent = holder
	Theme.roundButton(field)
	Theme.label(field, 14)
	field.TextXAlignment = Enum.TextXAlignment.Left
	field.TextWrapped = false
	field.TextTruncate = Enum.TextTruncate.AtEnd
	field.ClipsDescendants = true
	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 7)
	pad.PaddingRight = UDim.new(0, 16)
	pad.Parent = field
	Theme.fitDropdown(holder, label, field)

	local arrow = Instance.new("TextLabel")
	arrow.AnchorPoint = Vector2.new(1, 0.5)
	arrow.Position = UDim2.new(1, 12, 0.5, 0)
	arrow.Size = UDim2.fromOffset(12, 16)
	arrow.BackgroundTransparency = 1
	arrow.Text = "+"
	Theme.label(arrow, 14, Theme.Sub)
	arrow.Parent = field

	if type(options) ~= "table" or #options == 0 then
		warn("[AimAssist] Lista de opciones vacía para config:", key)
		field.Text = "[no options]"
		field.Active = false
		return
	end

	UILocks[holder] = opts and opts.lock or nil
	if opts and opts.showLocked then holder:SetAttribute("ShowLocked", true) end
	register(function()
		if not table.find(options, Config[key]) then
			Config[key] = options[1]
		end
		local locked, lt = lockInfo(opts)
		updateUIVisibility(holder, page)
		label.Text = text .. (locked and (not page.hideLockedOptions or (opts and opts.showLocked)) and ("   " .. lt) or "")
		field.Text = tostring(Config[key])
		local tr = locked and (not page.hideLockedOptions or (opts and opts.showLocked)) and 0.5 or 0
		label.TextTransparency = tr
		field.TextTransparency = tr
		arrow.TextTransparency = tr
		field.BackgroundTransparency = locked and (not page.hideLockedOptions or (opts and opts.showLocked)) and 0.6 or 0
	end, page)

	field.InputBegan:Connect(function(input)
		local t = input.UserInputType
		if (t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch)
			and Theme.dd and Theme.dd.field == field then
			Theme.pressedField = field
		end
	end)

	field.MouseButton1Click:Connect(function()
		if lockInfo(opts) then return end
		local d = Theme.dd
		if d and d.field == field then
			Theme.closeDD()
			return
		end
		Theme.openDD(field, arrow, options, Config[key], function(opt)
			Config[key] = opt
			Theme.closeDD()
			refreshAll()
		end)
	end)

	addDesc(page, opts)
end

function Theme.multiCycle(page, text, key, options, opts)
	table.insert(page.keys, key)
	local holder = Instance.new("Frame")
	holder.Size = UDim2.new(1, 0, 0, 18)
	holder.BackgroundTransparency = 1
	holder.LayoutOrder = nextOrder(page)
	holder.Parent = page.frame

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.5, -6, 1, 0)
	label.BackgroundTransparency = 1
	Theme.label(label, 15)
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextWrapped = false
	label.TextTruncate = Enum.TextTruncate.AtEnd
	label.Text = text
	label.Parent = holder

	local field = Instance.new("TextButton")
	field.AnchorPoint = Vector2.new(1, 0.5)
	field.Position = UDim2.new(1, 0, 0.5, 0)
	field.Size = UDim2.new(0.5, 0, 0, 16)
	field.Text = ""
	field.Parent = holder
	Theme.roundButton(field)
	Theme.label(field, 14)
	field.TextXAlignment = Enum.TextXAlignment.Left
	field.TextWrapped = false
	field.TextTruncate = Enum.TextTruncate.AtEnd
	field.ClipsDescendants = true
	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 7)
	pad.PaddingRight = UDim.new(0, 16)
	pad.Parent = field
	Theme.fitDropdown(holder, label, field)

	local arrow = Instance.new("TextLabel")
	arrow.AnchorPoint = Vector2.new(1, 0.5)
	arrow.Position = UDim2.new(1, 12, 0.5, 0)
	arrow.Size = UDim2.fromOffset(12, 16)
	arrow.BackgroundTransparency = 1
	arrow.Text = "+"
	Theme.label(arrow, 14, Theme.Sub)
	arrow.Parent = field

	local exclusive = opts and opts.exclusive or {}
	local function selected()
		local list, seen = {}, {}
		for name in string.gmatch(tostring(Config[key] or ""), "[^,]+") do
			if table.find(options, name) and not seen[name] then
				seen[name] = true
				list[#list + 1] = name
			end
		end
		if #list == 0 then list[1] = options[1] end
		return list
	end

	UILocks[holder] = opts and opts.lock or nil
	if opts and opts.showLocked then holder:SetAttribute("ShowLocked", true) end
	register(function()
		local list = selected()
		local normalized = table.concat(list, ",")
		if Config[key] ~= normalized then Config[key] = normalized end
		local locked, lt = lockInfo(opts)
		updateUIVisibility(holder, page)
		label.Text = text .. (locked and (not page.hideLockedOptions or (opts and opts.showLocked)) and ("   " .. lt) or "")
		field.Text = table.concat(list, " + ")
		local tr = locked and (not page.hideLockedOptions or (opts and opts.showLocked)) and 0.5 or 0
		label.TextTransparency = tr
		field.TextTransparency = tr
		arrow.TextTransparency = tr
		field.BackgroundTransparency = locked and (not page.hideLockedOptions or (opts and opts.showLocked)) and 0.6 or 0
	end, page)

	field.InputBegan:Connect(function(input)
		local t = input.UserInputType
		if (t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.Touch)
			and Theme.dd and Theme.dd.field == field then
			Theme.pressedField = field
		end
	end)

	local open
	open = function()
		local list = selected()
		local labels, back = {}, {}
		for _, opt in ipairs(options) do
			local index = table.find(list, opt)
			local entry = index and ("[" .. index .. "]  " .. opt) or ("[  ]  " .. opt)
			labels[#labels + 1] = entry
			back[entry] = opt
		end
		Theme.openDD(field, arrow, labels, nil, function(entry)
			local opt = back[entry]
			if not opt then return end
			local current = selected()
			local index = table.find(current, opt)
			if index then
				if #current > 1 then table.remove(current, index) end
			else
				local rival = exclusive[opt]
				if rival then
					local rivalIndex = table.find(current, rival)
					if rivalIndex then table.remove(current, rivalIndex) end
				end
				current[#current + 1] = opt
			end
			Config[key] = table.concat(current, ",")
			if opts and opts.onChange then opts.onChange(Config[key]) end
			refreshAll()
			task.defer(function()
				if field.Parent and field:IsDescendantOf(Screen) and field.Visible then open() end
			end)
		end)
	end

	field.MouseButton1Click:Connect(function()
		if lockInfo(opts) then return end
		local d = Theme.dd
		if d and d.field == field then
			Theme.closeDD()
			return
		end
		open()
	end)

	addDesc(page, opts)
end

local function createSlider(page, text, key, min, max, step, opts)
	table.insert(page.keys, key)

	local holder = Instance.new("Frame")
	holder.Size = UDim2.new(1, 0, 0, 36)
	holder.BackgroundTransparency = 1
	holder.LayoutOrder = nextOrder(page)
	holder.Parent = page.frame

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 0, 16)
	label.BackgroundTransparency = 1
	Theme.label(label, 15)
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextWrapped = false
	label.TextTruncate = Enum.TextTruncate.AtEnd
	label.Text = text
	label.Parent = holder

	local box = Instance.new("TextBox")
	box.AnchorPoint = Vector2.new(0.5, 0.5)
	box.Position = UDim2.fromScale(0.5, 0.5)
	box.Size = UDim2.fromScale(1, 1)
	box.BackgroundTransparency = 1
	box.BorderSizePixel = 0
	Theme.label(box, 14)
	box.ClearTextOnFocus = false
	box.TextEditable = false
	box.ZIndex = 2

	local track = Instance.new("TextButton")
	track.Position = UDim2.fromOffset(0, 19)
	track.Size = UDim2.new(1, -54, 0, 14)
	track.BackgroundColor3 = Theme.Border
	track.BorderSizePixel = 0
	track.Text = ""
	track.AutoButtonColor = false
	track.Active = true
	track.Selectable = false
	track.Parent = holder

	local inner = Instance.new("Frame")
	inner.Position = UDim2.fromOffset(1, 1)
	inner.Size = UDim2.new(1, -2, 1, -2)
	inner.BackgroundColor3 = Theme.Elem
	inner.BorderSizePixel = 0
	inner.Active = false
	inner.Parent = track

	local fill = Instance.new("Frame")
	fill.BackgroundColor3 = Color3.new(1, 1, 1)
	fill.BorderSizePixel = 0
	fill.Active = false
	fill.Parent = inner
	local fillGradient = Instance.new("UIGradient")
	fillGradient.Rotation = 90
	fillGradient.Color = ColorSequence.new({
		ColorSequenceKeypoint.new(0, Theme.SliderTop),
		ColorSequenceKeypoint.new(0.5, Theme.Accent),
		ColorSequenceKeypoint.new(1, Theme.SliderBottom),
	})
	fillGradient.Parent = fill
	box.Parent = track

	local field = Instance.new("TextBox")
	field.Name = "Value"
	field.AnchorPoint = Vector2.new(1, 0)
	field.Position = UDim2.new(1, 0, 0, 18)
	field.Size = UDim2.fromOffset(48, 16)
	field.BackgroundColor3 = Theme.Elem
	field.BorderSizePixel = 0
	field.ClearTextOnFocus = false
	field.TextXAlignment = Enum.TextXAlignment.Center
	Theme.label(field, 14, Theme.Text)
	field.Parent = holder
	Instance.new("UICorner", field).CornerRadius = Theme.Corner
	local fieldStroke = Theme.border(field, Theme.Border)
	Theme.fitRow(holder, label, 0, nil, function(_, h)
		label.Size = UDim2.new(1, 0, 0, h)
		track.Position = UDim2.fromOffset(0, h + 3)
		field.Position = UDim2.new(1, 0, 0, h + 2)
		Theme.fitSize(holder, h + 20)
	end)
	local fieldAccent = Instance.new("Frame")
	fieldAccent.Name = "Accent"
	fieldAccent.AnchorPoint = Vector2.new(0, 1)
	fieldAccent.Position = UDim2.new(0, 0, 1, 0)
	fieldAccent.Size = UDim2.new(1, 0, 0, 1)
	fieldAccent.BackgroundColor3 = Theme.Accent
	fieldAccent.BorderSizePixel = 0
	fieldAccent.Visible = false
	fieldAccent.Parent = field
	field.MouseEnter:Connect(function() if not field:IsFocused() then fieldStroke.Color = Theme.Hover end end)
	field.MouseLeave:Connect(function() if not field:IsFocused() then fieldStroke.Color = Theme.Border end end)
	field.Focused:Connect(function()
		fieldStroke.Color = Theme.Accent
		fieldAccent.Visible = true
		field.CursorPosition = #field.Text + 1
		field.SelectionStart = 1
	end)

	local decimals = 0
	local scaledStep = step
	while scaledStep < 1 and decimals < 6 do
		scaledStep *= 10
		decimals += 1
	end
	local precision = 10 ^ decimals
	local span = max - min
	local fmtStr = "%." .. tostring(decimals) .. "f"

	local function snapValue(value)
		local steps = math.floor(((value - min) / step) + 0.5)
		local snapped = min + steps * step
		snapped = math.round(snapped * precision) / precision
		return math.clamp(snapped, min, max)
	end

	local function fmt(v)
		if decimals == 0 then
			return tostring(math.round(v))
		end
		return string.format(fmtStr, v)
	end

	UILocks[holder] = opts and not opts.showLocked and opts.lock or nil
	register(function()
		local locked, lt = lockInfo(opts)
		updateUIVisibility(holder, page)
		local v = Config[key]
		local shown = locked and (not page.hideLockedOptions or (opts and opts.showLocked))
		Theme.slideFill(fill, UDim2.new(math.clamp((v - min) / span, 0, 1), 0, 1, 0))
		label.Text = text .. (shown and ("   " .. lt) or "")
		label.TextTransparency = shown and 0.5 or 0
		fill.BackgroundTransparency = shown and 0.8 or 0
		inner.BackgroundTransparency = shown and 0.5 or 0
		box.Text = shown and lt or ""
		box.TextTransparency = shown and 0.25 or 0
		field.TextEditable = not locked
		if not field:IsFocused() then field.Text = locked and "-" or fmt(v) end
		field.TextTransparency = shown and 0.5 or 0
	end, page)

	field.FocusLost:Connect(function()
		fieldStroke.Color = Theme.Border
		fieldAccent.Visible = false
		local n = tonumber((field.Text:gsub(",", "."):gsub("%s", "")))
		if n and not lockInfo(opts) then Config[key] = snapValue(n) end
		refreshAll()
	end)

	local function setFromX(x)
		if lockInfo(opts) then return end
		local width = track.AbsoluteSize.X
		if width <= 0 then return end

		local a = math.clamp((x - track.AbsolutePosition.X) / width, 0, 1)
		local nv = snapValue(min + span * a)
		if nv ~= Config[key] then
			Config[key] = nv
			UIDirty = true
		end
	end

	local drag = { set = setFromX, touch = nil }

	track.InputBegan:Connect(function(input)
		if lockInfo(opts) then return end

		if input.UserInputType == Enum.UserInputType.MouseButton1 then
			drag.touch = nil
			DragSlider = drag
			setFromX(input.Position.X)
		elseif input.UserInputType == Enum.UserInputType.Touch then
			drag.touch = input
			DragSlider = drag
			setFromX(input.Position.X)
		end
	end)

	local lastPress = 0
	box.InputBegan:Connect(function(input)
		if lockInfo(opts) then return end
		local t = input.UserInputType
		if t ~= Enum.UserInputType.MouseButton1 and t ~= Enum.UserInputType.Touch then return end
		local now = os.clock()
		if now - lastPress < 0.35 then
			lastPress = 0
			DragSlider = nil
			field:CaptureFocus()
			return
		end
		lastPress = now
		drag.touch = t == Enum.UserInputType.Touch and input or nil
		DragSlider = drag
		setFromX(input.Position.X)
		task.defer(function()
			if not box.TextEditable and box:IsFocused() then box:ReleaseFocus() end
		end)
	end)

	box.FocusLost:Connect(function()
		local editing = box.TextEditable
		box.TextEditable = false
		local n = tonumber(box.Text)
		if editing and n and not lockInfo(opts) then
			Config[key] = snapValue(n)
		end
		refreshAll()
	end)

	addDesc(page, opts)
end

function Theme.easingEditor(page, opts)
	for _, k in ipairs({ "A3DEaseX1", "A3DEaseY1" }) do table.insert(page.keys, k) end
	local H, N = 150, 32
	local holder = Instance.new("Frame")
	holder.Name = "EasingEditor"
	holder.Size = UDim2.new(1, 0, 0, H + 18)
	holder.BackgroundTransparency = 1
	holder.LayoutOrder = nextOrder(page)
	holder.Parent = page.frame
	local panel = Instance.new("Frame")
	panel.Name = "Graph"
	panel.Size = UDim2.new(1, 0, 0, H)
	panel.BackgroundColor3 = Theme.Panel
	panel.BorderSizePixel = 0
	panel.ClipsDescendants = true
	panel.Parent = holder
	Theme.border(panel, Theme.Border)
	local plot = Instance.new("Frame")
	plot.Name = "Plot"
	plot.Position = UDim2.fromOffset(46, 10)
	plot.Size = UDim2.new(1, -56, 1, -30)
	plot.BackgroundTransparency = 1
	plot.Parent = panel
	local function line(parent, color, z)
		local f = Instance.new("Frame")
		f.BackgroundColor3 = color
		f.BorderSizePixel = 0
		f.AnchorPoint = Vector2.new(0.5, 0.5)
		f.ZIndex = z or 1
		f.Parent = parent
		return f
	end
	for i = 0, 4 do
		local color = (i == 0 or i == 4) and Theme.Border or Theme.FrameLine
		local v = line(plot, color)
		v.Position = UDim2.fromScale(i / 4, 0.5)
		v.Size = UDim2.new(0, 1, 1, 0)
		local h = line(plot, color)
		h.Position = UDim2.fromScale(0.5, i / 4)
		h.Size = UDim2.new(1, 0, 0, 1)
	end
	local cols = {}
	for i = 1, N do
		local c = Instance.new("Frame")
		c.AnchorPoint = Vector2.new(0, 1)
		c.Position = UDim2.fromScale((i - 1) / N, 1)
		c.BackgroundColor3 = Theme.Accent
		c.BackgroundTransparency = 0.78
		c.BorderSizePixel = 0
		c.ZIndex = 2
		c.Parent = plot
		cols[i] = c
	end
	local segs = {}
	for i = 1, N do segs[i] = line(plot, Theme.SliderTop, 5) end
	local handle = Instance.new("TextButton")
	handle.Name = "Handle"
	handle.AnchorPoint = Vector2.new(0.5, 0.5)
	handle.Size = UDim2.fromOffset(11, 11)
	handle.BackgroundColor3 = Theme.Text
	handle.BorderSizePixel = 0
	handle.Text = ""
	handle.AutoButtonColor = false
	handle.Selectable = false
	handle.ZIndex = 9
	handle.Parent = plot
	Instance.new("UICorner", handle).CornerRadius = UDim.new(1, 0)
	local handleStroke = Instance.new("UIStroke")
	handleStroke.Color = Theme.Accent
	handleStroke.Thickness = 2
	handleStroke.Parent = handle
	handle.MouseEnter:Connect(function() handle.Size = UDim2.fromOffset(13, 13) end)
	handle.MouseLeave:Connect(function() handle.Size = UDim2.fromOffset(11, 11) end)
	local live = Instance.new("Frame")
	live.AnchorPoint = Vector2.new(0.5, 0.5)
	live.Size = UDim2.fromOffset(7, 7)
	live.BackgroundColor3 = Theme.Accent
	live.BorderSizePixel = 0
	live.ZIndex = 8
	live.Visible = false
	live.Parent = plot
	Instance.new("UICorner", live).CornerRadius = UDim.new(1, 0)
	local function text(parent, value, anchor, position, align)
		local t = Instance.new("TextLabel")
		t.AnchorPoint = anchor
		t.Position = position
		t.Size = UDim2.fromOffset(60, 14)
		t.BackgroundTransparency = 1
		t.Text = value
		t.TextXAlignment = align
		Theme.label(t, 13, Theme.Sub)
		t.ZIndex = 7
		t.Parent = parent
		return t
	end
	text(panel, "Strong", Vector2.new(1, 0), UDim2.fromOffset(42, 4), Enum.TextXAlignment.Right)
	text(panel, "Weak", Vector2.new(1, 1), UDim2.new(0, 42, 1, -16), Enum.TextXAlignment.Right)
	text(panel, "On target", Vector2.new(0, 1), UDim2.new(0, 46, 1, -2), Enum.TextXAlignment.Left)
	local farTag = text(panel, "Far", Vector2.new(1, 1), UDim2.new(1, -10, 1, -2), Enum.TextXAlignment.Right)
	local hint = text(holder, "Drag the dot: up = stronger pull, right = it applies from farther away.", Vector2.new(0, 0), UDim2.fromOffset(0, H + 3), Enum.TextXAlignment.Left)
	hint.Size = UDim2.new(1, 0, 0, 14)
	hint.TextTruncate = Enum.TextTruncate.AtEnd
	Theme.shrinkText(hint, 10)

	local function place(f, ax, ay, bx, by, w, h)
		local px, py = ax * w, (1 - ay) * h
		local qx, qy = bx * w, (1 - by) * h
		local dx, dy = qx - px, qy - py
		f.Position = UDim2.fromOffset((px + qx) * 0.5, (py + qy) * 0.5)
		f.Size = UDim2.fromOffset(math.sqrt(dx * dx + dy * dy) + 1, 2)
		f.Rotation = math.deg(math.atan2(dy, dx))
	end
	local function render()
		local x1, y1, x2, y2 = Flick3DState.easePoints()
		local hx, hy = Flick3DState.easePoint()
		for i = 1, N do
			cols[i].Size = UDim2.new(1 / N, 1, Flick3DState.easeAt((i - 0.5) / N), 0)
		end
		local scale = math.max(WindowScale.Scale, 0.01)
		local w, h = plot.AbsoluteSize.X / scale, plot.AbsoluteSize.Y / scale
		if w > 1 and h > 1 then
			local px, py = 0, 0
			for i = 1, N do
				local qx, qy = Flick3DState.bezier(i / N, x1, y1, x2, y2)
				place(segs[i], px, py, qx, qy, w, h)
				px, py = qx, qy
			end
		end
		handle.Position = UDim2.fromScale(hx, 1 - hy)
		farTag.Text = tostring(math.floor(Config.A3DEaseRange + 0.5)) .. " px"
	end
	plot:GetPropertyChangedSignal("AbsoluteSize"):Connect(render)
	register(render, page)

	local dragging, grab = false, nil
	local function setFromMouse()
		local m = UserInputService:GetMouseLocation()
		local size = plot.AbsoluteSize
		local x = grab.x + (m.X - grab.mx) / math.max(1, size.X)
		local y = grab.y - (m.Y - grab.my) / math.max(1, size.Y)
		Config.A3DEaseX1 = math.clamp(math.floor(x * 100 + 0.5) / 100, 0.02, 0.98)
		Config.A3DEaseY1 = math.clamp(math.floor(y * 100 + 0.5) / 100, 0, 1)
		Config.A3DEasePreset = "Custom"
		render()
	end
	handle.MouseButton1Down:Connect(function()
		if opts and opts.lock and opts.lock() then return end
		local hx, hy = Flick3DState.easePoint()
		local m = UserInputService:GetMouseLocation()
		grab = { x = hx, y = hy, mx = m.X, my = m.Y }
		dragging = true
	end)
	bind(UserInputService.InputChanged, function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then setFromMouse() end
	end)
	bind(UserInputService.InputEnded, function(input)
		if dragging and input.UserInputType == Enum.UserInputType.MouseButton1 then
			dragging = false
			refreshAll()
		end
	end)
	bind(RunService.Heartbeat, function()
		local data = Flick3DState.easeLive
		local show = Config.A3DEaseEnabled and clock() - data.t < 0.15 and panel.AbsoluteSize.X > 0
		if live.Visible ~= show then live.Visible = show end
		if show then live.Position = UDim2.fromScale(data.x, 1 - data.y) end
	end)
	addDesc(page, opts)
end

local MouseBindNames = {
	[Enum.UserInputType.MouseButton1] = "Left Click",
	[Enum.UserInputType.MouseButton3] = "Middle Click",
}

Theme.keySide = { ToggleKey = "2D", HitboxKey = "2D", A3DTrackKey = "3D", A3DKey = "3D", A3DShotKey = "3D" }
Theme.keyNames = { ToggleKey = "2D Aim Assist", HitboxKey = "2D Select Key", A3DTrackKey = "3D Aim Assist", A3DKey = "3D Select Key", A3DShotKey = "3D Flick Shot" }
function Theme.keyConflict(key, value)
	local side = Theme.keySide[key]
	if not side or value == nil or value == Enum.KeyCode.Unknown then return nil end
	for other, otherSide in pairs(Theme.keySide) do
		local selectPair = (key == "HitboxKey" and other == "A3DKey") or (key == "A3DKey" and other == "HitboxKey")
		if otherSide ~= side and not selectPair and Config[other] == value then return Theme.keyNames[other] end
	end
	return nil
end

function Theme.keyRefuse(state, render, who)
	state.waiting = false
	state.conflict = who
	state.capturedAt = clock()
	ActiveKeybind = nil
	render()
	task.delay(2.5, function()
		if state.conflict == who then
			state.conflict = nil
			render()
		end
	end)
end

local function createKeybind(page, text, key, opts)
	table.insert(page.keys, key)
	table.insert(page.activationKeys, key)
	if opts and opts.mouse then page.mouseBindings[key] = true end
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, 0, 0, 18)
	row.BackgroundTransparency = 1
	row.BorderSizePixel = 0
	row.LayoutOrder = nextOrder(page)
	row.Parent = page.frame

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, -60, 1, 0)
	label.BackgroundTransparency = 1
	Theme.label(label, 15, Theme.Text)
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextWrapped = false
	label.TextTruncate = Enum.TextTruncate.AtEnd
	label.Text = text
	label.Parent = row

	local pill = Instance.new("TextButton")
	pill.AnchorPoint = Vector2.new(1, 0.5)
	pill.Position = UDim2.new(1, 0, 0.5, 0)
	pill.Size = UDim2.fromOffset(46, 16)
	pill.AutomaticSize = Enum.AutomaticSize.X
	pill.BackgroundColor3 = Theme.Elem
	pill.BorderSizePixel = 0
	pill.AutoButtonColor = false
	pill.Selectable = false
	Theme.label(pill, 14, Theme.Text)
	pill.TextWrapped = false
	pill.Parent = row
	Instance.new("UICorner", pill).CornerRadius = Theme.Round
	local pillStroke = Theme.border(pill, Theme.Border)
	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 6)
	pad.PaddingRight = UDim.new(0, 6)
	pad.Parent = pill
	pill.MouseEnter:Connect(function() pillStroke.Color = Theme.Hover end)
	pill.MouseLeave:Connect(function() pillStroke.Color = Theme.Border end)
	Theme.fitRow(row, label, 0, function()
		return math.max(46, pill.AbsoluteSize.X / math.max(WindowScale.Scale, 0.01))
	end, function(inline, h, cw)
		if inline then
			label.Size = UDim2.new(1, -(cw + 8), 0, 18)
			pill.AnchorPoint = Vector2.new(1, 0.5)
			pill.Position = UDim2.new(1, 0, 0, 9)
			Theme.fitSize(row, 18)
		else
			label.Size = UDim2.new(1, 0, 0, h)
			pill.AnchorPoint = Vector2.new(1, 0)
			pill.Position = UDim2.new(1, 0, 0, h + 2)
			Theme.fitSize(row, h + 18)
		end
	end, { { pill, "AbsoluteSize" } })
	local btn = pill
	local state = { waiting = false, capturedAt = 0 }

	UILocks[row] = opts and opts.lock or nil
	if opts and opts.showLocked then row:SetAttribute("ShowLocked", true) end
	local function render()
		local locked, lt = lockInfo(opts)
		updateUIVisibility(row, page)
		if locked and ActiveKeybind == state then
			state.waiting = false
			ActiveKeybind = nil
		end
		local dim = locked and (not page.hideLockedOptions or (opts and opts.showLocked))
		local value = Config[key]
		local name
		if state.conflict then
			name = "used by " .. state.conflict
		elseif state.waiting then
			name = "..."
		elseif value == nil or value == Enum.KeyCode.Unknown then
			name = "-"
		elseif MouseBindNames[value] then
			name = value == Enum.UserInputType.MouseButton1 and "LMB" or value == Enum.UserInputType.MouseButton3 and "MMB" or MouseBindNames[value]
		else
			name = value.Name
			if #name == 1 then name = string.lower(name) end
		end
		label.Text = text .. (dim and ("   " .. lt) or "")
		label.TextTransparency = dim and 0.5 or 0
		pill.Text = name
		pill.TextColor3 = name == "-" and Theme.KeyEmpty or Theme.Text
		pill.TextTransparency = dim and 0.5 or 0
		pill.BackgroundColor3 = state.conflict and Theme.Off or state.waiting and Theme.Accent or Theme.Elem
	end
	register(render, page)

	function state.cancel()
		state.waiting = false
		render()
	end

	function state.capture(input)
		if lockInfo(opts) then
			state.cancel()
			if ActiveKeybind == state then ActiveKeybind = nil end
			return
		end
		local inputType = input.UserInputType
		local wanted = (opts and opts.mouse and MouseBindNames[inputType]) and inputType
			or (inputType == Enum.UserInputType.Keyboard and input.KeyCode ~= Enum.KeyCode.Backspace and input.KeyCode ~= Enum.KeyCode.Escape and input.KeyCode) or nil
		local who = wanted and Theme.keyConflict(key, wanted)
		if who then
			Theme.keyRefuse(state, render, who)
			return
		end
		state.conflict = nil
		if opts and opts.mouse and MouseBindNames[inputType] then
			Config[key] = inputType
			state.waiting = false
			state.capturedAt = clock()
			ActiveKeybind = nil
			render()
			UIDirty = true
			return
		end
		if inputType ~= Enum.UserInputType.Keyboard then return end
		if input.KeyCode == Enum.KeyCode.Backspace then
			Config[key] = Enum.KeyCode.Unknown
		elseif input.KeyCode ~= Enum.KeyCode.Escape then
			Config[key] = input.KeyCode
		end
		state.waiting = false
		ActiveKeybind = nil
		render()
		UIDirty = true
	end

	btn.MouseButton1Click:Connect(function()
		if lockInfo(opts) then return end

		if clock() - state.capturedAt < 0.25 then return end
		if ActiveKeybind and ActiveKeybind ~= state then
			ActiveKeybind.cancel()
		end
		state.waiting = true
		ActiveKeybind = state
		render()
	end)
	addDesc(page, opts)
end

function Theme.keyToggle(page, text, key, bindKey, modeKey, modes, opts)
	opts = opts or {}
	table.insert(page.keys, key)
	table.insert(page.keys, bindKey)
	if modeKey then
		table.insert(page.keys, modeKey)
		page.activationModes[modeKey] = modes
		table.insert(page.activationKeys, modeKey)
	end
	table.insert(page.activationKeys, key)
	table.insert(page.activationKeys, bindKey)
	if opts.mouse then page.mouseBindings[bindKey] = true end
	local PILL_W = 46

	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, 0, 0, 18)
	row.BackgroundTransparency = 1
	row.BorderSizePixel = 0
	row.LayoutOrder = nextOrder(page)
	row.Parent = page.frame

	local hit = Instance.new("TextButton")
	hit.Size = UDim2.new(1, -(PILL_W + 6), 1, 0)
	hit.BackgroundTransparency = 1
	hit.BorderSizePixel = 0
	hit.Text = ""
	hit.AutoButtonColor = false
	hit.Selectable = false
	hit.Parent = row
	local box = Instance.new("Frame")
	box.Position = UDim2.fromOffset(0, 3)
	box.Size = UDim2.fromOffset(12, 12)
	box.BackgroundColor3 = Theme.Border
	box.BorderSizePixel = 0
	box.Parent = hit
	local fill = Instance.new("Frame")
	fill.Position = UDim2.fromOffset(1, 1)
	fill.Size = UDim2.fromOffset(10, 10)
	fill.BackgroundColor3 = Theme.Elem
	fill.BorderSizePixel = 0
	fill.Parent = box
	local label = Instance.new("TextLabel")
	label.Position = UDim2.fromOffset(20, 0)
	label.Size = UDim2.new(1, -20, 1, 0)
	label.BackgroundTransparency = 1
	Theme.label(label, 15, Theme.Sub)
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextWrapped = false
	label.TextTruncate = Enum.TextTruncate.AtEnd
	label.Parent = hit

	local pill = Instance.new("TextButton")
	pill.AnchorPoint = Vector2.new(1, 0.5)
	pill.Position = UDim2.new(1, 0, 0.5, 0)
	pill.Size = UDim2.fromOffset(PILL_W, 16)
	pill.AutomaticSize = Enum.AutomaticSize.X
	pill.BackgroundColor3 = Theme.Elem
	pill.BorderSizePixel = 0
	pill.AutoButtonColor = false
	pill.Selectable = false
	Theme.label(pill, 14, Theme.Text)
	pill.Parent = row
	Instance.new("UICorner", pill).CornerRadius = Theme.Round
	Theme.border(pill, Theme.Border)
	local pillPad = Instance.new("UIPadding")
	pillPad.PaddingLeft = UDim.new(0, 6)
	pillPad.PaddingRight = UDim.new(0, 6)
	pillPad.Parent = pill

	local anchor = Instance.new("Frame")
	anchor.AnchorPoint = Vector2.new(1, 0)
	anchor.Position = UDim2.new(1, 0, 0, 0)
	anchor.Size = UDim2.fromOffset(110, 18)
	anchor.BackgroundTransparency = 1
	anchor.Active = false
	anchor.Parent = row
	local arrow = Instance.new("TextLabel")
	arrow.Visible = false
	arrow.Parent = anchor
	Theme.fitRow(row, label, 20, function()
		return math.max(PILL_W, pill.AbsoluteSize.X / math.max(WindowScale.Scale, 0.01)) + 6
	end, function(inline, h, cw)
		local top = math.max(18, h + 2)
		label.Size = UDim2.new(1, -20, 1, 0)
		if inline then
			hit.Size = UDim2.new(1, -cw, 0, 18)
			pill.AnchorPoint = Vector2.new(1, 0.5)
			pill.Position = UDim2.new(1, 0, 0, 9)
			anchor.Position = UDim2.new(1, 0, 0, 0)
			Theme.fitSize(row, 18)
		else
			hit.Size = UDim2.new(1, 0, 0, top)
			pill.AnchorPoint = Vector2.new(1, 0)
			pill.Position = UDim2.new(1, 0, 0, top + 2)
			anchor.Position = UDim2.new(1, 0, 0, top + 2)
			Theme.fitSize(row, top + 18)
		end
	end, { { pill, "AbsoluteSize" } })

	local state = { waiting = false, capturedAt = 0 }
	UILocks[row] = opts.lock
	if opts.showLocked then row:SetAttribute("ShowLocked", true) end
	local function render()
		local locked, lt = lockInfo(opts)
		updateUIVisibility(row, page)
		if locked and ActiveKeybind == state then
			state.waiting = false
			ActiveKeybind = nil
		end
		local on = Config[key] == true
		local dim = locked and (not page.hideLockedOptions or (opts and opts.showLocked))
		Theme.paintCheck(box, fill, on == true)
		label.TextColor3 = Theme.Text
		label.Text = text .. (dim and ("   " .. lt) or "")
		label.TextTransparency = dim and 0.5 or 0
		fill.BackgroundTransparency = dim and 0.6 or 0
		box.BackgroundTransparency = dim and 0.6 or 0
		local value = Config[bindKey]
		local name
		if state.conflict then
			name = "in use"
		elseif state.waiting then
			name = "..."
		elseif value == nil or value == Enum.KeyCode.Unknown then
			name = "-"
		elseif value == Enum.UserInputType.MouseButton1 then
			name = "LMB"
		elseif value == Enum.UserInputType.MouseButton3 then
			name = "MMB"
		else
			name = value.Name
			if #name == 1 then name = string.lower(name) end
		end
		pill.Text = name
		pill.TextColor3 = name == "-" and Theme.KeyEmpty or Theme.Text
		pill.TextTransparency = dim and 0.5 or 0
		pill.BackgroundColor3 = state.conflict and Theme.Off or state.waiting and Theme.Accent or Theme.Elem
		if state.conflict then label.Text = text .. "   (key used by " .. state.conflict .. ")" end
	end
	register(render, page)

	function state.cancel()
		state.waiting = false
		render()
	end
	function state.capture(input)
		if lockInfo(opts) then
			state.cancel()
			if ActiveKeybind == state then ActiveKeybind = nil end
			return
		end
		local inputType = input.UserInputType
		local wanted = (opts.mouse and MouseBindNames[inputType]) and inputType
			or (inputType == Enum.UserInputType.Keyboard and input.KeyCode ~= Enum.KeyCode.Backspace and input.KeyCode ~= Enum.KeyCode.Escape and input.KeyCode) or nil
		local who = wanted and Theme.keyConflict(bindKey, wanted)
		if who then
			Theme.keyRefuse(state, render, who)
			return
		end
		state.conflict = nil
		if opts.mouse and MouseBindNames[inputType] then
			Config[bindKey] = inputType
			state.waiting = false
			state.capturedAt = clock()
			ActiveKeybind = nil
			render()
			UIDirty = true
			return
		end
		if inputType ~= Enum.UserInputType.Keyboard then return end
		if input.KeyCode == Enum.KeyCode.Backspace then
			Config[bindKey] = Enum.KeyCode.Unknown
		elseif input.KeyCode ~= Enum.KeyCode.Escape then
			Config[bindKey] = input.KeyCode
		end
		state.waiting = false
		ActiveKeybind = nil
		render()
		UIDirty = true
	end

	hit.MouseButton1Click:Connect(function()
		if lockInfo(opts) then return end
		Config[key] = not Config[key]
		if opts.onChange then opts.onChange(Config[key]) end
		refreshAll()
	end)
	pill.MouseButton1Click:Connect(function()
		if lockInfo(opts) then return end
		if clock() - state.capturedAt < 0.25 then return end
		Theme.closeDD()
		if ActiveKeybind and ActiveKeybind ~= state then ActiveKeybind.cancel() end
		state.waiting = true
		ActiveKeybind = state
		render()
	end)
	Theme.rightClickOwners = Theme.rightClickOwners or {}
	table.insert(Theme.rightClickOwners, pill)
	pill.MouseButton2Click:Connect(function()
		if lockInfo(opts) or not modeKey then return end
		if ActiveKeybind == state then
			ActiveKeybind = nil
			state.cancel()
		end
		if Theme.dd and Theme.dd.field == anchor then Theme.closeDD(); return end
		Theme.openDD(anchor, arrow, modes, Config[modeKey], function(choice)
			if Config[modeKey] ~= choice then
				Config[modeKey] = choice
				if opts.onMode then opts.onMode(choice) end
			end
			refreshAll()
		end)
	end)
	opts.desc = (opts.desc and (opts.desc .. " ") or "")
		.. "Left click the key to change it; right click it to choose the activation mode"
		.. (modeKey and (" (" .. table.concat(modes, " / ") .. ").") or ".")
	addDesc(page, opts)
end

local function createTextBox(page, text, key, opts)
	table.insert(page.keys, key)
	local holder = Instance.new("Frame")
	holder.Size = UDim2.new(1, 0, 0, 18)
	holder.BackgroundTransparency = 1
	holder.LayoutOrder = nextOrder(page)
	holder.Parent = page.frame

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.5, 0, 1, 0)
	label.BackgroundTransparency = 1
	Theme.label(label, 15)
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.TextWrapped = false
	label.TextTruncate = Enum.TextTruncate.AtEnd
	label.Text = text
	label.Parent = holder

	local box = Instance.new("TextBox")
	box.Position = UDim2.fromScale(0.5, 0)
	box.Size = UDim2.fromScale(0.5, 1)
	box.BackgroundColor3 = Theme.Elem
	box.BorderSizePixel = 0
	Theme.label(box, 15)
	box.ClearTextOnFocus = false
	box.Parent = holder
	Instance.new("UICorner", box).CornerRadius = Theme.Corner
	Theme.border(box, Theme.Border)
	Theme.fitRow(holder, label, 0, function(width) return math.max(80, math.floor(width * 0.45)) end, function(inline, h, cw)
		box.AnchorPoint = Vector2.new(1, 0)
		if inline then
			label.Size = UDim2.new(1, -(cw + 8), 0, 18)
			box.Position = UDim2.new(1, 0, 0, 0)
			box.Size = UDim2.new(0, cw, 0, 18)
			Theme.fitSize(holder, 18)
		else
			label.Size = UDim2.new(1, 0, 0, h)
			box.Position = UDim2.new(1, 0, 0, h + 2)
			box.Size = UDim2.new(1, 0, 0, 18)
			Theme.fitSize(holder, h + 20)
		end
	end)

	register(function() box.Text = tostring(Config[key]) end, page)
	box.FocusLost:Connect(function()
		Config[key] = box.Text
		refreshAll()
	end)
	addDesc(page, opts)
end

local function createButton(page, text, color, fn)
	local btn = newButton(page)
	if color == Theme.Off then
		btn:SetAttribute("BaseStroke", "Off")
		btn.TextColor3 = Color3.fromRGB(235, 176, 180)
		local stroke = btn:FindFirstChildOfClass("UIStroke")
		if stroke then stroke.Color = Theme.Off end
	end
	btn.Text = text
	btn.MouseButton1Click:Connect(fn)
	return btn
end

function Theme.guide(item)
	if item:FindFirstChildWhichIsA("UIGridStyleLayout") or item:FindFirstChildWhichIsA("UIPadding") then return end
	local depth = (item:GetAttribute("Depth") or 0) + 1
	item:SetAttribute("Depth", depth)
	local size = item.Size
	item.Size = UDim2.new(size.X.Scale, size.X.Offset - 18, size.Y.Scale, size.Y.Offset)
	local x = -14 - 18 * (depth - 1)
	local g = Instance.new("Frame")
	g.Name = "Guide"
	g.BackgroundColor3 = Theme.Border
	g.BorderSizePixel = 0
	g.Active = false
	if item.AutomaticSize == Enum.AutomaticSize.None then
		g.Position = UDim2.new(0, x, 0, -5)
		g.Size = UDim2.new(0, 1, 1, 10)
	else
		g.Position = UDim2.new(0, x, 0, 0)
		g.Size = UDim2.new(0, 1, 1, 0)
	end
	g.Parent = item
	if depth == 1 and item.AutomaticSize == Enum.AutomaticSize.None then
		local tick = Instance.new("Frame")
		tick.Name = "GuideTick"
		tick.AnchorPoint = Vector2.new(0, 0.5)
		tick.Position = UDim2.new(0, -14, 0.5, 0)
		tick.Size = UDim2.fromOffset(7, 1)
		tick.BackgroundColor3 = Theme.Border
		tick.BorderSizePixel = 0
		tick.Active = false
		tick.Parent = item
		local band = Instance.new("Frame")
		band.Name = "SubBand"
		band.Position = UDim2.new(0, -7, 0, -1)
		band.Size = UDim2.new(0, 2, 1, 2)
		band.BackgroundColor3 = Theme.Accent
		band.BackgroundTransparency = 0.55
		band.BorderSizePixel = 0
		band.Active = false
		band.Parent = item
	end
end

function Theme.conditional(page, predicate, fn)
	local first = page.order
	page.btnRow = nil
	fn()
	page.btnRow = nil
	local last = page.order
	if last <= first then return end
	local items = {}
	local hasSection = false
	for _, child in ipairs(page.frame:GetChildren()) do
		if child:IsA("GuiObject") and child.LayoutOrder > first and child.LayoutOrder <= last then
			local conditions = UIConditions[child]
			if not conditions then
				conditions = {}
				UIConditions[child] = conditions
			end
			conditions[#conditions + 1] = predicate
			table.insert(items, child)
			if child:GetAttribute("Section") then hasSection = true end
		end
	end
	if not hasSection then
		for _, item in ipairs(items) do Theme.guide(item) end
	end
	register(function()
		for _, item in ipairs(items) do updateUIVisibility(item, page) end
	end, page)
end

local Visuals2D = {}
local WorldState = {}
local previousVisualOverlay = Gui:FindFirstChild("HydrogenVisuals2D")
if previousVisualOverlay then previousVisualOverlay:Destroy() end
Visuals2D.overlay = Instance.new("ScreenGui")
Visuals2D.overlay.Name = Theme.randomName()
Visuals2D.overlay:SetAttribute(Theme.instTag, Theme.runId)
Theme.overlayRef = Visuals2D.overlay
Visuals2D.overlay.ResetOnSpawn = false
Visuals2D.overlay.IgnoreGuiInset = true
Visuals2D.overlay.DisplayOrder = 80
Visuals2D.overlay.ZIndexBehavior = Enum.ZIndexBehavior.Global
Visuals2D.overlay.Parent = Gui

Visuals2D.root = Instance.new("Frame")
Visuals2D.root.Name = "OverlayRoot"
Visuals2D.root.Size = UDim2.fromScale(1, 1)
Visuals2D.root.BackgroundTransparency = 1
Visuals2D.root.BorderSizePixel = 0
Visuals2D.root.Parent = Visuals2D.overlay

Visuals2D.records = {}
Visuals2D.skeletonLinks = {

	{"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"},
	{"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"}, {"LeftLowerArm", "LeftHand"},
	{"UpperTorso", "RightUpperArm"}, {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"},
	{"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"}, {"LeftLowerLeg", "LeftFoot"},
	{"LowerTorso", "RightUpperLeg"}, {"RightUpperLeg", "RightLowerLeg"}, {"RightLowerLeg", "RightFoot"},

	{"Head", "Torso"}, {"Torso", "Left Arm"}, {"Torso", "Right Arm"},
	{"Torso", "Left Leg"}, {"Torso", "Right Leg"},
}
Visuals2D.bodyPartNames = {
	"Head", "UpperTorso", "LowerTorso", "HumanoidRootPart", "Torso",
	"LeftUpperArm", "LeftLowerArm", "LeftHand", "RightUpperArm", "RightLowerArm", "RightHand",
	"LeftUpperLeg", "LeftLowerLeg", "LeftFoot", "RightUpperLeg", "RightLowerLeg", "RightFoot",
	"Left Arm", "Right Arm", "Left Leg", "Right Leg",
}
Visuals2D.fontMap = {
	Tahoma = Enum.Font.Arial,
	Gotham = Enum.Font.Gotham, SourceSans = Enum.Font.SourceSans,
	Arial = Enum.Font.Arial, Code = Enum.Font.Code, Fantasy = Enum.Font.Fantasy,
}

function Visuals2D.makeOverlayLine(parent, name, color, zIndex)
	local line = Instance.new("Frame")
	line.Name = name
	line.AnchorPoint = Vector2.new(0.5, 0.5)
	line.Size = UDim2.fromOffset(0, 2)
	line.BackgroundColor3 = color or Color3.new(1, 1, 1)
	line.BorderSizePixel = 0
	line.Visible = false
	line.ZIndex = zIndex or 3
	line.Parent = parent
	return line
end

function Visuals2D.setOverlayLine(line, x1, y1, x2, y2, thickness, color, alpha)
	if not line or not line.Parent then return false end
	local dx, dy = x2 - x1, y2 - y1
	local length = math.sqrt(dx * dx + dy * dy)

	if length ~= length or length < 0.5 or length > 30000 then
		line.Visible = false
		return false
	end
	line.Position = UDim2.fromOffset((x1 + x2) * 0.5, (y1 + y2) * 0.5)
	line.Size = UDim2.fromOffset(length, math.max(1, thickness or 2))
	line.Rotation = math.deg(math.atan2(dy, dx))
	if color then line.BackgroundColor3 = color end
	if alpha ~= nil then line.BackgroundTransparency = 1 - math.clamp(alpha, 0, 1) end
	line.Visible = true
	return true
end

function Visuals2D.clipLine(x1, y1, x2, y2, w, h)
	local dx, dy = x2 - x1, y2 - y1
	local t0, t1 = 0, 1
	local p, q
	for i = 1, 4 do
		if i == 1 then p, q = -dx, x1
		elseif i == 2 then p, q = dx, w - x1
		elseif i == 3 then p, q = -dy, y1
		else p, q = dy, h - y1 end
		if p == 0 then
			if q < 0 then return nil end
		else
			local r = q / p
			if p < 0 then
				if r > t1 then return nil end
				if r > t0 then t0 = r end
			else
				if r < t0 then return nil end
				if r < t1 then t1 = r end
			end
		end
	end
	return x1 + t0 * dx, y1 + t0 * dy, x1 + t1 * dx, y1 + t1 * dy
end

function Visuals2D.drawLine(line, x1, y1, x2, y2, thickness, color, alpha, w, h)
	local cx1, cy1, cx2, cy2 = Visuals2D.clipLine(x1, y1, x2, y2, w, h)
	if not cx1 then
		line.Visible = false
		return false
	end
	return Visuals2D.setOverlayLine(line, cx1, cy1, cx2, cy2, thickness, color, alpha)
end

function Visuals2D.projectSegment(camera, camCF, a, b)
	local ca = camCF:PointToObjectSpace(a)
	local cb = camCF:PointToObjectSpace(b)
	local near = 0.1
	local da, db = -ca.Z, -cb.Z
	if da <= near and db <= near then return nil end
	if da <= near then
		ca = ca + (cb - ca) * ((near - da) / (db - da))
	elseif db <= near then
		cb = cb + (ca - cb) * ((near - db) / (da - db))
	end
	local pa = camera:WorldToViewportPoint(camCF:PointToWorldSpace(ca))
	local pb = camera:WorldToViewportPoint(camCF:PointToWorldSpace(cb))
	return pa.X, pa.Y, pb.X, pb.Y
end

Visuals2D.pb = {
	cam = {}, sx = {}, sy = {}, front = {},
	ex1 = {}, ey1 = {}, ex2 = {}, ey2 = {}, eok = {},
	minX = 0, minY = 0, maxX = 0, maxY = 0,
}
Visuals2D.cornerSigns = {
	{-1, -1, -1}, {1, -1, -1}, {1, 1, -1}, {-1, 1, -1},
	{-1, -1, 1}, {1, -1, 1}, {1, 1, 1}, {-1, 1, 1},
}
Visuals2D.boxEdges = {
	{1, 2}, {2, 3}, {3, 4}, {4, 1}, {5, 6}, {6, 7}, {7, 8}, {8, 5},
	{1, 5}, {2, 6}, {3, 7}, {4, 8},
}
Visuals2D.cornerSeg = { x1 = {}, y1 = {}, x2 = {}, y2 = {}, ok = {} }
Visuals2D.anchorTop = Vector2.new(0.5, 0)
Visuals2D.anchorBottom = Vector2.new(0.5, 1)

function Visuals2D.getBounds(model, fallbackPart)
	if model and model.Parent and model:IsA("Model") then
		local ok, cf, size = pcall(model.GetBoundingBox, model)
		if ok and cf and size and size.Magnitude > 0.01 then return cf, size end
	end
	if fallbackPart and fallbackPart.Parent then return fallbackPart.CFrame, fallbackPart.Size end
	return nil
end

Visuals2D.bboxInterval = 0.08
function Visuals2D.getBoundsCached(rec, model, part, now)
	local rel = rec.bbRel
	if rel and rec.bbModel == model and rec.bbPart == part and part and part.Parent
		and now - rec.bbTime < Visuals2D.bboxInterval then
		return part.CFrame * rel, rec.bbSize
	end
	local cf, size = Visuals2D.getBounds(model, part)
	if cf and part and part.Parent then
		rec.bbRel, rec.bbModel, rec.bbPart = part.CFrame:ToObjectSpace(cf), model, part
		rec.bbSize, rec.bbTime = size, now
	else
		rec.bbRel = nil
	end
	return cf, size
end

function Visuals2D.projectBox(camera, boxCF, boxSize)
	local pb = Visuals2D.pb
	local camCF = camera.CFrame
	local rel = camCF:ToObjectSpace(boxCF)
	pb.boxCF, pb.boxSize = boxCF, boxSize
	local hx, hy, hz = boxSize.X * 0.5, boxSize.Y * 0.5, boxSize.Z * 0.5
	local cam, sx, sy, front = pb.cam, pb.sx, pb.sy, pb.front
	local ex1, ey1, ex2, ey2, eok = pb.ex1, pb.ey1, pb.ex2, pb.ey2, pb.eok
	local signs, edges = Visuals2D.cornerSigns, Visuals2D.boxEdges
	local near = 0.1
	for i = 1, 8 do
		local s = signs[i]
		local p = rel * Vector3.new(s[1] * hx, s[2] * hy, s[3] * hz)
		cam[i] = p
		if -p.Z > near then
			front[i] = true
			local vp = camera:WorldToViewportPoint(camCF * p)
			sx[i], sy[i] = vp.X, vp.Y
		else
			front[i] = false
		end
	end

	local minX, minY, maxX, maxY = math.huge, math.huge, -math.huge, -math.huge
	local any = false
	for e = 1, 12 do
		local ia, ib = edges[e][1], edges[e][2]
		local fa, fb = front[ia], front[ib]
		local x1, y1, x2, y2
		if fa and fb then
			x1, y1, x2, y2 = sx[ia], sy[ia], sx[ib], sy[ib]
		elseif fa or fb then
			local ca, cb = cam[ia], cam[ib]
			local da, db = -ca.Z, -cb.Z
			if fa then
				local c = cb + (ca - cb) * ((near - db) / (da - db))
				local vp = camera:WorldToViewportPoint(camCF * c)
				x1, y1, x2, y2 = sx[ia], sy[ia], vp.X, vp.Y
			else
				local c = ca + (cb - ca) * ((near - da) / (db - da))
				local vp = camera:WorldToViewportPoint(camCF * c)
				x1, y1, x2, y2 = vp.X, vp.Y, sx[ib], sy[ib]
			end
		end
		if x1 then
			ex1[e], ey1[e], ex2[e], ey2[e], eok[e] = x1, y1, x2, y2, true
			if x1 < minX then minX = x1 end
			if x2 < minX then minX = x2 end
			if x1 > maxX then maxX = x1 end
			if x2 > maxX then maxX = x2 end
			if y1 < minY then minY = y1 end
			if y2 < minY then minY = y2 end
			if y1 > maxY then maxY = y1 end
			if y2 > maxY then maxY = y2 end
			any = true
		else
			eok[e] = false
		end
	end
	if not any or minX ~= minX or maxX ~= maxX or minY ~= minY or maxY ~= maxY then return false end

	minX, maxX = math.clamp(minX, -10000, 10000), math.clamp(maxX, -10000, 10000)
	minY, maxY = math.clamp(minY, -10000, 10000), math.clamp(maxY, -10000, 10000)
	if maxX - minX < 2 then
		local c = (minX + maxX) * 0.5
		minX, maxX = c - 1, c + 1
	end
	if maxY - minY < 4 then
		local c = (minY + maxY) * 0.5
		minY, maxY = c - 2, c + 2
	end
	pb.minX, pb.minY, pb.maxX, pb.maxY = minX, minY, maxX, maxY
	return true
end

function Visuals2D.getSet(rec, key, count, zIndex)
	local set = rec[key]
	if not set then
		set = {}
		for i = 1, count do
			set[i] = Visuals2D.makeOverlayLine(rec.root, key .. "_" .. i, Color3.new(1, 1, 1), zIndex)
		end
		rec[key] = set
	end
	return set
end

function Visuals2D.hideSet(set)
	if not set then return end
	for i = 1, #set do set[i].Visible = false end
end

function Visuals2D.hideBoxSets(rec, key)
	Visuals2D.hideSet(rec[key])
	Visuals2D.hideSet(rec[key .. "Back"])
	Visuals2D.hideSet(rec[key .. "Glow"])
end

function Visuals2D.distText(distance)
	if Config.VESPDistanceUnit == "Meters" then return string.format("%.0f m", distance * 0.28) end
	return string.format("%.0f studs", distance)
end

function Visuals2D.renderBoxLines(rec, key, count, ax1, ay1, ax2, ay2, aok, thickness, color, alpha, w, h)
	local main = rec[key]
	local back = Config.VESPOutline and Visuals2D.getSet(rec, key .. "Back", count, 3) or rec[key .. "Back"]
	local glow = Config.VESPGlow and Visuals2D.getSet(rec, key .. "Glow", count, 2) or rec[key .. "Glow"]
	local black = Config.VESPOutlineColor or Color3.new(0, 0, 0)
	local glowSize = Config.VESPGlowSize or 6
	local glowAlpha = (Config.VESPGlowIntensity or 22) / 100
	for i = 1, count do
		if aok[i] then
			local x1, y1, x2, y2 = ax1[i], ay1[i], ax2[i], ay2[i]
			Visuals2D.drawLine(main[i], x1, y1, x2, y2, thickness, color, alpha, w, h)
			if back then
				if Config.VESPOutline then
					Visuals2D.drawLine(back[i], x1, y1, x2, y2, thickness + 2, black, alpha, w, h)
				else
					back[i].Visible = false
				end
			end
			if glow then
				if Config.VESPGlow then
					Visuals2D.drawLine(glow[i], x1, y1, x2, y2, thickness + glowSize, color, alpha * glowAlpha, w, h)
				else
					glow[i].Visible = false
				end
			end
		else
			main[i].Visible = false
			if back then back[i].Visible = false end
			if glow then glow[i].Visible = false end
		end
	end
end

function Visuals2D.fillHost(rec)
	if rec.fillHost then return rec.fillHost end
	local vp = Visuals2D.fillVP
	if not vp or not vp.Parent then
		vp = Instance.new("ViewportFrame")
		vp.Name = "BoxFill3D"
		vp.Size = UDim2.fromScale(1, 1)
		vp.BackgroundTransparency = 1
		vp.BorderSizePixel = 0
		vp.Active = false
		vp.Ambient = Color3.fromRGB(200, 200, 200)
		vp.LightColor = Color3.fromRGB(130, 130, 130)
		vp.LightDirection = Vector3.new(-0.4, -1, -0.6)
		vp.ZIndex = 1
		vp.Parent = Visuals2D.root
		local cam = Instance.new("Camera")
		cam.Parent = vp
		vp.CurrentCamera = cam
		Visuals2D.fillVP, Visuals2D.fillCam = vp, cam
	end
	return vp
end

function Visuals2D.hideFill3D(rec)
	local part = rec.fillPart
	if part and rec.fillT ~= 1 then
		rec.fillT = 1
		part.Transparency = 1
	end
end

function Visuals2D.renderFill3D(rec, color, opacity)
	local pb = Visuals2D.pb
	local cf, size = pb.boxCF, pb.boxSize
	if not cf or not size then return false end
	local part = rec.fillPart
	if not part or not part.Parent then
		part = Instance.new("Part")
		part.Name = "Fill3D"
		part.Anchored = true
		part.CanCollide = false
		part.CanQuery = false
		part.CanTouch = false
		part.CastShadow = false
		part.Material = Enum.Material.SmoothPlastic
		part.TopSurface = Enum.SurfaceType.Smooth
		part.BottomSurface = Enum.SurfaceType.Smooth
		part.Transparency = 1
		part.Parent = Visuals2D.fillHost(rec)
		rec.fillPart, rec.fillT, rec.fillC, rec.fillS = part, 1, nil, nil
	end
	if rec.fillS ~= size then
		rec.fillS = size
		part.Size = size
	end
	part.CFrame = cf
	if rec.fillC ~= color then
		rec.fillC = color
		part.Color = color
	end
	local t = 1 - math.clamp(opacity, 0, 1)
	t = math.floor(t * 100 + 0.5) / 100
	if rec.fillT ~= t then
		rec.fillT = t
		part.Transparency = t
	end
	return true
end

function Visuals2D.chamsHost(rec)
	local h = rec.chams
	if h and h.vp.Parent then return h end
	local vp = Instance.new("ViewportFrame")
	vp.Size = UDim2.fromScale(1, 1)
	vp.BackgroundTransparency = 1
	vp.BorderSizePixel = 0
	vp.Active = false
	vp.Visible = false
	vp.ZIndex = 0
	local cam = Instance.new("Camera")
	cam.Parent = vp
	vp.CurrentCamera = cam
	vp.Parent = rec.root
	h = { vp = vp, cam = cam, parts = {}, clones = {}, char = nil, time = -1, shade = nil }
	rec.chams = h
	return h
end

function Visuals2D.hideChams(rec)
	local h = rec.chams
	if h and h.vp.Visible then h.vp.Visible = false end
	Visuals2D.hideChamsAdorn(rec)
end

function Visuals2D.chamsClone(p, vp, kind)
	if kind == "Mesh" then return H2D.lim.ghostClone(p, vp) end
	local c = Instance.new("Part")
	c.Anchored = true
	c.CanCollide = false
	c.CanQuery = false
	c.CanTouch = false
	c.CastShadow = false
	c.Material = Enum.Material.SmoothPlastic
	c.TopSurface = Enum.SurfaceType.Smooth
	c.BottomSurface = Enum.SurfaceType.Smooth
	c.Color = Color3.new(1, 1, 1)
	c.Size = p.Size
	if kind == "Convex" then
		local mesh = Instance.new("SpecialMesh")
		mesh.MeshType = Enum.MeshType.Sphere
		mesh.Parent = c
	end
	c.Parent = vp
	return c
end

function Visuals2D.chamsParts(char, rootPart, isBot)
	local list = {}
	if char:IsA("BasePart") then
		list[1] = char
	else
		local humanoid = char:FindFirstChildOfClass("Humanoid") ~= nil
		local reference = rootPart and rootPart.Size
		local scanned = 0
		for _, d in ipairs(char:GetDescendants()) do
			scanned += 1
			if scanned > 3000 or #list >= 120 then break end
			if d:IsA("BasePart") and d.Name ~= "HumanoidRootPart" and get3DTransparency(d) < 0.95
				and (humanoid or not isBot or A3DGroup.sizeWithin(d, reference)) then
				list[#list + 1] = d
			end
		end
		if #list == 0 and rootPart then list[1] = rootPart end
	end
	return list
end

function Visuals2D.chamsSync(h, char, rootPart, isBot, now, kind)
	if h.char == char and h.kind == kind and now - h.time < 0.5 then return end
	h.char, h.time = char, now
	local list = Visuals2D.chamsParts(char, rootPart, isBot)
	local parts, clones = h.parts, h.clones
	local same = #parts == #list and h.kind == kind
	if same then
		for i = 1, #list do
			if parts[i] ~= list[i] or not (clones[i] and clones[i].Parent) then same = false break end
		end
	end
	if same then return end
	for i = 1, #clones do
		if clones[i] then clones[i]:Destroy() end
	end
	table.clear(parts)
	table.clear(clones)
	for i = 1, #list do
		parts[i] = list[i]
		clones[i] = Visuals2D.chamsClone(list[i], h.vp, kind)
	end
	h.kind = kind
end

function Visuals2D.adornHost()
	local f = Visuals2D.adornFolder
	if f and f.Parent then return f end
	f = Instance.new("Folder")
	f.Name = Theme.randomName()
	f:SetAttribute(Theme.instTag, Theme.runId)
	f.Parent = Gui
	Visuals2D.adornFolder = f
	return f
end

function Visuals2D.hideChamsAdorn(rec)
	local a = rec.adorn
	if not a or not a.shown then return end
	a.shown = false
	if a.hl then a.hl.Enabled = false end
	for _, b in ipairs(a.boxes) do b.Visible = false end
end

function Visuals2D.sweepAdorn()
	local stamp = Visuals2D.adornStamp or 0
	for _, rec in pairs(Visuals2D.records) do
		local a = rec.adorn
		if a and a.shown and a.stamp ~= stamp then Visuals2D.hideChamsAdorn(rec) end
	end
	Visuals2D.adornStamp = stamp + 1
end

function Visuals2D.renderChamsAdorn(rec, char, rootPart, color, opacity, now, isBot, kind)
	local a = rec.adorn
	if not a or not a.folder.Parent then
		local folder = Instance.new("Folder")
		folder.Name = Theme.randomName()
		folder.Parent = Visuals2D.adornHost()
		a = { folder = folder, boxes = {}, time = -1 }
		rec.adorn = a
	end
	a.stamp = Visuals2D.adornStamp or 0
	if a.kind ~= kind then
		a.kind, a.time, a.color = kind, -1, nil
		if a.hl then a.hl:Destroy() a.hl = nil end
		for _, b in ipairs(a.boxes) do b:Destroy() end
		table.clear(a.boxes)
	end
	local fill = math.floor((1 - math.clamp(opacity, 0, 1)) * 100 + 0.5) / 100
	local shaded = Config.VESPChamsMode == "Shaded"
	local edge = shaded and color:Lerp(Color3.new(0, 0, 0), 0.55) or color
	if kind == "Highlight" then
		local hl = a.hl
		if not hl or not hl.Parent then
			hl = Instance.new("Highlight")
			hl.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
			hl.Parent = a.folder
			a.hl, a.color = hl, nil
		end
		if hl.Adornee ~= char then hl.Adornee = char end
		if a.color ~= color or a.fill ~= fill or a.shade ~= shaded or not a.shown then
			a.color, a.fill, a.shade = color, fill, shaded
			hl.FillColor = color
			hl.FillTransparency = fill
			hl.OutlineColor = edge
			hl.OutlineTransparency = shaded and 0 or 1
		end
		if not hl.Enabled then hl.Enabled = true end
		a.shown = true
		return
	end
	if a.char ~= char or now - a.time >= 0.5 then
		a.char, a.time = char, now
		local list = Visuals2D.chamsParts(char, rootPart, isBot)
		local boxes = a.boxes
		for i = math.max(#list, #boxes), 1, -1 do
			local p, b = list[i], boxes[i]
			if p then
				if not b or not b.Parent then
					b = Instance.new("SelectionBox")
					b.LineThickness = 0.02
					b.Parent = a.folder
					boxes[i] = b
					a.color = nil
				end
				if b.Adornee ~= p then b.Adornee = p end
			elseif b then
				b:Destroy()
				boxes[i] = nil
			end
		end
	end
	if a.color ~= color or a.fill ~= fill or a.shade ~= shaded or not a.shown then
		a.color, a.fill, a.shade = color, fill, shaded
		for _, b in ipairs(a.boxes) do
			b.Color3 = edge
			b.SurfaceColor3 = color
			b.SurfaceTransparency = fill
			b.Transparency = shaded and 0 or fill
			b.Visible = true
		end
	end
	a.shown = true
end

function Visuals2D.renderChams(rec, char, rootPart, camera, color, opacity, now, isBot)
	if not char or not char.Parent then
		Visuals2D.hideChams(rec)
		return
	end
	local kind = Config.VESPChamsType or "Mesh"
	local preview = Visuals2D.preview ~= nil and Visuals2D.preview.rec == rec
	if kind == "Highlight" or kind == "Engine" then
		if preview then
			kind = kind == "Highlight" and "Mesh" or "Cube"
		else
			local hc = rec.chams
			if hc and hc.vp.Visible then hc.vp.Visible = false end
			Visuals2D.renderChamsAdorn(rec, char, rootPart, color, opacity, now, isBot, kind)
			return
		end
	end
	Visuals2D.hideChamsAdorn(rec)
	local h = Visuals2D.chamsHost(rec)
	Visuals2D.chamsSync(h, char, rootPart, isBot, now, kind)
	local parts, clones = h.parts, h.clones
	for i = 1, #parts do
		local p, c = parts[i], clones[i]
		if p.Parent then
			c.CFrame = p.CFrame
			if c.Size ~= p.Size then c.Size = p.Size end
			if c.Transparency ~= 0 then c.Transparency = 0 end
		elseif c.Transparency ~= 1 then
			c.Transparency = 1
		end
	end
	local vp, cam = h.vp, h.cam
	local shaded = Config.VESPChamsMode == "Shaded"
	if h.shade ~= shaded then
		h.shade = shaded
		if shaded then
			vp.Ambient = Color3.fromRGB(140, 140, 140)
			vp.LightColor = Color3.new(1, 1, 1)
			vp.LightDirection = Vector3.new(-0.4, -1, -0.6)
		else
			vp.Ambient = Color3.new(1, 1, 1)
			vp.LightColor = Color3.new(0, 0, 0)
		end
	end
	cam.CFrame = camera.CFrame
	if cam.FieldOfView ~= camera.FieldOfView then cam.FieldOfView = camera.FieldOfView end
	vp.ImageColor3 = color
	vp.ImageTransparency = 1 - math.clamp(opacity, 0, 1)
	if not vp.Visible then vp.Visible = true end
end

function Visuals2D.newVisualRecord(player, parent)
	local root = Instance.new("Frame")
	root.Name = "Player2D_" .. tostring(player.UserId)
	root.Size = UDim2.fromScale(1, 1)
	root.BackgroundTransparency = 1
	root.BorderSizePixel = 0
	root.Visible = false
	root.Parent = parent or Visuals2D.root

	local arrowRoot = Instance.new("Frame")
	arrowRoot.Name = "Arrow2D_" .. tostring(player.UserId)
	arrowRoot.Size = UDim2.fromScale(1, 1)
	arrowRoot.BackgroundTransparency = 1
	arrowRoot.BorderSizePixel = 0
	arrowRoot.Parent = parent or Visuals2D.root

	local fill = Instance.new("Frame")
	fill.Name = "BoxFill2D"
	fill.BackgroundColor3 = Color3.new(1, 1, 1)
	fill.BackgroundTransparency = 0.82
	fill.BorderSizePixel = 0
	fill.Visible = false
	fill.ZIndex = 1
	fill.Parent = root

	local box = Instance.new("Frame")
	box.Name = "Box2D"
	box.BackgroundTransparency = 1
	box.BorderSizePixel = 0
	box.Visible = false
	box.ZIndex = 4
	box.Parent = root
	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 1.5
	stroke.Color = Color3.new(1, 1, 1)
	stroke.Parent = box

	local boxOutline = Instance.new("Frame")
	boxOutline.Name = "BoxOutlineOuter2D"
	boxOutline.BackgroundTransparency = 1
	boxOutline.BorderSizePixel = 0
	boxOutline.Visible = false
	boxOutline.ZIndex = 3
	boxOutline.Parent = root
	local outlineStroke = Instance.new("UIStroke")
	outlineStroke.Thickness = 1.5
	outlineStroke.Color = Color3.new(0, 0, 0)
	outlineStroke.Parent = boxOutline
	local boxInner = Instance.new("Frame")
	boxInner.Name = "BoxOutlineInner2D"
	boxInner.BackgroundTransparency = 1
	boxInner.BorderSizePixel = 0
	boxInner.Visible = false
	boxInner.ZIndex = 3
	boxInner.Parent = root
	local innerStroke = Instance.new("UIStroke")
	innerStroke.Thickness = 1.5
	innerStroke.Color = Color3.new(0, 0, 0)
	innerStroke.Parent = boxInner

	local cornerLines = {}
	for i = 1, 8 do cornerLines[i] = Visuals2D.makeOverlayLine(root, "Corner_" .. i, Color3.new(1, 1, 1), 4) end
	local box3DLines = {}
	for i = 1, 12 do box3DLines[i] = Visuals2D.makeOverlayLine(root, "Box3D_Edge_" .. i, Color3.new(1, 1, 1), 4) end

	local boxGlow = Instance.new("Frame")
	boxGlow.Name = "BoxGlow2D"
	boxGlow.BackgroundTransparency = 1
	boxGlow.BorderSizePixel = 0
	boxGlow.Visible = false
	boxGlow.ZIndex = 2
	boxGlow.Parent = root
	local glowStroke = Instance.new("UIStroke")
	glowStroke.Thickness = 6
	glowStroke.Transparency = 0.78
	glowStroke.Color = Color3.new(1, 1, 1)
	glowStroke.Parent = boxGlow

	local nameBack = Instance.new("Frame")
	nameBack.Name = "NameBackground2D"
	nameBack.AnchorPoint = Vector2.new(0.5, 1)
	nameBack.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
	nameBack.BackgroundTransparency = 0.25
	nameBack.BorderSizePixel = 0
	nameBack.Visible = false
	nameBack.ZIndex = 4
	nameBack.Parent = root

	local infoBack = Instance.new("Frame")
	infoBack.Name = "InfoBackground2D"
	infoBack.AnchorPoint = Vector2.new(0.5, 1)
	infoBack.BackgroundColor3 = Color3.fromRGB(8, 8, 10)
	infoBack.BackgroundTransparency = 0.25
	infoBack.BorderSizePixel = 0
	infoBack.Visible = false
	infoBack.ZIndex = 4
	infoBack.Parent = root

	local name = Instance.new("TextLabel")
	name.Name = "Name2D"
	name.BackgroundTransparency = 1
	name.Size = UDim2.fromOffset(180, 16)
	name.AnchorPoint = Vector2.new(0.5, 1)
	name.Text = ""
	name.TextSize = 13
	name.TextStrokeTransparency = 0.25
	name.TextColor3 = Color3.new(1, 1, 1)
	name.Font = Enum.Font.Arial
	name.Visible = false
	name.ZIndex = 6
	name.Parent = root
	local nameGradient = Instance.new("UIGradient")
	nameGradient.Parent = name

	local info = Instance.new("TextLabel")
	info.Name = "Info2D"
	info.BackgroundTransparency = 1
	info.Size = UDim2.fromOffset(180, 14)
	info.AnchorPoint = Vector2.new(0.5, 1)
	info.Text = ""
	info.TextSize = 12
	info.TextStrokeTransparency = 0.25
	info.TextColor3 = Color3.new(1, 1, 1)
	info.Font = Enum.Font.Arial
	info.Visible = false
	info.ZIndex = 6
	info.Parent = root
	local infoGradient = Instance.new("UIGradient")
	infoGradient.Parent = info

	local healthBack = Instance.new("Frame")
	healthBack.Name = "HealthBack2D"
	healthBack.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
	healthBack.BorderSizePixel = 0
	healthBack.Visible = false
	healthBack.ZIndex = 3
	healthBack.Parent = root
	local healthStroke = Instance.new("UIStroke")
	healthStroke.Thickness = 1
	healthStroke.Color = Color3.new(0, 0, 0)
	healthStroke.Parent = healthBack
	local healthFill = Instance.new("Frame")
	healthFill.Name = "HealthFill2D"
	healthFill.AnchorPoint = Vector2.new(0, 1)
	healthFill.Position = UDim2.fromScale(0, 1)
	healthFill.Size = UDim2.fromScale(1, 1)
	healthFill.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
	healthFill.BorderSizePixel = 0
	healthFill.ZIndex = 4
	healthFill.Parent = healthBack

	local healthText = Instance.new("TextLabel")
	healthText.Name = "HealthText2D"
	healthText.BackgroundTransparency = 1
	healthText.Size = UDim2.fromOffset(50, 14)
	healthText.TextSize = 11
	healthText.TextColor3 = Color3.new(1, 1, 1)
	healthText.TextStrokeTransparency = 0.25
	healthText.TextXAlignment = Enum.TextXAlignment.Left
	healthText.Font = Enum.Font.Arial
	healthText.Visible = false
	healthText.ZIndex = 5
	healthText.Parent = root

	local headDot = Instance.new("Frame")
	headDot.Name = "HeadDot2D"
	headDot.AnchorPoint = Vector2.new(0.5, 0.5)
	headDot.Size = UDim2.fromOffset(6, 6)
	headDot.BackgroundColor3 = Color3.new(1, 1, 1)
	headDot.BorderSizePixel = 0
	headDot.Visible = false
	headDot.ZIndex = 6
	headDot.Parent = root
	Instance.new("UICorner", headDot).CornerRadius = UDim.new(1, 0)
	local headStroke = Instance.new("UIStroke")
	headStroke.Thickness = 2
	headStroke.Color = Color3.new(1, 1, 1)
	headStroke.Transparency = 0.25
	headStroke.Parent = headDot

	local picture = Instance.new("ImageLabel")
	picture.Name = "Profile2D"
	picture.Size = UDim2.fromOffset(18, 18)
	picture.BackgroundTransparency = 1
	picture.Visible = false
	picture.ZIndex = 6
	picture.Parent = root
	Instance.new("UICorner", picture).CornerRadius = UDim.new(1, 0)

	local tracer = Visuals2D.makeOverlayLine(root, "Tracer2D", Color3.new(1, 1, 1), 5)
	local snapline = Visuals2D.makeOverlayLine(root, "Snapline2D", Color3.new(1, 1, 1), 5)
	local skeleton = {}
	for i = 1, #Visuals2D.skeletonLinks do
		skeleton[i] = Visuals2D.makeOverlayLine(root, "Skeleton2D_" .. i, Color3.new(1, 1, 1), 5)
	end

	local arrow = Instance.new("TextLabel")
	arrow.Name = "OOFArrow2D"
	arrow.BackgroundTransparency = 1
	arrow.Size = UDim2.fromOffset(24, 24)
	arrow.AnchorPoint = Vector2.new(0.5, 0.5)
	arrow.Text = "▲"
	arrow.TextSize = 18
	arrow.TextColor3 = Color3.new(1, 1, 1)
	arrow.TextStrokeTransparency = 0.2
	arrow.Font = Enum.Font.GothamBold
	arrow.Visible = false
	arrow.ZIndex = 7
	arrow.Parent = arrowRoot

	local rec = {
		player = player, root = root, arrowRoot = arrowRoot, fill = fill, box = box, stroke = stroke,
		boxOutline = boxOutline, boxInner = boxInner, cornerLines = cornerLines,
		name = name, nameBack = nameBack, nameGradient = nameGradient,
		info = info, infoBack = infoBack, infoGradient = infoGradient,
		boxGlow = boxGlow, glowStroke = glowStroke, box3DLines = box3DLines,
		healthBack = healthBack, healthFill = healthFill, healthText = healthText,
		headDot = headDot, headStroke = headStroke, picture = picture, tracer = tracer, snapline = snapline,
		skeleton = skeleton, arrow = arrow, character = nil, humanoid = nil, rootPart = nil,
		head = nil, bodyParts = {}, thumbnailLoaded = false, humCheck = 0,
	}
	return rec
end

Visuals2D.bots = {}
Visuals2D.botSeen = {}
Visuals2D.modelCount = {}
Visuals2D.entities = {}
Visuals2D.botUid = 0
Visuals2D.botList = {}
Visuals2D.botNext = 0
Visuals2D.botCount = -1
Visuals2D.botSig = nil
Visuals2D.botInterval = 0.2
Visuals2D.noHumanoid = { Health = 1, MaxHealth = 1, HipHeight = 0 }

function Visuals2D.collectEntities()
	local list = Visuals2D.entities
	table.clear(list)
	local n = 0
	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer or Config.VESPSelf then
			n += 1
			list[n] = player
		end
	end

	local seen = Visuals2D.botSeen
	local botList = Visuals2D.botList
	local botsOn = Config.VESPBots and A3DGroup.count > 0
	local rebuilt = false
	if not botsOn then
		if next(seen) ~= nil or botList[1] ~= nil then
			table.clear(seen)
			table.clear(botList)
		end
		Visuals2D.botNext = 0
		rebuilt = true
	else
		local nowT = clock()
		if nowT >= Visuals2D.botNext or Visuals2D.botCount ~= A3DGroup.count
			or Visuals2D.botSig ~= A3DGroup.activeSignature then
			Visuals2D.botNext = nowT + Visuals2D.botInterval
			Visuals2D.botCount = A3DGroup.count
			Visuals2D.botSig = A3DGroup.activeSignature
			rebuilt = true
			table.clear(seen)
			table.clear(botList)
			local counts = Visuals2D.modelCount
			table.clear(counts)
			local localChar = LocalPlayer.Character
			local parts = A3DGroup.list
			local total = A3DGroup.count

			for i = 1, total do
				local part = parts[i]
				if part and part.Parent then
					local model = A3DGroup.nearestModel(part)
					if model then counts[model] = (counts[model] or 0) + 1 end
				end
			end
			for i = 1, total do
				local part = parts[i]
				if part and part.Parent and part:IsDescendantOf(workspace)
					and not (localChar and part:IsDescendantOf(localChar))
					and A3DGroup.scnAllows(part) then
					local model = A3DGroup.nearestModel(part)
					if model and Players:GetPlayerFromCharacter(model) then
						model = false
					elseif model and counts[model] > 1 then
						model = nil
					end
					if model ~= false then
						local key = model or part
						if not seen[key] then
							seen[key] = true
							local proxy = Visuals2D.bots[key]
							if not proxy then
								Visuals2D.botUid += 1
								local label = model and model.Name or part.Name
								proxy = {
									IsBot = true, UserId = -Visuals2D.botUid, Name = label, DisplayName = label,
									Team = nil, Character = key, Model = model, Key = key,
								}
								Visuals2D.bots[key] = proxy
							end
							proxy.Part = part
							botList[#botList + 1] = proxy
						end
					end
				end
			end
		end
	end
	for i = 1, #botList do
		n += 1
		list[n] = botList[i]
	end

	if rebuilt then
		for key, proxy in pairs(Visuals2D.bots) do
			if not seen[key] then
				Visuals2D.clearVisualRecord(proxy)
				Visuals2D.bots[key] = nil
			end
		end
	end
	return list
end

function Visuals2D.clearVisualRecord(player)
	local rec = Visuals2D.records[player]
	if not rec then return end
	if rec.root then rec.root:Destroy() end
	if rec.arrowRoot then rec.arrowRoot:Destroy() end
	if rec.fillPart then rec.fillPart:Destroy() end
	if rec.adorn then rec.adorn.folder:Destroy() end
	Visuals2D.records[player] = nil
end

function Visuals2D.getVisualRecord(player)
	local rec = Visuals2D.records[player]
	if not rec then
		rec = Visuals2D.newVisualRecord(player)
		Visuals2D.records[player] = rec
	end
	local character = player.Character
	if rec.character ~= character then
		rec.character = character
		rec.humanoid = character and character:FindFirstChildOfClass("Humanoid") or nil
		rec.head = character and character:FindFirstChild("Head") or nil
		rec.rootPart = nil
		rec.humCheck = 0
		table.clear(rec.bodyParts)
		if character then
			for i = 1, #Visuals2D.bodyPartNames do
				local part = character:FindFirstChild(Visuals2D.bodyPartNames[i])
				if part and part:IsA("BasePart") then rec.bodyParts[Visuals2D.bodyPartNames[i]] = part end
			end
		end
	end

	if Config.VESPSkeleton and rec.character and clock() - (rec.skelCheck or 0) > 0.5 then
		rec.skelCheck = clock()
		for i = 1, #Visuals2D.bodyPartNames do
			local partName = Visuals2D.bodyPartNames[i]
			local cachedPart = rec.bodyParts[partName]
			if not cachedPart or not cachedPart.Parent then
				local part = rec.character:FindFirstChild(partName)
				if part and part:IsA("BasePart") then rec.bodyParts[partName] = part else rec.bodyParts[partName] = nil end
			end
		end
	end

	if Config.VESPProfilePicture and not rec.thumbnailLoaded and not (typeof(player) == "table" and player.IsBot) then
		rec.thumbnailLoaded = true
		task.spawn(function()
			local ok, image = pcall(function()
				return Players:GetUserThumbnailAsync(player.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
			end)
			if ok and rec.picture and rec.picture.Parent then rec.picture.Image = image end
		end)
	end
	return rec
end

Visuals2D.crosshair = Instance.new("Frame")
Visuals2D.crosshair.Name = "Crosshair2D"
Visuals2D.crosshair.Size = UDim2.fromScale(1, 1)
Visuals2D.crosshair.BackgroundTransparency = 1
Visuals2D.crosshair.BorderSizePixel = 0
Visuals2D.crosshair.Active = false
Visuals2D.crosshair.Visible = false
Visuals2D.crosshair.Parent = Visuals2D.root
Visuals2D.crosshairLines = {}
Visuals2D.crosshairOutlines = {}
for i = 1, 8 do
	Visuals2D.crosshairLines[i] = Visuals2D.makeOverlayLine(Visuals2D.crosshair, "CrosshairLine_" .. i, Color3.new(1, 1, 1), 8)
	Visuals2D.crosshairOutlines[i] = Visuals2D.makeOverlayLine(Visuals2D.crosshair, "CrosshairOutline_" .. i, Color3.new(0, 0, 0), 7)
end
Visuals2D.visibilityParams = RaycastParams.new()
Visuals2D.visibilityParams.FilterType = Enum.RaycastFilterType.Exclude
Visuals2D.visibilityParams.IgnoreWater = true
Visuals2D.crosshairDot = Instance.new("Frame")
Visuals2D.crosshairDot.Name = "CrosshairDot"
Visuals2D.crosshairDot.AnchorPoint = Vector2.new(0.5, 0.5)
Visuals2D.crosshairDot.Size = UDim2.fromOffset(2, 2)
Visuals2D.crosshairDot.BackgroundColor3 = Color3.new(1, 1, 1)
Visuals2D.crosshairDot.BorderSizePixel = 0
Visuals2D.crosshairDot.Visible = false
Visuals2D.crosshairDot.ZIndex = 9
Visuals2D.crosshairDot.Parent = Visuals2D.crosshair
Instance.new("UICorner", Visuals2D.crosshairDot).CornerRadius = UDim.new(1, 0)
Visuals2D.crosshairDotStroke = Instance.new("UIStroke")
Visuals2D.crosshairDotStroke.Color = Color3.new(0, 0, 0)
Visuals2D.crosshairDotStroke.Thickness = 1
Visuals2D.crosshairDotStroke.Enabled = false
Visuals2D.crosshairDotStroke.Parent = Visuals2D.crosshairDot

Visuals2D.S = {
	w = 0, h = 0, cx = 0, cy = 0, time = 0, pxPerStud = 800,
	bestPlayer = nil, bestDist = math.huge, bestRange = math.huge, bestX = 0, bestY = 0,
	filterChar = nil, hidden = false,
}

Visuals2D.targetHud = Instance.new("TextLabel")
Visuals2D.targetHud.Name = "TargetHUD2D"
Visuals2D.targetHud.AnchorPoint = Vector2.new(0.5, 1)
Visuals2D.targetHud.Position = UDim2.new(0.5, 0, 1, -42)
Visuals2D.targetHud.Size = UDim2.fromOffset(260, 32)
Visuals2D.targetHud.BackgroundColor3 = Color3.fromRGB(15, 15, 18)
Visuals2D.targetHud.BackgroundTransparency = 0.18
Visuals2D.targetHud.BorderSizePixel = 0
Visuals2D.targetHud.TextColor3 = Color3.new(1, 1, 1)
Visuals2D.targetHud.TextSize = 13
Visuals2D.targetHud.Font = Enum.Font.Arial
Visuals2D.targetHud.Visible = false
Visuals2D.targetHud.ZIndex = 20
Visuals2D.targetHud.Parent = Visuals2D.root
Theme.border(Visuals2D.targetHud, Theme.Border)

Visuals2D.waypointMarker = Instance.new("Frame")
Visuals2D.waypointMarker.Name = "WaypointMarker2D"
Visuals2D.waypointMarker.AnchorPoint = Vector2.new(0.5, 0.5)
Visuals2D.waypointMarker.Size = UDim2.fromOffset(10, 10)
Visuals2D.waypointMarker.BackgroundColor3 = Color3.fromRGB(255, 210, 60)
Visuals2D.waypointMarker.BorderSizePixel = 0
Visuals2D.waypointMarker.Visible = false
Visuals2D.waypointMarker.ZIndex = 30
Visuals2D.waypointMarker.Parent = Visuals2D.root
Instance.new("UICorner", Visuals2D.waypointMarker).CornerRadius = UDim.new(1, 0)
Visuals2D.waypointLabel = Instance.new("TextLabel")
Visuals2D.waypointLabel.Name = "WaypointLabel2D"
Visuals2D.waypointLabel.AnchorPoint = Vector2.new(0.5, 1)
Visuals2D.waypointLabel.Position = UDim2.new(0.5, 0, 0, -5)
Visuals2D.waypointLabel.Size = UDim2.fromOffset(180, 16)
Visuals2D.waypointLabel.BackgroundTransparency = 1
Visuals2D.waypointLabel.TextColor3 = Color3.fromRGB(255, 220, 80)
Visuals2D.waypointLabel.TextStrokeTransparency = 0.2
Visuals2D.waypointLabel.TextSize = 12
Visuals2D.waypointLabel.Font = Enum.Font.Arial
Visuals2D.waypointLabel.Parent = Visuals2D.waypointMarker

WorldState.waypoints = {}
WorldState.waypointOptions = { "No Saved Waypoints" }

function Visuals2D.updateWaypointMarker(camera)
	local waypoint = WorldState.waypoints[Config.WWaypointSelected]
	Visuals2D.waypointMarker.Visible = Config.WWaypointVisualize and waypoint ~= nil
	if waypoint then
		local point, onScreen = camera:WorldToViewportPoint(waypoint.CFrame.Position)
		Visuals2D.waypointMarker.Visible = Config.WWaypointVisualize and point.Z > 0 and onScreen
		if Visuals2D.waypointMarker.Visible then
			Visuals2D.waypointMarker.Position = UDim2.fromOffset(point.X, point.Y)
			Visuals2D.waypointMarker.BackgroundColor3 = Config.WWaypointColor
			Visuals2D.waypointMarker.BackgroundTransparency = 1 - (Config.WWaypointColorAlpha or 100) / 100
			local label = Config.WWaypointSelected
			if Config.WWaypointDistance then
				local root = WorldState.localRootPart()
				local origin = root and root.Position or camera.CFrame.Position
				label = label .. "  " .. Visuals2D.distText((waypoint.CFrame.Position - origin).Magnitude)
			end
			if Visuals2D.waypointLabel.Text ~= label then Visuals2D.waypointLabel.Text = label end
		end
	end
end

Visuals2D.neutralSeq = ColorSequence.new(Color3.new(1, 1, 1))

Visuals2D.wallIgnore = {}
function Visuals2D.hasLineOfSight(camera, targetPart, targetModel, params, head)
	if not targetPart or not targetPart.Parent then return false end
	local origin = camera.CFrame.Position
	local ignore = Visuals2D.wallIgnore
	local localChar = Visuals2D.S.filterChar
	for i = 1, 2 do
		local part = i == 1 and targetPart or head
		if part and part.Parent then
			local direction = part.Position - origin
			if direction.Magnitude <= 0.01 then return true end
			table.clear(ignore)
			if localChar then ignore[1] = localChar end
			params.FilterDescendantsInstances = ignore
			for _ = 1, 10 do
				local result = workspace:Raycast(origin, direction, params)
				if not result then return true end
				local hit = result.Instance
				if hit == part or hit == targetPart then return true end
				if targetModel and targetModel:IsA("Model") and hit:IsDescendantOf(targetModel)
					and (targetModel:FindFirstChildOfClass("Humanoid") or A3DGroup.unitModel(part) == targetModel) then
					return true
				end
				if (hit:IsA("BasePart") and hit.Transparency >= 0.95) or A3DGroup.isTargetBody(hit, part) then
					ignore[#ignore + 1] = hit
					params.FilterDescendantsInstances = ignore
				else
					break
				end
			end
		end
	end
	return false
end

function Visuals2D.wallClear(rec, camera, part, model, head, now)
	if rec.wallT and rec.wallPart == part and now - rec.wallT < 0.05 then return rec.wallOk end
	rec.wallT, rec.wallPart = now, part
	rec.wallOk = Visuals2D.hasLineOfSight(camera, part, model, Visuals2D.visibilityParams, head)
	return rec.wallOk
end

function Visuals2D.originPoint(origin, S)
	if origin == "Top" then return S.cx, 0 end
	if origin == "Center" then return S.cx, S.cy end
	if origin == "Mouse" then
		if S.preview then return S.cx, S.cy end
		return frameCursor()
	end
	return S.cx, S.h
end

function Visuals2D.setSeg(cs, i, x1, y1, x2, y2)
	cs.x1[i], cs.y1[i], cs.x2[i], cs.y2[i], cs.ok[i] = x1, y1, x2, y2, true
end

function Visuals2D.styleLabel(rec, tag, label, grad, color, transparency, font, stroke, useGradient)
	local cache = rec[tag]
	if not cache then
		cache = {}
		rec[tag] = cache
	end
	if cache.tr ~= transparency then cache.tr = transparency; label.TextTransparency = transparency end
	if cache.font ~= font then cache.font = font; label.Font = font end
	if cache.stroke ~= stroke then cache.stroke = stroke; label.TextStrokeTransparency = stroke end
	if cache.color ~= color or cache.grad ~= useGradient then
		cache.color, cache.grad = color, useGradient
		if useGradient then
			label.TextColor3 = Color3.new(1, 1, 1)
			grad.Rotation = 90
			grad.Color = ColorSequence.new(color, Color3.new(1, 1, 1))
		else
			label.TextColor3 = color
			grad.Color = Visuals2D.neutralSeq
		end
	end
end

function Visuals2D.updateArrow(rec, camera, rootPart, S, show)
	local arrow = rec.arrow
	if not (show and Config.VESPOOFArrow and rootPart) then
		arrow.Visible = false
		return
	end
	local p = camera.CFrame:PointToObjectSpace(rootPart.Position)
	local dirX, dirY = p.X, -p.Y
	local magnitude = math.sqrt(dirX * dirX + dirY * dirY)
	if magnitude < 0.001 then dirX, dirY, magnitude = 0, -1, 1 end
	dirX, dirY = dirX / magnitude, dirY / magnitude
	local margin = math.max(18, Config.VESPOOFArrowSize + 6)
	local limitX = math.max(10, S.w * 0.5 - margin)
	local limitY = math.max(10, S.h * 0.5 - margin)
	local edgeDistance = math.min(
		math.abs(dirX) > 0.001 and limitX / math.abs(dirX) or math.huge,
		math.abs(dirY) > 0.001 and limitY / math.abs(dirY) or math.huge)
	local radius = Config.VESPOOFArrowRadius
	local travel = radius > 0 and math.min(radius, edgeDistance) or edgeDistance
	arrow.Position = UDim2.fromOffset(S.cx + dirX * travel, S.cy + dirY * travel)
	arrow.Rotation = math.deg(math.atan2(dirY, dirX)) + 90
	arrow.TextSize = Config.VESPOOFArrowSize
	arrow.TextColor3 = Config.VESPOOFArrowColor
	local alpha = (Config.VESPOOFArrowColorAlpha or 100) / 100
	if Config.VESPOOFArrowPulse then alpha *= 0.4 + 0.6 * (math.sin(S.time * 4) * 0.5 + 0.5) end
	arrow.TextTransparency = 1 - alpha
	arrow.Visible = true
	local label = rec.arrowText
	if Config.VESPOOFArrowDistance then
		if not label then
			label = Instance.new("TextLabel")
			label.Name = "OOFDistance2D"
			label.BackgroundTransparency = 1
			label.AnchorPoint = Vector2.new(0.5, 0.5)
			label.Size = UDim2.fromOffset(80, 14)
			label.TextSize = 12
			label.Font = Enum.Font.GothamBold
			label.TextStrokeTransparency = 0.3
			label.ZIndex = 7
			label.Visible = false
			label.Parent = rec.arrowRoot
			rec.arrowText = label
			arrow:GetPropertyChangedSignal("Visible"):Connect(function()
				if not arrow.Visible then label.Visible = false end
			end)
		end
		local back = Config.VESPOOFArrowSize * 0.75 + 10
		label.Position = UDim2.fromOffset(S.cx + dirX * (travel - back), S.cy + dirY * (travel - back))
		label.Text = Visuals2D.distText((rootPart.Position - camera.CFrame.Position).Magnitude)
		label.TextColor3 = Config.VESPOOFArrowColor
		label.TextTransparency = 1 - alpha
		label.Visible = true
	elseif label and label.Visible then
		label.Visible = false
	end
end

function Visuals2D.drawEntity(player, camera, S)
	local isSelf = player == LocalPlayer
	local rec = Visuals2D.getVisualRecord(player)
	local char = rec.character
	local hum = rec.humanoid
	local isBot = typeof(player) == "table" and player.IsBot == true
	local now = S.time

	if char and char.Parent and char:IsA("Model") and (not hum or not hum.Parent) and now - rec.humCheck > 1 then
		rec.humCheck = now
		hum = char:FindFirstChildOfClass("Humanoid")
		rec.humanoid = hum
	end
	local realHumanoid = hum ~= nil
	local rootPart
	if isBot then
		rootPart = player.Part
		if not hum then hum = Visuals2D.noHumanoid end
	else
		rootPart = rec.rootPart
		if not rootPart or not rootPart.Parent then
			rootPart = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChild("UpperTorso")
				or char:FindFirstChild("Torso") or char.PrimaryPart) or nil
			rec.rootPart = rootPart
		end
	end

	local valid = char ~= nil and char.Parent ~= nil and hum ~= nil and hum.Health > 0
		and rootPart ~= nil and rootPart.Parent ~= nil and (S.preview or rootPart:IsDescendantOf(workspace))
	if valid and Config.VESPTeamCheck and not isSelf and not isBot and LocalPlayer.Team ~= nil
		and player.Team == LocalPlayer.Team then
		valid = false
	end

	local pb = Visuals2D.pb
	local distance, rootScreen = 0, nil
	local minX, minY, maxX, maxY = 0, 0, 0, 0
	local onScreen = false
	if valid then
		distance = (rootPart.Position - camera.CFrame.Position).Magnitude
		if Config.VESPRenderDistance > 0 and distance > Config.VESPRenderDistance and not S.preview then
			valid = false
		else
			rootScreen = camera:WorldToViewportPoint(rootPart.Position)
			local boxCF, boxSize = Visuals2D.getBoundsCached(rec, char, rootPart, now)
			if boxCF then

				if Config.VESPBoxSizing == "Compact" and realHumanoid and char:IsA("Model") then
					local height = boxSize.Y
					boxSize = Vector3.new(math.min(boxSize.X, height * 0.45), height, math.min(boxSize.Z, height * 0.32))
				end
				if Visuals2D.projectBox(camera, boxCF, boxSize) then
					minX, minY, maxX, maxY = pb.minX, pb.minY, pb.maxX, pb.maxY
					onScreen = maxX >= 0 and minX <= S.w and maxY >= 0 and minY <= S.h
				end
			end
		end
	end

	local visible = valid and onScreen
	local wallBlocked = false
	if visible and Config.VESPVisibleCheck and not isSelf and not S.preview then
		local head = rec.head
		if head and not head.Parent then head = nil end
		if not Visuals2D.wallClear(rec, camera, rootPart, char, head, now) then
			if Config.VESPWallMode == "Tint" then
				wallBlocked = true
			else
				visible = false
			end
		end
	end

	if not visible then
		rec.root.Visible = false
		Visuals2D.hideFill3D(rec)
		Visuals2D.hideChams(rec)
		Visuals2D.updateArrow(rec, camera, rootPart, S, valid and not onScreen)
		return
	end
	rec.arrow.Visible = false
	rec.root.Visible = true

	local boxColor, nameColor = Config.VESPBoxColor, Config.VESPNameColor
	if Config.VESPTeamBasedColor and not isBot and player.Team then
		boxColor = player.Team.TeamColor.Color
		nameColor = boxColor
	end
	if wallBlocked then
		boxColor = Config.VESPWallColor
		nameColor = boxColor
	end
	local tinted = wallBlocked or (Config.VESPTeamBasedColor and not isBot and player.Team ~= nil)
	local boxWidth, boxHeight = maxX - minX, maxY - minY
	local chams = Config.VESPChams == true
	local boxOn = Config.VESPBox == true
	local boxType = Config.VESPBoxType
	local lineColor = boxColor
	local lineAlpha = (Config.VESPBoxColorAlpha or 100) / 100
	local thickness = math.clamp(Config.VESPOutlineThickness, 1, 8)
	local outline = Config.VESPOutline == true
	local glow = Config.VESPGlow == true

	local is2D = boxOn and boxType == "2D"
	rec.box.Visible = is2D
	rec.boxOutline.Visible = is2D and outline
	rec.boxInner.Visible = is2D and outline and boxWidth > 8 and boxHeight > 8
	rec.boxGlow.Visible = is2D and glow
	if is2D then
		rec.box.Position = UDim2.fromOffset(minX, minY)
		rec.box.Size = UDim2.fromOffset(boxWidth, boxHeight)
		rec.stroke.Color = lineColor
		rec.stroke.Thickness = thickness
		rec.stroke.Transparency = 1 - lineAlpha
		if outline then
			local outlineColor = Config.VESPOutlineColor
			if rec.outlineColor ~= outlineColor then
				rec.outlineColor = outlineColor
				local outer = rec.boxOutline:FindFirstChildOfClass("UIStroke")
				local inner = rec.boxInner:FindFirstChildOfClass("UIStroke")
				if outer then outer.Color = outlineColor end
				if inner then inner.Color = outlineColor end
			end
			rec.boxOutline.Position = UDim2.fromOffset(minX - thickness, minY - thickness)
			rec.boxOutline.Size = UDim2.fromOffset(boxWidth + thickness * 2, boxHeight + thickness * 2)
			rec.boxInner.Position = UDim2.fromOffset(minX + 1.5, minY + 1.5)
			rec.boxInner.Size = UDim2.fromOffset(math.max(1, boxWidth - 3), math.max(1, boxHeight - 3))
		end
		if glow then
			rec.boxGlow.Position = UDim2.fromOffset(minX - thickness, minY - thickness)
			rec.boxGlow.Size = UDim2.fromOffset(boxWidth + thickness * 2, boxHeight + thickness * 2)
			rec.glowStroke.Color = lineColor
			rec.glowStroke.Thickness = Config.VESPGlowSize or 6
			rec.glowStroke.Transparency = 1 - (Config.VESPGlowIntensity or 22) / 100 * lineAlpha
		end
	end

	if boxOn and boxType == "Corner" then
		local cs = Visuals2D.cornerSeg
		local cl = math.max(4, math.min(boxWidth, boxHeight) * (Config.VESPCornerLength or 22) / 100)
		Visuals2D.setSeg(cs, 1, minX, minY, minX + cl, minY)
		Visuals2D.setSeg(cs, 2, minX, minY, minX, minY + cl)
		Visuals2D.setSeg(cs, 3, maxX - cl, minY, maxX, minY)
		Visuals2D.setSeg(cs, 4, maxX, minY, maxX, minY + cl)
		Visuals2D.setSeg(cs, 5, minX, maxY, minX + cl, maxY)
		Visuals2D.setSeg(cs, 6, minX, maxY - cl, minX, maxY)
		Visuals2D.setSeg(cs, 7, maxX - cl, maxY, maxX, maxY)
		Visuals2D.setSeg(cs, 8, maxX, maxY - cl, maxX, maxY)
		Visuals2D.renderBoxLines(rec, "cornerLines", 8, cs.x1, cs.y1, cs.x2, cs.y2, cs.ok,
			thickness, lineColor, lineAlpha, S.w, S.h)
	else
		Visuals2D.hideBoxSets(rec, "cornerLines")
	end

	if boxOn and boxType == "3D" then
		Visuals2D.renderBoxLines(rec, "box3DLines", 12, pb.ex1, pb.ey1, pb.ex2, pb.ey2, pb.eok,
			thickness, lineColor, lineAlpha, S.w, S.h)
	else
		Visuals2D.hideBoxSets(rec, "box3DLines")
	end

	if chams then
		local chamsAlpha = (Config.VESPChamsColorAlpha or 100) / 100
		local chamsOpacity = (Config.VESPChamsOpacity or 60) / 100
		if Config.VESPChamsRendering == "Pulse" then
			chamsOpacity *= 0.55 + 0.45 * (math.sin(S.time * (Config.VESPChamsPulseSpeed or 3)) * 0.5 + 0.5)
		end
		Visuals2D.renderChams(rec, char, rootPart, camera, wallBlocked and boxColor or Config.VESPChamsColor,
			chamsOpacity * chamsAlpha, now, isBot)
	else
		Visuals2D.hideChams(rec)
	end

	local fillOn = Config.VESPFillBox == true and Config.VESPBox == true
	local fillColor = wallBlocked and boxColor or Config.VESPFillColor
	local colorAlpha = (Config.VESPFillColorAlpha or 100) / 100
	local pulseFill = false
	local drewFill3D = false
	if fillOn and boxType == "3D" then

		local opacity = 0.35
		drewFill3D = Visuals2D.renderFill3D(rec, fillColor, opacity * colorAlpha)
	end
	if not drewFill3D then Visuals2D.hideFill3D(rec) end
	local flatFill = fillOn and not drewFill3D
	rec.fill.Visible = flatFill
	if flatFill then
		rec.fill.Position = UDim2.fromOffset(minX, minY)
		rec.fill.Size = UDim2.fromOffset(boxWidth, boxHeight)
		rec.fill.BackgroundColor3 = fillColor
		local baseTransparency = 0.86
		rec.fill.BackgroundTransparency = 1 - (1 - baseTransparency) * colorAlpha
		local fillGradient = rec.fillGradient
		if Config.VESPFillGradient then
			if not fillGradient then
				fillGradient = Instance.new("UIGradient")
				fillGradient.Rotation = 90
				fillGradient.Transparency = NumberSequence.new(0, 1)
				fillGradient.Parent = rec.fill
				rec.fillGradient = fillGradient
			end
			if not fillGradient.Enabled then fillGradient.Enabled = true end
		elseif fillGradient and fillGradient.Enabled then
			fillGradient.Enabled = false
		end
		if pulseFill then
			local pulse = 0.68 + (math.sin(S.time * 3) + 1) * 0.08
			rec.fill.BackgroundTransparency = 1 - (1 - pulse) * colorAlpha
		end
	end

	local font = Visuals2D.fontMap[Config.VESPFont] or Enum.Font.Arial
	local strokeT = Config.VESPTextOutline and 0.15 or 1
	local textT = 1 - (Config.VESPNameColorAlpha or 100) / 100
	local above = Config.VESPTextPos ~= "Below Box" and Config.VESPTextPos ~= "Below Name"
	local anchor = above and Visuals2D.anchorBottom or Visuals2D.anchorTop
	local step = above and -1 or 1
	local cx = (minX + maxX) * 0.5
	local y = above and (minY - 3) or (maxY + 3)
	local gradient = Config.VESPTextGradient == true
	local background = Config.VESPTextBackground == true
	local textSize = math.clamp(Config.VESPTextSize or 13, 8, 24)
	if rec.textSize ~= textSize then
		rec.textSize = textSize
		rec.name.TextSize = textSize
		rec.info.TextSize = math.max(8, textSize - 1)
	end
	local nameH, infoH = textSize + 3, textSize + 1
	local pad = (is2D and (thickness + (outline and 2 or 0)) or 2) + 3
	local hpSide = Config.VESPHealthBarSide or "Left"
	local hpWidth = math.clamp(Config.VESPHealthBarWidth or 3, 1, 10)
	if Config.VESPHealthBar == true and realHumanoid
		and ((above and hpSide == "Top") or (not above and hpSide == "Bottom")) then
		y += (hpWidth + pad) * step
	end

	local showName = Config.VESPName == true
	rec.name.Visible = showName
	rec.nameBack.Visible = showName and background
	if showName then
		local nameText = player.Name
		if not isBot then
			if Config.VESPNameType == "Display Name" then
				nameText = player.DisplayName
			elseif Config.VESPNameType == "Both" then
				nameText = player.DisplayName .. " (@" .. player.Name .. ")"
			end
			if Config.VESPShowTeamFlag and player.Team then
				nameText = nameText .. "  [" .. player.Team.Name .. "]"
			end
		end
		if Config.VESPNameCase == "Upper" then
			nameText = string.upper(nameText)
		elseif Config.VESPNameCase == "Lower" then
			nameText = string.lower(nameText)
		end
		if rec.name.Text ~= nameText then rec.name.Text = nameText end
		Visuals2D.styleLabel(rec, "nameStyle", rec.name, rec.nameGradient, nameColor, textT, font, strokeT, gradient)
		local width = math.max(24, rec.name.TextBounds.X + 8)
		rec.name.AnchorPoint = anchor
		rec.name.Position = UDim2.fromOffset(cx, y)
		rec.name.Size = UDim2.fromOffset(width, nameH)
		if background then
			rec.nameBack.AnchorPoint = anchor
			rec.nameBack.Position = rec.name.Position
			rec.nameBack.Size = rec.name.Size
		end
		y += nameH * step
	end

	local infoText = ""
	if Config.VESPDistance then infoText = Visuals2D.distText(distance) end
	if Config.VESPEquippedItem and char:IsA("Model") then
		local tool = char:FindFirstChildOfClass("Tool")
		local toolName = tool and tool.Name or "None"
		infoText = infoText ~= "" and (infoText .. " | " .. toolName) or toolName
	end
	if Config.VESPShowTeamFlag and not showName and not isBot and player.Team then
		local flag = "[" .. player.Team.Name .. "]"
		infoText = infoText ~= "" and (infoText .. " | " .. flag) or flag
	end
	local showInfo = infoText ~= ""
	rec.info.Visible = showInfo
	rec.infoBack.Visible = showInfo and background
	if showInfo then
		if rec.info.Text ~= infoText then rec.info.Text = infoText end
		Visuals2D.styleLabel(rec, "infoStyle", rec.info, rec.infoGradient, tinted and nameColor or Config.VESPInfoColor,
			1 - (Config.VESPInfoColorAlpha or 100) / 100, font, strokeT, gradient)
		local width = math.max(24, rec.info.TextBounds.X + 8)
		rec.info.AnchorPoint = anchor
		rec.info.Position = UDim2.fromOffset(cx, y)
		rec.info.Size = UDim2.fromOffset(width, infoH)
		if background then
			rec.infoBack.AnchorPoint = anchor
			rec.infoBack.Position = rec.info.Position
			rec.infoBack.Size = rec.info.Size
		end
	end

	local healthRatio = math.clamp(hum.Health / math.max(1, hum.MaxHealth), 0, 1)
	if healthRatio ~= healthRatio then healthRatio = 1 end
	local barOn = Config.VESPHealthBar == true and realHumanoid
	local textOn = Config.VESPHealthText == true and realHumanoid
	local hpColor = Config.VESPHealthColor
	if Config.VESPHealthBased then
		hpColor = (Config.VESPHealthLowColor or Color3.fromRGB(255, 40, 40)):Lerp(Config.VESPHealthColor, healthRatio)
	end
	local hpTransparency = 1 - (Config.VESPHealthColorAlpha or 100) / 100
	local horizontal = hpSide == "Top" or hpSide == "Bottom"
	rec.healthBack.Visible = barOn
	if barOn then
		if hpSide == "Right" then
			rec.healthBack.Position = UDim2.fromOffset(maxX + pad, minY)
			rec.healthBack.Size = UDim2.fromOffset(hpWidth, boxHeight)
		elseif horizontal then
			rec.healthBack.Position = UDim2.fromOffset(minX, hpSide == "Top" and (minY - pad - hpWidth) or (maxY + pad))
			rec.healthBack.Size = UDim2.fromOffset(boxWidth, hpWidth)
		else
			rec.healthBack.Position = UDim2.fromOffset(minX - pad - hpWidth, minY)
			rec.healthBack.Size = UDim2.fromOffset(hpWidth, boxHeight)
		end
		local hpFill = rec.healthFill
		if rec.hpHorizontal ~= horizontal then
			rec.hpHorizontal = horizontal
			hpFill.AnchorPoint = horizontal and Vector2.new(0, 0) or Vector2.new(0, 1)
			hpFill.Position = horizontal and UDim2.fromScale(0, 0) or UDim2.fromScale(0, 1)
		end
		hpFill.Size = horizontal and UDim2.new(healthRatio, 0, 1, 0) or UDim2.new(1, 0, healthRatio, 0)
		hpFill.BackgroundColor3 = hpColor
		hpFill.BackgroundTransparency = hpTransparency
	end
	rec.healthText.Visible = textOn
	if textOn then
		local format = Config.VESPHealthTextFormat
		local hpText
		if format == "Percent" then
			hpText = string.format("%.0f%%", healthRatio * 100)
		elseif format == "Current" then
			hpText = string.format("%.0f", hum.Health)
		else
			hpText = string.format("%.0f/%.0f", hum.Health, hum.MaxHealth)
		end
		rec.healthText.Text = hpText
		rec.healthText.Position = UDim2.fromOffset(maxX + pad + ((barOn and hpSide == "Right") and (hpWidth + 3) or 0), minY)
		rec.healthText.TextColor3 = hpColor
		rec.healthText.TextTransparency = hpTransparency
	end

	local head = rec.head
	if not head or not head.Parent then
		head = char:IsA("Model") and char:FindFirstChild("Head") or nil
		rec.head = head
	end
	local dotShown = false
	if Config.VESPHeadDot and head and head.Parent then
		local hp = camera:WorldToViewportPoint(head.Position)
		if hp.Z > 0 then
			dotShown = true
			local d = math.clamp(head.Size.Y * S.pxPerStud / hp.Z * 0.3, 4, 14) * (Config.VESPHeadDotSize or 100) / 100
			local dotColor = tinted and boxColor or (Config.VESPHeadDotColor or boxColor)
			local dotAlpha = (Config.VESPHeadDotColorAlpha or 100) / 100
			local filled = Config.VESPHeadDotFilled ~= false
			local dotGlow = Config.VESPHeadDotGlow == true
			rec.headDot.Position = UDim2.fromOffset(hp.X, hp.Y)
			rec.headDot.Size = UDim2.fromOffset(d, d)
			rec.headDot.BackgroundColor3 = dotColor
			rec.headDot.BackgroundTransparency = filled and (1 - dotAlpha) or 1
			rec.headStroke.Color = (dotGlow or not filled) and dotColor or Color3.new(0, 0, 0)
			rec.headStroke.Thickness = dotGlow and 4 or (filled and 1 or 1.5)
			rec.headStroke.Transparency = dotGlow and (1 - 0.9 * dotAlpha) or (filled and 0.75 or (1 - dotAlpha))
		end
	end
	rec.headDot.Visible = dotShown

	local pictureOn = Config.VESPProfilePicture == true and not isBot
	rec.picture.Visible = pictureOn
	if pictureOn then
		rec.picture.Position = UDim2.fromOffset(minX - pad - ((barOn and hpSide == "Left") and (hpWidth + 3) or 0) - 18, minY)
	end

	local snapDrawn = false
	if Config.VESPSnaplines then
		local ox, oy = Visuals2D.originPoint(Config.VESPSnaplineOrigin, S)

		local snapY = Config.VESPSnaplineOrigin == "Top" and minY or maxY
		snapDrawn = Visuals2D.drawLine(rec.snapline, ox, oy, cx, snapY, Config.VESPSnaplineThickness,
			wallBlocked and Config.VESPWallColor or Config.VESPSnaplineColor, (Config.VESPSnaplineColorAlpha or 100) / 100, S.w, S.h)
	end
	if not snapDrawn then rec.snapline.Visible = false end

	local tracerDrawn = false
	if Config.VESPTracer then
		local ox, oy = Visuals2D.originPoint(Config.VESPTracerOrigin, S)
		local tx, ty = cx, (minY + maxY) * 0.5
		local tracerTarget = Config.VESPTracerTarget
		if tracerTarget == "Feet" then
			tx, ty = cx, maxY
		elseif tracerTarget == "Head" and head and head.Parent then
			local hp = camera:WorldToViewportPoint(head.Position)
			if hp.Z > 0 then tx, ty = hp.X, hp.Y end
		elseif rootScreen and rootScreen.Z > 0 then
			tx, ty = rootScreen.X, rootScreen.Y
		end
		tracerDrawn = Visuals2D.drawLine(rec.tracer, ox, oy, tx, ty, Config.VESPTracerThickness,
			wallBlocked and Config.VESPWallColor or Config.VESPTracerColor, (Config.VESPTracerColorAlpha or 100) / 100, S.w, S.h)
	end
	if not tracerDrawn then rec.tracer.Visible = false end

	local skeletonOn = Config.VESPSkeleton == true
	local links = Visuals2D.skeletonLinks
	local camCF = camera.CFrame
	local skeletonThickness = Config.VESPSkeletonThickness or 1.5
	local skeletonAlpha = (Config.VESPSkeletonColorAlpha or 100) / 100
	local skeletonOutline = skeletonOn and Config.VESPSkeletonOutline == true
	local skeletonBack = skeletonOutline and Visuals2D.getSet(rec, "skeletonBack", #links, 4) or rec.skeletonBack
	local skeletonColor = wallBlocked and Config.VESPWallColor or Config.VESPSkeletonColor
	local outlineColor = Config.VESPOutlineColor or Color3.new(0, 0, 0)
	for i = 1, #links do
		local line = rec.skeleton[i]
		local drawn = false
		local backDrawn = false
		if skeletonOn then
			local a, b = rec.bodyParts[links[i][1]], rec.bodyParts[links[i][2]]
			if a and b and a.Parent and b.Parent then
				local x1, y1, x2, y2 = Visuals2D.projectSegment(camera, camCF, a.Position, b.Position)
				if x1 then
					drawn = Visuals2D.drawLine(line, x1, y1, x2, y2, skeletonThickness, skeletonColor, skeletonAlpha, S.w, S.h)
					if drawn and skeletonOutline and skeletonBack then
						backDrawn = Visuals2D.drawLine(skeletonBack[i], x1, y1, x2, y2, skeletonThickness + 2, outlineColor, skeletonAlpha, S.w, S.h)
					end
				end
			end
		end
		if not drawn then line.Visible = false end
		if skeletonBack and not backDrawn then skeletonBack[i].Visible = false end
	end

	if not isSelf and rootScreen and rootScreen.Z > 0 then
		local dx, dy = rootScreen.X - S.cx, rootScreen.Y - S.cy
		local score = dx * dx + dy * dy
		if score < S.bestDist then
			S.bestDist, S.bestPlayer, S.bestRange = score, player, distance
			S.bestX, S.bestY = rootScreen.X, rootScreen.Y
			S.bestHealth = realHumanoid and hum.Health or nil
		end
	end
end

function Visuals2D.drawCrosshair(S)
	local x, y = S.cx, S.cy
	local mode = Config.VESPCrosshairPosition
	if mode == nil then mode = Config.VESPCrosshairFollowTarget and "Follow Target" or "Screen Center" end
	if mode == "Cursor" then
		x, y = frameCursor()
	elseif mode == "Follow Target" and S.bestPlayer then
		x, y = S.bestX, S.bestY
	end
	x, y = math.floor(x + 0.5), math.floor(y + 0.5)

	local style = Config.VESPCrosshairStyle
	local count = style == "Dot" and 0 or (Config.VESPCrosshairSegments >= 8 and 8 or 4)
	local gap = style == "Cross" and 0 or Config.VESPCrosshairGap
	local length = Config.VESPCrosshairSize
	local thickness = Config.VESPCrosshairThickness
	local outlineThickness = Config.VESPCrosshairOutline and Config.VESPCrosshairOutlineThickness or 0
	local color = Config.VESPCrosshairColor
	local alpha = (Config.VESPCrosshairColorAlpha or 100) / 100
	local rotation = ((Config.VESPCrosshairRotation or 0) + (Config.VESPCrosshairSpin or 0) * S.time) % 360

	local sig = Visuals2D.crossSig
	if not sig then sig = {}; Visuals2D.crossSig = sig end
	local dotOn = (Config.VESPCrosshairCenterDot or style == "Dot") and true or false
	if sig.x == x and sig.y == y and sig.style == style and sig.count == count and sig.gap == gap
		and sig.length == length and sig.thickness == thickness and sig.outline == outlineThickness
		and sig.color == color and sig.alpha == alpha and sig.dot == dotOn and sig.rot == rotation then
		return
	end
	sig.rot = rotation
	sig.x, sig.y, sig.style, sig.count, sig.gap = x, y, style, count, gap
	sig.length, sig.thickness, sig.outline, sig.color, sig.alpha, sig.dot =
		length, thickness, outlineThickness, color, alpha, dotOn

	local black = Color3.new(0, 0, 0)
	local lines, outlines = Visuals2D.crosshairLines, Visuals2D.crosshairOutlines
	for i = 1, 8 do
		local mainLine, outlineLine = lines[i], outlines[i]
		if i <= count then
			local angle = math.rad((i - 1) * (360 / count) + rotation)
			local ux, uy = math.cos(angle), math.sin(angle)
			local x1, y1 = x + ux * gap, y + uy * gap
			local x2, y2 = x + ux * (gap + length), y + uy * (gap + length)
			if outlineThickness > 0 then
				Visuals2D.setOverlayLine(outlineLine, x1 - ux * outlineThickness, y1 - uy * outlineThickness,
					x2 + ux * outlineThickness, y2 + uy * outlineThickness,
					thickness + outlineThickness * 2, black, alpha)
			else
				outlineLine.Visible = false
			end
			Visuals2D.setOverlayLine(mainLine, x1, y1, x2, y2, thickness, color, alpha)
		else
			mainLine.Visible = false
			outlineLine.Visible = false
		end
	end

	local dot = Visuals2D.crosshairDot
	local showDot = Config.VESPCrosshairCenterDot or style == "Dot"
	local dotSize = math.max(2, thickness + (style == "Dot" and 2 or 0))
	dot.Size = UDim2.fromOffset(dotSize, dotSize)
	dot.Position = UDim2.fromOffset(x, y)
	dot.BackgroundColor3 = color
	dot.BackgroundTransparency = 1 - alpha
	Visuals2D.crosshairDotStroke.Enabled = outlineThickness > 0
	Visuals2D.crosshairDotStroke.Thickness = math.max(1, outlineThickness)
	dot.Visible = showDot and true or false
end

function Visuals2D.hideAllRecords(S)
	if S.hidden then return end
	S.hidden = true
	local previewRec = Visuals2D.preview and Visuals2D.preview.rec
	for _, rec in pairs(Visuals2D.records) do
		if rec ~= previewRec then
			rec.root.Visible = false
			rec.arrow.Visible = false
			Visuals2D.hideFill3D(rec)
		end
	end
	Visuals2D.targetHud.Visible = false
end

function Visuals2D.updateEntities(camera, S)
	S.hidden = false
	S.bestPlayer, S.bestDist, S.bestRange, S.bestHealth = nil, math.huge, math.huge, nil
	S.bestX, S.bestY = S.cx, S.cy

	local localCharacter = LocalPlayer.Character
	if S.filterChar ~= localCharacter then
		S.filterChar = localCharacter
		Visuals2D.visibilityParams.FilterDescendantsInstances = localCharacter and { localCharacter } or {}
	end

	local list = Visuals2D.collectEntities()

	local pass = (Visuals2D.pass or 0) + 1
	Visuals2D.pass = pass
	for i = 1, #list do
		local player = list[i]
		local listedRec = Visuals2D.records[player]
		if listedRec then listedRec.pass = pass end
		if player ~= LocalPlayer or Config.VESPSelf then

			local ok, err = pcall(Visuals2D.drawEntity, player, camera, S)
			if not ok then
				local rec = Visuals2D.records[player]
				if rec then
					rec.root.Visible = false
					rec.arrow.Visible = false
					Visuals2D.hideFill3D(rec)
				end
				if not Visuals2D.warned then
					Visuals2D.warned = true
					warn("[Logic Visuals] ESP error: " .. tostring(err))
				end
			end
		else
			local rec = Visuals2D.records[player]
			if rec then
				rec.root.Visible = false
				rec.arrow.Visible = false
				Visuals2D.hideFill3D(rec)
			end
		end
		local drawnRec = Visuals2D.records[player]
		if drawnRec then drawnRec.pass = pass end
	end
	local previewRec = Visuals2D.preview and Visuals2D.preview.rec
	for _, rec in pairs(Visuals2D.records) do
		if rec.pass ~= pass and rec ~= previewRec then
			rec.root.Visible = false
			rec.arrow.Visible = false
			Visuals2D.hideFill3D(rec)
		end
	end

	local hud = Visuals2D.targetHud
	local best = S.bestPlayer
	local showHud = Config.VESTargetHud == true and best ~= nil
	hud.Visible = showHud
	if showHud then
		local display = best.DisplayName or best.Name
		local parts = { display }
		if Config.VESPHudUsername ~= false and display ~= best.Name then parts[#parts + 1] = "@" .. best.Name end
		if Config.VESPHudDistance ~= false then parts[#parts + 1] = Visuals2D.distText(S.bestRange) end
		if Config.VESPHudHealth ~= false and S.bestHealth then parts[#parts + 1] = string.format("%.0f HP", S.bestHealth) end
		local text = "  " .. table.concat(parts, "  |  ") .. "  "
		if hud.Text ~= text then hud.Text = text end
		local top = Config.VESPHudPosition == "Top"
		if Visuals2D.hudTop ~= top then
			Visuals2D.hudTop = top
			hud.AnchorPoint = top and Vector2.new(0.5, 0) or Vector2.new(0.5, 1)
			hud.Position = top and UDim2.new(0.5, 0, 0, 42) or UDim2.new(0.5, 0, 1, -42)
		end
		local width = math.max(160, hud.TextBounds.X + 16)
		if hud.Size.X.Offset ~= width then hud.Size = UDim2.fromOffset(width, 32) end
	end
end

Visuals2D.radar = {
	map = {}, wanted = {}, sizeOf = {}, parts = {}, exclude = {}, blips = {}, ctx = {},
	mapNext = 0, stamp = 0, compassNames = { "N", "NE", "E", "SE", "S", "SW", "W", "NW" },
	detail = { Low = 150, Medium = 400, High = 900 },
}

function Visuals2D.radarText(parent, size, z, anchor)
	local t = Instance.new("TextLabel")
	t.BackgroundTransparency = 1
	t.AnchorPoint = anchor or Vector2.new(0.5, 0.5)
	t.Size = UDim2.fromOffset(60, size + 6)
	Theme.label(t, size + 2, Theme.Text)
	t.TextStrokeTransparency = 0.4
	t.ZIndex = z
	t.Parent = parent
	return t
end

function Visuals2D.radarBuild()
	local R = Visuals2D.radar
	if R.frame and R.frame.Parent then return R end
	local frame = Instance.new("Frame")
	frame.Name = "Radar"
	frame.BackgroundColor3 = Theme.Well
	frame.BorderSizePixel = 0
	frame.Active = true
	frame.ClipsDescendants = true
	frame.ZIndex = 40
	frame.Visible = false
	frame.Parent = Visuals2D.root
	R.frame = frame
	R.corner = Instance.new("UICorner")
	R.corner.Parent = frame
	R.stroke = Instance.new("UIStroke")
	R.stroke.Thickness = 1
	R.stroke.Color = Theme.Window
	R.stroke.Parent = frame
	Theme.uiRoots[frame] = true

	local vp = Instance.new("ViewportFrame")
	vp.BackgroundTransparency = 1
	vp.BorderSizePixel = 0
	vp.ZIndex = 41
	vp.Active = true
	vp.LightDirection = Vector3.new(-0.4, -1, -0.3)
	vp.Parent = frame
	local cam = Instance.new("Camera")
	cam.FieldOfView = 40
	cam.Parent = vp
	vp.CurrentCamera = cam
	R.vp, R.cam = vp, cam

	R.cone = {}
	for i = 1, 2 do
		local wedge = Instance.new("WedgePart")
		wedge.Anchored = true
		wedge.CanCollide = false
		wedge.CanQuery = false
		wedge.CanTouch = false
		wedge.CastShadow = false
		wedge.Material = Enum.Material.SmoothPlastic
		wedge.Color = Color3.new(1, 1, 1)
		wedge.Transparency = 1
		wedge.Parent = vp
		R.cone[i] = wedge
	end

	R.rings = {}
	for i = 1, 5 do
		local ring = Instance.new("Frame")
		ring.AnchorPoint = Vector2.new(0.5, 0.5)
		ring.BackgroundTransparency = 1
		ring.ZIndex = 42
		ring.Parent = frame
		Instance.new("UICorner", ring).CornerRadius = UDim.new(0.5, 0)
		local s = Instance.new("UIStroke")
		s.Thickness = 1
		s.Transparency = 0.55
		s.Color = Theme.WellLine
		s.Parent = ring
		R.rings[i] = ring
	end
	local obsGroup = Instance.new("Frame")
	obsGroup.Name = "Obstacles"
	obsGroup.BackgroundTransparency = 1
	obsGroup.BorderSizePixel = 0
	obsGroup.ZIndex = 41
	obsGroup.Visible = false
	obsGroup.Parent = frame
	R.obsGroup, R.obsPool, R.obsList, R.obsNext = obsGroup, {}, {}, 0
	R.axisH = Visuals2D.makeOverlayLine(frame, "AxisH", Theme.SectionShade, 42)
	R.axisV = Visuals2D.makeOverlayLine(frame, "AxisV", Theme.SectionShade, 42)
	R.north = Visuals2D.radarText(frame, 12, 46)
	R.north.Text = "N"

	local selfDot = Instance.new("Frame")
	selfDot.AnchorPoint = Vector2.new(0.5, 0.5)
	selfDot.Size = UDim2.fromOffset(9, 9)
	selfDot.BackgroundColor3 = Theme.Text
	selfDot.BorderSizePixel = 0
	selfDot.ZIndex = 45
	selfDot.Parent = frame
	Instance.new("UICorner", selfDot).CornerRadius = UDim.new(1, 0)
	R.selfStroke = Instance.new("UIStroke")
	R.selfStroke.Thickness = 2
	R.selfStroke.Transparency = 0.5
	R.selfStroke.Parent = selfDot
	R.selfDot = selfDot

	local bar = Instance.new("Frame")
	bar.BackgroundColor3 = Theme.Title
	bar.BorderSizePixel = 0
	bar.ZIndex = 45
	bar.Parent = frame
	local barLine = Instance.new("Frame")
	barLine.Name = "BarLine"
	barLine.AnchorPoint = Vector2.new(0, 1)
	barLine.Position = UDim2.new(0, 0, 1, 0)
	barLine.Size = UDim2.new(1, 0, 0, 1)
	barLine.BackgroundColor3 = Theme.FrameLine
	barLine.BorderSizePixel = 0
	barLine.ZIndex = 45
	barLine.Parent = bar
	R.compass = bar
	R.compassLabels = {}
	for i = 1, 8 do
		local label = Visuals2D.radarText(bar, 11, 46)
		label.Text = R.compassNames[i]
		R.compassLabels[i] = label
	end
	R.heading = Visuals2D.radarText(bar, 11, 46, Vector2.new(1, 0.5))
	R.heading.TextXAlignment = Enum.TextXAlignment.Right
	R.pointer = Visuals2D.radarText(frame, 10, 46, Vector2.new(0.5, 0))
	R.pointer.Text = "▲"

	R.scaleLine = Visuals2D.makeOverlayLine(frame, "Scale", Color3.new(1, 1, 1), 46)
	R.scaleText = Visuals2D.radarText(frame, 10, 46, Vector2.new(0, 1))
	R.scaleText.TextXAlignment = Enum.TextXAlignment.Left
	R.zoomText = Visuals2D.radarText(frame, 11, 46, Vector2.new(1, 1))
	R.zoomText.TextXAlignment = Enum.TextXAlignment.Right
	R.countText = Visuals2D.radarText(frame, 11, 46, Vector2.new(1, 1))
	R.countText.TextXAlignment = Enum.TextXAlignment.Right

	local function began(input)
		if input.UserInputType == Enum.UserInputType.MouseButton1 and not Config.VRadarLock then
			local m = UserInputService:GetMouseLocation()
			R.drag = { mx = m.X, my = m.Y, x = R.posX or 0, y = R.posY or 0 }
		end
	end
	local function changed(input)
		if input.UserInputType == Enum.UserInputType.MouseWheel then
			local zoom = Config.VRadarZoom * (input.Position.Z > 0 and 1.15 or 1 / 1.15)
			Config.VRadarZoom = math.clamp(math.floor(zoom * 10 + 0.5) / 10, 0.5, 4)
		end
	end
	frame.InputBegan:Connect(began)
	vp.InputBegan:Connect(began)
	frame.InputChanged:Connect(changed)
	vp.InputChanged:Connect(changed)
	return R
end

function Visuals2D.radarClearMap(R)
	for _, proxy in pairs(R.map) do proxy:Destroy() end
	table.clear(R.map)
	R.mapNext = 0
end

function Visuals2D.radarPaint(proxy, source, style)
	if style == "Color" then
		proxy.Color = source.Color
	else
		local c = source.Color
		local v = 0.13 + (0.299 * c.R + 0.587 * c.G + 0.114 * c.B) * 0.22
		proxy.Color = Color3.new(v, v, v * 1.06)
	end
	proxy.Transparency = math.clamp(source.Transparency, 0, 0.9)
end

function Visuals2D.radarMap(R, center, radius, now)
	if now < R.mapNext then return end
	local style = Config.VRadarStyle
	if R.lightStyle ~= style then
		R.lightStyle = style
		R.vp.Ambient = style == "Color" and Color3.fromRGB(150, 150, 155) or Color3.fromRGB(95, 97, 105)
		R.vp.LightColor = style == "Color" and Color3.fromRGB(220, 220, 220) or Color3.fromRGB(170, 172, 182)
	end
	local params = R.overlap
	if not params then
		params = OverlapParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.MaxParts = 2000
		R.overlap = params
	end
	local exclude = R.exclude
	table.clear(exclude)
	if LocalPlayer.Character then exclude[#exclude + 1] = LocalPlayer.Character end
	if workspace.CurrentCamera then exclude[#exclude + 1] = workspace.CurrentCamera end
	params.FilterDescendantsInstances = exclude
	local ok, found = pcall(workspace.GetPartBoundsInRadius, workspace, center, radius, params)
	if not ok or type(found) ~= "table" then
		R.mapNext = now + 1
		return
	end
	local parts, sizeOf = R.parts, R.sizeOf
	table.clear(parts)
	table.clear(sizeOf)
	local roof = Config.VRadarHideRoofs and (center.Y + Config.VRadarRoofHeight) or math.huge
	for _, p in ipairs(found) do
		if not p:IsA("Terrain") and p.Transparency < 0.95 then
			local s = p.Size
			local biggest = math.max(s.X, s.Y, s.Z)
			if biggest >= 0.8 then
				local cf = p.CFrame
				local halfY = 0.5 * (math.abs(cf.RightVector.Y) * s.X + math.abs(cf.UpVector.Y) * s.Y + math.abs(cf.LookVector.Y) * s.Z)
				if p.Position.Y - halfY <= roof then
					local model = p:FindFirstAncestorOfClass("Model")
					if not (model and model:FindFirstChildOfClass("Humanoid")) then
						parts[#parts + 1] = p
						sizeOf[p] = s.X * s.Z + s.Y * 0.5 * biggest
					end
				end
			end
		end
	end
	table.sort(parts, function(a, b) return sizeOf[a] > sizeOf[b] end)
	local limit = math.min(#parts, R.detail[Config.VRadarDetail] or 400)
	local wanted = R.wanted
	table.clear(wanted)
	for i = 1, limit do wanted[parts[i]] = true end
	for source, proxy in pairs(R.map) do
		if not wanted[source] or not source.Parent then
			proxy:Destroy()
			R.map[source] = nil
		end
	end
	local repaint = R.paintedStyle ~= style
	R.paintedStyle = style
	local created, pending = 0, false
	for i = 1, limit do
		local source = parts[i]
		local proxy = R.map[source]
		if not proxy then
			if created < 150 then
				created += 1
				proxy = H2D.lim.ghostClone(source, R.vp)
				R.map[source] = proxy
				Visuals2D.radarPaint(proxy, source, style)
			else
				pending = true
			end
		elseif repaint then
			Visuals2D.radarPaint(proxy, source, style)
		end
		if proxy then
			proxy.CFrame = source.CFrame
			if proxy.Size ~= source.Size then proxy.Size = source.Size end
		end
	end
	R.mapNext = now + (pending and 0.1 or 0.8)
end

function Visuals2D.radarObstacleScan(R, center, radius, now)
	if now < R.obsNext then return end
	R.obsNext = now + 0.5
	local params = R.obsOverlap
	if not params then
		params = OverlapParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.MaxParts = 3000
		R.obsOverlap = params
	end
	local exclude = R.exclude
	table.clear(exclude)
	if LocalPlayer.Character then exclude[#exclude + 1] = LocalPlayer.Character end
	if workspace.CurrentCamera then exclude[#exclude + 1] = workspace.CurrentCamera end
	params.FilterDescendantsInstances = exclude
	local ok, found = pcall(workspace.GetPartBoundsInRadius, workspace, center, radius, params)
	local list = R.obsList
	table.clear(list)
	if not ok or type(found) ~= "table" then return end
	local feet = center.Y - 3
	local rayParams = R.obsRay
	if not rayParams then
		rayParams = RaycastParams.new()
		rayParams.FilterType = Enum.RaycastFilterType.Exclude
		R.obsRay = rayParams
	end
	rayParams.FilterDescendantsInstances = exclude
	local down = workspace:Raycast(center, Vector3.new(0, -120, 0), rayParams)
	if down then feet = down.Position.Y end
	local character = LocalPlayer.Character
	local humanoid = character and character:FindFirstChildOfClass("Humanoid")
	local airborne = humanoid and humanoid.FloorMaterial == Enum.Material.Air
	if airborne and R.groundFeet then
		feet = math.min(feet, R.groundFeet)
	else
		R.groundFeet = feet
	end
	local sizeOf = R.sizeOf
	table.clear(sizeOf)
	for _, p in ipairs(found) do
		if p.CanCollide and not p:IsA("Terrain") and p.Transparency < 0.95 then
			local s = p.Size
			local cf = p.CFrame
			local halfY = 0.5 * (math.abs(cf.RightVector.Y) * s.X + math.abs(cf.UpVector.Y) * s.Y + math.abs(cf.LookVector.Y) * s.Z)
			local y = p.Position.Y
			if y + halfY > feet + 0.8 and y - halfY < feet + 5.5 and halfY * 2 >= 1 then
				local model = p:FindFirstAncestorOfClass("Model")
				if not (model and model:FindFirstChildOfClass("Humanoid")) then
					list[#list + 1] = p
					sizeOf[p] = s.X * s.Z + s.X * s.Y + s.Y * s.Z
				end
			end
		end
	end
	table.sort(list, function(a, b) return sizeOf[a] > sizeOf[b] end)
	for i = #list, 501, -1 do list[i] = nil end
end

function Visuals2D.radarObstacles(R, ctx, now)
	local group = R.obsGroup
	if not Config.VRadarObstacles or ctx.is3D then
		if group.Visible then group.Visible = false end
		if #R.obsList > 0 then table.clear(R.obsList) end
		R.obsNext = 0
		return
	end
	group.Visible = true
	group.Position = UDim2.fromOffset(0, 0)
	group.Size = UDim2.fromOffset(ctx.w, ctx.size)
	local fill = 1 - math.clamp(Config.VRadarObstacleAlpha, 5, 100) / 100
	Visuals2D.radarObstacleScan(R, ctx.center, ctx.viewRange * 1.5, now)
	local pool, used = R.obsPool, 0
	local scale = ctx.radius / ctx.viewRange
	local right, fwd, center = ctx.right, ctx.fwd, ctx.center
	local r = ctx.radius - 1.5
	local r2 = r * r
	local color = Color3.fromRGB(150, 156, 170)
	for _, p in ipairs(R.obsList) do
		if used >= 1500 then break end
		if p.Parent then
			local cf, s = p.CFrame, p.Size
			local axes = { cf.RightVector, cf.UpVector, cf.LookVector }
			local sizes = { s.X, s.Y, s.Z }
			local up, best = 1, -1
			for i = 1, 3 do
				local ay = math.abs(axes[i].Y)
				if ay > best then best, up = ay, i end
			end
			local ia, ib = up == 1 and 2 or 1, up == 3 and 2 or 3
			local wa = Vector3.new(axes[ia].X, 0, axes[ia].Z)
			local wb = Vector3.new(axes[ib].X, 0, axes[ib].Z)
			local la, lb = sizes[ia] * wa.Magnitude * scale, sizes[ib] * wb.Magnitude * scale
			if la < lb then wa, wb, la, lb = wb, wa, lb, la end
			if lb > 0.02 and la > 0.02 then
				local rel = p.Position - center
				local cx, cy = rel:Dot(right) * scale, -rel:Dot(fwd) * scale
				if cx * cx + cy * cy <= (r + la + lb) * (r + la + lb) then
					wa, wb = wa.Unit, wb.Unit
					local dx, dy = wa:Dot(right), -wa:Dot(fwd)
					local nx, ny = -dy, dx
					local angle = math.deg(math.atan2(dy, dx))
					local strips = math.clamp(math.ceil(lb / 4), 1, 24)
					local sw = lb / strips
					local half = la * 0.5
					for k = 1, strips do
						if used >= 1500 then break end
						local off = -lb * 0.5 + (k - 0.5) * sw
						local px, py = cx + nx * off, cy + ny * off
						local e = px * nx + py * ny
						local edge = math.max(math.abs(e - sw * 0.5), math.abs(e + sw * 0.5))
						local width = sw
						if edge * edge >= r2 then
							local inner = math.min(math.abs(e - sw * 0.5), math.abs(e + sw * 0.5))
							if (e - sw * 0.5) * (e + sw * 0.5) < 0 or inner * inner >= r2 then
								width = 0
							else
								width = r - 0.5 - inner
								edge = r - 0.5
								local sign = e >= 0 and 1 or -1
								local shift = (inner + width * 0.5) * sign - e
								px, py, e = px + nx * shift, py + ny * shift, e + shift
							end
						end
						if width > 0.3 then
							local chord = math.sqrt(math.max(0, r2 - edge * edge))
							local t0 = -(px * dx + py * dy)
							local lo, hi = math.max(-half, t0 - chord), math.min(half, t0 + chord)
							if hi - lo > 0.3 then
								local mid = (lo + hi) * 0.5
								used += 1
								local f = pool[used]
								if not f then
									f = Instance.new("Frame")
									f.AnchorPoint = Vector2.new(0.5, 0.5)
									f.BorderSizePixel = 0
									f.ZIndex = 41
									f.Parent = group
									pool[used] = f
								end
								f.Position = UDim2.fromOffset(ctx.cx + px + dx * mid, ctx.cy + py + dy * mid)
								f.Size = UDim2.fromOffset(math.max(1, hi - lo), math.max(1, width))
								f.Rotation = angle
								f.BackgroundColor3 = color
								f.BackgroundTransparency = fill
								f.Visible = true
							end
						end
					end
				end
			end
		end
	end
	for i = used + 1, #pool do
		if pool[i].Visible then pool[i].Visible = false end
	end
end

function Visuals2D.radarTriangle(w1, w2, a, b, c)
	local ab, ac, bc = b - a, c - a, c - b
	local abd, acd, bcd = ab:Dot(ab), ac:Dot(ac), bc:Dot(bc)
	if abd > acd and abd > bcd then
		c, a = a, c
	elseif acd > bcd and acd > abd then
		a, b = b, a
	end
	ab, ac, bc = b - a, c - a, c - b
	local right = ac:Cross(ab)
	if right.Magnitude < 0.000001 or bc.Magnitude < 0.000001 then return false end
	right = right.Unit
	local up = bc:Cross(right).Unit
	local back = bc.Unit
	local height = math.abs(ab:Dot(up))
	w1.Size = Vector3.new(0.05, height, math.abs(ab:Dot(back)))
	w1.CFrame = CFrame.fromMatrix((a + b) / 2, right, up, back)
	w2.Size = Vector3.new(0.05, height, math.abs(ac:Dot(back)))
	w2.CFrame = CFrame.fromMatrix((a + c) / 2, -right, up, -back)
	return true
end

function Visuals2D.radarProject(R, position, w, h)
	local cam = R.cam
	local p = cam.CFrame:PointToObjectSpace(position)
	if p.Z >= -0.05 then return nil end
	local f = (h * 0.5) / math.tan(math.rad(cam.FieldOfView) * 0.5)
	return w * 0.5 + p.X / -p.Z * f, h * 0.5 - p.Y / -p.Z * f
end

function Visuals2D.radarBlip(R, key)
	local b = R.blips[key]
	if b and b.root.Parent then return b end
	local root = Instance.new("Frame")
	root.BackgroundTransparency = 1
	root.Size = UDim2.fromOffset(0, 0)
	root.ZIndex = 43
	root.Parent = R.frame
	local icon = Instance.new("ImageLabel")
	icon.AnchorPoint = Vector2.new(0.5, 0.5)
	icon.BorderSizePixel = 0
	icon.ZIndex = 44
	icon.Parent = root
	Instance.new("UICorner", icon).CornerRadius = UDim.new(1, 0)
	local stroke = Instance.new("UIStroke")
	stroke.Thickness = 1.5
	stroke.Parent = icon
	local label = Instance.new("TextLabel")
	label.AnchorPoint = Vector2.new(0.5, 0)
	label.BackgroundColor3 = Color3.fromRGB(10, 11, 14)
	label.BackgroundTransparency = 0.3
	label.BorderSizePixel = 0
	label.Font = Enum.Font.GothamBold
	label.TextSize = 11
	label.TextColor3 = Color3.fromRGB(235, 238, 245)
	label.ZIndex = 45
	label.Parent = root
	Instance.new("UICorner", label).CornerRadius = UDim.new(0, 3)
	local hpBack = Instance.new("Frame")
	hpBack.AnchorPoint = Vector2.new(0.5, 0)
	hpBack.Size = UDim2.fromOffset(20, 3)
	hpBack.BackgroundColor3 = Color3.fromRGB(20, 20, 24)
	hpBack.BorderSizePixel = 0
	hpBack.ZIndex = 45
	hpBack.Parent = root
	local hpFill = Instance.new("Frame")
	hpFill.BorderSizePixel = 0
	hpFill.ZIndex = 46
	hpFill.Parent = hpBack
	b = { root = root, icon = icon, stroke = stroke, label = label, hpBack = hpBack, hpFill = hpFill, image = nil, seen = 0, time = 0 }
	R.blips[key] = b
	return b
end

function Visuals2D.radarPlace(R, ctx, key, position, name, userId, color, ratio)
	local rel = position - ctx.center
	local flatDistance = math.sqrt(rel.X * rel.X + rel.Z * rel.Z)
	if flatDistance <= ctx.viewRange then ctx.nearby += 1 end
	local x, y
	local alpha = 1
	if ctx.is3D then
		local px, py = Visuals2D.radarProject(R, position, ctx.w, ctx.size)
		if px and px >= -6 and px <= ctx.w + 6 and py >= -6 and py <= ctx.size + 6 then
			x, y = px, py + ctx.top
		end
	else
		local u = rel:Dot(ctx.right) / ctx.viewRange * ctx.radius
		local v = rel:Dot(ctx.fwd) / ctx.viewRange * ctx.radius
		local d = math.sqrt(u * u + v * v)
		local limit = ctx.radius - 9
		if d > limit then
			if Config.VRadarClamp and d > 0 then
				u, v = u / d * limit, v / d * limit
				alpha = 0.45
			else
				u = nil
			end
		end
		if u then x, y = ctx.cx + u, ctx.cy - v end
	end
	if not x then return end
	local b = Visuals2D.radarBlip(R, key)
	b.seen, b.time = ctx.stamp, ctx.now
	b.root.Position = UDim2.fromOffset(x, y)
	b.root.Visible = true
	local icon = b.icon
	local half
	if Config.VRadarAvatars and userId and userId > 0 then
		local image = "rbxthumb://type=AvatarHeadShot&id=" .. tostring(userId) .. "&w=48&h=48"
		if b.image ~= image then
			b.image = image
			icon.Image = image
		end
		local s = ctx.is3D and 22 or 18
		half = s * 0.5
		icon.Size = UDim2.fromOffset(s, s)
		icon.BackgroundColor3 = Color3.fromRGB(30, 32, 40)
		icon.BackgroundTransparency = 1 - alpha
		icon.ImageTransparency = 1 - alpha
		b.stroke.Thickness = 1.5
	else
		if b.image ~= "" then
			b.image = ""
			icon.Image = ""
		end
		half = 4.5
		icon.Size = UDim2.fromOffset(9, 9)
		icon.BackgroundColor3 = color
		icon.BackgroundTransparency = 1 - alpha
		b.stroke.Thickness = 1
	end
	b.stroke.Color = color
	b.stroke.Transparency = 1 - alpha
	local text = Config.VRadarNames and name or ""
	if Config.VRadarDistance then
		local distanceText = Visuals2D.distText(rel.Magnitude)
		text = text ~= "" and (text .. "  " .. distanceText) or distanceText
	end
	local label = b.label
	local nextY = half + 2
	if text ~= "" then
		if label.Text ~= text then label.Text = text end
		label.Size = UDim2.fromOffset(label.TextBounds.X + 8, 14)
		label.Position = UDim2.fromOffset(0, nextY)
		label.TextTransparency = 1 - alpha
		label.Visible = true
		nextY += 16
	else
		label.Visible = false
	end
	if Config.VRadarHealth and ratio then
		ratio = math.clamp(ratio, 0, 1)
		b.hpBack.Position = UDim2.fromOffset(0, nextY)
		b.hpFill.Size = UDim2.new(ratio, 0, 1, 0)
		b.hpFill.BackgroundColor3 = Color3.fromRGB(255, 50, 50):Lerp(Color3.fromRGB(40, 220, 90), ratio)
		b.hpBack.Visible = true
	else
		b.hpBack.Visible = false
	end
end

function Visuals2D.radarStep(camera)
	local R = Visuals2D.radar
	if not Config.VRadar then
		if R.frame and R.frame.Visible then R.frame.Visible = false end
		if next(R.map) then Visuals2D.radarClearMap(R) end
		R.drag = nil
		return
	end
	Visuals2D.radarBuild()
	local frame = R.frame
	local now = clock()
	local is3D = Config.VRadarMode == "3D"
	local size = math.clamp(Config.VRadarSize, 120, 480)
	local top = (is3D and Config.VRadarCompass) and 24 or 0
	local w, h = size, size + top
	local vs = camera.ViewportSize

	if R.drag then
		if not Config.VRadarLock and UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
			local m = UserInputService:GetMouseLocation()
			Config.VRadarX = R.drag.x + (m.X - R.drag.mx)
			Config.VRadarY = R.drag.y + (m.Y - R.drag.my)
		else
			R.drag = nil
		end
	end
	local x, y = Config.VRadarX, Config.VRadarY
	if x < 0 or y < 0 then x, y = vs.X - w - 16, 64 end
	x = math.clamp(x, 0, math.max(0, vs.X - w))
	y = math.clamp(y, 0, math.max(0, vs.Y - h))
	R.posX, R.posY = x, y
	frame.Position = UDim2.fromOffset(x, y)
	frame.Size = UDim2.fromOffset(w, h)
	frame.BackgroundTransparency = 1 - math.clamp(Config.VRadarOpacity, 0, 100) / 100
	R.corner.CornerRadius = is3D and Theme.Corner or UDim.new(0.5, 0)
	local accent = Config.VRadarColor
	R.stroke.Transparency = 1 - (Config.VRadarColorAlpha or 100) / 100
	R.selfStroke.Color = accent
	frame.Visible = true

	local character = LocalPlayer.Character
	local root = character and (character:FindFirstChild("HumanoidRootPart") or character.PrimaryPart)
	local center = root and root.Position or camera.CFrame.Position
	local look = camera.CFrame.LookVector
	local flat = Vector3.new(look.X, 0, look.Z)
	local fwd = (Config.VRadarRotate and flat.Magnitude > 0.01) and flat.Unit or Vector3.new(0, 0, -1)
	local right = Vector3.new(-fwd.Z, 0, fwd.X)
	local viewRange = math.max(5, Config.VRadarRange / math.max(0.1, Config.VRadarZoom))

	local ctx = R.ctx
	R.stamp += 1
	ctx.stamp, ctx.now, ctx.is3D = R.stamp, now, is3D
	ctx.center, ctx.fwd, ctx.right, ctx.viewRange = center, fwd, right, viewRange
	ctx.w, ctx.size, ctx.top, ctx.nearby = w, size, top, 0
	ctx.radius, ctx.cx, ctx.cy = size * 0.5, w * 0.5, h * 0.5

	R.vp.Visible = is3D
	R.compass.Visible = is3D and top > 0
	R.pointer.Visible = is3D and top > 0
	R.scaleLine.Visible = false
	R.scaleText.Visible = is3D
	R.zoomText.Visible = is3D
	R.countText.Visible = is3D
	R.north.Visible = not is3D
	local rings = is3D and 0 or math.clamp(math.floor(Config.VRadarRings), 1, 5)
	for i = 1, 5 do
		local ring = R.rings[i]
		if i <= rings then
			local radius = ctx.radius * i / rings - (i == rings and 2 or 0)
			ring.Position = UDim2.fromOffset(ctx.cx, ctx.cy)
			ring.Size = UDim2.fromOffset(radius * 2, radius * 2)
			ring.Visible = true
		else
			ring.Visible = false
		end
	end

	if is3D then
		R.axisH.Visible = false
		R.axisV.Visible = false
		R.vp.Position = UDim2.fromOffset(0, top)
		R.vp.Size = UDim2.fromOffset(w, size)
		local cam = R.cam
		local tilt = Config.VRadarTilt
		if Config.VRadarFollowTilt then
			local down = math.deg(math.asin(math.clamp(-look.Y, -1, 1)))
			local goal = math.clamp(tilt + down, 30, 90)
			R.tiltNow = R.tiltNow and (R.tiltNow + (goal - R.tiltNow) * 0.35) or goal
			tilt = R.tiltNow
		else
			R.tiltNow = nil
		end
		local pitch = math.rad(math.clamp(tilt, 30, 90))
		local distance = viewRange / math.tan(math.rad(cam.FieldOfView) * 0.5)
		local direction = fwd * math.cos(pitch) + Vector3.new(0, -math.sin(pitch), 0)
		local cameraPosition = center - direction * distance
		cam.CFrame = pitch > math.rad(85) and CFrame.lookAt(cameraPosition, center, fwd) or CFrame.lookAt(cameraPosition, center)
		Visuals2D.radarMap(R, center, viewRange * 2.2, now)

		local w1, w2 = R.cone[1], R.cone[2]
		local coneShown = false
		if Config.VRadarCone then
			local ground = center - Vector3.new(0, root and 2.5 or 0, 0)
			local vfov = math.rad(camera.FieldOfView)
			local aspect = vs.X / math.max(1, vs.Y)
			local halfAngle = math.atan(math.tan(vfov * 0.5) * aspect)
			local lookFlat = flat.Magnitude > 0.01 and flat.Unit or fwd
			local length = viewRange * 0.45
			local cosA, sinA = math.cos(halfAngle), math.sin(halfAngle)
			local function turn(v, c, s) return Vector3.new(v.X * c - v.Z * s, 0, v.X * s + v.Z * c) end
			local b = ground + turn(lookFlat, cosA, sinA) * length
			local c = ground + turn(lookFlat, cosA, -sinA) * length
			coneShown = Visuals2D.radarTriangle(w1, w2, ground, b, c)
		end
		w1.Transparency = coneShown and 0.8 or 1
		w2.Transparency = coneShown and 0.8 or 1

		local sx, sy = Visuals2D.radarProject(R, center, w, size)
		R.selfDot.Position = UDim2.fromOffset(sx or w * 0.5, (sy or size * 0.5) + top)

		if top > 0 then
			local heading = math.deg(math.atan2(look.X, -look.Z)) % 360
			R.compass.Size = UDim2.fromOffset(w, 22)
			R.compass.Position = UDim2.fromOffset(0, 0)
			for i = 1, 8 do
				local offset = ((i - 1) * 45 - heading + 540) % 360 - 180
				local label = R.compassLabels[i]
				label.Visible = math.abs(offset) <= 100
				label.Position = UDim2.fromOffset(w * 0.5 + offset / 100 * (w * 0.5 - 22), 11)
				label.TextColor3 = i == 1 and accent or Theme.Sub
			end
			R.heading.Text = string.format("%d", math.floor(heading + 0.5))
			R.heading.Position = UDim2.fromOffset(w - 6, 11)
			R.pointer.Position = UDim2.fromOffset(w * 0.5, 22)
		end

		local scalePixels = math.floor(size * 0.22)
		local studs = scalePixels * viewRange / (size * 0.5)
		R.scaleLine.Visible = Visuals2D.setOverlayLine(R.scaleLine, 10, h - 8, 10 + scalePixels, h - 8, 2, Theme.Sub, 0.55)
		R.scaleText.Text = Visuals2D.distText(studs)
		R.scaleText.Position = UDim2.fromOffset(10, h - 11)
		R.zoomText.Text = string.format("%.1fx", Config.VRadarZoom)
		R.zoomText.Position = UDim2.fromOffset(w - 8, h - 20)
		R.countText.Position = UDim2.fromOffset(w - 8, h - 6)
	else
		if next(R.map) then Visuals2D.radarClearMap(R) end
		R.cone[1].Transparency, R.cone[2].Transparency = 1, 1
		Visuals2D.setOverlayLine(R.axisH, ctx.cx - ctx.radius, ctx.cy, ctx.cx + ctx.radius, ctx.cy, 1, Theme.SectionShade, 0.12)
		Visuals2D.setOverlayLine(R.axisV, ctx.cx, ctx.cy - ctx.radius, ctx.cx, ctx.cy + ctx.radius, 1, Theme.SectionShade, 0.12)
		local north = Vector3.new(0, 0, -1)
		local u, v = north:Dot(right), north:Dot(fwd)
		R.north.Position = UDim2.fromOffset(ctx.cx + u * (ctx.radius - 12), ctx.cy - v * (ctx.radius - 12))
		R.north.TextColor3 = accent
		R.selfDot.Position = UDim2.fromOffset(ctx.cx, ctx.cy)
	end
	Visuals2D.radarObstacles(R, ctx, now)

	local localTeam = LocalPlayer.Team
	for _, player in ipairs(Players:GetPlayers()) do
		if player ~= LocalPlayer then
			local ch = player.Character
			local hrp = ch and (ch:FindFirstChild("HumanoidRootPart") or ch.PrimaryPart)
			local hum = ch and ch:FindFirstChildOfClass("Humanoid")
			if hrp and hum and hum.Health > 0 then
				local team = player.Team
				local mate = team ~= nil and team == localTeam
				if Config.VRadarTeammates or not mate then
					local color = (Config.VRadarTeamColors and team) and team.TeamColor.Color or accent
					Visuals2D.radarPlace(R, ctx, player, hrp.Position, player.DisplayName, player.UserId, color,
						hum.Health / math.max(1, hum.MaxHealth))
				end
			end
		end
	end
	if Config.VRadarBots and A3DGroup.count > 0 then
		local list = A3DGroup.list
		for i = 1, math.min(A3DGroup.count, 64) do
			local part = list[i]
			if part and part.Parent then
				local model = part:FindFirstAncestorOfClass("Model")
				local hum = model and model:FindFirstChildOfClass("Humanoid")
				if not (hum and Players:GetPlayerFromCharacter(model)) then
					Visuals2D.radarPlace(R, ctx, part, part.Position, model and model.Name or part.Name, nil,
						Color3.fromRGB(255, 170, 60), hum and hum.Health / math.max(1, hum.MaxHealth) or nil)
				end
			end
		end
	end
	R.countText.Text = string.format("%d nearby", ctx.nearby)
	for key, b in pairs(R.blips) do
		if b.seen ~= ctx.stamp then
			if now - b.time > 15 then
				b.root:Destroy()
				R.blips[key] = nil
			elseif b.root.Visible then
				b.root.Visible = false
			end
		end
	end
end

function Visuals2D.updateVisuals2D(fullUpdate)
	local camera = workspace.CurrentCamera
	if not camera then return end
	local S = Visuals2D.S
	local viewport = camera.ViewportSize
	S.w, S.h = viewport.X, viewport.Y
	S.cx, S.cy = S.w * 0.5, S.h * 0.5
	S.time = clock()
	S.pxPerStud = S.h / (2 * math.tan(math.rad(camera.FieldOfView) * 0.5))

	local fillCam = Visuals2D.fillCam
	if fillCam then
		fillCam.CFrame = camera.CFrame
		if fillCam.FieldOfView ~= camera.FieldOfView then fillCam.FieldOfView = camera.FieldOfView end
	end

	local crosshairOn = Config.VESPCrosshair == true
	if Visuals2D.crosshair.Visible ~= crosshairOn then Visuals2D.crosshair.Visible = crosshairOn end

	local followTarget = crosshairOn and (Config.VESPCrosshairPosition == "Follow Target"
		or (Config.VESPCrosshairPosition == nil and Config.VESPCrosshairFollowTarget))
	local needsEntities = Config.VESPBox or Config.VESPChams or Config.VESPName
		or Config.VESPSnaplines or Config.VESTargetHud or Config.VESPDistance or Config.VESPEquippedItem
		or Config.VESPSkeleton or Config.VESPHeadDot or Config.VESPProfilePicture
		or Config.VESPHealthBar or Config.VESPHealthText or Config.VESPTracer or Config.VESPOOFArrow
		or followTarget

	if not Config.VESPEnabled or not needsEntities then
		if not Visuals2D.allHidden then
			Visuals2D.hideAllRecords(S)
			Visuals2D.allHidden = true
		end
		S.bestPlayer = nil
		Visuals2D.sweepAdorn()
	elseif fullUpdate ~= false then
		Visuals2D.allHidden = false
		Visuals2D.updateEntities(camera, S)
		Visuals2D.sweepAdorn()
	end

	if crosshairOn then Visuals2D.drawCrosshair(S) end
	Visuals2D.updateWaypointMarker(camera)
	local radarOk, radarError = true, nil
	if fullUpdate ~= false or not Config.VRadar then radarOk, radarError = pcall(Visuals2D.radarStep, camera) end
	if not radarOk and not Visuals2D.radarWarned then
		Visuals2D.radarWarned = true
		warn("[Logic Visuals] radar error: " .. tostring(radarError))
	end
end

function Visuals2D.createPreview(parent)
	if Visuals2D.preview then return end
	local W, HEAD, VH = 250, 29, 300
	local P = { spin = true, angle = 0.5, fov = 40, dist = 12.5, center = Vector3.new(0, -0.5, 0) }
	Visuals2D.preview = P

	local panel = Instance.new("Frame")
	panel.Name = "ESPPreview"
	panel.Position = UDim2.new(1, 4, 0, 0)
	panel.Size = UDim2.fromOffset(W + 12, HEAD + VH + 6)
	panel.BackgroundColor3 = Theme.Window
	panel.BorderSizePixel = 0
	panel.Active = true
	panel.ZIndex = 0
	panel.Visible = false
	panel.Parent = parent
	Instance.new("UICorner", panel).CornerRadius = Theme.Corner
	P.panel = panel
	for _, spec in ipairs({
		{ "AccentBorder", 1, Theme.Title },
		{ "Body", 2, Theme.Body },
	}) do
		local f = Instance.new("Frame")
		f.Name = spec[1]
		f.Position = UDim2.fromOffset(spec[2], spec[2])
		f.Size = UDim2.new(1, -spec[2] * 2, 1, -spec[2] * 2)
		f.BackgroundColor3 = spec[3]
		f.BorderSizePixel = 0
		f.ZIndex = 0
		f.Parent = panel
	end
	local frameBox = Instance.new("Frame")
	frameBox.Name = "FrameBox"
	frameBox.Position = UDim2.fromOffset(3, 26)
	frameBox.Size = UDim2.new(1, -6, 1, -29)
	frameBox.BackgroundTransparency = 1
	frameBox.BorderSizePixel = 0
	frameBox.ZIndex = 0
	frameBox.Parent = panel
	Theme.border(frameBox, Theme.FrameLine)
	local well = Instance.new("Frame")
	well.Name = "Well"
	well.Position = UDim2.fromOffset(6, HEAD)
	well.Size = UDim2.fromOffset(W, VH)
	well.BackgroundColor3 = Theme.Well
	well.BorderSizePixel = 0
	well.ZIndex = 0
	well.Parent = panel
	Theme.border(well, Theme.WellLine)

	local title = Instance.new("TextLabel")
	title.Name = "Title"
	title.BackgroundTransparency = 1
	title.Position = UDim2.fromOffset(10, 2)
	title.Size = UDim2.fromOffset(150, 24)
	title.Text = "ESP Preview"
	title.TextXAlignment = Enum.TextXAlignment.Left
	Theme.label(title, 17, Theme.TitleText)
	title.ZIndex = 1
	title.Parent = panel

	local pill = Instance.new("TextButton")
	pill.AnchorPoint = Vector2.new(1, 0.5)
	pill.Position = UDim2.new(1, -10, 0, 14)
	pill.Size = UDim2.fromOffset(34, 16)
	pill.BackgroundColor3 = Theme.Elem
	pill.BorderSizePixel = 0
	pill.AutoButtonColor = false
	pill.Selectable = false
	pill.Text = "3D"
	Theme.label(pill, 14, Theme.Text)
	pill.ZIndex = 1
	pill.Parent = panel
	Instance.new("UICorner", pill).CornerRadius = Theme.Round
	local pillStroke = Theme.border(pill, Theme.Border)
	pill.MouseEnter:Connect(function() pillStroke.Color = Theme.Hover end)
	pill.MouseLeave:Connect(function() pillStroke.Color = Theme.Border end)
	pill.MouseButton1Click:Connect(function()
		P.spin = not P.spin
		pill.TextColor3 = P.spin and Theme.Text or Theme.Sub
		pill.BackgroundColor3 = P.spin and Theme.Elem or Theme.Well
	end)

	local vp = Instance.new("ViewportFrame")
	vp.Name = "PreviewViewport"
	vp.Position = UDim2.fromOffset(6, HEAD)
	vp.Size = UDim2.fromOffset(W, VH)
	vp.BackgroundTransparency = 1
	vp.BorderSizePixel = 0
	vp.Ambient = Color3.fromRGB(150, 150, 158)
	vp.LightColor = Color3.new(1, 1, 1)
	vp.LightDirection = Vector3.new(-0.5, -1, -0.7)
	vp.ZIndex = 0
	vp.Parent = panel

	local model = Instance.new("Model")
	model.Name = "PreviewDummy"
	local function part(name, size, pos, color)
		local p = Instance.new("Part")
		p.Name = name
		p.Size = size
		p.CFrame = CFrame.new(pos)
		p.Color = color
		p.Anchored = true
		p.CanCollide = false
		p.CanQuery = false
		p.CanTouch = false
		p.TopSurface = Enum.SurfaceType.Smooth
		p.BottomSurface = Enum.SurfaceType.Smooth
		p.Parent = model
		return p
	end
	local yellow, blue, green = Color3.fromRGB(245, 205, 48), Color3.fromRGB(13, 105, 172), Color3.fromRGB(164, 189, 71)
	local rootPart = part("HumanoidRootPart", Vector3.new(2, 2, 1), Vector3.new(0, 0, 0), blue)
	rootPart.Transparency = 1
	part("Torso", Vector3.new(2, 2, 1), Vector3.new(0, 0, 0), blue)
	local head = part("Head", Vector3.new(2, 1, 1), Vector3.new(0, 1.5, 0), yellow)
	local headMesh = Instance.new("SpecialMesh")
	headMesh.MeshType = Enum.MeshType.Head
	headMesh.Scale = Vector3.new(1.25, 1.25, 1.25)
	headMesh.Parent = head
	local face = Instance.new("Decal")
	face.Texture = "rbxasset://textures/face.png"
	face.Face = Enum.NormalId.Front
	face.Parent = head
	part("Left Arm", Vector3.new(1, 2, 1), Vector3.new(-1.5, 0, 0), yellow)
	part("Right Arm", Vector3.new(1, 2, 1), Vector3.new(1.5, 0, 0), yellow)
	part("Left Leg", Vector3.new(1, 2, 1), Vector3.new(-0.5, -2, 0), green)
	part("Right Leg", Vector3.new(1, 2, 1), Vector3.new(0.5, -2, 0), green)
	model.PrimaryPart = rootPart
	model.Parent = vp

	local vpCam = Instance.new("Camera")
	vpCam.FieldOfView = P.fov
	vpCam.Parent = vp
	vp.CurrentCamera = vpCam
	P.vpCam = vpCam

	local overlay = Instance.new("Frame")
	overlay.Name = "PreviewOverlay"
	overlay.Position = vp.Position
	overlay.Size = vp.Size
	overlay.BackgroundTransparency = 1
	overlay.BorderSizePixel = 0
	overlay.ClipsDescendants = true
	overlay.ZIndex = 0
	overlay.Parent = panel

	local player = {
		Name = "Player", DisplayName = "Display Name", UserId = -1, IsBot = false, Character = model,
		Team = { Name = "Team", TeamColor = { Color = Color3.fromRGB(0, 170, 255) } },
	}
	local rec = Visuals2D.newVisualRecord(player, overlay)
	rec.character = model
	rec.humanoid = { Health = 75, MaxHealth = 100, Parent = true }
	rec.head = head
	rec.rootPart = rootPart
	rec.humCheck = 0
	rec.thumbnailLoaded = true
	for i = 1, #Visuals2D.bodyPartNames do
		local name = Visuals2D.bodyPartNames[i]
		local bodyPart = model:FindFirstChild(name)
		if bodyPart and bodyPart:IsA("BasePart") then rec.bodyParts[name] = bodyPart end
	end
	rec.fillHost = vp
	Visuals2D.records[player] = rec
	P.player = player
	P.rec = rec
	task.spawn(function()
		local ok, image = pcall(function()
			return Players:GetUserThumbnailAsync(LocalPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
		end)
		if ok and rec.picture and rec.picture.Parent then rec.picture.Image = image end
	end)

	local focal = (VH * 0.5) / math.tan(math.rad(P.fov) * 0.5)
	P.cam = { CFrame = CFrame.new(), FieldOfView = P.fov, ViewportSize = Vector2.new(W, VH) }
	P.cam.WorldToViewportPoint = function(self, v)
		local p = self.CFrame:PointToObjectSpace(v)
		local depth = -p.Z
		local d = depth
		if d > -1e-4 and d < 1e-4 then d = 1e-4 end
		return Vector3.new(W * 0.5 + p.X / d * focal, VH * 0.5 - p.Y / d * focal, depth)
	end
	P.S = {
		w = W, h = VH, cx = W * 0.5, cy = VH * 0.5, time = 0, pxPerStud = focal,
		bestPlayer = nil, bestDist = math.huge, bestRange = math.huge, bestX = 0, bestY = 0,
		filterChar = nil, hidden = false, preview = true,
	}
end

function Visuals2D.previewStep(dt, shown)
	local P = Visuals2D.preview
	if not P then return end
	if P.panel.Visible ~= shown then P.panel.Visible = shown end
	if not shown then return end
	if P.spin then P.angle = (P.angle + dt * 0.6) % (math.pi * 2) end

	local pos = P.center + Vector3.new(math.sin(P.angle) * P.dist, 1.4, -math.cos(P.angle) * P.dist)
	local cf = CFrame.lookAt(pos, P.center)
	P.vpCam.CFrame = cf
	P.cam.CFrame = cf
	P.S.time = clock()
	P.S.bestDist = math.huge
	local ok, err = pcall(Visuals2D.drawEntity, P.player, P.cam, P.S)
	if not ok and not P.warned then
		P.warned = true
		warn("[Logic Visuals] ESP preview error: " .. tostring(err))
	end
end

WorldState.lightingOriginal = {
	Ambient = Lighting.Ambient, OutdoorAmbient = Lighting.OutdoorAmbient,
	FogColor = Lighting.FogColor, FogStart = Lighting.FogStart, FogEnd = Lighting.FogEnd,
	ExposureCompensation = Lighting.ExposureCompensation, Brightness = Lighting.Brightness,
	ClockTime = Lighting.ClockTime, GlobalShadows = Lighting.GlobalShadows,
}
WorldState.glowEffect = nil
WorldState.fovCamera, WorldState.originalFOV = nil, nil
WorldState.lockedRoot, WorldState.originalAnchored = nil, nil
WorldState.freecam = { active = false }
WorldState.activeTween = nil

function WorldState.localRootPart()
	local character = LocalPlayer.Character
	return character and character:FindFirstChild("HumanoidRootPart") or nil
end

function WorldState.setCharacterLock(enabled)
	local root = WorldState.localRootPart()
	if enabled then
		if root and WorldState.lockedRoot ~= root then
			WorldState.lockedRoot = root
			WorldState.originalAnchored = root.Anchored
		end
		if root and not root.Anchored then root.Anchored = true end
	else
		if WorldState.lockedRoot and WorldState.lockedRoot.Parent then
			WorldState.lockedRoot.Anchored = WorldState.originalAnchored == true
		end
		WorldState.lockedRoot, WorldState.originalAnchored = nil, nil
	end
end

function WorldState.setFreecam(enabled)
	local camera = workspace.CurrentCamera
	if enabled and not WorldState.freecam.active and camera then
		local look = camera.CFrame.LookVector
		WorldState.freecam.active = true
		WorldState.freecam.cameraType = camera.CameraType
		WorldState.freecam.cameraSubject = camera.CameraSubject
		WorldState.freecam.cameraCFrame = camera.CFrame
		WorldState.freecam.mouseBehavior = UserInputService.MouseBehavior
		WorldState.freecam.mouseIcon = UserInputService.MouseIconEnabled
		WorldState.freecam.position = camera.CFrame.Position
		WorldState.freecam.yaw = math.atan2(-look.X, -look.Z)
		WorldState.freecam.pitch = math.asin(math.clamp(look.Y, -1, 1))
		camera.CameraType = Enum.CameraType.Scriptable
		UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
		UserInputService.MouseIconEnabled = false
	elseif not enabled and WorldState.freecam.active then
		WorldState.freecam.active = false
		if camera then
			camera.CameraType = WorldState.freecam.cameraType or Enum.CameraType.Custom
			camera.CameraSubject = WorldState.freecam.cameraSubject
			if WorldState.freecam.cameraCFrame then camera.CFrame = WorldState.freecam.cameraCFrame end
		end
		UserInputService.MouseBehavior = WorldState.freecam.mouseBehavior or Enum.MouseBehavior.Default
		UserInputService.MouseIconEnabled = WorldState.freecam.mouseIcon ~= false
		WorldState.freecam.position, WorldState.freecam.cameraCFrame = nil, nil
	end
end

function WorldState.keyHeld(key)
	if typeof(key) ~= "EnumItem" then return false end
	if key.EnumType == Enum.KeyCode then
		return key ~= Enum.KeyCode.Unknown and UserInputService:IsKeyDown(key)
	elseif key.EnumType == Enum.UserInputType then
		local ok, held = pcall(UserInputService.IsMouseButtonPressed, UserInputService, key)
		return ok and held == true
	end
	return false
end

function WorldState.applyWorldFOV(dt)
	local camera = workspace.CurrentCamera
	if not camera then return end
	local zooming = Config.WZoom and not UserInputService:GetFocusedTextBox() and WorldState.keyHeld(Config.WZoomKey)
	local smooth = Config.WZoom and Config.WZoomSmooth and dt ~= nil
	local target
	if zooming then
		target = Config.WZoomFOV
	elseif Config.WCameraFOVEnabled then
		target = Config.WCameraFOV
	end
	if target then
		if WorldState.fovCamera ~= camera then
			if WorldState.fovCamera and WorldState.originalFOV and WorldState.fovCamera.Parent then
				WorldState.fovCamera.FieldOfView = WorldState.originalFOV
			end
			WorldState.fovCamera = camera
			WorldState.originalFOV = camera.FieldOfView
		end
	elseif WorldState.fovCamera and WorldState.originalFOV then
		target = WorldState.originalFOV
		if not smooth or WorldState.fovCamera ~= camera or math.abs(camera.FieldOfView - target) < 0.05 then
			if WorldState.fovCamera.Parent then WorldState.fovCamera.FieldOfView = target end
			WorldState.fovCamera, WorldState.originalFOV = nil, nil
			return
		end
	else
		return
	end
	local current = camera.FieldOfView
	if smooth then
		local nextFov = current + (target - current) * (1 - math.exp(-(Config.WZoomSpeed or 12) * dt))
		if math.abs(target - nextFov) < 0.05 then nextFov = target end
		if current ~= nextFov then camera.FieldOfView = nextFov end
	elseif current ~= target then
		camera.FieldOfView = target
	end
end

function WorldState.applyMaxZoom()
	if Config.WMaxZoom then
		if WorldState.originalMaxZoom == nil then WorldState.originalMaxZoom = LocalPlayer.CameraMaxZoomDistance end
		local value = math.max(Config.WMaxZoomDistance, LocalPlayer.CameraMinZoomDistance)
		if LocalPlayer.CameraMaxZoomDistance ~= value then pcall(function() LocalPlayer.CameraMaxZoomDistance = value end) end
	elseif WorldState.originalMaxZoom ~= nil then
		local original = WorldState.originalMaxZoom
		WorldState.originalMaxZoom = nil
		pcall(function() LocalPlayer.CameraMaxZoomDistance = original end)
	end
end

function WorldState.effect(field, className, enabled)
	local effect = WorldState[field]
	if enabled then
		if not effect or not effect.Parent then
			effect = Instance.new(className)
			effect.Name = Theme.randomName()
			effect.Parent = Lighting
			WorldState[field] = effect
		end
		return effect
	elseif effect then
		effect:Destroy()
		WorldState[field] = nil
	end
	return nil
end

function WorldState.applyWorldLighting()
	local ambienceAlpha = (Config.WAmbienceColorAlpha or 100) / 100
	local ambience = Config.WAmbience and WorldState.lightingOriginal.Ambient:Lerp(Config.WAmbienceColor, ambienceAlpha) or WorldState.lightingOriginal.Ambient
	local outdoor = Config.WAmbience and WorldState.lightingOriginal.OutdoorAmbient:Lerp(Config.WAmbienceColor, ambienceAlpha) or WorldState.lightingOriginal.OutdoorAmbient
	if Lighting.Ambient ~= ambience then Lighting.Ambient = ambience end
	if Lighting.OutdoorAmbient ~= outdoor then Lighting.OutdoorAmbient = outdoor end
	if Config.WCustomFog then
		local fogAlpha = (Config.WFogColorAlpha or 100) / 100
		local fogColor = WorldState.lightingOriginal.FogColor:Lerp(Config.WFogColor, fogAlpha)
		if Lighting.FogColor ~= fogColor then Lighting.FogColor = fogColor end
		local fogEnd = math.max(1, Config.WFogDistance)
		if Lighting.FogEnd ~= fogEnd then Lighting.FogEnd = fogEnd end
		local fogStart = math.clamp(Config.WFogStart or 0, 0, fogEnd - 1)
		if Lighting.FogStart ~= fogStart then Lighting.FogStart = fogStart end
	else
		if Lighting.FogColor ~= WorldState.lightingOriginal.FogColor then Lighting.FogColor = WorldState.lightingOriginal.FogColor end
		if Lighting.FogStart ~= WorldState.lightingOriginal.FogStart then Lighting.FogStart = WorldState.lightingOriginal.FogStart end
		if Lighting.FogEnd ~= WorldState.lightingOriginal.FogEnd then Lighting.FogEnd = WorldState.lightingOriginal.FogEnd end
	end
	local exposure = Config.WCustomExposure and Config.WExposureCompensation or WorldState.lightingOriginal.ExposureCompensation
	local brightness = Config.WCustomBrightness and Config.WBrightness or WorldState.lightingOriginal.Brightness
	local clockTime = Config.WCustomTime and Config.WClockTime or WorldState.lightingOriginal.ClockTime
	if Lighting.ExposureCompensation ~= exposure then Lighting.ExposureCompensation = exposure end
	if Lighting.Brightness ~= brightness then Lighting.Brightness = brightness end
	if Lighting.ClockTime ~= clockTime then Lighting.ClockTime = clockTime end
	local shadows = WorldState.lightingOriginal.GlobalShadows
	if Config.WNoShadows then shadows = false end
	if Lighting.GlobalShadows ~= shadows then Lighting.GlobalShadows = shadows end
	local bloom = WorldState.effect("glowEffect", "BloomEffect", Config.WGlow)
	if bloom then
		if bloom.Intensity ~= Config.WBloomIntensity then bloom.Intensity = Config.WBloomIntensity end
		if bloom.Size ~= Config.WBloomSize then bloom.Size = Config.WBloomSize end
		if bloom.Threshold ~= Config.WBloomThreshold then bloom.Threshold = Config.WBloomThreshold end
	end
	local filter = WorldState.effect("colorEffect", "ColorCorrectionEffect", Config.WColorFilter)
	if filter then
		local tint = Color3.new(1, 1, 1):Lerp(Config.WColorFilterTint, (Config.WColorFilterTintAlpha or 100) / 100)
		if filter.TintColor ~= tint then filter.TintColor = tint end
		if filter.Saturation ~= Config.WSaturation then filter.Saturation = Config.WSaturation end
		if filter.Contrast ~= Config.WContrast then filter.Contrast = Config.WContrast end
	end
	local blur = WorldState.effect("blurEffect", "BlurEffect", Config.WBlur)
	if blur and blur.Size ~= Config.WBlurSize then blur.Size = Config.WBlurSize end
end

function WorldState.lightingActive()
	return Config.WAmbience or Config.WCustomFog or Config.WCustomExposure or Config.WCustomBrightness
		or Config.WCustomTime or Config.WNoShadows or Config.WGlow or Config.WColorFilter or Config.WBlur
end

function WorldState.updateWorldStep(dt)
	WorldState.applyWorldFOV(dt)
	WorldState.applyMaxZoom()
	local lightingOn = WorldState.lightingActive() and true or false
	local nowWorld = clock()
	if lightingOn ~= WorldState.lightingWas or (lightingOn and nowWorld >= (WorldState.lightingNext or 0)) then
		WorldState.lightingWas = lightingOn
		WorldState.lightingNext = nowWorld + 0.2
		WorldState.applyWorldLighting()
	end
	if Config.WFreecamEnabled ~= WorldState.freecam.active then WorldState.setFreecam(Config.WFreecamEnabled) end
	if Config.WFreecamLockCharacter then WorldState.setCharacterLock(true) else WorldState.setCharacterLock(false) end
	local okX, errX = pcall(WorldState.xrayStep)
	if not okX and not WorldState.xrayWarned then
		WorldState.xrayWarned = true
		warn("[Logic X-Ray] " .. tostring(errX))
	end
	if not WorldState.freecam.active then return end
	local camera = workspace.CurrentCamera
	if not camera then return end
	local delta = UserInputService:GetMouseDelta()
	local sensitivity = 0.002 * (Config.WFreecamSensitivity or 1)
	local invert = Config.WFreecamInvertY and -1 or 1
	WorldState.freecam.yaw -= delta.X * sensitivity
	WorldState.freecam.pitch = math.clamp(WorldState.freecam.pitch - delta.Y * sensitivity * invert, -1.55, 1.55)
	local rotation = CFrame.Angles(0, WorldState.freecam.yaw, 0) * CFrame.Angles(WorldState.freecam.pitch, 0, 0)
	local move = Vector3.zero
	if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += Vector3.new(0, 0, -1) end
	if UserInputService:IsKeyDown(Enum.KeyCode.S) then move += Vector3.new(0, 0, 1) end
	if UserInputService:IsKeyDown(Enum.KeyCode.A) then move += Vector3.new(-1, 0, 0) end
	if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += Vector3.new(1, 0, 0) end
	if UserInputService:IsKeyDown(Enum.KeyCode.E) then move += Vector3.new(0, 1, 0) end
	if UserInputService:IsKeyDown(Enum.KeyCode.Q) then move += Vector3.new(0, -1, 0) end
	local speed = Config.WFreecamSpeed * 16
	if UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then speed *= Config.WFreecamBoost or 3 end
	local velocity = move.Magnitude > 0 and rotation:VectorToWorldSpace(move.Unit) * speed or Vector3.zero
	if Config.WFreecamSmooth then
		velocity = (WorldState.freecam.velocity or Vector3.zero):Lerp(velocity, math.min(1, dt * 6))
	end
	WorldState.freecam.velocity = velocity
	WorldState.freecam.position += velocity * dt
	camera.CameraType = Enum.CameraType.Scriptable
	camera.CFrame = CFrame.new(WorldState.freecam.position) * rotation
end

WorldState.xrayState = { cover = setmetatable({}, { __mode = "k" }), ghosts = {}, labels = {}, views = {}, class = setmetatable({}, { __mode = "k" }), next = 0, classReset = 0 }

function WorldState.xrayClassify(part)
	local x = WorldState.xrayState
	local c = x.class[part]
	if c ~= nil then return c end
	c = "wall"
	local tool = part:FindFirstAncestorWhichIsA("Tool")
	if tool then
		c = tool
	else
		local node = part.Parent
		while node and node ~= workspace do
			if node:IsA("Model") and node:FindFirstChildOfClass("Humanoid") then
				c = "skip"
				break
			end
			node = node.Parent
		end
		if c == "wall" then
			local model = part.Parent
			local owner = model and model:IsA("Model") and model ~= workspace and model or nil
			local use = part:FindFirstChildWhichIsA("ProximityPrompt", true) or part:FindFirstChildWhichIsA("ClickDetector")
			if not use and owner then
				use = owner:FindFirstChildWhichIsA("ProximityPrompt") or owner:FindFirstChildWhichIsA("ClickDetector")
			end
			if use or (not part.Anchored and part.Size.Magnitude < 14) then
				c = owner or part
			end
		end
	end
	x.class[part] = c
	return c
end

function WorldState.xrayView(kind)
	local x = WorldState.xrayState
	local v = x.views[kind]
	if v and v.vp.Parent then return v end
	local vp = Instance.new("ViewportFrame")
	vp.Name = Theme.randomName()
	vp.Size = UDim2.fromScale(1, 1)
	vp.BackgroundTransparency = 1
	vp.BorderSizePixel = 0
	vp.Active = false
	vp.ZIndex = 0
	vp.Visible = false
	vp.Ambient = Color3.fromRGB(170, 170, 170)
	vp.LightColor = Color3.fromRGB(150, 150, 150)
	vp.LightDirection = Vector3.new(-0.4, -1, -0.6)
	vp.Parent = Visuals2D.overlay
	local cam = Instance.new("Camera")
	cam.Parent = vp
	vp.CurrentCamera = cam
	v = { vp = vp, cam = cam }
	x.views[kind] = v
	return v
end

function WorldState.xrayHost()
	local x = WorldState.xrayState
	if x.folder and x.folder.Parent then return x.folder end
	local f = Instance.new("Folder")
	f.Name = Theme.randomName()
	f:SetAttribute(Theme.instTag, Theme.runId)
	f.Parent = Gui
	x.folder = f
	return f
end

function WorldState.xrayClear()
	local x = WorldState.xrayState
	x.active, x.next = false, 0
	for _, g in pairs(x.ghosts) do WorldState.xrayDrop(g) end
	table.clear(x.ghosts)
	WorldState.xrayTint(nil)
	table.clear(x.cover)
	for _, tag in pairs(x.labels) do tag:Destroy() end
	table.clear(x.labels)
	for _, v in pairs(x.views) do v.vp.Visible = false end
end

WorldState.xrayDetail = {
	Low = { min = 4, cap = 120, mass = 6, step = 6, cells = 3, rays = 900 },
	Medium = { min = 2, cap = 260, mass = 16, step = 4, cells = 5, rays = 1800 },
	High = { min = 1, cap = 450, mass = 40, step = 2.5, cells = 8, rays = 3200 },
	Max = { min = 0, cap = 800, mass = math.huge, step = 1.5, cells = 12, rays = 5000 },
}

function WorldState.xrayUnmark(g)
	if g.marks then
		for _, m in ipairs(g.marks) do m:Destroy() end
		table.clear(g.marks)
	end
	g.markKey = nil
end

function WorldState.xrayDrop(g)
	for _, piece in ipairs(g.pieces) do piece[1]:Destroy() end
	table.clear(g.pieces)
	WorldState.xrayUnmark(g)
end

function WorldState.xrayCorners(cf, size)
	local h = size * 0.5
	local corners = {}
	for i = 0, 7 do
		local sx = i % 2 == 0 and -1 or 1
		local sy = math.floor(i / 2) % 2 == 0 and -1 or 1
		local sz = math.floor(i / 4) == 0 and -1 or 1
		corners[i + 1] = (cf * CFrame.new(sx * h.X, sy * h.Y, sz * h.Z)).Position
	end
	return corners
end

function WorldState.xrayTint(list)
	local x = WorldState.xrayState
	local tints = x.tints
	if not tints then
		tints = {}
		x.tints = tints
	end
	local color = Config.WXRayObstacleColor or Color3.fromRGB(14, 15, 19)
	local alpha = 1 - math.clamp((Config.WXRayObstacleOpacity or 35) / 100, 0, 1)
	local keep, highlights = {}, 0
	for _, t in pairs(tints) do
		if not t.box then highlights += 1 end
	end
	for _, part in ipairs(list or {}) do
		local t = tints[part]
		if t and not t.inst.Parent then
			tints[part] = nil
			t = nil
		end
		if not t then
			if part:IsA("Part") and part.Shape == Enum.PartType.Block then
				local box = Instance.new("BoxHandleAdornment")
				box.AlwaysOnTop = false
				box.ZIndex = 0
				box.Adornee = part
				box.Parent = WorldState.xrayHost()
				t = { inst = box, box = true }
			elseif highlights < 20 then
				local hl = Instance.new("Highlight")
				hl.DepthMode = Enum.HighlightDepthMode.Occluded
				hl.OutlineTransparency = 1
				hl.Adornee = part
				hl.Parent = WorldState.xrayHost()
				highlights += 1
				t = { inst = hl }
			end
			tints[part] = t
		end
		if t then
			keep[part] = true
			local inst = t.inst
			if t.box then
				local size = part.Size + Vector3.new(0.06, 0.06, 0.06)
				if inst.Size ~= size then inst.Size = size end
				if inst.Color3 ~= color then inst.Color3 = color end
				if inst.Transparency ~= alpha then inst.Transparency = alpha end
			else
				if inst.FillColor ~= color then inst.FillColor = color end
				if inst.FillTransparency ~= alpha then inst.FillTransparency = alpha end
			end
		end
	end
	for part, t in pairs(tints) do
		if not keep[part] then
			t.inst:Destroy()
			tints[part] = nil
		end
	end
end

function WorldState.xrayMark(g, part, style, vcolor)
	g.marks = g.marks or {}
	local host = WorldState.xrayHost()
	local function edges(corners, color, thickness, transparency)
		for i = 0, 7 do
			for _, bit in ipairs({ 1, 2, 4 }) do
				if math.floor(i / bit) % 2 == 0 then
					local a, b = corners[i + 1], corners[i + bit + 1]
					local length = (b - a).Magnitude
					if length > 0.01 then
						local line = Instance.new("LineHandleAdornment")
						line.Adornee = part
						line.CFrame = CFrame.lookAt(a, b)
						line.Length = length
						line.Thickness = thickness
						line.Color3 = color
						line.Transparency = transparency
						line.AlwaysOnTop = true
						line.ZIndex = 5
						line.Parent = host
						g.marks[#g.marks + 1] = line
					end
				end
			end
		end
	end
	if style == "Dots" or style == "Wireframe" then
		for _, piece in ipairs(g.pieces) do
			local corners = WorldState.xrayCorners(piece[2], piece[3] or part.Size)
			for _, corner in ipairs(corners) do
				local dot = Instance.new("SphereHandleAdornment")
				dot.Adornee = part
				dot.CFrame = CFrame.new(corner)
				dot.Radius = 0.14
				dot.Color3 = vcolor
				dot.AlwaysOnTop = true
				dot.ZIndex = 6
				dot.Parent = host
				g.marks[#g.marks + 1] = dot
			end
			if style == "Wireframe" then edges(corners, vcolor, 1, 0.25) end
		end
	end
end



function WorldState.xrayRay(origin, target, part, owner, params, budget)
	local dir = target - origin
	local dist = dir.Magnitude
	if dist < 0.05 then return false end
	local unit = dir / dist
	local from, left = origin, dist + 0.25
	for _ = 1, 4 do
		budget.n -= 1
		local hit = workspace:Raycast(from, unit * left, params)
		if not hit then return false end
		local inst = hit.Instance
		if inst == part or (owner and inst:IsDescendantOf(owner)) then return false end
		if inst.Transparency < 0.9 then
			if budget.obs and not inst:IsA("Terrain") then budget.obs[inst] = true end
			return true
		end
		local moved = (hit.Position - from).Magnitude + 0.02
		from = hit.Position + unit * 0.02
		left -= moved
		if left <= 0 then return false end
	end
	return true
end

function WorldState.xrayCover(origin, part, owner, params, detail, budget)
	local cf, size = part.CFrame, part.Size
	local rel = cf:PointToObjectSpace(origin)
	local dims = { size.X, size.Y, size.Z }
	local relv = { rel.X, rel.Y, rel.Z }
	local n, best = 1, -1
	for axis = 1, 3 do
		local r = math.abs(relv[axis]) / math.max(dims[axis] * 0.5, 0.01)
		if r > best then n, best = axis, r end
	end
	if best <= 1 then return nil end
	local u, v = n % 3 + 1, (n + 1) % 3 + 1
	local blocky = part:IsA("Part") and part.Shape == Enum.PartType.Block
	local nu = math.clamp(math.ceil(dims[u] / detail.step), 1, detail.cells)
	local nv = math.clamp(math.ceil(dims[v] / detail.step), 1, detail.cells)
	if not blocky then nu, nv = math.min(nu, 3), math.min(nv, 3) end
	if budget.n < nu * nv * 2 then nu, nv = 1, 1 end
	if budget.n <= 0 then return nil end
	local face = (relv[n] >= 0 and 1 or -1) * (dims[n] * 0.5 + 0.05)
	local hidden, count = {}, 0
	for j = 1, nv do
		for i = 1, nu do
			local p = { 0, 0, 0 }
			p[n] = face
			p[u] = -dims[u] * 0.5 + (i - 0.5) * dims[u] / nu
			p[v] = -dims[v] * 0.5 + (j - 0.5) * dims[v] / nv
			if WorldState.xrayRay(origin, cf:PointToWorldSpace(Vector3.new(p[1], p[2], p[3])), part, owner, params, budget) then
				hidden[(j - 1) * nu + i] = true
				count += 1
			end
		end
	end
	if count == 0 then return nil end
	if count == nu * nv or not blocky then return "full", "full" end
	local blocks, key = {}, { nu .. "x" .. nv }
	local cu, cv = dims[u] / nu, dims[v] / nv
	for j = 1, nv do
		local i = 1
		while i <= nu do
			if hidden[(j - 1) * nu + i] then
				local i1 = i
				while i1 < nu and hidden[(j - 1) * nu + i1 + 1] do i1 += 1 end
				local c, sz = { 0, 0, 0 }, { 0, 0, 0 }
				c[u] = -dims[u] * 0.5 + (i - 1 + i1) * 0.5 * cu
				c[v] = -dims[v] * 0.5 + (j - 0.5) * cv
				sz[n], sz[u], sz[v] = dims[n], (i1 - i + 1) * cu, cv
				blocks[#blocks + 1] = { CFrame.new(c[1], c[2], c[3]), Vector3.new(sz[1], sz[2], sz[3]) }
				key[#key + 1] = j .. ":" .. i .. "-" .. i1
				i = i1 + 1
			else
				i += 1
			end
		end
	end
	return blocks, table.concat(key, ",")
end

function WorldState.xrayTest(origin, part, owner, params, detail, budget, now)
	local cache = WorldState.xrayState.cover
	local c = cache[part]
	if not (c and now - c.t < 1 and (c.o - origin).Magnitude < 0.3 and c.cf == part.CFrame) then
		local obs = {}
		budget.obs = obs
		local r, k = WorldState.xrayCover(origin, part, owner, params, detail, budget)
		budget.obs = nil
		c = { t = now, o = origin, cf = part.CFrame, r = r, k = k, obs = obs }
		cache[part] = c
	end
	if budget.all then
		for inst in pairs(c.obs) do budget.all[inst] = true end
	end
	return c.r, c.k
end

function WorldState.xrayScan(now, camera)
	local x = WorldState.xrayState
	local root = WorldState.localRootPart()
	if not root then return end
	local char = LocalPlayer.Character
	local params = x.params
	if not params then
		params = OverlapParams.new()
		params.FilterType = Enum.RaycastFilterType.Exclude
		params.MaxParts = 4000
		x.params = params
		local rp = RaycastParams.new()
		rp.FilterType = Enum.RaycastFilterType.Exclude
		rp.IgnoreWater = true
		x.rayParams = rp
	end
	if x.filterChar ~= char then
		x.filterChar = char
		params.FilterDescendantsInstances = char and { char } or {}
		x.rayParams.FilterDescendantsInstances = char and { char } or {}
	end
	local center = root.Position
	local radius = math.clamp(Config.WXRayRadius or 80, 10, 400)
	local ok, found = pcall(workspace.GetPartBoundsInRadius, workspace, center, radius, params)
	if not ok or type(found) ~= "table" then return end
	if now > x.classReset then
		x.classReset = now + 5
		table.clear(x.class)
	end
	local detail = WorldState.xrayDetail[Config.WXRayDetail] or WorldState.xrayDetail.Medium
	local objectsOn = Config.WXRayWalls ~= false
	local floors = Config.WXRayFloor == true
	local itemsOn = Config.WXRayItems ~= false
	local hiddenOnly = Config.WXRayOccludedOnly ~= false
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	local feet = center.Y - ((hum and hum.HipHeight or 2) + root.Size.Y * 0.5) + 0.75
	local objects, owners, small = {}, {}, {}
	for _, part in ipairs(found) do
		if part:IsA("BasePart") and not part:IsA("Terrain") and part.Transparency < 0.95 then
			local c = WorldState.xrayClassify(part)
			if c == "wall" then
				if objectsOn then
					local size = part.Size
					local big = math.max(size.X, size.Y, size.Z)
					if big >= detail.min then
						local cf, half = part.CFrame, size * 0.5
						local top = cf.Y + math.abs(cf.RightVector.Y) * half.X + math.abs(cf.UpVector.Y) * half.Y + math.abs(cf.LookVector.Y) * half.Z
						if floors or top > feet then
							local e = { part = part, d = (part.Position - center).Magnitude, big = big }
							objects[#objects + 1] = e
							if big < 2 and part.Parent then small[part.Parent] = (small[part.Parent] or 0) + 1 end
						end
					end
				end
			elseif c ~= "skip" and itemsOn then
				local entry = owners[c]
				local d = (part.Position - center).Magnitude
				if not entry then
					entry = { owner = c, parts = {}, d = d, part = part }
					owners[c] = entry
				end
				if #entry.parts < 24 then table.insert(entry.parts, part) end
				if d < entry.d then entry.d, entry.part = d, part end
			end
		end
	end
	table.sort(objects, function(a, b) return a.d < b.d end)
	local itemList = {}
	for _, entry in pairs(owners) do itemList[#itemList + 1] = entry end
	table.sort(itemList, function(a, b) return a.d < b.d end)

	local origin = camera.CFrame.Position
	local rayParams = x.rayParams
	local want, fades = {}, {}
	local fade = Config.WXRayFade ~= false
	local shown, partly, hiddenItems, taken = 0, 0, 0, 0
	local budget = { n = detail.rays, all = {} }
	local order = {}
	for _, e in ipairs(objects) do
		if taken >= detail.cap then break end
		local crowded = e.big < 2 and e.part.Parent and (small[e.part.Parent] or 0) > detail.mass
		if not crowded then
			taken += 1
			local r, k = "full", "full"
			if hiddenOnly then r, k = WorldState.xrayTest(origin, e.part, nil, rayParams, detail, budget, now) end
			if r then
				want[e.part] = { kind = "objects", blocks = r ~= "full" and r or nil, key = k }
				order[#order + 1] = e.part
				fades[e.part] = fade and math.clamp(e.d / radius, 0, 1) * 0.75 or 0
				shown += 1
				if r ~= "full" then partly += 1 end
			end
		end
	end
	local keepLabels = {}
	local labels = Config.WXRayLabels ~= false
	local color = Config.WXRayItemColor or Color3.new(1, 1, 1)
	for i = 1, math.min(#itemList, 40) do
		local e = itemList[i]
		local any = false
		for _, part in ipairs(e.parts) do
			local r, k = "full", "full"
			if hiddenOnly then r, k = WorldState.xrayTest(origin, part, e.owner, rayParams, detail, budget, now) end
			if r then
				any = true
				want[part] = { kind = "items", blocks = r ~= "full" and r or nil, key = k }
				order[#order + 1] = part
				fades[part] = fade and math.clamp(e.d / radius, 0, 1) * 0.5 or 0
			end
		end
		if any then
			hiddenItems += 1
			if labels then
				local cf, size = e.part.CFrame, e.part.Size
				if e.owner:IsA("Model") then
					local okBox, a, b = pcall(e.owner.GetBoundingBox, e.owner)
					if okBox then cf, size = a, b end
				end
				local tag = x.labels[e.owner]
				if not tag or not tag.Parent then
					tag = Instance.new("BillboardGui")
					tag.AlwaysOnTop = true
					tag.Size = UDim2.fromOffset(180, 16)
					tag.LightInfluence = 0
					local text = Instance.new("TextLabel")
					text.Name = "Text"
					text.Size = UDim2.fromScale(1, 1)
					text.BackgroundTransparency = 1
					Theme.label(text, 14, color)
					text.Parent = tag
					tag.Parent = WorldState.xrayHost()
					x.labels[e.owner] = tag
				end
				keepLabels[e.owner] = true
				if tag.Adornee ~= e.part then tag.Adornee = e.part end
				tag.StudsOffsetWorldSpace = cf.Position - e.part.Position + Vector3.new(0, size.Y * 0.5 + 0.9, 0)
				local text = tag:FindFirstChild("Text")
				if text then
					text.TextColor3 = color
					text.Text = string.format("%s  %d", e.owner.Name, math.floor(e.d + 0.5))
				end
			end
		end
	end
	for owner, tag in pairs(x.labels) do
		if not keepLabels[owner] then
			tag:Destroy()
			x.labels[owner] = nil
		end
	end

	if hiddenOnly and Config.WXRayObstacle ~= false then
		local obstacles = {}
		for inst in pairs(budget.all) do
			if not want[inst] and inst.Parent and WorldState.xrayClassify(inst) ~= "skip" then
				obstacles[#obstacles + 1] = { inst, (inst.Position - center).Magnitude }
			end
		end
		table.sort(obstacles, function(a, b) return a[2] < b[2] end)
		local tintList = {}
		for i = 1, math.min(#obstacles, 150) do tintList[i] = obstacles[i][1] end
		WorldState.xrayTint(tintList)
	else
		WorldState.xrayTint(nil)
	end
	for part, g in pairs(x.ghosts) do
		local w = want[part]
		if not w or w.kind ~= g.kind or w.key ~= g.key or not part.Parent then
			WorldState.xrayDrop(g)
			x.ghosts[part] = nil
		end
	end
	local base = Config.WXRayLayers == "Single" and 0 or 0.45
	local spawn = 220
	for part, w in pairs(want) do
		local g = x.ghosts[part]
		if not g and spawn > 0 then
			local vp = WorldState.xrayView(w.kind).vp
			g = { kind = w.kind, key = w.key, pieces = {} }
			if w.blocks then
				for _, b in ipairs(w.blocks) do
					local block = Instance.new("Part")
					block.Anchored = true
					block.CanCollide = false
					block.CanQuery = false
					block.CanTouch = false
					block.CastShadow = false
					block.Material = Enum.Material.SmoothPlastic
					block.TopSurface = Enum.SurfaceType.Smooth
					block.BottomSurface = Enum.SurfaceType.Smooth
					block.Color = Color3.new(1, 1, 1)
					block.Size = b[2]
					block.Parent = vp
					g.pieces[#g.pieces + 1] = { block, b[1], b[2] }
				end
			else
				g.pieces[1] = { H2D.lim.ghostClone(part, vp), CFrame.new(), part.Size }
			end
			spawn -= #g.pieces
			x.ghosts[part] = g
		end
		if g then
			local t = math.floor(math.clamp(base + (fades[part] or 0) * (1 - base), 0, 0.97) * 20 + 0.5) / 20
			local cf = part.CFrame
			for _, piece in ipairs(g.pieces) do
				local inst = piece[1]
				inst.CFrame = cf * piece[2]
				if inst.Transparency ~= t then inst.Transparency = t end
			end
		end
	end
	local vstyle = Config.WXRayVertices or "Dots"
	local vcolor = Config.WXRayVertexColor or Color3.new(1, 1, 1)
	local marked = 0
	for _, part in ipairs(order) do
		local g = x.ghosts[part]
		if g then
			marked += 1
			local style = marked <= (vstyle == "Wireframe" and 50 or 100) and vstyle or "Off"
			local mk = style .. g.key .. tostring(vcolor)
			if g.markKey ~= mk then
				WorldState.xrayUnmark(g)
				g.markKey = mk
				WorldState.xrayMark(g, part, style, vcolor)
			end
		end
	end
	x.stats = { objects = shown, items = hiddenItems }
	local stat = x.statLabel
	if stat and stat.Parent then
		stat.Text = hiddenOnly and string.format("%d hidden objects (%d partly), %d hidden items", shown, partly, hiddenItems)
			or string.format("Everything: %d objects, %d items", shown, hiddenItems)
	end
end

function WorldState.xrayStep()
	local x = WorldState.xrayState
	if not Config.WXRay then
		if x.active then
			WorldState.xrayClear()
			local stat = x.statLabel
			if stat and stat.Parent then stat.Text = "X-Ray is off." end
		end
		return
	end
	x.active = true
	local camera = workspace.CurrentCamera
	if not camera then return end
	local now = clock()
	if now >= x.next then
		x.next = now + math.clamp(Config.WXRayRate or 200, 50, 1000) / 1000
		WorldState.xrayScan(now, camera)
	end
	local objectsView = WorldState.xrayView("objects")
	local itemsView = WorldState.xrayView("items")
	objectsView.vp.ZIndex, itemsView.vp.ZIndex = 1, 2
	local shaded = Config.WXRayStyle ~= "Flat"
	for _, v in ipairs({ objectsView, itemsView }) do
		v.cam.CFrame = camera.CFrame
		if v.cam.FieldOfView ~= camera.FieldOfView then v.cam.FieldOfView = camera.FieldOfView end
		if v.shade ~= shaded then
			v.shade = shaded
			if shaded then
				v.vp.Ambient = Color3.fromRGB(150, 150, 150)
				v.vp.LightColor = Color3.fromRGB(170, 170, 170)
			else
				v.vp.Ambient = Color3.new(1, 1, 1)
				v.vp.LightColor = Color3.new(0, 0, 0)
			end
		end
	end
	local objectsOn = Config.WXRayWalls ~= false
	objectsView.vp.Visible = objectsOn
	if objectsOn then
		objectsView.vp.ImageColor3 = Config.WXRayWallColor or Color3.fromRGB(150, 160, 175)
		local userT = math.clamp((Config.WXRayTransparency or 75) / 100, 0, 0.98)
		if Config.WXRayLayers ~= "Single" then userT = math.clamp(1 - (1 - userT) / 0.55, 0, 0.98) end
		objectsView.vp.ImageTransparency = userT
	end
	local itemsOn = Config.WXRayItems ~= false
	itemsView.vp.Visible = itemsOn
	if itemsOn then
		itemsView.vp.ImageColor3 = Config.WXRayItemColor or Color3.new(1, 1, 1)
		itemsView.vp.ImageTransparency = 1 - math.clamp((Config.WXRayItemOpacity or 65) / 100, 0.05, 1)
		for part, g in pairs(x.ghosts) do
			if g.kind == "items" and part.Parent then
				local cf = part.CFrame
				for _, piece in ipairs(g.pieces) do piece[1].CFrame = cf * piece[2] end
			end
		end
	end
end

WorldState.afk = { input = clock(), click = clock(), last = nil }

function WorldState.afkClick()
	local A = WorldState.afk
	A.click = clock()
	A.last = os.date("%H:%M:%S")
	pcall(function()
		local vu = game:GetService("VirtualUser")
		vu:CaptureController()
		vu:ClickButton2(Vector2.new())
	end)
	if A.label and A.label.Parent then A.label.Text = "Last idle click: " .. A.last end
end

bind(LocalPlayer.Idled, function()
	if Config.MAntiAFK then WorldState.afkClick() end
end)

bind(UserInputService.InputBegan, function(input)
	local t = input.UserInputType
	if t == Enum.UserInputType.Keyboard or t == Enum.UserInputType.MouseButton1 or t == Enum.UserInputType.MouseButton2
		or t == Enum.UserInputType.Touch or t == Enum.UserInputType.Gamepad1 then
		WorldState.afk.input = clock()
	end
end)

task.spawn(function()
	while Screen.Parent do
		task.wait(1)
		local A = WorldState.afk
		if Config.MAntiAFK then
			local every = math.clamp(Config.MAntiAFKInterval or 120, 30, 1080)
			local now = clock()
			if now - A.input >= every and now - A.click >= every then WorldState.afkClick() end
		end
	end
end)

WorldState.avatar = { look = nil, items = {} }

function WorldState.avatarStatus(text)
	local label = WorldState.avatar.label
	if label and label.Parent then label.Text = text end
end

function WorldState.loadAsset(id)
	local ok, objects = pcall(function() return game:GetObjects("rbxassetid://" .. id) end)
	if ok and type(objects) == "table" and objects[1] then return objects end
	local okInsert, model = pcall(function() return game:GetService("InsertService"):LoadAsset(id) end)
	if okInsert and model then return { model } end
	return nil
end

function WorldState.avatarItem(char, hum, item)
	if item:IsA("Accoutrement") then
		local ok = pcall(hum.AddAccessory, hum, item)
		if not ok then item.Parent = char end
		return true
	elseif item:IsA("Shirt") or item:IsA("Pants") or item:IsA("ShirtGraphic") or item:IsA("BodyColors") then
		local old = char:FindFirstChildOfClass(item.ClassName)
		if old then old:Destroy() end
		item.Parent = char
		return true
	elseif item:IsA("Decal") and item.Name:lower() == "face" then
		local head = char:FindFirstChild("Head")
		local face = head and head:FindFirstChildWhichIsA("Decal")
		if face then
			face.Texture = item.Texture
			return true
		end
		return false
	elseif item:IsA("CharacterMesh") then
		if hum.RigType == Enum.HumanoidRigType.R6 then
			item.Parent = char
			return true
		end
		return false
	end
	local any = false
	for _, child in ipairs(item:GetChildren()) do
		if WorldState.avatarItem(char, hum, child) then any = true end
	end
	return any
end

function WorldState.avatarStrip(char)
	for _, d in ipairs(char:GetChildren()) do
		if d:IsA("Accoutrement") or d:IsA("Shirt") or d:IsA("Pants") or d:IsA("ShirtGraphic")
			or d:IsA("BodyColors") or d:IsA("CharacterMesh") then
			d:Destroy()
		end
	end
end

function WorldState.avatarApply(char)
	local A = WorldState.avatar
	char = char or LocalPlayer.Character
	local hum = char and char:FindFirstChildOfClass("Humanoid")
	if not hum then return false end
	if A.look then
		WorldState.avatarStrip(char)
		WorldState.avatarItem(char, hum, A.look:Clone())
	end
	for _, item in ipairs(A.items) do
		WorldState.avatarItem(char, hum, item:Clone())
	end
	return true
end

function WorldState.avatarCopy()
	local name = tostring(Config.AvatarUsername or ""):match("^%s*(.-)%s*$")
	if name == "" then
		WorldState.avatarStatus("Type a username first.")
		return
	end
	WorldState.avatarStatus("Loading " .. name .. "...")
	task.spawn(function()
		local okId, id = pcall(Players.GetUserIdFromNameAsync, Players, name)
		if not okId or not id then
			WorldState.avatarStatus("Username not found: " .. name)
			return
		end
		local okLook, look = pcall(Players.GetCharacterAppearanceAsync, Players, id)
		if not okLook or not look then
			WorldState.avatarStatus("Could not load the avatar of " .. name .. ".")
			return
		end
		WorldState.avatar.look = look
		table.clear(WorldState.avatar.items)
		if WorldState.avatarApply() then
			WorldState.avatarStatus("Wearing " .. name .. "'s avatar.")
		else
			WorldState.avatarStatus("Saved. It will be applied when you spawn.")
		end
	end)
end

function WorldState.avatarAdd()
	local id = tostring(Config.AvatarAssetId or ""):match("%d+")
	if not id then
		WorldState.avatarStatus("Paste a numeric asset ID first.")
		return
	end
	WorldState.avatarStatus("Loading item " .. id .. "...")
	task.spawn(function()
		local objects = WorldState.loadAsset(id)
		local char = LocalPlayer.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		if not objects then
			WorldState.avatarStatus("Item " .. id .. " could not be loaded.")
			return
		end
		if not hum then
			WorldState.avatarStatus("Spawn first, then add the item.")
			return
		end
		local any = false
		for _, object in ipairs(objects) do
			local copy = object:Clone()
			if WorldState.avatarItem(char, hum, object) then
				any = true
				table.insert(WorldState.avatar.items, copy)
			end
		end
		WorldState.avatarStatus(any and ("Added item " .. id .. ".") or ("Item " .. id .. " is not something you can wear."))
	end)
end

function WorldState.avatarReset()
	local A = WorldState.avatar
	A.look = nil
	table.clear(A.items)
	WorldState.avatarStatus("Restoring your avatar...")
	task.spawn(function()
		local char = LocalPlayer.Character
		local hum = char and char:FindFirstChildOfClass("Humanoid")
		local ok, look = pcall(Players.GetCharacterAppearanceAsync, Players, LocalPlayer.UserId)
		if not ok or not look or not hum then
			WorldState.avatarStatus("Your avatar comes back on your next respawn.")
			return
		end
		WorldState.avatarStrip(char)
		WorldState.avatarItem(char, hum, look)
		WorldState.avatarStatus("Your own avatar is back.")
	end)
end

bind(LocalPlayer.CharacterAdded, function(char)
	local A = WorldState.avatar
	if not Config.AvatarKeep or (not A.look and #A.items == 0) then return end
	task.spawn(function()
		char:WaitForChild("Humanoid", 10)
		task.wait(0.5)
		if char.Parent then WorldState.avatarApply(char) end
	end)
end)

function WorldState.gotoWaypoint()
	local waypoint = WorldState.waypoints[Config.WWaypointSelected]
	local root = WorldState.localRootPart()
	if not waypoint or not root then return end
	if WorldState.activeTween then WorldState.activeTween:Cancel() WorldState.activeTween = nil end
	if Config.WWaypointTween then
		local distance = (root.Position - waypoint.CFrame.Position).Magnitude
		local duration = distance / math.max(1, Config.WWaypointTweenSpeed)
		WorldState.activeTween = TweenService:Create(root, TweenInfo.new(duration, Enum.EasingStyle.Linear), { CFrame = waypoint.CFrame })
		WorldState.activeTween:Play()
	else
		root.CFrame = waypoint.CFrame
	end
end

function WorldState.createWaypoint()
	local root = WorldState.localRootPart()
	if not root then return end
	local name = tostring(Config.WWaypointName or ""):match("^%s*(.-)%s*$")
	if name == "" then name = "Waypoint " .. tostring(math.max(1, #WorldState.waypointOptions)) end
	WorldState.waypoints[name] = { CFrame = root.CFrame }
	if not table.find(WorldState.waypointOptions, name) then table.insert(WorldState.waypointOptions, name) end
	Config.WWaypointSelected = name
	refreshAll()
end

function WorldState.updateWaypoint()
	local waypoint = WorldState.waypoints[Config.WWaypointSelected]
	local root = WorldState.localRootPart()
	if not waypoint or not root then return end
	waypoint.CFrame = root.CFrame
end

function WorldState.removeWaypoint()
	local name = Config.WWaypointSelected
	if not WorldState.waypoints[name] then return end
	WorldState.waypoints[name] = nil
	for i = #WorldState.waypointOptions, 1, -1 do
		if WorldState.waypointOptions[i] == name then table.remove(WorldState.waypointOptions, i) end
	end
	if #WorldState.waypointOptions == 0 then WorldState.waypointOptions[1] = "No Saved Waypoints" end
	Config.WWaypointSelected = WorldState.waypointOptions[1]
	refreshAll()
end

function WorldState.clickTeleport()
	local character = LocalPlayer.Character
	local root = WorldState.localRootPart()
	local camera = workspace.CurrentCamera
	if not (character and root and camera) then return end
	local m = UserInputService:GetMouseLocation()
	local ok, ray = pcall(camera.ViewportPointToRay, camera, m.X, m.Y)
	if not ok or not ray then return end
	local params = RaycastParams.new()
	params.FilterType = Enum.RaycastFilterType.Exclude
	local exclude = { character, camera }
	params.FilterDescendantsInstances = exclude
	local origin, direction = ray.Origin, ray.Direction * 5000
	local result
	for _ = 1, 8 do
		result = workspace:Raycast(origin, direction, params)
		if not result then return end
		local hit = result.Instance
		local model = hit:FindFirstAncestorOfClass("Model")
		local isCharacter = model and model:FindFirstChildOfClass("Humanoid") ~= nil
		if hit:IsA("BasePart") and (hit.Transparency >= 0.95 or not hit.CanCollide) or isCharacter then
			exclude[#exclude + 1] = isCharacter and model or hit
			params.FilterDescendantsInstances = exclude
		else
			break
		end
	end
	if not result then return end
	local humanoid = character:FindFirstChildOfClass("Humanoid")
	local lift = root.Size.Y * 0.5 + (humanoid and humanoid.RigType == Enum.HumanoidRigType.R15 and humanoid.HipHeight or 2) + 0.2
	local look = camera.CFrame.LookVector
	local flat = Vector3.new(look.X, 0, look.Z)
	local target = result.Position + result.Normal * 0.05 + Vector3.new(0, lift, 0)
	local cf = flat.Magnitude > 0.01 and CFrame.lookAt(target, target + flat.Unit) or (CFrame.new(target) * root.CFrame.Rotation)
	root.AssemblyLinearVelocity = Vector3.zero
	root.AssemblyAngularVelocity = Vector3.zero
	local offset = root.CFrame:ToObjectSpace(character:GetPivot())
	character:PivotTo(cf * offset)
end

bind(Players.PlayerRemoving, Visuals2D.clearVisualRecord)
bind(UserInputService.InputBegan, function(input, processed)
	if processed or UserInputService:GetFocusedTextBox() then return end

	if input.UserInputType == Enum.UserInputType.MouseButton1 and Config.WFreecamTeleportOnClick then
		if Theme.pointerOverUI and Theme.pointerOverUI() then return end
		WorldState.clickTeleport()
	end
end)

Visuals2D.colorPresets = {
	Color3.fromRGB(255, 255, 255), Color3.fromRGB(255, 70, 70), Color3.fromRGB(0, 255, 0),
	Color3.fromRGB(0, 170, 255), Color3.fromRGB(255, 210, 0), Color3.fromRGB(190, 90, 255),
	Color3.fromRGB(0, 255, 220), Color3.fromRGB(255, 130, 0),
}

function Visuals2D.placePicker()
	local picker = Visuals2D.activePicker
	if not picker then return end
	if not picker.Parent then
		Visuals2D.activePicker = nil
		return
	end
	if picker.Visible ~= WindowShown then picker.Visible = WindowShown end
	local origin = Screen.AbsolutePosition
	local wpos, wsize = Window.AbsolutePosition, Window.AbsoluteSize
	local x = wpos.X + wsize.X - origin.X + 4 * WindowScale.Scale
	local y = wpos.Y - origin.Y
	local P = Visuals2D.preview
	if P and P.panel and P.panel.Visible then
		y += P.panel.AbsoluteSize.Y + 6
	end
	local ss, ps = Screen.AbsoluteSize, picker.AbsoluteSize
	x = math.clamp(x, 0, math.max(0, ss.X - ps.X))
	y = math.clamp(y, 0, math.max(0, ss.Y - ps.Y))
	x, y = math.floor(x + 0.5), math.floor(y + 0.5)
	if Visuals2D.pickerX ~= x or Visuals2D.pickerY ~= y then
		Visuals2D.pickerX, Visuals2D.pickerY = x, y
		picker.Position = UDim2.fromOffset(x, y)
	end
end

function Visuals2D.createColorButton(page, text, key)
	table.insert(page.keys, key)
	local alphaKey = key .. "Alpha"
	if Defaults[alphaKey] ~= nil then table.insert(page.keys, alphaKey) end
	local row = Instance.new("Frame")
	row.Size = UDim2.new(1, 0, 0, 18)
	row.BackgroundTransparency = 1
	row.LayoutOrder = nextOrder(page)
	row.Parent = page.frame

	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, -34, 1, 0)
	label.BackgroundTransparency = 1
	label.Text = text
	label.TextXAlignment = Enum.TextXAlignment.Left
	Theme.label(label, 14, Theme.Sub)
	label.Parent = row
	Theme.fitRow(row, label, 0, function() return 26 end, function(inline, _, _, width)
		local h = inline and 18 or math.max(18, math.ceil(Theme.textSize(label, math.max(1, width - 34)).Y))
		label.Size = UDim2.new(1, -34, 0, h)
		Theme.fitSize(row, h)
	end)

	local swatch = Instance.new("TextButton")
	swatch.AnchorPoint = Vector2.new(1, 0.5)
	swatch.Position = UDim2.new(1, 0, 0.5, 0)
	swatch.Size = UDim2.fromOffset(18, 14)
	swatch.Text = ""
	swatch.BorderSizePixel = 0
	swatch.AutoButtonColor = false
	swatch.Size = UDim2.fromOffset(26, 14)
	swatch.Parent = row
	Instance.new("UICorner", swatch).CornerRadius = Theme.Round
	Theme.border(swatch, Theme.Border)
	register(function()
		swatch.BackgroundColor3 = Config[key]
		if Defaults[alphaKey] ~= nil then swatch.BackgroundTransparency = 1 - (Config[alphaKey] or 100) / 100 end
	end, page)
	addDesc(page, nil)

	local picker, hue, saturation, value = nil, 0, 1, 1
	local alphaPercent = Defaults[alphaKey] ~= nil and (Config[alphaKey] or 100) or 100
	local formatMode = "HEX"
	local dragging = nil
	local pickerConnections = {}
	local formatButton, formatArrow
	local function disconnectPicker()
		for _, connection in ipairs(pickerConnections) do
			if connection.Connected then connection:Disconnect() end
		end
		table.clear(pickerConnections)
		dragging = nil
	end
	local function closePicker()
		if Theme.dd and Theme.dd.field == formatButton then Theme.closeDD() end
		disconnectPicker()
		if picker then
			if Visuals2D.activePicker == picker then Visuals2D.activePicker = nil end
			picker:Destroy()
			picker = nil
		end
		if Visuals2D.closeActiveColorPicker == closePicker then Visuals2D.closeActiveColorPicker = nil end
	end
	local function byte(v) return math.clamp(math.floor(v * 255 + 0.5), 0, 255) end
	local function colorToHSL(c)
		local h, s, v = c:ToHSV()
		local l = v * (1 - s * 0.5)
		local sl = (l <= 0 or l >= 1) and 0 or (v - l) / math.min(l, 1 - l)
		return h * 360, sl * 100, l * 100
	end
	local function getFormattedValue(c, a)
		if formatMode == "RGB" then
			return string.format("%d, %d, %d, %d%%", byte(c.R), byte(c.G), byte(c.B), math.floor(a + 0.5))
		elseif formatMode == "HSV" then
			local h, ss, vv = c:ToHSV()
			return string.format("%d, %d, %d, %d%%", math.floor(h * 360 + 0.5), math.floor(ss * 100 + 0.5), math.floor(vv * 100 + 0.5), math.floor(a + 0.5))
		elseif formatMode == "HSL" then
			local h, ss, ll = colorToHSL(c)
			return string.format("%d, %d, %d, %d%%", math.floor(h + 0.5), math.floor(ss + 0.5), math.floor(ll + 0.5), math.floor(a + 0.5))
		end
		return string.format("#%02X%02X%02X%02X", byte(c.R), byte(c.G), byte(c.B), math.clamp(math.floor(a * 2.55 + 0.5), 0, 255))
	end
	local function updateColor()
		Config[key] = Color3.fromHSV(hue, saturation, value)
		if Defaults[alphaKey] ~= nil then Config[alphaKey] = math.clamp(math.floor(alphaPercent + 0.5), 0, 100) end
		swatch.BackgroundColor3 = Config[key]
		swatch.BackgroundTransparency = 1 - alphaPercent / 100
		if picker then
			local preview = picker:FindFirstChild("Preview")
			if preview then
				preview.BackgroundColor3 = Config[key]
				preview.BackgroundTransparency = 1 - alphaPercent / 100
			end
			local valueBox = picker:FindFirstChild("FormatValue")
			if valueBox and not valueBox:IsFocused() then valueBox.Text = getFormattedValue(Config[key], alphaPercent) end
			local alphaText = picker:FindFirstChild("AlphaValue")
			if alphaText and not alphaText:IsFocused() then alphaText.Text = tostring(math.floor(alphaPercent + 0.5)) .. "%" end
			local alphaFill = picker:FindFirstChild("AlphaTint")
			if alphaFill then alphaFill.BackgroundColor3 = Config[key] end
			local alphaThumb = picker:FindFirstChild("AlphaThumb")
			if alphaThumb then alphaThumb.Position = UDim2.new(alphaPercent / 100, 0, 0.5, 0) end
		end
	end
	local function parseNumbers(raw)
		local values = {}
		for token in tostring(raw):gmatch("[%+%-]?%d*%.?%d+") do
			local number = tonumber(token)
			if number then table.insert(values, number) end
		end
		return values
	end
	local function applyFormattedValue(raw)
		local inputText = tostring(raw or ""):gsub("%s+", "")
		if inputText == "" then return false end
		local nextColor, nextAlpha
		if formatMode == "HEX" then
			local hex = inputText:gsub("^#", "")
			if #hex ~= 6 and #hex ~= 8 or not hex:match("^%x+$") then return false end
			local r = tonumber(hex:sub(1,2), 16)
			local g = tonumber(hex:sub(3,4), 16)
			local b = tonumber(hex:sub(5,6), 16)
			nextColor = Color3.fromRGB(r, g, b)
			if #hex == 8 then nextAlpha = tonumber(hex:sub(7,8), 16) / 255 * 100 end
		else
			local values = parseNumbers(inputText)
			if #values < 3 then return false end
			if formatMode == "RGB" then
				nextColor = Color3.fromRGB(math.clamp(values[1],0,255), math.clamp(values[2],0,255), math.clamp(values[3],0,255))
			elseif formatMode == "HSV" then
				nextColor = Color3.fromHSV((values[1] % 360) / 360, math.clamp(values[2],0,100) / 100, math.clamp(values[3],0,100) / 100)
			elseif formatMode == "HSL" then
				local h = (values[1] % 360) / 360
				local sl, l = math.clamp(values[2],0,100) / 100, math.clamp(values[3],0,100) / 100
				local v = l + sl * math.min(l, 1 - l)
				local sv = v <= 0 and 0 or 2 * (1 - l / v)
				nextColor = Color3.fromHSV(h, math.clamp(sv,0,1), math.clamp(v,0,1))
			end
			if values[4] ~= nil then nextAlpha = math.clamp(values[4], 0, 100) end
		end
		if not nextColor then return false end
		hue, saturation, value = nextColor:ToHSV()
		if nextAlpha ~= nil then alphaPercent = nextAlpha end
		updateColor()
		return true
	end
	local function openPicker()
		if picker then closePicker(); return end
		if Visuals2D.closeActiveColorPicker then Visuals2D.closeActiveColorPicker() end
		local current = Config[key]
		hue, saturation, value = current:ToHSV()
		alphaPercent = Defaults[alphaKey] ~= nil and (Config[alphaKey] or 100) or 100
		picker = Instance.new("Frame")
		picker.Name = "ColorPicker_" .. key
		picker.Size = UDim2.fromOffset(240, 356)
		picker.BackgroundColor3 = Theme.Body
		picker.BorderSizePixel = 0
		picker.ZIndex = 100
		picker.Parent = Screen
		Theme.popIn(picker, 0.95)
		Theme.uiRoots[picker] = true
		Visuals2D.closeActiveColorPicker = closePicker
		Visuals2D.activePicker = picker
		Visuals2D.pickerX, Visuals2D.pickerY = nil, nil
		Visuals2D.placePicker()
		Instance.new("UICorner", picker).CornerRadius = Theme.Corner
		Theme.border(picker, Theme.Window)
		for i, color in ipairs({ Theme.Section, Theme.SectionShade }) do
			local line = Instance.new("Frame")
			line.Name = i == 1 and "Top" or "TopShade"
			line.Position = UDim2.fromOffset(0, i - 1)
			line.Size = UDim2.new(1, 0, 0, 1)
			line.BackgroundColor3 = color
			line.BorderSizePixel = 0
			line.ZIndex = 101
			line.Parent = picker
		end
		local pickerTitle = Instance.new("TextLabel")
		pickerTitle.Position = UDim2.fromOffset(10, 1)
		pickerTitle.Size = UDim2.fromOffset(190, 16)
		pickerTitle.BackgroundTransparency = 1
		pickerTitle.Text = text
		pickerTitle.TextXAlignment = Enum.TextXAlignment.Left
		Theme.label(pickerTitle, 14, Theme.TitleText)
		pickerTitle.ZIndex = 102
		pickerTitle.Parent = picker
		local closeButton = Instance.new("TextButton")
		closeButton.Position = UDim2.fromOffset(210, 1)
		closeButton.Size = UDim2.fromOffset(20, 16)
		closeButton.BackgroundTransparency = 1
		closeButton.BorderSizePixel = 0
		closeButton.Text = "×"
		Theme.label(closeButton, 17, Theme.Sub)
		closeButton.ZIndex = 110
		closeButton.Parent = picker
		Instance.new("UICorner", closeButton).CornerRadius = Theme.Round
		closeButton.MouseButton1Click:Connect(closePicker)

		local sv = Instance.new("Frame")
		sv.Name = "SaturationValue"
		sv.Position = UDim2.fromOffset(10, 18)
		sv.Size = UDim2.fromOffset(220, 220)
		sv.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
		sv.BorderSizePixel = 0
		sv.ClipsDescendants = true
		sv.ZIndex = 101
		sv.Parent = picker
		Instance.new("UICorner", sv).CornerRadius = Theme.Corner
		local white = Instance.new("Frame")
		white.Size = UDim2.fromScale(1, 1)
		white.BackgroundColor3 = Color3.new(1, 1, 1)
		white.BorderSizePixel = 0
		white.ZIndex = 102
		white.Parent = sv
		local whiteGradient = Instance.new("UIGradient")
		whiteGradient.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(1, 1)})
		whiteGradient.Parent = white
		local black = Instance.new("Frame")
		black.Size = UDim2.fromScale(1, 1)
		black.BackgroundColor3 = Color3.new(0, 0, 0)
		black.BorderSizePixel = 0
		black.ZIndex = 103
		black.Parent = sv
		local blackGradient = Instance.new("UIGradient")
		blackGradient.Rotation = 90
		blackGradient.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)})
		blackGradient.Parent = black
		local selector = Instance.new("Frame")
		selector.Name = "Selector"
		selector.Size = UDim2.fromOffset(10, 10)
		selector.AnchorPoint = Vector2.new(0.5, 0.5)
		selector.BackgroundTransparency = 1
		selector.ZIndex = 105
		selector.Parent = sv
		Instance.new("UICorner", selector).CornerRadius = UDim.new(1, 0)
		local selectorStroke = Instance.new("UIStroke")
		selectorStroke.Color = Color3.new(1, 1, 1)
		selectorStroke.Thickness = 2
		selectorStroke.Parent = selector

		local hueBar = Instance.new("TextButton")
		hueBar.Name = "HueBar"
		hueBar.Position = UDim2.fromOffset(10, 250)
		hueBar.Size = UDim2.fromOffset(220, 18)
		hueBar.Text = ""
		hueBar.BorderSizePixel = 0
		hueBar.AutoButtonColor = false
		hueBar.ZIndex = 101
		hueBar.Parent = picker
		Instance.new("UICorner", hueBar).CornerRadius = Theme.Corner
		local hueGradient = Instance.new("UIGradient")
		hueGradient.Color = ColorSequence.new({
			ColorSequenceKeypoint.new(0, Color3.fromRGB(255,0,0)),
			ColorSequenceKeypoint.new(0.17, Color3.fromRGB(255,255,0)),
			ColorSequenceKeypoint.new(0.33, Color3.fromRGB(0,255,0)),
			ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0,255,255)),
			ColorSequenceKeypoint.new(0.67, Color3.fromRGB(0,0,255)),
			ColorSequenceKeypoint.new(0.83, Color3.fromRGB(255,0,255)),
			ColorSequenceKeypoint.new(1, Color3.fromRGB(255,0,0)),
		})
		hueGradient.Parent = hueBar
		local hueThumb = Instance.new("Frame")
		hueThumb.Name = "HueThumb"
		hueThumb.AnchorPoint = Vector2.new(0.5, 0.5)
		hueThumb.Position = UDim2.new(hue, 0, 0.5, 0)
		hueThumb.Size = UDim2.fromOffset(8, 22)
		hueThumb.BackgroundColor3 = Color3.new(1, 1, 1)
		hueThumb.BorderSizePixel = 0
		hueThumb.ZIndex = 104
		hueThumb.Parent = hueBar
		Instance.new("UICorner", hueThumb).CornerRadius = Theme.Round
		Theme.border(hueThumb, Theme.Well, 1)

		local alphaBar = Instance.new("TextButton")
		alphaBar.Name = "AlphaBar"
		alphaBar.Position = UDim2.fromOffset(10, 280)
		alphaBar.Size = UDim2.fromOffset(220, 16)
		alphaBar.Text = ""
		alphaBar.BorderSizePixel = 0
		alphaBar.AutoButtonColor = false
		alphaBar.ClipsDescendants = false
		alphaBar.ZIndex = 101
		alphaBar.Parent = picker
		Instance.new("UICorner", alphaBar).CornerRadius = Theme.Corner
		for rowIndex = 0, 1 do
			for columnIndex = 0, 21 do
				local tile = Instance.new("Frame")
				tile.Position = UDim2.fromOffset(columnIndex * 10, rowIndex * 8)
				tile.Size = UDim2.fromOffset(10, 8)
				tile.BackgroundColor3 = ((rowIndex + columnIndex) % 2 == 0) and Color3.fromRGB(95,95,100) or Color3.fromRGB(155,155,160)
				tile.BorderSizePixel = 0
				tile.ZIndex = 101
				tile.Parent = alphaBar
			end
		end
		local alphaTint = Instance.new("Frame")
		alphaTint.Name = "AlphaTint"
		alphaTint.Size = UDim2.fromScale(1, 1)
		alphaTint.BackgroundColor3 = current
		alphaTint.BackgroundTransparency = 0
		alphaTint.BorderSizePixel = 0
		alphaTint.ZIndex = 102
		alphaTint.Parent = alphaBar
		local alphaGradient = Instance.new("UIGradient")
		alphaGradient.Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(1, 0)})
		alphaGradient.Parent = alphaTint
		local alphaThumb = Instance.new("Frame")
		alphaThumb.Name = "AlphaThumb"
		alphaThumb.AnchorPoint = Vector2.new(0.5, 0.5)
		alphaThumb.Position = UDim2.new(alphaPercent / 100, 0, 0.5, 0)
		alphaThumb.Size = UDim2.fromOffset(18, 22)
		alphaThumb.BackgroundColor3 = Color3.new(1, 1, 1)
		alphaThumb.BorderSizePixel = 0
		alphaThumb.ZIndex = 105
		alphaThumb.Parent = alphaBar
		Instance.new("UICorner", alphaThumb).CornerRadius = Theme.Round
		Theme.border(alphaThumb, Theme.Well, 1)

		formatButton = Instance.new("TextButton")
		formatButton.Name = "FormatButton"
		formatButton.Position = UDim2.fromOffset(10, 310)
		formatButton.Size = UDim2.fromOffset(48, 34)
		formatButton.BackgroundColor3 = Theme.Elem
		formatButton.BorderSizePixel = 0
		formatButton.Text = formatMode
		formatButton.TextSize = 14
		formatButton.Font = Theme.Font
		formatButton.TextColor3 = Theme.Text
		formatButton.ZIndex = 102
		formatButton.Parent = picker
		Instance.new("UICorner", formatButton).CornerRadius = Theme.Round
		Theme.border(formatButton, Theme.Border)
		formatArrow = Instance.new("TextLabel")
		formatArrow.AnchorPoint = Vector2.new(1, 0.5)
		formatArrow.Position = UDim2.new(1, -3, 0.5, 0)
		formatArrow.Size = UDim2.fromOffset(9, 16)
		formatArrow.BackgroundTransparency = 1
		formatArrow.Text = "⌄"
		formatArrow.TextSize = 13
		formatArrow.TextColor3 = Theme.Sub
		formatArrow.ZIndex = 103
		formatArrow.Parent = formatButton

		local valueBox = Instance.new("TextBox")
		valueBox.Name = "FormatValue"
		valueBox.Position = UDim2.fromOffset(64, 310)
		valueBox.Size = UDim2.fromOffset(112, 34)
		valueBox.BackgroundColor3 = Theme.Elem
		valueBox.BorderSizePixel = 0
		valueBox.ClearTextOnFocus = false
		valueBox.Text = getFormattedValue(current, alphaPercent)
		valueBox.TextSize = 14
		valueBox.Font = Theme.Font
		valueBox.TextColor3 = Theme.Text
		valueBox.TextXAlignment = Enum.TextXAlignment.Center
		valueBox.ZIndex = 102
		valueBox.Parent = picker
		Theme.border(valueBox, Theme.Border)
		local alphaBox = Instance.new("TextBox")
		alphaBox.Name = "AlphaValue"
		alphaBox.Position = UDim2.fromOffset(182, 310)
		alphaBox.Size = UDim2.fromOffset(48, 34)
		alphaBox.BackgroundColor3 = Theme.Elem
		alphaBox.BorderSizePixel = 0
		alphaBox.ClearTextOnFocus = false
		alphaBox.Text = tostring(math.floor(alphaPercent + 0.5)) .. "%"
		alphaBox.TextSize = 14
		alphaBox.Font = Theme.Font
		alphaBox.TextColor3 = Theme.Text
		alphaBox.TextXAlignment = Enum.TextXAlignment.Center
		alphaBox.ZIndex = 102
		alphaBox.Parent = picker
		Theme.border(alphaBox, Theme.Border)

		local function pointer(input)
			if input.UserInputType == Enum.UserInputType.Touch then
				return input.Position.X, input.Position.Y
			end
			local m = UserInputService:GetMouseLocation()
			local inset = GuiService:GetGuiInset()
			return m.X - inset.X, m.Y - inset.Y
		end
		local function updateSV(input)
			local pos, size = sv.AbsolutePosition, sv.AbsoluteSize
			local px, py = pointer(input)
			saturation = math.clamp((px - pos.X) / math.max(1, size.X), 0, 1)
			value = 1 - math.clamp((py - pos.Y) / math.max(1, size.Y), 0, 1)
			selector.Position = UDim2.fromScale(saturation, 1 - value)
			updateColor()
		end
		local function updateHue(input)
			local pos, size = hueBar.AbsolutePosition, hueBar.AbsoluteSize
			local px = pointer(input)
			hue = math.clamp((px - pos.X) / math.max(1, size.X), 0, 1)
			sv.BackgroundColor3 = Color3.fromHSV(hue, 1, 1)
			hueThumb.Position = UDim2.new(hue, 0, 0.5, 0)
			updateColor()
		end
		local function updateAlpha(input)
			local pos, size = alphaBar.AbsolutePosition, alphaBar.AbsoluteSize
			local px = pointer(input)
			alphaPercent = math.clamp((px - pos.X) / math.max(1, size.X), 0, 1) * 100
			updateColor()
		end
		local function beginDrag(kind, input)
			dragging = kind
			if kind == "SV" then updateSV(input) elseif kind == "Hue" then updateHue(input) else updateAlpha(input) end
		end
		selector.Position = UDim2.fromScale(saturation, 1 - value)
		hueThumb.Position = UDim2.new(hue, 0, 0.5, 0)
		if Defaults[alphaKey] == nil then

			alphaBar.Visible = false
			alphaBox.Visible = false
			valueBox.Size = UDim2.fromOffset(166, 34)
		end
		valueBox.FocusLost:Connect(function()
			if not applyFormattedValue(valueBox.Text) then valueBox.Text = getFormattedValue(Config[key], alphaPercent) end
		end)
		alphaBox.FocusLost:Connect(function()
			local number = tonumber(alphaBox.Text:gsub("%%", ""))
			if number then alphaPercent = math.clamp(number, 0, 100); updateColor() else alphaBox.Text = tostring(math.floor(alphaPercent + 0.5)) .. "%" end
		end)
		formatButton.MouseButton1Click:Connect(function()
			if Theme.dd and Theme.dd.field == formatButton then Theme.closeDD(); return end
			Theme.openDD(formatButton, formatArrow, {"HEX", "RGB", "HSV", "HSL"}, formatMode, function(choice)
				formatMode = choice
				formatButton.Text = choice
				Theme.closeDD()
				valueBox.Text = getFormattedValue(Config[key], alphaPercent)
			end)
		end)
		for _, button in ipairs({sv, hueBar, alphaBar}) do
			table.insert(pickerConnections, button.InputBegan:Connect(function(input)
				if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
					if button == sv then beginDrag("SV", input) elseif button == hueBar then beginDrag("Hue", input) else beginDrag("Alpha", input) end
				end
			end))
		end
		table.insert(pickerConnections, UserInputService.InputChanged:Connect(function(input)
			if not dragging then return end
			if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
				if dragging == "SV" then updateSV(input) elseif dragging == "Hue" then updateHue(input) else updateAlpha(input) end
			end
		end))
		table.insert(pickerConnections, UserInputService.InputEnded:Connect(function(input)
			if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = nil end
		end))
		updateColor()
	end
	swatch.MouseButton1Click:Connect(openPicker)
end

function WorldState.restoreWorldState()
	Config.WFreecamEnabled = false
	WorldState.setFreecam(false)
	WorldState.setCharacterLock(false)
	if WorldState.activeTween then WorldState.activeTween:Cancel() WorldState.activeTween = nil end
	if WorldState.fovCamera and WorldState.originalFOV and WorldState.fovCamera.Parent then WorldState.fovCamera.FieldOfView = WorldState.originalFOV end
	WorldState.fovCamera, WorldState.originalFOV = nil, nil
	Lighting.Ambient = WorldState.lightingOriginal.Ambient
	Lighting.OutdoorAmbient = WorldState.lightingOriginal.OutdoorAmbient
	Lighting.FogColor = WorldState.lightingOriginal.FogColor
	Lighting.FogStart = WorldState.lightingOriginal.FogStart
	Lighting.FogEnd = WorldState.lightingOriginal.FogEnd
	Lighting.ExposureCompensation = WorldState.lightingOriginal.ExposureCompensation
	Lighting.Brightness = WorldState.lightingOriginal.Brightness
	Lighting.ClockTime = WorldState.lightingOriginal.ClockTime
	Lighting.GlobalShadows = WorldState.lightingOriginal.GlobalShadows
	if WorldState.glowEffect then WorldState.glowEffect:Destroy() WorldState.glowEffect = nil end
	if WorldState.colorEffect then WorldState.colorEffect:Destroy() WorldState.colorEffect = nil end
	if WorldState.blurEffect then WorldState.blurEffect:Destroy() WorldState.blurEffect = nil end
	Config.WMaxZoom = false
	WorldState.applyMaxZoom()
	WorldState.xrayClear()
	if WorldState.xrayState.folder then WorldState.xrayState.folder:Destroy() end
	for _, v in pairs(WorldState.xrayState.views) do v.vp:Destroy() end
	if Visuals2D.adornFolder then Visuals2D.adornFolder:Destroy() end
	if Visuals2D.overlay then Visuals2D.overlay:Destroy() end
end

local function torqueInfinite() return Config.InfiniteTorque end
local function noTurnLimit() return not Config.LimitTurnRate end

local function a3dNotExp() return Config.A3DSmoothMode ~= "Exponential" end
local function a3dNotFactor() return Config.A3DSmoothMode ~= "Factor" end
local function a3dNotConstant() return Config.A3DSmoothMode ~= "Constant" end

local function noAirSplit() return not Config.AirSplit end
local function noAirSpin() return not Config.AirSpinLimit end
local NA = "[N/A]"

Theme.loadStep(0.34, "Building Visuals...")

newCategory("Aim", 150)
newCategory("Visuals", 90)
newCategory("Misc", 80)
newCategory("Settings", 90)

local AIM = "Aim"
local A3D = "Aim"
Theme.smoothSub = {
	seq = { "General", "Selection", "Targets", "Smoothing",
		"Smoothing General", "Smoothing Flick", "Smoothing Adjustment", "Smoothing Prediction" },
	parent = { ["Smoothing General"] = "Smoothing", ["Smoothing Flick"] = "Smoothing",
		["Smoothing Adjustment"] = "Smoothing", ["Smoothing Prediction"] = "Smoothing" },
	label = { ["Smoothing General"] = "General", ["Smoothing Flick"] = "Initial Flick",
		["Smoothing Adjustment"] = "Flick Adjustment", ["Smoothing Prediction"] = "Prediction" },
	expander = { Smoothing = true },
}
newSidebarGroups("Aim", {
	{ key = "3D", title = "Aim Assist", open = true, seq = { "General", "Selection", "Targets", "Smoothing", "Smoothing General", "Smoothing Flick", "Smoothing Adjustment", "Smoothing Prediction", "Flick Shot", "Trigger Bot" }, parent = Theme.smoothSub.parent,
		label = Theme.smoothSub.label, expander = Theme.smoothSub.expander },
})
local MOVE = "Misc"
local SET = "Settings"
local VIS = "Visuals"
local WORLD = "Misc"

newSidebarGroups("Visuals", {
	{ key = "ESP", title = "ESP", open = true },
	{ key = "Overlay", title = "Overlay", open = true },
	{ key = "World", title = "World", open = true },
})

do
	local p = newPage(VIS, "ESP General")
	createSection(p, "Master")
	Theme.keyToggle(p, "Enabled", "VESPEnabled", "VESPKey", "VESPMode", { "Always", "Toggle", "Hold" }, {
		desc = "Turns every ESP element on or off at once, so you can hide all visuals with one click without losing your settings.",
		onMode = function(mode)
			if mode == "Hold" then Config.VESPEnabled = false end
		end,
	})
	createToggle(p, "Show Self", "VESPSelf", { desc = "Draws the ESP on your own character too. Handy for checking how your settings look while you tweak them." })
	createToggle(p, "Live Preview", "VESPPreview", {
		desc = "Shows a live sample of your ESP on a dummy next to this window, so you can see every change instantly without needing a target nearby.",
	})
	createToggle(p, "Selected Bots", "VESPBots", {
		desc = "Also draws the ESP on the bots / NPCs you selected with the 3D Aim key, so training targets are as easy to spot as players.",
	})

	createSection(p, "Range")
	createSlider(p, "Max Distance (studs)", "VESPRenderDistance", 0, 30000, 250, { desc = "Hides the ESP of far-away targets to keep the screen clean and focus on nearby threats. 0 = show everyone." })
	createCycle(p, "Distance Unit", "VESPDistanceUnit", { "Studs", "Meters" }, {
		desc = "Choose how distances are shown (studs or meters) everywhere: ESP text, off-screen arrows and the Target HUD.",
	})

	createSection(p, "Teams")
	createToggle(p, "Hide Teammates", "VESPTeamCheck", { desc = "Hides your teammates so only enemies stand out." })
	createToggle(p, "Use Team Colors", "VESPTeamBasedColor", { desc = "Colors each player with their team color, so you can tell teams apart at a glance." })

	createSection(p, "Visibility")
	createToggle(p, "Wall Check", "VESPVisibleCheck", {
		desc = "Tells you which targets you can actually see and which are hidden behind walls, so you know who you can shoot right now.",
	})
	Theme.conditional(p, function() return Config.VESPVisibleCheck end, function()
		createCycle(p, "Behind Walls", "VESPWallMode", { "Hide", "Tint" }, {
			desc = "Hide: only shows targets you can see, for a cleaner screen. Tint: keeps everyone visible but colors the hidden ones differently, so you know where they are without confusing them with visible targets.",
		})
		Theme.conditional(p, function() return Config.VESPWallMode == "Tint" end, function()
			Visuals2D.createColorButton(p, "Behind-Wall Color", "VESPWallColor")
		end)
	end)
	Visuals2D.createPreview(Window)
end

do
	local p = newPage(VIS, "ESP Box")
	createSection(p, "Box")
	createToggle(p, "Enabled", "VESPBox")
	Theme.conditional(p, function() return Config.VESPBox end, function()
		createCycle(p, "Box Style", "VESPBoxType", { "2D", "Corner", "3D" })
		Visuals2D.createColorButton(p, "Box Color", "VESPBoxColor")
		createCycle(p, "Box Fit", "VESPBoxSizing", { "Bounding", "Compact" }, {
			desc = "Bounding: the box hugs the whole model, including tools and accessories. Compact: a steady human-shaped box that doesn't jump around when the target moves its arms or swaps tools.",
		})
		Theme.conditional(p, function() return Config.VESPBoxType == "Corner" end, function()
			createSlider(p, "Corner Length (%)", "VESPCornerLength", 10, 50, 1, { desc = "How long the corner marks are. Short corners keep the screen cleaner; long ones are easier to see." })
		end)

		createSection(p, "Box Lines")
		createSlider(p, "Line Thickness", "VESPOutlineThickness", 1, 6, 0.5, {
			desc = "Thicker lines are easier to see at a distance; thinner lines keep the screen cleaner.",
		})
		createToggle(p, "Outline", "VESPOutline", { desc = "Adds a dark edge around the box lines so they stay readable on any background, bright or dark." })
		Theme.conditional(p, function() return Config.VESPOutline end, function()
			Visuals2D.createColorButton(p, "Outline Color", "VESPOutlineColor")
		end)
		createToggle(p, "Glow", "VESPGlow")
		Theme.conditional(p, function() return Config.VESPGlow end, function()
			createSlider(p, "Glow Size", "VESPGlowSize", 2, 16, 1)
			createSlider(p, "Glow Intensity (%)", "VESPGlowIntensity", 5, 60, 1)
		end)

		createSection(p, "Fill")
		createToggle(p, "Enabled", "VESPFillBox", {
			desc = "Fills the box with a translucent color, making targets stand out more, especially at long range.",
		})
		Theme.conditional(p, function() return Config.VESPFillBox end, function()
			Visuals2D.createColorButton(p, "Fill Color", "VESPFillColor")
			createToggle(p, "Gradient Fade", "VESPFillGradient", { desc = "Makes the fill fade from top to bottom for a softer look that covers less of the target." })
		end)
	end)
end

do
	local p = newPage(VIS, "ESP Indicators")
	createSection(p, "Name")
	createToggle(p, "Enabled", "VESPName")
	Theme.conditional(p, function() return Config.VESPName end, function()
		Visuals2D.createColorButton(p, "Name Color", "VESPNameColor")
		createCycle(p, "Name Shown", "VESPNameType", { "Name", "Display Name", "Both" })
		createCycle(p, "Letter Case", "VESPNameCase", { "Normal", "Upper", "Lower" })
	end)

	createSection(p, "Info Line")
	createToggle(p, "Distance", "VESPDistance")
	createToggle(p, "Held Item", "VESPEquippedItem")
	createToggle(p, "Team Name", "VESPShowTeamFlag", {
		desc = "Shows each player's team next to the name, useful in modes with several teams.",
	})
	createToggle(p, "Avatar Icon", "VESPProfilePicture")
	Theme.conditional(p, function() return Config.VESPDistance or Config.VESPEquippedItem or Config.VESPShowTeamFlag end, function()
		Visuals2D.createColorButton(p, "Info Text Color", "VESPInfoColor")
	end)

	Theme.conditional(p, function()
		return Config.VESPName or Config.VESPDistance or Config.VESPEquippedItem or Config.VESPShowTeamFlag
	end, function()
		createSection(p, "Text Style")
		createCycle(p, "Text Position", "VESPTextPos", { "Above Box", "Below Box" }, {
			desc = "Where the name and info text go around the box. Move it if it covers what you need to see.",
		})
		createCycle(p, "Font", "VESPFont", { "Tahoma", "Arial", "Gotham", "SourceSans", "Code", "Fantasy" })
		createSlider(p, "Text Size", "VESPTextSize", 8, 24, 1, { desc = "Bigger text is easier to read from far away; smaller text keeps the screen tidy." })
		createToggle(p, "Text Outline", "VESPTextOutline")
		createToggle(p, "Text Background", "VESPTextBackground")
		createToggle(p, "Text Gradient", "VESPTextGradient")
	end)

	createSection(p, "Health")
	createToggle(p, "Health Bar", "VESPHealthBar")
	createToggle(p, "Health Number", "VESPHealthText")
	Theme.conditional(p, function() return Config.VESPHealthBar end, function()
		createCycle(p, "Bar Side", "VESPHealthBarSide", { "Left", "Right", "Top", "Bottom" })
		createSlider(p, "Bar Width", "VESPHealthBarWidth", 1, 10, 1)
	end)
	Theme.conditional(p, function() return Config.VESPHealthText end, function()
		createCycle(p, "Number Format", "VESPHealthTextFormat", { "Current/Max", "Current", "Percent" })
	end)
	Theme.conditional(p, function() return Config.VESPHealthBar or Config.VESPHealthText end, function()
		Visuals2D.createColorButton(p, "Health Color", "VESPHealthColor")
		createToggle(p, "Fade By Health", "VESPHealthBased", {
			desc = "The health color changes as the target loses health, so you can spot weak enemies at a glance.",
		})
		Theme.conditional(p, function() return Config.VESPHealthBased end, function()
			Visuals2D.createColorButton(p, "Low Health Color", "VESPHealthLowColor")
		end)
	end)
end

do
	local p = newPage(VIS, "ESP Body")
	createSection(p, "Chams")
	createToggle(p, "Enabled", "VESPChams", {
		desc = "Fills the exact shape of each target with color, even through walls. The easiest way to see where enemies are and which way they're facing.",
	})
	Theme.conditional(p, function() return Config.VESPChams end, function()
		Visuals2D.createColorButton(p, "Chams Color", "VESPChamsColor")
		createCycle(p, "Type", "VESPChamsType", { "Cube", "Convex", "Highlight", "Mesh", "Engine" })
		createCycle(p, "Shading", "VESPChamsMode", { "Flat", "Shaded" }, {
			desc = "Flat: one solid color, very easy to see. Shaded: keeps light and depth so you can still read the target's pose and direction.",
		})
		createSlider(p, "Opacity (%)", "VESPChamsOpacity", 10, 100, 1)
		createCycle(p, "Animation", "VESPChamsRendering", { "Static", "Pulse" })
		Theme.conditional(p, function() return Config.VESPChamsRendering == "Pulse" end, function()
			createSlider(p, "Pulse Speed", "VESPChamsPulseSpeed", 0.5, 8, 0.5)
		end)
	end)

	createSection(p, "Skeleton")
	createToggle(p, "Enabled", "VESPSkeleton")
	Theme.conditional(p, function() return Config.VESPSkeleton end, function()
		Visuals2D.createColorButton(p, "Skeleton Color", "VESPSkeletonColor")
		createSlider(p, "Line Thickness", "VESPSkeletonThickness", 1, 4, 0.5)
		createToggle(p, "Outline", "VESPSkeletonOutline", { desc = "Adds a dark edge to the bones so the skeleton stays readable on bright backgrounds." })
	end)

	createSection(p, "Head Dot")
	createToggle(p, "Enabled", "VESPHeadDot")
	Theme.conditional(p, function() return Config.VESPHeadDot end, function()
		Visuals2D.createColorButton(p, "Dot Color", "VESPHeadDotColor")
		createSlider(p, "Dot Size (%)", "VESPHeadDotSize", 50, 250, 5)
		createToggle(p, "Filled", "VESPHeadDotFilled", { desc = "Filled: a solid dot that's easy to spot. Off: a thin ring that doesn't hide the head." })
		createToggle(p, "Glow", "VESPHeadDotGlow")
	end)
end

do
	local p = newPage(VIS, "Overlay Lines")
	createSection(p, "Snaplines")
	createToggle(p, "Enabled", "VESPSnaplines")
	Theme.conditional(p, function() return Config.VESPSnaplines end, function()
		Visuals2D.createColorButton(p, "Line Color", "VESPSnaplineColor")
		createCycle(p, "Start Point", "VESPSnaplineOrigin", { "Top", "Center", "Bottom", "Mouse" })
		createSlider(p, "Line Thickness", "VESPSnaplineThickness", 1, 6, 0.5)
	end)

	createSection(p, "Tracer")
	createToggle(p, "Enabled", "VESPTracer")
	Theme.conditional(p, function() return Config.VESPTracer end, function()
		Visuals2D.createColorButton(p, "Line Color", "VESPTracerColor")
		createCycle(p, "Start Point", "VESPTracerOrigin", { "Top", "Center", "Bottom", "Mouse" })
		createCycle(p, "End Point", "VESPTracerTarget", { "Root", "Head", "Feet" })
		createSlider(p, "Line Thickness", "VESPTracerThickness", 1, 6, 0.5)
	end)
end

do
	local p = newPage(VIS, "Overlay Arrow")
	createSection(p, "Off-Screen Arrow")
	createToggle(p, "Enabled", "VESPOOFArrow")
	Theme.conditional(p, function() return Config.VESPOOFArrow end, function()
		Visuals2D.createColorButton(p, "Arrow Color", "VESPOOFArrowColor")
		createSlider(p, "Arrow Size", "VESPOOFArrowSize", 8, 32, 0.5)
		createSlider(p, "Distance From Center", "VESPOOFArrowRadius", 20, 1000, 10)
		createToggle(p, "Show Distance", "VESPOOFArrowDistance", { desc = "Shows how far each off-screen target is, so you know which one to turn to first." })
		createToggle(p, "Pulse", "VESPOOFArrowPulse")
	end)
end

do
	local p = newPage(VIS, "Overlay Crosshair")
	createSection(p, "Crosshair")
	createToggle(p, "Enabled", "VESPCrosshair")
	Theme.conditional(p, function() return Config.VESPCrosshair end, function()
		Visuals2D.createColorButton(p, "Crosshair Color", "VESPCrosshairColor")
		createCycle(p, "Style", "VESPCrosshairStyle", { "Static", "Cross", "Dot" })
		createCycle(p, "Placement", "VESPCrosshairPosition", { "Screen Center", "Cursor", "Follow Target" }, {
			desc = "Choose where the crosshair sits: the screen center, your cursor, or following the nearest target to help you line up shots.",
		})
		Theme.conditional(p, function() return Config.VESPCrosshairStyle ~= "Dot" end, function()
			createSection(p, "Shape")
			createSlider(p, "Arm Length", "VESPCrosshairSize", 1, 40, 1)
			createSlider(p, "Center Gap", "VESPCrosshairGap", 0, 30, 1)
			createSlider(p, "Arm Thickness", "VESPCrosshairThickness", 1, 8, 1)
			createSlider(p, "Arm Count", "VESPCrosshairSegments", 4, 8, 4)

			createSection(p, "Rotation")
			createSlider(p, "Angle (°)", "VESPCrosshairRotation", 0, 90, 1)
			createSlider(p, "Spin Speed (°/s)", "VESPCrosshairSpin", 0, 360, 5, { desc = "Makes the crosshair rotate for a more noticeable style. 0 = no spin." })
		end)

		createSection(p, "Extras")
		createToggle(p, "Outline", "VESPCrosshairOutline")
		Theme.conditional(p, function() return Config.VESPCrosshairOutline end, function()
			createSlider(p, "Outline Thickness", "VESPCrosshairOutlineThickness", 1, 5, 0.5)
		end)
		createToggle(p, "Center Dot", "VESPCrosshairCenterDot")
	end)
end

do
	local p = newPage(VIS, "Overlay HUD")
	createSection(p, "Target HUD")
	createToggle(p, "Enabled", "VESTargetHud", { desc = "A small panel with the name, distance and health of the target closest to your aim, so you have the key info without looking away." })
	Theme.conditional(p, function() return Config.VESTargetHud end, function()
		createCycle(p, "HUD Position", "VESPHudPosition", { "Bottom", "Top" })
		createSection(p, "HUD Content")
		createToggle(p, "Show Name", "VESPHudUsername", { desc = "Also shows the real @username, helpful when players use display names that look alike." })
		createToggle(p, "Show Distance", "VESPHudDistance")
		createToggle(p, "Show Health", "VESPHudHealth")
	end)
end

do
	local p = newPage(VIS, "Overlay Radar")
	createSection(p, "Radar")
	createToggle(p, "Enabled", "VRadar", { desc = "A mini-map with the players around you, so you always know where everyone is, even behind you. Drag it to move it; scroll over it to zoom." })
	Theme.conditional(p, function() return Config.VRadar end, function()
		createCycle(p, "View Mode", "VRadarMode", { "2D", "3D" }, {
			desc = "2D: a clean classic radar that's quick to read. 3D: rebuilds the nearby map from above so you can see where players are in relation to walls and buildings.",
		})

		createSection(p, "Size & Range")
		createSlider(p, "Radar Size", "VRadarSize", 120, 480, 5)
		createSlider(p, "Range (studs)", "VRadarRange", 20, 1000, 5, { desc = "How far the radar reaches. Smaller ranges show close fights in more detail; bigger ones give a wider overview." })
		createSlider(p, "Zoom", "VRadarZoom", 0.5, 4, 0.1, { desc = "Zoom in for close-quarters detail or out for the big picture. You can also scroll over the radar." })
		createToggle(p, "Rotate With Camera", "VRadarRotate", { desc = "ON: what's in front of you is always at the top, the most intuitive way to read it. OFF: north is always up, like a real map." })

		createSection(p, "Position")
		createToggle(p, "Lock Position", "VRadarLock", { desc = "Keeps the radar in place so you don't move it by accident." })
		createButton(p, "Reset Radar Position", Theme.Elem, function()
			Config.VRadarX, Config.VRadarY = -1, -1
		end)

		createSection(p, "Players")
		createToggle(p, "Avatar Icons", "VRadarAvatars", { desc = "Shows each player's face, so you know who is who instantly. Off: simple dots for a minimal look." })
		createToggle(p, "Show Names", "VRadarNames")
		createToggle(p, "Show Distance", "VRadarDistance")
		createToggle(p, "Show Health", "VRadarHealth")
		createToggle(p, "Use Team Colors", "VRadarTeamColors")
		createToggle(p, "Show Teammates", "VRadarTeammates")
		createToggle(p, "Selected Bots", "VRadarBots", { desc = "Also shows the bots you selected with the 3D Aim key (in orange), perfect for training sessions." })
		Theme.conditional(p, function() return Config.VRadarMode == "2D" end, function()
			createToggle(p, "Pin To Edge", "VRadarClamp", { desc = "Players outside the range stay on the edge (faded), so you still know which direction they are in." })
		end)

		Theme.conditional(p, function() return Config.VRadarMode == "2D" end, function()
			createSection(p, "Map")
			createSlider(p, "Range Rings", "VRadarRings", 1, 5, 1)
			createToggle(p, "Show Walls", "VRadarObstacles", { desc = "Draws the walls around you, so you can plan routes and see which players are behind cover." })
			Theme.conditional(p, function() return Config.VRadarObstacles end, function()
				createSlider(p, "Wall Opacity (%)", "VRadarObstacleAlpha", 5, 100, 1)
			end)
		end)

		Theme.conditional(p, function() return Config.VRadarMode == "3D" end, function()
			createSection(p, "Map")
			createSlider(p, "Map Angle (°)", "VRadarTilt", 30, 90, 1, { desc = "The angle you look at the map from. Low = a more 3D view; 90 = straight from above, easiest to read." })
			createToggle(p, "Follow Camera Angle", "VRadarFollowTilt", { desc = "The map tilts as you look up or down, so it always feels in line with your view." })
			createCycle(p, "Map Colors", "VRadarStyle", { "Dark", "Color" })
			createCycle(p, "Map Detail", "VRadarDetail", { "Low", "Medium", "High" }, {
				desc = "More detail rebuilds more of the map so it looks closer to the real thing; less detail runs lighter on slower PCs.",
			})
			createToggle(p, "Hide Roofs", "VRadarHideRoofs", { desc = "Removes roofs so you can see players inside buildings." })
			Theme.conditional(p, function() return Config.VRadarHideRoofs end, function()
				createSlider(p, "Roof Height (studs)", "VRadarRoofHeight", 4, 80, 1, { desc = "How high above you a part has to be to count as a roof. Lower it if some roofs still block the view." })
			end)
			createToggle(p, "Compass", "VRadarCompass")
			createToggle(p, "View Cone", "VRadarCone")
		end)

		createSection(p, "Appearance")
		Visuals2D.createColorButton(p, "Accent Color", "VRadarColor")
		createSlider(p, "Background Opacity (%)", "VRadarOpacity", 0, 100, 1)
	end)
end

do
	local p = newPage(VIS, "World X-Ray")
	createSection(p, "X-Ray")
	Theme.keyToggle(p, "Enabled", "WXRay", "WXRayKey", "WXRayMode", { "Always", "Toggle", "Hold" }, {
		onMode = function(mode)
			if mode == "Hold" then Config.WXRay = false end
		end,
	})
	local stat = Instance.new("TextLabel")
	stat.Size = UDim2.new(1, 0, 0, 16)
	stat.AutomaticSize = Enum.AutomaticSize.Y
	stat.TextWrapped = true
	stat.BackgroundTransparency = 1
	stat.TextXAlignment = Enum.TextXAlignment.Left
	stat.Text = "X-Ray is off."
	Theme.label(stat, 13, Theme.Sub)
	stat.LayoutOrder = nextOrder(p)
	stat.Parent = p.frame
	WorldState.xrayState.statLabel = stat
	createSlider(p, "Radius (studs)", "WXRayRadius", 10, 400, 5)
	createCycle(p, "Detail", "WXRayDetail", { "Low", "Medium", "High", "Max" })
	createToggle(p, "Only Hidden Objects", "WXRayOccludedOnly")
	createCycle(p, "Layers", "WXRayLayers", { "Multi", "Single" })
	createSlider(p, "Update Rate (ms)", "WXRayRate", 50, 1000, 10)

	createSection(p, "Objects")
	createToggle(p, "Show Objects", "WXRayWalls")
	Theme.conditional(p, function() return Config.WXRayWalls end, function()
		Visuals2D.createColorButton(p, "Silhouette Color", "WXRayWallColor")
		createSlider(p, "Transparency (%)", "WXRayTransparency", 10, 98, 1)
		createCycle(p, "Style", "WXRayStyle", { "Flat", "Shaded" })
		createToggle(p, "Fade With Distance", "WXRayFade")
		createToggle(p, "Include Floor", "WXRayFloor")
	end)

	createSection(p, "Obstacles")
	createToggle(p, "Tint Obstacles", "WXRayObstacle")
	Theme.conditional(p, function() return Config.WXRayObstacle end, function()
		Visuals2D.createColorButton(p, "Obstacle Color", "WXRayObstacleColor")
		createSlider(p, "Obstacle Opacity (%)", "WXRayObstacleOpacity", 5, 100, 1)
	end)

	createSection(p, "Shape")
	createCycle(p, "Vertices", "WXRayVertices", { "Off", "Dots", "Wireframe" })
	Theme.conditional(p, function() return Config.WXRayVertices ~= "Off" end, function()
		Visuals2D.createColorButton(p, "Vertex Color", "WXRayVertexColor")
	end)

	createSection(p, "Items")
	createToggle(p, "Glowing Items", "WXRayItems")
	Theme.conditional(p, function() return Config.WXRayItems end, function()
		Visuals2D.createColorButton(p, "Item Color", "WXRayItemColor")
		createSlider(p, "Item Opacity (%)", "WXRayItemOpacity", 5, 100, 1)
		createToggle(p, "Names And Distance", "WXRayLabels")
	end)
end

Theme.loadStep(0.48, "Building Misc...")

newSidebarGroups("Misc", {
	{ key = "Character", title = "Character", open = true,
		seq = { "Movement", "Rotation", "Advanced", "Air", "Waypoints", "Control", "Avatar" },
		parent = { Rotation = "Movement", Advanced = "Movement", Air = "Movement" },
		label = { Movement = "Movement Assist" } },
	{ key = "Camera", title = "Camera", open = true },
	{ key = "Environment", title = "Environment", open = true },
})

do
	local p = newPage(WORLD, "Camera View")
	createSection(p, "Field of View")
	createToggle(p, "Enabled", "WCameraFOVEnabled", {
		onChange = function() WorldState.applyWorldFOV() end,
		desc = "Widens or narrows your view. A wider view lets you see more around you; a narrower one makes far targets bigger. Turning it off restores the game's view.",
	})
	Theme.conditional(p, function() return Config.WCameraFOVEnabled end, function()
		createSlider(p, "Field of View (°)", "WCameraFOV", 30, 120, 1)
	end)

	createSection(p, "Zoom")
	createToggle(p, "Enabled", "WZoom", { desc = "Hold a key to zoom in like a scope, perfect for checking far targets. Release it to go back to normal." })
	Theme.conditional(p, function() return Config.WZoom end, function()
		createKeybind(p, "Zoom Key", "WZoomKey", { desc = "The key you hold to zoom." })
		createSlider(p, "Zoom FOV (°)", "WZoomFOV", 5, 60, 1, { desc = "How strong the zoom is. Lower values zoom in closer." })
		createToggle(p, "Smooth Zoom", "WZoomSmooth")
		Theme.conditional(p, function() return Config.WZoomSmooth end, function()
			createSlider(p, "Zoom Speed", "WZoomSpeed", 2, 30, 1)
		end)
	end)

	createSection(p, "Third Person")
	createToggle(p, "Unlock Zoom Out", "WMaxZoom", { desc = "Lets you pull the camera farther back from your character to see more of your surroundings." })
	Theme.conditional(p, function() return Config.WMaxZoom end, function()
		createSlider(p, "Max Distance (studs)", "WMaxZoomDistance", 10, 2000, 10)
	end)
end

do
	local p = newPage(WORLD, "Camera Freecam")
	createSection(p, "Freecam")
	Theme.keyToggle(p, "Enabled", "WFreecamEnabled", "WFreecamKey", "WFreecamMode", { "Toggle", "Hold" }, {
		onChange = function(on) WorldState.setFreecam(on) end,
		onMode = function(mode)
			if mode == "Hold" and Config.WFreecamEnabled then
				Config.WFreecamEnabled = false
				WorldState.setFreecam(false)
			end
		end,
	})
	createBanner(p, "WASD to move, E / Q to go up / down, hold Shift to boost.", function() return true end)

	createSection(p, "Flight")
	createSlider(p, "Fly Speed", "WFreecamSpeed", 0.1, 10, 0.1)
	createSlider(p, "Shift Boost (x)", "WFreecamBoost", 1, 10, 0.5, { desc = "How much faster you fly while holding Shift, to cross big maps quickly." })
	createToggle(p, "Smooth Motion", "WFreecamSmooth", { desc = "Smooth starts and stops for cinematic, steady camera moves." })

	createSection(p, "Mouse Look")
	createSlider(p, "Mouse Sensitivity", "WFreecamSensitivity", 0.1, 3, 0.05)
	createToggle(p, "Invert Y", "WFreecamInvertY")

end

do
	local p = newPage(WORLD, "Character Control")
	createSection(p, "Position Control")
	createToggle(p, "Freeze Character", "WFreecamLockCharacter", {
		onChange = function(on) WorldState.setCharacterLock(on) end,
		desc = "Keeps your character still, so it doesn't walk off or fall while you fly the camera around.",
	})
	Theme.keyToggle(p, "Click Teleport", "WFreecamTeleportOnClick", "WFreecamTPKey", "WFreecamTPMode", { "Toggle", "Hold" }, {
		desc = "Left click anywhere to instantly move your character there, facing where you look. Great for getting around a map quickly. Clicks on this menu are ignored.",
		onMode = function(mode)
			if mode == "Hold" then Config.WFreecamTeleportOnClick = false end
		end,
	})

	createSection(p, "Idle")
	createToggle(p, "Anti AFK", "MAntiAFK")
	Theme.conditional(p, function() return Config.MAntiAFK end, function()
		createSlider(p, "Click After Idle (s)", "MAntiAFKInterval", 30, 1080, 10)
		local status = Instance.new("TextLabel")
		status.Size = UDim2.new(1, 0, 0, 16)
		status.AutomaticSize = Enum.AutomaticSize.Y
		status.BackgroundTransparency = 1
		status.TextWrapped = true
		status.TextXAlignment = Enum.TextXAlignment.Left
		status.Text = WorldState.afk.last and ("Last idle click: " .. WorldState.afk.last) or "No idle click needed yet."
		Theme.label(status, 13, Theme.Sub)
		status.LayoutOrder = nextOrder(p)
		status.Parent = p.frame
		WorldState.afk.label = status
	end)
end

do
	local p = newPage(WORLD, "Character Avatar")
	createSection(p, "Copy Avatar")
	createTextBox(p, "Username", "AvatarUsername")
	createButton(p, "Copy Avatar", Theme.Elem, WorldState.avatarCopy)

	createSection(p, "Add Item")
	createTextBox(p, "Asset ID", "AvatarAssetId")
	createButton(p, "Add Item", Theme.Elem, WorldState.avatarAdd)

	createSection(p, "Options")
	createToggle(p, "Keep On Respawn", "AvatarKeep")
	createButton(p, "Reset To My Avatar", Theme.Off, WorldState.avatarReset)
	local status = Instance.new("TextLabel")
	status.Size = UDim2.new(1, 0, 0, 0)
	status.AutomaticSize = Enum.AutomaticSize.Y
	status.BackgroundTransparency = 1
	status.TextWrapped = true
	status.TextXAlignment = Enum.TextXAlignment.Left
	status.Text = "Changes are only visible to you."
	Theme.label(status, 14, Theme.Sub)
	status.LayoutOrder = nextOrder(p)
	status.Parent = p.frame
	WorldState.avatar.label = status
end

do
	local p = newPage(WORLD, "Environment Lighting")
	createSection(p, "Ambience")
	createToggle(p, "Enabled", "WAmbience")
	Theme.conditional(p, function() return Config.WAmbience end, function()
		Visuals2D.createColorButton(p, "Ambient Color", "WAmbienceColor")
	end)

	createSection(p, "Brightness")
	createToggle(p, "Enabled", "WCustomBrightness")
	Theme.conditional(p, function() return Config.WCustomBrightness end, function()
		createSlider(p, "Brightness", "WBrightness", 0, 10, 0.1)
	end)

	createSection(p, "Exposure")
	createToggle(p, "Enabled", "WCustomExposure")
	Theme.conditional(p, function() return Config.WCustomExposure end, function()
		createSlider(p, "Exposure", "WExposureCompensation", -5, 5, 0.1)
	end)

	createSection(p, "Time of Day")
	createToggle(p, "Enabled", "WCustomTime")
	Theme.conditional(p, function() return Config.WCustomTime end, function()
		createSlider(p, "Hour (0-24)", "WClockTime", 0, 24, 0.1)
	end)

	createSection(p, "Shadows")
	createToggle(p, "Hide Shadows", "WNoShadows", { desc = "Removes shadows so dark corners are easier to see into, and can help performance." })
end

do
	local p = newPage(WORLD, "Environment Effects")
	createSection(p, "Fog")
	createToggle(p, "Enabled", "WCustomFog")
	Theme.conditional(p, function() return Config.WCustomFog end, function()
		Visuals2D.createColorButton(p, "Fog Color", "WFogColor")
		createSlider(p, "Fog Start (studs)", "WFogStart", 0, 2000, 10, { desc = "How far away the fog starts. Push it out to see farther." })
		createSlider(p, "Fog End (studs)", "WFogDistance", 0, 5000, 10, { desc = "Where the fog becomes fully thick. A larger value gives a clearer view of the distance." })
	end)

	createSection(p, "Bloom")
	createToggle(p, "Enabled", "WGlow", { desc = "Makes bright surfaces glow for a more vivid look." })
	Theme.conditional(p, function() return Config.WGlow end, function()
		createSlider(p, "Bloom Intensity", "WBloomIntensity", 0, 3, 0.05)
		createSlider(p, "Bloom Size", "WBloomSize", 0, 56, 1)
		createSlider(p, "Bloom Threshold", "WBloomThreshold", 0, 4, 0.05, { desc = "How bright something must be to glow. Lower values make more things glow." })
	end)

	createSection(p, "Color Filter")
	createToggle(p, "Enabled", "WColorFilter")
	Theme.conditional(p, function() return Config.WColorFilter end, function()
		Visuals2D.createColorButton(p, "Tint Color", "WColorFilterTint")
		createSlider(p, "Saturation", "WSaturation", -1, 1, 0.05)
		createSlider(p, "Contrast", "WContrast", -1, 1, 0.05)
	end)

	createSection(p, "Blur")
	createToggle(p, "Enabled", "WBlur")
	Theme.conditional(p, function() return Config.WBlur end, function()
		createSlider(p, "Blur Strength", "WBlurSize", 1, 56, 1)
	end)
end

do
	local p = newPage(WORLD, "Character Waypoints")
	createSection(p, "New Waypoint")
	createTextBox(p, "Waypoint Name", "WWaypointName")
	createButton(p, "Save Current Position", Theme.Elem, WorldState.createWaypoint)

	createSection(p, "Saved Waypoints")
	createCycle(p, "Selected Waypoint", "WWaypointSelected", WorldState.waypointOptions)
	createButton(p, "Teleport To Waypoint", Theme.Elem, WorldState.gotoWaypoint)
	createButton(p, "Set To Current Position", Theme.Elem, WorldState.updateWaypoint)
	createButton(p, "Delete Waypoint", Theme.Off, WorldState.removeWaypoint)

	createSection(p, "Travel")
	createToggle(p, "Smooth Travel", "WWaypointTween", { desc = "Glides to the waypoint instead of jumping there, for a smoother, less noticeable trip." })
	Theme.conditional(p, function() return Config.WWaypointTween end, function()
		createSlider(p, "Travel Speed", "WWaypointTweenSpeed", 10, 500, 5)
	end)

	createSection(p, "Marker")
	createToggle(p, "Enabled", "WWaypointVisualize")
	Theme.conditional(p, function() return Config.WWaypointVisualize end, function()
		Visuals2D.createColorButton(p, "Marker Color", "WWaypointColor")
		createToggle(p, "Show Distance", "WWaypointDistance")
	end)
end

local function a3dLocked() return false end
local function a3dFovLocked() return Config.A3DGlobalMode end

Theme.loadStep(0.6, "Building Aim...")

do
	local p = newPage(A3D, "3D General")
	createSection(p, "Master")
	createToggle(p, "Enabled", "A3DMaster", {
		clickOnly = true,
		onChange = function(on)
			if on then
				A3DAutoAcquireSuppressed = false
				start3DSeed()
			else
				Config.A3DEnabled = false
				Config.A3DTriggerBotEnabled = false
				Flick3DState.resetTrigger()
				A3DTrackActive = false
				A3DTrackHeld = false
				stop3DSeed()
				clear3DCache()
				releaseTarget3D()
			end
		end,
		desc = "A safety switch for 3D Aim: while it's off, selecting and tracking are fully disabled so nothing can start by accident.",
	})

	createSection(p, "Activation")
	Theme.keyToggle(p, "Aim Assist", "A3DEnabled", "A3DTrackKey", "A3DMode", { "Toggle", "Hold", "Always" }, {
		lock = a3dLocked, mouse = true,
		onMode = function(mode)
			A3DTrackHeld = false
			if mode ~= "Flick" and Flick3DState.source == "mode" then Flick3DState.finishFlick3D() end
			if mode == "Hold" or mode == "Flick" then

				Config.A3DEnabled = false
				A3DTrackActive = false
			else
				A3DTrackActive = Config.A3DEnabled and mode == "Toggle"
			end
		end,
		onChange = function(on)
			if on then
				A3DAutoAcquireSuppressed = false
				if not Target3D and Config.A3DMode == "Always" then acquireBest3D() end
				A3DTrackActive = Config.A3DMode == "Toggle"
			else
				A3DTrackActive = false
				A3DTrackHeld = false
				if Flick3DState.source ~= "key" then Flick3DState.finishFlick3D() end
			end
		end,
		desc = "Turns 3D tracking on or off. Toggle: press to switch. Hold: tracks while held, for full control. Always: tracks whenever it's on. For one quick move and click, use Flick Shot.",
	})
	createCycle(p, "Aim Method", "A3DTrackingMethod", { "Mouse Move", "Camera" }, {
		lock = Theme.only3D, lockText = "3D only", showLocked = true,
		desc = "Mouse Move: moves your cursor, works like your own hand. Camera: turns the camera smoothly, ideal for first person.",
	})
	createSection(p, "Targeting")
	createCycle(p, "Target Source", "A3DTargetSource", { "Memory", "Select With Cursor (Recommended for Bots)" }, {
		lock = a3dLocked,
		desc = "Memory: follows other players automatically. Select With Cursor: point at a bot or NPC and press the select key to train on it and every target like it.",
	})
	Theme.conditional(p, function() return Config.A3DTargetSource == "Memory" end, function()
		createCycle(p, "Body Part", "A3DMemoryPart", { "Head", "LeftArm", "RightArm", "RightLeg", "LeftLeg", "Torso", "Closest Part" }, {
			lock = a3dLocked,
			desc = "Which body part to aim at on players. Head for precision, Torso for consistency, or Closest Part to always aim at whatever part is nearest your cursor.",
		})
	end)
	Theme.conditional(p, function() return Config.A3DTargetSource == "Select With Cursor (Recommended for Bots)" end, function()
		createCycle(p, "Body Part", "A3DCursorPart", { "Selected Part", "Head", "Torso", "LeftArm", "RightArm", "LeftLeg", "RightLeg" }, {
			lock = Theme.only3D, lockText = "3D only", showLocked = true,
			desc = "Selected Part: aims exactly where you selected. Any other option aims at that body part of the selected target (for example always the Head), whatever you clicked on.",
		})
	end)


	Theme.conditional(p, function() return Config.A3DTargetSource == "Select With Cursor (Recommended for Bots)" end, function()
		createSection(p, "Aim Point")
		createCycle(p, "Aim At", "A3DAimPoint", { "HitPoint", "PartCenter", "Random Point" }, {
			desc = "HitPoint: aims at the exact spot you selected, on every similar target. PartCenter: aims at the middle of the part, the most stable option. Random Point: every new target gets its own random spot inside the part, so your aim never hits the same place twice in a row.",
		})
		Theme.conditional(p, function() return Config.A3DAimPoint == "Random Point" end, function()
			createSlider(p, "Precision Area (%)", "A3DRandomPrecision", 0, 100, 1, {
				desc = "Size of the area where the random spot is picked: the target's silhouette exactly as you see it on screen, shrunk toward the center of the part. Small = random spots stay close to the center for consistent hits; 100% = any visible spot of the target (head, limbs, accessories...) for maximum variety.",
			})
			createSlider(p, "Randomness (%)", "A3DRandomSpread", 0, 100, 1, {
				desc = "How freely the spot can land inside the Precision Area. Low = spots gather near the center with only small variations; 100% = completely random: any spot in the area is equally likely. A new spot is picked every time you start tracking a target.",
			})
		end)
	end)
	createSection(p, "Tracking Behavior")
	createToggle(p, "Legit Aim", "A3DLimitNoTrack", {
		lock = a3dLocked,
		desc = "The assist only helps while your cursor is already on the target and lets go the moment you move off it. Your own hand does the flick; the assist just steadies the aim once you're there. Because it never drags your view to a target you weren't looking at, your movement looks like a good player's, not a lock-on, which makes it much harder to spot in spectate or recordings.",
	})
	Theme.conditional(p, function() return Config.A3DLimitNoTrack end, function()
		createSlider(p, "Limit Hold (%)", "A3DLimitHold", 0, 100, 1, {
			lock = a3dLocked,
			desc = "Adds resistance when you try to leave the target, so small slips don't pull you off it. Higher = stickier. A quick, big move still breaks free whenever you want.",
		})
		createToggle(p, "Start On Target", "A3DStartOnTarget", {
			lock = Theme.only3D, lockText = "3D only", showLocked = true,
			desc = "Never pulls your cursor toward a target on its own: it only starts helping once you've put the cursor on the target yourself. Ideal if you want the assist to feel completely natural.",
		})
		createToggle(p, "Show Silhouette", "A3DSilhouetteShow", {
			lock = Theme.only3D, lockText = "3D only", showLocked = true,
			desc = "Shows the target's shape that counts as on target: blue while you're on it (helping) and grey while you're off it (paused).",
		})
	end)
	createToggle(p, "Sticky Target", "A3DSticky", {
		lock = a3dLocked,
		desc = "Once tracking a target, it stays on it and won't jump to another, so you finish one target before moving to the next.",
	})
	createToggle(p, "Right-Click Stop", "A3DRightClickStop", {
		lock = a3dLocked,
		desc = "Right click to stop tracking instantly, handy when you need full manual control right away.",
	})
	createToggle(p, "Dynamic Closest Part", "A3DFreeDynamic", {
		lock = Theme.only3D, lockText = "3D only", showLocked = true,
		desc = "Aims at whichever body part of the target is closest to your cursor, so you can choose head or body just by moving your aim.",
	})
	Theme.conditional(p, function() return Config.A3DFreeDynamic end, function()
		createSlider(p, "Switch Ease (%)", "A3DDynamicEase", 0, 100, 1, {
			lock = Theme.only3D, lockText = "3D only", showLocked = true,
			desc = "How easily it switches between body parts. Higher = switches as soon as you move toward another part; lower = stays on the current part longer.",
		})
	end)


	createSlider(p, "Detection Range (studs)", "A3DMaxStuds", 0, 2000, 10, {
		lock = Theme.only3D, lockText = "3D only", showLocked = true,
		desc = "Only targets within this distance from you are tracked, so it ignores far-away enemies and focuses on the ones that matter. 0 = no limit.",
	})
	createSection(p, "Markers")
	createToggle(p, "Aim Point Marker", "A3DShowMarker", { desc = "Marks the exact point being aimed at while the assist tracks, so you always know where it is going." })
	Theme.conditional(p, function() return Config.A3DShowMarker end, function()
		Visuals2D.createColorButton(p, "Aim Point Color", "A3DMarkerColor")
	end)
	createToggle(p, "Selection Marker", "A3DSelMarker", {
		onChange = function(on)
			Config.SelMarker = on
			if not on then
				H2D.ring("SelMarker2D", 0, 0, false)
				H2D.ring("SelMarker3D", 0, 0, false)
				H2D.selAllHide()
			end
		end,
		desc = "Shows which target you selected with the Select Key, for both 2D and 3D targets. It never changes or clears your selection.",
	})
	Theme.conditional(p, function() return Config.A3DSelMarker end, function()
		createCycle(p, "Mark", "A3DSelMarkerMode", { "All Targets", "Selected Only" }, {
			desc = "All Targets: every instance in Selection > Current Selection gets a ring and the one you selected stays solid. Selected Only: just the target you picked.",
		})
		Theme.conditional(p, function() return Config.A3DTargetSource == "Select With Cursor (Recommended for Bots)" end, function()
			createCycle(p, "Marker Point", "A3DSelMarkerPoint", { "Selected Point", "Part Center" }, {
				desc = "Selected Point: the marker sits exactly where you pressed the Select Key. Part Center: the marker sits in the middle of the part.",
			})
		end)
		Visuals2D.createColorButton(p, "Selection Color", "A3DSelMarkerColor")
	end)
	createToggle(p, "Target Marker", "A3DTargetMarker", {
		lock = Theme.only3D, lockText = "3D only", showLocked = true,
	})
	Theme.conditional(p, function() return Config.A3DTargetMarker end, function()
		Visuals2D.createColorButton(p, "Target Color", "A3DTargetMarkerColor")
	end)

end

do
	local p = newPage(A3D, "3D Selection")
	register(function()
		local category = Categories["Aim"]
		if not category then return end
		local visible = Config.A3DTargetSource == "Select With Cursor (Recommended for Bots)"
		local tabButton = category.tabButtons["3D Selection"]
		if tabButton then
			tabButton:SetAttribute("CondHidden", not visible)
			if category.applyGroups then category.applyGroups() end
		end
		if not visible and category.active == "3D Selection" then
			selectTab("Aim", "3D General")
		end
	end)
	createSection(p, "Selection")
	createKeybind(p, "Select Key", "A3DKey", {
		lock = a3dLocked,
		desc = "Point at a 3D part or a 2D screen element and press it to select it: the script detects which kind it is, and every similar target is found automatically. Press it again on a selected target to release it. With Wall Check on, only 3D targets in the same area as your selection count.",
	})
	do
		table.insert(p.keys, "A3DSelectMode")
		local holder = Instance.new("Frame")
		holder.Size = UDim2.new(1, 0, 0, 18)
		holder.BackgroundTransparency = 1
		holder.LayoutOrder = nextOrder(p)
		holder.Parent = p.frame
		local label = Instance.new("TextLabel")
		label.Size = UDim2.new(0.5, -6, 1, 0)
		label.BackgroundTransparency = 1
		label.TextXAlignment = Enum.TextXAlignment.Left
		label.Text = "Target Type"
		Theme.label(label, 15)
		label.Parent = holder
		local field = Instance.new("TextButton")
		field.AnchorPoint = Vector2.new(1, 0.5)
		field.Position = UDim2.new(1, 0, 0.5, 0)
		field.Size = UDim2.new(0.5, 0, 0, 16)
		field.Text = "3D Targets"
		field.Parent = holder
		Theme.roundButton(field)
		Theme.label(field, 14)
		Theme.fitDropdown(holder, label, field)
		field.MouseButton1Click:Connect(function()
			Config.A3DSelectMode = Config.A3DSelectMode == "2D" and "3D" or "2D"
			H2D.hoverBox(nil)
			H2D.hoverPart(nil, nil)
			Theme.popIn(field, 0.94, "UIAnimMenu")
			refreshAll()
		end)
		register(function()
			field.Text = Config.A3DSelectMode == "2D" and "2D Targets" or "3D Targets"
		end, p)
		addDesc(p)
	end
	createToggle(p, "Hover Highlight", "A3DHoverHighlight", {
		lock = a3dLocked,
		desc = "While nothing is selected, whatever is under your cursor (a 3D part or a 2D screen element) gets a white outline with its corners marked, so you can see exactly what the Select Key will grab before you press it.",
	})
	createToggle(p, "Area Selection", "A3DHitboxSelection", {
		lock = a3dLocked,
		desc = "Shows an area around the cursor: the Select Key grabs any target touching it and it replaces the FOV circle. Easier to grab small or fast targets.",
	})
	Theme.conditional(p, function() return Config.A3DHitboxSelection end, function()
		createCycle(p, "Area Shape", "A3DHitboxShape", { "Square", "Circle" }, { lock = a3dLocked })
		Visuals2D.createColorButton(p, "Area Color", "A3DHitboxColor")
		createSlider(p, "Area Width (px)", "A3DHitboxWidth", 10, 800, 5, { lock = a3dLocked, desc = "Width of the area (diameter for Circle). Wider is more forgiving." })
		createSlider(p, "Area Height (px)", "A3DHitboxHeight", 10, 800, 5, {
			lock = function() return a3dLocked() or Config.A3DHitboxShape == "Circle" end,
			desc = "Height of the area (Square only).",
		})
	end)

	createSection(p, "Current Selection")
	do
		local info = Instance.new("TextLabel")
		info.Size = UDim2.new(1, 0, 0, 18)
		info.AutomaticSize = Enum.AutomaticSize.Y
		info.TextWrapped = true
		info.BorderSizePixel = 0
		info.BackgroundColor3 = Theme.Elem
		Theme.label(info, 14)
		info.LayoutOrder = nextOrder(p)
		info.Parent = p.frame
		Instance.new("UICorner", info).CornerRadius = UDim.new(0, 5)
		Theme.border(info, Theme.Border)
		local function update() info.Text = A3DGroup.describeSelection() end
		register(update, p)
		task.spawn(function()
			while info.Parent and Screen.Parent do
				if p.frame.Visible and WindowShown then update() end
				task.wait(0.5)
			end
		end)
	end
	createButton(p, "Clear Selection", Theme.Off, function()
		releaseTarget3D()
		H2D.clearAll()
		refreshAll()
	end)

	createSection(p, "Behavior")
	createToggle(p, "Multi-Select", "A3DMulti", {
		lock = a3dLocked,
		desc = "Lets you select several different kinds of target of the same type at once: several 3D kinds together, or several 2D kinds together (up to 8), and the assist tracks whichever selected target fits best. 2D and 3D can't be mixed: selecting a 2D target releases the 3D selection and vice versa. Press the Select Key on a selected target to release only that kind. OFF: each new selection replaces the previous one.",
	})
	createToggle(p, "Only Selected", "A3DOnlySelected", {
		lock = a3dLocked,
		desc = "ON: only what you selected (and the targets similar to it) is tracked; nothing else is picked up automatically. OFF: when nothing is selected, other valid targets can be tracked too.",
	})

	createSection(p, "Filters")
	createToggle(p, "Skip Backdrops", "A3DSkipBackdrops", {
		lock = a3dLocked,
		desc = "The Select Key ignores the terrain and huge parts such as floors, baseplates and big walls, so you never select the scenery by accident.",
	})
	createToggle(p, "Skip Invisible", "A3DIgnoreInvisible", {
		lock = Theme.only3D, lockText = "3D only", showLocked = true,
		desc = "Ignores invisible parts, so the assist never aims at something you can't see.",
	})
	createCycle(p, "Match Strictness", "A3DFamilyMatch", { "Balanced", "Strict", "Relaxed" }, {
		lock = a3dLocked,
		desc = "How similar other targets must be to the one you selected to be tracked too. Strict: only identical ones. Balanced: recommended. Relaxed: catches more variations.",
	})
	createSlider(p, "Parent Levels", "A3DAncestorDepth", 0, 10, 1, {
		lock = Theme.only3D, lockText = "3D only", showLocked = true,
		desc = "How much of the surroundings (the folders and models the part is inside) must match when looking for similar targets. Raise it if unrelated parts get picked; lower it if real targets are missed. 10 = every level.",
	})
end

do
	local p = newPage(A3D, "3D Targets")
	createSection(p, "Checks")
	createToggle(p, "Wall Check", "A3DWallCheck", {
		lock = Theme.only3D, lockText = "3D only", showLocked = true,
		desc = "Ignores targets behind walls, so the assist only helps with targets you can actually hit.",
	})
	Theme.conditional(p, function() return Config.A3DWallCheck end, function()
		createToggle(p, "Wall Edge Tolerance", "A3DWallCheckLimitEnabled", {
			lock = Theme.only3D, lockText = "3D only", showLocked = true,
			desc = "Still allows a target that is just barely behind a wall edge, so you don't lose it when it peeks around a corner.",
		})
		Theme.conditional(p, function() return Config.A3DWallCheckLimitEnabled end, function()
			createSlider(p, "Edge Distance (px)", "A3DWallCheckLimit", 0, 100, 1, { lock = Theme.only3D, lockText = "3D only", showLocked = true, })
		end)
	end)
	createToggle(p, "Health Check", "A3DHealthCheck", {
		lock = Theme.only3D, lockText = "3D only", showLocked = true,
		desc = "Ignores dead targets, so the assist never wastes time on them.",
	})
	createToggle(p, "Team Check", "A3DTeamCheck", {
		lock = Theme.only3D, lockText = "3D only", showLocked = true,
		desc = "Ignores your teammates. Bots and NPCs are not affected.",
	})

	createBanner(p, "Global Mode is active: the closest valid target to the cursor is always used", function() return Config.A3DGlobalMode end)
	Theme.conditional(p, function() return not Config.A3DGlobalMode end, function()
	createSection(p, "Priority")
	Theme.multiCycle(p, "Order By", "A3DPriority", { "Closest", "Smallest", "Largest", "ScreenCenter" }, {
		lock = a3dFovLocked,
		exclusive = { Smallest = "Largest", Largest = "Smallest" },
		desc = "Decides which target is chosen first when several are available. Click options to combine them, for example Closest + Smallest to prefer small targets near your cursor. The number shows their order of importance.",
	})
	end)
	createSection(p, "Part Rules")
	createToggle(p, "Queryable Only", "A3DCheckCanQuery", {
		lock = Theme.only3D, lockText = "3D only", showLocked = true,
		desc = "Ignores parts that can't be detected by the game's raycasts, avoiding decorative or hidden parts.",
	})
	createToggle(p, "Solid Only", "A3DRequireCanCollide", {
		lock = Theme.only3D, lockText = "3D only", showLocked = true,
		desc = "Ignores parts you can walk through, avoiding effects and decorations.",
	})
	createSection(p, "Fading Targets")
	createToggle(p, "Skip Fading", "A3DIgnoreFading", {
		lock = a3dLocked,
		desc = "Ignores targets that are fading out (disappearing), so you don't waste time on targets that are already gone.",
	})
	do
		createSlider(p, "Fade Threshold", "A3DFadeThreshold", 0.05, 0.95, 0.05, {
			desc = "How faded a target must be to be ignored. Lower values skip targets earlier in their fade.",
			lock = function() return a3dLocked() or not Config.A3DIgnoreFading end,
			lockText = NA,
		})
		createSection(p, "Idle Targets")
		createToggle(p, "Skip Idle", "A3DIgnoreStale", {
			lock = a3dLocked,
			desc = "Ignores targets that haven't moved or changed for a while, useful when only moving targets matter.",
		})
		createSlider(p, "Idle Time (s)", "A3DStaleTime", 0.1, 3, 0.05, {
			lock = function() return a3dLocked() or not Config.A3DIgnoreStale end,
			lockText = NA,
		})
	end
	p.boxSplit = "Field of View"
	createSection(p, "Field of View")
	createBanner(p, "Global Mode is active: FOV controls are hidden", function() return Config.A3DGlobalMode end)
	Theme.conditional(p, function() return not Config.A3DGlobalMode end, function()
	createToggle(p, "Show Circle", "A3DShowFOV", { lock = a3dFovLocked })
	createToggle(p, "Only Inside FOV", "A3DOnlyInFOV", {
		lock = a3dFovLocked,
		desc = "ON: only helps with targets inside the FOV circle, so you decide which area matters. OFF: can help with targets anywhere on screen.",
	})
	createSlider(p, "Radius (px)", "A3DFOVRadius", 10, 800, 5, { lock = a3dFovLocked })
	Theme.conditional(p, function() return Config.A3DGlobalMode or not Config.A3DOnlyInFOV end, function()
		createSection(p, "Off-Screen")
		createToggle(p, "Track Off-Screen", "A3DTrackOffscreen", {
			lock = Theme.only3D, lockText = "3D only", showLocked = true,
			desc = "When no target is on screen, turns you toward the nearest one, even behind you. Great for never losing track of enemies.",
		})
	end)
	do
		createSection(p, "Appearance")
		createSlider(p, "Line Thickness", "A3DFOVThickness", 1, 10, 1, { lock = a3dFovLocked })
		createSlider(p, "Line Transparency", "A3DFOVTransparency", 0, 1, 0.05, { lock = a3dFovLocked })
		createToggle(p, "Fill", "A3DFOVFilled", { lock = a3dFovLocked })
		createSlider(p, "Fill Transparency", "A3DFOVFillTransparency", 0, 1, 0.05, { lock = a3dFovLocked })
		Visuals2D.createColorButton(p, "Circle Color", "A3DFOVColor")
	end
	end)

end

do
	newPage(A3D, "3D Smoothing")
	local p = newPage(A3D, "3D Smoothing General")
	createSection(p, "Smoothing")
	createCycle(p, "Smoothing Type", "A3DSmoothMode", { "Exponential", "Factor", "Constant", "Instant" }, {
		desc = "How the aim moves toward the target. Exponential: natural and smooth (recommended). Factor: steady catch-up. Constant: same speed at every distance. Instant: snaps right onto the target.",
	})
	createSlider(p, "Speed", "A3DSpeed", 1, 120, 1, { lock = a3dNotExp, lockText = NA })
	createSlider(p, "Factor", "A3DFactor", 0.01, 1, 0.01, { lock = a3dNotFactor, lockText = NA })
	createSlider(p, "Rate (px/s)", "A3DPixelsPerSecond", 100, 10000, 100, { lock = a3dNotConstant, lockText = NA })
	createToggle(p, "Per-Axis Smoothing", "A3DSmoothnessEnabled", {
		desc = "Lets you set different smoothing for horizontal and vertical movement, for example fast side-to-side tracking with steadier up-and-down."
	})
	Theme.conditional(p, function() return Config.A3DSmoothnessEnabled end, function()
		createSlider(p, "Horizontal (X)", "A3DSmoothnessX", 0, 1, 0.001, { desc = "Extra smoothing for left / right movement. Higher = calmer horizontal tracking." })
		createSlider(p, "Vertical (Y)", "A3DSmoothnessY", 0, 1, 0.001, { desc = "Extra smoothing for up / down movement. Higher = calmer vertical tracking." })
	end)
	createSlider(p, "Overall Strength", "A3DStrength", 0, 1, 0.01, { desc = "How strongly the aim follows the target. Lower values give a light, subtle help that feels like your own aim; higher values give a firm, precise lock-on." })
	do
		createSection(p, "Shake")
		createSlider(p, "Amount (px)", "A3DJitter", 0, 20, 0.5, { desc = "Adds a tiny random variation to the movement so it feels more human (Mouse Move only)." })
	end
	createSection(p, "Custom Easing")
	createToggle(p, "Custom Easing", "A3DEaseEnabled", {})
	Theme.conditional(p, function() return Config.A3DEaseEnabled end, function()
		createCycle(p, "Curve", "A3DEasePreset", { "Fast Finish", "Balanced", "Soft Finish", "Custom" }, {})
		Theme.easingEditor(p, {})
		createSlider(p, "Range (px)", "A3DEaseRange", 20, 800, 5, {})
		createSlider(p, "Minimum Pull (%)", "A3DEaseFloor", 1, 60, 1, {})
	end)
	local p = newPage(A3D, "3D Smoothing Flick")
	do
	local function flickProfileAvailable()
		return Config.A3DFlickEnabled
	end
	local function off() return not flickProfileAvailable() end
	local function offExp() return not flickProfileAvailable() or Config.A3DFlickSmoothMode ~= "Exponential" end
	local function offFactor() return not flickProfileAvailable() or Config.A3DFlickSmoothMode ~= "Factor" end
	local function offConst() return not flickProfileAvailable() or Config.A3DFlickSmoothMode ~= "Constant" end
	createSection(p, "Initial Flick")
	createToggle(p, "Enabled", "A3DFlickEnabled", {
		desc = "Makes the first move to a new target a quick snap, then switches to your normal smooth tracking. The Flick activation has its own settings in Flick Shot.",
	})
	Theme.conditional(p, flickProfileAvailable, function()
	createSection(p, "Flick Finish")
	createSlider(p, "Finish Radius (px)", "A3DFlickFinishRadius", 1, 100, 1, {
		lock = off, lockText = NA,
		desc = "How close to the target the snap has to get before smooth tracking takes over. Bigger = shorter snaps.",
	})
	createSection(p, "Flick Smoothing")
	createCycle(p, "Flick Type", "A3DFlickSmoothMode", { "Exponential", "Factor", "Constant", "Instant" }, {
		lock = off, lockText = NA,
		desc = "How the snap moves. Exponential: fast but natural (recommended). Factor: steady. Constant: same speed at every distance. Instant: jumps straight onto the target.",
	})
	createSlider(p, "Speed", "A3DFlickSpeed", 1, 100, 1, { lock = offExp, lockText = NA, desc = "How fast the snap is. Low = a gentle, natural glide; high = a near-instant snap." })
	createSlider(p, "Factor", "A3DFlickFactor", 0.01, 1, 0.01, { lock = offFactor, lockText = NA })
	createSlider(p, "Rate (px/s)", "A3DFlickPixelsPerSecond", 100, 10000, 100, { lock = offConst, lockText = NA })
	createToggle(p, "Per-Axis Smoothing", "A3DFlickSmoothnessEnabled", {
		lock = off, lockText = NA,
		desc = "Gives the snap its own horizontal and vertical smoothing, separate from tracking.",
	})
	Theme.conditional(p, function() return Config.A3DFlickSmoothnessEnabled end, function()
		createSlider(p, "Horizontal (X)", "A3DFlickSmoothnessX", 0, 1, 0.001, { lock = off, lockText = NA, desc = "Smooths the left / right part of the snap. Higher = softer horizontal snap." })
		createSlider(p, "Vertical (Y)", "A3DFlickSmoothnessY", 0, 1, 0.001, { lock = off, lockText = NA, desc = "Smooths the up / down part of the snap. Higher = softer vertical snap." })
	end)
	createSlider(p, "Overall Strength", "A3DFlickStrength", 0, 1, 0.01, { lock = off, lockText = NA, desc = "How strongly the snap pulls toward the target. Lower = a lighter, more natural flick." })
	createSection(p, "Flick Shake")
	createSlider(p, "Amount (px)", "A3DFlickJitter", 0, 20, 0.5, { lock = off, lockText = NA, desc = "Adds a tiny random variation to the snap so it feels more human (Mouse Move only)." })
	end)
	end
	local p = newPage(A3D, "3D Smoothing Adjustment")
	createSection(p, "Flick Adjustment")
	createToggle(p, "Enabled", "A3DAdjustFlick", {
		lock = a3dLocked,
		desc = "If your aim drifts too far from the target, a quick correction brings it back onto it, so you never lose the target completely.",
	})
	Theme.conditional(p, function() return Config.A3DAdjustFlick end, function()
		createToggle(p, "Silhouette Shape", "A3DAdjustSilhouette", {
			lock = Theme.only3D, lockText = "3D only", showLocked = true,
			desc = "Makes the correction area follow the target's real shape instead of a box, for a more natural feel on characters.",
		})
		createSlider(p, "Trigger Radius (%)", "A3DAdjustFlickRadius", 1, 500, 5, {
			lock = a3dLocked,
			desc = "How far from the target you can drift before the correction kicks in. Bigger = more freedom before it helps.",
		})
		createSlider(p, "Return Speed", "A3DAdjustFlickSpeed", 1, 100, 1, {
			lock = a3dLocked,
			desc = "How fast the correction brings you back. Low = gentle; high = immediate.",
		})
		createToggle(p, "Show Trigger Radius", "A3DLimitShow", { lock = a3dLocked, desc = "Draws the correction area around the target so you can see and fine-tune it." })
	end)

	local p = newPage(A3D, "3D Smoothing Prediction")
	createSection(p, "Prediction")
	createToggle(p, "Enabled", "A3DPredictionEnabled", {
		desc = "Aims slightly ahead of moving targets, so you stay on them instead of always lagging behind.",
	})
	Theme.conditional(p, function() return Config.A3DPredictionEnabled end, function()
		createSlider(p, "Lead Time (s)", "A3DPredictionTime", 0, 1, 0.01, {
			lock = function() return Config.A3DPredictionPing end, lockText = "AUTO", showLocked = true,
			desc = "How far ahead to aim. Raise it if you keep falling behind moving targets; lower it if you overshoot.",
		})
		createSlider(p, "Horizontal Divisor", "A3DPredictionX", 0.01, 10, 0.01, {
			lock = function() return Config.A3DPredictionPing end, lockText = "AUTO", showLocked = true,
			desc = "Reduces how far ahead it aims sideways. Raise it if you overshoot targets moving left / right.",
		})
		createSlider(p, "Vertical Divisor", "A3DPredictionY", 0.01, 10, 0.01, {
			lock = function() return Config.A3DPredictionPing end, lockText = "AUTO", showLocked = true,
			desc = "Reduces how far ahead it aims vertically. Raise it if you overshoot jumping or falling targets.",
		})
		createToggle(p, "Adaptive Lead", "A3DPredictionPing", {
			desc = "Works out the perfect lead for you, using how the target moves, how far it is and your connection's lag. Ideal on laggy servers or if you don't want to tune prediction by hand.",
		})
		do
			local info = Instance.new("TextLabel")
			info.Size = UDim2.new(1, 0, 0, 18)
			info.AutomaticSize = Enum.AutomaticSize.Y
			info.TextWrapped = true
			info.BorderSizePixel = 0
			info.BackgroundColor3 = Theme.Elem
			Theme.label(info, 14)
			info.LayoutOrder = nextOrder(p)
			info.Parent = p.frame
			Theme.border(info, Theme.Border)
			local function update()
				if not Config.A3DPredictionPing then
					info.Text = "  Adaptive Lead OFF"
					return
				end
				local now = clock()
				local ping = A3DGroup.currentPing(now)
				local d = A3DGroup.ppInfo
				info.Text = string.format("  Ping %d ms  |  Lead %d ms  |  %.0f st/s  |  %.0f st", math.floor(ping * 1000 + 0.5), math.floor(d.lead * 1000 + 0.5), d.speed, d.distance)
			end
			register(update, p)

			task.spawn(function()
				while info.Parent and Screen.Parent do
					if info.Visible and p.frame.Visible and WindowShown then update() end
					task.wait(0.5)
				end
			end)
		end
	end)
end

do
	local p = newPage(A3D, "3D Flick Shot")
	local function used() return Config.A3DShotEnabled end
	createSection(p, "Activation")
	Theme.keyToggle(p, "Flick Shot", "A3DShotEnabled", "A3DShotKey", nil, nil, {
		lock = a3dLocked, mouse = true,
		onChange = function(on)
			if not on and Flick3DState.source == "key" then Flick3DState.finishFlick3D() end
		end,
		desc = "Works together with the Aim Assist activation mode. Each press of its key does one quick move onto the target and clicks, using its own Flick Shot settings, while your normal tracking keeps its own settings.",
	})

	local function off() return not used() end
	local function offExp() return off() or Config.A3DShotSmoothMode ~= "Exponential" end
	local function offFactor() return off() or Config.A3DShotSmoothMode ~= "Factor" end
	local function offConst() return off() or Config.A3DShotSmoothMode ~= "Constant" end
	createSection(p, "Click")
	createToggle(p, "Click ON First Body Part Reached", "A3DFlickAnyPart", {
		lock = off, lockText = NA,
		desc = "ON: clicks as soon as the real cursor (or camera center) is over any visible part of the locked target. OFF: waits until the cursor is inside the Finish Radius of the aim point.",
	})
	createSlider(p, "Finish Radius (px)", "A3DShotFinishRadius", 1, 100, 1, {
		lock = function() return off() or Config.A3DFlickAnyPart end, lockText = NA,
		desc = "How close to the aim point the cursor has to be before the click, when First Body Part Reached is off.",
	})
	createToggle(p, "Hit Confirm", "A3DShotConfirm", {
		lock = off, lockText = NA,
		desc = "Only clicks when the real cursor pixel is on the target's visible body now and will still be on it when the click lands, counting the target's and your own movement. It also waits for the last cursor move to arrive before checking. Prevents clicks on empty space.",
	})
	createSlider(p, "Extra Look-Ahead (ms)", "A3DShotLatency", 0, 100, 1, {
		lock = function() return off() or not Config.A3DShotConfirm end, lockText = NA,
		desc = "Extra time added to the hit check on top of one frame. Raise it a little if clicks still land just behind fast targets.",
	})
	createSlider(p, "Give Up After (s)", "A3DShotTimeout", 0.2, 5, 0.1, {
		lock = off, lockText = NA,
		desc = "If no confirmed hit happens in this time, the flick is cancelled without clicking.",
	})
	createSection(p, "Flick Smoothing")
	createCycle(p, "Flick Type", "A3DShotSmoothMode", { "Exponential", "Factor", "Constant", "Instant" }, {
		lock = off, lockText = NA,
		desc = "How the flick moves. Exponential: fast but natural (recommended). Factor: steady. Constant: same speed at every distance. Instant: jumps straight onto the target.",
	})
	createSlider(p, "Speed", "A3DShotSpeed", 1, 100, 1, { lock = offExp, lockText = NA, desc = "How fast the flick is. Low = a gentle glide; high = a near-instant snap." })
	createSlider(p, "Factor", "A3DShotFactor", 0.01, 1, 0.01, { lock = offFactor, lockText = NA })
	createSlider(p, "Rate (px/s)", "A3DShotPixelsPerSecond", 100, 10000, 100, { lock = offConst, lockText = NA })
	createToggle(p, "Per-Axis Smoothing", "A3DShotSmoothnessEnabled", {
		lock = off, lockText = NA,
		desc = "Gives the flick its own horizontal and vertical smoothing.",
	})
	Theme.conditional(p, function() return Config.A3DShotSmoothnessEnabled end, function()
		createSlider(p, "Horizontal (X)", "A3DShotSmoothnessX", 0, 1, 0.001, { lock = off, lockText = NA, desc = "Smooths the left / right part of the flick." })
		createSlider(p, "Vertical (Y)", "A3DShotSmoothnessY", 0, 1, 0.001, { lock = off, lockText = NA, desc = "Smooths the up / down part of the flick." })
	end)
	createSlider(p, "Overall Strength", "A3DShotStrength", 0, 1, 0.01, { lock = off, lockText = NA, desc = "How strongly the flick pulls toward the target." })
	createSection(p, "Flick Shake")
	createSlider(p, "Amount (px)", "A3DShotJitter", 0, 20, 0.5, { lock = off, lockText = NA, desc = "Adds a tiny random variation to the flick (Mouse Move only)." })
end

do
	local p = newPage(A3D, "3D Trigger Bot")
	createSection(p, "Activation")
	Theme.keyToggle(p, "Trigger Bot", "A3DTriggerBotEnabled", "A3DTriggerKey", "A3DTriggerMode", { "Toggle", "Hold", "Always" }, {
		lock = a3dLocked, mouse = true,
		onChange = function() Flick3DState.resetTrigger() end,
		onMode = function(mode)
			Flick3DState.resetTrigger()
			if mode == "Hold" then Config.A3DTriggerBotEnabled = false end
		end,
		desc = "Uses Solara mouse1click when the cursor overlaps the valid 3D target.",
	})
	createSection(p, "Filters")
	createToggle(p, "Visible Check", "A3DTriggerVisibleCheck", { lock = a3dLocked })
	createToggle(p, "Team Check", "A3DTriggerTeamCheck", { lock = a3dLocked })
	createSection(p, "Timing")
	createSlider(p, "Hitbox Mul", "A3DTriggerHitboxMul", 0.1, 3, 0.05, { lock = a3dLocked })
	createSlider(p, "Delay (ms)", "A3DTriggerDelay", 0, 1000, 1, { lock = a3dLocked })
	createSlider(p, "Release (ms)", "A3DTriggerRelease", 1, 1000, 1, { lock = a3dLocked, desc = "Minimum interval between clicks while on a valid target." })
end

do
	local p = newPage(MOVE, "Character Movement")
	createSection(p, "Movement Assist")
	createToggle(p, "Enabled", "MoveEnabled", {
		desc = "Makes your movement feel like playing on a faster keyboard with lower latency: every direction change reaches your character instantly, with no wind-up, so strafes, turns and dodges come out quicker and sharper.",
	})
	createToggle(p, "Respect Shift Lock", "RespectShiftLock", {
		desc = "Keeps Shift Lock working normally while Movement Assist is on.",
	})
end

do
	local p = newPage(MOVE, "Character Rotation")
	createSection(p, "Turn Speed")
	createSlider(p, "Ground Speed", "GroundSpeed", 1, 100, 1, { desc = "How fast your character turns while on the ground. Higher = snappier." })
	createSlider(p, "Air Speed", "AirSpeed", 1, 100, 1, { desc = "How fast your character turns while in the air. Higher = better air control." })
	createSection(p, "Input")
	createSlider(p, "Input Threshold", "MoveThreshold", 0.01, 1, 0.01, { desc = "How much you need to move before your character starts turning. Raise it to ignore tiny accidental inputs." })
	createToggle(p, "Keep Facing When Idle", "KeepFacingIdle", {
		desc = "Keeps facing the last direction when you stop, instead of letting the game turn you.",
	})
end

do
	local p = newPage(MOVE, "Character Advanced")
	createSection(p, "Torque")
	createToggle(p, "Infinite Torque", "InfiniteTorque")
	createSlider(p, "Max Torque", "MaxTorque", 1000, 1000000, 1000, { lock = torqueInfinite, lockText = NA })
	createSection(p, "Turn Behavior")
	createToggle(p, "Instant Align", "Rigidity", { desc = "Turns instantly with no smoothing, for the fastest possible direction changes." })
	createToggle(p, "Limit Turn Speed", "LimitTurnRate")
	createSlider(p, "Max Turn Speed", "MaxAngularVelocity", 1, 300, 1, { lock = noTurnLimit, lockText = NA })
end

do
	local p = newPage(MOVE, "Character Air")
	createSection(p, "Air Strafe")
	createToggle(p, "Fast A/D In Air", "AirSplit", {
		desc = "While jumping, A or D alone turns fast for sharp air strafes, while W/S movement uses the gentler speed below for control.",
	})
	createSlider(p, "WASD Air Speed", "AirWASDSpeed", 1, 100, 1, {
		lock = noAirSplit, lockText = NA,
		desc = "Turning speed in the air while you use W or S. Lower = more stable.",
	})
	createSlider(p, "W/S Tolerance", "AirLateralTolerance", 0.05, 0.9, 0.05, {
		desc = "How much W/S can be mixed in and still count as a pure A/D strafe. Lower = stricter.",
	})
	createSection(p, "360° Turn")
	createToggle(p, "Limit 360° Spin Speed", "AirSpinLimit", {
		desc = "Prevents wild spins when you change direction a lot in the air, keeping your movement under control.",
	})
	createSlider(p, "Max Spin Speed (rad/s)", "AirSpinMaxAngVel", 1, 100, 1, { lock = noAirSpin, lockText = NA })
	createSlider(p, "Min Spin Angle (°)", "AirSpinMinAngle", 0, 180, 5, {
		lock = noAirSpin, lockText = NA,
		desc = "Only big direction changes above this angle are limited. 0 = always.",
	})
end
Categories[MOVE].active = "Character Movement"

local IsDestroyed = false
local function selfDestruct()
	if IsDestroyed then return end
	IsDestroyed = true
	Auth.authorized = false
	if Auth.token and not Auth.logoutSent and authRequest then
		Auth.logoutSent = true
		local token = Auth.token
		Auth.token = nil
		task.spawn(function()
			pcall(authRequest, "/api/v1/client/logout", "POST", nil, token)
		end)
	end
	if Theme.cursorRestore then pcall(Theme.cursorRestore) end
	if Theme.notifyGui and not Theme.alertOpen then Theme.notifyGui:Destroy() end

	for _, c in ipairs(Connections) do
		if c.Connected then c:Disconnect() end
	end
	table.clear(Connections)

	H2D.clearAll()
	H2D.cacheStop()

	for i = 1, TCount do
		local rec = TList[i]
		if rec then
			if rec.cA then rec.cA:Disconnect() end
			if rec.cB then rec.cB:Disconnect() end
		end
	end
	table.clear(TList)
	table.clear(TRec)
	TCount = 0

	ShouldStop3DSeed = true
	stop3DSeed()
	table.clear(T3DList)
	table.clear(T3DRec)
	table.clear(T3DByNameClass)
	table.clear(Pool3D)
	T3DCount = 0
	Pool3DUsed = 0

	PickJob = nil
	ActiveKeybind = nil
	DragSlider = nil
	WinDrag = nil
	releaseTarget3D()
	Dyn.clear()
	A3DGroup.memStop()
	cleanupMovement()
	WorldState.restoreWorldState()
	for player in pairs(Visuals2D.records) do Visuals2D.clearVisualRecord(player) end
	table.clear(Visuals2D.bots)

	Theme.closeDropdown()
	Screen:Destroy()
end

Theme.loadStep(0.74, "Building Settings...")

-- Settings navigation uses the same collapsible sidebar groups as Aim/Visuals.
register(function()
	for _, c in pairs(Categories) do
		local flag = c.button:FindFirstChild("Flag")
		if flag then
			local any = false
			for _, page in pairs(c.pages) do
				if Theme.pageModified(page) then any = true break end
			end
			flag.Visible = any
		end
	end
	local cat = Categories[ActiveCategory]
	if not cat then return end
	for pageName, b in pairs(cat.tabButtons) do
		local dot = b:FindFirstChild("Dot")
		local page = cat.pages[pageName]
		if dot and page then
			local changed = Theme.pageModified(page)
			if not changed then
				for other, ob in pairs(cat.tabButtons) do
					if ob:GetAttribute("SubOf") == pageName and cat.pages[other] and Theme.pageModified(cat.pages[other]) then
						changed = true
						break
					end
				end
			end
			dot.Visible = changed
		end
	end
end)

newSidebarGroups(SET, {
	{ key = "General", title = "General", open = true, seq = { "Interface", "Animations", "Performance" } },
	{ key = "Profiles", title = "Configs", open = true, seq = { "Manage", "Included Tabs" },
		label = { Manage = "Manage", ["Included Tabs"] = "Included Tabs" } },
	{ key = "Maintenance", title = "Maintenance", open = true, seq = { "Script" }, label = { Script = "Reset / Unload" } },
})

function Theme.settingsHeader(page, title, subtitle)
	local holder = Instance.new("Frame")
	holder.Size = UDim2.new(1, 0, 0, 0)
	holder.AutomaticSize = Enum.AutomaticSize.Y
	holder.BackgroundColor3 = Theme.Elem
	holder.BorderSizePixel = 0
	holder.LayoutOrder = nextOrder(page); holder.Parent = page.frame
	Theme.border(holder, Theme.Border)
	local pad = Instance.new("UIPadding")
	pad.PaddingTop = UDim.new(0, 8); pad.PaddingBottom = UDim.new(0, 8)
	pad.PaddingLeft = UDim.new(0, 9); pad.PaddingRight = UDim.new(0, 9); pad.Parent = holder
	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder; layout.Padding = UDim.new(0, 3); layout.Parent = holder
	local heading = Instance.new("TextLabel")
	heading.Size = UDim2.new(1, 0, 0, 22); heading.BackgroundTransparency = 1
	heading.Text = title; heading.TextXAlignment = Enum.TextXAlignment.Left
	Theme.label(heading, 20); heading.LayoutOrder = 1; heading.Parent = holder
	local desc = Instance.new("TextLabel")
	desc.Size = UDim2.new(1, 0, 0, 0); desc.AutomaticSize = Enum.AutomaticSize.Y
	desc.BackgroundTransparency = 1; desc.TextWrapped = true; desc.Text = subtitle
	desc.TextXAlignment = Enum.TextXAlignment.Left; Theme.label(desc, 14, Theme.Sub)
	desc.LayoutOrder = 2; desc.Parent = holder
end

function Theme.groupColumns(page)
	local row = Instance.new("Frame")
	row.Name = "GroupColumns"
	row.Size = UDim2.new(1, 0, 0, 0)
	row.AutomaticSize = Enum.AutomaticSize.Y
	row.BackgroundTransparency = 1
	row.BorderSizePixel = 0
	row.LayoutOrder = nextOrder(page)
	row.Parent = page.frame
	local cols = {}
	for i = 1, 2 do
		local col = Instance.new("Frame")
		col.Name = i == 1 and "Left" or "Right"
		col.Position = UDim2.new((i - 1) * 0.5, i == 1 and 0 or 4, 0, 0)
		col.Size = UDim2.new(0.5, -4, 0, 0)
		col.AutomaticSize = Enum.AutomaticSize.Y
		col.BackgroundTransparency = 1
		col.BorderSizePixel = 0
		col.Parent = row
		local layout = Instance.new("UIListLayout")
		layout.SortOrder = Enum.SortOrder.LayoutOrder
		layout.Padding = UDim.new(0, 8)
		layout.Parent = col
		cols[i] = { frame = col, order = 0 }
	end
	Theme.columnLayouts = Theme.columnLayouts or setmetatable({}, { __mode = "k" })
	local function relayout()
		local scale = math.max(WindowScale.Scale, 0.01)
		local left, right = cols[1].frame, cols[2].frame
		if Config.UILayout == "List" then
			left.Position = UDim2.new()
			left.Size = UDim2.new(1, 0, 0, 0)
			right.Size = UDim2.new(1, 0, 0, 0)
			right.Position = UDim2.fromOffset(0, left.AbsoluteSize.Y / scale + 8)
		else
			left.Position = UDim2.new()
			left.Size = UDim2.new(0.5, -4, 0, 0)
			right.Size = UDim2.new(0.5, -4, 0, 0)
			right.Position = UDim2.new(0.5, 4, 0, 0)
		end
	end
	row:GetPropertyChangedSignal("AbsoluteSize"):Connect(relayout)
	cols[1].frame:GetPropertyChangedSignal("AbsoluteSize"):Connect(relayout)
	Theme.columnLayouts[row] = relayout
	relayout()
	return cols[1], cols[2]
end

function Theme.groupBox(page, column, title)
	local box = Instance.new("Frame")
	box.Name = "Group"
	box.Size = UDim2.new(1, 0, 0, 0)
	box.AutomaticSize = Enum.AutomaticSize.Y
	box.BackgroundColor3 = Theme.Panel
	box.BorderSizePixel = 0
	box:SetAttribute("Section", true)
	column.order += 1
	box.LayoutOrder = column.order
	box.Parent = column.frame
	Instance.new("UICorner", box).CornerRadius = Theme.Corner
	Theme.border(box, Theme.Border)
	for i, color in ipairs({ Theme.Section, Theme.SectionShade }) do
		local line = Instance.new("Frame")
		line.Name = i == 1 and "Top" or "TopShade"
		line.Position = UDim2.fromOffset(0, i - 1)
		line.Size = UDim2.new(1, 0, 0, 1)
		line.BackgroundColor3 = color
		line.BorderSizePixel = 0
		line.ZIndex = 2
		line.Parent = box
	end
	local head = Instance.new("TextLabel")
	head.Name = "Title"
	head.Position = UDim2.fromOffset(8, 3)
	head.Size = UDim2.new(1, -16, 0, 18)
	head.BackgroundTransparency = 1
	head.Text = title
	head.TextXAlignment = Enum.TextXAlignment.Left
	head.TextWrapped = true
	head.AutomaticSize = Enum.AutomaticSize.Y
	Theme.label(head, 15, Theme.Text)
	head.Parent = box
	local split = Instance.new("Frame")
	split.Name = "TitleLine"
	split.Position = UDim2.fromOffset(8, 22)
	split.Size = UDim2.new(1, -16, 0, 1)
	split.BackgroundColor3 = Theme.FrameLine
	split.BorderSizePixel = 0
	split.Parent = box
	local inner = Instance.new("Frame")
	inner.Name = "Inner"
	inner.Position = UDim2.fromOffset(0, 27)
	inner.Size = UDim2.new(1, 0, 0, 0)
	inner.AutomaticSize = Enum.AutomaticSize.Y
	inner.BackgroundTransparency = 1
	inner.BorderSizePixel = 0
	inner.Parent = box
	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder
	layout.Padding = UDim.new(0, 5)
	layout.Parent = inner
	local pad = Instance.new("UIPadding")
	pad.PaddingLeft = UDim.new(0, 8); pad.PaddingRight = UDim.new(0, 8); pad.PaddingBottom = UDim.new(0, 8)
	pad.Parent = inner
	local function placeHead()
		local h = math.max(18, math.ceil(head.AbsoluteSize.Y / math.max(WindowScale.Scale, 0.01)))
		split.Position = UDim2.fromOffset(8, h + 4)
		inner.Position = UDim2.fromOffset(0, h + 9)
	end
	head:GetPropertyChangedSignal("AbsoluteSize"):Connect(placeHead)
	placeHead()
	inner.ChildAdded:Connect(function(child) task.defer(Theme.rowHover, child) end)
	return setmetatable({ frame = inner, order = 0, title = head, box = box, base = rawget(page, "base") or page }, { __index = page })
end

function Theme.boxPage(page)
	if Config.UILayout == "List" then return end
	local frame = page.frame
	local items = {}
	for _, child in ipairs(frame:GetChildren()) do
		if child:IsA("GuiObject") then table.insert(items, child) end
	end
	table.sort(items, function(a, b) return a.LayoutOrder < b.LayoutOrder end)
	local sections, options = 0, 0
	for _, item in ipairs(items) do
		if item:GetAttribute("Section") and item:FindFirstChild("Title") then
			sections += 1
		elseif Theme.rowKeys[item] then
			options += 1
		end
	end
	if sections < 2 or options < 9 then return end
	local groups, current = {}, nil
	for _, item in ipairs(items) do
		local title = item:GetAttribute("Section") and item:FindFirstChild("Title")
		if title then
			current = { title = title.Text, items = {}, section = item, weight = 30 }
			table.insert(groups, current)
		elseif current then
			table.insert(current.items, item)
			local h = item.Size.Y.Offset
			current.weight += (h > 0 and h or 20) + 5
		end
	end
	local left, right = Theme.groupColumns(page)
	local heights = { 0, 0 }
	local splitAt
	for i, g in ipairs(groups) do
		if page.boxSplit and g.title == page.boxSplit then splitAt = i end
	end
	if not splitAt then
		local total = 0
		for _, g in ipairs(groups) do total += g.weight end
		local run = 0
		for i, g in ipairs(groups) do
			if i > 1 and run + g.weight * 0.5 > total * 0.5 then splitAt = i break end
			run += g.weight
		end
	end
	for i, g in ipairs(groups) do
		local side = (splitAt and i >= splitAt) and 2 or 1
		heights[side] += g.weight
		g.box = Theme.groupBox(page, side == 1 and left or right, g.title)
		local layout = g.box.frame:FindFirstChildOfClass("UIListLayout")
		if layout then layout.HorizontalAlignment = Enum.HorizontalAlignment.Right end
		g.section.Parent = nil
		for _, item in ipairs(g.items) do item.Parent = g.box.frame end
	end
	local function syncBoxes()
		for _, g in ipairs(groups) do
			local any = false
			for _, item in ipairs(g.items) do
				if item.Visible then any = true break end
			end
			g.box.box.Visible = any
		end
	end
	table.insert(page.refreshers, syncBoxes)
	syncBoxes()
	page.boxState = { groups = groups, row = left.frame.Parent, sync = syncBoxes }
end

function Theme.unboxPage(page)
	local st = page.boxState
	if not st then return end
	page.boxState = nil
	for _, g in ipairs(st.groups) do
		g.section.Parent = page.frame
		for _, item in ipairs(g.items) do item.Parent = page.frame end
	end
	st.row:Destroy()
	local i = table.find(page.refreshers, st.sync)
	if i then table.remove(page.refreshers, i) end
end

function Theme.note(page, text, color)
	local l = Instance.new("TextLabel")
	l.Size = UDim2.new(1, 0, 0, 0)
	l.AutomaticSize = Enum.AutomaticSize.Y
	l.BackgroundTransparency = 1
	l.TextWrapped = true
	l.TextXAlignment = Enum.TextXAlignment.Left
	l.Text = text
	Theme.label(l, 14, color or Color3.new(1, 1, 1))
	l.LayoutOrder = nextOrder(page)
	l.Parent = page.frame
	return l
end

function Theme.screenPoint()
	local m = UserInputService:GetMouseLocation()
	local inset = GuiService:GetGuiInset()
	local origin = Screen.AbsolutePosition
	return Vector2.new(m.X - inset.X - origin.X, m.Y - inset.Y - origin.Y)
end

function Theme.closeContextMenu()
	local menu = Theme.activeMenu
	Theme.activeMenu = nil
	if menu then menu:Destroy() end
end

function Theme.contextMenu(at, title, specs)
	Theme.closeContextMenu()
	local blocker = Instance.new("TextButton")
	blocker.Name = "ContextMenu"
	blocker.Size = UDim2.fromScale(1, 1)
	blocker.BackgroundTransparency = 1; blocker.BorderSizePixel = 0
	blocker.Text = ""; blocker.AutoButtonColor = false; blocker.Selectable = false
	blocker.ZIndex = 150
	blocker.Parent = Screen
	blocker.MouseButton1Click:Connect(Theme.closeContextMenu)
	blocker.MouseButton2Click:Connect(Theme.closeContextMenu)
	Theme.activeMenu = blocker
	local box = Instance.new("TextButton")
	box.Position = UDim2.fromOffset(at.X + 2, at.Y + 2)
	box.Size = UDim2.fromOffset(160, 0); box.AutomaticSize = Enum.AutomaticSize.Y
	box.BackgroundColor3 = Theme.Body; box.BorderSizePixel = 0
	box.Text = ""; box.AutoButtonColor = false; box.Selectable = false
	box.ZIndex = 151
	box.Parent = blocker
	Theme.popIn(box)
	Instance.new("UICorner", box).CornerRadius = Theme.Corner
	Theme.border(box, Theme.Window)
	for n, color in ipairs({ Theme.Section, Theme.SectionShade }) do
		local line = Instance.new("Frame")
		line.Position = UDim2.fromOffset(0, n - 1); line.Size = UDim2.new(1, 0, 0, 1)
		line.BackgroundColor3 = color; line.BorderSizePixel = 0; line.ZIndex = 153; line.Parent = box
	end
	local layout = Instance.new("UIListLayout")
	layout.SortOrder = Enum.SortOrder.LayoutOrder; layout.Padding = UDim.new(0, 3); layout.Parent = box
	local pad = Instance.new("UIPadding")
	pad.PaddingTop = UDim.new(0, 5); pad.PaddingBottom = UDim.new(0, 5)
	pad.PaddingLeft = UDim.new(0, 5); pad.PaddingRight = UDim.new(0, 5); pad.Parent = box
	local head = Instance.new("TextLabel")
	head.Size = UDim2.new(1, 0, 0, 16); head.BackgroundTransparency = 1
	head.Text = title; head.TextXAlignment = Enum.TextXAlignment.Left
	head.TextTruncate = Enum.TextTruncate.AtEnd
	Theme.label(head, 13, Theme.Sub); head.ZIndex = 152; head.LayoutOrder = 0; head.Parent = box
	for order, spec in ipairs(specs) do
		local item = Instance.new("TextButton")
		item.Size = UDim2.new(1, 0, 0, 20)
		item.BackgroundColor3 = Theme.Elem; item.BorderSizePixel = 0
		item.AutoButtonColor = false; item.Selectable = false
		item.Text = spec[1]; item.TextXAlignment = Enum.TextXAlignment.Left
		Theme.label(item, 14, Theme.Text)
		item.ZIndex = 152; item.LayoutOrder = order; item.Parent = box
		Instance.new("UICorner", item).CornerRadius = Theme.Corner
		local itemPad = Instance.new("UIPadding"); itemPad.PaddingLeft = UDim.new(0, 6); itemPad.Parent = item
		local stroke = Theme.border(item, Theme.Border)
		item.MouseEnter:Connect(function() stroke.Color = Theme.Hover end)
		item.MouseLeave:Connect(function() stroke.Color = Theme.Border end)
		item.MouseButton1Click:Connect(function() spec[2](item) end)
	end
	task.defer(function()
		if Theme.activeMenu ~= blocker or not box.Parent then return end
		local view = Screen.AbsoluteSize
		local x = math.min(at.X + 2, view.X - box.AbsoluteSize.X - 4)
		local y = math.min(at.Y + 2, view.Y - box.AbsoluteSize.Y - 4)
		box.Position = UDim2.fromOffset(math.max(x, 4), math.max(y, 4))
	end)
	return blocker
end

function Theme.resetMenu(catName, pageName, group)
	local cat = Categories[catName]
	if not cat then return end
	local pages, title = {}, catName
	if group then
		pages = group.pages
		title = catName .. " / " .. group.title
	elseif pageName then
		table.insert(pages, pageName)
		for other, b in pairs(cat.tabButtons) do
			if b:GetAttribute("SubOf") == pageName then table.insert(pages, other) end
		end
		local b = cat.tabButtons[pageName]
		local shownName = b and (b.Text:gsub("^[%+%-] ", "")) or pageName
		title = catName .. " / " .. shownName
	else
		pages = cat.list
	end
	local keys, seen = {}, {}
	for _, n in ipairs(pages) do
		local page = cat.pages[n]
		if page then
			for _, list in ipairs({ page.keys, page.activationKeys }) do
				for _, k in ipairs(list) do
					if not seen[k] and Defaults[k] ~= nil then seen[k] = true; table.insert(keys, k) end
				end
			end
		end
	end
	Theme.contextMenu(Theme.screenPoint(), title, {
		{ #keys > 0 and "Reset to Default" or "Nothing to reset", function()
			Theme.closeContextMenu()
			if #keys > 0 and Theme.resetToDefault then Theme.resetToDefault(keys) end
		end },
	})
end

do
	local p = newPage(SET, "General Interface")
	Theme.settingsHeader(p, "Interface", "How to open the menu and how to get help on any option.")
	local root = p
	local left, right = Theme.groupColumns(root)
	local menu = Theme.groupBox(root, left, "Menu")
	createKeybind(menu, "Menu Key", "MenuKey", { desc = "The key that opens and closes this menu. Default: Right Control." })
	Theme.note(menu, "Press it any time to show or hide this window.", Theme.Sub)
	local layoutBox = Theme.groupBox(root, left, "Layout")
	createCycle(layoutBox, "Tab Layout", "UILayout", { "Frames", "List" })
	local layoutNote = Theme.note(layoutBox, "", Theme.Sub)
	register(function()
		layoutNote.Text = (Config.UILayout == "List" and "One scrolling list per tab, options from top to bottom."
			or "Busy tabs are split into boxes side by side.")
	end, p)
	local help = Theme.groupBox(root, right, "Quick Help")
	for _, tip in ipairs({
		"Right-click an option's name to see what it does and to reset it.",
		"Right-click a tab or category to reset all of it.",
		"Right-click the config list to create, load or edit configs.",
		"A dot next to a tab means you changed something in it.",
	}) do
		Theme.note(help, "• " .. tip)
	end
end

do
	local p = newPage(SET, "General Animations")
	Theme.settingsHeader(p, "Animations", "Pick which parts of Logic move. Every animation is short and subtle, and you can turn any of them off.")
	local root = p
	local left, right = Theme.groupColumns(root)
	local off = { lock = function() return Config.UIAnim == false end, lockText = "[ALL OFF]", showLocked = true }
	local general = Theme.groupBox(root, left, "General")
	createToggle(general, "Animations", "UIAnim")
	createCycle(general, "Speed", "UIAnimSpeed", { "Fast", "Normal", "Relaxed" }, off)
	createButton(general, "Preview", Theme.Elem, function()
		if Theme.winAnim then return end
		Theme.windowToggle(false)
		task.delay(Theme.animTime(0.45), function() Theme.windowToggle(true) end)
	end)
	local startup = Theme.groupBox(root, left, "Startup")
	createToggle(startup, "Login Window", "UIAnimLogin", off)
	createToggle(startup, "Loading Screen", "UIAnimLoading", off)
	local window = Theme.groupBox(root, left, "Window")
	createToggle(window, "Open & Close", "UIAnimWindow", off)
	createToggle(window, "Minimize", "UIAnimMinimize", off)
	local popups = Theme.groupBox(root, right, "Popups")
	createToggle(popups, "Menus & Descriptions", "UIAnimMenu", off)
	createToggle(popups, "Notifications", "UIAnimNotify", off)
	register(Theme.prefsSave)
end

do
	local p = newPage(SET, "General Performance")
	Theme.settingsHeader(p, "Performance", "Choose how often the visuals refresh. Aiming, detection and movement always run at full speed.")
	local box = Theme.groupBox(p, p, "Resources")
	createCycle(box, "CPU Profile", "CPUMode", { "Auto", "Low CPU", "Medium CPU", "High CPU" }, {
		desc = "Auto (default): watches your FPS and lowers how often visuals refresh only when the game starts to struggle, then raises it again when there's room, so you always get the smoothest result without tuning anything. Low / Medium / High: fixed refresh rates for slower or faster PCs. Aiming, detection and movement always run at full speed.",
	})
	local info = Theme.note(box, "")
	local explain = {
		Auto = "Recommended. Adjusts by itself to keep your FPS smooth.",
		["Low CPU"] = "Fewest visual refreshes. Best for slow PCs or busy games.",
		["Medium CPU"] = "Balanced refresh rate for most PCs.",
		["High CPU"] = "Most visual refreshes. Use on fast PCs for the smoothest ESP.",
	}
	register(function() info.Text = explain[Config.CPUMode] or "" end, p)
end

do
	local p = newPage(SET, "Maintenance Script")
	Theme.settingsHeader(p, "Script", "Restore the default settings or remove Logic from this game session.")
	local root = p
	local left, right = Theme.groupColumns(root)
	local restore = Theme.groupBox(root, left, "Restore Defaults")
	Theme.note(restore, "Puts every option back to its default. Your saved configs are kept.", Theme.Sub)
	createButton(restore, "Reset All Settings", Theme.Off, function()
		for k, v in pairs(Defaults) do Config[k] = v end
		Flick3DState.finishFlick3D()
		Flick3DState.resetTrigger()
		PickJob = nil
		H2D.clearAll()
		releaseTarget3D()
		refreshAll()
	end)
	local session = Theme.groupBox(root, right, "End Session")
	Theme.note(session, "Closes Logic in this game. Run the script again to bring it back.", Theme.Sub)
	createButton(session, "Unload Script", Theme.Off, selfDestruct)
	local remove = Theme.groupBox(root, right, "Uninstall")
	Theme.note(remove, "Removes Logic completely: closes it, deletes every config, game config, saved login and setting from this PC, and removes everything it drew on screen.", Theme.Sub)
	local armed = false
	Theme.uninstallButton = createButton(remove, "Uninstall Logic", Theme.Off, function()
		if not armed then
			armed = true
			local btn = Theme.uninstallButton
			if btn then btn.Text = "Click again to uninstall" end
			task.delay(4, function()
				armed = false
				if btn and btn.Parent then btn.Text = "Uninstall Logic" end
			end)
			return
		end
		Auth.wipe = true
		pcall(Theme.wipeFiles)
		Theme.alertOpen = false
		selfDestruct()
		pcall(Theme.wipeFiles)
		if Theme.notifyGui then pcall(function() Theme.notifyGui:Destroy() end) end
		local gui = Gui
		for _, child in ipairs(gui:GetChildren()) do
			if child:GetAttribute(Theme.instTag) == Theme.runId then pcall(function() child:Destroy() end) end
		end
	end)

	bind(Screen:GetAttributeChangedSignal(Theme.killTag), function()
		if Screen:GetAttribute(Theme.killTag) then selfDestruct() end
	end)
end

Theme.loadStep(0.84, "Reading your configs...")

-- Settings / Configs: Solara local JSON profiles, using Logic's native theme.
do
	local p = newPage(SET, "Profiles Manage")
	local http = game:GetService("HttpService")
	local folder = "Logic/Configs"
	local orderPath = "Logic/ConfigOrder.json"
	local state = { files = {}, selected = nil, tabs = {}, rows = {}, mouse = {}, modes = {}, activation = {}, selectors = {}, lists = {}, picked = {}, statuses = {}, groups = {}, statusText = "Folder: " .. folder, statusError = false }
	local order = { "Aim", "Visuals", "Misc", "Settings" }
	local function encode(v)
		local t = typeof(v)
		if t == "EnumItem" then
			local e, n = tostring(v):match("^Enum%.([%w_]+)%.([%w_]+)$")
			if e and n then return { __type = "EnumItem", enum = e, name = n } end
		elseif t == "Color3" then return { __type = "Color3", r = v.R, g = v.G, b = v.B }
		elseif t == "string" or t == "boolean" then return v
		elseif t == "number" and v == v and math.abs(v) < math.huge then return v end
	end
	local function decode(v)
		if type(v) ~= "table" then return v end
		if v.__type == "EnumItem" and type(v.enum) == "string" and type(v.name) == "string" then
			local ok, item = pcall(function() return Enum[v.enum][v.name] end)
			if ok and typeof(item) == "EnumItem" then return item end
		elseif v.__type == "Color3" and type(v.r) == "number" and type(v.g) == "number" and type(v.b) == "number" then
			return Color3.new(math.clamp(v.r, 0, 1), math.clamp(v.g, 0, 1), math.clamp(v.b, 0, 1))
		end
	end
	local function compatible(k, v)
		local d = Defaults[k]
		if d == nil or v == nil or typeof(v) ~= typeof(d) then return false end
		if state.modes[k] then return table.find(state.modes[k], v) ~= nil end
		if typeof(d) == "EnumItem" then
			return v.EnumType == d.EnumType or (state.mouse[k] == true and MouseBindNames[v] ~= nil)
		end
		return typeof(v) ~= "number" or (v == v and math.abs(v) < math.huge)
	end
	local function profileName(c, name)
		if c == SET then
			if name == "General Interface" then return "Interface" end
			if name == "General Performance" then return "Performance" end
			if name == "Maintenance Script" then return "Script" end
		end
		return name
	end
	local function id(c, name) return c .. "::" .. profileName(c, name) end
	for _, c in ipairs(order) do
		local cat = Categories[c]
		if cat then
			for _, name in ipairs(cat.list) do
				local page = cat.pages[name]
				if #page.keys > 0 then state.tabs[id(c, name)] = true end
				for k in pairs(page.mouseBindings) do state.mouse[k] = true end
				for k, modes in pairs(page.activationModes) do state.modes[k] = modes end
				for _, k in ipairs(page.activationKeys) do state.activation[k] = true end
			end
		end
	end
	-- Save permissions with activation settings even if General is not selected.
	for _, k in ipairs({ "AimMaster", "A3DMaster", "A3DEnabled", "A3DTrackKey", "A3DMode" }) do state.activation[k] = true end
	state.mouse.ToggleKey = true
	state.mouse.HitboxKey = true
	local function sanitize(name)
		return (tostring(name or ""):gsub("%.json$", ""):gsub("^%s+", ""):gsub("%s+$", ""):gsub("[^%w_%-]", "_"):sub(1, 40))
	end
	local function path(name) return folder .. "/" .. name .. ".json" end
	local function ready()
		if Auth.wipe then return false, "Logic files were removed." end
		if type(makefolder) ~= "function" or type(writefile) ~= "function" or type(readfile) ~= "function"
			or type(listfiles) ~= "function" or type(delfile) ~= "function" then
			return false, "Solara filesystem functions unavailable."
		end
		pcall(makefolder, "Logic")
		pcall(makefolder, folder)
		return true
	end
	local function exists(name)
		if type(isfile) == "function" then
			local ok, yes = pcall(isfile, path(name)); if ok then return yes == true end
		end
		local ok = pcall(readfile, path(name)); return ok
	end
	local function label(text, height)
		local l = Instance.new("TextLabel")
		l.Size = UDim2.new(1, 0, 0, height or 18)
		if not height then l.Size = UDim2.new(1, 0, 0, 0); l.AutomaticSize = Enum.AutomaticSize.Y end
		l.BackgroundTransparency = 1
		l.TextXAlignment = Enum.TextXAlignment.Left
		l.TextWrapped = true
		l.Text = text
		Theme.label(l, 13, Theme.Sub)
		l.LayoutOrder = nextOrder(p); l.Parent = p.frame
		return l
	end
	local function textbox(text, placeholder, height)
		label(text)
		local b = Instance.new("TextBox")
		b.Size = UDim2.new(1, 0, 0, height or 25)
		b.BackgroundColor3 = Theme.Elem; b.BorderSizePixel = 0
		b.ClearTextOnFocus = false; b.Text = ""; b.PlaceholderText = placeholder
		b.PlaceholderColor3 = Theme.Sub; b.TextXAlignment = Enum.TextXAlignment.Left
		b.MultiLine = height ~= nil; b.TextYAlignment = height and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center
		Theme.label(b, 13); Theme.border(b, Theme.Border)
		b.LayoutOrder = nextOrder(p); b.Parent = p.frame
		local pad = Instance.new("UIPadding"); pad.PaddingLeft = UDim.new(0, 5); pad.PaddingRight = UDim.new(0, 5); pad.Parent = b
		return b
	end
	local function report(msg, err)
		state.statusText, state.statusError = tostring(msg), err == true
		for _, status in ipairs(state.statuses) do
			status.Text = state.statusText
			status.TextColor3 = state.statusError and Color3.fromRGB(245, 174, 118) or Theme.Text
		end
	end
	local function statusCard()
		local status = label(state.statusText)
		status.BackgroundTransparency = 0; status.BackgroundColor3 = Theme.Elem
		status.TextSize = 14
		local pad = Instance.new("UIPadding")
		pad.PaddingTop = UDim.new(0, 6); pad.PaddingBottom = UDim.new(0, 6)
		pad.PaddingLeft = UDim.new(0, 8); pad.PaddingRight = UDim.new(0, 8); pad.Parent = status
		Theme.border(status, Theme.Border)
		table.insert(state.statuses, status)
		report(state.statusText, state.statusError)
	end
	local function action(text, color, callback)
		local btn = newButton(p)
		btn.Text = text
		if color == Theme.Off then
			btn:SetAttribute("BaseStroke", "Off")
			btn.TextColor3 = Color3.fromRGB(235, 176, 180)
			local stroke = btn:FindFirstChildOfClass("UIStroke")
			if stroke then stroke.Color = Theme.Off end
		end
		btn.MouseButton1Click:Connect(callback)
		return btn
	end
	local function syncSelectors()
		for _, selector in ipairs(state.selectors) do
			selector.Text = state.selected or (#state.files > 0 and "Select a config..." or "No saved configs")
		end
		for _, render in ipairs(state.lists) do render() end
	end
	local function ensure()
		local ok, err = ready(); if not ok then report(err, true) end; return ok
	end
	local function readOrder()
		if type(readfile) ~= "function" then return end
		local ok, raw = pcall(readfile, orderPath)
		if not ok or type(raw) ~= "string" then return end
		local okJson, data = pcall(function() return http:JSONDecode(raw) end)
		if okJson and type(data) == "table" then return data end
	end
	local function saveOrder()
		if type(writefile) ~= "function" or Auth.wipe then return end
		local ok, raw = pcall(function() return http:JSONEncode(state.files) end)
		if ok then pcall(writefile, orderPath, raw) end
	end
	local function refreshFiles()
		if not ensure() then return end
		local ok, files = pcall(listfiles, folder)
		if not ok or type(files) ~= "table" then report("Could not list profiles: " .. tostring(files), true); return end
		local names, seen = {}, {}
		for _, raw in ipairs(files) do
			local name = tostring(raw):gsub("\\", "/"):match("([^/]+)%.json$")
			if name and sanitize(name) == name and not seen[name] then seen[name] = true; table.insert(names, name) end
		end
		table.sort(names)
		local saved = readOrder()
		if saved then
			local rank = {}
			for i, n in ipairs(saved) do if type(n) == "string" and rank[n] == nil then rank[n] = i end end
			table.sort(names, function(x, y)
				local rx, ry = rank[x], rank[y]
				if rx and ry then return rx < ry end
				if rx or ry then return rx ~= nil end
				return x < y
			end)
		end
		state.files = names
		if state.selected and not table.find(names, state.selected) then state.selected = nil end
		for name in pairs(state.picked) do if not table.find(names, name) then state.picked[name] = nil end end
		syncSelectors()
	end
	local function profileJson(all)
		local tabs, values = {}, {}
		local function add(k) if Defaults[k] ~= nil and not Theme.globalKeys[k] then local v = encode(Config[k]); if v ~= nil then values[k] = v end end end
		for _, c in ipairs(order) do
			local cat = Categories[c]
			if cat then for _, name in ipairs(cat.list) do
				if all or state.tabs[id(c, name)] then
					tabs[c] = tabs[c] or {}; tabs[c][profileName(c, name)] = true
					for _, k in ipairs(cat.pages[name].keys) do add(k) end
				end
			end end
		end
		for k in pairs(state.activation) do add(k) end
		local count = 0; for _ in pairs(values) do count += 1 end
		local ok, json = pcall(function() return http:JSONEncode({format = "LogicConfig", version = 5, savedAt = os.time(), settingsCount = count, tabs = tabs, values = values}) end)
		if not ok then report("JSON encode failed: " .. tostring(json), true); return end
		local checkOk, check = pcall(function() return http:JSONDecode(json) end)
		if not checkOk or type(check) ~= "table" or type(check.values) ~= "table" then report("JSON verification failed.", true); return end
		for k in pairs(state.activation) do
			local v = decode(check.values[k]); if not compatible(k, v) or v ~= Config[k] then report("Cannot verify " .. k, true); return end
		end
		return json
	end
	local function write(name, raw)
		local ok, err = pcall(writefile, path(name), raw)
		if not ok then report("Write failed: " .. tostring(err), true); return false end
		state.selected = name; state.picked = { [name] = true }; refreshFiles(); return true
	end
	local function parse(raw)
		local ok, data = pcall(function() return http:JSONDecode(raw) end)
		if not ok or type(data) ~= "table" or (data.format ~= "LogicConfig" and data.format ~= "HydrogenConfig") or type(data.values) ~= "table" then report("Invalid Logic JSON profile.", true); return end
		return data
	end
	local function readProfile(name)
		if not name then report("Select a config first.", true); return end
		if not ensure() then return end
		local ok, raw = pcall(readfile, path(name))
		if not ok then report("Read failed: " .. tostring(raw), true); return end
		return raw
	end
	local function loadProfile(name, rawOverride, quiet)
		local raw = rawOverride or readProfile(name); if not raw then return end
		local profile = parse(raw); if not profile then return end
		local pending, skipped = {}, {}
		local legacy = type(profile.activation) == "table" and profile.activation.A3D or nil
		if type(legacy) == "table" then
			local map = { master = "A3DMaster", enabled = "A3DEnabled", key = "A3DTrackKey", mode = "A3DMode" }
			for old, key in pairs(map) do
				if profile.values[key] == nil and legacy[old] ~= nil then profile.values[key] = legacy[old] end
			end
		end
		for k, encoded in pairs(profile.values) do
			local v = decode(encoded)
			if k == "A3DMode" and (v == "Click" or v == "Flick") then v = "Toggle" end
			if k == "AimMode" and v == "Click" then v = "Toggle" end
			if Theme.globalKeys[k] then
			elseif compatible(k, v) then pending[k] = v else table.insert(skipped, tostring(k)) end
		end
		-- Clear transient tracking before applying saved values (not afterward).
		releaseTarget3D(); H2D.clearAll(); Flick3DState.resetTrigger(); KeyHeld = false
		local count = 0; for k, v in pairs(pending) do Config[k] = v; count += 1 end
		if Config.A3DMaster then
			A3DAutoAcquireSuppressed = false; start3DSeed()
			A3DTrackActive = Config.A3DEnabled and Config.A3DMode == "Toggle"
		else
			stop3DSeed(); clear3DCache()
		end
		if pending.WFreecamEnabled ~= nil then WorldState.setFreecam(Config.WFreecamEnabled) end
		if type(profile.tabs) == "table" and not quiet then
			for _, c in ipairs(order) do local cat = Categories[c]; if cat then
				for _, name in ipairs(cat.list) do local key = id(c, name); if state.rows[key] then
					local saved = profile.tabs[c]; state.tabs[key] = type(saved) == "table" and (saved[profileName(c, name)] == true or saved[name] == true); state.rows[key]()
				end end
			end end
		end
		refreshAll()
		if #skipped > 0 then warn("[Logic Configs] Rejected: " .. table.concat(skipped, ", ")) end
		report(("Loaded %d settings%s. 3D: %s / %s"):format(count, #skipped > 0 and ("; skipped " .. #skipped) or "", tostring(Config.A3DTrackKey.Name), Config.A3DMode), #skipped > 0)
	end
	function Theme.resetToDefault(keys)
		local touched = {}
		for _, key in ipairs(keys) do
			local d = Defaults[key]
			if d ~= nil then
				Config[key] = type(d) == "table" and table.clone(d) or d
				touched[key] = true
			end
		end
		if touched.A3DMaster or touched.A3DEnabled or touched.A3DKey or touched.A3DTrackKey or touched.A3DMode
			or touched.A3DTargetSource or touched.A3DShotEnabled or touched.A3DShotKey then
			Flick3DState.finishFlick3D()
			releaseTarget3D()
		end
		if touched.AimMaster or touched.Enabled or touched.AimMode or touched.ToggleKey or touched.HitboxKey then
			H2D.clearAll()
			KeyHeld = false
		end
		Flick3DState.resetTrigger()
		if touched.A3DMaster or touched.A3DEnabled or touched.A3DMode then
			if Config.A3DMaster then
				A3DAutoAcquireSuppressed = false; start3DSeed()
				A3DTrackActive = Config.A3DEnabled and Config.A3DMode == "Toggle"
			else
				stop3DSeed(); clear3DCache()
			end
		end
		if touched.WFreecamEnabled then WorldState.setFreecam(Config.WFreecamEnabled) end
		refreshAll()
	end
	local function prettyJson(raw)
		local out, depth, inString, escaped = {}, 0, false, false
		local function newline() table.insert(out, "\n" .. string.rep("  ", depth)) end
		for i = 1, #raw do
			local c = raw:sub(i, i)
			if inString then
				table.insert(out, c)
				if escaped then escaped = false
				elseif c == "\\" then escaped = true
				elseif c == '"' then inString = false end
			elseif c == '"' then
				inString = true; table.insert(out, c)
			elseif c == "{" or c == "[" then
				depth += 1; table.insert(out, c); newline()
			elseif c == "}" or c == "]" then
				depth = math.max(0, depth - 1); newline(); table.insert(out, c)
			elseif c == "," then
				table.insert(out, c); newline()
			elseif c == ":" then
				table.insert(out, ": ")
			elseif not c:match("%s") then
				table.insert(out, c)
			end
		end
		return table.concat(out)
	end
	local function uniqueName(base)
		base = sanitize(base)
		if base == "" then base = "Config" end
		local name, n = base, 2
		while exists(name) do name = base:sub(1, 34) .. "_" .. n; n += 1 end
		return name
	end
	local function pickedList()
		local list = {}
		for _, name in ipairs(state.files) do if state.picked[name] then table.insert(list, name) end end
		return list
	end
	local function placeAfter(name, after)
		local from = table.find(state.files, name)
		if from then table.remove(state.files, from) end
		local at = after and table.find(state.files, after)
		table.insert(state.files, at and at + 1 or #state.files + 1, name)
		saveOrder(); syncSelectors()
	end
	local function deleteProfiles(names)
		if #names == 0 or not ensure() then report("Select a config first.", true); return end
		local removed, failed = 0, nil
		for _, name in ipairs(names) do
			local ok, err = pcall(delfile, path(name))
			if ok then
				removed += 1
				state.picked[name] = nil
				if state.selected == name then state.selected = nil end
			else
				failed = tostring(err)
			end
		end
		refreshFiles(); saveOrder()
		if failed then report("Delete failed: " .. failed, true)
		else report(removed == 1 and ("Deleted: " .. names[1]) or ("Deleted " .. removed .. " configs")) end
	end
	local function duplicateProfiles(names)
		if #names == 0 then report("Select a config first.", true); return end
		local copies = {}
		for _, name in ipairs(names) do
			local raw = readProfile(name); if not raw then return end
			local copy = uniqueName(name:sub(1, 29) .. "_Copy")
			if not write(copy, raw) then return end
			placeAfter(copy, name)
			table.insert(copies, copy)
		end
		state.picked = {}
		for _, copy in ipairs(copies) do state.picked[copy] = true end
		state.selected = copies[#copies]; syncSelectors()
		report(#copies == 1 and ("Duplicated: " .. copies[1]) or ("Duplicated " .. #copies .. " configs"))
	end
	local function copyJson(names)
		local raw
		if #names == 1 then
			raw = readProfile(names[1]); if not raw then return end
		else
			local parts = {}
			for _, name in ipairs(names) do
				local one = readProfile(name); if not one then return end
				table.insert(parts, http:JSONEncode(name) .. ":" .. one)
			end
			raw = "{" .. table.concat(parts, ",") .. "}"
		end
		local clip = setclipboard or toclipboard
		if type(clip) == "function" and pcall(clip, raw) then
			report(#names == 1 and ("JSON copied: " .. names[1]) or ("JSON copied: " .. #names .. " configs"))
		else
			report("Clipboard is not available in this executor.", true)
		end
	end
	local function keepPicked(names, selected)
		state.picked = {}
		for _, name in ipairs(names) do if table.find(state.files, name) then state.picked[name] = true end end
		state.selected = selected and table.find(state.files, selected) and selected or names[#names]
		syncSelectors()
	end
	local function updateProfile(name)
		if not name or not ensure() then report("Select a config first.", true); return end
		local raw = profileJson(); if raw and write(name, raw) then report("Updated: " .. name) end
	end
	local function updateProfiles(names)
		if #names == 1 then updateProfile(names[1]); return end
		if not ensure() then return end
		local raw = profileJson(); if not raw then return end
		local selected = state.selected
		for _, name in ipairs(names) do if not write(name, raw) then return end end
		keepPicked(names, selected)
		report("Updated " .. #names .. " configs")
	end
	local function renameProfile(old, text)
		if not old or not ensure() then report("Select a config first.", true); return end
		local okRead, raw = pcall(readfile, path(old))
		if not okRead then report("Read failed: " .. tostring(raw), true); return end
		local name = sanitize(text)
		if name == old then return end
		if name == "" or exists(name) then report("Use a new valid name.", true); return end
		local index = table.find(state.files, old)
		if index then state.files[index] = name; saveOrder() end
		if write(name, raw) then
			local ok, err = pcall(delfile, path(old)); refreshFiles()
			report(ok and ("Renamed: " .. name) or ("New copy saved; old file not deleted: " .. tostring(err)), not ok)
		end
	end
	local function renameMany(names, text, first)
		if #names <= 1 then renameProfile(first or names[1], text); return end
		local base = sanitize(text)
		if base == "" then report("Use a new valid name.", true); return end
		local ordered = { first }
		for _, name in ipairs(names) do if name ~= first then table.insert(ordered, name) end end
		local renamed = {}
		for index, old in ipairs(ordered) do
			local target = index == 1 and base or (base:sub(1, 36) .. "_" .. index)
			if target ~= old and exists(target) then target = uniqueName(target) end
			if target ~= old then renameProfile(old, target) end
			if table.find(state.files, target) then table.insert(renamed, target) end
		end
		keepPicked(renamed, renamed[1])
		report("Renamed " .. #renamed .. " configs")
	end
	local function profileList(listHeight)
		label("Right-click a config for its options, or empty space to create one. Double-click to rename. Drag on empty space or Shift-click to select several. Hold a config to move it.")
		local holder = Instance.new("Frame")
		holder.Name = "ProfileListHolder"
		holder.Size = UDim2.new(1, 0, 0, listHeight)
		holder.BackgroundTransparency = 1
		holder.BorderSizePixel = 0
		holder.ClipsDescendants = true
		holder:SetAttribute("Section", true)
		holder.LayoutOrder = nextOrder(p); holder.Parent = p.frame
		local list = Instance.new("ScrollingFrame")
		list.Name = "ProfileList"
		list.Size = UDim2.fromScale(1, 1)
		list.BackgroundColor3 = Theme.Well
		list.BorderSizePixel = 0
		list.ScrollBarThickness = 3
		list.ScrollBarImageColor3 = Theme.Accent
		list.ScrollingDirection = Enum.ScrollingDirection.Y
		list.CanvasSize = UDim2.new()
		list.AutomaticCanvasSize = Enum.AutomaticSize.Y
		list.Parent = holder
		Theme.border(list, Theme.WellLine)
		local layout = Instance.new("UIListLayout")
		layout.SortOrder = Enum.SortOrder.LayoutOrder; layout.Padding = UDim.new(0, 2); layout.Parent = list
		local pad = Instance.new("UIPadding")
		pad.PaddingTop = UDim.new(0, 3); pad.PaddingBottom = UDim.new(0, 3)
		pad.PaddingLeft = UDim.new(0, 3); pad.PaddingRight = UDim.new(0, 6); pad.Parent = list
		local empty = Instance.new("TextLabel")
		empty.Size = UDim2.new(1, 0, 0, 20); empty.BackgroundTransparency = 1
		empty.Text = "No saved configs. Right-click to create one."; Theme.label(empty, 14, Theme.Sub)
		empty.LayoutOrder = 0; empty.Parent = list
		local marqueeBox = Instance.new("Frame")
		marqueeBox.Name = "Marquee"
		marqueeBox.BackgroundColor3 = Theme.Accent
		marqueeBox.BackgroundTransparency = 0.82
		marqueeBox.BorderSizePixel = 0
		marqueeBox.ZIndex = 5
		marqueeBox.Visible = false
		marqueeBox.Parent = holder
		Theme.border(marqueeBox, Theme.Accent)
		local rows, drag, menu, dialog, marquee, lastClick = {}, nil, nil, nil, nil, nil
		local render
		local function shown(obj)
			while obj and obj:IsA("GuiObject") do
				if not obj.Visible then return false end
				obj = obj.Parent
			end
			return obj ~= nil and (not obj:IsA("ScreenGui") or obj.Enabled)
		end
		local function pointer()
			local m = UserInputService:GetMouseLocation()
			local inset = GuiService:GetGuiInset()
			return Vector2.new(m.X - inset.X, m.Y - inset.Y)
		end
		local function screenPoint()
			local m, origin = pointer(), Screen.AbsolutePosition
			return Vector2.new(m.X - origin.X, m.Y - origin.Y)
		end
		local function inside(obj, m)
			local pos, size = obj.AbsolutePosition, obj.AbsoluteSize
			return m.X >= pos.X and m.X <= pos.X + size.X and m.Y >= pos.Y and m.Y <= pos.Y + size.Y
		end
		local function modifiers()
			local ctrl = UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl)
			local shift = UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) or UserInputService:IsKeyDown(Enum.KeyCode.RightShift)
			return ctrl, shift
		end
		local function selectionReport()
			local n = #pickedList()
			if n == 1 then report("Selected: " .. state.selected)
			elseif n > 1 then report("Selected " .. n .. " configs") end
		end
		local function selectOnly(name)
			state.picked = { [name] = true }
			state.selected = name
			state.anchor = name
		end
		local function clickSelect(name, ctrl, shift)
			if ctrl or shift then
				if state.picked[name] then
					state.picked[name] = nil
					if state.selected == name then state.selected = pickedList()[1] end
				else
					state.picked[name] = true
					state.selected = name
				end
				state.anchor = name
			else
				selectOnly(name)
			end
			syncSelectors(); selectionReport()
		end
		local function closeMenu()
			if menu then menu:Destroy(); menu = nil end
		end
		local function closeDialog()
			if dialog then dialog:Destroy(); dialog = nil end
		end
		local function startRename(name, group)
			local i = table.find(state.files, name)
			local r = i and rows[i]
			if not r then return end
			local box = Instance.new("TextBox")
			box.Size = UDim2.fromScale(1, 1)
			box.BackgroundColor3 = Theme.Elem; box.BorderSizePixel = 0
			box.ClearTextOnFocus = false; box.Text = name; box.PlaceholderText = "New name"
			box.PlaceholderColor3 = Theme.Sub; box.TextXAlignment = Enum.TextXAlignment.Left
			Theme.label(box, 14); Theme.border(box, Theme.Accent)
			box.ZIndex = 3
			local boxPad = Instance.new("UIPadding"); boxPad.PaddingLeft = UDim.new(0, 6); boxPad.Parent = box
			box.Parent = r.button
			box:CaptureFocus()
			box.FocusLost:Connect(function(_, input)
				local text = box.Text
				box:Destroy()
				if input and input.KeyCode == Enum.KeyCode.Escape then return end
				if group and #group > 1 then renameMany(group, text, name)
				elseif sanitize(text) ~= name then renameProfile(name, text) end
			end)
		end
		local function newConfig()
			if not ensure() then return end
			local name = uniqueName("NewConfig")
			local raw = profileJson()
			if raw and write(name, raw) then
				state.anchor = name
				report("Created: " .. name)
				startRename(name)
			end
		end
		local function buildMenu(m, title, specs)
			closeMenu()
			local blocker = Instance.new("TextButton")
			blocker.Name = "ProfileMenu"
			blocker.Size = UDim2.fromScale(1, 1)
			blocker.BackgroundTransparency = 1; blocker.BorderSizePixel = 0
			blocker.Text = ""; blocker.AutoButtonColor = false; blocker.Selectable = false
			blocker.ZIndex = 150
			blocker.Parent = Screen
			blocker.MouseButton1Click:Connect(closeMenu)
			blocker.MouseButton2Click:Connect(closeMenu)
			menu = blocker
			local box = Instance.new("TextButton")
			box.Position = UDim2.fromOffset(m.X + 2, m.Y + 2)
			box.Size = UDim2.fromOffset(150, 0); box.AutomaticSize = Enum.AutomaticSize.Y
			box.BackgroundColor3 = Theme.Body; box.BorderSizePixel = 0
			box.Text = ""; box.AutoButtonColor = false; box.Selectable = false
			box.ZIndex = 151
			box.Parent = blocker
			Theme.popIn(box)
			Instance.new("UICorner", box).CornerRadius = Theme.Corner
			Theme.border(box, Theme.Window)
			for n, color in ipairs({ Theme.Section, Theme.SectionShade }) do
				local line = Instance.new("Frame")
				line.Position = UDim2.fromOffset(0, n - 1); line.Size = UDim2.new(1, 0, 0, 1)
				line.BackgroundColor3 = color; line.BorderSizePixel = 0; line.ZIndex = 153; line.Parent = box
			end
			local boxLayout = Instance.new("UIListLayout")
			boxLayout.SortOrder = Enum.SortOrder.LayoutOrder; boxLayout.Padding = UDim.new(0, 3); boxLayout.Parent = box
			local boxPad = Instance.new("UIPadding")
			boxPad.PaddingTop = UDim.new(0, 5); boxPad.PaddingBottom = UDim.new(0, 5)
			boxPad.PaddingLeft = UDim.new(0, 5); boxPad.PaddingRight = UDim.new(0, 5); boxPad.Parent = box
			local head = Instance.new("TextLabel")
			head.Size = UDim2.new(1, 0, 0, 16); head.BackgroundTransparency = 1
			head.Text = title; head.TextXAlignment = Enum.TextXAlignment.Left
			head.TextTruncate = Enum.TextTruncate.AtEnd
			Theme.label(head, 13, Theme.Sub); head.ZIndex = 152; head.LayoutOrder = 0; head.Parent = box
			for order, spec in ipairs(specs) do
				local item = Instance.new("TextButton")
				item.Size = UDim2.new(1, 0, 0, 20)
				item.BackgroundColor3 = Theme.Elem; item.BorderSizePixel = 0
				item.AutoButtonColor = false; item.Selectable = false
				item.Text = spec[1]; item.TextXAlignment = Enum.TextXAlignment.Left
				Theme.label(item, 14, Theme.Text)
				item.ZIndex = 152; item.LayoutOrder = order; item.Parent = box
				Instance.new("UICorner", item).CornerRadius = Theme.Corner
				local itemPad = Instance.new("UIPadding"); itemPad.PaddingLeft = UDim.new(0, 6); itemPad.Parent = item
				local stroke = Theme.border(item, Theme.Border)
				item.MouseEnter:Connect(function() stroke.Color = Theme.Hover end)
				item.MouseLeave:Connect(function() stroke.Color = Theme.Border end)
				item.MouseButton1Click:Connect(function() spec[2](item) end)
			end
			task.defer(function()
				if menu ~= blocker or not box.Parent then return end
				local view = Screen.AbsoluteSize
				local x = math.min(m.X + 2, view.X - box.AbsoluteSize.X - 4)
				local y = math.min(m.Y + 2, view.Y - box.AbsoluteSize.Y - 4)
				box.Position = UDim2.fromOffset(math.max(x, 4), math.max(y, 4))
			end)
		end
		local function openJsonDialog(mode, targets)
			closeMenu(); closeDialog()
			targets = targets or {}
			local editing = mode == "edit"
			local W, H = editing and 440 or 320, editing and 420 or 300
			local jsonH = H - 156
			local shade = Instance.new("TextButton")
			shade.Name = "ProfileJsonDialog"
			shade.Size = UDim2.fromScale(1, 1)
			shade.BackgroundColor3 = Color3.new(0, 0, 0); shade.BackgroundTransparency = 0.6
			shade.BorderSizePixel = 0; shade.Text = ""; shade.AutoButtonColor = false; shade.Selectable = false
			shade.ZIndex = 160
			shade.Parent = Screen
			dialog = shade
			local box = Instance.new("TextButton")
			box.AnchorPoint = Vector2.new(0.5, 0.5)
			box.Position = UDim2.fromScale(0.5, 0.5)
			box.Size = UDim2.fromOffset(W, H)
			box.BackgroundColor3 = Theme.Body; box.BorderSizePixel = 0
			box.Text = ""; box.AutoButtonColor = false; box.Selectable = false
			box.ZIndex = 161
			box.Parent = shade
			Theme.popIn(box, 0.96)
			if Theme.animOn("UIAnimMenu") then
				shade.BackgroundTransparency = 1
				Theme.tween(shade, 0.22, { BackgroundTransparency = 0.6 }, Enum.EasingStyle.Quad)
			end
			Instance.new("UICorner", box).CornerRadius = Theme.Corner
			Theme.border(box, Theme.Window)
			for n, color in ipairs({ Theme.Section, Theme.SectionShade }) do
				local line = Instance.new("Frame")
				line.Position = UDim2.fromOffset(0, n - 1); line.Size = UDim2.new(1, 0, 0, 1)
				line.BackgroundColor3 = color; line.BorderSizePixel = 0; line.ZIndex = 163; line.Parent = box
			end
			local function text(pos, size, value, sizeText, color)
				local t = Instance.new("TextLabel")
				t.Position = pos; t.Size = size
				t.BackgroundTransparency = 1; t.BorderSizePixel = 0
				t.Text = value; t.TextXAlignment = Enum.TextXAlignment.Left
				t.TextTruncate = Enum.TextTruncate.AtEnd
				Theme.label(t, sizeText, color)
				t.ZIndex = 162; t.Parent = box
				return t
			end
			local function button(pos, size, value, color, callback)
				local b = Instance.new("TextButton")
				b.Position = pos; b.Size = size
				b.BackgroundColor3 = color; b.BorderSizePixel = 0
				b.AutoButtonColor = false; b.Selectable = false; b.Text = value
				Theme.label(b, 14, Theme.Text)
				b.ZIndex = 162; b.Parent = box
				Instance.new("UICorner", b).CornerRadius = Theme.Round
				local stroke = Theme.border(b, Theme.Border)
				b.MouseEnter:Connect(function() stroke.Color = Theme.Hover end)
				b.MouseLeave:Connect(function() stroke.Color = Theme.Border end)
				b.MouseButton1Click:Connect(callback)
				return b
			end
			local titles = { add = "Add Config from JSON", update = "Update from JSON", edit = "Edit JSON" }
			text(UDim2.fromOffset(10, 4), UDim2.new(1, -40, 0, 20), titles[mode] or titles.add, 15, Theme.TitleText)
			button(UDim2.new(1, -28, 0, 5), UDim2.fromOffset(20, 18), "×", Theme.Elem, closeDialog)
			text(UDim2.fromOffset(10, 30), UDim2.new(1, -20, 0, 16), mode == "add" and "Config name" or (#targets > 1 and "Configs" or "Config"), 13, Theme.Sub)
			local nameBox = Instance.new("TextBox")
			nameBox.Position = UDim2.fromOffset(10, 48); nameBox.Size = UDim2.new(1, -20, 0, 24)
			nameBox.BackgroundColor3 = Theme.Elem; nameBox.BorderSizePixel = 0
			nameBox.ClearTextOnFocus = false; nameBox.PlaceholderText = "ConfigName"
			nameBox.PlaceholderColor3 = Theme.Sub; nameBox.TextXAlignment = Enum.TextXAlignment.Left
			nameBox.TextTruncate = Enum.TextTruncate.AtEnd
			Theme.label(nameBox, 14); Theme.border(nameBox, Theme.Border)
			nameBox.ZIndex = 162; nameBox.Parent = box
			local namePad = Instance.new("UIPadding"); namePad.PaddingLeft = UDim.new(0, 5); namePad.PaddingRight = UDim.new(0, 5); namePad.Parent = nameBox
			if mode == "add" then
				nameBox.Text = uniqueName("ImportedConfig")
			else
				nameBox.Text = table.concat(targets, ", ")
				nameBox.TextEditable = false; nameBox.TextColor3 = Theme.Sub
			end
			text(UDim2.fromOffset(10, 78), UDim2.new(1, -20, 0, 16), "JSON", 13, Theme.Sub)
			local scroller = Instance.new("ScrollingFrame")
			scroller.Position = UDim2.fromOffset(10, 96); scroller.Size = UDim2.new(1, -20, 0, jsonH)
			scroller.BackgroundColor3 = Theme.Elem; scroller.BorderSizePixel = 0
			scroller.ScrollBarThickness = 3; scroller.ScrollBarImageColor3 = Theme.Accent
			scroller.CanvasSize = UDim2.new(); scroller.AutomaticCanvasSize = Enum.AutomaticSize.Y
			scroller.ScrollingDirection = Enum.ScrollingDirection.Y
			scroller.ZIndex = 162; scroller.Parent = box
			Theme.border(scroller, Theme.Border)
			local jsonBox = Instance.new("TextBox")
			jsonBox.Size = UDim2.new(1, -6, 0, jsonH); jsonBox.AutomaticSize = Enum.AutomaticSize.Y
			jsonBox.BackgroundTransparency = 1; jsonBox.BorderSizePixel = 0
			jsonBox.ClearTextOnFocus = false; jsonBox.MultiLine = true; jsonBox.TextWrapped = true
			jsonBox.TextXAlignment = Enum.TextXAlignment.Left; jsonBox.TextYAlignment = Enum.TextYAlignment.Top
			jsonBox.PlaceholderText = "Paste the config JSON here..."; jsonBox.PlaceholderColor3 = Theme.Sub
			jsonBox.Text = ""
			Theme.label(jsonBox, 13)
			jsonBox.ZIndex = 163; jsonBox.Parent = scroller
			local jsonPad = Instance.new("UIPadding")
			jsonPad.PaddingLeft = UDim.new(0, 5); jsonPad.PaddingRight = UDim.new(0, 5)
			jsonPad.PaddingTop = UDim.new(0, 4); jsonPad.PaddingBottom = UDim.new(0, 4); jsonPad.Parent = jsonBox
			if editing and targets[1] then
				local raw = readProfile(targets[1])
				if raw then jsonBox.Text = prettyJson(raw) end
			end
			local message = text(UDim2.new(0, 10, 1, -58), UDim2.new(1, -20, 0, 18), "", 13, Color3.fromRGB(245, 174, 118))
			local actionText = mode == "add" and "Add Config" or (editing and "Save JSON" or (#targets > 1 and ("Update " .. #targets .. " Configs") or "Update Config"))
			button(UDim2.new(0, 10, 1, -36), UDim2.new(0.5, -13, 0, 24), actionText, Theme.Accent, function()
				if not ensure() then message.Text = state.statusText; return end
				if not parse(jsonBox.Text) then message.Text = "Invalid Logic JSON profile."; return end
				if mode == "add" then
					local name = sanitize(nameBox.Text)
					if name == "" or exists(name) then message.Text = "Use a new valid config name."; return end
					if not write(name, jsonBox.Text) then message.Text = state.statusText; return end
					closeDialog(); state.anchor = name; report("Added: " .. name)
					return
				end
				local selected = state.selected
				for _, name in ipairs(targets) do
					if not write(name, jsonBox.Text) then message.Text = state.statusText; return end
				end
				keepPicked(targets, selected)
				closeDialog()
				report(editing and ("JSON saved: " .. targets[1]) or (#targets > 1 and ("Updated " .. #targets .. " configs from JSON") or ("Updated from JSON: " .. targets[1])))
			end)
			button(UDim2.new(0.5, 3, 1, -36), UDim2.new(0.5, -13, 0, 24), "Cancel", Theme.Elem, closeDialog)
		end
		local function openItemMenu(name, m)
			if not state.picked[name] then selectOnly(name); syncSelectors() end
			local names = pickedList()
			local multi = #names > 1
			local targets = multi and names or { name }
			local suffix = multi and (" (" .. #names .. ")") or ""
			buildMenu(m, multi and (#names .. " configs selected") or name, {
				{ "Load", function()
					closeMenu(); selectOnly(name); syncSelectors(); loadProfile(name)
				end },
				{ "Update" .. suffix, function()
					closeMenu(); updateProfiles(targets)
				end },
				{ "Update from JSON" .. suffix, function()
					openJsonDialog("update", targets)
				end },
				{ "Edit JSON", function()
					openJsonDialog("edit", { name })
				end },
				{ "Copy JSON" .. suffix, function()
					closeMenu(); copyJson(targets)
				end },
				{ "Rename" .. suffix, function()
					closeMenu(); startRename(name, multi and names or nil)
				end },
				{ "Duplicate" .. suffix, function()
					closeMenu(); duplicateProfiles(targets)
				end },
				{ "Delete" .. suffix, function()
					closeMenu(); deleteProfiles(targets)
				end },
			})
		end
		local function openSpaceMenu(m)
			buildMenu(m, "Configs", {
				{ "New Config", function() closeMenu(); newConfig() end },
				{ "Add Config from JSON", function() openJsonDialog("add") end },
				{ "Select All", function()
					closeMenu()
					state.picked = {}
					for _, name in ipairs(state.files) do state.picked[name] = true end
					state.selected = state.files[1]; syncSelectors(); selectionReport()
				end },
				{ "Refresh", function() closeMenu(); refreshFiles() end },
			})
		end
		local function makeRow(i)
			local button = Instance.new("TextButton")
			button.Name = "Profile"
			button.Size = UDim2.new(1, 0, 0, 20)
			button.BackgroundColor3 = Theme.Elem; button.BorderSizePixel = 0
			button.Text = ""; button.AutoButtonColor = false; button.Selectable = false
			button.LayoutOrder = i; button.Parent = list
			Instance.new("UICorner", button).CornerRadius = Theme.Corner
			local stroke = Theme.border(button, Theme.Border)
			local bar = Instance.new("Frame")
			bar.Size = UDim2.new(0, 2, 1, 0); bar.BackgroundColor3 = Theme.Accent
			bar.BorderSizePixel = 0; bar.Parent = button
			local label = Instance.new("TextLabel")
			label.Position = UDim2.fromOffset(8, 0); label.Size = UDim2.new(1, -12, 1, 0)
			label.BackgroundTransparency = 1; label.TextXAlignment = Enum.TextXAlignment.Left
			label.TextTruncate = Enum.TextTruncate.AtEnd
			Theme.label(label, 14); label.Parent = button
			local badge = Instance.new("TextButton")
			badge.Name = "AutoBadge"
			badge.AnchorPoint = Vector2.new(1, 0.5)
			badge.Position = UDim2.new(1, -4, 0.5, 0)
			badge.Size = UDim2.fromOffset(62, 14)
			badge.BackgroundColor3 = Theme.Well
			badge.BorderSizePixel = 0
			badge.AutoButtonColor = false; badge.Selectable = false
			badge.Text = ""; badge.ZIndex = 3; badge.Visible = false
			badge.Parent = button
			local badgeStroke = Theme.border(badge, Theme.Border)
			local dot = Instance.new("Frame")
			dot.AnchorPoint = Vector2.new(0, 0.5)
			dot.Position = UDim2.new(0, 5, 0.5, 0)
			dot.Size = UDim2.fromOffset(6, 6)
			dot.BorderSizePixel = 0; dot.ZIndex = 4; dot.Parent = badge
			Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)
			local dotRing = Instance.new("UIStroke")
			dotRing.Thickness = 1; dotRing.Parent = dot
			local badgeText = Instance.new("TextLabel")
			badgeText.Position = UDim2.fromOffset(15, 0)
			badgeText.Size = UDim2.new(1, -17, 1, 0)
			badgeText.BackgroundTransparency = 1
			badgeText.TextXAlignment = Enum.TextXAlignment.Left
			Theme.label(badgeText, 12, Theme.Sub)
			badgeText.ZIndex = 4; badgeText.Parent = badge
			local r = { button = button, stroke = stroke, bar = bar, text = label, hover = false,
				badge = badge, badgeStroke = badgeStroke, dot = dot, dotRing = dotRing, badgeText = badgeText }
			bind(RunService.Heartbeat, function()
				if badge.Visible and state.autoLive then
					dot.BackgroundTransparency = 0.35 - 0.35 * math.cos(clock() * 4)
				end
			end)
			badge.MouseButton1Click:Connect(function()
				closeMenu()
				if state.autoToggle then state.autoToggle() end
			end)
			badge.MouseEnter:Connect(function()
				report(state.autoLive and "LIVE: every change you make is saved to this game's auto config. Click to pause."
					or "PAUSED: changes are not saved to this game's auto config. Click to resume live saving.")
			end)
			rows[i] = r
			button.MouseEnter:Connect(function() r.hover = true; render() end)
			button.MouseLeave:Connect(function() r.hover = false; render() end)
			button.MouseButton1Down:Connect(function()
				closeMenu()
				local name = state.files[i]
				if not name then return end
				local ctrl, shift = modifiers()
				if ctrl or shift then clickSelect(name, ctrl, shift); render(); return end
				local now = os.clock()
				if lastClick and lastClick.name == name and now - lastClick.time < 0.35 then
					lastClick = nil; drag = nil
					selectOnly(name); syncSelectors(); render()
					startRename(name)
					return
				end
				lastClick = { name = name, time = now }
				local token = {}
				local m, pos = pointer(), button.AbsolutePosition
				drag = { name = name, active = false, moved = false, token = token, gx = m.X - pos.X, gy = m.Y - pos.Y }
				task.delay(0.22, function()
					if drag and drag.token == token then
						if not state.picked[name] then selectOnly(name); syncSelectors() end
						drag.active = true
						local count = #pickedList()
						local size = button.AbsoluteSize
						local ghost = Instance.new("Frame")
						ghost.Name = "ProfileDragGhost"
						ghost.Size = UDim2.fromOffset(size.X, size.Y)
						ghost.BackgroundColor3 = Theme.Elem
						ghost.BorderSizePixel = 0
						ghost.ZIndex = 140
						Instance.new("UICorner", ghost).CornerRadius = Theme.Corner
						Theme.border(ghost, Theme.Accent)
						local ghostBar = Instance.new("Frame")
						ghostBar.Size = UDim2.new(0, 2, 1, 0); ghostBar.BackgroundColor3 = Theme.Accent
						ghostBar.BorderSizePixel = 0; ghostBar.ZIndex = 141; ghostBar.Parent = ghost
						local ghostText = Instance.new("TextLabel")
						ghostText.Position = UDim2.fromOffset(8, 0); ghostText.Size = UDim2.new(1, -12, 1, 0)
						ghostText.BackgroundTransparency = 1; ghostText.TextXAlignment = Enum.TextXAlignment.Left
						ghostText.TextTruncate = Enum.TextTruncate.AtEnd
						ghostText.Text = count > 1 and (name .. "  +" .. (count - 1)) or name
						Theme.label(ghostText, 14, Theme.Text); ghostText.ZIndex = 141; ghostText.Parent = ghost
						local at = screenPoint()
						ghost.Position = UDim2.fromOffset(at.X - drag.gx, at.Y - drag.gy)
						ghost.Parent = Screen
						drag.ghost = ghost
						render()
					end
				end)
			end)
			button.MouseButton2Click:Connect(function()
				local name = state.files[i]
				if name then openItemMenu(name, screenPoint()) end
			end)
			return r
		end
		render = function()
			for i = 1, #state.files do
				local r = rows[i] or makeRow(i)
				local name = state.files[i]
				local picked = state.picked[name] == true
				local dragging = drag ~= nil and drag.active and picked
				r.button.Visible = true
				r.text.Text = name
				r.text.TextColor3 = picked and Theme.Text or Theme.Sub
				r.text.TextTransparency = dragging and 0.6 or 0
				r.bar.Visible = state.selected == name
				r.button.BackgroundTransparency = (picked or r.hover) and 0 or 1
				r.button.BackgroundColor3 = dragging and Theme.Well or Theme.Elem
				r.stroke.Enabled = picked
				r.stroke.Color = dragging and Theme.Accent or Theme.Border
				local isAuto = state.autoName == name
				r.badge.Visible = isAuto
				r.text.Size = UDim2.new(1, isAuto and -76 or -12, 1, 0)
				if isAuto then
					local on = state.autoLive == true
					r.badgeText.Text = on and "LIVE" or "PAUSED"
					r.badgeText.TextColor3 = on and Theme.Text or Theme.Sub
					r.badgeStroke.Color = on and Theme.Accent or Theme.Border
					r.dot.BackgroundColor3 = on and Theme.Text or Theme.Well
					r.dot.BackgroundTransparency = 0
					r.dotRing.Color = on and Theme.Text or Theme.Sub
				end
			end
			for i = #state.files + 1, #rows do rows[i].button.Visible = false end
			empty.Visible = #state.files == 0
		end
		local function originY()
			local first = rows[1]
			if first and #state.files > 0 then return first.button.AbsolutePosition.Y end
			return list.AbsolutePosition.Y
		end
		local function autoScroll(mouseY)
			local top, bottom = list.AbsolutePosition.Y, list.AbsolutePosition.Y + list.AbsoluteSize.Y
			if mouseY < top + 10 then
				list.CanvasPosition = Vector2.new(0, math.max(0, list.CanvasPosition.Y - 4))
			elseif mouseY > bottom - 10 then
				list.CanvasPosition = Vector2.new(0, list.CanvasPosition.Y + 4)
			end
		end
		local function updateMarquee(m)
			local origin = originY()
			local y0, y1 = marquee.y, m.Y - origin
			local x0, x1 = math.min(marquee.x, m.X), math.max(marquee.x, m.X)
			local top, bottom = math.min(y0, y1), math.max(y0, y1)
			if not marquee.moved and math.abs(m.X - marquee.x) + math.abs(y1 - y0) < 4 then return end
			marquee.moved = true
			local picked = {}
			for name in pairs(marquee.base) do picked[name] = true end
			local last
			for j = 1, #state.files do
				local r = rows[j]
				if r then
					local pos, size = r.button.AbsolutePosition, r.button.AbsoluteSize
					local rowTop = pos.Y - origin
					if rowTop + size.Y >= top and rowTop <= bottom and pos.X + size.X >= x0 and pos.X <= x1 then
						picked[state.files[j]] = true
						last = state.files[j]
					end
				end
			end
			state.picked = picked
			if last then state.selected = last; state.anchor = last end
			local scale = math.max(holder.AbsoluteSize.Y / listHeight, 1e-3)
			local hp = holder.AbsolutePosition
			marqueeBox.Position = UDim2.fromOffset((x0 - hp.X) / scale, (top + origin - hp.Y) / scale)
			marqueeBox.Size = UDim2.fromOffset((x1 - x0) / scale, (bottom - top) / scale)
			marqueeBox.Visible = true
			render()
		end
		bind(UserInputService.InputBegan, function(input)
			local kind = input.UserInputType
			if kind ~= Enum.UserInputType.MouseButton1 and kind ~= Enum.UserInputType.MouseButton2 then return end
			if menu or dialog or not shown(holder) then return end
			local m = pointer()
			if not inside(holder, m) then return end
			for j = 1, #state.files do
				local r = rows[j]
				if r and inside(r.button, m) then return end
			end
			if kind == Enum.UserInputType.MouseButton2 then openSpaceMenu(screenPoint()); return end
			local ctrl = modifiers()
			local base = {}
			if ctrl then for name in pairs(state.picked) do base[name] = true end
			else state.picked = {}; state.selected = nil end
			marquee = { x = m.X, y = m.Y - originY(), base = base, moved = false }
			syncSelectors()
		end)
		bind(UserInputService.InputChanged, function(input)
			if input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
			local m = pointer()
			if marquee then
				autoScroll(m.Y)
				updateMarquee(m)
				return
			end
			if not (drag and drag.active) then return end
			if drag.ghost then
				local at = screenPoint()
				drag.ghost.Position = UDim2.fromOffset(at.X - drag.gx, at.Y - drag.gy)
			end
			autoScroll(m.Y)
			local to = 1
			for j = 1, #state.files do
				local r = rows[j]
				if r and m.Y >= r.button.AbsolutePosition.Y then to = j end
			end
			local block = pickedList()
			local k = table.find(block, drag.name)
			if not k then return end
			local rest = {}
			for _, name in ipairs(state.files) do if not state.picked[name] then table.insert(rest, name) end end
			local at = math.clamp(to - k + 1, 1, #rest + 1)
			local result = {}
			for j = 1, at - 1 do table.insert(result, rest[j]) end
			for _, name in ipairs(block) do table.insert(result, name) end
			for j = at, #rest do table.insert(result, rest[j]) end
			if table.concat(result, "/") ~= table.concat(state.files, "/") then
				state.files = result
				drag.moved = true
				render()
			end
		end)
		bind(UserInputService.InputEnded, function(input)
			if input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
			if marquee then
				marquee = nil
				marqueeBox.Visible = false
				syncSelectors(); selectionReport()
				return
			end
			if not drag then return end
			local d = drag
			drag = nil
			if d.ghost then d.ghost:Destroy() end
			if d.active then
				if d.moved then saveOrder(); report("Order saved.") end
			elseif table.find(state.files, d.name) then
				clickSelect(d.name, false, false)
			end
			render()
		end)
		table.insert(state.lists, render)
		render()
	end
	Theme.settingsHeader(p, "Profile Manager", "Save, load and organize your configs. Right-click the list for every option.")
	statusCard()
	local root = p
	local left, right
	p = Theme.groupBox(root, root, "Saved Profiles")
	profileList(220)
	local selectionButton = action("Included Tabs", Theme.Elem, function() selectTab(SET, "Profiles Included Tabs") end)
	register(function()
		local n, total = 0, 0
		for _, included in pairs(state.tabs) do total += 1; if included then n += 1 end end
		selectionButton.Text = ("Included Tabs  (%d/%d) >"):format(n, total)
	end, p)

	local auto = {
		settingsPath = "Logic/AutoConfig.json",
		enabled = true,
		paused = {},
		gameId = (game.GameId ~= 0 and game.GameId) or game.PlaceId,
		name = nil,
		profile = nil,
		dirty = false,
		changedAt = 0,
		state = "Waiting for the first check",
	}
	auto.key = tostring(auto.gameId)
	local function autoReadSettings()
		if type(readfile) ~= "function" then return end
		local ok, raw = pcall(readfile, auto.settingsPath)
		if not ok or type(raw) ~= "string" then return end
		local okJson, data = pcall(function() return http:JSONDecode(raw) end)
		if not okJson or type(data) ~= "table" then return end
		if type(data.enabled) == "boolean" then auto.enabled = data.enabled end
		if type(data.paused) == "table" then
			for k, v in pairs(data.paused) do if v == true then auto.paused[tostring(k)] = true end end
		end
	end
	local function autoWriteSettings()
		if type(writefile) ~= "function" or Auth.wipe then return end
		pcall(makefolder, "Logic")
		pcall(writefile, auto.settingsPath, http:JSONEncode({ enabled = auto.enabled, paused = auto.paused }))
	end
	local function autoLive()
		return auto.enabled and not auto.paused[auto.key]
	end
	local function autoGameOf(name)
		local ok, raw = pcall(readfile, path(name))
		if not ok or type(raw) ~= "string" then return nil end
		local okJson, data = pcall(function() return http:JSONDecode(raw) end)
		if okJson and type(data) == "table" and type(data.game) == "table" and data.game.gameId ~= nil then
			return tostring(data.game.gameId)
		end
		return nil
	end
	local function autoFind()
		if auto.profile and table.find(state.files, auto.profile) and autoGameOf(auto.profile) == auto.key then
			return auto.profile
		end
		auto.profile = nil
		for _, name in ipairs(state.files) do
			if autoGameOf(name) == auto.key then
				auto.profile = name
				return name
			end
		end
		return nil
	end
	local function autoShow()
		state.autoName = auto.enabled and auto.profile or nil
		state.autoLive = autoLive()
		for _, render in ipairs(state.lists) do render() end
		UIDirty = true
	end
	local function autoSave(reason)
		if type(writefile) ~= "function" or not ready() then return false end
		local raw = profileJson(true)
		if not raw then return false end
		local ok, data = pcall(function() return http:JSONDecode(raw) end)
		if not ok or type(data) ~= "table" then return false end
		data.game = { gameId = auto.gameId, placeId = game.PlaceId, name = auto.name or ("Place " .. tostring(game.PlaceId)) }
		local encoded, final = pcall(function() return http:JSONEncode(data) end)
		if not encoded then return false end
		local name = autoFind()
		local created = name == nil
		if created then
			refreshFiles()
			name = uniqueName("Auto_" .. (auto.name or ("Place_" .. tostring(game.PlaceId))))
		end
		if not pcall(writefile, path(name), final) then return false end
		auto.profile = name
		auto.dirty = false
		auto.state = (created and "Created " or "Saved to ") .. name .. " at " .. os.date("%H:%M:%S")
		if created then
			refreshFiles()
			placeAfter(name, nil)
			saveOrder()
			report("Game config created: " .. name)
			if reason ~= "start" then
				Theme.notify("Auto config created", name .. " will keep every change you make in this game.", { tag = "CONFIG" })
			end
		end
		autoShow()
		return true
	end
	local function autoSnapshot()
		local snap = {}
		for k, v in pairs(Config) do
			if Defaults[k] ~= nil and not Theme.liveKeys[k] and not Theme.globalKeys[k] and type(v) ~= "table" then snap[k] = v end
		end
		auto.snapshot = snap
	end
	local function autoChanged()
		local snap = auto.snapshot
		if not snap then return false end
		for k, v in pairs(snap) do
			local now = Config[k]
			if now ~= v and not (type(now) == "number" and type(v) == "number" and math.abs(now - v) < 1e-9) then return true end
		end
		return false
	end
	local function autoExit()
		if autoLive() and auto.dirty then autoSave("exit") end
	end
	state.autoToggle = function()
		if not auto.enabled then
			Theme.notify("Auto Game Config is off", "Turn it on in Settings > Profiles to save changes to this game's config.", { tag = "CONFIG" })
			return
		end
		auto.paused[auto.key] = (not auto.paused[auto.key]) or nil
		autoWriteSettings()
		autoSnapshot()
		auto.dirty = false
		autoShow()
		if autoLive() then
			Theme.notify("Live saving on", "Your changes are saved to " .. tostring(auto.profile) .. " again.", { tag = "CONFIG" })
		else
			Theme.notify("Live saving paused", tostring(auto.profile) .. " stays as it is. Build a manual config freely; it still loads when you join.", { tag = "CONFIG", duration = 7 })
		end
	end
	autoReadSettings()
	task.spawn(function()
		local ok, info = pcall(function() return game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId) end)
		if ok and type(info) == "table" and type(info.Name) == "string" and info.Name ~= "" then
			auto.name = info.Name
			UIDirty = true
		end
	end)
	pcall(function()
		LocalPlayer.OnTeleport:Connect(function(teleportState)
			if teleportState == Enum.TeleportState.Started then autoExit() end
		end)
	end)
	pcall(function()
		Players.PlayerRemoving:Connect(function(player)
			if player == LocalPlayer then autoExit() end
		end)
	end)
	pcall(function()
		game:GetService("GuiService").ErrorMessageChanged:Connect(function(message)
			if message ~= "" then autoExit() end
		end)
	end)
	Screen.Destroying:Connect(autoExit)

	p = Theme.groupBox(root, root, "Game Config")
	Theme.note(p, "Every experience gets its own config in Saved Profiles, created the first time you run Logic there. Everything you change is saved to it right away, and it loads by itself when you join again. Click the LIVE tag next to it to pause saving while you build a manual config.", Theme.Sub)
	local autoRow = Instance.new("TextButton")
	autoRow.Size = UDim2.new(1, 0, 0, 18); autoRow.BackgroundTransparency = 1
	autoRow.BorderSizePixel = 0; autoRow.Text = ""; autoRow.AutoButtonColor = false
	autoRow.LayoutOrder = nextOrder(p); autoRow.Parent = p.frame
	local autoBox = Instance.new("Frame")
	autoBox.Position = UDim2.fromOffset(0, 3); autoBox.Size = UDim2.fromOffset(12, 12)
	autoBox.BorderSizePixel = 0; autoBox.Parent = autoRow
	local autoFill = Instance.new("Frame")
	autoFill.Position = UDim2.fromOffset(1, 1); autoFill.Size = UDim2.fromOffset(10, 10)
	autoFill.BorderSizePixel = 0; autoFill.Parent = autoBox
	local autoText = Instance.new("TextLabel")
	autoText.Position = UDim2.fromOffset(20, 0); autoText.Size = UDim2.new(1, -20, 1, 0)
	autoText.BackgroundTransparency = 1; autoText.TextXAlignment = Enum.TextXAlignment.Left
	autoText.Text = "Auto Game Config"; Theme.label(autoText, 15, Theme.Text); autoText.Parent = autoRow
	local gameLine = Theme.note(p, "", Theme.Text)
	local stateLine = Theme.note(p, "", Theme.Sub)
	register(function()
		Theme.paintCheck(autoBox, autoFill, auto.enabled)
		gameLine.Text = (auto.name or ("Place " .. tostring(game.PlaceId))) .. "   (ID " .. tostring(auto.gameId) .. ")"
		local mode = not auto.enabled and "Auto Game Config is off. "
			or (auto.paused[auto.key] and "Live saving is paused. " or "Live saving is on. ")
		stateLine.Text = mode .. auto.state
	end, p)
	autoRow.MouseButton1Click:Connect(function()
		auto.enabled = not auto.enabled
		autoWriteSettings()
		autoSnapshot()
		auto.dirty = false
		if auto.enabled and not autoFind() then autoSave("toggle") end
		autoShow()
		report(auto.enabled and "Auto Game Config is on." or "Auto Game Config is off.")
	end)

	task.defer(function()
		refreshFiles()
		local found = autoFind()
		if found then
			auto.state = "Linked to " .. found
			if auto.enabled then
				loadProfile(found, nil, true)
				state.selected = found
				state.picked = { [found] = true }
				syncSelectors()
				auto.state = "Loaded " .. found .. " automatically"
				report("Auto-loaded game config: " .. found)
				Theme.notify("Auto config loaded", found .. " was loaded for " .. (auto.name or "this game") .. ".", {
					tag = "CONFIG",
					detail = autoLive() and "Live saving is on: your changes are saved to it." or "Live saving is paused for this game.",
					duration = 6,
				})
			end
		elseif auto.enabled then
			local waitStart = clock()
			while not auto.name and clock() - waitStart < 5 do task.wait(0.25) end
			if autoSave("start") then
				Theme.notify("Auto config created", "New game detected. " .. tostring(auto.profile) .. " was added to Saved Profiles and will keep your changes.", {
					tag = "CONFIG",
					duration = 6,
				})
			end
		end
		autoShow()
		Theme.boot.configReady = true
		task.wait(1)
		autoSnapshot()
		while Screen.Parent do
			task.wait(0.5)
			if auto.profile and not table.find(state.files, auto.profile) then
				autoFind()
				autoShow()
			end
			if autoChanged() then
				autoSnapshot()
				if autoLive() then
					auto.dirty = true
					auto.changedAt = clock()
				end
			end
			if auto.dirty and autoLive() and clock() - auto.changedAt >= 0.75 then
				autoSave("live")
			end
		end
	end)

	p = newPage(SET, "Profiles Included Tabs")
	Theme.settingsHeader(p, "Included Tabs", "Choose which settings are saved. Activation keys and modes are always included.")
	statusCard()
	root = p
	left, right = Theme.groupColumns(root)
	p = Theme.groupBox(root, left, "Save Selection")
	local summary = label("0 tabs selected")
	local function updateSummary()
		local selected, total = 0, 0
		for k in pairs(state.rows) do total += 1; if state.tabs[k] then selected += 1 end end
		summary.Text = ("%d / %d tabs selected"):format(selected, total)
		for _, group in pairs(state.groups) do group.update() end
	end
	local function setTabs(v)
		for k, render in pairs(state.rows) do state.tabs[k] = v; render() end
		updateSummary()
	end
	action("Select All Tabs", Theme.Elem, function() setTabs(true) end)
	action("Clear Tab Selection", Theme.Elem, function() setTabs(false) end)
	for index, c in ipairs(order) do
		local cat = Categories[c]
		if cat then
			local group = { keys = {} }
			p = Theme.groupBox(root, index % 2 == 1 and right or left, c)
			local holder = p
			local function updateGroup()
				local n = 0
				for _, k in ipairs(group.keys) do if state.tabs[k] then n += 1 end end
				holder.title.Text = c .. ("  (%d/%d)"):format(n, #group.keys)
			end
			group.update = updateGroup; state.groups[c] = group
			action("Toggle All", Theme.Elem, function()
				local all = true
				for _, k in ipairs(group.keys) do if not state.tabs[k] then all = false; break end end
				for _, k in ipairs(group.keys) do state.tabs[k] = not all; state.rows[k]() end
				updateSummary()
			end)
			for _, name in ipairs(cat.list) do
				local page = cat.pages[name]
				if #page.keys > 0 then
					local k = id(c, name)
					table.insert(group.keys, k)
					local row = Instance.new("TextButton")
					row.Size = UDim2.new(1, 0, 0, 20); row.AutomaticSize = Enum.AutomaticSize.Y; row.BackgroundTransparency = 1
					row.BorderSizePixel = 0; row.Text = ""; row.AutoButtonColor = false
					row.LayoutOrder = nextOrder(p); row.Parent = p.frame
					local box = Instance.new("Frame")
					box.Position = UDim2.fromOffset(0, 4); box.Size = UDim2.fromOffset(12, 12)
					box.BorderSizePixel = 0; box.Parent = row
					local fill = Instance.new("Frame")
					fill.Position = UDim2.fromOffset(1, 1); fill.Size = UDim2.fromOffset(10, 10)
					fill.BorderSizePixel = 0; fill.Parent = box
					local textLabel = Instance.new("TextLabel")
					textLabel.Position = UDim2.fromOffset(20, 0); textLabel.Size = UDim2.new(1, -20, 0, 20)
					textLabel.AutomaticSize = Enum.AutomaticSize.Y; textLabel.TextWrapped = true
					textLabel.BackgroundTransparency = 1; textLabel.TextXAlignment = Enum.TextXAlignment.Left
					textLabel.Text = profileName(c, name)
					Theme.label(textLabel, 14); textLabel.Parent = row
					local function render()
						Theme.paintCheck(box, fill, state.tabs[k] == true)
						textLabel.TextColor3 = state.tabs[k] and Theme.Text or Theme.Sub
					end
					state.rows[k] = render; render()
					row.MouseButton1Click:Connect(function() state.tabs[k] = not state.tabs[k]; render(); updateSummary() end)
				end
			end
			updateGroup()
		end
	end
	p = root
	register(updateSummary, p)
	refreshFiles()
end
function Theme.applyLayout()
	Theme.layoutApplied = Config.UILayout
	for _, catName in ipairs({ "Aim", "Visuals", "Misc" }) do
		local cat = Categories[catName]
		if cat then
			for _, name in ipairs(cat.list) do
				local page = cat.pages[name]
				if Config.UILayout == "List" then
					Theme.unboxPage(page)
				elseif not page.boxState then
					Theme.boxPage(page)
				end
			end
		end
	end
	for row, relayout in pairs(Theme.columnLayouts or {}) do
		if row.Parent then relayout() end
	end
	UIDirty = true
end
Theme.applyLayout()
register(function()
	if Theme.layoutApplied ~= Config.UILayout then Theme.applyLayout() end
end)
Categories[SET].active = "General Interface"

register(function()
	if not Config.AimMaster then
		PillAim.Text = "Aim DISABLED"
		PillAim.BackgroundColor3 = Theme.Elem
		PillAim.TextTransparency = 0.4
	else
		local aimOn = Config.Enabled
		PillAim.Text = aimOn and "Aim ON" or "Aim OFF"
		PillAim.BackgroundColor3 = aimOn and Theme.Accent or Theme.Off
		PillAim.TextTransparency = 0
	end
	WindowScale.Scale = Config.UIScale
	local winT = 1 - Config.WindowOpacity
	Window.BackgroundTransparency = winT
	Window.AccentBorder.BackgroundTransparency = winT
	Body.BackgroundTransparency = winT
end)

PillAim.MouseButton1Click:Connect(function()
	if not Config.AimMaster then return end
	Config.Enabled = not Config.Enabled
	refreshAll()
end)

MinBtn.MouseButton1Click:Connect(function()
	Theme.closeDropdown()
	Theme.closeDD()
	Minimized = not Minimized
	if Theme.resizeLight then Theme.resizeLight(nil) end
	MinBtn.Text = Minimized and "+" or "–"
	local goal = Minimized and UDim2.fromOffset(FULL_SIZE.X.Offset, Theme.MinHeight) or FULL_SIZE
	local function parts()
		Content.Visible = not Minimized
		CatBar.Visible = not Minimized
		for _, part in ipairs(Theme.chrome) do part.Visible = not Minimized end
	end
	if Theme.minTween then
		Theme.minTween:Cancel()
		Theme.minTween = nil
	end
	if not Theme.animOn("UIAnimMinimize") then
		parts()
		Window.Size = goal
		return
	end
	if Minimized then parts() end
	local tw = Theme.tween(Window, Minimized and 0.2 or 0.26, { Size = goal })
	Theme.minTween = tw
	tw.Completed:Connect(function(state)
		if state ~= Enum.PlaybackState.Completed or Theme.minTween ~= tw then return end
		Theme.minTween = nil
		if not Minimized then parts() end
	end)
end)

selectCategory("Aim")

do
	local glow = {}
	for _, side in ipairs({ "L", "R", "T", "B" }) do
		local f = Instance.new("Frame")
		f.Name = "Edge" .. side
		f.BackgroundColor3 = Theme.Text
		f.BackgroundTransparency = 0.25
		f.BorderSizePixel = 0
		f.Active = false
		f.Visible = false
		f.ZIndex = 31
		if side == "L" then
			f.Size = UDim2.new(0, 2, 1, 0)
		elseif side == "R" then
			f.Position = UDim2.new(1, -2, 0, 0)
			f.Size = UDim2.new(0, 2, 1, 0)
		elseif side == "T" then
			f.Size = UDim2.new(1, 0, 0, 2)
		else
			f.Position = UDim2.new(0, 0, 1, -2)
			f.Size = UDim2.new(1, 0, 0, 2)
		end
		f.Parent = Window
		glow[side] = f
	end
	local hover = nil
	local icon = Instance.new("Frame")
	icon.Name = "ResizeCursor"
	icon.AnchorPoint = Vector2.new(0.5, 0.5)
	icon.Size = UDim2.fromOffset(24, 24)
	icon.BackgroundTransparency = 1
	icon.BorderSizePixel = 0
	icon.Active = false
	icon.Visible = false
	icon.ZIndex = 2000
	icon.Parent = Screen
	for _, piece in ipairs({
		{ 18, 2, 0, 0, 0 },
		{ 7, 2, 6.5, -2.5, 45 }, { 7, 2, 6.5, 2.5, -45 },
		{ 7, 2, -6.5, -2.5, -45 }, { 7, 2, -6.5, 2.5, 45 },
	}) do
		for layer = 1, 2 do
			local f = Instance.new("Frame")
			f.AnchorPoint = Vector2.new(0.5, 0.5)
			f.BorderSizePixel = 0
			f.Active = false
			f.Position = UDim2.new(0.5, piece[3], 0.5, piece[4])
			f.Rotation = piece[5]
			if layer == 1 then
				f.Size = UDim2.fromOffset(piece[1] + 2, piece[2] + 2)
				f.BackgroundColor3 = Color3.new(0, 0, 0)
				f.ZIndex = 2000
			else
				f.Size = UDim2.fromOffset(piece[1], piece[2])
				f.BackgroundColor3 = Color3.new(1, 1, 1)
				f.ZIndex = 2001
			end
			f.Parent = icon
		end
	end
	local cursor = { hidden = false, prev = true }
	local function placeIcon()
		local m = UserInputService:GetMouseLocation()
		icon.Position = UDim2.fromOffset(m.X, m.Y)
	end
	local function showIcon(dir)
		if dir then
			local x, y = dir[1], dir[2]
			icon.Rotation = (y == 0 and 0) or (x == 0 and 90) or (x == y and 45) or -45
			placeIcon()
			icon.Visible = true
			if not cursor.hidden then
				cursor.prev = UserInputService.MouseIconEnabled
				cursor.hidden = true
				UserInputService.MouseIconEnabled = false
			end
		else
			icon.Visible = false
			if cursor.hidden then
				cursor.hidden = false
				UserInputService.MouseIconEnabled = cursor.prev ~= false
			end
		end
	end
	local function light(dir)
		local x, y = dir and dir[1] or 0, dir and dir[2] or 0
		glow.L.Visible = x < 0
		glow.R.Visible = x > 0
		glow.T.Visible = y < 0
		glow.B.Visible = y > 0
		showIcon(dir)
	end
	Theme.resizeLight = light
	Theme.cursorStep = function()
		if not icon.Visible then return end
		if not Window.Visible or Minimized or not (hover or (WinDrag and WinDrag.resize)) then
			hover = nil
			light(nil)
			return
		end
		placeIcon()
	end
	Theme.cursorRestore = function()
		showIcon(nil)
		icon:Destroy()
	end
	local specs = {
		{ -1, 0, UDim2.new(0, -3, 0, 8), UDim2.new(0, 6, 1, -16) },
		{ 1, 0, UDim2.new(1, -3, 0, 8), UDim2.new(0, 6, 1, -16) },
		{ 0, -1, UDim2.new(0, 8, 0, -3), UDim2.new(1, -16, 0, 6) },
		{ 0, 1, UDim2.new(0, 8, 1, -3), UDim2.new(1, -16, 0, 6) },
		{ -1, -1, UDim2.new(0, -4, 0, -4), UDim2.fromOffset(12, 12) },
		{ 1, -1, UDim2.new(1, -8, 0, -4), UDim2.fromOffset(12, 12) },
		{ -1, 1, UDim2.new(0, -4, 1, -8), UDim2.fromOffset(12, 12) },
		{ 1, 1, UDim2.new(1, -8, 1, -8), UDim2.fromOffset(12, 12) },
	}
	for _, spec in ipairs(specs) do
		local dir = { spec[1], spec[2] }
		local h = Instance.new("Frame")
		h.Name = "Resize"
		h.BackgroundTransparency = 1
		h.BorderSizePixel = 0
		h.Active = true
		h.ZIndex = 30
		h.Position = spec[3]
		h.Size = spec[4]
		h.Parent = Window
		h.MouseEnter:Connect(function()
			if Minimized then return end
			hover = h
			if not WinDrag then light(dir) end
		end)
		h.MouseLeave:Connect(function()
			if hover == h then hover = nil end
			if not (WinDrag and WinDrag.resize) then light(nil) end
		end)
		h.InputBegan:Connect(function(input)
			if Minimized or Theme.winAnim or input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
			Theme.closeDD()
			Theme.closeDropdown()
			light(dir)
			WinDrag = { resize = dir, start = input.Position, pos = Window.Position, size = Window.Size }
		end)
	end
	Theme.resizeEnd = function()
		if not hover then light(nil) end
	end
end

TitleBar.InputBegan:Connect(function(input)
	if input.UserInputType == Enum.UserInputType.MouseButton1 and not Theme.winAnim then
		if WinDrag and WinDrag.resize then return end
		WinDrag = { start = input.Position, pos = Window.Position }
	end
end)

function Theme.windowToggle(show)
	if show == WindowShown and Window.Visible == show and not Theme.animState[Window] then return end
	Theme.closeDropdown()
	Theme.closeDD()
	if Theme.closeContextMenu then Theme.closeContextMenu() end
	if Theme.hideDesc then Theme.hideDesc() end
	WindowShown = show
	UIDirty = true
	if show then Theme.snapOnce = true end
	Theme.winAnim = true
	local function done() Theme.winAnim = false end
	if show then
		Theme.animShow(Window, "UIAnimWindow", { time = 0.24, rise = 6, scale = 1, style = Enum.EasingStyle.Quart, done = done })
	else
		Theme.animHide(Window, "UIAnimWindow", { time = 0.14, rise = 4, scale = 1, done = done })
	end
end

Theme.modeBinds = {
	{ "WXRay", "WXRayKey", "WXRayMode" },
	{ "VESPEnabled", "VESPKey", "VESPMode" },
}

local function inputIs(input, binding)
	if binding == nil or binding == Enum.KeyCode.Unknown then return false end
	if binding.EnumType == Enum.UserInputType then
		return input.UserInputType == binding
	end
	return input.KeyCode == binding
end

local function isMouseBind(input)
	return MouseBindNames[input.UserInputType] ~= nil
end

local function pointerOverWindow()
	if not Window.Visible then return false end
	local m = UserInputService:GetMouseLocation()
	local inset = GuiService:GetGuiInset()
	local mx, my = m.X - inset.X, m.Y - inset.Y
	local p, s = Window.AbsolutePosition, Window.AbsoluteSize
	return mx >= p.X and mx <= p.X + s.X and my >= p.Y and my <= p.Y + s.Y
end

bind(UserInputService.InputChanged, function(input)
	if not Auth.authorized or Auth.invalid then return end
	local t = input.UserInputType
	if t == Enum.UserInputType.MouseMovement and Theme.cursorStep then Theme.cursorStep() end
	if Theme.descAt then
		if t == Enum.UserInputType.MouseWheel or not Window.Visible then
			Theme.hideDesc()
		elseif t == Enum.UserInputType.MouseMovement then
			local m = UserInputService:GetMouseLocation()
			if (m - Theme.descAt).Magnitude > 180 then Theme.hideDesc() end
		end
	end

	local ds = DragSlider
	if ds then
		if t == Enum.UserInputType.MouseMovement and not ds.touch then
			ds.set(input.Position.X)
		elseif t == Enum.UserInputType.Touch and input == ds.touch then
			ds.set(input.Position.X)
		end
	end

	local wd = WinDrag
	if wd and t == Enum.UserInputType.MouseMovement then
		local d = (input.Position - wd.start) / WindowScale.Scale
		local sp = wd.pos
		if wd.resize then
			local rx, ry = wd.resize[1], wd.resize[2]
			local w0, h0 = wd.size.X.Offset, wd.size.Y.Offset
			local vs = Camera and Camera.ViewportSize or Vector2.new(1920, 1080)
			local scale = math.max(0.1, WindowScale.Scale)
			local w = math.clamp(math.floor(w0 + d.X * rx + 0.5), 440, math.max(440, vs.X / scale))
			local h = math.clamp(math.floor(h0 + d.Y * ry + 0.5), 300, math.max(300, vs.Y / scale))
			FULL_SIZE = UDim2.fromOffset(w, h)
			Window.Size = FULL_SIZE
			Window.Position = UDim2.new(sp.X.Scale, sp.X.Offset + (rx < 0 and (w0 - w) or 0),
				sp.Y.Scale, sp.Y.Offset + (ry < 0 and (h0 - h) or 0))
		else
			Window.Position = UDim2.new(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)
		end
	end
end)

bind(UserInputService.InputEnded, function(input)
	if not Auth.authorized or Auth.invalid then return end
	local t = input.UserInputType

	local ds = DragSlider
	if ds then
		if t == Enum.UserInputType.MouseButton1 and not ds.touch then
			DragSlider = nil
		elseif t == Enum.UserInputType.Touch and input == ds.touch then
			ds.touch = nil
			DragSlider = nil
		end
	end

	if t == Enum.UserInputType.MouseButton1 then
		local wasResize = WinDrag and WinDrag.resize
		WinDrag = nil
		if wasResize and Theme.resizeEnd then Theme.resizeEnd() end
	end

	if Flick3DState.syntheticInput(input) then return end
	if inputIs(input, Config.A3DTriggerKey) then
		Flick3DState.solara.down = false
		Flick3DState.solara.held = false
		if Config.A3DTriggerMode == "Hold" then
			Config.A3DTriggerBotEnabled = false
			refreshAll()
		end
	end
	if inputIs(input, Config.ToggleKey) then
		KeyHeld = false
		if Config.AimMode == "Hold" and Config.Enabled then
			Config.Enabled = false
			refreshAll()
		end
	end
	if Config.WFreecamMode == "Hold" and Config.WFreecamEnabled and inputIs(input, Config.WFreecamKey) then
		Config.WFreecamEnabled = false
		WorldState.setFreecam(false)
		refreshAll()
	end
	if Config.WFreecamTPMode == "Hold" and Config.WFreecamTeleportOnClick and inputIs(input, Config.WFreecamTPKey) then
		Config.WFreecamTeleportOnClick = false
		refreshAll()
	end
	for _, b in ipairs(Theme.modeBinds) do
		if Config[b[3]] == "Hold" and Config[b[1]] and inputIs(input, Config[b[2]]) then
			Config[b[1]] = false
			refreshAll()
		end
	end
	if inputIs(input, Config.A3DTrackKey) and Config.A3DMode == "Hold" then
		A3DTrackHeld = false
		A3DTrackActive = false
		Config.A3DEnabled = false
		refreshAll()
	end
end)

bind(UserInputService.InputBegan, function(input, gameProcessed)
	if not Auth.authorized or Auth.invalid then return end
	if Flick3DState.syntheticInput(input) then return end

	local inputType = input.UserInputType
	if inputType == Enum.UserInputType.MouseButton2 and not ActiveKeybind then
		Theme.showDesc()
	elseif inputType == Enum.UserInputType.Keyboard
		or (inputType == Enum.UserInputType.MouseButton1 and not Theme.overDesc()) then
		Theme.hideDesc()
	end

	local kb = ActiveKeybind
	if kb then
		kb.capture(input)
		return
	end

	if UserInputService:GetFocusedTextBox() then return end

	local kc = input.KeyCode

	local mouseBlocked = isMouseBind(input) and pointerOverWindow()
	if Config.A3DMaster and not mouseBlocked and not pointerOverWindow()
		and inputIs(input, Config.A3DTriggerKey) and not Flick3DState.solara.down then
		Flick3DState.solara.down = true
		if Config.A3DTriggerMode == "Hold" then
			Flick3DState.solara.held = true
			Config.A3DTriggerBotEnabled = true
		elseif Config.A3DTriggerMode == "Toggle" then
			Config.A3DTriggerBotEnabled = not Config.A3DTriggerBotEnabled
		end
		refreshAll()
	end

	local consumed2D = false
	if Config.AimMaster and Config.A3DSelectMode == "2D" and Config.HitboxKey ~= Enum.KeyCode.Unknown
		and inputIs(input, Config.HitboxKey) and not mouseBlocked and not pointerOverWindow() then
		local previousSel = H2D.lastSel
		local okP, resP = pcall(H2D.press)
		if okP then
			consumed2D = resP == true
			if consumed2D and H2D.lastSel and H2D.lastSel ~= previousSel and (A3DGroup.activeSignature or Target3D) then
				releaseTarget3D()
			end
			if not consumed2D then
				H2D.lastMsg = nil
				H2D.hint = nil
			end
		else
			warn("[AimAssist] 2D Hitbox Selection error: " .. tostring(resP))
			H2D.clearAll()
		end
		refreshAll()
	end

	if not consumed2D and not Config.AimMaster and not Config.A3DMaster
		and Config.HitboxKey ~= Enum.KeyCode.Unknown and inputIs(input, Config.HitboxKey)
		and not mouseBlocked and not pointerOverWindow() then
		H2D.lastMsg = "Select key: turn ON Enable 2D Aim Assist to select GUI objects"
		refreshAll()
	end

	if Config.A3DRightClickStop and input.UserInputType == Enum.UserInputType.MouseButton2
		and not pointerOverWindow() and isA3DTrackingActive() then
		Config.A3DEnabled = false
		A3DTrackActive = false
		A3DTrackHeld = false
		Flick3DState.finishFlick3D()
		Rem.A3D[1], Rem.A3D[2] = 0, 0
		refreshAll()
	end

	if Config.A3DMaster then

		local cursorSource = Config.A3DTargetSource ~= "Memory"
		if cursorSource and Config.A3DKey ~= Enum.KeyCode.Unknown and kc == Config.A3DKey then
			if not consumed2D and Config.A3DSelectMode ~= "2D" then toggleTarget3D() end
		elseif (Config.A3DTrackKey ~= Config.A3DKey or not cursorSource)
			and not mouseBlocked and inputIs(input, Config.A3DTrackKey) then
			toggleA3DTracking()
		end
		if Config.A3DShotEnabled and Config.A3DShotKey ~= Enum.KeyCode.Unknown and not mouseBlocked
			and not pointerOverWindow() and inputIs(input, Config.A3DShotKey) then
			Flick3DState.toggleShot()
		end
	end

	local toggleHit = inputIs(input, Config.ToggleKey)
	if gameProcessed and not (toggleHit and isMouseBind(input)) then return end

	if toggleHit and not mouseBlocked then
		KeyHeld = true
		if Config.AimMaster then

			if Config.AimMode == "Hold" then
				Config.Enabled = true
			else
				Config.Enabled = not Config.Enabled
			end
			refreshAll()
		end
	end

	if not mouseBlocked and inputIs(input, Config.WFreecamKey) then
		Config.WFreecamEnabled = Config.WFreecamMode == "Hold" or not Config.WFreecamEnabled
		WorldState.setFreecam(Config.WFreecamEnabled)
		refreshAll()
	end
	if not mouseBlocked and inputIs(input, Config.WFreecamTPKey) then
		Config.WFreecamTeleportOnClick = Config.WFreecamTPMode == "Hold" or not Config.WFreecamTeleportOnClick
		refreshAll()
	end
	for _, b in ipairs(Theme.modeBinds) do
		local mode = Config[b[3]]
		if not mouseBlocked and mode ~= "Always" and inputIs(input, Config[b[2]]) then
			Config[b[1]] = mode == "Hold" or not Config[b[1]]
			refreshAll()
		end
	end

	if Config.MenuKey ~= Enum.KeyCode.Unknown and kc == Config.MenuKey and not Theme.boot.hold then
		Theme.windowToggle(not WindowShown)
	end
end)

local function updateStatus()
	if not WindowShown or Minimized then return end
	local now = clock()
	if now - LastStatus < Perf.status then return end
	LastStatus = now
	local state
	if not Config.AimMaster then
		state = "DISABLED"
	elseif isActive() then
		state = "ACTIVE"
	else
		state = Config.Enabled and "WAITING" or "OFF"
	end
	local mode = "FOV " .. tostring(Config.FOVRadius) .. "px"
	if Config.AimMaster and Config.HitboxSelection and Config.HitboxArea then
		mode = "Area " .. tostring(Config.HitboxWidth)
			.. (Config.HitboxShape == "Circle" and "px" or ("x" .. tostring(Config.HitboxHeight) .. "px"))
	end
	if H2D.count > 0 then mode = mode .. " | Sel: " .. H2D.info() end
	local hintActive = H2D.hint and now < (H2D.hintUntil or 0)
	local count = LastCount and tostring(LastCount) or "—"
	local cur = Current and Current.Name or "—"
	local t3 = Target3D and string.format(
		"%s%s [%s]",
		Target3D.part.Name,
		A3DGroup.activeSignature and A3DGroup.statusText() or "",
		isA3DTrackingActive() and "TRACK" or "PAUSED"
	) or "—"
	local mov = Config.MoveEnabled and "ON" or "OFF"
	if hintActive then
		StatusBar.Text = "  " .. H2D.hint
	else
		StatusBar.Text = string.format(
			"  2D: %s | %s | Targets: %s | Target: %s | 3D: %s | Move: %s",
			state, mode, count, cur, t3, mov
		)
	end
end

bind(RunService.RenderStepped, function(dt)
	if Auth.invalid then
		selfDestruct()
		return
	end
	if not Auth.authorized then return end
	FrameId += 1
	Camera = workspace.CurrentCamera

	movementStep()
	uiStep()
	H2D.unifiedSync()
	Perf.uiBlock = Theme.pointerOverUI()
	if WindowShown then Theme.hoverTick() end
	H2D.lim.sweep()
	updateStatus()
	do
		local visCat = Categories.Visuals
		Visuals2D.previewStep(dt, Config.VESPPreview == true and WindowShown and not Minimized
			and ActiveCategory == "Visuals" and visCat ~= nil and string.sub(visCat.active or "", 1, 4) == "ESP ")
		Visuals2D.placePicker()
	end

	if not Camera then return end

	if Perf.mode ~= Config.CPUMode then Perf.apply() end
	Perf.fpsAvg += (1 / math.max(dt, 1 / 1000) - Perf.fpsAvg) * 0.05
	if Config.CPUMode == "Auto" then
		local nowPerf = clock()
		if nowPerf >= Perf.autoNext then
			Perf.autoNext = nowPerf + 1
			local fps = Perf.fpsAvg
			local level = Perf.autoLevel
			if fps < 28 then
				level = math.min(3, level + 1)
			elseif fps < 42 then
				level = math.max(level, 1)
			elseif fps > 57 then
				level = math.max(0, level - 1)
			end
			Perf.autoLevel = level
			Perf.visual = Perf.autoSteps[level + 1]
			Perf.status = level == 0 and 0.1 or level == 1 and 0.2 or 0.5
		end
	end
	local visualInterval = Perf.visual
	if visualInterval > 0 then
		local acc = Perf.vAccum + dt
		if acc >= visualInterval * 0.85 then
			Perf.vAccum = 0
			Perf.visualDue = true
		else
			Perf.vAccum = acc
			Perf.visualDue = false
		end
	else
		Perf.visualDue = true
	end

	if Perf.visualDue then
		updateFOV()
		updateA3DFOV()
		updateA3DHitboxSelection()
		H2D.updateArea()
	end

	do
		local okV, errV = pcall(Visuals2D.updateVisuals2D, Perf.visualDue)
		if not okV and not Visuals2D.loopWarned then
			Visuals2D.loopWarned = true
			warn("[Logic Visuals] update error: " .. tostring(errV))
		end
	end
	WorldState.updateWorldStep(dt)
	pickJobStep()

	H2D.cacheSync()
	H2D.processVisualQueue()

	if H2D.count > 0 then
		local okH, errH = pcall(H2D.step)
		if not okH then
			if not H2D.warned then
				H2D.warned = true
				warn("[AimAssist] 2D Hitbox Selection runtime error: " .. tostring(errH))
			end
			H2D.clearAll()
		end
	end

	H2D.selMarkerStep(isActive() and Current ~= nil)
	do
		local okHover, errHover = pcall(H2D.hoverStep, Camera)
		if not okHover and not H2D.hoverWarned then
			H2D.hoverWarned = true
			warn("[Logic] Hover highlight error: " .. tostring(errHover))
		end
	end

	local aim3DOk, aim3DControlsCursor = pcall(aim3DStep, dt)
	if Flick3DState.solara.frame ~= FrameId or not aim3DOk then
		Flick3DState.solara.identity, Flick3DState.solara.nextClick = nil, 0
	end
	if not aim3DOk then
		if not A3DFrameErrorWarned then
			A3DFrameErrorWarned = true
			warn("[AimAssist] 3D Aim runtime error: " .. tostring(aim3DControlsCursor))
		end
		setA3DMarker(false)
		A3DTrackActive = false
		A3DTrackHeld = false
		Config.A3DEnabled = false
		Target3D = nil
		Current = nil
		Flick3DState.finishFlick3D()
		return
	end
	if aim3DControlsCursor and Config.A3DTrackingMethod ~= "Camera"
		and Target3D and Target3D.part and Target3D.part.Parent then
		Current = nil
		return
	end

	local aim2DActive = isActive()
	if not aim2DActive then
		setMarker(false)
		Current = nil
		LastCount = nil
		return
	end

	local target, cx, cy, ix, iy = pickTarget()

	if not target then
		Current = nil
		setMarker(false)
		return
	end

	if not aim2DActive then
		setMarker(false)
		Current = nil
		LastCount = nil
		return
	end

	if target.obj ~= Current then
		if Config.HitboxAimPoint == "Random Point" and target.obj then H2D.randPts[target.obj] = nil end
		Current = target.obj
		AcquiredAt = clock()
		Rem[""][1], Rem[""][2] = 0, 0
	end

	local aimX, aimY = H2D.predict(target)
	setMarker(Config.ShowMarker, aimX + ix, aimY + iy)

	if clock() - AcquiredAt < Config.ReactionDelay then return end

	local dx, dy = aimX - cx, aimY - cy
	local flicking = false
	if Config.FlickEnabled and target.inFOV then
		flicking = Flick.update(Flick.s2D, "Flick", target.obj, sqrt(dx * dx + dy * dy), clock())
	end
	if Config.LimitNoTrack or Config.AdjustFlick then
		local limitMode, limitX, limitY = H2D.lim.step2D(target, cx, cy, flicking)
		if limitMode == "pause" then
			Rem[""][1], Rem[""][2] = 0, 0
			return
		elseif limitMode == "adjust" then
			H2D.lim.mouseStep(H2D.lim.s2D, limitX - cx, limitY - cy, dt, Config.AdjustFlickSpeed)
			return
		elseif limitMode == "hold" then
			H2D.lim.holdStep(H2D.lim.s2D, limitX - cx, limitY - cy, H2D.lim.holdAlpha(Config.LimitHold, dt))
			return
		end
	end
	local sx, sy
	if flicking then
		sx, sy = computeStep(dx, dy, dt, "Flick")
		if not sx then Flick.stop(Flick.s2D, clock()) end
	else
		local w = Flick.trackWeight(Flick.s2D, "Flick", clock())
		if w < 1 then
			sx, sy = Flick.blendStep(dx, dy, dt, "", "Flick", w)
		else
			sx, sy = computeStep(dx, dy, dt, "")
		end
	end
	if sx and (sx ~= 0 or sy ~= 0) then
		moveCursor(sx, sy)
	end
end)

end

xpcall(buildUI, function(err) warn("[Logic] " .. tostring(err) .. "\n" .. debug.traceback()) end)
if not pcall(Theme.bootFinish) then pcall(Theme.windowToggle, true) end
