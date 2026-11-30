-- Deobfuscated By DevAurora Code - https://discord.gg/9dAFZsxKPc
-- Detected obfuscation: Luraph v15
-- GUI migrated from Niulai to the embedded Keshav Doom Hub library.

local RunService = not game and game.GetService and game:GetService("RunService") or game.ClassName ~= "DataModel" or typeof and typeof(game.Players) ~= "Instance"

if not RunService then
	RunService = not (getmetatable and setmetatable and type and pcall and rawget and rawset)
end

if not RunService then
	local fn = cloneref or function(arg)
		return arg
	end

	while true do
		task.wait()
		if not (game:IsLoaded() and game.Players.LocalPlayer:FindFirstChild("DataLoaded")) then
			continue
		end
		break
	end

	local v = fn(game:GetService("Players"))

	if v.LocalPlayer.PlayerGui:FindFirstChild("Main (minimal)") then
		if not getgenv().Team or getgenv().Team == "" then
			getgenv().Team = "Pirates"
		end

		local container = v.LocalPlayer.PlayerGui["Main (minimal)"]:WaitForChild("ChooseTeam"):WaitForChild("Container")
		local textButton = nil

		if getgenv().Team == "Pirates" then
			textButton = container:WaitForChild("Pirates"):WaitForChild("Frame"):WaitForChild("TextButton")
		elseif getgenv().Team == "Marines" then
			textButton = container:WaitForChild("Marines"):WaitForChild("Frame"):WaitForChild("TextButton")
		end

		if textButton then
			repeat
				task.wait()

				pcall(function()
					firesignal(textButton.Activated)
				end)
			until not v.LocalPlayer.PlayerGui:FindFirstChild("Main (minimal)")
		end
	end

	repeat
		task.wait()
	until v.LocalPlayer.PlayerGui:FindFirstChild("Main")

	if getgenv().QuantumOnyxActive then
		return print("already running")
	end
	getgenv().QuantumOnyxActive = true
	local request_ = nil

	if syn and syn.request then
		request_ = syn.request
	elseif http_request then
		request_ = http_request
	elseif http and http.request then
		request_ = http.request
	else
		request_ = request or httprequest or request_
	end

	local function fn2(arg)
		if not request_ then
			return nil
		end
		return request_(arg)
	end

	local tbl = {
		AutoAttack = true,
		FastSettings = "Fast Attack",
		FastAttackDelay = 0,
		attackmobs = true,
		BringMonster = true,
		BringMonsterRadius = 250,
		MasteryFarm = false,
		HealthMob = 50,
		HopDelay = 10,
		StopHopEliteIfChalice = true,
	}

	local tbl2 = {
		Services = {},
		Player = {},
		Environment = {},
		Remotes = {},
		Modules = {},
		Preload = {},
		Cache = {},
		Runtime = {},
		Performance = {},
		Webhook = {},
	}

	setmetatable(tbl2.Services, { __index = function(arg, arg2)
		local ok, result = pcall(game.GetService, game, arg2)

		if ok and result then
			local v2 = fn(result)
			rawset(arg, arg2, v2)
			return v2
		end

		return nil
	end })

	local v2 = fn(game:GetService("Workspace"))
	local v3 = fn(game:GetService("Players"))
	local v4 = fn(game:GetService("ReplicatedStorage"))
	local v5 = fn(game:GetService("CollectionService"))
	local v6 = fn(game:GetService("RunService"))
	local v7 = fn(game:GetService("Lighting"))
	local v8 = fn(game:GetService("VirtualInputManager"))
	local v9 = fn(game:GetService("HttpService"))
	local v10 = fn(game:GetService("UserInputService"))
	local v11 = fn(game:GetService("LogService"))
	local v12 = fn(game:GetService("ScriptContext"))
	local v13 = fn(game:GetService("StarterGui"))
	local v14 = fn(game:GetService("Stats"))
	local v15 = fn(game:GetService("TeleportService"))
	local v16 = fn(game:GetService("GuiService"))
	local v17 = fn(game:GetService("VirtualUser"))
	tbl2.Services.Workspace = v2
	tbl2.Services.Players = v3
	tbl2.Services.ReplicatedStorage = v4
	tbl2.Services.CollectionService = v5
	tbl2.Services.RunService = v6
	tbl2.Services.Lighting = v7
	tbl2.Services.VirtualInputManager = v8
	tbl2.Services.HttpService = v9
	tbl2.Services.UserInputService = v10
	tbl2.Services.LogService = v11
	tbl2.Services.ScriptContext = v12
	tbl2.Services.StarterGui = v13
	tbl2.Services.Stats = v14
	tbl2.Services.TeleportService = v15
	tbl2.Services.GuiService = v16
	tbl2.Services.VirtualUser = v17
	local tbl3 = {}
	local tbl4 = {}
	local obj = setmetatable({}, { __mode = "k" })
	local tbl5 = {}
	local obj2 = setmetatable({}, { __mode = "k" })
	local obj3 = setmetatable({}, { __mode = "k" })
	local localPlayer = v3.LocalPlayer
	local v18 = localPlayer
	local character = localPlayer.Character or localPlayer.CharacterAdded:Wait()
	local humanoid = character:WaitForChild("Humanoid", 10)
	local humanoidRootPart = character:WaitForChild("HumanoidRootPart", 10)
	local data = localPlayer:WaitForChild("Data")
	local level = data:WaitForChild("Level")
	local fragments = data:WaitForChild("Fragments")
	local beli = data:WaitForChild("Beli")

	tbl2.Player = {
		LocalPlayer = localPlayer,
		Character = character,
		Humanoid = humanoid,
		HumanoidRootPart = humanoidRootPart,
		Data = data,
		Level = level,
		Fragments = fragments,
		Beli = beli,
		Money = beli,
	}

	localPlayer.CharacterAdded:Connect(function(character2)
		if not character2 then
			return
		end
		character = character2
		humanoid = character2:WaitForChild("Humanoid", 10)
		humanoidRootPart = character2:WaitForChild("HumanoidRootPart", 10)
		tbl2.Player.Character = character2
		tbl2.Player.Humanoid = humanoid
		tbl2.Player.HumanoidRootPart = humanoidRootPart
	end)

	local enemies = v2:WaitForChild("Enemies")
	local seaBeasts = v2:WaitForChild("SeaBeasts")
	local boats = v2:WaitForChild("Boats")
	local map = v2:WaitForChild("Map")
	local worldOrigin = v2:WaitForChild("_WorldOrigin")
	local attribute = v2:GetAttribute("MAP")
	local flag = attribute == "Sea1"
	local flag2 = attribute == "Sea2"
	local flag3 = attribute == "Sea3"

	tbl2.Environment = {
		Workspace = v2,
		Enemies = enemies,
		SeaBeasts = seaBeasts,
		Boats = boats,
		Map = map,
		WorldOrigin = worldOrigin,
		MAPA = attribute,
		Sea_1 = flag,
		Sea_2 = flag2,
		Sea_3 = flag3,
	}

	local remotes = v4:WaitForChild("Remotes")
	local commF = remotes:WaitForChild("CommF_")
	local commE = v4.Remotes.CommE
	local modules = v4:WaitForChild("Modules")
	local net = modules:WaitForChild("Net")
	tbl2.Remotes = { Remotes = remotes, CommF_ = commF, CommE = commE, Modules = modules, Net = net }
	local GuideModule = require(v4:WaitForChild("GuideModule"))
	local GetWaterHeightAtLocation = require(v4.Util.GetWaterHeightAtLocation)
	local DangerDistance = require(v4.DangerDistance)
	local Net = require(game.ReplicatedStorage.Modules.Net)
	local ItemConfig = require(game.ReplicatedStorage.ItemConfig)

	pcall(function()
		local CombatUtil = require(v4:WaitForChild("Modules"):WaitForChild("CombatUtil"))

		if CombatUtil and CombatUtil.CanAttack and hookfunction then
			hookfunction(CombatUtil.CanAttack, function()
				return true
			end)
		end
	end)

	tbl2.Modules = { GuideModule = GuideModule, GetWaterHeight = GetWaterHeightAtLocation, DangerDistance = DangerDistance, Net3 = Net, ItemConfig = ItemConfig }
	local str = "https://api.quantumonyx.cc"
	local str2 = "QnTmOnyX"

	local function fn3(arg, arg2)
		return (arg - ("QnTmOnyX"):byte((arg2 - 1) % #str2 + 1) - arg2) % 32
	end

	local function fn4(arg)
		local str3 = arg:gsub("^%.", ""):gsub("%.$", "")
		local tbl6 = {}
		local n = 0

		for i = 1, #str3 do
			n += 1

			if n % 5 ~= 0 then
				table.insert(tbl6, str3:sub(i, i))
			end
		end

		local str4 = table.concat(tbl6)
		local tbl7 = {}
		local n2 = 1
		local n3 = 1

		while n2 <= #str4 do
			local str5 = str4:sub(n2, n2)
			local str6 = str4:sub(n2 + 1, n2 + 1)
			local n4 = ("kQ9mZ2xW7nR4vB1jY6tF3hD8pL5cG0sA"):find(str5, 1, true) - 1
			local n5 = ("kQ9mZ2xW7nR4vB1jY6tF3hD8pL5cG0sA"):find(str6, 1, true) - 1
			table.insert(tbl7, string.char(fn3(n4, n3) + fn3(n5, n3 + 100) * 32))
			n2 += 2
			n3 += 1
		end

		return table.concat(tbl7)
	end

	local str3 = "https://raw.githubusercontent.com/flazhy/QuantumOnyx/main/"
	local tbl6 = {}
	local tbl7 = {}

	local function fn5(arg, arg2)
		local n = arg2 or 2
		local v19 = arg
		if v19 and tbl7[v19] then
			return tbl7[v19]
		end

		if arg then
			for i = 1, n do
				local ok, result = pcall(function()
					local response = game:HttpGet(str3 .. arg)

					if response and #response > 0 and not response:sub(1, 20):find("404") and not response:find("404: Not Found", 1, true) then
						local chunk = loadstring(response)
						if chunk then
							return chunk()
						end
					end
				end)

				if ok and result ~= nil then
					if v19 then
						tbl7[v19] = result
					end

					return result
				end

				if i < n then
					task.wait(0.3)
				end
			end
		end

		return nil
	end

	local lua = fn5("Util/BloxFruitModule/Preload/Data.lua") or {}
	local lua2 = fn5("Util/BloxFruitModule/Preload/Visuals.lua") or {}
	local lua3 = nil -- Old Niulai loader removed; Keshav is embedded below.
	local materialEnemies = lua.MaterialEnemies
	local quests = lua.QUESTS
	local bossList = lua.BossList
	local itemsToBuy = lua.ItemsToBuy
	local islands = lua.Islands
	local melees = lua.Melees
	local swordData = lua.SwordData

	tbl6.FireInvoke = function(...)
		return commF:InvokeServer(select(2, ...))
	end

	tbl2.Cache = {
		MonCached = obj,
		IslandSent = tbl5,
		DistanceCache = obj2,
		TargetCache = obj3,
		Clean = function()
			for k in pairs(tbl5) do
				if not worldOrigin.Locations:FindFirstChild(k) then
					tbl5[k] = nil
				end
			end
		end,
	}

	local state = {
		CurrentDracoStage = 1,
		DracoSequence = { "Relic1", "EndRelic1", "Relic2", "EndRelic2", "Relic3", "EndRelic3" },
		SwordList = { "Shizu", "Saishi", "Oroshi" },
		ActiveSword = nil,
		JoinTime = os.time(),
		CamLockConn = nil,
		BlueMoonState = "FIND_ISLAND",
	}

	tbl2.State = state

	tbl6.IsReady = function(arg, arg2)
		if not arg2 or not arg2.Parent or not arg2:IsDescendantOf(v2) then
			return false
		end

		if arg2.Parent == boats or arg2:GetAttribute("IsBoat") or arg2.Name:find("Brigade") or arg2.Name:find("Boat") or arg2.Name:find("Ship") then
			local health = arg2:FindFirstChild("Health")

			if health then
				local flag4 = health:IsA("ValueBase") and health.Value <= 0

				if flag4 then
					health = flag4
				else
					health = type(health.Value) == "number" and health.Value <= 0
				end
			end

			if health then
				return false
			end
			local humanoid2 = arg2:FindFirstChildOfClass("Humanoid") or arg2:FindFirstChild("Humanoid")

			if humanoid2 then
				local flag4 = humanoid2:IsA("Humanoid") and humanoid2.Health <= 0

				if flag4 then
					humanoid2 = flag4
				else
					humanoid2 = humanoid2:IsA("ValueBase") and humanoid2.Value <= 0
				end
			end

			if humanoid2 then
				return false
			end

			if arg2:GetAttribute("Dead") == true or arg2:GetAttribute("Sunk") == true then
				return false
			end
			local engine = arg2:FindFirstChild("Engine") or arg2.PrimaryPart or arg2:FindFirstChildWhichIsA("BasePart")
			if not engine or engine.Position.Y < -15 then
				return false
			end
			return true
		end

		if arg2.Parent == seaBeasts then
			local health = arg2:FindFirstChild("Health")
			return health and health.Value > 0
		end
		local humanoid2 = arg2:FindFirstChildOfClass("Humanoid")
		local humanoidRootPart2 = arg2:FindFirstChild("HumanoidRootPart") or arg2.PrimaryPart
		if humanoid2 and humanoid2.Health > 0 and humanoidRootPart2 then
			return true
		end
		return false
	end

	local function fn6()
		if not character then
			return 0
		end
		return DangerDistance(character:GetPivot().Position)
	end

	tbl2.Runtime = {
		StartTime = tick(),
		StartLevel = level and level.Value or 0,
		StartBeli = beli and beli.Value or 0,
		StartFragments = fragments and fragments.Value or 0,
		LastDataLogTick = 0,
		LastErrorTick = {},
		ErrorLogs = {},
		FarmsCompleted = 0,
		ChestsCollected = 0,
		MobsKilled = 0,
		BossesKilled = 0,
		LevelGained = 0,
		BeliGained = 0,
		FragmentsGained = 0,
		ActiveFarm = "None",
	}

	tbl2.Performance = {
		CleanMemory = function()
			pcall(function()
				if collectgarbage then
					collectgarbage("step", 200)
				end

				tbl2.Cache.Clean()
			end)
		end,
		ClearDebris = function()
			pcall(function()
				local v19 = next
				local children, v20 = v2:GetChildren()

				for _, v21 in v19, children, v20 do
					if v21:IsA("Tool") and (not v21.Parent or not v21.Parent:FindFirstChildOfClass("Humanoid")) then
						v21:Destroy()
					elseif v21.Name == "Debris" or v21.Name == "Effect" or v21.Name == "Effects" then
						v21:ClearAllChildren()
					else
						local isBasePart = v21:IsA("BasePart")

						if isBasePart then
							isBasePart = v21.Name:find("Slash") or v21.Name:find("HitEffect") or v21.Name:find("Particle") or v21.Name:find("Explosion")
						end

						if isBasePart then
							v21:Destroy()
						end
					end
				end

				if v2:FindFirstChild("Characters") then
					local v21 = next
					local children2, v22 = v2.Characters:GetChildren()

					for _, v23 in v21, children2, v22 do
						local humanoid2 = v23:FindFirstChildOfClass("Humanoid")

						if humanoid2 and humanoid2.Health <= 0 and v23 ~= v18.Character then
							v23:Destroy()
						end
					end
				end
			end)
		end,
		OptimizeClient = function()
			pcall(function()
				local terrain = v2:FindFirstChildOfClass("Terrain")

				if terrain then
					terrain.WaterWaveSize = 0
					terrain.WaterWaveSpeed = 0
					terrain.WaterReflectance = 0
					terrain.WaterTransparency = 0
				end

				v7.GlobalShadows = false
				v7.FogEnd = 9e9
				settings().Rendering.QualityLevel = 1

				for _, descendant in ipairs(v7:GetDescendants()) do
					if descendant:IsA("BlurEffect") or descendant:IsA("SunRaysEffect") or descendant:IsA("ColorCorrectionEffect") or descendant:IsA("BloomEffect") or descendant:IsA("DepthOfFieldEffect") then
						descendant.Enabled = false
					end
				end
			end)
		end,
		ClearNew = function(arg)
			if arg then
				table.clear(arg)
				return arg
			end
			return {}
		end,
		CreateDictionary = function(arg, arg2)
			local tbl8 = {}
			arg2 = arg2 ~= nil and arg2 or true

			if arg then
				for i = 1, #arg do
					tbl8[arg[i]] = arg2
				end
			end

			return tbl8
		end,
		CreateAutoCache = function(arg)
			local tbl8 = {}

			setmetatable(tbl8, { __index = function(arg2, arg3)
				if arg3 == nil then
					return nil
				end
				local v19 = arg(arg3)
				rawset(arg2, arg3, v19)
				return v19
			end })

			return tbl8
		end,
		FastMode = false,
		SetFastMode = function(fastMode)
			if fastMode == nil then
				fastMode = true
			end

			tbl2.Performance.FastMode = fastMode

			task.spawn(function()
				pcall(function()
					local playerGui = v18 and v18:FindFirstChild("PlayerGui")
					local fastMode2 = playerGui and playerGui:FindFirstChild("Main") and playerGui.Main:FindFirstChild("SettingsMenu") and playerGui.Main.SettingsMenu:FindFirstChild("Content") and playerGui.Main.SettingsMenu.Content:FindFirstChild("ScrollingFrame") and playerGui.Main.SettingsMenu.Content.ScrollingFrame:FindFirstChild("FastMode")

					if fastMode2 and firesignal then
						local firstButton = fastMode and fastMode2:FindFirstChild("FirstButton") or fastMode2:FindFirstChild("SecondButton")

						if firstButton and firstButton:IsA("GuiButton") then
							firesignal(firstButton.Activated)
						end
					end
				end)
			end)

			return tbl2.Performance.FastMode
		end,
	}

	local clearNew = tbl2.Performance.ClearNew

	tbl2.Scheduler = {
		Phase = 1,
		PhaseStart = tick(),
		LastHop = tick(),
		LastRejoin = tick(),
		LastFruitRoll = 0,
		_IsHopping = false,
		_CancelHop = false,
		StopHop = function()
			tbl2.Scheduler._CancelHop = true
			tbl2.Scheduler._IsHopping = false

			if tbl4 then
				for k in pairs(tbl4) do
					tbl4[k] = false
				end
			end

			for _, v19 in ipairs({
				"AutoAfkJoinCastleRaid",
				"AutoAfkJoinFactoryRaid",
				"AutoAfkJoinBossRaid",
				"AutoAfkJoinEliteHunter",
				"AutoAfkJoinFruit",
			}) do
				if tbl then
					tbl[v19] = false
				end

				if tbl6 and tbl6.Toggles and tbl6.Toggles[v19] and tbl6.Toggles[v19].Update then
					pcall(function()
						tbl6.Toggles[v19].Update(false)
					end)
				end
			end

			if tbl6 and tbl6.SendNotify then
				tbl6:SendNotify("AFK Farm", "AFK farm & server hop stopped.", 3)
			end
		end,
		ServerHop = function(arg)
			tbl2.Scheduler._CancelHop = false

			task.spawn(function()
				tbl2.Scheduler._IsHopping = true
				local n = arg or tbl and tonumber(tbl.HopDelay) or 0

				local tbl8 = {
					{
						Text = "Stop Hop",
						Callback = function()
							tbl2.Scheduler.StopHop()
						end,
					},
				}

				if n > 0 then
					if tbl6 and tbl6.SendNotify then
						local min = math.min
						tbl6:SendNotify("Server Hop", string.format("Hopping server in %d seconds...", math.floor(n)), min(math.floor(n), 5), tbl8)
					end

					local n2 = 0
					local exitTo = nil

					while true do
						if n2 < n then
							if not tbl2.Scheduler._CancelHop then
								task.wait(0.2)
								n2 += 0.2
								continue
							end

							break
						else
							exitTo = 1
							break
						end
					end

					if exitTo ~= 1 then
						tbl2.Scheduler._IsHopping = false
						return
					end
				end

				if tbl2.Scheduler._CancelHop then
					tbl2.Scheduler._IsHopping = false
					return
				end
				local flag4 = false

				for i = 1, 100 do
					if not tbl2.Scheduler._CancelHop then
						task.spawn(function()
							if flag4 or tbl2.Scheduler._CancelHop then
								return
							end

							local ok, result = pcall(function()
								return v4.__ServerBrowser:InvokeServer(i)
							end)

							if ok and type(result) == "table" then
								for k, v19 in pairs(result) do
									if not flag4 and not tbl2.Scheduler._CancelHop and type(v19) == "table" and v19.Count and v19.Count < 12 and k ~= game.JobId then
										flag4 = true

										if tbl6 and tbl6.SendNotify then
											tbl6:SendNotify("Hopping", "Server found! Teleporting...", 5, nil, "ServerHop")
										end

										pcall(function()
											if not tbl2.Scheduler._CancelHop then
												v4.__ServerBrowser:InvokeServer("teleport", k)
											end
										end)
									end
								end
							end
						end)

						continue
					end

					break
				end

				tbl2.Scheduler._IsHopping = false
			end)
		end,
		Rejoin = function()
			if tbl6 and tbl6.SendNotify then
				tbl6:SendNotify("Rejoin", "Rejoining current server...", 3)
			end

			pcall(function()
				v4.__ServerBrowser:InvokeServer("teleport", game.JobId)
			end)
		end,
	}

	tbl2.StopAfkFarm = tbl2.Scheduler.StopHop
	tbl6.StopAfkFarm = tbl2.Scheduler.StopHop

	pcall(function()
		v15.TeleportInitFailed:Connect(function(arg, arg2, arg3)
			pcall(function()
				v16:ClearError()
			end)

			if not tbl2.Scheduler._IsHopping and not tbl2.Scheduler._IsJoiningActive then
				if tbl6 and tbl6.SendNotify then
					tbl6:SendNotify("Quantum API", "Teleport failed: " .. tostring(arg3 or "Server full"), 2)
				end
			end
		end)
	end)

	local function joinAPI(arg, arg2)
		pcall(function()
			v16:ClearError()
		end)

		if tbl4[arg] then
			if tbl6 and tbl6.SendNotify then
				tbl6:SendNotify("Quantum API", "Already searching servers for " .. tostring(arg) .. "...", 2)
			end

			return
		end

		local tbl8 = {
			{
				Text = "Stop Hop",
				Callback = function()
					tbl2.Scheduler.StopHop()
				end,
			},
		}

		local str4 = "/api/logs/" .. tostring(arg):lower()
		local now = os.clock()
		local n = tbl3[arg] or 0

		if arg2 and now - n < arg2 then
			local v19 = math.ceil(arg2 - now - n)

			if tbl6 and tbl6.SendNotify then
				tbl6:SendNotify("Cooldown", string.format("Wait %ds before next %s", v19, arg), 2)
			end

			return
		end

		tbl2.Scheduler._CancelHop = false
		tbl2.Scheduler._IsJoiningActive = true
		tbl4[arg] = true
		tbl3[arg] = now

		task.spawn(function()
			local ok, result = pcall(function()
				return fn2({ Url = str .. str4, Method = "GET", Headers = { ["Content-Type"] = "application/json" } })
			end)

			if not ok or not result or result.StatusCode ~= 200 then
				tbl4[arg] = false
				tbl2.Scheduler._IsJoiningActive = false

				if tbl6 and tbl6.SendNotify then
					tbl6:SendNotify("Error", "Failed to fetch " .. arg .. " data", 3)
				end

				return
			end

			if tbl2.Scheduler._CancelHop then
				tbl4[arg] = false
				tbl2.Scheduler._IsJoiningActive = false
				return
			end

			local v19 = v9:JSONDecode(result.Body)[tostring(arg):lower()]

			if not v19 or #v19 == 0 then
				tbl4[arg] = false
				tbl2.Scheduler._IsJoiningActive = false
				if tbl2.Scheduler._CancelHop then
					return
				end

				if tbl6 and tbl6.SendNotify then
					tbl6:SendNotify("Hopping Server", "No recent report found, hopping server...", 3, tbl8, "ServerHop")
				end

				tbl2.Scheduler.ServerHop(0, true)
				return
			end

			local tbl9 = {}

			for i = #v19, 1, -1 do
				local v20 = v19[i]

				if v20.jobId and v20.jobId ~= "" then
					local v21 = fn4(v20.jobId)

					if v21 and v21 ~= "" and v21 ~= game.JobId then
						if not v20.placeId or tostring(v20.placeId) == tostring(game.PlaceId) then
							if not table.find(tbl9, v21) then
								table.insert(tbl9, v21)
							end
						end
					end
				end
			end

			if #tbl9 == 0 then
				tbl4[arg] = false
				tbl2.Scheduler._IsJoiningActive = false
				if tbl2.Scheduler._CancelHop then
					return
				end

				if tbl6 and tbl6.SendNotify then
					tbl6:SendNotify("Hopping Server", "No active server found, hopping server...", 3, tbl8, "ServerHop")
				end

				tbl2.Scheduler.ServerHop(0, true)
				return
			end

			local jobId = game.JobId

			for i, v20 in ipairs(tbl9) do
				if not (game.JobId ~= jobId or tbl2.Scheduler._CancelHop) then
					pcall(function()
						v16:ClearError()
					end)

					if tbl6 and tbl6.SendNotify then
						tbl6:SendNotify("Hopping Server", i == 1 and string.format("Connecting to server (%d/%d)...", i, #tbl9) or string.format("Server full!\nRetrying with server (%d/%d)...", i, #tbl9), 30, tbl8, "ServerHop")
					end

					local flag4 = false
					local flag5 = false
					local v21 = coroutine.running()

					local connection = v15.TeleportInitFailed:Connect(function()
						flag4 = true

						pcall(function()
							v16:ClearError()
						end)

						if not flag5 then
							flag5 = true
							task.spawn(v21)
						end
					end)

					task.spawn(function()
						pcall(function()
							if not tbl2.Scheduler._CancelHop then
								v4.__ServerBrowser:InvokeServer("teleport", v20)
							end
						end)
					end)

					task.delay(6, function()
						if not flag5 then
							flag5 = true
							task.spawn(v21)
						end
					end)

					coroutine.yield()

					pcall(function()
						connection:Disconnect()
					end)

					pcall(function()
						v16:ClearError()
					end)

					if game.JobId ~= jobId or tbl2.Scheduler._CancelHop then
						break
					else
						if flag4 then
							task.wait(0.8)
						end

						continue
					end
				end

				break
			end

			tbl4[arg] = false
			tbl2.Scheduler._IsJoiningActive = false

			if game.JobId == jobId and not tbl2.Scheduler._CancelHop then
				if tbl6 and tbl6.SendNotify then
					tbl6:SendNotify("Hopping Server", "All candidate servers were full. Hopping to random server...", 5, tbl8, "ServerHop")
				end

				tbl2.Scheduler.ServerHop(0, true)
			end
		end)
	end

	tbl6.JoinAPI = joinAPI

	tbl6.JoinAPI = function(arg, arg2, arg3)
		return joinAPI(arg2, arg3)
	end

	local function fn7()
		local tbl8 = {
			ActiveTween = nil,
			ActiveTweenTarget = nil,
			ActiveBoatTween = nil,
			PlayerSpawns = worldOrigin.PlayerSpawns.Pirates,
			Locations = worldOrigin.Locations,
			StopBoatFlag = false,
			StopCurrentTween = nil,
		}

		local n = 0

		local tbl9 = {
			Sea_1 = {
				Vector3.new(-7894.62, 5545.49, -380.25),
				Vector3.new(-4607.82, 872.54, -1667.56),
				Vector3.new(61163.85, 11.76, 1819.78),
				Vector3.new(3876.28, 35.11, -1939.32),
			},
			Sea_2 = {
				Vector3.new(-288.46, 306.13, 598),
				Vector3.new(2284.91, 15.15, 905.48),
				Vector3.new(923.21, 126.98, 32852.83),
				Vector3.new(-6508.56, 89.03, -132.84),
			},
			Sea_3 = {
				Vector3.new(-5058, 314, -3170),
				Vector3.new(-12463, 374, -7550),
				Vector3.new(5670, 1020, -340),
				Vector3.new(28286, 14897, 103),
			},
		}

		local flag4 = false
		local flag5 = false
		local n2 = 0
		local n3 = 5
		local bodyVelocity = nil

		local function fn8(character2)
			character = character2
			humanoid = character2:WaitForChild("Humanoid", 10)
			humanoidRootPart = character2:WaitForChild("HumanoidRootPart", 10)
		end

		local function fn9()
			local v19 = next
			local children, v20 = v18.Character:GetChildren()

			for _, v21 in v19, children, v20 do
				if v21:IsA("BasePart") and v21.CanCollide then
					v21.CanCollide = false
				end
			end
		end

		local function fn10()
			if not humanoidRootPart then
				return
			end

			if not humanoidRootPart:FindFirstChild("PartVelocuty") then
				if bodyVelocity then
					bodyVelocity:Destroy()
				end

				bodyVelocity = Instance.new("BodyVelocity", humanoidRootPart)
				bodyVelocity.Name = "PartVelocuty"
				bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
				bodyVelocity.Velocity = Vector3.zero
				bodyVelocity.P = 1000
			end
		end

		v18.CharacterAdded:Connect(fn8)

		if v18.Character then
			fn8(v18.Character)
		end

		local locations = tbl8.Locations

		local function fn11()
			local v19 = humanoidRootPart
			if not v19 or not v19.Parent then
				return false
			end
			local humanoid2 = v19.Parent:FindFirstChildOfClass("Humanoid")
			return humanoid2 and humanoid2.Parent and humanoid2.Health > 0
		end

		local function fn12(arg)
			local position = arg.Position
			local v19 = next
			local children, v20 = locations:GetChildren()

			for _, v21 in v19, children, v20 do
				if (position - v21.Position).Magnitude <= v21.Mesh.Scale.X then
					return v21
				end
			end

			return { Name = "" }
		end

		local function fn13(arg)
			local position = arg.Position
			local sea1 = flag and tbl9.Sea_1 or flag2 and tbl9.Sea_2 or flag3 and tbl9.Sea_3 or {}
			local huge = math.huge
			local v19 = nil

			for _, v20 in ipairs(sea1) do
				local magnitude = (v20 - position).Magnitude

				if magnitude < huge then
					huge = magnitude
					v19 = v20
				end
			end

			return huge <= (position - humanoidRootPart.Position).Magnitude and v19 or nil
		end

		local function fn14(arg)
			if (humanoidRootPart.Position - arg).Magnitude > 300 then
				tbl6:FireInvoke("requestEntrance", arg)
				task.wait(0.1)
				fn10()
				humanoidRootPart.CFrame = humanoidRootPart.CFrame + Vector3.new(0, 20)
				task.wait(0.5)
			end
		end

		local function fn15(arg)
			local position = arg.Position
			local v19 = next
			local children, v20 = tbl8.PlayerSpawns:GetChildren()

			for _, v21 in v19, children, v20 do
				if (v21.Part.Position - position).Magnitude <= 2500 then
					return v21
				end
			end
		end

		local function fn16(arg)
			local name = fn12(arg).Name
			if name == "" then
				return false
			end

			if name:find("Dimension") or name:find("Cursed") or name:find("Submerged") or name == "Sealed Cavern" or name:lower():find("under") or data.LastSpawnPoint.Value == "SubmergedIsland" then
				return false
			end
			return (arg.Position - humanoidRootPart.Position).Magnitude > 3500
		end

		local function fn17(arg)
			local v19 = fn15(humanoidRootPart)
			local magnitude = (arg.Position - humanoidRootPart.Position).Magnitude
			local position = humanoidRootPart.Position
			local position2 = arg.Position
			local v20 = next
			local children, v21 = tbl8.PlayerSpawns:GetChildren()
			local huge = math.huge
			local v22 = nil

			for _, v23 in v20, children, v21 do
				local position3 = v23.Part.Position
				local magnitude2 = (position3 - position2).Magnitude
				local magnitude3 = (position3 - position).Magnitude

				if magnitude >= 3000 and fn15(v23.Part) ~= v19 and magnitude3 <= 10200 and magnitude2 <= huge then
					huge = magnitude2
					v22 = v23
				end
			end

			return v22
		end

		local function fn18(arg)
			if not fn12(humanoidRootPart).Name:find("Submerged") or fn12(arg).Name:find("Submerged") then
				return
			end
			local v19 = humanoidRootPart

			while true do
				tbl8:topos(CFrame.new(11426, -2155, 9732))
				task.wait(2)
				net:WaitForChild("RF/SubmarineTransportation"):InvokeServer("InitiateTeleport", "Tiki Outpost")
				task.wait(2)
				if not (not fn12(v19).Name:find("Submerged") or not fn11()) then
					continue
				end
				break
			end
		end

		local function fn19(arg)
			while true do
				local v19 = fn17(arg)

				if not v19 then
					break
				else
					for i = 1, 3 do
						tbl6:FireInvoke("SetLastSpawnPoint", v19.Name)
						tbl6:FireInvoke("SetSpawnPoint")
						v18.Character:PivotTo(v19.Part.CFrame)
						local humanoid2 = v18.Character:FindFirstChild("Humanoid")

						if humanoid2 then
							humanoid2.Health = 0
						end
					end

					task.wait(0.1)

					while true do
						task.wait(0.1)
						if not (v18.Character and v18.Character:FindFirstChild("HumanoidRootPart") and v18.Character:FindFirstChild("Humanoid") and v18.Character:FindFirstChild("Humanoid").Health > 0) then
							continue
						end
						break
					end

					if not (not fn16(arg) or not fn17(arg)) then
						continue
					end
					break
				end
			end
		end

		local function fn20(arg)
			local v19 = fn13(arg)

			if v19 and tick() - n2 >= n3 then
				fn14(v19)
				n2 = tick()
				task.wait(1)
			end
		end

		local function fn21(arg)
			if typeof(arg) == "Vector3" then
				return CFrame.new(arg)
			end

			if typeof(arg) == "CFrame" then
				return arg
			end

			if typeof(arg) == "Instance" and arg:IsA("BasePart") then
				return arg.CFrame
			end
		end

		local function fn22(cFrame, arg)
			if flag5 then
				return
			end
			n += 1
			local v19 = n
			flag4 = false
			flag5 = true
			if not humanoidRootPart or not humanoid then
				flag5 = false
				return
			end

			task.spawn(function()
				local cFrame2 = humanoidRootPart.CFrame
				local magnitude = (cFrame.Position - cFrame2.Position).Magnitude
				if magnitude <= 5 then
					flag5 = false
					return
				end
				local now = tick()
				local n4 = 0

				while not (v19 ~= n or flag4) do
					if not humanoid or humanoid.Health <= 0 then
						break
					end

					if not humanoidRootPart or not humanoidRootPart.Parent then
						break
					end
					local now2 = tick()
					local n5 = now2 - now
					n4 += math.max((tonumber(tbl.TweenSpeed) or 250) * (arg or 1), 0.1) * n5
					local n6 = math.clamp(n4 / magnitude, 0, 1)
					humanoidRootPart.CFrame = cFrame2:Lerp(cFrame, n6)
					if n6 >= 1 or (cFrame.Position - humanoidRootPart.Position).Magnitude <= 10 then
						humanoidRootPart.CFrame = cFrame
						break
					end
					task.wait()
					now = now2
				end

				flag5 = false
			end)
		end

		tbl8.StopTween = function()
			flag4 = true
			n += 1
			flag5 = false

			if bodyVelocity then
				pcall(function()
					if bodyVelocity.Parent then
						bodyVelocity:Destroy()
					end
				end)

				bodyVelocity = nil
			end

			if humanoidRootPart then
				local partVelocuty = humanoidRootPart:FindFirstChild("PartVelocuty")

				if partVelocuty then
					partVelocuty:Destroy()
				end
			end
		end

		tbl8.topos = function(arg, arg2, arg3, arg4, arg5)
			if flag5 then
				return
			end

			if not fn11() then
				return
			end
			local v19 = fn21(arg2)
			if not v19 then
				return
			end
			fn18(v19)
			if not fn11() then
				return
			end
			local pos = flag3 and fn12(humanoidRootPart).Name:find("Temple of Time") or fn12(v19).Name:find("Temple of Time")

			if tbl.BypassTP and fn16(v19) and not pos then
				fn19(v19)
				if not fn11() then
					return
				end
			else
				fn20(v19)
			end

			if tbl.ForceAnchoredY and not pos then
				humanoidRootPart.CFrame = CFrame.new(humanoidRootPart.CFrame.X, v19.Y, humanoidRootPart.CFrame.Z)
			end

			fn9()
			fn22(v19, arg5)
			if flag4 then
				arg:StopTween()
				return
			end

			if arg3 then
				fn10()
			elseif not arg4 and humanoidRootPart then
				local partVelocuty = humanoidRootPart:FindFirstChild("PartVelocuty")

				if partVelocuty then
					partVelocuty:Destroy()
				end
			end
		end

		GetAllBoats = function()
			local tbl10 = { "My Boat" }
			local boats2 = v2:FindFirstChild("Boats")

			if boats2 then
				for _, child in ipairs(boats2:GetChildren()) do
					local owner = child:FindFirstChild("Owner")

					if owner and owner.Value then
						local value = owner.Value
						local name = typeof(value) == "Instance" and value.Name or tostring(value)

						if name ~= v18.Name and value ~= v18 and value ~= v18.Character then
							tbl10[#tbl10 + 1] = child.Name .. " [" .. name .. "]"
						end
					end
				end
			end

			return tbl10
		end

		GetSelectedBoat = function()
			local sailTargetBoat = tbl.SailTargetBoat
			local v19 = next
			local children, v20 = v2.Boats:GetChildren()

			for _, v21 in v19, children, v20 do
				local owner = v21:FindFirstChild("Owner")

				if owner then
					if not sailTargetBoat or sailTargetBoat == "My Boat" then
						local name = v18.Name
						if tostring(owner.Value) == name then
							return v21
						end
						continue
					end

					if v21.Name .. " [" .. tostring(owner.Value) .. "]" == sailTargetBoat then
						return v21
					end
				end
			end

			return nil
		end

		tbl8.StopBoatTween = function()
			tbl8.StopBoatFlag = true
			tbl8.ActiveBoatTween = nil
		end

		tbl8.toposboat = function(arg, arg2)
			if tbl8.ActiveBoatTween then
				return
			end
			local v19 = GetSelectedBoat()
			local vehicleSeat = v19 and v19:FindFirstChild("VehicleSeat")
			local cframe = typeof(arg2) == "Vector3" and CFrame.new(arg2) or arg2
			if not (v19 and vehicleSeat and humanoid and humanoid.Sit and cframe) then
				return
			end
			local n4 = tonumber(tbl.BoatPosY) or 31
			local cframe2 = CFrame.new(cframe.X, n4, cframe.Z)
			local cframe3 = CFrame.new(vehicleSeat.CFrame.X, n4, vehicleSeat.CFrame.Z)
			local magnitude = (cframe2.Position - cframe3.Position).Magnitude
			if magnitude <= 25 then
				return
			end
			tbl8.ActiveBoatTween = true
			tbl8.StopBoatFlag = false
			local bodyVelocity2 = Instance.new("BodyVelocity")
			bodyVelocity2.MaxForce = Vector3.new(1e9, 1e9, 1e9)
			bodyVelocity2.Velocity = Vector3.zero
			bodyVelocity2.P = 1e9
			bodyVelocity2.Parent = vehicleSeat

			task.spawn(function()
				local now = tick()
				local n5 = 0

				while not tbl8.StopBoatFlag and humanoid.Health > 0 and humanoid.Sit do
					local now2 = tick()
					local n6 = now2 - now
					local n7 = math.max(tonumber(tbl.SpeedBoat) or 250, 0.1)
					n5 += n7 * n6
					local n8 = math.clamp(n5 / magnitude, 0, 1)
					local v20 = cframe3:Lerp(cframe2, n8)
					bodyVelocity2.Velocity = (v20.Position - vehicleSeat.CFrame.Position).Magnitude > 0.1 and (v20.Position - vehicleSeat.CFrame.Position).Unit * n7
					vehicleSeat.CFrame = v20
					if n8 >= 1 or (cframe2.Position - vehicleSeat.CFrame.Position).Magnitude <= 25 then
						vehicleSeat.CFrame = cframe2
						break
					end
					task.wait()
					now = now2
				end

				if tbl8.StopBoatFlag then
					bodyVelocity2.Velocity = Vector3.zero
					bodyVelocity2:Destroy()
				end

				tbl8.ActiveBoatTween = nil
				tbl8.StopBoatFlag = false
			end)
		end

		return tbl8
	end

	tbl6.TweenManager = fn7()
	local tweenManager = tbl6.TweenManager

	local function fn8(arg)
		local flag4 = not (arg.Team == v18.Team and tostring(arg.Team) == "Marines")

		if flag4 then
			flag4 = not (arg:HasTag("Ally" .. v18.Name) or v18:HasTag("Ally" .. arg.Name))
		end

		return flag4
	end

	local function fn9()
		local obj4 = setmetatable({}, {
			__index = {
				BodyParts = {
					"RightLowerArm",
					"RightUpperArm",
					"LeftLowerArm",
					"LeftUpperArm",
					"RightHand",
					"LeftHand",
				},
				LastCombo = 0,
				ComboTime = 0,
				GunDebounce = 0,
				MaxHits = 2,
				IgnoredTools = {},
				OverheatData = {
					Dragonstorm = { MaxOverheat = 3, Cooldown = 0, TotalOverheat = 0, Distance = 500, Shooting = false },
				},
				ShootsPerTarget = { ["Dual Flintlock"] = 2 },
				ShootStyles = {
					["Skull Guitar"] = "TAP",
					Bazooka = "Position",
					Cannon = "Position",
					Dragonstorm = "Overheat",
				},
				RemoteFruits = { ["Blade-Blade"] = true, ["Gas-Gas"] = true },
				NormalFruits = { ["Light-Light"] = true, ["Ice-Ice"] = true },
			},
		})

		local CombatUtil = require(v4.Modules.CombatUtil)
		local CombatController = require(v4.Controllers.CombatController)
		local validator2 = remotes:WaitForChild("Validator2")
		local reRegisterAttack = net:WaitForChild("RE/RegisterAttack")
		local reShootGunEvent = net:FindFirstChild("RE/ShootGunEvent")
		local RegisterHit = require(v4.Modules.Net):RemoteEvent("RegisterHit", true)

		local ok, result = pcall(function()
			return getupvalue(CombatController.Attack, 9)
		end)

		local function fn10()
			if not result then
				pcall(function()
					result = getupvalue(CombatController.Attack, 9)
				end)
			end

			if not result then
				return 0, 0
			end
			local v19 = getupvalue(result, 15)
			local v20 = getupvalue(result, 13)
			local v21 = getupvalue(result, 16)
			local v22 = getupvalue(result, 17)
			local v23 = getupvalue(result, 14)
			local v24 = getupvalue(result, 18)
			local v25 = getupvalue(result, 19)
			if not v19 or not v20 or not v21 or not v22 or not v23 or not v24 or not v25 then
				return 0, 0
			end
			local n = ((v19 * v23 + v20 * v21) % v22 * v22 + v20 * v23) % v24
			local n2 = math.floor(n / v22)
			local n3 = n - n2 * v22
			local n4 = v25 + 1

			pcall(function()
				setupvalue(result, 15, n2)
				setupvalue(result, 13, n3)
				setupvalue(result, 19, n4)
			end)

			return math.floor(n / v24 * 16777215), n4
		end

		local function fn11()
			pcall(function()
				local equippedWeapon = character:FindFirstChild("EquippedWeapon")
				if not humanoid or not equippedWeapon then
					return
				end
				local movesetAnimCache = CombatUtil:GetMovesetAnimCache(humanoid)
				local weaponName = CombatUtil:GetWeaponName(equippedWeapon)
				local v19 = movesetAnimCache[CombatUtil:GetPureWeaponName(weaponName) .. "-basic" .. math.random(1, #CombatUtil:GetWeaponData(weaponName).Moveset.Basic)]

				if v19 and not tbl.RemoveAnimationFast then
					v19:Play(0, 1, (v19:GetAttribute("SpeedMult") or 1) * 5)
					v19.TimePosition = 0.01
				end
			end)
		end

		local function fn12()
			if humanoidRootPart and humanoidRootPart:FindFirstChild("Buddha") then
				return 10
			end
			return obj4.MaxHits
		end

		local tbl8 = {}

		local function fn13(arg, arg2)
			local tbl9 = {}
			local v19 = obj4.BodyParts[math.random(#obj4.BodyParts)]
			arg2 = arg2 or 50
			local humanoidRootPart2 = humanoidRootPart or v18.Character and (v18.Character:FindFirstChild("HumanoidRootPart") or v18.Character.PrimaryPart)
			if not humanoidRootPart2 then
				return tbl9
			end
			local v20 = fn12()
			local tbl10 = {}

			if tbl.attackmobs then
				local children = enemies:GetChildren()

				for i = 1, #children do
					local v21 = children[i]

					if not v21:GetAttribute("IsBoat") and tbl6:IsReady(v21) then
						local humanoidRootPart3 = v21:FindFirstChild("HumanoidRootPart") or v21.PrimaryPart

						if humanoidRootPart3 then
							local magnitude = (humanoidRootPart3.Position - humanoidRootPart2.Position).Magnitude

							if magnitude <= arg2 then
								local masteryFarm = not arg and tbl.MasteryFarm
								local flag4 = false

								if masteryFarm then
									local humanoid2 = v21:FindFirstChildOfClass("Humanoid")
									humanoid2 = humanoid2 and humanoid2.Health / humanoid2.MaxHealth <= tbl.HealthMob / 100
									local flag5 = false

									if humanoid2 then
										flag4 = true
									else
										flag4 = flag5
									end
								end

								if not flag4 then
									local insert = table.insert
									local tbl11 = {}
									local v22 = v21:FindFirstChild(v19) or humanoidRootPart3
									tbl11[1] = v21
									tbl11[2] = v22
									tbl11[3] = magnitude
									insert(tbl10, tbl11)
								end
							end
						end
					end
				end
			end

			if tbl.attackplayers and not v18:GetAttribute("PvpDisabled") then
				local children = v2.Characters:GetChildren()
				local character2 = v18 and v18.Character

				for _, child in pairs(children) do
					if child ~= character2 then
						local playerFromCharacter = v3:GetPlayerFromCharacter(child)
						local autoKillPlayerinTrial

						if playerFromCharacter then
							autoKillPlayerinTrial = tbl.AutoKillPlayerinTrial or fn8(playerFromCharacter)
						else
							autoKillPlayerinTrial = playerFromCharacter
						end

						if autoKillPlayerinTrial then
							local humanoidRootPart3 = child:FindFirstChild("HumanoidRootPart") or child.PrimaryPart

							if humanoidRootPart3 then
								local magnitude = (humanoidRootPart3.Position - humanoidRootPart2.Position).Magnitude

								if magnitude <= arg2 then
									table.insert(tbl10, { child, humanoidRootPart3, magnitude })
								end
							end
						end
					end
				end
			end

			table.sort(tbl10, function(arg3, arg4)
				return arg3[3] < arg4[3]
			end)

			for i = 1, math.min(#tbl10, v20) do
				table.insert(tbl9, { tbl10[i][1], tbl10[i][2] })
			end

			return tbl9
		end

		local function fn14(arg, arg2, arg3)
			tbl8 = {}
			arg = arg or 500
			local character2 = v18.Character or character
			local humanoidRootPart2

			if character2 then
				humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart") or character2.PrimaryPart
			else
				humanoidRootPart2 = character2
			end

			if not humanoidRootPart2 then
				return
			end
			local tbl9 = {}

			if arg2 or tbl.attackmobs then
				for _, child in ipairs(enemies:GetChildren()) do
					local flag4 = not child:GetAttribute("IsBoat")
					local v19 = tbl6:IsReady(child)

					if flag4 and v19 and child ~= character2 then
						local primaryPart = child.PrimaryPart or child:FindFirstChild("HumanoidRootPart")
						local playerFromCharacter = v3:GetPlayerFromCharacter(child)

						if primaryPart and (child.Parent ~= v2.Characters or playerFromCharacter and fn8(playerFromCharacter)) then
							local magnitude = (humanoidRootPart2.Position - primaryPart.Position).Magnitude

							if magnitude <= arg then
								table.insert(tbl9, { child, primaryPart, magnitude })
							end
						end
					end
				end
			end

			if arg2 or tbl.attackplayers and not v18:GetAttribute("PvpDisabled") then
				for _, child in ipairs(v2.Characters:GetChildren()) do
					if child ~= character2 then
						local playerFromCharacter = v3:GetPlayerFromCharacter(child)
						local autoKillPlayerinTrial

						if playerFromCharacter then
							autoKillPlayerinTrial = tbl.AutoKillPlayerinTrial or fn8(playerFromCharacter)
						else
							autoKillPlayerinTrial = playerFromCharacter
						end

						if autoKillPlayerinTrial then
							local humanoidRootPart3 = child:FindFirstChild("HumanoidRootPart") or child.PrimaryPart

							if humanoidRootPart3 then
								local magnitude = (humanoidRootPart2.Position - humanoidRootPart3.Position).Magnitude

								if magnitude <= arg then
									table.insert(tbl9, { child, humanoidRootPart3, magnitude })
								end
							end
						end
					end
				end
			end

			if arg3 then
				for _, child in ipairs(seaBeasts:GetChildren()) do
					local meshPart = child:FindFirstChildOfClass("MeshPart") or child:FindFirstChild("HumanoidRootPart") or child.PrimaryPart

					if tbl6:IsReady(child) and meshPart then
						local magnitude = (humanoidRootPart2.Position - meshPart.Position).Magnitude

						if magnitude < arg then
							table.insert(tbl9, { child, meshPart, magnitude })
						end
					end
				end

				for _, child in ipairs(enemies:GetChildren()) do
					if child:GetAttribute("IsBoat") then
						local meshPart = child:FindFirstChildOfClass("MeshPart") or child.PrimaryPart or child:FindFirstChildWhichIsA("BasePart")

						if tbl6:IsReady(child) and meshPart then
							local magnitude = (humanoidRootPart2.Position - meshPart.Position).Magnitude

							if magnitude < arg then
								table.insert(tbl9, { child, meshPart, magnitude })
							end
						end
					end
				end
			end

			table.sort(tbl9, function(arg4, arg5)
				return arg4[3] < arg5[3]
			end)

			for _, v19 in ipairs(tbl9) do
				table.insert(tbl8, { v19[1], v19[2] })
			end
		end

		local function fn15()
			if #tbl8 == 0 then
				return nil, nil
			end
			local v19 = tbl8[1]
			if not v19 or not v19[2] then
				return nil, nil
			end
			return v19[2].Position, v19[2]
		end

		local function fn16(arg)
			fn14(arg, true, true)
			if #tbl8 > 0 and tbl8[1] and tbl8[1][2] then
				return tbl8[1][2]
			end
			return nil
		end

		local handlers = { ["Skull Guitar"] = function(arg, arg2)
			arg.RemoteEvent:FireServer("TAP", arg2)
		end }

		local function fn17()
			local character2 = v18.Character or character
			local tool = character2 and character2:FindFirstChildOfClass("Tool")

			if not tool or tool.ToolTip ~= "Gun" then
				if v18.Backpack then
					for _, child in ipairs(v18.Backpack:GetChildren()) do
						if child:IsA("Tool") and child.ToolTip == "Gun" then
							if character2 and character2:FindFirstChildOfClass("Humanoid") then
								character2.Humanoid:EquipTool(child)
								tool = child
								task.wait(0.05)
							end

							break
						end
					end
				end
			end

			if not tool or not tool.Enabled then
				return
			end
			tool.Enabled = true
			tool:SetAttribute("IsReloading_Client", false)
			tool:SetAttribute("LocalShotsLeft", 100)
			tool:SetAttribute("LocalTotalShots", (tool:GetAttribute("LocalTotalShots") or 0) + 1)
			local distance = obj4.OverheatData[tool.Name] and obj4.OverheatData[tool.Name].Distance
			local n = 500

			if distance then
				n = obj4.OverheatData[tool.Name].Distance
			end

			fn14(n, false, true)

			if #tbl8 == 0 then
				local v19 = fn16(n)

				if v19 then
					table.insert(tbl8, { v19.Parent, v19 })
				end
			end

			if #tbl8 == 0 then
				return
			end
			local v19, v20 = fn15()
			if not v19 or not v20 then
				return
			end

			if handlers[tool.Name] then
				handlers[tool.Name](tool, v19)
				return
			end
			local str4 = obj4.ShootStyles[tool.Name]

			if not str4 then
				str4 = tool:FindFirstChild("RemoteEvent") and "TAP" or "Normal"
			end

			local n2 = obj4.ShootsPerTarget[tool.Name] or 1

			pcall(function()
				local v21, v22 = fn10()
				validator2:FireServer(v21, v22)

				if tool:FindFirstChild("RemoteEvent") and (str4 == "TAP" or tool.Name == "Skull Guitar") then
					tool.RemoteEvent:FireServer("TAP", v19)
				elseif reShootGunEvent then
					for i = 1, n2 do
						reShootGunEvent:FireServer(v19, { v20 })
					end
				end
			end)
		end

		local function fn18(arg, arg2)
			if not arg2 or not arg2:FindFirstChild("LeftClickRemote") then
				return
			end
			local humanoidRootPart2 = character and character:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart2 then
				return
			end
			local position = humanoidRootPart2.Position

			for _, child in ipairs(enemies:GetChildren()) do
				if tbl6:IsReady(child) and not child:GetAttribute("IsBoat") then
					local primaryPart = child.PrimaryPart or child:FindFirstChild("HumanoidRootPart")

					if primaryPart and (primaryPart.Position - position).Magnitude <= 60 then
						arg2.LeftClickRemote:FireServer((primaryPart.Position - position).Unit, arg)
					end
				end
			end

			for _, child in ipairs(seaBeasts:GetChildren()) do
				if tbl6:IsReady(child) then
					local meshPart = child:FindFirstChildOfClass("MeshPart") or child.PrimaryPart

					if meshPart and (meshPart.Position - position).Magnitude <= 70 then
						arg2.LeftClickRemote:FireServer(Vector3.new(0.01, -500, 0.01), 1, true)
					end
				end
			end
		end

		local function fn19(arg)
			local character2 = v18.Character or character
			local tool = character2 and character2:FindFirstChildOfClass("Tool")

			if not tool or tool.ToolTip ~= "Gun" then
				if v18.Backpack then
					for _, child in ipairs(v18.Backpack:GetChildren()) do
						if child:IsA("Tool") and child.ToolTip == "Gun" then
							if character2 and character2:FindFirstChildOfClass("Humanoid") then
								character2.Humanoid:EquipTool(child)
								tool = child
								task.wait(0.05)
							end

							break
						end
					end
				end
			end

			if not tool or not tool.Enabled then
				return
			end
			tool.Enabled = true
			tool:SetAttribute("IsReloading_Client", false)
			tool:SetAttribute("LocalShotsLeft", 100)
			tool:SetAttribute("LocalTotalShots", (tool:GetAttribute("LocalTotalShots") or 0) + 1)
			if handlers[tool.Name] then
				return handlers[tool.Name](tool, arg)
			end

			pcall(function()
				local v19, v20 = fn10()
				validator2:FireServer(v19, v20)

				if obj4.ShootStyles[tool.Name] == "TAP" and tool:FindFirstChild("RemoteEvent") then
					tool.RemoteEvent:FireServer("TAP", arg)
				elseif reShootGunEvent then
					reShootGunEvent:FireServer(arg, { character2 and (character2:FindFirstChild("HumanoidRootPart") or character2.PrimaryPart) })
				end
			end)
		end

		local function fn20()
			for _, child in ipairs(v18.Backpack:GetChildren()) do
				if child:IsA("Tool") and child.ToolTip == "Blox Fruit" and child:FindFirstChild("LeftClickRemote") then
					return child
				end
			end

			return nil
		end

		local function fn21()
			local tool = character:FindFirstChildOfClass("Tool")
			local toolTip = tool and tool.ToolTip or nil

			if tbl.DoubleAttack then
				local v19 = fn20()

				if v19 and v19:FindFirstChild("LeftClickRemote") then
					pcall(function()
						v19.LeftClickRemote:FireServer(Vector3.new(0.01, -500, 0.01), 1, true)
					end)
				end
			end

			if not tool then
				if not tbl.DoubleAttack then
					return
				end
				local v19 = fn20()
				if not v19 then
					return
				end
				tool = v19
				toolTip = "Blox Fruit"
			end

			if not table.find({ "Melee", "Blox Fruit", "Sword", "Gun" }, toolTip) then
				return
			end

			if tbl.FastSettings == "Fast Attack" then
				if toolTip == "Gun" then
					fn17()
					return
				end
				local leftClickRemote = tool:FindFirstChild("LeftClickRemote")
				local v19 = fn13(toolTip == "Blox Fruit" and leftClickRemote ~= nil)

				if toolTip == "Blox Fruit" and not obj4.NormalFruits[tool.Name] and not obj4.RemoteFruits[tool.Name] then
					if tool:FindFirstChild("LeftClickRemote") and (tbl.DoubleAttack or character:FindFirstChildOfClass("Tool") == tool) then
						pcall(function()
							tool.LeftClickRemote:FireServer(Vector3.new(0.01, -500, 0.01), 1, true)
						end)
					end
				elseif toolTip == "Blox Fruit" and obj4.RemoteFruits[tool.Name] then
					local lastCombo = obj4.LastCombo
					local comboTime = obj4.ComboTime

					if tick() - comboTime > 0.65 then
						lastCombo = 0
					end

					local lastCombo2

					if lastCombo >= 5 then
						lastCombo2 = 1
					else
						lastCombo2 = lastCombo + 1
					end

					obj4.LastCombo = lastCombo2
					obj4.ComboTime = tick()

					if tool:FindFirstChild("LeftClickRemote") then
						fn18(lastCombo2, tool)
					end
				else
					reRegisterAttack:FireServer(tbl.FastAttackDelay or 0.3)
					fn11()
					local tbl9 = {}
					local v20 = nil

					for _, v21 in ipairs(v19) do
						if v21[1] and v21[2] then
							table.insert(tbl9, v21)
							v20 = v20 or v21[2]
						end
					end

					if v20 and RegisterHit then
						RegisterHit:FireServer(v20, tbl9, nil, nil, tostring(v18.UserId):sub(2, 4) .. tostring(coroutine.running()):sub(11, 15))
					end
				end

				if tbl.DoubleAttack and toolTip == "Blox Fruit" then
					local v20 = fn20()

					if v20 and v20 ~= tool and v20:FindFirstChild("LeftClickRemote") then
						if obj4.RemoteFruits and obj4.RemoteFruits[v20.Name] then
							fn18(obj4.LastCombo or 1, v20)
						else
							pcall(function()
								v20.LeftClickRemote:FireServer(Vector3.new(0.01, -500, 0.01), 1, true)
							end)
						end
					end
				end
			elseif tbl.FastSettings == "Legit Attack" then
				local function fn22(arg)
					local humanoidRootPart2 = arg:FindFirstChild("HumanoidRootPart")
					local upperTorso = arg:FindFirstChild("UpperTorso")

					if humanoidRootPart2 and upperTorso and (humanoidRootPart2.Position - humanoidRootPart.Position).Magnitude <= 50 then
						upperTorso.Size = Vector3.new(70, 70, 70)
						upperTorso.Transparency = 1
						upperTorso.CanCollide = false
						upperTorso.Massless = true
						CombatController:Attack(tool)
					end
				end

				for _, child in ipairs(enemies:GetChildren()) do
					if tbl6:IsReady(child) then
						fn22(child)
					end
				end

				if tbl.attackplayers and not v18:GetAttribute("PvpDisabled") then
					for _, child in ipairs(v2.Characters:GetChildren()) do
						if child ~= v18.Character then
							local playerFromCharacter = v3:GetPlayerFromCharacter(child)

							if playerFromCharacter then
								playerFromCharacter = tbl.AutoKillPlayerinTrial or fn8(playerFromCharacter)
							end

							if playerFromCharacter then
								fn22(child)
							end
						end
					end
				end
			end
		end

		return (setmetatable({ Attack = fn21, ShootGun = fn17, CustomShoot = fn19, GetHits = fn13, AttackManager = obj4 }, { __call = function(...)
			return fn21(select(2, ...))
		end }))
	end

	tbl6.FastAttack = fn9()
	local fastAttack = tbl6.FastAttack
	local shootGun = fastAttack.ShootGun
	local customShoot = fastAttack.CustomShoot

	local function fn10()
		return { GetFruitStock = function()
			local ok, result = pcall(function()
				return tbl6:FireInvoke("GetFruits")
			end)

			local ok2, result2 = pcall(function()
				return tbl6:FireInvoke("GetFruits", true)
			end)

			local tbl8 = {}
			local tbl9 = {}

			if ok and typeof(result) == "table" then
				for _, v19 in next, result, nil do
					if type(v19) == "table" and (v19.OnSale == true or v19.InStock == true) then
						tbl8[#tbl8 + 1] = "<font color=\"#00BFFF\">[ * ]</font> " .. tostring(v19.Name or "Unknown"):gsub("%-.*", "") .. " — $" .. math.floor(tonumber(v19.Price) or 0)
					end
				end
			end

			if ok2 and typeof(result2) == "table" then
				for _, v19 in next, result2, nil do
					if type(v19) == "table" and (v19.OnSale == true or v19.InStock == true) then
						tbl9[#tbl9 + 1] = "<font color=\"#FFD700\">[  ]</font> " .. tostring(v19.Name or "Unknown"):gsub("%-.*", "") .. " — $" .. math.floor(tonumber(v19.Price) or 0)
					end
				end
			end

			local restockIn = type(result) == "table" and result.RestockIn or 14400 - os.time() % 14400
			local restockIn2 = type(result2) == "table" and result2.RestockIn or 7200 - os.time() % 7200

			local function fn11(arg)
				local n = math.floor(arg / 3600)
				local n2 = math.floor(arg % 3600 / 60)
				local n3 = arg % 60
				return n > 0 and n .. "h " .. n2 .. "m " .. n3 .. "s" or n2 > 0 and n2 .. "m " .. n3 .. "s" or n3 .. "s"
			end

			return ([[<font color="#00BFFF"><b>Normal Dealer</b></font>
%s
Restock: %s

%s

<font color="#FFD700"><b>Mirage Dealer</b></font>
%s
Restock: %s

%s]]):format("<font color=\"#333333\">────────────────────</font>", fn11(restockIn), #tbl8 > 0 and table.concat(tbl8, "\n") or "No fruits in stock", "<font color=\"#333333\">────────────────────</font>", fn11(restockIn2), #tbl9 > 0 and table.concat(tbl9, "\n") or "No fruits in stock")
		end }
	end

	tbl6.ServerStatus = fn10()
	local serverStatus = tbl6.ServerStatus

	tbl6.DataList = {
		BonesList = {
			["Reborn Skeleton"] = true,
			["Living Zombie"] = true,
			["Demonic Soul"] = true,
			["Posessed Mummy"] = true,
		},
		CakesList = {
			["Head Baker"] = true,
			["Baking Staff"] = true,
			["Cake Guard"] = true,
			["Cookie Crafter"] = true,
		},
		RaceList = {
			Fishman = CFrame.new(28224.057, 14889.427, -210.587),
			Human = CFrame.new(29237.295, 14889.427, -206.95),
			Cyborg = CFrame.new(28492.414, 14894.427, -422.11),
			Skypiea = CFrame.new(28967.408, 14918.075, 234.312),
			Ghoul = CFrame.new(28672.721, 14889.128, 454.596),
			Mink = CFrame.new(29020.66, 14889.427, -379.268),
		},
		HumanRace = { Orbitus = true, Diamond = true, Jeremy = true },
		TyrantList = {
			["Serpent Hunter"] = true,
			["Skull Slayer"] = true,
			["Isle Champion"] = true,
			["Sun-kissed Warrior"] = true,
		},
	}

	local function fn11()
		local tbl8 = {
			ActiveTweens = {},
			SpawnCache = {},
			MobCycle = {},
			NextSpawnCooldown = {},
			OrbitAngle = 0,
			OrbitSpeed = 3,
			LastTick = tick(),
			GetFarmCFrame = function(arg, arg2)
				if not arg2 then
					return nil
				end
				local posMethod = tbl.PosMethod or "Above"
				local position = arg2.Position
				local tool = character and character:FindFirstChildOfClass("Tool")
				tool = tool and tool.ToolTip == "Blox Fruit"
				local n = tonumber(tbl.PosY) or tool and 6 or 18
				local n2

				if tool then
					n2 = math.clamp(n, 3, 8)
				else
					n2 = math.clamp(n, 5, 25)
				end

				if posMethod == "Orbit" then
					local now = tick()
					local n3 = now - arg.LastTick
					arg.LastTick = now
					arg.OrbitAngle = arg.OrbitAngle + arg.OrbitSpeed * n3
					local n4 = tonumber(tbl.CircleRadius) or tool and 6 or n2
					return CFrame.new(position + Vector3.new(math.cos(arg.OrbitAngle) * n4, n2, math.sin(arg.OrbitAngle) * n4))
				end

				return CFrame.new(position + Vector3.new(0, n2, 0.5))
			end,
			GetDistance = function(arg, arg2)
				if typeof(arg2) == "CFrame" then
					return v18:DistanceFromCharacter(arg2.Position)
				end

				if typeof(arg2) == "Vector3" then
					return v18:DistanceFromCharacter(arg2)
				end
			end,
			AutoHaki = function()
				if not v18.Character:HasTag("Buso") and beli.Value >= 25000 then
					tbl6:FireInvoke("BuyHaki", "Buso")
				elseif v18.Character:HasTag("Buso") and not v18.Character:FindFirstChild("HasBuso") then
					tbl6:FireInvoke("Buso")
				end
			end,
			CheckToolName = function(arg, arg2)
				local backpack = v18 and v18.Backpack
				if character then
					return character:FindFirstChild(arg2) or backpack:FindFirstChild(arg2)
				end
			end,
			Checkfruit = function()
				local backpack = v18 and v18.Backpack
				local character2 = v18 and v18.Character
				local tbl8 = {}

				if backpack then
					table.insert(tbl8, backpack:GetChildren())
				end

				if character2 then
					table.insert(tbl8, character2:GetChildren())
				end

				for _, v19 in ipairs(tbl8) do
					for _, v20 in pairs(v19) do
						if v20:IsA("Tool") then
							if v20:FindFirstChild("EatRemote") or v20:FindFirstChild("DropRemote") or v20:GetAttribute("IsPhysical") or v20:GetAttribute("Fruit") or v20.ToolTip ~= "Blox Fruit" and string.find(v20.Name, "Fruit") then
								return v20.Name
							end
						end
					end
				end

				return nil
			end,
			EquipTool = function(arg, arg2)
				local backpack = v18 and v18.Backpack

				if backpack and humanoid and backpack:FindFirstChild(arg2) then
					humanoid:EquipTool(backpack[arg2])
				end
			end,
			EquipWeapon = function(arg, arg2)
				local selectWeapon = arg2 or tbl.SelectWeapon
				local backpack = v18 and v18.Backpack

				for _, child in ipairs(backpack:GetChildren()) do
					if child and child:IsA("Tool") and child.ToolTip == selectWeapon then
						arg:EquipTool(child.Name)
						return true
					end
				end
			end,
		}

		tbl6.CheckInventory = function(arg, arg2)
			local ok, result = pcall(function()
				return Net:RemoteFunction("GetAllItemValues"):InvokeServer()
			end)

			if not ok or not result then
				return nil
			end
			local tbl9 = {}

			for _, v19 in next, result, nil do
				local str4 = tostring(v19.ItemId) .. "_" .. tostring(v19.NetworkedUID)
				tbl9[str4] = tbl9[str4] or { ItemId = v19.ItemId, UID = v19.NetworkedUID, Attributes = {} }

				if v19.Value ~= nil then
					tbl9[str4].Attributes[v19.Key] = v19.Value
				end
			end

			for _, v19 in next, tbl9, nil do
				local ok2, result2 = pcall(function()
					return ItemConfig.match(v19.ItemId)
				end)

				ok2 = ok2 and result2 and result2:isOk()
				local str4 = nil

				if ok2 then
					local v20 = result2:unwrap()
					local debugLabel = v20 and v20.Index and v20.Index.DebugLabel
					str4 = nil

					if debugLabel then
						str4 = tostring(v20.Index.DebugLabel)
					end
				end

				if str4 then
					str4 = str4:match("^(.-)%s*%[") or str4
				end

				local attributes = v19.Attributes

				if str4 == arg2 and attributes.IsOwned == true then
					return {
						Name = str4,
						ItemId = v19.ItemId,
						UID = v19.UID,
						Quantity = attributes.Quantity,
						Mastery = attributes.Mastery,
						IsOwned = attributes.IsOwned,
						IsEquipped = attributes.IsEquipped,
						Attributes = attributes,
					}
				end
			end

			return nil
		end

		tbl8.CheckInventory = function(arg, arg2, arg3, arg4)
			local ok, result = pcall(function()
				return Net:RemoteFunction("GetAllItemValues"):InvokeServer()
			end)

			if not ok or not result then
				local n = arg2 == "Material" and 0
				local n2

				if n then
					n2 = n
				else
					n2 = arg2 == "Sword" and 0
				end

				return n2 or false
			end

			local tbl9 = {}

			for _, v19 in next, result, nil do
				local str4 = tostring(v19.ItemId) .. "_" .. tostring(v19.NetworkedUID)
				tbl9[str4] = tbl9[str4] or { ItemId = v19.ItemId, UID = v19.NetworkedUID, Attributes = {} }

				if v19.Value ~= nil then
					tbl9[str4].Attributes[v19.Key] = v19.Value
				end
			end

			for _, v19 in next, tbl9, nil do
				local ok2, result2 = pcall(function()
					return ItemConfig.match(v19.ItemId)
				end)

				ok2 = ok2 and result2 and result2:isOk()
				local str4 = nil

				if ok2 then
					local v20 = result2:unwrap()
					local debugLabel = v20 and v20.Index and v20.Index.DebugLabel
					str4 = nil

					if debugLabel then
						str4 = tostring(v20.Index.DebugLabel)
					end
				end

				if str4 then
					if string.lower(str4:match("^(.-)%s*%[") or str4) ~= string.lower(arg3) then
						continue
					end
					local attributes = v19.Attributes
					if arg2 == "Material" then
						return attributes.Quantity or 0
					end

					if arg2 == "Moveset" then
						return attributes.Mastery or 0
					end

					if arg2 == "Mastery" then
						return (attributes.Mastery or 0) >= (arg4 or 0)
					end
				end
			end

			return arg2 == "Material" and 0 or arg2 == "Sword" and 0 or false
		end

		tbl8.GetConnectMon = function(arg, arg2, arg3)
			local humanoidRootPart2 = v18.Character and v18.Character:FindFirstChild("HumanoidRootPart")
			local flag4 = type(arg2) == "table"
			local flag5 = type(arg2) == "string"
			if arg3 and not humanoidRootPart2 then
				return nil
			end
			local tbl9 = {}

			if enemies then
				table.insert(tbl9, enemies)
			end

			table.insert(tbl9, v4)
			local huge = math.huge
			local v19 = nil

			for _, v20 in next, tbl9, nil do
				local v21 = next
				local children, v22 = v20:GetChildren()

				for _, v23 in v21, children, v22 do
					if flag5 then
						if v23.Name == arg2 then
							local v24 = v23:IsDescendantOf(v2)
							local flag6 = v23.Parent == v4 or v23:IsDescendantOf(v4)

							if v24 and tbl6:IsReady(v23) or flag6 and v23:FindFirstChild("HumanoidRootPart") ~= nil then
								if not arg3 then
									return v23
								end
								local humanoidRootPart3 = v23:FindFirstChild("HumanoidRootPart") or v23.PrimaryPart

								if humanoidRootPart3 then
									local magnitude = (humanoidRootPart2.Position - humanoidRootPart3.Position).Magnitude

									if flag6 then
										magnitude += 50000
									end

									if magnitude < huge then
										huge = magnitude
										v19 = v23
									end
								end

								continue
							end

							continue
						end

						if string.lower(v23.Name) ~= string.lower(arg2) then
							continue
						end
						local v24 = v23:IsDescendantOf(v2)
						local flag6 = v23.Parent == v4 or v23:IsDescendantOf(v4)

						if v24 and tbl6:IsReady(v23) or flag6 and v23:FindFirstChild("HumanoidRootPart") ~= nil then
							if not arg3 then
								return v23
							end
							local humanoidRootPart3 = v23:FindFirstChild("HumanoidRootPart") or v23.PrimaryPart

							if humanoidRootPart3 then
								local magnitude = (humanoidRootPart2.Position - humanoidRootPart3.Position).Magnitude

								if flag6 then
									magnitude += 50000
								end

								if magnitude < huge then
									huge = magnitude
									v19 = v23
								end
							end

							continue
						end

						continue
					end

					if flag4 then
						local flag6 = arg2[v23.Name] == true or table.find(arg2, v23.Name) ~= nil

						if not flag6 then
							for _, v24 in next, arg2, nil do
								if typeof(v24) == "string" and string.lower(v24) == string.lower(v23.Name) then
									flag6 = true
									break
								end
							end

							if flag6 then
								local v24 = v23:IsDescendantOf(v2)
								local flag7 = v23.Parent == v4 or v23:IsDescendantOf(v4)

								if v24 and tbl6:IsReady(v23) or flag7 and v23:FindFirstChild("HumanoidRootPart") ~= nil then
									if not arg3 then
										return v23
									end
									local humanoidRootPart3 = v23:FindFirstChild("HumanoidRootPart") or v23.PrimaryPart

									if humanoidRootPart3 then
										local magnitude = (humanoidRootPart2.Position - humanoidRootPart3.Position).Magnitude

										if flag7 then
											magnitude += 50000
										end

										if magnitude < huge then
											huge = magnitude
											v19 = v23
										end
									end

									continue
								end

								continue
							end

							continue
						end

						if flag6 then
							local v24 = v23:IsDescendantOf(v2)
							local flag7 = v23.Parent == v4 or v23:IsDescendantOf(v4)

							if v24 and tbl6:IsReady(v23) or flag7 and v23:FindFirstChild("HumanoidRootPart") ~= nil then
								if not arg3 then
									return v23
								end
								local humanoidRootPart3 = v23:FindFirstChild("HumanoidRootPart") or v23.PrimaryPart

								if humanoidRootPart3 then
									local magnitude = (humanoidRootPart2.Position - humanoidRootPart3.Position).Magnitude

									if flag7 then
										magnitude += 50000
									end

									if magnitude < huge then
										huge = magnitude
										v19 = v23
									end
								end

								continue
							end
						end
					end
				end
			end

			return v19
		end

		tbl8.CheckMon = function(arg, arg2)
			return arg:GetConnectMon(arg2) ~= nil
		end

		tbl8.GetEnemies = function(arg, arg2)
			return arg:GetConnectMon(arg2, true)
		end

		tbl8.BringCache = {}
		local n = 0
		local n2 = 0

		tbl8.BringEnemies = function(arg, arg2)
			if not tbl.BringMonster then
				return
			end
			local humanoidRootPart2 = character and character:FindFirstChild("HumanoidRootPart")
			local humanoidRootPart3 = arg2 and (arg2:FindFirstChild("HumanoidRootPart") or arg2.PrimaryPart)
			if not humanoidRootPart2 or not humanoidRootPart3 then
				return
			end
			local now = tick()
			if now - n < 0.25 then
				return
			end
			n = now
			local n3 = tonumber(tbl.BringMonsterRadius) or 350
			local n4 = math.clamp(n3 + 50, 100, 500)

			if now - n2 > 3 then
				n2 = now

				pcall(function()
					sethiddenproperty(v18, "SimulationRadius", n4)
					sethiddenproperty(v18, "MaxSimulationRadius", n4)
				end)
			end

			tbl8.BringCache[arg2.Name] = humanoidRootPart3.CFrame
			local tagged = v5:GetTagged("QuantumBringTag")

			for _, v19 in next, tagged, nil do
				local humanoid2 = v19:FindFirstChildOfClass("Humanoid")

				if not v19.Parent or not humanoid2 or humanoid2.Health <= 0 then
					pcall(function()
						v19:RemoveTag("QuantumBringTag")
					end)
				end
			end

			if #tagged >= 8 then
				return
			end
			local tbl9 = {}
			local character2 = v18 and v18.Character

			if v2:FindFirstChild("Characters") then
				local v19 = next
				local children, v20 = v2.Characters:GetChildren()

				for _, v21 in v19, children, v20 do
					if v21 ~= character2 and v21:IsA("Model") then
						local humanoidRootPart4 = v21:FindFirstChild("HumanoidRootPart") or v21.PrimaryPart

						if humanoidRootPart4 then
							table.insert(tbl9, humanoidRootPart4.Position)
						end
					end
				end
			end

			local enemies2 = enemies or v2:FindFirstChild("Enemies")
			if not enemies2 then
				return
			end
			local v19 = next
			local children, v20 = enemies2:GetChildren()
			local n5 = 0

			for _, v21 in v19, children, v20 do
				if v21 ~= arg2 and v21.Name == arg2.Name and tbl6:IsReady(v21) and not v21:HasTag("QuantumBringTag") and not v3:GetPlayerFromCharacter(v21) then
					local humanoidRootPart4 = v21:FindFirstChild("HumanoidRootPart") or v21.PrimaryPart
					local humanoid2 = v21:FindFirstChildOfClass("Humanoid")

					if humanoidRootPart4 and humanoid2 and humanoid2.Health > 0 then
						local position = humanoidRootPart4.Position

						if (position - humanoidRootPart3.Position).Magnitude <= n3 and (position - humanoidRootPart2.Position).Magnitude <= n3 then
							local flag4 = false

							for _, v22 in next, tbl9, nil do
								if (position - v22).Magnitude <= 55 then
									flag4 = true
									break
								end
							end

							if not flag4 then
								v21:AddTag("QuantumBringTag")
								n5 += 1
								if n5 >= 4 then
									return
								end
								continue
							end

							continue
						end
					end
				end
			end
		end

		v5:GetInstanceAddedSignal("QuantumBringTag"):Connect(function(arg)
			task.spawn(function()
				local humanoidRootPart2 = arg:FindFirstChild("HumanoidRootPart") or arg.PrimaryPart
				local humanoid2 = arg:FindFirstChildOfClass("Humanoid")

				if not humanoidRootPart2 or not humanoid2 then
					pcall(function()
						arg:RemoveTag("QuantumBringTag")
					end)

					return
				end

				local name = arg.Name
				local bringBodyPos = humanoidRootPart2:FindFirstChild("BringBodyPos")

				if not bringBodyPos then
					bringBodyPos = Instance.new("BodyPosition")
					bringBodyPos.Name = "BringBodyPos"
					bringBodyPos.MaxForce = Vector3.new(1000000, 1000000, 1000000)
					bringBodyPos.P = 8000
					bringBodyPos.D = 600
					bringBodyPos.Position = humanoidRootPart2.Position
					bringBodyPos.Parent = humanoidRootPart2
				end

				local n3 = tick() + 25
				local n4 = 0

				while true do
					if tbl.BringMonster and arg.Parent and humanoidRootPart2.Parent and humanoid2.Health > 0 and arg:HasTag("QuantumBringTag") and tick() < n3 then
						local character2 = v18.Character
						character2 = character2 and character2:FindFirstChild("HumanoidRootPart")
						local bringCache = tbl8.BringCache and tbl8.BringCache[name]
						local n5 = tonumber(tbl.BringMonsterRadius) or 350

						if character2 and bringCache then
							if (character2.Position - humanoidRootPart2.Position).Magnitude <= n5 + 50 then
								local v19 = next
								local children, v20 = arg:GetChildren()

								for _, v21 in v19, children, v20 do
									if v21:IsA("BasePart") then
										v21.CanCollide = false
									end
								end

								humanoidRootPart2.AssemblyLinearVelocity = Vector3.zero
								humanoidRootPart2.AssemblyAngularVelocity = Vector3.zero
								bringBodyPos.Position = bringCache.Position
								n4 = 0
							else
								n4 += 1
							end
						else
							n4 += 1
						end

						if not (n4 > 15) then
							task.wait(0.04)
							continue
						end
					end

					break
				end

				pcall(function()
					if bringBodyPos and bringBodyPos.Parent then
						bringBodyPos:Destroy()
					end

					if arg:HasTag("QuantumBringTag") then
						arg:RemoveTag("QuantumBringTag")
					end

					local v19 = next
					local children, v20 = arg:GetChildren()

					for _, v21 in v19, children, v20 do
						if v21:IsA("BasePart") then
							v21.CanCollide = true
						end
					end
				end)
			end)
		end)

		tbl8.MobsNextSpawn = function(arg, arg2)
			if tbl8.NextSpawnCooldown[arg2] then
				return task.wait()
			end
			tbl8.NextSpawnCooldown[arg2] = true
			task.wait(1)

			if not tbl8.SpawnCache[arg2] then
				local fortBuilderReplicatedSpawnPositi = v4:FindFirstChild("FortBuilderReplicatedSpawnPositionsFolder")
				local v19 = next
				local children, v20 = fortBuilderReplicatedSpawnPositi:GetChildren()

				for _, v21 in v19, children, v20 do
					if v21:IsA("BasePart") then
						tbl8.SpawnCache[v21.Name] = tbl8.SpawnCache[v21.Name] or {}
						table.insert(tbl8.SpawnCache[v21.Name], v21.CFrame)
					end
				end
			end

			local v19 = tbl8.SpawnCache[arg2]
			if not v19 or #v19 == 0 then
				tbl8.NextSpawnCooldown[arg2] = nil
				return
			end
			tbl8.MobCycle[arg2] = (tbl8.MobCycle[arg2] or 0) % #v19 + 1
			tweenManager:topos(CFrame.new(v19[tbl8.MobCycle[arg2]].Position + Vector3.new(0, math.max(tonumber(tbl.PosY) or 15, 1), 0)))

			task.delay(1, function()
				tbl8.NextSpawnCooldown[arg2] = nil
			end)

			return arg:GetEnemies({ arg2 })
		end

		tbl8.StartQuest = function(arg, arg2, arg3, arg4)
			if tbl.BypassGetQuest then
				tbl6:FireInvoke("StartQuest", arg2, arg3)
				task.wait(0.3)
				return
			end

			local character2 = v18.Character

			if character2 and character2:FindFirstChild("HumanoidRootPart") and arg:GetDistance(arg4) <= 25 then
				tbl6:FireInvoke("StartQuest", arg2, arg3)
				task.wait(0.5)
			else
				tweenManager:topos(arg4)
			end
		end

		tbl8.ServerHop = function(arg, arg2)
			tbl2.Scheduler.ServerHop(arg2)
		end

		tbl8.Rejoin = function()
			tbl2.Scheduler.Rejoin()
		end

		local tbl9 = {
			["Rocket-Rocket"] = 1,
			["Spin-Spin"] = 2,
			["Blade-Blade"] = 3,
			["Chop-Chop"] = 3,
			["Spring-Spring"] = 4,
			["Bomb-Bomb"] = 5,
			["Smoke-Smoke"] = 6,
			["Spike-Spike"] = 7,
			["Flame-Flame"] = 8,
			["Falcon-Falcon"] = 9,
			["Ice-Ice"] = 10,
			["Sand-Sand"] = 11,
			["Dark-Dark"] = 12,
			["Diamond-Diamond"] = 13,
			["Light-Light"] = 14,
			["Ghost-Ghost"] = 15,
			["Rubber-Rubber"] = 16,
			["Barrier-Barrier"] = 17,
			["Magma-Magma"] = 18,
		}

		tbl8.GetLowestFruit = function()
			local Net2 = require(v4.Modules.Net)

			local ok, result = pcall(function()
				return Net2:RemoteFunction("GetAllItemValues"):InvokeServer()
			end)

			if not ok or not result or type(result) ~= "table" then
				return nil
			end
			local tbl10 = {}

			for _, v19 in ipairs(result) do
				if v19.Key == "IsOwned" and v19.Value == true then
					tbl10[v19.ItemId] = true
				end
			end

			local huge = math.huge
			local tbl11 = nil

			for k in pairs(tbl10) do
				local ok2, result2 = pcall(function()
					return ItemConfig.match(k)
				end)

				if ok2 and result2 and result2.isOk and result2:isOk() then
					local v19 = result2:unwrap()

					if v19 and v19.Index and v19.Index.IdType == "PhysicalMoveset" then
						local str4 = tostring(v19.Index.DebugLabel or v19.Index.Name or "")
						local match = str4:match("^(.-)%s*%[") or str4
						local str5 = tostring(v19.Index.StorageKey or match)
						local v20 = tbl9[match] or tbl9[str5]

						if v20 and v20 < huge then
							tbl11 = { Name = match, RawName = match, StorageKey = str5, ItemId = k, Rank = v20 }
							huge = v20
						end
					end
				end
			end

			return tbl11
		end

		tbl8.GetDistance = function(arg, arg2)
			local humanoidRootPart2 = v18.Character and (v18.Character:FindFirstChild("HumanoidRootPart") or v18.Character.PrimaryPart)
			if not humanoidRootPart2 or not arg2 then
				return math.huge
			end

			if typeof(arg2) ~= "Vector3" then
				if typeof(arg2) == "CFrame" then
					arg2 = arg2.Position
				elseif typeof(arg2) == "Instance" then
					local isBasePart = arg2:IsA("BasePart") and arg2

					if isBasePart then
						arg2 = isBasePart
					else
						arg2 = arg2:FindFirstChild("HumanoidRootPart") or arg2:FindFirstChild("Head") or arg2.PrimaryPart
					end

					arg2 = arg2 and arg2.Position
				else
					local v19 = nil

					if typeof(arg2) ~= "table" then
						arg2 = v19
					else
						local position = arg2.Position

						if position then
							arg2 = position
						else
							arg2 = arg2.CFrame and arg2.CFrame.Position
						end
					end
				end
			end

			return arg2 and (humanoidRootPart2.Position - arg2).Magnitude or math.huge
		end

		tbl8.GetRootPart = function(arg, arg2)
			if not arg2 then
				return nil
			end

			if arg2:IsA("BasePart") then
				return arg2
			end
			return arg2:FindFirstChild("HumanoidRootPart") or arg2:FindFirstChild("Head") or arg2.PrimaryPart or arg2:FindFirstChildWhichIsA("BasePart")
		end

		tbl8.AttackMob = function(arg)
			arg:AutoHaki()
			arg:EquipWeapon(tbl.AutoFarmWeapon)
		end

		tbl8.SafeTween = function(arg, arg2, arg3)
			if not arg2 then
				return
			end
			local flag4 = typeof(arg2) == "CFrame" and arg2
			local cframe

			if flag4 then
				cframe = flag4
			else
				cframe = typeof(arg2) == "Vector3" and CFrame.new(arg2) or nil
			end

			if not cframe and typeof(arg2) == "Instance" then
				cframe = arg:GetRootPart(arg2)
				cframe = cframe and cframe.CFrame
			end

			if not cframe then
				return
			end
			tweenManager:topos(cframe * CFrame.new(0, arg3 or tonumber(tbl.PosY) or 15, 0))
		end

		return tbl8
	end

	tbl6.Utilities = fn11()
	local utilities = tbl6.Utilities

	HasActiveQuest = function()
		local quest = v18 and v18:FindFirstChild("PlayerGui") and v18.PlayerGui:FindFirstChild("Main") and v18.PlayerGui.Main:FindFirstChild("Quest")
		return quest ~= nil and quest.Visible == true
	end

	GetActiveQuestMob = function()
		if GuideModule and GuideModule.Data and GuideModule.Data.QuestData then
			local questData = GuideModule.Data.QuestData

			if questData.Task then
				local v19 = table.pack(a_1())
				if v19[1] then
					return tostring(v19[2])
				end
			end

			if questData.Name then
				return tostring(questData.Name)
			end
		end

		local quest = v18 and v18:FindFirstChild("PlayerGui") and v18.PlayerGui:FindFirstChild("Main") and v18.PlayerGui.Main:FindFirstChild("Quest")

		if quest and quest.Visible then
			local container = quest:FindFirstChild("Container")
			local questTitle = container and container:FindFirstChild("QuestTitle")
			questTitle = questTitle and questTitle:FindFirstChild("Title")

			if questTitle and questTitle.Text and questTitle.Text ~= "" then
				local match = questTitle.Text:match("Defeat%s+%d+%s+(.-)%s+%(") or questTitle.Text:match("Defeat%s+(.-)%s+%(")
				if match then
					return match
				end
			end
		end

		return nil
	end

	VerifyQuest = function(arg)
		if not arg then
			return false
		end

		if not HasActiveQuest() then
			return false
		end
		local v19 = GetActiveQuestMob()

		if v19 then
			if type(arg) == "table" then
				for _, v20 in next, arg, nil do
					local flag4 = type(v20) == "string"

					if flag4 then
						flag4 = v20:lower() == v19:lower() or v19:lower():find(v20:lower(), 1, true) or v20:lower():find(v19:lower(), 1, true)
					end

					if flag4 then
						return true
					end
				end
			else
				local str4 = tostring(arg):lower()
				local str5 = v19:lower()
				if str4 == str5 or str5:find(str4, 1, true) or str4:find(str5, 1, true) then
					return true
				end
			end
		end

		local quest = v18 and v18:FindFirstChild("PlayerGui") and v18.PlayerGui:FindFirstChild("Main") and v18.PlayerGui.Main:FindFirstChild("Quest")
		if not quest or not quest.Visible then
			return false
		end
		local container = quest:FindFirstChild("Container")
		local questTitle = container and container:FindFirstChild("QuestTitle")
		questTitle = questTitle and questTitle:FindFirstChild("Title")
		if not questTitle or not questTitle.Text or questTitle.Text == "" then
			return false
		end
		local str4 = questTitle.Text:gsub("-", ""):lower()

		if type(arg) == "table" then
			for _, v20 in next, arg, nil do
				if type(v20) ~= "string" then
					continue
				end
				local str5 = v20:gsub("-", ""):lower()
				if str4:find(str5, 1, true) then
					return true
				end
				local str6 = str5:gsub("man$", "m"):gsub("ies$", "y"):gsub("s$", "")
				if #str6 >= 4 and str4:find(str6, 1, true) then
					return true
				end
			end

			return false
		end

		local str5 = tostring(arg):gsub("-", ""):lower()
		if str4:find(str5, 1, true) then
			return true
		end
		local str6 = str5:gsub("man$", "m"):gsub("ies$", "y"):gsub("s$", "")
		if #str6 >= 4 and str4:find(str6, 1, true) then
			return true
		end
		return false
	end

	CheckQuest = function()
		local n = level and level.Value or 1
		local sea1 = flag and quests.Sea_1 or flag2 and quests.Sea_2 or flag3 and quests.Sea_3

		if HasActiveQuest() then
			local v19 = GetActiveQuestMob()

			if v19 and v19 ~= "" then
				if sea1 then
					for _, v20 in next, sea1, nil do
						if v20[3] and v20[3]:lower() == v19:lower() then
							return { v20[3], v20[4], v20[5], n }
						end

						if type(v20[6]) == "table" then
							for i = #v20, 6, -1 do
								local v21 = v20[i]
								if type(v21) == "table" and v21[1] and v21[1]:lower() == v19:lower() then
									return { v21[1], v21[3], v21[4], n }
								end
							end

							continue
						end

						if v20[6] and type(v20[6]) == "string" and v20[6]:lower() == v19:lower() then
							local tbl8 = {}
							local v21 = v20[6]
							local v22 = v20[4]
							local n2 = v20[5] or 1
							tbl8[1] = v21
							tbl8[2] = v22
							tbl8[3] = n2 + 1
							tbl8[4] = n
							return tbl8
						end
					end
				end

				return { v19, "", 0, n }
			end
		end

		if not sea1 then
			return { "", "", 0, n }
		end

		if flag and n >= 1 and n <= 9 then
			if tostring(v18.Team) == "Marines" then
				return { "Trainee", "MarineQuest", 1, n }
			end
			return { "Bandit", "BanditQuest1", 1, n }
		end

		local questFarmMode = tbl.QuestFarmMode or "Double Quest"

		for k, v19 in next, sea1, nil do
			if n >= v19[1] and n <= v19[2] then
				if questFarmMode == "Single Quest" or questFarmMode == "1 Quest (Normal Only)" or questFarmMode == "1 Quest" then
					return { v19[3], v19[4], v19[5], n }
				end
				local tbl8

				if type(v19[6]) == "table" then
					tbl8 = nil

					for i = #v19, 6, -1 do
						local v20 = v19[i]

						if type(v20) == "table" and v20[1] and v20[2] and v20[3] and v20[4] then
							if n >= v20[2] and utilities:CheckMon(v20[1]) then
								tbl8 = { v20[1], v20[3], v20[4], n }
								break
							else
								tbl8 = nil
							end
						else
							tbl8 = nil
						end
					end
				else
					local flag4 = v19[6] and type(v19[6]) == "string"
					tbl8 = nil

					if flag4 then
						local v20 = v19[6]
						local flag5 = n >= (v19[7] or v19[1]) and utilities:CheckMon(v20)
						tbl8 = nil

						if flag5 then
							tbl8 = {}
							local v21 = v19[4]
							local n2 = v19[5] or 1
							tbl8[1] = v20
							tbl8[2] = v21
							tbl8[3] = n2 + 1
							tbl8[4] = n
						end
					end
				end

				if tbl8 then
					return tbl8
				end

				if questFarmMode == "Triple Quest" or questFarmMode == "Triple Quest (Normal + Boss + Nearby)" then
					if not utilities:CheckMon(v19[3]) and k > 1 then
						local v20 = sea1[k - 1]

						if v20 and n >= v20[1] and utilities:CheckMon(v20[3]) then
							local humanoidRootPart2 = v18.Character and v18.Character:FindFirstChild("HumanoidRootPart")
							local enemies2 = utilities:GetEnemies(v20[3])
							local humanoidRootPart3 = enemies2 and (enemies2:FindFirstChild("HumanoidRootPart") or enemies2.PrimaryPart)
							local magnitude = humanoidRootPart2 and humanoidRootPart3 and (humanoidRootPart2.Position - humanoidRootPart3.Position).Magnitude or 0
							if magnitude <= 3000 or magnitude == 0 then
								return { v20[3], v20[4], v20[5], n }
							end
						end
					end
				end

				return { v19[3], v19[4], v19[5], n }
			end
		end

		local v19 = sea1[#sea1]

		if v19 then
			if questFarmMode ~= "Single Quest" and questFarmMode ~= "1 Quest (Normal Only)" and questFarmMode ~= "1 Quest" then
				if type(v19[6]) == "table" then
					for i = #v19, 6, -1 do
						local v20 = v19[i]

						if type(v20) == "table" and v20[1] and v20[2] and v20[3] and v20[4] then
							if n >= v20[2] and utilities:CheckMon(v20[1]) then
								return { v20[1], v20[3], v20[4], n }
							end
						end
					end
				elseif v19[6] and type(v19[6]) == "string" then
					local v20 = v19[6]

					if n >= (v19[7] or v19[1]) and utilities:CheckMon(v20) then
						local tbl8 = {}
						local v21 = v19[4]
						local n2 = v19[5] or 1
						tbl8[1] = v20
						tbl8[2] = v21
						tbl8[3] = n2 + 1
						tbl8[4] = n
						return tbl8
					end
				end
			end

			return { v19[3], v19[4], v19[5], n }
		end

		return { "", "", 0, n }
	end

	CheckBoss = function(arg)
		local sea3 = flag3 and bossList.Sea_3 or flag2 and bossList.Sea_2 or flag and bossList.Sea_1
		if not sea3 then
			return nil
		end

		for _, v19 in next, sea3, nil do
			if v19[2] == arg then
				return v19
			end
		end

		return nil
	end

	local lua4 = loadstring([====[
local a=(function()local a=game:GetService('TweenService')local b=game:GetService('UserInputService')local c=game:GetService('GuiService')local d=game:GetService('RunService')local e=game:GetService('HttpService')local f=game:GetService('Players')local g=game:GetService('TeleportService')local h=game:GetService('MarketplaceService')local i=game:GetService('Stats')local j=f.LocalPlayer local k={}k.Flags={}k.Windows={}local function l(m,n)local o={}if type(m)=='string'then o.Name=m elseif type(m)=='table'then for p,q in pairs(m)do o[p]=q end end for p,q in pairs(n or{})do if o[q]==nil and o[p]~=nil then o[q]=o[p]end end if o.Range then o.Min=o.Min or o.Range[1]o.Max=o.Max or o.Range[2]end return o end local function m(n,o,p,q,r)p._type=r p._frame=q p._listeners=p._listeners or{}local s=n and n.Window local t=o.Name or o.Text or o.Title p._searchName=type(t)=='string'and t or''p._searchKey=string.lower(p._searchName)if n and n._items then table.insert(n._items,p)end if o.Flag then k.Flags[o.Flag]=p if s then s:_flagCreated(o.Flag,p)end end p._userVisible=o.Visible~=false function p:IsVisible()return p._userVisible end function p:_isShown()return p._userVisible and not(n and n._userVisible==false)end function p:SetVisible(u)u=u and true or false if u==p._userVisible or p._destroyed then return end p._userVisible=u if not u then if p._onHide then p._onHide()end if p.Open and type(p.SetOpen)=='function'then p:SetOpen(false)end end if q then q.Visible=u end if s then s._controlsDirty=true end end if q and not p._userVisible then q.Visible=false end function p:SetTooltip(u)p._tooltip=u if q and s and not p._tooltipBound then p._tooltipBound=true s:_attachTooltip(p,q)end end function p:GetTooltip()return p._tooltip end if o.Tooltip~=nil and o.Tooltip~=false then p:SetTooltip(o.Tooltip)end function p:Destroy()if p._destroyed then return end p._destroyed=true if s and s._tipOwner==p then s:_hideTooltip()end for u,v in ipairs(p._listeners)do v()end p._listeners={}if n and n._items then local u=table.find(n._items,p)if u then table.remove(n._items,u)end end if o.Flag and k.Flags[o.Flag]==p then k.Flags[o.Flag]=nil end if s then s._controlsDirty=true end if q then q:Destroy()end end return p end k.Theme={Background=Color3.fromRGB(15,18,26),Surface=Color3.fromRGB(18,22,31),Surface2=Color3.fromRGB(22,26,37),Surface3=Color3.fromRGB(37,44,60),Stroke=Color3.fromRGB(34,40,55),StrokeHover=Color3.fromRGB(70,84,112),Accent=Color3.fromRGB(128,160,246),AccentDark=Color3.fromRGB(14,18,30),Text=Color3.fromRGB(228,232,242),Muted=Color3.fromRGB(116,126,148),Warning=Color3.fromRGB(240,176,108),Success=Color3.fromRGB(150,220,170),Error=Color3.fromRGB(240,120,120)}local n={'Accent','AccentDark','Background','Surface','Surface2','Surface3','Stroke','StrokeHover','Text','Muted','Warning','Success','Error'}local function o(p,q,r)return Color3.fromRGB(p,q,r)end local function p(q,r,s,t,u,v,w,x,y,z)return{Background=o(table.unpack(q)),Surface=o(table.unpack(r)),Surface2=o(table.unpack(s)),Surface3=o(table.unpack(t)),Stroke=o(table.unpack(u)),StrokeHover=o(table.unpack(v)),Accent=o(table.unpack(w)),AccentDark=o(table.unpack(x)),Text=o(table.unpack(y)),Muted=o(table.unpack(z))}end k.ThemePresets={Midnight=p({15,18,26},{18,22,31},{22,26,37},{37,44,60},{34,40,55},{70,84,112},{128,160,246},{14,18,30},{228,232,242},{116,126,148}),Ocean=p({12,20,24},{15,24,29},{18,29,35},{31,48,56},{29,44,52},{58,92,104},{110,214,222},{10,24,28},{226,238,240},{108,134,140}),Rose=p({22,15,18},{27,18,22},{32,21,26},{48,34,40},{45,30,37},{98,64,78},{246,160,186},{30,14,20},{240,228,232},{138,112,120}),Emerald=p({13,20,17},{16,24,20},{20,29,24},{33,47,40},{30,44,37},{62,96,78},{132,226,170},{12,26,18},{228,240,233},{110,136,122}),Amber=p({22,18,13},{27,22,16},{32,26,19},{49,41,31},{46,38,28},{100,82,58},{246,196,120},{30,22,10},{242,236,226},{140,126,106}),Mono=p({16,16,17},{20,20,21},{25,25,26},{40,40,42},{38,38,40},{84,84,88},{236,236,240},{20,20,22},{234,234,236},{122,122,128}),Nebula=p({14,12,28},{18,15,35},{23,19,43},{39,32,68},{35,29,62},{84,68,140},{199,125,255},{22,10,40},{236,230,252},{124,114,160}),Synthwave=p({20,12,30},{25,15,37},{31,18,45},{52,30,72},{47,27,66},{110,58,150},{255,94,198},{38,8,30},{250,232,246},{150,118,160}),Sakura=p({24,14,20},{29,17,24},{35,20,29},{54,32,45},{50,29,41},{112,66,92},{255,158,200},{36,12,24},{248,232,240},{150,112,132}),Velvet=p({20,10,16},{25,12,20},{31,15,25},{50,25,40},{46,23,37},{104,52,82},{222,110,170},{30,8,20},{244,228,238},{142,106,126}),Crimson=p({18,10,12},{23,12,15},{28,14,18},{46,24,29},{42,22,27},{104,46,56},{244,74,94},{32,8,12},{244,230,232},{142,106,112}),Sunset=p({22,13,14},{27,16,17},{33,19,21},{52,31,32},{48,28,30},{112,62,58},{255,138,92},{34,14,8},{248,234,228},{150,118,110}),Gold=p({14,13,11},{18,17,14},{23,21,17},{38,35,28},{35,32,26},{92,80,54},{232,196,122},{30,22,8},{240,234,222},{136,126,106}),Cyber=p({13,13,15},{17,17,19},{21,21,24},{36,36,40},{33,33,37},{86,84,70},{250,226,72},{30,26,4},{240,240,232},{126,124,118}),Toxic=p({11,14,11},{14,18,14},{18,23,18},{31,39,30},{28,36,28},{74,98,60},{184,255,74},{18,30,6},{232,242,228},{116,134,110}),Matcha=p({16,19,14},{20,23,17},{24,28,21},{40,46,34},{37,42,31},{84,98,70},{176,214,140},{18,26,10},{236,240,228},{128,136,116}),Aurora=p({10,20,22},{12,25,27},{15,30,33},{26,50,53},{24,45,48},{50,104,104},{94,240,180},{6,30,22},{224,246,240},{102,142,134}),Frost=p({13,17,23},{16,21,28},{20,26,34},{34,43,56},{31,40,52},{72,92,118},{164,214,255},{12,22,34},{230,238,246},{114,128,146}),Abyss=p({7,11,22},{9,14,28},{12,18,35},{22,31,58},{20,28,52},{44,64,120},{72,148,255},{6,14,34},{226,234,250},{100,116,152}),Halloween=p({18,12,20},{23,15,25},{28,18,30},{46,30,48},{43,28,44},{104,62,40},{255,138,36},{36,16,4},{246,234,224},{146,120,128}),Haunted=p({14,12,20},{18,15,26},{22,18,32},{38,31,54},{35,29,50},{70,96,64},{156,255,110},{14,30,8},{232,240,228},{120,116,140}),Christmas=p({12,20,15},{15,25,19},{19,30,23},{32,50,38},{30,46,35},{100,54,56},{236,72,80},{34,8,10},{240,244,236},{120,142,128}),Valentine=p({24,12,17},{30,14,21},{36,17,25},{58,27,40},{54,25,37},{130,56,84},{255,92,140},{40,8,20},{252,232,240},{160,112,132}),Lunar=p({22,10,10},{28,12,12},{34,15,14},{54,24,22},{50,22,20},{130,92,40},{246,196,84},{38,16,6},{250,236,222},{160,120,108}),Tropical=p({10,22,24},{12,27,30},{15,33,36},{26,54,58},{24,50,54},{44,110,110},{255,170,90},{36,18,6},{232,246,244},{104,144,142}),Dracula=p({24,25,33},{29,30,40},{34,36,47},{52,55,70},{48,50,64},{98,114,164},{189,147,249},{26,18,44},{246,246,238},{126,132,168}),Coffee=p({20,16,13},{25,20,16},{30,24,19},{48,39,31},{45,36,29},{104,82,62},{214,170,124},{32,22,12},{240,230,218},{142,124,108})}k.ThemeName='Midnight'k.Assets={Shadow='rbxassetid://6014261993',Glow='rbxassetid://8992230677',Logo='rbxassetid://125119143914717'}local q=[[https://raw.githubusercontent.com/Footagesus/Icons/refs/heads/main/lucide/dist/Icons.lua]]local r=nil local function s()if r~=nil then return r end local t,u=pcall(function()local t=game:HttpGet(q)return loadstring(t)()end)if t and type(u)=='table'then r=u else r=false warn('[AirFlow] lucide icons unavailable: '..tostring(u))end return r end local t={ValleySans={Regular=[[https://raw.githubusercontent.com/HelsinkiTypeStudio/valley-sans/main/fonts/ttf/ValleySans-Regular.ttf]],Medium=[[https://raw.githubusercontent.com/HelsinkiTypeStudio/valley-sans/main/fonts/ttf/ValleySans-Medium.ttf]],SemiBold=[[https://raw.githubusercontent.com/HelsinkiTypeStudio/valley-sans/main/fonts/ttf/ValleySans-SemiBold.ttf]]}}local u={Regular={400,Enum.FontWeight.Regular},Medium={500,Enum.FontWeight.Medium},SemiBold={600,Enum.FontWeight.SemiBold},Bold={700,Enum.FontWeight.Bold}}function k:LoadFont(v)v=l(v,{})if type(writefile)~='function'or type(isfile)~='function'or typeof(getcustomasset)~='function'then warn([[[AirFlow] custom fonts need writefile, isfile and getcustomasset]])return false end local w=v.Name or'CustomFont'local x=v.Weights or t[w]if type(x)~='table'then warn('[AirFlow] no font weights for '..w)return false end local y=v.Folder or'AirFlowFonts'pcall(function()if type(isfolder)=='function'and type(makefolder)=='function'and not isfolder(y)then makefolder(y)end end)local z={}for A,B in pairs(x)do local C=u[A]if C then local D=y..'/'..w..'-'..A..'.ttf'local E=true if not isfile(D)then E=pcall(function()writefile(D,game:HttpGet(B))end)end if E then table.insert(z,{name=A,weight=C[1],style='normal',assetId=getcustomasset(D)})else warn('[AirFlow] could not download '..A..' weight of '..w)end end end if#z==0 then return false end local A=y..'/'..w..'.json'local B=pcall(function()writefile(A,e:JSONEncode({name=w,faces=z}))end)if not B then return false end local C=getcustomasset(A)local function D(E,F)local G=u[E]if G and x[E]then return Font.new(C,G[2])end return F end k.Fonts.Regular=D('Regular',k.Fonts.Regular)k.Fonts.Medium=D('Medium',D('Regular',k.Fonts.Medium))k.Fonts.Bold=D('SemiBold',D('Bold',k.Fonts.Bold))return true end function k:PreloadIcons()return s()~=false end local function v(w)if type(w)=='number'then return'rbxassetid://'..string.format('%.0f',w)end if type(w)=='string'then if w:match('^%d+$')then return'rbxassetid://'..w end if w:find('^rbxassetid://')or w:find('^rbxasset://')or w:find('^rbxthumb://')or w:find('^http')then return w end end return nil end local function w(x)if typeof(x)=='table'then return v(x.Image)or x.Image,x.RectOffset,x.RectSize,true,x.Tint==true end local y=v(x)if y then return y,nil,nil,true,false end if type(x)~='string'then return nil end local z=x:gsub('^lucide:','')local A=s()if not A then return nil end local B=(A.Icons and A.Icons[z])or A[z]if type(B)=='table'then local C=B.Image if type(C)=='number'then C='rbxassetid://'..tostring(C)end local D=(A.Spritesheets and A.Spritesheets[tostring(C)])or C return D,B.ImageRectPosition,B.ImageRectSize elseif type(B)=='string'then return B end warn('[AirFlow] unknown lucide icon: '..z)return nil end local x='chevron-right'local y='rbxasset://fonts/families/BuilderSans.json'k.Fonts={Regular=Font.new(y,Enum.FontWeight.Regular),Medium=Font.new(y,Enum.FontWeight.Medium),Bold=Font.new(y,Enum.FontWeight.SemiBold)}local z=k.Theme local A=k.Assets local B=[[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]]local function C(D)local E={}local F=[[ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/]]for G=1,#F do E[F:byte(G)]=G-1 end local G={}for H=1,#D,4 do local I,J,K,L=D:byte(H,H+3)local M=E[I]*262144+E[J]*4096+(E[K]or 0)*64+(E[L]or 0)local N,O,P=M//65536,M//256%256,M%256 if L~=61 then G[#G+1]=string.char(N,O,P)elseif K~=61 then G[#G+1]=string.char(N,O)else G[#G+1]=string.char(N)end end return table.concat(G)end pcall(function()if type(writefile)~='function'or typeof(getcustomasset)~='function'then return end local D='AirFlowAssets'if type(isfolder)=='function'and type(makefolder)=='function'and not isfolder(D)then makefolder(D)end local E=D..'/OuroFlowLogo.png'local F=C(B)local G=type(isfile)=='function'and type(readfile)=='function'and isfile(E)and readfile(E)==F if not G then writefile(E,F)end local H=getcustomasset(E)if type(H)=='string'and H~=''then A.Logo=H end end)A.Logo='rbxassetid://125119143914717' local D=k.Fonts local E=b.TouchEnabled and not b.KeyboardEnabled k.Touch=E local F=188 local G=62 local H=34 local I=E and 54 or 48 local J=E and 70 or 64 local K=E and 40 or 34 local L=E and 34 or 28 local M=64 local N=176 local O=440 local P={Card={Compact=false,Height=I,DescHeight=J,Chip=L,Option=K,TextSize=14,DescSize=13,TitleHeight=18,DescGap=20,DescLine=17,Slider=J},Row={Compact=true,Height=E and 40 or 32,DescHeight=E and 54 or 46,Chip=E and 30 or 24,Option=E and 34 or 28,TextSize=13,DescSize=12,TitleHeight=16,DescGap=17,DescLine=15,Slider=E and 54 or 46}}local Q={}local R={}local S={}local T={}local U={}local V=0 local W=4000 local function X(Y,Z)for _ in pairs(Y)do if _.Parent==nil then if U[_]then Y[_]=nil U[_]=nil if Z then V-=1 end else U[_]=true end else U[_]=nil end end end local function Y()X(R,true)X(S,false)W=math.max(4000,V*2)end local function Z(_)return math.floor(_.R*255+0.5)..','..math.floor(_.G*255+0.5)..','..math.floor(_.B*255+0.5)end local function _()table.clear(T)for aa=#n,1,-1 do local ab=n[aa]T[Z(k.Theme[ab])]=ab end end _()local function aa(ab,ac)for ad,ae in pairs(ac)do if typeof(ae)=='Color3'then local af=T[Z(ae)]local ag=R[ab]if af then if not ag then ag={}R[ab]=ag V+=1 if V>=W then Y()end end ag[ad]=af elseif ag then ag[ad]=nil end end end end local ab=table.clone(k.Theme)local ac=nil local function ad(ae,af,ag)for ah,ai in pairs(af)do local aj=ag[ai]if aj then ae[ah]=aj end end end local function ae(af)for ag,ah in pairs(R)do pcall(ad,ag,ah,af)end end local function af(ag)if ac then ac:Disconnect()ac=nil end local ah,ai={},{}for aj,ak in ipairs(n)do local al=k.Theme[ak]local am=ab[ak]or al if am~=al then ah[ak]=am ai[ak]=am end end local function aj()for ak,al in ipairs(n)do ai[al]=k.Theme[al]ab[al]=k.Theme[al]end ae(ai)end if ag<=0 or next(ah)==nil then aj()return end local ak=0 ac=d.Heartbeat:Connect(function(al)ak+=al if ak>=ag then ac:Disconnect()ac=nil aj()return end local am=1-(1-ak/ag)^5 for an,ao in pairs(ah)do local ap=ao:Lerp(k.Theme[an],am)ai[an]=ap ab[an]=ap end ae(ai)end)end local function ag(ah,ai)S[ah]=ai ai()end local function ah(ai,aj,ak,al,am,an)ak=ak or 0.2 if not an then aa(ai,aj)end if ak<=0 then for ao,ap in pairs(aj)do ai[ao]=ap end return nil end al=al or Enum.EasingStyle.Quart am=am or Enum.EasingDirection.Out local ao=ak..al.Name..am.Name local ap=Q[ao]if not ap then ap=TweenInfo.new(ak,al,am)Q[ao]=ap end local aq=a:Create(ai,ap,aj)aq:Play()return aq end local function ai(aj,ak,al)local am=Instance.new(aj)for an,ao in pairs(ak)do if an~='Parent'then am[an]=ao end end aa(am,ak)if al then for an,ao in ipairs(al)do ao.Parent=am end end if ak.Parent then am.Parent=ak.Parent end return am end k.Roundness=1 k._cornerBases={}local function aj(ak,al)al=al or UDim.new(0,8)local am=ai('UICorner',{CornerRadius=al.Scale==0 and UDim.new(0,math.floor(al.Offset*k.Roundness+0.5))or al,Parent=ak})if al.Scale==0 then k._cornerBases[am]=al.Offset end return am end function k._fixedCorner(ak,al)return ai('UICorner',{CornerRadius=al,Parent=ak})end function k._radius(ak)return math.floor(ak*k.Roundness+0.5)end local function ak(al,am,an,ao)return ai('UIStroke',{Color=am or z.Stroke,Transparency=an or 0,Thickness=ao or 1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Parent=al})end local function al(am,an,ao,ap,aq)return ai('UIPadding',{PaddingLeft=UDim.new(0,an or 0),PaddingRight=UDim.new(0,ao or 0),PaddingTop=UDim.new(0,ap or 0),PaddingBottom=UDim.new(0,aq or 0),Parent=am})end local function am(an)local ao={BackgroundTransparency=1,TextColor3=z.Text,TextSize=14,FontFace=D.Medium,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Center,TextTruncate=Enum.TextTruncate.AtEnd}for ap,aq in pairs(an)do ao[ap]=aq end return ai('TextLabel',ao)end local function an(ao,ap,aq,ar,as)local at=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=aq,Size=ap,BackgroundTransparency=1,Image=A.Glow,ImageColor3=Color3.fromRGB(226,218,230),ImageTransparency=1,Visible=false,ZIndex=0,Parent=ao})local au=ai('UIGradient',{Rotation=as or 90,Parent=at})ag(au,function()au.Color=ColorSequence.new(Color3.fromRGB(255,255,255),z.Accent)end)return at end local function ao(ap)return ai('Frame',{Position=UDim2.fromOffset(0,0),Size=UDim2.new(1,0,0,1),BackgroundColor3=Color3.new(1,1,1),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=0,Parent=ap})end local ap=1.35 local function aq(ar,as,at)local au,av,aw,ax,ay=w(as)if not au then return end ar.Image=au ar.ImageRectOffset=av or Vector2.zero ar.ImageRectSize=aw or Vector2.zero if as==A.Logo then ay=true end local az=ax and not ay ar:SetAttribute('CustomIcon',az or nil)if az then ah(ar,{ImageColor3=Color3.new(1,1,1)},0)end local aA=ax and not at and as~=A.Logo and(typeof(as)=='table'and tonumber(as.Scale)or ap)or 1 local aB=ar:FindFirstChild('CustomIconScale')if aA~=1 then aB=aB or ai('UIScale',{Name='CustomIconScale',Parent=ar})aB.Scale=aA elseif aB then aB:Destroy()end end local function ar(as,at,au,av)if as:GetAttribute('CustomIcon')then ah(as,{ImageTransparency=au and 0 or 0.4},av)else ah(as,{ImageColor3=at},av)end end local function as()local at pcall(function()if typeof(gethui)=='function'then at=gethui()end end)if typeof(at)=='Instance'then return at end local au pcall(function()au=game:GetService('CoreGui')local av=Instance.new('Folder')av.Parent=au av:Destroy()end)if au then return au end return j:WaitForChild('PlayerGui')end local at,au=nil,Vector2.zero local function av()local aw=time()if at~=aw then at=aw au=c:GetGuiInset()end return b:GetMouseLocation()-au end local function aw(ax)return ax.UserInputType==Enum.UserInputType.MouseButton1 or ax.UserInputType==Enum.UserInputType.Touch end local function ax()return b:GetLastInputType()==Enum.UserInputType.Touch end local function ay(az,aA)local aB az.InputBegan:Connect(function(aC)if aw(aC)then local aD=aA()aB=aD and aD.CanvasPosition end end)return function()local aC=aA()return not(aB and aC and(aC.CanvasPosition-aB).Magnitude>4)end end local function az(aA,aB)local aC,aD=aB.AbsolutePosition,aB.AbsoluteSize return aA.X>=aC.X and aA.X<=aC.X+aD.X and aA.Y>=aC.Y and aA.Y<=aC.Y+aD.Y end local function aA(aB)return aB.UserInputType==Enum.UserInputType.MouseMovement or aB.UserInputType==Enum.UserInputType.Touch end local function aB(aC,aD,aE,aF)local aG=ai('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=aF,Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,Parent=aC})local aH=ai('ImageLabel',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ImageColor3=aE,ScaleType=Enum.ScaleType.Fit,Parent=aG})aq(aH,aD)return aG,aH end local function aC(aD,aE,aF)local aG=ai('Frame',{AnchorPoint=Vector2.new(aE,0.5),Position=UDim2.new(aE,aF,0.5,0),Size=UDim2.fromOffset(18,18),BackgroundTransparency=1,Parent=aD})local aH={}local aI=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,ImageColor3=z.Muted,ScaleType=Enum.ScaleType.Fit,Parent=aG})aq(aI,'chevron-down')if aI.Image~=''then function aH:Set(aJ)ah(aI,{Rotation=aJ and 180 or 0,ImageColor3=aJ and z.Accent or z.Muted},0.3,Enum.EasingStyle.Quint)end return aH end aI:Destroy()local function aJ(aK,aL)return am({AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(18,18),Text='\u{203a}',TextSize=22,TextXAlignment=Enum.TextXAlignment.Center,TextColor3=z.Muted,TextTransparency=aL,Rotation=aK,Parent=aG})end local aK=aJ(90,0)local aL=aJ(270,1)function aH:Set(aM)ah(aK,{TextTransparency=aM and 1 or 0},0.2)ah(aL,{TextTransparency=aM and 0 or 1,TextColor3=aM and z.Accent or z.Muted},0.2)end return aH end local aD={}local function aE(aF)local aG=av()local aH=math.max(aF.AbsoluteSize.X,aF.AbsoluteSize.Y)*2.2 local aI=table.remove(aD)if aI and not pcall(function()aI.Parent=nil end)then aI=nil end if not aI then aI=ai('Frame',{AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=z.Accent,BorderSizePixel=0})aj(aI,UDim.new(1,0))end aI.Position=UDim2.fromOffset(aG.X-aF.AbsolutePosition.X,aG.Y-aF.AbsolutePosition.Y)aI.Size=UDim2.fromOffset(0,0)aI.BackgroundColor3=z.Accent aI.BackgroundTransparency=0.82 aI.ZIndex=aF.ZIndex+1 aI.Parent=aF ah(aI,{Size=UDim2.fromOffset(aH,aH),BackgroundTransparency=1},0.55)task.delay(0.55,function()if aI.Parent~=aF or not aF.Parent then pcall(aI.Destroy,aI)return end aI.Parent=nil if#aD<4 then table.insert(aD,aI)else aI:Destroy()end end)end local function aF(aG)if not aG or aG:GetAttribute('Hidden')then return end ah(aG,{Color=z.Accent,Transparency=0.2},0.08)task.delay(0.12,function()ah(aG,{Color=z.Stroke,Transparency=0},0.35)end)end local function aG(aH,aI)aH.MouseEnter:Connect(function()ah(aI,{Color=z.StrokeHover},0.12)end)aH.MouseLeave:Connect(function()ah(aI,{Color=z.Stroke},0.25)end)end local aH={[Enum.KeyCode.LeftControl]='LCtrl',[Enum.KeyCode.RightControl]='RCtrl',[Enum.KeyCode.LeftShift]='LShift',[Enum.KeyCode.RightShift]='RShift',[Enum.KeyCode.LeftAlt]='LAlt',[Enum.KeyCode.RightAlt]='RAlt',[Enum.KeyCode.Return]='Enter',[Enum.KeyCode.Escape]='Esc',[Enum.KeyCode.Backspace]='Backspace'}local function aI(aJ)if aJ==nil then return'None'end return aH[aJ]or aJ.Name end local function aJ(aK,...)if type(aK)~='function'then return end local aL,aM=pcall(aK,...)if not aL then warn('[AirFlow] callback error: '..tostring(aM))end end local function aK(aL)local aM=nil task.spawn(function()aM=table.pack(pcall(aL))end)while aM==nil do task.wait()end return table.unpack(aM,1,aM.n)end local function aL(aM,aN,aO)local aP=0 local aQ=tostring(aO)local aR=aQ:find('%.')if aR then aP=#aQ-aR end local aS='%.'..aP..'f'return{snap=function(aT)aT=math.floor(aT/aO+0.5)*aO return math.clamp(aT,aM,aN)end,format=function(aT)return string.format(aS,aT)end}end local function aM(aN)return aN._metrics or P.Card end local function aN(aO,aP)local aQ=aO.AbsoluteSize.X/aP.Scale.Scale return math.clamp(math.floor(aQ*0.48),90,220)end local function aO(aP,aQ,aR,aS)local aT=aM(aP).Compact local aU={Size=UDim2.new(1,0,0,aR),BackgroundColor3=z.Surface2,BackgroundTransparency=aT and 1 or 0,BorderSizePixel=0,LayoutOrder=aP:_nextOrder(),Parent=aP.List}if aQ=='TextButton'then aU.AutoButtonColor=false aU.Text=''end local aV=ai(aQ,aU)aV:SetAttribute('NoDrag',true)aj(aV)local aW=ak(aV,z.Stroke,aT and 1 or 0)if aT then aW:SetAttribute('Hidden',true)end return aV,aW end local function aP(aQ,aR,aS,aT,aU)aU=aU or P.Card local aV,aW if aS then local aX=math.floor((aU.DescHeight-(aU.DescGap+aU.DescLine))/2)aV=am({Position=UDim2.fromOffset(14,aX),Size=UDim2.new(1,-(14+aT),0,aU.TitleHeight),Text=aR,TextSize=aU.TextSize,Parent=aQ})aW=am({Position=UDim2.fromOffset(14,aX+aU.DescGap),Size=UDim2.new(1,-(14+aT),0,aU.DescLine),Text=aS,TextSize=aU.DescSize,FontFace=D.Regular,TextColor3=z.Muted,Parent=aQ})else aV=am({Position=UDim2.fromOffset(14,0),Size=UDim2.new(1,-(14+aT),1,0),Text=aR,TextSize=aU.TextSize,Parent=aQ})end return aV,aW end local function aQ(aR,aS,aT,aU,aV,aW)aS=l(aS,aT)local aX=aM(aR)local aY=aS.Desc and aX.DescHeight or aX.Height local aZ,a_=aO(aR,aU or'Frame',aY,aS)aG(aZ,a_)local a0,a1 if aV then a0,a1=aP(aZ,aS.Name or aW,aS.Desc,aV,aX)end return aS,aZ,a_,aY,a0,a1 end local function aR(aS,aT,aU)if aS then aS.Size=UDim2.new(1,-(14+aU),aS.Size.Y.Scale,aS.Size.Y.Offset)end if aT then aT.Size=UDim2.new(1,-(14+aU),0,aT.Size.Y.Offset)end end local aS={}aS.__index=aS function aS:_nextOrder()self._order=self._order+1 return self._order end function aS:Section(aT)local aU=not(type(aT)=='table'and aT.Visible==false)if type(aT)=='table'then aT=aT.Name or aT.Title or''end local aV=aM(self).Compact and 14 or 2 local aW=ai('Frame',{Size=UDim2.new(1,0,0,28),BackgroundTransparency=1,LayoutOrder=self:_nextOrder(),Parent=self.List})local aX=am({Position=UDim2.fromOffset(aV,8),Size=UDim2.new(0,0,0,16),AutomaticSize=Enum.AutomaticSize.X,Text=string.upper(aT),TextSize=12,TextColor3=z.Muted,TextTruncate=Enum.TextTruncate.None,Parent=aW})local aY=aV==2 and 0 or aV local aZ=ai('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-aY,0,16),Size=UDim2.new(1,-12,0,1),BackgroundColor3=z.Stroke,BorderSizePixel=0,Parent=aW})local function a_()aZ.Size=UDim2.new(1,-(aX.AbsoluteSize.X/self.Window.Scale.Scale+aV+12+aY),0,1)end aX:GetPropertyChangedSignal('AbsoluteSize'):Connect(a_)task.defer(a_)return m(self,{Visible=aU},{Set=function(a0,a1)aX.Text=string.upper(a1)end},aW,'Section')end function aS:Divider(aT)local aU=type(aT)=='table'and(aT.Text or aT.Name)or type(aT)=='string'and aT or nil if aU then local aV=aM(self).Compact and 14 or 2 local aW=ai('Frame',{Size=UDim2.new(1,0,0,18),BackgroundTransparency=1,LayoutOrder=self:_nextOrder(),Parent=self.List})local aX=am({AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.new(0,0,0,14),AutomaticSize=Enum.AutomaticSize.X,Text=aU,TextSize=11,FontFace=D.Regular,TextColor3=z.Muted,TextTruncate=Enum.TextTruncate.None,Parent=aW})al(aX,8,8)local aY={}for aZ,a_ in ipairs({0,1})do aY[aZ]=ai('Frame',{AnchorPoint=Vector2.new(a_,0.5),Position=UDim2.new(a_,a_==0 and aV or-aV,0.5,0),Size=UDim2.new(0.5,-aV,0,1),BackgroundColor3=z.Stroke,BorderSizePixel=0,Parent=aW})end local function aZ()local a_=aX.AbsoluteSize.X/self.Window.Scale.Scale/2 for a0,a1 in ipairs(aY)do a1.Size=UDim2.new(0.5,-(aV+a_),0,1)end end aX:GetPropertyChangedSignal('AbsoluteSize'):Connect(aZ)task.defer(aZ)return m(self,{Visible=not(type(aT)=='table'and aT.Visible==false)},{Set=function(a_,a0)aX.Text=tostring(a0)end},aW,'Divider')end local aV=ai('Frame',{Size=UDim2.new(1,0,0,1),BackgroundColor3=z.Stroke,BorderSizePixel=0,LayoutOrder=self:_nextOrder(),Parent=self.List})if aM(self).Compact then aV.BackgroundTransparency=1 aV.Size=UDim2.new(1,0,0,9)ai('Frame',{Position=UDim2.fromOffset(14,4),Size=UDim2.new(1,-28,0,1),BackgroundColor3=z.Stroke,BorderSizePixel=0,Parent=aV})end return m(self,{Visible=not(type(aT)=='table'and aT.Visible==false)},{},aV,'Divider')end function aS:Label(aT)aT=l(aT,{Name='Text',Title='Text'})local aU=am({Size=UDim2.new(1,0,0,18),Text=k._rich(aT.Text or''),TextSize=13,FontFace=D.Regular,TextColor3=k._color(aT.Color)or z.Muted,RichText=true,LayoutOrder=self:_nextOrder(),Parent=self.List})if aM(self).Compact then aU.TextSize=12 al(aU,14,14)else al(aU,2)end local aV={Set=function(aV,aW)aU.Text=k._rich(aW)end,Get=function()return aU.Text end,SetColor=function(aV,aW)ah(aU,{TextColor3=k._color(aW)or z.Muted},0.25)end}if type(aT.Update)=='function'then local aW=math.max(tonumber(aT.UpdateRate)or 1,0.05)local aX=true aV._listeners=aV._listeners or{}table.insert(aV._listeners,function()aX=false end)task.spawn(function()while aX and aU.Parent do local aY,aZ=aK(aT.Update)if aY and aZ~=nil then aU.Text=k._rich(aZ)elseif not aY then warn('[AirFlow] label update error: '..tostring(aZ))end task.wait(aW)end end)function aV:SetUpdateRate(aY)aW=math.max(tonumber(aY)or aW,0.05)end end return m(self,aT,aV,aU,'Label')end function aS:Paragraph(aT)aT=l(aT,{Title='Name'})local aU=aO(self,'Frame',0,aT)aU.AutomaticSize=Enum.AutomaticSize.Y if aM(self).Compact then al(aU,14,14,6,8)else al(aU,14,14,11,12)end ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,4),Parent=aU})am({Size=UDim2.new(1,0,0,14),Text=aT.Name or'',LayoutOrder=1,Parent=aU})local aV=am({Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Text=k._rich(aT.Content or''),TextSize=13,FontFace=D.Regular,TextColor3=z.Muted,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,RichText=true,LayoutOrder=2,Parent=aU})return m(self,aT,{Set=function(aW,aX)aV.Text=k._rich(aX)end},aU,'Paragraph')end local function aT(aU,aV)local aW=aV.Style=='Primary'local aX=E and 34 or 28 local aY=aX+6+(aV.Desc and 16 or 0)local aZ=aO(aU,'TextButton',aY,aV)local a_=ai('Frame',{Position=UDim2.fromOffset(14,3),Size=UDim2.new(1,-28,0,aX),BackgroundColor3=aW and z.Accent or z.Surface3,BackgroundTransparency=aW and 0.12 or 0.45,BorderSizePixel=0,ClipsDescendants=true,Parent=aZ})aj(a_,UDim.new(0,6))local a0=ak(a_,aW and z.Accent or z.Stroke,aW and 0.4 or 0)local a1=ai('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,Parent=a_})ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6),Parent=a1})local a2=aW and z.AccentDark or z.Text if aV.Icon then local a3=ai('ImageLabel',{Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,ImageColor3=aW and z.AccentDark or z.Accent,ScaleType=Enum.ScaleType.Fit,LayoutOrder=1,Parent=a1})aq(a3,aV.Icon)end local a3=am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=aV.Name or'Button',TextSize=13,TextColor3=a2,TextTruncate=Enum.TextTruncate.None,LayoutOrder=2,Parent=a1})if aV.Desc then am({Position=UDim2.fromOffset(14,aX+6),Size=UDim2.new(1,-28,0,14),Text=aV.Desc,TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,Parent=aZ})end local a4=aW and 0.12 or 0.45 aZ.MouseEnter:Connect(function()ah(a_,{BackgroundTransparency=aW and 0 or 0.2},0.12)ah(a0,aW and{Transparency=0}or{Color=z.StrokeHover},0.12)end)aZ.MouseLeave:Connect(function()ah(a_,{BackgroundTransparency=a4},0.25)ah(a0,aW and{Transparency=0.4}or{Color=z.Stroke},0.25)end)aZ.MouseButton1Click:Connect(function()aE(a_)aJ(aV.Callback)end)return m(aU,aV,{SetText=function(a5,a6)a3.Text=a6 end},aZ,'Button')end function aS:Button(aU)aU=l(aU,{Title='Name',Description='Desc'})if aM(self).Compact then return aT(self,aU)end local aV=aU.Style=='Primary'local aW=aU.Desc and J or I local aX,aY=aO(self,'TextButton',aW,aU)aX.ClipsDescendants=true if aV then ah(aX,{BackgroundColor3=z.Accent,BackgroundTransparency=0.12},0)ah(aY,{Color=z.Accent},0)aY.Transparency=0.4 aX.MouseEnter:Connect(function()ah(aX,{BackgroundTransparency=0},0.12)ah(aY,{Transparency=0},0.12)end)aX.MouseLeave:Connect(function()ah(aX,{BackgroundTransparency=0.12},0.25)ah(aY,{Transparency=0.4},0.25)end)else aG(aX,aY)end local aZ=aV and z.AccentDark or z.Text local a_=0 if aU.Icon then aB(aX,aU.Icon,aV and z.AccentDark or z.Accent,UDim2.new(0,14,0.5,0))a_=26 end local a0=aP(aX,aU.Name or'Button',aU.Desc,30)if a_>0 then for a1,a2 in ipairs(aX:GetChildren())do if a2:IsA('TextLabel')then a2.Position=a2.Position+UDim2.fromOffset(a_,0)a2.Size=a2.Size-UDim2.fromOffset(a_,0)end end end if aV then for a1,a2 in ipairs(aX:GetChildren())do if a2:IsA('TextLabel')then ah(a2,{TextColor3=aZ},0)end end end aB(aX,x,aV and z.AccentDark or z.Muted,UDim2.new(1,-30,0.5,0))aX.MouseButton1Click:Connect(function()aE(aX)aJ(aU.Callback)end)return m(self,aU,{SetText=function(a1,a2)a0.Text=a2 end},aX,'Button')end function aS:Toggle(aU)local aV,aW aU,aV,aW=aQ(self,aU,{Title='Name',Description='Desc',CurrentValue='Default',Value='Default'},'TextButton',56,'Toggle')local aX=ai('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-14,0.5,0),Size=E and UDim2.fromOffset(44,24)or UDim2.fromOffset(36,20),BackgroundColor3=z.Surface3,BorderSizePixel=0,Parent=aV})aj(aX,UDim.new(1,0))ak(aX,z.Stroke)local aY=ai('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,3,0.5,0),Size=E and UDim2.fromOffset(18,18)or UDim2.fromOffset(14,14),BackgroundColor3=z.Muted,BorderSizePixel=0,Parent=aX})aj(aY,UDim.new(1,0))local aZ=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.new(1,24,1,24),BackgroundTransparency=1,Image=A.Glow,ImageColor3=z.Accent,ImageTransparency=1,ZIndex=0,Parent=aX})local a_={Value=aU.Default==true}local function a0(a1)local a2=a_.Value local a3=a1 and 0.25 or 0 ah(aX,{BackgroundColor3=a2 and z.Accent or z.Surface3},a3)ah(aZ,{ImageTransparency=a2 and 0.75 or 1},a3)local a4=E and 18 or 14 ah(aY,{Position=a2 and UDim2.new(0,(E and 44 or 36)-3-a4,0.5,0)or UDim2.new(0,3,0.5,0),BackgroundColor3=a2 and z.AccentDark or z.Muted},a3,Enum.EasingStyle.Back)if a1 then ah(aY,{Size=UDim2.fromOffset(a4+4,a4-2)},0.08)task.delay(0.08,function()ah(aY,{Size=UDim2.fromOffset(a4,a4)},0.2,Enum.EasingStyle.Back)end)end end local a1=false function a_:Set(a2,a3)a2=a2==true if a2==a_.Value then return end a_.Value=a2 a0(true)if not a1 then aF(aW)end if not a3 then aJ(aU.Callback,a2)end end function a_:Get()return a_.Value end a0(false)aV.MouseButton1Click:Connect(function()a1=true a_:Set(not a_.Value)a1=false end)local a2=m(self,aU,a_,aV,'Toggle')if a_.Value then aJ(aU.Callback,true)end return a2 end function aS:Slider(aU)aU=l(aU,{Title='Name',Description='Desc',CurrentValue='Default',Value='Default',Increment='Step'})local aV=aU.Min or 0 local aW=aU.Max or 100 local aX=aU.Step or 1 local aY=aU.Suffix or''local aZ=aL(aV,aW,aX)local a_=aM(self)local a0=a_.Compact local a1=a_.Slider local a2,a3=aO(self,'Frame',a1,aU)aG(a2,a3)am({Position=UDim2.fromOffset(14,a0 and 5 or 12),Size=UDim2.new(1,-120,0,18),Text=aU.Name or'Slider',TextSize=a_.TextSize,Parent=a2})local a4=ai('Frame',{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,a0 and-14 or-10,0,a0 and 2 or 9),Size=UDim2.fromOffset(40,24),BackgroundColor3=z.Surface,BorderSizePixel=0,ClipsDescendants=true,Parent=a2})aj(a4,UDim.new(0,6))local a5=ak(a4)local a6=am({Size=UDim2.new(1,0,1,0),TextSize=13,TextColor3=z.Accent,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,Parent=a4})local a7=ai('TextBox',{Position=UDim2.fromOffset(9,0),Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,Text='',TextColor3=z.Text,TextSize=13,FontFace=D.Medium,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,Visible=false,Parent=a4})ai('UISizeConstraint',{MinSize=Vector2.new(14,0),Parent=a7})local a8=am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=aY,TextSize=13,TextColor3=z.Accent,TextTruncate=Enum.TextTruncate.None,Visible=false,Parent=a4})local a9=ai('TextButton',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=2,Parent=a4})local ba=false local function bb(bc)local bd if ba then bd=9+a7.AbsoluteSize.X/(self.Window.Scale.Scale)+a8.TextBounds.X+9 a8.Position=UDim2.fromOffset(9+a7.AbsoluteSize.X/(self.Window.Scale.Scale),0)else bd=a6.TextBounds.X+18 end bd=math.max(bd,36)if bc then a4.Size=UDim2.fromOffset(bd,24)else ah(a4,{Size=UDim2.fromOffset(bd,24)},0.2)end end a6:GetPropertyChangedSignal('TextBounds'):Connect(function()if not ba then bb(false)end end)a7:GetPropertyChangedSignal('AbsoluteSize'):Connect(function()if ba then bb(false)end end)local bc=ai('Frame',{Position=UDim2.new(0,14,0,a1-(a0 and 13 or 18)),Size=UDim2.new(1,-28,0,5),BackgroundColor3=z.Surface3,BorderSizePixel=0,Parent=a2})aj(bc,UDim.new(1,0))local bd=ai('Frame',{Size=UDim2.new(0,0,1,0),BackgroundColor3=z.Accent,BorderSizePixel=0,Parent=bc})aj(bd,UDim.new(1,0))local be=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,0,0.5,0),Size=UDim2.fromOffset(28,28),BackgroundTransparency=1,Image=A.Glow,ImageColor3=z.Accent,ImageTransparency=0.85,ZIndex=2,Parent=bc})local bf=ai('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,0,0.5,0),Size=UDim2.fromOffset(12,12),BackgroundColor3=z.Accent,BorderSizePixel=0,ZIndex=3,Parent=bc})aj(bf,UDim.new(1,0))local bg=ai('TextButton',{Position=UDim2.new(0,8,0,a1-(a0 and 13 or 18)-(E and 19 or 13)),Size=UDim2.new(1,-16,0,E and 40 or 28),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=4,Parent=a2})local bh={Value=math.clamp(aU.Default or aV,aV,aW)}local bi=false a9.MouseEnter:Connect(function()ah(a5,{Color=z.StrokeHover},0.12)end)a9.MouseLeave:Connect(function()if not a7:IsFocused()then ah(a5,{Color=z.Stroke},0.2)end end)a9.MouseButton1Click:Connect(function()ba=true a7.Text=aZ.format(bh.Value)a6.Visible=false a7.Visible=true a8.Visible=aY~=''a9.Visible=false ah(a5,{Color=z.StrokeHover},0.12)a7:CaptureFocus()task.defer(bb,false)end)a7.FocusLost:Connect(function()local bj=tonumber(a7.Text)ba=false a7.Visible=false a8.Visible=false a6.Visible=true a9.Visible=true ah(a5,{Color=z.Stroke},0.2)if bj then bh:Set(bj)end bb(false)end)bg.MouseEnter:Connect(function()if not bi then ah(be,{ImageTransparency=0.78,Size=UDim2.fromOffset(34,34)},0.15)end end)bg.MouseLeave:Connect(function()if not bi then ah(be,{ImageTransparency=0.85,Size=UDim2.fromOffset(28,28)},0.2)end end)local bj=aZ.snap local function bk()return(aW-aV)==0 and 0 or(bh.Value-aV)/(aW-aV)end local function bl(bm,bn,bo)bo=bo or Enum.EasingStyle.Linear ah(bd,{Size=UDim2.new(bm,0,1,0)},bn,bo)ah(bf,{Position=UDim2.new(bm,0,0.5,0)},bn,bo)ah(be,{Position=UDim2.new(bm,0,0.5,0)},bn,bo)end local function bm(bn,bo)bl(bk(),bn,bo)a6.Text=aZ.format(bh.Value)..aY end local function bn(bo)local bp=bk()local bq=math.max(bc.AbsoluteSize.X,1)local br=(bp>=bo and 1 or-1)*(5/bq)bl(math.clamp(bp+br,0,1),0.22,Enum.EasingStyle.Quint)task.delay(0.22,function()if not bi then bl(bk(),0.18,Enum.EasingStyle.Quint)end end)a6.Text=aZ.format(bh.Value)..aY end local function bo()ah(bf,{Size=UDim2.fromOffset(14,12)},0.08)ah(be,{Size=UDim2.fromOffset(32,32),ImageTransparency=0.78},0.12)task.delay(0.1,function()ah(bf,{Size=UDim2.fromOffset(12,12)},0.25,Enum.EasingStyle.Quint)ah(be,{Size=UDim2.fromOffset(28,28),ImageTransparency=0.85},0.25)end)end function bh:Set(bp,bq)bp=bj(tonumber(bp)or aV)if bp==bh.Value then return end local br=bk()bh.Value=bp if bi then bm(0.05)else bn(br)bo()aF(a3)end if not bq then aJ(aU.Callback,bp)end end function bh:Get()return bh.Value end local function bp(bq)local br=math.clamp((bq-bc.AbsolutePosition.X)/bc.AbsoluteSize.X,0,1)bh:Set(aV+(aW-aV)*br)end bg.InputBegan:Connect(function(bq)if aw(bq)then bi=true bh.Dragging=true ah(bf,{Size=UDim2.fromOffset(16,16)},0.15,Enum.EasingStyle.Back)ah(be,{Size=UDim2.fromOffset(44,44),ImageTransparency=0.7},0.15)bp(av().X)end end)self.Window:_listen('Changed',function(bq)if bi and aA(bq)then bp(av().X)end end,bh)self.Window:_listen('Ended',function(bq)if bi and aw(bq)then bi=false bh.Dragging=false ah(bf,{Size=UDim2.fromOffset(12,12)},0.2)ah(be,{Size=UDim2.fromOffset(28,28),ImageTransparency=0.85},0.2)aJ(aU.OnRelease,bh.Value)end end,bh)bh.Value=bj(bh.Value)bm(0)task.defer(bb,true)return m(self,aU,bh,a2,'Slider')end function aS:Dropdown(aU)aU=l(aU,{Title='Name',Description='Desc',CurrentOption='Default',Value='Default',MultipleOptions='Multi',Values='Options'})if aU.Multi and type(aU.Default)~='table'and aU.Default~=nil then aU.Default={aU.Default}elseif not aU.Multi and type(aU.Default)=='table'then aU.Default=aU.Default[1]end local aV=aU.Multi==true local aW=aU.Options or{}local aX,aY,aZ aU,aX,aY,aZ=aQ(self,aU,{},'Frame')local a_=aM(self)local a0=a_.Compact local a1=a_.Chip local a2=self.Window local a3=E and 40 or 30 local a4=aU.MaxRows or 6 local a5=a0 and aU.Stacked==true local a6=2 if a5 then a6=(aU.Name or'')~=''and 20 or 2 a1=E and 34 or 30 aZ=a6+a1+4 aX.Size=UDim2.new(1,0,0,aZ)end local a7=ai('TextButton',{Size=UDim2.new(1,0,0,aZ),BackgroundTransparency=1,Text='',AutoButtonColor=false,Parent=aX})local a8,a9 if not a5 then a8,a9=aP(a7,aU.Name or'Dropdown',aU.Desc,180,a_)elseif a6>2 then a8=am({Position=UDim2.fromOffset(14,1),Size=UDim2.new(1,-28,0,16),Text=aU.Name,TextSize=a_.TextSize,Parent=a7})end local ba=ai('Frame',{AnchorPoint=a5 and Vector2.zero or Vector2.new(1,0.5),Position=a5 and UDim2.fromOffset(14,a6)or UDim2.new(1,a0 and-14 or-10,0.5,0),Size=UDim2.fromOffset(60,a1),BackgroundColor3=z.Surface,BorderSizePixel=0,ClipsDescendants=true,Parent=a7})aj(ba,UDim.new(0,6))local bb=ak(ba)local bc=am({Position=UDim2.fromOffset(10,0),Size=UDim2.new(1,-34,1,0),TextColor3=z.Muted,TextSize=13,TextTruncate=Enum.TextTruncate.None,ClipsDescendants=true,Parent=ba})local bd=aC(ba,1,-6)local be=am({Size=UDim2.fromOffset(0,a1),AutomaticSize=Enum.AutomaticSize.X,TextSize=13,Visible=false,Parent=ba})local bf=''local function bg()local bh=(a5 and aX.AbsoluteSize.X/a2.Scale.Scale-28 or a0 and aN(aX,a2)or 190)-10-34 be.Text=bf if be.TextBounds.X<=bh then return bf end local bi=bf while#bi>1 do bi=bi:sub(1,-2)be.Text=bi..'..'if be.TextBounds.X<=bh then return bi..'..'end end return'..'end local function bh(bi)if a5 then ba.Size=UDim2.new(1,-28,0,a1)return end local bj if a0 then bj=aN(aX,a2)else bj=math.clamp(bc.TextBounds.X+10+34,60,190)end aR(a8,a9,bj+(a0 and 24 or 20))if bi then ba.Size=UDim2.fromOffset(bj,a1)else ah(ba,{Size=UDim2.fromOffset(bj,a1)},0.2)end end bc:GetPropertyChangedSignal('TextBounds'):Connect(function()if not a0 then bh(false)end end)if a0 then local bi,bj=0,false aX:GetPropertyChangedSignal('AbsoluteSize'):Connect(function()local bk=aX.AbsoluteSize.X if bk==bi then return end bi=bk bh(true)if not bj then bj=true task.delay(0.12,function()bj=false bc.Text=bg()end)end end)end local bi=ai('Frame',{AnchorPoint=Vector2.new(1,0),Size=UDim2.fromOffset(220,0),BackgroundTransparency=1,Visible=false,ZIndex=45,Parent=a2.Body})bi:SetAttribute('NoDrag',true)local bj=ai('ImageLabel',{Position=UDim2.fromOffset(-18,-12),Size=UDim2.new(1,36,1,36),BackgroundTransparency=1,Image=A.Shadow,ImageColor3=Color3.new(0,0,0),ImageTransparency=1,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(49,49,450,450),Parent=bi})local bk=ai('Frame',{Size=UDim2.fromScale(1,1),BackgroundColor3=z.Background,BorderSizePixel=0,ClipsDescendants=true,Parent=bi})aj(bk,UDim.new(0,10))local bl=ak(bk,z.Stroke,1)ao(bk)local bm=ai('Frame',{Size=UDim2.new(1,0,0,120),BackgroundTransparency=1,Parent=bk})al(bm,8,8,8,8)local bn=ai('Frame',{Size=UDim2.new(1,0,0,32),BackgroundColor3=z.Surface,BorderSizePixel=0,Parent=bm})aj(bn,UDim.new(0,7))local bo=ak(bn)local bp,bq=aB(bn,'search',z.Muted,UDim2.new(0,10,0.5,0))bp.Size=UDim2.fromOffset(14,14)local br=ai('TextBox',{Position=UDim2.fromOffset(32,0),Size=UDim2.new(1,-40,1,0),BackgroundTransparency=1,Text='',PlaceholderText=aU.SearchPlaceholder or'Search',PlaceholderColor3=z.Muted,TextColor3=z.Text,TextSize=13,FontFace=D.Regular,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=false,Parent=bn})br.Focused:Connect(function()ah(bo,{Color=z.StrokeHover},0.15)ah(bq,{ImageColor3=z.Accent},0.15)end)br.FocusLost:Connect(function()ah(bo,{Color=z.Stroke},0.2)ah(bq,{ImageColor3=z.Muted},0.2)end)local bs=ai('Frame',{Size=UDim2.new(1,0,0,28),BackgroundTransparency=1,Visible=aV,Parent=bm})local function bt(bu,bv)local bw=ai('TextButton',{Position=bv,Size=UDim2.new(0.5,-3,1,0),BackgroundColor3=z.Surface3,BackgroundTransparency=0.35,BorderSizePixel=0,Text='',AutoButtonColor=false,ClipsDescendants=true,Parent=bs})aj(bw,UDim.new(0,6))local bx=ak(bw)am({Size=UDim2.fromScale(1,1),Text=bu,TextSize=12,TextXAlignment=Enum.TextXAlignment.Center,Parent=bw})bw.MouseEnter:Connect(function()ah(bw,{BackgroundTransparency=0.05},0.15)ah(bx,{Color=z.StrokeHover},0.15)end)bw.MouseLeave:Connect(function()ah(bw,{BackgroundTransparency=0.35},0.25)ah(bx,{Color=z.Stroke},0.25)end)bw.MouseButton1Click:Connect(function()aE(bw)end)return bw end local bu=bt(aU.SelectAllText or'Select all',UDim2.fromOffset(0,0))local bv=bt(aU.ClearAllText or'Clear all',UDim2.new(0.5,3,0,0))local bw=ai('ScrollingFrame',{Size=UDim2.new(1,0,0,100),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=E and 4 or 3,ScrollBarImageColor3=z.Accent,ScrollBarImageTransparency=0.4,ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.new(),Parent=bm})ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,2),Parent=bw})local bx=am({Size=UDim2.new(1,0,0,a3),Text=aU.NoResultsText or'No results',TextSize=13,FontFace=D.Regular,TextColor3=z.Muted,TextXAlignment=Enum.TextXAlignment.Center,LayoutOrder=0,Visible=false,Parent=bw})local by={Open=false}local bz={}local bA={}local bB=''local function bC(bD)return bB==''or string.find(string.lower(tostring(bD)),bB,1,true)~=nil end local function bD(bE)return(bE:gsub('&','&amp;'):gsub('<','&lt;'):gsub('>','&gt;'))end local function bE(bF)local bG=tostring(bF)local bH=bB~=''and string.find(string.lower(bG),bB,1,true)if not bH then return bD(bG)end local bI=bH+#bB-1 return bD(bG:sub(1,bH-1))..'<font color="#'..z.Accent:ToHex()..'"><b>'..bD(bG:sub(bH,bI))..'</b></font>'..bD(bG:sub(bI+1))end if aV then for bF,bG in ipairs(aU.Default or{})do bz[bG]=true end elseif aU.Default~=nil then bz[aU.Default]=true end local function bF()if aV then local bG={}for bH,bI in ipairs(aW)do if bz[bI]then table.insert(bG,bI)end end return bG end for bG,bH in ipairs(aW)do if bz[bH]then return bH end end return nil end local function bG(bH,bI)local bJ,bK=bH.On==true,bH.Hover==true ah(bH.Frame,{BackgroundColor3=bJ and z.Accent or z.Surface3,BackgroundTransparency=bJ and(bK and 0.8 or 0.88)or(bK and 0.55 or 1)},bI)ah(bH.Label,{TextColor3=(bJ or bK)and z.Text or z.Muted},bI)end local function bH(bI,bJ)local bK=bz[bI.Option]==true if bI.On==bK and bJ then return end bI.On=bK local bL=bJ and 0.18 or 0 bG(bI,bL)if aV then ah(bI.Box,{BackgroundColor3=bK and z.Accent or z.Surface2},bL)ah(bI.BoxStroke,{Color=bK and z.Accent or z.Stroke},bL)else ah(bI.Bar,{BackgroundTransparency=bK and 0 or 1,Size=UDim2.fromOffset(3,bK and a3-14 or 4)},bJ and 0.3 or 0,Enum.EasingStyle.Quint)end ah(bI.Check,{ImageTransparency=bK and 0 or 1},bL)if bJ and bK then bI.CheckScale.Scale=0.5 ah(bI.CheckScale,{Scale=1},0.3,Enum.EasingStyle.Back)else bI.CheckScale.Scale=1 end end local function bI(bJ)local bK=bF()if#aW==0 then bf=aU.EmptyText or'None'elseif aV then if#bK>2 then bf=tostring(bK[1])..', '..tostring(bK[2])..'  +'..(#bK-2)else bf=#bK>0 and table.concat(bK,', ')or(aU.NoneText or'None')end else bf=bK~=nil and tostring(bK)or(aU.NoneText or'None')end bc.Text=bg()local bL=#aW>0 and(if aV then#bK>0 else bK~=nil)ah(bc,{TextColor3=bL and z.Text or z.Muted},bJ and 0.15 or 0)for bM,bN in pairs(bA)do bH(bN,bJ)end end local function bJ()local bK=0 for bL,bM in ipairs(aW)do if bC(bM)then bK+=1 end end return bK end local bK=true local bL=Vector2.new(220,120)local bM=false local function bN(bO)bK=aU.Searchable~=false and#aW>(aU.SearchAfter or 0)bn.Visible=bK local bP=0 if bK then bP+=38 end bs.Position=UDim2.fromOffset(0,bP)if aV and#aW>0 then bs.Visible=true bP+=34 else bs.Visible=false end local bQ=bJ()bx.Visible=bQ==0 local bR=math.clamp(bQ,1,a4)local bS=bR*a3+(bR-1)*2 bw.CanvasSize=UDim2.fromOffset(0,math.max(bQ,1)*(a3+2)-2)local bT=a2.Scale.Scale local bU=a2:_popupHost(aX)local bV=bU.AbsoluteSize.Y/bT local bW=(ba.AbsolutePosition.Y-bU.AbsolutePosition.Y)/bT local bX=math.max(bV-(bW+ba.AbsoluteSize.Y/bT)-14,bW-14)-bP-16 if bX>=a3 then bS=math.min(bS,bX)end bw.Position=UDim2.fromOffset(0,bP)bw.Size=UDim2.new(1,0,0,bS)local bY=math.max(math.floor(ba.AbsoluteSize.X/bT),aU.PopupWidth or 210)local bZ=bU.AbsoluteSize.X/bT bY=math.min(bY,math.max(bZ-16,120))bL=Vector2.new(bY,bP+bS+16)bm.Size=UDim2.new(1,0,0,bL.Y)if not bM then return end if bO then bi.Size=UDim2.fromOffset(bL.X,bL.Y)else ah(bi,{Size=UDim2.fromOffset(bL.X,bL.Y)},0.22,Enum.EasingStyle.Quint)end end local function bO()for bP,bQ in pairs(bA)do local bR=bC(bP)bQ.Frame.Visible=bR if bR then bQ.Label.Text=bE(bP)end end end local bP=nil local function bQ()local bR=a2:_popupHost(aX)local bS=a2.Scale.Scale if bP then local bT=ba.AbsolutePosition+ba.AbsoluteSize/2 if not az(bT,bP)then by:SetOpen(false)return end end local bT=bR.AbsoluteSize/bS local bU=(ba.AbsolutePosition-bR.AbsolutePosition)/bS local bV=ba.AbsoluteSize/bS local bW=math.clamp(bU.X+bV.X,bL.X+8,math.max(bT.X-8,bL.X+8))local bX=bU.Y+bV.Y+6 if bX+bL.Y>bT.Y-8 and bU.Y-6-bL.Y>=8 then bi.AnchorPoint=Vector2.new(1,1)bi.Position=UDim2.fromOffset(bW,bU.Y-6)bm.AnchorPoint=Vector2.new(0,1)bm.Position=UDim2.fromScale(0,1)else bi.AnchorPoint=Vector2.new(1,0)bi.Position=UDim2.fromOffset(bW,bX)bm.AnchorPoint=Vector2.zero bm.Position=UDim2.fromScale(0,0)end end local bR=nil local bS=0 local bT=nil local function bU()if bT then bT.ScrollingEnabled=true bT=nil end end local function bV()bw.CanvasPosition=Vector2.zero if aV then return end local bW=bF()if bW==nil then return end for bX,bY in ipairs(aW)do if bY==bW then bw.CanvasPosition=Vector2.new(0,math.max(0,(bX-2)*(a3+2)))return end end end local function bW(bX)if bX==by.Open then return end by.Open=bX bd:Set(bX)ah(bb,{Color=bX and z.Accent or z.Stroke,Transparency=bX and 0.35 or 0},0.2)ah(ba,{BackgroundColor3=bX and z.Surface2 or z.Surface},0.2)bS+=1 if bX then if a2._closePopup and a2._closePopup~=by._close then a2._closePopup()end a2._closePopup=by._close bP=aX:FindFirstAncestorWhichIsA('ScrollingFrame')if bP and bP.ScrollingEnabled then bT=bP bP.ScrollingEnabled=false end bi.Parent=a2:_popupHost(aX)bB=''br.Text=''br.PlaceholderText=aU.SearchPlaceholder or(#aW>6 and('Search '..#aW..' options')or'Search')bO()bN(true)bI(false)bV()bM=true bi.Size=UDim2.fromOffset(bL.X,0)bQ()bi.Visible=true ah(bi,{Size=UDim2.fromOffset(bL.X,bL.Y)},0.3,Enum.EasingStyle.Quint)ah(bl,{Transparency=0},0.12)ah(bj,{ImageTransparency=0.4},0.3)if not bR then bR=a2:_listen('Render',bQ)end else if a2._closePopup==by._close then a2._closePopup=nil end bU()if br:IsFocused()then br:ReleaseFocus()end bM=false ah(bi,{Size=UDim2.fromOffset(bL.X,0)},0.2,Enum.EasingStyle.Quint)ah(bj,{ImageTransparency=1},0.16)local bY=bS task.delay(0.14,function()if bS==bY and not by.Open then ah(bl,{Transparency=1},0.06)end end)task.delay(0.21,function()if bS==bY and not by.Open then bi.Visible=false if bR then bR()bR=nil end end end)end end by._close=function()bW(false)end local function bX()bI(true)aJ(aU.Callback,bF())end local function bY()local bZ={}for b_,b0 in ipairs(aW)do bZ[b0]=b_ end for b_,b0 in pairs(bA)do if not bZ[b_]then b0.Frame:Destroy()bA[b_]=nil end end for b_,b0 in ipairs(aW)do local b1=bA[b0]if b1 then b1.Frame.LayoutOrder=b_ continue end local b2=ai('TextButton',{Size=UDim2.new(1,-6,0,a3),BackgroundColor3=z.Surface3,BackgroundTransparency=1,BorderSizePixel=0,Text='',AutoButtonColor=false,LayoutOrder=b_,Parent=bw})aj(b2,UDim.new(0,7))local b3,b4,b5,b6 if aV then b3=ai('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,8,0.5,0),Size=UDim2.fromOffset(18,18),BackgroundColor3=z.Surface2,BorderSizePixel=0,Parent=b2})aj(b3,UDim.new(0,5))b4=ak(b3,z.Stroke)b6=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(12,12),BackgroundTransparency=1,ImageColor3=z.AccentDark,ImageTransparency=1,ScaleType=Enum.ScaleType.Fit,Parent=b3})else b5=ai('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,3,0.5,0),Size=UDim2.fromOffset(3,4),BackgroundColor3=z.Accent,BackgroundTransparency=1,BorderSizePixel=0,Parent=b2})aj(b5,UDim.new(1,0))b6=ai('ImageLabel',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,ImageColor3=z.Accent,ImageTransparency=1,ScaleType=Enum.ScaleType.Fit,Parent=b2})end aq(b6,'check')local b7=ai('UIScale',{Parent=b6})local b8=am({Position=UDim2.fromOffset(aV and 36 or 14,0),Size=UDim2.new(1,aV and-44 or-46,1,0),Text=bE(b0),TextSize=13,TextColor3=z.Muted,RichText=true,Parent=b2})local b9={Option=b0,Frame=b2,Box=b3,BoxStroke=b4,Bar=b5,Check=b6,CheckScale=b7,Label=b8,On=nil,Hover=false}local ca=ay(b2,function()return bw end)b2.MouseEnter:Connect(function()if ax()then return end b9.Hover=true bG(b9,0.15)if b4 and not bz[b0]then ah(b4,{Color=z.StrokeHover},0.15)end end)b2.MouseLeave:Connect(function()b9.Hover=false bG(b9,0.25)if b4 and not bz[b0]then ah(b4,{Color=z.Stroke},0.25)end end)b2.MouseButton1Click:Connect(function()if not ca()then return end if bz[b0]then if not aV and aU.AllowNone==false then bW(false)return end bz[b0]=nil else if not aV then bz={}end bz[b0]=true end bX()if not aV then bW(false)end end)bA[b0]=b9 bH(b9,false)end bO()if by.Open then bN(false)end end bu.MouseButton1Click:Connect(function()for bZ,b_ in ipairs(aW)do if bC(b_)then bz[b_]=true end end bX()end)bv.MouseButton1Click:Connect(function()bz={}bX()end)function by:Set(bZ,b_)bz={}if aV then for b0,b1 in ipairs(type(bZ)=='table'and bZ or{bZ})do bz[b1]=true end elseif bZ~=nil then bz[bZ]=true end bI(by.Open)aF(aY)if not b_ then aJ(aU.Callback,bF())end end function by:Get()return bF()end local function bZ(b_,b0)if type(b_)~='table'or type(b0)~='table'then return b_==b0 end if#b_~=#b0 then return false end for b1,b2 in ipairs(b_)do if b0[b1]~=b2 then return false end end return true end function by:Refresh(b_,b0,b1)local b2=bF()aW=b_ or{}if not b0 then bz={}end bY()bI(false)if not b1 and not bZ(b2,bF())then aJ(aU.Callback,bF())end end function by:_saveValue()local b_=bF()if aV then local b0={}for b1,b2 in ipairs(b_)do b0[b2]=true end for b1 in pairs(bz)do if not b0[b1]then table.insert(b_,b1)end end return b_ end if b_==nil then b_=next(bz)end return b_ end function by:SetOpen(b_)bW(b_==true)end local b_=ay(a7,function()return aX:FindFirstAncestorWhichIsA('ScrollingFrame')end)a7.MouseButton1Click:Connect(function()if b_()then bW(not by.Open)end end)a7.MouseEnter:Connect(function()if not by.Open and not ax()then ah(bb,{Color=z.StrokeHover},0.15)ah(ba,{BackgroundColor3=z.Surface2},0.15)end end)a7.MouseLeave:Connect(function()if not by.Open then ah(bb,{Color=z.Stroke},0.25)ah(ba,{BackgroundColor3=z.Surface},0.25)end end)br:GetPropertyChangedSignal('Text'):Connect(function()bB=string.lower(br.Text)bO()if by.Open then bN(false)end end)by._listeners={function()bW(false)bU()if bR then bR()bR=nil end bi:Destroy()end}a2:_listen('Began',function(b0)if not by.Open then return end if b0.KeyCode==Enum.KeyCode.Escape then bW(false)elseif aw(b0)then local b1=av()if not az(b1,bi)and not az(b1,a7)then bW(false)end end end,by)bY()bI(false)task.defer(bh,true)return m(self,aU,by,aX,'Dropdown')end k._amountSuffixes={k=1e3,m=1e6,b=1e9,t=1e12,qa=1e15,qi=1e18}function k._parseAmount(aU)aU=string.lower(tostring(aU)):gsub('[%s,_%$]','')aU=aU:gsub('kg$',''):gsub('/s$','')local aV=tonumber(aU)if aV then return aV end local aW,aX=aU:match('^(.-)(%a+)$')local aY=aX and k._amountSuffixes[aX]aV=aW and tonumber(aW)if aV and aY then return aV*aY end return nil end function aS:Input(aU)local aV,aW,aX,aY,aZ aU,aV,aW,aX,aY,aZ=aQ(self,aU,{Title='Name',Description='Desc',PlaceholderText='Placeholder',CurrentValue='Default',Value='Default'},'Frame',160,'Input')local a_=aM(self).Compact local a0=a_ and aM(self).Chip+2 or 30 local a1=ai('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,a_ and-14 or-10,0.5,0),Size=UDim2.fromOffset(170,a0),BackgroundColor3=z.Surface,BorderSizePixel=0,Parent=aV})aj(a1,UDim.new(0,6))local a2=ak(a1)local a3=aU.Icon if a3 then aB(a1,a3,z.Muted,UDim2.new(0,8,0.5,0))end local a4=ai('TextBox',{Position=UDim2.fromOffset(a3 and 30 or 8,0),Size=UDim2.new(1,a3 and-38 or-16,1,0),BackgroundTransparency=1,Text=aU.Default or'',PlaceholderText=aU.Placeholder or'',PlaceholderColor3=z.Muted,TextColor3=z.Text,TextSize=a_ and 13 or 14,FontFace=D.Regular,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,TextTruncate=Enum.TextTruncate.None,ClipsDescendants=true,Parent=a1})a1.ClipsDescendants=true local a5=a4.Text local a6=aU.Numeric and k._parseAmount(a5)or nil if aU.Numeric and not a6 then a5=''end local a7=false local a8=(a3 and 30 or 8)+8 local function a9(ba)local bb if a_ then bb=aN(aV,self.Window)else local bc=aV.AbsoluteSize.X/self.Window.Scale.Scale local bd=math.clamp(bc-14-110-20,100,200)local be=a4.TextBounds.X if#a4.Text==0 then be=math.min(a4.TextBounds.X,90)end bb=math.clamp(be+a8+12,90,bd)+(a7 and 8 or 0)bb=math.min(bb,bd+8)end aR(aY,aZ,bb+(a_ and 24 or 20))if ba then a1.Size=UDim2.fromOffset(bb,a0)else ah(a1,{Size=UDim2.fromOffset(bb,a0)},0.18)end end local ba=0 aV:GetPropertyChangedSignal('AbsoluteSize'):Connect(function()if aV.AbsoluteSize.X~=ba then ba=aV.AbsoluteSize.X a9(true)end end)a4:GetPropertyChangedSignal('Text'):Connect(function()a9(false)end)a4:GetPropertyChangedSignal('TextBounds'):Connect(function()a9(false)end)task.defer(a9,true)a4.Focused:Connect(function()a7=true ah(a2,{Color=z.StrokeHover},0.15)a9(false)end)a4.FocusLost:Connect(function(bb)a7=false ah(a2,{Color=z.Stroke},0.15)a9(false)if aU.Numeric then local bc=k._parseAmount(a4.Text)if not bc then a4.Text=a5 return end a5,a6=a4.Text,bc aJ(aU.Callback,bc,bb)return end aJ(aU.Callback,a4.Text,bb)end)return m(self,aU,{Set=function(bb,bc)a4.Text=tostring(bc)if aU.Numeric then local bd=k._parseAmount(a4.Text)if bd then a5,a6=a4.Text,bd else a4.Text=a5 end end aF(aW)end,Get=function()if aU.Numeric then return a6 end return a4.Text end,_saveValue=aU.Numeric and function()return a5 end or nil},aV,'Input')end function aS:Keybind(aU)local aV,aW,aX,aY,aZ aU,aV,aW,aX,aY,aZ=aQ(self,aU,{Title='Name',Description='Desc',CurrentKeybind='Default',Value='Default'},'Frame',110,'Keybind')if type(aU.Default)=='string'then aU.Default=Enum.KeyCode[aU.Default]end local a_=aM(self).Compact local a0=aM(self).Chip local a1=ai('TextButton',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,a_ and-14 or-10,0.5,0),Size=UDim2.fromOffset(44,a0),BackgroundColor3=z.Surface,BorderSizePixel=0,Text='',AutoButtonColor=false,ClipsDescendants=true,Parent=aV})aj(a1,UDim.new(0,6))local a2=ak(a1)local a3=am({Size=UDim2.new(1,0,1,0),TextSize=13,TextColor3=z.Muted,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,Parent=a1})local a4={Value=aU.Default,Listening=false}local function a5(a6)local a7=math.max(a3.TextBounds.X+20,E and 44 or 36)aR(aY,aZ,a7+(a_ and 24 or 20))if a6 then a1.Size=UDim2.fromOffset(a7,a0)else ah(a1,{Size=UDim2.fromOffset(a7,a0)},0.2)end end a3:GetPropertyChangedSignal('TextBounds'):Connect(function()a5(false)end)local function a6()a3.Text=a4.Listening and'...'or aI(a4.Value)ah(a2,{Color=a4.Listening and z.StrokeHover or z.Stroke},0.15)ah(a3,{TextColor3=a4.Listening and z.Accent or z.Muted},0.15)end function a4:Set(a7,a8)local a9=a4.Listening a4.Value=a7 a4.Listening=false a6()if not a9 then aF(aW)end if not a8 then aJ(aU.OnChanged,a7)end end a1.MouseButton1Click:Connect(function()a4.Listening=not a4.Listening a6()end)self.Window:_listen('Began',function(a7,a8)if a7.UserInputType~=Enum.UserInputType.Keyboard then return end if a4.Listening then self.Window._consumedKey=a7.KeyCode self.Window._consumedAt=os.clock()if a7.KeyCode==Enum.KeyCode.Escape then a4.Listening=false a6()else a4:Set(a7.KeyCode)end return end if not a8 and a4.Value~=nil and a7.KeyCode==a4.Value then aJ(aU.Callback,a7.KeyCode)end end,a4)a6()task.defer(a5,true)function a4:Get()return a4.Value end a4._onHide=function()if a4.Listening then a4.Listening=false a6()end end return m(self,aU,a4,aV,'Keybind')end function aS:ColorPicker(aU)local aV=194 local aW,aX,aY aU,aW,aX,aY=aQ(self,aU,{Title='Name',Description='Desc',Color='Default',CurrentValue='Default',Value='Default'},'Frame')aW.ClipsDescendants=true local aZ=aM(self)local a_=aZ.Compact local a0=ai('TextButton',{Size=UDim2.new(1,0,0,aY),BackgroundTransparency=1,Text='',AutoButtonColor=false,Parent=aW})aP(a0,aU.Name or'Color',aU.Desc,140,aZ)local a1=ai('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,a_ and-38 or-34,0.5,0),Size=UDim2.fromOffset(22,22),BorderSizePixel=0,Parent=a0})aj(a1,UDim.new(0,6))ak(a1,z.Stroke)local a2=am({AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,a_ and-68 or-64,0.5,0),Size=UDim2.fromOffset(64,16),TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,TextXAlignment=Enum.TextXAlignment.Right,Parent=a0})local a3=aC(a0,1,a_ and-14 or-12)local a4=ai('Frame',{Position=UDim2.fromOffset(14,aY+2),Size=UDim2.new(1,-28,0,aV-12),BackgroundTransparency=1,Visible=false,Parent=aW})local a5=ai('TextButton',{Size=UDim2.new(1,0,0,118),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Text='',AutoButtonColor=false,Parent=a4})aj(a5,UDim.new(0,8))ak(a5,z.Stroke)local a6=ai('UIGradient',{Color=ColorSequence.new(Color3.new(1,1,1),Color3.new(1,0,0)),Parent=a5})local a7=ai('Frame',{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BorderSizePixel=0,Parent=a5})aj(a7,UDim.new(0,8))ai('UIGradient',{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(1,0)}),Rotation=90,Parent=a7})local function a8(a9,ba)local bb=ai('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(ba,ba),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,ZIndex=3,Parent=a9})aj(bb,UDim.new(1,0))ak(bb,Color3.new(0,0,0),0.7)local bc=ai('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.new(1,-4,1,-4),BorderSizePixel=0,ZIndex=3,Parent=bb})aj(bc,UDim.new(1,0))return bb,bc end local a9,ba=a8(a5,14)local bb=ai('TextButton',{Position=UDim2.fromOffset(0,132),Size=UDim2.new(1,0,0,10),BackgroundColor3=Color3.new(1,1,1),BorderSizePixel=0,Text='',AutoButtonColor=false,Parent=a4})aj(bb,UDim.new(1,0))ai('UIGradient',{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.fromRGB(255,0,0)),ColorSequenceKeypoint.new(1/6,Color3.fromRGB(255,255,0)),ColorSequenceKeypoint.new(2/6,Color3.fromRGB(0,255,0)),ColorSequenceKeypoint.new(3/6,Color3.fromRGB(0,255,255)),ColorSequenceKeypoint.new(4/6,Color3.fromRGB(0,0,255)),ColorSequenceKeypoint.new(5/6,Color3.fromRGB(255,0,255)),ColorSequenceKeypoint.new(1,Color3.fromRGB(255,0,0))}),Parent=bb})local bc,bd=a8(bb,16)bc.Position=UDim2.fromScale(0,0.5)local be=ai('Frame',{Position=UDim2.fromOffset(0,154),Size=UDim2.fromOffset(a_ and 110 or 124,28),BackgroundColor3=z.Surface,BorderSizePixel=0,Parent=a4})aj(be,UDim.new(0,7))local bf=ak(be)local bg=ai('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,6,0.5,0),Size=UDim2.fromOffset(16,16),BorderSizePixel=0,Parent=be})aj(bg,UDim.new(0,4))ak(bg,z.Stroke)local bh=ai('TextBox',{Position=UDim2.fromOffset(30,0),Size=UDim2.new(1,-38,1,0),BackgroundTransparency=1,Text='',TextTruncate=Enum.TextTruncate.None,ClipsDescendants=false,TextColor3=z.Text,TextSize=13,FontFace=D.Regular,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,Parent=be})local bi=am({Position=UDim2.fromOffset(a_ and 118 or 134,154),Size=UDim2.new(1,a_ and-118 or-134,0,28),TextXAlignment=Enum.TextXAlignment.Right,TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,Parent=a4})local bj={Open=false}local bk,bl,bm=Color3.toHSV(aU.Default or z.Accent)local bn=nil local function bo(bp)return string.format('#%02X%02X%02X',math.floor(bp.R*255+0.5),math.floor(bp.G*255+0.5),math.floor(bp.B*255+0.5))end local function bp(bq)local br=Color3.fromHSV(bk,bl,bm)bj.Value=br a1.BackgroundColor3=br bg.BackgroundColor3=br ba.BackgroundColor3=br bd.BackgroundColor3=Color3.fromHSV(bk,1,1)a2.Text=bo(br)a6.Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromHSV(bk,1,1))ah(a9,{Position=UDim2.fromScale(bl,1-bm)},bq,Enum.EasingStyle.Quint)ah(bc,{Position=UDim2.fromScale(bk,0.5)},bq,Enum.EasingStyle.Quint)if not bh:IsFocused()then bh.Text=bo(br)end bi.Text=string.format('%d  %d  %d',math.floor(br.R*255+0.5),math.floor(br.G*255+0.5),math.floor(br.B*255+0.5))end local function bq(br,bs)bp(br)if not bs then aJ(aU.Callback,bj.Value)end end function bj:Set(br,bs)bk,bl,bm=Color3.toHSV(br)bq(0.25,bs)aF(aX)end function bj:Get()return bj.Value end local function br(bs)bj.Open=bs ah(aW,{Size=UDim2.new(1,0,0,bs and(aY+aV)or aY)},0.35,Enum.EasingStyle.Quint)a3:Set(bs)if bs then a4.Visible=true else task.delay(0.35,function()if not bj.Open then a4.Visible=false end end)end end function bj:SetOpen(bs)br(bs==true)end a0.MouseButton1Click:Connect(function()br(not bj.Open)end)local function bs(bt)bl=math.clamp((bt.X-a5.AbsolutePosition.X)/a5.AbsoluteSize.X,0,1)bm=1-math.clamp((bt.Y-a5.AbsolutePosition.Y)/a5.AbsoluteSize.Y,0,1)bq(0.04)end local function bt(bu)bk=math.clamp((bu.X-bb.AbsolutePosition.X)/bb.AbsoluteSize.X,0,0.999)bq(0.04)end a5.InputBegan:Connect(function(bu)if aw(bu)then bn='sv'ah(a9,{Size=UDim2.fromOffset(18,18)},0.2,Enum.EasingStyle.Quint)bs(av())end end)bb.InputBegan:Connect(function(bu)if aw(bu)then bn='hue'ah(bc,{Size=UDim2.fromOffset(20,20)},0.2,Enum.EasingStyle.Quint)bt(av())end end)self.Window:_listen('Changed',function(bu)if not bn or not aA(bu)then return end local bv=av()if bn=='sv'then bs(bv)else bt(bv)end end,bj)self.Window:_listen('Ended',function(bu)if bn and aw(bu)then bn=nil ah(a9,{Size=UDim2.fromOffset(14,14)},0.25,Enum.EasingStyle.Quint)ah(bc,{Size=UDim2.fromOffset(16,16)},0.25,Enum.EasingStyle.Quint)end end,bj)bh.Focused:Connect(function()ah(bf,{Color=z.StrokeHover},0.15)end)bh.FocusLost:Connect(function()ah(bf,{Color=z.Stroke},0.15)local bu,bv,bw=bh.Text:match('^%s*#?(%x%x)(%x%x)(%x%x)%s*$')if bu then bj:Set(Color3.fromRGB(tonumber(bu,16),tonumber(bv,16),tonumber(bw,16)))else bh.Text=bo(bj.Value)end end)bp(0)return m(self,aU,bj,aW,'ColorPicker')end function aS:Stepper(aU)local aV,aW,aX,aY,aZ aU,aV,aW,aX,aY,aZ=aQ(self,aU,{Title='Name',Description='Desc',CurrentValue='Default',Value='Default',Increment='Step'},'Frame',150,'Stepper')local a_=aU.Min or 0 local a0=aU.Max or 100 local a1=aU.Step or 1 local a2=aU.Suffix or''local a3=aL(a_,a0,a1)local a4=aM(self).Compact local a5=aM(self).Chip local a6=ai('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,a4 and-14 or-10,0.5,0),Size=UDim2.fromOffset(0,a5),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=z.Surface,BorderSizePixel=0,Parent=aV})aj(a6,UDim.new(0,6))local a7=ak(a6)ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center,Parent=a6})local function a8(a9,ba)local bb=ai('TextButton',{Size=UDim2.fromOffset(a5,a5),BackgroundTransparency=1,Text=a9,TextColor3=z.Muted,TextSize=18,FontFace=D.Medium,AutoButtonColor=false,LayoutOrder=ba,Parent=a6})bb.MouseEnter:Connect(function()ah(bb,{TextColor3=z.Accent},0.12)end)bb.MouseLeave:Connect(function()ah(bb,{TextColor3=z.Muted},0.2)end)return bb end local a9=a8('\u{2212}',1)local ba=am({Size=UDim2.new(0,30,1,0),TextSize=13,TextColor3=z.Accent,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,LayoutOrder=2,Parent=a6})local bb=a8('+',3)local function bc(bd)local be=math.max(ba.TextBounds.X+12,30)if bd then ba.Size=UDim2.new(0,be,1,0)else ah(ba,{Size=UDim2.new(0,be,1,0)},0.2)end end ba:GetPropertyChangedSignal('TextBounds'):Connect(function()bc(false)end)a6:GetPropertyChangedSignal('AbsoluteSize'):Connect(function()aR(aY,aZ,a6.AbsoluteSize.X/self.Window.Scale.Scale+(a4 and 24 or 20))end)local bd={Value=math.clamp(aU.Default or a_,a_,a0)}local be=a3.snap local bf=false local function bg()ba.Text=a3.format(bd.Value)..a2 ah(a9,{TextTransparency=bd.Value<=a_ and 0.6 or 0},0.15)ah(bb,{TextTransparency=bd.Value>=a0 and 0.6 or 0},0.15)end function bd:Set(bh,bi)bh=be(tonumber(bh)or a_)if bh==bd.Value then return end bd.Value=bh bg()if not bf then aF(aW)end if not bi then aJ(aU.Callback,bh)end end function bd:Get()return bd.Value end local function bh(bi)bf=true bd:Set(bd.Value+bi*a1)bf=false ah(a7,{Color=z.StrokeHover},0.08)task.delay(0.12,function()ah(a7,{Color=z.Stroke},0.2)end)end local function bi(bj,bk)local bl=false bj.InputBegan:Connect(function(bm)if not aw(bm)then return end bl=true bh(bk)task.delay(0.4,function()while bl do bh(bk)task.wait(0.07)end end)end)bj.InputEnded:Connect(function(bm)if aw(bm)then bl=false end end)bj.MouseLeave:Connect(function()bl=false end)end bi(a9,-1)bi(bb,1)bg()task.defer(bc,true)return m(self,aU,bd,aV,'Stepper')end function aS:Progress(aU)aU=l(aU,{Title='Name',Description='Desc',CurrentValue='Default',Value='Default'})local aV=aM(self)local aW=aV.Compact local aX=aW and 6 or 10 local aY,aZ=aO(self,'Frame',(aU.Desc and aV.DescHeight or aV.Height)+aX,aU)aG(aY,aZ)local a_ if aU.Desc then a_=math.floor((aV.DescHeight-(aV.DescGap+aV.DescLine))/2)-2 else a_=aW and 5 or 12 end am({Position=UDim2.fromOffset(14,a_),Size=UDim2.new(1,-110,0,18),Text=aU.Name or'Progress',TextSize=aV.TextSize,Parent=aY})if aU.Desc then am({Position=UDim2.fromOffset(14,a_+aV.DescGap),Size=UDim2.new(1,-110,0,aV.DescLine),Text=aU.Desc,TextSize=aV.DescSize,FontFace=D.Regular,TextColor3=z.Muted,Parent=aY})end local a0=am({AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-14,0,a_),Size=UDim2.fromOffset(90,18),TextXAlignment=Enum.TextXAlignment.Right,TextSize=13,TextColor3=k._color(aU.TextColor)or z.Accent,RichText=true,Parent=aY})local a1=ai('Frame',{Position=UDim2.new(0,14,1,aW and-12 or-16),Size=UDim2.new(1,-28,0,5),BackgroundColor3=z.Surface3,BorderSizePixel=0,Parent=aY})aj(a1,UDim.new(1,0))local a2=ai('Frame',{Size=UDim2.new(0,0,1,0),BackgroundColor3=k._color(aU.Color)or z.Accent,BorderSizePixel=0,Parent=a1})aj(a2,UDim.new(1,0))local a3={Value=math.clamp(aU.Default or 0,0,1)}local a4=aU.Format local function a5(a6)local a7=a3.Value ah(a2,{Size=UDim2.new(a7,0,1,0)},a6,Enum.EasingStyle.Quint)if type(a4)=='function'then a0.Text=k._rich(a4(a7))else a0.Text=string.format('%d%%',math.floor(a7*100+0.5))end end function a3:Set(a6,a7)a6=math.clamp(tonumber(a6)or 0,0,1)if a6==a3.Value then return end a3.Value=a6 a5(0.35)if not a7 then aJ(aU.Callback,a6)end end function a3:Get()return a3.Value end function a3:SetColor(a6)ah(a2,{BackgroundColor3=k._color(a6)or z.Accent},0.25)end function a3:SetTextColor(a6)ah(a0,{TextColor3=k._color(a6)or z.Accent},0.25)end ag(a0,function()a5(0)end)return m(self,aU,a3,aY,'Progress')end function aS:OrderList(aU)aU=l(aU,{Title='Name',Description='Desc',Options='Items',Values='Items'})local aV=aM(self)local aW=aV.Compact local aX=self.Window local aY=E and 40 or 32 local aZ=4 local a_=aY+aZ local a0=E and 34 or 26 local a1=E and 30 or 22 local a2=math.max(math.floor(tonumber(aU.MaxRows)or 6),1)local a3=aU.Numbered~=false local a4=aU.Arrows~=false local a5=aO(self,'Frame',0,aU)a5.AutomaticSize=Enum.AutomaticSize.Y if aW then al(a5,14,14,6,8)else al(a5,14,14,11,12)end ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6),Parent=a5})local a6=tostring(aU.Name or'')am({Size=UDim2.new(1,0,0,18),Text=a6,TextSize=aV.TextSize,Visible=a6~='',LayoutOrder=1,Parent=a5})if aU.Desc then am({Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Text=aU.Desc,TextSize=aV.DescSize,FontFace=D.Regular,TextColor3=z.Muted,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,LayoutOrder=2,Parent=a5})end local a7=ai('ScrollingFrame',{Size=UDim2.new(1,0,0,aY+2),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=E and 4 or 3,ScrollBarImageColor3=z.Accent,ScrollBarImageTransparency=0.4,ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.new(),ScrollingEnabled=false,LayoutOrder=3,Parent=a5})a7:SetAttribute('NoDrag',true)local a8=ai('Frame',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Parent=a7})local a9=am({Size=UDim2.new(1,0,0,aY),Text=tostring(aU.EmptyText or'Nothing to order'),TextSize=13,FontFace=D.Regular,TextColor3=z.Muted,TextXAlignment=Enum.TextXAlignment.Center,Visible=false,Parent=a8})local function ba(bb,bc,bd,be,bf)bf.BackgroundTransparency=1 bf.Text=''bf.AutoButtonColor=false bf.Parent=bb local bg=ai('TextButton',bf)local bh=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=E and UDim2.fromOffset(16,16)or UDim2.fromOffset(14,14),BackgroundTransparency=1,ImageColor3=z.Muted,ScaleType=Enum.ScaleType.Fit,Parent=bg})aq(bh,bc)if bh.Image~=''then return bg,{Object=bh,Color='ImageColor3',Fade='ImageTransparency'}end bh:Destroy()local bi=am({Size=UDim2.fromScale(1,1),Text=bd,TextSize=18,TextColor3=z.Muted,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,Rotation=be,Parent=bg})return bg,{Object=bi,Color='TextColor3',Fade='TextTransparency'}end local function bb(bc,bd,be,bf)ah(bc.Object,{[bc.Color]=bd,[bc.Fade]=be},bf)end local bc={}local bd={}local be={}local bf=nil local bg,bh local function bi(bj)return 1+(bj-1)*a_ end local function bj()local bk={}for bl,bm in ipairs(bd)do bk[bl]=bm.Value end return bk end local function bk(bl)local bm=#bd for bn,bo in ipairs(bd)do bo.Index.Text=tostring(bn)if bo~=bf then ah(bo.Frame,{Position=UDim2.fromOffset(3,bi(bn))},bl and 0 or 0.22,Enum.EasingStyle.Quint)end if bo.UpIcon then ah(bo.UpIcon.Object,{[bo.UpIcon.Fade]=bn==1 and 0.7 or 0},bl and 0 or 0.15)ah(bo.DownIcon.Object,{[bo.DownIcon.Fade]=bn==bm and 0.7 or 0},bl and 0 or 0.15)end end end local function bl()local bm=#bd local bn=math.max(bm,1)*a_-aZ+2 local bo=math.clamp(bm,1,a2)local bp=bo*a_-aZ+2 local bq=bm>a2 a7.Size=UDim2.new(1,0,0,bp)a7.CanvasSize=UDim2.fromOffset(0,bn)a8.Size=UDim2.new(1,bq and-8 or 0,0,bn)if not bf then a7.ScrollingEnabled=bq end a9.Visible=bm==0 local br=math.max(bn-bp,0)if a7.CanvasPosition.Y>br then a7.CanvasPosition=Vector2.new(0,br)end end local function bm(bn)bc.Value=bj()if not bn then aJ(aU.Callback,bj())end end local function bn()if a7.ScrollingEnabled then return a7 end return a5:FindFirstAncestorWhichIsA('ScrollingFrame')end local function bo(bp)local bq=ai('Frame',{Size=UDim2.new(1,-6,0,aY),BackgroundColor3=z.Surface,BorderSizePixel=0,Parent=a8})aj(bq,UDim.new(0,7))local br={Value=bp,Frame=bq}br.Stroke=ak(bq)br.Scale=ai('UIScale',{Parent=bq})local bs bs,br.GripIcon=ba(bq,'grip-vertical','=',0,{Size=UDim2.new(0,a0,1,0)})local bt=a0 br.Index=am({Position=UDim2.fromOffset(bt,0),Size=UDim2.new(0,22,1,0),TextSize=12,TextColor3=z.Accent,TextTruncate=Enum.TextTruncate.None,Visible=a3,Parent=bq})if a3 then bt+=22 end local bu=a4 and a1*2+8 or 10 br.Text=am({Position=UDim2.fromOffset(bt,0),Size=UDim2.new(1,-(bt+bu),1,0),Text=tostring(bp),TextSize=13,Parent=bq})local bv={}if a4 then local bw,bx bw,br.UpIcon=ba(bq,'chevron-up','\u{203a}',-90,{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-(a1+6),0,0),Size=UDim2.new(0,a1,1,0)})bx,br.DownIcon=ba(bq,'chevron-down','\u{203a}',90,{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-4,0,0),Size=UDim2.new(0,a1,1,0)})for by,bz in pairs({[bw]=-1,[bx]=1})do local bA=bz<0 and br.UpIcon or br.DownIcon local bB=ay(by,bn)by.MouseEnter:Connect(function()if not ax()then ah(bA.Object,{[bA.Color]=z.Accent},0.12)end end)by.MouseLeave:Connect(function()ah(bA.Object,{[bA.Color]=z.Muted},0.2)end)by.MouseButton1Click:Connect(function()if bB()then bg(br,bz)end end)table.insert(bv,by)end end bs.InputBegan:Connect(function(bw)if aw(bw)then bh(br)end end)bq.InputBegan:Connect(function(bw)if bw.UserInputType~=Enum.UserInputType.MouseButton1 then return end local bx=av()for by,bz in ipairs(bv)do if az(bx,bz)then return end end bh(br)end)bq.MouseEnter:Connect(function()if not ax()and br~=bf then ah(br.Stroke,{Color=z.StrokeHover},0.12)bb(br.GripIcon,z.Text,0,0.12)end end)bq.MouseLeave:Connect(function()if br~=bf then ah(br.Stroke,{Color=z.Stroke},0.25)bb(br.GripIcon,z.Muted,0,0.25)end end)return br end local function bp(bq)local br={}for bs,bt in ipairs(bd)do br[bt.Value]=br[bt.Value]or{}table.insert(br[bt.Value],bt)end local bs={}for bt,bu in ipairs(bq)do local bv=br[bu]local bw=bv and table.remove(bv,1)if not bw then bw=bo(bu)bw.Frame.Position=UDim2.fromOffset(3,bi(bt))end bs[bt]=bw end for bt,bu in pairs(br)do for bv,bw in ipairs(bu)do bw.Frame:Destroy()end end bd=bs end local function bq(br,bs)local bt={}for bu,bv in ipairs(br)do bt[bv]=(bt[bv]or 0)+1 end local bu={}for bv,bw in ipairs({bs,br})do for bx,by in ipairs(bw)do if(bt[by]or 0)>0 then bt[by]-=1 table.insert(bu,by)end end end return bu end local function br(bs)local bt=bi(bs)-1 local bu=a7.AbsoluteWindowSize.Y/aX.Scale.Scale local bv=a7.CanvasPosition.Y if bt<bv then bv=bt elseif bt+aY+2>bv+bu then bv=bt+aY+2-bu end if bv~=a7.CanvasPosition.Y then ah(a7,{CanvasPosition=Vector2.new(0,math.max(bv,0))},0.2)end end function bg(bs,bt)if bf then return end local bu=table.find(bd,bs)local bv=bu and bu+bt if not bv or bv<1 or bv>#bd then return end bd[bu],bd[bv]=bd[bv],bd[bu]bk(false)ah(bs.Stroke,{Color=z.Accent},0.08)task.delay(0.18,function()if bs~=bf then ah(bs.Stroke,{Color=z.Stroke},0.3)end end)br(bv)bm(false)end local bs,bt=0,nil local bu,bv,bw=nil,nil,nil local function bx(by)local bz=aX.Scale.Scale local bA=(by.Y-bs-a7.AbsolutePosition.Y)/bz+a7.CanvasPosition.Y bA=math.clamp(bA,bi(1),bi(#bd))bf.Frame.Position=UDim2.fromOffset(3,bA)local bB=math.clamp(math.floor((bA-1)/a_+0.5)+1,1,#bd)local bC=table.find(bd,bf)if bC~=bB then table.remove(bd,bC)table.insert(bd,bB,bf)bk(false)end end local function by(bz)if not bf or not bt then return end local bA=aX.Scale.Scale local bB=a7.AbsolutePosition.Y local bC=bB+a7.AbsoluteSize.Y local bD=aY*bA local bE=0 if bt.Y<bB+bD then bE=-(bB+bD-bt.Y)/bD elseif bt.Y>bC-bD then bE=(bt.Y-(bC-bD))/bD end if bE==0 then return end local bF=math.max(a7.CanvasSize.Y.Offset-a7.AbsoluteWindowSize.Y/bA,0)local bG=math.clamp(a7.CanvasPosition.Y+math.clamp(bE,-1.5,1.5)*360*bz,0,bF)if bG~=a7.CanvasPosition.Y then a7.CanvasPosition=Vector2.new(0,bG)bx(bt)end end function bh(bz)if bf or#bd<2 or bc._destroyed then return end bf=bz bu=table.clone(bd)bt=av()bs=bt.Y-bz.Frame.AbsolutePosition.Y bz.Frame.ZIndex=5 ah(bz.Frame,{BackgroundColor3=z.Surface3},0.12)ah(bz.Stroke,{Color=z.Accent},0.12)ah(bz.Scale,{Scale=1.02},0.18,Enum.EasingStyle.Back)bb(bz.GripIcon,z.Accent,0,0.12)a7.ScrollingEnabled=false local bA=a5:FindFirstAncestorWhichIsA('ScrollingFrame')if bA and bA.ScrollingEnabled then bw=bA bA.ScrollingEnabled=false end bv=aX:_listen('Render',by)end local function bz(bA)local bB=bf if not bB then return end bf=nil bt=nil if bv then bv()bv=nil end if bw then bw.ScrollingEnabled=true bw=nil end ah(bB.Frame,{BackgroundColor3=z.Surface},0.2)ah(bB.Stroke,{Color=z.Stroke},0.25)ah(bB.Scale,{Scale=1},0.2)bb(bB.GripIcon,z.Muted,0,0.25)task.delay(0.22,function()if bB~=bf then bB.Frame.ZIndex=1 end end)bk(false)bl()for bC,bD in ipairs(bd)do if bu[bC]~=bD then bm(bA)break end end end aX:_listen('Changed',function(bA)if bf and aA(bA)then bt=av()bx(bt)end end,bc)aX:_listen('Ended',function(bA)if bf and aw(bA)then bz(false)end end,bc)table.insert(bc._listeners,function()bz(true)end)bc._onHide=function()bz(false)end function bc:Set(bA,bB)if type(bA)~='table'then return end bz(true)be=table.clone(bA)bp(bq(bj(),be))bk(false)bl()bm(bB)end function bc:Get()return bj()end function bc:Refresh(bA,bB,bC)bz(true)bA=type(bA)=='table'and table.clone(bA)or{}if bB~=false then bA=bq(bA,bc:_saveValue())else be={}end bp(bA)bk(false)bl()bm(bC)end function bc:_saveValue()local bA=bj()local bB={}for bC,bD in ipairs(bA)do bB[bD]=(bB[bD]or 0)+1 end for bC,bD in ipairs(be)do if(bB[bD]or 0)>0 then bB[bD]-=1 else table.insert(bA,bD)end end return bA end bp(type(aU.Items)=='table'and aU.Items or{})bk(true)bl()bc.Value=bj()return m(self,aU,bc,a5,'OrderList')end for aU,aV in pairs(table.clone(aS))do if type(aV)=='function'and aU:sub(1,1)~='_'and aU:sub(1,6)~='Create'then aS['Create'..aU]=aV end end local function aU()local aV pcall(function()if typeof(identifyexecutor)=='function'then aV=(identifyexecutor())elseif typeof(getexecutorname)=='function'then aV=getexecutorname()end end)if type(aV)=='string'and#aV>0 then return aV end return d:IsStudio()and'Studio'or'Unknown'end local function aV(aW)local aX=aU()local aY=aW.SupportedExecutors if type(aY)=='table'then local aZ=string.lower(aX)for a_,a0 in ipairs(aY)do if string.find(aZ,string.lower(tostring(a0)),1,true)then return aX,true,'Your executor is supported and fully compatible.'end end return aX,false,'Not on the supported list. Some features may not work.'end local aZ={{'writefile',writefile},{'readfile',readfile},{'getcustomasset',getcustomasset},{'setclipboard',setclipboard or toclipboard},{'request',request or http_request or(syn and syn.request)}}local a_={}for a0,a1 in ipairs(aZ)do if type(a1[2])~='function'then table.insert(a_,a1[1])end end if#a_==0 then return aX,true,'Your executor is supported and fully compatible.'end return aX,false,'Missing '..table.concat(a_,', ')..'. Some features may not work.'end local aW={}function aW.Path(aX)return tostring(aX)..'/unsupported_skip.txt'end function aW.Available()return type(writefile)=='function'and type(readfile)=='function'and type(isfile)=='function'end function aW.Saved(aX,aY)if not aW.Available()then return false end local aZ=aW.Path(aX)local a_,a0=pcall(function()return isfile(aZ)and readfile(aZ)or nil end)return a_ and a0==aY end function aW.Write(aX,aY,aZ)if not aW.Available()then return false end return pcall(function()if type(isfolder)=='function'and type(makefolder)=='function'then local a_=''for a0 in tostring(aX):gmatch('[^/\\]+')do a_=a_==''and a0 or a_..'/'..a0 if not isfolder(a_)then makefolder(a_)end end end writefile(aY,aZ)end)end function aW.Save(aX,aY)return aW.Write(aX,aW.Path(aX),aY)end function aW.DisclaimerKey(aX)if aX.Id~=nil then return(tostring(aX.Id):gsub('[\r\n]',' '))end local aY=tostring(aX.Title)..'\0'..tostring(aX.Text)local aZ=5381 for a_=1,#aY do aZ=(aZ*33+aY:byte(a_))%4294967296 end return string.format('%08x',aZ)end function aW.DisclaimerAccepted(aX,aY)if not aW.Available()then return false end local aZ=tostring(aX)..'/disclaimers.txt'local a_,a0=pcall(function()return isfile(aZ)and readfile(aZ)or''end)if not a_ or type(a0)~='string'then return false end for a1 in a0:gmatch('[^\r\n]+')do if a1==aY then return true end end return false end function aW.AcceptDisclaimer(aX,aY)if aW.DisclaimerAccepted(aX,aY)then return true end local aZ=tostring(aX)..'/disclaimers.txt'local a_,a0=pcall(function()return isfile(aZ)and readfile(aZ)or''end)a0=a_ and type(a0)=='string'and a0 or''if a0~=''and not a0:match('\n$')then a0 ..='\n'end return aW.Write(aX,aZ,a0..aY..'\n')end local aX=nil local function aY()if aX==nil then local aZ,a_=pcall(function()return h:GetProductInfo(game.PlaceId)end)aX=aZ and type(a_)=='table'and a_ or false end return aX or nil end local function aZ()local a_=aY()if a_ and a_.Name then return a_.Name end return d:IsStudio()and'Studio'or'Unknown game'end local a_={US='United States',GB='United Kingdom',DE='Germany',FR='France',NL='Netherlands',SG='Singapore',JP='Japan',AU='Australia',BR='Brazil',IN='India',HK='Hong Kong',CA='Canada'}local function a0(a1)task.spawn(function()local a2=request or http_request or(syn and syn.request)or(http and http.request)local a3 if type(a2)=='function'then pcall(function()local a4=a2({Url='https://ipinfo.io/json',Method='GET'})local a5=type(a4)=='table'and(a4.Body or a4.body)or nil if type(a5)=='string'then local a6=e:JSONDecode(a5)if type(a6)=='table'and a6.country then local a7=a_[a6.country]or a6.country a3=a6.city and(a6.city..', '..a7)or a7 end end end)end a1(a3 or'Unavailable')end)end local a1=setmetatable({},{__index=function(a1,a2)if a2=='Success'or a2=='Warning'or a2=='Error'then return z[a2]end return nil end})local a2={}a2.__index=a2 function k.Window(a3,a4)a4=l(a4,{Name='Title',LoadingSubtitle='Subtitle',ToggleUIKeybind='Keybind'})if type(a4.Keybind)=='string'then a4.Keybind=Enum.KeyCode[a4.Keybind]end local a5=a4.Size or UDim2.fromOffset(760,520)local a6=a4.Keybind or Enum.KeyCode.RightControl local a7=setmetatable({Tabs={},CurrentTab=nil,Open=true,Keybind=a6,_connections={},_controls={},_inputListeners={Began={},Changed={},Ended={},Render={}},_frameSteps={},_destroyed=false,_identity={Names={},Avatars={}},_pinned={},Minimized=false,_hideName=false,_hideAvatar=false,Title=a4.Title or'Keshav Doom Hub',_logoIcon=a4.Icon or A.Logo,_sessionStart=os.clock(),_islandLocked=a4.IslandDraggable==false},a2)local a8=type(a4.ConfigurationSaving)=='table'and a4.ConfigurationSaving or{}a7.ConfigFolder=a8.FolderName or'AirflowUI'a7.ConfigName=a8.FileName a7._configListeners={}a7._pendingFlags={}local a9=a4.DefaultTheme or a4.Theme if a9~=nil then k.DefaultTheme=a9 end a7:_applyDefaultTheme()a7._uiScale=math.clamp(tonumber(a4.UIScale)or 1,0.6,1.5)a7._adaptive=a4.AdaptiveSize~=false a7.UIScale=a7._uiScale if a4.Density~=nil then k:SetDensity(a4.Density)end if a4.CornerRadius~=nil then k:SetCornerRadius(a4.CornerRadius,true)end local function ba(bb)return function(...)for bc,bd in ipairs(a7._inputListeners[bb])do bd(...)end end end local bb=ba('Render')table.insert(a7._connections,d.RenderStepped:Connect(function(bc)bb(bc)for bd,be in ipairs(a7._frameSteps)do be(bc)end end))table.insert(a7._connections,b.InputBegan:Connect(ba('Began')))table.insert(a7._connections,b.InputChanged:Connect(ba('Changed')))table.insert(a7._connections,b.InputEnded:Connect(ba('Ended')))local bc=ai('ScreenGui',{Name=a4.Name or'AirflowUI',IgnoreGuiInset=true,ResetOnSpawn=false,DisplayOrder=999,ZIndexBehavior=Enum.ZIndexBehavior.Sibling})a7.Gui=bc local bd=ai('Frame',{Name='Window',AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=a5,BackgroundTransparency=1,Parent=bc})a7.Root=bd local be=ai('UIScale',{Parent=bd})a7.Scale=be local bf=ai('ImageLabel',{Position=UDim2.fromOffset(-25,-25),Size=UDim2.new(1,50,1,50),BackgroundTransparency=1,Image=A.Shadow,ImageColor3=Color3.new(0,0,0),ImageTransparency=0.6,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(49,49,450,450),Parent=bd})a7.Shadow=bf a7._shadowRest=0.6 local bg=ai('CanvasGroup',{Name='Fader',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,GroupTransparency=1,ZIndex=2,Parent=bd})a7._fader=bg a7._bodyAlpha=1 local bh=ai('Frame',{Name='Body',Size=UDim2.fromScale(1,1),BackgroundColor3=z.Background,BorderSizePixel=0,ClipsDescendants=true,ZIndex=2,Parent=bg})a7.Body=bh aj(bh,UDim.new(0,10))a7.BodyStroke=ak(bh,z.Stroke)ao(bh)a7._backgroundImage=ai('ImageLabel',{Name='BackgroundImage',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ScaleType=Enum.ScaleType.Crop,ImageTransparency=1,Visible=false,ZIndex=0,Parent=bh})aj(a7._backgroundImage,UDim.new(0,10))a7.BackgroundTransparency=math.clamp(tonumber(a4.BackgroundTransparency)or 0.35,0,1)a7._backgroundGeneration=0 local bi=ai('Frame',{Name='Sidebar',Size=UDim2.new(0,F,1,0),BackgroundTransparency=1,BorderSizePixel=0,ClipsDescendants=true,Parent=bh})a7.Sidebar=bi local bj=ai('Frame',{Name='Fill',Size=UDim2.new(1,24,1,0),BackgroundColor3=z.Surface,BorderSizePixel=0,ZIndex=0,Parent=bi})aj(bj,UDim.new(0,10))a7.SidebarFill=bj ai('Frame',{Name='Divider',AnchorPoint=Vector2.new(1,0),Position=UDim2.fromScale(1,0),Size=UDim2.new(0,1,1,0),BackgroundColor3=z.Stroke,BorderSizePixel=0,ZIndex=2,Parent=bi})local bk=ai('Frame',{Name='Header',Size=UDim2.new(1,0,0,G),BackgroundTransparency=1,Parent=bi})local bl=ai('ImageLabel',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,14,0.5,0),Size=UDim2.fromOffset(32,32),BackgroundTransparency=1,Image='',ImageColor3=z.Accent,ScaleType=Enum.ScaleType.Fit,Parent=bk})aq(bl,a4.Icon or A.Logo,true)local bm=a4.Version or a4.Subtitle am({Position=UDim2.new(0,56,0.5,bm and-15 or-9),Size=UDim2.new(1,-68,0,18),Text=a7.Title,TextSize=14,FontFace=D.Bold,Parent=bk})if bm then am({Position=UDim2.new(0,56,0.5,3),Size=UDim2.new(1,-68,0,14),Text=tostring(bm),TextSize=11,FontFace=D.Regular,TextColor3=z.Muted,Parent=bk})end local bn=a4.Profile~=false local bo=ai('ScrollingFrame',{Name='Tabs',Position=UDim2.fromOffset(0,G),Size=UDim2.new(1,0,1,-(G+(bn and M+4 or 12))),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.Y,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),Parent=bi})a7.TabList=bo local bp=ai('Frame',{Position=UDim2.fromOffset(8,2),Size=UDim2.new(1,-16,0,H),BackgroundColor3=z.Surface3,BackgroundTransparency=0.35,BorderSizePixel=0,Visible=false,Parent=bo})aj(bp,UDim.new(0,7))local bq=ai('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0),Size=UDim2.fromOffset(2,14),BackgroundColor3=z.Accent,Visible=false,BorderSizePixel=0,Parent=bp})aj(bq,UDim.new(1,0))a7._indicatorPill=bq a7.Indicator=bp local br=ai('Frame',{Name='Stack',Position=UDim2.fromOffset(8,2),Size=UDim2.new(1,-16,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,ZIndex=2,Parent=bo})ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,2),Parent=br})a7._tabStack=br a7:_overflowHint(bi,bo,br,true,z.Surface)if bn then a7:_buildProfile(bi)end local bs=ai('Frame',{Name='Content',Position=UDim2.fromOffset(F+1,0),Size=UDim2.new(1,-(F+1),1,0),BackgroundTransparency=1,ClipsDescendants=true,Parent=bh})a7.Content=bs a7:_sidebarResize(bi,tonumber(a4.SidebarWidth)or F)a7._outLayer=ai('CanvasGroup',{Name='TransitionOut',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Visible=false,ZIndex=2,Parent=bs})a7._inLayer=ai('CanvasGroup',{Name='TransitionIn',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Visible=false,ZIndex=3,Parent=bs})local bt=ai('TextButton',{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-14,0,14),Size=UDim2.fromOffset(34,34),BackgroundColor3=z.Surface2,BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=5,Parent=bs})bt:SetAttribute('NoDrag',true)local bu=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(20,20),BackgroundTransparency=1,ImageColor3=z.Muted,ScaleType=Enum.ScaleType.Fit,Parent=bt})aq(bu,'minimize-2')bt.MouseEnter:Connect(function()ah(bu,{ImageColor3=z.Text,Size=UDim2.fromOffset(18,18)},0.2,Enum.EasingStyle.Quint)end)bt.MouseLeave:Connect(function()ah(bu,{ImageColor3=z.Muted,Size=UDim2.fromOffset(20,20)},0.25,Enum.EasingStyle.Quint)end)bt.MouseButton1Click:Connect(function()a7:Minimize()end)a7.MinimizeButton=bt if a4.Search~=false then a7:_buildSearch(bs)end local bv=ai('Frame',{Name='Notifications',AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-20,1,-20),Size=UDim2.new(0,280,1,-40),BackgroundTransparency=1,Parent=bc})local function bw()bv.Size=UDim2.new(0,math.min(280,bc.AbsoluteSize.X-40),1,-40)end table.insert(a7._connections,bc:GetPropertyChangedSignal('AbsoluteSize'):Connect(bw))ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Bottom,Padding=UDim.new(0,4),Parent=bv})a7.NotifyHolder=bv a7._notifyOrder=0 a7._toasts={}a7.MaxNotifications=a4.MaxNotifications or 4 a7._controlsDirty=true table.insert(a7._connections,bh.DescendantAdded:Connect(function()a7._controlsDirty=true end))table.insert(a7._connections,bh.DescendantRemoving:Connect(function()a7._controlsDirty=true end))a7:SetDragStyle(a4.DragStyle or(a4.DragSkeleton==false and'Off'or'Outline'))a7:SetIslandStyle(a4.IslandStyle)if a4.Transparent then a7:SetTransparent(true)end if a4.Background then task.spawn(a7.SetBackground,a7,a4.Background)end a7:_enableDrag()a7.MaxSize=a4.MaxSize a7.KeepOnScreen=a4.KeepOnScreen~=false a7:_enableResize(a4.MinSize or Vector2.new(480,360))if a4.SaveSize~=false then local bx=a7 local by={_type='WindowSize',_listeners={}}function by:Get()local bz=bx:GetSize()return{Width=bz.X,Height=bz.Y}end function by:Set(bz)if type(bz)=='table'and tonumber(bz.Width)and tonumber(bz.Height)then bx:SetSize(Vector2.new(tonumber(bz.Width),tonumber(bz.Height)))end end local bz=type(a4.SaveSize)=='string'and a4.SaveSize or'__WindowSize'k.Flags[bz]=by a7:_flagCreated(bz,by)end table.insert(a7._connections,b.InputBegan:Connect(function(bx,by)if by then return end if bx.UserInputType==Enum.UserInputType.Keyboard and bx.KeyCode==a7.Keybind then task.defer(function()local bz=a7._consumedKey==bx.KeyCode and os.clock()-(a7._consumedAt or 0)<0.2 a7._consumedKey=nil if not bz and not a7._destroyed then if a7.Minimized then a7:Restore()else a7:Toggle(not a7.Open)end end end)end end))pcall(function()if typeof(syn)=='table'and typeof(syn.protect_gui)=='function'then syn.protect_gui(bc)end end)bc.Parent=a4.Parent or as()be.Scale=0.9 bf.ImageTransparency=1 a7.BodyStroke.Transparency=1 bd.Visible=false a7:_fitToScreen(true)table.insert(a7._connections,bc:GetPropertyChangedSignal('AbsoluteSize'):Connect(function()a7:_fitToScreen()a7:_clampToScreen()end))local bx=a4.ToggleButton if bx==nil or bx==true then bx={}end if type(bx)=='table'then a7:_createToggleButton(bx)end local by=a7.ToggleButton~=nil and a7:_toggleButtonAllowed()if(a4.OpenButton~=nil and a4.OpenButton~=false)or(a4.OpenButton==nil and E and not by)then a7:_createOpenButton(type(a4.OpenButton)=='table'and a4.OpenButton or{})end if a4.Backdrop~=false then a7:_buildBackdrop(type(a4.Backdrop)=='table'and a4.Backdrop or{})end a7._introDone=false table.insert(k.Windows,a7)if a4.Home~=false then a7:_buildHome(type(a4.Home)=='table'and a4.Home or{})end local bz=a4.Loading if type(bz)=='table'then a4.LoadingDuration=bz.Duration or a4.LoadingDuration a4.LoadingText=bz.Text or bz.Subtitle or a4.LoadingText a4.LoadingSteps=bz.Steps or a4.LoadingSteps a4.LoadingTitle=bz.Title or a4.LoadingTitle bz=bz.Enabled~=false end local bA={}local bB=a4.UnsupportedExecutor if bB~=false then bB=type(bB)=='table'and bB or{}local bC=a4.SupportedExecutors or(type(a4.Home)=='table'and a4.Home.SupportedExecutors or nil)local bD,bE,bF=aV({SupportedExecutors=bC})if not bE and not aW.Saved(a7.ConfigFolder,bD)then local bG=bB.Block==true local bH=a7.ConfigFolder table.insert(bA,{Title=bB.Title or'Unsupported executor',Subtitle=bD,Text=bG and((bB.Text or bF).." This script can't run here.")or(bB.Text or bF),Icon='shield-alert',Color=z.Warning,ContinueText='Continue anyway',ExitText='Exit',Block=bG,RememberText="Don't ask again on this executor",Remember=function()aW.Save(bH,bD)end})end end local bC=a4.Disclaimer or a4.Disclaimers if type(bC)=='string'or(type(bC)=='table'and(bC.Title~=nil or bC.Text~=nil))then bC={bC}end if type(bC)=='table'then for bD,bE in ipairs(bC)do if type(bE)=='string'then bE={Text=bE}end if type(bE)=='table'then local bF=aW.DisclaimerKey(bE)local bG=a7.ConfigFolder local bH=bE.Block==true local bI=bE.Remember~=false and not bH if not(bI and aW.DisclaimerAccepted(bG,bF))then local bJ=bE.Callback table.insert(bA,{Title=bE.Title or'Disclaimer',Subtitle=bE.Subtitle,Text=bE.Text or'',Icon=bE.Icon or'info',Color=bE.Color or z.Accent,ContinueText=bE.AcceptText or'I understand',ExitText=bE.DeclineText==nil and'Exit'or bE.DeclineText,RememberText=bI and(bE.RememberText or"Don't show again")or nil,Remember=function()aW.AcceptDisclaimer(bG,bF)end,Callback=type(bJ)=='function'and bJ or nil,Block=bH})end end end end if#bA>0 then a4._prompts=bA end if bz==false and a4._prompts then a4.LoadingDuration=a4.LoadingDuration or 0.5 bz=true end if bz==false then task.defer(function()a7:_playIntro()end)else a7:_showLoader(a4)end return a7 end k.CreateWindow=k.Window function k:Notify(a3)local a4=k.Windows[#k.Windows]if a4 then return a4:Notify(a3)end end function k:Confirm(a3)local a4=k.Windows[#k.Windows]if a4 then return a4:Confirm(a3)end end function k:Dialog(a3)local a4=k.Windows[#k.Windows]if a4 then return a4:Dialog(a3)end end local function a3(a4,a5,a6)local a7=a4 while a7 and a7~=a5 and a7:IsA('GuiObject')do if not a7.Visible then return false end local a8=a7.Parent if a8 and a8~=a5 and a8:IsA('GuiObject')and(a8.ClipsDescendants or a8:IsA('ScrollingFrame'))and not az(a6,a8)then return false end a7=a8 end return true end function a2:_refreshControls()local a4={}for a5,a6 in ipairs(self.Body:GetDescendants())do if a6:IsA('GuiButton')or a6:IsA('TextBox')or a6:GetAttribute('NoDrag')then table.insert(a4,a6)end end self._controls=a4 self._controlsDirty=false end function a2:_overControl(a4)if self._dialog or self:_overPopout(a4)then return true end if self._controlsDirty then self:_refreshControls()end for a5,a6 in ipairs(self._controls)do if a6.Parent and az(a4,a6)and a3(a6,self.Body,a4)then return true end end return false end function a2:_tooltipCard()if self._tip then return self._tip end local a4=ai('CanvasGroup',{Name='Tooltip',Size=UDim2.fromOffset(0,0),BackgroundTransparency=1,GroupTransparency=1,Visible=false,ZIndex=60,Parent=self.Gui})local a5=ai('UIScale',{Parent=a4})local a6=4 local a7=ai('Frame',{Position=UDim2.fromOffset(a6,a6),Size=UDim2.fromOffset(0,0),AutomaticSize=Enum.AutomaticSize.XY,BackgroundTransparency=1,Parent=a4})ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,2),Parent=a7})local function a8(a9)ai('UIStroke',{Color=Color3.new(0,0,0),Transparency=0.35,Thickness=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Contextual,Parent=a9})end local a9=ai('Frame',{Size=UDim2.fromOffset(0,18),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,LayoutOrder=1,Parent=a7})ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6),Parent=a9})local ba=ai('ImageLabel',{Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,ImageColor3=z.Accent,ScaleType=Enum.ScaleType.Fit,LayoutOrder=1,Parent=a9})local bb=am({Size=UDim2.fromOffset(0,18),AutomaticSize=Enum.AutomaticSize.X,TextSize=13,FontFace=D.Bold,TextTruncate=Enum.TextTruncate.None,LayoutOrder=2,Parent=a9})a8(bb)local bc=am({Size=UDim2.fromOffset(0,0),AutomaticSize=Enum.AutomaticSize.XY,TextSize=12,FontFace=D.Medium,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,LineHeight=1.1,LayoutOrder=2,Parent=a7})a8(bc)ai('UISizeConstraint',{MaxSize=Vector2.new(240,math.huge),Parent=bc})local function bd()local be=math.max(a5.Scale,0.01)local bf=a7.AbsoluteSize/be a4.Size=UDim2.fromOffset(bf.X+a6*2,bf.Y+a6*2)end a7:GetPropertyChangedSignal('AbsoluteSize'):Connect(bd)local be={Holder=a4,Scale=a5,Pad=a6,Head=a9,Icon=ba,Title=bb,Body=bc,Shown=false,Fit=bd}self._tip=be self:_listen('Render',function(bf)local bg=self._tipOwner if not bg then return end local bh=bg._frame if bg._destroyed or not self.Open or self.Minimized or not bh or not bh.Parent or(bg._isShown and not bg:_isShown())or not a3(bh,self.Body,bh.AbsolutePosition+bh.AbsoluteSize/2)then self:_hideTooltip()return end local bi=av()-self.Gui.AbsolutePosition local bj=be.Pad*a5.Scale local bk=a4.AbsoluteSize-Vector2.one*bj*2 local bl=self.Gui.AbsoluteSize local bm,bn if be.Touch then bm,bn=bi.X-bk.X/2,bi.Y-bk.Y-30 else bm,bn=bi.X+14,bi.Y+20 if bm+bk.X>bl.X-8 then bm=bi.X-bk.X-10 end if bn+bk.Y>bl.Y-8 then bn=bi.Y-bk.Y-12 end end local bo=Vector2.new(math.clamp(bm,8,math.max(8,bl.X-bk.X-8)),math.clamp(bn,8,math.max(8,bl.Y-bk.Y-8)))local bp=be.Position if not bp or be.Snap then bp=bo+Vector2.new(0,6)be.Snap=false else bp=bp:Lerp(bo,math.min(bf*22,1))end be.Position=bp a4.Position=UDim2.fromOffset(math.floor(bp.X-bj+0.5),math.floor(bp.Y-bj+0.5))end)self:_listen('Began',function(bf)if self._tipOwner and not be.Touch and(bf.UserInputType==Enum.UserInputType.MouseButton1 or bf.UserInputType==Enum.UserInputType.MouseButton2 or bf.UserInputType==Enum.UserInputType.Keyboard)then self:_hideTooltip()end end)return be end function a2:_showTooltip(a4,a5)local a6=a4._tooltip local a7,a8,a9 if type(a6)=='table'then a7,a8,a9=a6.Text or a6.Content or a6.Desc,a6.Title or a6.Name,a6.Icon elseif a6~=nil and a6~=false then a7=tostring(a6)end if(a7==nil or a7=='')and(a8==nil or a8=='')then return end local ba=self:_tooltipCard()ba.Title.Text=a8 or''ba.Title.Visible=a8~=nil and a8~=''ba.Icon.Visible=a9~=nil if a9~=nil then aq(ba.Icon,a9)end ba.Head.Visible=ba.Title.Visible or a9~=nil ba.Body.Text=a7 or''ba.Body.Visible=a7~=nil and a7~=''ba.Fit()ba.Body.TextColor3=z.Text ba.Scale.Scale=math.max(self.Scale.Scale,0.75)ba.Touch=a5==true local bb=ba.Shown self._tipOwner=a4 ba.Shown=true ba.Generation=(ba.Generation or 0)+1 local bc=ba.Holder if not bb then ba.Snap=true bc.Visible=true bc.GroupTransparency=1 ba.Scale.Scale=ba.Scale.Scale*0.96 end ah(bc,{GroupTransparency=0},0.14,Enum.EasingStyle.Quad)ah(ba.Scale,{Scale=math.max(self.Scale.Scale,0.75)},0.18,Enum.EasingStyle.Back)end function a2:_hideTooltip(a4)local a5=self._tip if not a5 or not a5.Shown or(a4 and self._tipOwner~=a4)then return end self._tipOwner=nil self._tipHiddenAt=os.clock()a5.Shown=false a5.Generation=(a5.Generation or 0)+1 local a6=a5.Generation ah(a5.Holder,{GroupTransparency=1},0.1,Enum.EasingStyle.Quad)task.delay(0.1,function()if a5.Generation==a6 then a5.Holder.Visible=false end end)end function a2:_attachTooltip(a4,a5)local a6,a7,a8=false,0,nil local function a9(ba,bb)a7+=1 local bc=a7 task.delay(ba,function()if a7~=bc or not a6 or a4._destroyed or self._destroyed then return end if bb and a8 and(av()-a8).Magnitude>10 then return end self:_showTooltip(a4,bb)end)end table.insert(a4._listeners,(function()local ba={a5.MouseEnter:Connect(function()if ax()then return end a6=true local ba=os.clock()-(self._tipHiddenAt or 0)<0.35 or self._tipOwner~=nil a9(ba and 0 or 0.45,false)end),a5.MouseLeave:Connect(function()a6=false a7+=1 self:_hideTooltip(a4)end),a5.InputBegan:Connect(function(ba)if ba.UserInputType==Enum.UserInputType.Touch then a6=true a8=av()a9(0.5,true)end end),a5.InputEnded:Connect(function(ba)if ba.UserInputType==Enum.UserInputType.Touch then a6=false a7+=1 self:_hideTooltip(a4)end end)}return function()for bb,bc in ipairs(ba)do bc:Disconnect()end end end)())end k.DragStyles={'Outline','Brackets','Ghost','Frame','Off'}local function a4(a5)local a6=a5.Root local a7=a5.DragStyle or'Outline'local a8=ai('Frame',{AnchorPoint=a6.AnchorPoint,Position=a6.Position,Size=UDim2.fromOffset(a6.AbsoluteSize.X,a6.AbsoluteSize.Y),BackgroundColor3=a7=='Ghost'and z.Background or z.Accent,BackgroundTransparency=1,BorderSizePixel=0,ZIndex=40,Parent=a5.Gui})aj(a8,UDim.new(0,10))local a9={}local function ba(bb,bc)local bd={}for be in pairs(bc)do bd[be]=1 end table.insert(a9,{Object=bb,Shown=bc,Hidden=bd})end local function bb(bc,bd)for be,bf in ipairs({Vector2.new(0,0),Vector2.new(1,0),Vector2.new(0,1),Vector2.new(1,1)})do local bg=UDim2.new(bf.X,bf.X==0 and bd or-bd,bf.Y,bf.Y==0 and bd or-bd)for bh,bi in ipairs({UDim2.fromOffset(bc,2),UDim2.fromOffset(2,bc)})do local bj=ai('Frame',{AnchorPoint=bf,Position=bg,Size=bi,BackgroundColor3=z.Accent,BackgroundTransparency=1,BorderSizePixel=0,Parent=a8})aj(bj,UDim.new(1,0))ba(bj,{BackgroundTransparency=0})end end end if a7=='Brackets'then bb(22,0)elseif a7=='Ghost'then ba(a8,{BackgroundTransparency=0.35})ba(ak(a8,z.Stroke,1,1),{Transparency=0})elseif a7=='Frame'then ba(ak(a8,z.StrokeHover,1,1),{Transparency=0})else ba(a8,{BackgroundTransparency=0.92})ba(ak(a8,z.Accent,1,1.5),{Transparency=0.2})bb(16,6)end local bc=ai('UIScale',{Scale=1.02,Parent=a8})for bd,be in ipairs(a9)do ah(be.Object,be.Shown,0.15,Enum.EasingStyle.Quad)end ah(bc,{Scale=1},0.25,Enum.EasingStyle.Quint)local function bd()for be,bf in ipairs(a9)do ah(bf.Object,bf.Hidden,0.2,Enum.EasingStyle.Quad)end task.delay(0.22,function()a8:Destroy()end)end return a8,bd end function a2:_enableDrag()local a5,a6=false,false local a7,a8=Vector2.zero,Vector2.zero local a9=nil local ba,bb=nil,nil local function bc()local bd=self.Root return bd.AbsolutePosition+bd.AbsoluteSize*bd.AnchorPoint-self.Gui.AbsolutePosition end local function bd()if not ba then return end local be=Vector2.new(ba.Position.X.Offset,ba.Position.Y.Offset)if self.KeepOnScreen then be=self:_clampedCentre(be)end if self._clampTween then self._clampTween:Cancel()end self._clampTween=ah(self.Root,{Position=UDim2.fromOffset(be.X,be.Y)},0.3,Enum.EasingStyle.Quint)bb()ba,bb=nil,nil end table.insert(self._connections,b.InputBegan:Connect(function(be)if not aw(be)then return end if not self.Open or not self.Root.Visible then return end local bf=av()if self._resizeActive or(self._grip and az(bf,self._grip))then return end if not az(bf,self.Body)or self:_overControl(bf)then return end if self._clampTween then self._clampTween:Cancel()self._clampTween=nil end a5,a6=true,false a8=bf a7=bf-bc()end))table.insert(self._connections,b.InputEnded:Connect(function(be)if not a5 then return end if aw(be)then a5=false a9=nil if ba then bd()else self:_clampToScreen()end end end))table.insert(self._frameSteps,function(be)if not a5 then return end local bf=av()if not a6 and(bf-a8).Magnitude>3 then a6=true if self.DragSkeleton then ba,bb=a4(self)end end if not a6 then return end if ba and(not self.Open or not self.Root.Visible)then a5=false bd()return end a9=bf-a7 local bg=1-math.exp(-be*45)if ba then local bh=Vector2.new(ba.Position.X.Offset,ba.Position.Y.Offset)local bi=bh:Lerp(a9,bg)ba.Position=UDim2.fromOffset(bi.X,bi.Y)else local bh=bc():Lerp(a9,bg)self.Root.Position=UDim2.fromOffset(bh.X,bh.Y)end end)end function a2:SetDragStyle(a5)a5=table.find(k.DragStyles,a5)and a5 or'Outline'self.DragStyle=a5 self.DragSkeleton=a5~='Off'return a5 end function a2:GetDragStyle()return self.DragStyle end k.IslandStyles={'Show on Hover','Always Show'}function a2:SetIslandStyle(a5)a5=table.find(k.IslandStyles,a5)and a5 or'Show on Hover'self.IslandStyle=a5 if self._islandSettle then self._islandSettle()end return a5 end function a2:GetIslandStyle()return self.IslandStyle end function a2:SetDragSkeleton(a5)if a5==false then self:SetDragStyle('Off')elseif self.DragStyle=='Off'or not self.DragStyle then self:SetDragStyle('Outline')end end function a2:_sidebarResize(a5,a6)local a7=a5:FindFirstChild('Divider')local a8=a6 local function a9(ba,bb)if bb~=false then a8=ba end local bc=self.Body.AbsoluteSize.X/self.Scale.Scale-300 ba=math.floor(math.clamp(ba,150,math.max(math.min(300,bc),150)))self.SidebarWidth=ba a5.Size=UDim2.new(0,ba,1,0)self.Content.Position=UDim2.fromOffset(ba+1,0)self.Content.Size=UDim2.new(1,-(ba+1),1,0)end self.SetSidebarWidth=function(ba,bb)a9(tonumber(bb)or F)end a9(a6)local ba=ai('TextButton',{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),Size=UDim2.new(0,6,1,0),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=6,Parent=a5})ba:SetAttribute('NoDrag',true)local bb,bc,bd=false,0,a6 local function be(bf)if a7 then ah(a7,{BackgroundColor3=bf and z.Accent or z.Stroke},0.15)end end ba.MouseEnter:Connect(function()be(true)end)ba.MouseLeave:Connect(function()if not bb then be(false)end end)ba.InputBegan:Connect(function(bf)if bf.UserInputType==Enum.UserInputType.MouseButton1 or bf.UserInputType==Enum.UserInputType.Touch then bb,bc,bd=true,bf.Position.X,self.SidebarWidth a8=bd be(true)end end)self:_listen('Changed',function(bf)if bb and aA(bf)then a9(bd+(bf.Position.X-bc)/self.Scale.Scale)end end)self:_listen('Ended',function(bf)if bb and(bf.UserInputType==Enum.UserInputType.MouseButton1 or bf.UserInputType==Enum.UserInputType.Touch)then bb=false be(false)end end)self.Body:GetPropertyChangedSignal('AbsoluteSize'):Connect(function()if not bb then a9(a8,false)end end)end function a2:SetTransparent(a5)self.Transparent=a5==true local a6=self.Transparent self._shadowRest=a6 and 0.85 or 0.6 ah(self.Body,{BackgroundTransparency=a6 and 0.35 or 0},0.25)local a7=a6 and 0.5 or(self.Background and 0.45 or 0)ah(self.SidebarFill,{BackgroundTransparency=a7},0.25)if self.Open and not self.Minimized and self.Root.Visible then ah(self.Shadow,{ImageTransparency=self._shadowRest},0.25)end end local function a5(a6)local a7={}for a8,a9 in ipairs(a6:GetChildren())do if a9:IsA('GuiObject')then table.insert(a7,a9)end end table.sort(a7,function(a8,a9)return a8.LayoutOrder<a9.LayoutOrder end)return a7 end local function a6(a7,a8,a9)if not a7.Visible and not a9 then return end a7.Visible=false task.delay(a8,function()if not a7.Parent then return end local ba=ai('UIScale',{Scale=0.94,Parent=a7})a7.Visible=true ah(ba,{Scale=1},0.4,Enum.EasingStyle.Back)task.delay(0.4,function()ba:Destroy()end)end)end function a2:_revealCards(a7,a8)local a9=a7.CurrentSubTab or a7 if a9._revealed then return end a9._revealed=true local ba=0 local function bb(bc)a6(bc,(a8 or 0)+ba*0.035)ba+=1 end local bc=a9._columnSet for bd,be in ipairs(a5(a9.List))do if bc and be==bc.Holder then local bf,bg=a5(bc.Left),a5(bc.Right)for bh=1,math.max(#bf,#bg)do if bf[bh]then bb(bf[bh])end if bg[bh]then bb(bg[bh])end end else bb(be)end end end function a2:_playIntro(a7)if self._introDone or self._destroyed then return end self._introDone=true self:_refreshBackdrop(true)task.delay(0.4,function()self:_refreshToggleButton()end)task.delay(1.5,function()if not self._destroyed and not self.MiniBar then self:_buildMiniBar()end end)local a8,a9,ba=self.Root,self.Shadow,self.Scale if self.CurrentTab then self:_revealCards(self.CurrentTab,a7 and 0.15 or 0.25)end a8.Visible=true if a7 then ba.Scale=self._fitScale or 1 a8.Position=UDim2.fromScale(0.5,0.5)self:_fade(0,0.3)ah(self.BodyStroke,{Transparency=0},0.3)ah(a9,{ImageTransparency=0.6},0.3)else a8.Position=UDim2.new(0.5,0,0.5,24)ah(ba,{Scale=self._fitScale or 1},0.5,Enum.EasingStyle.Back)ah(a8,{Position=UDim2.fromScale(0.5,0.5)},0.5,Enum.EasingStyle.Quint)self:_fade(0,0.35)ah(self.BodyStroke,{Transparency=0},0.35)end if not a7 then ah(a9,{ImageTransparency=0.6},0.5)end for bb,bc in ipairs(self.Tabs)do a6(bc._button,0.1+bb*0.05,true)end self.Indicator.Visible=false task.delay(0.15+#self.Tabs*0.05,function()if self.CurrentTab then self:_placeIndicator(self.CurrentTab)end end)end function a2:_showLoader(a7)local a8=a7.LoadingDuration or 1.6 local a9=self.Gui local ba=a7.LoadingSteps or{'Preparing interface','Loading icons','Almost there'}local bb,bc,bd=340,22,24 local be=80 local bf=be+#ba*bd+18 local bg=ai('CanvasGroup',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,10),Size=UDim2.fromOffset(bb,bf),BackgroundColor3=z.Background,BorderSizePixel=0,GroupTransparency=1,ZIndex=10,Parent=a9})local bh=aj(bg,UDim.new(0,12))local bi=ak(bg,z.Stroke,1)local bj=ai('UIScale',{Scale=0.97,Parent=bg})local bk=ai('ImageLabel',{Position=UDim2.fromOffset(-25,-25),Size=UDim2.new(1,50,1,50),BackgroundTransparency=1,Image=A.Shadow,ImageColor3=Color3.new(0,0,0),ImageTransparency=1,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(49,49,450,450),ZIndex=0,Parent=bg})local bl=ai('CanvasGroup',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Parent=bg})local bm=ai('ImageLabel',{Position=UDim2.fromOffset(bc,bc),Size=UDim2.fromOffset(30,30),BackgroundTransparency=1,ImageColor3=z.Accent,ScaleType=Enum.ScaleType.Fit,Parent=bl})aq(bm,a7.Icon or A.Logo,true)local bn=bc+42 local bo=am({Position=UDim2.fromOffset(bn,bc-2),Size=UDim2.new(1,-(bn+70),0,18),Text=a7.LoadingTitle or a7.Title or'Airflow',TextSize=15,FontFace=D.Bold,Parent=bl})local bp=am({Position=UDim2.fromOffset(bn,bc+17),Size=UDim2.new(1,-(bn+70),0,15),Text=a7.LoadingText or a7.Subtitle or'Loading',TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,Parent=bl})local bq=am({AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-bc,0,bc+6),Size=UDim2.fromOffset(56,16),Text='0%',TextSize=13,FontFace=D.Medium,TextColor3=z.Muted,TextXAlignment=Enum.TextXAlignment.Right,Parent=bl})ai('Frame',{Position=UDim2.fromOffset(bc,be-14),Size=UDim2.new(1,-bc*2,0,1),BackgroundColor3=z.Stroke,BorderSizePixel=0,Parent=bl})local br={}for bs,bt in ipairs(ba)do local bu=ai('Frame',{Position=UDim2.fromOffset(bc,be+(bs-1)*bd),Size=UDim2.new(1,-bc*2,0,bd),BackgroundTransparency=1,Parent=bl})local bv=ai('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,7,0.5,0),Size=UDim2.fromOffset(6,6),BackgroundColor3=z.Surface3,BorderSizePixel=0,Parent=bu})aj(bv,UDim.new(1,0))local bw=ai('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,7,0.5,0),Size=UDim2.fromOffset(12,12),BackgroundTransparency=1,Visible=false,Parent=bu})aj(bw,UDim.new(1,0))local bx=ai('UIStroke',{Color=z.Accent,Thickness=2,Parent=bw})ai('UIGradient',{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(0.501,1),NumberSequenceKeypoint.new(1,1)}),Parent=bx})local by=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,7,0.5,0),Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,ImageColor3=z.Accent,ImageTransparency=1,ScaleType=Enum.ScaleType.Fit,Parent=bu})aq(by,'check')local bz=am({Position=UDim2.fromOffset(24,0),Size=UDim2.new(1,-24,1,0),Text=tostring(bt),TextSize=13,FontFace=D.Regular,TextColor3=z.Muted,TextTransparency=1,Parent=bu})br[bs]={Dot=bv,Spinner=bw,Check=by,Label=bz,State='pending'}task.delay(0.15+bs*0.06,function()if bg.Parent and br[bs].State=='pending'then ah(bz,{TextTransparency=0.45},0.3)end end)end local function bs(bt,bu)local bv=br[bt]if not bv or bv.State==bu then return end bv.State=bu bv.Dot.Visible=bu=='pending'bv.Spinner.Visible=bu=='active'ah(bv.Check,{ImageTransparency=bu=='done'and 0 or 1},0.2)ah(bv.Label,{TextTransparency=bu=='pending'and 0.45 or 0,TextColor3=bu=='active'and z.Text or z.Muted},0.2)end local bt=ai('Frame',{AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,2),BackgroundColor3=z.Surface3,BorderSizePixel=0,Parent=bl})local bu=ai('Frame',{Size=UDim2.fromScale(0,1),BackgroundColor3=z.Accent,BorderSizePixel=0,Parent=bt})ah(bg,{GroupTransparency=0,Position=UDim2.fromScale(0.5,0.5)},0.45,Enum.EasingStyle.Quint)ah(bj,{Scale=1},0.45,Enum.EasingStyle.Quint)ah(bk,{ImageTransparency=0.55},0.4)ah(bu,{Size=UDim2.fromScale(0.85,1)},a8*0.8,Enum.EasingStyle.Quart)local bv bv=d.RenderStepped:Connect(function(bw)if not bg.Parent then bv:Disconnect()return end bq.Text=math.floor(bu.Size.X.Scale*100+0.5)..'%'for bx,by in ipairs(br)do if by.State=='active'then by.Spinner.Rotation=(by.Spinner.Rotation+bw*360)%360 end end end)task.spawn(s)for bw in ipairs(ba)do task.delay(a8*(bw-1)/#ba,function()if not bg.Parent then return end if bw>1 then bs(bw-1,'done')end bs(bw,'active')end)end local function bw()for bx in ipairs(br)do bs(bx,'done')end end local function bx()bw()ah(bl,{GroupTransparency=1},0.18)local by=self._fitScale or 1 local bz=self.Root.Size ah(bg,{Size=UDim2.fromOffset(bz.X.Offset*by,bz.Y.Offset*by),Position=UDim2.fromScale(0.5,0.5)},0.5,Enum.EasingStyle.Quint)ah(bh,{CornerRadius=UDim.new(0,k._radius(10))},0.5,Enum.EasingStyle.Quint)ah(bj,{Scale=1},0.5,Enum.EasingStyle.Quint)task.delay(0.28,function()self:_playIntro(true)ah(bg,{GroupTransparency=1},0.25)ah(bi,{Transparency=1},0.2)ah(bk,{ImageTransparency=1},0.2)end)task.delay(0.6,function()bg:Destroy()end)end local function by()bw()ah(bl,{GroupTransparency=1},0.18)end local function bz(bA,bB)local bC,bD,bE=360,24,220 local bF=bA.Color or z.Accent local bG=ai('CanvasGroup',{AnchorPoint=Vector2.new(0.5,0),Position=UDim2.fromScale(0.5,0),Size=UDim2.new(0,bC,1,0),BackgroundTransparency=1,GroupTransparency=1,ZIndex=5,Parent=bg})local bH=ai('Frame',{Position=UDim2.fromOffset(bD,bD),Size=UDim2.fromOffset(44,44),BackgroundColor3=bF,BackgroundTransparency=0.86,BorderSizePixel=0,Parent=bG})aj(bH,UDim.new(0,12))ak(bH,bF,1).Transparency=0.6 local bI=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(22,22),BackgroundTransparency=1,ImageColor3=bF,ScaleType=Enum.ScaleType.Fit,Parent=bH})aq(bI,bA.Icon or'info')am({Position=UDim2.fromOffset(bD+58,bA.Subtitle and bD+3 or bD+12),Size=UDim2.new(1,-(bD*2+58),0,20),Text=bA.Title,TextSize=17,Parent=bG})if bA.Subtitle then am({Position=UDim2.fromOffset(bD+58,bD+25),Size=UDim2.new(1,-(bD*2+58),0,16),Text=tostring(bA.Subtitle),TextSize=13,TextColor3=bF,Parent=bG})end local bJ=ai('ScrollingFrame',{Position=UDim2.fromOffset(bD,bD+60),Size=UDim2.new(1,-bD*2,0,16),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=E and 4 or 3,ScrollBarImageColor3=z.Accent,ScrollBarImageTransparency=0.4,ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.new(),Parent=bG})local bK=am({Size=UDim2.new(1,-8,0,0),Text=tostring(bA.Text),TextSize=13,FontFace=D.Regular,TextColor3=z.Muted,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Parent=bJ})local bL=ai('Frame',{AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,bD,1,-bD+4),Size=UDim2.new(1,-bD*2,0,34),BackgroundTransparency=1,Parent=bG})ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8),Parent=bL})local bM=false local bN=nil if not bA.Block and bA.RememberText and aW.Available()then local bO=E and 20 or 16 bN=ai('TextButton',{AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,bD,1,-bD+4-34-12),Size=UDim2.new(1,-bD*2,0,E and 28 or 22),BackgroundTransparency=1,Text='',AutoButtonColor=false,Parent=bG})local bP=ai('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.fromScale(0,0.5),Size=UDim2.fromOffset(bO,bO),BackgroundColor3=z.Surface2,BorderSizePixel=0,Parent=bN})aj(bP,UDim.new(0,4))local bQ=ak(bP,z.Stroke,1)local bR=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(bO-4,bO-4),BackgroundTransparency=1,ImageColor3=z.AccentDark,ImageTransparency=1,ScaleType=Enum.ScaleType.Fit,Parent=bP})aq(bR,'check')local bS=am({Position=UDim2.fromOffset(bO+8,0),Size=UDim2.new(1,-(bO+8),1,0),Text=bA.RememberText,TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,Parent=bN})bN.MouseEnter:Connect(function()ah(bQ,{Color=bM and z.Accent or z.StrokeHover},0.12)ah(bS,{TextColor3=z.Text},0.12)end)bN.MouseLeave:Connect(function()ah(bQ,{Color=bM and z.Accent or z.Stroke},0.2)ah(bS,{TextColor3=bM and z.Text or z.Muted},0.2)end)bN.MouseButton1Click:Connect(function()bM=not bM ah(bP,{BackgroundColor3=bM and z.Accent or z.Surface2},0.15)ah(bQ,{Color=bM and z.Accent or z.Stroke},0.15)ah(bR,{ImageTransparency=bM and 0 or 1},0.15)ah(bS,{TextColor3=bM and z.Text or z.Muted},0.15)end)end local bO=false local function bP(bQ,bR,bS,bT)local bU=ai('TextButton',{Size=UDim2.fromOffset(0,34),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=bR and z.Accent or z.Surface2,BackgroundTransparency=bR and 0.12 or 0,BorderSizePixel=0,Text='',AutoButtonColor=false,LayoutOrder=bS,Parent=bL})aj(bU,UDim.new(0,7))local bV=ak(bU,bR and z.Accent or z.Stroke,1)bV.Transparency=bR and 0.4 or 0 al(bU,14,14)am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=bQ,TextSize=13,TextColor3=bR and z.AccentDark or z.Text,TextXAlignment=Enum.TextXAlignment.Center,Parent=bU})bU.MouseEnter:Connect(function()if bR then ah(bU,{BackgroundTransparency=0},0.12)ah(bV,{Transparency=0},0.12)else ah(bV,{Color=z.StrokeHover},0.12)end end)bU.MouseLeave:Connect(function()if bR then ah(bU,{BackgroundTransparency=0.12},0.2)ah(bV,{Transparency=0.4},0.2)else ah(bV,{Color=z.Stroke},0.2)end end)bU.MouseButton1Click:Connect(function()if bO then return end bO=true bT()end)end if bA.ExitText~=false then bP(bA.ExitText or'Exit',bA.Block,1,function()if bA.Callback then task.spawn(bA.Callback,false)end ah(bg,{GroupTransparency=1,Position=UDim2.new(0.5,0,0.5,12)},0.25,Enum.EasingStyle.Quint)ah(bk,{ImageTransparency=1},0.2)task.delay(0.25,function()self:Destroy()end)end)end if not bA.Block then bP(bA.ContinueText or'Continue',true,2,function()if bM and bA.Remember then bA.Remember()end if bA.Callback then task.spawn(bA.Callback,true)end ah(bG,{GroupTransparency=1},0.15)task.delay(0.15,function()bG:Destroy()bB()end)end)end local bQ=false local function bR()local bS,bT=pcall(function()local bS=Instance.new('GetTextBoundsParams')bS.Text=bK.Text bS.Font=bK.FontFace bS.Size=bK.TextSize bS.Width=bC-bD*2-8 return game:GetService('TextService'):GetTextBoundsAsync(bS)end)return bS and bT and math.ceil(bT.Y)+2 or bK.TextBounds.Y end local function bS(bT)local bU=math.max(bR(),16)local bV=math.min(bU,bE)bK.Size=UDim2.new(1,-8,0,bU)bJ.Size=UDim2.new(1,-bD*2,0,bV)bJ.CanvasSize=UDim2.fromOffset(0,bU)local bW=bD+60+bV+18+34+bD-4 if bN then bW+=bN.Size.Y.Offset+10 end ah(bg,{Size=UDim2.fromOffset(bC,bW)},bT,Enum.EasingStyle.Quint)end bK:GetPropertyChangedSignal('TextBounds'):Connect(function()if bQ and bg.Parent and bG.Parent then bS(0.2)end end)task.delay(0.15,function()if not bg.Parent then return end bQ=true bS(0.35)task.delay(0.12,function()ah(bG,{GroupTransparency=0},0.3)bH.Size=UDim2.fromOffset(34,34)bH.Position=UDim2.fromOffset(bD+5,bD+5)ah(bH,{Size=UDim2.fromOffset(44,44),Position=UDim2.fromOffset(bD,bD)},0.45,Enum.EasingStyle.Back)end)end)end local function bA(bB,bC)if not bg.Parent then return end local bD=bB[bC]if not bD then bx()return end bz(bD,function()bA(bB,bC+1)end)end task.delay(a8,function()ah(bu,{Size=UDim2.fromScale(1,1)},0.25,Enum.EasingStyle.Quint)task.delay(0.25,function()if not bg.Parent then return end if a7._prompts then by()bA(a7._prompts,1)else bx()end end)end)end function a2:_fitToScreen(a7)local a8=self.Gui.AbsoluteSize if a8.X==0 or a8.Y==0 then return end local a9=self.Root.Size local ba=(self._uiScale or 1)*(self._adaptive~=false and k._adaptiveFactor(a8)or 1)local bb=math.min(ba,(a8.X-24)/math.max(a9.X.Offset,1),(a8.Y-24)/math.max(a9.Y.Offset,1))self._fitScale=math.max(bb,0.45)if self._introDone and self.Open then if a7 then self.Scale.Scale=self._fitScale else ah(self.Scale,{Scale=self._fitScale},0.2)end end end function k._adaptiveFactor(a7)if E then return 1 end local a8=math.min(a7.X/1920,a7.Y/1020)if a8>0.9 and a8<1.15 then return 1 end return math.clamp(math.floor(a8*20+0.5)/20,0.85,1.75)end function a2:SetAdaptiveSize(a7)self._adaptive=a7~=false self:_fitToScreen()task.delay(0.22,function()if not self._destroyed then self:_clampToScreen()end end)end function a2:GetAdaptiveSize()return self._adaptive~=false end function a2:SetUIScale(a7)a7=math.clamp(tonumber(a7)or 1,0.6,1.5)self.UIScale=a7 self._uiScale=a7 self:_fitToScreen()task.delay(0.22,function()if not self._destroyed then self:_clampToScreen()end end)end function a2:GetUIScale()return self._uiScale or 1 end k.DensityModes={Compact=0.55,Default=1,Comfortable=1.45}k.Density='Default'function k._spaced(a7,a8)if a7<=0 then return 0 end return math.max(math.floor(a7*a8+(a8-1)*4+0.5),0)end function k._space(a7,a8)local a9=k.DensityModes[k.Density]or 1 if a7:IsA('UIListLayout')or a7:IsA('UIGridLayout')then a7:SetAttribute('Space',a8)a7.Padding=UDim.new(0,k._spaced(a8,a9))elseif a7:IsA('UIPadding')then a7:SetAttribute('SpaceL',a8[1])a7:SetAttribute('SpaceR',a8[2])a7:SetAttribute('SpaceT',a8[3])a7:SetAttribute('SpaceB',a8[4])a7.PaddingLeft=UDim.new(0,math.floor(a8[1]*math.sqrt(a9)+0.5))a7.PaddingRight=UDim.new(0,math.floor(a8[2]*math.sqrt(a9)+0.5))a7.PaddingTop=UDim.new(0,k._spaced(a8[3],a9))a7.PaddingBottom=UDim.new(0,k._spaced(a8[4],a9))end return a7 end function k:SetDensity(a7)if type(a7)=='string'then for a8 in pairs(k.DensityModes)do if a8:lower()==a7:lower()then a7=a8 break end end end if not k.DensityModes[a7]then a7='Default'end k.Density=a7 for a8,a9 in ipairs(k.Windows)do if a9.Gui and a9.Gui.Parent then for ba,bb in ipairs(a9.Gui:GetDescendants())do local bc=bb:GetAttribute('Space')if bc then k._space(bb,bc)elseif bb:GetAttribute('SpaceL')then k._space(bb,{bb:GetAttribute('SpaceL'),bb:GetAttribute('SpaceR'),bb:GetAttribute('SpaceT'),bb:GetAttribute('SpaceB')})end end end end return a7 end function a2:SetDensity(a7)return k:SetDensity(a7)end function a2:GetDensity()return k.Density end function a2:_clampedCentre(a7)local a8=self.Gui.AbsoluteSize local a9=self.Root.AbsoluteSize/2 return Vector2.new(math.clamp(a7.X,math.min(a9.X,a8.X/2),math.max(a8.X-a9.X,a8.X/2)),math.clamp(a7.Y,math.min(a9.Y,a8.Y/2),math.max(a8.Y-a9.Y,a8.Y/2)))end function a2:_clampToScreen()if not self.KeepOnScreen or self._resizeActive then return end local a7=self.Root local a8=a7.AbsolutePosition+a7.AbsoluteSize/2-self.Gui.AbsolutePosition local a9=self:_clampedCentre(a8)if(a9-a8).Magnitude>0.5 then self._clampTween=ah(a7,{Position=UDim2.fromOffset(a9.X,a9.Y)},0.25,Enum.EasingStyle.Quint)end end function a2:_createOpenButton(a7)local a8=self.Gui local a9=ai('TextButton',{AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,14),Size=UDim2.fromOffset(0,40),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=z.Background,BorderSizePixel=0,Text='',AutoButtonColor=false,ZIndex=30,Parent=a8})aj(a9,UDim.new(1,0))ak(a9,z.Stroke)al(a9,12,16)local ba=ai('ImageLabel',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0),Size=UDim2.fromOffset(20,20),BackgroundTransparency=1,ImageColor3=z.Accent,ScaleType=Enum.ScaleType.Fit,ZIndex=31,Parent=a9})aq(ba,a7.Icon or A.Logo,true)am({Position=UDim2.fromOffset(28,0),Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=a7.Title or'Airflow',TextSize=13,TextTruncate=Enum.TextTruncate.None,ZIndex=31,Parent=a9})self.OpenButton=a9 local bb,bc=false,false local bd=Vector2.zero a9.InputBegan:Connect(function(be)if aw(be)then bb=true bc=false bd=av()-a9.AbsolutePosition end end)table.insert(self._connections,b.InputChanged:Connect(function(be)if not bb then return end if aA(be)then local bf=av()-bd-a8.AbsolutePosition if(bf-(a9.AbsolutePosition-a8.AbsolutePosition)).Magnitude>3 then bc=true end a9.AnchorPoint=Vector2.new(0,0)a9.Position=UDim2.fromOffset(math.clamp(bf.X,0,math.max(a8.AbsoluteSize.X-a9.AbsoluteSize.X,0)),math.clamp(bf.Y,0,math.max(a8.AbsoluteSize.Y-a9.AbsoluteSize.Y,0)))end end))table.insert(self._connections,b.InputEnded:Connect(function(be)if bb and aw(be)then bb=false if not bc then self:Toggle()end end end))end function a2:_toggleButtonAllowed()return self._toggleEnabled and(E or self._togglePlatform=='Both')end function a2:_refreshToggleButton()local a7=self.ToggleButton if not a7 then return end local a8=self._introDone and not self._destroyed and self:_toggleButtonAllowed()if a8 and not a7.Visible then a7.Visible=true a7.Size=UDim2.fromOffset(0,0)ah(a7,{Size=UDim2.fromOffset(self._toggleSize,self._toggleSize)},0.45,Enum.EasingStyle.Quint)elseif not a8 then a7.Visible=false end local a9=self.Minimized or not self.Open ah(self._toggleStroke,{Color=a9 and z.Accent or z.Stroke,Transparency=a9 and 0.3 or 0},0.35)local ba=self._toggleIcon ah(ba,{Rotation=a9 and 180 or 0},0.5,Enum.EasingStyle.Quint)if not ba:GetAttribute('CustomIcon')then ah(ba,{ImageColor3=a9 and z.Text or z.Accent},0.35)end end function a2:_createToggleButton(a7)local a8=self.Gui local a9=tonumber(a7.Size)or(E and 56 or 50)local ba=math.floor(a9*0.46)self._toggleEnabled=a7.Enabled~=false self._togglePlatform=a7.Platform=='Both'and'Both'or'Mobile'self._toggleSize=a9 local bb=ai('TextButton',{AnchorPoint=Vector2.new(0.5,0.5),Position=a7.Position or UDim2.new(0,18+a9/2,0.5,0),Size=UDim2.fromOffset(a9,a9),BackgroundColor3=z.Background,BorderSizePixel=0,Text='',AutoButtonColor=false,ClipsDescendants=true,Visible=false,ZIndex=30,Parent=a8})aj(bb,UDim.new(0,12))local bc=ak(bb,z.Stroke)local bd=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(ba,ba),BackgroundTransparency=1,ImageColor3=z.Accent,ScaleType=Enum.ScaleType.Fit,ZIndex=31,Parent=bb})local be=ai('UIScale',{Parent=bb})self.ToggleButton=bb self._toggleStroke=bc self._toggleIcon=bd self:SetToggleButtonIcon(a7.Icon or'layout-grid')local bf,bg=false,false local bh=Vector2.zero bb.InputBegan:Connect(function(bi)if aw(bi)then bf=true bg=false bh=av()-bb.AbsolutePosition ah(be,{Scale=0.94},0.18,Enum.EasingStyle.Quint)end end)table.insert(self._connections,b.InputChanged:Connect(function(bi)if not bf or not aA(bi)then return end local bj=av()-bh-a8.AbsolutePosition if(bj-(bb.AbsolutePosition-a8.AbsolutePosition)).Magnitude>3 then bg=true end if bg then bb.AnchorPoint=Vector2.zero bb.Position=UDim2.fromOffset(math.clamp(bj.X,0,math.max(a8.AbsoluteSize.X-bb.AbsoluteSize.X,0)),math.clamp(bj.Y,0,math.max(a8.AbsoluteSize.Y-bb.AbsoluteSize.Y,0)))end end))table.insert(self._connections,b.InputEnded:Connect(function(bi)if not bf or not aw(bi)then return end bf=false ah(be,{Scale=1},0.4,Enum.EasingStyle.Quint)if bg then return end aE(bb)if not self.Open then self:Toggle(true)elseif self.Minimized then self:Restore()else self:Minimize()end end))end function a2:SetToggleButton(a7)self._toggleEnabled=a7~=false self:_refreshToggleButton()end function a2:SetToggleButtonPlatform(a7)self._togglePlatform=a7=='Both'and'Both'or'Mobile'self:_refreshToggleButton()end function a2:SetToggleButtonIcon(a7)local a8=self._toggleIcon if not a8 then return end a8.Image=''aq(a8,a7)if a8.Image==''then aq(a8,A.Logo)end if not a8:GetAttribute('CustomIcon')then ah(a8,{ImageColor3=(self.Minimized or not self.Open)and z.Text or z.Accent},0)end end function a2:_enableResize(a7)local a8=self.MaxSize or Vector2.new(math.huge,math.huge)self._minSize=a7 local a9=self.Root local ba=ai('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(1,4,1,4),Size=UDim2.fromOffset(32,32),BackgroundTransparency=1,Active=true,ZIndex=20,Parent=a9})self._grip=ba local bb=ai('Frame',{AnchorPoint=Vector2.new(1,1),Position=UDim2.fromOffset(12,12),Size=UDim2.fromOffset(26,26),BackgroundTransparency=1,ZIndex=20,Parent=ba})aj(bb,UDim.new(0,10))local bc=ai('UIStroke',{Color=z.Muted,Thickness=2,Transparency=0.55,Parent=bb})ai('UIGradient',{Rotation=45,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.55,1),NumberSequenceKeypoint.new(0.85,0),NumberSequenceKeypoint.new(1,0)}),Parent=bc})local function bd(be)ah(bc,{Color=be and z.Accent or z.Muted,Transparency=be and 0 or 0.55},be and 0.15 or 0.3,Enum.EasingStyle.Quint)end local be=20 local bf=false local bg=Vector2.zero local bh=Vector2.zero local bi=Vector2.zero local bj=Vector2.zero local bk=Vector2.zero local bl=Vector2.zero local function bm()return Vector2.new(a9.Size.X.Offset,a9.Size.Y.Offset)end local function bn()if a9.AnchorPoint==Vector2.zero then return end if self._clampTween then self._clampTween:Cancel()self._clampTween=nil end local bo=a9.AbsolutePosition-self.Gui.AbsolutePosition a9.AnchorPoint=Vector2.zero a9.Position=UDim2.fromOffset(bo.X,bo.Y)end local function bo()local bp=a9.AbsolutePosition-self.Gui.AbsolutePosition local bq=a9.AbsoluteSize/2 a9.AnchorPoint=Vector2.new(0.5,0.5)a9.Position=UDim2.fromOffset(bp.X+bq.X,bp.Y+bq.Y)end local function bp(bq)return Vector2.new(math.floor(math.clamp(bq.X,a7.X,a8.X)+0.5),math.floor(math.clamp(bq.Y,a7.Y,a8.Y)+0.5))end ba.InputBegan:Connect(function(bq)if not aw(bq)or not self.Open then return end if not self._resizeActive then bn()bi=bm()bj=Vector2.zero bl=bi end self._resizeActive=true bf=true bg=bi bh=av()bk=bp(bg)bd(true)end)ba.MouseEnter:Connect(function()if not bf then bd(true)end end)ba.MouseLeave:Connect(function()if not bf then bd(false)end end)table.insert(self._connections,b.InputEnded:Connect(function(bq)if bf and aw(bq)then bf=false bd(false)end end))table.insert(self._frameSteps,function(bq)if not self._resizeActive then return end if bf then local br=(av()-bh)/self.Scale.Scale bk=bp(bg+br)end local br=math.min(bq,1/30)local bs=math.exp(-be*br)local bt=bi-bk local bu=(bj+bt*be)*br bj=(bj-bu*be)*bs bi=bk+(bt+bu)*bs local bv=Vector2.new(math.floor(bi.X+0.5),math.floor(bi.Y+0.5))if bv~=bl then bl=bv a9.Size=UDim2.fromOffset(bv.X,bv.Y)end if not bf and(bi-bk).Magnitude<0.3 and bj.Magnitude<3 then bi=bk bj=Vector2.zero bl=bk a9.Size=UDim2.fromOffset(bk.X,bk.Y)bo()self._resizeActive=false self:_fitToScreen()self:_clampToScreen()end end)end function a2:GetSize()return Vector2.new(self.Root.Size.X.Offset,self.Root.Size.Y.Offset)end function a2:SetSize(a7,a8)if typeof(a7)=='UDim2'then a7=Vector2.new(a7.X.Offset,a7.Y.Offset)end if typeof(a7)~='Vector2'or self._resizeActive then return end local a9=self._minSize or Vector2.zero local ba=self.MaxSize or Vector2.new(math.huge,math.huge)a7=Vector2.new(math.floor(math.clamp(a7.X,a9.X,ba.X)+0.5),math.floor(math.clamp(a7.Y,a9.Y,ba.Y)+0.5))if a7==self:GetSize()then return end local bb=(a8 or not self.Root.Visible)and 0 or 0.3 ah(self.Root,{Size=UDim2.fromOffset(a7.X,a7.Y)},bb,Enum.EasingStyle.Quint)task.delay(bb+0.02,function()if not self._destroyed then self:_fitToScreen()self:_clampToScreen()end end)end local a7=1 local a8='airflow:'local function a9(ba,bb)return ba.ConfigFolder..'/'..bb..'.json'end local function ba()return type(writefile)=='function'and type(readfile)=='function'and type(isfile)=='function'end local function bb(bc)if type(isfolder)~='function'or type(makefolder)~='function'then return end local bd=''for be in tostring(bc):gmatch('[^/\\]+')do bd=bd==''and be or bd..'/'..be if not isfolder(bd)then makefolder(bd)end end end local function bc(bd)return string.format('%02x%02x%02x',math.floor(bd.R*255+0.5),math.floor(bd.G*255+0.5),math.floor(bd.B*255+0.5))end local function bd(be)if type(be)=='table'then if type(be.Hex)=='string'then be=be.Hex elseif type(be[1])=='number'then return Color3.new(be[1],be[2]or 0,be[3]or 0)end end if type(be)=='string'then local bf,bg,bh=be:match('^%s*#?(%x%x)(%x%x)(%x%x)%s*$')if bf then return Color3.fromRGB(tonumber(bf,16),tonumber(bg,16),tonumber(bh,16))end end return nil end local function be(bf)local bg=bf._type local bh=bf:Get()if type(bf._saveValue)=='function'then bh=bf:_saveValue()end if bg=='Keybind'then return{Type=bg,Value=bh and bh.Name or nil}elseif bg=='ColorPicker'then return{Type=bg,Value=typeof(bh)=='Color3'and{Hex=bc(bh)}or nil}end return{Type=bg,Value=bh}end local function bf(bg,bh,bi)local bj=bg._type local bk=bh.Value if bj=='Keybind'then bg:Set(type(bk)=='string'and Enum.KeyCode[bk]or nil,bi)elseif bj=='ColorPicker'then local bl=bd(bk)if bl then bg:Set(bl,bi)end elseif bj=='Dropdown'then bg:Set(bk,bi)elseif bj=='Toggle'then if type(bk)=='boolean'then bg:Set(bk,bi)end elseif bj=='Slider'or bj=='Stepper'or bj=='Progress'then local bl=tonumber(bk)if bl then bg:Set(bl,bi)end elseif bk~=nil then bg:Set(bk,bi)end end local function bg(bh,bi)return type(bi)=='table'and(bi.Type==nil or bi.Type==bh._type)end local function bh(bi)local bj={}if bi and bi._pendingFlags then for bk,bl in pairs(bi._pendingFlags)do bj[bk]=bl.Entry end end for bk,bl in pairs(k.Flags)do if bl._type and type(bl.Get)=='function'then local bm,bn=pcall(be,bl)if bm then bj[bk]=bn end end end return bj end function a2:_applyFlags(bi,bj)bj=bj==true self._pendingFlags={}for bk,bl in pairs(bi)do local bm=k.Flags[bk]if bm and type(bm.Set)=='function'then if bg(bm,bl)then pcall(bf,bm,bl,bj)end elseif type(bl)=='table'then self._pendingFlags[bk]={Entry=bl,Silent=bj}end end end function a2:_flagCreated(bi,bj)local bk,bl=pcall(be,bj)if bk then bj._defaultEntry=bl end local bm=self._pendingFlags and self._pendingFlags[bi]if not bm then return end task.defer(function()if self._pendingFlags[bi]~=bm or k.Flags[bi]~=bj or bj._destroyed then return end self._pendingFlags[bi]=nil if bg(bj,bm.Entry)then pcall(bf,bj,bm.Entry,bm.Silent)end end)end function a2:_configChanged()for bi,bj in ipairs(self._configListeners)do aJ(bj)end end function a2:OnConfigChanged(bi)table.insert(self._configListeners,bi)return function()local bj=table.find(self._configListeners,bi)if bj then table.remove(self._configListeners,bj)end end end local function bi(bj)return type(bj)=='string'and bj~=''and not bj:find('[\\/:%*%?"<>|]')end local function bj(bk,bl,bm)return e:JSONEncode({Folder=bk.ConfigFolder,Name=bl,Version=a7,Config=e:JSONEncode(bm)})end local bk=[[ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/]]local bl={}for bm=1,#bk do bl[bk:byte(bm)]=bm-1 end local function bm(bn)if#bn%4~=0 then return nil end local bo={}for bp=1,#bn,4 do local bq,br=0,0 for bs=0,3 do local bt=bn:byte(bp+bs)local bu=bl[bt]if bt==61 and bp+3>=#bn then br+=1 bu=0 elseif bu==nil or br>0 then return nil end bq=bq*64+bu end if br>2 then return nil end local bs=string.char(bit32.extract(bq,16,8),bit32.extract(bq,8,8),bit32.extract(bq,0,8))table.insert(bo,bs:sub(1,3-br))end return table.concat(bo)end local function bn(bo)bo=tostring(bo or''):match('^%s*(.-)%s*$')if bo:sub(1,#a8)==a8 then bo=bm((bo:sub(#a8+1):gsub('%s','')))if not bo then return nil,'invalid config code'end end local bp,bq=pcall(function()return e:JSONDecode(bo)end)if not bp or type(bq)~='table'then return nil,'invalid config code'end local br={}if type(bq.Config)=='string'or(type(bq.Config)=='table'and bq.Config.Type==nil)then br.Folder=type(bq.Folder)=='string'and bq.Folder or nil br.Name=type(bq.Name)=='string'and bq.Name or nil br.Version=tonumber(bq.Version)local bs=bq.Config if type(bs)=='string'then bp,bs=pcall(function()return e:JSONDecode(bq.Config)end)if not bp then return nil,'invalid config code'end end if type(bs)~='table'then return nil,'invalid config code'end bq=bs end for bs,bt in pairs(bq)do if type(bs)~='string'or type(bt)~='table'then return nil,'invalid config code'end end return bq,br end local function bo(bp,bq,br)if not bi(bq)then return false,'invalid config name'end if not ba()then return false,'file API unavailable'end local bs,bt=pcall(bj,bp,bq,br)if not bs then return false,'could not encode config'end bb(bp.ConfigFolder)return pcall(writefile,a9(bp,bq),bt)end local function bp(bq,br)if not ba()then return nil,'file API unavailable'end if not bi(br)then return nil,'invalid config name'end local bs=a9(bq,br)if not isfile(bs)then return nil,'no config named '..tostring(br)end local bt,bu=pcall(readfile,bs)if not bt or type(bu)~='string'then return nil,'could not read '..br end local bv,bw=bn(bu)if not bv then return nil,'config is not valid JSON'end return bv,bw end function a2:ConfigExists(bq)return bi(bq)and ba()and isfile(a9(self,bq))or false end function a2:SaveConfig(bq)bq=bq or self.ConfigName if not bq then return false,'no config name'end local br,bs=bo(self,bq,bh(self))if br then self.ConfigName=bq end return br,bs end function a2:LoadConfig(bq,br)bq=bq or self.ConfigName if not bq then return false,'no config name'end local bs,bt=bp(self,bq)if not bs then return false,bt end self:_applyFlags(bs,br)self.ConfigName=bq self.LoadedConfig=bq self:_configChanged()return true end function a2:DeleteConfig(bq)if not ba()or type(delfile)~='function'then return false,'file API unavailable'end if not bi(bq)then return false,'invalid config name'end local br=a9(self,bq)if not isfile(br)then return false,'no config named '..bq end local bs,bt=pcall(delfile,br)if not bs then return false,bt end if self.LoadedConfig==bq then self.LoadedConfig=nil end self:_configChanged()return true end function a2:RenameConfig(bq,br)if not bi(br)then return false,'invalid config name'end if bq==br then return true end if self:ConfigExists(br)then return false,br..' already exists'end local bs,bt=bp(self,bq)if not bs then return false,bt end local bu bu,bt=bo(self,br,bs)if not bu then return false,bt end if type(delfile)=='function'then pcall(delfile,a9(self,bq))end if self.LoadedConfig==bq then self.LoadedConfig=br end if self.ConfigName==bq then self.ConfigName=br end for bv,bw in ipairs({'Global','Account'})do if self:GetAutoload(bw)==bq then self:SetAutoload(br,bw)end end self:_configChanged()return true end function a2:ListConfigs()local bq={}if type(listfiles)~='function'or type(isfolder)~='function'or not isfolder(self.ConfigFolder)then return bq end local br,bs=pcall(listfiles,self.ConfigFolder)if not br or type(bs)~='table'then return bq end for bt,bu in ipairs(bs)do local bv=bu:match('([^/\\]+)%.json$')if bv then table.insert(bq,bv)end end table.sort(bq,function(bt,bu)return bt:lower()<bu:lower()end)return bq end function a2:ResetConfig(bq)self._pendingFlags={}for br,bs in pairs(k.Flags)do if bs._defaultEntry and type(bs.Set)=='function'then pcall(bf,bs,bs._defaultEntry,bq==true)end end self:_configChanged()return true end local function bq(br)if type(isfolder)~='function'or not isfolder(br)then return true end if type(delfolder)=='function'and pcall(delfolder,br)and not isfolder(br)then return true end if type(listfiles)=='function'then local bs,bt=pcall(listfiles,br)for bu,bv in ipairs(bs and bt or{})do if isfolder(bv)then bq(bv)elseif type(delfile)=='function'then pcall(delfile,bv)end end end if type(delfolder)=='function'then pcall(delfolder,br)end return not isfolder(br)end function a2:ClearWorkspace()local br=bq(self.ConfigFolder)self.LoadedConfig=nil for bs,bt in ipairs(self._workspaceListeners or{})do aJ(bt)end self:_configChanged()return br end function a2:ExportConfig(br)local bs,bt if br then bs,bt=bp(self,br)if not bs then return nil,bt end else bs=bh(self)br=self.LoadedConfig or self.ConfigName end local bu,bv=pcall(bj,self,br,bs)if not bu then return nil,'could not encode config'end return bv end function a2:DecodeConfig(br)return bn(br)end function a2:ImportConfig(br,bs,bt)local bu,bv=bn(br)if not bu then return false,bv end if not bt and bv.Folder and bv.Folder~=self.ConfigFolder then return false,'config is for '..bv.Folder end if bs==true then bs=bv.Name if not bi(bs)then return false,'config has no usable name'end end if bs then local bw,bx=bo(self,bs,bu)if not bw then return false,bx end end self:_applyFlags(bu)if bs then self.ConfigName=bs self.LoadedConfig=bs end self:_configChanged()return true,nil,bs end local function br(bs)if not ba()or not isfile(bs)then return nil end local bt,bu=pcall(readfile,bs)if bt and type(bu)=='string'and bu~=''then return bu end return nil end local function bs(bt)if ba()and type(delfile)=='function'and isfile(bt)then pcall(delfile,bt)end end local function bt(bu)return bu.ConfigFolder..'/configsettings.txt'end function a2:_readConfigSettings()local bu=br(bt(self))if bu then local bv,bw=pcall(function()return e:JSONDecode(bu)end)if bv and type(bw)=='table'then return bw end end return{}end function a2:_writeConfigSettings(bu)if not ba()then return false,'file API unavailable'end local bv=self:_readConfigSettings()for bw,bx in pairs(bu)do bv[bw]=bx end bb(self.ConfigFolder)return pcall(writefile,bt(self),e:JSONEncode(bv))end local function bu(bv,bw)if bw=='Account'then return bv.ConfigFolder..'/autoload_'..tostring(j and j.UserId or 0)..'.txt'end return bv.ConfigFolder..'/autoload.txt'end function a2:GetAutoloadMode()return self:_readConfigSettings().AutoloadMode=='Account'and'Account'or'Global'end function a2:GetAutoload(bv)if bv then return br(bu(self,bv))end return br(bu(self,'Account'))or br(bu(self,'Global'))end function a2:SetAutoload(bv,bw)if not ba()then return false,'file API unavailable'end bw=bw or self:GetAutoloadMode()local bx,by=true,nil if bv==nil or bv==''then bs(bu(self,bw))if bw=='Global'then bs(bu(self,'Account'))end else bb(self.ConfigFolder)bx,by=pcall(writefile,bu(self,bw),tostring(bv))if bx and bw=='Global'then bs(bu(self,'Account'))end end self:_configChanged()return bx,by end function a2:SetAutoloadMode(bv)bv=bv=='Account'and'Account'or'Global'if bv==self:GetAutoloadMode()then return true end local bw=self:GetAutoload()local bx,by=self:_writeConfigSettings({AutoloadMode=bv})if not bx then return false,by end bs(bu(self,bv=='Account'and'Global'or'Account'))if bw then return self:SetAutoload(bw,bv)end self:_configChanged()return true end function a2:LoadAutoload(bv)local bw=self:GetAutoload()if not bw then return false,'no autoload config'end return self:LoadConfig(bw,bv)end k._themeListeners={}local function bv(bw)if typeof(bw)=='Color3'then return bw elseif type(bw)=='string'then local bx,by,bz=bw:match('^%s*#?(%x%x)(%x%x)(%x%x)%s*$')if bx then return Color3.fromRGB(tonumber(bx,16),tonumber(by,16),tonumber(bz,16))end elseif type(bw)=='table'then local bx,by,bz=bw[1]or bw.R,bw[2]or bw.G,bw[3]or bw.B if tonumber(bx)and tonumber(by)and tonumber(bz)then return Color3.fromRGB(bx,by,bz)end end return nil end local function bw(bx)return string.format('#%02X%02X%02X',math.floor(bx.R*255+0.5),math.floor(bx.G*255+0.5),math.floor(bx.B*255+0.5))end k._toneTags={}for bx,by in ipairs(n)do k._toneTags[string.lower(by)]=by end function k._color(bx)if type(bx)=='string'then local by=k._toneTags[string.lower(bx)]if by then return z[by]end end return bv(bx)end function k._rich(bx)bx=tostring(bx==nil and''or bx)if not string.find(bx,'<',1,true)then return bx end return(string.gsub(bx,'<(/?)(%a+%d*)>',function(by,bz)local bA=k._toneTags[string.lower(bz)]if not bA then return nil end if by=='/'then return'</font>'end return'<font color="'..bw(z[bA])..'">'end))end function k.Colorize(...)local bx={...}if bx[1]==k then table.remove(bx,1)end local by,bz=tostring(bx[1]==nil and''or bx[1]),bx[2]local bA=type(bz)=='string'and k._toneTags[string.lower(bz)]if bA then return'<'..bA..'>'..by..'</'..bA..'>'end local bB=bv(bz)if not bB then return by end return'<font color="'..bw(bB)..'">'..by..'</font>'end function k:SetCornerRadius(bx,by)bx=math.clamp(math.floor((tonumber(bx)or 10)+0.5),0,20)k.Roundness=bx/10 for bz,bA in pairs(k._cornerBases)do if not bz.Parent then k._cornerBases[bz]=nil else local bB=UDim.new(0,math.floor(bA*k.Roundness+0.5))if by then bz.CornerRadius=bB else ah(bz,{CornerRadius=bB},0.25,Enum.EasingStyle.Quint)end end end return bx end function k:GetCornerRadius()return math.floor(k.Roundness*10+0.5)end function k:SetTheme(bx,by)if type(bx)=='string'then local bz=k.ThemePresets[bx]if not bz then return false end k.ThemeName=bx bx=bz elseif type(bx)~='table'then return false end local bz=false for bA,bB in ipairs(n)do local bC=bv(bx[bB])if bC and bC~=z[bB]then z[bB]=bC bz=true end end if not bz then return true end _()Y()af(by and 0 or 0.3)for bA,bB in pairs(S)do if bA.Parent then pcall(bB)end end for bA,bB in ipairs(k._themeListeners)do pcall(bB)end return true end function k:GetTheme()local bx={}for by,bz in ipairs(n)do bx[bz]=z[bz]end return bx end function k:SetDefaultTheme(bx)k.DefaultTheme=bx if bx==nil then return true end local by=false for bz,bA in ipairs(k.Windows)do if not bA._destroyed then if bA:GetDefaultTheme()then return true end by=true end end return k:SetTheme(bx,not by)end function k:GetDefaultTheme()return k.DefaultTheme end local function bx(by)return by.ConfigFolder..'/themes'end function a2:SaveTheme(by)if not ba()then return false,'file API unavailable'end if type(by)~='string'or by==''then return false,'theme needs a name'end bb(self.ConfigFolder)bb(bx(self))local bz={}for bA,bB in ipairs(n)do bz[bB]=bw(z[bB])end return pcall(function()writefile(bx(self)..'/'..by..'.json',e:JSONEncode(bz))end)end function a2:LoadTheme(by,bz)if k.ThemePresets[by]then return k:SetTheme(by,bz)end local bA=br(bx(self)..'/'..tostring(by)..'.json')if not bA then return false,'no theme named '..tostring(by)end local bB,bC=pcall(function()return e:JSONDecode(bA)end)if not bB or type(bC)~='table'then return false,'theme is not valid JSON'end k.ThemeName=by return k:SetTheme(bC,bz)end function a2:DeleteTheme(by)if not ba()or type(delfile)~='function'then return false,'file API unavailable'end local bz=bx(self)..'/'..tostring(by)..'.json'if not isfile(bz)then return false,'no theme named '..tostring(by)end delfile(bz)if self:GetDefaultTheme()==by then self:SetDefaultTheme(nil)end return true end function a2:ListThemes()local by={}if type(listfiles)~='function'or type(isfolder)~='function'or not isfolder(bx(self))then return by end for bz,bA in ipairs(listfiles(bx(self)))do local bB=bA:match('([^/\\]+)%.json$')if bB then table.insert(by,bB)end end table.sort(by)return by end function a2:GetDefaultTheme()return br(bx(self)..'/default.txt')end function a2:SetDefaultTheme(by)if not ba()then return false,'file API unavailable'end bb(self.ConfigFolder)bb(bx(self))local bz=bx(self)..'/default.txt'if by==nil or by==''then if isfile(bz)and type(delfile)=='function'then pcall(delfile,bz)end return true end return pcall(writefile,bz,tostring(by))end function a2:_applyDefaultTheme()local by=self:GetDefaultTheme()if by then local bz,bA=pcall(self.LoadTheme,self,by,true)if bz and bA then return end end if k.DefaultTheme~=nil then pcall(k.SetTheme,k,k.DefaultTheme,true)end end k.BackgroundPresets={['Deep Violet']='rbxassetid://136310484943077',['Blood Red']='rbxassetid://121343473918667',['Cyanic']='rbxassetid://95656189244173',['Amber Glow']='rbxassetid://107795771598485',['Bloomings']='rbxassetid://133541508207801',['Lavender Pink']='rbxassetid://126107479485287'}k.BackgroundPresetOrder={'Deep Violet','Blood Red','Cyanic','Amber Glow','Bloomings','Lavender Pink'}k._imageExtensions={png=true,jpg=true,jpeg=true,webp=true,gif=true,bmp=true}function a2:_backgroundFolder()return self.ConfigFolder..'/backgrounds'end function a2:_trimBackground(by)return(tostring(by or''):match('^%s*(.-)%s*$'))end function a2:_resolveBackground(by)by=self:_trimBackground(by)local bz=k.BackgroundPresets[by]if bz then return bz end if by:match('^%d+$')then return'rbxassetid://'..by end if by:match('^rbxassetid://%d+')or by:match('^rbxasset://')or by:match('^rbxthumb://')or by:match('^https?://www%.roblox%.com/asset')then return by end local bA=ba()and typeof(getcustomasset)=='function'if by:match('^https?://')then if not bA then return nil,'web images need writefile and getcustomasset'end local bB=by:match('^[^?#]+')or by local bC=(bB:match('%.(%w+)$')or'png'):lower()if not k._imageExtensions[bC]then bC='png'end local bD=(bB:gsub('^https?://',''):gsub('[^%w]','_')):sub(-60)local bE=self:_backgroundFolder()..'/cache'local bF=bE..'/'..bD..'_'..#by..'.'..bC if not isfile(bF)then local bG,bH=pcall(function()local bG=(syn and syn.request)or http_request or request if bG then local bH=bG({Url=by,Method='GET'})return bH and bH.Body end return game:HttpGet(by,true)end)if not bG or type(bH)~='string'or#bH<128 then return nil,'could not download the image'end local bI=bH:sub(1,64):lower()if bI:find('<!doctype')or bI:find('<html')then return nil,'that link is a web page, not an image'end bb(bE)if not pcall(writefile,bF,bH)then return nil,'could not save the image'end end local bG,bH=pcall(getcustomasset,bF)if bG and type(bH)=='string'and bH~=''then return bH end pcall(delfile,bF)return nil,'the downloaded file is not an image'end if bA then for bB,bC in ipairs({self:_backgroundFolder()..'/'..by,by})do if isfile(bC)then local bD,bE=pcall(getcustomasset,bC)if bD and type(bE)=='string'and bE~=''then return bE end return nil,'could not load '..by end end end return nil,'no image called '..by end function a2:SetBackground(by)self._backgroundGeneration+=1 local bz=self._backgroundGeneration local bA=self._backgroundImage by=by~=false and self:_trimBackground(by)or''if by==''or by=='None'then self.Background=nil ah(bA,{ImageTransparency=1},0.25)task.delay(0.25,function()if self._backgroundGeneration==bz then bA.Visible=false bA.Image=''end end)self:SetTransparent(self.Transparent)return true end local bB,bC=self:_resolveBackground(by)if self._backgroundGeneration~=bz or self._destroyed then return false,'replaced by a newer background'end if not bB then return false,bC end self.Background=by bA.Image=bB bA.Visible=true ah(bA,{ImageTransparency=self.BackgroundTransparency},0.3)self:SetTransparent(self.Transparent)return true end function a2:GetBackground()return self.Background end function a2:SetBackgroundTransparency(by)self.BackgroundTransparency=math.clamp(tonumber(by)or 0.35,0,1)if self.Background then ah(self._backgroundImage,{ImageTransparency=self.BackgroundTransparency},0.15)end end function a2:ListBackgrounds()local by=table.clone(k.BackgroundPresetOrder)local bz=self:_backgroundFolder()if type(listfiles)=='function'and type(isfolder)=='function'and isfolder(bz)then local bA={}for bB,bC in ipairs(listfiles(bz))do local bD=bC:match('([^/]+)$')local bE=bD and bD:match('%.(%w+)$')if bE and k._imageExtensions[bE:lower()]then table.insert(bA,bD)end end table.sort(bA)for bB,bC in ipairs(bA)do table.insert(by,bC)end end return by end local function by(bz,bA,bB)local bC=ai('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,-10),Size=UDim2.fromOffset(200,70),BackgroundTransparency=1,Parent=bz})local bD=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,0),Size=UDim2.fromOffset(26,26),BackgroundTransparency=1,ImageColor3=z.Muted,ImageTransparency=0.15,ScaleType=Enum.ScaleType.Fit,Parent=bC})aq(bD,bA)local bE=am({Position=UDim2.fromOffset(0,36),Size=UDim2.new(1,0,0,16),Text=bB,TextSize=13,FontFace=D.Regular,TextColor3=z.Muted,TextXAlignment=Enum.TextXAlignment.Center,Parent=bC})return bC,bE,bD end local function bz(bA,bB)bB=bB or 0 bA.GroupTransparency=1 bA.Position=UDim2.fromOffset(0,bB+14)bA.Visible=true ah(bA,{GroupTransparency=0,Position=UDim2.fromOffset(0,bB)},0.32,Enum.EasingStyle.Quint)end local function bA(bB)bB=math.max(math.floor(bB),0)local bC=math.floor(bB/86400)local bD=math.floor(bB/3600)%24 local bE=math.floor(bB/60)%60 if bC>0 then return string.format('%dd %dh',bC,bD)elseif bD>0 then return string.format('%dh %dm',bD,bE)elseif bE>0 then return string.format('%dm %ds',bE,bB%60)end return string.format('%ds',bB)end local function bB(bC)if type(bC)~='string'or bC==''then return'Studio'end if#bC>16 then return bC:sub(1,8)..'...'..bC:sub(-4)end return bC end local function bC(bD)local bE=setclipboard or toclipboard or(Clipboard and Clipboard.set)if type(bE)~='function'then return false end return(pcall(bE,tostring(bD)))end local function bD(bE)local bF=string.format([[https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=%s&limit=100&excludeFullGames=true]],game.PlaceId,bE)local bG,bH=pcall(function()return game:HttpGet(bF)end)if not bG or type(bH)~='string'then return nil end local bI,bJ=pcall(function()return e:JSONDecode(bH)end)if not bI or type(bJ)~='table'or type(bJ.data)~='table'then return nil end return bJ.data end local function bE(bF,bG,bH,bI)local bJ=ai('TextButton',{Size=UDim2.fromOffset(30,16),BackgroundColor3=z.Surface3,BorderSizePixel=0,Text='',AutoButtonColor=false,LayoutOrder=bH,Parent=bF})aj(bJ,UDim.new(1,0))ak(bJ)local bK=ai('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,2,0.5,0),Size=UDim2.fromOffset(12,12),BackgroundColor3=z.Muted,BorderSizePixel=0,Parent=bJ})aj(bK,UDim.new(1,0))local bL=bG==true local function bM(bN)local bO=bN and 0.22 or 0 ah(bJ,{BackgroundColor3=bL and z.Accent or z.Surface3},bO)ah(bK,{Position=bL and UDim2.new(0,16,0.5,0)or UDim2.new(0,2,0.5,0),BackgroundColor3=bL and z.AccentDark or z.Muted},bO,Enum.EasingStyle.Back)end bJ.MouseButton1Click:Connect(function()bL=not bL bM(true)aJ(bI,bL)end)bM(false)return bJ end local function bF(bG,bH,bI,bJ)local bK=ai('TextButton',{BackgroundColor3=z.Surface3,BackgroundTransparency=0.45,BorderSizePixel=0,Text='',AutoButtonColor=false,ClipsDescendants=true,Parent=bG})for bL,bM in pairs(bI)do bK[bL]=bM end aj(bK,UDim.new(0,6))local bL=ak(bK)local bM=am({Size=UDim2.fromScale(1,1),Text=bH,TextSize=12,TextXAlignment=Enum.TextXAlignment.Center,Parent=bK})if bK.AutomaticSize==Enum.AutomaticSize.X then bM.Size=UDim2.new(0,0,1,0)bM.AutomaticSize=Enum.AutomaticSize.X bM.TextTruncate=Enum.TextTruncate.None al(bK,14,14)end bK.MouseEnter:Connect(function()ah(bK,{BackgroundTransparency=0.15},0.12)ah(bL,{Color=z.StrokeHover},0.12)end)bK.MouseLeave:Connect(function()ah(bK,{BackgroundTransparency=0.45},0.25)ah(bL,{Color=z.Stroke},0.25)end)bK.MouseButton1Click:Connect(function()aE(bK)aJ(bJ)end)return bK,bM end local function bG(bH,bI,bJ)local bK=ai('Frame',{Size=UDim2.new(1,0,0,bI),BackgroundColor3=z.Surface2,BorderSizePixel=0,LayoutOrder=bJ,Parent=bH})bK:SetAttribute('NoDrag',true)aj(bK,UDim.new(0,10))ak(bK)return bK end local bH={Players={'users','Players'},Friends={'user-check','Friends'},Execs={'zap','Execs'},Session={'timer','Session'},Uptime={'timer','Session'},FPS={'gauge','FPS'},Ping={'wifi','Ping'},Executor={'terminal','Executor'},Game={'gamepad-2','Game'},Region={'globe','Region'},Time={'clock','Time'},ServerAge={'server','Server age'},Memory={'cpu','Memory'}}function k._healthColor(bI,bJ,bK,bL)if type(bI)~='number'then return z.Text end if bL then return bI<=bJ and z.Success or bI<=bK and z.Warning or z.Error end return bI>=bJ and z.Success or bI>=bK and z.Warning or z.Error end local function bI(bJ)if not ba()then return nil end local bK=bJ..'/executions.txt'local bL=0 pcall(function()bb(bJ)if isfile(bK)then bL=tonumber(readfile(bK))or 0 end end)bL+=1 pcall(writefile,bK,tostring(bL))return bL end local function bJ(bK,bL,bM,bN,bO)local bP=ai('ScrollingFrame',{Position=UDim2.fromOffset(0,bM),Size=UDim2.new(1,0,1,-bM),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,ScrollBarImageColor3=z.Accent,ScrollBarImageTransparency=0.5,ScrollingDirection=Enum.ScrollingDirection.Y,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),Parent=bL})k._space(al(bP,24,24,2,24),{24,24,2,24})k._space(ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8),Parent=bP}),8)bK.List=bP bK._items={}bK._groupboxes={}bK._childCount=0 bK._emptyText=bO bK._empty,bK._emptyCaption=by(bL,bN,bO)bP.ChildAdded:Connect(function(bQ)if bQ:IsA('GuiObject')then bK._childCount+=1 bK:_refreshEmpty()end end)bP.ChildRemoved:Connect(function(bQ)if bQ:IsA('GuiObject')then bK._childCount=math.max(bK._childCount-1,0)bK:_refreshEmpty()end end)bK:_refreshEmpty()return bP end function aS:_refreshEmpty()local bK=self._empty if not bK then return end if self._subTabs then bK.Visible=false else bK.Visible=self._childCount==0 end end function aS:_columns()if self._columnSet then return self._columnSet end local bK=ai('Frame',{Name='Columns',Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=100000,Parent=self.List})local bL=k._space(ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,10),Parent=bK}),10)local function bM(bN)local bO=ai('Frame',{Size=UDim2.new(0.5,-5,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=bN,Parent=bK})k._space(ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,10),Parent=bO}),10)return bO end local bN={Holder=bK,Left=bM(1),Right=bM(2),Counts={0,0},Stacked=false}local bO=self.Window local function bP()local bQ=bK.AbsoluteSize.X/bO.Scale.Scale if bQ<=0 then return end local bR=bQ<O local bS=bL.Padding.Offset if bR==bN.Stacked and bS==bN.Gap then return end bN.Stacked=bR bN.Gap=bS bL.FillDirection=bR and Enum.FillDirection.Vertical or Enum.FillDirection.Horizontal local bT=bR and UDim2.new(1,0,0,0)or UDim2.new(0.5,-bS/2,0,0)bN.Left.Size=bT bN.Right.Size=bT end bK:GetPropertyChangedSignal('AbsoluteSize'):Connect(bP)bL:GetPropertyChangedSignal('Padding'):Connect(bP)task.defer(bP)self._columnSet=bN return bN end function aS:Groupbox(bK,bL)if self._groupbox then return self.Parent:Groupbox(bK,bL)end bK=l(bK,{Title='Name'})if bL~=nil and bK.Icon==nil then bK.Icon=bL end local bM=self.Window local bN=self:_columns()local bO=bK.Side if bO=='Left'or bO==1 then bO=1 elseif bO=='Right'or bO==2 then bO=2 else bO=bN.Counts[1]<=bN.Counts[2]and 1 or 2 end bN.Counts[bO]+=1 local bP=ai('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=z.Surface2,BorderSizePixel=0,LayoutOrder=bN.Counts[bO],Parent=bO==1 and bN.Left or bN.Right})bP:SetAttribute('NoDrag',true)aj(bP,UDim.new(0,10))ak(bP)ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Parent=bP})local bQ=ai('TextButton',{Size=UDim2.new(1,0,0,40),BackgroundColor3=z.Surface3,BorderSizePixel=0,Text='',AutoButtonColor=false,LayoutOrder=1,Parent=bP})aj(bQ,UDim.new(0,10))local bR=ai('Frame',{AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,10),BackgroundColor3=z.Surface3,BorderSizePixel=0,Parent=bQ})local bS=14 if bK.Icon then local bT=ai('ImageLabel',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,14,0.5,0),Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,ImageColor3=z.Accent,ScaleType=Enum.ScaleType.Fit,ZIndex=2,Parent=bQ})aq(bT,bK.Icon)bS=37 end local bT=ai('ImageLabel',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-14,0.5,0),Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,ImageColor3=z.Muted,ScaleType=Enum.ScaleType.Fit,ZIndex=2,Parent=bQ})aq(bT,'chevron-down')local bU=bK.PopOut~=false local bV,bW if bU then bV=ai('TextButton',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-34,0.5,0),Size=UDim2.fromOffset(24,24),BackgroundColor3=z.Surface2,BackgroundTransparency=1,BorderSizePixel=0,Text='',AutoButtonColor=false,ZIndex=3,Parent=bQ})aj(bV,UDim.new(0,6))bW=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(13,13),BackgroundTransparency=1,ImageColor3=z.Muted,ImageTransparency=E and 0 or 0.45,ScaleType=Enum.ScaleType.Fit,ZIndex=3,Parent=bV})aq(bW,'picture-in-picture-2')end local bX=am({Position=UDim2.fromOffset(bS,0),Size=UDim2.new(1,-(bS+(bU and 66 or 40)),1,0),Text=bK.Name or'Groupbox',TextSize=13,FontFace=D.Bold,ZIndex=2,Parent=bQ})local bY=ai('Frame',{Size=UDim2.new(1,0,0,1),BackgroundColor3=z.Stroke,BorderSizePixel=0,LayoutOrder=2,Parent=bP})local bZ=ai('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,ClipsDescendants=true,LayoutOrder=3,Parent=bP})local b_=ai('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=bZ})k._space(al(b_,0,0,6,8),{0,0,6,8})k._space(ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,2),Parent=b_}),2)local b0=setmetatable({Name=bK.Name or'Groupbox',Window=bM,Parent=self,List=b_,Frame=bP,_frame=bP,_order=0,_groupbox=true,_metrics=P.Row,_items={}},aS)table.insert(self._groupboxes,b0)local b1=false local b2=0 local function b3(b4,b5)b4=b4==true if b4==b1 then return end b1=b4 b2+=1 local b6=b2 local b7=b5 and 0 or 0.32 if b4 then for b8,b9 in ipairs(b0._items)do if b9._onHide then b9._onHide()end if b9.Open and type(b9.SetOpen)=='function'then b9:SetOpen(false)end end end bM._controlsDirty=true local b8=bM.Scale.Scale if b4 then bZ.AutomaticSize=Enum.AutomaticSize.None bZ.Size=UDim2.new(1,0,0,bZ.AbsoluteSize.Y/b8)ah(bZ,{Size=UDim2.new(1,0,0,0)},b7,Enum.EasingStyle.Quint)else ah(bZ,{Size=UDim2.new(1,0,0,b_.AbsoluteSize.Y/b8)},b7,Enum.EasingStyle.Quint)local function b9()if b2==b6 and not b1 then bZ.AutomaticSize=Enum.AutomaticSize.Y bZ.Size=UDim2.new(1,0,0,0)end end if b7>0 then task.delay(b7,b9)else b9()end end local b9=b5 and 0 or 0.3 if b4 then local function ca()if b2==b6 and b1 then bY.Visible=false bR.Visible=false end end if b7>0 then task.delay(b7,ca)else ca()end else bY.Visible=true bR.Visible=true end ah(bT,{Rotation=b4 and-90 or 0},b9,Enum.EasingStyle.Quint)end local function b4(b5)local b6=b5 and 0.15 or 0.25 ah(bT,{ImageColor3=b5 and z.Text or z.Muted},b6)if bW and not E then ah(bW,{ImageTransparency=b5 and 0 or 0.45},b6)end end bQ.MouseEnter:Connect(function()b4(true)end)bQ.MouseLeave:Connect(function()b4(false)end)local b5=ay(bQ,function()return bP:FindFirstAncestorWhichIsA('ScrollingFrame')end)local b6,b7=false,0 local b8,b9,ca,cb,cc local cd,ce,cf,cg=nil,nil,false,false local ch=false local function ci()return math.max(bM.Scale.Scale,0.05)end local function cj(ck)return(ck-bM._popLayer.AbsolutePosition)/ci()end local function ck(cl,cm,cn)local co=bM._popLayer.AbsoluteSize/ci()local cp=8 local cq=math.clamp(cl.X,cm/2+cp,math.max(co.X-cm/2-cp,cm/2+cp))local cr=math.clamp(cl.Y,cp,math.max(co.Y-math.min(cn,120)-cp,cp))return Vector2.new(cq,cr)end local function cl()for cm,cn in ipairs(b0._items)do if cn._onHide then cn._onHide()end if cn.Open and type(cn.SetOpen)=='function'then cn:SetOpen(false)end end end local function cm(cn)if bW then aq(bW,cn and'minimize-2'or'picture-in-picture-2')end end local function cn()if b6 or not bU or not bP.Parent or b0._destroyed then return end if b0._settleDock then b0._settleDock()end local co=bM:_popoutLayer()b6=true b0._popped=true b7+=1 local cp=b7 cl()bM:_closePopups()local cq=ci()local cr=bP.Parent local cs=cj(bP.AbsolutePosition)local ct=bP.AbsoluteSize.X/cq local cu=bP.AbsoluteSize.Y/cq cb=ai('TextButton',{Size=UDim2.new(1,0,0,cu),BackgroundColor3=z.Surface2,BackgroundTransparency=0.6,BorderSizePixel=0,Text='',AutoButtonColor=false,ClipsDescendants=true,LayoutOrder=bP.LayoutOrder,Parent=cr})cb:SetAttribute('NoDrag',true)aj(cb,UDim.new(0,10))ak(cb,z.Stroke,1).Transparency=0.3 local cv=am({Size=UDim2.new(1,-24,0,40),Position=UDim2.fromOffset(12,0),Text=k._rich(b0.Name)..'<font transparency="0.4">  \u{b7}  popped out, click to dock</font>',TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,TextXAlignment=Enum.TextXAlignment.Center,RichText=true,TextTransparency=1,Parent=cb})local cw=cb cb.MouseEnter:Connect(function()ah(cw,{BackgroundTransparency=0.35},0.15)end)cb.MouseLeave:Connect(function()ah(cw,{BackgroundTransparency=0.6},0.25)end)cb.MouseButton1Click:Connect(function()if cb==cw then b0:Dock()end end)ah(cb,{Size=UDim2.new(1,0,0,40)},0.42,Enum.EasingStyle.Quint)ah(cv,{TextTransparency=0},0.3)cb.Visible=bP.Visible b8=ai('Frame',{Name='PopOut',AnchorPoint=Vector2.new(0.5,0),Position=UDim2.fromOffset(cs.X+ct/2,cs.Y),Size=UDim2.fromOffset(ct,cu),BackgroundTransparency=1,Parent=co})b8:SetAttribute('NoDrag',true)b9=ai('UIScale',{Parent=b8})ca=ai('ImageLabel',{Position=UDim2.fromOffset(-24,-18),Size=UDim2.new(1,48,1,44),BackgroundTransparency=1,Image=A.Shadow,ImageColor3=Color3.new(0,0,0),ImageTransparency=1,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(49,49,450,450),ZIndex=0,Parent=b8})table.insert(bM._popPanels,b8)bP.Parent=b8 bM._controlsDirty=true cm(true)local cx=ck(b0._popSpot or Vector2.new(cs.X+ct/2+22,cs.Y-14),ct,cu)ch=true b9.Scale=0.97 ah(b8,{Position=UDim2.fromOffset(cx.X,cx.Y)},0.5,Enum.EasingStyle.Quint)ah(b9,{Scale=1},0.55,Enum.EasingStyle.Back)ah(ca,{ImageTransparency=0.35},0.4)task.delay(0.5,function()if b7==cp then ch=false end end)local cy=b8 cc=bM:_listen('Render',function()if b8~=cy or not cy.Parent then return end local cz=bP.AbsoluteSize.Y/ci()if math.abs(cy.Size.Y.Offset-cz)>0.5 then cy.Size=UDim2.fromOffset(cy.Size.X.Offset,cz)end cy.Visible=bP.Visible if cb then cb.Visible=bP.Visible end if not ch and not cd then local cA=Vector2.new(cy.Position.X.Offset,cy.Position.Y.Offset)local cB=ck(cA,cy.Size.X.Offset,cz)if(cB-cA).Magnitude>0.5 then cy.Position=UDim2.fromOffset(cB.X,cB.Y)end end end)end local function co(cp)if not b6 then return end b6=false b0._popped=false b7+=1 cd,cf,cg=nil,false,false cl()bM:_closePopups()local cq,cr,cs,ct,cu=b8,cb,cc,b9,ca b8,cb,cc=nil,nil,nil cm(false)b0._popSpot=Vector2.new(cq.Position.X.Offset,cq.Position.Y.Offset)local cv=false local function cw()if cv then return end cv=true if b0._settleDock==cw then b0._settleDock=nil end if cs then cs()end local cx=table.find(bM._popPanels,cq)if cx then table.remove(bM._popPanels,cx)end if bP.Parent==cq then if cr and cr.Parent and not b0._destroyed then bP.Parent=cr.Parent bP.LayoutOrder=cr.LayoutOrder end end if cr then cr:Destroy()end if bP.Parent~=cq then cq:Destroy()end ch=false bM._controlsDirty=true end b0._settleDock=cw local cx=not cp and cr and cr.Parent and bM.Root.Visible and bP.Visible and cr.AbsoluteSize.X>0 and a3(cr,bM.Body,cr.AbsolutePosition+cr.AbsoluteSize/2)if not cx then cw()return end ch=true local cy=ci()local cz=bP.AbsoluteSize.Y/cy local cA=cr.AbsoluteSize.X/cy ah(cr,{Size=UDim2.new(1,0,0,cz)},0.36,Enum.EasingStyle.Quint)local cB=cr:FindFirstChildWhichIsA('TextLabel')if cB then ah(cB,{TextTransparency=1},0.12)end local cC=cj(cr.AbsolutePosition)ah(cq,{Position=UDim2.fromOffset(cC.X+cA/2,cC.Y),Size=UDim2.fromOffset(cA,cz)},0.36,Enum.EasingStyle.Quint)ah(ct,{Scale=1},0.2)ah(cu,{ImageTransparency=1},0.3)task.delay(0.37,cw)end bQ.InputBegan:Connect(function(cp)if not b6 or not aw(cp)or not b8 then return end cd=Vector2.new(cp.Position.X,cp.Position.Y)ce=Vector2.new(b8.Position.X.Offset,b8.Position.Y.Offset)cf=false cg=false end)bM:_listen('Changed',function(cp)if not cd or not b8 or not aA(cp)then return end local cq=Vector2.new(cp.Position.X,cp.Position.Y)-cd if not cf then if cq.Magnitude<(E and 8 or 5)then return end cf,cg=true,true ch=false cl()bM:_closePopups()ah(b9,{Scale=1.025},0.18,Enum.EasingStyle.Quint)ah(ca,{ImageTransparency=0.15},0.18)end local cr=ck(ce+cq/ci(),b8.Size.X.Offset,b8.Size.Y.Offset)b8.Position=UDim2.fromOffset(cr.X,cr.Y)end,b0)bM:_listen('Ended',function(cp)if not cd or not aw(cp)then return end cd=nil if cf and b8 then cf=false ah(b9,{Scale=1},0.4,Enum.EasingStyle.Back)ah(ca,{ImageTransparency=0.35},0.3)b0._popSpot=Vector2.new(b8.Position.X.Offset,b8.Position.Y.Offset)end end,b0)if bV then bV.MouseEnter:Connect(function()ah(bV,{BackgroundTransparency=0},0.15)ah(bW,{ImageColor3=z.Text},0.15)end)bV.MouseLeave:Connect(function()ah(bV,{BackgroundTransparency=1},0.25)ah(bW,{ImageColor3=z.Muted},0.25)end)bV.MouseButton1Click:Connect(function()if b6 then co()else cn()end end)end bQ.MouseButton1Click:Connect(function()if cg then cg=false return end if b5()then b3(not b1)end end)function b0:PopOut()cn()end function b0:Dock()co()end function b0:IsPoppedOut()return b6 end function b0:SetCollapsed(cp)b3(cp)end function b0:Collapse()b3(true)end function b0:Expand()b3(false)end function b0:IsCollapsed()return b1 end function b0:SetTitle(cp)b0.Name=tostring(cp)bX.Text=b0.Name end b0._userVisible=bK.Visible~=false function b0:IsVisible()return b0._userVisible end function b0:SetVisible(cp)cp=cp and true or false if cp==b0._userVisible then return end b0._userVisible=cp if not cp then for cq,cr in ipairs(b0._items)do if cr._onHide then cr._onHide()end if cr.Open and type(cr.SetOpen)=='function'then cr:SetOpen(false)end end end bP.Visible=cp bM._controlsDirty=true end if not b0._userVisible then bP.Visible=false end function b0:Destroy()for cp=#b0._items,1,-1 do local cq=b0._items[cp]if type(cq.Destroy)=='function'then cq:Destroy()end end local cp=b0.Parent local cq=table.find(cp._groupboxes,b0)if cq then table.remove(cp._groupboxes,cq)end bN.Counts[bO]=math.max(bN.Counts[bO]-1,0)co(true)b0._destroyed=true bM._controlsDirty=true bP:Destroy()end if bK.Collapsed then b3(true,true)end if bK.PoppedOut then task.defer(cn)end return b0 end local function bK(bL)return function(bM,bN,bO)bN=l(bN,{Title='Name'})bN.Side=bL return bM:Groupbox(bN,bO)end end aS.CreateGroupbox=aS.Groupbox aS.AddGroupbox=aS.Groupbox aS.AddLeftGroupbox=bK('Left')aS.AddRightGroupbox=bK('Right')function aS:ButtonRow(bL)local bM=type(bL)=='table'and(bL.Buttons or bL)or{}local bN=aM(self).Compact local bO=E and 34 or 30 local bP=aO(self,'Frame',bO+(bN and 4 or 14),{})local bQ=bN and 14 or 7 local bR=ai('Frame',{Position=UDim2.fromOffset(bQ,bN and 2 or 7),Size=UDim2.new(1,-bQ*2,0,bO),BackgroundTransparency=1,Parent=bP})local bS=math.max(#bM,1)local bT={Buttons={}}local bU={}for bV,bW in ipairs(bM)do if type(bW)=='string'then bW={Name=bW}end local bX=bW.Name or bW.Title or'Button'table.insert(bU,bX)local bY,bZ=bF(bR,bX,{Position=UDim2.new((bV-1)/bS,(bV-1)*6/bS,0,0),Size=UDim2.new(1/bS,-6*(bS-1)/bS,1,0)},function()aJ(bW.Callback)end)bZ.TextSize=13 if bW.Style=='Primary'then ah(bY,{BackgroundColor3=z.Accent,BackgroundTransparency=0.12},0)ah(bZ,{TextColor3=z.AccentDark},0)elseif bW.Style=='Danger'then ah(bZ,{TextColor3=z.Error},0)end bT.Buttons[bV]={Button=bY,Label=bZ}end function bT:SetText(bV,bW)local bX=bT.Buttons[bV]if bX then bX.Label.Text=tostring(bW)end end return m(self,{Name=table.concat(bU,' '),Visible=not(type(bL)=='table'and bL.Visible==false)},bT,bP,'ButtonRow')end local function bL(bM,bN,bO,bP)local bQ=E and 34 or 30 local bR=aO(bM,'Frame',bQ+4,{})local bS=aM(bM).Compact and 14 or 7 local bT local bU=bO and bF(bR,bO,{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-bS,0,2),Size=UDim2.fromOffset(0,bQ),AutomaticSize=Enum.AutomaticSize.X},function()aJ(bP,bT.Text)end)local bV=ai('Frame',{Position=UDim2.fromOffset(bS,2),Size=UDim2.new(1,-(bS*2+(bU and 70 or 0)),0,bQ),BackgroundColor3=z.Surface,BorderSizePixel=0,Parent=bR})aj(bV,UDim.new(0,6))local bW=ak(bV)bT=ai('TextBox',{Position=UDim2.fromOffset(8,0),Size=UDim2.new(1,-16,1,0),BackgroundTransparency=1,Text='',PlaceholderText=bN,PlaceholderColor3=z.Muted,TextColor3=z.Text,TextSize=13,FontFace=D.Regular,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=false,Parent=bV})bT.Focused:Connect(function()ah(bW,{Color=z.StrokeHover},0.15)end)bT.FocusLost:Connect(function(bX)ah(bW,{Color=z.Stroke},0.2)if bX and bT.Text~=''then aJ(bP,bT.Text)end end)if bU then local function bX()local bY=bU.AbsoluteSize.X/bM.Window.Scale.Scale bV.Size=UDim2.new(1,-(bS*2+bY+6),0,bQ)end bU:GetPropertyChangedSignal('AbsoluteSize'):Connect(bX)task.defer(bX)end return m(bM,{Name=bN},{Get=function()return bT.Text end,Set=function(bX,bY)bT.Text=tostring(bY or'')end},bR,'ActionInput')end local function bM(bN)return(tostring(bN or''):match('^%s*(.-)%s*$'))end local function bN(bO,bP,bQ,bR)if bO._groupbox then return bO end local bS=bO:Groupbox({Name=bP.Name or bQ,Icon=bP.Icon or bR,Side=bP.Side})bS._manager=true return bS end function aS:ConfigManager(bO)bO=l(bO,{Title='Name'})local bP=bN(self,bO,'Configs','folder')local bQ=self.Window local bR={}local bS,bT,bU local function bV(bW,bX,bY)bQ:Notify({Title=bX,Content=bY,Type=bW and'Success'or'Error',Duration=3})end local function bW()bT:Set(('loaded: %s   |   autoload: %s'):format(bQ.LoadedConfig or'none',bQ:GetAutoload()or'none'))end local function bX()local bY=bS:Get()if not bY then bV(false,'No config selected','Pick one from the list first')end return bY end local bY=bL(bP,bO.Placeholder or'config name',nil,function(bY)bR:Create(bY)end)local bZ=bQ:ListConfigs()local b_=bQ.LoadedConfig or bQ:GetAutoload()bS=bP:Dropdown({Stacked=true,Options=bZ,Default=table.find(bZ,b_)and b_ or nil,EmptyText='--',NoneText='--'})bP:ButtonRow({{Name='Create',Callback=function()bR:Create(bY:Get())end},{Name='Save',Callback=function()bR:Save()end}})bP:ButtonRow({{Name='Load',Callback=function()bR:Load()end},{Name='Delete',Style='Danger',Callback=function()bR:Delete()end}})bP:ButtonRow({{Name='Set autoload',Callback=function()bR:SetAutoload()end},{Name='Clear autoload',Callback=function()bR:ClearAutoload()end}})bP:ButtonRow({{Name='Rename',Callback=function()bR:Rename(nil,bY:Get())end},{Name='Reset',Style='Danger',Callback=function()bR:Reset()end}})bT=bP:Label('loaded: none   |   autoload: none')bU=bP:Dropdown({Name='Autoload mode',Stacked=true,Options={'All accounts','This account'},Default=bQ:GetAutoloadMode()=='Account'and'This account'or'All accounts',AllowNone=false,Callback=function(b0)bR:SetAutoloadMode(b0=='This account'and'Account'or'Global')end})bP:Button({Name='Refresh list',Callback=function()bR:Refresh()end})bP:Divider({Text='share'})bP:Button({Name='Copy code',Callback=function()bR:Export()end})local b0=bL(bP,'paste a config code...',nil,function(b0)bR:Import(b0)end)bP:Button({Name='Import code',Callback=function()bR:Import(b0:Get())end})function bR:Refresh()local b1=bQ:ListConfigs()local b2=bS:Get()bS:Refresh(b1,true)if b2 and not table.find(b1,b2)then bS:Set(bQ.LoadedConfig and table.find(b1,bQ.LoadedConfig)and bQ.LoadedConfig or nil,true)end bW()end local function b1(b2)bR:Refresh()bS:Set(b2,true)end function bR:Create(b2)b2=bM(b2)if b2==''then bV(false,'Name the config','Type a name before creating it')return end if not bi(b2)then bV(false,'Invalid name','Names cannot contain \\ / : * ? " < > |')return end local b3,b4=bQ:SaveConfig(b2)if b3 then bQ.LoadedConfig=b2 bY:Set('')b1(b2)end bV(b3,b3 and'Config created'or'Create failed',b3 and b2 or tostring(b4))end function bR:Save(b2)b2=b2 or bS:Get()if not b2 then local b3=bM(bY:Get())if b3==''then bV(false,'No config selected','Pick one from the list or type a name')return end return bR:Create(b3)end local b3,b4=bQ:SaveConfig(b2)if b3 then bQ.LoadedConfig=b2 bW()end bV(b3,b3 and'Config saved'or'Save failed',b3 and b2 or tostring(b4))end function bR:Load(b2)b2=b2 or bX()if not b2 then return end local b3,b4=bQ:LoadConfig(b2)bV(b3,b3 and'Config loaded'or'Load failed',b3 and b2 or tostring(b4))end function bR:Delete(b2)b2=b2 or bX()if not b2 then return end bQ:Confirm({Title='Delete config',Content='Remove '..b2..'? This cannot be undone.',Icon='trash-2',ConfirmText='Delete',Callback=function()local b3,b4=bQ:DeleteConfig(b2)if b3 then if bQ:GetAutoload('Account')==b2 then bQ:SetAutoload(nil,'Account')end if bQ:GetAutoload('Global')==b2 then bQ:SetAutoload(nil,'Global')end bS:Set(nil,true)end bR:Refresh()bV(b3,b3 and'Config deleted'or'Delete failed',b3 and b2 or tostring(b4))end})end function bR:Rename(b2,b3)b2=b2 or bX()if not b2 then return end b3=bM(b3)if b3==''then bV(false,'Name the config','Type the new name in the name box')return end if not bi(b3)then bV(false,'Invalid name','Names cannot contain \\ / : * ? " < > |')return end local b4,b5=bQ:RenameConfig(b2,b3)if b4 then bY:Set('')b1(b3)end bV(b4,b4 and'Config renamed'or'Rename failed',b4 and(b2..' -> '..b3)or tostring(b5))end function bR:Reset()bQ:Confirm({Title='Reset settings',Content=[[Put every setting back to its default and delete this script's folder? Saved configs, themes and autoload are removed for good.]],Icon='rotate-ccw',ConfirmText='Reset',Callback=function()bQ:ResetConfig()local b2=bQ:ClearWorkspace()bQ:_applyDefaultTheme()bS:Set(nil,true)bR:Refresh()bU:Set('All accounts',true)bV(b2,b2 and'Settings reset'or'Reset incomplete',b2 and'Everything is back to its default'or'Some files in '..bQ.ConfigFolder..' could not be deleted')end})end function bR:SetAutoload(b2)b2=b2 or bX()if not b2 then return end local b3,b4=bQ:SetAutoload(b2)bV(b3,b3 and'Autoload set'or'Autoload failed',b3 and b2 or tostring(b4))end function bR:ClearAutoload()local b2=bQ:GetAutoload()if not b2 then bV(false,'No autoload','Nothing is set to autoload')return end local b3,b4=bQ:SetAutoload(nil)bV(b3,b3 and'Autoload cleared'or'Clear failed',b3 and b2 or tostring(b4))end function bR:ToggleAutoload(b2)b2=b2 or bX()if not b2 then return end if bQ:GetAutoload()==b2 then bR:ClearAutoload()else bR:SetAutoload(b2)end end function bR:SetAutoloadMode(b2)local b3,b4=bQ:SetAutoloadMode(b2)local b5=b2=='Account'and'This account'or'All accounts'if bU:Get()~=b5 then bU:Set(b5,true)end bV(b3~=false,b3~=false and'Autoload mode'or'Mode change failed',b3~=false and b5 or tostring(b4))end function bR:Export(b2)local b3,b4=bQ:ExportConfig(b2)if not b3 then bV(false,'Export failed',tostring(b4))return nil end bQ:CopyToClipboard(b3,'Config code')return b3 end function bR:Import(b2)b2=bM(b2)if b2==''then bV(false,'Nothing to import','Paste a config code first')return end local b3,b4=bQ:DecodeConfig(b2)if not b3 then bV(false,'Import failed','Invalid config code')return end local b5=bM(bY:Get())if b5==''then b5=nil if bi(b4.Name)then b5=b4.Name local b6=2 while bQ:ConfigExists(b5)do b5=('%s (%d)'):format(b4.Name,b6)b6+=1 end end elseif not bi(b5)then bV(false,'Invalid name','Names cannot contain \\ / : * ? " < > |')return end local function b6()local b7,b8=bQ:ImportConfig(b2,b5,true)if b7 then b0:Set('')if b5 then bY:Set('')b1(b5)end end bV(b7,b7 and'Config imported'or'Import failed',b7 and(b5 or'Applied to current settings')or tostring(b8))end if b4.Folder and b4.Folder~=bQ.ConfigFolder then bQ:Confirm({Title='Different script',Content=([[This config was made for %s. Import it anyway? Only matching settings are applied.]]):format(b4.Folder),Icon='triangle-alert',ConfirmText='Import',Callback=b6})return end b6()end local b2=bQ:OnConfigChanged(function()bR:Refresh()if bQ.LoadedConfig and bS:Get()==nil then bS:Set(bQ.LoadedConfig,true)end end)bT._listeners=bT._listeners or{}table.insert(bT._listeners,b2)bW()return bR end local bO={'Midnight','Nebula','Synthwave','Sakura','Velvet','Rose','Crimson','Sunset','Amber','Gold','Cyber','Toxic','Matcha','Emerald','Aurora','Ocean','Frost','Abyss','Mono','Halloween','Haunted','Christmas','Valentine','Lunar','Tropical','Dracula','Coffee'}local function bP()local bQ,bR={},{}for bS,bT in ipairs(bO)do if k.ThemePresets[bT]then table.insert(bQ,bT)bR[bT]=true end end local bS={}for bT in pairs(k.ThemePresets)do if not bR[bT]then table.insert(bS,bT)end end table.sort(bS)for bT,bU in ipairs(bS)do table.insert(bQ,bU)end return bQ end function aS:ThemeManager(bQ)bQ=l(bQ,{Title='Name'})local bR=bN(self,bQ,'Themes','palette')local bS=self.Window local bT={}local bU,bV,bW,bX local bY,bZ,b_,b0,b1,b2 local b3,b4,b5,b6 local b7,b8,b9,ca local function cb(cc,cd,ce)bS:Notify({Title=cd,Content=ce,Type=cc and'Success'or'Error',Duration=3})end local function cc()local cd=bS:GetDefaultTheme()bV:Set('Default theme: '..(cd or'none'))local ce=bU:Get()or bX:Get()bW:SetText(2,(ce and ce==cd)and'Clear Default'or'Set Default')end local function cd()local ce=bU:Get()if not ce then cb(false,'No theme selected','Pick one from the list first')end return ce end bX=bR:Dropdown({Name='Preset',Options=bP(),Default=k.ThemePresets[k.ThemeName or'']and k.ThemeName or nil,NoneText='custom',AllowNone=false,Callback=function(ce)if ce then k:SetTheme(ce)bU:Set(nil,true)cc()end end})local ce={None='None',Snow='Snow',Rain='Rain',Ember='Hell Fire',Sakura='Sakura',Fireflies='Fireflies',Matrix='Matrix'}if bS._backdrop and bQ.Weather~=false then bY=bR:Dropdown({Name='Weather',Options={'Snow','Rain','Hell Fire','Sakura','Fireflies','Matrix','None'},Default=ce[bS.Weather]or'None',AllowNone=false,Callback=function(cf)if cf then bS:SetWeather(cf)end end})end if bS._backdrop and bQ.Weather~=false then bZ=bR:Dropdown({Name='Weather Mode',Options={'Screen','UI'},Default=bS.WeatherMode,AllowNone=false,Callback=function(cf)if cf then bS:SetWeatherMode(cf)end end})end if bS._backdrop and bQ.Dim~=false then b_=bR:Toggle({Name='Dim',Default=bS._backdropDim,Callback=function(cf)bS:SetDim(cf)end})end if bQ.Transparent~=false then b0=bR:Toggle({Name='Transparent',Default=bS.Transparent==true,Callback=function(cf)bS:SetTransparent(cf)end})end if bQ.DragSkeleton~=false and bQ.DragStyle~=false then b1=bR:Dropdown({Name='Drag Style',Options=k.DragStyles,Default=bS.DragStyle,AllowNone=false,Callback=function(cf)if cf then bS:SetDragStyle(cf)end end})end if bQ.IslandStyle~=false then b2=bR:Dropdown({Name='Dynamic Island',Options=k.IslandStyles,Default=bS.IslandStyle,AllowNone=false,Callback=function(cf)if cf then bS:SetIslandStyle(cf)end end})end if bQ.AdaptiveSize~=false then b9=bR:Toggle({Name='Adaptive Size',Default=bS:GetAdaptiveSize(),Callback=function(cf)bS:SetAdaptiveSize(cf)end})end if bQ.Scale~=false then b7=bR:Slider({Name='UI Scale',Min=60,Max=150,Increment=5,Default=math.floor(bS:GetUIScale()*100+0.5),Suffix='%',Callback=function(cf)if not(b7 and b7.Dragging)then bS:SetUIScale(cf/100)end end,OnRelease=function(cf)bS:SetUIScale(cf/100)end})end if bQ.Density~=false then b8=bR:Dropdown({Name='Density',Options={'Compact','Default','Comfortable'},Default=k.Density,AllowNone=false,Callback=function(cf)if cf then k:SetDensity(cf)end end})end if bQ.CornerRadius~=false then ca=bR:Slider({Name='Corner Radius',Min=0,Max=20,Increment=1,Default=k:GetCornerRadius(),Suffix='px',Callback=function(cf)k:SetCornerRadius(cf)end})end if bQ.Background~=false then b6=function(cf)if cf==nil or cf==''then return'None'end return table.find(bS:ListBackgrounds(),cf)and cf or nil end local function cf(cg,ch)task.spawn(function()local ci,cj=bS:SetBackground(cg)if ci and not ch then b3:Set(b6(bS.Background),true)elseif not ci and cj~='replaced by a newer background'then cb(false,'Background failed',tostring(cj))end end)end local cg=bS:ListBackgrounds()table.insert(cg,1,'None')b3=bR:Dropdown({Name='Background',Options=cg,Default=b6(bS.Background),NoneText='custom',AllowNone=false,Callback=function(ch)if ch then cf(ch,true)end end})b4=bL(bR,'image id or url','Set',function(ch)ch=bM(ch)if ch==''then cb(false,'No image','Paste an image id or link first')return end cf(ch)end)b5=bR:Slider({Name='Background Opacity',Min=0,Max=100,Default=math.floor((1-bS.BackgroundTransparency)*100+0.5),Suffix='%',Callback=function(ch)bS:SetBackgroundTransparency(1-ch/100)end})end local cf=bL(bR,bQ.Placeholder or'theme name','Create',function(cf)bT:Create(cf)end)bU=bR:Dropdown({Name='Theme',Options=bS:ListThemes(),Default=(function()local cg=bS:GetDefaultTheme()return cg and not k.ThemePresets[cg]and cg or nil end)(),EmptyText='no themes',NoneText='select',Callback=function()cc()end})bR:ButtonRow({{Name='Save',Callback=function()bT:Save()end},{Name='Load',Callback=function()bT:Load()end}})bW=bR:ButtonRow({{Name='Delete',Callback=function()bT:Delete()end},{Name='Set Default',Callback=function()bT:ToggleDefault()end}})bV=bR:Label('Default theme: none')function bT:Refresh()bU:Refresh(bS:ListThemes(),true)if b3 then local cg=bS:ListBackgrounds()table.insert(cg,1,'None')b3:Refresh(cg,true,true)end cc()end function bT:Create(cg)cg=bM(cg)if cg==''then cb(false,'Name the theme','Type a name before creating it')return end if k.ThemePresets[cg]then cb(false,'Name taken',cg..' is a built-in preset')return end local ch,ci=bS:SaveTheme(cg)bT:Refresh()if ch then bU:Set(cg,true)cf:Set('')cc()end cb(ch,ch and'Theme created'or'Create failed',ch and cg or tostring(ci))end function bT:Save(cg)cg=cg or cd()if not cg then return end local ch,ci=bS:SaveTheme(cg)cb(ch,ch and'Theme saved'or'Save failed',ch and cg or tostring(ci))end function bT:Load(cg)cg=cg or cd()if not cg then return end local ch,ci=bS:LoadTheme(cg)if ch then bX:Set(nil,true)end cb(ch~=false,ch and'Theme loaded'or'Load failed',ch and cg or tostring(ci))end function bT:Delete(cg)cg=cg or cd()if not cg then return end bS:Confirm({Title='Delete theme',Content='Remove '..cg..'? This cannot be undone.',Icon='trash-2',ConfirmText='Delete',Callback=function()local ch,ci=bS:DeleteTheme(cg)bT:Refresh()cb(ch,ch and'Theme deleted'or'Delete failed',ch and cg or tostring(ci))end})end function bT:ToggleDefault(cg)cg=cg or bU:Get()or bX:Get()if not cg then cb(false,'Nothing selected','Pick a theme or a preset first')return end local ch=bS:GetDefaultTheme()==cg local ci,cj=bS:SetDefaultTheme(not ch and cg or nil)cc()cb(ci~=false,ch and'Default cleared'or'Default theme set',ci~=false and cg or tostring(cj))end if bQ.Customize~=false then bR:Divider()local cg=bQ.Colors or{{'Accent','Accent'},{'Background','Background'},{'Surface2','Surface'},{'Text','Text'},{'Muted','Muted text'}}for ch,ci in ipairs(cg)do local cj,ck=ci[1],ci[2]or ci[1]local cl,cm=nil,false local cn cn=bR:ColorPicker({Name=ck,Default=z[cj],Callback=function(co)cl=co if cm then return end cm=true task.delay(0.08,function()cm=false k:SetTheme({[cj]=cl},true)bX:Set(nil,true)end)end})table.insert(k._themeListeners,function()if cn.Value~=z[cj]then cn:Set(z[cj],true)end end)end end if bQ.Flag~=false then local cg=type(bQ.Flag)=='string'and bQ.Flag or'__Theme'local ch={_type='Theme',_searchName='Theme',_searchKey='theme',_listeners={}}function ch:Get()local ci={}for cj,ck in ipairs(n)do ci[ck]=bc(z[ck])end return{Name=bX:Get()or bU:Get(),Colors=ci,Weather=bY and bS.Weather or nil,WeatherMode=bZ and bS.WeatherMode or nil,Dim=if b_ then bS._backdropDim==true else nil,Transparent=if b0 then bS.Transparent==true else nil,DragStyle=b1 and bS.DragStyle or nil,IslandStyle=b2 and bS.IslandStyle or nil,CornerRadius=ca and k:GetCornerRadius()or nil,UIScale=b7 and bS:GetUIScale()or nil,AdaptiveSize=if b9 then bS:GetAdaptiveSize()else nil,Density=b8 and k.Density or nil,Background=b3 and(bS.Background or'')or nil,BackgroundTransparency=b3 and bS.BackgroundTransparency or nil}end function ch:Set(ci)if type(ci)~='table'then return end if type(ci.Colors)=='table'then k:SetTheme(ci.Colors)end local cj=type(ci.Name)=='string'and ci.Name or nil if cj and k.ThemePresets[cj]then k.ThemeName=cj bX:Set(cj,true)bU:Set(nil,true)else if cj then k.ThemeName=cj end bX:Set(nil,true)bU:Set(cj and table.find(bS:ListThemes(),cj)and cj or nil,true)end if bY and type(ci.Weather)=='string'then bS:SetWeather(ci.Weather)bY:Set(ce[bS.Weather]or'None',true)end if bZ and type(ci.WeatherMode)=='string'then bS:SetWeatherMode(ci.WeatherMode)bZ:Set(bS.WeatherMode,true)end if b_ and type(ci.Dim)=='boolean'then bS:SetDim(ci.Dim)b_:Set(ci.Dim,true)end if b0 and type(ci.Transparent)=='boolean'then bS:SetTransparent(ci.Transparent)b0:Set(ci.Transparent,true)end if b1 and type(ci.DragStyle)=='string'then b1:Set(bS:SetDragStyle(ci.DragStyle),true)elseif b1 and type(ci.DragSkeleton)=='boolean'then bS:SetDragSkeleton(ci.DragSkeleton)b1:Set(bS.DragStyle,true)end if b2 and type(ci.IslandStyle)=='string'then b2:Set(bS:SetIslandStyle(ci.IslandStyle),true)end if ca and tonumber(ci.CornerRadius)then ca:Set(k:SetCornerRadius(ci.CornerRadius),true)end if b9 and type(ci.AdaptiveSize)=='boolean'then bS:SetAdaptiveSize(ci.AdaptiveSize)b9:Set(ci.AdaptiveSize,true)end if b7 and tonumber(ci.UIScale)then bS:SetUIScale(tonumber(ci.UIScale))b7:Set(math.floor(bS:GetUIScale()*100+0.5),true)end if b8 and type(ci.Density)=='string'then b8:Set(k:SetDensity(ci.Density),true)end if b3 and tonumber(ci.BackgroundTransparency)then bS:SetBackgroundTransparency(tonumber(ci.BackgroundTransparency))b5:Set(math.floor((1-bS.BackgroundTransparency)*100+0.5),true)end if b3 and type(ci.Background)=='string'and ci.Background~=(bS.Background or'')then local ck=ci.Background b3:Set(b6(ck),true)task.spawn(bS.SetBackground,bS,ck)end cc()end k.Flags[cg]=ch bS:_flagCreated(cg,ch)end bS._workspaceListeners=bS._workspaceListeners or{}table.insert(bS._workspaceListeners,function()bU:Set(nil,true)bT:Refresh()end)cc()return bT end aS.CreateButtonRow=aS.ButtonRow aS.CreateConfigManager=aS.ConfigManager aS.CreateThemeManager=aS.ThemeManager local bQ={Plain=22,Row=24,Badge=28,Dot=24,Bar=38,Stat=46}local function bR(bS)return k._color(bS)or z.Accent end local function bS(bT)if bT==math.floor(bT)then return tostring(math.floor(bT))end return string.format('%.1f',bT)end local function bT(bU,bV)if type(bU)=='number'and type(bV)=='number'then return bU,bV end if type(bU)=='string'then local bW=(bU:gsub(',',''))local bX,bY=bW:match('^%s*(%-?[%d%.]+)%s*/%s*(%-?[%d%.]+)')if bX then return tonumber(bX),tonumber(bY)end end return nil,nil end function aS:Status(bU)bU=l(bU,{Title='Name',Text='Value',Content='Value',CurrentValue='Value',Default='Value'})local bV=bQ[bU.Style]and bU.Style or'Plain'local bW=aM(self).Compact local bX=self.Window local bY=bQ[bV]local bZ=bW and 0 or 8 local b_=aO(self,'Frame',bY+bZ*2,bU)local b0=ai('Frame',{Position=UDim2.fromOffset(14,bZ),Size=UDim2.new(1,-28,0,bY),BackgroundTransparency=1,Parent=b_})local b1={Value=bU.Value,Max=bU.Max,Tone=bU.Tone or'Accent',Name=bU.Name or'',Color=bU.Color or bU.ValueColor}local b2,b3,b4,b5,b6,b7,b8 local b9=false local function ca()return bV=='Plain'and(b1.Name..':')or b1.Name end if bV=='Plain'then ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,5),Parent=b0})b2=am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,TextTruncate=Enum.TextTruncate.None,LayoutOrder=1,Parent=b0})b3=am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,TextSize=12,TextColor3=z.Text,TextTruncate=Enum.TextTruncate.None,LayoutOrder=2,Parent=b0})elseif bV=='Stat'then b2=am({Position=UDim2.fromOffset(0,3),Size=UDim2.new(1,0,0,14),TextSize=11,TextColor3=z.Muted,Parent=b0})b3=am({Position=UDim2.fromOffset(0,18),Size=UDim2.new(1,0,0,24),TextSize=20,FontFace=D.Bold,TextColor3=z.Text,Parent=b0})else local cb=0 if bV=='Dot'then cb=18 b7=ai('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,5,0.5,0),Size=UDim2.fromOffset(8,8),BackgroundColor3=bR(b1.Tone),BackgroundTransparency=0.4,BorderSizePixel=0,Parent=b0})aj(b7,UDim.new(1,0))b6=ai('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,5,0.5,0),Size=UDim2.fromOffset(8,8),BackgroundColor3=bR(b1.Tone),BorderSizePixel=0,Parent=b0})aj(b6,UDim.new(1,0))if bU.Pulse~=false then a:Create(b7,TweenInfo.new(1.4,Enum.EasingStyle.Quad,Enum.EasingDirection.Out,-1),{Size=UDim2.fromOffset(20,20),BackgroundTransparency=1}):Play()else b7.Visible=false end end local cc=bV=='Bar'and 18 or bY b2=am({Position=UDim2.fromOffset(cb,0),Size=UDim2.new(0.55,-cb,0,cc),TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,Parent=b0})if bV=='Badge'then b9=true b4=ai('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0),Size=UDim2.fromOffset(0,22),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=bR(b1.Tone),BackgroundTransparency=0.86,BorderSizePixel=0,Parent=b0})aj(b4,UDim.new(1,0))b5=ak(b4,bR(b1.Tone),0.6)al(b4,10,10)b3=am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,TextSize=12,TextColor3=bR(b1.Tone),TextTruncate=Enum.TextTruncate.None,Parent=b4})else b3=am({AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),Size=UDim2.new(0.45,0,0,cc),TextSize=12,TextColor3=z.Text,TextXAlignment=Enum.TextXAlignment.Right,Parent=b0})end if bV=='Bar'then local cd=ai('Frame',{Position=UDim2.fromOffset(0,25),Size=UDim2.new(1,0,0,5),BackgroundColor3=z.Surface3,BorderSizePixel=0,ClipsDescendants=true,Parent=b0})aj(cd,UDim.new(1,0))b8=ai('Frame',{Size=UDim2.new(0,0,1,0),BackgroundColor3=bR(b1.Tone),BorderSizePixel=0,Parent=cd})aj(b8,UDim.new(1,0))end end local cb=nil local function cc(cd)b2.Text=k._rich(ca())local ce=b1.Value local cf=ce==nil and(bU.Placeholder or'-')or tostring(ce)if bV=='Bar'then local cg,ch=bT(ce,b1.Max)if cg and ch then b1.Max=ch cf=bS(cg)..' / '..bS(ch)local ci=ch>0 and math.clamp(cg/ch,0,1)or 0 ah(b8,{Size=UDim2.new(ci,0,1,0)},cd and 0.4 or 0,Enum.EasingStyle.Quint)elseif type(ce)=='number'and ce<=1 then cf=string.format('%d%%',math.floor(ce*100+0.5))ah(b8,{Size=UDim2.new(math.clamp(ce,0,1),0,1,0)},cd and 0.4 or 0,Enum.EasingStyle.Quint)end end cf=k._rich((bU.Prefix or'')..cf..(bU.Suffix or''))local cg=cb~=nil and cf~=cb cb=cf b3.Text=cf local ch=bR(b1.Tone)local ci=cd and 0.25 or 0 local cj=not b9 and k._color(b1.Color)or z.Text if not b9 and not(cg and cd and bU.Flash~=false)then ah(b3,{TextColor3=cj},ci)end if b4 then ah(b4,{BackgroundColor3=ch},ci)ah(b5,{Color=ch},ci)ah(b3,{TextColor3=ch},ci)end if b6 then ah(b6,{BackgroundColor3=ch},ci)ah(b7,{BackgroundColor3=ch},0)end if b8 then ah(b8,{BackgroundColor3=ch},ci)end if cg and cd and not b9 and bU.Flash~=false then ah(b3,{TextColor3=z.Accent},0.08)task.delay(0.1,function()if b3.Parent then ah(b3,{TextColor3=k._color(b1.Color)or z.Text},0.45)end end)end end b2.RichText=true b3.RichText=true ag(b0,function()if cb~=nil then cc(false)end end)function b1:Set(cd,ce)b1.Value=cd if ce~=nil then b1.Max=ce end cc(true)end function b1:Get()return b1.Value end function b1:SetTone(cd)b1.Tone=cd cc(true)end function b1:SetColor(cd)b1.Color=cd cc(true)end function b1:SetName(cd)b1.Name=tostring(cd)cc(false)end function b1:Text()return b3.Text end function b1._shownColor()if b1.Color~=nil then return k._color(b1.Color)or z.Text end if bV=='Badge'or bV=='Dot'or bV=='Bar'then return bR(b1.Tone)end return z.Text end b1._listeners={}if type(bU.Update)=='function'then local cd=math.max(tonumber(bU.UpdateRate)or 1,0.05)local ce=true table.insert(b1._listeners,function()ce=false end)task.spawn(function()while ce and b_.Parent do local cf,cg,ch=aK(bU.Update)if cf then if cg~=nil then b1.Value=cg end if type(ch)=='number'then b1.Max=ch elseif type(ch)=='string'or typeof(ch)=='Color3'then b1.Tone=ch end cc(true)else warn('[AirFlow] status update error: '..tostring(cg))end task.wait(cd)end end)function b1:SetUpdateRate(cf)cd=math.max(tonumber(cf)or cd,0.05)end end if bU.Pin then table.insert(bX._pinned,b1)table.insert(b1._listeners,function()local cd=table.find(bX._pinned,b1)if cd then table.remove(bX._pinned,cd)end end)end cc(false)return m(self,bU,b1,b_,'Status')end function aS:Statuses(bU,bV)local bW={}for bX,bY in ipairs(bU or{})do local bZ=type(bY)=='table'and table.clone(bY)or{Name=tostring(bY)}for b_,b0 in pairs(bV or{})do if bZ[b_]==nil then bZ[b_]=b0 end end local b_=self:Status(bZ)bW[bZ.Name or bZ.Title or bX]=b_ end return bW end function aS:StatusList(bU)bU=l(bU,{Title='Name'})local bV=aM(self).Compact local bW=self.Window local bX=math.max(math.floor(tonumber(bU.MaxRows)or 5),1)local bY=aO(self,'Frame',0,bU)bY.AutomaticSize=Enum.AutomaticSize.Y if bV then al(bY,14,14,6,8)else al(bY,14,14,11,12)end ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,4),Parent=bY})local bZ=am({Size=UDim2.new(1,0,0,16),Text=string.upper(tostring(bU.Name or'')),TextSize=11,TextColor3=z.Muted,Visible=tostring(bU.Name or'')~='',LayoutOrder=1,Parent=bY})local b_=ai('ScrollingFrame',{Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,ScrollBarImageColor3=z.Accent,ScrollBarImageTransparency=0.4,ScrollingDirection=Enum.ScrollingDirection.Y,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),ScrollingEnabled=false,LayoutOrder=2,Parent=bY})b_:SetAttribute('NoDrag',true)local b0=ai('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=b_})local b1=al(b0,0,0,0,0)ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,2),Parent=b0})local b2=am({Size=UDim2.new(1,0,0,24),AutomaticSize=Enum.AutomaticSize.Y,Text=tostring(bU.EmptyText or'Nothing yet'),TextSize=13,LineHeight=1.1,FontFace=D.Regular,TextColor3=z.Muted,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,LayoutOrder=0,Parent=b0})local b3,b4,b5,b6={},{},nil,{}local b7={_listeners={}}local function b8()if b7._destroyed then return end local b9=bW.Scale.Scale local ca=#b4 local cb=0 if ca==0 then cb=b2.AbsoluteSize.Y/b9 else local cc=math.min(ca,bX)for cd=1,cc do cb+=b3[cd].Frame.AbsoluteSize.Y/b9 end cb+=(cc-1)*2 end cb=math.ceil(cb)local cc=ca>bX b_.ScrollingEnabled=cc b1.PaddingRight=UDim.new(0,cc and 8 or 0)if b_.Size.Y.Offset~=cb then b_.Size=UDim2.new(1,0,0,cb)end local cd=math.max(b_.AbsoluteCanvasSize.Y-b_.AbsoluteWindowSize.Y,0)/b9 if b_.CanvasPosition.Y>cd then b_.CanvasPosition=Vector2.new(0,cd)end end local function b9(ca)if ca.Value.Visible then ca.Text.Size=UDim2.new(1,-(math.ceil(ca.Value.AbsoluteSize.X/bW.Scale.Scale)+12),0,24)else ca.Text.Size=UDim2.new(1,0,0,24)end end local function ca(cb)local cc=ai('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=cb,Parent=b0})local cd={Frame=cc,Text=am({Size=UDim2.new(1,0,0,24),AutomaticSize=Enum.AutomaticSize.Y,Text='',TextSize=13,LineHeight=1.1,FontFace=D.Regular,TextColor3=z.Muted,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,RichText=true,Parent=cc}),Value=am({AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),Size=UDim2.new(0,0,0,24),AutomaticSize=Enum.AutomaticSize.X,Text='',TextSize=12,FontFace=D.Medium,TextColor3=z.Text,RichText=true,TextXAlignment=Enum.TextXAlignment.Right,TextTruncate=Enum.TextTruncate.None,Visible=false,Parent=cc})}cd.Connections={cc:GetPropertyChangedSignal('AbsoluteSize'):Connect(b8),cd.Value:GetPropertyChangedSignal('AbsoluteSize'):Connect(function()b9(cd)end)}return cd end local function cb(cc)if type(cc)=='table'then local cd=cc.Text or cc.Name or cc[1]local ce=cc.Tone or cc.Color return{Text=tostring(cd==nil and''or cd),Value=cc.Value~=nil and tostring(cc.Value)or nil,Tone=(type(ce)=='string'or typeof(ce)=='Color3')and ce or nil}end return{Text=tostring(cc)}end local function cc(cd)return cd.Text..'\0'..(cd.Value or'\1')..'\0'..tostring(cd.Tone or'')end local function cd(ce,cf)local cg=cc(cf)if ce.Key==cg then return end ce.Key=cg ce.Text.Text=k._rich(cf.Text)local ch=cf.Tone and k._color(cf.Tone)or nil if cf.Value then ce.Value.Text=k._rich(cf.Value)ce.Value.Visible=true ah(ce.Value,{TextColor3=ch or z.Text},0)ah(ce.Text,{TextColor3=z.Muted},0)else ce.Value.Visible=false ah(ce.Text,{TextColor3=ch or z.Muted},0)end b9(ce)end local function ce(cf)for cg,ch in ipairs(cf.Connections)do ch:Disconnect()end cf.Frame:Destroy()end function b7:Set(cf)if type(cf)~='table'or b7._destroyed then return end local cg,ch={},{}b6={}for ci,cj in ipairs(cf)do b6[ci]=type(cj)=='table'and table.clone(cj)or cj local ck=cb(cj)cg[ci]=ck ch[ci]=cc(ck)end local ci=table.concat(ch,'\2')..'#'..#cg if ci==b5 then return end b5=ci b4=cg for cj,ck in ipairs(b4)do local cl=b3[cj]if not cl then cl=ca(cj)b3[cj]=cl end cd(cl,ck)end for cj=#b3,#b4+1,-1 do ce(b3[cj])b3[cj]=nil end b2.Visible=#b4==0 b8()end function b7:Get()local cf={}for cg,ch in ipairs(b6)do cf[cg]=type(ch)=='table'and table.clone(ch)or ch end return cf end function b7:Clear()b7:Set({})end function b7:SetName(cf)cf=tostring(cf or'')bZ.Text=string.upper(cf)bZ.Visible=cf~=''b7._searchName=cf b7._searchKey=string.lower(cf)end local cf=math.max(tonumber(bU.UpdateRate)or 1,0.05)function b7:SetUpdateRate(cg)cf=math.max(tonumber(cg)or cf,0.05)end ag(b0,function()for cg,ch in ipairs(b3)do if b4[cg]then ch.Key=nil cd(ch,b4[cg])end end end)local cg=b2:GetPropertyChangedSignal('AbsoluteSize'):Connect(b8)table.insert(b7._listeners,function()b7._destroyed=true cg:Disconnect()for ch,ci in ipairs(b3)do for cj,ck in ipairs(ci.Connections)do ck:Disconnect()end end end)local function ch()if bW._destroyed or not bW.Open or bW.Minimized or not b7._userVisible then return false end local ci=self if ci._groupbox then if ci._userVisible==false then return false end ci=ci.Parent end if ci._isSubTab then if ci.Parent.CurrentSubTab~=ci then return false end ci=ci.Parent end return bW.CurrentTab==ci end if type(bU.Update)=='function'then local ci=true table.insert(b7._listeners,function()ci=false end)task.defer(function()local cj=true while ci and bY.Parent do if cj or ch()then cj=false local ck,cl=aK(bU.Update)if ck then if cl~=nil then b7:Set(cl)end else warn('[AirFlow] status list update error: '..tostring(cl))end end task.wait(cf)end end)end b7:Set(bU.Rows or{})return m(self,bU,b7,bY,'StatusList')end aS.CreateStatus=aS.Status aS.AddStatus=aS.Status aS.CreateStatuses=aS.Statuses aS.CreateStatusList=aS.StatusList aS.AddStatusList=aS.StatusList function aS:_mediaCard(bU,bV)bU=l(bU,{Title='Name',Description='Desc'})local bW=aM(self)local bX=bW.Compact local bY=math.clamp(tonumber(bU.Height)or bV,40,600)local bZ=bX and 14 or 8 local b_=type(bU.Name)=='string'and bU.Name~=''local b0=bX and 4 or 10 local b1=b_ and(b0+(bU.Desc and 38 or 22))or(bX and 4 or bZ)local b2=b1+bY+(bX and 6 or bZ)local b3,b4=aO(self,'Frame',b2,bU)aG(b3,b4)local b5,b6 if b_ then b5=am({Position=UDim2.fromOffset(14,b0),Size=UDim2.new(1,-28,0,bW.TitleHeight),Text=bU.Name,TextSize=bW.TextSize,Parent=b3})if bU.Desc then b6=am({Position=UDim2.fromOffset(14,b0+bW.TitleHeight+1),Size=UDim2.new(1,-28,0,bW.DescLine),Text=bU.Desc,TextSize=bW.DescSize,FontFace=D.Regular,TextColor3=z.Muted,Parent=b3})end end local b7=ai('Frame',{Position=UDim2.fromOffset(bZ,b1),Size=UDim2.new(1,-bZ*2,0,bY),BackgroundColor3=z.Surface3,BackgroundTransparency=0.5,BorderSizePixel=0,ClipsDescendants=true,Parent=b3})aj(b7,UDim.new(0,6))ak(b7,z.Stroke)local b8=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(22,22),BackgroundTransparency=1,ImageColor3=z.Muted,ImageTransparency=0.3,ScaleType=Enum.ScaleType.Fit,Parent=b7})local b9=ai('Frame',{AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,30),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=0.35,BorderSizePixel=0,Visible=false,ZIndex=3,Parent=b7})ai('UIGradient',{Rotation=90,Transparency=NumberSequence.new(1,0),Parent=b9})local ca=am({Position=UDim2.fromOffset(10,8),Size=UDim2.new(1,-20,1,-10),TextSize=12,TextColor3=Color3.new(1,1,1),ZIndex=4,Parent=b9})local function cb(cc)cc=cc~=nil and tostring(cc)or''ca.Text=cc b9.Visible=cc~=''end cb(bU.Caption)return bU,{Frame=b3,Stroke=b4,Media=b7,Placeholder=b8,Title=b5,Desc=b6,SetCaption=cb}end function aS:Image(bU)local bV bU,bV=self:_mediaCard(bU,160)local bW=self.Window local bX=bV.Media aq(bV.Placeholder,'image')local function bY(bZ,b_)local b0,b1=pcall(function()return Enum.ScaleType[tostring(bZ)]end)return b0 and b1 or b_ end local bZ=ai('ImageLabel',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ImageTransparency=1,ScaleType=bY(bU.ScaleType or'Crop',Enum.ScaleType.Crop),ZIndex=2,Parent=bX})aj(bZ,UDim.new(0,6))if bU.Color then bZ.ImageColor3=bU.Color end local b_={Value=nil}local b0=0 function b_:SetImage(b1)b0+=1 local b2=b0 b_.Value=b1 if b1==nil or b1==''or b1=='None'then ah(bZ,{ImageTransparency=1},0.2)ah(bV.Placeholder,{ImageTransparency=0.3},0.2)return true end local b3,b4 if type(b1)=='number'then b3='rbxassetid://'..math.floor(b1)elseif type(b1)=='string'and({avatar=true,headshot=true})[b1:lower()]then b3='rbxthumb://type=AvatarHeadShot&id='..j.UserId..'&w=420&h=420'else local b5,b6,b7=pcall(bW._resolveBackground,bW,tostring(b1))if b5 then b3,b4=b6,b7 else b4=tostring(b6)end end if b0~=b2 then return false,'replaced by a newer image'end if not b3 then warn('[AirFlow] image: '..tostring(b4))return false,b4 end bZ.ImageTransparency=1 bZ.Image=b3 task.spawn(function()local b5=0 while not bZ.IsLoaded and b5<4 and b0==b2 and bZ.Parent do b5+=task.wait(0.05)end if b0==b2 and bZ.Parent then ah(bZ,{ImageTransparency=0},0.35)ah(bV.Placeholder,{ImageTransparency=1},0.2)end end)return true end b_.Set=b_.SetImage function b_:Get()return b_.Value end function b_:SetCaption(b1)bV.SetCaption(b1)end function b_:SetScaleType(b1)bZ.ScaleType=bY(b1,bZ.ScaleType)end function b_:SetColor(b1)bZ.ImageColor3=typeof(b1)=='Color3'and b1 or Color3.new(1,1,1)end function b_:SetTitle(b1)if bV.Title then bV.Title.Text=tostring(b1)end end if bU.Image~=nil then task.spawn(b_.SetImage,b_,bU.Image)end return m(self,bU,b_,bV.Frame,'Image')end function aS:Viewport(bU)local bV bU,bV=self:_mediaCard(bU,180)local bW=self.Window local bX=bV.Media aq(bV.Placeholder,'box')local bY=ai('ViewportFrame',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ImageTransparency=1,Ambient=bU.Ambient or Color3.fromRGB(165,160,175),LightColor=bU.LightColor or Color3.fromRGB(255,250,245),LightDirection=Vector3.new(-0.6,-1,-0.8),ZIndex=2,Parent=bX})local bZ=Instance.new('Camera')bZ.FieldOfView=math.clamp(tonumber(bU.FieldOfView)or 35,10,90)bZ.Parent=bY bY.CurrentCamera=bZ local b_=Instance.new('WorldModel')b_.Parent=bY local b0={Model=nil,Spin=bU.Spin~=false,SpinSpeed=tonumber(bU.SpinSpeed)or 25}local b1=math.rad(tonumber(bU.Angle)or 0)local b2=math.rad(tonumber(bU.Pitch)or 10)local b3=tonumber(bU.Distance)or 1 local b4,b5,b6=nil,10,CFrame.new()local b7=nil local b8=0 local b9,ca,cb=false,0,0 local function cc()if not b4 then return end local cd=b6:VectorToWorldSpace(Vector3.new(math.sin(b1)*math.cos(b2),math.sin(b2),-math.cos(b1)*math.cos(b2)))bZ.CFrame=CFrame.lookAt(b4+cd*b5,b4)end local function cd(ce)local cf,cg if ce:IsA('Model')then cf,cg=ce:GetBoundingBox()b6=ce:GetPivot().Rotation elseif ce:IsA('BasePart')then cf,cg=ce.CFrame,ce.Size b6=ce.CFrame.Rotation else return false end b4=cf.Position local ch=math.max(cg.Magnitude/2,0.5)b5=ch/math.tan(math.rad(bZ.FieldOfView/2))*b3 cc()return true end local function ce(cf)local cg=cf if bU.Clone~=false then local ch=cf.Archivable pcall(function()cf.Archivable=true end)local ci,cj=pcall(cf.Clone,cf)pcall(function()cf.Archivable=ch end)cg=ci and cj or nil end if not cg then return nil end local function ch(ci)if ci:IsA('LuaSourceContainer')or ci:IsA('Sound')or ci:IsA('ForceField')then ci:Destroy()elseif ci:IsA('BasePart')then ci.Anchored=true ci.CanCollide=false end end for ci,cj in ipairs(cg:GetDescendants())do pcall(ch,cj)end if cg:IsA('BasePart')then cg.Anchored=true end local ci=cg:FindFirstChildOfClass('Humanoid')if ci then ci.DisplayDistanceType=Enum.HumanoidDisplayDistanceType.None end return cg end local function cf(cg)if type(cg)=='function'then local ch,ci=pcall(cg)cg=ch and ci or nil end if type(cg)=='string'and({avatar=true,player=true,character=true})[cg:lower()]then cg=j end if typeof(cg)=='Instance'and cg:IsA('Player')then local ch=cg.Character if not ch then ch=cg.CharacterAdded:Wait()task.wait(0.5)end cg=ch end return typeof(cg)=='Instance'and cg or nil end function b0:SetModel(cg)b8+=1 local ch=b8 b7=cg if b0.Model then b0.Model:Destroy()b0.Model=nil end b4=nil if cg==nil then ah(bY,{ImageTransparency=1},0.2)ah(bV.Placeholder,{ImageTransparency=0.3},0.2)return true end local ci=cf(cg)if b8~=ch then return false,'replaced by a newer model'end if not ci then return false,'no model to show'end local cj=ce(ci)if not cj then return false,'could not copy the model'end cj.Parent=b_ b0.Model=cj if not cd(cj)then cj:Destroy()b0.Model=nil return false,'not a Model or a part'end bY.ImageTransparency=1 ah(bY,{ImageTransparency=0},0.35)ah(bV.Placeholder,{ImageTransparency=1},0.2)return true end b0.Set=b0.SetModel function b0:Get()return b0.Model end function b0:Refresh()return b0:SetModel(b7)end function b0:SetSpin(cg)b0.Spin=cg~=false end function b0:SetSpinSpeed(cg)b0.SpinSpeed=tonumber(cg)or b0.SpinSpeed end function b0:SetAngle(cg)b1=math.rad(tonumber(cg)or 0)cc()end function b0:SetCaption(cg)bV.SetCaption(cg)end function b0:SetTitle(cg)if bV.Title then bV.Title.Text=tostring(cg)end end bX.InputBegan:Connect(function(cg)if aw(cg)and b0.Model then b9=true ca=av().X end end)bW:_listen('Changed',function(cg)if b9 and aA(cg)then local ch=av().X b1-=(ch-ca)*0.012 ca=ch cc()end end,b0)bW:_listen('Ended',function(cg)if b9 and aw(cg)then b9=false cb=os.clock()+1.5 end end,b0)bW:_listen('Render',function(cg)if b0.Spin and b4 and not b9 and os.clock()>=cb and bW.Open and not bW.Minimized and bV.Frame.Visible then b1+=math.rad(b0.SpinSpeed)*cg cc()end end,b0)if bU.Model~=nil then task.spawn(b0.SetModel,b0,bU.Model)end return m(self,bU,b0,bV.Frame,'Viewport')end function aS:Table(bU)bU=l(bU,{Title='Name',Description='Desc',Data='Rows',OnRowClick='Callback'})local bV=self.Window local bW=aM(self)local bX=bW.Compact local bY=tonumber(bU.RowHeight)or(E and 32 or 26)local bZ=math.max(math.floor(tonumber(bU.MaxRows)or 8),1)local b_=E and 28 or 24 local b0=bX and 12 or 13 local b1=bX and 14 or 8 local b2=type(bU.Name)=='string'and bU.Name~=''local b3=bX and 4 or 10 local b4=bU.Search~=false local b5=E and 30 or 26 local b6=b2 and(b3+(bU.Desc and 38 or 22))or(bX and 4 or b1)local b7=b6+(b4 and b5+6 or 0)local b8=bX and 6 or b1 local b9,ca=aO(self,'Frame',b7+b_+bY+b8,bU)aG(b9,ca)local cb if b2 then cb=am({Position=UDim2.fromOffset(14,b3),Size=UDim2.new(1,-28,0,bW.TitleHeight),Text=bU.Name,TextSize=bW.TextSize,Parent=b9})if bU.Desc then am({Position=UDim2.fromOffset(14,b3+bW.TitleHeight+1),Size=UDim2.new(1,-28,0,bW.DescLine),Text=bU.Desc,TextSize=bW.DescSize,FontFace=D.Regular,TextColor3=z.Muted,Parent=b9})end end local cc=''local cd,ce if b4 then local cf=ai('Frame',{Position=UDim2.fromOffset(b1,b6),Size=UDim2.new(1,-b1*2,0,b5),BackgroundColor3=z.Surface,BorderSizePixel=0,Parent=b9})cf:SetAttribute('NoDrag',true)aj(cf,UDim.new(0,6))local cg=ak(cf)local ch,ci=aB(cf,'search',z.Muted,UDim2.new(0,9,0.5,0))ch.Size=UDim2.fromOffset(13,13)ce=am({AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-9,0,0),Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text='',TextSize=11,FontFace=D.Regular,TextColor3=z.Muted,TextTruncate=Enum.TextTruncate.None,Visible=false,Parent=cf})cd=ai('TextBox',{Position=UDim2.fromOffset(29,0),Size=UDim2.new(1,-90,1,0),BackgroundTransparency=1,Text='',PlaceholderText=bU.SearchPlaceholder or'Search',PlaceholderColor3=z.Muted,TextColor3=z.Text,TextSize=12,FontFace=D.Regular,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=false,Parent=cf})cd.Focused:Connect(function()ah(cg,{Color=z.StrokeHover},0.15)ah(ci,{ImageColor3=z.Accent},0.15)end)cd.FocusLost:Connect(function()ah(cg,{Color=z.Stroke},0.2)ah(ci,{ImageColor3=z.Muted},0.2)end)end local cf=ai('Frame',{Position=UDim2.fromOffset(b1,b7),Size=UDim2.new(1,-b1*2,0,b_+bY),BackgroundColor3=z.Surface,BackgroundTransparency=0.2,BorderSizePixel=0,ClipsDescendants=true,Parent=b9})aj(cf,UDim.new(0,6))ak(cf,z.Stroke)local cg=ai('Frame',{Size=UDim2.new(1,0,0,b_),BackgroundColor3=z.Surface3,BackgroundTransparency=0.45,BorderSizePixel=0,Parent=cf})ai('Frame',{AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,1),BackgroundColor3=z.Stroke,BorderSizePixel=0,Parent=cg})local ch=ai('ScrollingFrame',{Position=UDim2.fromOffset(0,b_),Size=UDim2.new(1,0,1,-b_),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=2,ScrollBarImageColor3=z.Accent,ScrollBarImageTransparency=0.4,ScrollingDirection=Enum.ScrollingDirection.Y,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),Parent=cf})ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Parent=ch})local ci=am({Position=UDim2.fromOffset(0,b_),Size=UDim2.new(1,0,0,bY),Text=bU.EmptyText or'Nothing here yet',TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,TextXAlignment=Enum.TextXAlignment.Center,Parent=cf})local cj={Rows={}}local ck=nil local cl,cm={},{}local cn={}local co,cp=nil,false local cq=nil local cr={Color3.fromRGB(245,200,90),Color3.fromRGB(200,206,218),Color3.fromRGB(214,146,96)}local function cs(ct)local cu=type(ct.Align)=='string'and ct.Align:lower()or nil if cu=='right'then return Enum.TextXAlignment.Right elseif cu=='center'or cu=='centre'then return Enum.TextXAlignment.Center end return Enum.TextXAlignment.Left end local function ct()local cu,cv,cw=0,0,0 for cx,cy in ipairs(cl)do local cz=tonumber(cy.Width)if cz and cz>1 then cu+=cz elseif cz and cz>0 then cv+=cz else cw+=1 end end local cx=math.max(1-cv,0)for cy,cz in ipairs(cl)do local cA=tonumber(cz.Width)local cB if cA and cA>1 then cz.UDim=UDim.new(0,cA)else cB=(cA and cA>0)and cA or(cw>0 and cx/cw or 0)cz.UDim=UDim.new(cB,-cu*cB)end end end local function cu(cv,cw)if cw.Rank then return nil end if cv[1]~=nil or cw.Key==nil then return cv[cw.Index]end return cv[cw.Key]end local function cv(cw,cx,cy)if type(cx.Format)=='function'then local cz,cA=pcall(cx.Format,cw,cy)if cz and cA~=nil then return tostring(cA)end end if type(cw)=='number'then local cz=cw==math.floor(cw)local cA=cz and string.format('%d',cw)or string.format('%.2f',cw)local cB,cC,cD=cA:match('^(%-?)(%d+)(.*)$')if cC then cC=cC:reverse():gsub('(%d%d%d)','%1,'):reverse():gsub('^,','')return cB..cC..cD end return cA end if cw==nil then return''end return tostring(cw)end local function cw()for cx,cy in ipairs(cm)do local cz=cy.Column local cA=co~=nil and co==cz ah(cy.Label,{TextColor3=cA and z.Text or z.Muted},0.15)cy.Arrow.Visible=cA if cA then ah(cy.Arrow,{Rotation=cp and 0 or 180},0.2,Enum.EasingStyle.Quint)end end end local function cx()local cy={}for cz,cA in ipairs(cj.Rows)do cy[cz]={Row=cA,Index=cz}end if co then local cz=co table.sort(cy,function(cA,cB)local cC,cD=cu(cA.Row,cz),cu(cB.Row,cz)local cE,cF=tonumber(cC),tonumber(cD)if cE and cF then if cE~=cF then if cp then return cE>cF end return cE<cF end elseif cC~=nil and cD~=nil then local cG,cH=string.lower(tostring(cC)),string.lower(tostring(cD))if cG~=cH then if cp then return cG>cH end return cG<cH end elseif cC~=cD then return cC~=nil end return cA.Index<cB.Index end)end for cz,cA in ipairs(cy)do cA.Rank=cz end if cc==''then return cy end local cz={}for cA,cB in ipairs(cy)do for cC,cD in ipairs(cl)do if not cD.Rank then local cE=cv(cu(cB.Row,cD),cD,cB.Row)cE=string.lower((string.gsub(cE,'<[^>]->','')))if string.find(cE,cc,1,true)then table.insert(cz,cB)break end end end end return cz end local function cy()local cz=ai('TextButton',{Size=UDim2.new(1,0,0,bY),BackgroundColor3=z.Surface3,BackgroundTransparency=1,BorderSizePixel=0,AutoButtonColor=false,Text='',Parent=ch})local cA=ai('Frame',{Position=UDim2.new(0,3,0.5,0),AnchorPoint=Vector2.new(0,0.5),Size=UDim2.new(0,2,1,-10),BackgroundColor3=z.Accent,BackgroundTransparency=1,BorderSizePixel=0,Parent=cz})aj(cA,UDim.new(1,0))local cB=ai('Frame',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Parent=cz})al(cB,10,10)ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=cB})local cC={Frame=cz,Marker=cA,Cells={},Hover=false}for cD,cE in ipairs(cl)do local cF=ai('Frame',{Size=UDim2.new(cE.UDim.Scale,cE.UDim.Offset,1,0),BackgroundTransparency=1,LayoutOrder=cD,Parent=cB})local cG=am({Size=UDim2.new(1,-6,1,0),TextSize=b0,FontFace=cE.Rank and D.Bold or D.Regular,TextColor3=z.Text,TextXAlignment=cs(cE),RichText=not cE.Rank,Parent=cF})local cH if cE.Rank then cG.Size=UDim2.fromScale(1,1)cG.TextXAlignment=Enum.TextXAlignment.Center cH=ai('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(bY-8,bY-8),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=0,Parent=cF})aj(cH,UDim.new(1,0))end cC.Cells[cD]={Label=cG,Badge=cH}end local cD=ay(cz,function()return ch end)cz.MouseEnter:Connect(function()cC.Hover=true ah(cz,{BackgroundTransparency=0.35},0.1)end)cz.MouseLeave:Connect(function()cC.Hover=false ah(cz,{BackgroundColor3=cC.Highlighted and z.Accent or z.Surface3,BackgroundTransparency=cC.Rest or 1},0.2)end)cz.MouseButton1Click:Connect(function()if cC.Data and cD()then aJ(bU.Callback,cC.Data,cC.Index)end end)return cC end local function cz(cA)local cB=ck or#cj.Rows local cC=math.clamp(cB,1,bZ)local cD=b_+cC*bY local cE=b7+cD+b8 if cq==cE then return end local cF=(cA or cq==nil)and 0 or 0.25 cq=cE ah(cf,{Size=UDim2.new(1,-b1*2,0,cD)},cF,Enum.EasingStyle.Quint)ah(b9,{Size=UDim2.new(1,0,0,cE)},cF,Enum.EasingStyle.Quint)end local function cA()local cB=cx()for cC,cD in ipairs(cB)do local cE=cn[cC]if not cE then cE=cy()cn[cC]=cE end local cF=cD.Row cE.Data=cF cE.Index=cD.Index cE.Frame.LayoutOrder=cC cE.Frame.Visible=true local cG=cF.Highlight==true if not cG and type(bU.Highlight)=='function'then local cH,cI=pcall(bU.Highlight,cF,cD.Index)cG=cH and cI==true end cE.Highlighted=cG cE.Rest=cG and 0.86 or(cC%2==0 and 0.78 or 1)if not cE.Hover then cE.Frame.BackgroundColor3=cG and z.Accent or z.Surface3 cE.Frame.BackgroundTransparency=cE.Rest aa(cE.Frame,{BackgroundColor3=cE.Frame.BackgroundColor3})end cE.Marker.BackgroundTransparency=cG and 0 or 1 for cH,cI in ipairs(cl)do local cJ=cE.Cells[cH]if cI.Rank then local cK=cr[cD.Rank]cJ.Label.Text=tostring(cD.Rank)cJ.Label.TextColor3=cK and Color3.fromRGB(28,22,18)or z.Muted aa(cJ.Label,{TextColor3=cJ.Label.TextColor3})cJ.Badge.BackgroundColor3=cK or z.Surface3 cJ.Badge.BackgroundTransparency=cK and 0.05 or 1 else local cK=cu(cF,cI)cJ.Label.Text=k._rich(cv(cK,cI,cF))local cL=cI.Color if type(cL)=='function'then local cM,cN=pcall(cL,cK,cF)cL=cM and cN or nil end if type(cF.Colors)=='table'then local cM=cF.Colors[cI.Key or cI.Index]if cM==nil then cM=cF.Colors[cI.Index]end if cM~=nil then cL=cM end end local cM=k._color(cL)or(cG and z.Accent or z.Text)cJ.Label.TextColor3=cM aa(cJ.Label,{TextColor3=cM})end end end for cC=#cB+1,#cn do cn[cC].Frame.Visible=false cn[cC].Data=nil end ck=#cB ci.Visible=#cB==0 ci.Text=(#cB==0 and cc~=''and#cj.Rows>0)and(bU.NoMatchText or'No rows match')or(bU.EmptyText or'Nothing here yet')if ce then ce.Visible=cc~=''ce.Text=#cB..' / '..#cj.Rows end cz()end local function cB()for cC,cD in ipairs(cm)do cD.Frame:Destroy()end table.clear(cm)for cC,cD in ipairs(cn)do cD.Frame:Destroy()end table.clear(cn)local cC=cg:FindFirstChild('Cells')or ai('Frame',{Name='Cells',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Parent=cg})if not cC:FindFirstChildOfClass('UIListLayout')then al(cC,10,10)ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Parent=cC})end for cD,cE in ipairs(cl)do local cF=ai('TextButton',{Size=UDim2.new(cE.UDim.Scale,cE.UDim.Offset,1,0),BackgroundTransparency=1,AutoButtonColor=false,Text='',LayoutOrder=cD,Parent=cC})local cG=cE.Rank and Enum.TextXAlignment.Center or cs(cE)local cH=cG==Enum.TextXAlignment.Right local cI=am({Size=UDim2.new(1,cG==Enum.TextXAlignment.Center and 0 or-16,1,0),Position=UDim2.fromOffset(cH and 16 or 0,0),Text=string.upper(cE.Name),TextSize=11,FontFace=D.Bold,TextColor3=z.Muted,TextXAlignment=cG,Parent=cF})local cJ=ai('ImageLabel',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,0,0.5,0),Size=UDim2.fromOffset(12,12),BackgroundTransparency=1,ImageColor3=z.Accent,ScaleType=Enum.ScaleType.Fit,Visible=false,Parent=cF})aq(cJ,'chevron-down')local function cK()local cL=cI.TextBounds.X if cH then cJ.Position=UDim2.new(1,-(cL+15),0.5,0)elseif cG==Enum.TextXAlignment.Center then cJ.Position=UDim2.new(0.5,cL/2+3,0.5,0)else local cM=cF.AbsoluteSize.X/math.max(bV.Scale.Scale,0.01)cJ.Position=UDim2.new(0,math.clamp(cL+4,0,math.max(cM-12,0)),0.5,0)end end cI:GetPropertyChangedSignal('TextBounds'):Connect(cK)cF:GetPropertyChangedSignal('AbsoluteSize'):Connect(cK)task.defer(cK)local cL=cE.Sortable and not cE.Rank if cL then cF.MouseEnter:Connect(function()if co~=cE then ah(cI,{TextColor3=z.Text},0.12)end end)cF.MouseLeave:Connect(function()if co~=cE then ah(cI,{TextColor3=z.Muted},0.2)end end)cF.MouseButton1Click:Connect(function()if co~=cE then local cM=false for cN,cO in ipairs(cj.Rows)do local cP=cu(cO,cE)if cP~=nil then cM=tonumber(cP)~=nil break end end co,cp=cE,cM cE.FirstDescending=cM elseif cp==cE.FirstDescending then cp=not cp else co=nil end cw()cA()end)end table.insert(cm,{Frame=cF,Label=cI,Arrow=cJ,Column=cE})end cw()end function cj:SetColumns(cC)table.clear(cl)if bU.Rank then table.insert(cl,{Name='#',Rank=true,Width=E and 40 or 36,Sortable=false})end for cD,cE in ipairs(type(cC)=='table'and cC or{})do if type(cE)~='table'then cE={Name=tostring(cE)}end local cF=cE.Name or cE.Title or('Column '..cD)table.insert(cl,{Name=cF,Key=cE.Key or cF,Index=cD,Width=cE.Width,Align=cE.Align,Format=cE.Format,Color=cE.Color,Sortable=cE.Sortable~=false and bU.Sortable~=false})end co=nil ct()cB()cA()end local function cC(cD)if type(cD)=='number'then return cl[cD+(bU.Rank and 1 or 0)]end for cE,cF in ipairs(cl)do if not cF.Rank and(cF.Key==cD or cF.Name==cD)then return cF end end return nil end function cj:SetRows(cD)cj.Rows={}for cE,cF in ipairs(type(cD)=='table'and cD or{})do cj.Rows[cE]=type(cF)=='table'and cF or{cF}end cA()end cj.Set=cj.SetRows function cj:GetRows()return cj.Rows end cj.Get=cj.GetRows function cj:AddRow(cD,cE)cD=type(cD)=='table'and cD or{cD}if tonumber(cE)then table.insert(cj.Rows,math.clamp(math.floor(cE),1,#cj.Rows+1),cD)else table.insert(cj.Rows,cD)end cA()return#cj.Rows end function cj:UpdateRow(cD,cE)if not cj.Rows[cD]then return false end cj.Rows[cD]=type(cE)=='table'and cE or{cE}cA()for cF,cG in ipairs(cn)do if cG.Index==cD and cG.Frame.Visible then local cH=cG.Highlighted and z.Accent or z.Surface3 ah(cG.Frame,{BackgroundColor3=z.Accent,BackgroundTransparency=0.7},0.08)task.delay(0.1,function()if not cG.Hover then ah(cG.Frame,{BackgroundColor3=cH,BackgroundTransparency=cG.Rest},0.5)end end)break end end return true end function cj:RemoveRow(cD)if not cj.Rows[cD]then return false end table.remove(cj.Rows,cD)cA()return true end function cj:Clear()cj:SetRows({})end function cj:Sort(cD,cE)co=cD~=nil and cC(cD)or nil cp=cE==true if co then co.FirstDescending=cp end cw()cA()end function cj:SetTitle(cD)if cb then cb.Text=tostring(cD)end end function cj:SetMaxRows(cD)bZ=math.max(math.floor(tonumber(cD)or bZ),1)cz()end cj:SetColumns(bU.Columns or{})cj:SetRows(bU.Rows or{})if bU.SortBy~=nil then cj:Sort(bU.SortBy,bU.SortDescending~=false)end cz(true)if cd then cd:GetPropertyChangedSignal('Text'):Connect(function()local cD=string.lower(bM(cd.Text))if cD~=cc then cc=cD ch.CanvasPosition=Vector2.zero cA()end end)end function cj:SetSearch(cD)if cd then cd.Text=tostring(cD or'')end end ag(cf,cA)return m(self,bU,cj,b9,'Table')end aS.CreateImage=aS.Image aS.AddImage=aS.Image aS.CreateViewport=aS.Viewport aS.AddViewport=aS.Viewport aS.CreateTable=aS.Table aS.AddTable=aS.Table aS.CreateLeaderboard=aS.Table local function bU(bV)if bV.OutFrame then bV.OutFrame.Parent=bV.Area bV.OutFrame.Visible=false bV.OutFrame=nil end bV.Out.Visible=false end local function bV(bW)if bW.InFrame then bW.InFrame.Parent=bW.Area bW.InFrame.Position=UDim2.fromOffset(0,0)bW.InFrame=nil end bW.In.Visible=false end function aS:_setupSubTabs()local bW=self._headerBottom local bX=self._page local bY=ai('ScrollingFrame',{Name='SubTabs',Position=UDim2.fromOffset(24,bW-4),Size=UDim2.new(1,-48,0,32),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,AutomaticCanvasSize=Enum.AutomaticSize.X,CanvasSize=UDim2.new(),Parent=bX})bY:SetAttribute('NoDrag',true)local bZ=ai('Frame',{Size=UDim2.fromOffset(0,32),BackgroundColor3=z.Surface3,BackgroundTransparency=0.35,BorderSizePixel=0,Visible=false,Parent=bY})aj(bZ,UDim.new(0,8))ak(bZ,z.Stroke)local b_=ai('Frame',{Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,ZIndex=2,Parent=bY})ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,4),Parent=b_})self.Window:_overflowHint(bX,bY,b_,false,z.Background)local b0=bW+36 local b1=ai('Frame',{Name='SubPages',Position=UDim2.fromOffset(0,b0),Size=UDim2.new(1,0,1,-b0),BackgroundTransparency=1,ClipsDescendants=true,Parent=bX})local b2={Strip=bY,Row=b_,Highlight=bZ,Area=b1,Out=ai('CanvasGroup',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Visible=false,ZIndex=2,Parent=b1}),In=ai('CanvasGroup',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Visible=false,ZIndex=3,Parent=b1}),Generation=0}self._sub=b2 self._subTabs={}self.List.Visible=false self:_refreshEmpty()b_:GetPropertyChangedSignal('AbsoluteSize'):Connect(function()if self.CurrentSubTab and not b2.Moving then self:_placeSubHighlight(self.CurrentSubTab,true)end end)end function aS:_placeSubHighlight(bW,bX)local bY=self._sub local bZ=self.Window.Scale.Scale local b_=bW._button local b0=b_.AbsoluteSize.X/bZ if b0<=0 then return end local b1=(b_.AbsolutePosition.X-bY.Row.AbsolutePosition.X)/bZ local b2={Position=UDim2.fromOffset(b1,0),Size=UDim2.fromOffset(b0,32)}if bX or not bY.Highlight.Visible then bY.Highlight.Visible=true bY.Highlight.Position=b2.Position bY.Highlight.Size=b2.Size else bY.Moving=true ah(bY.Highlight,b2,0.35,Enum.EasingStyle.Quint)task.delay(0.36,function()bY.Moving=false end)end local b3=bY.Strip.AbsoluteSize.X/bZ local b4=bY.Strip.CanvasPosition.X if b1<b4 then ah(bY.Strip,{CanvasPosition=Vector2.new(math.max(b1-8,0),0)},0.3,Enum.EasingStyle.Quint)elseif b1+b0>b4+b3 then ah(bY.Strip,{CanvasPosition=Vector2.new(b1+b0-b3+8,0)},0.3,Enum.EasingStyle.Quint)end end function aS:SubTab(bW,bX)if self._groupbox or self._isSubTab then return self.Parent:SubTab(bW,bX)end bW=l(bW,{Title='Name',Description='Desc'})if bX~=nil and bW.Icon==nil then bW.Icon=bX end if not self._subTabs then self:_setupSubTabs()end local bY=self._sub local bZ=#self._subTabs+1 local b_=setmetatable({Name=bW.Name or('Page '..bZ),Window=self.Window,Parent=self,_order=0,_isSubTab=true,_index=bZ,_iconName=bW.Icon},aS)local b0=ai('Frame',{Name=b_.Name,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Visible=false,Parent=bY.Area})b_._frame=b0 bJ(b_,b0,0,bW.Icon or self._iconName or'layout-grid',bW.EmptyText or'Nothing here yet')local b1=ai('TextButton',{Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,Text='',AutoButtonColor=false,LayoutOrder=bZ,Parent=bY.Row})al(b1,14,14)ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6),Parent=b1})if bW.Icon then local b2=ai('ImageLabel',{Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,ImageColor3=z.Muted,ScaleType=Enum.ScaleType.Fit,LayoutOrder=1,Parent=b1})aq(b2,bW.Icon)if b2:GetAttribute('CustomIcon')then b2.ImageTransparency=0.4 end b_._iconImage=b2 end b_._label=am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=b_.Name,TextSize=13,TextColor3=z.Muted,TextTruncate=Enum.TextTruncate.None,LayoutOrder=2,Parent=b1})b_._button=b1 b1.MouseEnter:Connect(function()if self.CurrentSubTab~=b_ then ah(b_._label,{TextColor3=z.Text},0.12)end end)b1.MouseLeave:Connect(function()if self.CurrentSubTab~=b_ then ah(b_._label,{TextColor3=z.Muted},0.2)end end)b1.MouseButton1Click:Connect(function()self:SelectSubTab(b_)end)table.insert(self._subTabs,b_)if bZ==1 then self:SelectSubTab(b_,true)end return b_ end aS.CreateSubTab=aS.SubTab aS.AddSubTab=aS.SubTab function aS:SelectSubTab(bW,bX)if type(bW)~='table'then for bY,bZ in ipairs(self._subTabs or{})do if bZ.Name==bW or bY==bW then bW=bZ break end end end if type(bW)~='table'or not self._sub then return end local bY=self.CurrentSubTab if bY==bW then return end self.Window:_resetSearch()self.Window:_closePopups()self.CurrentSubTab=bW local bZ=self._sub bU(bZ)bV(bZ)bZ.Generation+=1 local b_=bZ.Generation local b0=bX and 0 or 0.2 if bY then ah(bY._label,{TextColor3=z.Muted},b0)if bY._iconImage then ar(bY._iconImage,z.Muted,false,b0)end end ah(bW._label,{TextColor3=z.Text},b0)if bW._iconImage then ar(bW._iconImage,z.Accent,true,b0)end self:_placeSubHighlight(bW,bX)if bX or not bY then if bY then bY._frame.Visible=false end bW._frame.Visible=true return end local b1=bW._index>bY._index and 1 or-1 bZ.OutFrame=bY._frame bY._frame.Parent=bZ.Out bZ.Out.GroupTransparency=0 bZ.Out.Position=UDim2.fromOffset(0,0)bZ.Out.Visible=true ah(bZ.Out,{GroupTransparency=1,Position=UDim2.fromOffset(-b1*28,0)},0.2)bZ.InFrame=bW._frame bW._frame.Visible=true bW._frame.Parent=bZ.In bZ.In.GroupTransparency=1 bZ.In.Position=UDim2.fromOffset(b1*28,0)bZ.In.Visible=true ah(bZ.In,{GroupTransparency=0,Position=UDim2.fromOffset(0,0)},0.34,Enum.EasingStyle.Quint)task.delay(0.2,function()if bZ.Generation==b_ then bU(bZ)end end)task.delay(0.34,function()if bZ.Generation==b_ then bV(bZ)end end)end a2._searchIcons={Tab='app-window',Page='panels-top-left',Groupbox='layout-grid',Button='mouse-pointer-click',ButtonRow='mouse-pointer-click',Toggle='toggle-right',Slider='sliders-horizontal',Dropdown='list',Input='text-cursor-input',Keybind='keyboard',ColorPicker='palette',Stepper='chevrons-up-down',Progress='activity',Status='activity',StatusList='activity',Label='type',Paragraph='type',OrderList='list-ordered'}function a2:_searchResults(bW)local bX={}local function bY(bZ,b_)if type(bZ)~='string'or bZ==''then return end local b0=string.find(string.lower(bZ),bW,1,true)if not b0 then return end b_.Name=bZ b_.At=b0 b_.Rank=b0==1 and 0 or(string.find(string.sub(bZ,b0-1,b0-1),'[%s%p]')and 1 or 2)b_.Order=#bX+1 table.insert(bX,b_)end local function bZ(b_)return not b_._destroyed and b_._type~='Section'and b_._type~='Divider'and(b_._isShown==nil or b_:_isShown())end for b_,b0 in ipairs(self.Tabs)do bY(b0.Name,{Kind='Tab',Tab=b0,Icon=b0._iconName})for b1,b2 in ipairs(b0._subTabs or{b0})do local b3=b2._isSubTab and b2 or nil local b4=b0.Name if b3 then bY(b3.Name,{Kind='Page',Tab=b0,Sub=b3,Path=b0.Name})b4=b0.Name..'  \u{203a}  '..b3.Name end if not b2._noSearch then for b5,b6 in ipairs(b2._items or{})do if bZ(b6)then bY(b6._searchName,{Kind=b6._type,Tab=b0,Sub=b3,Target=b6,Path=b4})end end for b5,b6 in ipairs(b2._groupboxes or{})do if b6._userVisible~=false then bY(b6.Name,{Kind='Groupbox',Tab=b0,Sub=b3,Target=b6,Path=b4})local b7=b4..'  \u{203a}  '..b6.Name for b8,b9 in ipairs(b6._items)do if bZ(b9)then bY(b9._searchName,{Kind=b9._type,Tab=b0,Sub=b3,Target=b9,Group=b6,Path=b7})end end end end end end end table.sort(bX,function(b_,b0)if b_.Rank~=b0.Rank then return b_.Rank<b0.Rank end return b_.Order<b0.Order end)return bX end function a2:_flash(bW,bX)for bY,bZ in ipairs({'SearchFlash','SearchGlow'})do local b_=bW:FindFirstChild(bZ)if b_ then b_:Destroy()end end bX=bX or 8 local bY=z.Accent local bZ=bY:Lerp(Color3.new(1,1,1),0.65)local b_=ai('Frame',{Name='SearchGlow',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=10,Parent=bW})aj(b_,UDim.new(0,bX))local b0=ai('UIStroke',{Color=bY,Thickness=1,Transparency=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Parent=b_})local b1=ai('Frame',{Name='SearchFlash',Size=UDim2.fromScale(1,1),BackgroundColor3=bY,BackgroundTransparency=1,BorderSizePixel=0,ZIndex=10,Parent=bW})aj(b1,UDim.new(0,bX))local b2=ai('UIGradient',{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.7),NumberSequenceKeypoint.new(0.4,0.55),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(0.6,0.55),NumberSequenceKeypoint.new(1,0.7)}),Rotation=18,Offset=Vector2.new(-1,0),Parent=b1})local b3=ai('UIStroke',{Color=Color3.new(1,1,1),Thickness=1.6,Transparency=1,ApplyStrokeMode=Enum.ApplyStrokeMode.Border,Parent=b1})local b4=ai('UIGradient',{Color=ColorSequence.new({ColorSequenceKeypoint.new(0,bY),ColorSequenceKeypoint.new(0.5,bZ),ColorSequenceKeypoint.new(1,bY)}),Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0.45),NumberSequenceKeypoint.new(0.5,0),NumberSequenceKeypoint.new(1,0.45)}),Parent=b3})local b5=pcall(function()b0.BorderStrokePosition=Enum.BorderStrokePosition.Inner b3.BorderStrokePosition=Enum.BorderStrokePosition.Inner end)local b6=b5 and 6 or 3 if not b5 then b_.Position=UDim2.fromOffset(b6+1,b6+1)b_.Size=UDim2.new(1,-(b6+1)*2,1,-(b6+1)*2)b1.Position=UDim2.fromOffset(2,2)b1.Size=UDim2.new(1,-4,1,-4)end local b7 if not bW:FindFirstChildOfClass('UIScale')then b7=ai('UIScale',{Scale=0.975,Parent=bW})ah(b7,{Scale=1},0.4,Enum.EasingStyle.Quint)end ah(b1,{BackgroundTransparency=0.8},0.2,Enum.EasingStyle.Quad)ah(b3,{Transparency=0},0.2,Enum.EasingStyle.Quad)ah(b0,{Thickness=b6,Transparency=0.72},0.35,Enum.EasingStyle.Quint)ah(b2,{Offset=Vector2.new(1,0)},0.8,Enum.EasingStyle.Quad,Enum.EasingDirection.InOut)ah(b4,{Rotation=540},2.2,Enum.EasingStyle.Quad)task.spawn(function()task.wait(0.75)ah(b1,{BackgroundTransparency=0.9},0.35,Enum.EasingStyle.Sine)ah(b0,{Thickness=b6/2,Transparency=0.85},0.35,Enum.EasingStyle.Sine)task.wait(0.35)ah(b1,{BackgroundTransparency=0.84},0.3,Enum.EasingStyle.Sine)ah(b0,{Thickness=b6*0.85,Transparency=0.76},0.3,Enum.EasingStyle.Sine)task.wait(0.4)ah(b1,{BackgroundTransparency=1},0.55,Enum.EasingStyle.Quad)ah(b3,{Transparency=1},0.65,Enum.EasingStyle.Quad)ah(b0,{Thickness=b6,Transparency=1},0.65,Enum.EasingStyle.Quad)task.wait(0.7)b1:Destroy()b_:Destroy()if b7 then b7:Destroy()end end)end function a2:_revealResult(bW)local bX,bY,bZ,b_=bW.Tab,bW.Sub,bW.Target,bW.Group if self.CurrentTab~=bX then self:SelectTab(bX)end if bY then bX:SelectSubTab(bY)end if not bZ then local b0=bY and bY._button or bX._button task.delay(0.1,function()if b0.Parent then self:_flash(b0,bY and 8 or 10)end end)return end local b0=b_~=nil and b_:IsCollapsed()if b0 then b_:Expand()end local b1=(bY or bX).List task.spawn(function()task.wait()task.wait()if b0 then task.wait(0.3)end local b2=bZ._frame if self._destroyed or bZ._destroyed or not b2 or not b2.Parent or not b1 then return end local b3=self.Scale.Scale local b4=(b2.AbsolutePosition.Y-b1.AbsolutePosition.Y)/b3+b1.CanvasPosition.Y local b5=b2.AbsoluteSize.Y/b3 local b6=b1.AbsoluteWindowSize.Y/b3 local b7=math.max(b1.AbsoluteCanvasSize.Y/b3-b6,0)local b8=math.clamp(b4+b5/2-b6/2,0,b7)if math.abs(b8-b1.CanvasPosition.Y)>2 then ah(b1,{CanvasPosition=Vector2.new(0,b8)},0.45,Enum.EasingStyle.Quint)task.wait(0.25)end if b2.Parent then self:_flash(b2,bZ._groupbox and 10 or 8)end end)end function a2:_resetSearch()if self.SearchBox and self.SearchBox.Text~=''then self.SearchBox.Text=''end end function a2:_fitTitle(bW)local bX=self.SearchBox and(self._searchWidth or N)+72 or 56 local bY=bW._titleX+bX bW._title.Size=UDim2.new(1,-bY,0,24)if bW._desc then bW._desc.Size=UDim2.new(1,-bY,0,16)end end function a2:_buildSearch(bW)local bX=ai('Frame',{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-56,0,14),Size=UDim2.fromOffset(N,34),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=5,Parent=bW})bX:SetAttribute('NoDrag',true)local bY=ai('Frame',{AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,-2),Size=UDim2.new(1,0,0,1),BackgroundColor3=z.Stroke,BorderSizePixel=0,Parent=bX})local bZ=ai('Frame',{AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-1),Size=UDim2.new(0,0,0,2),BackgroundColor3=z.Accent,BorderSizePixel=0,ZIndex=2,Parent=bX})aj(bZ,UDim.new(1,0))local b_,b0=aB(bX,'search',z.Muted,UDim2.new(0,2,0.5,-1))b0.Parent.Size=UDim2.fromOffset(15,15)local b1=ai('TextBox',{Position=UDim2.fromOffset(26,0),Size=UDim2.new(1,-28,1,-2),BackgroundTransparency=1,Text='',PlaceholderText='Search',PlaceholderColor3=z.Muted,TextColor3=z.Text,TextSize=13,FontFace=D.Regular,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=false,Parent=bX})bX.MouseEnter:Connect(function()if not b1:IsFocused()then ah(bY,{BackgroundColor3=z.StrokeHover},0.15)end end)bX.MouseLeave:Connect(function()ah(bY,{BackgroundColor3=z.Stroke},0.25)end)self.SearchBox=b1 local b2=E and 40 or 34 local b3=8 local b4=ai('Frame',{AnchorPoint=Vector2.new(1,0),Size=UDim2.fromOffset(300,0),BackgroundTransparency=1,Visible=false,ZIndex=45,Parent=self.Body})b4:SetAttribute('NoDrag',true)local b5=ai('ImageLabel',{Position=UDim2.fromOffset(-18,-12),Size=UDim2.new(1,36,1,36),BackgroundTransparency=1,Image=A.Shadow,ImageColor3=Color3.new(0,0,0),ImageTransparency=1,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(49,49,450,450),Parent=b4})local b6=ai('Frame',{Size=UDim2.fromScale(1,1),BackgroundColor3=z.Background,BorderSizePixel=0,ClipsDescendants=true,Parent=b4})aj(b6,UDim.new(0,10))local b7=ak(b6,z.Stroke,1)ao(b6)local b8=ai('ScrollingFrame',{Position=UDim2.fromOffset(6,6),Size=UDim2.new(1,-12,1,-12),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=E and 4 or 3,ScrollBarImageColor3=z.Accent,ScrollBarImageTransparency=0.4,ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.new(),Parent=b6})ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,2),Parent=b8})local b9=am({Size=UDim2.new(1,0,0,b2),Text='No results',TextSize=13,FontFace=D.Regular,TextColor3=z.Muted,TextXAlignment=Enum.TextXAlignment.Center,LayoutOrder=0,Visible=false,Parent=b8})local ca={}local cb={}local cc=1 local cd=false local ce=0 local cf=Vector2.new(300,0)local cg=nil local ch local function ci()local cj=self.Scale.Scale local ck=self.Body.AbsolutePosition local cl=self.Body.AbsoluteSize.X/cj local cm=(bX.AbsolutePosition.X+bX.AbsoluteSize.X-ck.X)/cj local cn=(bX.AbsolutePosition.Y+bX.AbsoluteSize.Y-ck.Y)/cj+6 cm=math.clamp(cm,cf.X+8,math.max(cl-8,cf.X+8))b4.Position=UDim2.fromOffset(cm,cn)end local function cj()local ck=self.Scale.Scale local cl=self.Body.AbsoluteSize/ck local cm=(bX.AbsolutePosition.Y+bX.AbsoluteSize.Y-self.Body.AbsolutePosition.Y)/ck+6 local cn=math.max(#ca,1)local co=math.min(cn,b3)*(b2+2)-2+12 co=math.max(math.min(co,cl.Y-cm-12),b2+12)local cp=math.min(math.max(bX.AbsoluteSize.X/ck,300),math.max(cl.X-16,160))cf=Vector2.new(cp,co)end local function ck()for cl,cm in ipairs(ca)do local cn=cl==cc ah(cm.Button,{BackgroundTransparency=cn and 0.35 or 1},0.12)ar(cm.Icon,cn and z.Accent or z.Muted,cn,0.12)end end local function cl()local cm=(cc-1)*(b2+2)local cn=b8.AbsoluteWindowSize.Y/self.Scale.Scale local co=b8.CanvasPosition.Y if cm<co then co=cm elseif cm+b2>co+cn then co=cm+b2-cn else return end b8.CanvasPosition=Vector2.new(0,math.max(co,0))end local function cm(cn)if cn==cd then return end cd=cn ce+=1 local co=ce if cn then if self._closePopup and self._closePopup~=ch then self._closePopup()end self._closePopup=ch ci()b4.Size=UDim2.fromOffset(cf.X,0)b4.Visible=true ah(b4,{Size=UDim2.fromOffset(cf.X,cf.Y)},0.26,Enum.EasingStyle.Quint)ah(b7,{Transparency=0},0.12)ah(b5,{ImageTransparency=0.55},0.26)if not cg then cg=self:_listen('Render',ci)end else if self._closePopup==ch then self._closePopup=nil end ah(b4,{Size=UDim2.fromOffset(cf.X,0)},0.18,Enum.EasingStyle.Quint)ah(b5,{ImageTransparency=1},0.14)task.delay(0.19,function()if ce==co and not cd then b4.Visible=false b7.Transparency=1 if cg then cg()cg=nil end end end)end end ch=function()cm(false)end local function cn(co)if not co then return end cm(false)b1.Text=''if b1:IsFocused()then b1:ReleaseFocus()end self:_revealResult(co)end local function co(cp)return(string.gsub(string.gsub(string.gsub(cp,'&','&amp;'),'<','&lt;'),'>','&gt;'))end local function cp(cq)for cr,cs in ipairs(ca)do cs.Button:Destroy()end table.clear(ca)cb=self:_searchResults(cq)cc=1 local cr=bc(z.Accent)for cs,ct in ipairs(cb)do if cs>50 then break end local cu=ai('TextButton',{Size=UDim2.new(1,0,0,b2),BackgroundColor3=z.Surface3,BackgroundTransparency=1,Text='',AutoButtonColor=false,LayoutOrder=cs,Parent=b8})aj(cu,UDim.new(0,7))local cv=ai('Frame',{Position=UDim2.fromOffset(10,0),Size=UDim2.new(1,-20,1,0),BackgroundTransparency=1,ClipsDescendants=true,Parent=cu})ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,5),Parent=cv})local cw=0 local cx=nil local function cy(cz)if not cz then return end cw+=1 local cA=ai('ImageLabel',{Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,ImageColor3=z.Muted,ScaleType=Enum.ScaleType.Fit,LayoutOrder=cw,Parent=cv})aq(cA,cz)cx=cx or cA end local function cz(cA,cB,cC)cw+=1 return am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=cA,RichText=cC==true,TextSize=13,FontFace=cB and D.Medium or D.Regular,TextColor3=cB or z.Muted,TextTruncate=Enum.TextTruncate.None,LayoutOrder=cw,Parent=cv})end local function cA()cz('>')end local cB,cC,cD=ct.Tab,ct.Sub,ct.Group local cE=ct.Kind=='Tab'local cF=ct.Kind=='Page'local cG=ct.Kind=='Groupbox'cy(cB._iconName or'layout-grid')if not cE then cz(cB.Name)if cC then cA()cy(cC._iconName or'layers')if not cF then cz(cC.Name)end end if cD and not cG then cA()cz(cD.Name)end if not cF then cA()end end local cH=ct.Name local cI=ct.At+#cq local cJ=co(string.sub(cH,1,ct.At-1))..'<b>'..co(string.sub(cH,ct.At,cI-1))..'</b>'..co(string.sub(cH,cI))cz(cJ,z.Accent,true)local cK=cx local cL=ay(cu,function()return b8 end)cu.MouseEnter:Connect(function()if not ax()then cc=cs ck()end end)cu.MouseButton1Click:Connect(function()if cL()then cn(ct)end end)table.insert(ca,{Button=cu,Icon=cK})end b9.Visible=#ca==0 b8.CanvasSize=UDim2.fromOffset(0,math.max(#ca,1)*(b2+2)-2)b8.CanvasPosition=Vector2.zero ck()cj()if cd then ci()ah(b4,{Size=UDim2.fromOffset(cf.X,cf.Y)},0.2,Enum.EasingStyle.Quint)end end local function cq()local cr=string.match(string.lower(b1.Text),'^%s*(.-)%s*$')if cr==''then cm(false)return end cp(cr)cm(true)end b1.Focused:Connect(function()ah(bZ,{Size=UDim2.new(1,0,0,2)},0.35,Enum.EasingStyle.Quint)ah(b0,{ImageColor3=z.Accent},0.15)if b1.Text~=''then cq()end end)b1.FocusLost:Connect(function(cr)ah(bZ,{Size=UDim2.new(0,0,0,2)},0.3,Enum.EasingStyle.Quint)ah(b0,{ImageColor3=z.Muted},0.2)if cr and cd then cn(cb[cc])end end)b1:GetPropertyChangedSignal('Text'):Connect(cq)self:_listen('Began',function(cr)if not cd then return end if cr.KeyCode==Enum.KeyCode.Up or cr.KeyCode==Enum.KeyCode.Down then if#ca>0 then local cs=cr.KeyCode==Enum.KeyCode.Up and-1 or 1 cc=math.clamp(cc+cs,1,#ca)ck()cl()end elseif cr.KeyCode==Enum.KeyCode.Escape then cm(false)elseif aw(cr)then local cs=av()if not az(cs,b4)and not az(cs,bX)then cm(false)end end end)local function cr()local cs=bW.AbsoluteSize.X/self.Scale.Scale local ct=math.clamp(math.floor(cs*0.32),110,N)bX.Size=UDim2.fromOffset(ct,34)if ct~=self._searchWidth then self._searchWidth=ct for cu,cv in ipairs(self.Tabs)do self:_fitTitle(cv)end end end bW:GetPropertyChangedSignal('AbsoluteSize'):Connect(cr)task.defer(cr)end function a2:_trackName(bW,bX)table.insert(self._identity.Names,{Label=bW,Kind=bX})self:_renderIdentity()end function a2:_trackAvatar(bW,bX)table.insert(self._identity.Avatars,{Image=bW,Placeholder=bX})self:_renderIdentity(true)end function a2:_renderIdentity(bW)for bX,bY in ipairs(self._identity.Names)do if bY.Kind=='User'then bY.Label.Text=self._hideName and'@hidden'or('@'..j.Name)else bY.Label.Text=self._hideName and'Hidden'or j.DisplayName end end local bX=bW and 0 or 0.2 for bY,bZ in ipairs(self._identity.Avatars)do ah(bZ.Image,{ImageTransparency=self._hideAvatar and 1 or 0},bX)ah(bZ.Placeholder,{ImageTransparency=self._hideAvatar and 0.2 or 1},bX)end end function a2:SetHideName(bW)self._hideName=bW==true self:_renderIdentity()end function a2:SetHideAvatar(bW)self._hideAvatar=bW==true self:_renderIdentity()end local function bW(bX,bY,bZ,b_,b0,b1)local b2=ai('Frame',{BackgroundColor3=z.Surface3,BorderSizePixel=0,Parent=bY})for b3,b4 in pairs(bZ)do b2[b3]=b4 end aj(b2,UDim.new(1,0))ak(b2,b_ or z.Stroke,b0 or 0,b1 or 1)local b3=ai('ImageLabel',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Image='rbxthumb://type=AvatarHeadShot&id='..tostring(j.UserId)..'&w=150&h=150',Parent=b2})aj(b3,UDim.new(1,0))local b4=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromScale(0.45,0.45),BackgroundTransparency=1,ImageColor3=z.Muted,ImageTransparency=1,ScaleType=Enum.ScaleType.Fit,Parent=b2})aq(b4,'user')bX:_trackAvatar(b3,b4)return b2 end function a2:_buildProfile(bX)ai('Frame',{AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-M),Size=UDim2.new(1,-20,0,1),BackgroundColor3=z.Stroke,BorderSizePixel=0,Parent=bX})local bY=ai('TextButton',{AnchorPoint=Vector2.new(0.5,1),Position=UDim2.new(0.5,0,1,-8),Size=UDim2.new(1,-16,0,M-16),BackgroundColor3=z.Surface2,BackgroundTransparency=0,Text='',AutoButtonColor=false,Parent=bX})aj(bY,UDim.new(0,8))local bZ=ak(bY,z.Stroke,0)local b_=bW(self,bY,{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,8,0.5,0),Size=UDim2.fromOffset(32,32)})local b0=ai('Frame',{AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,1,1,1),Size=UDim2.fromOffset(9,9),BackgroundColor3=z.Success,BorderSizePixel=0,ZIndex=2,Parent=b_})aj(b0,UDim.new(1,0))ak(b0,z.Surface2,0,2)local b1=am({Position=UDim2.new(0,48,0.5,-15),Size=UDim2.new(1,-74,0,15),TextSize=12,FontFace=D.Bold,Parent=bY})self:_trackName(b1,'Display')local b2=am({Position=UDim2.new(0,48,0.5,1),Size=UDim2.new(1,-74,0,13),Text='\u{2026}',TextSize=11,FontFace=D.Regular,TextColor3=z.Muted,Parent=bY})local b3=ai('ImageLabel',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-8,0.5,0),Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,ImageColor3=z.Muted,ScaleType=Enum.ScaleType.Fit,Parent=bY})aq(b3,'chevron-right')task.spawn(function()b2.Text=aZ()end)bY.MouseEnter:Connect(function()if ax()then return end ah(bZ,{Color=z.StrokeHover},0.12)ah(b3,{ImageColor3=z.Text,Position=UDim2.new(1,-6,0.5,0)},0.15)end)bY.MouseLeave:Connect(function()ah(bZ,{Color=z.Stroke},0.2)ah(b3,{ImageColor3=z.Muted,Position=UDim2.new(1,-8,0.5,0)},0.2)end)bY.MouseButton1Click:Connect(function()if self.Home then self:SelectTab(self.Home)end end)self.Profile=bY end function a2:Rejoin()self:Notify({Title='Rejoining',Content='Teleporting back into this server',Icon='refresh-cw',Duration=3})task.spawn(function()local bX,bY=pcall(function()if#f:GetPlayers()<=1 or game.JobId==''then g:Teleport(game.PlaceId,j)else g:TeleportToPlaceInstance(game.PlaceId,game.JobId,j)end end)if not bX then self:Notify({Title='Rejoin failed',Content=tostring(bY),Type='Error',Duration=4})end end)end local function bX(bY,bZ,b_,b0)task.spawn(function()local b1=bD(bZ)if not b1 then bY:Notify({Title=b0..' failed',Content='Could not load the server list',Type='Error',Duration=4})return end local b2={}for b3,b4 in ipairs(b1)do if type(b4)=='table'and b4.id~=game.JobId then local b5,b6=tonumber(b4.playing),tonumber(b4.maxPlayers)if b5 and b6 and b5<b6 then table.insert(b2,b4)end end end local b3=#b2>0 and b_(b2)or nil if not b3 then bY:Notify({Title=b0..' failed',Content='No other open server found',Type='Warning',Duration=4})return end bY:Notify({Title=b0,Content=string.format('Joining a server with %d/%d players',b3.playing,b3.maxPlayers),Icon='server',Duration=3})local b4,b5=pcall(function()g:TeleportToPlaceInstance(game.PlaceId,b3.id,j)end)if not b4 then bY:Notify({Title=b0..' failed',Content=tostring(b5),Type='Error',Duration=4})end end)end function a2:ServerHop()bX(self,'Desc',function(bY)return bY[math.random(1,#bY)]end,'Server hop')end function a2:JoinLowestServer()bX(self,'Asc',function(bY)table.sort(bY,function(bZ,b_)return bZ.playing<b_.playing end)return bY[1]end,'Lowest server')end function a2:CopyToClipboard(bY,bZ)local b_=bC(bY)self:Notify({Title=b_ and'Copied'or'Clipboard unavailable',Content=b_ and(bZ or tostring(bY))or'Your executor has no setclipboard',Type=b_ and'Success'or'Error',Icon=b_ and'clipboard-check'or nil,Duration=2.5})return b_ end function a2:_homeCard(bY,bZ)local b_=bG(bY,0,bZ)b_.AutomaticSize=Enum.AutomaticSize.Y al(b_,16,16,14,14)ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Parent=b_})return b_ end function a2:_homeCaption(bY,bZ,b_)return am({Size=UDim2.new(1,0,0,22),Text=string.upper(bZ),TextSize=10,TextColor3=z.Muted,TextYAlignment=Enum.TextYAlignment.Top,LayoutOrder=b_,Parent=bY})end function a2:_homeChip(bY,bZ,b_,b0,b1)local b2=ai('TextButton',{Size=UDim2.fromOffset(0,24),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=z.Surface3,BackgroundTransparency=0.2,BorderSizePixel=0,Text='',AutoButtonColor=false,LayoutOrder=bZ,Parent=bY})aj(b2,UDim.new(0,6))local b3=ak(b2)al(b2,8,9)ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6),Parent=b2})local b4=ai('ImageLabel',{Size=UDim2.fromOffset(12,12),BackgroundTransparency=1,ImageColor3=b1 or z.Muted,ScaleType=Enum.ScaleType.Fit,LayoutOrder=1,Parent=b2})aq(b4,b_)local b5=am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=b0,TextSize=12,TextColor3=b1 or z.Muted,TextTruncate=Enum.TextTruncate.None,LayoutOrder=2,Parent=b2})return b2,b5,b4,b3 end function a2:_homeToggleChip(bY,bZ,b_,b0,b1,b2)local b3,b4,b5,b6=self:_homeChip(bY,bZ,b_,b0)local b7=b1==true local function b8(b9)ah(b3,{BackgroundColor3=b7 and z.Accent or z.Surface3,BackgroundTransparency=b7 and 0.85 or 0.2},b9)ah(b6,{Color=b7 and z.Accent or z.Stroke,Transparency=b7 and 0.6 or 0},b9)ah(b4,{TextColor3=b7 and z.Accent or z.Muted},b9)ah(b5,{ImageColor3=b7 and z.Accent or z.Muted},b9)end b8(0)b3.MouseButton1Click:Connect(function()b7=not b7 b8(0.2)aJ(b2,b7)end)return b3 end function a2:_homeProfile(bY,bZ,b_)local b0=bG(bY,140,b_)b0.ClipsDescendants=true local b1=ai('ImageLabel',{AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-16,1,0),Size=UDim2.fromOffset(140,140),BackgroundTransparency=1,Image='rbxthumb://type=AvatarBust&id='..tostring(j.UserId)..'&w=420&h=420',ScaleType=Enum.ScaleType.Fit,Parent=b0})ai('UIGradient',{Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.45,0),NumberSequenceKeypoint.new(1,0)}),Parent=b1})local b2=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.6,0.55),Size=UDim2.fromOffset(40,40),BackgroundTransparency=1,ImageColor3=z.Muted,ImageTransparency=1,ScaleType=Enum.ScaleType.Fit,Parent=b1})aq(b2,'user')self:_trackAvatar(b1,b2)local b3=UDim2.new(1,-190,0,0)am({Position=UDim2.fromOffset(22,20),Size=b3+UDim2.fromOffset(0,14),Text=string.upper(bZ.Welcome or'Welcome back'),TextSize=10,TextColor3=z.Muted,Parent=b0})local b4=am({Position=UDim2.fromOffset(22,35),Size=b3+UDim2.fromOffset(0,32),TextSize=26,FontFace=D.Bold,Parent=b0})self:_trackName(b4,'Display')local b5=am({Position=UDim2.fromOffset(22,67),Size=b3+UDim2.fromOffset(0,16),TextSize=13,FontFace=D.Regular,TextColor3=z.Muted,Parent=b0})self:_trackName(b5,'User')local b6=ai('Frame',{Position=UDim2.new(0,22,1,-40),Size=UDim2.new(1,-44,0,24),BackgroundTransparency=1,Parent=b0})ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6),Parent=b6})local b7=bZ.Tier if b7==nil then b7='Free'end if b7 then local b8,b9,ca=self:_homeChip(b6,1,bZ.TierIcon or self._logoIcon,tostring(b7),z.Accent)b8.Active=false b9.FontFace=D.Bold ca.Size=UDim2.fromOffset(13,13)self.TierLabel=b9 end local b8,b9=self:_homeChip(b6,2,'clock','')b8.Active=false b8.Visible=false self:_homeToggleChip(b6,3,'eye-off','Name',self._hideName,function(ca)self:SetHideName(ca)end)self:_homeToggleChip(b6,4,'user-x','Avatar',self._hideAvatar,function(ca)self:SetHideAvatar(ca)end)return function()local ca=bZ.Expiry if type(ca)=='function'then local cb,cc=pcall(ca)ca=cb and cc or nil end if type(ca)=='number'then local cb=ca-os.time()b9.Text=cb>0 and(bA(cb)..' left')or'Expired'elseif ca~=nil then b9.Text=tostring(ca)end b8.Visible=b9.Text~=''end end function a2:_homeGraph(bY,bZ,b_,b0,b1)local b2=ai('Frame',{BackgroundTransparency=1,LayoutOrder=bZ,Parent=bY})local b3=aB(b2,b_,z.Muted,UDim2.new(0,0,0,7))b3.Size=UDim2.fromOffset(12,12)am({Position=UDim2.fromOffset(18,0),Size=UDim2.new(1,-18,0,14),Text=string.upper(b0),TextSize=10,TextColor3=z.Muted,Parent=b2})local b4=am({Position=UDim2.fromOffset(0,16),Size=UDim2.new(1,0,0,28),Text='\u{2026}',TextSize=24,FontFace=D.Bold,RichText=true,Parent=b2})local b5=ai('Frame',{Position=UDim2.fromOffset(0,50),Size=UDim2.new(1,0,0,26),BackgroundTransparency=1,Parent=b2})ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Bottom,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,2),Parent=b5})local b6=24 local b7,b8={},{}for b9=1,b6 do local ca=ai('Frame',{Size=UDim2.new(1/b6,-2,0,2),BackgroundColor3=z.Surface3,BorderSizePixel=0,LayoutOrder=b9,Parent=b5})aj(ca,UDim.new(0,2))b7[b9]=ca end local function b9(ca,cb)table.insert(b8,ca)if#b8>b6 then table.remove(b8,1)end local cc=b1 or 1 for cd,ce in ipairs(b8)do cc=math.max(cc,ce)end local cd=b6-#b8 for ce,cf in ipairs(b7)do local cg=b8[ce-cd]local ch=ce==b6 local ci=cg and math.max(cg/cc,0.08)or 0 ah(cf,{Size=UDim2.new(1/b6,-2,ci,cg and 0 or 2),BackgroundColor3=(ch and cb)or(cg and z.Muted or z.Surface3),BackgroundTransparency=ch and 0 or(cg and 0.6 or 0)},0.35,Enum.EasingStyle.Quint)end end return b4,b9 end function a2:_homeFigure(bY,bZ,b_)local b0=ai('Frame',{BackgroundTransparency=1,LayoutOrder=bZ,Parent=bY})local b1=am({Size=UDim2.new(1,-8,0,20),Text='\u{2026}',TextSize=15,FontFace=D.Bold,RichText=true,Parent=b0})am({Position=UDim2.fromOffset(0,21),Size=UDim2.new(1,-8,0,14),Text=string.upper(b_),TextSize=10,TextColor3=z.Muted,Parent=b0})return b1 end function a2:_homeAction(bY,bZ,b_,b0,b1)local b2=ai('TextButton',{BackgroundColor3=z.Surface3,BackgroundTransparency=0.5,BorderSizePixel=0,Text='',AutoButtonColor=false,ClipsDescendants=true,LayoutOrder=bZ,Parent=bY})aj(b2,UDim.new(0,8))local b3=ak(b2)local b4=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,11),Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,ImageColor3=z.Text,ScaleType=Enum.ScaleType.Fit,Parent=b2})aq(b4,b_)am({Position=UDim2.new(0,4,0,32),Size=UDim2.new(1,-8,0,14),Text=b0,TextSize=11,TextColor3=z.Muted,TextXAlignment=Enum.TextXAlignment.Center,Parent=b2})b2.MouseEnter:Connect(function()ah(b2,{BackgroundTransparency=0},0.15,Enum.EasingStyle.Quint)ah(b3,{Color=z.StrokeHover},0.15)ah(b4,{ImageColor3=z.Accent},0.15)end)b2.MouseLeave:Connect(function()ah(b2,{BackgroundTransparency=0.5},0.25,Enum.EasingStyle.Quint)ah(b3,{Color=z.Stroke},0.25)ah(b4,{ImageColor3=z.Text},0.25)end)b2.MouseButton1Click:Connect(function()aE(b2)aJ(b1)end)return b2 end function a2:_homeGame(bY,bZ)local b_=self:_homeCard(bY,bZ)local b0=ai('Frame',{Size=UDim2.new(1,0,0,46),BackgroundTransparency=1,LayoutOrder=1,Parent=b_})local b1=ai('ImageLabel',{Size=UDim2.fromOffset(44,44),BackgroundColor3=z.Surface3,BorderSizePixel=0,Image='rbxthumb://type=GameIcon&id='..tostring(game.GameId)..'&w=150&h=150',Parent=b0})aj(b1,UDim.new(0,10))ak(b1)local b2=am({Position=UDim2.fromOffset(56,3),Size=UDim2.new(1,-56,0,20),Text='Loading',TextSize=15,FontFace=D.Bold,Parent=b0})local b3=am({Position=UDim2.fromOffset(56,24),Size=UDim2.new(1,-56,0,16),Text='',TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,Parent=b0})local b4=nil task.spawn(function()local b5=aY()b2.Text=b5 and b5.Name or aZ()b4=b5 and type(b5.Creator)=='table'and b5.Creator.Name or nil end)local b5=ai('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=2,Parent=b_})al(b5,0,0,12,0)ai('UIGridLayout',{CellPadding=UDim2.fromOffset(6,6),CellSize=UDim2.new(0.25,-5,0,54),SortOrder=Enum.SortOrder.LayoutOrder,Parent=b5})self:_homeAction(b5,1,'refresh-cw','Rejoin',function()self:Rejoin()end)self:_homeAction(b5,2,'shuffle','Hop',function()self:ServerHop()end)self:_homeAction(b5,3,'users','Lowest',function()self:JoinLowestServer()end)self:_homeAction(b5,4,'copy','Job ID',function()self:CopyToClipboard(game.JobId,'Job ID')end)am({Size=UDim2.new(1,0,0,26),Text='Job '..bB(game.JobId)..'  \u{b7}  Place '..tostring(game.PlaceId),TextSize=11,FontFace=D.Regular,TextColor3=z.Muted,TextYAlignment=Enum.TextYAlignment.Bottom,LayoutOrder=3,Parent=b_})return function()local b6=#f:GetPlayers()..'/'..f.MaxPlayers..' players'b3.Text=b4 and('by '..b4..'  \u{b7}  '..b6)or b6 end end function a2:_homeLink(bY,bZ,b_,b0,b1,b2,b3)local b4=ai('Frame',{Size=UDim2.new(1,0,0,46),BackgroundTransparency=1,LayoutOrder=bZ,Parent=bY})ai('Frame',{Name='Rule',Size=UDim2.new(1,0,0,1),BackgroundColor3=z.Stroke,BorderSizePixel=0,Parent=b4})local b5=aB(b4,b_,z.Accent,UDim2.new(0,0,0.5,0))b5.Size=UDim2.fromOffset(16,16)local b6=am({Position=UDim2.fromOffset(28,6),Size=UDim2.new(1,-68,0,18),Text=b0,TextSize=13,Parent=b4})local b7=am({Position=UDim2.fromOffset(28,24),Size=UDim2.new(1,-68,0,15),Text=b1,TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,Parent=b4})local b8=ai('TextButton',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0),Size=UDim2.fromOffset(30,30),BackgroundColor3=z.Surface3,BackgroundTransparency=0.5,BorderSizePixel=0,Text='',AutoButtonColor=false,Parent=b4})aj(b8,UDim.new(0,8))local b9=ak(b8)local ca=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,ImageColor3=z.Muted,ScaleType=Enum.ScaleType.Fit,Parent=b8})aq(ca,b2)b8.MouseEnter:Connect(function()ah(b8,{BackgroundTransparency=0},0.15,Enum.EasingStyle.Quint)ah(b9,{Color=z.StrokeHover},0.15)ah(ca,{ImageColor3=z.Accent},0.15)end)b8.MouseLeave:Connect(function()ah(b8,{BackgroundTransparency=0.5},0.25,Enum.EasingStyle.Quint)ah(b9,{Color=z.Stroke},0.25)ah(ca,{ImageColor3=z.Muted},0.25)end)b8.MouseButton1Click:Connect(function()aJ(b3)end)return b4,b6,b7 end function a2:_homeLinks(bY,bZ,b_)local b0={}if bZ.Discord then table.insert(b0,{Icon=bZ.DiscordIcon or'message-circle',Title=bZ.DiscordTitle or'Community',Text=bZ.Discord})end if bZ.Website then table.insert(b0,{Icon=bZ.WebsiteIcon or'globe',Title=bZ.WebsiteTitle or'Website',Text=bZ.Website})end for b1,b2 in ipairs(bZ.Links or{})do table.insert(b0,b2)end local b1=bZ.Features if#b0==0 and b1==false then return nil,function()end end local b2=self:_homeCard(bY,b_)self:_homeCaption(b2,'Links',0)for b3,b4 in ipairs(b0)do local b5=type(b4.Callback)=='function'self:_homeLink(b2,b3,b4.Icon or'link',b4.Title or'',b4.Text or'',b5 and'arrow-up-right'or'copy',function()if b5 then aJ(b4.Callback)else self:CopyToClipboard(b4.Copy or b4.Text,b4.Title)end end)end local b3=function()end if b1~=false then if type(b1)=='table'then self._featuresTitle=b1.Title self._features=b1.List or(#b1>0 and b1 or nil)end local b4,b5,b6=self:_homeLink(b2,100,type(b1)=='table'and b1.Icon or'list-checks',type(b1)=='table'and b1.Title or'Feature list','','chevron-right',function()self:ShowFeatures()end)b3=function()local b7=type(b1)=='table'and b1.Desc b6.Text=b7 or(self:_featureSummary())end task.defer(b3)end local b5=nil for b6,b7 in ipairs(b2:GetChildren())do if b7:IsA('Frame')and b7:FindFirstChild('Rule')and(not b5 or b7.LayoutOrder<b5.LayoutOrder)then b5=b7 end end if b5 then b5.Rule.Visible=false end return b2,b3 end function a2:_homeExecutor(bY,bZ,b_)local b0=ai('Frame',{Size=UDim2.new(1,0,0,26),BackgroundTransparency=1,LayoutOrder=b_,Parent=bY})local b1,b2,b3=aV(bZ)local b5=ai('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,4,0.5,0),Size=UDim2.fromOffset(7,7),BackgroundColor3=b2 and z.Success or z.Warning,BorderSizePixel=0,Parent=b0})aj(b5,UDim.new(1,0))local b6=ai('Frame',{Position=UDim2.fromOffset(18,0),Size=UDim2.new(1,-170,1,0),BackgroundTransparency=1,ClipsDescendants=true,Parent=b0})ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8),Parent=b6})am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=b1,TextSize=12,TextTruncate=Enum.TextTruncate.None,LayoutOrder=1,Parent=b6})am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=b3,TextSize=12,FontFace=D.Regular,TextColor3=b2 and z.Muted or z.Warning,TextTruncate=Enum.TextTruncate.None,LayoutOrder=2,Parent=b6})local b7=ai('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-2,0.5,0),Size=UDim2.fromOffset(0,22),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,Parent=b0})ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6),Parent=b7})am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=E and'Tap the pill or'or'Hide with',TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,TextTruncate=Enum.TextTruncate.None,LayoutOrder=1,Parent=b7})local b8=ai('Frame',{Size=UDim2.fromOffset(0,20),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=z.Surface3,BorderSizePixel=0,LayoutOrder=2,Parent=b7})aj(b8,UDim.new(0,5))ak(b8)al(b8,6,6)self._keyChipLabel=am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=aI(self.Keybind),TextSize=11,FontFace=D.Bold,TextTruncate=Enum.TextTruncate.None,Parent=b8})end a2._featureKinds={Toggle=true,Slider=true,Dropdown=true,Input=true,Keybind=true,ColorPicker=true,Stepper=true,Button=true,ButtonRow=true,OrderList=true}function a2:_featureGroups()local bY,bZ={},{}for b_,b0 in ipairs(self.Tabs)do if b0~=self.Home and b0._userVisible~=false then local b1={Name=b0.Name,Icon=b0._iconName,Items={}}for b2,b3 in ipairs(b0._subTabs or{b0})do local b5=b3._isSubTab and b3 or nil local function b6(b7,b8,b9,ca)if type(b7)~='string'or b7==''then return end local cb={Name=b7,Kind=b8._type=='ButtonRow'and'Button'or b8._type,Path=ca,Result={Tab=b0,Sub=b5,Target=b8,Group=b9}}table.insert(b1.Items,cb)bZ[string.lower(b7)]=bZ[string.lower(b7)]or cb end local function b7(b8,b9,ca)if b8._destroyed or not self._featureKinds[b8._type]or(b8._isShown and not b8:_isShown())then return end if b8._type=='ButtonRow'and b8.Buttons then for cb,cc in ipairs(b8.Buttons)do b6(cc.Label.Text,b8,b9,ca)end else b6(b8._searchName,b8,b9,ca)end end if not b3._noSearch then for b8,b9 in ipairs(b3._items or{})do b7(b9,nil,b5 and b5.Name or nil)end for b8,b9 in ipairs(b3._groupboxes or{})do if b9._userVisible~=false and not b9._manager then for ca,cb in ipairs(b9._items)do b7(cb,b9,b5 and(b5.Name..'  \u{203a}  '..b9.Name)or b9.Name)end end end end end if#b1.Items>0 then table.insert(bY,b1)end end end local b_=self._features if type(b_)~='table'then return bY end local function b0(b1)if type(b1)~='table'then b1={Name=b1}end local b2=tostring(b1.Name or b1.Title or b1[1]or'')local b3=bZ[string.lower(b2)]return{Name=b2,Desc=b1.Desc or b1.Description,Tag=b1.Tag,Icon=b1.Icon,Kind=b3 and b3.Kind,Path=b3 and b3.Path,Result=b3 and b3.Result,Callback=b1.Callback}end local b1,b2={},nil for b3,b5 in ipairs(b_)do if type(b5)=='table'and type(b5.Items)=='table'then local b6={Name=tostring(b5.Name or b5.Title or'Features'),Icon=b5.Icon,Items={}}for b7,b8 in ipairs(b5.Items)do table.insert(b6.Items,b0(b8))end table.insert(b1,b6)else if not b2 then b2={Name=self._featuresTitle or'Features',Items={}}table.insert(b1,b2)end table.insert(b2.Items,b0(b5))end end return b1 end function a2:_featureSummary()local bY=self:_featureGroups()local bZ=0 for b_,b0 in ipairs(bY)do bZ+=#b0.Items end local b_=bZ..(bZ==1 and' feature'or' features')if type(self._features)~='table'and#bY>0 then b_..=' across '..#bY..(#bY==1 and' tab'or' tabs')end return b_,bY,bZ end function a2:ShowFeatures()if self._dialog then self._dialog.Close()end local bY,bZ,b_=self:_featureSummary()local b0=16 local b1=E and 44 or 38 local b2=self.Body local b3=ai('TextButton',{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=40,Parent=b2})local b5=ai('CanvasGroup',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,10),Size=UDim2.fromOffset(420,460),BackgroundColor3=z.Background,BorderSizePixel=0,GroupTransparency=1,Active=true,Parent=b3})aj(b5,UDim.new(0,12))local b6=ak(b5,z.Stroke,1)local b7=ai('UIScale',{Scale=0.94,Parent=b5})local function b8()local b9=self.Scale.Scale local ca=b2.AbsoluteSize/b9 b5.Size=UDim2.fromOffset(math.min(440,ca.X-24),math.min(480,ca.Y-24))end b8()local b9=b2:GetPropertyChangedSignal('AbsoluteSize'):Connect(b8)local ca=aB(b5,'list-checks',z.Accent,UDim2.new(0,b0,0,b0+10))ca.Size=UDim2.fromOffset(18,18)am({Position=UDim2.fromOffset(b0+28,b0),Size=UDim2.new(1,-(b0*2+28+36),0,18),Text=self._featuresTitle or'Features',TextSize=15,Parent=b5})am({Position=UDim2.fromOffset(b0+28,b0+19),Size=UDim2.new(1,-(b0*2+28+36),0,14),Text=bY,TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,Parent=b5})local cb=ai('TextButton',{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-(b0-6),0,b0-6),Size=E and UDim2.fromOffset(40,40)or UDim2.fromOffset(32,32),BackgroundColor3=z.Surface3,BackgroundTransparency=1,Text='',AutoButtonColor=false,Parent=b5})aj(cb,UDim.new(0,8))local cc=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,ImageColor3=z.Muted,ScaleType=Enum.ScaleType.Fit,Parent=cb})aq(cc,'x')if cc.Image==''then cc:Destroy()am({Size=UDim2.fromScale(1,1),Text='\u{d7}',TextSize=20,TextColor3=z.Muted,TextXAlignment=Enum.TextXAlignment.Center,Parent=cb})end cb.MouseEnter:Connect(function()ah(cb,{BackgroundTransparency=0.5},0.12)end)cb.MouseLeave:Connect(function()ah(cb,{BackgroundTransparency=1},0.2)end)local cd=b0+44 local ce=ai('Frame',{Position=UDim2.fromOffset(b0,cd),Size=UDim2.new(1,-b0*2,0,E and 36 or 32),BackgroundColor3=z.Surface,BorderSizePixel=0,Parent=b5})aj(ce,UDim.new(0,7))local cf=ak(ce)local cg,ch=aB(ce,'search',z.Muted,UDim2.new(0,10,0.5,0))ch.Parent.Size=UDim2.fromOffset(14,14)local ci=ai('TextBox',{Position=UDim2.fromOffset(32,0),Size=UDim2.new(1,-40,1,0),BackgroundTransparency=1,Text='',PlaceholderText='Search features',PlaceholderColor3=z.Muted,TextColor3=z.Text,TextSize=13,FontFace=D.Regular,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd,ClearTextOnFocus=false,Parent=ce})ci.Focused:Connect(function()ah(cf,{Color=z.StrokeHover},0.15)ah(ch,{ImageColor3=z.Accent},0.15)end)ci.FocusLost:Connect(function()ah(cf,{Color=z.Stroke},0.2)ah(ch,{ImageColor3=z.Muted},0.2)end)cd+=(E and 36 or 32)+10 local cj=ai('ScrollingFrame',{Position=UDim2.fromOffset(b0,cd),Size=UDim2.new(1,-b0*2+6,1,-(cd+b0-4)),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=E and 4 or 3,ScrollBarImageColor3=z.Accent,ScrollBarImageTransparency=0.4,ScrollingDirection=Enum.ScrollingDirection.Y,CanvasSize=UDim2.new(),Parent=b5})local ck=ai('Frame',{Size=UDim2.new(1,-10,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=cj})local cl=ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,2),Parent=ck})cl:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function()cj.CanvasSize=UDim2.fromOffset(0,cl.AbsoluteContentSize.Y/self.Scale.Scale+4)end)local cm=am({Size=UDim2.new(1,0,0,60),Text=b_==0 and'No features yet'or'No matches',TextSize=13,FontFace=D.Regular,TextColor3=z.Muted,TextXAlignment=Enum.TextXAlignment.Center,LayoutOrder=0,Visible=b_==0,Parent=ck})local cn={}local co=false local cp=nil function cn.Close()if co then return end co=true if self._dialog==cn then self._dialog=nil end b9:Disconnect()if cp then task.defer(cp)end if ci:IsFocused()then ci:ReleaseFocus()end ah(b3,{BackgroundTransparency=1},0.18)ah(b5,{Position=UDim2.new(0.5,0,0.5,8),GroupTransparency=1},0.18,Enum.EasingStyle.Quint)ah(b7,{Scale=0.96},0.18,Enum.EasingStyle.Quint)ah(b6,{Transparency=1},0.12)task.delay(0.2,function()b3:Destroy()end)end local cq={}local cr=0 for cs,ct in ipairs(bZ)do cr+=1 local cu=ai('Frame',{Size=UDim2.new(1,0,0,30),BackgroundTransparency=1,LayoutOrder=cr,Parent=ck})local cv=aB(cu,ct.Icon or'layout-grid',z.Accent,UDim2.new(0,2,0,18))cv.Size=UDim2.fromOffset(14,14)am({Position=UDim2.fromOffset(24,10),Size=UDim2.new(1,-70,0,16),Text=string.upper(ct.Name),TextSize=11,TextColor3=z.Muted,Parent=cu})local cw=am({AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-4,0,10),Size=UDim2.new(0,40,0,16),Text=tostring(#ct.Items),TextSize=11,TextColor3=z.Muted,TextXAlignment=Enum.TextXAlignment.Right,Parent=cu})local cx={Header=cu,Count=cw,Rows={}}for cy,cz in ipairs(ct.Items)do cr+=1 local cA=cz.Desc or cz.Path local cB=cz.Result~=nil or type(cz.Callback)=='function'local cC=ai('TextButton',{Size=UDim2.new(1,0,0,cA and b1+4 or b1-4),BackgroundColor3=z.Surface2,BackgroundTransparency=1,BorderSizePixel=0,Text='',AutoButtonColor=false,LayoutOrder=cr,Parent=ck})aj(cC,UDim.new(0,8))local cD=aB(cC,cz.Icon or self._searchIcons[cz.Kind]or'check',z.Muted,UDim2.new(0,10,0.5,0))cD.Size=UDim2.fromOffset(14,14)local cE=12+(cB and 22 or 0)local cF if cz.Tag then cF=ai('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-(cB and 30 or 10),0.5,0),Size=UDim2.fromOffset(0,20),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=z.Accent,BackgroundTransparency=0.85,BorderSizePixel=0,Parent=cC})aj(cF,UDim.new(0,5))al(cF,7,7)am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=tostring(cz.Tag),TextSize=11,TextColor3=z.Accent,TextTruncate=Enum.TextTruncate.None,Parent=cF})end local cG=am({Position=UDim2.fromOffset(34,cA and 5 or 0),Size=UDim2.new(1,-(34+cE),0,cA and 18 or b1-4),Text=cz.Name,TextSize=13,Parent=cC})local cH if cA then cH=am({Position=UDim2.fromOffset(34,23),Size=UDim2.new(1,-(34+cE),0,14),Text=cA,TextSize=11,FontFace=D.Regular,TextColor3=z.Muted,Parent=cC})end if cF then local function cI()local cJ=34+cE+cF.AbsoluteSize.X/self.Scale.Scale+8 cG.Size=UDim2.new(1,-cJ,0,cG.Size.Y.Offset)if cH then cH.Size=UDim2.new(1,-cJ,0,14)end end cF:GetPropertyChangedSignal('AbsoluteSize'):Connect(cI)task.defer(cI)end if cB then local cI=ai('ImageLabel',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-10,0.5,0),Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,ImageColor3=z.Muted,ImageTransparency=0.4,ScaleType=Enum.ScaleType.Fit,Parent=cC})aq(cI,'arrow-up-right')end local cI=ay(cC,function()return cj end)cC.MouseEnter:Connect(function()if not ax()then ah(cC,{BackgroundTransparency=0.3},0.12)end end)cC.MouseLeave:Connect(function()ah(cC,{BackgroundTransparency=1},0.2)end)cC.MouseButton1Click:Connect(function()if not cB or not cI()then return end cn.Close()if cz.Result then self:_revealResult(cz.Result)end aJ(cz.Callback)end)table.insert(cx.Rows,{Frame=cC,Key=string.lower(cz.Name..' '..(cA or''))})end table.insert(cq,cx)end ci:GetPropertyChangedSignal('Text'):Connect(function()local cs=string.lower(ci.Text)local ct=false for cu,cv in ipairs(cq)do local cw=0 for cx,cy in ipairs(cv.Rows)do local cz=cs==''or string.find(cy.Key,cs,1,true)~=nil cy.Frame.Visible=cz if cz then cw+=1 end end cv.Header.Visible=cw>0 cv.Count.Text=tostring(cw)ct=ct or cw>0 end cm.Visible=not ct cj.CanvasPosition=Vector2.zero end)cb.MouseButton1Click:Connect(cn.Close)b3.MouseButton1Click:Connect(cn.Close)cp=self:_listen('Began',function(cs)if cs.KeyCode==Enum.KeyCode.Escape then cn.Close()end end)self._dialog=cn ah(b3,{BackgroundTransparency=0.45},0.25)ah(b5,{Position=UDim2.fromScale(0.5,0.5),GroupTransparency=0},0.3,Enum.EasingStyle.Quint)ah(b7,{Scale=1},0.4,Enum.EasingStyle.Back)return cn end function a2:_homeStats(bY,bZ,b_,b0)local b1=bZ.Stats or{'Players','Execs','Session','FPS','Ping'}local b2=self:_homeCard(bY,b_)local b3=ai('Frame',{Size=UDim2.new(1,0,0,76),BackgroundTransparency=1,LayoutOrder=1,Parent=b2})ai('UIGridLayout',{CellPadding=UDim2.fromOffset(24,0),CellSize=UDim2.new(0.5,-12,0,76),SortOrder=Enum.SortOrder.LayoutOrder,Parent=b3})local b5=ai('Frame',{Size=UDim2.new(1,0,0,1),BackgroundColor3=z.Stroke,BorderSizePixel=0,LayoutOrder=2,Parent=b2})local b6=ai('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=3,Parent=b2})al(b6,0,0,12,0)local b7=ai('UIGridLayout',{CellPadding=UDim2.fromOffset(0,8),CellSize=UDim2.new(0.25,0,0,36),SortOrder=Enum.SortOrder.LayoutOrder,Parent=b6})local b8,b9={},{}local ca,cb=0,0 for cc,cd in ipairs(b1)do local ce=bH[cd]if ce and not b8[cd]then if cd=='FPS'or cd=='Ping'then ca+=1 b8[cd],b9[cd]=self:_homeGraph(b3,cc,ce[1],ce[2],cd=='FPS'and 60 or 100)else cb+=1 b8[cd]=self:_homeFigure(b6,cc,ce[2])end end end b3.Visible=ca>0 b6.Visible=cb>0 b5.Visible=ca>0 and cb>0 if ca==0 then al(b6,0,0,0,0)end local function cc()local cd=b6.AbsoluteSize.X/self.Scale.Scale local ce=math.clamp(cb,1,cd>=440 and 5 or 3)b7.CellSize=UDim2.new(1/ce,0,0,36)end b6:GetPropertyChangedSignal('AbsoluteSize'):Connect(cc)task.defer(cc)if b8.Executor then b8.Executor.Text=aU()end if b8.Game then b8.Game.Text='Loading'task.spawn(function()b8.Game.Text=aZ()end)end if b8.Region then b8.Region.Text='Loading'a0(function(cd)b8.Region.Text=cd end)end if b8.Execs then local cd=bI(bZ.StatsFolder or self.ConfigFolder)b8.Execs.Text=cd and tostring(cd)or'\u{2014}'end if b8.Friends then local cd={}local function ce()local cf=0 for cg,ch in ipairs(f:GetPlayers())do if ch~=j then local ci=cd[ch.UserId]if ci==nil then local cj,ck=pcall(function()return j:IsFriendsWith(ch.UserId)end)ci=cj and ck==true cd[ch.UserId]=ci end if ci then cf+=1 end end end b8.Friends.Text=tostring(cf)end task.spawn(ce)table.insert(self._connections,f.PlayerAdded:Connect(function()task.spawn(ce)end))table.insert(self._connections,f.PlayerRemoving:Connect(function()task.defer(ce)end))end local cd=b8.Session or b8.Uptime local ce=os.clock()local cf=0 self:_listen('Render',function()cf+=1 end)local cg=bZ.StatColors~=false local function ch(ci,cj)if cg and ci.TextColor3~=cj then ah(ci,{TextColor3=cj},0.3)end end return function()if b8.FPS then b8.FPS.Text=tostring(cf)ch(b8.FPS,k._healthColor(cf,50,30))b9.FPS(cf,k._healthColor(cf,50,30))end cf=0 if b8.Ping then local ci,cj=pcall(function()return math.floor(j:GetNetworkPing()*1000)end)cj=ci and cj or 0 b8.Ping.Text=cj..'ms'ch(b8.Ping,k._healthColor(cj,90,180,true))b9.Ping(cj,k._healthColor(cj,90,180,true))end if b8.Players then b8.Players.Text=#f:GetPlayers()..'/'..f.MaxPlayers end if cd then cd.Text=bA(os.clock()-ce)end if b8.Time then b8.Time.Text=os.date(bZ.TimeFormat or'%H:%M')end if b8.ServerAge then b8.ServerAge.Text=bA(workspace.DistributedGameTime)end if b8.Memory then local ci,cj=pcall(function()return i:GetTotalMemoryUsageMb()end)b8.Memory.Text=ci and string.format('%d MB',cj)or'\u{2014}'ch(b8.Memory,ci and k._healthColor(cj,1500,3000,true)or z.Text)end end,function()cf=0 end end local function bY(bZ,b_)local b0=bZ.List if type(b_.Content)=='string'then local b1=bG(b0,0,1)b1.AutomaticSize=Enum.AutomaticSize.Y al(b1,16,16,14,16)am({Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Text=b_.Content,TextSize=13,FontFace=D.Regular,TextColor3=z.Muted,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Parent=b1})end if type(b_.Entries)=='table'then for b1,b2 in ipairs(b_.Entries)do local b3=bG(b0,0,b1+1)b3.AutomaticSize=Enum.AutomaticSize.Y al(b3,16,16,14,16)ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,6),Parent=b3})local b5=ai('Frame',{Size=UDim2.new(1,0,0,20),BackgroundTransparency=1,LayoutOrder=1,Parent=b3})am({Size=UDim2.new(1,-90,1,0),Text=b2.Title or b2.Version or'Update',TextSize=15,Parent=b5})if b2.Date or b2.Tag then local b6=ai('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0),Size=UDim2.fromOffset(0,20),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=z.Surface,BorderSizePixel=0,Parent=b5})aj(b6,UDim.new(0,5))ak(b6)al(b6,8,8)am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=b2.Tag or b2.Date,TextSize=11,TextColor3=z.Muted,TextTruncate=Enum.TextTruncate.None,Parent=b6})end local b6=b2.Content or b2.Body if type(b2.Changes)=='table'then b6='\u{2022} '..table.concat(b2.Changes,'\n\u{2022} ')end if b6 then am({Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Text=b6,TextSize=13,FontFace=D.Regular,TextColor3=z.Muted,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,LayoutOrder=2,Parent=b3})end end end if type(b_.Build)=='function'then aJ(b_.Build,bZ,b0)else bZ._noSearch=true end end function a2:_buildHome(bZ)self._hideName=bZ.HideName==true self._hideAvatar=bZ.HideAvatar==true self:_renderIdentity(true)local b_=self:Tab({Name=bZ.Name or'Home',Desc=bZ.Desc,Icon=bZ.Icon or'house',PageTitle=bZ.Title or'Home'})b_._order=100 self.Home=b_ local b0=bZ.Pages or bZ.Tabs local b1=b_ if type(b0)=='table'and#b0>0 then b1=b_:SubTab({Name=bZ.OverviewName or'Overview',Icon=bZ.TabIcon or'layout-grid'})end b1._noSearch=true b1._order=100 local b2=b1.List local b3=self:_homeProfile(b2,bZ,1)local b5,b6=self:_homeStats(b2,bZ,2,b_)local b7=ai('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=3,Parent=b2})local b8=ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,10),Parent=b7})local function b9(ca)local cb=ai('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=ca,Parent=b7})ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Parent=cb})return cb end local ca,cb=b9(1),b9(2)local cc=self:_homeGame(ca,1)local cd,ce=self:_homeLinks(cb,bZ,1)if not cd then cb:Destroy()end local function cf()local cg=cd~=nil and b7.AbsoluteSize.X/self.Scale.Scale>=540 b8.FillDirection=cg and Enum.FillDirection.Horizontal or Enum.FillDirection.Vertical local ch=cg and UDim2.new(0.5,-5,0,0)or UDim2.new(1,0,0,0)ca.Size=ch if cd then cb.Size=ch end end b7:GetPropertyChangedSignal('AbsoluteSize'):Connect(cf)task.defer(cf)self:_homeExecutor(b2,bZ,4)if type(b0)=='table'then for cg,ch in ipairs(b0)do bY(b_:SubTab({Name=ch.Name or ch.Title or'Page',Icon=ch.Icon}),ch)end end b3()b5()cc()task.spawn(function()while not self._destroyed and b_._page.Parent do task.wait(1)if self.Open and self.CurrentTab==b_ then b5()b3()cc()ce()else b6()end end end)return b_ end function a2:Tab(bZ,b_)bZ=l(bZ,{Title='Name',Description='Desc'})if b_~=nil and bZ.Icon==nil then bZ.Icon=b_ end local b0=setmetatable({Name=bZ.Name or'Tab',Window=self,_order=0},aS)local b1=ai('TextButton',{Size=UDim2.new(1,0,0,H),BackgroundColor3=z.Surface3,BackgroundTransparency=1,Text='',AutoButtonColor=false,LayoutOrder=#self.Tabs+1,Parent=self._tabStack})aj(b1,UDim.new(0,7))local b2=ak(b1,z.Stroke,1)b2.Enabled=false b0._button=b1 local b3=bZ.Icon~=nil if b3 then local b5=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0,20,0.5,0),Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,ImageColor3=z.Muted,ScaleType=Enum.ScaleType.Fit,Parent=b1})aq(b5,bZ.Icon)if b5:GetAttribute('CustomIcon')then b5.ImageTransparency=0.4 end b0._icon=b5 end b0._label=am({Position=UDim2.fromOffset(b3 and 38 or 14,0),Size=UDim2.new(1,b3 and-46 or-22,1,0),Text=b0.Name,TextSize=13,TextColor3=z.Muted,Parent=b1})local b5=ai('Frame',{Name=b0.Name,Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Visible=false,Parent=self.Content})b0._page=b5 local b6=24 if b3 then local b7=aB(b5,bZ.Icon,z.Accent,UDim2.new(0,24,0,32))b7.Size=UDim2.fromOffset(20,20)b6=54 end b0._titleX=b6 b0._title=am({Position=UDim2.fromOffset(b6,20),Size=UDim2.new(1,-b6,0,24),Text=bZ.PageTitle or b0.Name,TextSize=22,Parent=b5})if bZ.Desc then b0._desc=am({Position=UDim2.fromOffset(b6,44),Size=UDim2.new(1,-b6,0,16),Text=bZ.Desc,TextSize=13,FontFace=D.Regular,TextColor3=z.Muted,Parent=b5})end local b7=bZ.Desc and 70 or 58 b0._headerBottom=b7 b0._iconName=bZ.Icon bJ(b0,b5,b7,bZ.Icon or'layout-grid',bZ.EmptyText or'Nothing here yet')local b8=ai('UIScale',{Parent=b1})local function b9()ah(b8,{Scale=1},0.3,Enum.EasingStyle.Quint)end b1.MouseEnter:Connect(function()if self.CurrentTab~=b0 and not ax()then ah(b1,{BackgroundTransparency=0.75},0.2,Enum.EasingStyle.Quint)ah(b0._label,{TextColor3=z.Text},0.2)if b0._icon then ar(b0._icon,z.Text,true,0.2)end end end)b1.MouseLeave:Connect(function()b9()if self.CurrentTab~=b0 then ah(b1,{BackgroundTransparency=1},0.3,Enum.EasingStyle.Quint)ah(b0._label,{TextColor3=z.Muted},0.3)if b0._icon then ar(b0._icon,z.Muted,false,0.3)end end end)b1.MouseButton1Down:Connect(function()ah(b8,{Scale=0.97},0.15,Enum.EasingStyle.Quint)end)b1.MouseButton1Up:Connect(b9)local ca=ay(b1,function()return self.TabList end)b1.MouseButton1Click:Connect(function()b9()if ca()then self:SelectTab(b0)end end)b0._stroke=b2 self:_fitTitle(b0)if not self._introDone then b1.Visible=false end table.insert(self.Tabs,b0)if#self.Tabs==1 then task.defer(function()if not self.CurrentTab then self:SelectTab(b0)end end)end return b0 end a2.CreateTab=a2.Tab function a2:CloudConfigs(bZ)bZ=l(bZ,{Title='Name',Description='Desc'})local b_=self local b0=self:Tab({Name=bZ.Name or'Cloud',Desc=bZ.Desc,Icon=bZ.Icon or'cloud',PageTitle=bZ.PageTitle})b0._noSearch=true b0.List.Visible=false if b0._empty then b0._empty:Destroy()b0._empty=nil end local b1=116 local b2=E and 36 or 32 local b3=E and 30 or 26 local b5={'Popular','New','Top','Installs'}local b6={Popular='Popular',New='Newest',Top='Top rated',Installs='Most installed'}local b7={'All','Favorites','Mine','Installed'}local b8=40 local b9=math.max(math.floor(tonumber(bZ.DescriptionLimit)or 300),20)local ca=math.max(math.floor(tonumber(bZ.PageSize)or 20),1)local cb=type(bZ.Tags)=='table'and bZ.Tags or{}local cc=math.max(math.floor(tonumber(bZ.MaxTags)or 3),0)local cd=tostring(bZ.StreamerName or'Ouroboros User')local ce={Tab=b0}local cf,cg={},{}local ch={}local ci,cj,ck=false,0,0 local cl=false local cm={Search='',Sort='Popular',Filter='All',Tag=nil}local cn,co={},nil local cp,cq,cr={},nil,0 local cs=b_:_readConfigSettings()local ct=type(cs.CloudFavorites)=='table'and cs.CloudFavorites or{}local cu=type(cs.CloudInstalled)=='table'and cs.CloudInstalled or{}if table.find(b5,cs.CloudSort)then cm.Sort=cs.CloudSort elseif table.find(b5,bZ.Sort)then cm.Sort=bZ.Sort end local function cv(cw,cx)b_:_writeConfigSettings({[cw]=cx})end local function cw(cx,cy,cz)b_:Notify({Title=cy,Content=cz,Type=cx and'Success'or'Error',Duration=3})end local function cx()return b_._hideName==true end local function cy(cz)local cA=type(cz)=='string'and b_:DecodeConfig(cz)if not cA then return nil end local cB=0 for cC in pairs(cA)do cB+=1 end return cB end local function cz(cA)cA=math.max(math.floor(tonumber(cA)or 0),0)if cA>=1e6 then return(('%.1f'):format(cA/1e6):gsub('%.0$',''))..'m'elseif cA>=1e3 then return(('%.1f'):format(cA/1e3):gsub('%.0$',''))..'k'end return tostring(cA)end local function cA(cB)cB=tonumber(cB)if not cB then return nil end local cC=os.time()-cB if cC<60 then return'just now'elseif cC<3600 then return math.floor(cC/60)..'m ago'elseif cC<86400 then return math.floor(cC/3600)..'h ago'elseif cC<604800 then return math.floor(cC/86400)..'d ago'elseif cC<2592000 then return math.floor(cC/604800)..'w ago'end return os.date('%d %b %Y',cB)end local function cB(cC)return(cC:gsub('&','&amp;'):gsub('<','&lt;'):gsub('>','&gt;'):gsub('"','&quot;'):gsub("'",'&apos;'))end local function cC(cD)local cE=string.lower(cm.Search)if cE==''then return cB(cD)end local cF=string.lower(cD)local cG=bc(z.Accent)local cH,cI={},1 while true do local cJ,cK=string.find(cF,cE,cI,true)if not cJ then break end table.insert(cH,cB(cD:sub(cI,cJ-1)))table.insert(cH,('<font color="#%s"><b>%s</b></font>'):format(cG,cB(cD:sub(cJ,cK))))cI=cK+1 end table.insert(cH,cB(cD:sub(cI)))return table.concat(cH)end local function cD(cE)if type(cE)~='table'then return nil end local cF=cE.Id~=nil and tostring(cE.Id)or e:GenerateGUID(false)local cG=cg[cF]or{Id=cF}for cH,cI in pairs(cE)do if cH~='Id'then cG[cH]=cI end end cG.Name=tostring(cG.Name or'Untitled')cG.Author=tostring(cG.Author or'Unknown')cG.Description=cG.Description~=nil and tostring(cG.Description)or''local cH={}for cI,cJ in ipairs(type(cG.Tags)=='table'and cG.Tags or{})do table.insert(cH,tostring(cJ))end cG.Tags=cH cG.Installs=tonumber(cG.Installs)or 0 cG.Likes=tonumber(cG.Likes)or 0 cG.Updated=tonumber(cG.Updated or cG.Created)cG.Liked=cG.Liked==true if type(cG.Code)~='string'or cG.Code==''then cG.Code=nil end cG.Count=tonumber(cG.Count)or cy(cG.Code)cG.Mine=cG.Mine==true or tonumber(cG.AuthorId)==j.UserId or tonumber(cG.OwnerId)==j.UserId cg[cF]=cG return cG end local function cE(cF)return{Id=cF.Id,Name=cF.Name,Description=cF.Description,Author=cF.Author,AuthorId=cF.AuthorId,Tags=table.clone(cF.Tags),Installs=cF.Installs,Likes=cF.Likes,Liked=cF.Liked,Updated=cF.Updated,Code=cF.Code,Count=cF.Count,Folder=cF.Folder,Mine=cF.Mine}end local function cF(cG)local cH=cE(cG)cH.Code=nil cH.Liked=nil return cH end local function cG(cH)local cI=cu[cH.Id]if type(cI)~='table'then return nil end if cH.Updated and tonumber(cI.Updated)and cH.Updated>tonumber(cI.Updated)then return'Update'end return'Installed'end local function cH(cI)return type(cI.Folder)=='string'and cI.Folder~=b_.ConfigFolder end local function cI(cJ,cK,cL,cM,cN)local cO=ai('TextButton',{Size=UDim2.fromOffset(cM,cM),BackgroundColor3=z.Surface2,BackgroundTransparency=cN and 1 or 0,Text='',AutoButtonColor=false,Parent=cJ})aj(cO,UDim.new(0,8))if not cN then aG(cO,ak(cO))end local cP=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(15,15),BackgroundTransparency=1,ImageColor3=z.Muted,ScaleType=Enum.ScaleType.Fit,Parent=cO})aq(cP,cK)if cP.Image==''then cP:Destroy()cP=am({Size=UDim2.fromScale(1,1),Text=cL,TextSize=15,TextColor3=z.Muted,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,Parent=cO})end return cO,cP end local function cJ(cK,cL)ah(cK,{BackgroundColor3=z.Accent,BackgroundTransparency=0.12},0)ah(cL,{TextColor3=z.AccentDark},0)cL.FontFace=D.Bold end local function cK(cL)for cM,cN in ipairs(cL:GetChildren())do if cN:IsA('GuiObject')then cN:Destroy()end end end local function cL(cM,cN,cO,cP)local cQ=ai('TextButton',{Size=UDim2.fromOffset(0,b3),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=z.Surface2,Text='',AutoButtonColor=false,LayoutOrder=cO,Parent=cM})cQ:SetAttribute('NoDrag',true)aj(cQ,UDim.new(1,0))local cR=ak(cQ)al(cQ,12,12)local cS=am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=cN,TextSize=12,TextColor3=z.Muted,TextTruncate=Enum.TextTruncate.None,Parent=cQ})local cT={Button=cQ,Label=cS}function cT.Set(cU,cV)local cW=cV and 0 or 0.15 ah(cQ,{BackgroundColor3=cU and z.Accent or z.Surface2},cW)ah(cS,{TextColor3=cU and z.AccentDark or z.Muted},cW)ah(cR,{Transparency=cU and 1 or 0},cW)end if cP then cQ.MouseButton1Click:Connect(cP)else cQ.Active=false end return cT end local function cM(cN,cO,cP)local cQ=am({Size=UDim2.fromOffset(0,18),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=z.Surface3,BackgroundTransparency=0.2,Text=cO,TextSize=11,TextColor3=z.Muted,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,LayoutOrder=cP,Parent=cN})aj(cQ,UDim.new(0,5))al(cQ,7,7)return cQ end local function cN(cO,cP,cQ)return ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,cP),Wraps=cQ==true,Parent=cO})end local function cO(cP,cQ)return ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,cQ),Parent=cP})end local function cP(cQ,cR,cS,cT,cU,cV)return am({Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,Text=cR,TextSize=cS,FontFace=cV or D.Regular,TextColor3=cT or z.Text,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,LayoutOrder=cU,Parent=cQ})end local function cQ(cR,cS)local cT=ai('ScrollingFrame',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,ScrollBarImageColor3=z.Accent,ScrollBarImageTransparency=0.4,ScrollingDirection=Enum.ScrollingDirection.Y,AutomaticCanvasSize=Enum.AutomaticSize.Y,CanvasSize=UDim2.new(),Visible=cS~=false,Parent=cR})cT:SetAttribute('NoDrag',true)return cT end local function cR(cS,cT,cU,cV,cW)local cX=cV>b2 local cY=ai('Frame',{Size=UDim2.new(1,0,0,cV),BackgroundColor3=z.Surface,BorderSizePixel=0,ClipsDescendants=true,LayoutOrder=cT,Parent=cS})aj(cY,UDim.new(0,8))local cZ=ak(cY)local c_=ai('TextBox',{Position=UDim2.fromOffset(10,cX and 8 or 0),Size=UDim2.new(1,-20,1,cX and-24 or 0),BackgroundTransparency=1,Text='',PlaceholderText=cU,PlaceholderColor3=z.Muted,TextColor3=z.Text,TextSize=13,FontFace=D.Regular,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=cX and Enum.TextYAlignment.Top or Enum.TextYAlignment.Center,MultiLine=cX,TextWrapped=cX,ClearTextOnFocus=false,Parent=cY})local c0=cX and am({AnchorPoint=Vector2.new(1,1),Position=UDim2.new(1,-10,1,-4),Size=UDim2.fromOffset(0,14),AutomaticSize=Enum.AutomaticSize.X,Text='',TextSize=11,FontFace=D.Regular,TextColor3=z.Muted,TextTruncate=Enum.TextTruncate.None,Parent=cY})c_.Focused:Connect(function()ah(cZ,{Color=z.StrokeHover},0.15)end)c_.FocusLost:Connect(function()ah(cZ,{Color=z.Stroke},0.2)end)c_:GetPropertyChangedSignal('Text'):Connect(function()local c1=c_.Text local c2=utf8.len(c1)or#c1 if cW and c2>cW then local c3=utf8.offset(c1,cW+1)c_.Text=c3 and c1:sub(1,c3-1)or c1:sub(1,cW)return end if c0 then c0.Text=cW and(c2..'/'..cW)or''end end)if c0 and cW then c0.Text='0/'..cW end return c_,cZ end local function cS(cT)cT=bM((tostring(cT or''):gsub('[\\/:%*%?"<>|]','')))if cT==''then cT='Cloud config'end local cU,cV=cT,2 while b_:ConfigExists(cU)do cU=('%s (%d)'):format(cT,cV)cV+=1 end return cU end local cT=b0._headerBottom local cU=ai('Frame',{Position=UDim2.fromOffset(23,cT-1),Size=UDim2.new(1,-46,1,-(cT+14)),BackgroundTransparency=1,ClipsDescendants=true,Parent=b0._page})for cV,cW in ipairs({'Browse','Detail','Publish'})do cn[cW]=ai('Frame',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Visible=false,Parent=cU})al(cn[cW],1,1,1,1)end local function cV(cW)if co==cW then return end local cX=co co=cW if cX then cX.Visible=false end local cY=cW==cn.Browse and-24 or 24 cW.Position=UDim2.fromOffset(cY,0)cW.Visible=true ah(cW,{Position=UDim2.fromOffset(0,0)},0.3,Enum.EasingStyle.Quint)end local cW=cn.Browse local cX=ai('Frame',{Size=UDim2.new(1,0,0,b2),BackgroundTransparency=1,Parent=cW})local cY,cZ=bF(cX,'Publish',{AnchorPoint=Vector2.new(1,0),Position=UDim2.fromScale(1,0),Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X},function()ce:OpenPublish()end)cJ(cY,cZ)cY.Visible=type(bZ.OnPublish)=='function'local c_,c0=cI(cX,'refresh-cw','R',b2)c_.AnchorPoint=Vector2.new(1,0)local c1=ai('Frame',{Size=UDim2.new(1,-(b2+8),1,0),BackgroundColor3=z.Surface2,BorderSizePixel=0,Parent=cX})aj(c1,UDim.new(0,8))local c2=ak(c1)local c3,c4=aB(c1,'search',z.Muted,UDim2.new(0,10,0.5,0))c3.Size=UDim2.fromOffset(14,14)local c5=ai('TextBox',{Position=UDim2.fromOffset(32,0),Size=UDim2.new(1,-62,1,0),BackgroundTransparency=1,Text='',PlaceholderText=bZ.SearchPlaceholder or(E and'Search configs...'or'Search configs...   ( / )'),PlaceholderColor3=z.Muted,TextColor3=z.Text,TextSize=13,FontFace=D.Regular,TextXAlignment=Enum.TextXAlignment.Left,ClearTextOnFocus=false,ClipsDescendants=true,Parent=c1})local c6=cI(c1,'x','x',24,true)c6.AnchorPoint=Vector2.new(1,0.5)c6.Position=UDim2.new(1,-4,0.5,0)c6.Visible=false local c7 local c8=0 local c9=type(cs.CloudRecent)=='table'and cs.CloudRecent or{}local da=ai('Frame',{Position=UDim2.fromOffset(0,b2+4),Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=z.Surface2,BorderSizePixel=0,Visible=false,ZIndex=5,Parent=cW})aj(da,UDim.new(0,8))ak(da)al(da,6,6,6,6)cO(da,2)local function db(dc)dc=bM(dc)if#dc<2 then return end for dd=#c9,1,-1 do if string.lower(c9[dd])==string.lower(dc)then table.remove(c9,dd)end end table.insert(c9,1,dc)while#c9>6 do table.remove(c9)end cv('CloudRecent',c9)end local function dc(dd)dd=dd and#c9>0 and c5.Text==''if dd==da.Visible then return end da.Visible=dd if not dd then return end cK(da)local de=ai('Frame',{Size=UDim2.new(1,0,0,20),BackgroundTransparency=1,LayoutOrder=0,Parent=da})am({Position=UDim2.fromOffset(8,0),Size=UDim2.new(1,-60,1,0),Text='Recent searches',TextSize=11,TextColor3=z.Muted,Parent=de})local df=ai('TextButton',{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-6,0,0),Size=UDim2.fromOffset(0,20),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,Text='Clear',TextSize=11,FontFace=D.Medium,TextColor3=z.Accent,AutoButtonColor=false,Parent=de})df.MouseButton1Down:Connect(function()c9={}cv('CloudRecent',c9)dc(false)end)for dg,dh in ipairs(c9)do local di=ai('TextButton',{Size=UDim2.new(1,0,0,E and 32 or 28),BackgroundColor3=z.Surface3,BackgroundTransparency=1,Text='',AutoButtonColor=false,LayoutOrder=dg,Parent=da})aj(di,UDim.new(0,6))local dj=aB(di,'history',z.Muted,UDim2.new(0,8,0.5,0))dj.Size=UDim2.fromOffset(13,13)am({Position=UDim2.fromOffset(28,0),Size=UDim2.new(1,-34,1,0),Text=dh,TextSize=13,FontFace=D.Regular,Parent=di})di.MouseEnter:Connect(function()ah(di,{BackgroundTransparency=0.5},0.1)end)di.MouseLeave:Connect(function()ah(di,{BackgroundTransparency=1},0.15)end)di.MouseButton1Down:Connect(function()c8+=1 c5.Text=dh cm.Search=dh db(dh)dc(false)c5:ReleaseFocus()c7(false)end)end end local function dd()local de=b_.Scale.Scale local df=cY.Visible and(cY.AbsoluteSize.X/de+8)or 0 c_.Position=UDim2.new(1,-df,0,0)c1.Size=UDim2.new(1,-(df+b2+8),1,0)da.Size=UDim2.new(1,-(df+b2+8),0,0)end cY:GetPropertyChangedSignal('AbsoluteSize'):Connect(dd)task.defer(dd)local de=ai('Frame',{Position=UDim2.fromOffset(0,b2+7),Size=UDim2.new(1,0,0,b3+2),BackgroundTransparency=1,Parent=cW})local df=ai('TextButton',{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-1,0,1),Size=UDim2.fromOffset(0,b3),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=z.Surface2,Text='',AutoButtonColor=false,Parent=de})aj(df,UDim.new(1,0))aG(df,ak(df))al(df,10,12)cN(df,6)local dg=aB(df,'arrow-down-up',z.Accent,UDim2.new())dg.Size=UDim2.fromOffset(13,13)local dh=am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=b6[cm.Sort],TextSize=12,TextTruncate=Enum.TextTruncate.None,LayoutOrder=2,Parent=df})local di=ai('ScrollingFrame',{Size=UDim2.new(1,-120,1,0),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=0,ScrollingDirection=Enum.ScrollingDirection.X,AutomaticCanvasSize=Enum.AutomaticSize.X,CanvasSize=UDim2.new(),Parent=de})di:SetAttribute('NoDrag',true)cN(di,6)al(di,1,1,1,1)local function dj()local dk=df.AbsoluteSize.X/b_.Scale.Scale di.Size=UDim2.new(1,-(dk+8),1,0)end df:GetPropertyChangedSignal('AbsoluteSize'):Connect(dj)task.defer(dj)local dk=b2+8+b3+10 local dl=cQ(cW)dl.Position=UDim2.fromOffset(0,dk)dl.Size=UDim2.new(1,0,1,-dk)al(dl,1,6,1,12)cO(dl,10)local dm=ai('Frame',{Size=UDim2.new(1,0,0,16),BackgroundTransparency=1,LayoutOrder=0,Parent=dl})local dn=am({Size=UDim2.new(1,-100,1,0),Text='',RichText=true,TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,Parent=dm})local dp=ai('TextButton',{AnchorPoint=Vector2.new(1,0),Position=UDim2.fromScale(1,0),Size=UDim2.fromOffset(0,16),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,Text='Clear filters',TextSize=12,FontFace=D.Medium,TextColor3=z.Accent,AutoButtonColor=false,Visible=false,Parent=dm})local dq local function dr()return cm.Search~=''or cm.Tag~=nil or cm.Filter~='All'end local function ds(dt)local du={}if cm.Filter~='All'then table.insert(du,'in '..cm.Filter)end if cm.Tag then table.insert(du,'tagged '..cB(cm.Tag))end if cm.Search~=''then table.insert(du,('matching <font color="#%s">"%s"</font>'):format(bc(z.Accent),cB(cm.Search)))end local dv=#du>0 and(' '..table.concat(du,', '))or''if dt or(cl and#cf==0)then dn.Text='Searching'..dv..'...'else local dw=#cf dn.Text=('%d%s config%s%s'):format(dw,ci and'+'or'',(dw==1 and not ci)and''or's',dv)end dp.Visible=dr()end local dt=nil local function du(dv)cl=dv if dv and not dt then c0.Rotation=0 dt=a:Create(c0,TweenInfo.new(0.9,Enum.EasingStyle.Linear,Enum.EasingDirection.In,-1),{Rotation=360})dt:Play()elseif not dv and dt then dt:Cancel()dt=nil ah(c0,{Rotation=360},0.35,Enum.EasingStyle.Quint)end ds()end local dv=ai('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=1,Parent=dl})local dw=ai('UIGridLayout',{CellSize=UDim2.new(1,0,0,b1),CellPadding=UDim2.fromOffset(8,8),SortOrder=Enum.SortOrder.LayoutOrder,Parent=dv})local function dx()local dy=dl.AbsoluteSize.X/b_.Scale.Scale local dz=dy>=620 and 2 or 1 dw.CellSize=UDim2.new(1/dz,-(dz-1)*8/dz,0,b1)end dl:GetPropertyChangedSignal('AbsoluteSize'):Connect(dx)task.defer(dx)local dy=bF(dl,'Load more',{Size=UDim2.new(1,0,0,32),LayoutOrder=2,Visible=false},function()ce:LoadMore()end)local dz=ai('Frame',{Size=UDim2.new(1,0,0,180),BackgroundTransparency=1,Visible=false,LayoutOrder=3,Parent=dl})local dA={}local function dB(dC)for dD=1,dC do local dE=ai('Frame',{BackgroundColor3=z.Surface2,BorderSizePixel=0,LayoutOrder=100000+#dA,Parent=dv})aj(dE,UDim.new(0,10))ak(dE)for dF,dG in ipairs({{14,0.45},{36,0.3},{58,0.8},{76,0.6}})do local dH=ai('Frame',{Position=UDim2.fromOffset(14,dG[1]),Size=UDim2.new(dG[2],-14,0,dF==1 and 14 or 10),BackgroundColor3=z.Surface3,BorderSizePixel=0,Parent=dE})aj(dH,UDim.new(0,4))a:Create(dH,TweenInfo.new(0.75,Enum.EasingStyle.Sine,Enum.EasingDirection.InOut,-1,true),{BackgroundTransparency=0.65}):Play()end table.insert(dA,dE)end end local function dC()for dD,dE in ipairs(dA)do dE:Destroy()end dA={}end local function dD(dE,dF)cK(dz)dz.Visible=dE~=nil if not dE then return end local dG,dH=by(dz,dE=='error'and'cloud-off'or'search-x',dF)dG.Size=UDim2.fromOffset(280,70)dG.Position=UDim2.new(0.5,0,0,60)dH.TextWrapped=true dH.TextTruncate=Enum.TextTruncate.None dH.Size=UDim2.new(1,0,0,32)if dE=='error'or dr()then bF(dz,dE=='error'and'Try again'or'Clear filters',{AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,132),Size=UDim2.fromOffset(0,30),AutomaticSize=Enum.AutomaticSize.X},function()if dE=='error'then ce:Refresh()else dq()end end)end ds()end local dE,dF,dG local function dH(dI)local dJ=dI.Record dI.Title.Text=cC(dJ.Name)local dK={'by '..dJ.Author}local dL=cA(dJ.Updated)if dL then table.insert(dK,dL)end if dJ.Count then table.insert(dK,dJ.Count..(dJ.Count==1 and' setting'or' settings'))end dI.Meta.Text=table.concat(dK,'  \u{b7}  ')dI.Desc.Text=dJ.Description~=''and cC(dJ.Description)or'No description'dI.Desc.TextTransparency=dJ.Description~=''and 0.2 or 0.55 dI.Likes.Text=cz(dJ.Likes)dI.Installs.Text=cz(dJ.Installs)ah(dI.Heart,{ImageColor3=dJ.Liked and z.Accent or z.Muted},0.15)local dM=cG(dJ)local dN,dO if dM=='Update'then dN,dO='UPDATE',z.Accent elseif dM=='Installed'then dN,dO='INSTALLED',z.Success elseif dJ.Mine then dN,dO='YOURS',z.Accent elseif cH(dJ)then dN,dO='OTHER SCRIPT',z.Warning end dI.Badge.Visible=dN~=nil if dN then dI.Badge.Text=dN ah(dI.Badge,{TextColor3=dO,BackgroundColor3=dO},0)end dI.Star.Visible=ct[dJ.Id]~=nil dI.InstallText.Text=dM=='Update'and'Update'or(dM=='Installed'and'Reinstall'or'Install')cK(dI.TagRow)for dP,dQ in ipairs(dJ.Tags)do if dP>3 then cM(dI.TagRow,'+'..(#dJ.Tags-3),dP)break end cM(dI.TagRow,dQ,dP)end end local function dI(dJ,dK)local dL=ai('TextButton',{BackgroundColor3=z.Surface2,BorderSizePixel=0,Text='',AutoButtonColor=false,LayoutOrder=dK,Parent=dv})dL:SetAttribute('NoDrag',true)aj(dL,UDim.new(0,10))aG(dL,ak(dL))al(dL,14,14,12,12)local dM={Record=dJ,Frame=dL}dM.Title=am({Size=UDim2.new(1,-110,0,18),RichText=true,TextSize=14,FontFace=D.Bold,Parent=dL})local dN=ai('Frame',{AnchorPoint=Vector2.new(1,0),Position=UDim2.fromScale(1,0),Size=UDim2.fromOffset(0,18),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,Parent=dL})local dO=cN(dN,6)dO.HorizontalAlignment=Enum.HorizontalAlignment.Right dM.Star=am({Size=UDim2.fromOffset(14,18),Text='\u{2605}',TextSize=13,TextColor3=z.Accent,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,LayoutOrder=1,Parent=dN})dM.Badge=am({Size=UDim2.fromOffset(0,17),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=0.85,TextSize=10,FontFace=D.Bold,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,LayoutOrder=2,Parent=dN})aj(dM.Badge,UDim.new(0,5))al(dM.Badge,6,6)dM.Meta=am({Position=UDim2.fromOffset(0,20),Size=UDim2.new(1,0,0,16),TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,Parent=dL})dM.Desc=am({Position=UDim2.fromOffset(0,41),RichText=true,Size=UDim2.new(1,0,0,30),TextSize=12,FontFace=D.Regular,TextWrapped=true,TextYAlignment=Enum.TextYAlignment.Top,Parent=dL})local dP=ai('Frame',{AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.new(1,0,0,26),BackgroundTransparency=1,Parent=dL})dM.TagRow=ai('Frame',{Size=UDim2.new(1,-190,1,0),BackgroundTransparency=1,ClipsDescendants=true,Parent=dP})cN(dM.TagRow,4)local dQ,dR=bF(dP,'Install',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,0,0.5,0),Size=UDim2.fromOffset(76,26)},function()dF(dJ)end)cJ(dQ,dR)dM.InstallText=dR local dS=ai('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-86,0.5,0),Size=UDim2.fromOffset(0,20),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,Parent=dP})cN(dS,4)local function dT(dU,dV)local dW,dX=aB(dS,dU,z.Muted,UDim2.new())dW.Size=UDim2.fromOffset(12,12)dW.LayoutOrder=dV local dY=am({Size=UDim2.fromOffset(0,20),AutomaticSize=Enum.AutomaticSize.X,TextSize=12,TextColor3=z.Muted,TextTruncate=Enum.TextTruncate.None,LayoutOrder=dV+1,Parent=dS})return dY,dX end dM.Likes,dM.Heart=dT('heart',1)ai('Frame',{Size=UDim2.fromOffset(4,1),BackgroundTransparency=1,LayoutOrder=3,Parent=dS})dM.Installs=dT('download',4)local dU=ay(dL,function()return dl end)dL.MouseButton1Click:Connect(function()if dU()then if cm.Search~=''then db(cm.Search)end dE(dJ)end end)ch[dJ.Id]=dM dH(dM)return dM end local function dJ()for dK,dL in pairs(ch)do dL.Frame:Destroy()end ch={}for dK,dL in ipairs(cf)do dI(dL,dK)end end local function dK()local dL=cm.Filter=='Favorites'and ct or cu local dM=string.lower(cm.Search)local dN={}for dO,dP in pairs(dL)do local dQ=cm.Filter=='Favorites'and dP or(type(dP)=='table'and dP.Record)if type(dQ)=='table'then dQ=table.clone(dQ)dQ.Id=dO local dR=cD(dQ)local dS=dM==''or string.find(string.lower(dR.Name),dM,1,true)or string.find(string.lower(dR.Description),dM,1,true)if dS and cm.Tag then dS=table.find(dR.Tags,cm.Tag)~=nil end if dS then table.insert(dN,dR)end end end table.sort(dN,function(dO,dP)if cm.Sort=='New'then return(dO.Updated or 0)>(dP.Updated or 0)elseif cm.Sort=='Installs'then return dO.Installs>dP.Installs end return dO.Likes>dP.Likes end)return dN end local function dL()if cm.Filter=='Favorites'then return[[No favorites yet. Open a config and press Favorite to keep it here.]]elseif cm.Filter=='Installed'then return'Nothing installed from the cloud yet'elseif cm.Filter=='Mine'then return"You haven't published anything yet"elseif cm.Search~=''or cm.Tag then return'No configs match your search'end return tostring(bZ.EmptyText or'No configs shared yet. Be the first!')end function c7(dM)ck+=1 local dN=ck if cm.Filter=='Favorites'or cm.Filter=='Installed'then du(false)dC()cf=dK()ci=false dJ()dy.Visible=false dD(#cf==0 and'empty'or nil,dL())return end if type(bZ.OnFetch)~='function'then dJ()dD(#cf==0 and'empty'or nil,dL())return end if dM then if not ci then return end cj+=1 else cj=1 cf={}dJ()dl.CanvasPosition=Vector2.zero end du(true)dC()dB(dM and 2 or 4)dy.Visible=false dD(nil)local dO={Search=cm.Search,Sort=cm.Sort,Filter=cm.Filter,Tag=cm.Tag,Page=cj,PageSize=ca,Folder=b_.ConfigFolder,UserId=j.UserId}task.spawn(function()local dP,dQ,dR=aK(function()return bZ.OnFetch(dO)end)if dN~=ck then return end du(false)dC()if not dP or type(dQ)~='table'then if dM then cj-=1 end if not dP then warn('[AirFlow] cloud OnFetch error: '..tostring(dQ))end ci=dM and ci or false dy.Visible=false dD('error',not dP and'Could not load configs'or tostring(dR or'Could not load configs'))return end ci=dR==true local dS={}for dT,dU in ipairs(cf)do dS[dU]=true end for dT,dU in ipairs(dQ)do local dV=cD(dU)if dV and not dS[dV]then dS[dV]=true table.insert(cf,dV)dI(dV,#cf)end end dy.Visible=ci dD(#cf==0 and'empty'or nil,dL())end)end dl:GetPropertyChangedSignal('CanvasPosition'):Connect(function()if not ci or cl then return end local dM=b_.Scale.Scale local dN=dl.AbsoluteCanvasSize.Y/dM-dl.AbsoluteWindowSize.Y/dM-dl.CanvasPosition.Y if dN<160 then c7(true)end end)local dM,dN={},{}local function dO(dP)for dQ,dR in pairs(dM)do dR.Set(cm.Filter==dQ,dP)end for dQ,dR in pairs(dN)do dR.Set(cm.Tag==dQ,dP)end dh.Text=b6[cm.Sort]end for dP,dQ in ipairs(b7)do if not(dQ=='Mine'and bZ.MineFilter==false)then dM[dQ]=cL(di,dQ,dP,function()if cm.Filter~=dQ then cm.Filter=dQ dO()c7(false)end end)end end if#cb>0 then ai('Frame',{Size=UDim2.fromOffset(1,16),BackgroundColor3=z.Stroke,BorderSizePixel=0,LayoutOrder=10,Parent=di})end for dP,dQ in ipairs(cb)do dQ=tostring(dQ)dN[dQ]=cL(di,dQ,10+dP,function()cm.Tag=cm.Tag~=dQ and dQ or nil dO()c7(false)end)end df.MouseButton1Click:Connect(function()local dP=table.find(b5,cm.Sort)or 1 cm.Sort=b5[dP%#b5+1]cv('CloudSort',cm.Sort)dO()c7(false)end)function dq()c8+=1 c5.Text=''cm.Search,cm.Tag,cm.Filter='',nil,'All'dO()c7(false)end dp.MouseButton1Click:Connect(dq)c5:GetPropertyChangedSignal('Text'):Connect(function()c6.Visible=c5.Text~=''dc(c5:IsFocused())c8+=1 local dP=c8 local dQ=bM(c5.Text)if dQ~=cm.Search then ds(true)end task.delay(0.35,function()dQ=bM(c5.Text)if dP==c8 and dQ~=cm.Search then cm.Search=dQ c7(false)end end)end)c5.Focused:Connect(function()ah(c2,{Color=z.Accent},0.15)ah(c4,{ImageColor3=z.Accent},0.15)dc(true)end)c5.FocusLost:Connect(function(dP)ah(c2,{Color=z.Stroke},0.2)ah(c4,{ImageColor3=z.Muted},0.2)db(c5.Text)task.delay(0.15,function()if not c5:IsFocused()then dc(false)end end)if dP then c8+=1 local dQ=bM(c5.Text)if dQ~=cm.Search then cm.Search=dQ c7(false)end end end)c6.MouseButton1Click:Connect(function()c8+=1 c5.Text=''if cm.Search~=''then cm.Search=''c7(false)end end)b_:_listen('Began',function(dP,dQ)if dQ or dP.KeyCode~=Enum.KeyCode.Slash then return end if b_.Open and b_.CurrentTab==b0 and co==cn.Browse and not b:GetFocusedTextBox()then task.defer(function()c5:CaptureFocus()c5.Text=c5.Text:gsub('/$','')end)end end,ce)c_.MouseButton1Click:Connect(function()ce:Refresh()end)local function dP(dQ,dR,dS)if dQ.Code then dR(dQ.Code)return end local function dT(dU)if dS then dS(dU)else cw(false,'Could not load config',dU)end end if type(bZ.OnFetchCode)~='function'then dT('This config has no code')return end task.spawn(function()local dU,dV,dW=aK(function()return bZ.OnFetchCode(cE(dQ))end)if dU and type(dV)=='string'and dV~=''then dQ.Code=dV dQ.Count=dQ.Count or cy(dV)dR(dV)else dT(tostring(dW or(not dU and'the request failed')or'no code came back'))end end)end function dF(dQ)if dQ._busy then return end dQ._busy=true dP(dQ,function(dR)dQ._busy=nil local dS,dT=b_:DecodeConfig(dR)if not dS then cw(false,'Install failed','The config code is invalid')return end local dU=0 for dV in pairs(dS)do dU+=1 end local dV=cu[dQ.Id]local dW=nil if ba()then dW=type(dV)=='table'and type(dV.Name)=='string'and b_:ConfigExists(dV.Name)and dV.Name or cS(dQ.Name)end local dX=dT.Folder and dT.Folder~=b_.ConfigFolder local function dY(dZ)local d_=dZ and dW or nil local d0,d1=b_:ImportConfig(dR,d_,true)if not d0 then cw(false,'Install failed',tostring(d1))return end cu[dQ.Id]={Updated=dQ.Updated or os.time(),Name=d_,At=os.time(),Record=cF(dQ)}cv('CloudInstalled',cu)dQ.Installs+=1 dG(dQ)cw(true,'Config installed',d_ and('Saved as '..d_)or'Applied to your current settings')if bZ.OnInstall then task.spawn(aJ,bZ.OnInstall,cE(dQ),d_)end end local dZ=('%s by %s changes %d setting%s.'):format(dQ.Name,dQ.Author,dU,dU==1 and''or's')if dX then dZ..=(' It was made for %s, so only matching settings apply.'):format(dT.Folder)end if dW then dZ..=(" Install also saves it as %s; Apply only doesn't."):format(dW)end local d_={{Title='Cancel'}}table.insert(d_,{Title='Apply only',Variant=not dW and'Primary'or nil,Callback=function()dY(false)end})if dW then table.insert(d_,{Title='Install',Variant='Primary',Callback=function()dY(true)end})end b_:Dialog({Title=cG(dQ)=='Update'and'Update config'or'Install config',Content=dZ,Icon=dX and'triangle-alert'or'download',Buttons=d_})end,function(dR)dQ._busy=nil cw(false,'Could not load config',dR)end)end local function dQ(dR)if type(bZ.OnLike)~='function'or dR._liking then return end local dS=not dR.Liked dR.Liked=dS dR.Likes=math.max(dR.Likes+(dS and 1 or-1),0)dR._liking=true dG(dR)task.spawn(function()local dT,dU,dV=aK(function()return bZ.OnLike(cE(dR),dS)end)dR._liking=nil if not dT or dU==false then dR.Liked=not dS dR.Likes=math.max(dR.Likes+(dS and-1 or 1),0)dG(dR)cw(false,'Like not saved',tostring(dV or'Try again in a moment'))end end)end local function dR(dS)local dT=ct[dS.Id]==nil ct[dS.Id]=dT and cF(dS)or nil cv('CloudFavorites',ct)dG(dS)b_:Notify({Title=dT and'Added to favorites'or'Removed from favorites',Content=dS.Name,Icon='star',Duration=2})end local function dS(dT)local dU=table.find(cf,dT)if dU then table.remove(cf,dU)end cg[dT.Id]=nil local dV=ch[dT.Id]if dV then dV.Frame:Destroy()ch[dT.Id]=nil end if#cf==0 and not cl then dD('empty',dL())end end local function dT(dU)b_:Confirm({Title='Delete config',Content=([[Remove %s from the cloud? People who installed it keep their copy.]]):format(dU.Name),Icon='trash-2',ConfirmText='Delete',Callback=function()task.spawn(function()local dV,dW,dX=aK(function()return bZ.OnDelete(cE(dU))end)if not dV or dW==false then cw(false,'Delete failed',tostring(dX or'Try again in a moment'))return end ct[dU.Id]=nil cv('CloudFavorites',ct)dS(dU)cV(cn.Browse)cw(true,'Config deleted',dU.Name)end)end})end local function dU(dV)local dW=type(bZ.ReportReasons)=='table'and bZ.ReportReasons or{'Broken','Spam','Inappropriate'}local dX={{Title='Cancel'}}for dY,dZ in ipairs(dW)do table.insert(dX,{Title=tostring(dZ),Callback=function()task.spawn(function()local d_,d0=aK(function()return bZ.OnReport(cE(dV),tostring(dZ))end)local d1=d_ and d0~=false cw(d1,d1 and'Report sent'or'Report failed',d1 and'Thanks for letting us know'or'Try again in a moment')end)end})end b_:Dialog({Title='Report config',Content=("What's wrong with %s?"):format(dV.Name),Icon='flag',Buttons=dX})end local dV=cQ(cn.Detail)al(dV,1,8,1,16)cO(dV,10)local function dW(dX)local dY=type(dX)=='table'and dX.Value or nil if dY==nil then return'None'elseif type(dY)=='boolean'then return dY and'On'or'Off'elseif type(dY)=='number'then return(('%.2f'):format(dY):gsub('%.?0+$',''))elseif type(dY)=='table'then if type(dY.Hex)=='string'then return'#'..string.upper(dY.Hex)elseif type(dY.Colors)=='table'then local dZ=type(dY.Name)=='string'and dY.Name or'Custom'if type(dY.Background)=='string'and dY.Background~=''then dZ..=', image'end return dZ end local dZ={}for d_,d0 in ipairs(dY)do dZ[d_]=tostring(d0)end return#dZ>0 and table.concat(dZ,', ')or'None'end return tostring(dY)end local function dX(dY)local dZ,d_=pcall(e.JSONEncode,e,type(dY)=='table'and dY.Value or nil)return dZ and d_ or tostring(dY)end local function dY()local dZ=cq if not dZ or not cp.Meta then return end cp.Title.Text=dZ.Name local d_={'by '..dZ.Author}local d0=cA(dZ.Updated)if d0 then table.insert(d_,'updated '..d0)end if cH(dZ)then table.insert(d_,'made for '..dZ.Folder)end cp.Meta.Text=table.concat(d_,'  \u{b7}  ')cp.Stats.Text=('%s like%s  \u{b7}  %s install%s'):format(cz(dZ.Likes),dZ.Likes==1 and''or's',cz(dZ.Installs),dZ.Installs==1 and''or's')if cp.BuiltFor~=dZ or cp.BuiltMine~=dZ.Mine then cp.BuiltFor,cp.BuiltMine=dZ,dZ.Mine local d1=cp.Actions cK(d1)local d2=0 local function d3(d4,d5,d6)d2+=1 local d7,d8=bF(d1,d4,{Size=UDim2.new(0,0,0,30),AutomaticSize=Enum.AutomaticSize.X,LayoutOrder=d2},d6)d8.TextSize=13 if d5=='Primary'then cJ(d7,d8)elseif d5=='Danger'then ah(d8,{TextColor3=z.Error},0)end return d8 end cp.InstallLabel=d3('Install','Primary',function()dF(dZ)end)if type(bZ.OnLike)=='function'then cp.LikeLabel=d3('Like',nil,function()dQ(dZ)end)end cp.FavoriteLabel=d3('Favorite',nil,function()dR(dZ)end)d3('Copy code',nil,function()dP(dZ,function(d4)b_:CopyToClipboard(d4,'Config code')end)end)if dZ.Mine then if type(bZ.OnUpdate)=='function'then d3('Edit',nil,function()ce:OpenPublish(dZ)end)end if type(bZ.OnDelete)=='function'then d3('Delete','Danger',function()dT(dZ)end)end elseif type(bZ.OnReport)=='function'then d3('Report','Danger',function()dU(dZ)end)end end local d1=cG(dZ)cp.InstallLabel.Text=d1=='Update'and'Update'or(d1=='Installed'and'Reinstall'or'Install')if cp.LikeLabel then cp.LikeLabel.Text=(dZ.Liked and'Liked'or'Like')..'  \u{b7}  '..cz(dZ.Likes)end cp.FavoriteLabel.Text=ct[dZ.Id]and'Favorited'or'Favorite'end local function dZ(d_,d0)local function d1(d2)if cr==d0 then cp.Summary.Text=d2 end end dP(d_,function(d2)if cr~=d0 then return end local d3=b_:DecodeConfig(d2)if not d3 then d1('The config code is invalid')return end local d4=bh(b_)local d5={}local d6=0 for d7,d8 in pairs(d3)do local d9=k.Flags[d7]local ea=d9~=nil local eb=ea and dX(d8)~=dX(d4[d7])if eb then d6+=1 end table.insert(d5,{Name=d9 and d9._searchName~=''and d9._searchName or d7,Value=dW(d8),Known=ea,Changed=eb,Rank=eb and 0 or(ea and 1 or 2)})end table.sort(d5,function(d7,d8)if d7.Rank~=d8.Rank then return d7.Rank<d8.Rank end return string.lower(d7.Name)<string.lower(d8.Name)end)d_.Count=#d5 cp.Summary.Text=d6==0 and('%d settings, all the same as yours'):format(#d5)or('%d settings, %d different from yours'):format(#d5,d6)cK(cp.Rows)for d7,d8 in ipairs(d5)do if d7>150 then cP(cp.Rows,('and %d more'):format(#d5-150),12,z.Muted,d7)break end local d9=ai('Frame',{Size=UDim2.new(1,0,0,30),BackgroundColor3=z.Surface2,BackgroundTransparency=d8.Changed and 0 or 0.5,BorderSizePixel=0,LayoutOrder=d7,Parent=cp.Rows})aj(d9,UDim.new(0,7))if d8.Changed then local ea=ai('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,10,0.5,0),Size=UDim2.fromOffset(6,6),BackgroundColor3=z.Accent,BorderSizePixel=0,Parent=d9})aj(ea,UDim.new(1,0))end am({Position=UDim2.fromOffset(24,0),Size=UDim2.new(0.55,-24,1,0),Text=d8.Known and d8.Name or(d8.Name..'  (not in this script)'),TextSize=12,TextColor3=d8.Known and z.Text or z.Muted,Parent=d9})am({AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,-10,0,0),Size=UDim2.new(0.45,-10,1,0),Text=d8.Value,TextSize=12,FontFace=D.Regular,TextColor3=d8.Changed and z.Accent or z.Muted,TextXAlignment=Enum.TextXAlignment.Right,Parent=d9})end if ch[d_.Id]then dH(ch[d_.Id])end end,d1)end function dE(d_)cq=d_ cr+=1 local d0=cr cK(dV)cp={}dV.CanvasPosition=Vector2.zero bF(dV,'Back',{Size=UDim2.new(0,0,0,28),AutomaticSize=Enum.AutomaticSize.X,LayoutOrder=1},function()cV(cn.Browse)end)cp.Title=cP(dV,d_.Name,20,z.Text,2,D.Bold)cp.Meta=cP(dV,'',12,z.Muted,3)if d_.Description~=''then cP(dV,d_.Description,13,z.Text,4)end if#d_.Tags>0 then local d1=ai('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=5,Parent=dV})cN(d1,4,true)for d2,d3 in ipairs(d_.Tags)do cM(d1,d3,d2)end end cp.Stats=cP(dV,'',12,z.Muted,6)cp.Actions=ai('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=7,Parent=dV})cN(cp.Actions,6,true)ai('Frame',{Size=UDim2.new(1,0,0,1),BackgroundColor3=z.Stroke,BorderSizePixel=0,LayoutOrder=8,Parent=dV})cP(dV,'Settings',14,z.Text,9,D.Bold)cp.Summary=cP(dV,'Loading settings...',12,z.Muted,10)cp.Rows=ai('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=11,Parent=dV})cO(cp.Rows,4)dY()cV(cn.Detail)dZ(d_,d0)end function dG(d_)local d0=ch[d_.Id]if d0 then dH(d0)end if cq==d_ and co==cn.Detail then dY()end end local d_={Mode='Publish',Record=nil,Source=false,Tags={},Busy=false}local d0=cQ(cn.Publish)al(d0,1,8,1,16)cO(d0,8)bF(d0,'Back',{Size=UDim2.new(0,0,0,28),AutomaticSize=Enum.AutomaticSize.X,LayoutOrder=1},function()cV(d_.Mode=='Edit'and d_.Record and cn.Detail or cn.Browse)end)local d1=cP(d0,'Publish a config',20,z.Text,2,D.Bold)cP(d0,'Name',12,z.Muted,3)local d2=cR(d0,4,'What is it for?',b2,b8)cP(d0,'Description',12,z.Muted,5)local d3=cR(d0,6,'What does it do, and how should people use it?',90,b9)local d4=cP(d0,'Tags',12,z.Muted,7)local d5=ai('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=8,Parent=d0})cN(d5,6,true)d4.Visible=#cb>0 and cc>0 d5.Visible=d4.Visible cP(d0,'Settings to share',12,z.Muted,9)local d6=ai('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=10,Parent=d0})cN(d6,6,true)local d7=cP(d0,'',12,z.Muted,11)local d8=cP(d0,'',12,z.Muted,12)local d9=cP(d0,'',12,z.Error,13)d9.Visible=false local ea=ai('Frame',{Size=UDim2.new(1,0,0,32),BackgroundTransparency=1,LayoutOrder=14,Parent=d0})cN(ea,6)local eb,ec=bF(ea,'Publish',{Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,LayoutOrder=1},function()ce:_submit()end)cJ(eb,ec)bF(ea,'Cancel',{Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,LayoutOrder=2},function()cV(d_.Mode=='Edit'and d_.Record and cn.Detail or cn.Browse)end)local ed={}local function ee()for ef,eg in pairs(ed)do eg.Set(table.find(d_.Tags,ef)~=nil)end d4.Text=cc>0 and('Tags  (%d/%d)'):format(#d_.Tags,cc)or'Tags'end for ef,eg in ipairs(cb)do eg=tostring(eg)ed[eg]=cL(d5,eg,ef,function()local eh=table.find(d_.Tags,eg)if eh then table.remove(d_.Tags,eh)elseif#d_.Tags<cc then table.insert(d_.Tags,eg)else cw(false,'Too many tags',('Pick up to %d'):format(cc))end ee()end)end local function ef(eg)if d_.Source=='Keep'then return nil,d_.Record and d_.Record.Count elseif d_.Source then local eh,ei=b_:ExportConfig(d_.Source)if not eh then return nil,nil,ei end return eh,cy(eh)end local eh,ei=pcall(bj,b_,eg~=''and eg or'Cloud config',bh(b_))if not eh then return nil,nil,'could not encode your settings'end return ei,cy(ei)end local eg={}local function eh()for ei,ej in pairs(eg)do ej.Set(ei==(d_.Source or'*current'))end local ei,ej,ek=ef(bM(d2.Text))if ek then d7.Text=tostring(ek)elseif d_.Source=='Keep'then d7.Text='Keeps the settings already published'..(ej and(' ('..ej..')')or'')else d7.Text=('%d setting%s from %s'):format(ej or 0,ej==1 and''or's',d_.Source or'your current settings')end end local function ei()cK(d6)eg={}local ej=0 local function ek(el,em)ej+=1 eg[el]=cL(d6,em,ej,function()d_.Source=el~='*current'and el or false eh()end)end if d_.Mode=='Edit'then ek('Keep','Keep published settings')end ek('*current','Current settings')for el,em in ipairs(b_:ListConfigs())do ek(em,em)end eh()end local function ej(ek)d9.Text=tostring(ek)d9.Visible=true end function ce:OpenPublish(ek)local el=type(ek)=='table'and ek.Id and cg[ek.Id]or nil if el then d_.Mode,d_.Record='Edit',el d_.Source='Keep'd_.Tags=table.clone(el.Tags)d2.Text=el.Name d3.Text=el.Description elseif d_.Mode=='Edit'then d_.Mode,d_.Record,d_.Source,d_.Tags='Publish',nil,false,{}d2.Text=''d3.Text=''end d1.Text=el and'Edit config'or'Publish a config'ec.Text=el and'Save changes'or'Publish'd9.Visible=false local em=cx()d8.Text=em and('Your name is hidden, so you publish as '..cd)or('You publish as '..j.DisplayName)ee()ei()d0.CanvasPosition=Vector2.zero cV(cn.Publish)end d2:GetPropertyChangedSignal('Text'):Connect(function()d9.Visible=false end)function ce:_submit()if d_.Busy then return end local ek=bM(d2.Text)if ek==''then ej('Give your config a name')return end local el,em,en=ef(ek)if en then ej(en)return end if d_.Source~='Keep'and(em or 0)==0 then ej('There are no settings to share')return end local eo=d_.Mode=='Edit'and d_.Record or nil local ep=eo and bZ.OnUpdate or bZ.OnPublish if type(ep)~='function'then ej(eo and"Editing isn't available"or"Publishing isn't available")return end local eq=cx()local er={Name=ek,Description=bM(d3.Text),Tags=table.clone(d_.Tags),Code=el,Count=em,Folder=b_.ConfigFolder,Author=eq and cd or j.DisplayName,AuthorId=not eq and j.UserId or nil,OwnerId=j.UserId,Streamer=eq}d_.Busy=true ec.Text=eo and'Saving...'or'Publishing...'d9.Visible=false task.spawn(function()local es,et,eu=aK(function()if eo then return ep(cE(eo),er)end return ep(er)end)d_.Busy=false ec.Text=eo and'Save changes'or'Publish'if not es or et==false then if not es then warn('[AirFlow] cloud publish error: '..tostring(et))end ej(es and eu and tostring(eu)or'Something went wrong, try again')return end local ev=table.clone(er)ev.Code=el or(eo and eo.Code)ev.Updated=os.time()if type(et)=='table'then for ew,ex in pairs(et)do ev[ew]=ex end end if eo then ev.Id=eo.Id cD(ev)if ct[eo.Id]then ct[eo.Id]=cF(eo)cv('CloudFavorites',ct)end dG(eo)cw(true,'Config updated',ek)dE(eo)else d2.Text=''d3.Text=''d_.Tags={}d_.Source=false if type(et)=='table'then ev.Mine=true local ew=cD(ev)if cm.Filter=='All'or cm.Filter=='Mine'then table.insert(cf,1,ew)dJ()dD(nil)end cw(true,'Config published',ek)dE(ew)else cw(true,'Config published',ek)cV(cn.Browse)c7(false)end end end)end function ce:Refresh()c7(false)end function ce:LoadMore()if not cl then c7(true)end end function ce:SetConfigs(ek,el)ck+=1 du(false)dC()cf={}for em,en in ipairs(type(ek)=='table'and ek or{})do local eo=cD(en)if eo then table.insert(cf,eo)end end ci=el==true dJ()dy.Visible=ci dD(#cf==0 and'empty'or nil,dL())end function ce:AddConfigs(ek,el)ck+=1 du(false)dC()for em,en in ipairs(type(ek)=='table'and ek or{})do local eo=cD(en)if eo and not table.find(cf,eo)then table.insert(cf,eo)dI(eo,#cf)end end ci=el==true dy.Visible=ci dD(#cf==0 and'empty'or nil,dL())end function ce:UpdateConfig(ek,el)local em=cg[tostring(ek)]if em and type(el)=='table'then local en=table.clone(el)en.Id=em.Id cD(en)dG(em)end end function ce:RemoveConfig(ek)local el=cg[tostring(ek)]if el then dS(el)if cq==el and co==cn.Detail then cV(cn.Browse)end end end function ce:SetLoading(ek)ck+=1 du(ek==true)dC()if cl then dB(4)dD(nil)end end function ce:SetError(ek)ck+=1 du(false)dC()dD(ek and'error'or nil,tostring(ek or''))end function ce:Open(ek)local el=cg[tostring(ek)]if el then b_:SelectTab(b0)dE(el)end end function ce:Back()cV(cn.Browse)end function ce:GetQuery()return table.clone(cm)end function ce:GetFavorites()local ek={}for el,em in pairs(ct)do local en=table.clone(em)en.Id=el table.insert(ek,en)end return ek end function ce:GetInstalled()local ek={}for el,em in pairs(cu)do table.insert(ek,{Id=el,Name=em.Name,Updated=em.Updated,Record=em.Record})end return ek end dO(true)cV(cn.Browse)local ek=false local function el()if not ek and b0._page.Visible then ek=true c7(false)end end b0._page:GetPropertyChangedSignal('Visible'):Connect(el)if type(bZ.OnFetch)~='function'then ek=true dD('empty',dL())else task.defer(el)end return ce end a2.CreateCloudConfigs=a2.CloudConfigs a2.CloudConfig=a2.CloudConfigs a2.CreateCloudConfig=a2.CloudConfigs function aS:SetBadge()end function aS:GetBadge()return nil end function a2:Dialog(bZ)bZ=l(bZ,{Text='Content',Message='Content'})if self._dialog then self._dialog.Close()end local b_=300 local b0=18 local b1=ai('TextButton',{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=40,Parent=self.Body})local b2=ai('Frame',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.new(0.5,0,0.5,10),Size=UDim2.fromOffset(b_,120),BackgroundColor3=z.Background,BackgroundTransparency=1,BorderSizePixel=0,ZIndex=41,Parent=b1})aj(b2,UDim.new(0,10))local b3=ak(b2,z.Stroke,1)local b5=ai('UIScale',{Scale=0.94,Parent=b2})local b6={}local b7=0 if bZ.Icon then local b8,b9=aB(b2,bZ.Icon,z.Accent,UDim2.new(0,b0,0,b0+9))b9.ImageTransparency=1 b8.ZIndex=42 b9.ZIndex=42 table.insert(b6,{b9,'ImageTransparency',0})b7=24 end local b8=am({Position=UDim2.fromOffset(b0+b7,b0),Size=UDim2.new(1,-(b0*2+b7),0,18),Text=bZ.Title or'Are you sure?',TextSize=15,TextTransparency=1,ZIndex=42,Parent=b2})table.insert(b6,{b8,'TextTransparency',0})local b9=0 if bZ.Content then local ca=am({Position=UDim2.fromOffset(b0,b0+24),Size=UDim2.new(1,-b0*2,0,0),AutomaticSize=Enum.AutomaticSize.Y,Text=bZ.Content,TextSize=13,FontFace=D.Regular,TextColor3=z.Muted,TextWrapped=true,TextTransparency=1,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,ZIndex=42,Parent=b2})table.insert(b6,{ca,'TextTransparency',0})b9=math.max(ca.TextBounds.Y,16)+6 ca:GetPropertyChangedSignal('TextBounds'):Connect(function()local cb=math.max(ca.TextBounds.Y,16)+6 if cb~=b9 then b9=cb b2.Size=UDim2.fromOffset(b_,b0+24+b9+12+34+b0)local cc=b2:FindFirstChild('ButtonRow')if cc then cc.Position=UDim2.fromOffset(b0,b0+24+b9+12)end end end)end local ca=ai('Frame',{Name='ButtonRow',Position=UDim2.fromOffset(b0,b0+24+b9+12),Size=UDim2.new(1,-b0*2,0,34),BackgroundTransparency=1,ZIndex=42,Parent=b2})ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8),Parent=ca})b2.Size=UDim2.fromOffset(b_,b0+24+b9+12+34+b0)local cb={}local cc=false function cb.Close()if cc then return end cc=true if self._dialog==cb then self._dialog=nil end ah(b1,{BackgroundTransparency=1},0.18)ah(b2,{BackgroundTransparency=1,Position=UDim2.new(0.5,0,0.5,8)},0.18,Enum.EasingStyle.Quint)ah(b5,{Scale=0.96},0.18,Enum.EasingStyle.Quint)ah(b3,{Transparency=1},0.12)for cd,ce in ipairs(b6)do ah(ce[1],{[ce[2] ]=1},0.12)end task.delay(0.2,function()b1:Destroy()end)end for cd,ce in ipairs(bZ.Buttons or{})do local cf=ce.Variant=='Primary'local cg=ai('TextButton',{Size=UDim2.fromOffset(0,34),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=cf and z.Accent or z.Surface2,BackgroundTransparency=1,BorderSizePixel=0,Text='',AutoButtonColor=false,ClipsDescendants=true,LayoutOrder=cd,ZIndex=43,Parent=ca})aj(cg,UDim.new(0,7))local ch=ak(cg,cf and z.Accent or z.Stroke,1)al(cg,14,14)local ci=am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=ce.Title or ce.Name or'OK',TextSize=13,TextColor3=cf and z.AccentDark or z.Text,TextXAlignment=Enum.TextXAlignment.Center,TextTransparency=1,ZIndex=44,Parent=cg})local cj=cf and 0.12 or 0 local ck=cf and 0.4 or 0 table.insert(b6,{cg,'BackgroundTransparency',cj})table.insert(b6,{ch,'Transparency',ck})table.insert(b6,{ci,'TextTransparency',0})cg.MouseEnter:Connect(function()if cc then return end if cf then ah(cg,{BackgroundTransparency=0},0.12)ah(ch,{Transparency=0},0.12)else ah(ch,{Color=z.StrokeHover},0.12)end end)cg.MouseLeave:Connect(function()if cc then return end if cf then ah(cg,{BackgroundTransparency=cj},0.2)ah(ch,{Transparency=ck},0.2)else ah(ch,{Color=z.Stroke},0.2)end end)cg.MouseButton1Click:Connect(function()cb.Close()aJ(ce.Callback)end)end if bZ.CloseOnBackdrop~=false then b1.MouseButton1Click:Connect(function()cb.Close()aJ(bZ.OnCancel)end)end self._dialog=cb ah(b1,{BackgroundTransparency=0.45},0.25)ah(b2,{BackgroundTransparency=0,Position=UDim2.fromScale(0.5,0.5)},0.3,Enum.EasingStyle.Quint)ah(b3,{Transparency=0},0.25)ah(b5,{Scale=1},0.4,Enum.EasingStyle.Back)for cd,ce in ipairs(b6)do ah(ce[1],{[ce[2] ]=ce[3]},0.25)end return cb end function a2:Confirm(bZ)bZ=l(bZ,{Text='Content',Message='Content'})return self:Dialog({Title=bZ.Title or'Are you sure?',Content=bZ.Content,Icon=bZ.Icon,OnCancel=bZ.OnCancel,Buttons={{Title=bZ.CancelText or'Cancel',Callback=bZ.OnCancel},{Title=bZ.ConfirmText or'Confirm',Variant='Primary',Callback=bZ.Callback}}})end function a2:_listen(bZ,b_,b0)local b1=self._inputListeners[bZ]table.insert(b1,b_)local function b2()for b3,b5 in ipairs(b1)do if b5==b_ then table.remove(b1,b3)break end end end if b0 then b0._listeners=b0._listeners or{}table.insert(b0._listeners,b2)end return b2 end function a2:_indicatorY(bZ)local b_=self._tabStack return(bZ._button.AbsolutePosition.Y-b_.AbsolutePosition.Y)/self.Scale.Scale+b_.Position.Y.Offset end function a2:_placeIndicator(bZ)local b_=self.Indicator local b0=self:_indicatorY(bZ)if not b_.Visible then b_.Visible=true b_.Position=UDim2.fromOffset(8,b0)b_.BackgroundTransparency=1 ah(b_,{BackgroundTransparency=0.35},0.3)end ah(b_,{Position=UDim2.fromOffset(8,b0)},0.45,Enum.EasingStyle.Quint)end function a2:_overflowHint(bZ,b_,b0,b1,b2)local b3=ai('Frame',{AnchorPoint=b_.AnchorPoint,Position=b_.Position,Size=b_.Size,BackgroundTransparency=1,ZIndex=3,Parent=bZ})local function b5()b3.Position=b_.Position b3.Size=b_.Size b3.Visible=b_.Visible end for b6,b7 in ipairs({'Position','Size','Visible'})do b_:GetPropertyChangedSignal(b7):Connect(b5)end local function b6(b7)return b1 and b7.Y or b7.X end local function b7()return self.Scale and self.Scale.Scale or 1 end local function b8(b9)local ca=b6(b_.AbsoluteWindowSize)/b7()local cb=math.max(b6(b_.AbsoluteCanvasSize)/b7()-ca,0)local cc=math.clamp(b6(b_.CanvasPosition)+b9*ca*0.75,0,cb)ah(b_,{CanvasPosition=b1 and Vector2.new(0,cc)or Vector2.new(cc,0)},0.35,Enum.EasingStyle.Quint)end local b9={}for ca,cb in ipairs({-1,1})do local cc=cb>0 local cd=ai('Frame',{AnchorPoint=b1 and Vector2.new(0,cc and 1 or 0)or Vector2.new(cc and 1 or 0,0),Position=b1 and UDim2.fromScale(0,cc and 1 or 0)or UDim2.fromScale(cc and 1 or 0,0),Size=b1 and UDim2.new(1,0,0,34)or UDim2.new(0,48,1,0),BackgroundColor3=b2,BackgroundTransparency=1,BorderSizePixel=0,Visible=false,Parent=b3})ai('UIGradient',{Rotation=b1 and(cc and 270 or 90)or(cc and 180 or 0),Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.4,0.2),NumberSequenceKeypoint.new(1,1)}),Parent=cd})local ce=b1 and UDim2.new(0.5,0,cc and 1 or 0,cc and-5 or 5)or UDim2.new(cc and 1 or 0,cc and-2 or 2,0.5,0)local cf=ai('TextButton',{AnchorPoint=b1 and Vector2.new(0.5,cc and 1 or 0)or Vector2.new(cc and 1 or 0,0.5),Position=ce,Size=UDim2.fromOffset(0,20),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=z.Surface3,BackgroundTransparency=1,BorderSizePixel=0,Text='',AutoButtonColor=false,Visible=false,ZIndex=2,Parent=b3})aj(cf,UDim.new(1,0))local cg=ak(cf,z.Stroke,1)al(cf,7,7)ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,3),Parent=cf})local ch=ai('ImageLabel',{Size=UDim2.fromOffset(12,12),BackgroundTransparency=1,ImageColor3=z.Accent,ImageTransparency=1,ScaleType=Enum.ScaleType.Fit,LayoutOrder=1,ZIndex=2,Parent=cf})aq(ch,b1 and(cc and'chevron-down'or'chevron-up')or(cc and'chevron-right'or'chevron-left'))local ci='ImageTransparency'if ch.Image==''then ch:Destroy()ch=am({Size=UDim2.fromOffset(10,20),Text='\u{203a}',TextSize=16,TextColor3=z.Accent,TextTransparency=1,TextXAlignment=Enum.TextXAlignment.Center,TextTruncate=Enum.TextTruncate.None,Rotation=b1 and(cc and 90 or-90)or(cc and 0 or 180),LayoutOrder=1,ZIndex=2,Parent=cf})ci='TextTransparency'end local cj=am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text='',TextSize=11,TextColor3=z.Text,TextTransparency=1,TextTruncate=Enum.TextTruncate.None,Visible=false,LayoutOrder=2,ZIndex=2,Parent=cf})cf.MouseEnter:Connect(function()if not ax()then ah(cg,{Color=z.StrokeHover},0.12)end end)cf.MouseLeave:Connect(function()ah(cg,{Color=z.Stroke},0.2)end)cf.MouseButton1Click:Connect(function()b8(cb)end)b9[cb]={Direction=cb,Fade=cd,Chip=cf,Stroke=cg,Arrow=ch,ArrowFade=ci,Count=cj,Home=ce,Shown=false,Generation=0}end local function ca(cb,cc)if cb.Shown==cc then return end cb.Shown=cc cb.Generation+=1 local cd=cb.Home+(b1 and UDim2.fromOffset(0,cb.Direction*6)or UDim2.fromOffset(cb.Direction*6,0))local ce=cc and 0 or 1 if cc then cb.Fade.Visible=true cb.Chip.Visible=true cb.Chip.Position=cd ah(cb.Chip,{Position=cb.Home,BackgroundTransparency=0.08},0.3,Enum.EasingStyle.Quint)else ah(cb.Chip,{Position=cd,BackgroundTransparency=1},0.2,Enum.EasingStyle.Quint)local cf=cb.Generation task.delay(0.21,function()if cb.Generation==cf then cb.Fade.Visible=false cb.Chip.Visible=false end end)end ah(cb.Fade,{BackgroundTransparency=ce},0.2)ah(cb.Stroke,{Transparency=ce},0.2)ah(cb.Arrow,{[cb.ArrowFade]=ce},0.2)ah(cb.Count,{TextTransparency=ce},0.2)end local function cb()local cc=b6(b_.AbsoluteWindowSize)local cd=(b6(b_.AbsoluteCanvasSize)-cc)/b7()local ce=b6(b_.CanvasPosition)local cf=b6(b_.AbsolutePosition)local cg,ch=0,0 for ci,cj in ipairs(b0:GetChildren())do if cj:IsA('GuiObject')and cj.Visible and b6(cj.AbsoluteSize)>0 then local ck=b6(cj.AbsolutePosition)+b6(cj.AbsoluteSize)/2-cf if ck<0 then cg+=1 elseif ck>cc then ch+=1 end end end for ci,cj in pairs(b9)do local ck=ci<0 and cg or ch cj.Count.Text=tostring(ck)cj.Count.Visible=ck>0 ca(cj,cd>1 and(ci<0 and ce>1 or ci>0 and ce<cd-1))end end for cc,cd in ipairs({'CanvasPosition','AbsoluteCanvasSize','AbsoluteWindowSize'})do b_:GetPropertyChangedSignal(cd):Connect(cb)end task.defer(cb)end function a2:_scrollTabIntoView(bZ)local b_=self.TabList local b0=self.Scale.Scale local b1=(bZ._button.AbsolutePosition.Y-b_.AbsolutePosition.Y)/b0+b_.CanvasPosition.Y local b2=b1+bZ._button.AbsoluteSize.Y/b0 local b3=b_.AbsoluteWindowSize.Y/b0 local b5=b_.CanvasPosition.Y if b1-8<b5 then b5=b1-8 elseif b2+8>b5+b3 then b5=b2+8-b3 else return end ah(b_,{CanvasPosition=Vector2.new(0,math.max(0,b5))},0.35,Enum.EasingStyle.Quint)end function a2:_closePopups()if self._closePopup then self._closePopup()end end function a2:_popoutLayer()if self._popLayer then return self._popLayer end local bZ=ai('Frame',{Name='PopOuts',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ZIndex=20,Parent=self.Gui})local b_=ai('UIScale',{Parent=bZ})self._popLayer=bZ self._popPanels={}self:_listen('Render',function()local b0=math.max(self.Scale.Scale,0.05)if math.abs(b_.Scale-b0)>1e-4 then b_.Scale=b0 bZ.Size=UDim2.fromScale(1/b0,1/b0)end bZ.Visible=self.Open==true and not self._destroyed end)return bZ end function a2:_popupHost(bZ)local b_=self._popLayer if b_ and bZ and bZ:IsDescendantOf(b_)then return b_ end return self.Body end function a2:_overPopout(bZ)local b_=self._popLayer if not b_ or not b_.Visible then return false end for b0,b1 in ipairs(self._popPanels)do if b1.Parent and b1.Visible and az(bZ,b1)then return true end end return false end function a2:_fade(bZ,b_)local b0,b1=self._fader,self.Body self._fadeGeneration=(self._fadeGeneration or 0)+1 local b2=self._fadeGeneration if b1.Parent~=b0 then b0.GroupTransparency=self._bodyAlpha b1.Parent=b0 end b0.Visible=true self._bodyAlpha=bZ ah(b0,{GroupTransparency=bZ},b_)task.delay(b_+0.03,function()if self._fadeGeneration==b2 and bZ<=0 and not self._destroyed then b1.Parent=self.Root b0.Visible=false end end)end function a2:SelectTab(bZ)if self.CurrentTab==bZ then return end local b_=self.CurrentTab self:_resetSearch()self:_closePopups()self.CurrentTab=bZ self:_settleTransition()local b0=(self._transitionGeneration or 0)+1 self._transitionGeneration=b0 if b_ then ah(b_._label,{TextColor3=z.Muted},0.3)if b_._icon then ar(b_._icon,z.Muted,false,0.3)end local b1=self._outLayer b_._page.Parent=b1 self._outPage=b_._page b1.GroupTransparency=0 b1.Position=UDim2.fromOffset(0,0)b1.Visible=true ah(b1,{GroupTransparency=1,Position=UDim2.fromOffset(0,-6)},0.2,Enum.EasingStyle.Quint)task.delay(0.18,function()if self._transitionGeneration==b0 then self:_settleOut()end end)end ah(bZ._button,{BackgroundTransparency=1},0.2)ah(bZ._stroke,{Transparency=1},0.2)ah(bZ._label,{TextColor3=z.Text},0.3)if bZ._icon then ar(bZ._icon,z.Text,true,0.3)end self:_placeIndicator(bZ)self:_scrollTabIntoView(bZ)local b1=bZ._page b1.Position=UDim2.fromOffset(0,0)b1.Visible=true b1.Parent=self._inLayer self._inPage=b1 bz(self._inLayer)task.delay(0.32,function()if self._transitionGeneration==b0 then self:_settleIn()end end)end function a2:_settleOut()local bZ=self._outPage if bZ then bZ.Parent=self.Content bZ.Visible=false self._outPage=nil end self._outLayer.Visible=false end function a2:_settleIn()local bZ=self._inPage if bZ then bZ.Parent=self.Content bZ.Position=UDim2.fromOffset(0,0)self._inPage=nil end self._inLayer.Visible=false end function a2:_settleTransition()self:_settleOut()self:_settleIn()end local bZ={Rain={Image='rbxassetid://241868005',Count=90,Stretch=true},Snow={Image='rbxassetid://99851851',Count=60},Ember={Image='rbxassetid://242205518',Count=55},Sakura={Petal=true,Count=46,Glow=Color3.fromRGB(255,150,190),GlowAmount=0.1},Fireflies={Image=A.Glow,Count=34,Glow=Color3.fromRGB(70,150,60),GlowAmount=0.16},Matrix={Text=true,Count=38,Glow=Color3.fromRGB(30,200,90),GlowAmount=0.07,Glyphs='01234567890123456789\u{30a2}\u{30a4}\u{30a6}\u{30a8}\u{30aa}\u{30ab}\u{30ad}\u{30af}\u{30b1}\u{30b3}\u{30b5}\u{30b7}\u{30b9}\u{30bb}\u{30bd}\u{30bf}\u{30c1}\u{30c4}\u{30c6}\u{30c8}\u{30ca}\u{30cb}\u{30cc}\u{30cd}\u{30ce}\u{30cf}\u{30d2}\u{30d5}\u{30d8}\u{30db}\u{30de}\u{30df}\u{30e0}\u{30e1}\u{30e2}\u{30e4}\u{30e6}\u{30e8}\u{30e9}\u{30ea}\u{30eb}\u{30ec}\u{30ed}\u{30ef}\u{30f3}+-*=<>:'}}local b_={rain='Rain',snow='Snow',ember='Ember',embers='Ember',fire='Ember',hellfire='Ember',sakura='Sakura',petals='Sakura',cherryblossom='Sakura',firefly='Fireflies',fireflies='Fireflies',matrix='Matrix',matrixrain='Matrix',code='Matrix'}local b0=Vector2.new(7/420,151/263)local b1=Random.new()local function b2(b3)if type(b3)=='string'and({ui=true,window=true,inside=true})[b3:lower()]then return'UI'end return'Screen'end local function b3(b5)if type(b5)~='string'then return'None'end return b_[(b5:lower():gsub('[%s_%-]',''))]or'None'end local function b5(b6,b7)return b1:NextNumber(b6,b7)end local function b6(b7,b8,b9,ca,cb)b8.Time=b5(0,10)b8.Phase=b5(0,math.pi*2)if b7=='Rain'then local cc=b5(2,3.5)b8.Size=Vector2.new(cc,b5(26,52))b8.VY=b5(950,1400)b8.VX=b8.VY*0.12 b8.Sway,b8.Spin=0,0 b8.Rotation=-math.deg(math.atan2(b8.VX,b8.VY))b8.Alpha=b5(0,0.35)b8.X=b5(-0.15*b9,b9)b8.Y=cb and b5(-40,ca)or b5(-120,-b8.Size.Y)elseif b7=='Snow'then local cc=b5(6,17)b8.Size=Vector2.new(cc,cc)b8.VY=b5(30,55)*(0.6+cc/17)b8.VX=b5(-8,14)b8.Sway=b5(12,38)b8.Frequency=b5(0.5,1.3)b8.Spin=b5(-60,60)b8.Rotation=b5(0,360)b8.Alpha=b5(0.05,0.45)b8.X=b5(0,b9)b8.Y=cb and b5(-20,ca)or b5(-60,-cc)elseif b7=='Sakura'then local cc=b5(7,14)b8.Size=Vector2.new(cc,cc*b5(0.55,0.75))b8.VY=b5(35,70)b8.VX=b5(18,45)b8.Sway=b5(14,34)b8.Frequency=b5(0.6,1.4)b8.Flutter=b5(1.2,2.6)b8.Spin=b5(-90,90)b8.Rotation=b5(0,360)b8.Alpha=b5(0.05,0.35)b8.Color=Color3.fromRGB(255,205,220):Lerp(Color3.fromRGB(255,140,180),b5(0,1))b8.X=b5(-0.25*b9,b9)b8.Y=cb and b5(-20,ca)or b5(-60,-cc)elseif b7=='Fireflies'then local cc=b5(14,28)b8.Size=Vector2.new(cc,cc)b8.VY=b5(-14,8)b8.VX=b5(-12,12)b8.Sway=b5(10,30)b8.SwayY=b5(8,22)b8.Frequency=b5(0.3,0.8)b8.Spin,b8.Rotation=0,0 b8.Alpha=b5(0,0.25)b8.Life=b5(5,11)b8.Age=cb and b5(0,b8.Life)or 0 b8.Pulse=b5(1.5,3.5)b8.Color=Color3.fromRGB(200,255,120):Lerp(Color3.fromRGB(255,230,120),b5(0,1))b8.X=b5(0,b9)b8.Y=b5(ca*0.15,ca)elseif b7=='Matrix'then local cc=bZ.Matrix if not cc.List then cc.List={}for cd,ce in utf8.codes(cc.Glyphs)do table.insert(cc.List,utf8.char(ce))end end local cd=cc.List local ce=math.floor(b5(12,19))local cf=math.floor(b5(8,20))b8.TextSize=ce b8.Size=Vector2.new(ce+6,ce*cf)b8.VY=b5(160,360)*(ce/15)b8.VX,b8.Sway,b8.Spin,b8.Rotation=0,0,0,0 b8.Alpha=b5(0,0.25)+(19-ce)*0.04 b8.X=math.floor(b5(0,b9)/18)*18+9 b8.Y=cb and b5(-b8.Size.Y/2,ca)or-b8.Size.Y/2-b5(0,240)b8.Chars={}for cg=1,cf do b8.Chars[cg]=cd[math.random(#cd)]end b8.Shuffle=b5(0.05,0.2)else local cc=b5(4,12)b8.Size=Vector2.new(cc,cc)b8.VY=-b5(60,170)b8.VX=b5(-12,12)b8.Sway=b5(8,28)b8.Frequency=b5(1,2.4)b8.Spin=b5(-140,140)b8.Rotation=b5(0,360)b8.Alpha=b5(0,0.3)b8.Color=Color3.fromRGB(255,70,20):Lerp(Color3.fromRGB(255,190,70),b5(0,1))b8.X=b5(0,b9)b8.Y=cb and b5(ca*0.2,ca+10)or ca+b5(10,80)end local cc=b8.Label if b7=='Rain'then cc.Size=UDim2.fromOffset(b8.Size.X/b0.X,b8.Size.Y/b0.Y)else cc.Size=UDim2.fromOffset(b8.Size.X,b8.Size.Y)end if b7=='Matrix'then cc.TextSize=b8.TextSize cc.Text=table.concat(b8.Chars,'\n')elseif b7=='Sakura'then cc.BackgroundColor3=b8.Color else cc.ImageColor3=b8.Color or(b7=='Rain'and Color3.fromRGB(190,210,245)or Color3.new(1,1,1))end end function a2:_buildBackdrop(b7)local b8=ai('Frame',{Name='Backdrop',Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Visible=false,ZIndex=0,Parent=self.Gui})local b9=ai('Frame',{Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.new(0,0,0),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=0,Parent=b8})ai('UIGradient',{Rotation=90,Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,0),NumberSequenceKeypoint.new(0.5,0.3),NumberSequenceKeypoint.new(1,0)}),Parent=b9})local ca=ai('Frame',{AnchorPoint=Vector2.new(0,1),Position=UDim2.fromScale(0,1),Size=UDim2.fromScale(1,0.5),BackgroundColor3=Color3.fromRGB(255,60,15),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=1,Parent=b8})ai('UIGradient',{Rotation=90,Transparency=NumberSequence.new(1,0),Parent=ca})local cb=ai('Frame',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,ClipsDescendants=true,ZIndex=2,Parent=b8})ca.Parent=cb self._backdrop=b8 self._backdropTintFrame=b9 self._backdropHeat=ca self._weatherField=cb self._weatherParticles={}self._backdropFade=0 self._weatherKick=0 self._backdropShown=false self._backdropEnabled=b7.Enabled~=false self._backdropTint=math.clamp(tonumber(b7.Tint)or 0.45,0,1)self._backdropDim=b7.Dim~=false self._dimLevel=self._backdropDim and 1 or 0 self._weatherDensity=math.clamp(tonumber(b7.Density)or 1,0,3)self._weatherSpeed=math.clamp(tonumber(b7.Speed)or 1,0.1,3)self.Weather=b3(b7.Weather==nil and'Snow'or b7.Weather)self.WeatherMode='Screen'self:SetWeatherMode(b7.Mode)self:_rebuildWeather()table.insert(self._frameSteps,function(cc)self:_stepBackdrop(cc)end)end function a2:_weatherSize()if self.WeatherMode=='UI'then return Vector2.new(self.Root.Size.X.Offset,self.Root.Size.Y.Offset)end return self.Gui.AbsoluteSize end function a2:_rebuildWeather()for b7,b8 in ipairs(self._weatherParticles)do b8.Label:Destroy()end self._weatherParticles={}local b7=bZ[self.Weather]if not b7 then return end self._backdropHeat.BackgroundColor3=b7.Glow or Color3.fromRGB(255,60,15)local b8=self:_weatherSize()local b9=b7.Count*self._weatherDensity*(self.WeatherMode=='UI'and 0.45 or 1)for ca=1,math.floor(b9+0.5)do local cb,cc if b7.Text then cc='TextTransparency'cb=ai('TextLabel',{AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,Text='',TextColor3=Color3.fromRGB(90,255,140),TextTransparency=1,FontFace=Font.fromEnum(Enum.Font.Code),TextXAlignment=Enum.TextXAlignment.Center,TextYAlignment=Enum.TextYAlignment.Top,LineHeight=1,ZIndex=2,Parent=self._weatherField})ai('UIGradient',{Rotation=90,Color=ColorSequence.new({ColorSequenceKeypoint.new(0,Color3.new(1,1,1)),ColorSequenceKeypoint.new(0.88,Color3.new(1,1,1)),ColorSequenceKeypoint.new(1,Color3.fromRGB(235,255,240))}),Transparency=NumberSequence.new({NumberSequenceKeypoint.new(0,1),NumberSequenceKeypoint.new(0.6,0.45),NumberSequenceKeypoint.new(1,0)}),Parent=cb})elseif b7.Petal then cc='BackgroundTransparency'cb=ai('Frame',{AnchorPoint=Vector2.new(0.5,0.5),BackgroundColor3=Color3.fromRGB(255,190,210),BackgroundTransparency=1,BorderSizePixel=0,ZIndex=2,Parent=self._weatherField})aj(cb,UDim.new(1,0))ai('UIGradient',{Rotation=35,Color=ColorSequence.new(Color3.new(1,1,1),Color3.fromRGB(235,200,215)),Parent=cb})else cc='ImageTransparency'cb=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),BackgroundTransparency=1,Image=b7.Image,ImageTransparency=1,ScaleType=b7.Stretch and Enum.ScaleType.Stretch or Enum.ScaleType.Fit,ZIndex=2,Parent=self._weatherField})end local cd={Label=cb,Property=cc}b6(self.Weather,cd,b8.X,b8.Y,true)table.insert(self._weatherParticles,cd)end end function a2:_stepBackdrop(b7)local b8=self._backdropShown and 1 or 0 local b9=self._backdropFade if b9==b8 and b8==0 then return end if b9<b8 then b9=math.min(b9+b7/0.45,b8)elseif b9>b8 then b9=math.max(b9-b7/0.25,b8)end self._backdropFade=b9 if b9<=0 then self._backdrop.Visible=false self._weatherField.Visible=false return end local ca=1-(1-b9)^3 local cb=self.Weather local cc=self._dimLevel if self._backdropDim then cc=math.min(cc+b7/0.3,1)else cc=math.max(cc-b7/0.3,0)end self._dimLevel=cc self._backdropTintFrame.BackgroundTransparency=1-self._backdropTint*ca*cc local cd=bZ[cb]self._backdropHeat.BackgroundTransparency=cb=='Ember'and 1-(0.22+math.sin(os.clock()*2.1)*0.05)*ca or cd and cd.GlowAmount and 1-(cd.GlowAmount+math.sin(os.clock()*0.8)*cd.GlowAmount*0.25)*ca or 1 local ce=self._weatherKick self._weatherKick=math.max(ce-b7*1.3,0)local cf=self._weatherSpeed*(1+ce*ce*2.5)local cg=self:_weatherSize()local ch,ci=cg.X,cg.Y for cj,ck in ipairs(self._weatherParticles)do ck.Time+=b7 ck.X+=ck.VX*b7*cf ck.Y+=ck.VY*b7*cf ck.Rotation+=ck.Spin*b7*cf local cl=math.max(ck.Size.X,ck.Size.Y)if ck.Life then ck.Age+=b7 end if(ck.Life and ck.Age>ck.Life)or(not ck.Life and((ck.VY>0 and ck.Y>ci+cl)or(ck.VY<0 and ck.Y<-cl)))then b6(cb,ck,ch,ci,false)elseif ck.X>ch+cl*4 then ck.X-=ch+cl*6 elseif ck.X<-cl*4 then ck.X+=ch+cl*6 end local cm=ck.X local cn=1-ck.Alpha if ck.Sway~=0 then cm+=math.sin(ck.Time*ck.Frequency+ck.Phase)*ck.Sway end local co=ck.Y local cp=ck.Label if cb=='Ember'then cn*=math.clamp(ck.Y/(ci*0.85),0,1)^0.6 cn*=0.75+math.sin(ck.Time*9+ck.Phase)*0.25 elseif cb=='Sakura'then local cq=math.abs(math.cos(ck.Time*ck.Flutter+ck.Phase))cp.Size=UDim2.fromOffset(ck.Size.X*(0.3+cq*0.7),ck.Size.Y)elseif cb=='Fireflies'then co+=math.cos(ck.Time*ck.Frequency*1.3+ck.Phase)*ck.SwayY local cq,cr=ck.Age,ck.Life cn*=math.clamp(math.min(cq/1.2,(cr-cq)/1.2),0,1)cn*=0.5+math.sin(ck.Time*ck.Pulse+ck.Phase)*0.5 elseif cb=='Matrix'then ck.Shuffle-=b7*cf if ck.Shuffle<=0 then ck.Shuffle=b5(0.05,0.2)local cq=bZ.Matrix.List local cr=ck.Chars cr[math.random(#cr)]=cq[math.random(#cq)]cr[#cr]=cq[math.random(#cq)]cp.Text=table.concat(cr,'\n')end end cp.Position=UDim2.fromOffset(cm,co)cp.Rotation=ck.Rotation cp[ck.Property or'ImageTransparency']=1-cn*ca end end function a2:_refreshBackdrop(b7)if not self._backdrop then return end local b8=self._backdropEnabled and self._introDone and self.Open and not self.Minimized and not self._destroyed if b8 and not self._backdropShown then self._backdrop.Visible=true self._weatherField.Visible=true if self._backdropFade<=0 then local b9=self:_weatherSize()for ca,cb in ipairs(self._weatherParticles)do b6(self.Weather,cb,b9.X,b9.Y,true)end end if b7 then self._weatherKick=1 end end self._backdropShown=b8==true end function a2:SetBackdrop(b7)if not self._backdrop then return end self._backdropEnabled=b7~=false self:_refreshBackdrop(true)end function a2:SetBackdropTint(b7)if not self._backdrop then return end self._backdropTint=math.clamp(tonumber(b7)or 0.45,0,1)end function a2:SetDim(b7)if not self._backdrop then return end self._backdropDim=b7~=false end function a2:SetWeatherMode(b7)if not self._backdrop then return end b7=b2(b7)local b8=self._weatherField if b7=='UI'then b8.ZIndex=0 b8.Parent=self.Body else b8.ZIndex=2 b8.Parent=self._backdrop end if b7==self.WeatherMode then return end self.WeatherMode=b7 self:_rebuildWeather()if self._backdropShown then self._weatherKick=1 end end function a2:SetWeather(b7)if not self._backdrop then return end local b8=b3(b7)if b8==self.Weather then return end self.Weather=b8 self:_rebuildWeather()if self._backdropShown then self._weatherKick=1 end end function a2:SetWeatherDensity(b7)if not self._backdrop then return end self._weatherDensity=math.clamp(tonumber(b7)or 1,0,3)self:_rebuildWeather()end function a2:SetWeatherSpeed(b7)if not self._backdrop then return end self._weatherSpeed=math.clamp(tonumber(b7)or 1,0.1,3)end local b7={Top=8,Width=E and 176 or 168,Height=E and 36 or 32,Wide=340,Radius=34,Bars=4,Pinned=6}local function b8(b9,ca,cb,cc)if b9._ghost then b9._ghost:Destroy()end local cd=ai('Frame',{Position=UDim2.fromOffset(ca.X,ca.Y),Size=UDim2.fromOffset(cb.X,cb.Y),BackgroundColor3=z.Background,BackgroundTransparency=1,BorderSizePixel=0,ZIndex=29,Parent=b9.Gui})local ce=k._fixedCorner(cd,UDim.new(0,cc))local cf=ak(cd,z.Stroke,1)b9._ghost=cd return cd,cf,ce end local function b9(ca,cb,cc,cd,ce,cf)ah(ca,{Position=UDim2.fromOffset(cc.X,cc.Y),Size=UDim2.fromOffset(cd.X,cd.Y)},cf,Enum.EasingStyle.Quint)ah(cb,{CornerRadius=UDim.new(0,ce)},cf,Enum.EasingStyle.Quint)end local function ca(cb,cc,cd,ce)ah(cc,{BackgroundTransparency=1},ce,Enum.EasingStyle.Quad)ah(cd,{Transparency=1},ce,Enum.EasingStyle.Quad)task.delay(ce+0.02,function()if cb._ghost==cc then cb._ghost=nil end cc:Destroy()end)end function a2:_buildMiniBar()if self.MiniBar then return self.MiniBar end local cb=self.Gui local cc=ai('CanvasGroup',{Name='Island',AnchorPoint=Vector2.new(0.5,0),Position=UDim2.new(0.5,0,0,b7.Top),Size=UDim2.fromOffset(b7.Width,b7.Height),BackgroundColor3=Color3.new(0,0,0),BorderSizePixel=0,GroupTransparency=1,Visible=false,ZIndex=30,Parent=cb})local cd=k._fixedCorner(cc,UDim.new(0,b7.Height/2))local ce=ai('UIScale',{Parent=cc})self._miniScale=ce local cf=ai('NumberValue',{Value=1})local cg self._miniOrb=cc local function ch(ci)return ai('CanvasGroup',{Name=ci,AnchorPoint=Vector2.new(0.5,0),Position=UDim2.fromScale(0.5,0),Size=UDim2.new(0,b7.Wide,0,400),BackgroundTransparency=1,GroupTransparency=1,Parent=cc})end local ci=ai('CanvasGroup',{Name='Compact',Size=UDim2.fromScale(1,1),BackgroundColor3=Color3.fromRGB(30,30,34),BorderSizePixel=0,Parent=cc})ai('UIGradient',{Rotation=90,Color=ColorSequence.new(Color3.fromRGB(255,255,255),Color3.fromRGB(120,120,120)),Parent=ci})local cj=ai('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,5,0.5,0),Size=UDim2.fromOffset(b7.Height-10,b7.Height-10),BackgroundColor3=z.Accent,BackgroundTransparency=0.82,BorderSizePixel=0,Parent=ci})aj(cj,UDim.new(1,0))local ck=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(16,16),BackgroundTransparency=1,ImageColor3=z.Accent,ScaleType=Enum.ScaleType.Fit,Parent=cj})aq(ck,self._logoIcon,true)local cl=am({AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,b7.Height+2,0.5,0),Size=UDim2.new(1,-b7.Height-2-72,0,18),Text=self.Title,TextSize=13,FontFace=D.Bold,TextColor3=Color3.fromRGB(244,244,246),Parent=ci})local cm=ai('Frame',{AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-14,0.5,0),Size=UDim2.fromOffset(0,18),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,Parent=ci})ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,7),Parent=cm})local cn=ai('Frame',{Size=UDim2.fromOffset(b7.Bars*3+(b7.Bars-1)*2,16),BackgroundTransparency=1,Visible=false,LayoutOrder=1,Parent=cm})local co={}for cp=1,b7.Bars do local cq=ai('Frame',{AnchorPoint=Vector2.new(0,0.5),Position=UDim2.new(0,(cp-1)*5,0.5,0),Size=UDim2.fromOffset(3,3),BackgroundColor3=z.Muted,BorderSizePixel=0,Parent=cn})aj(cq,UDim.new(1,0))co[cp]=cq end local cp=am({Size=UDim2.fromOffset(0,18),AutomaticSize=Enum.AutomaticSize.X,Text='',TextSize=13,FontFace=D.Bold,TextTruncate=Enum.TextTruncate.None,Visible=false,LayoutOrder=2,Parent=cm})local cq=ai('Frame',{Size=UDim2.fromOffset(6,6),BackgroundColor3=z.Accent,BorderSizePixel=0,LayoutOrder=-1,Parent=cm})aj(cq,UDim.new(1,0))local cr=am({Size=UDim2.fromOffset(0,18),AutomaticSize=Enum.AutomaticSize.X,Text='0s',TextSize=12,FontFace=D.Bold,TextColor3=Color3.fromRGB(220,220,224),TextTruncate=Enum.TextTruncate.None,LayoutOrder=0,Parent=cm})local cs=ch('Expanded')local ct=ai('Frame',{Position=UDim2.fromOffset(16,14),Size=UDim2.new(1,-32,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=cs})ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8),Parent=ct})local cu=ai('Frame',{Size=UDim2.new(1,0,0,48),BackgroundTransparency=1,LayoutOrder=1,Parent=ct})local cv=ai('ImageLabel',{Size=UDim2.fromOffset(48,48),BackgroundColor3=Color3.fromRGB(38,38,41),BorderSizePixel=0,Image='rbxthumb://type=AvatarHeadShot&id='..tostring(j.UserId)..'&w=150&h=150',Parent=cu})aj(cv,UDim.new(0,12))local cw=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(20,20),BackgroundTransparency=1,ImageColor3=z.Muted,ImageTransparency=1,ScaleType=Enum.ScaleType.Fit,Parent=cv})aq(cw,'user')self:_trackAvatar(cv,cw)local cx=am({Position=UDim2.fromOffset(60,5),Size=UDim2.new(1,-150,0,20),TextSize=15,FontFace=D.Bold,TextColor3=Color3.fromRGB(244,244,246),Parent=cu})self:_trackName(cx,'Display')local cy=am({Position=UDim2.fromOffset(60,26),Size=UDim2.new(1,-150,0,15),Text='',TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,Parent=cu})task.spawn(function()cy.Text=aZ()end)local cz=am({AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,3),Size=UDim2.fromOffset(90,24),Text='0s',TextSize=20,FontFace=D.Bold,TextColor3=Color3.fromRGB(244,244,246),TextXAlignment=Enum.TextXAlignment.Right,Parent=cu})am({AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,27),Size=UDim2.fromOffset(90,14),Text='session',TextSize=11,FontFace=D.Regular,TextColor3=z.Muted,TextXAlignment=Enum.TextXAlignment.Right,Parent=cu})local cA=ai('Frame',{Size=UDim2.new(1,0,0,42),BackgroundTransparency=1,LayoutOrder=2,Parent=ct})local function cB(cC,cD)local cE=ai('Frame',{Position=cC,Size=UDim2.new(0.5,-10,1,0),BackgroundTransparency=1,Parent=cA})local cF=am({Size=UDim2.new(1,-70,0,24),Text='',TextSize=20,FontFace=D.Bold,TextColor3=Color3.fromRGB(244,244,246),RichText=true,Parent=cE})am({AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,6),Size=UDim2.fromOffset(70,14),Text=cD,TextSize=10,TextColor3=z.Muted,TextXAlignment=Enum.TextXAlignment.Right,Parent=cE})local cG=ai('Frame',{AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,-4),Size=UDim2.new(1,0,0,3),BackgroundColor3=Color3.fromRGB(38,38,42),BorderSizePixel=0,Parent=cE})aj(cG,UDim.new(1,0))local cH=ai('Frame',{Size=UDim2.fromScale(0,1),BackgroundColor3=z.Success,BorderSizePixel=0,Parent=cG})aj(cH,UDim.new(1,0))return cH,cF end local cC,cD=cB(UDim2.fromScale(0,0),'FRAME RATE')local cE,cF=cB(UDim2.new(0.5,10,0,0),'PING')local cG=ai('Frame',{Size=UDim2.new(1,0,0,30),BackgroundTransparency=1,LayoutOrder=3,Parent=ct})ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,8),Parent=cG})local function cH(cI,cJ,cK)local cL=ai('Frame',{Size=UDim2.fromOffset(0,30),AutomaticSize=Enum.AutomaticSize.X,BackgroundColor3=Color3.fromRGB(32,32,35),BorderSizePixel=0,LayoutOrder=cI,Parent=cG})aj(cL,UDim.new(1,0))al(cL,14,14)ai('UIListLayout',{FillDirection=Enum.FillDirection.Horizontal,VerticalAlignment=Enum.VerticalAlignment.Center,SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,7),Parent=cL})am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text=cJ,TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,TextTruncate=Enum.TextTruncate.None,LayoutOrder=1,Parent=cL})return am({Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,Text='',TextSize=12,FontFace=D.Bold,TextColor3=cK or Color3.fromRGB(244,244,246),TextTruncate=Enum.TextTruncate.None,LayoutOrder=2,Parent=cL})end local cI=cH(1,'Players')local cJ=cH(2,'Running',z.Accent)local cK=cH(3,'Tab')local cL=ai('Frame',{Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,Visible=false,LayoutOrder=4,Parent=ct})ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,2),Parent=cL})local cM=am({Size=UDim2.new(1,0,0,15),Text='',TextSize=12,FontFace=D.Regular,TextColor3=Color3.fromRGB(200,200,206),RichText=true,Visible=false,LayoutOrder=4,Parent=ct})local cN=am({Size=UDim2.new(1,0,0,14),TextSize=11,FontFace=D.Regular,TextColor3=z.Muted,LayoutOrder=5,Parent=ct})local cO=self._sessionStart or os.clock()local cP,cQ,cR=0,os.clock(),60 self:_listen('Render',function()cP+=1 local cS=os.clock()if cS-cQ>=0.5 then cR=math.floor(cP/(cS-cQ)+0.5)cP,cQ=0,cS end end)local function cS()cz.Text=bA(os.clock()-cO)cr.Text=cz.Text ah(cq,{BackgroundColor3=k._healthColor(cR,50,30)},0.4)local cT='<font size="12" color="#8A8A93"> %s</font>'cD.Text=cR..string.format(cT,'fps')ah(cC,{Size=UDim2.fromScale(math.clamp(cR/60,0.05,1),1),BackgroundColor3=k._healthColor(cR,50,30)},0.4,Enum.EasingStyle.Quint)local cU,cV=pcall(function()return math.floor(j:GetNetworkPing()*1000)end)cV=cU and cV or 0 cF.Text=cV..string.format(cT,'ms')ah(cE,{Size=UDim2.fromScale(math.clamp(1-(cV-40)/360,0.05,1),1),BackgroundColor3=k._healthColor(cV,90,180,true)},0.4,Enum.EasingStyle.Quint)cI.Text=#f:GetPlayers()..'/'..f.MaxPlayers local cW=self.CurrentTab cK.Text=cW and cW.Name or'-'end task.spawn(function()while cc.Parent do if cc.Visible and self.Minimized then cS()end task.wait(0.5)end end)local cT=ch('Activity')local cU=ai('Frame',{Position=UDim2.fromOffset(16,13),Size=UDim2.new(1,-32,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=cT})local cV=ai('Frame',{Size=UDim2.fromOffset(34,34),BackgroundColor3=z.Accent,BackgroundTransparency=0.85,BorderSizePixel=0,Parent=cU})aj(cV,UDim.new(1,0))local cW=ai('ImageLabel',{AnchorPoint=Vector2.new(0.5,0.5),Position=UDim2.fromScale(0.5,0.5),Size=UDim2.fromOffset(17,17),BackgroundTransparency=1,ImageColor3=z.Accent,ScaleType=Enum.ScaleType.Fit,Parent=cV})local cX=ai('Frame',{Position=UDim2.fromOffset(46,0),Size=UDim2.new(1,-46,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=cU})ai('UIListLayout',{SortOrder=Enum.SortOrder.LayoutOrder,Padding=UDim.new(0,1),Parent=cX})local cY=am({Size=UDim2.new(1,0,0,18),TextSize=14,FontFace=D.Bold,LayoutOrder=1,Parent=cX})local cZ=am({Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,MaxVisibleGraphemes=140,LayoutOrder=2,Parent=cX})local c_=ai('TextButton',{Size=UDim2.fromScale(1,1),BackgroundTransparency=1,Text='',AutoButtonColor=false,ZIndex=10,Parent=cc})local c0={Compact=ci,Expanded=cs,Activity=cT}local c1='Compact'local c2=0 local c3,c4 local c5,c6=false,false local c7=0 local c8,c9,da,db=nil,nil,false,false local dc=0 local dd=false local function de(df)if df=='Expanded'then return Vector2.new(b7.Wide,math.floor(ct.AbsoluteSize.Y+28+0.5)),b7.Radius elseif df=='Activity'then return Vector2.new(b7.Wide,math.floor(math.max(cU.AbsoluteSize.Y,34)+26+0.5)),b7.Radius end return Vector2.new(b7.Width,b7.Height),b7.Height/2 end local df=self:_readConfigSettings().IslandPosition if type(df)=='table'and tonumber(df.X)and tonumber(df.Y)then self._islandAnchor=Vector2.new(math.clamp(tonumber(df.X),0,1),math.clamp(tonumber(df.Y),0,1))end local dg local function dh()local di=cb.AbsoluteSize local dj=self._islandAnchor if not dj then return Vector2.new(di.X/2,b7.Top)end return Vector2.new(dj.X*di.X,dj.Y*di.Y)end local function di(dj,dk)local dl=cb.AbsoluteSize local dm=dk or dh()local dn=6 local dp=math.clamp(dm.X,dj.X/2+dn,math.max(dl.X-dj.X/2-dn,dj.X/2+dn))local dq=math.clamp(dm.Y,dn,math.max(dl.Y-dj.Y-dn,dn))return Vector2.new(dp,dq)end local function dj(dk,dl,dm)local dn=di(dk)if dg then dg:Cancel()dg=nil end if dl and dl>0 then dg=ah(cc,{Position=UDim2.fromOffset(dn.X,dn.Y)},dl,dm or Enum.EasingStyle.Quint)else cc.Position=UDim2.fromOffset(dn.X,dn.Y)end end self._islandReset=function()self._islandAnchor=nil if cc.Visible then dj(Vector2.new(cc.Size.X.Offset,cc.Size.Y.Offset),0.35)end end local function dk(dl,dm)local dn,dp=de(dl)local dq=dl~=c1 c1=dl c2+=1 local dr=c2 local ds=Vector2.new(cc.Size.X.Offset,cc.Size.Y.Offset)local dt=dn.X>ds.X+1 or dn.Y>ds.Y+1 local du=dm and 0 or(dt and 0.5 or 0.38)if c3 then c3:Cancel()end if c4 then c4:Cancel()end dj(dn,du)c3=ah(cc,{Size=UDim2.fromOffset(dn.X,dn.Y)},du,dt and Enum.EasingStyle.Back or Enum.EasingStyle.Quint)c4=ah(cd,{CornerRadius=UDim.new(0,dp)},du,Enum.EasingStyle.Quint)if dq and not dm and not c6 and not da then ce.Scale=dt and 0.96 or 1.03 ah(ce,{Scale=1},dt and 0.55 or 0.4,Enum.EasingStyle.Back)end if dq or dm then if cg then cg:Cancel()cg=nil end if dm then cf.Value=dl=='Compact'and 1 or 0 elseif dl=='Compact'then task.delay(du*0.55,function()if c2==dr then cg=ah(cf,{Value=1},0.6,Enum.EasingStyle.Back)end end)else cg=ah(cf,{Value=0},0.2,Enum.EasingStyle.Quint)end end if not dq and not dm then local dv=c0[dl]if dv.GroupTransparency>0 then ah(dv,{GroupTransparency=0},0.22,Enum.EasingStyle.Quad)end if dv~=ci and dv.Position~=UDim2.fromScale(0.5,0)then ah(dv,{Position=UDim2.fromScale(0.5,0)},0.32,Enum.EasingStyle.Quint)end return end for dv,dw in pairs(c0)do if dv~=dl then ah(dw,{GroupTransparency=1},dm and 0 or 0.14,Enum.EasingStyle.Quad)end end local dv=c0[dl]if dm then dv.GroupTransparency=0 if dv~=ci then dv.Position=UDim2.fromScale(0.5,0)end else if dv~=ci then dv.Position=UDim2.new(0.5,0,0,6)end task.delay(0.1,function()if c2==dr then ah(dv,{GroupTransparency=0},0.22,Enum.EasingStyle.Quad)if dv~=ci then ah(dv,{Position=UDim2.fromScale(0.5,0)},0.32,Enum.EasingStyle.Quint)end end end)end end local function dl()if c5 and not E and not da then dk('Expanded')elseif dd then dk('Activity')elseif self.IslandStyle=='Always Show'and not da then self:_refreshMini()cS()dk('Expanded')else dk('Compact')end end self._islandSettle=function()if self.Minimized and cc.Visible and not da then dl()end end function self:_miniLand()c5,dd=false,false dc+=1 ce.Scale=1 dk('Compact',true)local dm=Vector2.new(b7.Width,b7.Height)local dn=di(dm)return Vector2.new(dn.X-dm.X/2,dn.Y),dm end c_.MouseEnter:Connect(function()if ax()or da then return end c5=true c7+=1 local dm=c7 if c1=='Expanded'then return end if not c6 then ah(ce,{Scale=1.04},0.18,Enum.EasingStyle.Quint)end task.delay(0.12,function()if c7==dm and c5 and self.Minimized and not da then self:_refreshMini()cS()dk('Expanded')end end)end)c_.MouseLeave:Connect(function()c5=false c7+=1 local dm=c7 if not c6 then ah(ce,{Scale=1},0.25,Enum.EasingStyle.Quint)end task.delay(c1=='Expanded'and 0.28 or 0.1,function()if c7==dm and not c5 and self.Minimized then dl()end end)end)c_.InputBegan:Connect(function(dm)if not aw(dm)then return end c6=true db=false ah(ce,{Scale=0.95},0.12,Enum.EasingStyle.Quad)if not self._islandLocked then c8=Vector2.new(dm.Position.X,dm.Position.Y)c9=di(Vector2.new(b7.Width,b7.Height))end end)self:_listen('Changed',function(dm)if not c8 or not aA(dm)or not self.Minimized then return end local dn=Vector2.new(dm.Position.X,dm.Position.Y)-c8 if not da then if dn.Magnitude<(E and 10 or 6)then return end da,db=true,true c5=false dk('Compact')ah(ce,{Scale=1.06},0.2,Enum.EasingStyle.Quint)end local dp=di(Vector2.new(b7.Width,b7.Height),c9+dn)local dq=cb.AbsoluteSize self._islandAnchor=Vector2.new(dp.X/math.max(dq.X,1),dp.Y/math.max(dq.Y,1))if dg then dg:Cancel()dg=nil end cc.Position=UDim2.fromOffset(dp.X,dp.Y)end)table.insert(self._connections,b.InputEnded:Connect(function(dm)if not aw(dm)then return end c8=nil if c6 then c6=false ah(ce,{Scale=1},0.35,Enum.EasingStyle.Back)end if da then da=false local dn=Vector2.new(cb.AbsoluteSize.X/2,b7.Top)local dp=di(Vector2.new(b7.Width,b7.Height))if(dp-dn).Magnitude<28 then self._islandAnchor=nil dj(Vector2.new(b7.Width,b7.Height),0.35,Enum.EasingStyle.Back)end local dq=self._islandAnchor self:_writeConfigSettings({IslandPosition=dq and{X=dq.X,Y=dq.Y}or false})c5=not ax()and az(av(),cc)task.delay(0.1,function()if self.Minimized and not da then dl()end end)end end))table.insert(self._connections,cb:GetPropertyChangedSignal('AbsoluteSize'):Connect(function()if cc.Visible and not da then dj(Vector2.new(cc.Size.X.Offset,cc.Size.Y.Offset),0)end end))c_.MouseButton1Click:Connect(function()if db then db=false return end if self.Minimized then self:Restore()end end)self._miniUnhover=function()c5,c6,dd=false,false,false c8,da=nil,false dc+=1 ce.Scale=1 task.delay(0.15,function()if not self.Minimized then dk('Compact',true)end end)end self._islandActivity=function(dm)if not self.Minimized or not cc.Visible then return end local dn=a1[dm.Type]or z.Accent cY.Text=tostring(dm.Title or'Notification')cY.TextColor3=a1[dm.Type]or z.Text cZ.Text=tostring(dm.Content or'')cZ.Visible=cZ.Text~=''local dp=dm.Icon if dp==nil then dp=({Success='circle-check',Warning='triangle-alert',Error='circle-x'})[dm.Type]or'bell'end aq(cW,dp)if not cW:GetAttribute('CustomIcon')then cW.ImageColor3=dn end cV.BackgroundColor3=dn dd=true dc+=1 local dq=dc task.defer(function()if dc==dq and not c5 and not da then dk('Activity')ce.Scale=0.96 ah(ce,{Scale=1},0.4,Enum.EasingStyle.Back)end end)task.delay(math.clamp(tonumber(dm.Duration)or 3,1.5,5),function()if dc==dq then dd=false if self.Minimized and not c5 then dl()end end end)end local dm=0 self:_listen('Render',function()if cc.Visible and dm>0 and c1=='Compact'then local dn=os.clock()for dp,dq in ipairs(co)do local dr=0.5+0.5*math.sin(dn*(6+dp*1.4)+dp*1.9)dq.Size=UDim2.fromOffset(3,math.floor(4+dr*11+0.5))end end end)local dn=am({AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-14,0.5,0),Size=UDim2.new(1,-52,0,18),TextSize=13,FontFace=D.Bold,TextXAlignment=Enum.TextXAlignment.Right,RichText=true,TextTransparency=1,Parent=ci})local dp=ai('TextButton',{Name='IslandBubble',AnchorPoint=Vector2.new(0.5,0.5),Size=UDim2.fromOffset(0,0),BackgroundColor3=Color3.fromRGB(26,26,30),BorderSizePixel=0,Text='',AutoButtonColor=false,Visible=false,ZIndex=30,Parent=cb})aj(dp,UDim.new(1,0))local dq=ai('NumberValue',{Value=0})local dr=false local ds=nil local function dt(du)if du==dr then return end dr=du cn.Parent=du and dp or cm cn.AnchorPoint=du and Vector2.new(0.5,0.5)or Vector2.new(0,0)cn.Position=du and UDim2.fromScale(0.5,0.5)or UDim2.new()cm.Visible=not du ah(dn,{TextTransparency=du and 0 or 1},0.2,Enum.EasingStyle.Quad)ah(dq,{Value=du and 1 or 0},du and 0.55 or 0.3,du and Enum.EasingStyle.Back or Enum.EasingStyle.Quint)if du then ce.Scale=0.96 ah(ce,{Scale=1},0.45,Enum.EasingStyle.Back)end end self:_listen('Render',function()local du=dq.Value*cf.Value local dv=cc.Visible and du>0.02 and cc.GroupTransparency<0.5 dp.Visible=dv if not dv then return end local dw=cb.AbsolutePosition local dx,dy=cc.AbsolutePosition-dw,cc.AbsoluteSize local dz=math.min(dy.Y,b7.Height)local dA=6 local dB=dx.X+dy.X+dA+dz<=cb.AbsoluteSize.X local dC=dB and dx.X+dy.X or dx.X local dD=dB and 1 or-1 local dE=dC-dD*dz*0.6 local dF=dC+dD*(dA+dz/2)local dG=dE+(dF-dE)*du local dH=math.clamp(0.35+0.65*du,0,1.2)local dI=math.sin(math.clamp(du,0,1)*math.pi)dp.Position=UDim2.fromOffset(dG,dx.Y+dz/2)dp.Size=UDim2.fromOffset(dz*dH*(1+0.4*dI),dz*dH*(1-0.18*dI))dp.BackgroundTransparency=cc.GroupTransparency end)dp.MouseButton1Click:Connect(function()if self.Minimized then self:Restore()end end)local du={}function self:_refreshMini()local dv=0 for dw,dx in pairs(k.Flags)do if dx._type=='Toggle'and dx.Value==true then dv+=1 end end if dv~=dm then local dw=dv>dm dm=dv cp.Text=tostring(dv)for dx,dy in ipairs(co)do ah(dy,{BackgroundColor3=dv>0 and z.Accent or z.Muted},0.25)if dv==0 then ah(dy,{Size=UDim2.fromOffset(3,3)},0.25)end end if dw and c1=='Compact'and cc.Visible then ce.Scale=1.06 ah(ce,{Scale=1},0.4,Enum.EasingStyle.Back)end end cJ.Text=tostring(dv)local dw={}for dx,dy in pairs(k.Flags)do if dy._type=='Toggle'and dy.Value==true and dy._searchName~=''then table.insert(dw,dy._searchName)end end table.sort(dw)local dx={}for dy=1,math.min(#dw,3)do dx[dy]=k._rich(dw[dy])end local dy=#dw-#dx cM.Text='<font color="#8A8A93">Running </font>'..table.concat(dx,'<font color="#8A8A93"> \u{b7} </font>')..(dy>0 and string.format('<font color="#8A8A93">  +%d</font>',dy)or'')cM.Visible=#dw>0 ds=nil for dz,dA in ipairs(self._pinned)do if not dA._isShown or dA:_isShown()then ds=dA break end end if ds then local dz=tostring(ds:Text()or'')if dz:gsub('<[^>]*>',''):match('%S')then dn.Text=dz local dA=ds._shownColor and ds._shownColor()or z.Text local dB,dC,dD=dA:ToHSV()dn.TextColor3=dD<0.35 and z.Text or dA else ds=nil end end dt(dm>0 and ds~=nil)local dz=dm>0 and not dr cq.Visible=not dz cr.Visible=not dz cp.Visible=dz cn.Visible=dm>0 cm.Visible=not dr cl.Visible=not dr local dA=typeof(self.Keybind)=='EnumItem'and aI(self.Keybind)cN.Text=E and'Tap to open'or(dA and('Click or press '..dA..' to open')or'Click to open')local dC={}for dD,dE in ipairs(self._pinned)do if(not dE._isShown or dE:_isShown())and#dC<b7.Pinned then table.insert(dC,dE)end end cL.Visible=false for dD=1,math.max(#dC,#du)do local dE=dC[dD]local dF=du[dD]if dE then if not dF then local dG=ai('Frame',{Size=UDim2.new(1,0,0,18),BackgroundTransparency=1,LayoutOrder=dD,Parent=cL})dF={Frame=dG,Key=am({Size=UDim2.new(0.5,-4,1,0),TextSize=12,FontFace=D.Regular,TextColor3=z.Muted,RichText=true,Parent=dG}),Value=am({AnchorPoint=Vector2.new(1,0),Position=UDim2.fromScale(1,0),Size=UDim2.new(0.5,-4,1,0),TextSize=12,TextXAlignment=Enum.TextXAlignment.Right,RichText=true,Parent=dG})}du[dD]=dF end dF.Frame.Visible=true dF.Key.Text=k._rich(dE.Name)dF.Value.Text=dE:Text()local dG=dE._shownColor and dE._shownColor()or z.Text if dF.Value.TextColor3~=dG then ah(dF.Value,{TextColor3=dG},0.2)end elseif dF then dF.Frame.Visible=false end end if c1=='Expanded'and(c5 or self.IslandStyle=='Always Show')then task.defer(function()if c1=='Expanded'and(c5 or self.IslandStyle=='Always Show')and self.Minimized then local dD=de('Expanded')if math.abs(dD.Y-cc.Size.Y.Offset)>1 then dk('Expanded')end end end)end end self.MiniBar=cc self.Island=cc return cc end function a2:Minimize()if self.Minimized or not self._introDone or not self.Open or self._destroyed then return end self.Minimized=true self._minimizeGeneration=(self._minimizeGeneration or 0)+1 local cb=self._minimizeGeneration self:_closePopups()self:_refreshToggleButton()self:_refreshBackdrop()local cc=self:_buildMiniBar()self:_refreshMini()local cd=self.Gui local ce=self.Root.AbsolutePosition-cd.AbsolutePosition local cf=self.Root.AbsoluteSize local cg=1 if self._ghost then ce=self._ghost.AbsolutePosition-cd.AbsolutePosition cf=self._ghost.AbsoluteSize cg=self._ghost.BackgroundTransparency end local ch,ci,cj=b8(self,ce,cf,k._radius(10))ch.BackgroundTransparency=cg ci.Transparency=cg ah(ch,{BackgroundTransparency=0},0.11,Enum.EasingStyle.Quad)ah(ci,{Transparency=0},0.11,Enum.EasingStyle.Quad)ah(self.Scale,{Scale=(self._fitScale or 1)*0.985},0.11,Enum.EasingStyle.Quad)ah(self.Shadow,{ImageTransparency=1},0.2)cc.Visible=true cc.GroupTransparency=1 task.delay(0.11,function()if self._minimizeGeneration~=cb or self._destroyed then return end self.Root.Visible=false self.Scale.Scale=self._fitScale or 1 local ck,cl=self:_miniLand(ce+cf/2)b9(ch,cj,ck,cl,math.floor(cl.Y/2),0.36)task.delay(0.3,function()if self._minimizeGeneration~=cb or self._destroyed then return end self._miniScale.Scale=0.9 ah(self._miniScale,{Scale=1},0.3,Enum.EasingStyle.Quint)ah(cc,{GroupTransparency=0},0.18,Enum.EasingStyle.Quad)ca(self,ch,ci,0.2)if self.IslandStyle=='Always Show'then task.delay(0.22,function()if self._minimizeGeneration==cb and self._islandSettle then self._islandSettle()end end)end end)end)task.spawn(function()while self.Minimized and self._minimizeGeneration==cb and not self._destroyed do self:_refreshMini()task.wait(0.5)end end)end function a2:Restore()if not self.Minimized or self._destroyed then return end self.Minimized=false self._minimizeGeneration=(self._minimizeGeneration or 0)+1 local cb=self._minimizeGeneration self:_refreshToggleButton()self:_refreshBackdrop(true)local cc=self.Gui local cd=self.MiniBar local ce=self._fitScale or 1 local cf=Vector2.new(self.Root.Size.X.Offset,self.Root.Size.Y.Offset)*ce local cg=self.Root.AbsolutePosition+self.Root.AbsoluteSize/2-cc.AbsolutePosition local ch=cg-cf/2 local ci,cj=ch,cf local ck=1 if self._ghost then ci=self._ghost.AbsolutePosition-cc.AbsolutePosition cj=self._ghost.AbsoluteSize ck=self._ghost.BackgroundTransparency elseif cd and cd.Visible then ci=self._miniOrb.AbsolutePosition-cc.AbsolutePosition cj=self._miniOrb.AbsoluteSize end if cd and cd.Visible then if self._miniUnhover then self._miniUnhover()end ah(cd,{GroupTransparency=1},0.12,Enum.EasingStyle.Quad)task.delay(0.12,function()if self._minimizeGeneration==cb then cd.Visible=false end end)end local cl,cm,cn=b8(self,ci,cj,math.floor(math.min(cj.X,cj.Y)/2))cl.BackgroundTransparency=ck cm.Transparency=ck ah(cl,{BackgroundTransparency=0},0.1,Enum.EasingStyle.Quad)ah(cm,{Transparency=0},0.1,Enum.EasingStyle.Quad)b9(cl,cn,ch,cf,k._radius(10),0.4)ah(self.Shadow,{ImageTransparency=self._shadowRest},0.45)task.delay(0.3,function()if self._minimizeGeneration~=cb or self._destroyed then return end self.Scale.Scale=ce self.BodyStroke.Transparency=0 self.Root.Visible=true end)task.delay(0.4,function()if self._ghost==cl and self._minimizeGeneration==cb then ca(self,cl,cm,0.22)end end)end function a2:SetIslandDraggable(cb)self._islandLocked=cb==false end function a2:ResetIslandPosition()self._islandAnchor=nil if self._islandReset then self._islandReset()end self:_writeConfigSettings({IslandPosition=false})end function a2:SetMinimized(cb)if cb then self:Minimize()else self:Restore()end end function a2:Toggle(cb)if not self._introDone then return end if self.Minimized then if cb~=false then self:Restore()end return end if cb==nil then cb=not self.Open end if cb==self.Open then return end self.Open=cb self:_refreshToggleButton()self:_refreshBackdrop(cb)self._minimizeGeneration=(self._minimizeGeneration or 0)+1 local cc=self._minimizeGeneration local cd=self.Gui local ce=self._fitScale or 1 local cf=Vector2.new(self.Root.Size.X.Offset,self.Root.Size.Y.Offset)*ce local cg=self.Root.AbsolutePosition+self.Root.AbsoluteSize/2-cd.AbsolutePosition local ch=cf*0.94 local ci,cj,ck if self._ghost then ci=self._ghost.AbsolutePosition-cd.AbsolutePosition cj=self._ghost.AbsoluteSize ck=self._ghost.BackgroundTransparency end if cb then local cl,cm,cn=b8(self,ci or cg-ch/2,cj or ch,k._radius(10))cl.BackgroundTransparency=ck or 1 cm.Transparency=ck or 1 ah(cl,{BackgroundTransparency=0},0.12,Enum.EasingStyle.Quad)ah(cm,{Transparency=0},0.12,Enum.EasingStyle.Quad)b9(cl,cn,cg-cf/2,cf,k._radius(10),0.3)ah(self.Shadow,{ImageTransparency=self._shadowRest},0.3)task.delay(0.2,function()if self._minimizeGeneration~=cc or self._destroyed then return end self.Scale.Scale=ce self.BodyStroke.Transparency=0 self.Root.Visible=true end)task.delay(0.3,function()if self._ghost==cl and self._minimizeGeneration==cc then ca(self,cl,cm,0.18)end end)else self:_closePopups()local cl=ci or self.Root.AbsolutePosition-cd.AbsolutePosition local cm=cj or self.Root.AbsoluteSize local cn,co,cp=b8(self,cl,cm,k._radius(10))cn.BackgroundTransparency=ck or 1 co.Transparency=ck or 1 ah(cn,{BackgroundTransparency=0},0.08,Enum.EasingStyle.Quad)ah(co,{Transparency=0},0.08,Enum.EasingStyle.Quad)ah(self.Shadow,{ImageTransparency=1},0.16)task.delay(0.08,function()if self._minimizeGeneration~=cc or self._destroyed then return end self.Root.Visible=false b9(cn,cp,cg-ch/2,ch,k._radius(10),0.2)ca(self,cn,co,0.16)end)end end function a2:SetKeepOnScreen(cb)self.KeepOnScreen=cb~=false if self.KeepOnScreen then self:_clampToScreen()end end function a2:SetKeybind(cb)self.Keybind=cb if self._keyChipLabel then self._keyChipLabel.Text=aI(cb)end end function a2:Notify(cb)cb=l(cb,{Text='Content',Message='Content',Image='Icon'})if self.Minimized and self._islandActivity then self._islandActivity(cb)end local cc=cb.Duration or 4 local cd=a1[cb.Type]or z.Text self._notifyOrder=self._notifyOrder+1 local ce=ai('Frame',{Size=UDim2.new(1,0,0,0),BackgroundTransparency=1,LayoutOrder=self._notifyOrder,Parent=self.NotifyHolder})local cf=ai('Frame',{Position=UDim2.fromOffset(320,0),Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=ce})local cg=ai('ImageLabel',{Position=UDim2.fromOffset(-20,-20),Size=UDim2.new(1,40,1,40),BackgroundTransparency=1,Image=A.Shadow,ImageColor3=Color3.new(0,0,0),ImageTransparency=1,ScaleType=Enum.ScaleType.Slice,SliceCenter=Rect.new(49,49,450,450),ZIndex=0,Parent=cf})local ch=ai('CanvasGroup',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundColor3=z.Background,BorderSizePixel=0,GroupTransparency=1,Parent=cf})aj(ch,UDim.new(0,10))local ci=ak(ch,z.Stroke)ao(ch)an(ch,UDim2.fromOffset(260,120),UDim2.new(1,-10,0,-10),0.86,90)local cj=ai('Frame',{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,Parent=ch})al(cj,16,16,14,24)local ck=0 if cb.Icon then aB(cj,cb.Icon,cd==z.Text and z.Accent or cd,UDim2.new(0,0,0,8))ck=24 end am({Position=UDim2.fromOffset(ck,0),Size=UDim2.new(1,-28-ck,0,16),Text=cb.Title or'Notification',TextSize=14,TextColor3=cd,Parent=cj})local cl=ai('TextButton',{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,6,0,-5),Size=UDim2.fromOffset(24,24),BackgroundTransparency=1,Text='\u{d7}',TextColor3=z.Muted,TextSize=22,FontFace=D.Bold,AutoButtonColor=false,Parent=cj})cl.MouseEnter:Connect(function()ah(cl,{TextColor3=z.Text},0.15)end)cl.MouseLeave:Connect(function()ah(cl,{TextColor3=z.Muted},0.2)end)if cb.Content then am({Position=UDim2.fromOffset(ck,21),Size=UDim2.new(1,-ck,0,0),AutomaticSize=Enum.AutomaticSize.Y,Text=cb.Content,TextSize=13,FontFace=D.Regular,TextColor3=z.Muted,TextWrapped=true,TextTruncate=Enum.TextTruncate.None,TextYAlignment=Enum.TextYAlignment.Top,Parent=cj})end local cm=ai('Frame',{AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,16,1,-8),Size=UDim2.new(1,-32,0,3),BackgroundColor3=z.Surface3,BorderSizePixel=0,Parent=ch})aj(cm,UDim.new(1,0))local cn=ai('Frame',{Size=UDim2.fromScale(1,1),BackgroundColor3=z.Accent,BorderSizePixel=0,Parent=cm})aj(cn,UDim.new(1,0))task.defer(function()if ce.Parent then ah(ce,{Size=UDim2.new(1,0,0,ch.AbsoluteSize.Y)},0.3,Enum.EasingStyle.Quint)end end)ah(cf,{Position=UDim2.fromOffset(0,0)},0.5,Enum.EasingStyle.Back)ah(ch,{GroupTransparency=0},0.3)ah(cg,{ImageTransparency=0.6},0.4)ah(cn,{Size=UDim2.fromScale(0,1)},cc,Enum.EasingStyle.Linear)local co=false local function cp()if co then return end co=true for cq,cr in ipairs(self._toasts)do if cr==cp then table.remove(self._toasts,cq)break end end ah(cf,{Position=UDim2.fromOffset(320,0)},0.3,Enum.EasingStyle.Quint)ah(ch,{GroupTransparency=1},0.2)ah(ci,{Transparency=1},0.15)ah(cg,{ImageTransparency=1},0.2)task.delay(0.22,function()ce.ClipsDescendants=true ah(ce,{Size=UDim2.new(1,0,0,-4)},0.22,Enum.EasingStyle.Quint)task.delay(0.24,function()ce:Destroy()end)end)end task.delay(cc,cp)cl.MouseButton1Click:Connect(cp)table.insert(self._toasts,cp)while#self._toasts>self.MaxNotifications do local cq=table.remove(self._toasts,1)cq()end return{Dismiss=cp}end function a2:Destroy()if self._destroyed then return end self._destroyed=true for cb,cc in ipairs(k.Windows)do if cc==self then table.remove(k.Windows,cb)break end end for cb,cc in ipairs(self._connections)do pcall(function()cc:Disconnect()end)end self._connections={}self._inputListeners={Began={},Changed={},Ended={},Render={}}self._frameSteps={}local cb=self.Gui local cc=false local function cd()if cc then return end cc=true if not pcall(cb.Destroy,cb)then pcall(function()cb.Enabled=false end)end end local ce,cf=pcall(function()if self._dialog then self._dialog.Close()end self:_closePopups()local ce=self._fitScale or 1 ah(self.Scale,{Scale=ce*0.92},0.22,Enum.EasingStyle.Quint)self:_fade(1,0.2)ah(self.BodyStroke,{Transparency=1},0.12)ah(self.Shadow,{ImageTransparency=1},0.2)if self.MiniBar and self.MiniBar.Visible then ah(self.MiniBar,{GroupTransparency=1},0.18)end if self._backdrop then self._weatherField.Visible=false ah(self._backdropTintFrame,{BackgroundTransparency=1},0.2)ah(self._backdropHeat,{BackgroundTransparency=1},0.2)end for cf,cg in ipairs({self.ToggleButton,self.OpenButton})do if typeof(cg)=='Instance'and cg:IsA('GuiObject')then ah(cg,{Size=UDim2.fromOffset(0,0)},0.2,Enum.EasingStyle.Quint)end end end)if not ce then warn([[[AirFlow] unload animation failed, removing the window directly: ]]..tostring(cf))cd()return end task.delay(0.24,cd)end a2.Unload=a2.Destroy function k:Destroy()for cb=#k.Windows,1,-1 do local cc=k.Windows[cb]if cc then cc:Destroy()end end end k.Unload=k.Destroy local cb=getthreadidentity or getidentity or get_thread_identity or(syn and syn.get_thread_identity)local cc=setthreadidentity or setidentity or set_thread_identity or(syn and syn.set_thread_identity)local cd=nil if cb then local ce,cf=pcall(cb)if ce and type(cf)=='number'then cd=cf end end local function ce()local cf=k.Windows[#k.Windows]local cg=cf and cf.Gui if typeof(cg)~='Instance'then return false end return not pcall(function()return cg.Name end)end local cf={}d.Heartbeat:Connect(function()if#cf==0 then return end local cg=cf cf={}for ch,ci in ipairs(cg)do ci()end end)local function cg(ch,...)local ci=table.pack(...)local cj=nil table.insert(cf,function()cj=table.pack(pcall(ch,table.unpack(ci,1,ci.n)))end)while cj==nil do task.wait()end if not cj[1]then error(cj[2],0)end return table.unpack(cj,2,cj.n)end local ch=setmetatable({},{__mode='k'})local ci local function cj(ck)return function(...)if ce()then if cc then pcall(cc,cd or 8)end if ce()then return ci(cg(ck,...))end end return ci(ck(...))end end function ci(...)for ck=1,select('#',...)do local cl=select(ck,...)if type(cl)=='table'and not ch[cl]then local cm=getmetatable(cl)if cm~=a2 and cm~=aS then ch[cl]=true for cn,co in pairs(cl)do if type(cn)=='string'and type(co)=='function'and cn:sub(1,1)~='_'then cl[cn]=cj(co)elseif type(cn)=='number'and type(co)=='table'then ci(co)end end end end end return...end for ck,cl in ipairs({k,a2,aS})do for cm,cn in pairs(cl)do if type(cm)=='string'and type(cn)=='function'and cm:sub(1,1)~='_'then cl[cm]=cj(cn)end end end return k end)()return a
]====])()
end


	tbl6.SendNotify = function(arg, arg2, arg3, arg4, arg5, arg6)
		pcall(function()
			if lua4 and lua4.Notification and lua4.Notification.Notify then
				lua4.Notification:Notify({ Title = arg2, Description = arg3, Buttons = arg5, Id = arg6 }, { Time = arg4 or 5 })
			end
		end)
	end

	local name = nil
	local v19 = nil
	local fn12 = nil
	local position = nil
	local humanoidRootPart2 = nil

	local function fn13()
		if humanoidRootPart2 then
			if typeof(humanoidRootPart2) == "Instance" then
				if humanoidRootPart2.Parent and humanoidRootPart2:IsDescendantOf(workspace) then
					local isModel = humanoidRootPart2:IsA("Model") and humanoidRootPart2 or humanoidRootPart2.Parent
					isModel = isModel and isModel:FindFirstChildOfClass("Humanoid")

					if not isModel or isModel.Health > 0 then
						if humanoidRootPart2:IsA("BasePart") then
							return humanoidRootPart2.Position
						end

						if humanoidRootPart2:IsA("Model") then
							local humanoidRootPart3 = humanoidRootPart2:FindFirstChild("HumanoidRootPart") or humanoidRootPart2:FindFirstChild("Head") or humanoidRootPart2.PrimaryPart
							if humanoidRootPart3 then
								return humanoidRootPart3.Position
							end
						end
					else
						humanoidRootPart2 = nil
					end
				else
					humanoidRootPart2 = nil
				end
			elseif typeof(humanoidRootPart2) == "Vector3" then
				return humanoidRootPart2
			end
		end

		if position then
			if typeof(position) == "Instance" then
				if position.Parent and position:IsDescendantOf(workspace) then
					local isModel = position:IsA("Model") and position or position.Parent
					isModel = isModel and isModel:FindFirstChildOfClass("Humanoid")

					if not isModel or isModel.Health > 0 then
						if position:IsA("BasePart") then
							return position.Position
						end

						if position:IsA("Model") then
							local humanoidRootPart3 = position:FindFirstChild("HumanoidRootPart") or position:FindFirstChild("Head") or position.PrimaryPart
							if humanoidRootPart3 then
								return humanoidRootPart3.Position
							end
						end
					else
						position = nil
					end
				else
					position = nil
				end
			else
				if typeof(position) == "Vector3" then
					return position
				end

				if typeof(position) == "CFrame" then
					return position.Position
				end
			end
		end

		local enableAimbot = tbl

		if tbl then
			enableAimbot = tbl.EnableAimbot or tbl.Aimbot
		end

		if enableAimbot and fn12 then
			local v20 = fn12()

			if v20 and v20.Character and v20.Character:IsDescendantOf(workspace) then
				local character2 = v20.Character
				local humanoid2 = character2:FindFirstChildOfClass("Humanoid")

				if not humanoid2 or humanoid2.Health > 0 then
					local humanoidRootPart3 = character2:FindFirstChild("HumanoidRootPart") or character2:FindFirstChild("Head") or character2.PrimaryPart
					if humanoidRootPart3 then
						return humanoidRootPart3.Position
					end
				end
			end
		end

		return nil
	end

	local v20 = getrawmetatable(game)
	local namecall = v20.__namecall
	setreadonly(v20, false)

	v20.__namecall = newcclosure(function(arg, ...)
		local v21 = table.pack(...)
		local v22 = getnamecallmethod()
		local tbl8 = { ... }

		if not checkcaller() and (v22 == "FireServer" or v22 == "InvokeServer") then
			local v23 = fn13()

			if v23 and typeof(tbl8[1]) ~= "boolean" then
				for i = 1, math.min(6, #tbl8) do
					local v24 = tbl8[i]
					if typeof(v24) == "Vector3" then
						tbl8[i] = v23
						return namecall(arg, unpack(tbl8))
					end

					if typeof(v24) == "CFrame" then
						tbl8[i] = CFrame.new(v24.Position, v23)
						return namecall(arg, unpack(tbl8))
					end
				end
			end
		end

		return namecall(arg, table.unpack(v21, 1, v21.n))
	end)

	NPCPos = function(arg, arg2)
		local n = level and level.Value or 1

		local function fn14(arg3, arg4)
			if typeof(arg3) == "Instance" then
				if arg3:IsA("BasePart") then
					return arg3.CFrame
				end

				if arg3:IsA("Model") then
					return arg3:GetPivot()
				end
			else
				if typeof(arg3) == "CFrame" then
					return arg3
				end

				if typeof(arg3) == "Vector3" then
					return CFrame.new(arg3)
				end
			end

			if arg4 and type(arg4) == "table" then
				if arg4.CFrame and typeof(arg4.CFrame) == "CFrame" then
					return arg4.CFrame
				end

				if arg4.Position and typeof(arg4.Position) == "Vector3" then
					return CFrame.new(arg4.Position)
				end

				if arg4.Position and typeof(arg4.Position) == "CFrame" then
					return arg4.Position
				end
			end

			return nil
		end

		if GuideModule and GuideModule.Data and GuideModule.Data.NPCList then
			pcall(function()
				if GuideModule.ChangeQuest and arg2 then
					GuideModule.ChangeQuest(arg2)
				end
			end)

			if arg2 then
				for k, v21 in next, GuideModule.Data.NPCList, nil do
					if v21 and v21.InternalQuestName and string.lower(v21.InternalQuestName) == string.lower(arg2) then
						local v22 = fn14(k, v21)
						if v22 then
							return v22
						end
					end
				end
			end

			for k, v21 in next, GuideModule.Data.NPCList, nil do
				if v21 and v21.Levels and table.find(v21.Levels, n) then
					local v22 = fn14(k, v21)
					if v22 then
						return v22
					end
				end
			end

			local str4

			if arg2 then
				str4 = arg2:gsub("Quest.*", ""):gsub("%d+", ""):lower()
			else
				str4 = arg2
			end

			str4 = str4 or ""
			local match = arg and arg:match("^(%a+)")
			local str5

			if match then
				str5 = arg:match("^(%a+)"):lower()
			else
				str5 = match
			end

			str5 = str5 or ""

			for k, v21 in next, GuideModule.Data.NPCList, nil do
				if v21 and type(v21) == "table" then
					local str6 = tostring(v21.NPCName or ""):lower()
					local str7 = tostring(v21.InternalQuestName or ""):lower()

					if str4 ~= "" and (str6:find(str4, 1, true) or str7:find(str4, 1, true)) or str5 ~= "" and #str5 >= 4 and str6:find(str5, 1, true) then
						local v22 = fn14(k, v21)
						if v22 then
							return v22
						end
					end
				end
			end

			local lastClosestNPC = GuideModule.Data.LastClosestNPC

			if lastClosestNPC then
				for k, v21 in next, GuideModule.Data.NPCList, nil do
					if v21 and v21.NPCName == lastClosestNPC then
						local v22 = fn14(k, v21)
						if v22 then
							return v22
						end
					end
				end
			end
		end

		local function fn15(arg3)
			if not arg3 then
				return nil
			end
			local str4 = arg2

			if arg2 then
				str4 = arg2:gsub("Quest.*", ""):gsub("%d+", ""):lower()
			end

			str4 = str4 or ""
			local match = arg and arg:match("^(%a+)")

			if match then
				match = arg:match("^(%a+)"):lower()
			end

			match = match or ""
			local v21 = next
			local children, v22 = arg3:GetChildren()

			for _, v23 in v21, children, v22 do
				local str5 = v23.Name:lower()
				local flag4

				if str4 ~= "" and str5:find(str4, 1, true) and (str5:find("quest") or str5:find("giver")) then
					flag4 = true
				elseif match ~= "" and #match >= 4 and str5:find(match, 1, true) then
					flag4 = true
				else
					local pos = str5:find("quest") and arg2 and str5:find(arg2:lower():gsub("quest.*", ""))
					flag4 = false

					if pos then
						flag4 = true
					end
				end

				if flag4 then
					local humanoidRootPart3 = v23:FindFirstChild("HumanoidRootPart") or v23.PrimaryPart
					if humanoidRootPart3 then
						return humanoidRootPart3.CFrame
					end
					return v23:GetPivot()
				end
			end

			return nil
		end

		local v21 = fn15(v2:FindFirstChild("NPCs")) or fn15(v4:FindFirstChild("NPCs"))
		if v21 then
			return v21
		end

		if arg then
			if not utilities.SpawnCache or not utilities.SpawnCache[arg] then
				local fortBuilderReplicatedSpawnPositi = v4:FindFirstChild("FortBuilderReplicatedSpawnPositionsFolder")

				if fortBuilderReplicatedSpawnPositi then
					local v22 = next
					local children, v23 = fortBuilderReplicatedSpawnPositi:GetChildren()

					for _, v24 in v22, children, v23 do
						if v24:IsA("BasePart") then
							utilities.SpawnCache = utilities.SpawnCache or {}
							utilities.SpawnCache[v24.Name] = utilities.SpawnCache[v24.Name] or {}
							table.insert(utilities.SpawnCache[v24.Name], v24.CFrame)
						end
					end
				end
			end

			local spawnCache = utilities.SpawnCache and utilities.SpawnCache[arg]
			if spawnCache and #spawnCache > 0 then
				return spawnCache[1]
			end
		end

		if arg then
			local enemies2 = utilities:GetEnemies(arg)
			local humanoidRootPart3

			if enemies2 then
				humanoidRootPart3 = enemies2:FindFirstChild("HumanoidRootPart") or enemies2.PrimaryPart
			else
				humanoidRootPart3 = enemies2
			end

			if humanoidRootPart3 then
				return humanoidRootPart3.CFrame
			end
		end

		return nil
	end

	local n = 0
	local v21 = nil

	GetQuest = function()
		local v22 = CheckQuest()
		if not v22 or not v22[2] or v22[2] == "" then
			return
		end
		local v23 = v22[1]
		local v24 = v22[2]
		local v25 = v22[3]
		if HasActiveQuest() then
			return
		end

		if tbl.BypassGetQuest then
			tbl6:FireInvoke("StartQuest", v24, v25)

			if tbl.QuestDebounce then
				n = tick()
				v21 = v24
			end

			task.wait(0.3)

			if tbl.AutoSetSpawnPoint then
				tbl6:FireInvoke("SetSpawnPoint")
			end

			return
		end

		local v26 = NPCPos(v23, v24)
		if not v26 then
			return
		end

		if utilities:GetDistance(v26) <= 25 then
			tbl6:FireInvoke("StartQuest", v24, v25)

			if tbl.QuestDebounce then
				n = tick()
				v21 = v24
			end

			task.wait(0.3)
		elseif v18.Character and v18.Character:FindFirstChild("HumanoidRootPart") then
			local position2 = v18.Character.HumanoidRootPart.Position
			local position3 = typeof(v26) == "CFrame" and v26.Position or typeof(v26) == "Vector3" and v26 or v26.Position
			tweenManager:topos(CFrame.new(position3 - ((position3 - position2).Magnitude > 5 and (position3 - position2).Unit * 5 or Vector3.zero)))
		else
			tweenManager:topos(v26)
		end

		if tbl.AutoSetSpawnPoint then
			tbl6:FireInvoke("SetSpawnPoint")
		end
	end

	local tbl8 = {
		["Blox Fruit"] = { tooltip = "Blox Fruit", keys = "BloxFruitKeys", delay = "BloxFruitDelay" },
		Melee = { tooltip = "Melee", keys = "MeleeKeys", delay = "MeleeDelay" },
		Sword = { tooltip = "Sword", keys = "SwordKeys", delay = "SwordDelay" },
		Gun = { tooltip = "Gun", keys = "GunKeys", delay = "GunDelay" },
	}

	local function fn14()
		if not tbl.AutoSkills then
			return
		end

		if not humanoid then
			return
		end
		local selectSkills = tbl.SelectSkills
		local tbl9 = type(selectSkills) == "table" and selectSkills or { selectSkills }

		for _, v22 in next, tbl9, nil do
			local v23 = tbl8[v22]

			if v23 then
				local character2 = v18.Character
				character2 = character2 and character2:FindFirstChildWhichIsA("Tool")

				if not character2 or character2.ToolTip ~= v23.tooltip then
					local v24 = next
					local children, v25 = v18.Backpack:GetChildren()

					for _, v26 in v24, children, v25 do
						if v26:IsA("Tool") and v26.ToolTip == v23.tooltip then
							humanoid:EquipTool(v26)
							task.wait(0.5)
							break
						end
					end
				end

				local n2 = (tbl[v23.delay] or 300) / 1000
				local v24 = tbl[v23.keys]
				local tbl10 = type(v24) == "table" and v24 or { v24 }

				for _, v25 in next, tbl10, nil do
					local flag4 = typeof(v25) == "EnumItem" and v25 or Enum.KeyCode[v25]

					if flag4 then
						local n3 = (tbl["HoldTime_" .. (typeof(v25) == "EnumItem" and v25.Name or tostring(v25))] or 0) / 1000
						v8:SendKeyEvent(true, flag4, false, game)

						if n3 > 0 then
							task.wait(n3)
						else
							task.wait()
						end

						v8:SendKeyEvent(false, flag4, false, game)
						task.wait(n2)
					end
				end
			end
		end
	end

	checkv3boss = function()
		return utilities:CheckMon("Diamond") or utilities:CheckMon("Orbitus") or utilities:CheckMon("Jeremy")
	end

	EquipSword = function(arg)
		if not v18.Character:FindFirstChild(arg) then
			tbl6:FireInvoke("LoadItem", arg)
		end
	end

	PostWebhook = function(arg, arg2)
		if not arg or arg == "" or typeof(arg) ~= "string" or not arg:find("http") then
			return
		end

		task.spawn(function()
			pcall(function()
				fn2({
					Url = arg,
					Method = "POST",
					Headers = { ["Content-Type"] = "application/json" },
					Body = typeof(arg2) == "table" and v9:JSONEncode(arg2) or tostring(arg2),
				})
			end)
		end)
	end

	WeeboLogs = function(arg, arg2)
		local tbl9 = arg2 or {}
		local str4 = ">>> **User:** " .. v18.Name .. "\n**Event:** " .. arg

		if tbl9.Position then
			str4 ..= "\n**Distance:** " .. math.floor(v18:DistanceFromCharacter(tbl9.Position)) .. "m"
		end

		if tbl9.Extra then
			str4 ..= "\n" .. tbl9.Extra
		end

		local tbl10 = { { name = "Event Details", value = str4, inline = true } }

		if tbl9.Field2 then
			table.insert(tbl10, {
				name = tbl9.Field2.name or "Info",
				value = "```\n" .. tostring(tbl9.Field2.value) .. "\n```",
				inline = false,
			})
		end

		local flag4 = tbl and tbl.WebhookPingId and tbl.WebhookPingId ~= ""
		local str5 = nil

		if flag4 then
			if tbl.WebhookPingOnEvents and (arg:find("Mirage") or arg:find("Kitsune") or arg:find("Prehistoric")) then
				str5 = "<@" .. tbl.WebhookPingId .. ">"
			else
				local webhookPingOnMythical = tbl.WebhookPingOnMythical

				if webhookPingOnMythical then
					webhookPingOnMythical = tostring(tbl9.Extra):find("Dragon") or tostring(tbl9.Extra):find("Kitsune") or tostring(tbl9.Extra):find("Leopard") or tostring(tbl9.Extra):find("T-Rex") or tostring(tbl9.Extra):find("Mammoth") or tostring(tbl9.Extra):find("Dough")
				end

				str5 = nil

				if webhookPingOnMythical then
					str5 = "<@" .. tbl.WebhookPingId .. ">"
				end
			end
		end

		return {
			content = str5,
			embeds = {
				{
					type = "rich",
					color = 8202738,
					fields = tbl10,
					thumbnail = {
						url = "https://cdn.discordapp.com/attachments/1262751352791236620/1505931000948068513/Screenshot_2026-04-18_235959.png?ex=6a0c6b09&is=6a0b1989&hm=f43a97cbb0b52c83e79ef0247dac0e986d46d7455506a50e106993d36c1dea4b&",
					},
					timestamp = DateTime.now():ToIsoDate(),
				},
			},
		}
	end

	local function fn15(arg)
		local v22, v23, v24 = string.match(tostring(arg), "^([^%d]*%d)(%d*)(.-)$")
		if not v22 then
			return tostring(arg)
		end
		return v22 .. v23:reverse():gsub("(%d%d%d)", "%1,"):reverse() .. v24
	end

	local function fn16(arg)
		local n2 = math.floor(arg % 60)
		local n3 = math.floor(arg / 60 % 60)
		return string.format("%02d:%02d:%02d", math.floor(arg / 3600), n3, n2)
	end

	local function fn17()
		if not v18.Character then
			return "None"
		end
		local tool = v18.Character:FindFirstChildOfClass("Tool")
		if tool then
			return tool.Name .. " (" .. (tool.ToolTip ~= "" and tool.ToolTip or "Weapon") .. ")"
		end
		return "None"
	end

	local function fn18()
		local tbl9 = {}

		for k in next, {
			{ "AutoFarmLevel", "Level Farm" },
			{ "AutoBone", "Bone Farm" },
			{ "AutoCakePrince", "Cake Prince" },
			{ "AutoDoughKing", "Dough King" },
			{ "AutoTaskEliteHunter", "Elite Hunter" },
			{ "AutoChest", "Chest Farm" },
			{ "AutoMaterial", "Material Farm" },
			{ "AutoRaid", "Raid / Dungeon" },
			{ "AutoTrialDracoTP", "Draco Trial" },
			{ "AutoSeaEvents", "Sea Events" },
			{ "AutoFish", "Fish Farm" },
			{ "AutoTTK", "True Triple Katana" },
			{ "AutoSoulReaper", "Soul Reaper" },
			{ "AutoFactoryRaid", "Factory Raid" },
			{ "AutoFarmPirateRaid", "Pirate Raid" },
			{ "AutoKaitun", "Quantum Kaitun" },
			{ "AutoFindLeviatan", "Leviathan Hunt" },
		}, nil do
			if tbl[f[1]] then
				table.insert(tbl9, "[ON] " .. f[2])
			end
		end

		if #tbl9 == 0 then
			return "None (Idle)"
		end
		return table.concat(tbl9, "\n")
	end

	tbl2.Webhook.SendDataLog = function(arg, arg2, arg3)
		local dataLogWebhookUrl = tbl.DataLogWebhookUrl and tbl.DataLogWebhookUrl ~= "" and tbl.DataLogWebhookUrl or tbl.Webhook
		if not dataLogWebhookUrl or dataLogWebhookUrl == "" or typeof(dataLogWebhookUrl) ~= "string" or not dataLogWebhookUrl:find("http") then
			return
		end
		local n2 = level and level.Value or 0
		local n3 = beli and beli.Value or 0
		local n4 = fragments and fragments.Value or 0
		local n5 = math.max(0, n2 - tbl2.Runtime.StartLevel)
		local n6 = math.max(0, n3 - tbl2.Runtime.StartBeli)
		local n7 = math.max(0, n4 - tbl2.Runtime.StartFragments)
		local str4 = flag and "Sea 1 (Old World)" or flag2 and "Sea 2 (Dressrosa)"
		local str5

		if str4 then
			str5 = str4
		else
			local v22 = flag3

			if flag3 then
				str5 = "Sea 3 (Zou)"
			else
				str5 = v22
			end
		end

		str5 = str5 or "Unknown Sea"
		local str6 = v18:FindFirstChild("leaderstats") and v18.leaderstats:FindFirstChild("Bounty/Honor") and v18.leaderstats["Bounty/Honor"].Value or "N/A"
		local activeFunction = tbl6.ActiveFunction or "Idle"
		local startTime = tbl2.Runtime.StartTime
		local v22 = fn16(tick() - startTime)
		local n8 = math.floor(v2:GetRealPhysicsFPS())
		local n9 = 0

		pcall(function()
			n9 = math.floor(tonumber(v14.Network.ServerStatsItem["Data Ping"]:GetValueString():match("%d+")) or 0)
		end)

		local tbl9 = {}

		local tbl10 = {
			name = "Player Profile",
			value = "**User:** " .. v18.Name .. " (`" .. v18.UserId .. "`)\n**Sea:** " .. str5 .. "\n**Bounty/Honor:** " .. fn15(str6),
			inline = true,
		}

		local tbl11 = {
			name = "Statistics",
			value = "**Level:** " .. fn15(n2) .. " *(+" .. fn15(n5) .. ")*\n**Beli:** $" .. fn15(n3) .. " *(+$" .. fn15(n6) .. ")*\n**Fragments:** Frags: " .. fn15(n4) .. " *(+" .. fn15(n7) .. ")*",
			inline = true,
		}

		local tbl12 = {
			name = "Equipment & Status",
			value = "**Active Farm:** `" .. activeFunction .. "`\n**Equipped:** " .. fn17() .. "\n**Elapsed Time:** " .. v22 .. "\n**Performance:** " .. n8 .. " FPS | " .. n9 .. " ms",
			inline = false,
		}

		tbl9[1] = tbl10
		tbl9[2] = tbl11
		tbl9[3] = tbl12

		if tbl.SendWebhookInventory ~= false then
			local tbl13 = {}
			local tbl14 = {}
			local tbl15 = {}
			local tbl16 = {}
			local tbl17 = {}

			pcall(function()
				local response = Net:RemoteFunction("GetAllItemValues"):InvokeServer()

				if response and typeof(response) == "table" then
					local tbl18 = {}

					for _, v23 in next, response, nil do
						local str7 = tostring(v23.ItemId) .. "_" .. tostring(v23.NetworkedUID)
						tbl18[str7] = tbl18[str7] or { ItemId = v23.ItemId, UID = v23.NetworkedUID, Attributes = {} }

						if v23.Value ~= nil then
							tbl18[str7].Attributes[v23.Key] = v23.Value
						end
					end

					for _, v23 in next, tbl18, nil do
						local attributes = v23.Attributes

						if attributes.IsOwned == true or attributes.Quantity and attributes.Quantity > 0 then
							local ok, result = pcall(function()
								return ItemConfig.match(v23.ItemId)
							end)

							local isOk = ok and result and result.isOk and result:isOk()
							local str7 = ""

							if isOk then
								local v24 = result:unwrap()

								if v24 and v24.Index and v24.Index.DebugLabel then
									str7 = tostring(v24.Index.DebugLabel)
								end
							end

							local str8 = (str7:match("^(.-)%s*%[") or str7):gsub("^%-%-%s*", "")
							local match = str7:match("%[(.-)%]") or ""
							local quantity = attributes.Quantity or 1

							if match:find("PhysicalMoveset") or match:find("Fruit") then
								table.insert(tbl13, (str8:match("^(.-)%-") or str8) .. (quantity > 1 and " (x" .. quantity .. ")" or ""))
							elseif match:find("Accessory") then
								table.insert(tbl16, str8)
							elseif match:find("Material") then
								table.insert(tbl17, str8 .. " (" .. quantity .. ")")
							end
						end
					end
				end
			end)

			pcall(function()
				local response = commF:InvokeServer("getInventoryWeapons")

				if response and typeof(response) == "table" then
					for k in next, response, nil do
						if w.Type == "Sword" or not w.Type then
							table.insert(tbl14, w.Name)
						elseif w.Type == "Gun" then
							table.insert(tbl15, w.Name)
						end
					end
				end
			end)

			table.sort(tbl13)
			table.sort(tbl14)
			table.sort(tbl17)
			local str7 = #tbl13 > 0 and table.concat(tbl13, ", ") or "None"

			if #str7 > 900 then
				str7 = str7:sub(1, 897) .. "..."
			end

			table.insert(tbl9, {
				name = "Fruit Storage (" .. #tbl13 .. " Fruits)",
				value = "```\n" .. str7 .. "\n```",
				inline = false,
			})

			local str8 = #tbl14 > 0 and table.concat(tbl14, ", ") or "None"

			if #str8 > 900 then
				str8 = str8:sub(1, 897) .. "..."
			end

			table.insert(tbl9, { name = "Owned Swords (" .. #tbl14 .. ")", value = "```\n" .. str8 .. "\n```", inline = false })

			if #tbl17 > 0 then
				local str9 = table.concat(tbl17, ", ")

				if #str9 > 900 then
					str9 = str9:sub(1, 897) .. "..."
				end

				table.insert(tbl9, { name = "Materials (" .. #tbl17 .. ")", value = "```\n" .. str9 .. "\n```", inline = false })
			end
		end

		if tbl.SendWebhookFarmsAll then
			table.insert(tbl9, { name = "Farms All Status", value = "```\n" .. fn18() .. "\n```", inline = false })
		end

		if arg3 then
			table.insert(tbl9, { name = "Log Details", value = arg3, inline = false })
		end

		PostWebhook(dataLogWebhookUrl, {
			embeds = {
				{
					title = arg2 or "Quantum Onyx - Blox Fruit Data Log",
					type = "rich",
					color = 3066993,
					fields = tbl9,
					thumbnail = {
						url = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. v18.UserId .. "&width=420&height=420&format=png",
					},
					footer = { text = "Quantum Onyx | " .. os.date("%X") },
					timestamp = DateTime.now():ToIsoDate(),
				},
			},
		})

		tbl2.Runtime.LastDataLogTick = tick()
	end

	tbl2.Webhook.LogError = function()
	end

	local tbl9 = {}

	tbl6.GetPedestal = function()
		if not map:FindFirstChild("Turtle") or not map.Turtle:FindFirstChild("Cursed") then
			return nil
		end
		local cursed = map.Turtle.Cursed
		if tbl9.Evil == 3 and cursed:FindFirstChild("Pedestal2") then
			return cursed.Pedestal2
		end

		if tbl9.Good == 3 and cursed:FindFirstChild("Pedestal1") then
			return cursed.Pedestal1
		end

		if tbl9.Evil == 4 and tbl9.Good == 4 and cursed:FindFirstChild("Pedestal3") then
			return cursed.Pedestal3
		end
		return nil
	end

	tbl6.CDKProgress = function()
		local CDKQuest = tbl6:FireInvoke("CDKQuest", "Progress")
		if type(CDKQuest) ~= "table" then
			return "None"
		end
		local evil = CDKQuest.Evil or -2
		local good = CDKQuest.Good or -2
		tbl9.Evil = evil
		tbl9.Good = good
		tbl9.Finished = CDKQuest.Finished or false
		local flag4 = CDKQuest.Finished == true
		local flag5

		if flag4 then
			flag5 = flag4
		else
			flag5 = evil == 4 and good == 4
		end

		if flag5 then
			return "Alucard Boss"
		end

		if good == 0 or good == -3 then
			return "Boat Quest"
		end

		if good == 1 or good == -4 then
			return "Raid Quest"
		end

		if good == 2 or good == -5 then
			return "Heavenly Quest"
		end

		if good == 3 then
			return "Burn Tushita Scroll"
		end

		if evil == 0 or evil == -3 then
			return "Pain Quest"
		end

		if evil == 1 or evil == -4 then
			return "Haze Quest"
		end

		if evil == 2 or evil == -5 then
			return "Hell Quest"
		end

		if evil == 3 then
			return "Burn Yama Scroll"
		end

		if good == -2 and evil == -2 then
			local Tushita = utilities:CheckToolName("Tushita")

			if not Tushita then
				Tushita = (utilities:CheckInventory("Moveset", "Tushita") or 0) >= 350
			end

			if Tushita then
				return "Start Tushita"
			end
			return "Start Yama"
		end

		if good == -2 then
			return "Start Tushita"
		end

		if evil == -2 then
			return "Start Yama"
		end
		return "None"
	end

	local function fn19(arg)
		for _, v22 in ipairs(arg) do
			sethiddenproperty(v18, "SimulationRadius", math.huge)

			if v22:FindFirstChild("Humanoid") then
				v22.Humanoid.Health = 0
			end

			if v22:FindFirstChild("HumanoidRootPart") then
				v22.HumanoidRootPart.CanCollide = false
			end
		end
	end

	RemoveEffects = function()
		return function()
			local container = v4.Effect.Container
			local CameraShaker = require(v4.Util.CameraShaker)
			local Death = require(container:FindFirstChild("Death"))
			local Respawn = require(container:FindFirstChild("Respawn"))
			local LevelUp = require(container:FindFirstChild("LevelUp"))

			hookfunction(Death, function()
			end)

			hookfunction(LevelUp, function()
			end)

			hookfunction(Respawn, function()
			end)

			CameraShaker:Stop()
		end
	end

	round = function(arg)
		return math.floor(arg + 0.5)
	end

	GetHeadshotImage = function(arg)
		return string.format("https://www.roblox.com/headshot-thumbnail/image?userId=%d&width=420&height=420&format=png", arg)
	end

	tbl6._ActiveESPs = tbl6._ActiveESPs or {}

	ClearESP = function(arg)
		for k, v22 in next, tbl6._ActiveESPs, nil do
			if not arg or v22.Category == arg then
				if v22.Folder and v22.Folder.Parent then
					pcall(function()
						v22.Folder:Destroy()
					end)
				end

				tbl6._ActiveESPs[k] = nil
			end
		end
	end

	AddESP = function(adornee, color, arg, arg2, arg3, arg4)
		if not adornee or adornee:FindFirstChild("ESPquantumONYX") then
			return
		end
		local folder = Instance.new("Folder", adornee)
		folder.Name = "ESPquantumONYX"
		tbl6._ActiveESPs[adornee] = { Folder = folder, Category = arg4 or "General" }
		local n2 = math.clamp(adornee.Size.Y / 2 + 2.2, 2.6, 40)

		if arg4 == "Player" then
			n2 = 2.4
		end

		local billboardGui = Instance.new("BillboardGui", folder)
		billboardGui.Name = "ESP_Billboard"
		billboardGui.Adornee = adornee
		billboardGui.Size = UDim2.new(0, 260, 0, arg3 and 42 or 26)
		billboardGui.StudsOffset = Vector3.new(0, n2, 0)
		billboardGui.AlwaysOnTop = true
		billboardGui.LightInfluence = 0
		billboardGui.MaxDistance = 100000
		billboardGui.ClipsDescendants = false
		local frame = Instance.new("Frame", billboardGui)
		frame.Name = "IconContainer"
		frame.Size = UDim2.new(0, 28, 0, 28)
		frame.Position = UDim2.new(0, 0, 0.5, -14)
		frame.BackgroundTransparency = 0.25
		frame.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
		Instance.new("UICorner", frame).CornerRadius = UDim.new(1, 0)
		local uiStroke = Instance.new("UIStroke", frame)
		uiStroke.Color = color or Color3.fromRGB(255, 255, 255)
		uiStroke.Thickness = 1.2
		local imageLabel = Instance.new("ImageLabel", frame)
		imageLabel.BackgroundTransparency = 1
		imageLabel.Size = UDim2.new(1, 0, 1, 0)
		imageLabel.Image = "rbxassetid://0"
		Instance.new("UICorner", imageLabel).CornerRadius = UDim.new(1, 0)
		local frame2 = Instance.new("Frame", billboardGui)
		frame2.Name = "InfoContainer"
		frame2.BackgroundTransparency = 1
		frame2.Position = UDim2.new(0, 0, 0, 0)
		frame2.Size = UDim2.new(1, 0, 1, 0)
		frame2.ClipsDescendants = false
		local textLabel = Instance.new("TextLabel", frame2)
		textLabel.Name = "NameLabel"
		textLabel.BackgroundTransparency = 1
		textLabel.TextSize = 12
		textLabel.Font = Enum.Font.GothamBold
		textLabel.TextStrokeTransparency = 0.2
		textLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
		textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
		textLabel.RichText = true
		local frame3 = nil
		local frame4 = nil
		local uiStroke2 = nil
		local textLabel2 = nil
		local frame5 = nil
		local frame6 = nil
		local uiStroke3 = nil
		local textLabel3 = nil

		if arg3 then
			textLabel.Size = UDim2.new(1, 0, 0, 16)
			textLabel.Position = UDim2.new(0, 0, 0, 1)
			textLabel.TextYAlignment = Enum.TextYAlignment.Center
			textLabel.TextXAlignment = Enum.TextXAlignment.Left
			local frame7 = Instance.new("Frame", frame2)
			frame7.Name = "BarsContainer"
			frame7.BackgroundTransparency = 1
			frame7.Size = UDim2.new(0, 160, 0, 13)
			frame7.Position = UDim2.new(0, 0, 0, 19)
			frame7.ClipsDescendants = false
			frame3 = Instance.new("Frame", frame7)
			frame3.Name = "HealthBar"
			frame3.Size = UDim2.new(0, 76, 0, 13)
			frame3.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
			frame3.BackgroundTransparency = 0.3
			frame3.BorderSizePixel = 0
			frame3.ClipsDescendants = true
			Instance.new("UICorner", frame3).CornerRadius = UDim.new(0, 3)
			uiStroke2 = Instance.new("UIStroke", frame3)
			uiStroke2.Color = Color3.fromRGB(50, 255, 100)
			uiStroke2.Thickness = 0.8
			uiStroke2.Transparency = 0.4
			frame4 = Instance.new("Frame", frame3)
			frame4.Name = "Fill"
			frame4.Size = UDim2.new(1, 0, 1, 0)
			frame4.BackgroundColor3 = Color3.fromRGB(50, 255, 100)
			frame4.BackgroundTransparency = 0.35
			frame4.BorderSizePixel = 0
			Instance.new("UICorner", frame4).CornerRadius = UDim.new(0, 3)
			textLabel2 = Instance.new("TextLabel", frame3)
			textLabel2.Name = "HealthText"
			textLabel2.BackgroundTransparency = 1
			textLabel2.Size = UDim2.new(1, 0, 1, 0)
			textLabel2.TextSize = 9
			textLabel2.Font = Enum.Font.GothamBold
			textLabel2.TextStrokeTransparency = 0.15
			textLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
			textLabel2.RichText = true
			frame5 = Instance.new("Frame", frame7)
			frame5.Name = "EnergyBar"
			frame5.Size = UDim2.new(0, 76, 0, 13)
			frame5.Position = UDim2.new(0, 80, 0, 0)
			frame5.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
			frame5.BackgroundTransparency = 0.3
			frame5.BorderSizePixel = 0
			frame5.ClipsDescendants = true
			Instance.new("UICorner", frame5).CornerRadius = UDim.new(0, 3)
			uiStroke3 = Instance.new("UIStroke", frame5)
			uiStroke3.Color = Color3.fromRGB(70, 180, 255)
			uiStroke3.Thickness = 0.8
			uiStroke3.Transparency = 0.4
			frame6 = Instance.new("Frame", frame5)
			frame6.Name = "Fill"
			frame6.Size = UDim2.new(1, 0, 1, 0)
			frame6.BackgroundColor3 = Color3.fromRGB(70, 180, 255)
			frame6.BackgroundTransparency = 0.35
			frame6.BorderSizePixel = 0
			Instance.new("UICorner", frame6).CornerRadius = UDim.new(0, 3)
			textLabel3 = Instance.new("TextLabel", frame5)
			textLabel3.Name = "EnergyText"
			textLabel3.BackgroundTransparency = 1
			textLabel3.Size = UDim2.new(1, 0, 1, 0)
			textLabel3.TextSize = 9
			textLabel3.Font = Enum.Font.GothamBold
			textLabel3.TextStrokeTransparency = 0.15
			textLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
			textLabel3.RichText = true
		else
			textLabel.Size = UDim2.new(1, 0, 1, 0)
			textLabel.Position = UDim2.new(0, 0, 0, 0)
			textLabel.TextYAlignment = Enum.TextYAlignment.Center
			textLabel.TextXAlignment = Enum.TextXAlignment.Center
		end

		local str4 = ""
		local str5 = ""

		task.spawn(function()
			while task.wait(0.1) do
				if not billboardGui or not billboardGui.Parent or not adornee or not adornee.Parent then
					tbl6._ActiveESPs[adornee] = nil
					break
				else
					pcall(function()
						local text = arg and arg() or ""

						if text ~= str4 then
							str4 = text
							textLabel.Text = text
						end

						if arg2 then
							local image = arg2() or ""

							if image ~= str5 then
								str5 = image

								if image ~= "" and image ~= "rbxassetid://0" then
									imageLabel.Image = image
									frame.Visible = true
									frame2.Position = UDim2.new(0, 34, 0, 0)
									frame2.Size = UDim2.new(1, -34, 1, 0)
									textLabel.TextXAlignment = Enum.TextXAlignment.Left
								else
									frame.Visible = false
									frame2.Position = UDim2.new(0, 0, 0, 0)
									frame2.Size = UDim2.new(1, 0, 1, 0)

									if not arg3 then
										textLabel.TextXAlignment = Enum.TextXAlignment.Center
									end
								end
							end
						elseif frame.Visible then
							frame.Visible = false
							frame2.Position = UDim2.new(0, 0, 0, 0)
							frame2.Size = UDim2.new(1, 0, 1, 0)

							if not arg3 then
								textLabel.TextXAlignment = Enum.TextXAlignment.Center
							end
						end

						if arg3 and frame3 then
							local v22, v23, v24, v25, v26, v27 = arg3()

							if v22 then
								frame3.Visible = true
								frame4.Size = UDim2.new(math.clamp(v22, 0, 1), 0, 1, 0)

								if v23 then
									frame4.BackgroundColor3 = v23
									uiStroke2.Color = v23
								end

								textLabel2.Text = v24 or ""
							else
								frame3.Visible = false
							end

							if v25 and frame5 then
								frame5.Visible = true
								frame6.Size = UDim2.new(math.clamp(v25, 0, 1), 0, 1, 0)

								if v26 then
									frame6.BackgroundColor3 = v26
									uiStroke3.Color = v26
								end

								textLabel3.Text = v27 or ""
							elseif frame5 then
								frame5.Visible = false
							end
						end
					end)
				end
			end
		end)
	end

	PlayerESP = function()
		if not tbl.ESPPlayer then
			return
		end
		local character2 = v18.Character

		if character2 then
			if not character2:FindFirstChild("Head") then
				character2:FindFirstChild("HumanoidRootPart")
			end
		end

		local v22 = next
		local players, v23 = v3:GetPlayers()

		for _, v24 in v22, players, v23 do
			if v24 ~= v18 and v24.Character then
				local head = v24.Character:FindFirstChild("Head") or v24.Character:FindFirstChild("HumanoidRootPart")
				local humanoid2 = v24.Character:FindFirstChildOfClass("Humanoid") or v24.Character:FindFirstChild("Humanoid")

				if head and humanoid2 and humanoid2.Health > 0 and not head:FindFirstChild("ESPquantumONYX") then
					local flag4 = v18.Team ~= nil and v24.Team ~= nil and v24.Team == v18.Team

					AddESP(head, flag4 and Color3.fromRGB(0, 255, 140) or Color3.fromRGB(255, 60, 60), function()
						local character3 = v18.Character

						if character3 then
							character3 = character3:FindFirstChild("Head") or character3:FindFirstChild("HumanoidRootPart")
						end

						local n2 = character3 and head and head.Parent and math.floor((character3.Position - head.Position).Magnitude) or 0
						local data2 = v24:FindFirstChild("Data")
						return string.format("<b>%s</b> <font color='rgb(255,215,0)'>[Lv. %s]</font> • <font color='rgb(210,210,210)'>%dm</font>", v24.DisplayName or v24.Name, data2 and data2:FindFirstChild("Level") and tostring(data2.Level.Value) or "?", n2)
					end, function()
						return GetHeadshotImage(v24.UserId)
					end, function()
						local character3 = v24.Character
						if not (character3 and character3:FindFirstChildOfClass("Humanoid")) then
							return 0, Color3.fromRGB(50, 255, 100), "", nil, nil, nil
						end
						local humanoid3 = character3:FindFirstChildOfClass("Humanoid")
						local n2 = math.floor(humanoid3.Health)
						local n3 = math.max(math.floor(humanoid3.MaxHealth), 1)
						local n4 = math.clamp(n2 / n3, 0, 1)
						local color = flag4 and Color3.fromRGB(0, 255, 140) or Color3.fromRGB(50, 255, 100)
						local str4 = string.format("%d/%d HP", n2, n3)
						local energy = character3:FindFirstChild("Energy")
						local n5, n6

						if energy and energy.Value ~= nil then
							n5 = math.floor(tonumber(energy.Value) or 0)
							n6 = math.max(tonumber(energy.MaxValue) or 100, 1)
						else
							local data2 = v24:FindFirstChild("Data")
							local level2 = data2 and data2:FindFirstChild("Stats") and data2.Stats:FindFirstChild("Melee") and data2.Stats.Melee:FindFirstChild("Level")
							n6 = 100
							n5 = 100

							if level2 then
								n6 = 100 + (tonumber(data2.Stats.Melee.Level.Value) or 1) * 5
								n5 = n6
							end
						end

						return n4, color, str4, math.clamp(n5 / n6, 0, 1), Color3.fromRGB(70, 180, 255), (string.format("%d/%d EN", n5, n6))
					end, "Player")
				end
			end
		end
	end

	local function fn20(player)
		if player == v18 then
			return
		end

		player.CharacterAdded:Connect(function()
			task.wait(0.4)

			if tbl.ESPPlayer then
				pcall(PlayerESP)
			end
		end)
	end

	for _, player in ipairs(v3:GetPlayers()) do
		fn20(player)
	end

	v3.PlayerAdded:Connect(fn20)

	IslandESP = function()
		if not tbl.ESPIsland then
			return
		end
		local head = v18.Character and v18.Character:FindFirstChild("Head")
		local v22 = next
		local children, v23 = worldOrigin.Locations:GetChildren()

		for _, v24 in v22, children, v23 do
			if v24:IsA("BasePart") and v24.Name ~= "Sea" and not v24:FindFirstChild("ESPquantumONYX") then
				AddESP(v24, Color3.fromRGB(100, 200, 255), function()
					return string.format("<b><font color='rgb(100,200,255)'>%s</font></b>\n<font color='rgb(200,200,200)'>%d studs</font>", v24.Name, head and math.floor((head.Position - v24.Position).Magnitude) or 0)
				end, nil, nil, "Island")
			end
		end
	end

	FruitESP = function()
		if not tbl.DevilFruitESP then
			return
		end
		local v22 = next
		local children, v23 = v2:GetChildren()

		for _, v24 in v22, children, v23 do
			if v24:IsA("Model") and string.find(v24.Name, "Fruit") then
				local handle = v24:FindFirstChild("Handle") or v24.PrimaryPart

				if handle and not handle:FindFirstChild("ESPquantumONYX") then
					local name2 = v24.Name == "Fruit" and "Spawned Fruit" or v24.Name

					AddESP(handle, Color3.fromRGB(255, 170, 0), function()
						local character2 = v18.Character

						if character2 then
							character2 = character2:FindFirstChild("Head") or character2:FindFirstChild("HumanoidRootPart")
						end

						return string.format("Fruit: <b><font color='rgb(255,170,0)'>%s</font></b>\n<font color='rgb(220,220,220)'>%d studs away</font>", name2, character2 and math.floor((character2.Position - handle.Position).Magnitude) or 0)
					end, nil, nil, "Fruit")
				end
			end
		end
	end

	ChestESP = function()
		if not tbl.ESPChest then
			return
		end
		local chestModels = v2:FindFirstChild("ChestModels")
		if not chestModels then
			return
		end
		local v22 = next
		local children, v23 = chestModels:GetChildren()

		for _, v24 in v22, children, v23 do
			local rootPart = v24:FindFirstChild("RootPart")

			if rootPart and not rootPart:FindFirstChild("ESPquantumONYX") then
				local str4 = v24.Name:lower()
				local color = Color3.fromRGB(255, 255, 255)
				local str5 = "rbxassetid://0"
				local str6 = "Chest"

				if str4:find("silver") then
					color = Color3.fromRGB(210, 210, 220)
					str5 = "rbxassetid://97335861533611"
					str6 = "Silver Chest"
				elseif str4:find("gold") then
					color = Color3.fromRGB(255, 215, 0)
					str5 = "rbxassetid://103232045481498"
					str6 = "Gold Chest"
				elseif str4:find("diamond") then
					color = Color3.fromRGB(0, 230, 255)
					str5 = "rbxassetid://103232045481498"
					str6 = "Diamond Chest"
				end

				AddESP(rootPart, color, function()
					local character2 = v18.Character

					if character2 then
						character2 = character2:FindFirstChild("Head") or character2:FindFirstChild("HumanoidRootPart")
					end

					return string.format("<b><font color='rgb(%d,%d,%d)'>%s</font></b>\n<font color='rgb(200,200,200)'>%d studs</font>", color.R * 255, color.G * 255, color.B * 255, str6, character2 and math.floor((character2.Position - rootPart.Position).Magnitude) or 0)
				end, function()
					return str5
				end, nil, "Chest")
			end
		end
	end

	local tbl10 = {
		["Yellow Star Berry"] = Color3.fromRGB(255, 220, 50),
		["Red Cherry Berry"] = Color3.fromRGB(255, 65, 65),
		["Purple Jelly Berry"] = Color3.fromRGB(190, 80, 255),
		["Pink Pig Berry"] = Color3.fromRGB(255, 130, 180),
		["Blue Icicle Berry"] = Color3.fromRGB(80, 210, 255),
		["Green Toad Berry"] = Color3.fromRGB(65, 235, 95),
		["Orange Berry"] = Color3.fromRGB(255, 145, 35),
		["White Cloud Berry"] = Color3.fromRGB(240, 240, 255),
	}

	local color = Color3.fromRGB(255, 105, 180)
	local quantumBerryAnchors = v2:FindFirstChild("Quantum_Berry_Anchors")

	if not quantumBerryAnchors then
		quantumBerryAnchors = Instance.new("Folder")
		quantumBerryAnchors.Name = "Quantum_Berry_Anchors"
		quantumBerryAnchors.Parent = v2
	end

	local tbl11 = {}

	BerryESP = function()
		if not tbl.ESP_Berries then
			ClearESP("Berry")

			for _, v22 in pairs(tbl11) do
				if v22 and v22.Parent then
					pcall(function()
						v22:Destroy()
					end)
				end
			end

			table.clear(tbl11)
			return
		end

		local tbl12 = {}

		for _, v22 in ipairs(v5:GetTagged("BerryBush")) do
			if v22 and v22.Parent then
				local parent = v22.Parent
				local attribute2 = parent:GetAttribute("CFrame") or parent:IsA("Model") and parent:GetPivot()
				local flag4 = false

				for _, child in ipairs(v22:GetChildren()) do
					if child:IsA("Model") or child:IsA("BasePart") then
						local proximityPrompt = child:FindFirstChildOfClass("ProximityPrompt") or child:FindFirstChildWhichIsA("ProximityPrompt", true)
						local actionText = proximityPrompt and proximityPrompt.ActionText ~= "" and proximityPrompt.ActionText or child.Name

						if actionText == "ProximityPrompt" or #actionText <= 1 then
							actionText = "Berry"
						end

						local isBasePart = child:IsA("BasePart") and child
						local meshPart

						if isBasePart then
							meshPart = isBasePart
						else
							meshPart = child:FindFirstChildOfClass("MeshPart") or child:FindFirstChildWhichIsA("BasePart") or child.PrimaryPart
						end

						if meshPart and not meshPart:FindFirstChild("ESPquantumONYX") then
							local v23 = tbl10[actionText] or color

							AddESP(meshPart, v23, function()
								local character2 = v18.Character
								local head = character2 and (character2:FindFirstChild("Head") or character2:FindFirstChild("HumanoidRootPart"))
								return string.format("Berry: <b><font color='rgb(%d,%d,%d)'>%s</font></b>\n<font color='rgb(220,220,220)'>%d studs</font>", v23.R * 255, v23.G * 255, v23.B * 255, actionText, head and math.floor((head.Position - meshPart.Position).Magnitude) or 0)
							end, nil, nil, "Berry")
						end

						flag4 = true
					end
				end

				if flag4 then
					for k in pairs(v22:GetAttributes()) do
						local str4 = parent.Name .. "_" .. k

						if tbl11[str4] then
							pcall(function()
								tbl11[str4]:Destroy()
							end)

							tbl11[str4] = nil
						end
					end
				else
					for k, v23 in pairs(v22:GetAttributes()) do
						if typeof(v23) == "string" and v23 ~= "" then
							local v24 = v23
							local str4 = parent.Name .. "_" .. k
							tbl12[str4] = true
							local attribute3 = parent:GetAttribute(k)
							local v25

							if attribute2 and attribute3 then
								v25 = attribute2:ToWorldSpace(attribute3)
							else
								local isModel = attribute3 and parent:IsA("Model")
								v25 = nil

								if isModel then
									v25 = parent:GetPivot():ToWorldSpace(attribute3)
								end
							end

							if v25 then
								local part = tbl11[str4]

								if not part or not part.Parent then
									part = Instance.new("Part")
									part.Name = "BerryAnchor_" .. v24
									part.Size = Vector3.new(1.2, 1.2, 1.2)
									part.Transparency = 1
									part.CanCollide = false
									part.Anchored = true
									part.CFrame = v25
									part.Parent = quantumBerryAnchors
									tbl11[str4] = part
								else
									part.CFrame = v25
								end

								if part and not part:FindFirstChild("ESPquantumONYX") then
									local v26 = tbl10[v24] or color

									AddESP(part, v26, function()
										local character2 = v18.Character

										if character2 then
											character2 = character2:FindFirstChild("Head") or character2:FindFirstChild("HumanoidRootPart")
										end

										return string.format("Berry: <b><font color='rgb(%d,%d,%d)'>%s</font></b>\n<font color='rgb(220,220,220)'>%d studs</font>", v26.R * 255, v26.G * 255, v26.B * 255, v24, character2 and math.floor((character2.Position - part.Position).Magnitude) or 0)
									end, nil, nil, "Berry")
								end
							end
						end
					end
				end
			end
		end

		for k, v22 in pairs(tbl11) do
			if not tbl12[k] then
				if v22 and v22.Parent then
					pcall(function()
						v22:Destroy()
					end)
				end

				tbl11[k] = nil
			end
		end

		local v22 = next
		local children, v23 = v2:GetChildren()

		for _, v24 in v22, children, v23 do
			if v24:IsA("Tool") and (tbl10[v24.Name] or v24.Name:find("Berry")) then
				local handle = v24:FindFirstChild("Handle") or v24:FindFirstChildWhichIsA("BasePart")

				if handle and not handle:FindFirstChild("ESPquantumONYX") then
					local v25 = tbl10[v24.Name] or color

					AddESP(handle, v25, function()
						local character2 = v18.Character

						if character2 then
							character2 = character2:FindFirstChild("Head") or character2:FindFirstChild("HumanoidRootPart")
						end

						return string.format("Dropped Berry: <b><font color='rgb(%d,%d,%d)'>%s</font></b>\n<font color='rgb(220,220,220)'>%d studs</font>", v25.R * 255, v25.G * 255, v25.B * 255, v24.Name, character2 and math.floor((character2.Position - handle.Position).Magnitude) or 0)
					end, nil, nil, "Berry")
				end
			end
		end
	end

	RealFruitESP = function()
		if not tbl.ESP_RealFruits then
			return
		end

		for _, v22 in next, { "PineappleSpawner", "AppleSpawner", "BananaSpawner" }, nil do
			local v23 = v2:FindFirstChild(v22)

			if v23 and not v23:FindFirstChild("ESPquantumONYX") then
				local str4 = v22:gsub("Spawner", "")

				AddESP(v23, Color3.fromRGB(50, 205, 50), function()
					local character2 = v18.Character

					if character2 then
						character2 = character2:FindFirstChild("Head") or character2:FindFirstChild("HumanoidRootPart")
					end

					return string.format("Natural Fruit: <b><font color='rgb(50,205,50)'>%s</font></b>\n<font color='rgb(220,220,220)'>%d studs</font>", str4, character2 and math.floor((character2.Position - v23.Position).Magnitude) or 0)
				end, nil, nil, "RealFruit")
			end
		end

		local v22 = next
		local children, v23 = v2:GetChildren()

		for _, v24 in v22, children, v23 do
			if v24:IsA("Tool") and (v24.Name == "Pineapple" or v24.Name == "Apple" or v24.Name == "Banana") then
				local handle = v24:FindFirstChild("Handle") or v24

				if handle and handle:IsA("BasePart") and not handle:FindFirstChild("ESPquantumONYX") then
					AddESP(handle, Color3.fromRGB(50, 205, 50), function()
						local character2 = v18.Character

						if character2 then
							character2 = character2:FindFirstChild("Head") or character2:FindFirstChild("HumanoidRootPart")
						end

						return string.format("Natural Fruit: <b><font color='rgb(50,205,50)'>%s</font></b>\n<font color='rgb(220,220,220)'>%d studs</font>", v24.Name, character2 and math.floor((character2.Position - handle.Position).Magnitude) or 0)
					end, nil, nil, "RealFruit")
				end
			end
		end
	end

	MyBoatESP = function()
		if not tbl.ESPMyBoat then
			ClearESP("MyBoat")
			return
		end
		local boats2 = v2:FindFirstChild("Boats")
		if not boats2 then
			return
		end

		for _, child in ipairs(boats2:GetChildren()) do
			local owner = child:FindFirstChild("Owner")
			local str4 = ""

			if owner then
				if typeof(owner.Value) == "Instance" then
					str4 = owner.Value.Name
				else
					str4 = tostring(owner.Value or "")
				end
			end

			if str4 == v18.Name or owner and owner.Value == v18 then
				local primaryPart = child.PrimaryPart or child:FindFirstChildWhichIsA("VehicleSeat") or child:FindFirstChildWhichIsA("BasePart")

				if primaryPart and not primaryPart:FindFirstChild("ESPquantumONYX") then
					AddESP(primaryPart, Color3.fromRGB(0, 255, 180), function()
						local character2 = v18.Character

						if character2 then
							character2 = character2:FindFirstChild("Head") or character2:FindFirstChild("HumanoidRootPart")
						end

						local n2 = character2 and math.floor((character2.Position - primaryPart.Position).Magnitude) or 0
						local health = child:FindFirstChild("Health")
						return string.format("My Boat (%s)%s\n%d studs away", child.Name, health and string.format(" [%d HP]", health.Value) or "", n2)
					end, nil, nil, "MyBoat")
				end
			end
		end
	end

	local function fn21(arg, arg2)
		if not arg then
			return
		end
		local n2 = arg2 or 450
		local pivot = arg:GetPivot()

		if pivot.Position.Y < n2 - 10 then
			pcall(function()
				arg:PivotTo(CFrame.new(pivot.Position.X, n2, pivot.Position.Z))
			end)
		end

		local vehicleSeat = arg:FindFirstChildWhichIsA("VehicleSeat", true) or arg:FindFirstChild("VehicleSeat", true) or arg:FindFirstChildWhichIsA("Seat", true) or arg.PrimaryPart

		if vehicleSeat and vehicleSeat:IsA("BasePart") then
			local boatProtectBP = vehicleSeat:FindFirstChild("BoatProtectBP")

			if not boatProtectBP then
				local bodyPosition = Instance.new("BodyPosition")
				bodyPosition.Name = "BoatProtectBP"
				bodyPosition.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
				bodyPosition.P = 100000
				bodyPosition.D = 1000
				bodyPosition.Position = Vector3.new(pivot.Position.X, n2, pivot.Position.Z)
				bodyPosition.Parent = vehicleSeat
			else
				boatProtectBP.Position = Vector3.new(pivot.Position.X, n2, pivot.Position.Z)
			end

			local boatProtectBV = vehicleSeat:FindFirstChild("BoatProtectBV")

			if not boatProtectBV then
				local bodyVelocity = Instance.new("BodyVelocity")
				bodyVelocity.Name = "BoatProtectBV"
				bodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
				bodyVelocity.Velocity = Vector3.zero
				bodyVelocity.P = 100000
				bodyVelocity.Parent = vehicleSeat
			else
				boatProtectBV.Velocity = Vector3.zero
			end
		end
	end

	local function fn22(arg)
		if not arg then
			return
		end

		pcall(function()
			for _, descendant in ipairs(arg:GetDescendants()) do
				if descendant.Name == "BoatProtectBP" or descendant.Name == "BoatProtectBV" then
					descendant:Destroy()
				end
			end
		end)
	end

	local function fn23(arg)
		if not (arg and arg.Character and arg.Character:FindFirstChild("HumanoidRootPart") and arg.Character:FindFirstChild("Humanoid")) then
			return false
		end
		local humanoidRootPart3 = arg.Character.HumanoidRootPart
		if arg.Character:FindFirstChild("ForceField") ~= nil then
			return true
		end

		for _, child in ipairs(v2:GetChildren()) do
			if child:IsA("BasePart") and (child.Name:find("SafeZone") or child.Name:find("PeaceZone")) then
				if (humanoidRootPart3.Position - child.Position).Magnitude < child.Size.Magnitude / 2 + 10 then
					return true
				end
			end
		end

		return false
	end

	fn12 = function()
		if not tbl.EnableAimbot and not tbl.Aimbot then
			name = nil
			v19 = nil
			return nil
		end

		if v19 then
			local character2 = v19.Character
			local humanoid2 = character2 and character2:FindFirstChildOfClass("Humanoid")
			local humanoidRootPart3 = character2 and (character2:FindFirstChild("HumanoidRootPart") or character2.PrimaryPart)
			if character2 and character2.Parent and humanoid2 and humanoid2.Health > 0 and humanoidRootPart3 and not fn23(v19) then
				return v19
			end
			v19 = nil
			name = nil
		end

		local character2 = v18.Character

		if character2 then
			character2 = character2:FindFirstChild("HumanoidRootPart") or character2.PrimaryPart
		end

		if not character2 then
			return nil
		end
		local huge = math.huge
		local v22 = nil

		for _, player in ipairs(v3:GetPlayers()) do
			if player ~= v18 and player.Character and player.Character.Parent then
				local humanoid2 = player.Character:FindFirstChildOfClass("Humanoid")
				local humanoidRootPart3 = player.Character:FindFirstChild("HumanoidRootPart") or player.Character.PrimaryPart

				if humanoid2 and humanoid2.Health > 0 and humanoidRootPart3 and not fn23(player) then
					local magnitude = (humanoidRootPart3.Position - character2.Position).Magnitude

					if magnitude < huge then
						huge = magnitude
						v22 = player
					end
				end
			end
		end

		v19 = v22
		name = v22 and v22.Name or nil
		return v22
	end

	local function fn24(arg)
		if not arg then
			return false
		end

		if arg == v18 then
			return false
		end

		if not (arg.Character and arg.Character:FindFirstChild("HumanoidRootPart") and arg.Character:FindFirstChild("Humanoid") and arg.Character.Humanoid.Health > 0) then
			return false
		end

		if arg.Team and v18.Team and arg.Team == v18.Team then
			return false
		end
		return true
	end

	local tbl12 = {
		Fishman = CFrame.new(28224.057, 14889.427, -210.587),
		Human = CFrame.new(29237.295, 14889.427, -206.95),
		Cyborg = CFrame.new(28492, 14901, -426),
		Skypiea = CFrame.new(28967.408, 14918.075, 234.312),
		Ghoul = CFrame.new(28672.721, 14889.128, 454.596),
		Mink = CFrame.new(29020.66, 14889.427, -379.268),
	}

	local function fn25()
		local tbl13 = { "roar", "slam", "spin", "bite", "charge", "breath", "beam", "laser", "smash" }
		local tbl14

		tbl14 = {
			CurrentQuest = nil,
			GetPvPTarget = fn12,
			GetNearest = function(arg, arg2)
				local huge = arg2 or math.huge
				local character2 = v18.Character
				local humanoidRootPart3 = character2 and (character2:FindFirstChild("HumanoidRootPart") or character2.PrimaryPart)
				if not humanoidRootPart3 then
					return nil
				end
				local position2 = humanoidRootPart3.Position
				local v22 = nil

				for _, child in ipairs(enemies:GetChildren()) do
					local humanoidRootPart4 = child:FindFirstChild("HumanoidRootPart") or child.PrimaryPart
					local humanoid2 = child:FindFirstChildOfClass("Humanoid")

					if humanoidRootPart4 and humanoid2 and humanoid2.Health > 0 then
						local magnitude = (position2 - humanoidRootPart4.Position).Magnitude

						if magnitude <= (tbl.checknearestdist or 500) and magnitude < huge then
							huge = magnitude
							v22 = child
						end
					end
				end

				return v22
			end,
			GetNearestPlayer = function()
				local character2 = v18.Character

				if character2 then
					character2 = character2:FindFirstChild("HumanoidRootPart") or character2.PrimaryPart
				end

				if not character2 then
					return nil
				end
				local position2 = character2.Position
				local huge = math.huge
				local v22 = nil

				for _, player in ipairs(v3:GetPlayers()) do
					if player ~= v18 and fn24(player) and player.Character and player.Character.Parent then
						local humanoid2 = player.Character:FindFirstChildOfClass("Humanoid")
						local humanoidRootPart3 = player.Character:FindFirstChild("HumanoidRootPart") or player.Character.PrimaryPart

						if humanoid2 and humanoid2.Health > 0 and humanoidRootPart3 and not fn23(player) then
							local magnitude = (humanoidRootPart3.Position - position2).Magnitude

							if magnitude < huge then
								huge = magnitude
								v22 = player
							end
						end
					end
				end

				return v22
			end,
			PlatesBartilo = function()
				local bartiloPlates = map.Dressrosa.BartiloPlates
				local brickColor = BrickColor.new("Sand yellow")

				for i = 1, 8 do
					if bartiloPlates["Plate" .. i].BrickColor == brickColor then
						return "Plate" .. i
					end
				end
			end,
			DetectChest = function()
				local huge = math.huge
				local v22 = nil

				for _, v23 in ipairs(v5:GetTagged("_ChestTagged")) do
					if v23:IsA("BasePart") and v23.Parent and v23:GetAttribute("IsDisabled") ~= true then
						local v24 = v18:DistanceFromCharacter(v23.Position)

						if v24 < huge then
							huge = v24
							v22 = v23
						end
					end
				end

				return v22
			end,
			GetRaidIslands = function()
				local locations = worldOrigin:WaitForChild("Locations")

				for i = 5, 1, -1 do
					local str4 = "Island " .. i

					for _, child in ipairs(locations:GetChildren()) do
						if child.Name == str4 and child:IsA("Part") and (v18.Character.PrimaryPart.Position - child.Position).Magnitude < 3500 then
							return child
						end
					end
				end
			end,
			GetCurrentRaidIslandIndex = function(arg)
				local raidIslands = arg:GetRaidIslands()
				if raidIslands and raidIslands.Name:match("Island (%d+)") then
					return tonumber(raidIslands.Name:match("Island (%d+)"))
				end
				return nil
			end,
			GetDungeonProps = function(arg, arg2)
				if not arg2 then
					return nil
				end

				if not arg2:FindFirstChild("Props") then
					return nil
				end
				local v22 = next
				local children, v23 = arg2.Props:GetChildren()

				for _, v24 in v22, children, v23 do
					if v24:GetAttribute("KitsuneMarkActive") == true or v24:GetAttribute("Speed") == 5 then
						return v24
					end
				end

				return nil
			end,
			Checkelites = function()
				for _, v22 in pairs({ "Urban", "Deandre", "Diablo" }) do
					if utilities:CheckMon(v22) then
						return v22
					end
				end

				for _, v22 in pairs({ "Urban", "Deandre", "Diablo" }) do
					if VerifyQuest(v22) then
						return v22
					end
				end

				return nil
			end,
			DetectPirateRaid = function()
				for _, child in ipairs(v2.Enemies:GetChildren()) do
					local humanoidRootPart3 = child:FindFirstChild("HumanoidRootPart") or child.PrimaryPart
					local humanoid2 = child:FindFirstChildOfClass("Humanoid")
					if humanoidRootPart3 and humanoid2 and humanoid2.Health > 0 and (humanoidRootPart3.Position - Vector3.new(-5542, 314, -2971)).Magnitude <= 1200 and not string.find(child.Name:lower(), "indra") and not string.find(child.Name, "Boss") and child.Name ~= "Blank Buddy" then
						return child
					end
				end

				return nil
			end,
			PreventHappen = function()
				if utilities:Checkfruit() or utilities:CheckToolName("Microchip") or utilities:CheckToolName("Special Microchip") or utilities:CheckToolName("Fist of Darkness") or utilities:CheckToolName("God's Chalice") or v18.PlayerGui.Main.TopHUDList.RaidTimer.Visible or v18:GetAttribute("IslandRaiding") then
					return true
				end
				return false
			end,
			GetDungeonIslands = function()
				local dungeon = map:FindFirstChild("Dungeon")
				if not dungeon then
					return nil
				end
				local huge = math.huge
				local v22 = nil
				local n2 = 0

				for i = 1, 100 do
					local v23 = dungeon:FindFirstChild(tostring(i))

					if v23 then
						local magnitude = (humanoidRootPart.Position - v23:GetPivot().Position).Magnitude
						local extentsSize = v23:GetExtentsSize()

						if magnitude < math.max(extentsSize.X, extentsSize.Y, extentsSize.Z) / 2 + 100 and magnitude < huge then
							huge = magnitude
							v22 = v23
							n2 = i
						end
					end
				end

				if not v22 then
					return nil
				end

				if not dungeon:FindFirstChild(tostring(n2 + 1)) then
					return nil
				end

				if v22:FindFirstChild("ExitTeleporter") and v22.ExitTeleporter:FindFirstChild("Root") then
					return v22.ExitTeleporter.Root
				end
				return nil
			end,
			HazePosition = function()
				local questHaze = v18:FindFirstChild("QuestHaze")
				if not questHaze then
					return nil
				end
				local huge = math.huge
				local position2 = nil

				for _, child in ipairs(questHaze:GetChildren()) do
					if child.Value > 0 then
						for _, child2 in pairs(enemies:GetChildren()) do
							if child2:IsA("Model") and string.find(child2.Name, child.Name) and child2:FindFirstChild("HumanoidRootPart") and child2:FindFirstChild("HazeESP") then
								local v22 = v18:DistanceFromCharacter(child2.HumanoidRootPart.Position)

								if v22 < huge then
									position2 = child2.HumanoidRootPart.Position
									huge = v22
								end
							end
						end

						if not position2 then
							for _, child2 in pairs(worldOrigin.EnemySpawns:GetChildren()) do
								if string.find(child2.Name, child.Name) then
									local v22 = v18:DistanceFromCharacter(child2.Position)

									if v22 < huge then
										position2 = child2.Position
										huge = v22
									end
								end
							end
						end
					end
				end

				return position2
			end,
			HazeMobs = function()
				local questHaze = v18:FindFirstChild("QuestHaze")
				if not questHaze then
					return nil
				end
				local huge = math.huge
				local v22 = nil

				for _, child in ipairs(questHaze:GetChildren()) do
					if child.Value > 0 then
						for _, child2 in pairs(enemies:GetChildren()) do
							if child2:IsA("Model") and string.find(child2.Name, child.Name) and child2:FindFirstChild("HumanoidRootPart") and child2:FindFirstChild("Humanoid") and child2.Humanoid.Health > 0 and child2:FindFirstChild("HazeESP") and tbl6:IsReady(child2) then
								local v23 = v18:DistanceFromCharacter(child2.HumanoidRootPart.Position)

								if v23 < huge then
									huge = v23
									v22 = child2
								end
							end
						end
					end
				end

				return v22
			end,
			GetPathButton = function()
				local v22 = next
				local children, v23 = map["Boat Castle"].Summoner:FindFirstChild("Circle"):GetChildren()

				for _, v24 in v22, children, v23 do
					if v24 and v24.Name == "Part" and v24:FindFirstChild("Part") and v24.Part.BrickColor ~= BrickColor.new("Lime green") then
						return v24.Part
					end
				end
			end,
			GetPathFruit = function()
				local v22 = next
				local children, v23 = v2:GetChildren()

				for _, v24 in v22, children, v23 do
					if v24:IsA("Tool") or v24:IsA("Model") and string.find(v24.Name, "Fruit") then
						return v24
					end
				end
			end,
			CheckQuestStatus = function()
				local response = nil

				pcall(function()
					net:WaitForChild("RF/DragonHunter"):InvokeServer({ Context = "RequestQuest" })
				end)

				pcall(function()
					response = net:WaitForChild("RF/DragonHunter"):InvokeServer({ Context = "Check" })
				end)

				local str4 = nil
				local n2 = nil
				local flag4 = false
				local n3

				if response then
					str4 = nil
					n2 = nil
					n3 = nil

					if response.Text then
						local str5 = tostring(response.Text)

						if str5:find("Destroy") or str5:find("Tree") then
							n2 = tonumber(str5:match("%d+")) or 10
							str4 = "Tree"
							flag4 = true
							n3 = 2
						else
							local pos = str5:find("Defeat") or str5:find("Enforcer") or str5:find("Assailant") or str5:find("Venomous")
							str4 = nil
							n2 = nil
							n3 = nil

							if pos then
								n2 = tonumber(str5:match("%d+")) or 0
								str4 = nil

								for _, v22 in ipairs({ "Hydra Enforcer", "Venomous Assailant" }) do
									if str5:find(v22) or str5:find(v22:gsub(" ", "")) then
										str4 = v22
										break
									else
										str4 = nil
									end
								end

								flag4 = true
								n3 = 1

								if not str4 then
									if str5:find("Venomous") or str5:find("Assailant") then
										str4 = "Venomous Assailant"
									else
										str4 = "Hydra Enforcer"
									end
								end
							end
						end
					end
				end

				return flag4, str4, n2, n3
			end,
			TaskDone = function()
				local notifications = v18.PlayerGui:FindFirstChild("Notifications")

				if notifications then
					local v22 = next
					local children, v23 = notifications:GetChildren()

					for _, v24 in v22, children, v23 do
						local v25 = next
						local children2, v26 = v24:GetChildren()

						for _, v27 in v25, children2, v26 do
							if v27:IsA("TextLabel") and (string.find(v27.Text, "Task completed!") or string.find(v27.Text, "Head back to the Dojo")) then
								return true
							end
						end
					end
				end

				return false
			end,
			IsEntityAttacking = function(arg, arg2)
				if not arg2 or not arg2.Parent then
					return false
				end
				local humanoid2 = arg2:FindFirstChildOfClass("Humanoid") or arg2:FindFirstChildOfClass("AnimationController")
				humanoid2 = humanoid2 and humanoid2:FindFirstChildOfClass("Animator")
				if not humanoid2 then
					return false
				end
				local playingAnimationTracks = humanoid2:GetPlayingAnimationTracks()

				for _, playingAnimationTrack in ipairs(playingAnimationTracks) do
					local isPlaying = playingAnimationTrack.IsPlaying

					if isPlaying then
						isPlaying = (playingAnimationTrack.WeightCurrent or 1) > 0.3
					end

					if isPlaying then
						local str4 = playingAnimationTrack.Name:lower()
						local animation = playingAnimationTrack.Animation
						animation = animation and animation.Name:lower() or ""

						for _, v22 in ipairs(tbl13) do
							if str4:find(v22) or animation:find(v22) then
								return true
							end
						end
					end
				end

				return false
			end,
			DodgeSeabeast = function()
				for _, child in ipairs(seaBeasts:GetChildren()) do
					if child:FindFirstChild("HumanoidRootPart") and tbl14:IsEntityAttacking(child) then
						return true
					end
				end

				for _, child in ipairs(worldOrigin:GetChildren()) do
					if child:IsA("BasePart") then
						local str4 = child.Name:lower()
						local pos = str4:find("lightbullet") or str4:find("waterbeam") or str4:find("beastroar")
						local flag4

						if pos then
							flag4 = pos
						else
							flag4 = child.BrickColor == BrickColor.new("Toothpaste") and child.Size.Magnitude > 15
						end

						if flag4 then
							return true
						end
					end
				end

				for _, child in ipairs(v2:GetChildren()) do
					if child:IsA("BasePart") then
						local str4 = child.Name:lower()
						if str4:find("waterbeam") or str4:find("lightbullet") then
							return true
						end
					end
				end

				return false
			end,
			TerrorDodge = function()
				for _, child in ipairs(worldOrigin:GetChildren()) do
					local str4 = child.Name:lower()
					if str4:find("sharkslam") or str4:find("spin") or str4:find("chargemodel") then
						return true
					end
				end

				return false
			end,
		}

		local tbl15 = {
			["Sea Beast"] = "SeaBeast",
			["Terror Shark"] = "Terrorshark",
			Shark = "Shark",
			Piranha = "Piranha",
			["Fish Crew Member"] = "Fish Crew Member",
			["Pirate Brigade"] = "PirateBrigade",
			["Pirate Grand Brigade"] = "PirateGrandBrigade",
			["Ghost Ship"] = "FishBoat",
		}

		local tbl16 = {}

		tbl14.GetSeaEventTargets = function()
			local seaEventTargets = tbl.SeaEventTargets
			local v22 = clearNew(tbl16)
			if not seaEventTargets then
				return v22
			end

			if type(seaEventTargets) == "table" then
				for k, seaEventTarget in pairs(seaEventTargets) do
					if seaEventTarget == true then
						table.insert(v22, tbl15[k] or k)
					elseif type(k) == "number" and type(seaEventTarget) == "string" then
						table.insert(v22, tbl15[seaEventTarget] or seaEventTarget)
					end
				end
			elseif type(seaEventTargets) == "string" then
				table.insert(v22, tbl15[seaEventTargets] or seaEventTargets)
			end

			return v22
		end

		tbl14.TyrantEyes = function()
			local islandModel = map:FindFirstChild("TikiOutpost") and map.TikiOutpost:FindFirstChild("IslandModel")
			if not islandModel then
				return 0
			end
			local e = islandModel:FindFirstChild("IslandChunks") and islandModel.IslandChunks:FindFirstChild("E")
			local tbl17 = {}
			local eye1 = islandModel:FindFirstChild("Eye1")
			local eye2 = islandModel:FindFirstChild("Eye2")
			local eye3 = e:FindFirstChild("Eye3")
			local findFirstChild = e.FindFirstChild
			tbl17[1] = eye1
			tbl17[2] = eye2
			tbl17[3] = eye3

			do
				local values = table.pack(findFirstChild(e, "Eye4"))
				table.move(values, 1, values.n, 4, tbl17)
			end

			local n2 = 0

			for _, v22 in ipairs(tbl17) do
				v22 = v22 and v22.Transparency == 0

				if v22 then
					n2 += 1
				end
			end

			return n2
		end

		tbl14.CheckSeaLevel = function()
			local tbl17 = { "Level 1", "Level 2", "Level 3", "Level 4", "Level 5", "Level 6", "Infinite" }

			local tbl18 = {
				["Level 1"] = CFrame.new(-21998.375, 30.0006, -682.309),
				["Level 2"] = CFrame.new(-26779.5215, 30.0005, -822.858),
				["Level 3"] = CFrame.new(-31171.957, 30.0001, -2256.9377),
				["Level 4"] = CFrame.new(-34054.6875, 30.2187, -2560.1201),
				["Level 5"] = CFrame.new(-38887.5547, 30.0004, -2162.9902),
				["Level 6"] = CFrame.new(-44541.7617, 30.0003, -1244.8584),
				Infinite = CFrame.new(-10000000, 31, 37016.25),
			}

			local seaLevelSelected = tbl.SeaLevelSelected

			if typeof(seaLevelSelected) == "number" then
				seaLevelSelected = tbl17[seaLevelSelected] or "Level 6"
			end

			return tbl18[seaLevelSelected] or tbl18["Level 6"] or tbl18["Level 1"]
		end

		tbl14.CheckBerries = function()
			local v22 = next
			local tagged, v23 = v5:GetTagged("BerryBush")

			for _, v24 in v22, tagged, v23 do
				for k, v25 in pairs(v24:GetAttributes()) do
					if k:sub(1, 12) == "_BerryCFrame" and type(v25) == "string" and #v25 > 0 then
						return true
					end
				end

				for _, child in ipairs(v24:GetChildren()) do
					if child:IsA("Model") or child:IsA("BasePart") then
						return true
					end
				end
			end

			return false
		end

		return tbl14
	end

	tbl6.GameData = fn25()
	local gameData = tbl6.GameData

	local function fn26()
		local tbl13 = { Attack = function(arg, arg2, arg3)
			if not arg2 then
				return
			end

			if not character then
				return
			end
			local humanoid2 = arg2:FindFirstChildOfClass("Humanoid")
			local humanoidRootPart3 = arg2:FindFirstChild("HumanoidRootPart") or arg2.PrimaryPart
			if not humanoidRootPart3 then
				return
			end

			if arg2:IsDescendantOf(v2) and humanoid2 and humanoid2.Health <= 0 then
				return
			end
			tweenManager:topos(utilities:GetFarmCFrame(humanoidRootPart3), true)

			if arg2:IsDescendantOf(v2) then
				if tbl.MasteryFarm then
					if humanoid2 and humanoid2.Health / humanoid2.MaxHealth > tbl.HealthMob / 100 then
						humanoidRootPart2 = nil
						utilities:EquipWeapon()
					else
						humanoidRootPart2 = humanoidRootPart3
						fn14()
						humanoidRootPart2 = nil
					end
				else
					humanoidRootPart2 = nil

					if tbl.AutoMasterySwords then
						utilities:EquipWeapon("Sword")
					else
						utilities:EquipWeapon()
					end
				end

				utilities:AutoHaki()

				if arg3 ~= false and tbl.BringMonster then
					utilities:BringEnemies(arg2)
				end
			end
		end }

		local n2 = 0

		BuyBoatSafe = function(arg, arg2)
			local flag4 = not arg2
			if flag4 and tick() - n2 < 3 then
				return
			end
			local boats2 = v2:FindFirstChild("Boats")

			if flag4 and boats2 then
				for _, child in ipairs(boats2:GetChildren()) do
					local owner = child:FindFirstChild("Owner")

					if owner then
						local flag5 = owner.Value == v18 or typeof(owner.Value) == "Instance" and owner.Value.Name == v18.Name

						if not flag5 then
							local name2 = v18.Name
							flag5 = tostring(owner.Value) == name2
						end

						if flag5 then
							local humanoid2 = child:FindFirstChild("Humanoid") or child:FindFirstChildOfClass("Humanoid")

							if not (humanoid2 and (humanoid2.Value == 0 or humanoid2:IsA("Humanoid") and humanoid2.Health <= 0) or child:GetAttribute("Dead") == true or child:GetAttribute("Sunk") == true) and child:IsDescendantOf(v2) then
								local vehicleSeat = child:FindFirstChildWhichIsA("VehicleSeat", true) or child:FindFirstChild("VehicleSeat", true) or child:FindFirstChildWhichIsA("BasePart")
								if vehicleSeat and vehicleSeat.Position.Y > -15 then
									return
								end
								continue
							end
						end
					end
				end
			end

			local flag5 = string.find(v18 and v18.Team and tostring(v18.Team) or "Pirates", "Marine") ~= nil
			local str4 = arg

			if typeof(str4) == "number" and Data and Data.BoatsList then
				str4 = Data.BoatsList[str4]
			elseif not str4 or str4 == "" then
				str4 = flag3 and "Beast Hunter" or "PirateBrigade"
			end

			if flag5 then
				if str4 == "PirateSloop" or str4 == "Sloop" then
					str4 = "MarineSloop"
				elseif str4 == "PirateBrigade" or str4 == "Brigade" then
					str4 = "MarineBrigade"
				elseif str4 == "PirateGrandBrigade" or str4 == "Grand Brigade" then
					str4 = "MarineGrandBrigade"
				end
			elseif str4 == "MarineSloop" or str4 == "Sloop" then
				str4 = "PirateSloop"
			elseif str4 == "MarineBrigade" or str4 == "Brigade" then
				str4 = "PirateBrigade"
			elseif str4 == "MarineGrandBrigade" or str4 == "Grand Brigade" then
				str4 = "PirateGrandBrigade"
			end

			local v22 = GetSelectedBoat()

			if v22 then
				pcall(function()
					v22:Destroy()
				end)
			end

			n2 = tick()

			pcall(function()
				tbl6:FireInvoke("BuyBoat", str4)
			end)
		end

		tbl13.AutoBoatSail = function(arg, arg2)
			local v22 = GetSelectedBoat()

			if not v22 or tbl.AutoBuyNewBoatWhendies and humanoid.Health <= 0 then
				if fn6() > 1 and tbl.AutoBuyNewBoatWhendies and humanoid.Health <= 0 then
					if utilities:GetDistance(CFrame.new(-16927.451, 9.086, 433.864)) <= 12 then
						tbl6:FireInvoke("BuyBoat", tbl.BoatSelected)
					else
						tweenManager:topos(CFrame.new(-16927.451, 9.086, 433.864))
					end
				end

				tweenManager:StopBoatTween()

				if flag2 then
					if utilities:GetDistance(CFrame.new(-5330, 5, -714)) <= 12 then
						tbl6:FireInvoke("BuyBoat", tbl.BoatSelected)
					else
						tweenManager:topos(CFrame.new(-5330, 5, -714))
					end
				elseif flag3 then
					if fn6() > 1 and tbl.ResetPlayerdestroyboat then
						v18.Character.Head:Destroy()
					elseif utilities:GetDistance(CFrame.new(-16927.451, 9.086, 433.864)) <= 12 then
						tbl6:FireInvoke("BuyBoat", tbl.BoatSelected)
					else
						tweenManager:topos(CFrame.new(-16927.451, 9.086, 433.864))
					end
				end

				return
			end

			if not humanoid.Sit then
				tweenManager:StopBoatTween()
				local vehicleSeat = v22:FindFirstChild("VehicleSeat")

				if vehicleSeat and v22.Humanoid.Value ~= 0 then
					tweenManager:topos(vehicleSeat.CFrame * CFrame.new(0, 3, 0))
					task.wait(0.5)
				end

				return
			end

			tweenManager:toposboat(arg2 or gameData:CheckSeaLevel())
		end

		tbl13.AttackTree = function()
			local eagleBossArena = map:FindFirstChild("TikiOutpost") and map.TikiOutpost:FindFirstChild("IslandModel") and map.TikiOutpost.IslandModel:FindFirstChild("IslandChunks") and map.TikiOutpost.IslandModel.IslandChunks:FindFirstChild("D") and map.TikiOutpost.IslandModel.IslandChunks.D:FindFirstChild("EagleBossArena")
			if not eagleBossArena then
				return
			end

			for _, child in ipairs(eagleBossArena:GetChildren()) do
				if child.Name == "Tree" and child:IsA("Model") and child:FindFirstChild("Group") then
					local v22 = child.Group:GetChildren()[1]

					if v22 then
						local position2 = v22.CFrame.Position
						tweenManager:topos(v22.CFrame * CFrame.new(0, 15, 0))

						if v18:DistanceFromCharacter(position2) <= 75 then
							if tbl.ShootGunTyrant then
								local selectGunTyrant = tbl.SelectGunTyrant or "Skull Guitar"

								if not v18.Character:FindFirstChild(selectGunTyrant) then
									local skullGuitar = v18.Backpack:FindFirstChild(selectGunTyrant) or v18.Backpack:FindFirstChild("Skull Guitar")

									if skullGuitar and v18.Character:FindFirstChild("Humanoid") then
										v18.Character.Humanoid:EquipTool(skullGuitar)
									else
										tbl6:FireInvoke("LoadItem", selectGunTyrant)
									end

									task.wait(0.2)
								end

								utilities:EquipWeapon("Gun")
								task.wait(0.15)
								customShoot(position2)
								local tool = v18.Character:FindFirstChildOfClass("Tool")

								if tool and tool:FindFirstChild("RemoteEvent") then
									pcall(function()
										tool.RemoteEvent:FireServer("TAP", position2)
									end)
								end
							else
								position = position2
								fn14()
								position = nil
							end

							break
						end
					end
				end
			end
		end

		return tbl13
	end

	tbl6.SubFunction = fn26()
	local subFunction = tbl6.SubFunction
	tbl6.Functions = tbl6.Functions or {}
	tbl6.Loops = tbl6.Loops or {}
	tbl6.FunctionList = tbl6.FunctionList or {}
	tbl6.ActiveFunction = tbl6.ActiveFunction or nil
	tbl6.FunctionDisplayNames = tbl6.FunctionDisplayNames or {}

	local tbl13 = {
		"AutoFactoryRaid",
		"AutoFarmPirateRaid",
		"AutoSoulReaper",
		"AutoTaskEliteHunter",
		"Tweenfruit",
		"AutoBerrySafe",
	}

	tbl6.IsMultiFunction = function(arg)
		for _, v22 in ipairs(tbl13) do
			if v22 == arg then
				return true
			end
		end

		return false
	end

	tbl6.GetEnabledFunctionNames = function()
		local tbl14 = {}

		if tbl6.FunctionList then
			for _, v22 in ipairs(tbl6.FunctionList) do
				if tbl and tbl[v22.Name] then
					table.insert(tbl14, v22.Name)
				end
			end
		end

		return tbl14
	end

	local tbl14 = {
		Greybeard = "Greybeard",
		Darkbeard = "Darkbeard",
		["Cursed Captain"] = "CursedCaptain",
		["rip_indra True Form"] = "Ripindra",
		["Soul Reaper"] = "SoulReaper",
		["Cake Prince"] = "CakePrince",
		["Dough King"] = "DoughKing",
		["Tyrant of the Skies"] = "Tyrant",
	}

	local bossHopNames = {
		"Greybeard",
		"Darkbeard",
		"Cursed Captain",
		"rip_indra True Form",
		"Soul Reaper",
		"Cake Prince",
		"Dough King",
		"Tyrant of the Skies",
	}


		-- Compatibility bridge: Quantum's existing UI definitions use the old Niulai
		-- naming convention; this maps those calls to Keshav Doom Hub controls.
		local lastKeshavWindow
		lua4.Notification = lua4.Notification or {}
		lua4.Notification.Notify = function(_, data, timing)
			if lastKeshavWindow then
				data = data or {}
				lastKeshavWindow:Notify({
					Title = data.Title or "Quantum Onyx",
					Content = data.Description or data.Text or "",
					Duration = (timing and timing.Time) or 5,
					Type = "Info",
				})
			end
		end

		local function makeMenu(native)
			local proxy = { _native = native }
			function proxy:addButton(name, callback)
				return self._native:Button({ Name = name, Callback = callback })
			end
			function proxy:addButtonGrid(name, buttons)
				local rows = {}
				for _, item in ipairs(buttons or {}) do
					table.insert(rows, {
						Name = item.Label or item.Name or "Button",
						Callback = item.Callback,
					})
				end
				return self._native:ButtonRow({ Buttons = rows })
			end
			function proxy:addLabel(name, description)
				local control = self._native:Paragraph({
					Name = name or "",
					Content = description or "",
				})
				return {
					RefreshDesc = function(_, value)
						if control and control.Set then control:Set(value or "") end
					end,
					Set = function(_, value)
						if control and control.Set then control:Set(value or "") end
					end,
				}
			end
			function proxy:Toggle(options) return self._native:Toggle(options) end
			function proxy:Dropdown(options) return self._native:Dropdown(options) end
			function proxy:Slider(options) return self._native:Slider(options) end
			function proxy:Input(options) return self._native:Input(options) end
			return proxy
		end

		local function makeTab(native)
			local proxy = { _native = native }
			function proxy:addSection()
				return self
			end
			function proxy:addMenu(title)
				return makeMenu(self._native:Groupbox({ Name = title or "Options" }))
			end
			return proxy
		end
	tbl6.LoadLibrary = function()
		if not lua4 or not lua4.CreateWindow then
			warn("[Quantum ERROR] Critical: UI Library failed to load!")
			return
		end

		local v22 = lua4:CreateWindow({
			Title = "Quantum Onyx",
			Subtitle = "Blox Fruit",
			Theme = "Purple",
			DefaultTheme = "Purple",
			Keybind = "RightControl",
			ConfigurationSaving = {
				FolderName = "BloxFruits",
				FileName = "QuantumOnyx",
			},
		})
		lastKeshavWindow = v22

		local tbl15 = {
			Home = makeTab(v22:Tab({ Name = "Home", Icon = "house" })),
			Sub = makeTab(v22:Tab({ Name = "Sub Farm", Icon = "swords" })),
			Sevent = makeTab(v22:Tab({ Name = "Sea Event", Icon = "ship" })),
			Player = makeTab(v22:Tab({ Name = "Player", Icon = "user" })),
			Dragon = makeTab(v22:Tab({ Name = "Dragon Update", Icon = "eye" })),
			Raid = makeTab(v22:Tab({ Name = "Dungeon", Icon = "swords" })),
			Trial = makeTab(v22:Tab({ Name = "Trials", Icon = "rabbit" })),
			Travel = makeTab(v22:Tab({ Name = "Travel", Icon = "map" })),
			Shop = makeTab(v22:Tab({ Name = "Tiktok Shop", Icon = "shopping-cart" })),
			Misc = makeTab(v22:Tab({ Name = "Misc", Icon = "settings" })),
			Web = makeTab(v22:Tab({ Name = "Webhook", Icon = "webhook" })),
		}

		local tbl16 = {
			CreateToggle = function(arg, arg2, arg3, arg4, arg5, arg6)
				local tbl16 = arg6 or {}

				if tbl16.global then
					tbl[arg4] = arg5
				end

				tbl6.FunctionDisplayNames = tbl6.FunctionDisplayNames or {}
				tbl6.FunctionDisplayNames[arg4] = arg3
				tbl6.Toggles = tbl6.Toggles or {}
				local flag4 = tbl16.save ~= false and arg4 or nil

				local v23 = arg2:Toggle({ Name = arg3, Default = arg5, Flag = flag4, Tooltip = tbl16.description, Callback = function(arg7)
					if tbl16.global then
						tbl[arg4] = arg7
					end

					tbl[arg4] = arg7

					if arg7 then
						if tbl6.Functions and tbl6.Functions[arg4] and tbl6.Functions[arg4].Start then
							tbl6.Functions[arg4].Start()
						end

						if tbl6.Loops and tbl6.Loops[arg4] and tbl6.Loops[arg4].Start then
							tbl6.Loops[arg4].Start()
						end
					else
						if tbl6.Functions and tbl6.Functions[arg4] and tbl6.Functions[arg4].Stop then
							tbl6.Functions[arg4].Stop()
						elseif tbl6.Functions and tbl6.Functions[arg4] then
							tbl6.Functions[arg4].Running = false
						end

						if tbl6.Loops and tbl6.Loops[arg4] and tbl6.Loops[arg4].Stop then
							tbl6.Loops[arg4].Stop()
						elseif tbl6.Loops and tbl6.Loops[arg4] then
							tbl6.Loops[arg4].Running = false
						end

						if tbl6.ActiveFunction == arg4 then
							tbl6.ActiveFunction = nil
						end

						if tbl16.stop ~= false then
							if tweenManager and tweenManager.StopTween then
								tweenManager:StopTween()
							end

							if not (tbl.AutoSharkAnchor or tbl.AutoFindLeviatan or tbl.AutoSailbacktoTiki or tbl.AutoSail) then
								if tweenManager and tweenManager.StopBoatTween then
									tweenManager:StopBoatTween()
								end
							end
						end
					end

					if type(tbl16.callback) == "function" then
						tbl16.callback(arg7)
					end
				end })

				if arg4 then
					tbl6.Toggles[arg4] = v23
				end

				return v23
			end,
			CreateDropdown = function(arg, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
				arg7 = arg7 or {}

				if arg7.global then
					tbl[arg4] = arg5
				end

				local flag4 = arg7.save ~= false and arg4 or nil

				return arg2:Dropdown({ Name = arg3, Default = arg5, Options = arg6, Flag = flag4, Multi = arg8 == true, Tooltip = arg7.description, Callback = function(arg9)
					if arg7.global then
						tbl[arg4] = arg9
					end

					tbl[arg4] = arg9

					if type(arg7.callback) == "function" then
						arg7.callback(arg9)
					end
				end })
			end,
			CreateSlider = function(arg, arg2, arg3, arg4, arg5, arg6, arg7, arg8)
				local tbl16 = arg8 or {}

				if tbl16.global then
					tbl[arg4] = arg7
				end

				local flag4 = tbl16.save ~= false and arg4 or nil

				return arg2:Slider({ Name = arg3, Min = arg5, Max = arg6, Default = arg7, Step = tbl16.step or 1, Flag = flag4, Tooltip = tbl16.description, Callback = function(arg9)
					if tbl16.global then
						tbl[arg4] = arg9
					end

					tbl[arg4] = arg9

					if type(tbl16.callback) == "function" then
						tbl16.callback(arg9)
					end
				end })
			end,
			CreateTextbox = function(arg, arg2, arg3, arg4, arg5)
				local tbl16 = arg5 or {}

				if tbl16.global then
					tbl[arg4] = tbl16.default or ""
				end

				local flag4 = tbl16.save ~= false and arg4 or nil

				return arg2:Input({ Name = arg3, Default = tbl16.default or "", Placeholder = tbl16.confirmText or "", Flag = flag4, Callback = function(arg6)
					if tbl16.global then
						tbl[arg4] = arg6
					end

					tbl[arg4] = arg6

					if type(tbl16.callback) == "function" then
						tbl16.callback(arg6)
					end
				end })
			end,
		}

		local tbl17 = {}

		if flag then
			tbl17.Materials = { "Leather + Scrap Metal", "Angel Wings", "Magma Ore", "Fish Tail" }

			tbl17.BossNames = {
				"The Gorilla King",
				"Chief",
				"Yeti",
				"Vice Admiral",
				"Warden",
				"Chief Warden",
				"Swan",
				"Magma Admiral",
				"Fishman Lord",
				"Wysper",
				"Thunder God",
				"Cyborg",
				"Saw",
			}
		elseif flag2 then
			tbl17.Materials = {
				"Leather + Scrap Metal",
				"Radioactive Material",
				"Ectoplasm",
				"Mystic Droplet",
				"Magma Ore",
				"Vampire Fang",
			}

			tbl17.BossNames = {
				"Diamond",
				"Jeremy",
				"Orbitus",
				"Smoke Admiral",
				"Awakened Ice Admiral",
				"Tide Keeper",
				"Don Swan",
			}
		elseif flag3 then
			tbl17.Materials = {
				"Leather + Scrap Metal",
				"Demonic Wisp",
				"Conjured Cocoa",
				"Dragon Scale",
				"Gunpowder",
				"Fish Tail",
				"Mini Tusk",
				"Nightmare Catcher",
			}

			tbl17.BossNames = { "Stone", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate", "Cake Queen" }
		else
			tbl17.Materials = { "walang kayo" }
			tbl17.BossNames = {}
		end

		tbl17.BoatsList = {
			"Dinghy",
			"PirateSloop",
			"PirateBrigade",
			"PirateGrandBrigade",
			"MarineSloop",
			"MarineBrigade",
			"MarineGrandBrigade",
			"Beast Hunter",
			"Lantern",
			"Guardian",
			"Grand Brigade",
			"Sloop",
			"The Sentinel",
		}

		tbl17.ZoneList = { "Level 1", "Level 2", "Level 3", "Level 4", "Level 5", "Level 6", "Infinite" }

		tbl17.SeaEventTargets = {
			"Terror Shark",
			"Sea Beast",
			"Shark",
			"Piranha",
			"Fish Crew Member",
			"Pirate Brigade",
			"Pirate Grand Brigade",
			"Ghost Ship",
		}

		tbl17.RodsList = {
			"Fishing Rod",
			"Gold Rod",
			"Shark Rod",
			"Shell Rod",
			"Treasure Rod",
			"Shark (Corrupted)",
			"Shell (Celestial)",
		}

		tbl17.BaitsList = {
			"Basic Bait",
			"Kelp Bait",
			"Good Bait",
			"Abyssal Bait",
			"Frozen Bait",
			"Epic Bait",
			"Carnivore Bait",
		}

		local raidsChip = {}

		pcall(function()
			local Raids = require(v4.Raids)

			for _, raid in pairs(Raids.raids) do
				table.insert(raidsChip, raid)
			end

			for _, advancedRaid in pairs(Raids.advancedRaids) do
				table.insert(raidsChip, advancedRaid)
			end
		end)

		tbl17.Raids_Chip = raidsChip

		tbl17.DungeonCards = {
			"Hyper",
			"Overflow",
			"Fortress",
			"Shadow",
			"Sniper",
			"Lifesteal",
			"Unbreakable",
			"Health",
			"Defense",
			"Armor",
			"Melee",
			"Sword",
			"Fruit",
			"Gun",
		}

		tbl17.TrainMethods = { "Bones", "Cakes" }
		local str4 = flag and "Sea 1" or flag2 and "Sea 2" or flag3 and "Sea 3" or nil
		tbl17.ActiveIslands = str4 and islands[str4] or {}
		local islandsList = {}

		for k in next, tbl17.ActiveIslands, nil do
			table.insert(islandsList, k)
		end

		tbl17.IslandsList = islandsList
		local npcList = {}
		local tbl18 = { "Quest", "Boat", "Home" }
		local v23 = next
		local children, v24 = v4.NPCs:GetChildren()

		for _, v25 in v23, children, v24 do
			local str5 = v25.Name:lower()
			local flag4 = false

			for _, v26 in next, tbl18, nil do
				if str5:find(v26:lower(), 1, true) then
					flag4 = true
					break
				end
			end

			if not flag4 then
				table.insert(npcList, v25.Name)
			end
		end

		tbl17.NPCList = npcList
		tbl17.LegendarySwordNames = { "Shizu", "Oroshi", "Saishi" }
		tbl17.BossHopNames = bossHopNames

		local function fn27(arg)
			local tbl19 = {}
			local v25 = pairs
			local tbl20 = arg or {}

			for k in v25(tbl20) do
				table.insert(tbl19, k)
			end

			return tbl19
		end

		tbl17.MeleeNames = fn27(melees)
		tbl17.AbilityNames = fn27(itemsToBuy and itemsToBuy.Ability)
		tbl17.GunNames = fn27(itemsToBuy and itemsToBuy.Gun)
		tbl17.AccessoryNames = fn27(itemsToBuy and itemsToBuy.Accessory)

		tbl17.DealerFruitList = {
			"Rocket-Rocket",
			"Spin-Spin",
			"Blade-Blade",
			"Spring-Spring",
			"Bomb-Bomb",
			"Smoke-Smoke",
			"Spike-Spike",
			"Flame-Flame",
			"Ice-Ice",
			"Sand-Sand",
			"Dark-Dark",
			"Eagle-Eagle",
			"Diamond-Diamond",
			"Light-Light",
			"Rubber-Rubber",
			"Ghost-Ghost",
			"Magma-Magma",
			"Quake-Quake",
			"Buddha-Buddha",
			"Love-Love",
			"Creation-Creation",
			"Spider-Spider",
			"Sound-Sound",
			"Phoenix-Phoenix",
			"Portal-Portal",
			"Lightning-Lightning",
			"Pain-Pain",
			"Blizzard-Blizzard",
			"Gravity-Gravity",
			"Mammoth-Mammoth",
			"T-Rex-T-Rex",
			"Dough-Dough",
			"Shadow-Shadow",
			"Venom-Venom",
			"Gas-Gas",
			"Spirit-Spirit",
			"Tiger-Tiger",
			"Yeti-Yeti",
			"Kitsune-Kitsune",
			"Control-Control",
			"Dragon-Dragon",
		}

		tbl17.AdminPanelGrid = {
			{
				Label = "Teleport Tool",
				Callback = function()
					local mouse = v18:GetMouse()
					local teleportTool = v18.Backpack:FindFirstChild("Teleport Tool") or v18.Character and v18.Character:FindFirstChild("Teleport Tool")

					if teleportTool then
						teleportTool:Destroy()
					end

					local tool = Instance.new("Tool")
					tool.RequiresHandle = false
					tool.CanBeDropped = false
					tool.Name = "Teleport Tool"
					tool:SetAttribute("ItemId", 1173)
					tool.ToolTip = "Tool"

					tool.Activated:Connect(function()
						local character2 = v18.Character
						character2 = character2 and character2:FindFirstChild("HumanoidRootPart")

						if character2 and mouse and mouse.Hit then
							local n2 = mouse.Hit.Position + Vector3.new(0, 3.5, 0)
							character2.CFrame = CFrame.new(n2, n2 + character2.CFrame.LookVector)
						end
					end)

					tool.Parent = v18.Backpack
				end,
			},
			{
				Label = "Summon Heaven Dimension",
				Callback = function()
					if lua2 and lua2.SummonIsland then
						lua2:SummonIsland("Heaven Dimension")
					end
				end,
			},
			{
				Label = "Summon Pakistan Dimension",
				Callback = function()
					if lua2 and lua2.SummonIsland then
						lua2:SummonIsland("Pakistan Dimension")
					end
				end,
			},
			{
				Label = "Summon Red Legion Hideout",
				Callback = function()
					if lua2 and lua2.SummonIsland then
						lua2:SummonIsland("Red Legion Hideout")
					end
				end,
			},
			{
				Label = "Summon Rip Family Arena",
				Callback = function()
					if lua2 and lua2.SummonIsland then
						lua2:SummonIsland("Rip Family Arena")
					end
				end,
			},
			{
				Label = "Summon Pocket Dimension",
				Callback = function()
					if lua2 and lua2.SummonIsland then
						lua2:SummonIsland("Pocket Dimension")
					end
				end,
			},
			{
				Label = "Summon Rip Family Hideout",
				Callback = function()
					if lua2 and lua2.SummonIsland then
						lua2:SummonIsland("Rip Family Hideout")
					end
				end,
			},
			{
				Label = "Give Triple DarkBlade",
				Callback = function()
					if lua2 and lua2.GiveDarkBlade then
						lua2:GiveDarkBlade()
					end
				end,
			},
			{
				Label = "Give Celestial Art",
				Callback = function()
					if lua2 and lua2.GiveCelestialArt then
						lua2:GiveCelestialArt()
					end
				end,
			},
			{
				Label = "Give Divine Art",
				Callback = function()
					if lua2 and lua2.GiveDivineArt then
						lua2:GiveDivineArt()
					end
				end,
			},
			{
				Label = "Give Tensei",
				Callback = function()
					if lua2 and lua2.GiveTensei then
						lua2:GiveTensei()
					end
				end,
			},
			{
				Label = "Give All Kamui Tools",
				Callback = function()
					if lua2 and lua2.GiveAllKamuis then
						lua2:GiveAllKamuis()
					end
				end,
			},
			{
				Label = "Rain Fruit New",
				Callback = function()
					if lua2 and lua2.GiveFruitRain then
						lua2:GiveFruitRain()
					end
				end,
			},
			{
				Label = "Give Black Blast",
				Callback = function()
					if lua2 and lua2.GiveBlackBlast then
						lua2:GiveBlackBlast()
					end
				end,
			},
			{
				Label = "Give Black Nuke",
				Callback = function()
					if lua2 and lua2.GiveBlackNuke then
						lua2:GiveBlackNuke()
					end
				end,
			},
			{
				Label = "Give Rogue Fruit",
				Callback = function()
					if lua2 and lua2.GiveRougeFruit then
						lua2:GiveRougeFruit()
					end
				end,
			},
		}

		local thread = nil

		local tbl19 = {
			OnAutoLoadScript = function()
				if tbl.AutoLoadScriptonLoad then
					local str5 = string.format(" task.wait(1) getgenv().Team = \"%s\" loadstring(game:HttpGet(\"https://raw.githubusercontent.com/AteneaNyx/DevAuroraCode/refs/heads/main/DevAuroraQuantumOnyx.lua\"))() ", tbl.TeamSelectLoad or "Pirates")

					if not pcall(function()
						syn.queue_on_teleport(str5)
					end) then
						pcall(function()
							queue_on_teleport(str5)
						end)
					end
				end
			end,
			ToggleDamageCounter = function(arg)
				pcall(function()
					v4.Assets.GUI.DamageCounter.Enabled = not arg
				end)
			end,
			ToggleNotifications = function(arg)
				pcall(function()
					v18.PlayerGui.Notifications.Enabled = not arg
				end)
			end,
			ToggleWalkInWater = function(water)
				tbl.Water = water

				if water then
					if thread then
						task.cancel(thread)
						thread = nil
					end

					thread = task.spawn(function()
						local map2 = v2:FindFirstChild("Map") or v2:WaitForChild("Map", 5)

						if map2 then
							map2 = map2:FindFirstChild("WaterBase-Plane") or map2:WaitForChild("WaterBase-Plane", 5)
						end

						while tbl.Water do
							if map2 then
								map2.Size = Vector3.new(1000, 113, 1000)
							end

							task.wait(0.5)
						end

						if map2 then
							map2.Size = Vector3.new(1000, 80, 1000)
						end
					end)
				end
			end,
		}

		local now = os.time()

		tbl19.OnAutoHop30Mins = function(arg)
			if not arg then
				return
			end

			if os.time() - now >= 1800 then
				if tbl6 and tbl6.SendNotify then
					tbl6:SendNotify("Server Hop", "30 minutes elapsed. Hopping to a new server...", 4)
				end

				utilities:ServerHop()
			else
				local n2 = 1800 - os.time() - now
				warn(("[AutoHop] Wait %dm %ds"):format(math.floor(n2 / 60), n2 % 60))
			end
		end

		local thread2 = nil

		local tbl20 = {
			"red_game43",
			"rip_indra",
			"Axiore",
			"Polkster",
			"wenlocktoad",
			"Daigrock",
			"toilamvidamme",
			"oofficialnoobie",
			"Uzoth",
			"Azarth",
			"arlthmetic",
			"Death_King",
			"Lunoven",
			"TheGreateAced",
			"rip_fud",
			"drip_mama",
			"layandikit12",
			"Hingoi",
		}

		tbl19.ToggleHopAdmin = function(hopWhenAdmin)
			tbl.HopWhenAdmin = hopWhenAdmin

			if hopWhenAdmin then
				if thread2 then
					task.cancel(thread2)
					thread2 = nil
				end

				thread2 = task.spawn(function()
					while tbl.HopWhenAdmin do
						task.wait(1.5)

						for _, player in ipairs(v3:GetPlayers()) do
							if table.find(tbl20, player.Name) then
								if tbl6 and tbl6.SendNotify then
									tbl6:SendNotify("Server Hop", "Admin detected (" .. player.Name .. ")! Hopping...", 5)
								end

								utilities:ServerHop(0)
								break
							end
						end
					end
				end)
			end
		end

		local thread3 = nil

		tbl19.ToggleAntiAFK = function(antiAFK)
			tbl.AntiAFK = antiAFK

			if antiAFK then
				if thread3 then
					task.cancel(thread3)
					thread3 = nil
				end

				thread3 = task.spawn(function()
					while tbl.AntiAFK do
						if v17 then
							pcall(function()
								v17:CaptureController()
								v17:ClickButton1(Vector2.new(0, 0))
							end)
						end

						task.wait(300)
					end
				end)
			end
		end

		tbl19.RemoveEffects = function()
			if RemoveEffects then
				RemoveEffects()()
			end
		end

		tbl19.BribeLeviathan = function()
			tbl6:FireInvoke("InfoLeviathan", "2")
		end

		tbl19.GetAllBoats = function()
			local tbl21 = { "My Boat" }

			if v2:FindFirstChild("Boats") then
				for _, child in ipairs(v2.Boats:GetChildren()) do
					if child.Name ~= "Boat" and not table.find(tbl21, child.Name) then
						table.insert(tbl21, child.Name)
					end
				end
			end

			return tbl21
		end

		tbl19.BuyNewBoat = function()
			local boatSelected = tbl.BoatSelected
			local str5 = typeof(boatSelected) == "number" and tbl17.BoatsList[boatSelected] or typeof(boatSelected) == "string" and boatSelected ~= "" and boatSelected or flag3 and "Beast Hunter" or "PirateBrigade"
			local cframe = GetNearestBoatDealerCF and GetNearestBoatDealerCF()

			if not cframe then
				cframe = flag3 and CFrame.new(-16927.451, 9.086, 433.864) or flag2 and CFrame.new(-5330, 5, -714) or CFrame.new(94, 5, 1374)
			end

			if v18.Character and v18.Character:FindFirstChild("HumanoidRootPart") and (v18.Character.HumanoidRootPart.Position - cframe.Position).Magnitude > 35 then
				if tweenManager and tweenManager.topos then
					tweenManager:topos(cframe)
				end

				task.wait(0.5)
			end

			BuyBoatSafe(str5, true)

			if tbl6 and tbl6.SendNotify then
				tbl6:SendNotify("Boat Dealer", "Requested " .. tostring(str5) .. "!", 4)
			end
		end

		tbl19.OpenFishIndex = function()
			pcall(function()
				v18:WaitForChild("PlayerGui"):SetAttribute("FishIndexVisible", true)
			end)
		end

		tbl19.GetStatsInfo = function()
			if not v18:FindFirstChild("Data") or not data then
				return "Loading..."
			end
			local stats = data.Stats
			local points = data.Points
			if not stats or not points then
				return "No Stats"
			end
			local tbl21 = { "Points Available: " .. tostring(points.Value) }

			for _, v25 in ipairs({ "Melee", "Defense", "Sword", "Gun", "Demon Fruit" }) do
				table.insert(tbl21, v25 .. ": " .. (stats:FindFirstChild(v25) and stats[v25]:FindFirstChild("Level") and stats[v25].Level.Value or 0))
			end

			return table.concat(tbl21, "\n")
		end

		local thread4 = nil

		tbl19.AutoStats = function()
			local function fn28(arg)
				if not data or not data.Points then
					return
				end
				local value = data.Points.Value

				if value >= 1 and tbl.PointsSlider and tbl.PointsSlider > 0 then
					local n2 = math.clamp(tbl.PointsSlider, 1, value)
					tbl6:FireInvoke("AddPoint", arg, n2)
				end
			end

			if thread4 then
				task.cancel(thread4)
				thread4 = nil
			end

			thread4 = task.spawn(function()
				while tbl.AutoStats do
					task.wait(0.3)

					if tbl.Melee then
						fn28("Melee")
					end

					if tbl.Defense then
						fn28("Defense")
					end

					if tbl.Sword then
						fn28("Sword")
					end

					if tbl.Gun then
						fn28("Gun")
					end

					if tbl.DemonFruit then
						fn28("Demon Fruit")
					end
				end
			end)
		end

		tbl19.GetPlayerList = function()
			local tbl21 = { "Nearest" }

			for _, child in ipairs(v3:GetChildren()) do
				if child.Name ~= v18.Name then
					table.insert(tbl21, child.Name)
				end
			end

			return tbl21
		end

		local connection = nil

		tbl19.OnCamLockToggle = function(camLock)
			tbl.CamLock = camLock

			if connection then
				connection:Disconnect()
				connection = nil
			end

			if camLock then
				connection = v6.RenderStepped:Connect(function()
					if not tbl.CamLock then
						if connection then
							connection:Disconnect()
							connection = nil
						end

						return
					end

					pcall(function()
						local nearestPlayer = (tbl.SelectPlayer == "Nearest" or not tbl.SelectPlayer) and gameData:GetNearestPlayer() or v3:FindFirstChild(tbl.SelectPlayer)
						nearestPlayer = nearestPlayer and nearestPlayer.Character
						local humanoid2 = nearestPlayer and nearestPlayer:FindFirstChildOfClass("Humanoid")

						if nearestPlayer then
							nearestPlayer = nearestPlayer:FindFirstChild("Head") or nearestPlayer:FindFirstChild("HumanoidRootPart") or nearestPlayer.PrimaryPart
						end

						if nearestPlayer and humanoid2 and humanoid2.Health > 0 then
							local currentCamera = v2.CurrentCamera or v2.Camera

							if currentCamera then
								currentCamera.CFrame = CFrame.new(currentCamera.CFrame.Position, nearestPlayer.Position)
							end
						end
					end)
				end)
			end
		end

		local function fn28()
			pcall(function()
				local currentCamera = v2.CurrentCamera or v2.Camera
				local humanoid2 = v18.Character and v18.Character:FindFirstChildOfClass("Humanoid")

				if currentCamera and humanoid2 then
					currentCamera.CameraSubject = humanoid2
				end
			end)
		end

		local function fn29()
			if not tbl.SpectatePlayer then
				fn28()
				return
			end

			pcall(function()
				local nearestPlayer = (tbl.SelectPlayer == "Nearest" or not tbl.SelectPlayer) and gameData:GetNearestPlayer() or v3:FindFirstChild(tbl.SelectPlayer)
				local humanoid2 = nearestPlayer and nearestPlayer.Character and nearestPlayer.Character:FindFirstChildOfClass("Humanoid")
				local currentCamera = v2.CurrentCamera or v2.Camera

				if currentCamera then
					if humanoid2 and humanoid2.Health > 0 then
						currentCamera.CameraSubject = humanoid2
					else
						local humanoid3 = v18.Character and v18.Character:FindFirstChildOfClass("Humanoid")

						if humanoid3 then
							currentCamera.CameraSubject = humanoid3
						end
					end
				end
			end)
		end

		tbl19.OnSpectateToggle = function(spectatePlayer)
			tbl.SpectatePlayer = spectatePlayer

			if not spectatePlayer then
				fn28()
			else
				fn29()
			end
		end

		tbl19.OnTPPlayerToggle = function(teleporttoPlayer)
			tbl.TeleporttoPlayer = teleporttoPlayer

			if not teleporttoPlayer then
				tweenManager:StopTween()
			end
		end

		tbl19.GetPlayerHunterQuest = function()
			if flag3 then
				pcall(function()
					tbl6:FireInvoke("PlayerHunter")
				end)
			end
		end

		local function fn30()
			local fantasySky = v7:FindFirstChild("FantasySky") or v7:FindFirstChild("Sky") or v7:FindFirstChildWhichIsA("Sky")
			return fantasySky and fantasySky.MoonTextureId or ""
		end

		local function fn31()
			local attribute2 = v7:GetAttribute("MoonPhase")
			local str5 = tostring(fn30())
			local clockTime = v7.ClockTime
			local flag4 = clockTime >= 18 or clockTime <= 5.5
			if v7:GetAttribute("IsBlueMoon") == true then
				return "Blue Moon (Active)"
			end

			if attribute2 == 5 or str5:find("9709149431") then
				return flag4 and "Full Moon (Active)" or "Full Moon (Tonight)"
			end

			if attribute2 == 4 then
				return "Phase 4 (Next Night Full Moon)"
			end

			if attribute2 then
				return string.format("Phase %d (%d nights left)", attribute2, (5 - attribute2) % 8)
			end
			return "Phase 1"
		end

		local function fn32(arg, arg2)
			local attribute2 = v7:GetAttribute("MoonPhase") or 1
			local flag4 = arg2 >= 18 or arg2 <= 5.5
			if v7:GetAttribute("IsBlueMoon") == true then
				return "Kitsune Shrine Active"
			end

			if flag4 then
				local n2 = math.max(0, math.floor((arg2 <= 5.5 and 5.5 - arg2 or 24 - arg2 + 5.5) * 60))
				return string.format("Night Ends in %dm %02ds", math.floor(n2 / 60), n2 % 60)
			end
			local n2 = math.max(0, math.floor((18 - arg2) * 60))
			if attribute2 == 5 or arg and arg:find("Full Moon") then
				return string.format("Rises in %dm %02ds", math.floor(n2 / 60), n2 % 60)
			end
			return string.format("Next Night in %dm %02ds", math.floor(n2 / 60), n2 % 60)
		end

		local function fn33()
			if not v18.Character:FindFirstChild("RaceTransformed") then
				return "Not Ready"
			end
			local UpgradeRace, v25, v26 = tbl6:FireInvoke("UpgradeRace", "Check")
			local tbl21 = { [0] = "Ready For Trial", "Need More Training" }
			tbl21[2] = "Can Buy Gear With " .. (v26 or "?") .. " Fragments"
			tbl21[3] = "Need More Training"
			tbl21[4] = "Can Buy Gear With " .. (v26 or "?") .. " Fragments"
			tbl21[5] = "Race Complete"
			tbl21[6] = (v25 or 2) - 2 .. "/3 Upgrades Done"
			tbl21[7] = "Can Buy Gear With " .. (v26 or "?") .. " Fragments"
			tbl21[8] = 10 - (v25 or 10) .. " Training Sessions Left"
			return tbl21[UpgradeRace] or "Unknown"
		end

		local function fn34()
			local num = tonumber(string.match(tbl6:FireInvoke("CakePrinceSpawner", true), "%d+"))
			if num then
				return num
			end

			if utilities:CheckMon("Cake Prince") then
				return "Cake Prince"
			end

			if utilities:CheckMon("Dough King") then
				return "Dough King"
			end
			return "None"
		end

		local function fn35()
			local ok, result = pcall(function()
				return tbl6:FireInvoke("LegendarySwordDealer", "1")
			end)

			return ok and result or "Unknown"
		end

		local function fn36()
			local InfoLeviathan = tbl6:FireInvoke("InfoLeviathan", "1")
			if not InfoLeviathan or InfoLeviathan == -1 then
				return "I don't know anything yet."
			end

			return ({
				"I haven't heard a thing, mate. It's quiet as a ghost ship out there.",
				"Some citizens claim they heard something strange, I doubt it though..",
				"I heard it's been a bit chilly outside. That's a bit strange..",
				"It's just downright freezing out! What's with these ominous clouds? Something's happening..",
				"The Leviathan is out there! Go find it before it causes more destruction.",
			})[InfoLeviathan] or "No Bribe Data"
		end

		local function fn37()
			return worldOrigin.Locations:FindFirstChild("Mirage Island") and "[Spawned]" or "[None]"
		end

		local function fn38()
			return worldOrigin.Locations:FindFirstChild("Kitsune Island") and "[Spawned]" or "[None]"
		end

		local function fn39()
			return worldOrigin.Locations:FindFirstChild("Frozen Dimension") and "[Spawned]" or "[None]"
		end

		local function fn40()
			return worldOrigin.Locations:FindFirstChild("Prehistoric Island") and "[Spawned]" or "[None]"
		end

		local function fn41(arg)
			local n2 = math.floor(arg / 3600)
			local n3 = math.floor(arg % 3600 / 60)
			local n4 = math.floor(arg % 60)
			return n2 > 0 and string.format("%dh %02dm %02ds", n2, n3, n4) or string.format("%dm %02ds", n3, n4)
		end

		local function fn42()
			local v25 = nil

			for _, child in ipairs(worldOrigin.Locations:GetChildren()) do
				local attribute2 = child:GetAttribute("TimeIn")

				if attribute2 and attribute2 > 1.7e9 then
					if v25 == nil or attribute2 < v25 then
						v25 = attribute2
					end
				end
			end

			if v25 then
				local n2 = os.time() - v25
				local n3 = math.floor(n2 / 3600)
				local n4 = math.floor(n2 % 3600 / 60)
				local n5 = math.floor(n2 % 60)
				return string.format("%dh %dm %ds", n3, n4, n5)
			end

			return "Unknown"
		end

		local function fn43()
			if enemies then
				local v25 = next
				local children2, v26 = enemies:GetChildren()

				for _, v27 in v25, children2, v26 do
					local humanoid2 = v27:FindFirstChildOfClass("Humanoid")

					if humanoid2 and humanoid2.Health > 0 then
						if v27.Name:find("indra") then
							return "[Used - rip_indra Active!]"
						end

						if v27.Name:find("Dough King") then
							return "[Used - Dough King Active!]"
						end

						if v27.Name:find("Darkbeard") then
							return "[Used - Darkbeard Active!]"
						end
					end
				end
			end

			local v25 = next
			local players, v26 = v3:GetPlayers()

			for _, v27 in v25, players, v26 do
				local character2 = v27.Character
				local backpack = v27:FindFirstChild("Backpack")
				if character2 and character2:FindFirstChild("God's Chalice") or backpack and backpack:FindFirstChild("God's Chalice") then
					return "[Spawned - Held by " .. (v27.DisplayName or v27.Name) .. "]"
				end

				if character2 and character2:FindFirstChild("Sweet Chalice") or backpack and backpack:FindFirstChild("Sweet Chalice") then
					return "[Sweet Chalice - Held by " .. (v27.DisplayName or v27.Name) .. "]"
				end

				if character2 and character2:FindFirstChild("Fist of Darkness") or backpack and backpack:FindFirstChild("Fist of Darkness") then
					return "[Fist of Darkness - Held by " .. (v27.DisplayName or v27.Name) .. "]"
				end
			end

			local v27 = nil

			for _, child in ipairs(worldOrigin.Locations:GetChildren()) do
				local attribute2 = child:GetAttribute("TimeIn")

				if attribute2 and attribute2 > 1.7e9 then
					if v27 == nil or attribute2 < v27 then
						v27 = attribute2
					end
				end
			end

			if v27 then
				local n2 = os.time() - v27

				if n2 < 14400 then
					local n3 = 14400 - n2
					local n4 = math.floor(n3 / 3600)
					local n5 = math.floor(n3 % 3600 / 60)
					local n6 = math.floor(n3 % 60)
					return string.format("Not Spawned (Wait %dh %02dm %02ds)", n4, n5, n6)
				end

				local n3 = 14400 - n2 % 14400
				local n4 = math.floor(n3 / 3600)
				local n5 = math.floor(n3 % 3600 / 60)
				return string.format("Available in Chests (Next: %dh %02dm)", n4, n5)
			end

			return "Unknown"
		end

		local function fn44()
			if not flag3 then
				return "None | 0"
			end

			local ok, result = pcall(function()
				return tbl6:FireInvoke("EliteHunter", "Progress")
			end)

			ok = ok and tonumber(result)
			local n2 = 0

			if ok then
				n2 = tonumber(result)
			end

			local checkelites = gameData.Checkelites and gameData:Checkelites()
			return string.format("%s | %s", checkelites and tostring(checkelites) or "None", tostring(n2))
		end

		local function statusServer()
			local v25 = fn31()
			local str5 = fn32(v25, v7.ClockTime)
			local n2 = tick() - now
			local str6 = flag3 and "God's Chalice: " .. fn43() .. "\n" or flag2 and "Fist of Darkness: " .. fn43() .. "\n" or ""
			local str7 = flag3 and "Elite Hunter: " .. fn44() .. "\n" or ""

			local function fn45()
				local distributedGameTime = v2.DistributedGameTime
				local flag4 = os.date("!*t").wday == 1 or os.date("!*t").wday == 7
				local n3 = flag4 and 2700 or 3600
				local n4 = n3 - distributedGameTime % n3
				local n5 = math.floor(n4 / 60)
				local n6 = math.floor(n4 % 60)
				local tbl21 = {}
				local v26 = next
				local children2, v27 = v2:GetChildren()

				for _, v28 in v26, children2, v27 do
					if v28:IsA("Model") and v28.Name:find("Fruit") and v28:FindFirstChild("Handle") then
						table.insert(tbl21, v28.Name == "Fruit" and "Spawned Fruit" or v28.Name)
					end
				end

				if #tbl21 > 0 then
					return string.format("Spawned Now! (%s)", table.concat(tbl21, ", "))
				end
				return string.format("%02dm %02ds (%s)", n5, n6, flag4 and "Weekend Boost" or "Weekday")
			end

			local tbl21 = {}
			local str8 = "Server Uptime: " .. fn42() .. "\n"
			local str9 = "Time in Server: " .. fn41(n2) .. "\n"
			local str10 = "Next Fruit Spawn: " .. fn45() .. "\n"
			str5 = str5 and " | " .. str5 or ""
			local str11 = "Sword: " .. fn35() .. "\n"
			local str12 = "Cake Stats: " .. fn34() .. "\n"
			local str13 = "Ancient One: " .. fn33() .. "\n"
			local str14 = "Bribe: " .. fn36() .. "\n"
			local str15 = "Mirage: " .. fn37() .. "\n"
			local str16 = "Kitsune: " .. fn38() .. "\n"
			local str17 = "Frozen Dimension: " .. fn39() .. "\n"
			local str18 = "Prehistoric: " .. fn40() .. ""
			tbl21[1] = str8
			tbl21[2] = str9
			tbl21[3] = str10
			tbl21[4] = str6
			tbl21[5] = str7
			tbl21[6] = "Moon: " .. v25 .. str5 .. "\n"
			tbl21[7] = str11
			tbl21[8] = str12
			tbl21[9] = str13
			tbl21[10] = str14
			tbl21[11] = str15
			tbl21[12] = str16
			tbl21[13] = str17
			tbl21[14] = str18
			return table.concat(tbl21, "\n")
		end

		tbl19.StatusServer = statusServer
		tbl6._StatusServer = statusServer

		local function fn45()
			local ok, result, result2, result3 = pcall(function()
				return tbl6:FireInvoke("Cousin", "Check", "DLCBoxData")
			end)

			if not ok then
				return "Error"
			end

			if tonumber(result2) < 50 then
				return "Need level 50"
			end

			local ok2, result4 = pcall(function()
				return tbl6:FireInvoke("Cousin", "CheckTime", "DLCBoxData")
			end)

			if ok2 and result4 == true then
				return "Ready ($" .. math.floor(tonumber(result3)) .. ")"
			end
			return ok2 and type(result4) == "string" and result4 or "Unknown"
		end

		local function fn46()
			local ok, result, result2, result3, result4 = pcall(function()
				return tbl6:FireInvoke("Bones", "Check")
			end)

			local num = nil
			local num2 = nil

			if ok then
				if type(result) == "table" then
					num2 = tonumber(result[3] or result.PurchasesLeft or result.left)
					num = tonumber(result[4] or result.WaitMinutes or result.wait)
				else
					num2 = tonumber(result3)
					num = tonumber(result4)
				end
			end

			if not ok or not num2 then
				return "Error"
			end

			if num2 <= 0 then
				return "No purchases left — wait " .. tostring(num or "?") .. " min"
			end
			return num2 .. " purchase(s) left"
		end

		local function fn47()
			local KenTalk = tbl6:FireInvoke("KenTalk", "Status")
			local num = tonumber(KenTalk and string.match(tostring(KenTalk), "%d+"))

			if not num then
				num = v18:FindFirstChild("VisionRadius") and v18.VisionRadius.Value or 0
			end

			local attribute2 = v18:GetAttribute("KenMaxDodges") or 0
			local attribute3 = v18:GetAttribute("KenDodgesLeft") or 0
			local str5 = num >= 5000 and "Max" or num >= 4500 and "7" or num >= 3000 and "6" or num >= 1800 and "5"
			local str6

			if str5 then
				str6 = str5
			else
				str6 = num >= 900 and "4"
			end

			local str7

			if str6 then
				str7 = str6
			else
				str7 = num >= 300 and "3"
			end

			local str8

			if str7 then
				str8 = str7
			else
				str8 = num >= 50 and "2"
			end

			str8 = str8 or "1"
			attribute2 = attribute2 > 0 and attribute2

			if not attribute2 then
				local n2 = num >= 4500 and 8
				local n3

				if n2 then
					n3 = n2
				else
					n3 = num >= 3000 and 7
				end

				n3 = n3 or num >= 1800 and 6

				if n3 then
					attribute2 = n3
				else
					attribute2 = num >= 900 and 5
				end

				attribute2 = attribute2 or num >= 300 and 4 or num >= 50 and 3 or 2
			end

			return string.format("%d/5000 (Lvl %s • %d/%d Dodges)", math.floor(num), tostring(str8), attribute3, attribute2)
		end

		tbl19.PlayerStatus = function()
			local tbl21 = {}
			local str5 = "Next Roll: " .. fn45() .. "\n"
			local str6 = "Bone Roll: " .. fn46() .. "\n"
			local str7 = "Observation: " .. fn47() .. "\n"
			local str8 = "Simulation Data: " .. tostring(v18:GetAttribute("SimulationData") or "N/A")
			tbl21[1] = str5
			tbl21[2] = str6
			tbl21[3] = str7
			tbl21[4] = str8
			return table.concat(tbl21, "\n")
		end

		tbl19.GetFruitStock = function()
			return serverStatus and serverStatus:GetFruitStock() or "No fruit stock data"
		end

		tbl19.TPDojoTrainer = function()
			tweenManager:topos(CFrame.new(5867, 1208, 870))
		end

		tbl19.TPDragonHunter = function()
			tweenManager:topos(CFrame.new(5864, 1209, 808))
		end

		tbl19.TPDragonWizard = function()
			tweenManager:topos(CFrame.new(5775, 1209, 806))
		end

		tbl19.ToggleUpgradeDragonTalon = function(autoUpgradeDragonTalon)
			tbl.AutoUpgradeDragonTalon = autoUpgradeDragonTalon
			if not autoUpgradeDragonTalon then
				return tweenManager:StopTween()
			end

			task.spawn(function()
				while tbl.AutoUpgradeDragonTalon and task.wait(0.5) do
					local cframe = CFrame.new(5661.89014, 1211.31909, 864.836731, 0.811413169, -1.36805838e-08, -0.584473014, 4.75227395e-08, 1, 4.25682458e-08, 0.584473014, -6.23161966e-08, 0.811413169)
					tweenManager:topos(cframe)

					if v18.Character and v18.Character:FindFirstChild("HumanoidRootPart") and (cframe.Position - v18.Character.HumanoidRootPart.Position).Magnitude <= 5 then
						v4.Modules.Net["RF/InteractDragonQuest"]:InvokeServer({ NPC = "Uzoth", Command = "Upgrade" })
					end
				end
			end)
		end

		tbl19.CraftPrehistoricItem = function(arg)
			net:WaitForChild("RF/Craft"):InvokeServer("Craft", arg, 1, {})
		end

		tbl19.ChangeDracoRace = function()
			if v18:DistanceFromCharacter(Vector3.new(5773, 1210, 807)) <= 5 then
				net("RF/InteractDragonQuest"):InvokeServer({ NPC = "Dragon Wizard", Command = "DragonRace" })
			else
				tweenManager:topos(CFrame.new(5773, 1210, 807))
			end
		end

		tbl19.UnlockDungeonDifficulty = function()
			pcall(function()
				v4.DungeonShared.DataRemote:InvokeServer("TryUnlockDifficulty", "Simulation", "Hard")
			end)

			pcall(function()
				v4.DungeonShared.DataRemote:InvokeServer("TryUnlockDifficulty", "Simulation", "Challenge")
			end)

			pcall(function()
				net["RF/DungeonNPCNetworkFunction"]:InvokeServer("UnlockDifficulty")
			end)

			pcall(function()
				net["RF/DungeonNPCNetworkFunction"]:InvokeServer("UnlockNext")
			end)

			tbl6:SendNotify("Dungeon", "Attempted to unlock difficulty", 4)
		end

		tbl19.TPDungeonHub = function()
			net["RF/DungeonNPCNetworkFunction"]:InvokeServer("TeleportToDungeonHub", false)
		end

		tbl19.TPDungeonBack = function()
			net["RF/DungeonNPCNetworkFunction"]:InvokeServer("TeleportBack")
		end

		tbl19.OpenNormalFruitShop = function()
			require(v4.Controllers.UI.FruitShop):Open()
		end

		tbl19.OpenAdvFruitShop = function()
			require(v4.Controllers.UI.FruitShop):Open("AdvancedFruitDealer")
		end

		tbl19.GetFruitSpawnStatus = function()
			if v18.Character and v18.Character:FindFirstChild("HumanoidRootPart") and v18.Character.HumanoidRootPart.Position then
				local v25 = next
				local children2, v26 = v2:GetChildren()
				local n2 = 0
				local huge = math.huge

				for _, v27 in v25, children2, v26 do
					if v27:IsA("Model") and string.find(v27.Name, "Fruit") then
						local handle = v27:FindFirstChild("Handle")

						if handle and handle:IsA("BasePart") then
							n2 += 1
							local v28 = v18:DistanceFromCharacter(handle.Position)

							if v28 < huge then
								huge = v28
							end
						end
					end
				end

				return n2 > 0 and string.format("Fruits Found: %d\nPosition: %.2f Studs Away", n2, huge) or "No fruits detected nearby."
			end

			return "Scanning for fruit..."
		end

		tbl19.TPAdvFruitDealer = function()
			if map:FindFirstChild("MysticIsland") then
				local v25 = getnilinstances()
				local v26 = next
				local children2, v27 = v4.NPCs:GetChildren()

				for _, v28 in v26, children2, v27 do
					table.insert(v25, v28)
				end

				for _, v28 in pairs(v25) do
					if v28.Name == "Advanced Fruit Dealer" then
						tweenManager:topos(v28.PrimaryPart.CFrame)
					end
				end
			end
		end

		local function fn48()
			local tbl21 = {}

			local ok, result = pcall(function()
				return Net:RemoteFunction("GetAllItemValues"):InvokeServer()
			end)

			if ok and result then
				for _, v25 in next, result, nil do
					if v25.Key == "AccessoryType" and v25.Value == "Trinket" or v25.Key == "Type" and v25.Value == "Trinket" then
						if v25.NetworkedUID then
							table.insert(tbl21, v25.NetworkedUID)
						end
					end
				end
			end

			return tbl21
		end

		tbl19.BuyTrinket = function()
			tbl6:SendNotify("Trinkets", pcall(function()
				return v4.Remotes.AccessoryInteract:InvokeServer("d")
			end) and "Purchased Trinket!" or "Failed to purchase trinket.", 4)
		end

		tbl19.FuseTrinkets = function()
			local v25 = fn48()

			if #v25 >= 3 then
				tbl6:SendNotify("Trinkets", pcall(function()
					return v4.Remotes.AccessoryInteract:InvokeServer("a", v25[1], v25[2], v25[3])
				end) and "Fused 3 Trinkets successfully!" or "Failed to fuse trinkets.", 4)
			else
				tbl6:SendNotify("Trinkets", "Need at least 3 trinkets (Found: " .. tostring(#v25) .. ")", 4)
			end
		end

		tbl19.RefineTrinket = function()
			local v25 = fn48()

			if #v25 >= 1 then
				tbl6:SendNotify("Trinket Refiner", pcall(function()
					return v4.Remotes.AccessoryInteract:InvokeServer("c", v25[1])
				end) and "Refined trinket!" or "Failed to refine trinket.", 4)
			else
				tbl6:SendNotify("Trinket Refiner", "No trinket available to refine.", 4)
			end
		end

		tbl19.OpenTrinketMergeGUI = function()
			pcall(function()
				v18:WaitForChild("PlayerGui"):WaitForChild("AccessoryMerge").Open:Fire(false)
			end)
		end

		tbl19.OpenTrinketRefineGUI = function()
			pcall(function()
				v18:WaitForChild("PlayerGui"):WaitForChild("AccessoryMerge").Open:Fire(true)
			end)
		end

		tbl19.OpenTrinketScrapGUI = function()
			pcall(function()
				v18:WaitForChild("PlayerGui"):WaitForChild("AccessoryTrasher").Open:Fire()
			end)
		end

		tbl19.InitTempleOfTime = function()
			pcall(function()
				v4:FindFirstChild("MapStash"):FindFirstChild("Temple of Time").Parent = v2:FindFirstChild("Map")
			end)
		end

		tbl19.TPRaceDoor = function()
			if data and data.Race and tbl12[data.Race.Value] then
				tweenManager:topos(tbl12[data.Race.Value])
			end
		end

		tbl19.ResetCharHead = function()
			if v18.Character and v18.Character:FindFirstChild("Head") then
				v18.Character.Head:Destroy()
			end
		end

		local tbl21 = {
			GreatTree = CFrame.new(2948, 2282, -7214),
			TempleOfTime = CFrame.new(28286, 14895, 103),
			AncientOne = CFrame.new(28982, 14888, -120),
			LeverPull = CFrame.new(28575, 14937, 72),
			SafeZone = CFrame.new(28273, 14897, 157),
			PvpZone = CFrame.new(28767, 14967, -164),
			Clock = CFrame.new(29552, 15069, -86),
		}

		tbl19.TPTrialArea = function(arg)
			if tbl21[arg] then
				tweenManager:topos(tbl21[arg])
			end
		end

		tbl19.TeleportJobID = function(arg)
			local str5 = tostring(arg):gsub("`", ""):gsub("lua", ""):gsub("%s+", "")
			v4.__ServerBrowser:InvokeServer("teleport", str5)
		end

		tbl19.TeleportQuantumPremium = function(arg)
			local str5 = tostring(arg):gsub("`", ""):gsub("lua", ""):gsub("QuantumOnyx%-", ""):gsub("%s+", "")

			if fn4 then
				str5 = fn4(str5)
			end

			v4.__ServerBrowser:InvokeServer("teleport", str5)
		end

		tbl19.RejoinServer = function()
			v4.__ServerBrowser:InvokeServer("teleport", v4.__ServerBrowser:InvokeServer("getjob"))
		end

		tbl19.ServerHop = function()
			utilities:ServerHop()
		end

		tbl19.JoinAPI = joinAPI

		tbl19.JoinRaidBossServer = function()
			local selectBosstoHop = tbl.SelectBosstoHop

			if type(selectBosstoHop) == "number" or not selectBosstoHop or selectBosstoHop == "" then
				selectBosstoHop = bossHopNames[selectBosstoHop] or bossHopNames[1] or "rip_indra True Form"
			end

			selectBosstoHop = tbl14[selectBosstoHop] or selectBosstoHop or "Ripindra"

			if joinAPI then
				joinAPI(tostring(selectBosstoHop))
			end
		end

		tbl19.BuyItem = function(arg, arg2)
			local v25 = itemsToBuy and itemsToBuy[arg2] and itemsToBuy[arg2][arg]
			if not v25 then
				return
			end

			if arg2 == "Frags" or arg2 == "Ability" or arg2 == "Accessory" then
				tbl6:FireInvoke(unpack(v25))
			elseif arg2 == "Sword" then
				task.wait(0.1)
				tbl6:FireInvoke(arg == "Pole v.2" and v25 or "BuyItem", v25)
			elseif arg2 == "Gun" then
				task.wait(0.5)

				if arg == "Kabucha" then
					tbl6:FireInvoke(v25[1], v25[2], v25[3])
					tbl6:FireInvoke(v25[1], v25[2], "2")
				else
					tbl6:FireInvoke(unpack(v25))
				end
			end
		end

		tbl19.BuySelectedFruit = function()
			local selectFruitDealerFruit = tbl.SelectFruitDealerFruit
			if not selectFruitDealerFruit or selectFruitDealerFruit == "" then
				tbl6:SendNotify("Fruit Dealer", "Please select a fruit first.", 4)
				return
			end

			local ok, result = pcall(function()
				return tbl6:FireInvoke("GetFruits")
			end)

			if ok and typeof(result) == "table" then
				for _, v25 in next, result, nil do
					if v25 and (v25.Name == selectFruitDealerFruit or v25.Name:match("^(.-)%-") == selectFruitDealerFruit:match("^(.-)%-")) then
						if v25.OnSale then
							local ok2 = pcall(function()
								return tbl6:FireInvoke("PurchaseRawFruit", v25.Name, false)
							end)

							local v26 = tbl6
							local sendNotify = v26.SendNotify

							if ok2 then
								ok2 = "Purchased " .. v25.Name .. " for $" .. fn15(v25.Price or 0) .. "!"
							end

							sendNotify(v26, "Fruit Dealer", ok2 or "Failed to purchase " .. v25.Name, 5)
						else
							tbl6:SendNotify("Fruit Dealer", v25.Name .. " is currently out of stock!", 4)
						end

						return
					end
				end
			end

			tbl6:SendNotify("Fruit Dealer", "Could not check fruit stock.", 4)
		end

		tbl19.BuyCyborgRace = function()
			tbl6:FireInvoke("CyborgTrainer", "Buy")
		end

		tbl19.BuyGhoulRace = function()
			tbl6:FireInvoke("Ectoplasm", "BuyCheck", 4)
			tbl6:FireInvoke("Ectoplasm", "Change", 4)
		end

		local tbl22 = {
			["Common Scroll"] = "CommonScroll",
			["Rare Scroll"] = "RareScroll",
			["Legendary Scroll"] = "LegendaryScroll",
			["Mythical Scroll"] = "MythicalScroll",
		}

		tbl19.CraftScroll = function()
			local selectScrollType = tbl.SelectScrollType or "Common Scroll"
			local str5 = tbl22[selectScrollType] or "CommonScroll"
			local n2 = tonumber(tbl.ScrollCraftAmount) or 1

			tbl6:SendNotify("Scroll Craft", pcall(function()
				return Net:RemoteFunction("Craft"):InvokeServer(str5, n2)
			end) and "Crafted " .. tostring(n2) .. "x " .. selectScrollType .. "!" or "Failed to craft scroll (check materials)", 5)
		end

		tbl19.OpenTitleNames = function()
			pcall(function()
				v18:WaitForChild("PlayerGui"):WaitForChild("TitlesMenu").Open:Fire()
			end)
		end

		tbl19.OpenAwakenings = function()
			pcall(function()
				v18.PlayerGui.Main.AwakeningToggler.Visible = true
			end)
		end

		tbl19.OpenHakiColors = function()
			pcall(function()
				v18.PlayerGui.Main.Colors.Visible = true
			end)
		end

		tbl19.SetWalkSpeed = function(walkSpeed)
			tbl.WalkSpeed = walkSpeed

			if tbl.WalkSpeed and v18.Character and v18.Character:FindFirstChild("Humanoid") then
				v18.Character.Humanoid:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
					v18.Character.Humanoid.WalkSpeed = tbl.WalkSpeed
				end)

				v18.Character.Humanoid.WalkSpeed = tbl.WalkSpeed
			end
		end

		tbl19.SetJumpPower = function(jumpPower)
			tbl.JumpPower = jumpPower

			if tbl.JumpPower and v18.Character and v18.Character:FindFirstChild("Humanoid") then
				v18.Character.Humanoid.JumpPower = tbl.JumpPower
			end
		end

		local function fn49(arg)
			for _, descendant in pairs(v2:GetDescendants()) do
				if descendant:IsA("BasePart") and not descendant.Parent:FindFirstChild("Humanoid") and not descendant.Parent.Parent:FindFirstChild("Humanoid") then
					descendant.LocalTransparencyModifier = arg and 0.7 or 0
				end
			end
		end

		tbl19.ToggleXray = function(arg)
			fn49(arg)
		end

		local cameraMaxZoomDistance = v18.CameraMaxZoomDistance

		tbl19.ToggleInfiniteZoom = function(arg)
			v18.CameraMaxZoomDistance = arg and math.huge or cameraMaxZoomDistance
		end

		tbl19.ToggleWhiteScreen = function(whiteScreen)
			tbl.White_Screen = whiteScreen
			v6:Set3dRenderingEnabled(not whiteScreen)
		end

		tbl19.ToggleBlackScreen = function(blackScreen)
			tbl.BlackScreen = blackScreen

			pcall(function()
				if v18.PlayerGui.Main:FindFirstChild("Blackscreen") then
					v18.PlayerGui.Main.Blackscreen.Size = blackScreen and UDim2.new(1000, 0, 1000, 1000) or UDim2.new(1, 0, 1000, 1000)
				end
			end)
		end

		tbl19.RedeemAllCodes = function()
			task.spawn(function()
				if tbl6 and tbl6.SendNotify then
					tbl6:SendNotify("Codes", "Fetching working codes from Blox Fruits Wiki...", 3)
				end

				local tbl23 = {}
				local tbl24 = {}

				local function fn50(arg)
					if type(arg) == "string" then
						local str5 = arg:gsub("%s+", ""):gsub("\"", ""):gsub("'", "")

						if str5 ~= "" and not tbl24[str5] then
							tbl24[str5] = true
							table.insert(tbl23, str5)
						end
					end
				end

				if fn2 then
					pcall(function()
						local v25 = fn2({ Url = "https://blox-fruits.fandom.com/wiki/Codes", Method = "GET" })

						if v25 and v25.StatusCode == 200 and v25.Body then
							local body = v25.Body
							local pos = body:find("id=\"Working_Codes\"") or body:find("Working_Codes")
							local pos2 = body:find("id=\"Expired_Codes\"") or body:find("Expired_Codes")

							if pos then
								local str5 = pos2 and body:sub(pos, pos2) or body:sub(pos, pos + 35000)

								for match in str5:gmatch("<td><code>([^<]+)</code>") do
									fn50(match)
								end

								for match in str5:gmatch("data%-tpt%-row%-id=\"([^\"]+)\"") do
									fn50(match)
								end
							end
						end
					end)
				end

				local n2 = #tbl23
				local redeem = v4:FindFirstChild("Remotes") and v4.Remotes:FindFirstChild("Redeem")
				local n3 = 0

				if redeem then
					for _, v25 in ipairs(tbl23) do
						local ok, result = pcall(function()
							return redeem:InvokeServer(v25)
						end)

						if ok and result and (result == "SUCCESS" or result == true or tostring(result):find("Success")) then
							n3 += 1
						end

						task.wait(0.06)
					end
				end

				if tbl6 and tbl6.SendNotify then
					tbl6:SendNotify("Codes", string.format("Checked %d working codes! (%d successfully redeemed)", n2, n3), 4)
				end
			end)
		end

		tbl19.ForceFPSBoost = function()
			local terrain = v2:FindFirstChildOfClass("Terrain")

			if terrain then
				terrain.WaterWaveSize = 0
				terrain.WaterWaveSpeed = 0
				terrain.WaterReflectance = 0
				terrain.WaterTransparency = 0
			end

			v7.GlobalShadows = false
			v7.FogEnd = 9e9
			settings().Rendering.QualityLevel = 1

			for _, descendant in pairs(game:GetDescendants()) do
				if descendant:IsA("Part") or descendant:IsA("UnionOperation") or descendant:IsA("MeshPart") or descendant:IsA("CornerWedgePart") or descendant:IsA("TrussPart") then
					descendant.Material = "Plastic"
					descendant.Reflectance = 0
				elseif descendant:IsA("Decal") then
					descendant.Transparency = 1
				elseif descendant:IsA("ParticleEmitter") or descendant:IsA("Trail") then
					descendant.Lifetime = NumberRange.new(0)
				elseif descendant:IsA("Explosion") then
					descendant.BlastPressure = 1
					descendant.BlastRadius = 1
				end
			end

			for _, descendant in pairs(v7:GetDescendants()) do
				if descendant:IsA("BlurEffect") or descendant:IsA("SunRaysEffect") or descendant:IsA("ColorCorrectionEffect") or descendant:IsA("BloomEffect") or descendant:IsA("DepthOfFieldEffect") then
					descendant.Enabled = false
				end
			end

			local v25 = next
			local children2, v26 = v2:GetChildren()

			for _, v27 in v25, children2, v26 do
				if v27:IsA("ForceField") or v27:IsA("Sparkles") or v27:IsA("Smoke") or v27:IsA("Fire") then
					pcall(function()
						v27:Destroy()
					end)
				end
			end
		end

		tbl19.OpenDevConsole = function()
			pcall(function()
				game:GetService("StarterGui"):SetCore("DevConsoleVisible", true)
			end)
		end

		tbl19.CleanMemory = function()
			if tbl2 and tbl2.Performance and tbl2.Performance.CleanMemory then
				tbl2.Performance.CleanMemory()
			end

			tbl6:SendNotify("Memory Cleaner", "Garbage collection completed & memory trimmed!", 4)
		end

		tbl19.OnFastModeToggle = function(arg)
			task.spawn(function()
				if tbl2 and tbl2.Performance and tbl2.Performance.SetFastMode then
					tbl2.Performance.SetFastMode(arg)
				end
			end)
		end

		tbl19.SendTestWebhook = function()
			if tbl.Webhook and tbl.Webhook ~= "" then
				if PostWebhook and WeeboLogs then
					PostWebhook(tbl.Webhook, WeeboLogs("Test Notification", {
						Extra = "**Status:** Webhook connection is active & working properly!",
						Field2 = { name = "User", value = v18.Name },
					}))
				end

				tbl6:SendNotify("Webhook", "Test webhook dispatched!", 4)
			else
				tbl6:SendNotify("Webhook", "Please enter a valid Webhook URL first.", 4)
			end
		end

		tbl19.SendDataLogNow = function()
			if tbl2 and tbl2.Webhook and tbl2.Webhook.SendDataLog then
				tbl2.Webhook:SendDataLog("Quantum Onyx - Manual Data Log Request", "Triggered manually via UI button.")
			end

			tbl6:SendNotify("Data Log", "Data Log webhook sent successfully!", 5)
		end

		task.spawn(function()
			while task.wait(3) do
				if tbl.AutoFastMode and tbl2 and tbl2.Performance and not tbl2.Performance.FastMode then
					tbl2.Performance.SetFastMode(true)
				end
			end
		end)

		local function fn50(arg, arg2)
			local ok, result = xpcall(arg2, function(arg3)
				return tostring(arg3) .. "\n" .. debug.traceback()
			end)

			if not ok then
				warn(string.format("[Quantum ERROR] Error while building UI Tab '%s':\n%s", arg, tostring(result)))
			end

			return ok
		end

		fn50("Home", function()
			local v25 = tbl15.Home:addSection()
			local v26 = v25:addMenu("Main Farm")
			local v27 = v26:addLabel("Debug Functions", "None")

			task.spawn(function()
				local flag4 = false

				while true do
					task.wait(1)
					local v28 = tbl6.GetEnabledFunctionNames()
					local flag5 = false

					for _, v29 in ipairs(v28) do
						if tbl6.IsMultiFunction(v29) then
							flag5 = true
							break
						end
					end

					if flag5 and not flag4 and tbl6.ActiveFunction == nil then
						v27:RefreshDesc("<font color=\"#FFAA00\"><b>Initializing Multifunctions, wait...</b></font>")
						continue
					end

					if flag5 then
						flag4 = true
					end

					local n2 = 0

					for _, v29 in ipairs(v28) do
						local v30 = tbl6.Functions[v29]

						if v30 and not v30.NoLock and not tbl6.IsMultiFunction(v29) then
							n2 += 1
						end
					end

					local tbl23 = {}

					for _, v29 in ipairs(v28) do
						local v30 = tbl6.Functions[v29]

						if v30 and not v30.NoLock then
							local functionDisplayNames = tbl6.FunctionDisplayNames and tbl6.FunctionDisplayNames[v29] or v29
							table.insert(tbl23, "<font color=\"" .. ((tbl6.IsMultiFunction(v29) or n2 < 2) and "#00FF00" or "#FF0000") .. "\"><b>" .. functionDisplayNames .. "</b></font>")
						end
					end

					v27:RefreshDesc(#tbl23 > 0 and table.concat(tbl23, "\n") or "None")
				end
			end)

			tbl16:CreateDropdown(v26, "Weapon", "SelectWeapon", "Melee", { "Melee", "Sword", "Blox Fruit", "Gun" }, { global = true })
			tbl16:CreateDropdown(v26, "Farm Method", "FarmMode", "Quest", { "Quest", "No Quest", "Nearest" }, { global = true })
			tbl16:CreateDropdown(v26, "Quest Farm Mode", "QuestFarmMode", "Double Quest", { "Single Quest", "Double Quest", "Triple Quest" }, { global = true, save = true })
			tbl16:CreateSlider(v26, "Nearest (Distance)", "checknearestdist", 1000, 5000, 1500, { global = true })
			tbl16:CreateToggle(v26, "Auto Farm", "AutoFarm", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v26, "Take Quest", "AcceptQuests", false, { global = true, save = true, description = "Accept Quest for Bones/Cakes" })
			tbl16:CreateToggle(v26, "Auto Bones", "AutoFarmBones", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v26, "Enable Mastery", "MasteryFarm", false, { global = true, save = true })
			tbl16:CreateSlider(v26, "Health Mob%", "HealthMob", 15, 100, 25, { global = true })
			tbl16:CreateToggle(v26, "Auto Random Surprise", "Auto_Random_Surprise", false, { global = true, save = true })
			tbl16:CreateToggle(v26, "Auto Pray", "AutoPray", false, { global = true })
			tbl16:CreateToggle(v26, "Auto Try Luck", "AutoTryLuck", false, { global = true })
			tbl16:CreateToggle(v26, "Auto Katakuri", "AutoFarmPrince", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v26, "Ignore Katakuri", "IgnoreCakePrince", false, { global = true })
			tbl16:CreateToggle(v26, "Auto Dough King", "AutoDoughKing", false, { global = true, save = true, stop = true })

			tbl16:CreateToggle(v26, "Ignore Farm Dough King Item", "IgnoreDoughChaliceFarm", false, {
				global = true,
				save = true,
				description = "this function will make the Auto Dough King only focus on boss and will not try to get chalice",
			})

			tbl16:CreateDropdown(v26, "Select Material", "SelectMaterial", tbl17.Materials and tbl17.Materials[1] or "Leather + Scrap Metal", tbl17.Materials or {}, { global = true })
			tbl16:CreateToggle(v26, "Auto Farm Material", "AutoMaterial", false, { global = true, stop = true })
			local v28 = v25:addMenu("Boss Farm")
			tbl16:CreateDropdown(v28, "Select Boss", "SelectBoss", 1, tbl17.BossNames or {}, { global = true })
			tbl16:CreateToggle(v28, "Auto Farm Boss", "AutoFarmBoss", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v28, "Auto Kill All Bosses", "AutoKillAllBosses", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v28, "Get Boss Quest", "GetBossQuest", false, { global = true, save = true, description = "Automatically takes the boss quest before attacking" })
			local v29 = v25:addMenu("Tyrant Farm")

			tbl16:CreateToggle(v29, "Auto Summon Kill Tyrant Of The Skies", "AutoTyrantOfTheSkies", false, {
				global = true,
				save = true,
				stop = true,
				description = "turn on auto skill or gun shooting for destroying vases",
			})

			tbl16:CreateToggle(v29, "Use Skull Guitar for Vases", "ShootGunTyrant", true, {
				global = true,
				save = true,
				description = "Uses Skull Guitar custom shoot to destroy Tyrant vases",
			})

			local v30 = v25:addMenu("Chest Farm")
			tbl16:CreateToggle(v30, "Start Farming Chest", "AutoChest", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v30, "Stop If Items", "StopChest", false, { global = true, save = true })
			tbl16:CreateToggle(v30, "Auto Hop Server On Chests", "AutoHopChest", false, { global = true, save = true })
			tbl16:CreateSlider(v30, "Chest Hop Target Count", "ChestHopCount", 1, 50, 10, { global = true, save = true })
			tbl16:CreateToggle(v30, "Stop Hop If Chalice / Fist", "StopHopChestIfChalice", true, { global = true, save = true })
			local v31 = tbl15.Home:addSection()
			local v32 = v31:addMenu("Farm Settings")
			tbl16:CreateSlider(v32, "Tweening Speed", "TweenSpeed", 10, 250, 250, { global = true })
			tbl16:CreateToggle(v32, "Bypass TP ", "BypassTP", false, { locked = false, save = true, global = true })
			tbl16:CreateSlider(v32, "Farm Distance", "PosY", 0, 30, 18, { global = true })
			tbl16:CreateSlider(v32, "Bring Radius", "BringMonsterRadius", 150, 400, 350, { global = true })
			tbl16:CreateDropdown(v32, "Pos Method", "PosMethod", "Above", { "Above", "Orbit" }, { global = true })
			tbl16:CreateToggle(v32, "Start Bring", "BringMonster", true, { global = true, save = true })
			tbl16:CreateDropdown(v32, "Attack Method", "FastSettings", "Fast Attack", { "Fast Attack", "Legit Attack" }, { global = true })
			tbl16:CreateSlider(v32, "Fast Attack Delay", "FastAttackDelay", 0, 1, 0, { global = true, step = 0.01 })
			tbl16:CreateToggle(v32, "Fast Attack", "AutoAttack", true, { global = true, save = true })
			tbl16:CreateToggle(v32, "Quantum Attack", "QuantumAttack", false, { global = true })
			tbl16:CreateToggle(v32, "Auto Attack Gun", "AutoAttackGun", true, { global = true, save = true })

			tbl16:CreateDropdown(v32, "Dragonstorm Mode", "DragonstormMode", "Spread Damage", { "Spread Damage", "Single Damage" }, {
				global = true,
				save = true,
				description = "Choose between Spread Damage or Single Damage for Dragonstorm gun",
			})

			tbl16:CreateSlider(v32, "Gun Shoot Amount", "ShootAmount", 1, 10, 1, { global = true, save = true, description = "Number of shots to fire per attack cycle" })
			tbl16:CreateToggle(v32, "Remove Fast Attack Animation", "RemoveAnimationFast", true, { global = true, save = true })
			tbl16:CreateToggle(v32, "attack mobs", "attackmobs", true, { global = true, save = true })
			tbl16:CreateToggle(v32, "attack players", "attackplayers", true, { global = true, save = true })
			tbl16:CreateToggle(v32, "Auto Activate Observation Haki", "AutoActivateObservationHaki", false, { global = true, save = true })
			tbl16:CreateToggle(v32, "Auto Set Spawn Point", "AutoSetSpawnPoint", false, { global = true, save = true })
			tbl16:CreateToggle(v32, "Debounce Quests", "QuestDebounce", false, { global = true })
			tbl16:CreateToggle(v32, "Bypass Get Quest", "BypassGetQuest", false, { global = true, save = true, description = "Gets the quest without teleporting to the quest NPC" })
			tbl16:CreateDropdown(v32, "Select Team", "TeamSelectLoad", 1, { "Pirates", "Marines" }, { global = true })

			tbl16:CreateToggle(v32, "Auto Load Script on Load", "AutoLoadScriptonLoad", false, {
				global = true,
				save = true,
				description = "Works on higher unc executors",
				callback = tbl19.OnAutoLoadScript,
			})

			tbl16:CreateToggle(v32, "Disable Damage Counter", "DisableDamageCounter", false, { callback = tbl19.ToggleDamageCounter })
			tbl16:CreateToggle(v32, "Disable Notifications", "DisableNotifications", false, { callback = tbl19.ToggleNotifications })
			tbl16:CreateToggle(v32, "Walk in Water", "Water", true, { callback = tbl19.ToggleWalkInWater })
			tbl16:CreateToggle(v32, "Auto Hop when 30mins", "AutoHopwhen30mins", false, { locked = false, global = true, save = true, callback = tbl19.OnAutoHop30Mins })
			tbl16:CreateToggle(v32, "Auto Hop When Admin Joined", "HopWhenAdmin", true, { callback = tbl19.ToggleHopAdmin })
			tbl16:CreateToggle(v32, "Anti Afk", "AntiAFK", true, { callback = tbl19.ToggleAntiAFK })

			if tbl19.RemoveEffects then
				v32:addButton("Remove Effects", tbl19.RemoveEffects)
			end

			local v33 = v31:addMenu("Farm Settings")
			tbl16:CreateDropdown(v33, "Select Skills", "SelectSkills", "Blox Fruit", { "Blox Fruit", "Melee", "Sword", "Gun" }, { global = true }, true)
			tbl16:CreateDropdown(v33, "Blox Fruit Skills", "BloxFruitKeys", "Z", { "Z", "X", "C", "V", "F" }, { global = true }, true)
			tbl16:CreateDropdown(v33, "Melee Skills", "MeleeKeys", "Z", { "Z", "X", "C" }, { global = true }, true)
			tbl16:CreateDropdown(v33, "Sword Skills", "SwordKeys", "Z", { "Z", "X" }, { global = true }, true)
			tbl16:CreateDropdown(v33, "Gun Skills", "GunKeys", "Z", { "Z", "X" }, { global = true }, true)
			tbl16:CreateToggle(v33, "Auto Use Skills", "AutoSkills", false, { global = true, save = true })
			local v34 = v31:addMenu("Skills Settings")
			tbl16:CreateSlider(v34, "Z Hold Time (ms)", "HoldTime_Z", 0, 5, 0, { global = true, save = true, step = 0.1 })
			tbl16:CreateSlider(v34, "X Hold Time (ms)", "HoldTime_X", 0, 5, 0, { global = true, save = true, step = 0.1 })
			tbl16:CreateSlider(v34, "C Hold Time (ms)", "HoldTime_C", 0, 5, 0, { global = true, save = true, step = 0.1 })
			tbl16:CreateSlider(v34, "V Hold Time (ms)", "HoldTime_V", 0, 5, 0, { global = true, save = true, step = 0.1 })
			tbl16:CreateSlider(v34, "F Hold Time (ms)", "HoldTime_F", 0, 5, 0, { global = true, save = true, step = 0.1 })
			tbl16:CreateSlider(v34, "Blox Fruit Skill Delay (ms)", "BloxFruitDelay", 0, 5, 0, { global = true, save = true, step = 0.1 })
			tbl16:CreateSlider(v34, "Melee Skill Delay (ms)", "MeleeDelay", 0, 5, 0, { global = true, save = true, step = 0.1 })
			tbl16:CreateSlider(v34, "Sword Skill Delay (ms)", "SwordDelay", 0, 5, 0, { global = true, save = true, step = 0.1 })
			tbl16:CreateSlider(v34, "Gun Skill Delay (ms)", "GunDelay", 0, 5, 0, { global = true, save = true, step = 0.1 })
		end)

		fn50("Sub Farm", function()
			task.wait()
			local v25 = tbl15.Sub:addSection()
			local v26 = v25:addMenu("World Farm")
			tbl16:CreateToggle(v26, "Auto Second Sea Quest", "AutoSecondSea", false, { global = true, stop = true })
			tbl16:CreateToggle(v26, "Auto Third Sea Quest", "AutoThirdSea", false, { global = true, stop = true })
			local v27 = v25:addMenu("Quest Farm")
			tbl16:CreateToggle(v27, "Complete Saber Quest", "AutoUnlockSaber", false, { global = true, stop = true })
			tbl16:CreateToggle(v27, "Complete Bartilo Quest", "AutoBartiloQuest", false, { global = true, stop = true })
			tbl16:CreateToggle(v27, "Complete Citizen Quest", "CompleteCitizenQuest", false, { global = true, stop = true })
			tbl16:CreateToggle(v27, "Complete Rainbow Haki Quest", "GetRainbowHaki", false, { global = true, stop = true })
			local v28 = v25:addMenu("Items Farm")
			tbl16:CreateToggle(v28, "Auto Get Yama (Fully)", "AutoYama", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v28, "Auto Get Tushita (Fully)", "AutoTushita", false, { global = true, save = true, stop = true })

			tbl16:CreateToggle(v28, "Auto Get CDK (Fully)", "AutoCDKQuest", false, {
				global = true,
				locked = false,
				stop = true,
				save = true,
				description = "don't turn on remove fog while using this function",
			})

			tbl16:CreateToggle(v28, "Auto Get Rengoku (Fully)", "AutoRengoku", false, { global = true, stop = true })
			tbl16:CreateToggle(v28, "Auto Get TTK (Fully)", "AutoTTK", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v28, "Auto Evolve DarkBlade (V2)", "AutoGetDBV2", false, { locked = false, global = true, stop = true })
			tbl16:CreateToggle(v28, "Auto Shark Anchor (Fully)", "AutoSharkAnchor", false, { locked = false, global = true, stop = true })
			tbl16:CreateToggle(v28, "Auto Get Skull Guitar (Fully)", "AutoGetSkullGuitar", false, { global = true, locked = false, save = true, stop = true })
			tbl16:CreateToggle(v28, "Ignore Material Farm for Skull Guitar", "IgnoreMaterialFarmGuitar", false, { global = true, locked = false, stop = true })
			local v29 = v25:addMenu("Sword Mastery")
			tbl16:CreateSlider(v29, "Select Sword Mastery", "SelectSwordMastery", 100, 600, 600, { locked = false, global = true })
			tbl16:CreateToggle(v29, "Auto Mastery Swords (Fully)", "AutoMasterySwords", false, { global = true, save = true })
			local v30 = v25:addMenu("Fight Style Obtainment")
			tbl16:CreateToggle(v30, "Auto Death Step", "AutoDeathStep", false, { global = true, stop = true })
			tbl16:CreateToggle(v30, "Auto Sharkman Karate", "AutoSharkmanKarate", false, { global = true, stop = true })
			tbl16:CreateToggle(v30, "Auto Electric Claw", "AutoElectricClaw", false, { global = true, stop = true })
			tbl16:CreateToggle(v30, "Auto Dragon Talon", "AutoDragonTalon", false, { global = true, stop = true })
			local v31 = tbl15.Sub:addSection()
			local v32 = v31:addMenu("Timely Farm")
			tbl16:CreateToggle(v32, "Auto Elite Hunter", "AutoTaskEliteHunter", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v32, "Auto Factory Raid", "AutoFactoryRaid", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v32, "Auto Pirate Raid", "AutoFarmPirateRaid", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v32, "Auto Soul Reaper", "AutoSoulReaper", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v32, "Auto Darkbeard", "AutoDarkbeard", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v32, "Auto Greybeard", "AutoGreybeard", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v32, "Auto Cursed Captain", "AutoCursedCaptain", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v32, "Auto Open Colors Plate", "AutoOpenColorsTask", false, { global = true, save = false, stop = true })
			tbl16:CreateToggle(v32, "Auto True Form Rip Indra", "AutoRipIndra", false, { global = true, save = true, stop = true })
			local v33 = v31:addMenu("Other Farm")
			tbl16:CreateToggle(v33, "Start Farm Observation", "AutoFarmObservation", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v33, "Auto Get Observation V2", "AutoKenV2", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v33, "Farm Observation Hopping", "StartObsHop", false, { global = true, save = true })
			tbl16:CreateToggle(v33, "Auto Dummy Training", "DummyTraining", false, { global = true, save = true, stop = true })
		end)

		fn50("Sea Event", function()
			task.wait()
			local v25 = tbl15.Sevent:addSection()
			local v26 = v25:addMenu("Mirage Event")
			tbl16:CreateToggle(v26, "Auto Find Mirage Island", "AutoFindMirageIsland", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v26, "Teleport to Mirage", "AutoTeleportMirage", false, { global = true, save = true, stop = true })
			local v27 = v25:addMenu("Kitsune Event")
			tbl16:CreateToggle(v27, "Auto Find Kitsune Island", "AutoFindKitsuneIsland", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v27, "Teleport to Shrine", "AutoTeleportKitsune", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v27, "Auto Collect Azure Embers", "CollectAzure", false, { global = true, save = true, stop = true })
			tbl6._BlueMoonState = "FIND_ISLAND"
			tbl16:CreateToggle(v27, "Auto Kitsune Farm", "AutoBlueMoonFarm", false, { global = true, lock = true, save = true, stop = true })
			tbl16:CreateSlider(v27, "Set Azure Ember", "SetAzureEmber", 1, 25, 1, { global = true })
			tbl16:CreateToggle(v27, "Auto Trade Azure Ember", "TradeAzureEmber", false, { global = true, save = true })
			local v28 = v25:addMenu("Leviathan Hunt")

			v28:addButton("Bribe", tbl19.BribeLeviathan or function()
			end)

			tbl6._FindLeviathan = tbl16:CreateToggle(v28, "Auto Find Leviathan", "AutoFindLeviatan", false, { locked = false, global = true, stop = true })

			tbl16:CreateToggle(v28, "Ignore Sea Events While Finding", "AutoIgnoreSeaEventsLeviathan", false, {
				global = true,
				save = true,
				description = "Ignores sea beasts, sharks, and ships so boat sails uninterrupted to Leviathan",
			})

			tbl16:CreateToggle(v28, "Auto Kill Leviathan", "AutoKillLeviathan", false, { locked = false, global = true, stop = true })
			tbl16:CreateToggle(v28, "Auto Sail back to Tiki", "AutoSailbacktoTiki", false, { locked = false, global = true, stop = true })
			local v29 = tbl15.Sevent:addSection()
			local v30 = v29:addMenu("Sea Farm")
			tbl16:CreateDropdown(v30, "Select Boat", "BoatSelected", "PirateBrigade", tbl17.BoatsList or {}, { global = true, save = true })
			tbl16:CreateDropdown(v30, "Select Zone", "SeaLevelSelected", 6, tbl17.ZoneList or {}, { global = true })
			tbl16:CreateSlider(v30, "Boat Height", "BoatPosY", 0, 150, 31, { locked = false, global = true })
			tbl16:CreateSlider(v30, "Boat Speed", "SpeedBoat", 10, 250, 230, { global = true })
			tbl16:CreateDropdown(v30, "Sea Event Targets", "SeaEventTargets", 1, tbl17.SeaEventTargets or {}, { global = true }, true)
			local getAllBoats = tbl19.GetAllBoats and tbl19.GetAllBoats() or { "My Boat" }
			local v31 = tbl16:CreateDropdown(v30, "Select Owned Boat", "SailTargetBoat", "My Boat", getAllBoats, { global = true })

			v30:addButton("Refresh Boats", function()
				if tbl19.GetAllBoats then
					getAllBoats = tbl19.GetAllBoats()
					v31:Refresh(getAllBoats)
				end
			end)

			tbl16:CreateToggle(v30, "ESP My Boat", "ESPMyBoat", false, {
				global = true,
				callback = function(espMyBoat)
					tbl.ESPMyBoat = espMyBoat

					if not espMyBoat then
						if ClearESP then
							ClearESP("MyBoat")
						end
					elseif MyBoatESP then
						MyBoatESP()
					end
				end,
			})

			tbl16:CreateToggle(v30, "Auto Drive", "AutoSail", false, { global = true, stop = true })

			v30:addButton("Buy New Boat", tbl19.BuyNewBoat or function()
			end)

			tbl16:CreateToggle(v30, "Auto Farm Sea Events", "AutoFarmSeaEvents", false, { global = true, description = "don't turn off Auto Drive when farming sea events, it's connected" })

			tbl16:CreateToggle(v30, "Protect Boat (Float in Combat)", "ProtectBoat", true, {
				global = true,
				save = true,
				description = "Floats your boat high in the air when fighting sea events to prevent damage",
			})

			tbl16:CreateToggle(v30, "Auto Buy New Boat When dies", "AutoBuyNewBoatWhendies", false, { global = true })
			tbl16:CreateToggle(v30, "Auto Reset Charater if boat destroyed", "ResetPlayerdestroyboat", false, { global = true })
			tbl16:CreateToggle(v30, "Auto Dodge Terror Shark", "DodgeTerror", true, { global = true, save = true })
			tbl16:CreateToggle(v30, "Auto Dodge Seabeast", "DodgefSeabeast", true, { global = true, save = true })
			tbl16:CreateToggle(v30, "Use M1 DragonStorm for Seabeast/ships", "UseDragonSforSeabeasts", false, { global = true })
			tbl16:CreateSlider(v30, "Manual Speed", "ManualBoatSpeed", 20, 250, 150, { global = true, save = true })
			tbl16:CreateToggle(v30, "Manual Increase Boat Speed", "ManualIncreaseBoatSpeed", false, { global = true, save = true })
			local Fishing = v29:addMenu("Fishing")
			tbl16:CreateDropdown(Fishing, "Fishing Rods", "SelectedRod", 1, tbl17.RodsList or {}, { global = true })
			tbl16:CreateDropdown(Fishing, "Baits", "SelectedBait", 1, tbl17.BaitsList or {}, { global = true })

			Fishing:addButton("Open Fish Index", tbl19.OpenFishIndex or function()
			end)

			tbl16:CreateToggle(Fishing, "Auto Fishing", "Auto_Fishing", false, { global = true })
			tbl16:CreateToggle(Fishing, "Auto Catch Chest", "AutoGetChest", false, { global = true })
			tbl16:CreateToggle(Fishing, "Auto Craft Bait", "AutoCraftBait", false, { global = true })
			tbl16:CreateToggle(Fishing, "Auto Get / Complete Angler Quest", "AutoGetAnglerQuest", false, { global = true, save = true })
			tbl16:CreateToggle(Fishing, "Auto Sell Fish", "AutoSellFish", false, { global = true })
			tbl16:CreateToggle(Fishing, "Auto Use Rod Skill", "AutoUseRodSkill", false, { global = true })
			tbl16:CreateToggle(v29:addMenu("FishSlap Minigame"), "Auto Fish Slap", "AutoSlap", false, { global = true })
		end)

		fn50("Player", function()
			task.wait()
			local v25 = tbl15.Player:addSection():addMenu("Player Stats")
			local v26 = v25:addLabel("Player Status", "Scanning for Information...")

			task.spawn(function()
				while task.wait(0.5) do
					if tbl19.GetStatsInfo then
						v26:RefreshDesc(tbl19.GetStatsInfo())
					end
				end
			end)

			tbl16:CreateSlider(v25, "Select Points", "PointsSlider", 0, 1000, 10, { global = true })
			tbl16:CreateToggle(v25, "Melee", "Melee", false, { global = true })
			tbl16:CreateToggle(v25, "Defense", "Defense", false, { global = true })
			tbl16:CreateToggle(v25, "Sword", "Sword", false, { global = true })
			tbl16:CreateToggle(v25, "Gun", "Gun", false, { global = true })
			tbl16:CreateToggle(v25, "Devil Fruit", "DemonFruit", false, { global = true })

			tbl16:CreateToggle(v25, "Start Adding Stats", "AutoStats", false, {
				global = true,
				callback = function(arg)
					if arg and tbl19.AutoStats then
						tbl19.AutoStats()
					end
				end,
			})

			local v27 = tbl15.Player:addSection()
			local v28 = v27:addMenu("ESP Menu")

			for _, v29 in next, {
				{ "Players ESP", "ESPPlayer", "Player", PlayerESP },
				{ "Islands ESP", "ESPIsland", "Island", IslandESP },
				{ "Fruits ESP", "DevilFruitESP", "Fruit", FruitESP },
				{ "Chests ESP", "ESPChest", "Chest", ChestESP },
				{ "Berries ESP", "ESP_Berries", "Berry", BerryESP },
				{ "Natural Fruits ESP (Pineapple, etc.)", "ESP_RealFruits", "RealFruit", RealFruitESP },
			}, nil do
				tbl16:CreateToggle(v28, v29[1], v29[2], false, { callback = function(arg)
					tbl[v29[2]] = arg

					if not arg then
						if ClearESP then
							ClearESP(v29[3])
						end
					elseif v29[4] then
						v29[4]()
					end
				end })
			end

			local v29 = v27:addMenu("PVP Menu")

			local function fn51()
				return tbl19.GetPlayerList and tbl19.GetPlayerList() or { "Nearest" }
			end

			local v30 = tbl16:CreateDropdown(v29, "Select Player", "SelectPlayer", 1, fn51(), { global = true })

			v29:addButton("Refresh Player List", function()
				if v30 and v30.Refresh then
					v30:Refresh(fn51())
				end
			end)

			tbl16:CreateToggle(v29, "Cam Lock", "CamLock", false, { global = true, callback = tbl19.OnCamLockToggle })
			tbl16:CreateToggle(v29, "Spectate Player", "SpectatePlayer", false, { global = true, callback = tbl19.OnSpectateToggle })
			tbl16:CreateToggle(v29, "Teleport to Player", "TeleporttoPlayer", false, { global = true, stop = true, callback = tbl19.OnTPPlayerToggle })
			tbl16:CreateToggle(v29, "Enable Aimbot ", "EnableAimbot", false, { global = true })

			v29:addButton("Get Player Quest", tbl19.GetPlayerHunterQuest or function()
			end)

			local v31 = v27:addMenu("Server Menu")
			local v32 = v31:addLabel("Server Status", "Loading...")
			tbl6._ServerInfo = v32

			v31:addButton("Refresh Server Info", function()
				pcall(function()
					if tbl19.StatusServer then
						v32:RefreshDesc(tbl19.StatusServer())
					end
				end)
			end)

			local v33 = v31:addLabel("Player Status", "Loading...")

			v31:addButton("Refresh Player Info", function()
				if tbl19.PlayerStatus then
					v33:RefreshDesc(tbl19.PlayerStatus())
				end
			end)

			local v34 = v31:addLabel("Fruit Stock", "Loading fruit stock...")

			v31:addButton("Refresh Fruit Stock", function()
				if tbl19.GetFruitStock then
					v34:RefreshDesc(tbl19.GetFruitStock())
				end
			end)

			task.spawn(function()
				task.wait(0.5)

				pcall(function()
					if tbl19.StatusServer and v32 then
						v32:RefreshDesc(tbl19.StatusServer())
					end
				end)
			end)
		end)

		fn50("Dragon Update", function()
			task.wait()
			local v25 = tbl15.Dragon:addSection()
			local v26 = v25:addMenu("Berry Farm")
			tbl16:CreateToggle(v26, "Auto Collect Berries", "AutoBerrySafe", false, { global = true, stop = true })
			tbl16:CreateToggle(v26, "Hop If No Berries", "HopIfNoBerries", false, { global = true, save = true })
			local v27 = v25:addMenu("Belt Obtainment")

			v27:addButton("Teleport to Dojo Trainer", tbl19.TPDojoTrainer or function()
			end)

			tbl16:CreateToggle(v27, "Auto White Belt", "AutoWhiteBelt", false, { global = true, stop = true })
			tbl16:CreateToggle(v27, "Auto Purple Belt", "AutoPurpleBelt", false, { global = true, stop = true })
			local v28 = tbl15.Dragon:addSection()
			local v29 = v28:addMenu("Prehistoric Event")
			tbl6._FindPrehistoricIsland = tbl16:CreateToggle(v29, "Auto Find Prehistoric Island", "AutoFindPrehistoricIsland", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v29, "Teleport to Prehistoric Island", "AutoTeleportPrehistoric", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v29, "Auto Complete Volcanic Event", "AutoVolcanicEvent", false, { global = true, stop = true })
			tbl16:CreateToggle(v29, "Use Skull Guitar for Volcano", "ShootGunVolcano", true, { global = true, save = true, description = "Uses Skull Guitar custom shoot to patch the volcano" })
			tbl16:CreateToggle(v29, "Auto Collect Bones", "AutoCollectBones", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v29, "Auto Collect Dragon Eggs", "AutoCollectEgg", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v29, "Auto Farm Blaze Ember", "AutoQuestBlaze", false, { global = true, save = true, stop = true })
			tbl16:CreateDropdown(v29, "Select Gun", "SelectGunBlaze", 1, { "Skull Guitar", "Bazooka" }, { global = true })
			tbl16:CreateToggle(v29, "Use Shoot Gun for tree quest", "ShootGunBlaze", false, { global = true, save = true })

			v29:addButton("Teleport to Dragon Hunter", tbl19.TPDragonHunter or function()
			end)

			v29:addButton("Teleport to Dragon Wizard", tbl19.TPDragonWizard or function()
			end)

			tbl16:CreateToggle(v29, "Auto Upgrade Dragon Talon", "AutoUpgradeDragonTalon", false, { callback = tbl19.ToggleUpgradeDragonTalon })

			v29:addButton("Craft Volcanic Magnet", function()
				tbl19.CraftPrehistoricItem("Volcanic Magnet")
			end)

			v29:addButton("Craft Dragonheart", function()
				tbl19.CraftPrehistoricItem("Dragonheart")
			end)

			v29:addButton("Craft Dragonstorm", function()
				tbl19.CraftPrehistoricItem("Dragonstorm")
			end)

			v29:addButton("Craft Dino Hood", function()
				tbl19.CraftPrehistoricItem("DinoHood")
			end)

			v29:addButton("Craft T-Rex Skull", function()
				tbl19.CraftPrehistoricItem("TRexSkull")
			end)

			local v30 = v28:addMenu("Draco Race")
			tbl6._AutoTrialDracoToggle = tbl16:CreateToggle(v30, "Teleport to Draco Trial", "AutoTrialDracoTP", false, { global = true, stop = true })

			v30:addButton("Change to Draco Race", tbl19.ChangeDracoRace or function()
			end)

			tbl16:CreateToggle(v30, "Auto Draco Race V2 ", "AutoCollectFireFlowers", false, { global = true, stop = true })
			tbl16:CreateToggle(v30, "Auto Complete Draco Trial", "AutoCompleteDracoTrial", false, { locked = false, global = true, stop = true })
		end)

		fn50("Dungeon", function()
			task.wait()
			local v25 = tbl15.Raid:addSection()
			local v26 = v25:addMenu("Raid Menu")
			tbl16:CreateDropdown(v26, "Raid Chip", "SelectRaid", 1, tbl17.Raids_Chip or {}, { global = true })
			tbl16:CreateToggle(v26, "Auto Buy Chip", "AutoBuyChip", false, { global = true, save = true })
			tbl6._AutoRaidToggle = tbl16:CreateToggle(v26, "Auto Complete Raid", "AutoRaidFull", false, { global = true, stop = true })
			tbl16:CreateToggle(v26, "Instant Kill Islands 4-5 ", "InstantKillLateIslands", false, { locked = false, global = true })
			tbl16:CreateToggle(v26, "Auto Unstore Below 1m Fruit", "AutoUnstoreBelowFruit", false, { global = true, save = true, description = "this will ignore fruit skins" })
			tbl16:CreateToggle(v26, "Auto Awaken", "AutoAwaken", false, { global = true, save = true })
			tbl16:CreateSlider(v26, "Frags Cap", "FragsCap", 1000, 1000000, 1000, { global = true })
			tbl16:CreateToggle(v26, "Auto stop raid when fragments reach cap", "Autostopraid", false, { global = true, save = true })
			local v27 = v25:addMenu("Dungeon Menu")

			tbl16:CreateToggle(v27, "Auto Unlock Difficulties", "AutoUnlockDifficulties", false, {
				global = true,
				save = true,
				description = "Automatically unlocks Hard and Challenge difficulties using Simulation Data",
			})

			tbl16:CreateToggle(v27, "Auto Complete Dungeon", "AutoDungeonFull", false, { global = true, stop = true })
			tbl16:CreateToggle(v27, "Auto Destroy Shrines and Vents", "AutoDungeonShrine", false, { global = true, stop = true })
			tbl16:CreateDropdown(v27, "Select Cards", "CardsSelection", 1, tbl17.DungeonCards or {}, { global = true }, true)
			tbl16:CreateToggle(v27, "Auto Select Cards", "AutoCardsDungeon", false, { global = true })

			v27:addButton("Unlock Next Difficulty", tbl19.UnlockDungeonDifficulty or function()
			end)

			v27:addButton("Teleport to Dungeon Map", tbl19.TPDungeonHub or function()
			end)

			v27:addButton("Return to Previous Sea", tbl19.TPDungeonBack or function()
			end)

			tbl16:CreateToggle(v25:addMenu("Law Menu"), "Start Law Raid Farm", "AutoLawRaid", false, { global = true, stop = true, save = true })
			local v28 = tbl15.Raid:addSection()
			local v29 = v28:addMenu("Fruit Menu")

			v29:addButton("Open Normal Shop", tbl19.OpenNormalFruitShop or function()
			end)

			v29:addButton("Open Advanced Shop", tbl19.OpenAdvFruitShop or function()
			end)

			tbl16:CreateToggle(v29, "Auto Roll Fruit", "Random_Auto", false, { global = true, save = true })
			tbl16:CreateToggle(v29, "Auto Store Fruit", "AutoStoreFruit", false, { global = true, save = true })
			local v30 = v29:addLabel("Fruit Spawn Status", "Scanning for fruit...")

			task.spawn(function()
				while task.wait(1.5) do
					if tbl19.GetFruitSpawnStatus then
						v30:RefreshDesc(tbl19.GetFruitSpawnStatus())
					end
				end
			end)

			tbl16:CreateToggle(v29, "Teleport to Fruit", "Tweenfruit", false, { global = true, save = true, stop = true })
			tbl16:CreateToggle(v29, "Hop If No Fruit In Server", "HopIfNoFruit", false, { global = true, save = true })
			tbl16:CreateToggle(v29, "Fruit Notification", "FruitCheck", false, { global = true, save = true })

			v29:addButton("Teleport To Advanced Fruit Dealer", tbl19.TPAdvFruitDealer or function()
			end)

			local v31 = v28:addMenu("Trinkets & Refiner")

			v31:addButton("Buy Trinket", tbl19.BuyTrinket or function()
			end)

			tbl16:CreateToggle(v31, "Auto Buy Trinkets", "AutoBuyTrinkets", false, {
				global = true,
				save = true,
				description = "Automatically buys trinkets when fragments/currency available",
			})

			v31:addButton("Fuse / Merge 3 Trinkets", tbl19.FuseTrinkets or function()
			end)

			tbl16:CreateToggle(v31, "Auto Fuse / Merge Trinkets", "AutoFuseTrinkets", false, {
				global = true,
				save = true,
				description = "Automatically merges 3 matching trinkets to upgrade grade",
			})

			v31:addButton("Reforge / Refine Trinket", tbl19.RefineTrinket or function()
			end)

			tbl16:CreateToggle(v31, "Auto Refine Trinket", "AutoRefineTrinkets", false, { global = true, save = true, description = "Automatically rerolls/refines trinket stats" })

			v31:addButton("Open Trinket Merge GUI", tbl19.OpenTrinketMergeGUI or function()
			end)

			v31:addButton("Open Trinket Refiner GUI", tbl19.OpenTrinketRefineGUI or function()
			end)

			v31:addButton("Open Trinket Scrap / Trash GUI", tbl19.OpenTrinketScrapGUI or function()
			end)

			tbl16:CreateToggle(v31, "Auto Scrap Junk Trinkets", "AutoScrapTrinkets", false, {
				global = true,
				save = true,
				description = "Automatically scraps surplus trinkets for simulation data",
			})
		end)

		fn50("Trials", function()
			task.wait()
			local v25 = tbl15.Trial:addSection()
			local Trials = v25:addMenu("Trials")

			if tbl19.InitTempleOfTime then
				tbl19.InitTempleOfTime()
			end

			Trials:addButton("Go to Race Door", tbl19.TPRaceDoor or function()
			end)

			tbl16:CreateToggle(Trials, "Auto (Activate) Race", "AutoActiveRacenear", false, {
				global = true,
				description = "instantly activates the race the moment 2+ accounts are ready there",
			})

			tbl16:CreateToggle(Trials, "Auto Complete Trials", "AutoFinishTrial", false, { global = true, stop = true })
			tbl16:CreateToggle(Trials, "Kill Players after Trial", "AutoKillPlayerinTrial", false, { global = true, stop = true })

			Trials:addButton("Reset Character", tbl19.ResetCharHead or function()
			end)

			tbl16:CreateToggle(Trials, "Auto Choose Gear", "AutoChooseGear", false, {
				global = true,
				stop = true,
				description = "Automatically selects and places your gear in the Ancient Clock upon winning the trial",
			})

			tbl16:CreateDropdown(Trials, "Train Method", "TrainMethod", "Bones", tbl17.TrainMethods or { "Bones", "Cakes" }, { global = true })
			tbl16:CreateToggle(Trials, "Start Auto Train", "AutoTrainGear", false, { global = true, stop = true })
			tbl16:CreateToggle(Trials, "Auto Pull Lever (Fully)", "AutoFullyPullLever", false, { locked = false, global = true, save = true, stop = true })
			tbl16:CreateToggle(Trials, "Teleport To Blue Gear", "TweenMGear", false, { global = true })
			local Area = v25:addMenu("Area")

			Area:addButton("Teleport to Top of Great Tree", function()
				tbl19.TPTrialArea("GreatTree")
			end)

			Area:addButton("Teleport to Temple of Time", function()
				tbl19.TPTrialArea("TempleOfTime")
			end)

			Area:addButton("Teleport to Ancient One", function()
				tbl19.TPTrialArea("AncientOne")
			end)

			Area:addButton("Teleport to Lever Pull", function()
				tbl19.TPTrialArea("LeverPull")
			end)

			Area:addButton("Teleport to Safe Zone", function()
				tbl19.TPTrialArea("SafeZone")
			end)

			Area:addButton("Teleport back to Pvp Zone", function()
				tbl19.TPTrialArea("PvpZone")
			end)

			Area:addButton("Teleport to Clock", function()
				tbl19.TPTrialArea("Clock")
			end)

			local v26 = tbl15.Trial:addSection()
			local v27 = v26:addMenu("Misc Trial")
			tbl16:CreateToggle(v27, "Auto Upgrade Gear", "BuyGear", false, { global = true })
			tbl16:CreateToggle(v27, "Auto Activate V3", "AutoAgility", false, { global = true, save = true })
			tbl16:CreateToggle(v27, "Auto Activate V4", "AutoActiveRaceV4", false, { global = true, save = true })
			tbl16:CreateToggle(v27, "Auto Look Moon", "AutoLookMoon", false, { global = true })
			local Upgrades = v26:addMenu("Upgrades")
			tbl16:CreateToggle(Upgrades, "Auto Race Evolve V2", "AutoStartRaceV2", false, { global = true, stop = true })
			tbl16:CreateToggle(Upgrades, "Auto Race Evolve V3", "AutoStartRaceV3", false, { global = true, stop = true })
			local v28 = v26:addMenu("Race Obtainment")
			tbl16:CreateToggle(v28, "Auto Get Ghoul Race [Fully]", "AutoGetGhoulRace", false, { global = true, stop = true })
			tbl16:CreateToggle(v28, "Auto Get Cyborg Race [Fully]", "AutoGetCyborgRace", false, { global = true, stop = true })
		end)

		fn50("Travel", function()
			task.wait()
			local v25 = tbl15.Travel:addSection()
			local v26 = v25:addMenu("World Travel")

			v26:addButton("Teleport to World 1", function()
				tbl6:FireInvoke("TravelMain")
			end)

			v26:addButton("Teleport to World 2", function()
				tbl6:FireInvoke("TravelDressrosa")
			end)

			v26:addButton("Teleport to World 3", function()
				tbl6:FireInvoke("TravelZou")
			end)

			local v27 = v25:addMenu("Island Travel")
			tbl6._ActiveIslands = tbl17.ActiveIslands or {}
			tbl16:CreateDropdown(v27, "Select Island", "TeleportIslandSelect", "walang kayo sorry", tbl17.IslandsList or {}, { global = true })
			tbl6._TravelToggle = tbl16:CreateToggle(v27, "Start Traveling", "TeleportToIsland", false, { global = true, stop = true })
			local v28 = v25:addMenu("NPC Travel")
			tbl16:CreateDropdown(v28, "Select Npc", "NpcTween", 1, tbl17.NPCList or {}, { global = true })
			tbl16:CreateToggle(v28, "Start Traveling", "TPtoNPC", false, { global = true, stop = true })
			local v29 = tbl15.Travel:addSection()
			local v30 = v29:addMenu("Server Travel")
			tbl16:CreateTextbox(v30, "JobID [" .. game.PlaceId .. "]", "JobID", { save = false, callback = tbl19.TeleportJobID })
			tbl16:CreateTextbox(v30, "Quantum Premium [" .. game.PlaceId .. "]", "QuantumPremium", { save = false, callback = tbl19.TeleportQuantumPremium })

			v30:addButton("Copy Current Job ID", function()
				setclipboard(tostring(game.JobId))
			end)

			local v31 = v29:addMenu("Misc Travel")

			v31:addButton("Rejoin Server", tbl19.RejoinServer or function()
			end)

			v31:addButton("Server Hop, Random Server", tbl19.ServerHop or function()
			end)

			local v32 = v29:addMenu("Quantum Joiner")

			v32:addButton("Join Full Moon Server", function()
				tbl19.JoinAPI("FullMoon")
			end)

			v32:addButton("Join Near Full Moon Server", function()
				tbl19.JoinAPI("NearFullMoon")
			end)

			v32:addButton("Join Mirage Island Server", function()
				tbl19.JoinAPI("mirage")
			end)

			v32:addButton("Join Elite Hunter Server", function()
				tbl19.JoinAPI("elites")
			end)

			v32:addButton("Join Kitsune Island Server", function()
				tbl19.JoinAPI("kitsune")
			end)

			v32:addButton("Join Prehistoric Island Server", function()
				tbl19.JoinAPI("prehistoric")
			end)

			v32:addButton("Join Factory Raid Server", function()
				tbl19.JoinAPI("factory")
			end)

			v32:addButton("Join 4 Hours Server", function()
				tbl19.JoinAPI("fourhours")
			end)

			v32:addButton("Join Castle Raid Server", function()
				tbl19.JoinAPI("pirate")
			end)

			tbl16:CreateDropdown(v32, "Select Legendary Sword", "SelectLegendarySword", 1, tbl17.LegendarySwordNames or { "Shizu", "Oroshi", "Saishi" }, { global = true })

			v32:addButton("Join Legendary Sword Server", function()
				tbl19.JoinAPI("legendarysword")
			end)

			v32:addButton("Join Fruit Server", function()
				tbl19.JoinAPI("fruit")
			end)

			tbl16:CreateDropdown(v32, "Select Boss", "SelectBosstoHop", 1, tbl17.BossHopNames or {}, { global = true })

			v32:addButton("Join Raid Boss Server", tbl19.JoinRaidBossServer or function()
			end)

			local v33 = v29:addMenu("AFK Quantum Joiner")
			tbl16:CreateSlider(v33, "Hop Delay (s)", "HopDelay", 1, 60, 10, { global = true, save = true })
			tbl16:CreateToggle(v33, "Auto Afk Join Castle Raid", "AutoAfkJoinCastleRaid", false, { locked = false, save = true, global = true })
			tbl16:CreateToggle(v33, "Auto Afk Join Factory Raid", "AutoAfkJoinFactoryRaid", false, { locked = false, global = true, save = true })
			tbl16:CreateToggle(v33, "Auto Afk Join Boss Raid", "AutoAfkJoinBossRaid", false, { locked = false, global = true, save = true })
			tbl16:CreateToggle(v33, "Auto Afk Join Elite Hunter", "AutoAfkJoinEliteHunter", false, { locked = false, global = true, save = true })
			tbl16:CreateToggle(v33, "Auto Afk Join Fruit", "AutoAfkJoinFruit", false, { locked = false, global = true, save = true })
			tbl16:CreateToggle(v33, "Stop Hop If Chalice / Fist", "StopHopEliteIfChalice", true, { global = true, save = true })
		end)

		fn50("Shop", function()
			task.wait()
			local v25 = tbl15.Shop:addSection()
			local v26 = v25:addMenu("Selection Shop")
			tbl16:CreateDropdown(v26, "Select Melee", "SelectMelee", 1, tbl17.MeleeNames or {}, { global = true })
			tbl16:CreateToggle(v26, "Auto Buy Melee", "AutoBuyMelee", false, { global = true, stop = true })
			tbl16:CreateDropdown(v26, "Abilities", "BuyAbility", "Geppo", tbl17.AbilityNames or {}, { global = true })

			v26:addButton("Buy Ability", function()
				if tbl.BuyAbility and tbl19.BuyItem then
					tbl19.BuyItem(tbl.BuyAbility, "Ability")
				end
			end)

			tbl16:CreateDropdown(v26, "Gun list", "GunSelect", "Slingshot", tbl17.GunNames or {}, { global = true })

			v26:addButton("Buy Gun", function()
				if tbl.GunSelect and tbl19.BuyItem then
					tbl19.BuyItem(tbl.GunSelect, "Gun")
				end
			end)

			tbl16:CreateDropdown(v26, "Accessories", "BuyAccessories", 1, tbl17.AccessoryNames or {}, { global = true })

			v26:addButton("Buy Accessory", function()
				if tbl.BuyAccessories and tbl19.BuyItem then
					tbl19.BuyItem(tbl.BuyAccessories, "Accessory")
				end
			end)

			local v27 = v25:addMenu("Item Shop")
			tbl16:CreateToggle(v27, "Buy Haki Color", "AutoBuyEnchancementColor", false, { global = true, save = true })
			tbl16:CreateToggle(v27, "Buy Legendary Sword", "BuyLegendSword", false, { global = true, save = true })
			tbl16:CreateToggle(v27, "Buy True Triple Katana", "BuyTTK", false, { global = true, save = true })
			local v28 = tbl15.Shop:addSection()
			local v29 = v28:addMenu("Normal Fruit Dealer")
			tbl16:CreateDropdown(v29, "Select Fruit to Buy", "SelectFruitDealerFruit", "Buddha-Buddha", tbl17.DealerFruitList or {}, { global = true, save = true })
			tbl16:CreateToggle(v29, "Auto Buy Fruit (Normal Dealer)", "AutoBuyFruitDealer", false, { global = true, save = true })

			v29:addButton("Buy Selected Fruit", tbl19.BuySelectedFruit or function()
			end)

			local v30 = v28:addMenu("Race Shop")

			v30:addButton("Cyborg Race", tbl19.BuyCyborgRace or function()
			end)

			v30:addButton("Ghoul Race", tbl19.BuyGhoulRace or function()
			end)

			local v31 = v28:addMenu("Fragment Shop")

			v31:addButton("Reroll Race", function()
				if tbl19.BuyItem then
					tbl19.BuyItem("Race Rerol", "Frags")
				end
			end)

			v31:addButton("Reset Player Stats", function()
				if tbl19.BuyItem then
					tbl19.BuyItem("Reset Stats", "Frags")
				end
			end)

			local v32 = v28:addMenu("Scroll Crafting & Trade")
			tbl16:CreateDropdown(v32, "Select Scroll", "SelectScrollType", "Common Scroll", { "Common Scroll", "Rare Scroll", "Legendary Scroll", "Mythical Scroll" }, { global = true, save = true })
			tbl16:CreateSlider(v32, "Craft Amount", "ScrollCraftAmount", 1, 10, 1, { global = true })

			v32:addButton("Craft Selected Scroll", tbl19.CraftScroll or function()
			end)

			tbl16:CreateToggle(v32, "Auto Craft Selected Scroll", "AutoCraftScrolls", false, {
				global = true,
				save = true,
				description = "Automatically crafts scrolls when you have sufficient materials",
			})
		end)

		fn50("Misc", function()
			task.wait()
			local v25 = tbl15.Misc:addSection()
			local v26 = v25:addMenu("Team Selection")

			v26:addButton("Join Marines Team", function()
				tbl6:FireInvoke("SetTeam", "Marines")
			end)

			v26:addButton("Join Pirates Team", function()
				tbl6:FireInvoke("SetTeam", "Pirates")
			end)

			local v27 = v25:addMenu("Menu Openings")

			v27:addButton("Open Title Names", tbl19.OpenTitleNames or function()
			end)

			v27:addButton("Open Awakenings", tbl19.OpenAwakenings or function()
			end)

			v25:addMenu("Fake Admin"):addButtonGrid("Admin Panel", tbl17.AdminPanelGrid or {})
			local v28 = tbl15.Misc:addSection():addMenu("Players Clients")
			tbl16:CreateToggle(v28, "Remove Observation Effect", "RemoveObservationEffect", false, { global = true, save = true })
			tbl16:CreateSlider(v28, "Walk Speed", "WalkSpeed", 50, 500, 50, { callback = tbl19.SetWalkSpeed })
			tbl16:CreateSlider(v28, "Jump Power", "JumpPower", 50, 500, 50, { callback = tbl19.SetJumpPower })
			tbl16:CreateToggle(v28, "X-ray Vision", "XrayVision", false, { callback = tbl19.ToggleXray })
			tbl16:CreateToggle(v28, "Infinite Zoom", "InfiniteZoom", false, { callback = tbl19.ToggleInfiniteZoom })
			tbl16:CreateToggle(v28, "White Screen", "White_Screen", false, { callback = tbl19.ToggleWhiteScreen })
			tbl16:CreateToggle(v28, "Black Screen", "BlackScreen", false, { callback = tbl19.ToggleBlackScreen })

			v28:addButton("Redeem all Codes", tbl19.RedeemAllCodes or function()
			end)

			tbl16:CreateToggle(v28, "Remove Fog", "NoFog", false, { global = true, save = true })

			v28:addButton("Force FPS BOOST", tbl19.ForceFPSBoost or function()
			end)

			v28:addButton("Developer Console", tbl19.OpenDevConsole or function()
			end)

			v28:addButton("Clean Memory / Free RAM (GC)", tbl19.CleanMemory or function()
			end)

			tbl16:CreateToggle(v28, "Auto Memory Cleaner (60s)", "AutoCleanMemory", true, { global = true, save = true })

			tbl16:CreateToggle(v28, "Auto Turn On Fast Mode", "AutoFastMode", false, {
				global = true,
				save = true,
				description = "Automatically enables the game's built-in Fast Mode setting to maximize FPS",
				callback = tbl19.OnFastModeToggle,
			})
		end)

		fn50("Webhook", function()
			task.wait()
			local v25 = tbl15.Web:addSection()
			local v26 = v25:addMenu("General Webhook")
			tbl16:CreateTextbox(v26, "Main Webhook Url", "Webhook", { save = true, global = true })
			tbl16:CreateToggle(v26, "Enable Send Webhook", "AutoWebhook", false, { global = true, save = true })

			v26:addButton("Send Test Webhook", tbl19.SendTestWebhook or function()
			end)

			local v27 = v25:addMenu("World & Fruit Events")
			tbl16:CreateToggle(v27, "Send Webhook Prehistoric", "SendWebhookPrehistoric", false, { global = true, save = true })
			tbl16:CreateToggle(v27, "Send Webhook Kitsune", "SendWebhookKitsune", false, { global = true, save = true })
			tbl16:CreateToggle(v27, "Send Webhook Mirage", "SendWebhookMirage", false, { global = true, save = true })
			tbl16:CreateToggle(v27, "Send Webhook Rolled Fruit", "SendWebhookRolledFruit", false, { global = true, save = true })
			tbl16:CreateToggle(v27, "Send Webhook Store Fruit", "SendWebhookStoreFruit", false, { global = true, save = true })
			local v28 = tbl15.Web:addSection()
			local v29 = v28:addMenu("Data Log & Farm Tracker")
			tbl16:CreateToggle(v29, "Enable Data Log Webhook", "SendWebhookDataLog", false, { global = true, save = true })
			tbl16:CreateTextbox(v29, "DataLog Webhook URL (Optional)", "DataLogWebhookUrl", { save = true, global = true })
			tbl16:CreateSlider(v29, "Data Log Interval (Minutes)", "DataLogInterval", 1, 60, 5, { global = true, save = true })
			tbl16:CreateToggle(v29, "Send on Level Up", "SendWebhookLevelUp", false, { global = true, save = true })
			tbl16:CreateToggle(v29, "Include Inventory in Data Log", "SendWebhookInventory", true, { global = true, save = true })
			tbl16:CreateToggle(v29, "Include Farms All Summary", "SendWebhookFarmsAll", true, { global = true, save = true })

			v29:addButton("Send Data Log Now", tbl19.SendDataLogNow or function()
			end)

			local v30 = v28:addMenu("Webhook Ping & Settings")
			tbl16:CreateTextbox(v30, "Discord User ID (For Ping)", "WebhookPingId", { save = true, global = true })
			tbl16:CreateToggle(v30, "Ping on Mirage / Kitsune", "WebhookPingOnEvents", false, { global = true, save = true })
			tbl16:CreateToggle(v30, "Ping on Mythical Fruit", "WebhookPingOnMythical", false, { global = true, save = true })
		end)
	end

	tbl6.LoadLoops = function()
		tbl6.Loops = tbl6.Loops or {}
		local tbl15 = {}

		local function fn27(arg, arg2, arg3, arg4)
			if not arg or type(arg3) ~= "function" then
				return
			end

			if tbl15[arg] then
				tbl15[arg].Active = false

				if tbl15[arg].Thread then
					task.cancel(tbl15[arg].Thread)
					tbl15[arg].Thread = nil
				end
			end

			local tbl16 = {
				Name = arg,
				Interval = arg2 or 0,
				Func = arg3,
				NoCheck = arg4 or false,
				Running = false,
				Active = true,
				Stop = function()
					if tbl then
						tbl[arg] = false
					end

					if tbl6.Loops[arg] then
						tbl6.Loops[arg].Running = false
					end
				end,
			}

			tbl6.Loops[arg] = tbl16
			tbl15[arg] = tbl16

			tbl16.Thread = task.spawn(function()
				local n2 = arg2 and arg2 > 0 and arg2 or 0.03

				while tbl16.Active do
					if tbl16.NoCheck or tbl and tbl[arg] then
						tbl16.Running = true
						pcall(arg3)
						tbl16.Running = false
						task.wait(n2)
					else
						task.wait(0.5)
					end
				end
			end)
		end

		fn27("ESPPlayer", 0.5, PlayerESP)
		fn27("ESPIsland", 2, IslandESP)
		fn27("DevilFruitESP", 1, FruitESP)
		fn27("ESPChest", 1.5, ChestESP)
		fn27("ESP_Berries", 1.5, BerryESP)
		fn27("ESP_RealFruits", 1.5, RealFruitESP)
		fn27("ESPMyBoat", 1.5, MyBoatESP)

		fn27("AutoFastMode", 3, function()
			if not tbl2.Performance.FastMode then
				tbl2.Performance.SetFastMode(true)
			end
		end)

		local v22 = nil

		fn27("QuantumAttack", 0.5, function()
			if tbl.QuantumAttack then
				if not v22 then
					v22 = hookfunction(task.delay, function(arg, arg2, ...)
						if arg > 0.1 then
							return v22(0, arg2, ...)
						end
						return v22(arg, arg2, ...)
					end)

					require(v4.Util.CameraShaker):Stop()
				end
			elseif v22 then
				hookfunction(task.delay, v22)
				v22 = nil
			end
		end, true)

		local now = tick()
		local now2 = tick()
		local now3 = tick()
		local now4 = tick()
		local now5 = tick()
		local n2 = 0

		local function fn28(arg)
			local notifications = v18.PlayerGui:FindFirstChild("Notifications")
			if not notifications then
				return false
			end

			for _, child in ipairs(notifications:GetChildren()) do
				for _, child2 in ipairs(child:GetChildren()) do
					if child2:IsA("TextLabel") and string.find(child2.Text, arg) then
						return true
					end
				end
			end

			return false
		end

		fn27("AutoAfkJoinBossRaid", 0.4, function()
			if tick() - now < 2.5 then
				now4 = tick()
			else
				local selectBosstoHop = tbl.SelectBosstoHop

				if type(selectBosstoHop) == "number" or not selectBosstoHop or selectBosstoHop == "" then
					selectBosstoHop = bossHopNames[selectBosstoHop] or bossHopNames[1] or "rip_indra True Form"
				end

				local str4 = tbl14[selectBosstoHop] or selectBosstoHop or "Ripindra"

				if selectBosstoHop and str4 then
					local connectMon = utilities:GetConnectMon(selectBosstoHop)
					local flag4 = not connectMon
					local flag5

					if flag4 then
						flag5 = selectBosstoHop == "rip_indra True Form" or selectBosstoHop == "Ripindra"
					else
						flag5 = flag4
					end

					if flag5 then
						connectMon = utilities:GetConnectMon("rip_indra") or utilities:GetConnectMon("rip_indra True Form")
					end

					if not connectMon then
						if tick() - now4 >= 3 then
							now4 = tick()
							joinAPI(str4, 0)
						end
					else
						now4 = tick()
					end
				end
			end
		end)

		fn27("AutoAfkJoinEliteHunter", 0.4, function()
			if not flag3 then
				return
			end

			if tick() - now < 2.5 then
				now5 = tick()
			else
				local stopHopEliteIfChalice = tbl.StopHopEliteIfChalice
				local v23

				if stopHopEliteIfChalice then
					v23 = utilities:CheckToolName("God's Chalice") or utilities:CheckToolName("Sweet Chalice") or utilities:CheckToolName("Fist of Darkness")
				else
					v23 = stopHopEliteIfChalice
				end

				if v23 then
					tbl.AutoAfkJoinEliteHunter = false

					if tbl6 and tbl6.Toggles and tbl6.Toggles.AutoAfkJoinEliteHunter and tbl6.Toggles.AutoAfkJoinEliteHunter.Update then
						pcall(function()
							tbl6.Toggles.AutoAfkJoinEliteHunter.Update(false)
						end)
					end

					if tbl6 and tbl6.SendNotify then
						tbl6:SendNotify("Elite Hunter", "Chalice / Fist detected! Stopped auto elite hop.", 5)
					end
				else
					local v24 = gameData:Checkelites()

					if not v24 and tick() - n2 >= 1.5 then
						n2 = tick()

						pcall(function()
							tbl6:FireInvoke("EliteHunter")
						end)

						task.wait(0.2)
						v24 = gameData:Checkelites()
					end

					if v24 then
						now5 = tick()

						if not VerifyQuest(v24) then
							pcall(function()
								tbl6:FireInvoke("AbandonQuest")
							end)

							task.wait(0.1)

							pcall(function()
								tbl6:FireInvoke("EliteHunter")
							end)
						else
							local enemies2 = utilities:GetEnemies(v24)

							if enemies2 then
								subFunction:Attack(enemies2)
							end
						end
					elseif tick() - now5 >= 3 then
						now5 = tick()
						joinAPI("elites", 0)
					end
				end
			end
		end)

		fn27("AutoAfkJoinCastleRaid", 0.4, function()
			if not flag3 then
				return
			end

			if tick() - now < 2.5 then
				now2 = tick()
			elseif gameData:DetectPirateRaid() then
				now2 = tick()
			elseif fn28("Good job!") or tick() - now2 >= 10 then
				joinAPI("pirate", 0)
				now2 = tick()
			end
		end)

		fn27("AutoAfkJoinFactoryRaid", 0.4, function()
			if not flag2 then
				return
			end

			if tick() - now < 2.5 then
				now3 = tick()
			elseif utilities:CheckMon("Core") then
				now3 = tick()
			elseif fn28("MALffffUNCtion. END") or tick() - now3 >= 3 then
				joinAPI("factory", 0)
				now3 = tick()
			end
		end)

		local now6 = tick()

		local function fn29()
			for _, child in ipairs(v2:GetChildren()) do
				local isTool = child:IsA("Tool")
				local pos

				if isTool then
					pos = child.ToolTip == "Blox Fruit" or child.Name:find("Fruit") or child:FindFirstChild("Handle")
				else
					pos = isTool
				end

				if pos then
					local handle = child:FindFirstChild("Handle") or child:FindFirstChildWhichIsA("BasePart")
					if handle then
						return child, handle
					end
				end
			end

			return nil, nil
		end

		fn27("AutoAfkJoinFruit", 0.4, function()
			if tick() - now < 2.5 then
				now6 = tick()
				return
			end
			local v23, v24 = fn29()

			if v23 and v24 then
				now6 = tick()

				if humanoidRootPart then
					tweenManager:topos(v24.CFrame)

					if (humanoidRootPart.Position - v24.Position).Magnitude <= 30 then
						firetouchinterest(humanoidRootPart, v24, 0)
						task.wait(0.1)
						firetouchinterest(humanoidRootPart, v24, 1)
					end
				end

				local v25 = v18.Backpack:FindFirstChild(v23.Name)
				local character2

				if v25 then
					character2 = v25
				else
					character2 = v18.Character and v18.Character:FindFirstChild(v23.Name)
				end

				if character2 then
					local attribute2 = character2:GetAttribute("OriginalName") or character2.Name

					pcall(function()
						tbl6:FireInvoke("StoreFruit", attribute2, character2)
					end)
				end
			elseif tick() - now6 >= 3 then
				now6 = tick()
				joinAPI("fruit", 0)
			end
		end)

		local tbl16 = {}
		local flag4 = false
		local n3 = level and level.Value or 0

		fn27("AutoDataLogWebhook", 5, function()
			if level and level.Value then
				if level.Value > n3 then
					local n4 = level.Value - n3
					n3 = level.Value

					if tbl.SendWebhookLevelUp and (tbl.AutoWebhook or tbl.SendWebhookDataLog) then
						tbl2.Webhook:SendDataLog("Level Up Detected!", "**New Level Reached:** " .. fn15(level.Value) .. " *(+" .. n4 .. ")*")
					end
				elseif level.Value < n3 then
					n3 = level.Value
				end
			end

			local sendWebhookDataLog = tbl.SendWebhookDataLog
			local flag5

			if sendWebhookDataLog then
				local autoWebhook = tbl.AutoWebhook

				if autoWebhook then
					flag5 = autoWebhook
				else
					flag5 = tbl.DataLogWebhookUrl and tbl.DataLogWebhookUrl ~= ""
				end
			else
				flag5 = sendWebhookDataLog
			end

			if flag5 then
				local n4 = math.max(60, (tonumber(tbl.DataLogInterval) or 5) * 60)
				local lastDataLogTick = tbl2.Runtime.LastDataLogTick

				if n4 <= tick() - lastDataLogTick then
					tbl2.Webhook:SendDataLog("Quantum Onyx - Periodic Farm Data Log")
				end
			end
		end, true)

		fn27("AutoMemoryCleaner", 60, function()
			if tbl.AutoCleanMemory ~= false then
				tbl2.Performance.CleanMemory()
			end
		end, true)

		fn27("AutoDebrisLagCleaner", 15, function()
			if tbl.AutoClearDebris ~= false then
				tbl2.Performance.ClearDebris()
			end

			if tbl.AutoAggressiveGC ~= false then
				tbl2.Performance.CleanMemory()
			end
		end, true)

		fn27("RemoveObservationEffect", 0.2, function()
			if not tbl.RemoveObservationEffect then
				return
			end

			pcall(function()
				if v18:GetAttribute("KenActive") then
					local v23 = next
					local children, v24 = v7:GetChildren()

					for _, v25 in v23, children, v24 do
						if v25:IsA("BlurEffect") and v25.Name == "Blur" then
							v25.Enabled = false
						elseif v25:IsA("ColorCorrectionEffect") and v25.Name == "ColorCorrection" then
							v25.Enabled = false
						end
					end

					local currentCamera = workspace.CurrentCamera

					if currentCamera then
						local v25 = next
						local children2, v26 = currentCamera:GetChildren()

						for _, v27 in v25, children2, v26 do
							if v27:IsA("BasePart") and v27.Name:lower():find("ken") then
								v27.Transparency = 1
							end
						end
					end
				end
			end)
		end, true)

		fn27("AutoWebhook", 1, function()
			if tbl.SendWebhookPrehistoric or tbl.SendWebhookKitsune or tbl.SendWebhookMirage then
				for k, v23 in next, {
					["Prehistoric Island"] = tbl.SendWebhookPrehistoric,
					["Kitsune Island"] = tbl.SendWebhookKitsune,
					["Mirage Island"] = tbl.SendWebhookMirage,
				}, nil do
					if v23 then
						local v24 = worldOrigin.Locations:FindFirstChild(k)

						if v24 and not tbl16[k] then
							tbl16[k] = true
							PostWebhook(tbl.Webhook, WeeboLogs(k, { Position = v24:GetPivot().Position }))
						elseif not v24 then
							tbl16[k] = false
						end
					end
				end
			end

			if not flag4 then
				flag4 = true

				commE.OnClientEvent:Connect(function(arg, arg2, arg3)
					if arg == "ItemChanged" and arg3 == "stored" and arg2 and arg2.Name then
						if tbl.SendWebhookStoreFruit then
							local getInventory = tbl6:FireInvoke("getInventory")
							local tbl17 = {}

							for _, v23 in pairs(getInventory) do
								if v23.Type == "Blox Fruit" then
									table.insert(tbl17, v23.Name)
								end
							end

							PostWebhook(tbl.Webhook, WeeboLogs("Stored Fruit", {
								Extra = "**Fruit:** " .. arg2.Name,
								Field2 = { name = "Inventory", value = #tbl17 > 0 and table.concat(tbl17, ", ") or "Empty" },
							}))
						end
					end
				end)

				game:GetService("ReplicatedStorage").Modules.Net["RE/SpinGacha"].OnClientEvent:Connect(function(arg)
					if arg and arg.Winners and arg.Winners[1] then
						if tbl.SendWebhookRolledFruit then
							local v23 = arg.Winners[1]

							if v23.ItemType == "Fruit" and v23.DisplayName then
								PostWebhook(tbl.Webhook, WeeboLogs("Rolled Fruit", { Extra = "**Fruit:** " .. v23.DisplayName }))
							end
						end
					end
				end)
			end
		end)

		local n4 = 0

		fn27("AutoServerRefresh", 3, function()
			if tick() - n4 < 3 then
				return
			end
			n4 = tick()

			if tbl6._ServerInfo and type(tbl6._ServerInfo.RefreshDesc) == "function" and type(tbl6._StatusServer) == "function" then
				pcall(function()
					local v23 = tbl6._StatusServer()

					if v23 then
						tbl6._ServerInfo:RefreshDesc(v23)
					end
				end)
			end
		end, true)

		fn27("TradeAzureEmber", 0.5, function()
			local setAzureEmber = tbl.SetAzureEmber

			if utilities:CheckInventory("Material", "Azure Ember") >= setAzureEmber then
				net:FindFirstChild("RF/KitsuneStatuePray"):InvokeServer()
				tbl6:FireInvoke("KitsuneStatuePray")
			end
		end)

		fn27("AutoGetAnglerQuest", 2, function()
			local rfJobsRemoteFunction = net:FindFirstChild("RF/JobsRemoteFunction")

			if rfJobsRemoteFunction then
				pcall(function()
					rfJobsRemoteFunction:InvokeServer("FishingNPC", "Angler", "CheckQuest")
					local response = rfJobsRemoteFunction:InvokeServer("FishingNPC", "Angler", "Speak")

					if response then
						response = response.canAccept or not response.IsInQuest
					end

					if response then
						rfJobsRemoteFunction:InvokeServer("FishingNPC", "Angler", "AskQuest")
					end
				end)
			end
		end)

		fn27("AutoUseRodSkill", 0.5, function()
			net:WaitForChild("RF/JobToolAbilities"):InvokeServer("Z", true)
		end)

		fn27("FruitCheck", 1, function()
			local v23 = next
			local children, v24 = v2:GetChildren()

			for _, v25 in v23, children, v24 do
				if v25:IsA("Model") and string.find(v25.Name, "Fruit") then
					local name2 = v25.Name

					if name2 == "Fruit" then
						name2 = "Spawned Unknown Fruit"
					end

					tbl6:SendNotify("Blox Fruit Spawned", "" .. name2 .. " has spawned in the map!", 15)
				end
			end
		end)

		fn27("AutoAwaken", 0.5, function()
			tbl6:FireInvoke("Awakener", "Check")
			tbl6:FireInvoke("Awakener", "Awaken")
		end)

		local n5 = 0

		fn27("AutoBuyFruitDealer", 5, function()
			if not tbl.AutoBuyFruitDealer or not tbl.SelectFruitDealerFruit then
				return
			end

			if tick() - n5 < 10 then
				return
			end
			local selectFruitDealerFruit = tbl.SelectFruitDealerFruit
			if not selectFruitDealerFruit or selectFruitDealerFruit == "" then
				return
			end

			local ok, result = pcall(function()
				return tbl6:FireInvoke("GetFruits")
			end)

			if ok and typeof(result) == "table" then
				for k in next, result, nil do
					if f and (f.Name == selectFruitDealerFruit or f.Name:match("^(.-)%-") == selectFruitDealerFruit:match("^(.-)%-")) then
						if f.OnSale == true then
							local n6 = beli and beli.Value or 0
							local n7 = tonumber(f.Price) or 0

							if n6 >= n7 then
								n5 = tick()

								if pcall(function()
									return tbl6:FireInvoke("PurchaseRawFruit", f.Name, false)
								end) then
									tbl6:SendNotify("Fruit Dealer", "Auto-bought " .. f.Name .. " for $" .. fn15(n7) .. "!", 6)

									if tbl.SendWebhookStoreFruit or tbl.AutoWebhook then
										local dataLogWebhookUrl = tbl.DataLogWebhookUrl and tbl.DataLogWebhookUrl ~= "" and tbl.DataLogWebhookUrl or tbl.Webhook

										if dataLogWebhookUrl and dataLogWebhookUrl ~= "" then
											PostWebhook(dataLogWebhookUrl, WeeboLogs("Fruit Dealer Purchase", {
												Extra = "**Auto Purchased Fruit:** " .. f.Name .. " ($" .. fn15(n7) .. ")",
												Field2 = {
													name = "Beli Remaining",
													value = "$" .. fn15((beli and beli.Value or 0) - n7),
												},
											}))
										end
									end
								end
							end
						end

						break
					end
				end
			end
		end, true)

		local n6 = 0

		fn27("AutoBuyMirageFruitDealer", 5, function()
			if not tbl.AutoBuyMirageFruitDealer or not tbl.SelectMirageDealerFruit then
				return
			end

			if tick() - n6 < 10 then
				return
			end
			local selectMirageDealerFruit = tbl.SelectMirageDealerFruit
			if not selectMirageDealerFruit or selectMirageDealerFruit == "" then
				return
			end

			local ok, result = pcall(function()
				return tbl6:FireInvoke("GetFruits", true)
			end)

			if ok and typeof(result) == "table" then
				for k in next, result, nil do
					if f and (f.Name == selectMirageDealerFruit or f.Name:match("^(.-)%-") == selectMirageDealerFruit:match("^(.-)%-")) then
						if f.OnSale == true then
							local n7 = beli and beli.Value or 0
							local n8 = tonumber(f.Price) or 0

							if n7 >= n8 then
								n6 = tick()

								if pcall(function()
									return tbl6:FireInvoke("PurchaseRawFruit", f.Name, true)
								end) then
									tbl6:SendNotify("Mirage Dealer", "Auto-bought " .. f.Name .. " for $" .. fn15(n8) .. "!", 6)

									if tbl.SendWebhookStoreFruit or tbl.AutoWebhook then
										local dataLogWebhookUrl = tbl.DataLogWebhookUrl and tbl.DataLogWebhookUrl ~= "" and tbl.DataLogWebhookUrl or tbl.Webhook

										if dataLogWebhookUrl and dataLogWebhookUrl ~= "" then
											PostWebhook(dataLogWebhookUrl, WeeboLogs("Mirage Fruit Dealer Purchase", {
												Extra = "**Auto Purchased Mirage Fruit:** " .. f.Name .. " ($" .. fn15(n8) .. ")",
												Field2 = {
													name = "Beli Remaining",
													value = "$" .. fn15((beli and beli.Value or 0) - n8),
												},
											}))
										end
									end
								end
							end
						end

						break
					end
				end
			end
		end, true)

		local n7 = 0

		fn27("AutoCraftScrolls", 5, function()
			if not tbl.AutoCraftScrolls then
				return
			end

			if tick() - n7 < 5 then
				return
			end
			n7 = tick()

			local str4 = ({
				["Common Scroll"] = "CommonScroll",
				["Rare Scroll"] = "RareScroll",
				["Legendary Scroll"] = "LegendaryScroll",
				["Mythical Scroll"] = "MythicalScroll",
			})[tbl.SelectScrollType or "Common Scroll"] or "CommonScroll"

			local n8 = tonumber(tbl.ScrollCraftAmount) or 1

			pcall(function()
				Net:RemoteFunction("Craft"):InvokeServer(str4, n8)
			end)
		end, true)

		fn27("AutoActivateObservationHaki", 0.5, function()
			remotes.CommE:FireServer("Ken", true)
		end)

		fn27("AutoSellFish", 0.5, function()
			net:WaitForChild("RF/JobsRemoteFunction"):InvokeServer("FishingNPC", "SellFish")
		end)

		fn27("AutoAgility", 0.5, function()
			v4.Remotes.CommE:FireServer("ActivateAbility")
		end)

		fn27("AutoActiveRaceV4", 0.5, function()
			if v18.Character and v18.Character:FindFirstChild("RaceEnergy") and v18.Character:FindFirstChild("RaceTransformed") then
				if v18.Character.RaceEnergy.Value >= 1 and not v18.Character.RaceTransformed.Value then
					v18.Backpack.Awakening.RemoteFunction:InvokeServer({ true })
				end
			end
		end)

		fn27("AutoLookMoon", 0.2, function()
			v2.CurrentCamera.CFrame = CFrame.lookAt(v2.CurrentCamera.CFrame.p, v2.CurrentCamera.CFrame.p + v7:GetMoonDirection() * 100)
		end)

		fn27("ManualIncreaseBoatSpeed", 0.2, function()
			if v18.Character and v18.Character:FindFirstChild("Humanoid") and v18.Character.Humanoid.Sit then
				local seatPart = v18.Character.Humanoid.SeatPart

				if seatPart and seatPart:IsA("VehicleSeat") then
					seatPart.MaxSpeed = tonumber(tbl.ManualBoatSpeed) or 150
					seatPart.Torque = 0.2
					seatPart.TurnSpeed = 5
				else
					local v23 = next
					local children, v24 = boats:GetChildren()

					for _, v25 in v23, children, v24 do
						local vehicleSeat = v25:FindFirstChildWhichIsA("VehicleSeat") or v25:FindFirstChild("VehicleSeat")

						if vehicleSeat then
							vehicleSeat.MaxSpeed = tonumber(tbl.ManualBoatSpeed) or 150
							vehicleSeat.Torque = 0.2
							vehicleSeat.TurnSpeed = 5
						end
					end
				end
			end
		end)

		fn27("BuyGear", 0.5, function()
			tbl6:FireInvoke("UpgradeRace", "Buy")
		end)

		fn27("AutoBuyEnchancementColor", 0.5, function()
			tbl6:FireInvoke("ColorsDealer", "1")
			tbl6:FireInvoke("ColorsDealer", "2")
		end)

		fn27("BuyTTK", 0.5, function()
			tbl6:FireInvoke("MysteriousMan", "2")
		end)

		fn27("BuyLegendSword", 0.5, function()
			tbl6:FireInvoke("LegendarySwordDealer", "1")
			tbl6:FireInvoke("LegendarySwordDealer", "2")
		end)

		fn27("Random_Auto", 0.5, function()
			if tbl6:FireInvoke("Cousin", "CheckTime", "DLCBoxData") == true then
				local Cousin = tbl6:FireInvoke("Cousin", "DLCBoxData")

				if Cousin == 1 then
					tbl6:SendNotify("Random Fruit", "Successfully purchased!", 5)

					if tbl.SendWebhookRolledFruit then
						task.spawn(function()
							task.wait(0.6)
							local name2 = nil

							for _, v23 in ipairs({ v18.Backpack, v18.Character }) do
								if v23 then
									for _, child in ipairs(v23:GetChildren()) do
										if child:IsA("Tool") and child.Name:find("Fruit") then
											name2 = child.Name
											break
										end
									end
								end

								if not name2 then
									continue
								end
								break
							end

							name2 = name2 or "Unknown Fruit"
							local match = name2:match("^(.-)%-") or name2
							local webhook = tbl.Webhook

							if webhook and webhook ~= "" then
								PostWebhook(webhook, WeeboLogs("Rolled Fruit", {
									Extra = "**Fruit:** " .. match .. " (" .. name2 .. ")",
									Field2 = { name = "Beli Remaining", value = "$" .. fn15(beli and beli.Value or 0) },
								}))
							end
						end)
					end
				elseif Cousin == 2 then
					tbl6:SendNotify("Random Fruit", "Not enough money!", 5)
				elseif Cousin == 3 then
					tbl6:SendNotify("Random Fruit", "Level 50 required!", 5)
				elseif Cousin then
					tbl6:SendNotify("Random Fruit", tostring(Cousin), 5)
				end
			end

			local spinnerWindow = v18.PlayerGui:FindFirstChild("SpinnerWindow")

			if spinnerWindow then
				local closeButton = spinnerWindow:FindFirstChild("AboveSpinner") and spinnerWindow.AboveSpinner:FindFirstChild("Navigation") and spinnerWindow.AboveSpinner.Navigation:FindFirstChild("CloseButton")

				if closeButton and closeButton.Visible then
					pcall(function()
						firesignal(closeButton.Activated)
					end)
				end
			end
		end)

		local tbl17 = {}

		fn27("AutoStoreFruit", 1, function()
			for _, v23 in ipairs({ v18.Backpack, v18.Character, v2.Characters:FindFirstChild(v18.Name) }) do
				if v23 then
					for _, child in ipairs(v23:GetChildren()) do
						if child:IsA("Tool") and string.find(child.Name, "Fruit") then
							local attribute2 = child:GetAttribute("OriginalName") or child.Name:match("^(.-)%-") or child.Name
							local n8 = tbl17[attribute2] or 0

							if tick() - n8 > 45 then
								local StoreFruit = tbl6:FireInvoke("StoreFruit", attribute2, child)
								task.wait(0.3)

								if not child:IsDescendantOf(game) or child.Parent == nil or StoreFruit == true then
									tbl17[attribute2] = nil

									if tbl.SendWebhookStoreFruit then
										local webhook = tbl.Webhook

										if webhook and webhook ~= "" then
											local tbl18 = {}

											pcall(function()
												local response = Net:RemoteFunction("GetAllItemValues"):InvokeServer()

												if response and typeof(response) == "table" then
													for _, v24 in next, response, nil do
														if v24.Key == "IsOwned" and v24.Value == true then
															local ok, result = pcall(function()
																return ItemConfig.match(v24.ItemId)
															end)

															if ok and result and result.isOk and result:isOk() then
																local v25 = result:unwrap()

																if v25 and v25.Index and v25.Index.DebugLabel then
																	local str4 = tostring(v25.Index.DebugLabel)

																	if str4:find("PhysicalMoveset") or str4:find("Fruit") then
																		local match = str4:match("^(.-)%s*%[") or str4
																		table.insert(tbl18, match:match("^(.-)%-") or match)
																	end
																end
															end
														end
													end
												end
											end)

											PostWebhook(webhook, WeeboLogs("Stored Fruit", {
												Extra = "**Stored Fruit:** " .. attribute2,
												Field2 = {
													name = "Storage Count",
													value = tostring(#tbl18) .. " Fruits Stored",
												},
											}))
										end
									end
								else
									tbl17[attribute2] = tick()
								end
							end
						end
					end
				end
			end
		end)

		fn27("Auto_Random_Surprise", 2, function()
			if utilities:CheckInventory("Material", "Bones") >= 50 then
				tbl6:FireInvoke("Bones", "Buy", 1, 1)
				task.wait(1.5)
			end
		end)

		fn27("AutoPray", 1, function()
			tbl6:FireInvoke("gravestoneEvent", 1)
		end)

		fn27("AutoTryLuck", 1, function()
			tbl6:FireInvoke("gravestoneEvent", 2)
		end)

		fn27("AutoAttack", 0, function()
			if tbl.AutoAttack ~= false then
				fastAttack()
			end
		end, true)

		fn27("NoFog", 2.5, function()
			if tbl.NoFog then
				v7.FogEnd = math.huge

				if v7:FindFirstChild("FantasySky") then
					v7.FantasySky:Destroy()
				elseif v7:FindFirstChild("LightingLayers") then
					v7.LightingLayers:Destroy()
				elseif v7:FindFirstChild("Sky") then
					v7.Sky:Destroy()
				elseif v7:FindFirstChild("SeaTerrorCC") then
					v7.SeaTerrorCC:Destroy()
				end
			end
		end)

		fn27("AutoCardsDungeon", 0.3, function()
			local cardsSelection = tbl.CardsSelection
			if not cardsSelection then
				return
			end
			local tbl18

			if type(cardsSelection) == "string" then
				tbl18 = { cardsSelection }
			else
				tbl18 = cardsSelection
			end

			if #tbl18 == 0 then
				return
			end

			for _, descendant in ipairs(v18.PlayerGui:GetDescendants()) do
				if descendant:IsA("TextLabel") and descendant.Name == "DisplayName" and descendant.Text then
					local v23 = string.lower(descendant.Text:gsub("<[^>]+>", ""))

					for _, v24 in ipairs(tbl18) do
						if string.find(v23, string.lower(v24)) then
							local parent = descendant.Parent
							if parent and parent.Activated then
								firesignal(parent.Activated)
								return true
							end
						end
					end
				end
			end
		end)
	end

	tbl6.LoadFunctions = function()
		tbl6.Functions = tbl6.Functions or {}
		tbl6.FunctionList = tbl6.FunctionList or {}
		tbl6.ActiveFunction = tbl6.ActiveFunction or nil
		local functions = tbl6.Functions
		local functionList = tbl6.FunctionList
		local tbl15 = {}

		local tbl16 = {
			"AutoFactoryRaid",
			"AutoFarmPirateRaid",
			"AutoSoulReaper",
			"AutoTaskEliteHunter",
			"Tweenfruit",
			"AutoBerrySafe",
		}

		tbl6.IsMultiFunction = function(arg)
			for _, v22 in ipairs(tbl16) do
				if v22 == arg then
					return true
				end
			end

			return false
		end

		local now = nil

		local function fn27()
			if tbl.AutoFarmPirateRaid and flag3 then
				if gameData:DetectPirateRaid() then
					now = tick()
					tbl6.ActiveFunction = "AutoFarmPirateRaid"
					return true
				end

				if now and tick() - now < 8 then
					tbl6.ActiveFunction = "AutoFarmPirateRaid"
					return true
				end
			end

			if tbl.AutoFactoryRaid and utilities:CheckMon("Core") and flag2 then
				tbl6.ActiveFunction = "AutoFactoryRaid"
				return true
			end

			if tbl.AutoSoulReaper and flag3 then
				if utilities:CheckMon("Soul Reaper") or utilities:CheckToolName("Hallow Essence") then
					tbl6.ActiveFunction = "AutoSoulReaper"
					return true
				end
			end

			if tbl.AutoTaskEliteHunter and flag3 then
				if gameData:Checkelites() then
					tbl6.ActiveFunction = "AutoTaskEliteHunter"
					return true
				end
			end

			if tbl.Tweenfruit then
				if gameData:GetPathFruit() or tbl.HopIfNoFruit then
					tbl6.ActiveFunction = "Tweenfruit"
					return true
				end
			end

			if tbl.AutoBerrySafe then
				if gameData:CheckBerries() or tbl.HopIfNoBerries then
					tbl6.ActiveFunction = "AutoBerrySafe"
					return true
				end
			end

			tbl6.ActiveFunction = nil
			return false
		end

		local function fn28(activeFunction, func, arg, arg2)
			if not activeFunction or type(func) ~= "function" or not arg then
				return
			end

			if tbl15[activeFunction] then
				if functions[activeFunction] then
					functions[activeFunction]._StopFlag = true
				end

				task.cancel(tbl15[activeFunction])
				tbl15[activeFunction] = nil
			end

			functions[activeFunction] = {
				Enable = arg,
				Running = false,
				Func = func,
				NoLock = arg2 or false,
				_StopFlag = false,
				Stop = function()
					if tbl then
						tbl[activeFunction] = false
					end

					functions[activeFunction].Running = false

					if tbl6.ActiveFunction == activeFunction then
						tbl6.ActiveFunction = nil
					end

					tweenManager:StopTween()
				end,
				Call = function()
					local activeFunction2 = tbl6.ActiveFunction
					tbl6.ActiveFunction = nil
					pcall(func)
					tbl6.ActiveFunction = activeFunction2
				end,
			}

			local flag4 = false

			for _, v22 in ipairs(functionList) do
				if v22.Name == activeFunction then
					v22.Func = func
					flag4 = true
					break
				end
			end

			if not flag4 then
				table.insert(functionList, { Name = activeFunction, Func = func })
			end

			tbl15[activeFunction] = task.spawn(function()
				local v22 = functions[activeFunction]

				while v22 and not v22._StopFlag do
					if tbl and tbl[activeFunction] then
						if v22.NoLock then
							v22.Running = true
							pcall(func)
							task.wait(0.25)
						elseif tbl6.IsMultiFunction(activeFunction) then
							if fn27() and tbl6.ActiveFunction == activeFunction then
								v22.Running = true
								pcall(func)
								task.wait(0.25)
							else
								if v22.Running then
									v22.Running = false
								end

								task.wait(0.25)
							end
						elseif fn27() then
							if v22.Running then
								v22.Running = false
							end

							task.wait(0.25)
						elseif tbl6.ActiveFunction == nil or tbl6.ActiveFunction == activeFunction then
							tbl6.ActiveFunction = activeFunction
							v22.Running = true
							pcall(func)
							task.wait(0.25)
							tbl6.ActiveFunction = nil
						else
							if v22.Running then
								v22.Running = false
							end

							task.wait(0.25)
						end
					else
						if tbl6.ActiveFunction == activeFunction then
							tbl6.ActiveFunction = nil
						end

						if v22.Running then
							v22.Running = false
						end

						task.wait(0.5)
					end
				end

				if tbl6.ActiveFunction == activeFunction then
					tbl6.ActiveFunction = nil
				end
			end)

			if tbl and tbl[activeFunction] then
				functions[activeFunction].Running = true
			end
		end

		tbl6.GetEnabledFunctionNames = function()
			local tbl17 = {}

			for _, v22 in ipairs(functionList) do
				if tbl and tbl[v22.Name] then
					table.insert(tbl17, v22.Name)
				end
			end

			return tbl17
		end

		tbl6.IsFunctionBlockedByMulti = function(arg)
			local v22 = functions[arg]
			if v22 and v22.NoLock then
				return false
			end

			if tbl6.IsMultiFunction(arg) then
				return tbl6.ActiveFunction ~= arg
			end
			return tbl6.ActiveFunction ~= nil and tbl6.ActiveFunction ~= arg
		end

		fn28("AutoTaskEliteHunter", function()
			local v22 = gameData:Checkelites()

			if v22 then
				if not VerifyQuest(v22) then
					tbl6:FireInvoke("AbandonQuest")
					task.wait(0.1)
					tbl6:FireInvoke("EliteHunter")
				else
					local enemies2 = utilities:GetEnemies(v22)
					if enemies2 then
						return subFunction:Attack(enemies2)
					end
				end
			end
		end, flag3)

		fn28("AutoFarmBones", function()
			if tbl.AcceptQuests and not VerifyQuest("Demonic Soul") then
				return utilities:StartQuest("HauntedQuest2", 1, CFrame.new(-9517, 172, 6078))
			end
			local enemies2 = utilities:GetEnemies(tbl6.DataList.BonesList)
			if enemies2 then
				return subFunction:Attack(enemies2, true)
			end
			utilities:MobsNextSpawn("Reborn Skeleton")
		end, flag3)

		fn28("AutoFarmBoss", function()
			local v22 = CheckBoss(tbl.SelectBoss)
			if not v22 then
				return task.wait(1)
			end
			tbl.SelectBoss = v22[2]
			local flag4 = tbl.GetBossQuest and not VerifyQuest(v22[2]) and utilities:CheckMon(v22[2])

			if flag4 then
				flag4 = level.Value >= (v22[1] or 0)
			end

			if flag4 then
				return utilities:StartQuest(v22[3], v22[4], v22[5])
			end
			local enemies2 = utilities:GetEnemies(v22[2])

			if enemies2 then
				subFunction:Attack(enemies2)
			else
				utilities:MobsNextSpawn(v22[2])
			end
		end, true)

		fn28("AutoKillAllBosses", function()
			local sea3 = flag3 and bossList.Sea_3 or flag2 and bossList.Sea_2 or flag and bossList.Sea_1
			if not sea3 or #sea3 == 0 then
				return task.wait(1)
			end

			for _, v22 in next, sea3, nil do
				local n2 = v22[1] or 0
				local v23 = v22[2]

				if level.Value >= n2 and utilities:CheckMon(v23) then
					local enemies2 = utilities:GetEnemies(v23)

					if enemies2 and tbl6:IsReady(enemies2) then
						if tbl.GetBossQuest and not VerifyQuest(v23) then
							if v18.PlayerGui.Main:FindFirstChild("Quest") and v18.PlayerGui.Main.Quest.Visible then
								pcall(function()
									tbl6:FireInvoke("AbandonQuest")
								end)

								task.wait(0.2)
							end

							return utilities:StartQuest(v22[3], v22[4], v22[5])
						end

						return subFunction:Attack(enemies2)
					end
				end
			end

			for _, v22 in next, sea3, nil do
				local n2 = v22[1] or 0
				local v23 = v22[2]
				if not (n2 <= level.Value) then
					continue
				end

				if v22[5] then
					return utilities:MobsNextSpawn(v23)
				end
			end
		end, true)

		fn28("TeleportToIsland", function()
			for k, v22 in next, tbl6._ActiveIslands, nil do
				if k == tbl.TeleportIslandSelect then
					if (character.HumanoidRootPart.Position - Vector3.new(v22.X, v22.Y, v22.Z)).Magnitude <= 10 then
						tbl6._TravelToggle.Update(false)
					else
						tweenManager:topos(v22)
					end
				end
			end
		end, true)

		fn28("TPtoNPC", function()
			local v22 = next
			local children, v23 = v4.NPCs:GetChildren()

			for _, v24 in v22, children, v23 do
				if v24.Name == tbl.NpcTween then
					tweenManager:topos(v24:GetPivot())
				end
			end
		end, true)

		fn28("TeleporttoPlayer", function()
			local nearestPlayer = (tbl.SelectPlayer == "Nearest" or not tbl.SelectPlayer) and gameData:GetNearestPlayer() or v3:FindFirstChild(tbl.SelectPlayer)

			if nearestPlayer and nearestPlayer ~= v18 and nearestPlayer.Character then
				local humanoidRootPart3 = nearestPlayer.Character:FindFirstChild("HumanoidRootPart") or nearestPlayer.Character.PrimaryPart
				local humanoid2 = nearestPlayer.Character:FindFirstChildOfClass("Humanoid")

				if humanoidRootPart3 and humanoid2 and humanoid2.Health > 0 then
					tweenManager:topos(humanoidRootPart3.CFrame)
				end
			end
		end, true)

		fn28("AutoFarm", function()
			local v22 = CheckQuest()
			if not v22 or not v22[1] or v22[1] == "" then
				return
			end
			local v23 = v22[1]
			local pos = v22[2]
			local enemies2 = utilities:GetEnemies(v23)
			local nearest = gameData:GetNearest()
			local farmMode = tbl.FarmMode or "Quest"
			pos = pos and pos:lower():find("submerged")

			if not pos then
				if v23 then
					pos = v23 == "Reef Bandit" or v23 == "Coral Pirate" or v23 == "Sea Chanter" or v23 == "High Disciple" or v23 == "Grand Devotee"
				else
					pos = v23
				end
			end

			local v24 = flag3

			if not flag3 then
				pos = v24
			end

			if pos and farmMode ~= "Nearest" then
				if (v18.Character and v18.Character:FindFirstChild("HumanoidRootPart") and v18.Character.HumanoidRootPart.Position.Y or 0) > -500 then
					if v18:DistanceFromCharacter(Vector3.new(-16269.102, 29.517754, 1372.3204)) > 15 then
						tweenManager:topos(CFrame.new(-16269.1016, 29.5177539, 1372.3204))
						task.wait(0.5)

						for i = 1, 2 do
							net:WaitForChild("RF/SubmarineWorkerSpeak"):InvokeServer("TravelToSubmergedIsland")
						end

						return
					end
				end
			end

			if farmMode == "Quest" then
				if not VerifyQuest(v23) then
					return GetQuest()
				end

				if enemies2 then
					return subFunction:Attack(enemies2, true)
				end
				return utilities:MobsNextSpawn(v23)
			end

			if farmMode == "No Quest" then
				if enemies2 then
					return subFunction:Attack(enemies2, true)
				end
				return utilities:MobsNextSpawn(v23)
			end

			if farmMode == "Nearest" then
				if nearest then
					return subFunction:Attack(nearest, true)
				end
			end
		end, true)

		local n2 = 0
		local str4 = ""

		fn28("AutoFarmPrince", function()
			if not tbl.IgnoreCakePrince and utilities:CheckMon("Cake Prince") then
				local enemies2 = utilities:GetEnemies("Cake Prince")

				if enemies2 then
					if v18:GetAttribute("CurrentLocation") ~= "Dimensional Shift" then
						tweenManager:topos(CFrame.new(-2168, 84, -12397))
						task.wait(1)
						return
					end

					return subFunction:Attack(enemies2)
				end
			end

			local now2 = tick()

			if now2 - n2 > 4 then
				n2 = now2

				local ok, result = pcall(function()
					return tbl6:FireInvoke("CakePrinceSpawner")
				end)

				if ok and type(result) == "string" then
					str4 = result
				end
			end

			if string.find(str4, "open the portal now") then
				tbl6:FireInvoke("CakePrinceSpawner")
				task.wait(1)
				return
			end

			if tbl.AcceptQuests and not VerifyQuest("Cookie Crafter") then
				return utilities:StartQuest("CakeQuest1", 1, CFrame.new(-2021, 38, -12029))
			end
			local enemies2 = utilities:GetEnemies(tbl6.DataList.CakesList)
			if enemies2 then
				return subFunction:Attack(enemies2, true)
			end
			tweenManager:topos(CFrame.new(-2304, 228, -12240))
		end, flag3)

		fn28("AutoTeleportMirage", function()
			if tbl.AutoTeleportMirage then
				for _, child in pairs(v2._WorldOrigin.Locations:GetChildren()) do
					if child.Name == "Mirage Island" then
						tweenManager:topos(child.CFrame * CFrame.new(0, 333, 0), true)
					end
				end
			end
		end, flag3)

		fn28("AutoTeleportPrehistoric", function()
			if tbl.AutoTeleportPrehistoric then
				for _, child in pairs(v2._WorldOrigin.Locations:GetChildren()) do
					if child.Name == "Prehistoric Island" then
						tweenManager:topos(child.CFrame * CFrame.new(0, 333, 0), true)
					end
				end
			end
		end, flag3)

		fn28("AutoTeleportKitsune", function()
			if tbl.AutoTeleportKitsune then
				for _, child in pairs(v2._WorldOrigin.Locations:GetChildren()) do
					if child.Name == "Kitsune Island" then
						tweenManager:topos(child.CFrame * CFrame.new(0, 300, 0), true)
					end
				end
			end
		end, flag3)

		fn28("AutoBlueMoonFarm", function()
			if not tbl.AutoBlueMoonFarm then
				tbl6._BlueMoonState = "FIND_ISLAND"
				tweenManager:StopBoatTween()
				return
			end

			IsBlueMoonActive = function()
				return v7:GetAttribute("IsBlueMoon") == true
			end

			HasBlueMoonEnded = function()
				return v7:GetAttribute("BlueMoonEnded") == true
			end

			local function fn29()
				return map:FindFirstChild("KitsuneIsland") or worldOrigin and worldOrigin:FindFirstChild("Locations") and worldOrigin.Locations:FindFirstChild("Kitsune Island") or v2:FindFirstChild("KitsuneIsland")
			end

			local function fn30(arg)
				if not arg then
					return nil
				end
				return arg:FindFirstChild("optimizedcylinder", true) or arg:FindFirstChild("Shrine", true) or arg:FindFirstChild("Statue", true) or arg.PrimaryPart
			end

			local function fn31()
				pcall(function()
					tbl6:FireInvoke("TouchKitsuneStatue")
				end)
			end

			local function fn32()
				local position2 = v18.Character and v18.Character:GetPivot().Position
				if not position2 then
					return nil
				end
				local huge = math.huge
				local v22 = nil

				for _, child in ipairs(v2:GetChildren()) do
					if child:IsA("Model") and child.Name == "EmberTemplate" then
						local basePart = child:FindFirstChildWhichIsA("BasePart") or child.PrimaryPart

						if basePart and basePart:GetAttribute("IsPlayerEmber") ~= true then
							local magnitude = (basePart.Position - position2).Magnitude

							if magnitude < huge then
								huge = magnitude
								v22 = basePart
							end
						end
					end
				end

				return v22
			end

			if IsBlueMoonActive() then
				tbl6._BlueMoonState = "COLLECT_EMBERS"
			end

			local v22 = fn29()
			local v23 = fn30(v22)

			if (v22 or v23) and tbl6._BlueMoonState == "FIND_ISLAND" and not IsBlueMoonActive() then
				tweenManager:StopBoatTween()

				if humanoid and humanoid.Sit then
					humanoid.Sit = false
				end

				tbl6._BlueMoonState = "GO_TO_SHRINE"
			end

			if tbl6._BlueMoonState == "FIND_ISLAND" then
				if IsBlueMoonActive() then
					tbl6._BlueMoonState = "COLLECT_EMBERS"
					return
				end

				if v22 then
					tweenManager:StopBoatTween()

					if humanoid and humanoid.Sit then
						humanoid.Sit = false
					end

					tbl6._BlueMoonState = "GO_TO_SHRINE"
				else
					subFunction:AutoBoatSail(CFrame.new(-10000000, 31, 37016.25))
				end
			elseif tbl6._BlueMoonState == "GO_TO_SHRINE" then
				if v23 and humanoidRootPart then
					if (v23.Position - humanoidRootPart.Position).Magnitude > 30 then
						tweenManager:topos(v23.CFrame * CFrame.new(0, 5, 0), true)
					else
						fn31()
						task.wait(0.3)

						if IsBlueMoonActive() then
							tbl6._BlueMoonState = "COLLECT_EMBERS"
						end
					end
				else
					tbl6._BlueMoonState = "FIND_ISLAND"
				end
			elseif tbl6._BlueMoonState == "COLLECT_EMBERS" then
				if HasBlueMoonEnded() or not IsBlueMoonActive() then
					tbl6._BlueMoonState = "FIND_ISLAND"
					return
				end
				local v24 = fn32()

				if v24 then
					tweenManager:topos(v24.CFrame)
				end
			end
		end, flag3)

		fn28("AutoDoughKing", function()
			if utilities:CheckMon("Dough King") then
				local enemies2 = utilities:GetEnemies("Dough King")

				if enemies2 then
					if v18:GetAttribute("CurrentLocation") ~= "Dimensional Shift" then
						tweenManager:topos(CFrame.new(-2168, 84, -12397))
						task.wait(1)
						return
					end

					return subFunction:Attack(enemies2)
				end
			elseif not tbl.IgnoreDoughChaliceFarm then
				if not utilities:CheckToolName("Sweet Chalice") then
					if tbl6:FireInvoke("SweetChaliceNpc") == "Where are the items?" then
						if utilities:CheckInventory("Material", "Conjured Cocoa") < 10 then
							local enemies2 = utilities:GetEnemies({ "Chocolate Bar Battler", "Cocoa Warrior" })

							if enemies2 then
								subFunction:Attack(enemies2, true)
							else
								utilities:MobsNextSpawn("Chocolate Bar Battler")
							end
						elseif not utilities:CheckToolName("God's Chalice") then
							local v22 = gameData:Checkelites()

							if v22 then
								if not VerifyQuest(v22) then
									tbl6:FireInvoke("AbandonQuest")
									task.wait(0.1)
									tbl6:FireInvoke("EliteHunter")
								else
									local enemies2 = utilities:GetEnemies(v22)

									if enemies2 then
										subFunction:Attack(enemies2)
									end
								end
							else
								functions.AutoChest.Call()
							end
						end
					end
				else
					local now2 = tick()

					if now2 - n2 > 4 then
						n2 = now2

						local ok, result = pcall(function()
							return tbl6:FireInvoke("CakePrinceSpawner")
						end)

						if ok and type(result) == "string" then
							str4 = result
						end
					end

					if string.find(str4, "open the portal now") then
						tbl6:FireInvoke("CakePrinceSpawner")
						task.wait(1)
					else
						local enemies2 = utilities:GetEnemies(tbl6.DataList.CakesList)
						if enemies2 then
							return subFunction:Attack(enemies2, true)
						end
						utilities:MobsNextSpawn("Head Baker")
					end
				end
			end
		end, flag3)

		fn28("AutoTyrantOfTheSkies", function()
			local enemies2 = utilities:GetEnemies("Tyrant of the Skies")
			local enemies3 = utilities:GetEnemies(tbl6.DataList.TyrantList)
			if utilities:CheckMon("Tyrant of the Skies") then
				return subFunction:Attack(enemies2)
			end

			if gameData:TyrantEyes() >= 4 then
				subFunction:AttackTree()
			else
				if enemies3 then
					return subFunction:Attack(enemies3, true)
				end
				tweenManager:topos(CFrame.new(-16257, 22, 1062))
			end
		end, flag3)

		fn28("AutoMaterial", function()
			local selectMaterial = tbl.SelectMaterial
			local v22

			if flag then
				v22 = materialEnemies.Sea_1[selectMaterial]
			elseif flag2 then
				v22 = materialEnemies.Sea_2[selectMaterial]
			else
				v22 = nil

				if flag3 then
					v22 = materialEnemies.Sea_3[selectMaterial]
				end
			end

			if v22 and #v22 > 0 then
				local enemies2 = utilities:GetEnemies(v22)
				if enemies2 then
					return subFunction:Attack(enemies2, true)
				end
				return utilities:MobsNextSpawn(v22[1])
			end
		end, true)

		fn28("AutoSecondSea", function()
			if not (flag and level.Value >= 700) then
				return nil
			end

			if tbl6:FireInvoke("DressrosaQuestProgress").KilledIceBoss then
				tbl6:FireInvoke("TravelDressrosa")
			elseif map.Ice.Door.CanCollide then
				if not utilities:CheckToolName("Key") then
					if v18:DistanceFromCharacter(Vector3.new(4852, 6, 719)) < 5 then
						tbl6:FireInvoke("DressrosaQuestProgress", "Detective")
					else
						tweenManager:topos(CFrame.new(4852, 6, 719))
					end
				else
					utilities:EquipTool("Key")

					if utilities:CheckToolName("Key") then
						tweenManager:topos(map.Ice.Door.CFrame)
					end
				end
			else
				local enemies2 = utilities:GetEnemies("Ice Admiral")
				if enemies2 then
					return subFunction:Attack(enemies2)
				end
			end
		end, flag)

		fn28("AutoThirdSea", function()
			if level.Value >= 1500 then
				if tbl6:FireInvoke("BartiloQuestProgress", "Bartilo") == 3 then
					if tbl6:FireInvoke("TalkTrevor", "1") ~= 0 then
						if tbl6:FireInvoke("GetUnlockables").FlamingoAccess == nil then
							if not utilities:Checkfruit() and getfruitstore() then
								tbl6:FireInvoke("LoadFruit", getfruitstore())
								task.wait(0.1)
							else
								tbl6:FireInvoke("TalkTrevor", "1")
								tbl6:FireInvoke("TalkTrevor", "2")
								tbl6:FireInvoke("TalkTrevor", "3")
							end
						end
					elseif not tbl6:FireInvoke("ZQuestProgress", "Check") then
						if utilities:CheckMon("Don Swan") then
							local enemies2 = utilities:GetEnemies("Don Swan")
							if enemies2 then
								return subFunction:Attack(enemies2)
							end
							utilities:MobsNextSpawn("Don Swan")
						end
					elseif tbl6:FireInvoke("ZQuestProgress", "Check") == 0 then
						if (v18.Character.HumanoidRootPart.Position - v2.Map.IndraIsland.Part.Position).Magnitude > 1000 then
							tweenManager:topos(CFrame.new(-1926.78772, 12.1678171, 1739.80884, 0.956294656, 0, -0.292404652, 0, 1, 0, 0.292404652, 0, 0.956294656))

							if (v18.Character.HumanoidRootPart.Position - CFrame.new(-1926.78772, 12.1678171, 1739.80884, 0.956294656, 0, -0.292404652, 0, 1, 0, 0.292404652, 0, 0.956294656).Position).Magnitude <= 5 then
								tbl6:FireInvoke("ZQuestProgress", "Begin")
							end
						else
							local enemies2 = utilities:GetEnemies("rip_indra")
							if enemies2 then
								return subFunction:Attack(enemies2)
							end
						end
					elseif tbl6:FireInvoke("TalkTrevor", "1") == 0 and tbl6:FireInvoke("ZQuestProgress", "Check") == 1 and tbl6:FireInvoke("ZQuestProgress", "Zou") == 0 then
						tbl6:FireInvoke("TravelZou")
					end
				end
			end
		end, flag2)

		fn28("AutoTushita", function()
			if utilities:CheckInventory("Moveset", "Tushita") then
				return
			end
			local TushitaProgress = tbl6:FireInvoke("TushitaProgress")

			if typeof(TushitaProgress) ~= "table" then
				TushitaProgress = { Torches = { false, false, false, false, false } }
			end

			if TushitaProgress.OpenedDoor then
				local enemies2 = utilities:GetEnemies("Longma")
				if enemies2 then
					return subFunction:Attack(enemies2)
				end
				tweenManager:topos(CFrame.new(-10237, 339, 8758))
				return
			end

			if utilities:CheckMon("rip_indra True Form") or utilities:CheckToolName("Holy Torch") then
				if not utilities:CheckToolName("Holy Torch") then
					return tweenManager:topos(CFrame.new(5713, 19, 255))
				end
				utilities:EquipTool("Holy Torch")
				local torches = TushitaProgress.Torches or {}

				for i = 1, #torches do
					if not torches[i] then
						tbl6:FireInvoke("TushitaProgress", "Torch", i)
					end
				end

				return true
			end

			if utilities:CheckToolName("God's Chalice") then
				utilities:EquipTool("God's Chalice")
				return tweenManager:topos(CFrame.new(-5561, 314, -2663))
			end
			local v22 = gameData:Checkelites()

			if v22 then
				if not VerifyQuest(v22) then
					tbl6:FireInvoke("AbandonQuest")
					task.wait(0.1)
					tbl6:FireInvoke("EliteHunter")
				else
					local enemies2 = utilities:GetEnemies(v22)
					if enemies2 then
						return subFunction:Attack(enemies2)
					end
				end
			else
				functions.AutoChest.Call()
			end
		end, flag3)

		fn28("AutoYama", function()
			if utilities:CheckInventory("Moveset", "Yama") then
				return nil
			end

			if (tonumber(tbl6:FireInvoke("EliteHunter", "Progress")) or 0) < 30 then
				local v22 = gameData:Checkelites()

				if v22 then
					if not VerifyQuest(v22) then
						tbl6:FireInvoke("AbandonQuest")
						task.wait(0.1)
						tbl6:FireInvoke("EliteHunter")
					else
						local enemies2 = utilities:GetEnemies(v22)
						if enemies2 then
							return subFunction:Attack(enemies2)
						end
					end
				else
					joinAPI("elites", 1)
				end
			else
				local sealedKatana = map:FindFirstChild("Waterfall") and map.Waterfall:FindFirstChild("SealedKatana")
				sealedKatana = sealedKatana and sealedKatana:FindFirstChild("Hitbox")

				if sealedKatana then
					if v18:DistanceFromCharacter(sealedKatana.Position) > 10 then
						tweenManager:topos(sealedKatana.CFrame * CFrame.new(0, 3, 0))
					else
						local clickDetector = sealedKatana:FindFirstChildOfClass("ClickDetector") or sealedKatana:FindFirstChildWhichIsA("ClickDetector", true)

						if clickDetector then
							fireclickdetector(clickDetector)
						end
					end
				else
					tweenManager:topos(CFrame.new(5289, 1005, 393))
				end
			end
		end, flag3)

		fn28("AutoRengoku", function()
			if utilities:CheckMon("Awakened Ice Admiral") then
				local enemies2 = utilities:GetEnemies({ "Awakened Ice Admiral" })
				if enemies2 then
					return subFunction:Attack(enemies2)
				end
			end

			if utilities:CheckToolName("Hidden Key") then
				if v18:DistanceFromCharacter(CFrame.new(6571, 299, -6968).Position) > 2 then
					tweenManager:topos(CFrame.new(6571, 299, -6968))
				else
					utilities:EquipTool("Hidden Key")
				end
			elseif utilities:CheckToolName("Library Key") then
				if v18:DistanceFromCharacter(CFrame.new(6373, 293, -6839).Position) > 2 then
					tweenManager:topos(CFrame.new(6571, 299, -6968))
				else
					utilities:EquipTool("Library Key")
				end
			else
				local enemies2 = utilities:GetEnemies({ "Arctic Warrior", "Snow Lurker" })
				if enemies2 then
					return subFunction:Attack(enemies2, true)
				end
				utilities:MobsNextSpawn("Arctic Warrior")
			end
		end, flag2)

		fn28("AutoUnlockSaber", function()
			if data.Level.Value >= 200 then
				if v2.Map.Jungle.Final.Part.CanCollide then
					if v2.Map.Jungle.QuestPlates.Door.CanCollide then
						local v22 = next
						local children, v23 = v2.Map.Jungle.QuestPlates:GetChildren()

						for _, v24 in v22, children, v23 do
							if v24:FindFirstChild("Button") and v24.Button:FindFirstChild("TouchInterest") then
								tweenManager:topos(v24.Button.CFrame)
							end
						end
					elseif not v2.Map.Desert.Burn.Part.CanCollide then
						if tbl6:FireInvoke("ProQuestProgress", "RichSon") ~= 0 and tbl6:FireInvoke("ProQuestProgress", "RichSon") ~= 1 then
							if not utilities:CheckToolName("Cup") then
								if (v18.Character.HumanoidRootPart.Position - CFrame.new(1112, 5, 4365).Position).Magnitude < 5 then
									tweenManager:topos(CFrame.new(1114, 8, 4365))
									firetouchinterest(v2.Map.Desert.Cup, v18.Character.HumanoidRootPart, 0)
									firetouchinterest(v2.Map.Desert.Cup, v18.Character.HumanoidRootPart, 1)
									return
								end

								tweenManager:topos(CFrame.new(1112, 5, 4365))
							else
								utilities:EquipTool("Cup")

								if utilities:CheckToolName("Cup") and utilities:CheckToolName("Cup").Handle:FindFirstChild("TouchInterest") then
									tbl6:FireInvoke("ProQuestProgress", "FillCup", v18.Character:FindFirstChild("Cup"))
									tbl6:FireInvoke("ProQuestProgress", "SickMan")
								end
							end
						elseif tbl6:FireInvoke("ProQuestProgress", "RichSon") == 0 then
							local enemies2 = utilities:GetEnemies("Mob Leader")
							if enemies2 then
								return subFunction:Attack(enemies2)
							end
						elseif tbl6:FireInvoke("ProQuestProgress", "RichSon") == 1 then
							if not utilities:CheckToolName("Relic") then
								if (v18.Character.HumanoidRootPart.Position - CFrame.new(-1404, 30, 5)).Magnitude > 8 then
									tweenManager:topos(CFrame.new(-1404, 30, 5))
								else
									tbl6:FireInvoke("ProQuestProgress", "RichSon")
								end
							else
								utilities:EquipTool("Relic")
								tweenManager:topos(CFrame.new(-1405, 30, 5))
							end
						end
					elseif not utilities:CheckToolName("Torch") and v2.Map.Desert.Burn.Part.CanCollide then
						tweenManager:topos(v2.Map.Jungle.Torch.CFrame)
					else
						utilities:EquipTool("Torch")

						if (v18.Character.HumanoidRootPart.Position - CFrame.new(1115, 5, 4349).Position).Magnitude < 5 then
							tweenManager:topos(CFrame.new(1115, 5, 4351))
							firetouchinterest(v18.Character.Torch.Handle, v2.Map.Desert.Burn.Fire, 0)
							firetouchinterest(v18.Character.Torch.Handle, v2.Map.Desert.Burn.Fire, 1)
							return
						end

						tweenManager:topos(CFrame.new(1115, 5, 4349))
					end
				else
					local enemies2 = utilities:GetEnemies("Saber Expert")
					if enemies2 then
						return subFunction:Attack(enemies2)
					end
				end
			end
		end, flag)

		fn28("AutoBartiloQuest", function()
			if level.Value >= 850 then
				if tbl6:FireInvoke("BartiloQuestProgress", "Bartilo") == 0 then
					if VerifyQuest("Swan Pirates") and VerifyQuest("50") and v18.PlayerGui.Main.Quest.Visible then
						local enemies2 = utilities:GetEnemies("Swan Pirate")
						if enemies2 then
							return subFunction:Attack(enemies2, true)
						end
						utilities:MobsNextSpawn("Swan Pirate")
					elseif (v18.Character.HumanoidRootPart.Position - CFrame.new(-456.28952, 73.0200958, 299.895966).Position).Magnitude > 8 then
						tweenManager:topos(CFrame.new(-456.28952, 73.0200958, 299.895966))
					else
						tbl6:FireInvoke("StartQuest", "BartiloQuest", 1)
					end
				elseif tbl6:FireInvoke("BartiloQuestProgress", "Bartilo") == 1 then
					if utilities:CheckMon("Jeremy") then
						local enemies2 = utilities:GetEnemies("Jeremy")
						if enemies2 then
							return subFunction:Attack(enemies2)
						end
					else
						tbl6:SendNotify("Bartilo Quest", "boss jeremy, not spawned", 8)
					end
				elseif tbl6:FireInvoke("BartiloQuestProgress", "Bartilo") == 2 then
					if (v18.Character.HumanoidRootPart.Position - Vector3.new(-1835.65, 10.4325, 1679.75)).Magnitude > 100 then
						tweenManager:topos(CFrame.new(-1835.65, 10.4325, 1679.75))
					else
						v18.Character.HumanoidRootPart.CFrame = map.Dressrosa.BartiloPlates[gameData:PlatesBartilo()].CFrame
						task.wait()
						firetouchinterest(map.Dressrosa.BartiloPlates[gameData:PlatesBartilo()], v18.Character.HumanoidRootPart, 0)
						firetouchinterest(map.Dressrosa.BartiloPlates[gameData:PlatesBartilo()], v18.Character.HumanoidRootPart, 1)
					end
				elseif tbl6:FireInvoke("BartiloQuestProgress", "Bartilo") == 3 then
					tbl6:SendNotify("Bartilo Quest", "Quest Completed", 8)
				end
			end
		end, flag2)

		fn28("AutoGetDBV2", function()
			if data.Value < 350 and v18:GetAttribute("YoruEvolution") then
				return nil
			end
			local IndraTalk = tbl6:FireInvoke("IndraTalk")
			local RobotTalk = tbl6:FireInvoke("RobotTalk")

			if RobotTalk == 3 or RobotTalk == 4 then
				if v18:DistanceFromCharacter(Vector3.new(1421, 87, -1281)) > 5 then
					tweenManager:topos(CFrame.new(1421, 87, -1281))
				else
					tbl6:FireInvoke("IndraTalk")

					if IndraTalk == 0 then
						local tbl17 = {}
						local cframe = CFrame.new(1002, 6, -1354)
						local cframe2 = CFrame.new(-4941, 719, -2650)
						local cframe3 = CFrame.new
						tbl17[1] = cframe
						tbl17[2] = cframe2

						do
							local values = table.pack(cframe3(-5232, 26, 4395))
							table.move(values, 1, values.n, 3, tbl17)
						end

						for i = 1, 3 do
							tweenManager:topos(tbl17[i])
							tbl6:FireInvoke("LoveLetter", i)
							task.wait(0.5)
						end
					else
						tweenManager:topos(CFrame.new(-1037, 10, 1800))
						tbl6:FireInvoke("RobotTalk")
					end
				end
			end
		end, flag)

		local function fn29()
			local GuitarPuzzleProgress = tbl6:FireInvoke("GuitarPuzzleProgress", "Check")

			if GuitarPuzzleProgress and GuitarPuzzleProgress.Pipes then
				if not tbl.IgnoreMaterialFarmGuitar then
					if utilities:CheckInventory("Material", "Ectoplasm") < 250 then
						if not flag2 then
							tbl6:FireInvoke("TravelDressrosa")
							return
						end
						local enemies2 = utilities:GetEnemies({ "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer" })
						if enemies2 then
							return subFunction:Attack(enemies2, true)
						end
						return utilities:MobsNextSpawn("Ship Deckhand")
					end

					if utilities:CheckInventory("Material", "Dark Fragment") < 1 then
						if not flag2 then
							tbl6:FireInvoke("TravelDressrosa")
						else
							if utilities:CheckMon("Darkbeard") then
								local enemies2 = utilities:GetEnemies("Darkbeard")
								if enemies2 then
									return subFunction:Attack(enemies2)
								end
								return utilities:MobsNextSpawn("Darkbeard")
							end

							if utilities:CheckToolName("Fist of Darkness") then
								utilities:EquipTool("Fist of Darkness")
								return tweenManager:topos(CFrame.new(3777, 14, -3499))
							end
							joinAPI("Darkbeard", 5)
						end

						return
					end
				end
			end

			if level.Value < 2300 or v7:GetAttribute("MoonPhase") ~= 5 then
				return nil
			end

			if GuitarPuzzleProgress then
				local pipes = GuitarPuzzleProgress.Pipes
				local swamp = GuitarPuzzleProgress.Swamp
				local trophies = GuitarPuzzleProgress.Trophies
				local gravestones = GuitarPuzzleProgress.Gravestones
				local ghost = GuitarPuzzleProgress.Ghost

				if pipes then
					if v18:DistanceFromCharacter(Vector3.new(-9680, 6, 6346)) < 5 then
						tbl6:FireInvoke("soulGuitarBuy", true)
					else
						tweenManager:topos(CFrame.new(-9680, 6, 6346))
					end

					return true
				end

				if not swamp then
					local enemies2 = utilities:GetEnemies("Living Zombie")
					if enemies2 then
						return subFunction:Attack(enemies2, true)
					end
					return utilities:MobsNextSpawn("Living Zombie")
				end

				if not gravestones then
					if v18:DistanceFromCharacter(Vector3.new(-8800, 178, 6033)) > 10 then
						tweenManager:topos(CFrame.new(-8800, 178, 6033))
					else
						for k, v22 in pairs({
							Placard1 = "Right",
							Placard2 = "Right",
							Placard3 = "Left",
							Placard4 = "Right",
							Placard5 = "Left",
							Placard6 = "Left",
							Placard7 = "Left",
						}) do
							local clickDetector = map["Haunted Castle"][k][v22]:FindFirstChild("ClickDetector")

							if clickDetector then
								fireclickdetector(clickDetector)
							end
						end
					end
				elseif not ghost then
					if v18:DistanceFromCharacter(Vector3.new(-9758, 270, 6291)) > 10 then
						tweenManager:topos(CFrame.new(-9758, 270, 6291))
					else
						tbl6:FireInvoke("GuitarPuzzleProgress", "Ghost")
						tbl6:FireInvoke("GuitarPuzzleProgress", "Ghost", true)
						task.wait(0.1)
						tbl6:FireInvoke("GuitarPuzzleProgress", "Check")
					end
				elseif not trophies then
					if v18:DistanceFromCharacter(Vector3.new(-9529, 6, 6039)) > 10 then
						tweenManager:topos(CFrame.new(-9529, 6, 6039))
					else
						local tbl17 = {
							Segment1 = "Trophy1",
							Segment3 = "Trophy2",
							Segment4 = "Trophy3",
							Segment7 = "Trophy4",
							Segment10 = "Trophy5",
						}

						for _, v22 in pairs({ "Segment6", "Segment2", "Segment8", "Segment9", "Segment5" }) do
							local v23 = map["Haunted Castle"].Tablet[v22]

							if v23.Line.Rotation.Z ~= 0 then
								repeat
									task.wait()
									fireclickdetector(v23.ClickDetector)
								until v23.Line.Rotation.Z == 0
							end
						end

						for k, v22 in pairs(tbl17) do
							local v23 = tostring(map["Haunted Castle"].Trophies.Quest[v22].Handle.CFrame):split(", ")[4]
							local flag4 = v23 == "1" or v23 == "-1"
							local str5 = "180"

							if flag4 then
								str5 = "90"
							end

							if not string.find(tostring(map["Haunted Castle"].Tablet[k].Line.Rotation.Z), str5) then
								repeat
									task.wait()
									fireclickdetector(map["Haunted Castle"].Tablet[k].ClickDetector)
								until string.find(tostring(map["Haunted Castle"].Tablet[k].Line.Rotation.Z), str5)
							end
						end
					end
				elseif not pipes then
					if v18:DistanceFromCharacter(Vector3.new(-9576, 6, 6230)) > 10 then
						tweenManager:topos(CFrame.new(-9576, 6, 6230))
					else
						for k, v22 in pairs({
							Part1 = "Really black",
							Part2 = "Really black",
							Part3 = "Dusty Rose",
							Part4 = "Storm blue",
							Part5 = "Really black",
							Part6 = "Parsley green",
							Part7 = "Really black",
							Part8 = "Dusty Rose",
							Part9 = "Really black",
							Part10 = "Storm blue",
						}) do
							pcall(function()
								local v23 = map["Haunted Castle"]["Lab Puzzle"].ColorFloor.Model[k]

								if v23.BrickColor.Name ~= v22 then
									repeat
										task.wait()
										fireclickdetector(v23.ClickDetector)
									until v23.BrickColor.Name == v22
								end
							end)
						end
					end
				end

				return true
			end

			if v18:DistanceFromCharacter(Vector3.new(-8654, 141, 6169)) < 10 then
				tbl6:FireInvoke("gravestoneEvent", 2, true)
			else
				tweenManager:topos(CFrame.new(-8654, 141, 6169))
			end

			return true
		end

		fn28("AutoGetSkullGuitar", fn29, flag3 or flag2)
		local n3 = 0

		fn28("AutoChest", function()
			local v22 = gameData:DetectChest()

			if v22 then
				if v18.Character and v18.Character:FindFirstChild("Humanoid") and v18.Character.Humanoid.Sit == true then
					v18.Character.Humanoid.Sit = false
				end

				tweenManager:topos(v22.CFrame * CFrame.new(0, 3, 2))
				n3 += 1
				task.wait(0.1)
			elseif tbl.AutoHopChest or tbl.HopIfNoChest then
				if n3 >= (tonumber(tbl.ChestHopCount) or 10) or not v22 then
					n3 = 0
					local n4 = tbl and tonumber(tbl.HopDelay) or 10

					if tbl6 and tbl6.SendNotify then
						local min = math.min
						tbl6:SendNotify("Chest Farm", "Target chests reached or no chests found. Hopping in " .. tostring(math.floor(n4)) .. "s...", min(math.floor(n4), 5))
					end

					utilities:ServerHop(n4)
					task.wait(n4 + 5)
				end
			end

			if tbl.StopChest or tbl.StopHopChestIfChalice then
				if utilities:CheckToolName("God's Chalice") or utilities:CheckToolName("Fist of Darkness") or utilities:CheckToolName("Sweet Chalice") then
					tbl.AutoChest = false
					tbl.AutoHopChest = false
				end
			end
		end, true)

		fn28("AutoFactoryRaid", function()
			if utilities:CheckMon("Core") then
				local enemies2 = utilities:GetEnemies("Core")
				if enemies2 then
					return subFunction:Attack(enemies2)
				end
			end
		end, flag2)

		fn28("AutoFarmPirateRaid", function()
			local v22 = nil

			for _, child in pairs(v2.Enemies:GetChildren()) do
				if child.Name ~= "rip_indra True Form" then
					local humanoid2 = child:FindFirstChild("Humanoid")

					if humanoid2 and humanoid2.Health > 0 then
						if child and child.PrimaryPart and (child.PrimaryPart.Position - Vector3.new(-5556, 314, -2988)).Magnitude < 700 then
							v22 = child
						end
					end
				end
			end

			if v22 then
				return subFunction:Attack(v22, true)
			end
		end, flag3)

		fn28("AutoSoulReaper", function()
			local enemies2 = utilities:GetEnemies("Soul Reaper")
			if enemies2 then
				return subFunction:Attack(enemies2)
			end

			if utilities:CheckToolName("Hallow Essence") then
				utilities:EquipTool("Hallow Essence")
				return tweenManager:topos(CFrame.new(-8932.322265625, 146.83154296875, 6062.55078125))
			end
		end, flag3)

		fn28("AutoGreybeard", function()
			if utilities:CheckMon("Greybeard") then
				local enemies2 = utilities:GetEnemies("Greybeard")
				if enemies2 then
					return subFunction:Attack(enemies2)
				end
			end
		end, flag)

		fn28("AutoDarkbeard", function()
			if utilities:CheckMon("Darkbeard") then
				local enemies2 = utilities:GetEnemies("Darkbeard")
				if enemies2 then
					return subFunction:Attack(enemies2)
				end
			end

			if utilities:CheckToolName("Fist of Darkness") then
				utilities:EquipTool("Fist of Darkness")
				return tweenManager:topos(CFrame.new(3777, 14, -3499))
			end
		end, flag2)

		fn28("AutoCursedCaptain", function()
			if utilities:CheckMon("Cursed Captain") then
				local enemies2 = utilities:GetEnemies("Cursed Captain")
				if enemies2 then
					return subFunction:Attack(enemies2)
				end
			end
		end, flag2)

		fn28("AutoRipIndra", function()
			if utilities:CheckMon("rip_indra True Form") then
				local enemies2 = utilities:GetEnemies("rip_indra True Form")
				if enemies2 then
					return subFunction:Attack(enemies2)
				end

				if utilities:CheckToolName("God's Chalice") then
					utilities:EquipTool("God's Chalice")
					return tweenManager:topos(CFrame.new(-5561, 314, -2663))
				end
				return
			end

			return tweenManager:topos(CFrame.new(-5333, 424, -2673))
		end, flag3)

		fn28("AutoFarmObservation", function()
			if not v5:HasTag(v18.Character, "Ken") then
				return nil
			end

			if v18:GetAttribute("KenDodgesLeft") > 1 then
				remotes.CommE:FireServer("Ken", true)
			end

			local visionRadius = v18:FindFirstChild("VisionRadius")
			local attribute2 = v18:GetAttribute("KenMaxDodges") or 8
			local attribute3 = v18:GetAttribute("KenDodgesLeft") or 0

			if visionRadius and not (attribute3 <= 0) then
				local enemies2, cframe

				if flag then
					enemies2 = utilities:GetEnemies({ "Galley Captain" })
					cframe = CFrame.new(5533, 88, 4852)
				elseif flag2 then
					enemies2 = utilities:GetEnemies({ "Lava Pirate" })
					cframe = CFrame.new(-5478, 16, -5247)
				else
					enemies2 = nil
					cframe = nil

					if flag3 then
						enemies2 = utilities:GetEnemies({ "Venomous Assailant" })
						cframe = CFrame.new(4731.2719, 1090.178, 1078.1713)
					end
				end

				if enemies2 and enemies2:FindFirstChild("HumanoidRootPart") then
					if attribute3 >= 1 then
						tweenManager:topos(enemies2.HumanoidRootPart.CFrame * CFrame.new(3, 0, 0), true)
					else
						tweenManager:topos(enemies2.HumanoidRootPart.CFrame * CFrame.new(0, 50, 10), true)

						if attribute3 == 0.5 and tbl.StartObsHop then
							v4.__ServerBrowser:InvokeServer("teleport", v4.__ServerBrowser:InvokeServer("getjob"))
						end
					end

					if attribute3 <= 0.5 then
						remotes.CommE:FireServer("Ken", true)
						tbl6:SendNotify("Observation", "Dodges low! (" .. attribute3 .. "/" .. attribute2 .. ")", 10)
					end
				else
					tweenManager:topos(cframe, true)
				end
			else
				tbl6:SendNotify("Observation", "Max Vision reached!", 10)
			end
		end, true)

		fn28("DummyTraining", function()
			if not VerifyQuest("Training Dummy") and not v18.PlayerGui.Main:FindFirstChild("Quest").Visible then
				return tbl6:FireInvoke("ArenaTrainer")
			end
			local enemies2 = utilities:GetEnemies("Training Dummy")
			if enemies2 then
				return subFunction:Attack(enemies2)
			end
			utilities:MobsNextSpawn("Training Dummy")
		end, flag3)

		fn28("AutoStartRaceV2", function()
			if not data.Race:FindFirstChild("Evolved") then
				local Alchemist = tbl6:FireInvoke("Alchemist", "1")

				if Alchemist == 0 or Alchemist == 2 then
					if v18:DistanceFromCharacter(Vector3.new(-2777, 73, -3570)) <= 4 then
						tbl6:FireInvoke("Alchemist", Alchemist == 0 and "2" or "3")
					else
						tweenManager:topos(CFrame.new(-2777, 73, -3570))
					end
				elseif Alchemist == 1 then
					local tbl17 = { "Flower 1", "Flower 2", "Flower 3" }

					for i, v22 in ipairs(tbl17) do
						if not utilities:CheckToolName(v22) then
							if i == 3 then
								local flower1 = v2:FindFirstChild("Flower1")
								local flower2 = v2:FindFirstChild("Flower2")
								local flag4 = (not flower1 or flower1.Transparency == 1) and (not flower2 or flower2.Transparency == 1)

								if utilities:CheckToolName("Flower 1") and utilities:CheckToolName("Flower 2") or flag4 then
									local enemies2 = utilities:GetEnemies("Swan Pirate")

									if enemies2 then
										subFunction:Attack(enemies2, true)
									else
										utilities:MobsNextSpawn("Swan Pirate")
									end

									return
								end

								continue
							end

							local v23 = v2:FindFirstChild("Flower" .. i)

							if v23 and v23.Transparency ~= 1 then
								tweenManager:topos(v23.CFrame)
								task.wait(0.5)
								return
							end

							local flag4 = false

							for i2 = i + 1, 2 do
								if not utilities:CheckToolName(tbl17[i2]) then
									local v24 = v2:FindFirstChild("Flower" .. i2)
									if v24 and v24.Transparency ~= 1 then
										flag4 = true
										break
									end
								end
							end

							if not flag4 then
								tweenManager:topos(CFrame.new(-382, 73, 290))
								tbl6:SendNotify("Race V1-V2 Quest", "Waiting for night time", 8)
								return
							end
						end
					end
				end
			end
		end, flag2)

		fn28("AutoStartRaceV3", function()
			if not data.Race:FindFirstChild("Evolved") then
				return nil
			end
			local Wenlocktoad = tbl6:FireInvoke("Wenlocktoad", "1")

			if Wenlocktoad == 0 or Wenlocktoad == 2 then
				if v18:DistanceFromCharacter(Vector3.new(-1992, 125, -73)) <= 4 then
					tbl6:FireInvoke("Wenlocktoad", Wenlocktoad == 0 and "2" or "3")
				else
					tweenManager:topos(Vector3.new(-1992, 125, -73))
				end
			elseif Wenlocktoad == 1 then
				if data.Race.Value == "Mink" then
					functions.AutoChest.Call()
				elseif data.Race.Value == "Human" then
					if checkv3boss() then
						local enemies2 = utilities:GetEnemies({ "Diamond", "Orbitus", "Jeremy" })
						if enemies2 then
							return subFunction:Attack(enemies2)
						end
					else
						tweenManager:topos(CFrame.new(-382, 73, 290))
						tbl6:SendNotify("Human V3 Quest", "Diamond, Orbitus, or Jeremy not currently spawned.", 8)
					end
				elseif data.Race.Value == "Ghoul" then
					local huge = math.huge
					local v22 = nil

					for _, child in pairs(v3:GetChildren()) do
						if child.Name ~= v18.Name and not child:GetAttribute("IslandRaiding") and not child:GetAttribute("PvpDisabled") then
							local v23 = v2.Characters:FindFirstChild(child.Name)

							if v23 then
								local humanoidRootPart3 = v23:FindFirstChild("HumanoidRootPart")
								local humanoid2 = v23:FindFirstChildOfClass("Humanoid")

								if humanoidRootPart3 and humanoid2 and humanoid2.Health > 0 then
									local n4 = child.Data.Level.Value - v18.Data.Level.Value

									if n4 < 500 and n4 > -500 then
										if not fn23(v23) then
											local magnitude = (humanoidRootPart3.Position - v18.Character.HumanoidRootPart.Position).Magnitude

											if magnitude < huge then
												huge = magnitude
												v22 = humanoidRootPart3
											end
										end
									end
								end
							end
						end
					end

					if v22 then
						local parent = v22.Parent
						local humanoid2 = parent:FindFirstChildOfClass("Humanoid")

						while true do
							task.wait()
							utilities:AutoHaki()
							utilities:EquipWeapon()
							tweenManager:topos(v22.CFrame * CFrame.new(0, 8, 0) * CFrame.Angles(-0.78539816339744828, 0, 0), true)

							if v22.Parent and humanoid2 and humanoid2.Health > 0 then
								AimbotTargetInstance = parent
								position = v22.Position
								fn14()
								if not (not tbl.AutoStartRaceV3 or not humanoid2 or humanoid2.Health <= 0 or not v22.Parent) then
									continue
								end
							else
								AimbotTargetInstance = nil
								position = nil
								break
							end

							break
						end

						AimbotTargetInstance = nil
						position = nil
					end
				elseif data.Race.Value == "Skypiea" then
					local huge = math.huge
					local v22 = nil

					for _, child in pairs(v3:GetChildren()) do
						if child.Name ~= v18.Name and not child:GetAttribute("IslandRaiding") and not child:GetAttribute("PvpDisabled") and tostring(child.Data.Race.Value) == "Skypiea" then
							local v23 = v2.Characters:FindFirstChild(child.Name)

							if v23 then
								local humanoidRootPart3 = v23:FindFirstChild("HumanoidRootPart")
								local humanoid2 = v23:FindFirstChildOfClass("Humanoid")

								if humanoidRootPart3 and humanoid2 and humanoid2.Health > 0 then
									local n4 = child.Data.Level.Value - v18.Data.Level.Value

									if n4 < 500 and n4 > -500 then
										if not fn23(v23) then
											local magnitude = (humanoidRootPart3.Position - v18.Character.HumanoidRootPart.Position).Magnitude

											if magnitude < huge then
												huge = magnitude
												v22 = humanoidRootPart3
											end
										end
									end
								end
							end
						end
					end

					if v22 then
						local parent = v22.Parent
						local humanoid2 = parent:FindFirstChildOfClass("Humanoid")

						while true do
							task.wait()
							utilities:AutoHaki()
							utilities:EquipWeapon()
							tweenManager:topos(v22.CFrame * CFrame.new(0, 8, 0) * CFrame.Angles(-0.78539816339744828, 0, 0), true)

							if v22.Parent and humanoid2 and humanoid2.Health > 0 then
								AimbotTargetInstance = parent
								position = v22.Position
								fn14()
								if not (not tbl.AutoStartRaceV3 or not humanoid2 or humanoid2.Health <= 0 or not v22.Parent) then
									continue
								end
							else
								AimbotTargetInstance = nil
								position = nil
								break
							end

							break
						end

						AimbotTargetInstance = nil
						position = nil
					end
				else
					tbl6:SendNotify("Supports Rabbit/Human/Sky V3", "wait for me to update all v3, love from flazhy...", 8)
				end
			end
		end, flag2)

		local function fn30()
			if tbl.Autostopraid then
				if fragments.Value >= (tonumber(tbl.FragsCap) or 10000) then
					tbl6._AutoRaidToggle.Update(false)
					return
				end
			end

			if v18.PlayerGui.Main.TopHUDList.RaidTimer.Visible and v18:GetAttribute("IslandRaiding") then
				local tbl17 = {}

				for _, child in ipairs(v2.Enemies:GetChildren()) do
					if child:FindFirstChild("Humanoid") and child:FindFirstChild("HumanoidRootPart") and child.Humanoid.Health > 0 and v18:DistanceFromCharacter(child.HumanoidRootPart.Position) < 500 then
						table.insert(tbl17, child)
					end
				end

				if #tbl17 > 0 then
					local currentRaidIslandIndex = gameData:GetCurrentRaidIslandIndex()

					if tbl.InstantKillLateIslands and currentRaidIslandIndex and (currentRaidIslandIndex == 4 or currentRaidIslandIndex == 5) then
						fn19(tbl17)
						task.wait(0.2)
					else
						local v22 = tbl17[1]

						if v22 then
							subFunction:Attack(v22, true)
						end
					end
				else
					local raidIslands = gameData:GetRaidIslands()

					if raidIslands then
						tweenManager:topos(CFrame.new(raidIslands.Position + Vector3.new(0, 80, 0)), true)
					end
				end
			end

			if utilities:CheckToolName("Special Microchip") and not v18.PlayerGui.Main.TopHUDList.RaidTimer.Visible and not gameData:GetRaidIslands() and not v18:GetAttribute("IslandRaiding") then
				if flag2 then
					tweenManager:topos(CFrame.new(Vector3.new(-6522, 308, -4658)))

					if (humanoidRootPart.Position - Vector3.new(-6522, 308, -4658)).Magnitude <= 5 then
						fireclickdetector(map.CircleIsland.RaidSummon2.Button.Main.ClickDetector)
					end
				elseif flag3 then
					tweenManager:topos(CFrame.new(Vector3.new(-5073, 315, -3153)))

					if (humanoidRootPart.Position - Vector3.new(-5073, 315, -3153)).Magnitude <= 5 then
						fireclickdetector(map["Boat Castle"].RaidSummon2.Button.Main.ClickDetector)
					end
				end
			elseif tbl.SelectRaid and tbl.AutoBuyChip and not utilities:CheckToolName("Special Microchip") then
				if tbl.AutoUnstoreBelowFruit and not utilities:Checkfruit() and not v18:GetAttribute("IslandRaiding") then
					local lowestFruit = utilities:GetLowestFruit()

					if lowestFruit then
						tbl6:FireInvoke("LoadFruit", lowestFruit.StorageKey or lowestFruit.Name)
						task.wait(0.5)
						local v22 = utilities:Checkfruit()

						if v22 and v18.Character and v18.Character:FindFirstChildOfClass("Humanoid") then
							local v23 = v18.Backpack:FindFirstChild(v22)

							if v23 then
								v18.Character.Humanoid:EquipTool(v23)
							end
						end
					end
				elseif not v18:GetAttribute("IslandRaiding") then
					local v22 = utilities:Checkfruit()

					if v22 and v18.Character and v18.Character:FindFirstChildOfClass("Humanoid") then
						local v23 = v18.Backpack:FindFirstChild(v22)

						if v23 then
							v18.Character.Humanoid:EquipTool(v23)
						end
					end

					tbl6:FireInvoke("RaidsNpc", "Select", tbl.SelectRaid)
					task.wait(1)
				else
					task.wait(1)
				end
			end
		end

		fn28("AutoRaidFull", fn30, flag2 or flag3)
		local n4 = 0

		fn28("AutoDungeonFull", function()
			local dungeon = map:FindFirstChild("Dungeon")
			if not dungeon then
				return
			end

			local function fn31()
				local position2 = humanoidRootPart.Position
				local huge = math.huge
				local v22 = nil
				local n5 = 0

				for i = 1, 100 do
					local v23 = dungeon:FindFirstChild(tostring(i))

					if v23 then
						local position3 = v23:GetPivot().Position
						local v24 = math.sqrt((position2.X - position3.X) ^ 2 + (position2.Z - position3.Z) ^ 2)
						local extentsSize = v23:GetExtentsSize()

						if v24 < math.max(extentsSize.X, extentsSize.Z) / 2 + 300 and v24 < huge then
							huge = v24
							v22 = v23
							n5 = i
						end
					end
				end

				return v22, n5
			end

			local function fn32(arg)
				local tbl17 = {}
				if not arg then
					return tbl17
				end
				local extentsSize = arg:GetExtentsSize()
				local n5 = math.max(extentsSize.X, extentsSize.Z) / 2 + 300
				local position2 = arg:GetPivot().Position

				for _, child in ipairs(v2.Enemies:GetChildren()) do
					if child:IsDescendantOf(v2) and child:FindFirstChild("Humanoid") and child.Humanoid.Health > 0 and child:FindFirstChild("HumanoidRootPart") and child.Name ~= "Blank Buddy" and not string.find(string.lower(child.Name), "shadow") then
						local position3 = child.HumanoidRootPart.Position

						if math.sqrt((position2.X - position3.X) ^ 2 + (position2.Z - position3.Z) ^ 2) < n5 then
							table.insert(tbl17, child)
						end
					end
				end

				return tbl17
			end

			local position2, v22 = fn31()
			local v23 = fn32(position2)

			if tbl.AutoDungeonShrine and v22 == n4 then
				local dungeonProps = gameData:GetDungeonProps(position2)

				if dungeonProps then
					local position3 = dungeonProps:GetPivot().Position

					if v18:DistanceFromCharacter(position3) > 10 then
						tweenManager:topos(CFrame.new(position3 + Vector3.new(0, 5, 0)), true)
					else
						fn14()
					end

					return
				end
			end

			if #v23 == 0 then
				local now2 = tick()

				while true do
					task.wait(0.5)
					position2, v22 = fn31()
					v23 = fn32(position2)
					if not (#v23 > 0 or tick() - now2 > 2) then
						continue
					end
					break
				end
			end

			if #v23 > 0 then
				n4 = v22
				local v24 = v23[1]
				local tool = v18.Character:FindFirstChildOfClass("Tool")
				local position3 = v24 and v24:FindFirstChild("HumanoidRootPart") and v24.HumanoidRootPart.Position
				position2 = position2 and position2:GetPivot().Position or position3 or Vector3.zero
				local n5 = v24 and position3 and position3.Y > position2.Y + 100 and 0 or tbl.DoubleAttack and 20 or tool and tool.ToolTip == "Blox Fruit" and tool.Name ~= "Ice-Ice" and tool.Name ~= "Light-Light" and 20 or 30

				if v24 and v24.Parent and v24:FindFirstChild("HumanoidRootPart") then
					tweenManager:topos(CFrame.new(v24.HumanoidRootPart.Position + Vector3.new(0, n5, 0)), true)
					utilities:EquipWeapon()
					utilities:AutoHaki()
					utilities:BringEnemies(v24)
					subFunction:Attack(v24, true)
				end
			elseif v22 <= n4 then
				local dungeonIslands = gameData:GetDungeonIslands()

				if dungeonIslands and v18:DistanceFromCharacter(dungeonIslands.Position) > 20 then
					tweenManager:topos(CFrame.new(dungeonIslands.Position + Vector3.new(0, 10, 0)), true)
					task.wait(1)
				end
			end
		end, true)

		fn28("AutoUnlockDifficulties", function()
			if map:FindFirstChild("Dungeon") then
				return
			end

			pcall(function()
				game.ReplicatedStorage.DungeonShared.DataRemote:InvokeServer("TryUnlockDifficulty", "Simulation", "Hard")
			end)

			pcall(function()
				game.ReplicatedStorage.DungeonShared.DataRemote:InvokeServer("TryUnlockDifficulty", "Simulation", "Challenge")
			end)

			pcall(function()
				net["RF/DungeonNPCNetworkFunction"]:InvokeServer("UnlockDifficulty")
			end)

			pcall(function()
				net["RF/DungeonNPCNetworkFunction"]:InvokeServer("UnlockNext")
			end)

			pcall(function()
				net["RF/DungeonNPCNetworkFunction"]:InvokeServer("Unlock")
			end)

			task.wait(5)
		end, true, true)

		fn28("AutoBuyTrinkets", function()
			pcall(function()
				v4.Remotes.AccessoryInteract:InvokeServer("d")
			end)

			task.wait(1.5)
		end, true, true)

		fn28("AutoFuseTrinkets", function()
			local tbl17 = {}

			local ok, result = pcall(function()
				return Net:RemoteFunction("GetAllItemValues"):InvokeServer()
			end)

			if ok and result then
				for _, v22 in next, result, nil do
					local flag4 = v22.Key == "AccessoryType" and v22.Value == "Trinket"
					local flag5

					if flag4 then
						flag5 = flag4
					else
						flag5 = v22.Key == "Type" and v22.Value == "Trinket"
					end

					if flag5 then
						if v22.NetworkedUID then
							table.insert(tbl17, v22.NetworkedUID)
						end
					end
				end
			end

			if #tbl17 >= 3 then
				pcall(function()
					v4.Remotes.AccessoryInteract:InvokeServer("a", tbl17[1], tbl17[2], tbl17[3])
				end)
			end

			task.wait(2)
		end, true, true)

		fn28("AutoRefineTrinkets", function()
			local tbl17 = {}

			local ok, result = pcall(function()
				return Net:RemoteFunction("GetAllItemValues"):InvokeServer()
			end)

			if ok and result then
				for _, v22 in next, result, nil do
					local flag4 = v22.Key == "AccessoryType" and v22.Value == "Trinket"
					local flag5

					if flag4 then
						flag5 = flag4
					else
						flag5 = v22.Key == "Type" and v22.Value == "Trinket"
					end

					if flag5 then
						if v22.NetworkedUID then
							table.insert(tbl17, v22.NetworkedUID)
						end
					end
				end
			end

			if #tbl17 >= 1 then
				pcall(function()
					v4.Remotes.AccessoryInteract:InvokeServer("c", tbl17[1])
				end)
			end

			task.wait(2)
		end, true, true)

		fn28("AutoScrapTrinkets", function()
			local tbl17 = GetPlayerTrinketUIDs and GetPlayerTrinketUIDs() or {}

			if #tbl17 > 3 then
				local tbl18 = {}

				for i = 4, math.min(#tbl17, 10) do
					table.insert(tbl18, tbl17[i])
				end

				if #tbl18 > 0 then
					pcall(function()
						v4.Remotes.AccessoryInteract:InvokeServer("b", tbl18)
					end)
				end
			end

			task.wait(3)
		end, true, true)

		fn28("AutoOpenColorsTask", function()
			if v18.Character and v18.Character.PrimaryPart then
				for _, v22 in next, {
					{ pos = Vector3.new(-5415, 314, -2212), color = "Pure Red" },
					{ pos = Vector3.new(-4972, 336, -3720), color = "Snow White" },
					{ pos = Vector3.new(-5420, 1089, -2667), color = "Winter Sky" },
				}, nil do
					if v18:DistanceFromCharacter(v22.pos) < 5 then
						v4.Modules.Net["RF/FruitCustomizerRF"]:InvokeServer({ StorageName = v22.color, Type = "AuraSkin", Context = "Equip" })
						break
					end
				end
			end

			if not tbl.AutoFarm and not tbl.AutoFarmBones and not tbl.AutoFarmPrince then
				local pathButton = gameData:GetPathButton()

				if pathButton then
					tweenManager:topos(pathButton.CFrame)
				elseif not tbl.AutoRipIndra then
					tweenManager:topos(CFrame.new(-5119, 315, -2964))
				end
			end
		end, flag3)

		fn28("AutoVolcanicEvent", function()
			local prehistoricIsland = map:FindFirstChild("PrehistoricIsland")
			if not prehistoricIsland then
				return
			end
			local core = prehistoricIsland:FindFirstChild("Core")
			if not core then
				return
			end
			local interiorLava = core:FindFirstChild("InteriorLava")

			if interiorLava then
				local parent = interiorLava.Parent
				interiorLava:Destroy()

				if parent and parent ~= core then
					parent:Destroy()
				end
			end

			local volcanoRocks = core:FindFirstChild("VolcanoRocks")

			if volcanoRocks and prehistoricIsland then
				for _, descendant in ipairs(prehistoricIsland:GetDescendants()) do
					local v22 = string.lower(descendant.Name)

					if v22:find("lava") or v22:find("beam") then
						pcall(function()
							descendant:Destroy()
						end)
					end
				end
			end

			local activationPrompt = core:FindFirstChild("ActivationPrompt")
			local proximityPrompt = activationPrompt and activationPrompt:FindFirstChildOfClass("ProximityPrompt")

			if proximityPrompt and proximityPrompt.Enabled then
				if v18:DistanceFromCharacter(activationPrompt.CFrame.Position) <= 50 then
					fireproximityprompt(activationPrompt.ProximityPrompt, math.huge)
				else
					tweenManager:topos(activationPrompt.CFrame)
				end

				return
			end

			if utilities:CheckMon("Lava Golem") then
				local enemies2 = utilities:GetEnemies("Lava Golem")

				if enemies2 then
					local humanoidRootPart3 = enemies2:FindFirstChild("HumanoidRootPart")
					local humanoid2 = enemies2:FindFirstChildOfClass("Humanoid")

					if humanoidRootPart3 then
						humanoidRootPart3.Velocity = Vector3.zero
						humanoidRootPart3.AssemblyLinearVelocity = Vector3.zero
					end

					if humanoid2 then
						humanoid2.WalkSpeed = 0
						humanoid2.JumpPower = 0
					end

					return subFunction:Attack(enemies2, true)
				end
			end

			if volcanoRocks then
				for _, child in pairs(volcanoRocks:GetChildren()) do
					if child:FindFirstChild("VFXLayer") and child.VFXLayer.At0.Glow.Enabled == true then
						local position2 = child.VFXLayer.CFrame.Position
						local meshesVolcanoislandPlane005 = prehistoricIsland:FindFirstChild("Meshes/volcanoisland_Plane.005", true)
						local unit = meshesVolcanoislandPlane005 and (position2 - meshesVolcanoislandPlane005.Position).Unit
						local n5 = position2 + unit * 30

						if meshesVolcanoislandPlane005 and (n5 - meshesVolcanoislandPlane005.Position).Magnitude < 40 then
							local n6 = math.atan(unit.Z, unit.X) + tick() * 0.5
							n5 = position2 + Vector3.new(math.cos(n6) * 30, 5, math.sin(n6) * 30)
						end

						tweenManager:topos(CFrame.new(n5), true)

						if v18:DistanceFromCharacter(position2) <= 150 then
							if tbl.ShootGunVolcano then
								local selectGunVolcano = tbl.SelectGunVolcano or "Skull Guitar"

								if not v18.Character:FindFirstChild(selectGunVolcano) then
									local skullGuitar = v18.Backpack:FindFirstChild(selectGunVolcano) or v18.Backpack:FindFirstChild("Skull Guitar")

									if skullGuitar and v18.Character:FindFirstChild("Humanoid") then
										v18.Character.Humanoid:EquipTool(skullGuitar)
									else
										tbl6:FireInvoke("LoadItem", selectGunVolcano)
									end

									task.wait(0.2)
								end

								utilities:EquipWeapon("Gun")
								task.wait(0.15)
								customShoot(position2)
								local tool = v18.Character:FindFirstChildOfClass("Tool")

								if tool and tool:FindFirstChild("RemoteEvent") then
									pcall(function()
										tool.RemoteEvent:FireServer("TAP", position2)
									end)
								end
							else
								position = position2
								fn14()
								position = nil
							end
						end

						return
					end
				end
			end

			local prehistoricRelic = core:FindFirstChild("PrehistoricRelic")
			if prehistoricRelic and prehistoricRelic:FindFirstChild("Shield") then
				tweenManager:topos(prehistoricRelic.Shield.CFrame + Vector3.new(0, 3, 0), true)
				return
			end
		end, flag3)

		fn28("AutoWhiteBelt", function()
			if v18:DistanceFromCharacter(Vector3.new(5867, 1208, 870)) <= 5 then
				net["RF/InteractDragonQuest"]:InvokeServer({ NPC = "Dojo Trainer", Command = "ClaimQuest" })
				task.wait(1)
				net["RF/InteractDragonQuest"]:InvokeServer({ NPC = "Dojo Trainer", Command = "RequestQuest" })
				task.wait(1)
			else
				tweenManager:topos(CFrame.new(5867, 1208, 870))
			end

			local enemies2 = utilities:GetEnemies(CheckQuest()[2])
			if enemies2 then
				return subFunction:Attack(enemies2)
			end
			utilities:MobsNextSpawn(CheckQuest()[2])
		end, flag3)

		fn28("AutoPurpleBelt", function()
			if v18:DistanceFromCharacter(Vector3.new(5867, 1208, 870)) <= 5 then
				net["RF/InteractDragonQuest"]:InvokeServer({ NPC = "Dojo Trainer", Command = "ClaimQuest" })
				task.wait(1)
				net["RF/InteractDragonQuest"]:InvokeServer({ NPC = "Dojo Trainer", Command = "RequestQuest" })
				task.wait(1)
			else
				tweenManager:topos(CFrame.new(5867, 1208, 870))
			end

			functions.AutoTaskEliteHunter.Call()
		end, flag3)

		fn28("AutoCollectBones", function()
			if v18:GetAttribute("PrehistoricIslandParticipant") then
				if v2:FindFirstChild("DinoBone") then
					for _, child in pairs(v2:GetChildren()) do
						if child.Name == "DinoBone" then
							tweenManager:topos(child.CFrame)
						end
					end
				end
			end
		end, flag3)

		fn28("AutoCollectEgg", function()
			local prehistoricIsland = map:FindFirstChild("PrehistoricIsland")

			if prehistoricIsland then
				local core = prehistoricIsland:FindFirstChild("Core")
				core = core and core:FindFirstChild("SpawnedDragonEggs")

				if core and #core:GetChildren() > 0 then
					local v22 = next
					local children, v23 = core:GetChildren()

					for _, v24 in v22, children, v23 do
						if v24.Name == "DragonEgg" then
							local molten = v24:FindFirstChild("Molten")

							if molten and molten:FindFirstChild("ProximityPrompt") then
								local proximityPrompt = molten.ProximityPrompt

								if proximityPrompt.Enabled then
									tweenManager:topos(molten.CFrame)
									fireproximityprompt(proximityPrompt)
								end
							end
						end
					end
				end
			end
		end, flag3)

		local n5 = 1
		local now2 = tick()

		fn28("AutoQuestBlaze", function()
			local emberTemplate = v2:FindFirstChild("EmberTemplate")
			if emberTemplate and emberTemplate:FindFirstChild("Part") and emberTemplate.Part.Position.Y > 10 then
				tweenManager:topos(emberTemplate.Part.CFrame * CFrame.new(0, 3, 0), true)
				return
			end

			if not gameData.CurrentQuest or gameData:TaskDone() then
				local v22, v23, v24, v25 = gameData:CheckQuestStatus()
				gameData.CurrentQuest = v22 and { HasQuest = v22, Mobs = v23, Progress = v24, QuestType = v25 } or nil
			end

			if not gameData.CurrentQuest then
				tweenManager:topos(CFrame.new(5864, 1209, 808))
				return
			end

			if gameData.CurrentQuest.QuestType == 1 and (gameData.CurrentQuest.Mobs == "Hydra Enforcer" or gameData.CurrentQuest.Mobs == "Venomous Assailant") then
				local enemies2 = utilities:GetEnemies(gameData.CurrentQuest.Mobs)
				if enemies2 then
					return subFunction:Attack(enemies2, true)
				end
				utilities:MobsNextSpawn(gameData.CurrentQuest.Mobs)
			elseif gameData.CurrentQuest.QuestType == 2 then
				local tbl17 = {
					Vector3.new(5326, 1000.5, 441.52),
					Vector3.new(5344.88, 1000.5, 359.94),
					Vector3.new(5260.73, 1000.5, 345.5),
					Vector3.new(5237.99, 1000.5, 429.64),
				}

				if tick() - now2 >= 2 then
					n5 = n5 % #tbl17 + 1
					now2 = tick()
				end

				local v22 = tbl17[n5]
				local humanoidRootPart3 = v18.Character and v18.Character:FindFirstChild("HumanoidRootPart")
				if not humanoidRootPart3 then
					return
				end
				local magnitude = (humanoidRootPart3.Position - v22).Magnitude
				tweenManager:topos(CFrame.new(v22 + Vector3.new(0, 15, 0)), true)
				if magnitude > 150 then
					return
				end
				local selectGunBlaze = tbl.SelectGunBlaze or "Skull Guitar"
				local flag4 = not v18.Character:FindFirstChild(selectGunBlaze)

				if flag4 then
					flag4 = not (v18.Character:FindFirstChildOfClass("Tool") and v18.Character:FindFirstChildOfClass("Tool").ToolTip == "Gun")
				end

				if flag4 then
					local soulGuitar = v18.Backpack:FindFirstChild(selectGunBlaze) or v18.Backpack:FindFirstChild("Soul Guitar") or v18.Backpack:FindFirstChild("Skull Guitar")

					if soulGuitar and v18.Character:FindFirstChild("Humanoid") then
						v18.Character.Humanoid:EquipTool(soulGuitar)
					else
						tbl6:FireInvoke("LoadItem", selectGunBlaze)
					end

					task.wait(0.05)
				end

				utilities:EquipWeapon("Gun")
				customShoot(v22)

				if not tbl.ShootGunBlaze then
					position = v22
					fn14()
					position = nil
				end
			end
		end, flag3)

		fn28("AutoCollectFireFlowers", function()
			local fireFlowers = v2:FindFirstChild("FireFlowers")

			if fireFlowers then
				local children = fireFlowers:GetChildren()

				for i = 1, #children do
					local v22 = children[i]
					local primaryPart = v22:IsA("Model") and (v22.PrimaryPart or v22:FindFirstChildOfClass("MeshPart"))

					if primaryPart then
						if v18:DistanceFromCharacter(primaryPart.Position) > 3 then
							tweenManager:topos(primaryPart.CFrame)
						else
							fireproximityprompt(v22.ProximityPrompt, math.huge)
							task.wait(0.5)
						end

						return
					end
				end
			end

			local enemies2 = utilities:GetEnemies("Forest Pirate")
			if enemies2 then
				return subFunction:Attack(enemies2, true)
			end
			utilities:MobsNextSpawn("Forest Pirate")
		end, flag3)

		fn28("AutoTrainGear", function()
			if v18.Character:FindFirstChild("RaceEnergy") and v18.Character:FindFirstChild("RaceTransformed") then
				if v18.Character.RaceEnergy.Value >= 1 and not v18.Character.RaceTransformed.Value then
					v18.Backpack.Awakening.RemoteFunction:InvokeServer({ true })
				end
			end

			if data.Race.Value == "Draco" then
				tbl6:FireInvoke("UpgradeRace", "Buy", 2)
			else
				tbl6:FireInvoke("UpgradeRace", "Buy")
			end

			if tbl.TrainMethod == "Bones" then
				local enemies2 = utilities:GetEnemies(tbl6.DataList.BonesList)
				if enemies2 then
					return subFunction:Attack(enemies2, true)
				end
				utilities:MobsNextSpawn("Reborn Skeleton")
			elseif tbl.TrainMethod == "Cakes" then
				local enemies2 = utilities:GetEnemies(tbl6.DataList.CakesList)
				if enemies2 then
					return subFunction:Attack(enemies2, true)
				end
				utilities:MobsNextSpawn("Baking Staff")
			end
		end, flag3)

		fn28("TweenMGear", function()
			local mysticIsland = map:FindFirstChild("MysticIsland")

			if mysticIsland then
				local v22 = next
				local children, v23 = mysticIsland:GetChildren()

				for _, v24 in v22, children, v23 do
					if v24.Name == "Part" and v24:IsA("MeshPart") then
						tweenManager:topos(v24.CFrame)
					end
				end
			end
		end, flag3)

		fn28("AutoGetGhoulRace", function()
			if v18.Data.Race.Value == "Ghoul" then
				return nil
			end

			if utilities:CheckInventory("Material", "Ectoplasm") < 100 then
				local enemies2 = utilities:GetEnemies({ "Ship Deckhand", "Ship Engineer", "Ship Steward", "Ship Officer" })
				if enemies2 then
					return subFunction:Attack(enemies2, true)
				end
				return utilities:MobsNextSpawn("Ship Deckhand")
			end

			if utilities:CheckToolName("Hellfire Torch") then
				if v18:DistanceFromCharacter(Vector3.new(921, 125, 33453)) < 10 then
					tbl6:FireInvoke("Ectoplasm", "BuyCheck", 4)
					task.wait()
					tbl6:FireInvoke("Ectoplasm", "Buy", 4)
				else
					tweenManager:topos(CFrame.new(921, 125, 33453))
				end
			else
				if utilities:CheckMon("Cursed Captain") then
					local enemies2 = utilities:GetEnemies("Cursed Captain")
					if enemies2 then
						return subFunction:Attack(enemies2)
					end
					return utilities:MobsNextSpawn("Cursed Captain")
				end

				joinAPI("CursedCaptain", 5)
			end
		end, flag2)

		fn28("AutoGetCyborgRace", function()
			if data.Race.Value == "Cyborg" and tbl6:FireInvoke("CyborgTrainer", "Check") == 2 then
				return nil
			end
			local flag4 = tbl6:FireInvoke("CyborgTrainer", "Check") == 1
			local flag5

			if flag4 then
				flag5 = flag4
			else
				flag5 = map.CircleIsland and map.CircleIsland:FindFirstChild("RaidSummon") and map.CircleIsland.RaidSummon:FindFirstChild("Button") and map.CircleIsland.RaidSummon.Button:FindFirstChild("Main") and not map.CircleIsland.RaidSummon.Button.Main.CanCollide
			end

			if flag5 then
				if fragments.Value >= 2500 then
					tbl6:FireInvoke("CyborgTrainer", "Buy")
				else
					tbl6:SendNotify("Auto Cyborg Race", "Not enough fragments to buy Cyborg", 10)
				end

				return
			end

			local str5 = "Quantum Onyx Hub/" .. v18.Name .. "CyborgRace.json"

			if isfolder and makefolder and not isfolder("Quantum Onyx Hub") then
				makefolder("Quantum Onyx Hub")
			end

			local v22 = isfile and isfile(str5)
			local result = nil

			if v22 then
				local ok
				ok, result = pcall(readfile, str5)
				ok = ok and result and result ~= ""
				local v23 = nil

				if not ok then
					result = v23
				end
			end

			local function fn31(arg)
				if writefile then
					pcall(writefile, str5, tostring(arg))
				end
			end

			if utilities:CheckToolName("Core Brain") then
				fn31("Unlocked")
				local coreBrain = v18.Backpack:FindFirstChild("Core Brain") or v18.Character and v18.Character:FindFirstChild("Core Brain")

				if coreBrain and coreBrain.Parent == v18.Backpack and v18.Character:FindFirstChildOfClass("Humanoid") then
					v18.Character.Humanoid:EquipTool(coreBrain)
				end

				tweenManager:topos(CFrame.new(Vector3.new(-5544, 229, -5938)))

				if (humanoidRootPart.Position - Vector3.new(-5544, 229, -5938)).Magnitude <= 8 then
					fireclickdetector(map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
					task.wait(0.5)
				end

				return
			end

			if result == nil and not utilities:CheckToolName("Fist of Darkness") then
				tweenManager:topos(CFrame.new(Vector3.new(-5544, 229, -5938)))

				if (humanoidRootPart.Position - Vector3.new(-5544, 229, -5938)).Magnitude <= 8 then
					fireclickdetector(map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
					task.wait(0.5)

					if v18.PlayerGui:FindFirstChild("Notifications") then
						for _, child in ipairs(v18.PlayerGui.Notifications:GetChildren()) do
							if child:IsA("TextLabel") and child.Text and child.Text ~= "" then
								local v23 = string.lower(child.Text)

								if v23:find("core brain") or v23:find("supply a <core brain>") or v23:find("has been processed") then
									fn31("Unlocked")
									break
								elseif v23:find("microchip not found") then
									fn31("Chest")
									break
								end
							end
						end
					end
				end

				return
			end

			if v18.PlayerGui:FindFirstChild("Notifications") then
				for _, child in ipairs(v18.PlayerGui.Notifications:GetChildren()) do
					if child:IsA("TextLabel") and child.Text and child.Text ~= "" then
						local v23 = string.lower(child.Text)

						if v23:find("core brain") or v23:find("supply a <core brain>") or v23:find("has been processed") then
							fn31("Unlocked")
							result = "Unlocked"
						end
					end
				end
			end

			local secretLabDoors = map.CircleIsland and map.CircleIsland:FindFirstChild("SecretLabDoors")

			if not (result == "Unlocked" or secretLabDoors and secretLabDoors:FindFirstChild("colormodel") and secretLabDoors.colormodel.Color.G > secretLabDoors.colormodel.Color.R) then
				if not utilities:CheckToolName("Fist of Darkness") then
					functions.AutoChest.Call()
				else
					local fistOfDarkness = v18.Backpack:FindFirstChild("Fist of Darkness") or v18.Character and v18.Character:FindFirstChild("Fist of Darkness")

					if fistOfDarkness and fistOfDarkness.Parent == v18.Backpack and v18.Character:FindFirstChildOfClass("Humanoid") then
						v18.Character.Humanoid:EquipTool(fistOfDarkness)
					end

					tweenManager:topos(CFrame.new(Vector3.new(-5544, 229, -5938)))

					if (humanoidRootPart.Position - Vector3.new(-5544, 229, -5938)).Magnitude <= 8 then
						fireclickdetector(map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
						fn31("Unlocked")
						task.wait(0.5)
					end
				end
			elseif utilities:CheckMon("Order") then
				local enemies2 = utilities:GetEnemies("Order")
				if enemies2 then
					return subFunction:Attack(enemies2)
				end
				tweenManager:topos(CFrame.new(-6300, 16, -4997))
			elseif utilities:CheckToolName("Microchip") then
				local microchip = v18.Backpack:FindFirstChild("Microchip") or v18.Character and v18.Character:FindFirstChild("Microchip")

				if microchip and microchip.Parent == v18.Backpack and v18.Character:FindFirstChildOfClass("Humanoid") then
					v18.Character.Humanoid:EquipTool(microchip)
				end

				tweenManager:topos(CFrame.new(Vector3.new(-5544, 229, -5938)))

				if (humanoidRootPart.Position - Vector3.new(-5544, 229, -5938)).Magnitude <= 8 then
					fireclickdetector(map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
					task.wait(1)
				end
			elseif fragments.Value >= 1000 then
				tbl6:FireInvoke("BlackbeardReward", "Microchip", "2")
				task.wait(1)
			else
				tbl6:SendNotify("Auto Cyborg Race", "Not enough fragments to buy Microchip", 10)
			end
		end, flag2)

		fn28("AutoLawRaid", function()
			if utilities:CheckMon("Order") then
				local enemies2 = utilities:GetEnemies("Order")

				if enemies2 then
					subFunction:Attack(enemies2)
				else
					tweenManager:topos(CFrame.new(-6300, 16, -4997))
				end

				return
			end

			if not utilities:CheckMon("Order") and not utilities:CheckToolName("Microchip") then
				tbl6:FireInvoke("BlackbeardReward", "Microchip", "2")
			elseif not utilities:CheckMon("Order") and utilities:CheckToolName("Microchip") then
				tweenManager:topos(CFrame.new(Vector3.new(-5544, 229, -5938)))

				if (humanoidRootPart.Position - Vector3.new(-5544, 229, -5938)).Magnitude <= 5 then
					fireclickdetector(map.CircleIsland.RaidSummon.Button.Main.ClickDetector)
				end
			elseif not tbl6:FireInvoke("BlackbeardReward", "Microchip", "1") then
				tbl6:SendNotify("Auto Law Raid", "Not Enough Frags", 8)
			end
		end, flag2)

		fn28("AutoBuyMelee", function()
			local v22 = melees[tbl.SelectMelee]

			if v22 then
				local v23 = workspace:FindFirstChild(v22.npc, true) or game:GetService("ReplicatedStorage").NPCs:FindFirstChild(v22.npc, true)
				local character2 = v18.Character
				character2 = character2 and character2:FindFirstChild("HumanoidRootPart")

				if v23 and character2 then
					local humanoidRootPart3 = v23:FindFirstChild("HumanoidRootPart") or v23.PrimaryPart or v23:FindFirstChildWhichIsA("BasePart")

					if humanoidRootPart3 then
						if (character2.Position - humanoidRootPart3.Position).Magnitude > 10 then
							tweenManager:topos(humanoidRootPart3.CFrame * CFrame.new(0, 0, -5))
							task.wait(0.5)
						elseif typeof(v22.remote[1]) == "table" then
							for k in next, v22.remote, nil do
								tbl6:FireInvoke(unpack(args))
							end
						else
							tbl6:FireInvoke(unpack(v22.remote))
						end
					end
				end
			end
		end, true)

		fn28("Auto_Fishing", function()
			local selectedRod = tbl.SelectedRod
			if not selectedRod then
				return
			end

			if not utilities:CheckToolName(selectedRod) then
				pcall(function()
					net:FindFirstChild("RF/JobsRemoteFunction"):InvokeServer("FishingNPC", "FirstTimeFreeRod")
				end)

				tbl6:FireInvoke("LoadItem", selectedRod, { "Gear" })
			end

			if tbl.AutoCraftBait and tbl.SelectedBait then
				local ok, result = pcall(function()
					return Net:RemoteFunction("GetAllItemValues"):InvokeServer()
				end)

				ok = ok and result
				local flag4 = false

				if ok then
					local tbl17 = {}

					for _, v22 in next, result, nil do
						local str5 = tostring(v22.ItemId) .. "_" .. tostring(v22.NetworkedUID)
						tbl17[str5] = tbl17[str5] or { ItemId = v22.ItemId, Attributes = {} }

						if v22.Value ~= nil then
							tbl17[str5].Attributes[v22.Key] = v22.Value
						end
					end

					for _, v22 in next, tbl17, nil do
						local ok2, result2 = pcall(function()
							return ItemConfig.match(v22.ItemId)
						end)

						ok2 = ok2 and result2 and result2:isOk()
						local str5 = nil

						if ok2 then
							local v23 = result2:unwrap()
							local debugLabel = v23 and v23.Index and v23.Index.DebugLabel
							str5 = nil

							if debugLabel then
								str5 = tostring(v23.Index.DebugLabel)
							end
						end

						local match = str5 and (str5:match("^(.-)%s*%[") or str5)
						local attributes = v22.Attributes
						local flag5 = match == tbl.SelectedBait and attributes.IsOwned == true

						if flag5 then
							flag5 = (attributes.Quantity or 0) > 0
						end

						if flag5 then
							tbl6:FireInvoke("LoadItem", match, { "Usables" })
							task.wait(0.5)
							flag4 = true
							break
						end
					end
				end

				if not flag4 then
					if net["RF/Craft"] and net["RF/Craft"]:InvokeServer("Check", tbl.SelectedBait) then
						net["RF/Craft"]:InvokeServer("Craft", tbl.SelectedBait, 1, {})
						task.wait(1.5)
						tbl6:FireInvoke("LoadItem", tbl.SelectedBait, { "Usables" })
						task.wait(0.5)
					end
				end
			end

			utilities:EquipTool(selectedRod)
			local character2 = v18.Character or character
			local humanoidRootPart3 = character2 and character2:FindFirstChild("HumanoidRootPart")
			if not humanoidRootPart3 then
				return
			end
			local v22 = GetWaterHeightAtLocation(humanoidRootPart3.Position)
			local Config = require(v4.FishReplicated.FishingClient.Config)
			local maxLaunchDistance = Config and Config.Rod and Config.Rod.MaxLaunchDistance or 150
			local lookVector = humanoidRootPart3.CFrame.LookVector
			local v23, v24 = v2:FindPartOnRayWithIgnoreList(Ray.new(character2:FindFirstChild("Head") and character2.Head.Position or humanoidRootPart3.Position + Vector3.new(0, 2, 0), lookVector * maxLaunchDistance * 0.99751243781094523), { character2, v2.Characters, v2.Enemies })
			local v25, v26 = v2:FindPartOnRayWithIgnoreList(Ray.new((v24 or humanoidRootPart3.Position + lookVector * 40) + Vector3.new(0, 3, 0), Vector3.new(0, -500, 0)), { character2, v2.Characters, v2.Enemies })
			tbl.LastCastLocation = Vector3.new(v24 and v24.X or (humanoidRootPart3.Position + lookVector * 40).X, math.max(v26 and v26.Y or v22, v22), v24 and v24.Z or (humanoidRootPart3.Position + lookVector * 40).Z)
			local v27 = character2:FindFirstChild(selectedRod)
			if not v27 then
				return
			end
			local attribute2 = v27:GetAttribute("ServerState")
			local attribute3 = v27:GetAttribute("State")
			local fishingReeling = v18.PlayerGui:FindFirstChild("Fishing_Reeling")
			local flag4 = attribute2 == "Biting" or attribute3 == "Biting"

			if fishingReeling and fishingReeling.Enabled then
				local minigame = fishingReeling:FindFirstChild("Minigame")
				minigame = minigame and minigame:FindFirstChild("Container")
				local reelZone = minigame and minigame:FindFirstChild("ReelZone")
				local fish = minigame and minigame:FindFirstChild("Fish")
				minigame = minigame and minigame:FindFirstChild("Treasure")
				fish = tbl.AutoGetChest and minigame and minigame.Visible and minigame or fish

				if reelZone and fish and fish.Visible then
					local n6 = fish.Position.X.Scale + fish.Size.X.Scale * 0.5 - reelZone.Position.X.Scale + reelZone.Size.X.Scale * 0.5

					if n6 > 0.03 then
						v8:SendMouseButtonEvent(0, 0, 0, true, game, 1)
					elseif n6 < -0.03 then
						v8:SendMouseButtonEvent(0, 0, 0, false, game, 1)
					else
						v8:SendMouseButtonEvent(0, 0, 0, true, game, 1)
						task.wait(0.02)
						v8:SendMouseButtonEvent(0, 0, 0, false, game, 1)
					end
				else
					v8:SendMouseButtonEvent(0, 0, 0, true, game, 1)
					task.wait(0.05)
					v8:SendMouseButtonEvent(0, 0, 0, false, game, 1)
				end

				local fishingRequest = v4:FindFirstChild("FishReplicated") and v4.FishReplicated:FindFirstChild("FishingRequest")

				if fishingRequest then
					if tbl.AutoGetChest then
						pcall(function()
							fishingRequest:InvokeServer("Catch", 1, 1)
						end)
					else
						pcall(function()
							fishingRequest:InvokeServer("Catch", 1)
						end)
					end
				end
			elseif flag4 then
				v8:SendMouseButtonEvent(0, 0, 0, true, game, 1)
				task.wait(0.08)
				v8:SendMouseButtonEvent(0, 0, 0, false, game, 1)
				task.wait(0.15)
			elseif attribute3 == "ReeledIn" or attribute2 == "ReeledIn" or not attribute2 or attribute2 == "Waiting" then
				v8:SendMouseButtonEvent(0, 0, 0, true, game, 1)
				local now3 = tick()

				while true do
					task.wait(0.015)
					local fishingCastMeter = v18.Character and v18.Character:FindFirstChild("Fishing_Cast Meter") or v2:FindFirstChild("Fishing_Cast Meter")
					local bar = fishingCastMeter and fishingCastMeter:FindFirstChild("CastMeter") and fishingCastMeter.CastMeter:FindFirstChild("Bar")
					local frame = bar and bar:FindFirstChild("Frame")

					if not (frame and frame.Size.Y.Scale >= 0.95) then
						if not (tick() - now3 >= 1.2) then
							continue
						end
					end

					break
				end

				v8:SendMouseButtonEvent(0, 0, 0, false, game, 1)
				task.wait(0.3)
			end
		end, true)

		local n6 = 0

		fn28("AutoSlap", function()
			local fishSlapMinigame = v18.PlayerGui:FindFirstChild("FishSlapMinigame")

			if fishSlapMinigame and fishSlapMinigame.Enabled then
				local bar = fishSlapMinigame:FindFirstChild("Bar")
				local greenZone = bar and bar:FindFirstChild("GreenZone")
				bar = bar and bar:FindFirstChild("Tick")
				local slapButton = fishSlapMinigame:FindFirstChild("SlapButton")

				if greenZone and bar and slapButton and tick() - n6 >= 0.1 then
					local n7 = bar.AbsolutePosition.Y + bar.AbsoluteSize.Y * 0.5
					local n8 = greenZone.AbsoluteSize.Y * 0.45

					if math.abs(n7 - greenZone.AbsolutePosition.Y + greenZone.AbsoluteSize.Y * 0.5) <= n8 then
						n6 = tick()

						if firesignal then
							firesignal(slapButton.Activated)
						end
					end
				end
			end
		end, true)

		fn28("AutoMasterySwords", function()
			local ok, result = pcall(function()
				return Net:RemoteFunction("GetAllItemValues"):InvokeServer()
			end)

			if not ok or not result then
				return
			end
			local tbl17 = {}

			for _, v22 in next, result, nil do
				local str5 = tostring(v22.ItemId) .. "_" .. tostring(v22.NetworkedUID)
				tbl17[str5] = tbl17[str5] or { ItemId = v22.ItemId, Attributes = {} }

				if v22.Value ~= nil then
					tbl17[str5].Attributes[v22.Key] = v22.Value
				end
			end

			local tbl18 = {}

			for _, v22 in next, tbl17, nil do
				local attributes = v22.Attributes

				if attributes.IsOwned == true and attributes.Mastery ~= nil then
					local ok2, result2 = pcall(function()
						return ItemConfig.match(v22.ItemId)
					end)

					if ok2 and result2 and result2:isOk() then
						local str5 = tostring(result2:unwrap().Index.DebugLabel)
						local match = str5:match("^(.-)%s*%[") or str5
						local v23 = swordData[match]

						if v23 then
							table.insert(tbl18, { Name = match, Mastery = attributes.Mastery, Order = v23.Order })
						end
					end
				end
			end

			table.sort(tbl18, function(arg, arg2)
				if arg.Order == arg2.Order then
					return arg.Mastery < arg2.Mastery
				end
				return arg.Order < arg2.Order
			end)

			for _, v22 in next, tbl18, nil do
				if utilities:CheckToolName(v22.Name) then
					if v22.Mastery < tbl.SelectSwordMastery then
						return
					end
				end
			end

			for _, v22 in next, tbl18, nil do
				if v22.Mastery < tbl.SelectSwordMastery then
					if not utilities:CheckToolName(v22.Name) then
						tbl6:FireInvoke("LoadItem", v22.Name)
						task.wait(0.5)
					end

					return
				end
			end
		end, true, true)

		local n7 = 0
		local n8 = 1
		local n9 = 0
		local tbl17 = {}
		local cframe = CFrame.new(-4602, 16, -2881)
		local cframe2 = CFrame.new(-6126, 16, -2250)
		local cframe3 = CFrame.new(3911, 7, -2582)
		local cframe4 = CFrame.new
		tbl17[1] = cframe
		tbl17[2] = cframe2
		tbl17[3] = cframe3

		do
			local values = table.pack(cframe4(-426, 11, 5301))
			table.move(values, 1, values.n, 4, tbl17)
		end

		fn28("AutoCDKQuest", function()
			local v22 = tbl6:CDKProgress()

			if v22 == "Start Yama" then
				if not utilities:CheckToolName("Yama") then
					tbl6:FireInvoke("LoadItem", "Yama")
				end

				local cursed = map:FindFirstChild("Turtle") and map.Turtle:FindFirstChild("Cursed")
				local pedestal2 = cursed and cursed:FindFirstChild("Pedestal2")

				if pedestal2 then
					if v18:DistanceFromCharacter(pedestal2.Position) <= 12 then
						if pedestal2:FindFirstChild("ProximityPrompt") and pedestal2.ProximityPrompt.Enabled then
							fireproximityprompt(pedestal2.ProximityPrompt, math.huge)
						end

						tbl6:FireInvoke("CDKQuest", "StartTrial", "Evil")
						task.wait(0.5)
					else
						tweenManager:topos(pedestal2.CFrame)
					end
				else
					tbl6:FireInvoke("CDKQuest", "StartTrial", "Evil")
					tweenManager:topos(CFrame.new(-12391.56, 600.24, -6500.53))
				end
			elseif v22 == "Pain Quest" then
				if not utilities:CheckToolName("Yama") then
					tbl6:FireInvoke("LoadItem", "Yama")
				end

				if tick() - n7 > 10 then
					n7 = tick()
					tbl6:FireInvoke("CDKQuest", "StartTrial", "Evil")
				end

				local enemies2 = utilities:GetEnemies("Forest Pirate") or utilities:GetEnemies("Jungle Pirate") or utilities:GetEnemies("Pirate Millionaire")

				if enemies2 and enemies2:FindFirstChild("HumanoidRootPart") then
					tweenManager:topos(enemies2.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
				else
					tweenManager:topos(CFrame.new(-13234, 520, -6800))
				end
			elseif v22 == "Haze Quest" then
				if not utilities:CheckToolName("Yama") then
					tbl6:FireInvoke("LoadItem", "Yama")
				end

				local questHaze = v18:FindFirstChild("QuestHaze")

				if not questHaze then
					tbl6:FireInvoke("CDKQuest", "StartTrial", "Evil")
					local now3 = tick()

					while true do
						task.wait(0.3)
						questHaze = v18:FindFirstChild("QuestHaze")
						if not (questHaze or tick() - now3 > 4 or not tbl.AutoGetCDK) then
							continue
						end
						break
					end
				end

				if questHaze then
					local v23 = gameData:HazeMobs()

					if v23 then
						subFunction:Attack(v23, true)
					else
						local v24 = gameData:HazePosition()

						if v24 then
							tweenManager:topos(CFrame.new(v24 + Vector3.new(0, 20, 0)))
						else
							tweenManager:topos(CFrame.new(-12391.56, 600.24, -6500.53))
						end
					end
				end
			elseif v22 == "Hell Quest" then
				if not utilities:CheckToolName("Yama") then
					tbl6:FireInvoke("LoadItem", "Yama")
				end

				if tick() - n7 > 10 then
					n7 = tick()
					tbl6:FireInvoke("CDKQuest", "StartTrial", "Evil")
				end

				local hellDimension = v2._WorldOrigin.Locations:FindFirstChild("Hell Dimension")
				local hellDimension2 = map:FindFirstChild("HellDimension")

				if hellDimension and v18:DistanceFromCharacter(hellDimension.Position) <= 1000 or hellDimension2 and hellDimension2:FindFirstChild("Exit") and v18:DistanceFromCharacter(hellDimension2.Exit.Position) <= 1000 then
					if hellDimension2 and hellDimension2:FindFirstChild("Exit") and hellDimension2.Exit.BrickColor == BrickColor.new("Olivine") then
						if v18:DistanceFromCharacter(hellDimension2.Exit.Position) <= 25 then
							pcall(function()
								firetouchinterest(humanoidRootPart, hellDimension2.Exit, 0)
								firetouchinterest(humanoidRootPart, hellDimension2.Exit, 1)
							end)
						end

						tweenManager:topos(hellDimension2.Exit.CFrame)
						return
					end

					local nearest = gameData:GetNearest(150)

					if nearest then
						tweenManager:topos(nearest.HumanoidRootPart.CFrame * Vector3.new(0, 30, 0), true)
						utilities:AutoHaki()
						utilities:EquipWeapon()
					elseif hellDimension2 then
						for _, child in ipairs(hellDimension2:GetChildren()) do
							if child.Name:find("Torch") and child:IsA("MeshPart") then
								local proximityPrompt = child:FindFirstChildOfClass("ProximityPrompt")

								if proximityPrompt and proximityPrompt.Enabled then
									if v18:DistanceFromCharacter(child.Position) > 15 then
										tweenManager:topos(child.CFrame, true)
										task.wait(0.2)
									end

									fireproximityprompt(proximityPrompt, math.huge)
									task.wait(0.1)
									tweenManager:topos(child.CFrame * CFrame.new(0, 30, 0), true)
									task.wait(0.3)
									break
								end
							end
						end
					end
				elseif utilities:CheckMon("Soul Reaper") then
					local enemies2 = utilities:GetEnemies("Soul Reaper")

					if enemies2 and enemies2:FindFirstChild("HumanoidRootPart") then
						tweenManager:topos(enemies2.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3))
					end
				else
					local Bones, v23, v24, v25 = tbl6:FireInvoke("Bones", "Check")

					if v25 ~= nil and v25 ~= "00:00" then
					end

					if v24 and v24 > 0 and Bones and Bones >= 50 then
						if utilities:CheckToolName("Hallow Essence") then
							utilities:EquipTool("Hallow Essence")
							tweenManager:topos(CFrame.new(-8932, 142, 6063))
						elseif v18:DistanceFromCharacter(Vector3.new(-8934, 142, 6036)) <= 50 then
							tbl6:FireInvoke("Bones", "Buy", 1, 1)
						else
							tweenManager:topos(CFrame.new(-8934, 142, 6036))
						end
					elseif utilities:CheckToolName("Hallow Essence") then
						utilities:EquipTool("Hallow Essence")
						tweenManager:topos(CFrame.new(-8932, 142, 6063))
					else
						joinAPI("SoulReaper", 2)
					end
				end
			elseif v22 == "Burn Yama Scroll" then
				local cursed = map:FindFirstChild("Turtle") and map.Turtle:FindFirstChild("Cursed")
				cursed = cursed and cursed:FindFirstChild("Pedestal2")

				if cursed then
					if v18:DistanceFromCharacter(cursed.Position) <= 12 then
						if cursed:FindFirstChild("ProximityPrompt") and cursed.ProximityPrompt.Enabled then
							fireproximityprompt(cursed.ProximityPrompt, math.huge)
							v4.DialogueController._Close:Fire()
						end

						tbl6:FireInvoke("CDKQuest", "StartTrial", "Evil")
						task.wait(0.5)
					else
						tweenManager:topos(cursed.CFrame)
					end
				else
					tweenManager:topos(CFrame.new(-12391.56, 600.24, -6500.53))
				end
			elseif v22 == "Start Tushita" then
				if not utilities:CheckToolName("Tushita") then
					tbl6:FireInvoke("LoadItem", "Tushita")
				end

				local cursed = map:FindFirstChild("Turtle") and map.Turtle:FindFirstChild("Cursed")
				local pedestal1 = cursed and cursed:FindFirstChild("Pedestal1")

				if pedestal1 then
					if v18:DistanceFromCharacter(pedestal1.Position) <= 12 then
						if pedestal1:FindFirstChild("ProximityPrompt") and pedestal1.ProximityPrompt.Enabled then
							fireproximityprompt(pedestal1.ProximityPrompt, math.huge)
						end

						tbl6:FireInvoke("CDKQuest", "StartTrial", "Good")
						task.wait(0.5)
					else
						tweenManager:topos(pedestal1.CFrame)
					end
				else
					tbl6:FireInvoke("CDKQuest", "StartTrial", "Good")
					tweenManager:topos(CFrame.new(-12391.07, 600.24, -6599.23))
				end
			elseif v22 == "Boat Quest" then
				if not utilities:CheckToolName("Tushita") then
					tbl6:FireInvoke("LoadItem", "Tushita")
				end

				if tick() - n7 > 10 then
					n7 = tick()
					tbl6:FireInvoke("CDKQuest", "StartTrial", "Good")
				end

				local v23 = tbl17[n8] or tbl17[1]

				if v18:DistanceFromCharacter(v23.Position) > 15 then
					tweenManager:topos(v23)
					local luxuryBoatDealer = v2.NPCs:FindFirstChild("Luxury Boat Dealer")

					if luxuryBoatDealer and v18:DistanceFromCharacter(luxuryBoatDealer:GetPivot().Position) <= 25 then
						pcall(function()
							tbl6:FireInvoke("CDKQuest", "BoatQuest", luxuryBoatDealer, "Check")
							tbl6:FireInvoke("CDKQuest", "BoatQuest", luxuryBoatDealer)
							tbl6:FireInvoke("CDKQuest", "BoatQuest", luxuryBoatDealer, "Pardon me...")
							v4.DialogueController._Close:Fire()
						end)
					end
				else
					local luxuryBoatDealer = v2.NPCs:FindFirstChild("Luxury Boat Dealer")

					if luxuryBoatDealer then
						pcall(function()
							tbl6:FireInvoke("CDKQuest", "BoatQuest", luxuryBoatDealer, "Check")
							tbl6:FireInvoke("CDKQuest", "BoatQuest", luxuryBoatDealer)
							tbl6:FireInvoke("CDKQuest", "BoatQuest", luxuryBoatDealer, "Pardon me...")
							v4.DialogueController._Close:Fire()
						end)
					end

					task.wait(1.5)
					n8 = n8 % #tbl17 + 1
				end
			elseif v22 == "Raid Quest" then
				if not utilities:CheckToolName("Tushita") then
					tbl6:FireInvoke("LoadItem", "Tushita")
				end

				if tick() - n7 > 10 then
					n7 = tick()
					tbl6:FireInvoke("CDKQuest", "StartTrial", "Good")
				end

				local v23 = gameData:DetectPirateRaid()

				if v23 then
					n9 = tick()
					subFunction:Attack(v23, true)
				else
					tweenManager:topos(CFrame.new(-5542, 330, -2971))

					if n9 == 0 then
						n9 = tick()
					end

					if tick() - n9 > 35 then
						joinAPI("pirate", 2)
						n9 = tick()
					end
				end
			elseif v22 == "Heavenly Quest" then
				if not utilities:CheckToolName("Tushita") then
					tbl6:FireInvoke("LoadItem", "Tushita")
				end

				if tick() - n7 > 10 then
					n7 = tick()
					tbl6:FireInvoke("CDKQuest", "StartTrial", "Good")
				end

				local heavenlyDimension = worldOrigin.Locations:FindFirstChild("Heavenly Dimension")
				local heavenlyDimension2 = map:FindFirstChild("HeavenlyDimension")

				if heavenlyDimension and v18:DistanceFromCharacter(heavenlyDimension.Position) <= 1000 or heavenlyDimension2 and heavenlyDimension2:FindFirstChild("Exit") and v18:DistanceFromCharacter(heavenlyDimension2.Exit.Position) <= 1000 then
					if heavenlyDimension2 and heavenlyDimension2:FindFirstChild("Exit") and heavenlyDimension2.Exit.BrickColor == BrickColor.new("Cloudy grey") then
						if v18:DistanceFromCharacter(heavenlyDimension2.Exit.Position) <= 25 then
							pcall(function()
								firetouchinterest(humanoidRootPart, heavenlyDimension2.Exit, 0)
								firetouchinterest(humanoidRootPart, heavenlyDimension2.Exit, 1)
							end)
						end

						tweenManager:topos(heavenlyDimension2.Exit.CFrame)
						return
					end

					local nearest = gameData:GetNearest(150)

					if nearest then
						tweenManager:topos(nearest.HumanoidRootPart.CFrame * Vector3.new(0, 30, 0), true)
						utilities:AutoHaki()
						utilities:EquipWeapon()
					elseif heavenlyDimension2 then
						for _, child in ipairs(heavenlyDimension2:GetChildren()) do
							if child.Name:find("Torch") and child:IsA("MeshPart") then
								local proximityPrompt = child:FindFirstChildOfClass("ProximityPrompt")

								if proximityPrompt and proximityPrompt.Enabled then
									if v18:DistanceFromCharacter(child.Position) > 15 then
										tweenManager:topos(child.CFrame, true)
										task.wait(0.2)
									end

									fireproximityprompt(proximityPrompt, math.huge)
									task.wait(0.1)
									tweenManager:topos(child.CFrame * CFrame.new(0, 30, 0), true)
									task.wait(0.3)
									break
								end
							end
						end
					end
				elseif utilities:CheckMon("Cake Queen") then
					local enemies2 = utilities:GetEnemies("Cake Queen")

					if enemies2 then
						subFunction:Attack(enemies2, true)
					end
				else
					utilities:MobsNextSpawn("Cake Queen")
				end
			elseif v22 == "Burn Tushita Scroll" then
				local cursed = map:FindFirstChild("Turtle") and map.Turtle:FindFirstChild("Cursed")
				cursed = cursed and cursed:FindFirstChild("Pedestal1")

				if cursed then
					if v18:DistanceFromCharacter(cursed.Position) <= 12 then
						if cursed:FindFirstChild("ProximityPrompt") and cursed.ProximityPrompt.Enabled then
							fireproximityprompt(cursed.ProximityPrompt, math.huge)
						end

						tbl6:FireInvoke("CDKQuest", "StartTrial", "Good")
						task.wait(0.5)
					else
						tweenManager:topos(cursed.CFrame)
					end
				else
					tweenManager:topos(CFrame.new(-12391.07, 600.24, -6599.23))
				end
			elseif v22 == "Alucard Boss" then
				local cursed = map:FindFirstChild("Turtle") and map.Turtle:FindFirstChild("Cursed")

				if not cursed then
					tweenManager:topos(CFrame.new(-12389, 601, -6548))
				elseif cursed:FindFirstChild("PlacedGem") and cursed.PlacedGem.Transparency == 0 then
					if not utilities:CheckMon("Cursed Skeleton Boss") then
						tweenManager:topos(CFrame.new(-12341.67, 603.35, -6550.61))
					else
						local enemies2 = utilities:GetEnemies("Cursed Skeleton Boss")

						if enemies2 then
							subFunction:Attack(enemies2, true)
						end
					end
				else
					local pedestal3 = cursed:FindFirstChild("Pedestal3")

					if pedestal3 and pedestal3:FindFirstChild("ProximityPrompt") then
						if v18:DistanceFromCharacter(pedestal3.Position) <= 12 then
							fireproximityprompt(pedestal3.ProximityPrompt, math.huge)
							v4.DialogueController._Close:Fire()
						else
							tweenManager:topos(pedestal3.CFrame)
						end
					else
						tbl6:FireInvoke("CDKQuest", "Alucard")
						tweenManager:topos(CFrame.new(-12356.77, 600.24, -6551.03))
					end
				end
			end
		end, flag3)

		local cframe5 = CFrame.new(-11892, 931, -8761)

		fn28("GetRainbowHaki", function()
			for _, v22 in ipairs({ "Stone", "Hydra Leader", "Kilo Admiral", "Captain Elephant", "Beautiful Pirate" }) do
				if VerifyQuest(v22) then
					local enemies2 = utilities:GetEnemies(v22)
					if enemies2 then
						return subFunction:Attack(enemies2)
					end
					utilities:MobsNextSpawn(v22)
					return
				end
			end

			if v18:DistanceFromCharacter(cframe5.Position) <= 10 then
				tbl6:FireInvoke("HornedMan", "Bet")
			else
				tweenManager:topos(cframe5)
			end
		end, flag3)

		fn28("CompleteCitizenQuest", function()
			local CitizenQuestProgress = tbl6:FireInvoke("CitizenQuestProgress")

			if CitizenQuestProgress then
				local killedBandits = CitizenQuestProgress.KilledBandits
				local killedBoss = CitizenQuestProgress.KilledBoss
				if CitizenQuestProgress.FoundTreasure then
					return nil
				end

				if killedBoss then
					tweenManager:topos(CFrame.new(-12512, 340, -9872))
					return true
				end

				if not killedBandits then
					if VerifyQuest("Forest Pirate") and VerifyQuest("50") then
						local enemies2 = utilities:GetEnemies("Forest Pirate")
						if enemies2 then
							return subFunction:Attack(enemies2, true)
						end
						tweenManager:topos(CFrame.new(-13497, 391, -7909))
					elseif v18:DistanceFromCharacter(Vector3.new(-12445, 332, -7676)) <= 8 then
						tbl6:FireInvoke("StartQuest", "CitizenQuest", 1)
					else
						tweenManager:topos(CFrame.new(-12445, 332, -7676))
					end
				else
					local enemies2 = utilities:GetEnemies("Captain Elephant")

					if VerifyQuest("Captain Elephant") then
						if enemies2 then
							return subFunction:Attack(enemies2)
						end
						tweenManager:topos(CFrame.new(-13382, 367, -8539))
					elseif v18:DistanceFromCharacter(Vector3.new(-12445, 332, -7676)) <= 8 then
						tbl6:FireInvoke("CitizenQuestProgress", "Citizen")
					else
						tweenManager:topos(CFrame.new(-12445, 332, -7676))
					end
				end
			end
		end, flag3)

		fn28("AutoFullyPullLever", function()
			local RaceV4Progress = tbl6:FireInvoke("RaceV4Progress", "Check")

			if RaceV4Progress == 1 then
				tbl6:FireInvoke("RaceV4Progress", "Begin")
			else
				if RaceV4Progress == 2 then
					if utilities:GetDistance(CFrame.new(28610, 14897, 106)) > 500 then
						tbl6:FireInvoke("requestEntrance", Vector3.new(28283, 14897, 105))
						tweenManager:topos(CFrame.new(28610, 14897, 106))
						return
					end

					if utilities:GetDistance(CFrame.new(28610, 14897, 107)) < 20 then
						wait(1)
						tbl6:FireInvoke("RaceV4Progress", "TeleportBack")
						wait(0.5)
						tweenManager:topos(CFrame.new(2956, 2282, -7216))
						tbl6:FireInvoke("RaceV4Progress", "Teleport")
					end

					return
				end

				if RaceV4Progress == 3 then
					tbl6:FireInvoke("RaceV4Progress", "Continue")
				elseif map:FindFirstChild("MysticIsland") and not tbl6:FireInvoke("CheckTempleDoor") then
					if v7.ClockTime > 16 or v7.ClockTime < 5 then
						local cframe6 = CFrame.new(map.MysticIsland.Center.Position.X, 500, map.MysticIsland.Center.Position.Z)
						tweenManager:topos(cframe6, true)
						local flag4 = false

						for _, child in pairs(map.MysticIsland:GetChildren()) do
							if child.Name == "Part" and child:IsA("MeshPart") and child.Transparency == 0 then
								flag4 = child
							end
						end

						if not flag4 then
							if utilities:GetDistance(cframe6) < 200 then
								v2.CurrentCamera.CFrame = CFrame.lookAt(v2.CurrentCamera.CFrame.p, v2.CurrentCamera.CFrame.p + v7:GetMoonDirection() * 100)
								wait(0.5)
								v4.Remotes.CommE:FireServer("ActivateAbility")
							end
						else
							tweenManager:topos(flag4.CFrame)
						end
					end
				elseif tbl6:FireInvoke("CheckTempleDoor") then
					if utilities:GetDistance(CFrame.new(28575, 14937, 72)) > 10 then
						tweenManager:topos(CFrame.new(28575, 14937, 72))
					else
						fireproximityprompt(map["Temple of Time"].Lever.Prompt.ProximityPrompt, math.huge)
					end
				end
			end
		end, flag3)

		fn28("AutoKenV2", function()
			if not tbl6:FireInvoke("CitizenQuestProgress").FoundTreasure then
				functions.CompleteCitizenQuest.Call()
			end

			if not utilities:CheckToolName("Fruit Bowl") then
				if not utilities:CheckToolName("Apple") then
					for _, child in pairs(v2:GetChildren()) do
						if child.Name == "Apple" then
							tweenManager:topos(CFrame.new(child.Handle.Position))
							task.wait()
						end
					end
				elseif not utilities:CheckToolName("Banana") then
					for _, child in pairs(v2:GetChildren()) do
						if child.Name == "Banana" then
							tweenManager:topos(CFrame.new(child.Handle.Position))
							task.wait()
						end
					end
				elseif not utilities:CheckToolName("Pineapple") then
					for _, child in pairs(v2:GetChildren()) do
						if child.Name == "Pineapple" then
							tweenManager:topos(CFrame.new(child.Handle.Position))
						end
					end
				end

				if utilities:CheckToolName("Banana") and utilities:CheckToolName("Apple") and utilities:CheckToolName("Pineapple") then
					tweenManager:topos(CFrame.new(-12445, 332, -7673))
					tbl6:FireInvoke("CitizenQuestProgress", "Citizen")
				end
			end

			if utilities:CheckToolName("Fruit Bowl") then
				tweenManager:topos(CFrame.new(-10920, 624, -10267))
				task.wait(0.5)
				tbl6:FireInvoke("KenTalk2", "Start")
				task.wait(0.1)
				tbl6:FireInvoke("KenTalk2", "Buy")
			end
		end, flag3)

		fn28("AutoDeathStep", function()
			if utilities:CheckToolName("Death Step") then
				return
			end
			local v22 = utilities:CheckToolName("Black Leg")

			if not v22 or v22.Level.Value < 400 then
				tbl.SelectMelee = "Black Leg"
				functions.AutoBuyMelee.Call()

				if v22 and v22.Level.Value < 400 then
					local enemies2 = utilities:GetEnemies({ "Arctic Warrior", "Snow Lurker" })
					if enemies2 then
						return subFunction:Attack(enemies2)
					end
					utilities:MobsNextSpawn("Arctic Warrior")
				end

				return
			end

			tbl.SelectMelee = "Death Step"
			functions.AutoBuyMelee.Call()

			if v2.Map.IceCastle.Hall.LibraryDoor.PhoeyuDoor.Transparency == 0 then
				if utilities:CheckToolName("Library Key") then
					tweenManager:topos(CFrame.new(6371, 297, -6841))
					task.wait(0.3)
					tbl6:FireInvoke("BuyDeathStep")
				else
					local enemies2 = utilities:GetEnemies("Awakened Ice Admiral")
					if enemies2 then
						return subFunction:Attack(enemies2)
					end
					tweenManager:topos(CFrame.new(5669, 29, -6483))
				end
			end
		end, flag2)

		fn28("AutoSharkmanKarate", function()
			if utilities:CheckToolName("Sharkman Karate") then
				return
			end
			local v22 = utilities:CheckToolName("Fishman Karate")

			if not v22 or v22.Level.Value < 400 then
				tbl.SelectMelee = "Fishman Karate"
				functions.AutoBuyMelee.Call()

				if v22 and v22.Level.Value < 400 then
					local enemies2 = utilities:GetEnemies("Water Fighter")
					if enemies2 then
						return subFunction:Attack(enemies2)
					end
					utilities:MobsNextSpawn("Water Fighter")
				end

				return
			end

			local BuySharkmanKarate = tbl6:FireInvoke("BuySharkmanKarate")

			if type(BuySharkmanKarate) == "string" and BuySharkmanKarate:find("keys") then
				if utilities:CheckToolName("Water Key") then
					tweenManager:topos(CFrame.new(-2605, 239, -10315))
					task.wait(0.3)
					tbl6:FireInvoke("BuySharkmanKarate")
				else
					local enemies2 = utilities:GetEnemies("Tide Keeper")
					if enemies2 then
						return subFunction:Attack(enemies2)
					end
					tweenManager:topos(CFrame.new(-3054, 237, -10145))
				end
			else
				tbl.SelectMelee = "Sharkman Karate"
				functions.AutoBuyMelee.Call()
			end
		end, flag2)

		fn28("AutoElectricClaw", function()
			if utilities:CheckToolName("Electric Claw") then
				return
			end
			local Electro = utilities:CheckToolName("Electro")

			if not Electro or Electro.Level.Value < 400 then
				tbl.SelectMelee = "Electro"
				functions.AutoBuyMelee.Call()

				if Electro and Electro.Level.Value < 400 then
					local enemies2 = utilities:GetEnemies("Fishman Raider")
					if enemies2 then
						return subFunction:Attack(enemies2)
					end
					utilities:MobsNextSpawn("Fishman Raider")
				end

				return
			end

			if tbl6:FireInvoke("BuyElectricClaw", "Start") == nil then
				tweenManager:topos(CFrame.new(-12548, 337, -7481))
				task.wait(0.3)
			else
				tbl.SelectMelee = "Electric Claw"
				functions.AutoBuyMelee.Call()
			end
		end, flag3)

		fn28("AutoDragonTalon", function()
			if utilities:CheckToolName("Dragon Talon") then
				return
			end
			local v22 = utilities:CheckToolName("Dragon Claw")

			if not v22 or v22.Level.Value < 400 then
				tbl.SelectMelee = "Dragon Claw"
				functions.AutoBuyMelee.Call()

				if v22 and v22.Level.Value < 400 then
					local enemies2 = utilities:GetEnemies("Reborn Skeleton")
					if enemies2 then
						return subFunction:Attack(enemies2, true)
					end
					utilities:MobsNextSpawn("Reborn Skeleton")
				end

				return
			end

			if not utilities:CheckToolName("Fire Essence") then
				tbl6:FireInvoke("Bones", "Buy", 1, 1)
				task.wait(0.1)
			else
				tbl.SelectMelee = "Dragon Talon"
				functions.AutoBuyMelee.Call()
			end
		end, flag3)

		fn28("AutoSharkAnchor", function()
			if enemies:FindFirstChild("Terrorshark") then
				for _, child in pairs(enemies:GetChildren()) do
					if child.Name == "Terrorshark" then
						if child:FindFirstChild("Humanoid") and child:FindFirstChild("HumanoidRootPart") and child.Humanoid.Health > 0 then
							while true do
								task.wait()
								local tool = v18.Character and v18.Character:FindFirstChildOfClass("Tool")
								local n10 = tool and tool.ToolTip == "Blox Fruit" and tool.Name ~= "Ice-Ice" and tool.Name ~= "Light-Light" and 16 or 40
								task.wait()
								utilities:AutoHaki()
								utilities:EquipWeapon()
								local cframe6

								if child.HumanoidRootPart.CFrame.Y > -3 then
									cframe6 = CFrame.new(0, 250, 0)
								elseif gameData:TerrorDodge() then
									cframe6 = CFrame.new(0, 150, 30)
								else
									cframe6 = CFrame.new(0, n10, 0)
								end

								tweenManager:topos(child.HumanoidRootPart.CFrame * cframe6, true)
								subFunction:Attack(child)
								if not (not tbl.AutoSharkAnchor or not child.Parent or child.Humanoid.Health <= 0) then
									continue
								end
								break
							end
						end
					end
				end
			else
				local v22 = GetSelectedBoat()
				local character2 = v18.Character
				character2 = character2 and character2:FindFirstChildOfClass("Humanoid")

				if not v22 then
					tweenManager:StopBoatTween()

					if utilities:GetDistance(CFrame.new(-16927.451, 9.086, 433.864)) <= 12 then
						BuyBoatSafe(tbl.BoatSelected)
					else
						tweenManager:topos(CFrame.new(-16927.451, 9.086, 433.864))
					end
				elseif not character2.Sit then
					tweenManager:StopBoatTween()
					local vehicleSeat = v22:FindFirstChildWhichIsA("VehicleSeat", true) or v22:FindFirstChild("VehicleSeat", true) or v22:FindFirstChildWhichIsA("Seat", true)

					if vehicleSeat and vehicleSeat:IsA("BasePart") then
						tweenManager:topos(vehicleSeat.CFrame * CFrame.new(0, 1.5, 0))
						task.wait(0.3)
					end
				else
					tweenManager:toposboat(CFrame.new(-10000000, 31, 37016.25))
				end
			end
		end, flag3)

		fn28("Tweenfruit", function()
			local huge = math.huge
			local v22 = nil

			for _, child in ipairs(v2:GetChildren()) do
				if child:IsA("Model") and child.Name:find("Fruit") then
					local handle = child:FindFirstChild("Handle") or child:FindFirstChildWhichIsA("BasePart")

					if handle then
						local magnitude = humanoidRootPart and (handle.Position - humanoidRootPart.Position).Magnitude or 0

						if magnitude < huge then
							huge = magnitude
							v22 = handle
						end
					end
				end
			end

			if v22 then
				tweenManager:topos(v22.CFrame)
			elseif tbl.HopIfNoFruit then
				utilities:ServerHop()
			end
		end, true)

		local now3 = nil

		fn28("AutoBerrySafe", function()
			local v22 = nil
			local v23 = nil
			local huge = math.huge
			local v24 = nil

			for _, v25 in ipairs(v5:GetTagged("BerryBush")) do
				local parent = v25.Parent

				if parent and parent:IsDescendantOf(v2) then
					local attribute2 = parent:GetAttribute("CFrame") or parent:IsA("Model") and parent:GetPivot()

					for k, v26 in pairs(v25:GetAttributes()) do
						if type(v26) == "string" and #v26 > 0 and k:sub(1, 12) == "_BerryCFrame" then
							local attribute3 = parent:GetAttribute(k)
							local v27 = attribute2 and attribute3 and attribute2:ToWorldSpace(attribute3)

							if v27 then
								local magnitude = humanoidRootPart and (v27.Position - humanoidRootPart.Position).Magnitude or 0

								if magnitude < huge then
									v22 = parent
									v23 = k
									huge = magnitude
									v24 = v27
								end
							end
						end
					end
				end
			end

			if v22 and v23 and v24 then
				now3 = nil
				tweenManager:topos(v24)

				if humanoidRootPart and (v24.Position - humanoidRootPart.Position).Magnitude <= 60 then
					task.spawn(function()
						local rfClaimBerry = net:FindFirstChild("RF/ClaimBerry")

						if rfClaimBerry then
							rfClaimBerry:InvokeServer(v22.Name, v23)
						end
					end)
				end
			elseif tbl.HopIfNoBerries then
				if not now3 then
					now3 = tick()
				elseif tick() - now3 >= 5 then
					local n10 = tbl and tonumber(tbl.HopDelay) or 10

					if tbl6 and tbl6.SendNotify then
						local min = math.min
						tbl6:SendNotify("Berry Farm", "No Berries found in server. Hopping in " .. tostring(math.floor(n10)) .. "s...", min(math.floor(n10), 5))
					end

					utilities:ServerHop(n10)
					task.wait(n10 + 5)
				end
			else
				now3 = nil
			end
		end, true)

		fn28("AutoKillLeviathan", function()
			for _, child in ipairs(seaBeasts:GetChildren()) do
				if child.Name == "Leviathan Segment" and child:FindFirstChild("HumanoidRootPart") then
					tweenManager:topos(child.HumanoidRootPart.CFrame * CFrame.new(0, 21, 0), true)
					utilities:AutoHaki()

					if (v18.Character.HumanoidRootPart.Position - child.HumanoidRootPart.Position).Magnitude < 150 then
						humanoidRootPart2 = child.HumanoidRootPart
						fn14()
						humanoidRootPart2 = nil
					end

					return
				end
			end

			for _, child in ipairs(seaBeasts:GetChildren()) do
				if child.Name == "Leviathan" and child:FindFirstChild("Head") then
					tweenManager:topos(CFrame.new(child.Head.Position.X, 60, child.Head.Position.Z), true)
					utilities:AutoHaki()

					if (v18.Character.HumanoidRootPart.Position - child.Head.Position).Magnitude < 150 then
						humanoidRootPart2 = child.Head
						fn14()
						humanoidRootPart2 = nil
					end

					return
				end
			end
		end, flag3)

		local function fn31()
			local seaEventTargets = gameData:GetSeaEventTargets() or {}
			local flag4 = tbl.AutoFarmSeaEvents and not (tbl.AutoFindLeviatan and tbl.AutoIgnoreSeaEventsLeviathan) and #seaEventTargets > 0
			local v22 = nil
			local str5 = nil

			if flag4 then
				local flag5 = table.find(seaEventTargets, "SeaBeast") ~= nil or table.find(seaEventTargets, "Sea Beast") ~= nil
				v22 = nil
				str5 = nil

				if flag5 then
					v22 = nil
					str5 = nil

					for _, child in ipairs(seaBeasts:GetChildren()) do
						if tbl6:IsReady(child) then
							local humanoidRootPart3 = child:FindFirstChild("HumanoidRootPart") or child:FindFirstChildWhichIsA("BasePart")

							if humanoidRootPart3 and v18:DistanceFromCharacter(humanoidRootPart3.Position) <= 1500 then
								str5 = "SeaBeast"
								v22 = child
								break
							else
								v22 = nil
								str5 = nil
							end
						else
							v22 = nil
							str5 = nil
						end
					end
				end

				if not v22 then
					for _, child in ipairs(enemies:GetChildren()) do
						if tbl6:IsReady(child) then
							for _, seaEventTarget in ipairs(seaEventTargets) do
								if seaEventTarget ~= "SeaBeast" and (string.find(child.Name, seaEventTarget) or seaEventTarget == "FishBoat" and child.Name:find("FishBoat")) then
									local humanoidRootPart3 = child:FindFirstChild("HumanoidRootPart") or child:FindFirstChild("Engine") or child:FindFirstChildWhichIsA("BasePart")

									if humanoidRootPart3 and v18:DistanceFromCharacter(humanoidRootPart3.Position) <= 1500 then
										v22 = child
										str5 = seaEventTarget
										break
									end
								end
							end

							if not v22 then
								continue
							end
						else
							continue
						end

						break
					end
				end
			end

			if v22 then
				tweenManager:StopBoatTween()
				local v23 = GetSelectedBoat()

				if tbl.ProtectBoat and v23 then
					fn21(v23, 450)
				end

				if humanoid and humanoid.Sit then
					humanoid.Sit = false
					task.wait(0.05)
				end

				utilities:AutoHaki()

				if str5 == "SeaBeast" then
					if tbl.UseDragonSforSeabeasts then
						utilities:EquipWeapon("Gun")
					else
						utilities:EquipWeapon()
					end

					local humanoidRootPart3 = v22:FindFirstChild("HumanoidRootPart") or v22:FindFirstChildWhichIsA("BasePart")

					if humanoidRootPart3 then
						local waterBasePlane = workspace.Map:FindFirstChild("WaterBase-Plane")
						waterBasePlane = waterBasePlane and waterBasePlane.Position.Y or 0
						local dodgefSeabeast = tbl.DodgefSeabeast and gameData:DodgeSeabeast()
						local n10 = dodgefSeabeast and 400 or 250
						dodgefSeabeast = dodgefSeabeast and 20 or 2

						if (Vector3.new(0, humanoidRootPart3.Position.Y, 0) - Vector3.new(0, waterBasePlane, 0)).Magnitude <= 175 then
							tweenManager:topos(humanoidRootPart3.CFrame * CFrame.new(0, n10, dodgefSeabeast), true)
						else
							tweenManager:topos(CFrame.new(humanoidRootPart3.Position.X, waterBasePlane + n10, humanoidRootPart3.Position.Z), true)
						end

						if tbl.UseDragonSforSeabeasts then
							shootGun()
						else
							fn14()
						end
					end
				elseif str5 == "PirateBrigade" or str5 == "Pirate Grand Brigade" or str5 == "Ghost Ship" or str5 == "FishBoat" or v22:FindFirstChild("Engine") then
					local health = v22:FindFirstChild("Health")
					local humanoid2 = v22:FindFirstChildOfClass("Humanoid") or v22:FindFirstChild("Humanoid")

					if health then
						local flag5 = health:IsA("ValueBase") and health.Value <= 0

						if flag5 then
							health = flag5
						else
							health = type(health.Value) == "number" and health.Value <= 0
						end
					end

					local flag5

					if health then
						flag5 = health
					elseif humanoid2 then
						local flag6 = humanoid2:IsA("Humanoid") and humanoid2.Health <= 0

						if flag6 then
							flag5 = flag6
						else
							flag5 = humanoid2:IsA("ValueBase") and humanoid2.Value <= 0
						end
					else
						flag5 = humanoid2
					end

					local flag6 = flag5 or v22:GetAttribute("Dead") == true or v22:GetAttribute("Sunk") == true
					local engine = v22:FindFirstChild("Engine") or v22.PrimaryPart or v22:FindFirstChildWhichIsA("BasePart")

					if engine and engine.Position.Y < -15 then
						flag6 = true
					end

					if not flag6 and engine then
						if tbl.UseDragonSforSeabeasts then
							utilities:EquipWeapon("Gun")
							shootGun()
						else
							utilities:EquipWeapon()
						end

						tweenManager:topos(engine.CFrame * CFrame.new(0, 25, 0), true)
						position = engine.Position
						fn14()
						position = nil
					end
				else
					local humanoidRootPart3 = v22:FindFirstChild("HumanoidRootPart") or v22.PrimaryPart

					if humanoidRootPart3 then
						if str5 == "Terror Shark" or str5 == "Terrorshark" or v22.Name:find("Terror") then
							task.wait()
							utilities:AutoHaki()
							utilities:EquipWeapon()
							local cframe6

							if humanoidRootPart3.CFrame.Y > -3 then
								cframe6 = CFrame.new(0, 250, 0)
							elseif gameData:TerrorDodge() then
								cframe6 = CFrame.new(0, 150, 30)
							else
								cframe6 = CFrame.new(0, 40, 0)
							end

							tweenManager:topos(humanoidRootPart3.CFrame * cframe6, true)
							subFunction:Attack(v22)
						else
							utilities:EquipWeapon()
							tweenManager:topos(humanoidRootPart3.CFrame * CFrame.new(0, 20, 0), true)
							subFunction:Attack(v22)
						end
					end
				end
			else
				local v23 = GetSelectedBoat()

				if v23 then
					fn22(v23)
				end

				subFunction:AutoBoatSail()
				task.wait(0.4)
			end
		end

		fn28("AutoSail", fn31, flag2 or flag3)

		fn28("AutoFindMirageIsland", function()
			if map:FindFirstChild("MysticIsland") or worldOrigin.Locations:FindFirstChild("Mirage Island") then
				tweenManager:StopBoatTween()
			else
				subFunction:AutoBoatSail(CFrame.new(-10000000, 31, 37016.25))
			end
		end, flag3)

		fn28("AutoFindKitsuneIsland", function()
			if map:FindFirstChild("KitsuneIsland") or worldOrigin.Locations:FindFirstChild("Kitsune Island") then
				tweenManager:StopBoatTween()

				if humanoid.Sit then
					humanoid.Sit = false
				end
			else
				subFunction:AutoBoatSail(CFrame.new(-10000000, 31, 37016.25))
			end
		end, flag3)

		fn28("AutoFindPrehistoricIsland", function()
			if map:FindFirstChild("PrehistoricIsland") or worldOrigin.Locations:FindFirstChild("Prehistoric Island") then
				tweenManager:StopBoatTween()

				if humanoid.Sit then
					humanoid.Sit = false
				end

				tbl6._FindPrehistoricIsland.Update(false)
			else
				subFunction:AutoBoatSail(CFrame.new(-10000000, 31, 37016.25))
			end
		end, flag3)

		fn28("CollectAzure", function()
			local emberTemplate = v2:FindFirstChild("EmberTemplate")

			if emberTemplate and emberTemplate:FindFirstChild("Part") then
				tweenManager:topos(emberTemplate.Part.CFrame)
			end
		end, flag3)

		fn28("AutoFinishTrial", function()
			if tbl and tbl.AutoCompleteDracoTrial then
				return
			end
			local value = data.Race.Value
			if value == "Draco" or not tbl12[value] then
				return
			end

			if v18.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
				if value == "Mink" and map:FindFirstChild("MinkTrial") then
					local ceiling = map.MinkTrial.Ceiling

					if (ceiling.Position - v18.Character.HumanoidRootPart.Position).Magnitude <= 500 then
						tweenManager:topos(ceiling.CFrame * CFrame.new(0, -5, 0))
					end
				elseif value == "Human" and map:FindFirstChild("HumanTrial") then
					if (v18.Character.HumanoidRootPart.Position - map.HumanTrial.BossSpawn.Position).Magnitude <= 250 then
						for _, child in ipairs(enemies:GetChildren()) do
							if child:FindFirstChild("HumanoidRootPart") and child.Humanoid.Health > 0 then
								if (child.HumanoidRootPart.Position - map.HumanTrial.BossSpawn.Position).Magnitude <= 200 then
									subFunction:Attack(child)
									break
								end
							end
						end
					end
				elseif value == "Ghoul" and map:FindFirstChild("GhoulTrial") then
					if (v18.Character.HumanoidRootPart.Position - map.GhoulTrial.BossSpawn.Position).Magnitude <= 250 then
						for _, child in ipairs(enemies:GetChildren()) do
							if child:FindFirstChild("HumanoidRootPart") and child.Humanoid.Health > 0 then
								if (child.HumanoidRootPart.Position - map.GhoulTrial.BossSpawn.Position).Magnitude <= 200 then
									subFunction:Attack(child, true)
									break
								end
							end
						end
					end
				elseif value == "Cyborg" and map:FindFirstChild("CyborgTrial") then
					if (v18.Character.HumanoidRootPart.Position - map.CyborgTrial.Floor.Position).Magnitude <= 250 then
						tweenManager:topos(map.CyborgTrial.Floor.CFrame * CFrame.new(0, 180, 0), true)
					end
				elseif value == "Skypiea" and map:FindFirstChild("SkyTrial") then
					local finishPart = map.SkyTrial.Model.FinishPart

					if (finishPart.Position - v18.Character.HumanoidRootPart.Position).Magnitude <= 1000 then
						tweenManager:topos(finishPart.CFrame, true)
					end
				elseif value == "Fishman" and map:FindFirstChild("FishmanTrial") then
					if (v18.Character.HumanoidRootPart.Position - map.FishmanTrial:GetPivot().Position).Magnitude < 1000 then
						local trialOfWater = worldOrigin.Locations:FindFirstChild("Trial of Water")

						if trialOfWater then
							local v22 = next
							local children, v23 = v2.SeaBeasts:GetChildren()

							for _, v24 in v22, children, v23 do
								if string.find(v24.Name, "SeaBeast") and v24:FindFirstChild("HumanoidRootPart") then
									if (v24.HumanoidRootPart.Position - trialOfWater.Position).Magnitude <= 1500 then
										if v24.Health.Value > 0 then
											utilities:AutoHaki()
											utilities:EquipWeapon()
											local dodgefSeabeast = tbl.DodgefSeabeast and gameData:DodgeSeabeast()
											local n10 = 150
											local n11 = 5

											if dodgefSeabeast then
												n11 = math.random(-30, 30)
												n10 = 400
											end

											tweenManager:topos(v24.HumanoidRootPart.CFrame * CFrame.new(0, n10, n11), true)
											position = v24.HumanoidRootPart.CFrame.Position
											fn14()
											position = nil
											break
										end
									end
								end
							end
						end
					end
				end
			elseif tbl12[value] then
				tweenManager:topos(tbl12[value], true)
			end
		end, flag3)

		fn28("AutoKillPlayerinTrial", function()
			if v18.PlayerGui.Main.TopHUDList.RaidTimer.Visible then
				for _, child in pairs(workspace.Characters:GetChildren()) do
					if child.Name ~= v18.Name and child:FindFirstChild("HumanoidRootPart") and child:FindFirstChild("Humanoid") and child.Humanoid.Health > 0 then
						if (child.HumanoidRootPart.Position - v18.Character.HumanoidRootPart.Position).Magnitude < 300 then
							tweenManager:topos(child.HumanoidRootPart.CFrame * CFrame.new(0, 20, 10), true)
							utilities:EquipWeapon()
							utilities:AutoHaki()
							break
						end
					end
				end
			end
		end, flag3)

		fn28("AutoChooseGear", function()
			local ok, result = pcall(function()
				return tbl6:FireInvoke("TempleClock", "Check")
			end)

			if ok and result and result.HadPoint == true or not result then
				local str5 = result and result.RaceDetails and result.RaceDetails.B == 2 and "Omega" or "Alpha"

				for _, v22 in ipairs({
					{},
					{ "Gear1" },
					{ "Gear2", "Omega" },
					{ "Gear2", "Alpha" },
					{ "Gear2", true },
					{ "Gear2", false },
					{ "Gear3", "Alpha" },
					{ "Gear3", "Omega" },
					{ "Gear3", true },
					{ "Gear3", false },
					{ "Gear4", str5 },
					{ "Gear4", true },
					{ "Gear4", false },
					{ "Gear5", "Default" },
					{ "Gear5", true },
					{ "Gear5", false },
				}) do
					pcall(function()
						tbl6:FireInvoke("TempleClock", "SpendPoint", table.unpack(v22))
					end)
				end
			end
		end, flag3)

		fn28("AutoFindLeviatan", function()
			local v22 = GetSelectedBoat()

			if not v22 then
				tweenManager:StopBoatTween()

				if utilities:GetDistance(CFrame.new(-16927.451, 9.086, 433.864)) <= 12 then
					BuyBoatSafe("Beast Hunter")
				else
					tweenManager:topos(CFrame.new(-16927.451, 9.086, 433.864))
				end
			elseif not tbl.AutoIgnoreSeaEventsLeviathan and tbl.AutoFarmSeaEvents and not humanoid.Sit then
				local seaEventTargets = gameData:GetSeaEventTargets() or {}
				local flag4 = false

				for _, v23 in next, seaEventTargets, nil do
					local flag5 = v23 == "SeaBeast" and seaBeasts or enemies
					local v24 = next
					local children, v25 = flag5:GetChildren()

					for _, v26 in v24, children, v25 do
						if v26 and v26.Parent and string.find(v26.Name, v23) then
							local humanoidRootPart3 = v26:FindFirstChild("HumanoidRootPart") or v26:FindFirstChildWhichIsA("BasePart")
							if humanoidRootPart3 and v18:DistanceFromCharacter(humanoidRootPart3.Position) <= 1500 then
								flag4 = true
								break
							end
						end
					end

					if not flag4 then
						continue
					end
					break
				end

				if flag4 then
					return
				end
			elseif not humanoid.Sit then
				tweenManager:StopBoatTween()
				local vehicleSeat = v22:FindFirstChildWhichIsA("VehicleSeat", true) or v22:FindFirstChild("VehicleSeat", true) or v22:FindFirstChildWhichIsA("Seat", true)

				if vehicleSeat and vehicleSeat:IsA("BasePart") then
					tweenManager:topos(vehicleSeat.CFrame * CFrame.new(0, 1.5, 0))
					task.wait(0.3)
				end
			elseif map:FindFirstChild("LeviathanGate") or worldOrigin.Locations:FindFirstChild("Frozen Dimension") then
				tweenManager:StopBoatTween()

				if humanoid.Sit then
					humanoid.Sit = false
				end

				tbl6._FindLeviathan.Update(false)
			else
				tweenManager:toposboat(CFrame.new(-10000000, 30.0003, -1244.8584), true)
			end
		end, flag3)

		fn28("AutoSailbacktoTiki", function()
			local v22 = GetSelectedBoat()
			local humanoid2 = character and character:FindFirstChildOfClass("Humanoid")

			if v22 and not humanoid2.Sit then
				tweenManager:StopBoatTween()
				local vehicleSeat = v22:FindFirstChildWhichIsA("VehicleSeat", true) or v22:FindFirstChild("VehicleSeat", true) or v22:FindFirstChildWhichIsA("Seat", true)

				if vehicleSeat and vehicleSeat:IsA("BasePart") then
					tweenManager:topos(vehicleSeat.CFrame * CFrame.new(0, 1.5, 0))
					task.wait(0.3)
				end
			else
				tweenManager:toposboat(CFrame.new(-16892, 37, 384))
			end
		end, flag3)

		fn28("AutoCompleteDracoTrial", function()
			local topHUDList = v18.PlayerGui:FindFirstChild("Main") and v18.PlayerGui.Main:FindFirstChild("TopHUDList")
			topHUDList = topHUDList and topHUDList:FindFirstChild("RaidTimer")

			if topHUDList and topHUDList.Visible then
				local dracoTrial = map:FindFirstChild("DracoTrial") or v2:FindFirstChild("DracoTrial", true)
				if not dracoTrial then
					return
				end

				for i = state.CurrentDracoStage, 6 do
					local v22 = dracoTrial:FindFirstChild(state.DracoSequence[i], true)
					local proximityPrompt = v22 and (v22:FindFirstChildOfClass("ProximityPrompt") or v22:FindFirstChildWhichIsA("ProximityPrompt", true))

					if proximityPrompt and proximityPrompt.Enabled then
						state.CurrentDracoStage = i
						local parent = proximityPrompt.Parent:IsA("BasePart") and proximityPrompt.Parent or v22:IsA("BasePart") and v22 or v22.PrimaryPart

						if parent then
							tweenManager:topos(parent.CFrame, true)

							if humanoidRootPart and (parent.Position - humanoidRootPart.Position).Magnitude <= 20 then
								fireproximityprompt(proximityPrompt, math.huge)
								task.wait(0.3)

								if not proximityPrompt.Enabled then
									state.CurrentDracoStage = i + 1
								end
							end
						end

						return
					end
				end

				local trialDoor = dracoTrial:FindFirstChild("TrialDoor", true)
				local doorTouch

				if trialDoor then
					doorTouch = trialDoor:FindFirstChild("DoorTouch", true) or trialDoor:FindFirstChildWhichIsA("BasePart", true)
				else
					doorTouch = trialDoor
				end

				if doorTouch then
					tweenManager:topos(doorTouch.CFrame, true)
				end
			else
				state.CurrentDracoStage = 1

				pcall(function()
					remotes.DracoTrial:InvokeServer()
				end)
			end
		end, flag3)

		fn28("AutoTrialDracoTP", function()
			local trialTeleport = map.PrehistoricIsland:FindFirstChild("TrialTeleport")
			if trialTeleport and trialTeleport:IsA("Part") and (humanoidRootPart.Position - trialTeleport.Position).Magnitude <= 10 then
				tbl6._AutoTrialDracoToggle.Update(false)
				return
			end

			if trialTeleport and trialTeleport:IsA("Part") then
				tweenManager:topos(CFrame.new(trialTeleport:GetPivot().Position + Vector3.zero), true)
			end
		end, flag3)

		fn28("AutoTTK", function()
			state.ActiveSword = nil

			for _, v22 in ipairs(state.SwordList) do
				local Moveset = utilities:CheckInventory("Moveset", v22)
				if Moveset ~= nil and Moveset > 0 and Moveset < 300 then
					state.ActiveSword = v22
					break
				end
			end

			if state.ActiveSword then
				if not v18.Character:FindFirstChild(state.ActiveSword) then
					tbl6:FireInvoke("LoadItem", state.ActiveSword)
				end

				utilities:EquipWeapon("Sword")
				local enemies2 = utilities:GetEnemies({ "Water Fighter", "Sea Soldier" })
				if enemies2 then
					return subFunction:Attack(enemies2, true)
				end
				return utilities:MobsNextSpawn("Water Fighter")
			end

			local Moveset = utilities:CheckInventory("Moveset", "Shizu")
			local Moveset2 = utilities:CheckInventory("Moveset", "Saishi")
			local Moveset3 = utilities:CheckInventory("Moveset", "Oroshi")

			if Moveset and Moveset >= 300 and Moveset2 and Moveset2 >= 300 and Moveset3 and Moveset3 >= 300 then
				tbl6:FireInvoke("MysteriousMan", "2")
			elseif tbl6:FireInvoke("LegendarySwordDealer", "1") then
				print("Buy")
				tbl6:FireInvoke("LegendarySwordDealer", "2")
			else
				print("Hop")
				joinAPI("legendarysword", 2)
			end
		end, flag2)
	end

	tbl6.CoreSetup = function(arg)
		if arg.SetupData then
			arg:SetupData()
		end
	end

	tbl6.CombatHooks = function(arg)
		if arg.LoadFunctions then
			arg:LoadFunctions()
		end
	end

	tbl6.RuntimeServices = function(arg)
		if arg.LoadLoops then
			arg:LoadLoops()
		end
	end

	local function fn27(arg, ...)
		local now = tick()
		local v22 = tbl6[arg]

		if v22 then
			v22(tbl6, ...)
		end

		print(string.format("[Quantum Onyx] %s initialized in %.4fs", arg, tick() - now))
	end

	fn27("CoreSetup")
	fn27("CombatHooks")
	fn27("RuntimeServices")
	task.spawn(fn27, "LoadLibrary")

	task.spawn(function()
		task.wait(1.5)
		tbl6:SendNotify("Quantum Fully Loaded", "Quantum  Craked By DevAurora Code.", 8)
		task.wait(1)
		tbl6:SendNotify("Quantum (INFO)", "DevAurora Code -  https://discord.gg/9dAFZsxKPc", 8)

		pcall(function()
			loadstring(game:HttpGet("https://raw.githubusercontent.com/AteneaNyx/DevAuroraCode/refs/heads/main/WeeboDevAurora.lua"))()
		end)
	end)

while true do
	task.wait()
	warn("stop skidding - flazhy")
end

return
