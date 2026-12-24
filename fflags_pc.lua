-- ============================================================================
-- Control Lite — PC FastFlags (FFlag) FPS & PvP Graphics Preset
-- Chi gom cac FFlag giam lag / mo khoa FPS / giam do hoa an toan (khong hack di chuyen/PvP)
-- Doi FPS bang: getgenv().CL_FPS = 240 (hoac 120, 144, 165, 240, 360, 9999)
-- ============================================================================

local env = (typeof(getgenv) == "function" and getgenv()) or _G
local targetFPS = tonumber(env.CL_FPS) or 240

local FLAGS = {
	-- Mo khoa FPS PC (120 / 144 / 165 / 240 / 360 / 9999)
	["DFIntTaskSchedulerTargetFps"] = tostring(targetFPS),

	-- Tat do bong & PostFX (giam choi, tang FPS PvP)
	["FIntRenderShadowIntensity"] = "0",
	["FFlagDisablePostFx"] = "true",

	-- Tat co & giam tai dia hinh xa
	["FIntFRMMinGrassDistance"] = "0",
	["FIntFRMMaxGrassDistance"] = "0",
	["FIntRenderGrassDetailStrands"] = "0",
	["FIntGrassMovementReducedMotionFactor"] = "1",
	["FFlagGlobalWindRendering"] = "false",
	["FIntTerrainArraySliceSize"] = "4",

	-- Giu hinh ro net cho man PC nhung van nhe GPU
	["DFIntDebugFRMQualityLevelOverride"] = "1",
	["FFlagDebugSkyGray"] = "true",
	["DFFlagTextureQualityOverrideEnabled"] = "true",
	["DFIntTextureQualityOverride"] = "1",
	["FIntDebugForceMSAASamples"] = "0",
	["FFlagDebugForceFutureIsBrightPhase1"] = "true",
	["FFlagDebugGraphicsPreferD3D11"] = "true",
	["FFlagAdServiceEnabled"] = "false",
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

if typeof(setfpscap) == "function" then
	pcall(setfpscap, targetFPS >= 9999 and 0 or targetFPS)
end

local sf = (typeof(setfflag) == "function" and setfflag) or nil
if not sf then
	notify("Control Lite PC FFlags", "Executor khong ho tro setfflag (da dung setfpscap=" .. tostring(targetFPS) .. ")")
	return
end

local okCount, skipCount = 0, 0
for name, val in pairs(FLAGS) do
	if pcall(sf, name, val) then
		okCount = okCount + 1
	else
		skipCount = skipCount + 1
	end
end

notify("Control Lite PC FFlags", "Da ap dung " .. okCount .. " flag (bo qua " .. skipCount .. ") | FPS=" .. tostring(targetFPS))
