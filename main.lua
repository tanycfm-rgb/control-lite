do
	local t0 = os.clock()
	while true do
		local k, ld = pcall(function() return game:IsLoaded() end)
		if (k and ld) or os.clock() - t0 > 15 then break end
		task.wait(.1)
	end
end
local ok, err = pcall(function()
	local G = game
	local P, L, W2, Tw, RS, UIS, SG = G:GetService("Players"), G:GetService("Lighting"), G:GetService("Workspace"), G:GetService("TweenService"), G:GetService("RunService"), G:GetService("UserInputService"), G:GetService("StarterGui")
	local IN, V2, U2, UO, C3, NS, NSK = Instance.new, Vector2.new, UDim2.new, UDim2.fromOffset, Color3.fromRGB, NumberSequence.new, NumberSequenceKeypoint.new
	local function note(t, m)
		pcall(function() SG:SetCore("SendNotification", { Title = t, Text = tostring(m), Duration = 5 }) end)
	end
	local lp = P.LocalPlayer
	while not lp do task.wait(.1) lp = P.LocalPlayer end
	local function getPG()
		local p = P.LocalPlayer or lp
		return p and (p:FindFirstChildOfClass("PlayerGui") or p:FindFirstChild("PlayerGui")) or nil
	end
	local pg = getPG()
	while not pg do task.wait(.15) lp = P.LocalPlayer or lp pg = getPG() end

	local env = (typeof(getgenv) == "function" and getgenv()) or _G
	if env._ControlLiteCleanup then pcall(env._ControlLiteCleanup) end
	if _G._ControlUltraLiteCleanup then pcall(_G._ControlUltraLiteCleanup) end
	env._CL = nil

	local hui, cg
	if typeof(gethui) == "function" then
		local h, v = pcall(gethui)
		if h and v then hui = v end
	end
	do
		local h, v = pcall(function() return G:GetService("CoreGui") end)
		if h and v then cg = v end
		local rts = { [1] = hui, [2] = cg, [3] = pg }
		for ri = 1, 3 do
			local par = rts[ri]
			if par then
				local k, ch = pcall(function() return par:GetChildren() end)
				if k and ch then
					for i = 1, #ch do
						local c = ch[i]
						local kc, hit = pcall(function() return c:IsA("ScreenGui") and c.Name == "ControlLiteUI" end)
						if kc and hit then pcall(function() c:Destroy() end) end
					end
				end
			end
		end
	end
	local function mountGui(g)
		pg = getPG() or pg
		local rts = { [1] = hui, [2] = cg, [3] = pg }
		for i = 1, 3 do
			local r = rts[i]
			if r then
				local k, okP = pcall(function() g.Parent = r return g.Parent == r end)
				if k and okP then return true end
			end
		end
		return false
	end

	local S = {
		Title = "fix lag control Nhật Tân",
		LogoId = "", LogoFile = "nhattan.jpg", LogoUrl = "",
		On = true, DragonX = true, KeepDome = true, DomeTr = .72, Trim = true, Blocks = false, DestroyVFX = false, VPath = true, Env = true, FPS60 = true, FPSCap = 60, Smoke = false, OnlySmoke = false
	}
	env.Setting = S

	local st = { a = true, sid = 0, bsq = 0, lf = 0, hd = 0, cl = 0, gT = 0, dT = 0, ct = false, gt = false, dr = false, dp = false, sc = false, smT = 0 }
	local cn, ccn, cmn, atn, dq = {}, {}, {}, {}, {}
	local hd = setmetatable({}, { __mode = "k" })
	local wt = setmetatable({}, { __mode = "k" })
	local ms = setmetatable({}, { __mode = "k" })
	local dm = setmetatable({}, { __mode = "k" })
	local F, pa = {}, { a0 = nil, a1 = nil, tr = nil, hrp = nil, last = nil, ut = 0 }
	local FK = { Map = "m", Boats = "b", _WorldOrigin = "w", Enemies = "e", NPCs = "n", SeaBeasts = "s", ChestModels = "c", Characters = "cr" }

	local SKIP, PM, FM, PFX, DM, GM, PHYS, BODY, KW, BAD, dHdBad
	do
		local function sO(s) local r = {} for w in s:gmatch("%S+") do r[w] = true end return r end
		local function sL(s) local r = {} for w in s:gmatch("%S+") do r[#r + 1] = w end return r end
		SKIP = sO("Camera Terrain Attachment Weld WeldConstraint Motor6D Sound Animation Animator Folder Model Configuration NumberValue IntValue BoolValue StringValue ObjectValue CFrameValue Vector3Value Color3Value BodyVelocity BodyGyro BodyPosition LinearVelocity AlignPosition AlignOrientation VectorForce TouchTransmitter ClickDetector ProximityPrompt Tool Humanoid AnimationTrack Keyframe Pose RemoteEvent RemoteFunction BindableEvent BindableFunction ModuleScript Script LocalScript UIListLayout UICorner UIStroke UIGradient UIPadding TextLabel TextButton ImageLabel ImageButton Frame ScrollingFrame ScreenGui")
		PM = sO("Part MeshPart UnionOperation WedgePart CornerWedgePart TrussPart NegateOperation")
		FM = sO("ParticleEmitter Fire Smoke Sparkles PointLight SpotLight SurfaceLight Explosion")
		PFX = sO("BlurEffect BloomEffect DepthOfFieldEffect SunRaysEffect ColorCorrectionEffect")
		DM, GM = sO("Decal Texture"), sO("SurfaceGui BillboardGui")
		PHYS = sO("Weld WeldConstraint Motor6D ManualWeld BodyGyro BodyVelocity BodyPosition BodyAngularVelocity LinearVelocity AngularVelocity AlignPosition AlignOrientation VectorForce LineForce Torque RigidConstraint Attachment")
		BODY = sO("Head Torso HumanoidRootPart UpperTorso LowerTorso LeftUpperArm LeftLowerArm LeftHand RightUpperArm RightLowerArm RightHand LeftUpperLeg LeftLowerLeg LeftFoot RightUpperLeg RightLowerLeg RightFoot")
		for _, k in ipairs({ "Left Arm", "Right Arm", "Left Leg", "Right Leg" }) do BODY[k] = true end
		local ds = sL("domain hexgrid hexagon hexbubble hex_bubble hex-bubble hexring mainsphere spheremodel kroom k-room controlroom operatingroom controlzone controlfield controlsphere controldome controlring controlbubble roombubble controlz control_z control-z controlarea roomwall domainwall domewall roomfx roomvfx roomdome roomsphere digitalworld totalcontrol")
		ds[#ds + 1] = "hex bubble"
		local dm0 = sL("room dome boundary")
		for i = 1, #ds do dm0[#dm0 + 1] = ds[i] end
		KW = {
			vfx = sL("fx effect vfx slash debris skill cube block slice cut chunk rubble shard crater domain dome room dragon talon ember hex hexagon hexbubble mainsphere spheremodel grid soulguitar shaker diablo guitar"),
			domS = ds,
			dom = dm0,
			mSafe = sL("leaf leaves foliage tree bush grass vine flower plant cloud water ocean river lake waterfall portal teleport door window glasspane lamp lantern torch flag sail stair floor ground island mountain cliff lava magma"),
			blk = sL("cube block chunk slice debris rubble shard crater slab prism pillar rock fragment shatter"),
			gtr = sL("soulguitar shaker diablo guitar shadenest skinnedcylinder boltpart"),
			dExp = sL("talon dragonhead annihilation uzoth dragonbreath emberannihilation"),
			dHd = sL("dragonhead head skull jaw snout fang horn eye teeth tooth mouth face crest mane beard"),
			dEx = sL("fireball flameball explos blast boom ring shock crater rock debris rubble shard chunk cube block sphere ball orb dome cone cylinder circle disc ground floor smoke dust spark wind swirl spiral tornado vortex aura trail beam body neck tail claw shell overlay slash wave pulse"),
			ctrl = sL("control gamma dagger room domain")
		}
		BAD = sL("bring string spring earring blockhead shroom broom groom bedroom bathroom classroom storeroom throneroom bossroom treasureroom secretroom waitingroom livingroom diningroom changingroom lockerroom serverroom engineroom boilerroom raidroom trialroom safehouse observatory restroom washroom showroom backroom darkroom sunroom warroom greenroom playroom workroom stockroom mailroom breakroom checkroom guestroom hotelroom roommate vroom rocket bedrock rockstar shortcut execute circuit cute acute sfx")
		dHdBad = sL("surface interface deface remain permanent thorn shorn overhead arrowhead forehead figurehead header")
	end
	local oL = { fs = L.FogStart, fe = L.FogEnd, gs = L.GlobalShadows, ec = L.ExposureCompensation }
	local SQ1, SQ0, RG0 = NS(1), NS(0), NumberRange.new(0)

	local H, C = {}, {}
	H.refF = function(f)
		local n = os.clock()
		if not f and n - st.lf < 3 then return end
		st.lf = n
		for nm, k in pairs(FK) do F[k] = W2:FindFirstChild(nm) end
	end
	H.refF(true)
	H.top = function(c)
		return not c or c == W2 or c == G or c.Parent == G or c:IsA("Camera")
	end
	H.camDet = function(cm)
		if not cm then return false end
		local k1, w = pcall(function() return cm:IsDescendantOf(W2) end)
		if k1 and w then return false end
		local k2, l = pcall(function() return cm:IsDescendantOf(L) end)
		return not (k2 and l)
	end
	H.kw = function(lw, sub, bd)
		if lw == "" then return false end
		local hit = false
		for i = 1, #sub do
			if lw:find(sub[i], 1, true) then hit = true break end
		end
		if not hit then return false end
		if bd ~= false then
			local dl = bd or BAD
			for i = 1, #dl do
				if lw:find(dl[i], 1, true) then return false end
			end
		end
		return true
	end
	H.akw = function(o, lw, sub, md, bd)
		if H.kw(lw, sub, bd) then return true end
		local c, d, lim = o.Parent, 0, md or 4
		while not H.top(c) and d < lim do
			if c == F.m or c == F.b or c == F.c then return false end
			if H.kw(c.Name:lower(), sub, bd) then return true end
			c, d = c.Parent, d + 1
		end
		return false
	end
	H.dims = function(p, isM, spm)
		local s = p.Size
		local x, y, z = math.abs(s.X), math.abs(s.Y), math.abs(s.Z)
		if not isM then
			local m = (spm == nil) and p:FindFirstChildOfClass("SpecialMesh") or (spm or nil)
			if m then
				local sc = m.Scale
				local sx, sy, sz = math.abs(sc.X), math.abs(sc.Y), math.abs(sc.Z)
				if m.MeshType == Enum.MeshType.FileMesh then
					x, y, z = math.max(x, sx), math.max(y, sy), math.max(z, sz)
				else
					x, y, z = x * sx, y * sy, z * sz
				end
			end
		end
		if x > y then x, y = y, x end
		if y > z then y, z = z, y end
		if x > y then x, y = y, x end
		return x, y, z
	end
	H.md = function(p)
		local _, _, z = H.dims(p, p.ClassName == "MeshPart", nil)
		return z
	end
	H.gm = function(m)
		return m == Enum.Material.ForceField or m == Enum.Material.Glass or m == Enum.Material.Neon
	end
	H.hasTex = function(o, c0, spm)
		if c0 == "MeshPart" and o.TextureID ~= "" then return true end
		local m = (spm == nil and c0 ~= "MeshPart") and o:FindFirstChildOfClass("SpecialMesh") or (spm or nil)
		if m and m.TextureId ~= "" then return true end
		return o:FindFirstChildOfClass("Texture") ~= nil or o:FindFirstChildOfClass("Decal") ~= nil or o:FindFirstChildOfClass("SurfaceAppearance") ~= nil
	end
	H.inMap = function(o)
		return F.m ~= nil and o:IsDescendantOf(F.m) and not (F.w and o:IsDescendantOf(F.w))
	end
	H.mDomFast = function(o, lw, isN)
		local p = o.Parent
		if not p or p == F.m then return false end
		local hit = H.kw(lw, KW.domS, false) or (p ~= W2 and H.kw(p.Name:lower(), KW.domS, false))
		if not hit then
			if not isN then return false end
			if not H.kw(lw, KW.dom) and not H.kw(p.Name:lower(), KW.dom) then return false end
		end
		local gp = p.Parent
		if gp and gp ~= F.m and gp ~= W2 and H.kw(gp.Name:lower(), KW.mSafe) then return false end
		if H.kw(lw, KW.mSafe) or H.kw(p.Name:lower(), KW.mSafe) then return false end
		return true
	end
	H.mDomP = function(p, lw)
		if p.CanCollide then return false end
		if not H.mDomFast(p, lw, false) then return false end
		local m = p:FindFirstAncestorOfClass("Model")
		if m and m:FindFirstChildOfClass("Humanoid") then return false end
		if H.akw(p, lw, KW.domS, 6, false) then return true end
		local md = H.md(p)
		return md >= 32 and md <= 750 and (H.gm(p.Material) or p.Transparency >= .12 or H.hasTex(p, p.ClassName, nil))
	end
	H.mDom = function(o, isN)
		local c0 = o.ClassName
		if PM[c0] then
			if o.CanCollide then return false end
			local lw = o.Name:lower()
			return H.mDomP(o, lw)
		end
		local lw = o.Name:lower()
		if c0 == "Model" or c0 == "Folder" then
			return H.mDomFast(o, lw, isN) and o:FindFirstChildOfClass("Humanoid") == nil
		end
		local p = o.Parent
		if p and PM[p.ClassName] then return not p.CanCollide and H.mDomP(p, p.Name:lower()) end
		return H.mDomFast(o, lw, false)
	end
	H.isEnv = function(o, isN)
		if F.w and o:IsDescendantOf(F.w) then return false end
		if (F.b and o:IsDescendantOf(F.b)) or (F.c and o:IsDescendantOf(F.c)) then return true end
		if F.m and o:IsDescendantOf(F.m) then
			if not isN then return true end
			return not H.mDom(o, true)
		end
		return false
	end
	H.inVx = function(o)
		if F.w and o:IsDescendantOf(F.w) then return true end
		local cm = W2.CurrentCamera
		if cm and o:IsDescendantOf(cm) then return true end
		local c, d = o.Parent, 0
		while not H.top(c) and d < 5 do
			if c == F.m or c == F.b or c == F.c then return false end
			if c:IsA("Model") and c:FindFirstChildOfClass("Humanoid") then return false end
			if H.kw(c.Name:lower(), KW.vfx) then return true end
			c, d = c.Parent, d + 1
		end
		return false
	end
	H.isHaki = function(hl)
		local nl = hl.Name:lower()
		if nl:find("haki", 1, true) or nl:find("instinct", 1, true) or nl:find("observ", 1, true) or nl:find("ken", 1, true) then return true end
		local t = hl.Adornee or hl.Parent
		if not t or t == W2.CurrentCamera then return true end
		local m = t:IsA("Model") and t or t:FindFirstAncestorOfClass("Model")
		if m and (m:FindFirstChildOfClass("Humanoid") or P:GetPlayerFromCharacter(m)) then return true end
		if (F.cr and t:IsDescendantOf(F.cr)) or (F.e and t:IsDescendantOf(F.e)) or (F.n and t:IsDescendantOf(F.n)) or (F.s and t:IsDescendantOf(F.s)) then
			local tl = t.Name:lower()
			return not H.kw(tl, KW.dom) and not H.kw(tl, KW.blk)
		end
		return false
	end
	H.isG = function(c) return c and c.G >= .42 and c.G > c.R * 1.25 and c.G > c.B * 1.15 end
	H.isGC = function(c) return c and c.G >= .45 and c.B >= .45 and c.G > c.R * 1.6 and c.B > c.R * 1.6 end
	H.isF = function(c) return c and c.R >= .48 and c.R >= c.G * 1.02 and c.R > c.B * 1.32 end
	H.sCol = function(q)
		local s, c = pcall(function()
			local kp = q and q.Keypoints
			if not kp or #kp == 0 then return nil end
			for i = 1, #kp do
				local v = kp[i].Value
				if H.isG(v) or H.isGC(v) then return v end
			end
			return kp[1].Value
		end)
		return s and c or nil
	end
	H.inD = function() return not st.ct and (st.dr or os.clock() - st.dT <= 5) end
	H.inG = function() return st.gt or os.clock() - st.gT <= 4 end
	H.skl = function(o, lw)
		if H.inD() then return false end
		local c, d = o, 0
		while not H.top(c) and d < 4 do
			local l = c == o and lw or c.Name:lower()
			if l:find("skull", 1, true) then return true end
			c, d = c.Parent, d + 1
		end
		return false
	end
	H.cGtr = function(o, lw, k)
		return H.akw(o, lw, KW.gtr, 5) or H.skl(o, lw) or (k ~= nil and (H.isG(k) or (H.inG() and k.G >= .4 and k.G > k.R * 1.2 and k.G >= k.B * .82)))
	end
	H.gtr = function(o, lw, c0)
		if H.akw(o, lw, KW.dom, 6) then return false end
		if H.akw(o, lw, KW.gtr, 5) then return true end
		if H.akw(o, lw, KW.dExp, 5) or H.akw(o, lw, { "dragon" }, 5) then return false end
		if H.skl(o, lw) then return true end
		local k = PM[c0] and o.Color or ((c0 == "Beam" or c0 == "Trail") and H.sCol(o.Color))
		if not k then return false end
		if PM[c0] and o.Material == Enum.Material.ForceField and not H.isG(k) then return false end
		return H.cGtr(o, lw, k) or H.isGC(k)
	end
	H.prot = function(o)
		if not o or not o.Parent or o:IsA("Terrain") or o:IsA("SpawnLocation") or o:IsA("Seat") or o:IsA("VehicleSeat") or o == pa.a0 or o == pa.a1 or o == pa.tr then return true end
		if not F.m then H.refF(false) end
		if H.isEnv(o, false) then return true end
		local l = o.Name:lower()
		if o.Parent == W2 and (l == "baseplate" or l == "water" or l == "sea") then return true end
		if o:FindFirstAncestorOfClass("Tool") or o:FindFirstAncestorOfClass("Accessory") then return true end
		local c, d = o.Parent, 0
		while not H.top(c) and d < 2 do
			local n = c.Name:lower()
			if n:find("fruit", 1, true) and not (n:find("fx", 1, true) or n:find("effect", 1, true) or n:find("vfx", 1, true)) then return true end
			c, d = c.Parent, d + 1
		end
		local vx = H.inVx(o)
		if F.cr and o:IsDescendantOf(F.cr) and not vx then return true end
		if ((F.e and o:IsDescendantOf(F.e)) or (F.n and o:IsDescendantOf(F.n)) or (F.s and o:IsDescendantOf(F.s))) and not vx and not H.kw(l, KW.blk) and not H.kw(l, KW.dom) then return true end
		if not vx then
			local m = o:FindFirstAncestorOfClass("Model")
			if m and m:FindFirstChildOfClass("Humanoid") and not H.kw(l, KW.dom) and (BODY[o.Name] or not H.kw(l, KW.blk)) then return true end
		end
		return false
	end
	H.canDel = function(p)
		if not S.DestroyVFX or not p or not p.Parent or H.prot(p) or hd[p] then return false end
		if F.cr and p:IsDescendantOf(F.cr) then return false end
		local cm = W2.CurrentCamera
		if cm and p:IsDescendantOf(cm) then return false end
		if (F.e and p:IsDescendantOf(F.e)) or (F.n and p:IsDescendantOf(F.n)) or (F.s and p:IsDescendantOf(F.s)) then return false end
		if not (F.w and p:IsDescendantOf(F.w)) then return false end
		for _, ch in ipairs(p:GetChildren()) do if PHYS[ch.ClassName] then return false end end
		if H.akw(p, p.Name:lower(), KW.ctrl) then return false end
		return true
	end
	H.nDH = function(o)
		return H.kw(o.Name:lower(), KW.dHd, dHdBad) or (o.Parent and not H.top(o.Parent) and o.Parent ~= F.w and H.kw(o.Parent.Name:lower(), KW.dHd, dHdBad)) or false
	end
	H.killFX = function(o)
		local c0 = o.ClassName
		if c0 == "ParticleEmitter" then
			o.Enabled, o.Rate, o.Transparency, o.Size, o.Lifetime = false, 0, SQ1, SQ0, RG0
			pcall(function() o:Clear() end)
		elseif c0 == "Explosion" then
			o.Visible = false
		elseif FM[c0] then
			o.Enabled = false
		end
	end
	H.softFX = function(o)
		local c0 = o.ClassName
		if c0 == "ParticleEmitter" then
			-- Khong ep LightEmission = 0 vi texture additive nen den se bien thanh o vuong den (vd: Skull Guitar X)
			if o.Rate > 10 then o.Rate = 10 end
		elseif c0 == "Smoke" or c0 == "PointLight" or c0 == "SpotLight" or c0 == "SurfaceLight" then
			o.Enabled = false
		end
	end
	H.inLOrCam = function(o)
		return o:IsDescendantOf(L) or (W2.CurrentCamera ~= nil and o:IsDescendantOf(W2.CurrentCamera))
	end

	C.clrL = function(o)
		local t = atn[o]
		if t then
			atn[o] = nil
			for i = 1, #t do pcall(function() t[i]:Disconnect() end) end
		end
	end
	C.lockL = function(o, c0)
		if c0 == "Atmosphere" then
			if S.On and S.Env then o.Density, o.Haze, o.Glare = 0, 0, 0 end
			if atn[o] or not st.a or not o:IsDescendantOf(L) then return end
			local function cl()
				if st.a and S.On and S.Env then
					if o.Density ~= 0 then o.Density = 0 end
					if o.Haze ~= 0 then o.Haze = 0 end
					if o.Glare ~= 0 then o.Glare = 0 end
				end
			end
			atn[o] = {
				o:GetPropertyChangedSignal("Density"):Connect(cl),
				o:GetPropertyChangedSignal("Haze"):Connect(cl),
				o:GetPropertyChangedSignal("Glare"):Connect(cl),
				o.AncestryChanged:Connect(function() if not o:IsDescendantOf(L) then C.clrL(o) end end)
			}
		elseif PFX[c0] then
			if S.On and S.Env then o.Enabled = false end
			if atn[o] or not st.a or not H.inLOrCam(o) then return end
			atn[o] = {
				o:GetPropertyChangedSignal("Enabled"):Connect(function()
					if st.a and S.On and S.Env and o.Enabled then o.Enabled = false end
				end),
				o.AncestryChanged:Connect(function() if not H.inLOrCam(o) then C.clrL(o) end end)
			}
		end
	end

	C.killP = function()
		for _, k in ipairs({ "tr", "a0", "a1" }) do
			local x = pa[k]
			pa[k] = nil
			if x then pcall(function() x:Destroy() end) end
		end
		pa.hrp, pa.last = nil, nil
	end
	C.styP = function()
		if pa.a0 and pa.a0.Parent then pa.a0.Position = Vector3.new(0, .11, 0) end
		if pa.a1 and pa.a1.Parent then pa.a1.Position = Vector3.new(0, -.11, 0) end
		if pa.tr and pa.tr.Parent then
			pa.tr.Lifetime, pa.tr.Color, pa.tr.Transparency, pa.tr.WidthScale, pa.tr.LightEmission, pa.tr.LightInfluence, pa.tr.Texture = .45, ColorSequence.new(C3(0, 220, 255)), NS({ NSK(0, .15), NSK(1, 1) }), NS(1), 0, 0, ""
		end
	end
	C.syncT = function(ch, rem)
		local t = ch and ch:FindFirstChildOfClass("Tool")
		local ct, gt, dr = false, false, false
		if t then
			local n = t.Name:lower()
			ct = n:find("control", 1, true) ~= nil
			gt = n:find("guitar", 1, true) ~= nil or (n:find("skull", 1, true) ~= nil and not n:find("dragon", 1, true))
			dr = n:find("talon", 1, true) ~= nil or (n:find("dragon", 1, true) ~= nil and (n:find("breath", 1, true) ~= nil or n:find("claw", 1, true) ~= nil))
		end
		if st.dr and not dr then st.dT = os.clock() end
		if st.gt and not gt then st.gT = os.clock() end
		if rem and rem:IsA("Tool") then
			local rn = rem.Name:lower()
			if rn:find("talon", 1, true) or rn:find("dragon", 1, true) then st.dT = os.clock() end
			if rn:find("guitar", 1, true) or (rn:find("skull", 1, true) and not rn:find("dragon", 1, true)) then st.gT = os.clock() end
		end
		st.ct, st.gt, st.dr = ct, gt, dr
		if dr then st.dT = os.clock() end
		if gt then st.gT = os.clock() end
		if ct then st.dT = 0 end
	end
	C.bindC = function(ch)
		st.bsq = st.bsq + 1
		local sq = st.bsq
		for _, c in ipairs(ccn) do pcall(function() c:Disconnect() end) end
		ccn = {}
		C.killP()
		if not st.a or not ch then C.syncT(nil) return end
		C.syncT(ch)
		ccn[#ccn + 1] = ch.ChildAdded:Connect(function(x) if st.a and x:IsA("Tool") then C.syncT(ch) end end)
		ccn[#ccn + 1] = ch.ChildRemoved:Connect(function(x) if st.a and x:IsA("Tool") then C.syncT(ch, x) end end)
		task.spawn(function()
			local hrp = ch:FindFirstChild("HumanoidRootPart") or ch:WaitForChild("HumanoidRootPart", 5)
			if not st.a or sq ~= st.bsq or not hrp or not hrp.Parent then return end
			for _, n in ipairs({ "_CLPathAtt0", "_CLPathAtt1", "_CLPathTrail" }) do
				local o = hrp:FindFirstChild(n)
				if o then o:Destroy() end
			end
			local a0, a1, tr = IN("Attachment"), IN("Attachment"), IN("Trail")
			a0.Name, a1.Name, tr.Name = "_CLPathAtt0", "_CLPathAtt1", "_CLPathTrail"
			a0.Parent, a1.Parent = hrp, hrp
			tr.Attachment0, tr.Attachment1, tr.FaceCamera, tr.MinLength, tr.Enabled, tr.Parent = a0, a1, true, .05, false, hrp
			pa.a0, pa.a1, pa.tr, pa.hrp, pa.last = a0, a1, tr, hrp, hrp.Position
			C.styP()
		end)
	end

	C.wipeD = function(p)
		if p.ClassName == "MeshPart" and p.TextureID ~= "" then p.TextureID = "" end
		for _, d in ipairs(p:GetDescendants()) do
			local c0 = d.ClassName
			if DM[c0] then
				d.Transparency = 1
			elseif c0 == "SpecialMesh" then
				if d.TextureId ~= "" then d.TextureId = "" end
			elseif c0 == "MeshPart" then
				if d.TextureID ~= "" then d.TextureID = "" end
			elseif FM[c0] then
				H.killFX(d)
			elseif GM[c0] or c0 == "Beam" or c0 == "Trail" or (c0 == "Highlight" and not H.isHaki(d)) then
				d.Enabled = false
			end
		end
	end
	C.wipeP = function(p, isN, canDel, isDom)
		if not p or not p.Parent or (not isDom and H.prot(p)) then return end
		st.cl = st.cl + 1
		wt[p] = nil
		if isN and canDel and H.canDel(p) then
			task.defer(function() if H.canDel(p) then pcall(function() p:Destroy() end) end end)
			return
		end
		p.Material, p.CastShadow, p.Transparency = Enum.Material.SmoothPlastic, false, 1
		pcall(function() p.LocalTransparencyModifier = 1 end)
		C.wipeD(p)
	end
	C.keepHd = function(p)
		if not hd[p] then hd[p] = true st.hd = st.hd + 1 end
		wt[p], dm[p] = nil, nil
		p.Material, p.CastShadow, p.Reflectance = Enum.Material.SmoothPlastic, false, 0
		if p.Transparency < .95 then p.Transparency = 0 end
		pcall(function() p.LocalTransparencyModifier = 0 end)
		for _, d in ipairs(p:GetDescendants()) do
			local c0 = d.ClassName
			if FM[c0] then H.killFX(d)
			elseif GM[c0] or c0 == "Beam" or c0 == "Trail" or (c0 == "Highlight" and not H.isHaki(d)) then d.Enabled = false end
		end
	end
	C.clsDrg = function(o, lw, c0, vx, gt, spm, late)
		if not S.DragonX or gt or H.akw(o, lw, KW.domS, 6, false) or H.akw(o, lw, KW.dom, 6) or H.akw(o, lw, { "dragonheart", "dragonstorm" }) then return end
		local dw, ex = H.inD(), H.akw(o, lw, KW.dExp)
		local hd0 = ex or H.akw(o, lw, { "dragon" })
		if not (ex or hd0 or (dw and vx)) then return end
		local isM, fr, nh = c0 == "MeshPart", H.isF(o.Color), H.nDH(o)
		local i3 = isM or c0 == "UnionOperation" or (spm and (spm.MeshType == Enum.MeshType.FileMesh or spm.MeshType == Enum.MeshType.Head))
		if not (ex or (hd0 and (dw or fr or i3)) or (dw and vx and (fr or nh))) then return end
		local d1, _, d3 = H.dims(o, isM, spm or false)
		if H.kw(lw, KW.dEx) then return "Ex" end
		if nh then return (d3 > 160 or (not i3 and not H.kw(lw, KW.dHd, dHdBad) and d3 >= 10)) and "Ex" or "Hd" end
		if not i3 then
			if c0 == "Part" and not late then return "Wt" end
			return "Ex"
		end
		if d3 > 160 or (d3 >= 2 and d1 / d3 < .02) then return "Ex" end
		return "Hd"
	end
	C.isDom = function(o, lw, vx, gt, md, c0, spm, d1)
		if hd[o] or H.nDH(o) or (S.DragonX and H.akw(o, lw, KW.dExp)) then return false end
		if lw:find("skinnedcylinder", 1, true) or lw == "boltpart" or (lw == "4" and F.w ~= nil and o.Parent == F.w) then return false end
		if (H.akw(o, lw, KW.domS, 6, false) or H.akw(o, lw, KW.dom, 6)) and (not o.CanCollide or vx or o.Transparency > 0) then return true end
		if not d1 then d1 = H.dims(o, c0 == "MeshPart", spm) end
		-- Chi bat vom sieu lon kieu Control Z (>= 180 stud, dang cau), khong bao gio xoa nham Kitsune/sung/kiem/trai
		return (not o.CanCollide) and (not gt) and md >= 180 and d1 >= 100 and H.gm(o.Material)
	end
	C.lockD = function(p, forceHide)
		if atn[p] or not st.a or not p.Parent then return end
		local keep = (not forceHide and S.KeepDome)
		local rCol = C3(0, 75, 220)
		local function cl()
			if not st.a or not S.On then return end
			local tg = (not forceHide and S.KeepDome) and S.DomeTr or 1
			if p.Transparency < tg then p.Transparency = tg end
		end
		local function clL()
			if not st.a or not S.On then return end
			local k = (not forceHide and S.KeepDome)
			-- Khong chong LocalTransparencyModifier len Transparency tren MainSphere1
			if k then
				pcall(function() if p.LocalTransparencyModifier ~= 0 then p.LocalTransparencyModifier = 0 end end)
			else
				pcall(function() if p.LocalTransparencyModifier < 1 then p.LocalTransparencyModifier = 1 end end)
			end
		end
		local ls = {
			p:GetPropertyChangedSignal("Transparency"):Connect(cl),
			p:GetPropertyChangedSignal("LocalTransparencyModifier"):Connect(clL),
			p.AncestryChanged:Connect(function() if not p:IsDescendantOf(W2) then C.clrL(p) end end)
		}
		if keep then
			ls[#ls + 1] = p:GetPropertyChangedSignal("Material"):Connect(function()
				if st.a and S.On and S.KeepDome and p.Material ~= Enum.Material.SmoothPlastic then p.Material = Enum.Material.SmoothPlastic end
			end)
			ls[#ls + 1] = p:GetPropertyChangedSignal("Color"):Connect(function()
				if st.a and S.On and S.KeepDome and p.Color ~= rCol then p.Color = rCol end
			end)
		end
		atn[p] = ls
	end
	C.doDom = function(p, isN)
		local lw = p.Name:lower()
		local isRing = (lw == "mainsphere1")
		if dm[p] == nil then dm[p] = p.Transparency end
		-- Chi giu lai 1 vong xanh (MainSphere1), an sach Hex Bubble / MainSphere2-4 / hieu ung mo vong
		if not S.KeepDome or not isRing then
			C.wipeP(p, isN, true, true)
			C.lockD(p, true)
			return
		end
		st.cl = st.cl + 1
		wt[p] = nil
		p.Material, p.CastShadow, p.Reflectance = Enum.Material.SmoothPlastic, false, 0
		p.Color = C3(0, 75, 220)
		p.Transparency = S.DomeTr
		pcall(function() p.LocalTransparencyModifier = 0 end)
		C.wipeD(p)
		C.lockD(p, false)
	end
	C.appE = function()
		pcall(function()
			if S.On and S.Env then
				L.GlobalShadows = false
				L.FogStart, L.FogEnd = 1e5, 1e5
				L.ExposureCompensation = 0
			else
				L.GlobalShadows, L.FogStart, L.FogEnd, L.ExposureCompensation = oL.gs, oL.fs, oL.fe, oL.ec
			end
		end)
		for _, o in ipairs(L:GetChildren()) do
			local c0 = o.ClassName
			if PFX[c0] or c0 == "Atmosphere" then C.lockL(o, c0) end
		end
		local cm = W2.CurrentCamera
		if cm then
			for _, o in ipairs(cm:GetChildren()) do
				local c0 = o.ClassName
				if PFX[c0] then C.lockL(o, c0) end
			end
		end
		if typeof(setfpscap) == "function" then
			local cap = S.On and (tonumber(S.FPSCap) or (S.FPS60 and 60 or 0)) or 0
			pcall(setfpscap, cap)
		end
	end
	C.appFPS = function(cap, notify)
		S.FPSCap = cap
		S.FPS60 = (cap == 60)
		if typeof(setfpscap) == "function" then
			local okF = pcall(setfpscap, S.On and cap or 0)
			if notify then
				note(S.Title, okF and ("FPS: " .. (cap == 0 and "MAX (Mo khoa)" or (cap .. " FPS"))) or "Executor khong ho tro setfpscap")
			end
		elseif notify then
			note(S.Title, "Executor nay khong ho tro khoa/mo FPS!")
		end
	end

	C.qDef = function(o)
		if not st.a then return end
		dq[#dq + 1] = o
		if not st.dp then
			st.dp = true
			task.defer(function()
				st.dp = false
				if not st.a then dq = {} return end
				local n = #dq
				for i = 1, n do
					local x = dq[i]
					dq[i] = nil
					if x and x.Parent then pcall(C.proc, x, true, true) end
				end
			end)
		end
	end

	local smF = W2:FindFirstChild("_CLSmoke")
	if smF then pcall(function() smF:Destroy() end) smF = nil end
	local smCS, smTS, smSS, smLR = ColorSequence.new(C3(215, 220, 228)), NS({ NSK(0, .52), NSK(1, 1) }), NS({ NSK(0, 2.6), NSK(1, 5.2) }), NumberRange.new(.45, .7)
	C.puff = function(pos)
		if not st.a or not S.On or not S.Smoke or not pos then return end
		local nw = os.clock()
		if nw - st.smT < .14 then return end
		st.smT = nw
		if not smF or not smF.Parent then
			smF = IN("Folder")
			smF.Name = "_CLSmoke"
			smF.Parent = W2
		end
		pcall(function()
			local pt = IN("Part")
			pt.Name = "_CLP"
			pt.Anchored, pt.CanCollide, pt.CanTouch, pt.CanQuery, pt.CastShadow, pt.Transparency = true, false, false, false, false, 1
			pt.Size = Vector3.new(.2, .2, .2)
			pt.Position = pos
			pt.Parent = smF
			local pe = IN("ParticleEmitter")
			pe.Name = "_CLPE"
			pe.Rate, pe.LightEmission, pe.LightInfluence = 0, 0, 0
			pe.Color, pe.Transparency, pe.Size, pe.Lifetime = smCS, smTS, smSS, smLR
			pe.Speed = NumberRange.new(1, 3)
			pe.SpreadAngle = Vector2.new(180, 180)
			pe.Parent = pt
			pe:Emit(2)
			task.delay(.85, function() if pt and pt.Parent then pcall(function() pt:Destroy() end) end end)
		end)
	end

	C.proc = function(o, isN, late)
		if not st.a or not S.On or not o or not o.Parent or o == pa.tr then return false end
		if smF and (o == smF or o:IsDescendantOf(smF)) then return false end
		local c0 = o.ClassName
		if c0 == "Model" or c0 == "Folder" then
			if isN and not ms[o] and H.kw(o.Name:lower(), KW.domS, false) and o:FindFirstChildOfClass("Humanoid") == nil then
				ms[o] = true
				task.defer(function()
					if not st.a or not S.On or not o.Parent then return end
					local ls = o:GetDescendants()
					for i = 1, #ls do
						if not st.a then return end
						pcall(C.proc, ls[i], true, true)
						if i % 60 == 0 then task.wait() end
					end
				end)
			end
			return false
		end
		if SKIP[c0] then return false end
		if PFX[c0] or c0 == "Atmosphere" then C.lockL(o, c0) return false end
		local inW = F.w and o:IsDescendantOf(F.w)
		if not inW then
			if (F.b and o:IsDescendantOf(F.b)) or (F.c and o:IsDescendantOf(F.c)) then return false end
			if F.m and o:IsDescendantOf(F.m) then
				if not isN or not H.mDom(o, true) then return false end
				if FM[c0] then H.killFX(o)
				elseif c0 == "Highlight" then if not H.isHaki(o) then o.Enabled = false end
				elseif c0 == "Beam" or c0 == "Trail" or GM[c0] then o.Enabled = false
				elseif DM[c0] then o.Transparency = 1
				elseif PM[c0] and not o.CanCollide and not hd[o] then C.doDom(o, isN) end
				return false
			end
		end
		if c0 == "SpecialMesh" or c0 == "SurfaceAppearance" then
			local p = o.Parent
			if p and PM[p.ClassName] and not H.prot(p) then C.proc(p, isN, true) end
			return false
		end
		if S.OnlySmoke then
			if FM[c0] then H.killFX(o) return false end
			if c0 == "Highlight" then
				if isN and not late and not o.Adornee and o.Parent == W2.CurrentCamera then return true end
				if not H.isHaki(o) then o.Enabled = false end
				return false
			end
			if c0 == "Trail" then
				if o ~= pa.tr then o.Enabled = false end
				return false
			end
			if c0 == "Beam" then
				o.Enabled = false
				return false
			end
			if DM[c0] then
				local p = o.Parent
				if p and PM[p.ClassName] and not H.prot(p) then o.Transparency = 1 end
				return false
			end
			if GM[c0] then
				local p = o.Parent
				if p and PM[p.ClassName] and not H.prot(p) then o.Enabled = false end
				return false
			end
			if PM[c0] and not H.prot(o) then
				local lw, vx = o.Name:lower(), inW or H.inVx(o)
				local isD = H.akw(o, lw, KW.domS, 6, false) or H.akw(o, lw, KW.dom, 6) or lw:find("hex", 1, true) ~= nil
				if isD then
					C.doDom(o, isN)
					return false
				end
				if vx or not o.CanCollide then
					if isN and o.Transparency < .95 then C.puff(o.Position) end
					C.wipeP(o, isN, false)
					return false
				end
			end
			return false
		end
		if FM[c0] then
			local lw = o.Name:lower()
			if H.akw(o, lw, KW.domS, 6, false) or H.akw(o, lw, KW.dom, 6) or lw:find("hexbubble", 1, true) or lw:find("hex bubble", 1, true) then
				H.killFX(o)
			else
				H.softFX(o)
			end
			return false
		end
		if c0 == "Highlight" then
			if isN and not late and not o.Adornee and o.Parent == W2.CurrentCamera then return true end
			-- Giu Highlight cua Instinct / Evil Eye Relic / nhan vat (U31)
			if not H.isHaki(o) and (H.akw(o, o.Name:lower(), KW.domS, 6, false) or H.akw(o, o.Name:lower(), KW.dom, 6)) then o.Enabled = false end
			return false
		end
		if c0 == "Trail" then
			if o ~= pa.tr then
				local lw = o.Name:lower()
				if H.akw(o, lw, KW.domS, 6, false) or H.akw(o, lw, KW.dom, 6) then
					o.Enabled = false
				else
					-- Khong ep LightEmission = 0 (tranh dai den tren chieu additive)
					pcall(function() if o.Lifetime > .55 then o.Lifetime = .55 end end)
				end
			end
			return false
		end
		if c0 == "Beam" then
			local lw = o.Name:lower()
			if (S.DragonX and (H.akw(o, lw, KW.dExp) or (H.inD() and H.akw(o, lw, { "dragon" }))))
				or H.akw(o, lw, KW.domS, 6, false) or H.akw(o, lw, KW.dom, 6) then
				o.Enabled = false
				return false
			end
			local a, b = o.Attachment0, o.Attachment1
			if a and b and a.Parent and b.Parent then
				local okD, ln = pcall(function() return (a.WorldPosition - b.WorldPosition).Magnitude end)
				if okD and ln > 160 then o.Enabled = false return false end
			end
			-- Khong ep LightEmission = 0 (tranh tia den tren Skull Guitar X / chieu additive)
			o.Segments = 2
			pcall(function() if o.Brightness > .8 then o.Brightness = .8 end end)
			if o.Width0 > 1.8 then o.Width0 = 1.8 end
			if o.Width1 > 1.8 then o.Width1 = 1.8 end
			return not late
		end
		if DM[c0] then
			local p = o.Parent
			if p and PM[p.ClassName] and not H.prot(p) and not H.nDH(p) then
				if H.akw(o, o.Name:lower(), KW.domS, 6, false) or H.akw(o, o.Name:lower(), KW.dom, 6) then
					o.Transparency = 1
				end
			end
			return false
		end
		if GM[c0] then
			local p = o.Parent
			if p and PM[p.ClassName] and not H.prot(p) and (H.akw(o, o.Name:lower(), KW.domS, 6, false) or H.akw(o, o.Name:lower(), KW.dom, 6)) then o.Enabled = false end
			return false
		end
		if not PM[c0] or hd[o] or H.prot(o) then return false end
		local lw, vx = o.Name:lower(), inW or H.inVx(o)
		local gt = H.gtr(o, lw, c0)
		local spm = c0 ~= "MeshPart" and (o:FindFirstChildOfClass("SpecialMesh") or false) or false
		local dk = C.clsDrg(o, lw, c0, vx, gt, spm, late)
		if dk == "Wt" then return true
		elseif dk == "Hd" then C.keepHd(o) return false
		elseif dk == "Ex" then C.wipeP(o, isN, true) return false end
		local d1, _, md = H.dims(o, c0 == "MeshPart", spm)
		if C.isDom(o, lw, vx, gt, md, c0, spm, d1) then C.doDom(o, isN) return false end
		if S.Blocks and not gt and H.akw(o, lw, KW.blk) then C.wipeP(o, isN, true) return false end
		if o.Transparency >= .95 then return false end
		if S.Trim and ((gt and (vx or not o.CanCollide or H.gm(o.Material))) or (not o.CanCollide and (H.gm(o.Material) or vx or spm ~= false)) or (late and vx)) then
			st.cl = st.cl + 1
			o.Material, o.CastShadow, o.Reflectance = Enum.Material.SmoothPlastic, false, 0
			if spm then
				local vc = spm.VertexColor
				if vc.X > 1 or vc.Y > 1 or vc.Z > 1 then
					spm.VertexColor = Vector3.new(math.min(vc.X, 1), math.min(vc.Y, 1), math.min(vc.Z, 1))
				end
			end
			local tg = gt and (md >= 12 and .45 or .25) or (md >= 12 and .40 or .15)
			if o.Transparency < tg then o.Transparency = tg end
			if vx then wt[o] = os.clock() end
			return false
		end
		if not o.CanCollide and (vx or H.gm(o.Material)) then
			wt[o] = os.clock()
			return not late
		end
		return false
	end

	C.fScan = function()
		st.sid = st.sid + 1
		local id = st.sid
		H.refF(true)
		task.spawn(function()
			C.appE()
			local q, k = {}, 0
			for _, ch in ipairs(W2:GetChildren()) do
				if ch ~= F.m and ch ~= F.b and ch ~= F.c and ch ~= F.cr and ch ~= F.e and ch ~= F.n and ch ~= F.s and ch.ClassName ~= "Terrain" then
					q[#q + 1] = ch
				end
			end
			q[#q + 1] = L
			local cm = W2.CurrentCamera
			if H.camDet(cm) then q[#q + 1] = cm end
			for _, rt in ipairs(q) do
				if not st.a or id ~= st.sid then return end
				if rt ~= L and rt ~= cm then pcall(C.proc, rt, false, true) end
				local ls = rt:GetDescendants()
				for i = 1, #ls do
					if not st.a or id ~= st.sid then return end
					local x = ls[i]
					ls[i] = nil
					if not SKIP[x.ClassName] then
						pcall(C.proc, x, false, true)
						k = k + 1
						if k >= 50 then k = 0 task.wait() end
					end
				end
			end
		end)
	end
	C.onAdd = function(o)
		if not st.a or o == pa.tr then return end
		local s, nd = pcall(C.proc, o, true, false)
		if s and nd then C.qDef(o) end
	end

	local gui, main, statL, fit, clampUI, badge
	C.clean = function()
		if not st.a then return end
		st.a = false
		st.sid, st.bsq = st.sid + 1, st.bsq + 1
		dq = {}
		for _, t in ipairs({ cn, ccn, cmn }) do
			for _, c in ipairs(t) do pcall(function() c:Disconnect() end) end
		end
		for o in pairs(atn) do C.clrL(o) end
		cn, ccn, cmn, atn, F = {}, {}, {}, {}, {}
		C.killP()
		if smF then pcall(function() smF:Destroy() end) smF = nil end
		pcall(function() L.GlobalShadows, L.FogStart, L.FogEnd, L.ExposureCompensation = oL.gs, oL.fs, oL.fe, oL.ec end)
		if gui then pcall(function() gui:Destroy() end) end
		gui = nil
		if typeof(setfpscap) == "function" then pcall(setfpscap, 0) end
		if env._ControlLiteCleanup == C.clean then env._ControlLiteCleanup = nil end
	end
	env._ControlLiteCleanup = C.clean

	do
		local T = { Win = C3(22, 22, 26), Card = C3(32, 33, 39), St = C3(55, 58, 68), Ac = C3(66, 133, 244), Tx = C3(242, 242, 247), Sub = C3(165, 168, 178), Off = C3(58, 60, 68), Red = C3(220, 76, 76) }
		local TI = TweenInfo.new(.12)
		local function cr(p, r) local c = IN("UICorner") c.CornerRadius = UDim.new(0, r) c.Parent = p end
		local function bd(p, cl, th) local s = IN("UIStroke") s.Color, s.Thickness, s.ApplyStrokeMode, s.Parent = cl or T.St, th or 1, Enum.ApplyStrokeMode.Border, p return s end
		local function lbl(par, pos, sz, tx, cl, fn, ts, ax)
			local t = IN("TextLabel")
			t.Position, t.Size, t.BackgroundTransparency, t.Text, t.TextColor3, t.Font, t.TextSize, t.TextXAlignment, t.Parent = pos, sz, 1, tx, cl, fn, ts, ax or Enum.TextXAlignment.Left, par
			return t
		end

		gui = IN("ScreenGui")
		gui.Name, gui.ResetOnSpawn, gui.Enabled, gui.ZIndexBehavior, gui.IgnoreGuiInset, gui.DisplayOrder = "ControlLiteUI", false, true, Enum.ZIndexBehavior.Sibling, true, 999999
		mountGui(gui)
		cn[#cn + 1] = gui:GetPropertyChangedSignal("Enabled"):Connect(function()
			if st.a and not gui.Enabled then pcall(function() gui.Enabled = true end) end
		end)

		local fb = IN("TextButton")
		fb.Size, fb.Position, fb.BackgroundColor3, fb.Text, fb.TextColor3, fb.Font, fb.TextSize, fb.AutoButtonColor, fb.Active, fb.ZIndex, fb.Parent = UO(48, 48), U2(.32, 0, 0, 10), T.Win, "CL", T.Tx, Enum.Font.GothamBold, 14, false, true, 20, gui
		cr(fb, 10)
		local fSt = bd(fb, T.Ac, 1.8)
		local lImg = IN("ImageLabel")
		lImg.Size, lImg.BackgroundTransparency, lImg.ScaleType, lImg.ZIndex, lImg.Visible, lImg.Parent = U2(1, 0, 1, 0), 1, Enum.ScaleType.Crop, 20, false, fb
		cr(lImg, 10)
		local oLbl = lbl(fb, U2(0, 0, 0, 0), U2(1, 0, 1, 0), "OFF", T.Red, Enum.Font.GothamBold, 12, Enum.TextXAlignment.Center)
		oLbl.BackgroundColor3, oLbl.BackgroundTransparency, oLbl.ZIndex, oLbl.Visible = Color3.new(0, 0, 0), .45, 21, false
		cr(oLbl, 10)
		local hasL = false

		main = IN("Frame")
		main.AnchorPoint, main.Position, main.Size, main.BackgroundColor3, main.BorderSizePixel, main.Active, main.ZIndex, main.Parent = V2(.5, .5), U2(.5, 0, .5, 0), UO(330, 270), T.Win, 0, true, 5, gui
		cr(main, 10)
		bd(main, T.St, 1)
		local sc = IN("UIScale")
		sc.Parent = main

		local function clampP(tg, pos)
			local cm = W2.CurrentCamera
			if not cm then return pos end
			local v = cm.ViewportSize
			if v.X < 100 or v.Y < 100 then return pos end
			local s = (tg == main) and sc.Scale or 1
			local as = tg.AbsoluteSize
			local w = (as.X > 10) and as.X or (tg.Size.X.Offset * s)
			local h = (as.Y > 10) and as.Y or (tg.Size.Y.Offset * s)
			local ax, ay = tg.AnchorPoint.X, tg.AnchorPoint.Y
			local sx, ox, sy, oy = pos.X.Scale, pos.X.Offset, pos.Y.Scale, pos.Y.Offset
			local lf = sx * v.X + ox - ax * w
			local tp = sy * v.Y + oy - ay * h
			if tg == main then
				local th = math.max(24, math.floor(34 * s))
				lf = math.clamp(lf, math.min(0, 72 - w), math.max(0, v.X - 72))
				tp = math.clamp(tp, 0, math.max(0, v.Y - th))
			else
				lf = math.clamp(lf, 4, math.max(4, v.X - w - 4))
				tp = math.clamp(tp, 4, math.max(4, v.Y - h - 4))
			end
			return U2(sx, lf + ax * w - sx * v.X, sy, tp + ay * h - sy * v.Y)
		end
		clampUI = function()
			main.Position = clampP(main, main.Position)
			fb.Position = clampP(fb, fb.Position)
		end
		fit = function()
			local cm = W2.CurrentCamera
			local v = cm and cm.ViewportSize
			if not v or v.X < 100 or v.Y < 100 then
				if not st.sc then sc.Scale = .82 end
				return
			end
			st.sc = true
			sc.Scale = math.clamp(math.min((v.X - 24) / 330, (v.Y - 24) / 270), .72, 1)
		end
		badge = function()
			fSt.Color = S.On and T.Ac or T.Red
			if hasL then
				fb.Text = ""
				lImg.Visible = true
				oLbl.Visible = not S.On
			else
				lImg.Visible = false
				oLbl.Visible = false
				fb.Text = S.On and "CL" or "OFF"
				fb.TextColor3 = S.On and T.Tx or T.Red
			end
		end

		local function drag(hd0, tg, tap)
			local dr, mv, act, ds, sp, lt, te = false, false, nil, nil, nil, 0, 0
			local function stop() dr, mv, act = false, false, nil end
			cn[#cn + 1] = hd0.InputBegan:Connect(function(i)
				local ut = i.UserInputType
				if ut ~= Enum.UserInputType.MouseButton1 and ut ~= Enum.UserInputType.Touch then return end
				if ut == Enum.UserInputType.MouseButton1 and os.clock() - te < .25 then return end
				if dr and act and act.UserInputState ~= Enum.UserInputState.End and act.UserInputState ~= Enum.UserInputState.Cancel then return end
				dr, mv, act, ds, sp = true, false, i, i.Position, tg.Position
			end)
			cn[#cn + 1] = UIS.InputChanged:Connect(function(i)
				if not dr or not act then return end
				if not tg.Visible then stop() return end
				if i == act or (act.UserInputType == Enum.UserInputType.MouseButton1 and i.UserInputType == Enum.UserInputType.MouseMovement) then
					local d = i.Position - ds
					if d.Magnitude > 10 then mv = true end
					if mv then tg.Position = clampP(tg, U2(sp.X.Scale, sp.X.Offset + d.X, sp.Y.Scale, sp.Y.Offset + d.Y)) end
				end
			end)
			cn[#cn + 1] = UIS.InputEnded:Connect(function(i)
				if not dr or not act then return end
				if i == act or (act.UserInputType == Enum.UserInputType.MouseButton1 and i.UserInputType == Enum.UserInputType.MouseButton1) then
					if act.UserInputType == Enum.UserInputType.Touch then te = os.clock() end
					local wm, k = mv, i.UserInputState == Enum.UserInputState.Cancel
					stop()
					if not wm and not k and tap and os.clock() - lt >= .22 then lt = os.clock() tap() end
				end
			end)
			pcall(function() cn[#cn + 1] = UIS.WindowFocusReleased:Connect(stop) end)
		end

		fit()
		badge()
		drag(fb, fb, function()
			main.Visible = not main.Visible
			if main.Visible then clampUI() end
		end)

		local top = IN("Frame")
		top.Size, top.BackgroundTransparency, top.Active, top.Parent = U2(1, 0, 0, 34), 1, true, main
		drag(top, main)
		local tIco = IN("ImageLabel")
		tIco.AnchorPoint, tIco.Position, tIco.Size, tIco.BackgroundTransparency, tIco.ScaleType, tIco.Visible, tIco.Parent = V2(0, .5), U2(0, 10, .5, 0), UO(20, 20), 1, Enum.ScaleType.Crop, false, top
		cr(tIco, 5)
		local tiL = lbl(top, U2(0, 12, 0, 0), U2(1, -76, 1, 0), S.Title, T.Tx, Enum.Font.GothamBold, 12)
		local function apLg(a)
			if st.a and a and a ~= "" then
				hasL = true
				lImg.Image, tIco.Image, tIco.Visible = a, a, true
				tiL.Position, tiL.Size = U2(0, 35, 0, 0), U2(1, -99, 1, 0)
				badge()
			end
		end
		task.spawn(function()
			local id = tostring(S.LogoId or "")
			if id ~= "" then apLg(id:match("^%d+$") and ("rbxassetid://" .. id) or id) return end
			local gA = (typeof(getcustomasset) == "function" and getcustomasset) or (typeof(getsynasset) == "function" and getsynasset)
			if not gA then return end
			local f = tostring(S.LogoFile or "")
			if f ~= "" and typeof(isfile) == "function" then
				local o, e = pcall(isfile, f)
				if o and e == true then
					local o2, a = pcall(gA, f)
					if o2 and type(a) == "string" and a ~= "" then apLg(a) return end
				end
			end
			local u = tostring(S.LogoUrl or "")
			if u ~= "" and f ~= "" and typeof(writefile) == "function" then
				local o, d = pcall(function() return G:HttpGet(u) end)
				if st.a and o and type(d) == "string" and #d > 100 and pcall(writefile, f, d) then
					local o2, a = pcall(gA, f)
					if o2 and type(a) == "string" and a ~= "" then apLg(a) end
				end
			end
		end)
		local function topB(tx, r, cb)
			local b = IN("TextButton")
			b.AnchorPoint, b.Position, b.Size, b.BackgroundTransparency, b.Text, b.TextColor3, b.Font, b.TextSize, b.ZIndex, b.Parent = V2(1, .5), U2(1, -r, .5, 0), UO(28, 24), 1, tx, T.Tx, Enum.Font.GothamBold, 13, 8, top
			cn[#cn + 1] = b.Activated:Connect(cb)
		end
		topB("-", 38, function() main.Visible = false clampUI() end)
		topB("X", 8, C.clean)

		statL = lbl(main, U2(0, 12, 0, 32), U2(1, -24, 0, 16), "RAM: -- MB | FPS: -- | Dau X: 0 | Xu ly: 0", T.Sub, Enum.Font.Gotham, 10)
		local sf = IN("ScrollingFrame")
		sf.Position, sf.Size, sf.BackgroundTransparency, sf.BorderSizePixel, sf.ScrollBarThickness, sf.ScrollingDirection, sf.CanvasSize, sf.AutomaticCanvasSize, sf.Parent = U2(0, 10, 0, 52), U2(1, -20, 1, -60), 1, 0, 3, Enum.ScrollingDirection.Y, U2(0, 0, 0, 0), Enum.AutomaticSize.Y, main
		local ly = IN("UIListLayout")
		ly.Padding, ly.SortOrder, ly.Parent = UDim.new(0, 5), Enum.SortOrder.LayoutOrder, sf
		local function tog(o, ti, v, cb)
			local c = IN("Frame")
			c.LayoutOrder, c.Size, c.BackgroundColor3, c.BorderSizePixel, c.Parent = o, U2(1, -4, 0, 30), T.Card, 0, sf
			cr(c, 6)
			lbl(c, U2(0, 10, 0, 0), U2(1, -58, 1, 0), ti, T.Tx, Enum.Font.GothamMedium, 11).ZIndex = 2
			local tr = IN("Frame")
			tr.AnchorPoint, tr.Position, tr.Size, tr.BackgroundColor3, tr.BorderSizePixel, tr.ZIndex, tr.Parent = V2(1, .5), U2(1, -8, .5, 0), UO(36, 18), v and T.Ac or T.Off, 0, 2, c
			cr(tr, 9)
			local kn = IN("Frame")
			kn.AnchorPoint, kn.Position, kn.Size, kn.BackgroundColor3, kn.BorderSizePixel, kn.ZIndex, kn.Parent = V2(0, .5), v and U2(1, -16, .5, 0) or U2(0, 2, .5, 0), UO(14, 14), C3(248, 248, 252), 0, 3, tr
			cr(kn, 7)
			local hit = IN("TextButton")
			hit.Size, hit.BackgroundTransparency, hit.Text, hit.ZIndex, hit.Parent = U2(1, 0, 1, 0), 1, "", 4, c
			cn[#cn + 1] = hit.Activated:Connect(function()
				v = not v
				Tw:Create(tr, TI, { BackgroundColor3 = v and T.Ac or T.Off }):Play()
				Tw:Create(kn, TI, { Position = v and U2(1, -16, .5, 0) or U2(0, 2, .5, 0) }):Play()
				cb(v)
			end)
		end
		local function btn(o, ti, cb)
			local b = IN("TextButton")
			b.LayoutOrder, b.Size, b.BackgroundColor3, b.BorderSizePixel, b.Text, b.TextColor3, b.Font, b.TextSize, b.Parent = o, U2(1, -4, 0, 30), T.Ac, 0, ti, T.Tx, Enum.Font.GothamBold, 11, sf
			cr(b, 6)
			cn[#cn + 1] = b.Activated:Connect(cb)
		end

		tog(1, "Bat tong Fix Lag (v4.4)", S.On, function(v) S.On = v badge() C.appE() if v then C.fScan() end end)
		tog(2, "Giu 1 vong xanh Control Z", S.KeepDome, function(v) S.KeepDome = v if S.On then C.fScan() end end)
		tog(3, "Giu dau Vo Rong X", S.DragonX, function(v) S.DragonX = v if v then C.fScan() end end)
		tog(4, "An het hieu ung chieu", S.OnlySmoke, function(v) S.OnlySmoke = v if S.On then C.fScan() end end)
		tog(5, "Khoi thay the hieu ung", S.Smoke, function(v) S.Smoke = v if not v and smF then pcall(function() smF:Destroy() end) smF = nil end end)
		tog(6, "Duong di chuyen V Control", S.VPath, function(v) S.VPath = v if not v and pa.tr then pa.tr.Enabled = false end end)
		tog(7, "Xoa rac _WorldOrigin (an toan)", S.DestroyVFX, function(v) S.DestroyVFX = v end)
		tog(8, "Xoa suong & bong moi truong", S.Env, function(v) S.Env = v C.appE() end)
		do
			local fc = IN("Frame")
			fc.LayoutOrder, fc.Size, fc.BackgroundColor3, fc.BorderSizePixel, fc.Parent = 9, U2(1, -4, 0, 32), T.Card, 0, sf
			cr(fc, 6)
			lbl(fc, U2(0, 10, 0, 0), U2(0, 86, 1, 0), "Muc FPS", T.Tx, Enum.Font.GothamMedium, 11).ZIndex = 2
			local row = IN("Frame")
			row.AnchorPoint, row.Position, row.Size, row.BackgroundTransparency, row.ZIndex, row.Parent = V2(1, .5), U2(1, -6, .5, 0), UO(196, 22), 1, 2, fc
			local rl = IN("UIListLayout")
			rl.FillDirection, rl.HorizontalAlignment, rl.Padding, rl.SortOrder, rl.Parent = Enum.FillDirection.Horizontal, Enum.HorizontalAlignment.Right, UDim.new(0, 4), Enum.SortOrder.LayoutOrder, row
			local opts, bts = { { "60", 60 }, { "90", 90 }, { "120", 120 }, { "MAX", 0 } }, {}
			local function paintF()
				for i = 1, #opts do
					bts[i].BackgroundColor3 = (S.FPSCap == opts[i][2]) and T.Ac or T.Off
				end
			end
			for i = 1, #opts do
				local o = opts[i]
				local b = IN("TextButton")
				b.LayoutOrder, b.Size, b.BackgroundColor3, b.BorderSizePixel, b.Text, b.TextColor3, b.Font, b.TextSize, b.ZIndex, b.Parent = i, UO(46, 22), T.Off, 0, o[1], T.Tx, Enum.Font.GothamBold, 10, 3, row
				cr(b, 5)
				bts[i] = b
				cn[#cn + 1] = b.Activated:Connect(function()
					C.appFPS(o[2], true)
					paintF()
				end)
			end
			paintF()
		end
		btn(10, "Don RAM & Quet nhe ngay", function() C.fScan() pcall(collectgarbage, "collect") note(S.Title, "Da quet & don bo nho!") end)
	end

	cn[#cn + 1] = W2.ChildAdded:Connect(function(x) if st.a then local k = FK[x.Name] if k then F[k] = x end end end)
	cn[#cn + 1] = W2.ChildRemoved:Connect(function(x) if st.a then local k = FK[x.Name] if k and F[k] == x then F[k] = W2:FindFirstChild(x.Name) end end end)
	cn[#cn + 1] = UIS.InputBegan:Connect(function(i, gp) if st.a and not gp and i.KeyCode == Enum.KeyCode.V and S.VPath then pa.ut = os.clock() + .6 end end)
	if lp.Character then C.bindC(lp.Character) end
	cn[#cn + 1] = lp.CharacterAdded:Connect(function(ch) if st.a then C.bindC(ch) end end)
	cn[#cn + 1] = lp.CharacterRemoving:Connect(function(ch) if st.a and (not lp.Character or lp.Character == ch) then C.bindC(nil) end end)

	local function gVel(h) return h.AssemblyLinearVelocity.Magnitude end
	cn[#cn + 1] = RS.Heartbeat:Connect(function(dt)
		if not st.a then return end
		local tr, hrp = pa.tr, pa.hrp
		if not tr or not tr.Parent or not hrp or not hrp.Parent then return end
		if not S.On or not S.VPath or not st.ct then
			if tr.Enabled then tr.Enabled = false end
			pa.last = hrp.Position
			return
		end
		local p = hrp.Position
		local d = (p - (pa.last or p)).Magnitude
		pa.last = p
		if d >= 55 then tr.Enabled = false pcall(function() tr:Clear() end) return end
		if d >= 6 then
			pa.ut = os.clock() + .6
		else
			local oV, v = pcall(gVel, hrp)
			if math.max(dt > 0 and d / dt or 0, oV and v or 0) >= 75 then pa.ut = os.clock() + .6 end
		end
		tr.Enabled = os.clock() <= pa.ut
	end)
	cn[#cn + 1] = L:GetPropertyChangedSignal("FogEnd"):Connect(function() if st.a and S.On and S.Env and L.FogEnd < 9e4 then L.FogEnd = 1e5 end end)
	cn[#cn + 1] = L:GetPropertyChangedSignal("FogStart"):Connect(function() if st.a and S.On and S.Env and L.FogStart < 9e4 then L.FogStart = 1e5 end end)
	cn[#cn + 1] = L:GetPropertyChangedSignal("GlobalShadows"):Connect(function() if st.a and S.On and S.Env and L.GlobalShadows then L.GlobalShadows = false end end)
	cn[#cn + 1] = L:GetPropertyChangedSignal("ExposureCompensation"):Connect(function() if st.a and S.On and S.Env and L.ExposureCompensation ~= 0 then L.ExposureCompensation = 0 end end)
	cn[#cn + 1] = W2.DescendantAdded:Connect(C.onAdd)
	cn[#cn + 1] = L.DescendantAdded:Connect(function(o) if st.a then pcall(C.proc, o, true, true) end end)

	local function hCam(cm, init)
		for _, c in ipairs(cmn) do pcall(function() c:Disconnect() end) end
		cmn = {}
		if not cm then return end
		fit()
		task.defer(function() if st.a then fit() clampUI() end end)
		cmn[#cmn + 1] = cm:GetPropertyChangedSignal("ViewportSize"):Connect(function()
			if st.a then
				fit()
				task.defer(function() if st.a then fit() clampUI() end end)
			end
		end)
		local dc = nil
		local function syncC(scan)
			if not st.a or W2.CurrentCamera ~= cm then return end
			local det = H.camDet(cm)
			if det and not dc then
				dc = cm.DescendantAdded:Connect(function(o)
					if H.camDet(cm) then C.onAdd(o) end
				end)
				cmn[#cmn + 1] = dc
				if scan and S.On then
					task.spawn(function()
						if not st.a or W2.CurrentCamera ~= cm or not H.camDet(cm) then return end
						local ls = cm:GetDescendants()
						for i = 1, #ls do
							if not st.a or W2.CurrentCamera ~= cm or not H.camDet(cm) then return end
							local x = ls[i]
							ls[i] = nil
							pcall(C.proc, x, false, true)
							if i % 120 == 0 then task.wait() end
						end
					end)
				end
			elseif not det and dc then
				pcall(function() dc:Disconnect() end)
				for i = #cmn, 1, -1 do
					if cmn[i] == dc then table.remove(cmn, i) break end
				end
				dc = nil
			end
		end
		syncC(not init)
		cmn[#cmn + 1] = cm.AncestryChanged:Connect(function() syncC(true) end)
	end
	hCam(W2.CurrentCamera, true)
	cn[#cn + 1] = W2:GetPropertyChangedSignal("CurrentCamera"):Connect(function() if st.a then hCam(W2.CurrentCamera, false) end end)

	local lt = os.clock()
	task.spawn(function()
		local Stats = G:GetService("Stats")
		while st.a do
			task.wait(.2)
			local nw = os.clock()
			if st.a and gui and not gui.Parent then mountGui(gui) end
			if st.a and (nw - lt) >= .8 then
				local fps = math.clamp(math.floor(1 / math.max((nw - lt) / 4, .016) + .5), 1, 240)
				lt = nw
				if main.Visible then
					local okM, mb = pcall(function() return math.floor(Stats:GetTotalMemoryUsageMb()) end)
					statL.Text = "RAM: " .. (okM and (mb .. " MB") or "--") .. " | FPS: " .. fps .. " | Dau X: " .. st.hd .. " | Xu ly: " .. st.cl
				end
			end
			if st.a and S.On then
				local done = 0
				for p, ts in pairs(wt) do
					if not p.Parent or hd[p] or H.prot(p) or (type(ts) == "number" and nw - ts > 8) then
						wt[p] = nil
					else
						local lw, c0 = p.Name:lower(), p.ClassName
						local vx, gt = H.inVx(p), H.gtr(p, lw, c0)
						local d1, _, md = H.dims(p, c0 == "MeshPart", nil)
						if C.isDom(p, lw, vx, gt, md, c0, nil, d1) then
							C.doDom(p, false)
							wt[p] = nil
						elseif S.Trim and gt and p.Transparency < .95 then
							local tg = md >= 12 and .45 or .25
							if p.Transparency < tg then p.Transparency = tg end
						end
					end
					done = done + 1
					if done >= 40 then break end
				end
			end
		end
	end)
	C.appE()
	C.fScan()
	note(S.Title, "OK! v4.4 (U31 Safe + 1 vong xanh Z)")
end)
if not ok then
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", {
			Title = "fix lag control Nhật Tân - LOI",
			Text = tostring(err):sub(1, 120),
			Duration = 12
		})
	end)
end
