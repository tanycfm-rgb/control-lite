-- ============================================================================
-- Control Lite — FastFlags (FFlag) FPS & Graphics Preset (Android / Blox Fruits)
-- Chi gom cac FFlag giam lag / mo khoa FPS / giam do hoa an toan (khong hack di chuyen/PvP)
-- Doi FPS bang: getgenv().CL_FPS = 120 (hoac 60, 90, 120, 240, 9999)
-- ============================================================================

local env = (typeof(getgenv) == "function" and getgenv()) or _G
local targetFPS = tonumber(env.CL_FPS) or 120

local FLAGS = {
	-- Mo khoa / dat muc FPS (60 / 90 / 120 / 240 / 9999)
	["DFIntTaskSchedulerTargetFps"] = tostring(targetFPS),

	-- Tat do bong (GlobalShadows / shadow map)
	["FIntRenderShadowIntensity"] = "0",

	-- Tat PostFX (Blur, Bloom, ColorCorrection, SunRays, DOF)
	["FFlagDisablePostFx"] = "true",

	-- Tat co (grass) & giam chi tiet dia hinh xa
	["FIntFRMMinGrassDistance"] = "0",
	["FIntFRMMaxGrassDistance"] = "0",
	["FIntRenderGrassDetailStrands"] = "0",
	["FIntGrassMovementReducedMotionFactor"] = "1",

	-- Giam chat luong anh sang / reflection / terrain texture
	["FFlagDebugForceFutureIsBrightPhase1"] = "true",
	["FFlagGlobalWindRendering"] = "false",
	["FIntTerrainArraySliceSize"] = "4",
	["DFIntDebugFRMQualityLevelOverride"] = "1",
	["FFlagDebugSkyGray"] = "true",

	-- Giam tai GPU Android
	["DFFlagTextureQualityOverrideEnabled"] = "true",
	["DFIntTextureQualityOverride"] = "0",
	["FIntDebugForceMSAASamples"] = "0",
	["FFlagAdServiceEnabled"] = "false",
	["FFlagEnableInGameMenuChrome"] = "false",

	-- Do tre input / khung hinh on dinh hon
	["DFFlagDisableDPIScale"] = "true",
	["FIntRenderLocalLightUpdatesMax"] = "1",
	["FIntRenderLocalLightUpdatesMin"] = "1",
	["FIntRenderLocalLightFadeInMs"] = "0",
}

local function notify(title, msg)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = title,
			Text = tostring(msg),
			Duration = 6,
		})
	end)
end

-- Ho tro ca setfflag & setfpscap (neu executor co)
if typeof(setfpscap) == "function" then
	pcall(setfpscap, targetFPS >= 9999 and 0 or targetFPS)
end

local sf = (typeof(setfflag) == "function" and setfflag) or nil
if not sf then
	notify("Control Lite FFlags", "Executor khong ho tro setfflag (da dung setfpscap=" .. tostring(targetFPS) .. ")")
	return
end

local okCount, skipCount = 0, 0
for name, val in pairs(FLAGS) do
	local ok = pcall(sf, name, val)
	if ok then
		okCount = okCount + 1
	else
		skipCount = skipCount + 1
	end
end

notify("Control Lite FFlags", "Da ap dung " .. okCount .. " flag (bo qua " .. skipCount .. ") | FPS=" .. tostring(targetFPS))
