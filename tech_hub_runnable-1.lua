-- Kamui Tech Hub (Standalone Runnable Export — extracted from tech_hub_deobf.lua)

local function fn_shared_2(arg, arg2)
	local kamuiImageCache = _G.KAMUI_ImageCache
	local image = "rbxassetid://" .. arg2
	if kamuiImageCache[arg2] then
		arg.Image = kamuiImageCache[arg2]
		return
	end
	arg.Image = image

	task.spawn(function()
		local ok, result = pcall(function()
			return game:GetObjects(image)
		end)

		local texture = image

		if ok then
			texture = image

			if type(result) == "table" then
				texture = image

				if result[1] then
					local v = result[1]
					texture = image

					if v:IsA("Decal") then
						texture = image

						if v.Texture ~= "" then
							texture = v.Texture
						end
					end

					pcall(function()
						v:Destroy()
					end)
				end
			end
		end

		kamuiImageCache[arg2] = texture
		if arg.Parent then
			arg.Image = texture
			return
		end
	end)
end

local function geniter(_, f, s, ctl)
	return function()
		local res = table.pack(f(s, ctl))
		ctl = res[1]
		if ctl == nil then
			return false
		end
		return true, table.unpack(res, 1, res.n)
	end
end

local str2 = "KEYLESS"
local n27 = nil
local UserInputService, v26, TweenService, Workspace, Lighting, HttpService, Players, VirtualInputManager, skidwareId, kamuiRestoreTouchInput
local fn5, flag2, n8, fn6, fn7, fn8, fn9, fn10, fn11, textLabel
local fn12, scrollingFrame, v28, fn13, frame, scrollingFrame2, scrollingFrame3, scrollingFrame4, scrollingFrame5, scrollingFrame6
local textLabel2, frame2, textLabel3, textButton, textButton2, frame3, textLabel4, textButton3, frame4, textLabel5
local textButton4, frame5, textLabel6, textButton5, frame6, textLabel7, textButton6, v30, fn14, textButton7
local frame7, textButton8, frame8, textButton9, textButton10, Delay, textButton11, textButton12, Keybind, textButton13
local textButton14, textButton15, textButton16, textBox, textButton17, textButton18, textButton19, textLabel8, frame9, fn15
local fn16, fn17, fn18, fn19, flag3, n10, n11, n12, color, flag4
local connection, flag5, connection2, connection3, tbl3, tbl4, tbl5, tbl6, flag6, tbl7
local tbl8, flag7, fn21, fn22, fn23, fn24, fn25, fn26, tbl9, imageButton
local frame10, fn27, flag8, screenGui, screenGui2, uiStroke, uiStroke2, Duration, tabIcon, localPlayer
local fn32, tbl13, tbl14, tbl15, v39, kamuiBordersEnabled, v40, smoothDelay, kamuiMusicTab, BDU
local E_0, E_1, E_2, M1EmoteLauncherPanel, M1EmoteLauncherStroke, M1EmoteLauncherTitle, M1EmoteOpenButton, h_0, h_1, h_2
local q_0, q_1, t_0, t_1, t_2

local state = 150
while true do
	if state == 150 then
		UserInputService = game:GetService("UserInputService")

		do
			local function fn34()
				local RunService = game:GetService("RunService")

				local tbl16 = {
					Heartbeat = true,
					RenderStepped = true,
					Stepped = true,
					PreSimulation = true,
					PostSimulation = true,
					PreRender = true,
					PreAnimation = true,
				}

				local tbl17 = {}

				local function fn35(arg)
					return setmetatable({}, { __index = function(arg2, arg3)
						if arg3 ~= "Connect" then
							if arg3 ~= "connect" then
								local v42 = arg[arg3]
								if type(v42) ~= "function" then
									return v42
								end

								return function(...)
									return arg[arg3](arg, select(2, ...))
								end
							end
						end

						return function(arg4, arg5)
							local skidwareId2 = _G.SkidwareId
							local v42 = nil

							return (arg:Connect(function(...)
								if _G.SkidwareId ~= skidwareId2 then
									v42:Disconnect()
									return
								end
								return arg5(...)
							end))
						end
					end })
				end

				local function fn36(arg, arg2)
					local v42, fn37, fn38

					if tbl16[arg2] then
						local ok, result = pcall(function()
							return RunService[arg2]
						end)

						if ok then
							if result then
								tbl17[arg2] = tbl17[arg2] or fn35(result)
								return tbl17[arg2]
							end
						end
					end
					v42 = RunService[arg2]

					if type(v42) == "function" then
						if arg2 ~= "BindToRenderStep" then
							fn37 = function(...)
								return RunService[arg2](RunService, select(2, ...))
							end

							return fn37
						end

						fn38 = function(arg3, arg4, arg5, arg6)
							local skidwareId2 = _G.SkidwareId

							return RunService:BindToRenderStep(arg4, arg5, function(...)
								if _G.SkidwareId ~= skidwareId2 then
									pcall(function()
										RunService:UnbindFromRenderStep(arg4)
									end)

									return
								end

								return arg6(...)
							end)
						end

						return fn38
					end

					return v42
				end

				local v42 = table.pack(setmetatable({}, { __index = fn36 }))

				return table.unpack(v42, 1, v42.n)
			end

			v26 = fn34()
		end

		TweenService = game:GetService("TweenService")
		Workspace = game:GetService("Workspace")
		Lighting = game:GetService("Lighting")
		HttpService = game:GetService("HttpService")
		localPlayer = game.Players.LocalPlayer
		Players = game:GetService("Players")
		game:GetService("Stats")
		VirtualInputManager = game:GetService("VirtualInputManager")

		if type(_G.KAMUI_FPSTreeCleanup) == "function" then
			pcall(_G.KAMUI_FPSTreeCleanup)
			_G.KAMUI_FPSTreeCleanup = nil
		end
		if type(_G.KAMUI_EvasiveCleanup) == "function" then
			pcall(_G.KAMUI_EvasiveCleanup)
			_G.KAMUI_EvasiveCleanup = nil
		end
		skidwareId = math.random(1, 1000000)
		_G.SkidwareId = skidwareId

		if type(_G.KAMUI_AvatarSpoofCleanup) == "function" then
			pcall(_G.KAMUI_AvatarSpoofCleanup)
			_G.KAMUI_AvatarSpoofCleanup = nil
		end
		fn32 = function()
			return _G.SkidwareId == skidwareId
		end

		if _G.KAMUI_DebugInput then
			state = 154
		else
			state = 155
		end
	elseif state == 154 then
		local v42, connect

		do
			local lastInputTypeChanged = UserInputService.LastInputTypeChanged
			v42 = lastInputTypeChanged
			connect = lastInputTypeChanged.Connect
		end

		do
			local function fn34(arg)
				if fn32() then
					print("[KAMUI input] LastInputType ->", arg.Name)
					return
				end
			end

			connect(v42, fn34)
		end

		kamuiRestoreTouchInput = function(arg)
			if _G.KAMUI_NoTouchRestore then
				return
			end

			if UserInputService.TouchEnabled then
				if UserInputService.KeyboardEnabled then
					if not _G.KAMUI_ForceTouchRestore then
						if not arg then
							return
						end
					end
				end

				local touch = Enum.UserInputType.Touch

				if UserInputService:GetLastInputType() ~= touch then
					pcall(function()
						local currentCamera = Workspace.CurrentCamera
						local viewportSize, n54

						if currentCamera then
							viewportSize = currentCamera.ViewportSize or Vector2.new(800, 400)
						else
							viewportSize = Vector2.new(800, 400)
							n54 = math.floor(viewportSize.X * 0.5)
							VirtualInputManager:SendTouchEvent(99, 0, n54, 3)
							VirtualInputManager:SendTouchEvent(99, 2, n54, 3)
							return
						end

						n54 = math.floor(viewportSize.X * 0.5)
						VirtualInputManager:SendTouchEvent(99, 0, n54, 3)
						VirtualInputManager:SendTouchEvent(99, 2, n54, 3)
					end)

					if _G.KAMUI_DebugInput then
						print("[KAMUI input] touch restore attempted, LastInputType =", UserInputService:GetLastInputType().Name)
						return
					end
					return
				end

				return
			end
		end

		state = 156
	elseif state == 155 then
		kamuiRestoreTouchInput = function(arg)
			if _G.KAMUI_NoTouchRestore then
				return
			end

			if UserInputService.TouchEnabled then
				if UserInputService.KeyboardEnabled then
					if not _G.KAMUI_ForceTouchRestore then
						if not arg then
							return
						end
					end
				end

				local touch = Enum.UserInputType.Touch

				if UserInputService:GetLastInputType() ~= touch then
					pcall(function()
						local currentCamera = Workspace.CurrentCamera
						local viewportSize, n54

						if currentCamera then
							viewportSize = currentCamera.ViewportSize or Vector2.new(800, 400)
						else
							viewportSize = Vector2.new(800, 400)
							n54 = math.floor(viewportSize.X * 0.5)
							VirtualInputManager:SendTouchEvent(99, 0, n54, 3)
							VirtualInputManager:SendTouchEvent(99, 2, n54, 3)
							return
						end

						n54 = math.floor(viewportSize.X * 0.5)
						VirtualInputManager:SendTouchEvent(99, 0, n54, 3)
						VirtualInputManager:SendTouchEvent(99, 2, n54, 3)
					end)

					if _G.KAMUI_DebugInput then
						print("[KAMUI input] touch restore attempted, LastInputType =", UserInputService:GetLastInputType().Name)
						return
					end
					return
				end

				return
			end
		end

		state = 156
	else
		local tbl16, frame11, frame12, n54

		if state == 156 then
			local fn34

			do
				local v42, flag11, connect, fn35

				do
					do
						do
							local flag12, fn36, fn37, n55, n56, fn38

							do
								do
									do
										do
											_G.KAMUI_RestoreTouchInput = kamuiRestoreTouchInput

											_G.KAMUI_Modules = {
												M1Emote = "https://raw.githubusercontent.com/ryanmojangca-del/scripttest/refs/heads/main/kamum1emote",
												Backdash = "https://raw.githubusercontent.com/ryanmojangca-del/scripttest/refs/heads/main/kamubackdash",
												TrueTwisted = "https://raw.githubusercontent.com/ryanmojangca-del/scripttest/refs/heads/main/kamutwisted",
												Music = "https://raw.githubusercontent.com/ryanmojangca-del/scripttest/refs/heads/main/kamuimusic2",
											}

											_G.KAMUI_ModuleCache = _G.KAMUI_ModuleCache or {}
											_G.KAMUI_ModuleCache.Music = nil

											_G.KAMUI_FetchModule = function(arg)
												local v43 = arg
												local v44 = _G.KAMUI_ModuleCache[v43]
												if v44 then
													return v44
												end
												local v45 = _G.KAMUI_Modules[v43]

												if not (type(v45) ~= "string") then
													if v45 ~= "" then
														if not v45:find("YOUR_USER", 1, true) then
															local response = nil

															local function fn39()
																response = game:HttpGet(v45, true)
															end

															if not pcall(fn39) or type(response) ~= "string" or response == "" then
																local function fn40()
																	local body = request({ Url = v45, Method = "GET" })

																	if body then
																		body = body.Body or body.body
																	end

																	response = body
																end

																pcall(fn40)
															end

															if type(response) == "string" then
																if response ~= "" then
																	if not response:find("^%s*<") then
																		if not response:find("^404: Not Found") then
																			_G.KAMUI_ModuleCache[v43] = response
																			return response
																		end
																	end

																	return nil, "the '" .. tostring(v43) .. "' link did not return a script (wrong or private link?)"
																end
															end

															return nil, "could not download '" .. tostring(v43) .. "' (check the link and your connection)"
														end
													end
												end

												return nil, "the '" .. tostring(v43) .. "' link is not set - edit _G.KAMUI_Modules at the top of the script"
											end

											do
												local function kamuiLoadModule(arg)
													local v43, v44 = _G.KAMUI_FetchModule(arg)

													if v43 then
														local chunk, v45 = loadstring(v43)
														if chunk then
															return chunk
														end
														_G.KAMUI_ModuleCache[arg] = nil
														if v45 then
															return nil, v45
														end
														return nil, "'" .. tostring(arg) .. "' failed to compile"
													end

													return nil, v44
												end

												_G.KAMUI_LoadModule = kamuiLoadModule
											end
										end

										tbl13 = {
											Enabled = true,
											LethalEnabled = true,
											LethalAnim = "rbxassetid://10503381238",
											LethalDelay = 0.232,
											LethalJump = 55,
											LethalAccuracy = 15,
											LethalCancelDelay = 0.4,
											LethalMode = "V1",
											MagnetDelay = 0.24,
											KibaDelay = 0,
											DrawTime = 0.4,
											CancelEnabled = true,
											CooldownActive = true,
											CamSmooth = true,
											_DrawCamSmooth = false,
											_OtherCamSmooth = true,
											CamSmoothDelay = 0,
											CamDuration = 1.5,
											NoClipEnabled = true,
											DashRange = 8,
											TouchMode = false,
											Platform = "PC",
											Keybind = "E",
											HideGUIKeybind = "F1",
											RainbowGlow = false,
											CooldownAnims = {
												["10491993682"] = true,
												["10479335397"] = true,
												["13380255751"] = true,
											},
										}

										tbl14 = {
											Background = Color3.new(0.023529412, 0.023529412, 0.02745098),
											BackgroundLight = Color3.new(0.050980393, 0.050980393, 0.05490196),
											BackgroundMedium = Color3.new(0.078431375, 0.078431375, 0.08627451),
											Red = Color3.new(0.8039216, 0.07058824, 0.078431375),
											BrightRed = Color3.new(0.9411765, 0.11764706, 0.09411765),
											DarkRed = Color3.new(0.20392157, 0.03137255, 0.047058824),
											Text = Color3.new(0.9411765, 0.9254902, 0.9254902),
											MutedText = Color3.new(0.5882353, 0.5686275, 0.57254905),
											Green = Color3.new(0.9411765, 0.11764706, 0.09411765),
											OffRed = Color3.new(0.4117647, 0.4117647, 0.42352942),
										}

										tbl15 = {}
										v39 = nil
										flag3 = false
										flag12 = false
										n10 = 255
										n11 = 0
										n12 = 0
										color = Color3.new(1, 0, 0)
										flag4 = false
										connection = nil
										flag5 = false
										connection2 = nil
										connection3 = nil
										tbl3 = {}
										tbl4 = {}

										tbl5 = {
											keepTextures = false,
											keepShadows = false,
											hideTrees = false,
											hideWalls = false,
											hidden = {},
											hiddenWalls = {},
										}

										tbl6 = {
											enabled = false,
										}

										flag6 = false
										tbl7 = {}
										tbl8 = {}
										tbl16 = nil
										flag7 = false

										do
											local function fn39()
												local character = localPlayer.Character
												if character then
													return character
												end
												return (localPlayer.CharacterAdded:Wait())
											end

											fn21 = function(arg)
												local head = fn39():FindFirstChild("Head")

												if head then
													local face = head:FindFirstChild("face")
													local transparency

													if arg then
														transparency = 1
													else
														transparency = 0
													end

													head.Transparency = transparency

													if face then
														local transparency2

														if arg then
															transparency2 = 1
														else
															transparency2 = 0
														end

														face.Transparency = transparency2
														return
													end
												end
											end

											fn22 = function(arg)
												local v43 = arg
												local v44 = fn39()
												local rightLeg = v44:FindFirstChild("Right Leg")
												local humanoid = v44:FindFirstChildOfClass("Humanoid")

												if rightLeg then
													for _, child in ipairs(v44:GetChildren()) do
														if child:IsA("CharacterMesh") then
															if child.Name == "KittyKorbloxCM" or child.BodyPart == Enum.BodyPart.RightLeg then
																pcall(child.Destroy, child)
															end
														end
													end

													if v43 then
														local flag13, v45, n59, fn40

														if humanoid then
															local function fn41()
																local appliedDescription = humanoid:GetAppliedDescription()
																appliedDescription.RightLeg = 139607718
																humanoid:ApplyDescription(appliedDescription)
															end

															pcall(fn41)
															flag13 = false
															v45 = pcall

															fn40 = function()
																local v46 = ipairs
																local v47 = table.pack(game:GetObjects("rbxassetid://139607718"))

																for _, v48 in v46(table.unpack(v47, 1, v47.n)) do
																	local characterMesh

																	if v48:IsA("CharacterMesh") then
																		characterMesh = v48
																	else
																		characterMesh = v48:FindFirstChildWhichIsA("CharacterMesh", true)
																		if not characterMesh then
																			continue
																		end
																	end

																	if characterMesh.BodyPart == Enum.BodyPart.RightLeg then
																		characterMesh.Name = "KittyKorbloxCM"
																		characterMesh.Parent = v44
																		flag13 = true
																	end
																end
															end
														else
															flag13 = false
															v45 = pcall

															fn40 = function()
																local v46 = game
																local v47 = v46
																local getObjects = v46.GetObjects

																for _, v48 in ipairs(getObjects(v47, "rbxassetid://139607718")) do
																	local characterMesh

																	if v48:IsA("CharacterMesh") then
																		characterMesh = v48
																	else
																		characterMesh = v48:FindFirstChildWhichIsA("CharacterMesh", true)
																		if not characterMesh then
																			continue
																		end
																	end

																	if characterMesh.BodyPart == Enum.BodyPart.RightLeg then
																		characterMesh.Name = "KittyKorbloxCM"
																		characterMesh.Parent = v44
																		flag13 = true
																	end
																end
															end
														end

														v45(fn40)

														if not flag13 then
															local characterMesh = Instance.new("CharacterMesh")
															characterMesh.Name = "KittyKorbloxCM"
															characterMesh.MeshId = 101851696
															characterMesh.OverlayTextureId = 101851254
															characterMesh.BaseTextureId = 101851254
															characterMesh.BodyPart = Enum.BodyPart.RightLeg
															characterMesh.Parent = v44
														end

														local kittyKorbloxSM = rightLeg:FindFirstChild("KittyKorbloxSM") or Instance.new("SpecialMesh")
														kittyKorbloxSM.Name = "KittyKorbloxSM"
														kittyKorbloxSM.MeshType = Enum.MeshType.FileMesh
														kittyKorbloxSM.MeshId = "rbxassetid://101851696"
														kittyKorbloxSM.TextureId = "rbxassetid://101851254"
														kittyKorbloxSM.Parent = rightLeg
														return
													end

													local kittyKorbloxSM = rightLeg:FindFirstChild("KittyKorbloxSM")

													if kittyKorbloxSM then
														pcall(kittyKorbloxSM.Destroy, kittyKorbloxSM)
													end

													rightLeg.Transparency = 0

													if humanoid then
														local function fn40()
															local appliedDescription = humanoid:GetAppliedDescription()
															appliedDescription.RightLeg = 0
															humanoid:ApplyDescription(appliedDescription)
														end

														pcall(fn40)
														return
													end

													return
												end
											end
										end
									end

									do
										local tbl17 = {
											["Omni Directional Punch"] = true,
											["Death Counter"] = true,
											["Serious Punch"] = true,
											["Table Flip"] = true,
										}

										local tbl18 = {
											["Consecutive Punches"] = true,
											["Normal Punch"] = true,
											Shove = true,
											Uppercut = true,
										}

										fn23 = function(arg)
											if arg then
												if arg:FindFirstChild("Head") then
													local skillTag = arg.Head:FindFirstChild("SkillTag")
													if skillTag then
														skillTag:Destroy()
														return
													end
												end
											end
										end

										fn24 = function()
											for _, player in ipairs(Players:GetPlayers()) do
												if player ~= localPlayer then
													if player.Character then
														fn23(player.Character)
													end
												end
											end
										end

										local tbl19 = {
											ULTIMATE = {
												text = "ULTIMATE",
												icon = "",
												image = "rbxassetid://95071230173332",
												color = Color3.new(1, 0.78431374, 0.15686275),
											},
											COUNTER = {
												text = "COUNTER!",
												icon = "",
												image = "rbxassetid://84305902193640",
												color = Color3.new(1, 0.1764706, 0.1764706),
											},
										}

										local maxDistance = 60

										fn25 = function(arg, arg2)
											local v43 = arg
											local v44 = arg2

											if v43 then
												local head = v43:FindFirstChild("Head")

												if head then
													local counter = tbl19[v44] or tbl19.COUNTER
													local skillTag = head:FindFirstChild("SkillTag")

													if skillTag then
														if skillTag:GetAttribute("Style") == v44 then
															return
														end
														skillTag:Destroy()
													end

													local billboardGui = Instance.new("BillboardGui")
													billboardGui.Name = "SkillTag"
													billboardGui:SetAttribute("Style", v44)
													billboardGui.Size = UDim2.new(0, 132, 0, 30)

													billboardGui.StudsOffset = Vector3.new(0, 2.7, 0)
													billboardGui.Adornee = head
													billboardGui.AlwaysOnTop = true
													billboardGui.MaxDistance = maxDistance
													billboardGui.Parent = head
													local frame13 = Instance.new("Frame")
													frame13.Name = "Pill"
													frame13.Size = UDim2.new(1, 0, 1, 0)
													frame13.BackgroundColor3 = Color3.new(0.039215688, 0.039215688, 0.047058824)
													frame13.BackgroundTransparency = 0.2

													frame13.BorderSizePixel = 0
													frame13.Parent = billboardGui
													local uiCorner = Instance.new("UICorner")
													uiCorner.CornerRadius = UDim.new(1, 0)
													uiCorner.Parent = frame13
													local uiStroke3 = Instance.new("UIStroke")
													uiStroke3.Color = counter.color
													uiStroke3.Thickness = 1.5
													uiStroke3.Parent = frame13
													local imageLabel

													if counter.image ~= "" then
														imageLabel = Instance.new("ImageLabel")
														imageLabel.Image = counter.image
														imageLabel.ImageColor3 = counter.color
														imageLabel.ScaleType = Enum.ScaleType.Fit
													else
														imageLabel = Instance.new("TextLabel")
														imageLabel.Text = counter.icon
														imageLabel.Font = Enum.Font.GothamBold
														imageLabel.TextScaled = true
														imageLabel.TextColor3 = counter.color
													end

													imageLabel.Name = "Icon"
													imageLabel.BackgroundTransparency = 1
													imageLabel.Size = UDim2.new(0, 22, 0, 22)
													imageLabel.Position = UDim2.new(0, 8, 0.5, -11)
													imageLabel.Parent = frame13
													local textLabel9 = Instance.new("TextLabel")
													textLabel9.Name = "TextLabel"
													textLabel9.BackgroundTransparency = 1
													textLabel9.Position = UDim2.new(0, 34, 0, 0)
													textLabel9.Size = UDim2.new(1, -44, 1, 0)
													textLabel9.Font = Enum.Font.GothamBold
													textLabel9.TextScaled = true
													textLabel9.Text = counter.text
													textLabel9.TextColor3 = counter.color
													textLabel9.TextXAlignment = Enum.TextXAlignment.Left
													textLabel9.Parent = frame13
													local uiTextSizeConstraint = Instance.new("UITextSizeConstraint")
													uiTextSizeConstraint.MaxTextSize = 15
													uiTextSizeConstraint.Parent = textLabel9
													if v44 == "ULTIMATE" then
														TweenService:Create(uiStroke3, TweenInfo.new(0.8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), { Transparency = 0.65 }):Play()
													end
													return
												end
											end
										end

										fn26 = function(arg, arg2)
											local flag13 = false
											local flag14 = false

											local function fn39(arg3)
												if arg3 then
													for _, child in ipairs(arg3:GetChildren()) do
														local name = child.Name

														if tbl18[name] then
															flag14 = true
														elseif tbl17[name] then
															flag13 = true
														end
													end

													return 60073278
												end

												return 60073278
											end

											fn39(arg2)
											fn39(arg)
											if flag14 then
												return "weak"
											end

											if flag13 then
												return "strong"
											end
											return nil
										end
									end
								end

								tbl9 = {
									GlobalShadows = Lighting.GlobalShadows,
									Brightness = Lighting.Brightness,
									Ambient = Lighting.Ambient,
									FogEnd = Lighting.FogEnd,
									FogStart = Lighting.FogStart,
									FogColor = Lighting.FogColor,
									EnvDiff = Lighting.EnvironmentDiffuseScale,
									EnvSpec = Lighting.EnvironmentSpecularScale,
									ClockTime = Lighting.ClockTime,
									GeoLat = Lighting.GeographicLatitude,
								}

								imageButton = nil
								frame10 = nil
								frame11 = nil
								frame12 = nil

								fn27 = function(arg)
									return tostring(arg):match("%d+")
								end

								_G.KAMUI_MarkScriptDash = function()
									_G.KAMUI_ScriptDashAt = os.clock()
								end

								fn36 = function()
									local character = localPlayer.Character

									if character then
										local communicate = character:FindFirstChild("Communicate")

										if communicate then
											_G.KAMUI_MarkScriptDash()
											communicate:FireServer(unpack({ { Dash = Enum.KeyCode.W, Key = Enum.KeyCode.Q, Goal = "KeyPress" } }))
											return
										end

										return
									end
								end

								fn37 = function()
									flag3 = false

									if localPlayer.Character then
										local humanoid = localPlayer.Character:FindFirstChild("Humanoid")
										if humanoid then
											humanoid.AutoRotate = true
											return
										end
									end
								end

								flag8 = false
								n55 = 12

								do
									local n57 = 0.2
									local n58 = 50
									local connection4 = nil

									local function fn39()
										if connection4 then
											connection4:Disconnect()
											connection4 = nil
											return
										end
									end

									fn38 = function(arg, arg2)
										fn39()
										local now2 = os.clock()

										connection4 = v26.Heartbeat:Connect(function()
											if fn32() then
												if arg.Parent then
													if arg2.Parent then
														if not (n57 <= os.clock() - now2) then
															local position = arg.Position
															local n62 = Vector3.new(arg2.Position.X, position.Y, arg2.Position.Z) - position

															if n62.Magnitude > 1 then
																local assemblyLinearVelocity = arg.AssemblyLinearVelocity
																local v43 = assemblyLinearVelocity:Lerp(n62.Unit * n58, 0.65)
																arg.AssemblyLinearVelocity = Vector3.new(v43.X * 0.85, assemblyLinearVelocity.Y, v43.Z * 0.85)
																return
															end

															return
														end
													end

													fn39()
													return
												end

												fn39()
												return
											end

											fn39()
										end)
									end
								end
							end

							do
								local fn39, fn40

								do
									fn39 = function(arg)
										if flag8 then
											local character = localPlayer.Character
											local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")

											if humanoidRootPart then
												if arg then
													if arg.Parent then
														local humanoidRootPart2 = arg.Parent:FindFirstChild("HumanoidRootPart") or arg
														if not (n55 < Vector3.new(humanoidRootPart.Position.X - humanoidRootPart2.Position.X, 0, humanoidRootPart.Position.Z - humanoidRootPart2.Position.Z).Magnitude) then
															task.spawn(function()
																local clamp = math.clamp
																local v44 = clamp(tonumber(tbl13.MagnetDelay) or 0, 0, 1)

																if v44 > 0 then
																	task.wait(v44)
																end

																if fn32() then
																	if flag8 then
																		if humanoidRootPart.Parent then
																			if humanoidRootPart2.Parent then
																				local humanoid = character:FindFirstChildOfClass("Humanoid")

																				if humanoid then
																					if humanoid.Health <= 0 then
																						return
																					end
																				end

																				local n57 = humanoidRootPart2.Position + Vector3.new(0, 2, 0)

																				local function fn41()
																					humanoidRootPart.CFrame = CFrame.new(n57, n57 + humanoidRootPart.CFrame.LookVector)
																				end

																				pcall(fn41)

																				for _, child in ipairs(humanoidRootPart:GetChildren()) do
																					if child:IsA("BodyVelocity") or child:IsA("LinearVelocity") then
																						child:Destroy()
																					end
																				end

																				local assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity

																				if tbl13.LethalMode == "Draw" then
																					assemblyLinearVelocity = Vector3.zero

																					if _G.KAMUI_Draw then
																						_G.KAMUI_Draw.released = true
																						assemblyLinearVelocity = Vector3.zero
																					end
																				end

																				humanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, assemblyLinearVelocity.Y, 0)
																				fn38(humanoidRootPart, humanoidRootPart2)
																				return
																			end

																			return
																		end

																		return
																	end

																	return
																end
															end)

															return
														end
													end

													return
												end
											end

											return
										end
									end

									fn34 = function()
										fn37()
										local character = localPlayer.Character

										if character then
											local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

											if humanoidRootPart then
												for _, child in pairs(humanoidRootPart:GetChildren()) do
													if child:IsA("BodyVelocity") or child:IsA("LinearVelocity") or child:IsA("Attachment") or child:IsA("BodyAngularVelocity") then
														child:Destroy()
													end
												end

												humanoidRootPart.AssemblyLinearVelocity = Vector3.zero
												return
											end
										end
									end

									fn5 = function(arg)
										if fn32() then
											if not flag12 then
												flag12 = true

												if frame10 then
													if frame11 then
														if frame12 then
															frame11.Visible = true
															frame12.Size = UDim2.new(1, 0, 1, 0)
															TweenService:Create(frame12, TweenInfo.new(arg, Enum.EasingStyle.Linear), { Size = UDim2.new(0, 0, 1, 0) }):Play()

															local function fn41()
																flag12 = false
																if frame11 then
																	frame11.Visible = false
																	return
																end
															end

															task.delay(arg, fn41)
															return
														end
													end
												end

												task.wait(arg)
												flag12 = false
											end
											return
										end
									end

									fn40 = function(arg)
										local v43 = arg
										local character = localPlayer.Character

										if character then
											if character:FindFirstChild("HumanoidRootPart") then
												local position = character.HumanoidRootPart.Position
												local dashRange = tbl13.DashRange
												local v44

												if v43 then
													v44 = math.sqrt(dashRange * dashRange + 3600)
												else
													v44 = dashRange
												end

												local overlapParams = OverlapParams.new()
												overlapParams.FilterType = Enum.RaycastFilterType.Exclude
												overlapParams.FilterDescendantsInstances = { character }
												local partBoundsInRadius = Workspace:GetPartBoundsInRadius(position, v44, overlapParams)
												local tbl17 = {}
												local v45 = nil

												for _, partBoundsInRadiu in pairs(partBoundsInRadius) do
													local model = partBoundsInRadiu:FindFirstAncestorOfClass("Model")

													if model then
														if not tbl17[model] then
															if model:FindFirstChild("Humanoid") then
																if model ~= character then
																	tbl17[model] = true
																	local torso = model:FindFirstChild("Torso")

																	if not torso then
																		torso = model:FindFirstChild("UpperTorso")

																		if not torso then
																			torso = model:FindFirstChild("HumanoidRootPart")
																			if not torso then
																				continue
																			end
																		end
																	end

																	local n58 = position - torso.Position
																	local magnitude

																	if v43 then
																		if math.abs(n58.Y) <= 60 then
																			magnitude = Vector3.new(n58.X, 0, n58.Z).Magnitude
																		else
																			magnitude = math.huge
																		end
																	else
																		magnitude = n58.Magnitude
																	end
																	if not (magnitude < dashRange) then
																		continue
																	end

																	dashRange = magnitude
																	v45 = torso
																end
															end
														end
													end
												end

												return v45
											end

											return nil
										end

										return nil
									end

									flag2 = false

									do
										local connection4 = nil
										local flag13 = false
										local cameraSubject = nil
										n8 = 0

										fn6 = function()
											if connection4 then
												connection4:Disconnect()
												connection4 = nil
											end

											if flag13 then
												pcall(function()
													local character = localPlayer.Character
													local currentCamera = workspace.CurrentCamera

													if currentCamera then
														currentCamera.CameraType = Enum.CameraType.Custom
														currentCamera.CameraSubject = cameraSubject or character and character:FindFirstChildOfClass("Humanoid")
														return
													end
												end)
											end

											flag13 = false
											cameraSubject = nil

											if _G.KAMUI_Kiba then
												if _G.KAMUI_Kiba.camStop then
													_G.KAMUI_Kiba.camStop()
													return
												end
											end
										end

										fn7 = function()
											fn6()

											if tbl13.CamSmooth then
												connection4 = v26.RenderStepped:Connect(function()
													if fn32() then
														local character = localPlayer.Character
														local humanoidRootPart = character and character:FindFirstChild("HumanoidRootPart")
														local currentCamera = workspace.CurrentCamera

														if humanoidRootPart then
															if currentCamera then
																local n57 = os.clock() - n8

																if flag2 then
																	if tbl13.CamSmoothDelay <= n57 then
																		if n57 <= tbl13.CamSmoothDelay + tbl13.CamDuration then
																			if not flag13 then
																				cameraSubject = currentCamera.CameraSubject
																				flag13 = true
																			end

																			pcall(function()
																				currentCamera.CameraType = Enum.CameraType.Attach
																				currentCamera.CameraSubject = humanoidRootPart
																			end)

																			return
																		end
																	end
																end

																if flag13 then
																	pcall(function()
																		currentCamera.CameraType = Enum.CameraType.Custom
																		currentCamera.CameraSubject = cameraSubject or character:FindFirstChildOfClass("Humanoid")
																	end)

																	flag13 = false
																	return
																end

																return
															end
														end

														return
													end

													fn6()
												end)

												return
											end
										end
									end
								end

								_G.KAMUI_Draw = _G.KAMUI_Draw or { pts = {} }
								_G.KAMUI_Draw.time = 0.4

								_G.KAMUI_Draw.follow = function(arg, arg2, arg3, arg4)
									local v43 = arg
									local v44 = arg2
									local v45 = arg3
									local v46 = arg4
									local kamuiDraw = _G.KAMUI_Draw
									local pts = kamuiDraw.pts
									local n59 = #pts
									if kamuiDraw.released then
										return
									end
									local time = kamuiDraw.time
									local n60 = math.clamp(v46 / time, 0, 1)
									local n61 = 0
									local n62

									if n59 >= 2 then
										local n63 = n60 * (n59 - 1)
										local n64 = math.floor(n63)
										local n65 = n63 - n64
										local v47 = pts[n64 + 1]
										local v48 = pts[math.min(n64 + 2, n59)]
										n62 = v47[1] + (v48[1] - v47[1]) * n65
										n61 = v47[2] + (v48[2] - v47[2]) * n65
									else
										n62 = n60
									end

									local position = v44.Position
									local vector = Vector3.new(position.X - v45.X, 0, position.Z - v45.Z)
									local magnitude = vector.Magnitude
									if magnitude < 0.5 then
										return
									end
									local unit = vector.Unit
									local n63 = v45 + unit * n62 * magnitude + unit:Cross(Vector3.new(0, 1, 0)) * n61 * magnitude
									local position2 = v43.Position

									local vector2 = Vector3.new(n63.X - position2.X, 0, n63.Z - position2.Z)
									local vector3 = Vector3.zero

									if vector2.Magnitude > 0.01 then
										vector3 = vector2.Unit * math.min(vector2.Magnitude / 0.03, 160)
									end

									for _, child in ipairs(v43:GetChildren()) do
										if child:IsA("BodyVelocity") or child:IsA("LinearVelocity") then
											child:Destroy()
										end
									end

									local n65 = tonumber(tbl13.LethalJump) or 0
									local z = vector3.Z
									v43.AssemblyLinearVelocity = Vector3.new(vector3.X, math.clamp((v45.Y + n65 * time / 4 * 4 * n60 * (1 - n60) - position2.Y) / 0.05, -80, 80), z)
									v43.CFrame = CFrame.lookAt(position2, Vector3.new(position.X, position2.Y, position.Z))
								end

								_G.KAMUI_Draw.encode = function()
									local pts = _G.KAMUI_Draw.pts
									local n57 = #pts
									if n57 < 2 then
										return ""
									end

									local function fn41(arg2)
										return 176592925, (string.format("%.3f", arg2):gsub("0+$", ""):gsub("%.$", ""))
									end

									local n58 = math.min(n57, 40)
									local tbl17 = {}
									E_1 = 1
									h_1 = n58 + 0
									t_1 = 1 - E_1
									t_1 = t_1 + E_1

									if t_1 <= h_1 then
										local v43 = t_1

										while true do
											local n59

											if n58 == 1 then
												n59 = 1
											else
												n59 = math.floor(1 + (v43 - 1) * (n57 - 1) / (n58 - 1) + 0.5)
											end

											local v44 = pts[n59]
											local v45, v46 = fn41(v44[1])
											local v47 = v46
											local v48, v49 = fn41(v44[2])
											tbl17[v43] = v47 .. "," .. v49
											t_1 = t_1 + E_1
											if t_1 <= h_1 then
												v43 = t_1
												continue
											end
											break
										end
									end

									return table.concat(tbl17, ";")
								end

								do
									local function decode(arg)
										local tbl17 = {}
										if type(arg) == "string" then
											for match in string.gmatch(arg, "[^;]+") do
												local v43, v44 = string.match(match, "^(%-?[%d%.]+),(%-?[%d%.]+)$")
												local num = tonumber(v43)
												local num2 = tonumber(v44)

												if num then
													if num2 then
														if #tbl17 < 200 then
															tbl17[#tbl17 + 1] = { num, num2 }
														end
													end
												end
											end

											if #tbl17 < 2 then
												return {}
											end
										end
										return tbl17
									end

									_G.KAMUI_Draw.decode = decode

									_G.KAMUI_Draw.save = function()
										if type(writefile) ~= "function" then
											return
										end
										pcall(function()
											writefile("KAMUI_Draw.json", HttpService:JSONEncode({
												pts = _G.KAMUI_Draw.encode(),
												areaHeight = _G.KAMUI_Draw.AreaHeight,
												locked = _G.KAMUI_Draw.Locked == true,
											}))
										end)
									end

									if type(readfile) == "function" and (not _G.KAMUI_Draw.pts or #_G.KAMUI_Draw.pts < 2) then
										pcall(function()
											if type(isfile) == "function" and not isfile("KAMUI_Draw.json") then
												return
											end
											local saved = HttpService:JSONDecode(readfile("KAMUI_Draw.json"))
											if type(saved) == "table" then
												if type(saved.pts) == "string" and saved.pts ~= "" then
													_G.KAMUI_Draw.pts = decode(saved.pts)
												end
												if type(saved.areaHeight) == "number" then
													_G.KAMUI_Draw.AreaHeight = saved.areaHeight
												end
												if type(saved.locked) == "boolean" then
													_G.KAMUI_Draw.Locked = saved.locked
												end
											end
										end)
									end
								end

								_G.KAMUI_Kiba = {
									hold = 0.5,
									pitch = 100,
								}

								_G.KAMUI_Kiba.total = function()
									return math.clamp(tonumber(tbl13.KibaDelay) or 0, 0, 0.5) + _G.KAMUI_Kiba.hold
								end

								_G.KAMUI_Kiba.camStart = function(arg)
									local kamuiKiba = _G.KAMUI_Kiba
									local currentCamera = workspace.CurrentCamera

									if currentCamera then
										if not kamuiKiba.cam then
											local n57 = currentCamera.CFrame.Position - arg.Position
											local n58 = currentCamera.CFrame - currentCamera.CFrame.Position
											local position = arg.Position
											kamuiKiba.camPrev = currentCamera.CameraType
											currentCamera.CameraType = Enum.CameraType.Scriptable

											kamuiKiba.cam = v26.RenderStepped:Connect(function(deltaTime)
												if fn32() then
													if arg.Parent then
														position = position:Lerp(arg.Position, math.clamp(deltaTime * 14, 0, 1))
														currentCamera.CFrame = CFrame.new(position + n57) * n58
														return
													end

													kamuiKiba.camStop()
													return
												end

												kamuiKiba.camStop()
											end)

											return
										end
									end
								end

								_G.KAMUI_Kiba.camStop = function()
									local kamuiKiba = _G.KAMUI_Kiba

									if kamuiKiba.cam then
										kamuiKiba.cam:Disconnect()
										kamuiKiba.cam = nil
										local currentCamera = workspace.CurrentCamera
										local character = localPlayer.Character
										local humanoid

										if character then
											humanoid = character:FindFirstChildOfClass("Humanoid")

											if currentCamera then
												pcall(function()
													local camPrev = kamuiKiba.camPrev

													if camPrev == nil or camPrev == Enum.CameraType.Scriptable or camPrev == Enum.CameraType.Attach then
														camPrev = Enum.CameraType.Custom
													end

													currentCamera.CameraType = camPrev
													if humanoid then
														currentCamera.CameraSubject = humanoid
														return
													end
												end)
											end
										else
											humanoid = character

											if currentCamera then
												pcall(function()
													local camPrev = kamuiKiba.camPrev

													if camPrev == nil or camPrev == Enum.CameraType.Scriptable or camPrev == Enum.CameraType.Attach then
														camPrev = Enum.CameraType.Custom
													end

													currentCamera.CameraType = camPrev
													if humanoid then
														currentCamera.CameraSubject = humanoid
														return
													end
												end)

												return
											end
										end

										return
									end
								end

								_G.KAMUI_Kiba.step = function(arg, arg2, arg3, arg4)
									local v43 = arg
									local v44 = arg2
									local v45 = arg3
									local v46 = arg4
									local kamuiKiba = _G.KAMUI_Kiba
									local clamp = math.clamp

									local v47 = clamp(tonumber(tbl13.KibaDelay) or 0, 0, 0.5)
									local position = v44.Position
									local vector = Vector3.new(position.X - v43.Position.X, 0, position.Z - v43.Position.Z)

									if vector.Magnitude < 0.01 then
										vector = Vector3.new(v43.CFrame.LookVector.X, 0, v43.CFrame.LookVector.Z)
									end

									if vector.Magnitude < 0.01 then
										vector = Vector3.new(0, 0, -1)
									end

									local unit = vector.Unit

									for _, child in ipairs(v43:GetChildren()) do
										if child:IsA("BodyVelocity") or child:IsA("LinearVelocity") then
											child:Destroy()
										end
									end

									local assemblyLinearVelocity = v43.AssemblyLinearVelocity

									if v46 < v47 then
										v43.AssemblyLinearVelocity = Vector3.new(0, assemblyLinearVelocity.Y, 0)
										local vector2 = Vector3.new
										local x = position.X
										local y = v43.Position.Y
										local z = position.Z
										v43.CFrame = CFrame.lookAt(Vector3.new(v45.X, v43.Position.Y, v45.Z), vector2(x, y, z))
										return
									end

									if v46 < kamuiKiba.total() then
										v43.AssemblyLinearVelocity = Vector3.zero
										local cframe = CFrame.Angles
										v43.CFrame = CFrame.lookAt(position, position + unit) * cframe(math.rad(kamuiKiba.pitch), 0, 0)
										return
									end

									v43.AssemblyLinearVelocity = Vector3.zero
									v43.CFrame = CFrame.lookAt(v43.Position, v43.Position + unit)
								end

								fn8 = function(arg)
									local flag13 = arg == true

									if flag13 then
										if flag2 then
											if os.clock() - (_G.KAMUI_ExecStart or 0) > 1.6 then
												flag2 = false
											end
										end
									end

									if fn32() then
										if not (flag2 or flag12) and tbl13.Enabled then
											if tbl13.LethalEnabled then
												local character = localPlayer.Character

												if character then
													local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
													local humanoid = character:FindFirstChild("Humanoid")

													if humanoidRootPart then
														if humanoid then
															local v43 = fn40(flag13)
															if not v43 then
																fn37()
																return
															end
															flag2 = true
															_G.KAMUI_ExecStart = os.clock()

															if not tbl13.TouchMode then
																task.wait(tbl13.LethalDelay)
															end

															if fn32() then
																if tbl13.LethalMode ~= "Draw" then
																	if tbl13.LethalMode ~= "Kiba" then
																		humanoidRootPart.AssemblyLinearVelocity = Vector3.new(humanoidRootPart.AssemblyLinearVelocity.X, tbl13.LethalJump, humanoidRootPart.AssemblyLinearVelocity.Z)
																	end
																end

																flag3 = true
																humanoid.AutoRotate = false
																local autoRotateConn
																autoRotateConn = v26.RenderStepped:Connect(function()
																	if not flag3 or not fn32() or not humanoid or not humanoid.Parent then
																		if autoRotateConn then
																			autoRotateConn:Disconnect()
																			autoRotateConn = nil
																		end
																		return
																	end
																	humanoid.AutoRotate = false
																end)
																fn36()
																n8 = os.clock()

																if tbl13.LethalMode ~= "Kiba" then
																	fn7()
																else
																	_G.KAMUI_Kiba.camStart(humanoidRootPart)
																end

																if tbl13.LethalMode ~= "Kiba" then
																	fn39(v43)
																end

																local now2 = tick()
																local flag14 = false
																local unit = (v43.Position - humanoidRootPart.Position).Unit

																local vector = Vector3.new(-unit.Z, 0, unit.X)
																local v44 = nil
																local v45

																if tbl13.LethalMode ~= "V1" then
																	v45 = v44
																else
																	local bodyAngularVelocity = Instance.new("BodyAngularVelocity")
																	bodyAngularVelocity.MaxTorque = Vector3.new(0, 1000000, 0)
																	bodyAngularVelocity.P = 15000
																	bodyAngularVelocity.Parent = humanoidRootPart
																	v45 = bodyAngularVelocity
																end

																local position = humanoidRootPart.Position
																_G.KAMUI_Draw.released = false
																local connection4 = nil

																local function fn41()
																	if fn32() then
																		if v43.Parent then
																			if humanoidRootPart.Parent then
																				local n64 = tick() - now2
																				local position2 = v43.Position
																				local position3 = humanoidRootPart.Position
																				humanoid.AutoRotate = false

																				if tbl13.LethalMode == "V1" then
																					local n66 = n64 / 0.45 * 2.0943951023931953
																					local n67 = tbl13.LethalAccuracy * (1 - math.clamp(n64 / 0.45, 0, 1))
																					local v47 = unit
																					local n68 = position2 + (vector * math.cos(n66) + v47 * math.sin(n66)) * n67
																					local cframe = CFrame.lookAt(position3, Vector3.new(n68.X, position3.Y, n68.Z))
																					local v48, v49 = (humanoidRootPart.CFrame:Inverse() * cframe):ToEulerAnglesXYZ()

																					if v45 then
																						if v45.Parent then
																							v45.AngularVelocity = Vector3.new(0, v49 * 30, 0)
																						end
																					end
																				elseif tbl13.LethalMode ~= "Draw" then
																					if tbl13.LethalMode ~= "Kiba" then
																						if tbl13.LethalAccuracy <= n64 then
																							if not flag14 then
																								humanoidRootPart.CFrame = humanoidRootPart.CFrame * CFrame.Angles(0, 3.1415926535897931, 0)
																								flag14 = true
																							end
																						end
																					else
																						_G.KAMUI_Kiba.step(humanoidRootPart, v43, position, n64)
																					end
																				else
																					_G.KAMUI_Draw.follow(humanoidRootPart, v43, position, n64)
																				end

																				local magnitude = (Vector2.new(position3.X, position3.Z) - Vector2.new(position2.X, position2.Z)).Magnitude

																				if tbl13.LethalMode ~= "Draw" then
																					if tbl13.LethalMode ~= "Kiba" then
																						if tbl13.CancelEnabled then
																							if tbl13.LethalCancelDelay < n64 then
																								if magnitude < 2.2 then
																									if v45 then
																										v45:Destroy()
																									end

																									fn34()
																									flag2 = false
																									fn6()
																									connection4:Disconnect()
																									return
																								end
																							end
																						end
																					end
																				end

																				local enabled = tbl13.Enabled

																				if enabled then
																					if not (n64 > 1.5) then
																						local flag15 = tbl13.LethalMode == "Draw"

																						if not (flag15 and n64 > _G.KAMUI_Draw.time + 0.12) then
																							if tbl13.LethalMode == "Kiba" then
																								if _G.KAMUI_Kiba.total() + 0.05 < n64 then
																									if v45 then
																										v45:Destroy()
																									end

																									fn37()
																									flag2 = false
																									fn6()
																									connection4:Disconnect()
																									return
																								end
																							end

																							return
																						end
																					end
																				end

																				if v45 then
																					v45:Destroy()
																				end

																				fn37()
																				flag2 = false
																				fn6()
																				connection4:Disconnect()
																				return
																			end
																		end
																	end

																	if v45 then
																		v45:Destroy()
																	end

																	fn37()
																	flag2 = false
																	fn6()
																	if connection4 then
																		connection4:Disconnect()
																		return
																	end
																end

																connection4 = v26.Heartbeat:Connect(fn41)
																return
															end

															flag2 = false
															return
														end
													end
												end

												return
											end

											return
										end

										return
									end
								end
							end
						end

						local v43, v44, v45 = pairs(game.CoreGui:GetChildren())
						q_1 = 2
						t_1 = geniter({}, v43, v44, v45)

						for _, v46 in v43, v44, v45 do
							if v46.Name ~= "WOOjIEUI" then
								if v46.Name ~= "WOOjIEUI_Restore" then
									if v46.Name ~= "SkidwareUI" then
										if v46.Name ~= "VuxLethalUI" then
											if v46.Name ~= "FPSBoost_NoTextures" then
												continue
											end
										end
									end
								end
							end

							v46:Destroy()
						end
					end

					do
						do
							do
								do
									t_1 = t_0
									h_1 = h_0
									E_1 = E_0
									q_1 = q_0
									screenGui = Instance.new("ScreenGui")
									screenGui.Name = "WOOjIEUI"
									screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
									screenGui.ResetOnSpawn = false
									screenGui.Parent = game.CoreGui

									do
										local backgroundTransparency = 0.22

										local function fn36(arg)
											if arg:IsA("TextButton") then
												if arg ~= imageButton then
													if arg.Name ~= "RestoreButton" then
														if arg.Name ~= "MobileTrigger" then
															if arg.BackgroundTransparency < 1 then
																arg.BackgroundTransparency = backgroundTransparency
																return
															end
															return
														end

														return
													end

													return
												end

												return
											end
										end

										screenGui.DescendantAdded:Connect(function(descendant)
											task.defer(function()
												if descendant then
													if descendant.Parent then
														fn36(descendant)
														return
													end
												end
											end)
										end)
									end
								end

								do
									screenGui2 = Instance.new("ScreenGui")
									screenGui2.Name = "WOOjIEUI_Restore"
									screenGui2.ResetOnSpawn = false
									screenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
									screenGui2.Parent = game.CoreGui
									imageButton = Instance.new("ImageButton")
									imageButton.Name = "RestoreButton"
									imageButton.Size = UDim2.new(0, 34, 0, 34)
									imageButton.Position = UDim2.new(1, -50, 1, -70)
									imageButton.BackgroundTransparency = 1
									imageButton.BorderSizePixel = 0
									imageButton.AutoButtonColor = false
									imageButton.ClipsDescendants = true
									imageButton.Visible = false
									imageButton.Active = true
									imageButton.ZIndex = 100

									do
										local imageLabel = Instance.new("ImageLabel")
										imageLabel.Name = "RestoreImage"
										imageLabel.Parent = imageButton
										imageLabel.Size = UDim2.new(1, 0, 1, 0)
										imageLabel.Position = UDim2.new(0, 0, 0, 0)
										imageLabel.BackgroundTransparency = 1
										imageLabel.BorderSizePixel = 0
										imageLabel.Image = "rbxassetid://5661353340"
										imageLabel.ImageTransparency = 0
										imageLabel.ScaleType = Enum.ScaleType.Stretch
										imageLabel.Active = false
										imageLabel.ZIndex = 101
										local uiCorner = Instance.new("UICorner")
										uiCorner.CornerRadius = UDim.new(1, 0)
										uiCorner.Parent = imageLabel
									end
								end

								do
									local uiCorner = Instance.new("UICorner")
									uiCorner.CornerRadius = UDim.new(1, 0)
									uiCorner.Parent = imageButton
								end
							end

							imageButton.Parent = screenGui2

							do
								local flag12 = false
								local position = nil
								local position2 = nil
								local v44 = nil
								flag11 = false

								imageButton.InputBegan:Connect(function(input)
									if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
										if input.UserInputType ~= Enum.UserInputType.Touch then
											return
										end
									end

									flag12 = true
									flag11 = false
									position = input.Position
									position2 = imageButton.Position

									input.Changed:Connect(function()
										if input.UserInputState ~= Enum.UserInputState.End then
											return
										end
										flag12 = false
									end)
								end)

								imageButton.InputChanged:Connect(function(input)
									if input.UserInputType ~= Enum.UserInputType.MouseMovement then
										if input.UserInputType == Enum.UserInputType.Touch then
											v44 = input
										end
										return
									end

									v44 = input
								end)

								local inputChanged = UserInputService.InputChanged
								v42 = inputChanged
								connect = inputChanged.Connect

								fn35 = function(arg)
									if flag12 then
										if arg == v44 then
											local n55 = arg.Position - position

											if math.abs(n55.X) > 4 or math.abs(n55.Y) > 4 then
												flag11 = true
											end

											imageButton.Position = UDim2.new(position2.X.Scale, position2.X.Offset + n55.X, position2.Y.Scale, position2.Y.Offset + n55.Y)
										end
										return
									end
								end
							end
						end
					end
				end

				do
					local fn36

					do
						connect(v42, fn35)

						fn9 = function()
							imageButton.Visible = true
						end

						fn10 = function()
							imageButton.Visible = false
						end

						imageButton.MouseButton1Click:Connect(function()
							if flag11 then
								return
							end

							if fn32() then
								if frame10 then
									if _G.KAMUI_HideFX then
										if _G.KAMUI_HideFX.Busy then
											return
										end
									end

									local n55 = imageButton.AbsolutePosition.X + imageButton.AbsoluteSize.X * 0.5
									local n56 = imageButton.AbsolutePosition.Y + imageButton.AbsoluteSize.Y * 0.5
									fn10()
									_G.KAMUI_HideFX.show(n55, n56)
									return
								end

								screenGui.Enabled = true
								fn10()
								return
							end
						end)

						frame10 = Instance.new("Frame")
						frame10.Parent = screenGui
						frame10.Name = "MainFrame"
						frame10.BackgroundColor3 = tbl14.Background
						frame10.BackgroundTransparency = 0.15
						frame10.BorderSizePixel = 0
						frame10.Size = UDim2.new(0, 540, 0, 330)
						frame10.Position = UDim2.new(0.5, -270, 0.45, -165)
						frame10.Draggable = false
						frame10.Active = true
						frame10.ClipsDescendants = true

						do
							local n55 = 540
							local n56 = 330
							local n57 = 24
							local uiScale = Instance.new("UIScale")
							uiScale.Name = "WindowScale"
							uiScale.Parent = frame10

							local function fn37()
								local absoluteSize = screenGui.AbsoluteSize
								local currentCamera

								if absoluteSize.X == 0 or absoluteSize.Y == 0 then
									currentCamera = Workspace.CurrentCamera

									if currentCamera then
										absoluteSize = currentCamera.ViewportSize
										if absoluteSize then
											return absoluteSize
										end
									end

									return Vector2.new(1280, 720)
								end

								return absoluteSize
							end

							fn36 = function()
								local v43 = fn37()
								local scale = math.clamp(math.min((v43.X - n57) / n55, (v43.Y - n57) / n56), 0.55, 1)

								if math.abs(scale - uiScale.Scale) < 0.001 then
									if frame10:GetAttribute("ScaleInit") then
										return
									end
								end

								uiScale.Scale = scale
								frame10:SetAttribute("ScaleInit", true)

								if _G.KAMUI_HideFX then
									if _G.KAMUI_HideFX.Busy then
										return
									end
								end

								frame10.Position = UDim2.new(0.5, -(n55 / 2) * scale, 0.45, -(n56 / 2) * scale)
							end
						end
					end

					do
						fn36()
						screenGui:GetPropertyChangedSignal("AbsoluteSize"):Connect(fn36)

						do
							local currentCamera = Workspace.CurrentCamera

							if currentCamera then
								currentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(fn36)
							end
						end
					end
				end

				do
					local frame13 = Instance.new("Frame")
					frame13.Name = "RestoreFadeOverlay"
					frame13.Parent = screenGui
					frame13.Size = UDim2.new(1, 0, 1, 0)
					frame13.Position = UDim2.new(0, 0, 0, 0)
					frame13.BackgroundColor3 = tbl14.Background
					frame13.BackgroundTransparency = 1
					frame13.BorderSizePixel = 0
					frame13.Visible = false
					frame13.Active = false
					frame13.ZIndex = 200
				end
			end

			local textButton20, textButton21, flag11, udim2, tweenInfo, frame13, textButton22, textButton23

			do
				local textButton24, mutedText, fn35

				do
					do
						local frame14

						do
							do
								do
									fn11 = function(parent, arg)
										local uiCorner = Instance.new("UICorner")
										local udim = UDim.new
										uiCorner.CornerRadius = udim(0, arg or 8)
										uiCorner.Parent = parent
									end
								end

								fn11(frame10, 16)

								do
									local imageLabel = Instance.new("ImageLabel")
									imageLabel.Name = "BackgroundImage"
									imageLabel.Parent = frame10
									imageLabel.Size = UDim2.new(1, 0, 1, 0)
									imageLabel.Position = UDim2.new(0, 0, 0, 0)
									imageLabel.BackgroundTransparency = 1
									imageLabel.BorderSizePixel = 0
									imageLabel.Image = ""
									imageLabel.ImageTransparency = 0.86
									imageLabel.ScaleType = Enum.ScaleType.Crop
									imageLabel.Active = false
									imageLabel.Selectable = false
									imageLabel.ZIndex = 0
									fn11(imageLabel, 16)
								end
							end

							do
								frame10.BackgroundTransparency = 0
								uiStroke = Instance.new("UIStroke")
								uiStroke.Parent = frame10
								uiStroke.Color = Color3.new(0.15686275, 0.15686275, 0.16470589)
								uiStroke.Thickness = 1.2
								uiStroke2 = Instance.new("UIStroke")
								uiStroke2.Name = "GlowStroke"
								uiStroke2.Parent = frame10
								uiStroke2.Color = tbl14.Red
								uiStroke2.Thickness = 1.5
								uiStroke2.Transparency = 0.8
								frame10.BackgroundColor3 = tbl14.Background
								frame14 = Instance.new("Frame")
								frame14.Parent = frame10
								frame14.BackgroundColor3 = tbl14.BackgroundMedium
								frame14.BackgroundTransparency = 1
								frame14.BorderSizePixel = 0
								frame14.Size = UDim2.new(1, 0, 0, 36)
								fn11(frame14, 12)

								do
									local frame15 = Instance.new("Frame")
									frame15.Parent = frame14
									frame15.BackgroundColor3 = tbl14.BackgroundMedium
									frame15.BackgroundTransparency = 1
									frame15.BorderSizePixel = 0
									frame15.Size = UDim2.new(1, 0, 0, 8)
									frame15.Position = UDim2.new(0, 0, 1, -8)
								end
							end

							textLabel = Instance.new("TextLabel")
							textLabel.Parent = frame14
							textLabel.Text = "Kamui Client"
							textLabel.Size = UDim2.new(0, 150, 1, 0)
							textLabel.Position = UDim2.new(0, 12, 0, 0)
							textLabel.TextColor3 = tbl14.Text
							textLabel.BackgroundTransparency = 1
							textLabel.Font = Enum.Font.GothamBold
							textLabel.TextSize = 13
							textLabel.TextXAlignment = Enum.TextXAlignment.Left
							textLabel.TextColor3 = tbl14.BrightRed
							textLabel:SetAttribute("KamuiSkinned", true)

							do
								local tbl17 = {}
								E_1 = 1
								h_1 = 64
								t_1 = 1 - E_1
								t_1 = t_1 + E_1

								if t_1 <= h_1 then
									local v42 = t_1

									while true do
										tbl17[string.byte("ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/", v42)] = v42 - 1
										t_1 = t_1 + E_1

										if t_1 <= h_1 then
											v42 = t_1
										else
											t_1 = t_0
											h_1 = h_0
											E_1 = E_0
											q_1 = q_0

											fn12 = function(arg)
												local str3 = arg:gsub("[^%w%+/=]", "")
												local tbl18 = {}
												local n55 = 0
												E_1 = 4
												h_1 = #str3 + 0
												t_1 = 1 - E_1

												while true do
													t_1 = t_1 + E_1

													if t_1 <= h_1 then
														local v43 = t_1
														local exitTo = nil

														while true do
															local v44, v45, v46, v47 = string.byte(str3, v43, v43 + 3)
															local v48 = tbl17[v44]
															local v49 = tbl17[v45]

															if v46 then
																v46 = tbl17[v46]
															end
															v47 = v47 and tbl17[v47]

															local n56 = v48 * 262144 + v49 * 4096 + (v46 or 0) * 64 + (v47 or 0)
															n55 += 1
															tbl18[n55] = string.char(math.floor(n56 / 65536) % 256)

															if v46 then
																n55 += 1
																tbl18[n55] = string.char(math.floor(n56 / 256) % 256)

																if v47 then
																	n55 += 1
																	tbl18[n55] = string.char(n56 % 256)
																	t_1 = t_1 + E_1
																	if t_1 <= h_1 then
																		v43 = t_1
																		continue
																	end
																else
																	exitTo = 1
																	break
																end
															elseif v47 then
																n55 += 1
																tbl18[n55] = string.char(n56 % 256)
																t_1 = t_1 + E_1
																if t_1 <= h_1 then
																	v43 = t_1
																	continue
																end
															else
																exitTo = 1
																break
															end

															break
														end

														if exitTo == 1 then
															continue
														end
													end
													break
												end

												return table.concat(tbl18)
											end

											break
										end
									end
								else
									t_1 = t_0
									h_1 = h_0
									E_1 = E_0
									q_1 = q_0

									fn12 = function(arg)
										local str3 = arg:gsub("[^%w%+/=]", "")
										local tbl18 = {}
										local n55 = 0
										E_1 = 4
										h_1 = #str3 + 0
										t_1 = 1 - E_1

										while true do
											t_1 = t_1 + E_1

											if t_1 <= h_1 then
												local v42 = t_1
												local exitTo = nil

												while true do
													local v43, v44, v45, v46 = string.byte(str3, v42, v42 + 3)
													local v47 = tbl17[v43]
													local v48 = tbl17[v44]

													if v45 then
														v45 = tbl17[v45]
													end
													v46 = v46 and tbl17[v46]

													local n56 = v47 * 262144 + v48 * 4096 + (v45 or 0) * 64 + (v46 or 0)
													n55 += 1
													tbl18[n55] = string.char(math.floor(n56 / 65536) % 256)

													if v45 then
														n55 += 1
														tbl18[n55] = string.char(math.floor(n56 / 256) % 256)

														if v46 then
															n55 += 1
															tbl18[n55] = string.char(n56 % 256)
															t_1 = t_1 + E_1
															if t_1 <= h_1 then
																v42 = t_1
																continue
															end
														else
															exitTo = 1
															break
														end
													elseif v46 then
														n55 += 1
														tbl18[n55] = string.char(n56 % 256)
														t_1 = t_1 + E_1
														if t_1 <= h_1 then
															v42 = t_1
															continue
														end
													else
														exitTo = 1
														break
													end

													break
												end

												if exitTo == 1 then
													continue
												end
											end
											break
										end

										return table.concat(tbl18)
									end
								end
							end
						end

						do
							local png, png2

							do
								local function fn36(arg, arg3)
									local function fn37()
										local v42 = getcustomasset
										writefile(arg, fn12(arg3))
										return v42(arg)
									end

									local ok, result = pcall(fn37)

									if ok then
										if type(result) == "string" then
											if result ~= "" then
												return result
											end
											return nil
										end
									end

									return nil
								end

								_G.KAMUI_MusicIconAsset = fn36("KAMUI_music_sidebar_icon.png", "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAYAAADDPmHLAAAKt0lEQVR42u2dXaxUVxXHf2tmaKFQUCgFoQJFBaEFSgE1DW3SWFNN9MEQfTA+aEI19smXGg2JL0aTxqeqMemLSVOtkvigT9b4kTZobJV+cEtbPoq0fNmg5esCvXBnzvLhrA27p2dm7r0zZ858rH9yMpe555457P9/rb3W2mf2AofD4XA4HA6Hw+FwOBwOh8Mx/BAfgv6CqorxoiKiLoDhJxugEt4SkST6fQUgfs8FMBzWLUZsI+ecm4AVwDkReTsIoSgRuAB6RDaQZF26qs4CbgXWARuBrcAmE8AF4B/Aj0Xk+aJE4ALoEdl23jJgFXAXcLeRvhpY1OLyV4CvichvihCBC6BzsjWPFFVdBHwMWG+EbzGyl+ZdFkgiTsK1G0ANOA9sEZEj3RZBzSmdEdlZV/4BI3edWfYdwAZgCVCdAtmSc17gpw4sAHYC3+u20boA2kfkmhOkrTT3facRvtZcex6JjSmS3cpLK7Dd7jFxARQbkTcyQdpKs+yt5s43ALcBc3Mum9ghkZCqHd5quMfFwDwRGVdV6VaNoDaKZEdBmmbIXhK5723AGnPt81tYNhHhlYj4IgL2rsdstVEk2867zdKtbRakbTRrX9TEsjVDRHUYxqs2JIS3m7dvMWteZ9H4JuCjloNPJSKvMKSoDTj5ISWK5+2FZskbjOgQpN3aYUTe1VuPjlIFVht08lV1DvBFc+EbgY+bACoFROSdkh3HC+IeoAO3b+R/Anjc5vBmEXmlx/N2dgqq5pB9ETgBvGgZxX2RN3ABtLP89EVXAb8DPmTFkjiPl4Ij8rwpJJCd/cwJ4DjwGvAq8BxwGDguIpdUdZcJICkjsBxIDyAiqqrfNfIngVm90F7GlVdzvEoDeAs4ArxgpL9oZF/ICllVq8BNPgVM3/XPBz5jZFR7QHYlJw9X4DTwCnAA2Au8DhzIkm33Xo2uo6mO5aqqXnEBTK8YohbkLe9ScUQzR7XJdU+bZb9krvxl4N9hzT5nmqpG95tYpbGROW8eaYXPBTBNzAFuLDAivwC8Yda911z5IRE50YTsON5oGNlJ5rw5VnhaT1pt3Gp1idujKcUFMA0ipxOVJxFJeWSfAPYb2WPm0v8jIldzik5xoJeISD2H7Kp5qTXAZtJFo80W8d/shaDeIrbOCeCYWfQrwD+BQ8CbWbKNyFo0HSRm3fUcD7DUSA6LRmusHjG/TZpYepVxmAUQ8uq/A88Y4fuAU22CNCJXXs85bynp0u82c+WbSBeMBrKsPAoC2CUiz7aJyJsFaQvMmu+M5uy1ln5KG8seiEWjUZgCZttSb3i6phXZH+b6Qx6bSR/pWtakztDogmXHgnEBFISGiExawSiQPdvcdgjSwry9sg3ZcU2gOgOytZ/m/2EXQLCqG1R1hc3VG6OIfDkwr0WQFtcCOiFbW2QgZ+z3i1wAxQngZzbAU4nIO3Hl2TWBLNlXgKNWRHrJMpG9wDeBXeZlfC2gANwekdTIBGgzJbvdmsAV4JTVE16w7ONV0jWBi5nYIylzcEZBALGF1zokO29NIAFOAgeN6H+RrvYdFpHxnDQyjiHqHgP0biroBtmYZR81Nz5mFn5cRP6bQ3Yg+tq1w5c6VBVb2HIBlOQVprIm8I5Z9kEjeox0ta8Z2ZX4+vYwar2fB6I2YmS3isjPAm8ayWEd/yBwsslXv6o5ZDcGbXBGZQrIkj1BurT7uhG934K0Y03Kv+8jO++r3YOIURDAhM3bY3bsMws/LiKXRonsURNAWAJ+GNgtIpdbROQx4Q1GCKPgAY6KyGVbD9C8iHyUMQoCuCF8q3bUrHsqqIzA/7Enu225ABwuAIcLwOECcLgAHC4AhwvA4QJwuAAcLgCHC8DhAnC4ABwuAIcLwOECcLgAHC4AhwvA4QJwuAAcLgCHC8DhAnC4ABwuAIcLwOECcLgAHIXDm0cXhKgZ9TX047eUXQDdIzuvzXzeudc6jGjZe8S5ADomvpIatjR4f7vaGjA7GD/pDmLvmjCS6DwXwAASXyXdcSRs+jiXtBfQp0h7Eq8m7SmwMBLAVeC0qp4g3WhyP7CHkjuIugBm4OrDVjOqeg+wA/gcaSOJdkH1msy/z5DuYlZaQO4CmIa7D53JVfXTwHeABzLExXsQNbPseMPKhVM43wXQL+RbZ/JHgZ0RmWEH8tArcFqXLpN8F8D0yL8DeIq06UToM1Clsz3+S+8g7gKYGvlrgT9xvVH10IybVwJbB3xqfYp/PYzkuwDajI1V7h4h7TE0dOS7AFpYv4g0VHUJ8A2K61JeOmr9MuBRUCRNImXtsWE0gO2kHUGTPjAWHSoBRDt1x3Vzbfc3VmItmowgwnVc7whWtgAqRWQNtRIsvUJURrX3ZwGLuV4+nROJ4RzwP9LGTOMioqo63qNbntUPqZqNxSXg8sAKQFWrcctWVV0P3A/cY7n1LaT9/fI6d46T9u85rqp7TBBF9tkL4jvZB/l6qBr+VUQmo3EcDAHE9XNVnQN8CfgKcJ9ZehZJjju+2Y5VwL09iAnCtf9G2gPwBq53E+0lwtRzEngspKYDkwVYIUWtmPJl4DngCeBBIz94hFBZi5s6xc2dwjycWDpWKBl2vxXSnkJP22eV0Vwisc9+RESOWWqaDIQA4vq5qj4J7DZXH0iPS6nNevTFXiAIotYrS7Q6wPdt/u21CELd4Q/A7m67/kIFEJH/EdIS6lcjSw+k90Nw1dYLiMgY8K1IpEkPyX8DeIj39jjsbwFEJdSFwG+Bu+0/VB20wpOJoCoiTwLfjqaoekGEJGYoNdKehTtE5KTFUMlACMBuVkm7dt8FTDLAJVQLXqsi8hjwBdLmkmEaqnfBI2hEfFhS/j1wv4iMRc8h9D8scEJVH9QUdS0PDXt9IKShnaax9rpUVX+iquOZz6rb0VDVpMV9JZnzYxxQ1a9nx3NgEA3SU30kgM92QwDZa6jqelV91EhrRXbSRhTvqupfVHWnrTyiqpL3WHmRJc+uzP1WpVtA2o51NeWWUINL3Skiv+hWFB2qmdFzgfNI1wy2kz4UugJYBsxtck/ngBOkLeb3AM+KyL6cgllPUMTcvMCqemVX0MLnXy0gNWxEj4RftFrB00bgAmCJjcPiKL2dAE4D54G3ReRKVlSU0NuwCAHULfArdTayAZ0A9hZROYweCY/bxicict5Inkq8FC+GldLUsqsCsMF4B3iLdFFHS/ICod7wSxE5UGQknW0bH31LKM8DXsvn+yWyr3R5ICrm2v5MeeXTILpLwI9KSBtVRBI7Gpkjsd/3zXcEKwVYHsDj5gar9PZBjjj4e0JEjlpQNfJNosuoBTxsac5km7y4mwhp52FVXdzLdMqRXw/4aURMo2DyJ+31rKpuGchCyhAJQOzxrYqq/jBDUlKA1Tciy/+kk98/IhD7eYeqHsmQVu9ADI2cv/+Vqi7rVtXP0f3pYLGq/kBVTzUhM66lZ496k9q5quozqvr57Oc5+lAE9vNSVX1IVf+oqmdmaP2HVPXnqnpv5GUqHvDNIG3t5ZRAVEO391YA20g3V1gPLAc+CNwYpY/ngbOkD0e8BrwMjInIeLPrOvpQAFkhkJZNNef3s3nvQ5jjTc6r0mIvHkefCqCJGEIFT5uQHT8zmDQ7zzFgAmghius36EQ7HA6Hw+FwOBwOh8PhcDgcDkeH+D/HrNMyhUb08wAAAABJRU5ErkJggg==")
								png = fn36("KAMUI_logo_light.png", "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAYAAADDPmHLAAAR70lEQVR42u1da4xkR3U+51Tddz/G42Xt9QNsHCBEBhTsBGIUGAMCZOwQkqzFDx4B4+BAlIQIxSZKtGsISlCiPAQEG1CAODy8CyGOcMQSoU0ggAwGK8YYWK/Z9crD2t717Ex339v3UXVOfvTt9Xjxvrp7pmdm65NamhlN375d56vvfHWqbhWAg4ODg4ODg4ODg4ODg4ODg4ODg4ODg4ODg4ODg4ODg4ODg4ODg4ODg4ODg4ODg4ODg4ODg4ODg4ODw0aAiKCI0LKX2rFjh1r2O67374guzE8Eu24PBABBRD6N99LwffV7xRFg/QSeAAAR0R5LiE6nM1tV1eaAyKuMmVFKNYgoN2W5QIip9PuHZ57xjCPHXnPHjh1q69atAAC81smAZ3Dg1fIAHTx4MGlF0XM9z3thUVUvJoBLtOedb62dYWbNzInnedpUlZBSXULMSanFqqoeZuYDYRTdlff7PzQA987Ozi4t/5zt27fLzTffzI4AayHwO3YovPbao709TdMXEcA1iHi1rapnx41GBMwgzGCYwRoDIgIiAswsiIhEBEQESilQSgEiAhBB1usxIt7PIt/UiLvKbvcbrfPPP7yMcKeVWhwBJp/jCRGtiKii03mNEL0LEF8RRpFvyxKKsgQRGZADEeAJXzAIcp3nRY6qutSvISgIAtS+D6YsgZn3AtFnuSg+Hc3M/HRZelgzRMAzJPg0bPDukSMv97S+UXneqxQRZFkGImIREQERccw2ERGuSYJBEJAXBFDk+WER+Ywpik80zz77vqEiHOs7HAFWJvgaEc3Bgwc3bzrrrL+01l7naU1ZljEiCiKqlfpsZhYAYK21CqMIijxPEeA2rqoPRmedtb82oDBNNcANHnyFiLbb7V4aEH3Wi+Pn9RYXVzzwT3EfAgAWEXXcbEKZ5/Ms8oEoST46bTXADRx8QkROO53X+0HwYUI8L0tTQ0R6mrfFzNbzPB3EMRRZtqPf7d541pYt+6dFAtzIPT9dXLzBD4J/YmYsy9IqpdQyAzfN+xMAsEmjoY0xD9uieEfYbv+niOhaKcQRYMzg944cuT6M448Vec7MDEREa/Bejed5mrQuEeB3dRB8blheXi0S4AYLPiEiF0XxQgLYXZVlk60VRKS1es/MzESEfhCwMeZDYZLchIiFiOBqkIA2UPARACTLsqeDMV9ka1vWmDUdfAAAIiIRgSLPMUySP87T9POyZ0+AiLIak020gQRg0FhV9Y9+GF5U5rk9XdmXAVhELDNbEbHDn5f9zjJhI4E10qWlKoyi3+yfc85nRMRbDRLgBun9ChFtvrR0DXreHVVZ8ukM84ZBVUop3/OAiAA9D0Bk8EIcvKwFawwYa8EYY0UEEJGwLhNOyhckzabOut3b4nb77QBgYQUnlfQG6f28b9++UBBv0kphdXpunIMgUNrTkOd5ryiK/cL8Y+V5+xHxMSuSI3OARJuMMVtA5Be8ILgkCIJzdBBAkWVQVZWdFBEQUafdbpW022/Kut1HklbrT+t5BOsU4ERDvk7nt8Mw/EKWpnwq0s/M1vd95fs+ZFn2A0T8QlkUdxrEB84+++zu8XqciARLS0vna5GXkdYvQYCrwiTZUmQZGGMMIuoJfCchIusFgVRl+ca42dxx7CSWI8CTzZ/up+mdge+/sj8o8aqTBb/Raqmi35+31v5tYe0nl0/hAjxpTv9Jbz2WGNnCwtNVEFwvANcFUbQl7XSGi0LG8lfCLKQUaM/LgHnOT5K7l89pOAIsG/b1FhZegFp/G0SiU2hYm7RaqirL29PFxfeetWXLvqGSwBMregCePMv3ZMJt3z547dwJw17ZX1x8JnrejQDwVkL0yrIcWw2Y2cZJosqiuCtsNF4GABVMeMXReieAQkSb9XpvDn3/0+lJ5F9ETBTH2jDfGoThDQAAu3fv1nNzcyNX35ZPM9dEeCV53sf8ILi41+sZmgAJGq2W6qfptrjVet+kS8YbQgHSxcVPxElyXZZl5njGlpm50WpRkef/HSbJlZOeiVu+tGxhYeEZSRh+2Pf9q9NebywlqP2AKK37piyvTGZmvjvJVLCu6wCIyCKilNbPlkGQ6XiNqLXGot+fL/v9dy1//yTvZbjYZHZ29qFv3XXX64ui+Nek1dLMbMapEVhrQWudgFL/IHv2BJPsvLSOez8CADz+wAMJIM6wtXCCURiHSYLW2k+1Nm26f/fu3Xql5uBrEtDc3Jz99ne+89Y8y25vtNtaREYmARFRlqY2CsMr8nPPva4mPp3xCgAAsFDz4UQSqpRSeZp2hPmL27Zto7m5OV5pZQIAmJubsw/u3//mMs//LWk0NDPbcZSgqioRxPd0u93NAMCTqBKuewLMzs6CnFgOxfM8EJF9aVk+UK/OXfFJltpU4qWXXloWxtxQFsWDvu9TvWRslOtRWRQcxfHFSuS6+vp0xhPAWst4koAiAJiqemjz5s3FNDxKq9U6VFXVO4loSIyRCEhEWOa5AOLvdbvdc+p0g2ckAYYTJZs3b06tMQeVUidMBYhYfu9735vGfVoRUY2Zma9WxtwaNxqKmUdNQVSWpYRheJECeMUkYrjeFYBqItx/kigAIp532WWXTeX7bt++XUQELcC2ot8/4Ps+AQCPqAKDKQyRt919993eqNfZUIWgPE1/SxF9Mc/znysE1SYQAPHxIk1f3N68+ae1p+Jp3Gu6uPgHUZJ8KO31LBGpEa/FfhCAtfaqqNHYNU5xaL0rAAMAZEXxtcra+4MwxGNNFiKiMYbDMNwUN5s3TvFZPRYRNL3e5/pZ9pDv+2pUQygi4vk+ibWvBQDYuXPnGVsIkrrwsoQiOz3fx6dqVCJSaa9nteddX/T7N09yHH0697pz505qX3DB40T0Kc/3YVQziIhoqwoA8Yo9e/YE11577chmcCOsCGIRQSb6eJ5lB0/Ys0TAVtWvTutGt27dKgAAlciOPM9TQlQyAgkQkfI8F6X18y7csuUKGMgAnZEEGI63kySZF4B3K6WGz+/JMbIJqDUAwDem5X9q5cFms/kjAPivMI4BRk8D7IehDwCvrNkFZ6oCHB1vx83m7WVZvjdptxUA2GOUAIssAwH44VoYubAxd44+Ghw8rCrGgDHm+cv90BlJgOXj7bjV+uuqKLYlzaZWSpGIGBFhrTWxyKGKeUiAaZlBAQAoRb5T5HmPiNSIi0zJGAPa817w2GOPbRl1AelGWhUMUCuBH4bvy9P0naT14aTR0IhInucxAhzYu3fvQ2uBAET0MFs7rwdpaRQfgGVZClt7bqj1s0dNaxuKADhYLWNFhKJW66P9ovi1Ms9vUUrNqyAgtvb7l19+eVXPp8uUlEpEhGZmZo5orb/vBQGMscycwyjyPKUuGZUAGjYghp4AEfcCwO+nhw9/IGN+Efr+d6fc+5dxFZhF9o9ZXALyPKCqumTUa2xIAizzBMNVPw8DwMPHjBymjsrah8s8h1GXkyMigDFgjXnWqEaQYAOjXqXD9X5/aq3s6zes3BHiI8aYcYakaAZ7GD3nwIED0ShGcEMTYHmPR0S7Vnr+sCAkzAdJqRzryI3y1UQESOuZdrsdn9HDwPUIrZQd14/US+EiyfOZUYygI8A6Bw+Ew1dxPJICaNeEU8VYD3kgIjKziEgCzE9zKWCdwTKHwqzhiaeRRiEQCjOAGW3RsSPAdEYBWMv3BSzi1/5vKiMUR4DpjAKGEv403/MApliYcgSYIjytn6l9f5xS8GDgP1gFN5KCOBM4JfNeK8CFMNhlZDQHOXhuEIkokyg67BRgPdj+evevxcXFWWvtL1VlOVb+JyIAosIY03UKsD6AACA+4nOQ6JKqqmCczSSICJi5j4jDDS7EKcDaJwCIyOW+73tHt6cfvY4A1phuq9fruxSwTvK/iCgkugrH37xUFBFY5v14/vnZKJtLOgKsbv4nRJTewsJzBeDX835/rBiICKDvQxAEPx41no4AU5B/5XnXxFGUWGY7ztZyiAhiLRhrHxz1Gs4ErqL7BwC+7777fBB5vWUGHL/6h/00FWPtgZFNpAvN6mDnzp2EiHLxhRe+WnneL+eD7ezGkX/RWpMietQDuG+UEYBTgNXt/bJv376QiG7SWuuqLMfa6QsR2fM8lff7P45nZw8M/+YIsDZB9W6mV3ued0W9m+lYR9Yw82BBaFl+C+uHoEd5QtilgFXq/YcOHWoS4k31XgUTMZSmLEEA7h2LmS5Eq9L7OQmCPwmT5LJ+ltmxt5EVEd/3qSrLn2VF8b8Ag00o3ChgbY77bd7p/CJp/e48TXlCB1iwHwQqz/Ovb9q0aX6cjSOdAqys9OP8/HzMAB9RSrWNMTCJLeVFBI21QCJfWl5fcAqwtqAQ0eS93t8ESfLy3uKiHdf41cHnIAzJlOVP+lW1a6gIzgOsrd6vEdH0lpbepLS+Iet0zCSCP7x8/TzhV2dnZ5fGfc7REWDlgn+173m3VoMDqScWfESkPE0zYf70RByqC9kEgz/Yg9j0Fhdf5Wn9LyISMTNM6kwhEeE4jlEAvhG32/fUs39j7XbmPMCEe/7S449f5fv+DhFJyrLkCR9YiVVVMSF+aPgENIx5lpBTgAk48roKZ9IjR34niqLPM/PEgy8iNo5jMsbsDpJk13CIOe51nQKMF5Rh+dX20/QdiugjxhjF1vLEj6oVQWMMs8jfI6KZlK9wCjBa4Ono0fQHD27O0/Q2T+tbqrJEtpYnfVqpiNi40aDKmP9JWq2J9X6nAKMVd442ft7rXa2U+jvt+8/qdTo8PAF00p+LiFBVVUWIH6h7/8QI5hTg9PK8IKJdfPTRS/I0/SQg3gEAz0q7XUNEtBLBZ2YbN5vKGPP5qNn82qSPjkMX3lPv8XLgQJTPzLwFldoWhOG5vU5HalLQCn2+KKWEiI6IMS8JWq09MOGNrl0KOEGerxvadh955ByKojfkSr3N97znV1UFda/XK9mJRMSGSaKzbvd9Sbv9k0kfGecIcIKej4h8+PDhC5pRdL2IvDEIgmdaa6Hf79taFVa07ZjZNhoN3e/1vjr/6KO31nl/4lvcuxTwFD0fACTP8zlN9M/a8y4q+32oqsrW8kurcA/seR6iUvOVtS9OkmR+lDX/zgSObLpRwNo/1L5/UdrpFFVVCSKq1Qg+DI+vJQKT5++pg69WaoMrR4DjNYzITlsUICLeSrj740a/PtvYVNWfxzMzt9dnHNqV+jznAZ4i/QIA+NZ+JRPZ5/v+xbUC4ArLDlhrTaPd1nmafjn6ylc+KCIKVjD4TgGeOhCDFbYzMwtEdIcfhjDq0S6n8aHAzCZJEl3l+b1M9A7YupUBQHCFdw9xBDh+HgY25rN5v1+saO5HBDbGRnGsjbU/Mnl+TZIkP4NVOtjKEeCpVYBFBON77rlHmL8ZxTGO+Rj38YNvrY2TRAnAXlsUvxHPzh6oTd+qnGrmCHCCtsErrzQM8Ln6DBqcMMlArDVxHCtGfND0+6+NZmb2rkSxxxFgDDPIvd4d/Tw/UJ/7O7F8zMwmShItiHttv39V2G7vWe3gOwKc3AxS67zzDqkJm8Gh4bPG3FdZ++ppBd8R4BRhrf1M3u8XNAEzyMym0Wrpqqr+r5fnr42i6KfTCr4jwCmawTt37bqbmb8ZjmEGRYSZmRszM7osil1Hut3XzD5h+OzUvqML80kDpxDR9jqdt0dh+PH62T51mtcwvu9rQGQker/2/b9CxGLSc/tOAVbSDAL8e57nD3mep+AUZ+Vk0O1t0mhoInqQy/J1XhBsXyvBdwQ4HTPYah1Goi/5UQTMfNLRADNbpRQ2Wi1VluUdRbf70rDd/vLw6Jq1EHyXAk5dwgkRuUzTX7EiX2drg+O1nYiwiEij2VRlWR5mY/4iarVuWZ5O1lSxw4X31M2gF8d3M/PXoyj6OTNYmzwbBAE1mk1V5vl/FFn20qjVuqVeU4hrLfiOAKfZVvX6v9tY5GhlUETYMlvP86jRaCjLfG9Zlm8JGo3XtTZt+lH9xJCslQOrHEZPAwgAsLCw0E47nb1Fmpre4mJZZpmIMVJm2U/yNP2jQ4cONYf/P8nl2w5rZEgIANDvdt8vIlJmmeRp+oOs0/mzzvz8pmP/z2EDqkD9ms2z7ONFt/uGYY8fBn6tHE7psMrKsF4D//+L3/MPbYtFSAAAAABJRU5ErkJggg==")
								png2 = fn36("KAMUI_logo_accent.png", "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAYAAADDPmHLAAAJ/ElEQVR42u1dbYwdZRV+zr3bbpe0FFparJStFixLWQ0kYAykSkLAD4paP4LQFAWJv9SIMZFIjMZgqB9B43eiiVCM/gGiCS1NGmoNRBK1MZCQtrYUSIQi/YISt7R7Zx5/3HOyb8fb3budd+7M3HueZDN3d+/MnTvnOc8573m/gBqCpJBswjFYyBqe5DkkN5DcRHKJ/l/8SfWn8UPDLyP5HZJ7OIV7s+9z9IfhG+bV6vFfJ/lCYPiTJFsk95FcaErhT64/jD8UkOBOks8Fhm+RTPS1Hde7CvSf14+T3JIxfMpT0dLjVs8D+iTWKwm+TPJIB4/vhJTkcZJX2fn+NGua4ZNc0cHrZ8KkHu93AtRQ8oPXnyD50jRyP50CUM9d7Mlg/ST/LJIbO3j0bGBKcYcng/Uy/nKST3QZ67shwDaSTVeAehh/ZdC8m2R+pCTfIvlezwVmRqMs44tIQnIMwBYAqwG0AAxFuHwKYBjArW7eanv+eJDsxfD8TsngeZ4MVkgBAs8fB7AZwCiAJJLnG0RVYBTAR8tUOidAZ+NfmjF+EZk69XiLlpNTN3UF2vkkLyK5dxbFnRjJ4JWeDJaoAPrgSXIUwGMALi7Q8zslg58JQoOjlwQIkq8GgF8BGNNsv9nD77aO5CINP06CHitAU0RSAN8E8OGITb3ZJIMrAXzQk8HymnvrexTzs0hIntDXj4b35Ohd0reC5MuakCU9NHxItl0kr/ZxAr0zvmhf/nCmvt8Lw4cke5bkXV4MKk/67yqgyjfTWACS/KuOFJ6fVSRHD6RfFWCM5GH1yLRgr7fr79F8Ixw97D2CJcX+3/VA+s3rT5D8STgIxA1frvTfoMZpFVjhs1j/DMlrs/fgKE/+55DcXqD3h5L/C5LnuNRXy/tv7JCNxzQ+tb6/wb2+et4/VGCzz653iORH9DOH3Our5f1rCyr42PWOkvyAGd+ffPUKP1sL8H4z/gGS17jxq9vsu5LkhCpAGjHbT0keI3mdG78Y5K2QWQy+DcAI2r1vMeIy9VoJgDtE5AmSQyLScpNVSPr1uJDk7oxkx0r6vuKeX/3k7+bIxrfrbNG6grfxKxoCbODlxzO/I8I1jwD4oohMAqCI0E1VIQKQFBFJSb4dwJpI+QQ07jcAbBSR/TqS2Ef0Vlj+Pxmx6dcKunNHwkUiHNVtBVwR8V5EQ8B9InIcgLj0V5cAJstXR7qPRO9lB4CtJBsikrh5KkgANY6N8x+LWE84qd4/6WaptgJYXF4N4G0q2xLB+/8GYLslmG6a6ucAo5gaex8Dj6rs+/i9mhDg4kjt/iaAY2hPG4tVT3AUSADz+LFI7X4A2A7geZf/ihNADUSS8wC8M5MT5MHjaniX/5qEgBEA8yPJ/wkAO13+60EA8/azAZyVUwHM2Hv1xwlQIwVYCGBeBAUAgOdE5JjVF9wk9SDAIg0DMXKAlyLmEo4eESAs/pyp19r5z7sZ6keAGN5q1zjkZqgfAfLCFOQtAAc8AaxnCEgjqEGCdieQo2YEOAhgIpLnevJXQwJMRPRcL/3WiADm7W8AOB5BARoA5rgZ6qkAR3PKPrWWsKxKoSBYYKLhBMhard0RJCJyAsDunApg551fpQciIhSRREc9N/qdCI0c5/wrQlMQAC6siufr8SJdZGqliKRKhKYT4P+xP5J0r9SHX3YdwL7HNwBsAvA0yQdIXqbLzPowdfUQmxG8JliJM88UsN0kzw29sETvn0Py75lpbq+T/Kp994EnQfCwlpJ8MbNLx5ns7PEmyXeH5CqR1O8ieTAgaLj+4H36nr4KB7N+4EEi+BqAf+ZoywvalcD5AN5XcksgHOm8GFNT1IY0NLUA3E3y2xoOmgNLgMx5z0a6j7XqhWUXhcaDJmpIjqaS4Fskb7OcwPMA8v26aleaYxUQ6uoi42WFgeD7TLfMjS1R9x+So/2y+HSeziAAeBrAMzjz+QEWBkYwNc28zIf6lxmeVQJgKYAv6OilgVYBmyF8f84ZwkmwzduSsjwrUIGfdaECpbdcqlAHMGxWz5Ac95CgPdNofZmepcb8IYDXNO6zw70SwCUAro/4DOtHgGAPnh0AtgWGPNMsnAC+RnJZSUmWrURyAFNVTk4T/q6Z5j0DowA2jfu3OeO3tQAuAPDdknOBFMCrXbxvtY5kTgeZAKmqwJ/RHtyZZ7JoUxXkdpJrS25vD3dRMzhfaxi1zgNyEcDitYgcRHtbuLw1fTv/5yWGgnkAVnR5rwPbDOykAg+gPcMnT0HHzh0F8GuSI9Yt24NnIfo5lyDuvMf+JkCgAocAfD+CCljV7UYAvyc53KMuWYvnnwKwIGfLZiDrAg2Sc0nuiLRymHXEPExyOKw9FFgDuJzkqzPsdWR1iydtBVPvJj71IV6hCzzH2DDKSLCN5CojQcyQYCuR6vGpLlY9tXv6Tfi9HTilOnh3xPUD7YH/m+RNGcM1ctyrBPfbIPlgl/ds5PhskapUVwJIsHfQkwUsIpmSfIjk6kzoac40WMNKzPb+4O9jJP80y3udIHm5K8DM8fSNHANGptsZ9DDJH1lYOE0+0gx+Gh3es5TkPcEAkFaXRExJPq4k99g/Awk+pt3FrYgbSYSGOkTyDyS/RPIykgunuae5avQ1JH+gG01ylp5vBLylX+RfCiRBUws59wK4B3G3jre5iaEBXgfwIoB9aJdyD6M9e2kegCVa3FkFYHlQ6bNl6bp5Dol+3lMAPoT2xJjar2ReJAEkMNAvAdwZmQQhEWSWNY0kxzk3icgWI7grwMwksILTJgC3AphUEsT+bAY/033XMynhmvc/AuDT7fpXfyxnV3gSE5BgCMBDAG4OjFSHJMoGiO4DcC2AV4IKaO1ReBMmeFAtABsAbFQVsOFgVTe+aH6xTkRehi9jn6tGYHMK1mlbmpmx91VCElQzP+dFn3gksPr5dST3B82wpELGbwXHz7vxC2gi6vECkpsyZd+0ZOOf1OMLwT7FXu0rigT6+vZgmllZRAhVaGfY+eTWKjYkWNVwOckf62RM9ig0pJnPmCT5U5KL9Z58w8oS1GAVye+RfCWTkLUidTGnwfVCPEZyTXAfLvslqEFIhAu1s2bXaeS6lSFFuHF1+HuSeW+I4yT/SPKGoIUyUDuVSgWJ0NC2dqK/L0J7DP71aG9SOY7py8kz7WH0XwC70N6hZLOI/CMoWA3chhVSZUXA1LwD+9sCAO8BcCmAqwC8A+3OnXPRnl+4AFN7EExowemoVu/2or0x1U4Ae3Rvwo6f4wSoIBG0qph0+P/ZAM5T4y8CMFe9/E0lwWEROXKavIODvkVNrWKdyTSmRh533R1roWW25zkB6kOK8PswkxPADe5wOBwOh8PhcDgcDofD4XA4HA6Hw+FwOBwOh8PhcDgcDofD4XA4HA6Hw+FwOBwOh8PhqD3+B9kvidxZNAirAAAAAElFTkSuQmCC")
							end

							do
								local v42 = _G
								_G.KAMUI_LogoLight = png
								v42.KAMUI_LogoAccent = png2
							end

							if png then
								if png2 then
									do
										local function createImageLabel(name, image, imageColor3)
											local imageLabel = Instance.new("ImageLabel")
											imageLabel.Name = name
											imageLabel.Parent = frame14
											imageLabel.BackgroundTransparency = 1
											imageLabel.BorderSizePixel = 0
											imageLabel.Image = image
											imageLabel.ImageColor3 = imageColor3
											imageLabel.ScaleType = Enum.ScaleType.Fit
											imageLabel.Size = UDim2.new(0, 20, 0, 20)
											imageLabel.Position = UDim2.new(0, 12, 0.5, -10)
											return imageLabel
										end

										createImageLabel("LogoLight", png, Color3.new(1, 1, 1))
										createImageLabel("LogoAccent", png2, tbl14.BrightRed)
									end

									textLabel.Position = UDim2.new(0, 38, 0, 0)
								end
							end
						end

						textButton20 = Instance.new("TextButton")
						textButton20.Parent = frame14
						textButton20.Text = "?"
						textButton20.Size = UDim2.new(0, 22, 0, 22)
						textButton20.Position = UDim2.new(1, -76, 0.5, -11)
						textButton20.BackgroundColor3 = tbl14.DarkRed
						textButton20.TextColor3 = tbl14.Text
						textButton20.Font = Enum.Font.GothamBold
						textButton20.TextSize = 13
						fn11(textButton20, 4)
						textButton21 = Instance.new("TextButton")
						textButton21.Parent = frame14
						textButton21.Text = "-"
						textButton21.Size = UDim2.new(0, 22, 0, 22)
						textButton21.Position = UDim2.new(1, -50, 0.5, -11)
						textButton21.BackgroundColor3 = tbl14.DarkRed
						textButton21.TextColor3 = tbl14.Text
						textButton21.Font = Enum.Font.GothamBold
						textButton21.TextSize = 13
						fn11(textButton21, 4)
						textButton24 = Instance.new("TextButton")
						textButton24.Parent = frame14
					end

					textButton24.Text = "×"
					textButton24.Size = UDim2.new(0, 22, 0, 22)
					textButton24.Position = UDim2.new(1, -24, 0.5, -11)
					textButton24.BackgroundColor3 = tbl14.DarkRed
					textButton24.TextColor3 = tbl14.Text
					textButton24.Font = Enum.Font.GothamBold
					textButton24.TextSize = 13
					fn11(textButton24, 4)
					mutedText = tbl14.MutedText

					do
						local tweenInfo2 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

						fn35 = function(arg, arg2, backgroundColor3, arg4, arg5)
							arg.BackgroundColor3 = backgroundColor3
							arg.BackgroundTransparency = 1
							arg.AutoButtonColor = false
							arg.TextColor3 = mutedText
							arg.Font = Enum.Font.GothamMedium
							local uiCorner = arg:FindFirstChildOfClass("UICorner")

							if uiCorner then
								uiCorner.CornerRadius = UDim.new(0, 6)
							end

							local mouseEnter = arg.MouseEnter
							local v42 = mouseEnter
							local connect = mouseEnter.Connect

							local function fn36()
								TweenService:Create(arg, tweenInfo2, { TextColor3 = arg2, BackgroundTransparency = arg4 }):Play()
								if arg5 then
									TweenService:Create(arg5, tweenInfo2, { BackgroundColor3 = arg2 }):Play()
									return
								end
							end

							connect(v42, fn36)
							local mouseLeave = arg.MouseLeave
							local v43 = mouseLeave
							local connect2 = mouseLeave.Connect

							local function fn37()
								TweenService:Create(arg, tweenInfo2, { TextColor3 = mutedText, BackgroundTransparency = 1 }):Play()
								if arg5 then
									TweenService:Create(arg5, tweenInfo2, { BackgroundColor3 = mutedText }):Play()
									return
								end
							end

							connect2(v43, fn37)
						end
					end
				end

				local tweenInfo2

				do
					do
						textButton21.Text = ""

						do
							local frame14 = Instance.new("Frame")
							frame14.Name = "Line"
							frame14.Parent = textButton21
							frame14.AnchorPoint = Vector2.new(0.5, 0.5)
							frame14.Position = UDim2.new(0.5, 0, 0.5, 0)
							frame14.Size = UDim2.new(0, 10, 0, 2)
							frame14.BackgroundColor3 = mutedText
							frame14.BorderSizePixel = 0
							frame14.Active = false
							local uiCorner = Instance.new("UICorner")
							uiCorner.CornerRadius = UDim.new(0, 1)
							uiCorner.Parent = frame14
							textButton24.TextSize = 16
							fn35(textButton20, tbl14.Text, tbl14.DarkRed, 0.55)
							fn35(textButton21, tbl14.Text, tbl14.DarkRed, 0.55, frame14)
						end
					end

					do
						fn35(textButton24, tbl14.BrightRed, tbl14.Red, 0.82)

						do
							local n55 = 0

							_G.KAMUI_DestroyClick = function()
								local now2 = tick()

								if now2 - n55 <= 5 then
									fn34()

									if connection then
										connection:Disconnect()
										connection = nil
									end

									if type(_G.KAMUI_FPSTreeCleanup) == "function" then
										pcall(_G.KAMUI_FPSTreeCleanup)
										_G.KAMUI_FPSTreeCleanup = nil
									end

									if flag5 then
										flag5 = false

										if connection2 then
											connection2:Disconnect()
											connection2 = nil
										end

										if connection3 then
											connection3:Disconnect()
											connection3 = nil
										end

										local function fn36()
											Lighting.GlobalShadows = tbl9.GlobalShadows
											Lighting.Brightness = tbl9.Brightness
											Lighting.Ambient = tbl9.Ambient
											Lighting.FogEnd = tbl9.FogEnd
											Lighting.FogStart = tbl9.FogStart
											Lighting.FogColor = tbl9.FogColor
											Lighting.EnvironmentDiffuseScale = tbl9.EnvDiff
											Lighting.EnvironmentSpecularScale = tbl9.EnvSpec
											Lighting.ClockTime = tbl9.ClockTime
											Lighting.GeographicLatitude = tbl9.GeoLat
										end

										pcall(fn36)
										E_1 = -1
										h_1 = 1
										t_1 = #tbl3 - E_1
										t_1 = t_1 + E_1

										if t_1 >= h_1 then
											local v42 = t_1

											while true do
												local v43 = tbl3[v42]

												pcall(function()
													v43.obj[v43.prop] = v43.old
												end)

												table.remove(tbl3, v42)
												t_1 = t_1 + E_1

												if t_1 >= h_1 then
													v42 = t_1
												else
													break
												end
											end
										end

										t_1 = t_0
										h_1 = h_0
										E_1 = E_0
										local v42, v43, v44 = ipairs(tbl4)
										t_1 = geniter({}, v42, v43, v44)
										local t164_224_d1_1 = table.pack(t_1())

										if t164_224_d1_1[1] then
											local v45 = t164_224_d1_1[3]
											local v46 = pcall

											local function fn37()
												if v45.obj then
													if v45.obj.Parent then
														v45.obj.Material = v45.old
														return
													end
												end
											end

											while true do
												v46(fn37)
												local v47 = table.pack(t_1())

												if v47[1] then
													local v48 = v47[3]
													v46 = pcall

													fn37 = function()
														if v48.obj then
															if v48.obj.Parent then
																v48.obj.Material = v48.old
																return
															end
														end
													end
												else
													break
												end
											end
										end

										t_1 = t_0
										h_1 = h_0
										E_1 = E_0
										table.clear(tbl4)

										pcall(function()
											Workspace.Terrain.WaterWaveSize = 0.15
											Workspace.Terrain.WaterWaveSpeed = 0.5
											Workspace.Terrain.WaterReflectance = 0.5
											Workspace.Terrain.Decoration = true
										end)

										pcall(function()
											local automatic = Enum.QualityLevel.Automatic
											settings().Rendering.QualityLevel = automatic
										end)
									end

									if type(_G.KAMUI_EvasiveCleanup) == "function" then
										pcall(_G.KAMUI_EvasiveCleanup)
										_G.KAMUI_EvasiveCleanup = nil
									end

									flag6 = false

									if tbl16 then
										tbl16:Disconnect()
										tbl16 = nil
									end

									fn24()
									table.clear(tbl7)

									table.clear(tbl8)

									local function fn36()
										if _G.KAMUI_FakeLagRestore then
											_G.KAMUI_FakeLagRestore()
										end

										local fakeLagButton = screenGui2:FindFirstChild("FakeLagButton")
										if fakeLagButton then
											fakeLagButton:Destroy()
											return
										end
									end

									pcall(fn36)

									local function fn37()
										local mobileTrigger = screenGui2:FindFirstChild("MobileTrigger")
										if mobileTrigger then
											mobileTrigger:Destroy()
											return
										end
									end

									pcall(fn37)

									if type(_G.KAMUI_AvatarSpoofCleanup) == "function" then
										pcall(_G.KAMUI_AvatarSpoofCleanup)
										_G.KAMUI_AvatarSpoofCleanup = nil
									end

									if type(_G.KAMUI_FlyCleanup) == "function" then
										pcall(_G.KAMUI_FlyCleanup)
									end

									local kamuiCombat = _G.KAMUI_Combat

									if kamuiCombat then
										kamuiCombat.Enabled = false
										kamuiCombat.Block = false

										if kamuiCombat.StopCatchLock then
											pcall(kamuiCombat.StopCatchLock)
										end

										if kamuiCombat.StopBlockLock then
											pcall(kamuiCombat.StopBlockLock)
										end
									end

									if type(_G.KAMUI_M1CatchCleanup) == "function" then
										pcall(_G.KAMUI_M1CatchCleanup)
									end

									if type(_G.KAMUI_BlockCleanup) == "function" then
										pcall(_G.KAMUI_BlockCleanup)
									end

									local m1CatchManualButton = screenGui2:FindFirstChild("M1CatchManualButton")

									if m1CatchManualButton then
										m1CatchManualButton:Destroy()
									end

									screenGui:Destroy()
									return
								end

								n55 = now2
								game:GetService("StarterGui"):SetCore("SendNotification", { Title = "KAMUI Client", Text = "Click '×' again to destroy script.", Duration = 5 })
							end
						end
					end

					textButton24.MouseButton1Click:Connect(_G.KAMUI_DestroyClick)
					flag11 = false
					udim2 = UDim2.new(0, 540, 0, 330)
					tweenInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
					tweenInfo2 = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
					frame13 = Instance.new("Frame")
					frame13.Name = "MiniPill"
					frame13.Parent = frame10
					frame13.Size = UDim2.new(1, 0, 1, 0)
					frame13.BackgroundColor3 = tbl14.BackgroundLight
					frame13.BackgroundTransparency = 0
					frame13.BorderSizePixel = 0
					frame13.Visible = false
					frame13.Active = false
					frame13.ZIndex = 50
					fn11(frame13, 18)

					do
						local uiStroke3 = Instance.new("UIStroke")
						uiStroke3.Parent = frame13
						uiStroke3.Color = Color3.new(0.22745098, 0.039215688, 0.05882353)
						uiStroke3.Thickness = 1
					end
				end

				do
					do
						local frame14 = Instance.new("Frame")
						frame14.Name = "StatusDot"
						frame14.Parent = frame13
						frame14.Size = UDim2.new(0, 7, 0, 7)
						frame14.Position = UDim2.new(0, 14, 0.5, -3)
						frame14.BackgroundColor3 = tbl14.BrightRed
						frame14.BorderSizePixel = 0
						frame14.ZIndex = 51
						fn11(frame14, 100)
					end

					do
						local textLabel9 = Instance.new("TextLabel")
						textLabel9.Name = "PillName"
						textLabel9.Parent = frame13
						textLabel9.Position = UDim2.new(0, 29, 0, 0)
						textLabel9.Size = UDim2.new(0, 52, 1, 0)
						textLabel9.BackgroundTransparency = 1
						textLabel9.Text = "KAMUI"
						textLabel9.TextColor3 = tbl14.Text
						textLabel9.Font = Enum.Font.GothamMedium
						textLabel9.TextSize = 12
						textLabel9.TextXAlignment = Enum.TextXAlignment.Left
						textLabel9.ZIndex = 51
					end
				end

				do
					local textLabel9 = Instance.new("TextLabel")
					textLabel9.Name = "PillSub"
					textLabel9.Parent = frame13
					textLabel9.Position = UDim2.new(0, 84, 0, 0)
					textLabel9.Size = UDim2.new(1, -150, 1, 0)
					textLabel9.BackgroundTransparency = 1
					textLabel9.Text = "Client"
					textLabel9.TextColor3 = tbl14.MutedText
					textLabel9.Font = Enum.Font.Gotham
					textLabel9.TextSize = 11
					textLabel9.TextXAlignment = Enum.TextXAlignment.Left
					textLabel9.TextTruncate = Enum.TextTruncate.AtEnd
					textLabel9.ZIndex = 51
				end

				textButton22 = Instance.new("TextButton")
				textButton22.Name = "PillExpand"
				textButton22.Parent = frame13
				textButton22.Size = UDim2.new(0, 24, 0, 24)
				textButton22.Position = UDim2.new(1, -62, 0.5, -12)
				textButton22.BackgroundColor3 = tbl14.DarkRed
				textButton22.AutoButtonColor = false
				textButton22.Text = ""
				textButton22.ZIndex = 52
				fn11(textButton22, 12)

				do
					local frame14 = Instance.new("Frame")
					frame14.Name = "Icon"
					frame14.Parent = textButton22
					frame14.AnchorPoint = Vector2.new(0.5, 0.5)
					frame14.Position = UDim2.new(0.5, 0, 0.5, 0)
					frame14.Size = UDim2.new(0, 9, 0, 9)
					frame14.BackgroundTransparency = 1
					frame14.ZIndex = 53
					fn11(frame14, 2)
					local uiStroke3 = Instance.new("UIStroke")
					uiStroke3.Parent = frame14
					uiStroke3.Color = tbl14.Text
					uiStroke3.Thickness = 1.5
				end

				textButton22.MouseEnter:Connect(function()
					TweenService:Create(textButton22, tweenInfo2, { BackgroundColor3 = Color3.new(0.36078432, 0.047058824, 0.07058824) }):Play()
				end)

				textButton22.MouseLeave:Connect(function()
					TweenService:Create(textButton22, tweenInfo2, { BackgroundColor3 = tbl14.DarkRed }):Play()
				end)

				textButton23 = Instance.new("TextButton")
				textButton23.Name = "PillClose"
				textButton23.Parent = frame13
				textButton23.Size = UDim2.new(0, 24, 0, 24)
				textButton23.Position = UDim2.new(1, -32, 0.5, -12)
				textButton23.BackgroundTransparency = 1
				textButton23.AutoButtonColor = false
				textButton23.Text = "×"
				textButton23.TextColor3 = tbl14.MutedText
				textButton23.Font = Enum.Font.GothamMedium
				textButton23.TextSize = 16
				textButton23.ZIndex = 52

				textButton23.MouseEnter:Connect(function()
					TweenService:Create(textButton23, tweenInfo2, { TextColor3 = tbl14.BrightRed }):Play()
				end)

				textButton23.MouseLeave:Connect(function()
					TweenService:Create(textButton23, tweenInfo2, { TextColor3 = tbl14.MutedText }):Play()
				end)
			end

			do
				do
					local frame14

					do
						do
							local function fn35(arg)
								flag11 = arg
								local uiCorner = frame10:FindFirstChildOfClass("UICorner")

								if arg then
									frame13.Visible = true
									TweenService:Create(frame10, tweenInfo, { Size = UDim2.new(0, 270, 0, 36) }):Play()
									if uiCorner then
										TweenService:Create(uiCorner, tweenInfo, { CornerRadius = UDim.new(0, 18) }):Play()
										return
									end
								else
									frame13.Visible = false
									TweenService:Create(frame10, tweenInfo, { Size = udim2 }):Play()
									if uiCorner then
										TweenService:Create(uiCorner, tweenInfo, { CornerRadius = UDim.new(0, 16) }):Play()
										return
									end
								end
							end

							textButton21.MouseButton1Click:Connect(function()
								fn35(not flag11)
							end)

							textButton22.MouseButton1Click:Connect(function()
								fn35(false)
							end)
						end

						textButton23.MouseButton1Click:Connect(function()
							if _G.KAMUI_DestroyClick then
								_G.KAMUI_DestroyClick()
								return
							end
						end)

						frame14 = Instance.new("Frame")
						frame14.Parent = frame10
						frame14.Size = UDim2.new(0.9, 0, 0.7, 0)
						frame14.Position = UDim2.new(0.05, 0, 0.2, 0)
						frame14.BackgroundColor3 = tbl14.BackgroundLight
						frame14.BackgroundTransparency = 0.05
						frame14.Visible = false
						frame14.ZIndex = 20
						fn11(frame14, 10)

						do
							local uiStroke3 = Instance.new("UIStroke")
							uiStroke3.Parent = frame14
							uiStroke3.Color = Color3.new(0.22745098, 0.039215688, 0.05882353)
							uiStroke3.Thickness = 1
						end
					end

					local textLabel9

					do
						textLabel9 = Instance.new("TextLabel")
						textLabel9.Parent = frame14
						textLabel9.Size = UDim2.new(1, -30, 0, 30)
						textLabel9.Position = UDim2.new(0, 10, 0, 5)
						textLabel9.BackgroundTransparency = 1
						textLabel9.TextColor3 = tbl14.Text
						textLabel9.Font = Enum.Font.GothamBold
						textLabel9.TextSize = 12
						textLabel9.TextXAlignment = Enum.TextXAlignment.Left
						textLabel9.ZIndex = 21

						do
							local textButton24 = Instance.new("TextButton")
							textButton24.Parent = frame14
							textButton24.Size = UDim2.new(0, 22, 0, 22)
							textButton24.Position = UDim2.new(1, -30, 0, 8)
							textButton24.BackgroundColor3 = tbl14.DarkRed
							textButton24.TextColor3 = tbl14.Text
							textButton24.Text = "×"
							textButton24.Font = Enum.Font.GothamBold
							textButton24.TextSize = 12
							textButton24.ZIndex = 25
							fn11(textButton24, 6)
							textButton24.BackgroundTransparency = 1
							textButton24.AutoButtonColor = false
							textButton24.TextColor3 = tbl14.MutedText
							textButton24.TextSize = 16

							textButton24.MouseEnter:Connect(function()
								local tbl17 = { TextColor3 = tbl14.BrightRed }
								TweenService:Create(textButton24, TweenInfo.new(0.15), tbl17):Play()
							end)

							textButton24.MouseLeave:Connect(function()
								local tbl17 = { TextColor3 = tbl14.MutedText }
								TweenService:Create(textButton24, TweenInfo.new(0.15), tbl17):Play()
							end)

							textButton24.MouseButton1Click:Connect(function()
								frame14.Visible = false
							end)
						end
					end

					local scrollingFrame7 = Instance.new("ScrollingFrame")
					scrollingFrame7.Parent = frame14
					scrollingFrame7.Size = UDim2.new(1, 0, 1, 0)
					scrollingFrame7.Position = UDim2.new(0, 0, 0, 0)
					scrollingFrame7.BackgroundTransparency = 1
					scrollingFrame7.CanvasSize = UDim2.new(0, 0, 0, 0)
					scrollingFrame7.ScrollBarThickness = 0
					scrollingFrame7.ZIndex = 21
					local uiListLayout = Instance.new("UIListLayout")
					uiListLayout.Parent = scrollingFrame7
					uiListLayout.Padding = UDim.new(0, 6)
					uiListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
					uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
					uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center

					textButton20.MouseButton1Click:Connect(function()
						frame14.Visible = true
						textLabel9.Text = ""
						local v42, v43, v44 = pairs(scrollingFrame7:GetChildren())
						t_1 = geniter({}, v42, v43, v44)
						local t55_25_d1_1 = table.pack(t_1())
						local n57, fn35

						if t55_25_d1_1[1] then
							local v45 = t55_25_d1_1[3]

							while true do
								if v45:IsA("GuiObject") then
									v45:Destroy()
								end
								local t12_48_d1_1 = table.pack(t_1())
								if t12_48_d1_1[1] then
									v45 = t12_48_d1_1[3]
									continue
								end
								break
							end
						end
						fn35 = function(layoutOrder, arg2)
							local frame15 = Instance.new("Frame")
							frame15.Name = "Spacer" .. layoutOrder
							frame15.Parent = scrollingFrame7
							frame15.LayoutOrder = layoutOrder
							frame15.Size = UDim2.new(1, 0, 0, arg2)
							frame15.BackgroundTransparency = 1

							frame15.BorderSizePixel = 0
							return 254510249, frame15
						end

						local textLabel10 = Instance.new("TextLabel")
						textLabel10.Name = "Wordmark"
						textLabel10.Parent = scrollingFrame7
						textLabel10.LayoutOrder = 1
						textLabel10.Size = UDim2.new(1, 0, 0, 32)
						textLabel10.BackgroundTransparency = 1
						textLabel10.TextColor3 = tbl14.Red
						textLabel10.Font = Enum.Font.GothamBold
						textLabel10.TextSize = 26
						textLabel10.Text = "KAMUI"
						textLabel10.ZIndex = 22
						local textLabel11 = Instance.new("TextLabel")
						textLabel11.Name = "Subtitle"
						textLabel11.Parent = scrollingFrame7
						textLabel11.LayoutOrder = 2
						textLabel11.Size = UDim2.new(1, 0, 0, 16)
						textLabel11.BackgroundTransparency = 1
						textLabel11.TextColor3 = tbl14.MutedText

						textLabel11.Font = Enum.Font.Gotham
						textLabel11.TextSize = 11
						textLabel11.Text = "Client"
						textLabel11.ZIndex = 22
						local v45 = fn35(3, 2)
						local frame15 = Instance.new("Frame")
						frame15.Name = "Divider"
						frame15.Parent = scrollingFrame7
						frame15.LayoutOrder = 4
						frame15.Size = UDim2.new(0, 28, 0, 2)
						frame15.BackgroundColor3 = tbl14.Red
						frame15.BorderSizePixel = 0
						frame15.ZIndex = 22
						fn35(5, 8)
						local frame16 = Instance.new("Frame")
						frame16.Name = "LinkPill"
						frame16.Parent = scrollingFrame7
						frame16.LayoutOrder = 6
						frame16.Size = UDim2.new(0, 300, 0, 40)
						frame16.BackgroundColor3 = tbl14.BackgroundMedium
						frame16.BorderSizePixel = 0
						frame16.ZIndex = 22
						fn11(frame16, 8)
						local uiStroke3 = Instance.new("UIStroke")
						uiStroke3.Parent = frame16
						uiStroke3.Color = Color3.new(0.13725491, 0.13725491, 0.14901961)
						uiStroke3.Thickness = 1
						local textLabel12 = Instance.new("TextLabel")

						textLabel12.Name = "Link"
						textLabel12.Parent = frame16
						textLabel12.Position = UDim2.new(0, 14, 0, 0)
						textLabel12.Size = UDim2.new(1, -96, 1, 0)
						textLabel12.BackgroundTransparency = 1
						textLabel12.TextColor3 = tbl14.Text
						textLabel12.Font = Enum.Font.Gotham
						textLabel12.TextSize = 12
						textLabel12.TextXAlignment = Enum.TextXAlignment.Left
						textLabel12.Text = "discord.gg/kNRaYv5WxU"
						textLabel12.ZIndex = 23
						local textButton24 = Instance.new("TextButton")
						textButton24.Name = "CopyDiscord"
						textButton24.Parent = frame16
						textButton24.Size = UDim2.new(0, 70, 0, 28)
						textButton24.Position = UDim2.new(1, -76, 0.5, -14)
						textButton24.BackgroundColor3 = tbl14.Red
						textButton24.AutoButtonColor = false
						textButton24.TextColor3 = tbl14.Text
						textButton24.Font = Enum.Font.GothamSemibold
						textButton24.TextSize = 11
						textButton24.Text = "Copy"
						textButton24.ZIndex = 24
						fn11(textButton24, 6)
						local mouseEnter = textButton24.MouseEnter
						local v46 = mouseEnter
						local connect = mouseEnter.Connect

						local function fn36()
							local tbl17 = { BackgroundColor3 = tbl14.BrightRed }
							TweenService:Create(textButton24, TweenInfo.new(0.15), tbl17):Play()
						end

						connect(v46, fn36)
						local mouseLeave = textButton24.MouseLeave
						local v47 = mouseLeave
						local connect2 = mouseLeave.Connect

						local function fn37()
							local tbl17 = { BackgroundColor3 = tbl14.Red }
							TweenService:Create(textButton24, TweenInfo.new(0.15), tbl17):Play()
						end

						connect2(v47, fn37)
						local new = Instance.new
						local flag12 = fn35(7, 4) + 213498358 ~= 468008607
						local TextLabel = new("TextLabel")
						TextLabel.Name = "Footer"
						TextLabel.Parent = scrollingFrame7
						TextLabel.LayoutOrder = 8
						TextLabel.Size = UDim2.new(1, 0, 0, 16)
						TextLabel.BackgroundTransparency = 1
						TextLabel.TextColor3 = tbl14.MutedText
						TextLabel.Font = Enum.Font.Gotham
						TextLabel.TextSize = 11
						TextLabel.Text = "Join the Discord for updates and support"
						TextLabel.ZIndex = 22
						local flag13 = false
						local mouseButton1Click = textButton24.MouseButton1Click
						local v48 = mouseButton1Click
						local connect3 = mouseButton1Click.Connect

						local function fn38()
							if flag13 then
								return
							end
							flag13 = true
							setclipboard("https://discord.gg/kNRaYv5WxU")
							textButton24.Text = "Copied"
							task.wait(1.5)

							if textButton24.Parent then
								textButton24.Text = "Copy"
							end

							flag13 = false
						end

						connect3(v48, fn38)
						scrollingFrame7.CanvasSize = UDim2.new(0, 0, 0, 0)
					end)
				end

				do
					scrollingFrame = Instance.new("ScrollingFrame")
					scrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 296)
					scrollingFrame.ScrollBarThickness = 2
					scrollingFrame.ScrollBarImageColor3 = tbl14.MutedText
					scrollingFrame.BorderSizePixel = 0
					scrollingFrame.ScrollingDirection = Enum.ScrollingDirection.Y
					scrollingFrame.Parent = frame10
					scrollingFrame.BackgroundTransparency = 1
					scrollingFrame.Size = UDim2.new(0, 130, 1, -110)
					scrollingFrame.Position = UDim2.new(0, 10, 0, 50)

					do
						local frame14 = Instance.new("Frame")
						frame14.Name = "SidebarBG"
						frame14.Parent = frame10
						frame14.BackgroundColor3 = Color3.new(0.03529412, 0.03529412, 0.039215688)
						frame14.BorderSizePixel = 0
						frame14.Size = UDim2.new(0, 150, 1, 0)
						frame14.ZIndex = 0
						fn11(frame14, 16)
						local frame15 = Instance.new("Frame")
						frame15.Name = "SidebarCover"
						frame15.Parent = frame14
						frame15.BackgroundColor3 = Color3.new(0.03529412, 0.03529412, 0.039215688)
						frame15.BorderSizePixel = 0
						frame15.Size = UDim2.new(0, 20, 1, 0)
						frame15.Position = UDim2.new(1, -20, 0, 0)
					end
				end

				do
					local frame14 = Instance.new("Frame")
					frame14.Name = "SidebarLine"
					frame14.Parent = frame10
					frame14.BackgroundColor3 = Color3.new(0.14117648, 0.14117648, 0.14901961)
					frame14.BorderSizePixel = 0
					frame14.Size = UDim2.new(0, 1, 1, -16)
					frame14.Position = UDim2.new(0, 150, 0, 8)
				end

				do
					local frame14 = Instance.new("Frame")
					frame14.Name = "TitleLine"
					frame14.Parent = frame10
					frame14.BackgroundColor3 = Color3.new(0.14117648, 0.14117648, 0.14901961)
					frame14.BorderSizePixel = 0
					frame14.Size = UDim2.new(1, -159, 0, 1)
					frame14.Position = UDim2.new(0, 151, 0, 40)
				end
			end

			local frame14, imageLabel

			do
				do
					do
						local textLabel9 = Instance.new("TextLabel")
						textLabel9.Name = "SectionTitle"
						textLabel9.Parent = frame10
						textLabel9.BackgroundTransparency = 1
						textLabel9.Size = UDim2.new(0, 200, 0, 40)
						textLabel9.Position = UDim2.new(0, 168, 0, 0)
						textLabel9.Font = Enum.Font.GothamMedium
						textLabel9.TextSize = 13
						textLabel9.TextColor3 = tbl14.MutedText
						textLabel9.TextXAlignment = Enum.TextXAlignment.Left
						textLabel9.Text = "Home"
					end

					do
						local function fn35(text, arg)
							local textLabel9 = Instance.new("TextLabel")
							textLabel9.Name = "SidebarHeading"
							textLabel9.Parent = scrollingFrame
							textLabel9.BackgroundTransparency = 1
							textLabel9.Size = UDim2.new(1, 0, 0, 16)
							textLabel9.Position = UDim2.new(0, 4, 0, arg)
							textLabel9.Font = Enum.Font.GothamMedium
							textLabel9.TextSize = 10
							textLabel9.TextColor3 = Color3.new(0.4117647, 0.4117647, 0.42352942)
							textLabel9.TextXAlignment = Enum.TextXAlignment.Left
							textLabel9.Text = text
						end

						fn35("Main", 0)
						fn35("Player", 98)
						fn35("Extras", 170)
					end
				end

				do
					frame14 = Instance.new("Frame")
					frame14.Name = "SidebarProfile"
					frame14.BackgroundTransparency = 1
					frame14.BorderSizePixel = 0
					frame14.Position = UDim2.new(0, 10, 1, -49)
					frame14.Size = UDim2.new(0, 130, 0, 43)
					frame14.ZIndex = 4
					frame14.Parent = frame10

					do
						local frame15 = Instance.new("Frame")
						frame15.Name = "ProfileDivider"
						frame15.BackgroundColor3 = Color3.new(0.14117648, 0.14117648, 0.14901961)
						frame15.BorderSizePixel = 0
						frame15.Size = UDim2.new(1, 0, 0, 1)
						frame15.ZIndex = 5
						frame15.Parent = frame14
					end
				end

				do
					imageLabel = Instance.new("ImageLabel")
					imageLabel.Name = "ProfileAvatar"
					imageLabel.BackgroundColor3 = Color3.new(0.105882354, 0.105882354, 0.11764706)
					imageLabel.BorderSizePixel = 0
					imageLabel.Position = UDim2.new(0, 3, 0, 7)
					imageLabel.Size = UDim2.new(0, 30, 0, 30)
					imageLabel.ScaleType = Enum.ScaleType.Crop
					imageLabel.Image = string.format("rbxthumb://type=AvatarHeadShot&id=%d&w=150&h=150", localPlayer.UserId)
					imageLabel.ZIndex = 5
					imageLabel.Parent = frame14

					do
						local uiCorner = Instance.new("UICorner")
						uiCorner.CornerRadius = UDim.new(1, 0)
						uiCorner.Parent = imageLabel
					end
				end

				do
					local uiStroke3 = Instance.new("UIStroke")
					uiStroke3.Name = "ProfileAccentOutline"
					uiStroke3.Color = tbl14.BrightRed
					uiStroke3.Thickness = 1.5
					uiStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					uiStroke3.Parent = imageLabel
				end
			end

			do
				local textLabel9

				do
					textLabel9 = Instance.new("TextLabel")
					textLabel9.Name = "ProfileDisplayName"
					textLabel9.BackgroundTransparency = 1
					textLabel9.Position = UDim2.new(0, 40, 0, 7)
					textLabel9.Size = UDim2.new(1, -42, 0, 15)
					textLabel9.Font = Enum.Font.GothamBold
					textLabel9.TextSize = 10
					textLabel9.TextColor3 = tbl14.Text
					textLabel9.TextXAlignment = Enum.TextXAlignment.Left
					textLabel9.TextTruncate = Enum.TextTruncate.AtEnd
					textLabel9.Text = localPlayer.DisplayName
					textLabel9.ZIndex = 5
					textLabel9.Parent = frame14

					do
						local textLabel10 = Instance.new("TextLabel")
						textLabel10.Name = "ProfileUsername"
						textLabel10.BackgroundTransparency = 1
						textLabel10.Position = UDim2.new(0, 40, 0, 22)
						textLabel10.Size = UDim2.new(1, -42, 0, 13)
						textLabel10.Font = Enum.Font.Gotham
						textLabel10.TextSize = 9
						textLabel10.TextColor3 = tbl14.MutedText
						textLabel10.TextXAlignment = Enum.TextXAlignment.Left
						textLabel10.TextTruncate = Enum.TextTruncate.AtEnd
						textLabel10.Text = "@" .. localPlayer.Name
						textLabel10.ZIndex = 5
						textLabel10.Parent = frame14
					end
				end

				do
					local function fn35()
						if fn32() then
							if textLabel9.Parent then
								textLabel9.Text = localPlayer.DisplayName
								return
							end
						end
					end

					localPlayer:GetPropertyChangedSignal("DisplayName"):Connect(fn35)
				end
			end

			task.spawn(function()
				E_1 = 1
				h_1 = 5
				t_1 = 1 - E_1
				t_1 = t_1 + E_1

				if t_1 <= h_1 then
					while fn32() do
						if imageLabel.Parent then
							local ok, image, result = pcall(function()
								return Players:GetUserThumbnailAsync(localPlayer.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
							end)

							if ok then
								if result then
									if type(image) == "string" then
										if image ~= "" then
											if fn32() then
												if imageLabel.Parent then
													imageLabel.Image = image
													return
												end
											end

											return
										end
									end
								end
							end

							task.wait(2)
							t_1 = t_1 + E_1
							if t_1 <= h_1 then
								continue
							end
							return
						end

						return
					end

					return
				end
			end)

			kamuiBordersEnabled = _G.KAMUI_BordersEnabled ~= false

			do
				local UserInputService2 = game:GetService("UserInputService")

				if _G.KAMUI_BordersEnabled ~= nil then
					v28 = pcall

					fn13 = function()
						if type(isfile) == "function" then
							if type(readfile) == "function" then
								if isfile("KAMUI_Borders.txt") then
									local txt = readfile("KAMUI_Borders.txt")
									if txt == "on" then
										kamuiBordersEnabled = true
										return
									end

									if txt == "off" then
										kamuiBordersEnabled = false
										return
									end
								end
							end
						end
					end

					state = 157
				elseif UserInputService2.TouchEnabled then
					if UserInputService2.KeyboardEnabled then
						state = 158
					else
						kamuiBordersEnabled = false
						v28 = pcall

						fn13 = function()
							if type(isfile) == "function" then
								if type(readfile) == "function" then
									if isfile("KAMUI_Borders.txt") then
										local txt = readfile("KAMUI_Borders.txt")
										if txt == "on" then
											kamuiBordersEnabled = true
											return
										end

										if txt == "off" then
											kamuiBordersEnabled = false
											return
										end
									end
								end
							end
						end

						state = 157
					end
				else
					state = 158
				end
			end
		elseif state == 157 then
			local textButton20, textButton21, textButton22, textButton23, textButton24, v42, v43, v44, v45, v46
			local v47

			do
				do
					do
						do
							do
								local kamuiBorderGradients, tbl17, tbl18, frame13, windowScale, fn34

								do
									do
										local fn35

										do
											local colorSequence

											do
												v28(fn13)
												_G.KAMUI_BordersEnabled = kamuiBordersEnabled

												do
													local new = ColorSequenceKeypoint.new

													colorSequence = ColorSequence.new({
														ColorSequenceKeypoint.new(0, Color3.new(0.43137255, 0, 0.039215688)),
														ColorSequenceKeypoint.new(0.25, Color3.new(1, 0.09411765, 0.11764706)),
														ColorSequenceKeypoint.new(0.5, Color3.new(0.3137255, 0, 0.03137255)),
														ColorSequenceKeypoint.new(0.75, Color3.new(0.84313726, 0.047058824, 0.08627451)),
														new(1, Color3.new(0.43137255, 0, 0.039215688)),
													})
												end
											end

											kamuiBorderGradients = {}
											_G.KAMUI_BorderGradients = kamuiBorderGradients
											_G.KAMUI_BorderSeq = colorSequence
											tbl17 = {}
											tbl18 = {}

											do
												local color2 = Color3.new(1, 1, 1)

												local function fn36(parent)
													local uiGradient = Instance.new("UIGradient")
													uiGradient.Color = colorSequence
													uiGradient.Parent = parent
													kamuiBorderGradients[#kamuiBorderGradients + 1] = uiGradient
													return 141952141
												end

												fn35 = function(parent, arg, thickness, transparency, arg3)
													local frame14 = Instance.new("Frame")
													frame14.BackgroundTransparency = 1
													frame14.BorderSizePixel = 0
													frame14.Active = false
													frame14.ZIndex = 0
													frame14.Position = UDim2.new(0, arg, 0, arg)
													frame14.Size = UDim2.new(1, -(arg * 2), 1, -(arg * 2))
													frame14.Parent = parent
													local uiCorner = Instance.new("UICorner")
													uiCorner.CornerRadius = UDim.new(0, math.max(arg3, 2))
													uiCorner.Parent = frame14
													local uiStroke3 = Instance.new("UIStroke")
													uiStroke3.Color = color2
													uiStroke3.Thickness = thickness
													uiStroke3.Transparency = transparency
													uiStroke3.Parent = frame14
													fn36(uiStroke3)
													tbl17[#tbl17 + 1] = uiStroke3
													tbl18[#tbl18 + 1] = transparency
												end

												uiStroke2.Color = color2
												uiStroke2.Thickness = 1.5
												uiStroke2.Transparency = 0.05
												fn36(uiStroke2)
											end
										end

										do
											do
												E_1 = 1
												h_1 = 3
												t_1 = 1 - E_1
												t_1 = t_1 + E_1

												if t_1 <= h_1 then
													local v48 = t_1

													while true do
														fn35(frame10, v48, 1.5, 0.3 + (v48 - 1) * 0.15, 16 - v48)
														t_1 = t_1 + E_1

														if t_1 <= h_1 then
															v48 = t_1
														else
															break
														end
													end
												end

												t_1 = t_0
												h_1 = h_0
												E_1 = E_0
												q_1 = q_0
												frame13 = Instance.new("Frame")
												frame13.Name = "KamuiOuterGlow"
												frame13.BackgroundTransparency = 1
												frame13.BorderSizePixel = 0
												frame13.Active = false
												frame13.ZIndex = 0
												frame13.ClipsDescendants = false
												frame13.Parent = frame10.Parent

												do
													local uiCorner = Instance.new("UICorner")
													uiCorner.CornerRadius = UDim.new(0, 16)
													uiCorner.Parent = frame13
												end
											end

											windowScale = frame10:FindFirstChild("WindowScale")

											do
												local uiScale = Instance.new("UIScale")
												uiScale.Parent = frame13
												E_1 = 1
												h_1 = 5
												t_1 = 1 - E_1
												t_1 = t_1 + E_1

												if t_1 <= h_1 then
													local v48 = t_1

													while true do
														fn35(frame13, -v48, 2, 0.22 + (v48 - 1) * 0.14, 16 + v48)
														t_1 = t_1 + E_1

														if t_1 <= h_1 then
															v48 = t_1
														else
															break
														end
													end
												end

												t_1 = t_0
												h_1 = h_0
												E_1 = E_0
												q_1 = q_0

												fn34 = function()
													frame13.AnchorPoint = frame10.AnchorPoint
													frame13.Position = frame10.Position
													frame13.Size = frame10.Size
													frame13.Rotation = frame10.Rotation
													frame13.Visible = kamuiBordersEnabled and frame10.Visible
													if windowScale then
														uiScale.Scale = windowScale.Scale
														return
													end
												end
											end
										end
									end

									fn34()

									do
										local v48, v49, v50 = ipairs({
											"AnchorPoint",
											"Position",
											"Size",
											"Rotation",
											"Visible",
										})

										q_1 = 2
										t_1 = geniter({}, v48, v49, v50)

										for _, v51 in v48, v49, v50 do
											frame10:GetPropertyChangedSignal(v51):Connect(fn34)
										end
									end
								end

								do
									local fn35, v48, n55, connection4, fn36

									do
										t_1 = t_0
										h_1 = h_0
										E_1 = E_0
										q_1 = q_0

										if windowScale then
											windowScale:GetPropertyChangedSignal("Scale"):Connect(fn34)
										end
										connection4 = nil

										fn35 = function()
											if connection4 then
												connection4:Disconnect()
												connection4 = nil
												return
											end
										end

										do
											fn36 = function(deltaTime)
												if fn32() then
													if frame10.Parent then
														if screenGui.Enabled then
															if not frame10.Visible then
																return
															end
														end

														return
													end
												end

												fn35()
												frame13:Destroy()
											end
										end
									end

									local function fn37(arg, arg2)
										if fn32() then
											kamuiBordersEnabled = arg == true
											_G.KAMUI_BordersEnabled = kamuiBordersEnabled
											uiStroke2.Enabled = kamuiBordersEnabled

											for _, v50 in ipairs(tbl17) do
												v50.Enabled = kamuiBordersEnabled
											end

											local v50 = frame13
											local v51 = kamuiBordersEnabled
											v50.Visible = v51 and frame10.Visible
											local v52, v53, str3

											if kamuiBordersEnabled then
												if not connection4 then
													connection4 = v26.RenderStepped:Connect(fn36)
												end
											else
												fn35()
											end
											if arg2 then
												if type(writefile) == "function" then
													v52 = pcall
													v53 = writefile

													if kamuiBordersEnabled then
														str3 = "on"
													else
														str3 = "off"
													end

													v52(v53, "KAMUI_Borders.txt", str3)
													return
												end
											end

											return
										end
									end

									_G.KAMUI_SetBordersEnabled = function(arg)
										fn37(arg, true)
									end

									fn37(kamuiBordersEnabled, false)
								end
							end

							do
								textButton20 = Instance.new("TextButton")
								textButton20.Parent = scrollingFrame
								textButton20.Size = UDim2.new(1, 0, 0, 30)
								textButton20.Position = UDim2.new(0, 0, 0, 22)
								textButton20.BackgroundColor3 = tbl14.Red
								textButton20.TextColor3 = tbl14.Text
								textButton20.Text = "Home"
								textButton20.Font = Enum.Font.GothamSemibold
								textButton20.TextSize = 10
								fn11(textButton20, 5)
								textButton21 = Instance.new("TextButton")
								textButton21.Parent = scrollingFrame
								textButton21.Size = UDim2.new(1, 0, 0, 30)
								textButton21.Position = UDim2.new(0, 0, 0, 54)
								textButton21.BackgroundColor3 = tbl14.BackgroundMedium
								textButton21.TextColor3 = tbl14.MutedText
								textButton21.Text = "Settings"
								textButton21.Font = Enum.Font.GothamSemibold
								textButton21.TextSize = 10
								fn11(textButton21, 5)
								textButton22 = Instance.new("TextButton")
								textButton22.Parent = scrollingFrame
								textButton22.Size = UDim2.new(1, 0, 0, 30)
								textButton22.Position = UDim2.new(0, 0, 0, 86)
								textButton22.BackgroundColor3 = tbl14.BackgroundMedium
								textButton22.TextColor3 = tbl14.MutedText
								textButton22.Text = "Profiles"
								textButton22.Font = Enum.Font.GothamSemibold
								textButton22.TextSize = 10
								fn11(textButton22, 5)
								textButton23 = Instance.new("TextButton")
								textButton23.Parent = scrollingFrame
								textButton23.Size = UDim2.new(1, 0, 0, 30)
								textButton23.Position = UDim2.new(0, 0, 0, 150)
								textButton23.BackgroundColor3 = tbl14.BackgroundMedium
								textButton23.TextColor3 = tbl14.MutedText
								textButton23.Text = "Skills"
								textButton23.Font = Enum.Font.GothamSemibold
								textButton23.TextSize = 10
								fn11(textButton23, 5)
								textButton24 = Instance.new("TextButton")
								textButton24.Parent = scrollingFrame
								textButton24.Size = UDim2.new(1, 0, 0, 30)
								textButton24.Position = UDim2.new(0, 0, 0, 182)
								textButton24.BackgroundColor3 = tbl14.BackgroundMedium
								textButton24.TextColor3 = tbl14.MutedText
								textButton24.Text = "Others"
								textButton24.Font = Enum.Font.GothamSemibold
								textButton24.TextSize = 10
								fn11(textButton24, 5)

								do
									local v48, v49, v50 = ipairs({
										textButton20,
										textButton21,
										textButton22,
										textButton23,
										textButton24,
									})

									q_1 = 2
									t_1 = geniter({}, v48, v49, v50)

									for _, v51 in v48, v49, v50 do
										do
											v51.Name = "TabButton"

											do
												local uiPadding = Instance.new("UIPadding")
												uiPadding.Name = "TabPad"
												uiPadding.PaddingLeft = UDim.new(0, 24)
												uiPadding.Parent = v51
											end
										end

										do
											v51.BackgroundColor3 = Color3.new(0.101960786, 0.101960786, 0.10980392)
											v51.BackgroundTransparency = 1
											v51.TextColor3 = tbl14.MutedText
											v51.TextSize = 11
											v51.Font = Enum.Font.GothamMedium
											v51.TextXAlignment = Enum.TextXAlignment.Left
											v51.AutoButtonColor = false

											do
												local uiCorner = v51:FindFirstChildOfClass("UICorner")

												if uiCorner then
													uiCorner.CornerRadius = UDim.new(0, 8)
												end
											end
										end

										local frame13 = Instance.new("Frame")
										frame13.Name = "AccentBar"
										frame13.Parent = v51
										frame13.BackgroundColor3 = tbl14.Red
										frame13.BackgroundTransparency = 1
										frame13.BorderSizePixel = 0
										frame13.Size = UDim2.new(0, 3, 0, 16)
										frame13.Position = UDim2.new(0, -18, 0.5, -8)
									end
								end
							end

							t_1 = t_0
							h_1 = h_0
							E_1 = E_0
							q_1 = q_0

							do
								local tbl17 = {
									Home = "128821146865174",
									Settings = "115030117874429",
									Profiles = "112304620241045",
									Skills = "104992303270290",
									Others = "126921780621358",
								}

								local v48, v49, v50 = ipairs({
									{ textButton20, "Home" },
									{
										textButton21,
										"Settings",
									},
									{
										textButton22,
										"Profiles",
									},
									{ textButton23, "Skills" },
									{ textButton24, "Others" },
								})

								q_1 = 2
								t_1 = geniter({}, v48, v49, v50)

								for _, v51 in v48, v49, v50 do
									local v52 = v51[1]
									local match = tostring(tbl17[v51[2]] or ""):match("%d+")

									if match then
										do
											local tabPad = v52:FindFirstChild("TabPad")

											if tabPad then
												tabPad.PaddingLeft = UDim.new(0, 40)
											end
										end

										do
											local accentBar = v52:FindFirstChild("AccentBar")

											if accentBar then
												accentBar.Position = UDim2.new(0, -34, 0.5, -8)
											end
										end

										local imageLabel = Instance.new("ImageLabel")
										imageLabel.Name = "TabIcon"
										imageLabel.Parent = v52
										imageLabel.BackgroundTransparency = 1
										imageLabel.BorderSizePixel = 0
										imageLabel.Size = UDim2.new(0, 16, 0, 16)
										imageLabel.Position = UDim2.new(0, -24, 0.5, -8)
										imageLabel.Image = "rbxassetid://" .. match
										imageLabel.ImageColor3 = tbl14.MutedText
										imageLabel.ScaleType = Enum.ScaleType.Fit
										imageLabel.Active = false
										imageLabel.ZIndex = v52.ZIndex + 1
									end
								end
							end
						end

						do
							local textButton25

							do
								do
									local textButton26, frame13

									do
										do
											do
												t_1 = t_0
												h_1 = h_0
												E_1 = E_0
												q_1 = q_0
												textButton20.BackgroundTransparency = 0
												textButton20.TextColor3 = tbl14.Text
												textButton20.AccentBar.BackgroundTransparency = 0

												if textButton20:FindFirstChild("TabIcon") then
													textButton20.TabIcon.ImageColor3 = tbl14.BrightRed
												end

												frame = Instance.new("Frame")
												frame.Parent = frame10
												frame.BackgroundTransparency = 1
												frame.Size = UDim2.new(1, -174, 1, -62)
												frame.Position = UDim2.new(0, 162, 0, 50)
												scrollingFrame2 = Instance.new("ScrollingFrame")
												scrollingFrame2.Parent = frame
												scrollingFrame2.Size = UDim2.new(1, 0, 1, 0)
												scrollingFrame2.BackgroundTransparency = 1
												scrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, 190)
												scrollingFrame2.ScrollBarThickness = 2
												scrollingFrame2.Visible = true

												do
													local uiListLayout = Instance.new("UIListLayout")
													uiListLayout.Parent = scrollingFrame2
													uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
													uiListLayout.Padding = UDim.new(0, 8)
													uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
												end
											end

											do
												scrollingFrame3 = Instance.new("ScrollingFrame")
												scrollingFrame3.Parent = frame
												scrollingFrame3.Size = UDim2.new(1, 0, 1, 0)
												scrollingFrame3.BackgroundTransparency = 1
												scrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, 410)
												scrollingFrame3.ScrollBarThickness = 2
												scrollingFrame3.Visible = false

												do
													local uiListLayout = Instance.new("UIListLayout")
													uiListLayout.Parent = scrollingFrame3
													uiListLayout.Padding = UDim.new(0, 6)
													uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
												end
											end

											scrollingFrame4 = Instance.new("ScrollingFrame")
											scrollingFrame4.Parent = frame
											scrollingFrame4.Size = UDim2.new(1, 0, 1, 0)
											scrollingFrame4.BackgroundTransparency = 1
											scrollingFrame4.CanvasSize = UDim2.new(0, 0, 0, 350)
											scrollingFrame4.ScrollBarThickness = 2
											scrollingFrame4.Visible = false

											do
												local uiListLayout = Instance.new("UIListLayout")
												uiListLayout.Parent = scrollingFrame4
												uiListLayout.Padding = UDim.new(0, 7)
												uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
											end
										end

										do
											scrollingFrame5 = Instance.new("ScrollingFrame")
											scrollingFrame5.Parent = frame
											scrollingFrame5.Size = UDim2.new(1, 0, 1, 0)
											scrollingFrame5.BackgroundTransparency = 1
											scrollingFrame5.CanvasSize = UDim2.new(0, 0, 0, 260)
											scrollingFrame5.ScrollBarThickness = 2
											scrollingFrame5.Visible = false
											scrollingFrame6 = Instance.new("ScrollingFrame")
											scrollingFrame6.Parent = frame
											scrollingFrame6.Size = UDim2.new(1, 0, 1, 0)
											scrollingFrame6.BackgroundTransparency = 1
											scrollingFrame6.CanvasSize = UDim2.new(0, 0, 0, 275)
											scrollingFrame6.ScrollBarThickness = 2
											scrollingFrame6.Visible = false
											_G.KAMUI_GuiTab = {}
											textButton26 = Instance.new("TextButton")
											textButton26.Name = "TabButton"
											textButton26.Parent = scrollingFrame
											textButton26.Size = UDim2.new(1, 0, 0, 30)
											textButton26.Position = UDim2.new(0, 0, 0, 214)
											textButton26.BackgroundColor3 = Color3.new(0.101960786, 0.101960786, 0.10980392)
											textButton26.BackgroundTransparency = 1
											textButton26.TextColor3 = tbl14.MutedText
											textButton26.Text = "GUI"
											textButton26.TextSize = 11
											textButton26.Font = Enum.Font.GothamMedium
											textButton26.TextXAlignment = Enum.TextXAlignment.Left
											textButton26.AutoButtonColor = false
											fn11(textButton26, 8)

											do
												local frame14 = Instance.new("Frame")
												frame14.Name = "AccentBar"
												frame14.Parent = textButton26
												frame14.BackgroundColor3 = tbl14.Red
												frame14.BackgroundTransparency = 1
												frame14.BorderSizePixel = 0
												frame14.Size = UDim2.new(0, 3, 0, 16)
												frame14.Position = UDim2.new(0, -34, 0.5, -8)
											end
										end

										do
											local uiPadding = Instance.new("UIPadding")
											uiPadding.PaddingLeft = UDim.new(0, 40)
											uiPadding.Parent = textButton26
										end

										frame13 = Instance.new("Frame")
										frame13.Name = "TabGlyph"
										frame13.Parent = textButton26
										frame13.BackgroundTransparency = 1
										frame13.BorderSizePixel = 0
										frame13.Active = false
										frame13.Size = UDim2.new(0, 16, 0, 12)
										frame13.Position = UDim2.new(0, -24, 0.5, -6)

										do
											local uiCorner = Instance.new("UICorner")
											uiCorner.CornerRadius = UDim.new(0, 3)
											uiCorner.Parent = frame13
										end
									end

									do
										do
											local uiStroke3 = Instance.new("UIStroke")
											uiStroke3.Color = tbl14.MutedText
											uiStroke3.Thickness = 1.5
											uiStroke3.Parent = frame13
										end

										do
											local frame14 = Instance.new("Frame")
											frame14.Name = "Bar"
											frame14.Parent = frame13
											frame14.BorderSizePixel = 0
											frame14.BackgroundColor3 = tbl14.MutedText
											frame14.Size = UDim2.new(0, 8, 0, 2)
											frame14.Position = UDim2.new(0, 3, 0, 3)
											local uiCorner = Instance.new("UICorner")
											uiCorner.CornerRadius = UDim.new(0, 1)
											uiCorner.Parent = frame14
										end
									end

									do
										local scrollingFrame7 = Instance.new("ScrollingFrame")
										scrollingFrame7.Name = "GuiPage"
										scrollingFrame7.Parent = frame
										scrollingFrame7.Size = UDim2.new(1, 0, 1, 0)
										scrollingFrame7.BackgroundTransparency = 1
										scrollingFrame7.BorderSizePixel = 0
										scrollingFrame7.CanvasSize = UDim2.new(0, 0, 0, 0)
										scrollingFrame7.ScrollBarThickness = 2
										scrollingFrame7.Visible = false
										_G.KAMUI_GuiTab.Btn = textButton26
										_G.KAMUI_GuiTab.Page = scrollingFrame7
									end
								end

								do
									_G.KAMUI_MusicTab = {}

									_G.KAMUI_CreateMusicTab = function()
										local textButton26 = Instance.new("TextButton")
										textButton26.Name = "TabButton"
										textButton26.Parent = scrollingFrame
										textButton26.Size = UDim2.new(1, 0, 0, 24)
										textButton26.BackgroundColor3 = Color3.new(0.101960786, 0.101960786, 0.10980392)
										textButton26.BackgroundTransparency = 1
										textButton26.TextColor3 = tbl14.MutedText
										textButton26.Text = "Music"

										textButton26.TextSize = 11
										textButton26.Font = Enum.Font.GothamMedium
										textButton26.TextXAlignment = Enum.TextXAlignment.Left
										textButton26.AutoButtonColor = false

										fn11(textButton26, 8)
										local uiPadding = Instance.new("UIPadding")
										uiPadding.PaddingLeft = UDim.new(0, 40)
										uiPadding.Parent = textButton26
										local frame13 = Instance.new("Frame")
										frame13.Name = "AccentBar"
										frame13.Parent = textButton26
										frame13.BackgroundColor3 = tbl14.Red
										frame13.BackgroundTransparency = 1
										frame13.BorderSizePixel = 0
										frame13.Size = UDim2.new(0, 3, 0, 16)
										frame13.Position = UDim2.new(0, -34, 0.5, -8)
										local imageLabel = Instance.new("ImageLabel")
										imageLabel.Name = "TabIcon"
										imageLabel.Parent = textButton26
										imageLabel.BackgroundTransparency = 1
										imageLabel.BorderSizePixel = 0
										imageLabel.Size = UDim2.new(0, 16, 0, 16)
										imageLabel.Position = UDim2.new(0, -24, 0.5, -8)
										imageLabel.Image = _G.KAMUI_MusicIconAsset or "rbxassetid://81689627498548"
										imageLabel.ImageColor3 = tbl14.MutedText
										imageLabel.ScaleType = Enum.ScaleType.Fit
										imageLabel.Active = false
										imageLabel.ZIndex = textButton26.ZIndex + 1
										local frame14 = Instance.new("Frame")
										frame14.Name = "MusicPage"
										frame14.Parent = frame
										frame14.Size = UDim2.new(1, 0, 1, 0)
										frame14.BackgroundTransparency = 1
										frame14.BorderSizePixel = 0
										frame14.Visible = false
										_G.KAMUI_MusicTab.Btn = textButton26
										_G.KAMUI_MusicTab.Page = frame14
									end

									_G.KAMUI_CreateMusicTab()

									_G.KAMUI_GlyphPick = {
										Combat = 1,
										Move = 1,
									}

									_G.KAMUI_Glyphs = {
										Combat = {
											{
												{
													"line",
													3.07,
													12.93,
													4.97,
													11.03,
													2,
												},
												{
													"dot",
													2.5,
													13.5,
													2.6,
												},
												{
													"line",
													3.56,
													8.2,
													7.8,
													12.44,
													1.8,
												},
												{
													"line",
													6.25,
													9.75,
													13.5,
													2.5,
													2.2,
												},
											},
											{
												{
													"line",
													8,
													13.7,
													8,
													11,
													2.2,
												},
												{
													"dot",
													8,
													14.5,
													2.6,
												},
												{
													"line",
													4,
													9.5,
													12,
													9.5,
													2,
												},
												{
													"line",
													8,
													8.7,
													8,
													1.5,
													2.6,
												},
											},
											{
												{
													"line",
													3.57,
													12.43,
													5.33,
													10.67,
													1.8,
												},
												{
													"line",
													4.06,
													8.4,
													7.6,
													11.94,
													1.6,
												},
												{
													"line",
													6.39,
													9.61,
													13.5,
													2.5,
													1.8,
												},
												{
													"line",
													12.43,
													12.43,
													10.67,
													10.67,
													1.8,
												},
												{
													"line",
													8.4,
													11.94,
													11.94,
													8.4,
													1.6,
												},
												{
													"line",
													9.61,
													9.61,
													2.5,
													2.5,
													1.8,
												},
											},
										},
										Move = {
											{
												{
													"ring",
													10.8,
													2.8,
													4.2,
													1.5,
												},
												{
													"line",
													9.6,
													5.4,
													7.4,
													9.6,
													1.8,
												},
												{
													"line",
													9.3,
													6.2,
													12.6,
													8.4,
													1.8,
												},
												{
													"line",
													9.3,
													6.2,
													6.2,
													5.2,
													1.8,
												},
												{
													"line",
													7.4,
													9.6,
													11.2,
													11,
													1.8,
												},
												{
													"line",
													11.2,
													11,
													10.6,
													14.6,
													1.8,
												},
												{
													"line",
													7.4,
													9.6,
													4.8,
													12.3,
													1.8,
												},
												{
													"line",
													4.8,
													12.3,
													2.4,
													11.4,
													1.8,
												},
											},
											{
												{
													"ring",
													11.6,
													3.2,
													4,
													1.5,
												},
												{
													"line",
													10.4,
													5.8,
													8.2,
													9.8,
													1.7,
												},
												{
													"line",
													10.1,
													6.6,
													13.4,
													7.6,
													1.7,
												},
												{
													"line",
													10.1,
													6.6,
													7.4,
													8.6,
													1.7,
												},
												{
													"line",
													8.2,
													9.8,
													11.6,
													11.6,
													1.7,
												},
												{
													"line",
													11.6,
													11.6,
													10.8,
													14.6,
													1.7,
												},
												{
													"line",
													8.2,
													9.8,
													5.6,
													12,
													1.7,
												},
												{
													"line",
													5.6,
													12,
													4.4,
													13.8,
													1.7,
												},
												{
													"line",
													0.8,
													5.2,
													4,
													5.2,
													1.3,
												},
												{
													"line",
													0.8,
													8,
													3.2,
													8,
													1.3,
												},
												{
													"line",
													1.6,
													10.8,
													3.6,
													10.8,
													1.3,
												},
											},
											{
												{
													"ring",
													8.6,
													2.6,
													4.2,
													1.5,
												},
												{
													"line",
													8.2,
													5.2,
													7.8,
													9.8,
													1.8,
												},
												{
													"line",
													8.2,
													6,
													11.2,
													3.8,
													1.8,
												},
												{
													"line",
													8.2,
													6,
													5,
													7.6,
													1.8,
												},
												{
													"line",
													7.8,
													9.8,
													11.4,
													12,
													1.8,
												},
												{
													"line",
													11.4,
													12,
													12.6,
													14.8,
													1.8,
												},
												{
													"line",
													7.8,
													9.8,
													4.6,
													12.4,
													1.8,
												},
												{
													"line",
													4.6,
													12.4,
													3,
													14.4,
													1.8,
												},
											},
										},
									}

									_G.KAMUI_BuildGlyph = function(parent, arg)
										local frame13 = Instance.new("Frame")
										frame13.Name = "TabGlyph"
										frame13.Parent = parent
										frame13.BackgroundTransparency = 1
										frame13.BorderSizePixel = 0
										frame13.Active = false
										frame13.Size = UDim2.new(0, 16, 0, 16)
										frame13.Position = UDim2.new(0, -24, 0.5, -8)

										local function fn34(arg2, arg3, arg4, arg5, rotation)
											local frame14 = Instance.new("Frame")
											frame14.BorderSizePixel = 0
											frame14.AnchorPoint = Vector2.new(0.5, 0.5)
											frame14.Position = UDim2.new(0, arg2, 0, arg3)
											frame14.Size = UDim2.new(0, arg4, 0, arg5)
											frame14.Rotation = rotation or 0
											frame14.Active = false
											frame14.Parent = frame13
											return 533226997, frame14
										end

										for _, v48 in ipairs(arg) do
											local v49 = v48[1]

											if v49 ~= "line" then
												if v49 ~= "dot" then
													local v50, v51 = fn34(v48[2], v48[3], v48[4], v48[4])
													v51.BackgroundTransparency = 1
													local uiCorner = Instance.new("UICorner")
													uiCorner.CornerRadius = UDim.new(0.5, 0)
													uiCorner.Parent = v51
													local uiStroke3 = Instance.new("UIStroke")
													uiStroke3.Color = tbl14.MutedText
													uiStroke3.Thickness = v48[5]
													uiStroke3.Parent = v51
												else
													local v50, v51 = fn34(v48[2], v48[3], v48[4], v48[4])
													v51.Name = "Bar"
													v51.BackgroundColor3 = tbl14.MutedText
													local uiCorner = Instance.new("UICorner")
													uiCorner.CornerRadius = UDim.new(0.5, 0)
													uiCorner.Parent = v51
												end
											else
												local v50 = v48[2]
												local v51 = v48[3]
												local v52 = v48[4]
												local v53 = v48[5]
												local v54 = v48[6]
												local v55, v56 = fn34((v50 + v52) / 2, (v51 + v53) / 2, math.sqrt((v52 - v50) ^ 2 + (v53 - v51) ^ 2), v54, math.deg(math.atan2(v53 - v51, v52 - v50)))
												v56.Name = "Bar"
												v56.BackgroundColor3 = tbl14.MutedText
												local uiCorner = Instance.new("UICorner")
												uiCorner.CornerRadius = UDim.new(0.5, 0)
												uiCorner.Parent = v56
											end
										end

										return frame13
									end

									_G.KAMUI_TabIconIds = {
										Combat = "110845204670563",
										Movement = "93571684010216",
									}

									_G.KAMUI_BuildTabIcon = function(arg, arg2)
										local v48 = arg
										local v49 = arg2
										local match = tostring(_G.KAMUI_TabIconIds[v49] or ""):match("%d+")

										if match then
											local imageLabel = Instance.new("ImageLabel")
											imageLabel.Name = "TabIcon"
											imageLabel.Parent = v48
											imageLabel.BackgroundTransparency = 1
											imageLabel.BorderSizePixel = 0
											imageLabel.Size = UDim2.new(0, 16, 0, 16)
											imageLabel.Position = UDim2.new(0, -24, 0.5, -8)
											imageLabel.Image = "rbxassetid://" .. match
											imageLabel.ImageColor3 = tbl14.MutedText
											imageLabel.ScaleType = Enum.ScaleType.Fit
											imageLabel.Active = false
											imageLabel.ZIndex = v48.ZIndex + 1
											return imageLabel
										end

										local kamuiBuildGlyph = _G.KAMUI_BuildGlyph
										local kamuiGlyphs = _G.KAMUI_Glyphs
										local combat, kamuiGlyphPick, str3

										if v49 ~= "Movement" then
											combat = kamuiGlyphs.Combat
											kamuiGlyphPick = _G.KAMUI_GlyphPick

											if v49 ~= "Movement" then
												str3 = "Combat"
											else
												str3 = "Move"
											end
										else
											combat = kamuiGlyphs.Move
											kamuiGlyphPick = _G.KAMUI_GlyphPick
											str3 = "Move"
											return kamuiBuildGlyph(v48, combat[kamuiGlyphPick[str3]])
										end

										return kamuiBuildGlyph(v48, combat[kamuiGlyphPick[str3]])
									end

									_G.KAMUI_CombatTab = {}
									textButton25 = Instance.new("TextButton")
									textButton25.Name = "TabButton"
									textButton25.Parent = scrollingFrame
									textButton25.Size = UDim2.new(1, 0, 0, 30)
									textButton25.Position = UDim2.new(0, 0, 0, 246)
									textButton25.BackgroundColor3 = Color3.new(0.101960786, 0.101960786, 0.10980392)
									textButton25.BackgroundTransparency = 1
									textButton25.TextColor3 = tbl14.MutedText
									textButton25.Text = "Combat"
									textButton25.TextSize = 11
									textButton25.Font = Enum.Font.GothamMedium
									textButton25.TextXAlignment = Enum.TextXAlignment.Left
									textButton25.AutoButtonColor = false
									fn11(textButton25, 8)

									do
										local frame13 = Instance.new("Frame")
										frame13.Name = "AccentBar"
										frame13.Parent = textButton25
										frame13.BackgroundColor3 = tbl14.Red
										frame13.BackgroundTransparency = 1
										frame13.BorderSizePixel = 0
										frame13.Size = UDim2.new(0, 3, 0, 16)
										frame13.Position = UDim2.new(0, -34, 0.5, -8)
									end
								end

								do
									local uiPadding = Instance.new("UIPadding")
									uiPadding.PaddingLeft = UDim.new(0, 40)
									uiPadding.Parent = textButton25
								end
							end

							do
								local textButton26

								do
									do
										_G.KAMUI_BuildTabIcon(textButton25, "Combat")

										do
											local scrollingFrame7 = Instance.new("ScrollingFrame")
											scrollingFrame7.Name = "CombatPage"
											scrollingFrame7.Parent = frame
											scrollingFrame7.Size = UDim2.new(1, 0, 1, 0)
											scrollingFrame7.BackgroundTransparency = 1
											scrollingFrame7.BorderSizePixel = 0
											scrollingFrame7.CanvasSize = UDim2.new(0, 0, 0, 0)
											scrollingFrame7.ScrollBarThickness = 2
											scrollingFrame7.Visible = false
											_G.KAMUI_CombatTab.Btn = textButton25
											_G.KAMUI_CombatTab.Page = scrollingFrame7
										end
									end

									_G.KAMUI_MovementTab = {}
									textButton26 = Instance.new("TextButton")
									textButton26.Name = "TabButton"
									textButton26.Parent = scrollingFrame
									textButton26.Size = UDim2.new(1, 0, 0, 24)
									textButton26.Position = UDim2.new(0, 0, 0, 142)
									textButton26.BackgroundColor3 = Color3.new(0.101960786, 0.101960786, 0.10980392)
									textButton26.BackgroundTransparency = 1
									textButton26.TextColor3 = tbl14.MutedText
									textButton26.Text = "Movement"
									textButton26.TextSize = 11
									textButton26.Font = Enum.Font.GothamMedium
									textButton26.TextXAlignment = Enum.TextXAlignment.Left
									textButton26.AutoButtonColor = false
									fn11(textButton26, 8)

									do
										local frame13 = Instance.new("Frame")
										frame13.Name = "AccentBar"
										frame13.Parent = textButton26
										frame13.BackgroundColor3 = tbl14.Red
										frame13.BackgroundTransparency = 1
										frame13.BorderSizePixel = 0
										frame13.Size = UDim2.new(0, 3, 0, 16)
										frame13.Position = UDim2.new(0, -34, 0.5, -8)
									end
								end

								do
									local uiPadding = Instance.new("UIPadding")
									uiPadding.PaddingLeft = UDim.new(0, 40)
									uiPadding.Parent = textButton26
								end

								_G.KAMUI_BuildTabIcon(textButton26, "Movement")

								do
									local scrollingFrame7 = Instance.new("ScrollingFrame")
									scrollingFrame7.Name = "MovementPage"
									scrollingFrame7.Parent = frame
									scrollingFrame7.Size = UDim2.new(1, 0, 1, 0)
									scrollingFrame7.BackgroundTransparency = 1
									scrollingFrame7.BorderSizePixel = 0
									scrollingFrame7.CanvasSize = UDim2.new(0, 0, 0, 0)
									scrollingFrame7.ScrollBarThickness = 2
									scrollingFrame7.Visible = false
									_G.KAMUI_MovementTab.Btn = textButton26
									_G.KAMUI_MovementTab.Page = scrollingFrame7
								end
							end
						end
					end

					local v48, kamuiMovementConns, v49, v50, v51, v52, v53, fn34, v54

					if type(_G.KAMUI_FlyCleanup) == "function" then
						pcall(_G.KAMUI_FlyCleanup)
					end
					_G.KAMUI_Movement = {
						Enabled = true,
						Distance = 1,
						DistMin = 0,
						DistMax = 10,
						NoSideCD = false,
						NoStun = false,
						NoFatigue = false,
						SJEnabled = false,
						WalkSpeed = 25,
						JumpPower = 50,
						Blinking = false,
						BlinkMax = 2,
						BlinkKey = "X",
						AutoStop = false,
						BlinkMobile = false,
						BlinkCapturing = false,
						FakeLag = false,
						FakeLagMs = 50,
						FakeLagKey = "Z",
						FakeLagMobile = false,
						FakeLagCapturing = false,
						Flying = false,
						FlySpeed = 50,
						FlyKey = "None",
						FlyMobile = false,
						FlyMobileSize = 84,
						FlyCapturing = false,
					}

					v48 = ipairs
					kamuiMovementConns = _G.KAMUI_MovementConns

					if not kamuiMovementConns then
						kamuiMovementConns = {}
					end
					v49, v50, v51 = v48(kamuiMovementConns)
					q_1 = 2
					t_1 = geniter({}, v49, v50, v51)
					local t10898_26260_d1_1 = table.pack(t_1())

					if t10898_26260_d1_1[1] then
						v52 = t10898_26260_d1_1[3]
						v53 = pcall

						fn34 = function()
							v52:Disconnect()
						end

						while true do
							v53(fn34)
							local v55 = table.pack(t_1())

							if v55[1] then
								v54 = v55[3]
								v53 = pcall

								fn34 = function()
									v54:Disconnect()
								end
							else
								break
							end
						end
					end
				end

				do
					local kamuiMovement, fn34, kamuiMovementConns, fn35

					do
						local kamuiMovement2, kamuiMovementConns2, tbl17, fn36

						do
							do
								local kamuiMovementConns3, fn37

								do
									t_1 = t_0
									h_1 = h_0
									E_1 = E_0
									q_1 = q_0
									_G.KAMUI_MovementConns = {}

									do
										local kamuiMovement3 = _G.KAMUI_Movement
										kamuiMovementConns3 = _G.KAMUI_MovementConns
										local n55 = 0.8
										local obj = setmetatable({}, { __mode = "k" })

										local function fn38(arg)
											if arg:IsA("LinearVelocity") then
												return "VectorVelocity"
											end
											return "Velocity"
										end

										local flag11 = false

										local function fn39(arg)
											local dodgevelocity = arg:FindFirstChild("dodgevelocity")
											if dodgevelocity then
												return dodgevelocity
											end

											if not arg:FindFirstChildOfClass("BodyVelocity") then
												if not arg:FindFirstChildOfClass("LinearVelocity") then
													return nil
												end
											end

											for _, child in ipairs(arg:GetChildren()) do
												if not child:IsA("BodyVelocity") then
													if not child:IsA("LinearVelocity") then
														continue
													end
												end

												local v48 = string.lower(child.Name)
												if v48:find("dodge") or v48:find("dash") then
													return child
												end
											end

											return nil
										end

										fn37 = function()
											if fn32() then
												if not flag11 then
													if not kamuiMovement3.Enabled or not (math.abs((tonumber(kamuiMovement3.Distance) or 1) - 1) >= 0.001) then
														return
													end
												end

												local character = localPlayer.Character

												if character then
													local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

													if humanoidRootPart then
														local v49 = fn39(humanoidRootPart)

														if v49 then
															if not v49:IsA("BodyVelocity") then
																if not v49:IsA("LinearVelocity") then
																	flag11 = false
																	return
																end
															end

															local v50 = fn38(v49)
															local v51 = v49[v50]
															local tbl18 = obj[v49]

															if not tbl18 then
																tbl18 = {
																	base = v51,
																	last = v51,
																	applied = false,
																	script = os.clock() - (_G.KAMUI_ScriptDashAt or -math.huge) <= n55,
																}

																obj[v49] = tbl18

																if _G.KAMUI_DebugDash then
																	local v52 = print
																	local className = v49.ClassName
																	local name = v49.Name
																	local str3

																	if tbl18.script then
																		str3 = "(script dash - untouched)"
																	else
																		str3 = "(your dash)"
																	end

																	v52("[KAMUI dash] mover:", className, name, str3)
																end
															end

															local distance = kamuiMovement3.Distance

															if kamuiMovement3.Enabled then
																if not tbl18.script then
																	if type(distance) == "number" then
																		if math.abs(distance - 1) >= 0.001 then
																			if (v51 - tbl18.last).Magnitude > 0.05 then
																				tbl18.base = v51
																			end

																			local last = tbl18.base * distance
																			tbl18.last = last
																			tbl18.applied = true
																			flag11 = true
																			v49[v50] = last
																			return
																		end
																	end
																end
															end

															if tbl18.applied then
																v49[v50] = tbl18.base
																tbl18.last = tbl18.base
																tbl18.applied = false
															end

															flag11 = false
															return
														end

														flag11 = false
														return
													end
												end

												return
											end
										end
									end
								end

								do
									local flag11

									do
										local touchEnabled = UserInputService.TouchEnabled

										if touchEnabled then
											local touch = Enum.UserInputType.Touch
											flag11 = UserInputService:GetLastInputType() == touch
										else
											flag11 = touchEnabled
										end
									end

									kamuiMovementConns3[#kamuiMovementConns3 + 1] = UserInputService.LastInputTypeChanged:Connect(function(arg)
										flag11 = UserInputService.TouchEnabled and arg == Enum.UserInputType.Touch
									end)

									do
										local function fn38()
											return flag11
										end

										kamuiMovementConns3[#kamuiMovementConns3 + 1] = v26.PreSimulation:Connect(function()
											if fn38() then
												fn37()
												return
											end
										end)

										kamuiMovementConns3[#kamuiMovementConns3 + 1] = v26.Heartbeat:Connect(function()
											if fn38() then
												return
											end
											fn37()
										end)
									end
								end
							end

							local kamuiNoSideCDOrig, fn37

							do
								kamuiMovement2 = _G.KAMUI_Movement
								kamuiMovementConns2 = _G.KAMUI_MovementConns

								tbl17 = {
									UsedDash = true,
									InDash = true,
									DashCooldown = true,
									SideDashCooldown = true,
								}

								kamuiNoSideCDOrig = _G.KAMUI_NoSideCDOrig

								do
									if not kamuiNoSideCDOrig then
										kamuiNoSideCDOrig = {
											captured = false,
										}

										_G.KAMUI_NoSideCDOrig = kamuiNoSideCDOrig
									end
									fn37 = function()
										if not kamuiNoSideCDOrig.captured then
											kamuiNoSideCDOrig.captured = true
											kamuiNoSideCDOrig.noDash = Workspace:GetAttribute("NoDashCooldown")
											kamuiNoSideCDOrig.effect = Workspace:GetAttribute("EffectAffects")
										end

										if Workspace:GetAttribute("NoDashCooldown") ~= true then
											Workspace:SetAttribute("NoDashCooldown", true)
										end

										if Workspace:GetAttribute("EffectAffects") ~= 1 then
											Workspace:SetAttribute("EffectAffects", 1)
											return
										end
									end
								end
							end

							local function fn38()
								if kamuiNoSideCDOrig.captured then
									kamuiNoSideCDOrig.captured = false
									Workspace:SetAttribute("NoDashCooldown", kamuiNoSideCDOrig.noDash)
									Workspace:SetAttribute("EffectAffects", kamuiNoSideCDOrig.effect)
									return
								end
							end

							fn36 = function(arg)
								local v48 = pcall
								local v49

								if arg then
									v49 = fn37
								else
									v49 = fn38
								end

								v48(v49)
							end
						end

						do
							do
								local fn37

								do
									fn37 = function(arg)
										pcall(function()
											arg:SetAttribute("CustomSideDashCooldown", nil)
											arg:SetAttribute("AfterimageDash", nil)
										end)
									end

									fn36(false)

									do
										local function fn38(character)
											kamuiMovementConns2[#kamuiMovementConns2 + 1] = character.DescendantAdded:Connect(function(descendant)
												if fn32() then
													if kamuiMovement2.NoSideCD then
														if tbl17[descendant.Name] then
															task.defer(function()
																pcall(descendant.Destroy, descendant)
															end)

															return
														end
													end
												end
											end)
										end

										if localPlayer.Character then
											fn38(localPlayer.Character)
										end

										kamuiMovementConns2[#kamuiMovementConns2 + 1] = localPlayer.CharacterAdded:Connect(fn38)
									end
								end

								local flag11 = false

								kamuiMovementConns2[#kamuiMovementConns2 + 1] = v26.Heartbeat:Connect(function()
									if fn32() then
										local character = localPlayer.Character

										if kamuiMovement2.NoSideCD then
											flag11 = true
											fn36(true)

											if character then
												if character:GetAttribute("CustomSideDashCooldown") ~= 0 then
													pcall(character.SetAttribute, character, "CustomSideDashCooldown", 0)
												end

												for k in pairs(tbl17) do
													local v48 = character:FindFirstChild(k)

													if v48 then
														pcall(v48.Destroy, v48)
													end
												end

												return
											end

											return
										end

										if flag11 then
											flag11 = false
											fn36(false)
											if character then
												fn37(character)
												return
											end
										end

										return
									end
								end)
							end

							do
								kamuiMovement = _G.KAMUI_Movement
								kamuiMovementConns = _G.KAMUI_MovementConns

								do
									local tbl18 = {
										"Counter",
										"HunterCounter",
										"DoingEmote",
										"CancelEmote",
										"CancelEmote2",
										"BeingLaunched",
										"Ragdoll",
										"Freeze",
										"BarrageBind",
										"NoJump",
									}

									fn35 = function(arg)
										for _, v48 in ipairs(tbl18) do
											if arg:FindFirstChild(v48) then
												return true
											end
										end

										return false
									end
								end
							end

							do
								local function fn37(character)
									kamuiMovementConns[#kamuiMovementConns + 1] = character.DescendantAdded:Connect(function(descendant)
										if fn32() then
											if kamuiMovement.NoStun then
												if descendant.Name == "Freeze" then
													task.defer(function()
														pcall(descendant.Destroy, descendant)
													end)

													return
												end
											end
										end
									end)
								end

								if localPlayer.Character then
									fn37(localPlayer.Character)
								end

								kamuiMovementConns[#kamuiMovementConns + 1] = localPlayer.CharacterAdded:Connect(fn37)
							end

							kamuiMovementConns[#kamuiMovementConns + 1] = v26.Heartbeat:Connect(function()
								if fn32() then
									if not kamuiMovement.NoStun then
										if not kamuiMovement.NoFatigue then
											return
										end
									end

									local character = localPlayer.Character

									if character then
										if kamuiMovement.NoStun then
											local freeze = character:FindFirstChild("Freeze")

											if freeze then
												pcall(freeze.Destroy, freeze)
											end
										end

										if kamuiMovement.NoFatigue then
											local humanoid = character:FindFirstChildOfClass("Humanoid")
											local jumpPower

											if kamuiMovement.SJEnabled then
												jumpPower = kamuiMovement.JumpPower

												if not jumpPower then
													jumpPower = 50
												end
											else
												jumpPower = 50
											end
											if humanoid then
												if humanoid.JumpPower ~= jumpPower then
													if not fn35(character) then
														pcall(function()
															humanoid.UseJumpPower = true
															humanoid.JumpPower = jumpPower
														end)
													end
												end
											end

											return
										end

										return
									end

									return
								end
							end)

							do
								local flag11 = false

								fn34 = function()
									if fn32() then
										if not kamuiMovement.SJEnabled then
											if not flag11 then
												return
											end
										end

										local character = localPlayer.Character
										local humanoid = character and character:FindFirstChildOfClass("Humanoid")
										if humanoid then
											if kamuiMovement.SJEnabled then
												flag11 = true

												if not fn35(character) then
													pcall(function()
														if humanoid.WalkSpeed ~= kamuiMovement.WalkSpeed then
															humanoid.WalkSpeed = kamuiMovement.WalkSpeed
														end

														if humanoid.JumpPower == kamuiMovement.JumpPower then
															if humanoid.UseJumpPower then
																return
															end
														end

														humanoid.UseJumpPower = true
														humanoid.JumpPower = kamuiMovement.JumpPower
													end)

													return
												end
											elseif flag11 then
												flag11 = false

												pcall(function()
													humanoid.WalkSpeed = 16
													humanoid.JumpPower = 50
												end)

												return
											end
										end

										return
									end
								end
							end
						end
					end

					local fn36

					do
						local touchEnabled = UserInputService.TouchEnabled
						local flag11

						if touchEnabled then
							local touch = Enum.UserInputType.Touch
							flag11 = UserInputService:GetLastInputType() == touch
						else
							flag11 = touchEnabled
						end

						kamuiMovementConns[#kamuiMovementConns + 1] = UserInputService.LastInputTypeChanged:Connect(function(arg)
							flag11 = UserInputService.TouchEnabled and arg == Enum.UserInputType.Touch
						end)

						fn36 = function()
							return flag11
						end
					end

					kamuiMovementConns[#kamuiMovementConns + 1] = v26.PreSimulation:Connect(function()
						if fn36() then
							fn34()
							return
						end
					end)

					kamuiMovementConns[#kamuiMovementConns + 1] = v26.Heartbeat:Connect(function()
						if fn36() then
							return
						end
						fn34()
					end)

					do
						local connection4 = nil
						local v48 = nil

						local function fn37(character)
							if connection4 then
								connection4:Disconnect()
								connection4 = nil
							end

							v48 = nil

							task.spawn(function()
								local humanoid = character:FindFirstChildOfClass("Humanoid") or character:WaitForChild("Humanoid", 10)

								if fn32() then
									if not (localPlayer.Character ~= character or not humanoid) and humanoid:IsA("Humanoid") then
										connection4 = humanoid.StateChanged:Connect(function(old, new)
											if fn32() then
												if localPlayer.Character == character then
													if new == Enum.HumanoidStateType.Jumping then
														if fn36() then
															if kamuiMovement.SJEnabled then
																if not kamuiMovement.Blinking then
																	if not fn35(character) then
																		local n55 = kamuiMovement.JumpPower - 50

																		if math.abs(n55) > 0.001 then
																			local tbl17 = {}
																			local v49 = character

																			if n55 then
																				tbl17.char = v49
																				tbl17.hum = humanoid
																				tbl17.started = os.clock()
																				v48 = tbl17
																				return
																			end

																			return (nil)(nil)
																		end
																	end
																end
															end
														end
													end
												end
											end
										end)

										kamuiMovementConns[#kamuiMovementConns + 1] = connection4
										return
									end

									return
								end
							end)
						end

						if localPlayer.Character then
							fn37(localPlayer.Character)
						end

						kamuiMovementConns[#kamuiMovementConns + 1] = localPlayer.CharacterAdded:Connect(fn37)

						kamuiMovementConns[#kamuiMovementConns + 1] = v26.PreSimulation:Connect(function()
							local v49 = v48

							if v49 then
								v48 = nil

								if fn32() then
									if localPlayer.Character == v49.char then
										if fn36() then
											if kamuiMovement.SJEnabled then
												if not (kamuiMovement.Blinking or fn35(v49.char)) and not (v49.hum.Health <= 0) then
													local started = v49.started
													if not (os.clock() - started > 0.15) then
														local state_ = v49.hum:GetState()

														if state_ ~= Enum.HumanoidStateType.Jumping then
															if state_ ~= Enum.HumanoidStateType.Freefall then
																return
															end
														end

														local humanoidRootPart = v49.char:FindFirstChild("HumanoidRootPart")

														if humanoidRootPart then
															if not humanoidRootPart.Anchored then
																local function fn38()
																	local assemblyLinearVelocity = humanoidRootPart.AssemblyLinearVelocity
																	local z = assemblyLinearVelocity.Z
																	humanoidRootPart.AssemblyLinearVelocity = Vector3.new(assemblyLinearVelocity.X, math.max(0, kamuiMovement.JumpPower), z)
																end

																pcall(fn38)
																return
															end
														end

														return
													end
												end
											end

											return
										end

										return
									end
								end

								return
							end
						end)
					end
				end

				do
					local kamuiMovement, kamuiMovementConns, v48

					do
						local n55, fn34, fn35, fn36

						do
							kamuiMovement = _G.KAMUI_Movement
							kamuiMovementConns = _G.KAMUI_MovementConns
							n55 = 0
							v48 = nil

							do
								local tbl17 = {}

								fn34 = function()
									local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")

									if playerGui then
										for _, child in ipairs(playerGui:GetChildren()) do
											if child:IsA("ScreenGui") then
												if tbl17[child] == nil then
													tbl17[child] = child.ResetOnSpawn
													child.ResetOnSpawn = false
												end
											end
										end

										return
									end
								end

								fn35 = function()
									for k, v49 in pairs(tbl17) do
										if k.Parent then
											k.ResetOnSpawn = v49
										end

										tbl17[k] = nil
									end
								end

								fn36 = function()
									return Workspace.CurrentCamera
								end
							end
						end

						do
							local function kamuiBlinkFinish()
								local v49 = v48
								if not v49 then
									return
								end
								v48 = nil

								for _, conn in ipairs(v49.conns) do
									local function fn37()
										conn:Disconnect()
									end

									pcall(fn37)
								end

								local cFrame = nil
								local assemblyLinearVelocity = nil

								if v49.cRoot then
									cFrame = nil
									assemblyLinearVelocity = nil

									if v49.cRoot.Parent then
										cFrame = v49.cRoot.CFrame
										assemblyLinearVelocity = v49.cRoot.AssemblyLinearVelocity
									end
								end

								local flag11 = v49.char.Parent ~= nil

								if flag11 then
									flag11 = v49.root.Parent ~= nil

									if flag11 then
										flag11 = v49.hum.Health > 0

										if flag11 then
											if not v49.mobileCloneDriving then
												localPlayer.Character = v49.char
											end

											for k, v50 in pairs(v49.collide) do
												if k.Parent then
													k.CanCollide = v50
												end
											end

											if cFrame then
												v49.root.CFrame = cFrame
											end

											v49.root.Anchored = v49.anchored

											if assemblyLinearVelocity then
												v49.root.AssemblyLinearVelocity = assemblyLinearVelocity
											end

											local v50 = fn36()

											if v50 then
												v50.CameraSubject = v49.hum
											end
										end
									end
								end

								local function fn37()
									v49.clone:Destroy()
								end

								pcall(fn37)

								if UserInputService.TouchEnabled then
									if kamuiMovement.BlinkMobile then
										if flag11 then
											if not v49.mobileCloneDriving then
												local function fn38()
													if fn32() then
														if not (v48 or localPlayer.Character ~= v49.char) then
															pcall(function()
																local playerScripts = localPlayer:FindFirstChild("PlayerScripts")

																if playerScripts then
																	local playerModule = playerScripts:FindFirstChild("PlayerModule")

																	if playerModule then
																		local controls = require(playerModule):GetControls()
																		if controls then
																			controls:Enable()
																			return
																		end
																		return
																	end
																end
															end)
														end

														return
													end
												end

												task.delay(0.3, fn38)
											end
										end
									end
								end

								local function fn38()
									if v48 then
										return
									end
									fn35()
								end

								task.delay(1.5, fn38)
							end

							local n56, fn37

							if _G.KAMUI_BlinkFinish then
								pcall(_G.KAMUI_BlinkFinish)
							end
							_G.KAMUI_BlinkFinish = kamuiBlinkFinish

							fn37 = function()
								local character = localPlayer.Character

								if character then
									local humanoid = character:FindFirstChildOfClass("Humanoid")
									local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")

									if humanoid then
										if humanoidRootPart then
											if not (humanoid.Health <= 0) then
												local archivable = character.Archivable
												character.Archivable = true

												local function fn38()
													return character:Clone()
												end

												local ok, character2 = pcall(fn38)
												character.Archivable = archivable

												if ok then
													if character2 then
														local humanoid2 = character2:FindFirstChildOfClass("Humanoid")
														local humanoidRootPart2 = character2:FindFirstChild("HumanoidRootPart")
														local v49, n61, fn39

														if humanoid2 then
															if humanoidRootPart2 then
																local tbl17 = {
																	char = character,
																	hum = humanoid,
																	root = humanoidRootPart,
																	clone = character2,
																	cHum = humanoid2,
																	cRoot = humanoidRootPart2,
																	collide = {},
																	anchored = humanoidRootPart.Anchored,
																	conns = {},
																}

																for _, descendant in ipairs(character:GetDescendants()) do
																	if descendant:IsA("BasePart") then
																		tbl17.collide[descendant] = descendant.CanCollide
																		descendant.CanCollide = false
																	end
																end

																humanoidRootPart.Anchored = true
																humanoidRootPart2.CFrame = humanoidRootPart.CFrame
																character2.Parent = Workspace
																v48 = tbl17
																tbl17.mobileCloneDriving = UserInputService.TouchEnabled and kamuiMovement.BlinkMobile

																if tbl17.mobileCloneDriving then
																	local n62 = #tbl17.conns + 1

																	local function fn40()
																		if v48 ~= tbl17 or localPlayer.Character ~= character then
																			return
																		end

																		if humanoid.Parent then
																			if not (humanoid.Health <= 0) and humanoid2.Parent then
																				if not (humanoid2.Health <= 0) then
																					pcall(function()
																						humanoid2:Move(humanoid.MoveDirection, false)
																						if humanoid.Jump then
																							humanoid2.Jump = true
																							return
																						end
																					end)

																					return
																				end
																			end

																			return
																		end
																	end

																	tbl17.conns[n62] = v26.Heartbeat:Connect(fn40)

																	tbl17.conns[#tbl17.conns + 1] = humanoid:GetPropertyChangedSignal("Jump"):Connect(function()
																		if v48 == tbl17 then
																			if humanoid.Jump then
																				if humanoid2.Parent then
																					pcall(function()
																						humanoid2.Jump = true
																					end)

																					return
																				end
																			end
																		end
																	end)
																else
																	fn34()
																	localPlayer.Character = character2
																end

																local v50 = fn36()

																if v50 then
																	v50.CameraSubject = humanoid2
																end

																local n62 = #tbl17.conns + 1

																local function fn40()
																	kamuiMovement.BlinkSet(false)
																end

																tbl17.conns[n62] = humanoid.Died:Connect(fn40)

																tbl17.conns[#tbl17.conns + 1] = humanoid2.Died:Connect(function()
																	kamuiMovement.BlinkSet(false)
																end)

																return true
															end
														end
														v49 = pcall

														fn39 = function()
															character2:Destroy()
														end

														v49(fn39)
														return false, "clone has no Humanoid / HumanoidRootPart"
													end
												end

												return false, "could not clone the character"
											end
										end
									end
								end

								return false, "no living character"
							end

							kamuiMovement.BlinkSet = function(arg)
								local flag11

								if arg then
									flag11 = true
								else
									flag11 = false
								end

								if flag11 ~= kamuiMovement.Blinking then
									if flag11 then
										local v49, v50 = fn37()

										if not v49 then
											warn("[KAMUI blink] could not start: " .. tostring(v50))
											if kamuiMovement.BlinkPaint then
												pcall(kamuiMovement.BlinkPaint)
												return
											end
											return
										end

										n55 = os.clock()
										kamuiMovement.Blinking = true
										print("[KAMUI blink] ON - real body frozen, you control the clone")
									else
										kamuiMovement.Blinking = false
										kamuiBlinkFinish()
										print("[KAMUI blink] released - snapped to the new position")
									end

									if kamuiMovement.BlinkPaint then
										pcall(kamuiMovement.BlinkPaint)
										return
									end
									return
								end
							end
						end

						kamuiMovementConns[#kamuiMovementConns + 1] = v26.Heartbeat:Connect(function()
							if fn32() then
								if kamuiMovement.Blinking then
									if kamuiMovement.AutoStop then
										local n56 = os.clock() - n55
										local blinkMax = kamuiMovement.BlinkMax

										if blinkMax and blinkMax <= n56 or not blinkMax and n56 >= 2 then
											kamuiMovement.BlinkSet(false)
											return
										end
									end
								end

								return
							end
						end)
					end

					kamuiMovementConns[#kamuiMovementConns + 1] = UserInputService.InputBegan:Connect(function(input, gameProcessed)
						local v49 = input
						local v50 = gameProcessed

						if fn32() then
							if kamuiMovement.BlinkCapturing then
								if v49.UserInputType == Enum.UserInputType.Keyboard then
									kamuiMovement.LastCapturedInput = v49
									kamuiMovement.BlinkCapturing = false

									if v49.KeyCode ~= Enum.KeyCode.Escape then
										kamuiMovement.BlinkKey = v49.KeyCode.Name
									end

									if kamuiMovement.BlinkKeyPaint then
										pcall(kamuiMovement.BlinkKeyPaint)
										return
									end
									return
								end
							end
							if not (v50 or UserInputService:GetFocusedTextBox() or kamuiMovement.FakeLagCapturing) and not (kamuiMovement.FlyCapturing or v49.UserInputType ~= Enum.UserInputType.Keyboard) and kamuiMovement.BlinkKey ~= "None" then
								if v49.KeyCode.Name == kamuiMovement.BlinkKey then
									kamuiMovement.BlinkSet(not kamuiMovement.Blinking)
								end

								return
							end

							return
						end
					end)

					do
						local n55 = #kamuiMovementConns + 1

						local function fn34(character)
							if v48 then
								if character == v48.clone or character == v48.char then
									return
								end
							end

							if kamuiMovement.Blinking then
								kamuiMovement.BlinkSet(false)
								return
							end
						end

						kamuiMovementConns[n55] = localPlayer.CharacterAdded:Connect(fn34)
					end
				end

				do
					do
						local kamuiMovement = _G.KAMUI_Movement
						local kamuiMovementConns = _G.KAMUI_MovementConns
						local incomingReplicationLag = nil

						local function fn34()
							local ok, result = pcall(function()
								return settings().Network
							end)

							if ok then
								if result then
									return result
								end
							end

							return nil
						end

						local function kamuiFakeLagRestore()
							local v48 = fn34()

							if v48 then
								if incomingReplicationLag ~= nil then
									pcall(function()
										v48.IncomingReplicationLag = incomingReplicationLag
									end)
								end
							end

							incomingReplicationLag = nil
						end

						local fn35, n55, fakeLagApply

						if _G.KAMUI_FakeLagRestore then
							pcall(_G.KAMUI_FakeLagRestore)
						end
						_G.KAMUI_FakeLagRestore = kamuiFakeLagRestore

						fn35 = function()
							local v48 = fn34()
							if not v48 then
								return false, "settings().Network is not available in this executor"
							end

							local ok, result = pcall(function()
								if incomingReplicationLag == nil then
									incomingReplicationLag = v48.IncomingReplicationLag
								end

								v48.IncomingReplicationLag = math.clamp(kamuiMovement.FakeLagMs or 50, 0, 5000) / 1000
							end)

							if ok then
								return true
							end
							incomingReplicationLag = nil
							return false, tostring(result)
						end

						fakeLagApply = function()
							if kamuiMovement.FakeLag then
								fn35()
								return
							end
						end

						kamuiMovement.FakeLagApply = fakeLagApply

						kamuiMovement.FakeLagSet = function(arg)
							local flag11

							if arg then
								flag11 = true
							else
								flag11 = false
							end

							if flag11 ~= kamuiMovement.FakeLag then
								if flag11 then
									local v48, v49 = fn35()

									if not v48 then
										warn("[KAMUI fakelag] could not start: " .. tostring(v49))
										if kamuiMovement.FakeLagPaint then
											pcall(kamuiMovement.FakeLagPaint)
											return
										end
										return
									end

									kamuiMovement.FakeLag = true
									print("[KAMUI fakelag] ON - +" .. tostring(kamuiMovement.FakeLagMs) .. " ms")
								else
									kamuiMovement.FakeLag = false
									kamuiFakeLagRestore()
									print("[KAMUI fakelag] OFF")
								end

								if kamuiMovement.FakeLagPaint then
									pcall(kamuiMovement.FakeLagPaint)
									return
								end
								return
							end
						end

						kamuiMovementConns[#kamuiMovementConns + 1] = UserInputService.InputBegan:Connect(function(input, gameProcessed)
							local v48 = input
							local v49 = gameProcessed

							if fn32() then
								if kamuiMovement.FakeLagCapturing then
									if v48.UserInputType == Enum.UserInputType.Keyboard then
										kamuiMovement.LastCapturedInput = v48
										kamuiMovement.FakeLagCapturing = false

										if v48.KeyCode ~= Enum.KeyCode.Escape then
											kamuiMovement.FakeLagKey = v48.KeyCode.Name
										end

										if kamuiMovement.FakeLagPaint then
											pcall(kamuiMovement.FakeLagPaint)
											return
										end
										return
									end
								end

								if not (v49 or UserInputService:GetFocusedTextBox() or kamuiMovement.BlinkCapturing or kamuiMovement.FlyCapturing) and kamuiMovement.LastCapturedInput ~= v48 then
									if v48.UserInputType == Enum.UserInputType.Keyboard then
										if kamuiMovement.FakeLagKey ~= "None" and v48.KeyCode.Name == kamuiMovement.FakeLagKey then
											kamuiMovement.FakeLagSet(not kamuiMovement.FakeLag)
											return
										end
									end

									return
								end

								return
							end
						end)
					end
				end

				do
					do
						local v48, v49, v50 = ipairs({
							{ textButton20, 18 },
							{ textButton21, 44 },
							{ textButton22, 70 },
							{
								_G.KAMUI_CombatTab.Btn,
								116,
							},
							{
								_G.KAMUI_MovementTab.Btn,
								142,
							},
							{ textButton23, 188 },
							{ textButton24, 214 },
							{ _G.KAMUI_GuiTab.Btn, 240 },
							{
								_G.KAMUI_MusicTab.Btn,
								266,
							},
						})

						q_1 = 2
						t_1 = geniter({}, v48, v49, v50)

						for _, v51 in v48, v49, v50 do
							v51[1].Position = UDim2.new(0, 0, 0, v51[2])
							v51[1].Size = UDim2.new(1, 0, 0, 24)
						end
					end
				end

				do
					t_1 = t_0
					h_1 = h_0
					E_1 = E_0
					q_1 = q_0
					textLabel2 = Instance.new("TextLabel")
					textLabel2.Parent = scrollingFrame5
					textLabel2.Size = UDim2.new(1, -20, 0, 22)
					textLabel2.Position = UDim2.new(0, 10, 0, 2)
					textLabel2.BackgroundTransparency = 1
					textLabel2.Text = "Skills Color"
					textLabel2.TextColor3 = tbl14.Text
					textLabel2.Font = Enum.Font.GothamBold
					textLabel2.TextSize = 12
					textLabel2.TextXAlignment = Enum.TextXAlignment.Left
					frame2 = Instance.new("Frame")
					frame2.Parent = scrollingFrame5
					frame2.Size = UDim2.new(0, 210, 0, 28)
					frame2.Position = UDim2.new(0.5, -105, 0, 30)
					frame2.BackgroundColor3 = Color3.fromRGB(n10, n11, n12)
					frame2.BorderSizePixel = 0
					fn11(frame2, 6)

					do
						local uiStroke3 = Instance.new("UIStroke")
						uiStroke3.Parent = frame2
						uiStroke3.Color = tbl14.Red
						uiStroke3.Thickness = 1
					end
				end

				textLabel3 = Instance.new("TextLabel")
				textLabel3.Parent = frame2
				textLabel3.Size = UDim2.new(1, 0, 1, 0)
				textLabel3.BackgroundTransparency = 1
				textLabel3.Text = "   "
				textLabel3.TextColor3 = tbl14.Text
				textLabel3.Font = Enum.Font.GothamSemibold
				textLabel3.TextSize = 10

				do
					local function fn34(parent, text, arg, arg2, backgroundColor3, arg4)
						local frame13 = Instance.new("Frame")
						frame13.Parent = parent
						frame13.Size = UDim2.new(0, 210, 0, 30)
						frame13.Position = UDim2.new(0.5, -105, 0, arg)
						frame13.BackgroundTransparency = 1
						local textLabel9 = Instance.new("TextLabel")
						textLabel9.Parent = frame13
						textLabel9.Size = UDim2.new(0, 25, 0, 20)
						textLabel9.Position = UDim2.new(0, 0, 0, 5)
						textLabel9.BackgroundTransparency = 1
						textLabel9.Text = text
						textLabel9.TextColor3 = tbl14.MutedText
						textLabel9.Font = Enum.Font.GothamBold
						textLabel9.TextSize = 10
						local textBox2 = Instance.new("TextBox")
						textBox2.Parent = frame13
						textBox2.Size = UDim2.new(0, 35, 0, 20)
						textBox2.Position = UDim2.new(1, -35, 0, 5)
						textBox2.BackgroundColor3 = tbl14.BackgroundMedium
						textBox2.BorderSizePixel = 0
						textBox2.TextColor3 = tbl14.Text
						textBox2.Font = Enum.Font.Gotham
						textBox2.TextSize = 10
						textBox2.Text = tostring(arg2)
						textBox2.ClearTextOnFocus = false
						textBox2.TextXAlignment = Enum.TextXAlignment.Center
						fn11(textBox2, 4)
						local frame14 = Instance.new("Frame")
						frame14.Parent = frame13
						frame14.Size = UDim2.new(0, 145, 0, 8)
						frame14.Position = UDim2.new(0, 30, 0.5, -4)
						frame14.BackgroundColor3 = tbl14.BackgroundMedium
						frame14.BorderSizePixel = 0
						frame14.Active = true
						frame14.ZIndex = 10
						fn11(frame14, 4)
						frame14:SetAttribute("KamuiNoDrag", true)
						local frame15 = Instance.new("Frame")
						frame15.Parent = frame14
						frame15.Size = UDim2.new(arg2 / 255, 0, 1, 0)
						frame15.BackgroundColor3 = backgroundColor3
						frame15.BorderSizePixel = 0

						fn11(frame15, 4)
						local flag11 = false
						local n55 = arg2

						local function fn35(arg5)
							n55 = math.clamp(math.floor((tonumber(arg5) or n55) + 0.5), 0, 255)
							frame15.Size = UDim2.new(n55 / 255, 0, 1, 0)
							textBox2.Text = tostring(n55)
							if arg4 then
								arg4(n55)
								return
							end
						end

						local function fn36(arg5)
							if frame14.AbsoluteSize.X <= 0 then
								return
							end
							local n57 = math.floor(math.clamp(arg5 - frame14.AbsolutePosition.X, 0, frame14.AbsoluteSize.X) / frame14.AbsoluteSize.X * 255 + 0.5)
							fn35(n57)
						end

						local inputBegan = frame14.InputBegan

						local v49 = inputBegan
						local connect = inputBegan.Connect

						local function fn37(arg5)
							if arg5.UserInputType ~= Enum.UserInputType.MouseButton1 then
								if arg5.UserInputType ~= Enum.UserInputType.Touch then
									return
								end
							end

							flag11 = true
							_G.KAMUI_SliderHeld = true
							scrollingFrame5.ScrollingEnabled = false
							fn36(arg5.Position.X)
						end

						connect(v49, fn37)
						local inputChanged = UserInputService.InputChanged
						local v50 = inputChanged
						local connect2 = inputChanged.Connect

						local function fn38(arg5)
							if flag11 then
								if arg5.UserInputType ~= Enum.UserInputType.MouseMovement then
									if arg5.UserInputType ~= Enum.UserInputType.Touch then
										return
									end
								end

								fn36(arg5.Position.X)
								return
							end
						end

						connect2(v50, fn38)

						UserInputService.InputEnded:Connect(function(input)
							if not flag11 then
								return
							end
							if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
								flag11 = false
								_G.KAMUI_SliderHeld = false
								scrollingFrame5.ScrollingEnabled = true
							end
						end)

						textBox2.FocusLost:Connect(function()
							local num = tonumber(textBox2.Text)

							if num ~= nil then
								local n59 = math.clamp(math.floor(num + 0.5), 0, 255)
								fn35(n59)
								return
							end

							textBox2.Text = tostring(n55)
						end)

						local function fn39()
							return n55
						end

						return fn39, fn35
					end

					local function fn35()
						frame2.BackgroundColor3 = Color3.fromRGB(n10, n11, n12)
						textLabel3.Text = "Pending color"
					end

					v43, v42 = fn34(scrollingFrame5, "R", 65, n10, Color3.new(1, 0.23529412, 0.23529412), function(arg)
						n10 = arg
						fn35()
					end)

					v45, v44 = fn34(scrollingFrame5, "G", 100, n11, Color3.new(0.23529412, 1, 0.23529412), function(arg)
						n11 = arg
						fn35()
					end)

					v46, v47 = fn34(scrollingFrame5, "B", 135, n12, Color3.new(0.23529412, 0.39215687, 1), function(arg)
						n12 = arg
						fn35()
					end)
				end
			end

			local uiStroke3, frame13, fn34, fn35, fn36, fn37, v48, fn38

			do
				do
					local v49, n55, tbl17, tbl18, tbl19, connection4, n56, fn39, fn40, fn41

					do
						do
							do
								local function fn42(arg)
									local v50 = arg

									if flag4 then
										if v50 then
											if v50.Parent then
												if v50:IsA("ParticleEmitter") or v50:IsA("Trail") or v50:IsA("Beam") then
													v50.Color = ColorSequence.new(color)
													return
												end

												if v50:IsA("PointLight") or v50:IsA("SpotLight") or v50:IsA("SurfaceLight") then
													v50.Color = color
													return
												end

												if v50:IsA("Highlight") then
													v50.FillColor = color
													v50.OutlineColor = color
													return
												end

												if v50:IsA("BasePart") then
													if v50.Material == Enum.Material.Neon then
														v50.Color = color
													end

													return
												end

												return
											end

											return
										end

										return
									end
								end

								local function fn43()
									if flag4 then
										for _, descendant in ipairs(Workspace:GetDescendants()) do
											fn42(descendant)
										end

										return
									end
								end

								textButton = Instance.new("TextButton")
								textButton.Parent = scrollingFrame5
								textButton.Size = UDim2.new(0, 210, 0, 32)
								textButton.Position = UDim2.new(0.5, -105, 0, 170)
								textButton.BackgroundColor3 = tbl14.DarkRed
								textButton.TextColor3 = tbl14.Text
								textButton.Text = "Apply colors"
								textButton.Font = Enum.Font.GothamSemibold
								textButton.TextSize = 11
								fn11(textButton, 6)

								textButton.MouseButton1Click:Connect(function()
									if fn32() then
										n10 = v43()
										n11 = v45()
										n12 = v46()
										local color2 = Color3.fromRGB(n10, n11, n12)
										color = color2
										flag4 = true

										if color2 then
											fn43()

											if not connection then
												connection = Workspace.DescendantAdded:Connect(function(descendant)
													if fn32() then
														if flag4 then
															task.defer(function()
																if fn32() then
																	if flag4 then
																		if descendant then
																			if descendant.Parent then
																				fn42(descendant)
																				return
																			end
																			return
																		end

																		return
																	end

																	return
																end
															end)

															return
														end

														return
													end
												end)
											end
										else
											connection = Workspace.DescendantAdded:Connect(function(descendant)
												if fn32() then
													if flag4 then
														task.defer(function()
															if fn32() then
																if flag4 then
																	if descendant then
																		if descendant.Parent then
																			fn42(descendant)
																			return
																		end
																		return
																	end

																	return
																end

																return
															end
														end)

														return
													end

													return
												end
											end)

											frame2.BackgroundColor3 = color
											textLabel3.Text = "Applied color"
											textButton.Text = "Colors applied"

											task.delay(1.2, function()
												if textButton.Parent then
													textButton.Text = "Apply colors"
													return
												end
											end)

											return
										end

										frame2.BackgroundColor3 = color
										textLabel3.Text = "Applied color"
										textButton.Text = "Colors applied"

										task.delay(1.2, function()
											if textButton.Parent then
												textButton.Text = "Apply colors"
												return
											end
										end)

										return
									end
								end)
							end

							textButton2 = Instance.new("TextButton")
							textButton2.Parent = scrollingFrame5
							textButton2.Size = UDim2.new(0, 210, 0, 32)
							textButton2.Position = UDim2.new(0.5, -105, 0, 207)
							textButton2.BackgroundColor3 = tbl14.BackgroundMedium
							textButton2.TextColor3 = tbl14.Text
							textButton2.Text = "Reset to default"
							textButton2.Font = Enum.Font.GothamSemibold
							textButton2.TextSize = 11
							fn11(textButton2, 6)

							textButton2.MouseButton1Click:Connect(function()
								if fn32() then
									flag4 = false

									if connection then
										connection:Disconnect()
										connection = nil
									end

									v42(255)
									v44(0)
									v47(0)
									n10 = 255
									n11 = 0
									n12 = 0
									color = Color3.new(1, 0, 0)
									frame2.BackgroundColor3 = color
									textLabel3.Text = "Pending color"
									textButton2.Text = "Reset"

									task.delay(1.2, function()
										if textButton2.Parent then
											textButton2.Text = "Reset to default"
											return
										end
									end)

									return
								end
							end)

							frame3 = Instance.new("Frame")
							frame3.Parent = scrollingFrame6
							frame3.Name = "FPSBoost"
							frame3.Size = UDim2.new(1, -16, 0, 58)
							frame3.Position = UDim2.new(0, 8, 0, 2)
							frame3.BackgroundColor3 = tbl14.BackgroundMedium
							frame3.BorderSizePixel = 0
							fn11(frame3, 10)
							uiStroke3 = Instance.new("UIStroke")
							uiStroke3.Parent = frame3
							uiStroke3.Color = tbl14.Red
							uiStroke3.Thickness = 1
							textLabel4 = Instance.new("TextLabel")
							textLabel4.Parent = frame3
							textLabel4.Text = "FPS Boost (No textures)"
							textLabel4.Size = UDim2.new(0, 180, 1, 0)
							textLabel4.Position = UDim2.new(0, 15, 0, 0)
							textLabel4.BackgroundTransparency = 1
							textLabel4.Font = Enum.Font.GothamBold
							textLabel4.TextSize = 11
							textLabel4.TextColor3 = tbl14.Text
							textLabel4.TextXAlignment = Enum.TextXAlignment.Left
							textButton3 = Instance.new("TextButton")
							textButton3.Name = "FPSBoostSwitch"
							textButton3.Parent = frame3
							textButton3.Size = UDim2.new(0, 56, 0, 28)
							textButton3.Position = UDim2.new(1, -66, 0.5, -14)
							textButton3.BackgroundColor3 = Color3.new(0.08627451, 0.08627451, 0.09411765)
							textButton3.BorderSizePixel = 0
							textButton3.Text = ""
							textButton3.AutoButtonColor = false
							fn11(textButton3, 100)
							frame13 = Instance.new("Frame")
							frame13.Name = "Knob"
							frame13.Parent = textButton3
							frame13.Size = UDim2.new(0, 20, 0, 20)
							frame13.Position = UDim2.new(0, 4, 0.5, -10)
							frame13.BackgroundColor3 = Color3.new(0.76862746, 0.7529412, 0.7607843)
							frame13.BorderSizePixel = 0
							fn11(frame13, 100)
							frame4 = Instance.new("Frame")
							frame4.Parent = scrollingFrame6
							frame4.Name = "DeathCounterNotifier"
							frame4.Size = UDim2.new(1, -16, 0, 58)
							frame4.Position = UDim2.new(0, 8, 0, 68)
							frame4.BackgroundColor3 = tbl14.BackgroundMedium
							frame4.BorderSizePixel = 0
							fn11(frame4, 10)

							do
								local uiStroke4 = Instance.new("UIStroke")
								uiStroke4.Parent = frame4
								uiStroke4.Color = Color3.new(0.92156863, 0.09411765, 0.08627451)
								uiStroke4.Thickness = 1
								textLabel5 = Instance.new("TextLabel")
								textLabel5.Parent = frame4
								textLabel5.Text = "Death counter Notifier"
								textLabel5.Size = UDim2.new(0, 180, 1, 0)
								textLabel5.Position = UDim2.new(0, 15, 0, 0)
								textLabel5.BackgroundTransparency = 1
								textLabel5.Font = Enum.Font.GothamBold
								textLabel5.TextSize = 11
								textLabel5.TextColor3 = tbl14.Text
								textLabel5.TextXAlignment = Enum.TextXAlignment.Left
								textButton4 = Instance.new("TextButton")
								textButton4.Name = "DeathCounterSwitch"
								textButton4.Parent = frame4
								textButton4.Size = UDim2.new(0, 56, 0, 28)
								textButton4.Position = UDim2.new(1, -66, 0.5, -14)
								textButton4.BackgroundColor3 = Color3.new(0.08627451, 0.08627451, 0.09411765)
								textButton4.BorderSizePixel = 0
								textButton4.Text = ""
								textButton4.AutoButtonColor = false
								fn11(textButton4, 100)
								local frame14 = Instance.new("Frame")
								frame14.Name = "Knob"
								frame14.Parent = textButton4
								frame14.Size = UDim2.new(0, 20, 0, 20)
								frame14.Position = UDim2.new(0, 4, 0.5, -10)
								frame14.BackgroundColor3 = Color3.new(0.76862746, 0.7529412, 0.7607843)
								frame14.BorderSizePixel = 0
								fn11(frame14, 100)

								local function fn42(arg)
									local v50 = TweenService
									local create = TweenService.Create
									local tweenInfo = TweenInfo.new(0.18, Enum.EasingStyle.Quart)
									local tbl20 = {}
									local brightRed

									if arg then
										brightRed = tbl14.BrightRed or Color3.new(0.08627451, 0.08627451, 0.09411765)
									else
										brightRed = Color3.new(0.08627451, 0.08627451, 0.09411765)
									end

									tbl20.BackgroundColor3 = brightRed
									create(v50, textButton4, tweenInfo, tbl20):Play()
									local v51 = TweenService
									local create2 = TweenService.Create
									local tweenInfo2 = TweenInfo.new(0.18, Enum.EasingStyle.Quart)
									local tbl21 = {}
									local udim2

									if arg then
										udim2 = UDim2.new(1, -24, 0.5, -10)
									else
										udim2 = UDim2.new(0, 4, 0.5, -10)
									end

									tbl21.Position = udim2
									create2(v51, frame14, tweenInfo2, tbl21):Play()
									local v52 = uiStroke4
									local brightRed2

									if arg then
										brightRed2 = tbl14.BrightRed or tbl14.Red
									else
										brightRed2 = tbl14.Red
									end

									v52.Color = brightRed2
									local v53 = frame4
									local color2

									if arg then
										color2 = Color3.new(0.11764706, 0.03137255, 0.043137256)
									else
										color2 = tbl14.BackgroundMedium
									end

									v53.BackgroundColor3 = color2
								end

								textButton4.MouseButton1Click:Connect(function()
									if fn32() then
										flag6 = not flag6
										fn42(flag6)
										if not flag6 then
											fn24()
											table.clear(tbl7)
										end
										return
									end
								end)
							end
						end

						do
							frame5 = Instance.new("Frame")
							frame5.Name = "EvasiveNotifier"
							frame5.Parent = scrollingFrame6
							frame5.BackgroundColor3 = tbl14.BackgroundMedium
							frame5.BorderSizePixel = 0
							textLabel6 = Instance.new("TextLabel")
							textLabel6.Name = "Title"
							textLabel6.Parent = frame5
							textLabel6.BackgroundTransparency = 1
							textLabel6.Text = "Evasive counter"
							textLabel6.TextColor3 = tbl14.Text
							textButton5 = Instance.new("TextButton")
							textButton5.Name = "EvasiveSwitch"
							textButton5.Parent = frame5
							textButton5.BackgroundColor3 = Color3.new(0.086274512112140656, 0.086274512112140656, 0.094117648899555206)
							textButton5.BorderSizePixel = 0
							textButton5.Text = ""
							textButton5.AutoButtonColor = false

							do
								local frame14 = Instance.new("Frame")
								frame14.Name = "Knob"
								frame14.Parent = textButton5
								frame14.BackgroundColor3 = Color3.new(0.76862746, 0.7529412, 0.7607843)
								frame14.BorderSizePixel = 0
								fn11(textButton5, 100)
								fn11(frame14, 100)
							end
						end

						v49 = tbl6
						n55 = 30

						do
							local maxDistance = 60
							local name = "KamuiEvasiveTag"
							tbl17 = {}
							tbl18 = {}
							tbl19 = {}
							connection4 = nil

							fn39 = function(arg)
								for _, v50 in ipairs(arg) do
									v50:Disconnect()
								end

								table.clear(arg)
							end

							fn40 = function(arg)
								if arg.tag then
									arg.tag:Destroy()
								end

								arg.tag = nil
								arg.label = nil
								arg.gradRight = nil
								arg.gradLeft = nil
								arg.lastSecond = nil
								arg.lastAngle = nil
							end

							local function fn42(parent, arg)
								local uiCorner = Instance.new("UICorner")
								uiCorner.CornerRadius = UDim.new(0, arg)
								uiCorner.Parent = parent
							end

							fn41 = function(arg)
								local v50 = arg

								if v50.char then
									local head = v50.char:FindFirstChild("Head")

									if head then
										local kamuiEvasiveTag = head:FindFirstChild("KamuiEvasiveTag")

										if kamuiEvasiveTag then
											kamuiEvasiveTag:Destroy()
										end

										local displayName = v50.player.DisplayName
										local humanoid = v50.char:FindFirstChildOfClass("Humanoid")
										local displayName2

										if humanoid and humanoid.DisplayName ~= "" then
											displayName2 = humanoid.DisplayName
										else
											displayName2 = displayName
										end

										local n59 = #displayName2 * 7

										local function fn43()
											n59 = game:GetService("TextService"):GetTextSize(displayName2, 14, Enum.Font.GothamSemibold, Vector2.new(1000, 100)).X
										end

										pcall(fn43)
										n59 = math.clamp(n59, 8, 220)
										local billboardGui = Instance.new("BillboardGui")
										billboardGui.Name = name
										billboardGui.Size = UDim2.new(0, 320, 0, 38)
										billboardGui.StudsOffset = Vector3.new(0, 2, 0)
										billboardGui.Adornee = head
										billboardGui.AlwaysOnTop = true
										billboardGui.MaxDistance = maxDistance
										local frame14 = Instance.new("Frame")
										frame14.Name = "CooldownCircle"
										frame14.BackgroundColor3 = Color3.new(0.09019608, 0.09019608, 0.10980392)
										frame14.BackgroundTransparency = 0.08
										frame14.BorderSizePixel = 0
										frame14.AnchorPoint = Vector2.new(0, 0.5)
										frame14.Position = UDim2.new(0.5, n59 / 2 + 5, 0.5, 0)
										frame14.Size = UDim2.new(0, 36, 0, 36)
										frame14.Parent = billboardGui
										fn42(frame14, 18)
										local uiStroke4 = Instance.new("UIStroke")
										uiStroke4.Color = Color3.new(0.2627451, 0.16862746, 0.18039216)
										uiStroke4.Thickness = 3
										uiStroke4.Parent = frame14
										local n61 = 3
										local numberSequence = NumberSequence.new
										local new = NumberSequenceKeypoint.new

										local v51 = numberSequence({
											NumberSequenceKeypoint.new(0, 0),
											NumberSequenceKeypoint.new(0.5, 0),
											NumberSequenceKeypoint.new(0.501, 1),
											new(1, 1),
										})

										local function fn44(name2, arg2, arg4)
											local frame15 = Instance.new("Frame")
											frame15.Name = name2
											frame15.BackgroundTransparency = 1
											frame15.BorderSizePixel = 0
											frame15.ClipsDescendants = true
											frame15.ZIndex = 2
											frame15.Position = UDim2.fromScale(arg2, 0)
											frame15.Size = UDim2.new(0.5, 0, 1, 0)
											frame15.Parent = frame14
											local frame16 = Instance.new("Frame")
											frame16.Name = "Ring"
											frame16.BackgroundTransparency = 1
											frame16.BorderSizePixel = 0
											frame16.ZIndex = 2
											frame16.Position = UDim2.new(arg4, 3, 0, 3)
											frame16.Size = UDim2.new(2, -2 * n61, 1, -2 * n61)
											frame16.Parent = frame15
											fn42(frame16, 100)
											local uiStroke5 = Instance.new("UIStroke")
											uiStroke5.Color = Color3.new(0.8862745, 0.09411765, 0.14509805)
											uiStroke5.Thickness = 3
											uiStroke5.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
											uiStroke5.Parent = frame16
											local uiGradient = Instance.new("UIGradient")
											uiGradient.Transparency = v51
											uiGradient.Parent = uiStroke5
											return uiGradient, 117591807
										end

										local RightHalf, v52 = fn44("RightHalf", 0.5, -1)
										local LeftHalf = fn44("LeftHalf", 0, 0)
										local textLabel9 = Instance.new("TextLabel")
										textLabel9.Name = "Seconds"
										textLabel9.BackgroundTransparency = 1
										textLabel9.Size = UDim2.new(1, 0, 1, 0)
										textLabel9.Font = Enum.Font.GothamBold
										textLabel9.TextSize = 14
										textLabel9.TextColor3 = Color3.new(1, 1, 1)
										textLabel9.Text = "30"
										textLabel9.ZIndex = 3
										textLabel9.Parent = frame14
										billboardGui.Parent = head
										v50.tag = billboardGui
										v50.label = textLabel9
										v50.gradRight = RightHalf
										v50.gradLeft = LeftHalf
										return true
									end
								end

								return false
							end
						end
					end

					local fn42

					do
						local function fn43()
							local now2 = os.clock()

							for k, v50 in pairs(tbl19) do
								local n57 = v50.endsAt - now2

								if not (n57 <= 0) and v50.char and not (k.Character ~= v50.char or k.Parent ~= Players) then
									if v50.tag then
										if not v50.tag.Parent then
											if not fn41(v50) then
												continue
											end
										end
									elseif not fn41(v50) then
										continue
									end

									local lastSecond = math.clamp(math.ceil(n57), 1, 30)

									if lastSecond ~= v50.lastSecond then
										v50.label.Text = tostring(lastSecond)
										v50.lastSecond = lastSecond
									end

									local lastAngle = math.clamp(n57 / n55, 0, 1) * 360

									if v50.lastAngle then
										if not (math.abs(lastAngle - v50.lastAngle) >= 0.5) then
											continue
										end
									end

									v50.gradRight.Rotation = math.clamp(lastAngle, 0, 180)
									v50.gradLeft.Rotation = math.clamp(lastAngle, 180, 360)
									v50.lastAngle = lastAngle
								else
									tbl19[k] = nil
									fn40(v50)
								end
							end

							if not next(tbl19) then
								if connection4 then
									connection4:Disconnect()
									connection4 = nil
									return
								end
							end
						end

						local function fn44()
							if connection4 then
								return
							end

							connection4 = v26.Heartbeat:Connect(function(deltaTime)
								if v49.enabled then
									if fn32() then
										return
									end
								end

								if connection4 then
									connection4:Disconnect()
									connection4 = nil
									return
								end
							end)
						end

						local function fn45(arg, arg2)
							local v50 = arg
							local v51 = arg2

							if v49.enabled then
								if fn32() then
									if v50.char then
										local attribute = v50.char:GetAttribute("JustEvasived")
										if not (type(attribute) ~= "number" or attribute ~= attribute or attribute <= 0) then
											if attribute ~= v50.lastValue then
												v50.lastValue = attribute

												local function fn46()
													return Workspace:GetServerTimeNow()
												end

												local ok, result = pcall(fn46)
												local n59

												if ok and type(result) == "number" then
													local n60 = result - attribute

													if n60 >= -2 and n60 < n55 then
														n59 = n55 - math.max(n60, 0)

														if n59 then
															v50.endsAt = os.clock() + n59
															tbl19[v50.player] = v50

															if v50.tag then
																v50.lastSecond = nil
																v50.lastAngle = nil
															end

															fn43()
															fn44()
															return
														end
													else
														if not (math.abs(n60) < 86400) then
															n59 = nil

															if v51 then
																n59 = 30
															end

															if n59 then
																v50.endsAt = os.clock() + n59
																tbl19[v50.player] = v50

																if v50.tag then
																	v50.lastSecond = nil
																	v50.lastAngle = nil
																end

																fn43()
																fn44()
																return
															end
														end
													end
												else
													n59 = nil

													if v51 then
														n59 = 30
														v50.endsAt = os.clock() + n59
														tbl19[v50.player] = v50

														if v50.tag then
															v50.lastSecond = nil
															v50.lastAngle = nil
														end

														fn43()
														fn44()
														return
													end

													if n59 then
														v50.endsAt = os.clock() + n59
														tbl19[v50.player] = v50

														if v50.tag then
															v50.lastSecond = nil
															v50.lastAngle = nil
														end

														fn43()
														fn44()
														return
													end
												end

												return
											end

											return
										end
									end

									return
								end

								return
							end
						end

						fn42 = function(arg, char)
							fn39(arg.characterConnections)
							tbl19[arg.player] = nil
							fn40(arg)
							arg.char = char
							arg.lastValue = nil

							if char then
								table.insert(arg.characterConnections, char:GetAttributeChangedSignal("JustEvasived"):Connect(function()
									fn45(arg, true)
								end))

								fn45(arg, false)
								return
							end
						end
					end

					do
						local function fn43(player)
							local v50 = tbl17[player]

							if v50 then
								tbl17[player] = nil
								tbl19[player] = nil
								fn40(v50)
								fn39(v50.characterConnections)
								fn39(v50.playerConnections)
								return
							end
						end

						local function fn44(player)
							if player ~= localPlayer then
								if not tbl17[player] then
									local tbl20 = { player = player, characterConnections = {}, playerConnections = {} }
									tbl17[player] = tbl20

									table.insert(tbl20.playerConnections, player.CharacterAdded:Connect(function(character)
										fn42(tbl20, character)
									end))

									table.insert(tbl20.playerConnections, player.CharacterRemoving:Connect(function(character)
										if tbl20.char ~= character then
											return
										end
										fn42(tbl20, nil)
									end))

									fn42(tbl20, player.Character)
								end
								return
							end
						end

						local function stop()
							v49.enabled = false
							fn39(tbl18)

							for k in pairs(tbl17) do
								fn43(k)
							end

							if connection4 then
								connection4:Disconnect()
								connection4 = nil
							end

							table.clear(tbl19)
						end

						v49.stop = stop

						v49.start = function()
							if v49.enabled then
								return
							end
							v49.enabled = true
							table.insert(tbl18, Players.PlayerAdded:Connect(fn44))
							table.insert(tbl18, Players.PlayerRemoving:Connect(fn43))

							for _, player in ipairs(Players:GetPlayers()) do
								fn44(player)
							end
						end
					end

					_G.KAMUI_EvasiveCleanup = v49.stop
				end

				do
					local v49, connect, v50, fn39

					do
						local fn40

						do
							do
								local v51, connect2

								do
									do
										local mouseButton1Click = textButton5.MouseButton1Click
										v51 = mouseButton1Click
										connect2 = mouseButton1Click.Connect
									end
								end

								local function fn41()
									if fn32() then
										if tbl6.enabled then
											tbl6.stop()
										else
											tbl6.start()
										end

										local v52 = TweenService
										local create = TweenService.Create
										local tweenInfo = TweenInfo.new(0.18, Enum.EasingStyle.Quart)
										local tbl17 = {}
										local brightRed

										if tbl6.enabled then
											brightRed = tbl14.BrightRed or Color3.new(0.08627451, 0.08627451, 0.09411765)
										else
											brightRed = Color3.new(0.08627451, 0.08627451, 0.09411765)
											tbl17.BackgroundColor3 = brightRed
											local v53 = create(v52, textButton5, tweenInfo, tbl17)
											v53:Play()
											return
										end

										tbl17.BackgroundColor3 = brightRed
										create(v52, textButton5, tweenInfo, tbl17):Play()
										return
									end
								end

								connect2(v51, fn41)
							end

							frame6 = Instance.new("Frame")
							frame6.Parent = scrollingFrame6
							frame6.Name = "HeadlessKorblox"
							frame6.Size = UDim2.new(1, -16, 0, 58)
							frame6.Position = UDim2.new(0, 8, 0, 134)
							frame6.BackgroundColor3 = tbl14.BackgroundMedium
							frame6.BorderSizePixel = 0
							fn11(frame6, 10)

							do
								local uiStroke4 = Instance.new("UIStroke")
								uiStroke4.Parent = frame6
								uiStroke4.Color = tbl14.Red
								uiStroke4.Thickness = 1
								textLabel7 = Instance.new("TextLabel")
								textLabel7.Parent = frame6
								textLabel7.Text = "Headless & Korblox"
								textLabel7.Size = UDim2.new(0, 180, 1, 0)
								textLabel7.Position = UDim2.new(0, 15, 0, 0)
								textLabel7.BackgroundTransparency = 1
								textLabel7.Font = Enum.Font.GothamBold
								textLabel7.TextSize = 11
								textLabel7.TextColor3 = tbl14.Text
								textLabel7.TextXAlignment = Enum.TextXAlignment.Left
								textButton6 = Instance.new("TextButton")
								textButton6.Name = "HeadlessKorbloxSwitch"
								textButton6.Parent = frame6
								textButton6.Size = UDim2.new(0, 56, 0, 28)
								textButton6.Position = UDim2.new(1, -66, 0.5, -14)
								textButton6.BackgroundColor3 = Color3.new(0.08627451, 0.08627451, 0.09411765)
								textButton6.BorderSizePixel = 0
								textButton6.Text = ""
								textButton6.AutoButtonColor = false
								fn11(textButton6, 100)
								local frame14 = Instance.new("Frame")
								frame14.Name = "Knob"
								frame14.Parent = textButton6
								frame14.Size = UDim2.new(0, 20, 0, 20)
								frame14.Position = UDim2.new(0, 4, 0.5, -10)
								frame14.BackgroundColor3 = Color3.new(0.76862746, 0.7529412, 0.7607843)
								frame14.BorderSizePixel = 0
								fn11(frame14, 100)

								fn40 = function(arg)
									local v51 = TweenService
									local create = TweenService.Create
									local tweenInfo = TweenInfo.new(0.18, Enum.EasingStyle.Quart)
									local tbl17 = {}
									local brightRed

									if arg then
										brightRed = tbl14.BrightRed or Color3.new(0.08627451, 0.08627451, 0.09411765)
									else
										brightRed = Color3.new(0.08627451, 0.08627451, 0.09411765)
									end

									tbl17.BackgroundColor3 = brightRed
									create(v51, textButton6, tweenInfo, tbl17):Play()
									local v52 = TweenService
									local create2 = TweenService.Create
									local tweenInfo2 = TweenInfo.new(0.18, Enum.EasingStyle.Quart)
									local tbl18 = {}
									local udim2

									if arg then
										udim2 = UDim2.new(1, -24, 0.5, -10)
									else
										udim2 = UDim2.new(0, 4, 0.5, -10)
									end

									tbl18.Position = udim2
									create2(v52, frame14, tweenInfo2, tbl18):Play()
									local v53 = uiStroke4
									local brightRed2

									if arg then
										brightRed2 = tbl14.BrightRed or tbl14.Red
									else
										brightRed2 = tbl14.Red
									end

									v53.Color = brightRed2
									local v54 = frame6
									local color2

									if arg then
										color2 = Color3.new(0.11764706, 0.03137255, 0.043137256)
									else
										color2 = tbl14.BackgroundMedium
									end

									v54.BackgroundColor3 = color2
								end
							end
						end

						do
							local mouseButton1Click = textButton6.MouseButton1Click
							v49 = mouseButton1Click
							connect = mouseButton1Click.Connect
						end

						fn39 = function()
							if fn32() then
								flag7 = not flag7
								fn21(flag7)
								fn22(flag7)
								fn40(flag7)
								return
							end
						end
					end

					connect(v49, fn39)
				end

				do
					local tbl17

					do
						do
							local v49, connect

							do
								do
									local characterAdded = localPlayer.CharacterAdded
									v49 = characterAdded
									connect = characterAdded.Connect
								end
							end

							local function fn39()
								task.wait(1)

								if fn32() then
									if flag7 then
										fn21(true)
										fn22(true)
										return
									end
								end
							end

							connect(v49, fn39)
						end

						do
							M1EmoteLauncherPanel = Instance.new("Frame")
							M1EmoteLauncherPanel.Parent = scrollingFrame6
							M1EmoteLauncherPanel.Name = "M1ResetEmoteDash"
							M1EmoteLauncherPanel.Size = UDim2.new(1, -16, 0, 58)
							M1EmoteLauncherPanel.Position = UDim2.new(0, 8, 0, 198)
							M1EmoteLauncherPanel.BackgroundColor3 = tbl14.BackgroundMedium
							M1EmoteLauncherPanel.BorderSizePixel = 0
							fn11(M1EmoteLauncherPanel, 10)
							M1EmoteLauncherStroke = Instance.new("UIStroke")
							M1EmoteLauncherStroke.Parent = M1EmoteLauncherPanel
							M1EmoteLauncherStroke.Color = tbl14.Red
							M1EmoteLauncherStroke.Thickness = 1
							M1EmoteLauncherTitle = Instance.new("TextLabel")
							M1EmoteLauncherTitle.Parent = M1EmoteLauncherPanel
							M1EmoteLauncherTitle.Text = "M1 Reset & Emote Dash"
							M1EmoteLauncherTitle.Size = UDim2.new(0, 180, 1, 0)
							M1EmoteLauncherTitle.Position = UDim2.new(0, 15, 0, 0)
							M1EmoteLauncherTitle.BackgroundTransparency = 1
							M1EmoteLauncherTitle.Font = Enum.Font.GothamBold
							M1EmoteLauncherTitle.TextSize = 11
							M1EmoteLauncherTitle.TextColor3 = tbl14.Text
							M1EmoteLauncherTitle.TextXAlignment = Enum.TextXAlignment.Left
							M1EmoteOpenButton = Instance.new("TextButton")
							M1EmoteOpenButton.Name = "OpenM1EmoteGUI"
							M1EmoteOpenButton.Parent = M1EmoteLauncherPanel
							M1EmoteOpenButton.Size = UDim2.new(0, 76, 0, 28)
							M1EmoteOpenButton.Position = UDim2.new(1, -86, 0.5, -14)
							M1EmoteOpenButton.BackgroundColor3 = Color3.new(0.08627451, 0.08627451, 0.09411765)
							M1EmoteOpenButton.BorderSizePixel = 0
							M1EmoteOpenButton.Text = "OPEN"
							M1EmoteOpenButton.Font = Enum.Font.GothamBold
							M1EmoteOpenButton.TextSize = 10
							M1EmoteOpenButton.TextColor3 = tbl14.Text
							M1EmoteOpenButton.AutoButtonColor = false
							fn11(M1EmoteOpenButton, 8)

							M1EmoteOpenButton.MouseButton1Click:Connect(function()
								if fn32() then
									local ok, result = pcall(function()
										local M1Emote, v49 = _G.KAMUI_LoadModule("M1Emote")

										if not M1Emote then
											error(v49 or "M1 Reset & Emote Dash failed to load")
										end

										M1Emote()
									end)

									if ok then
										M1EmoteLauncherStroke.Color = Color3.new(0.92156863, 0.09411765, 0.08627451)
										M1EmoteOpenButton.BackgroundColor3 = Color3.new(0.39215687, 0.047058824, 0.078431375)
										return
									end

									warn("[KAMUI] M1 Reset & Emote Dash load error:", result)
									M1EmoteLauncherStroke.Color = tbl14.Red
									M1EmoteOpenButton.BackgroundColor3 = Color3.new(0.20392157, 0.03137255, 0.047058824)
									return
								end
							end)

							do
								fn34 = function(arg, arg2, arg3)
									local v49 = TweenService
									local create = TweenService.Create
									local tweenInfo = TweenInfo.new(0.18, Enum.EasingStyle.Quart)
									local tbl18 = {}
									local brightRed

									if arg3 then
										brightRed = tbl14.BrightRed or Color3.new(0.08627451, 0.08627451, 0.09411765)
									else
										brightRed = Color3.new(0.08627451, 0.08627451, 0.09411765)
									end

									tbl18.BackgroundColor3 = brightRed
									create(v49, arg, tweenInfo, tbl18):Play()
									local v50 = TweenService
									local create2 = TweenService.Create
									local tweenInfo2 = TweenInfo.new(0.18, Enum.EasingStyle.Quart)
									local tbl19 = {}
									local udim2

									if arg3 then
										udim2 = UDim2.new(1, -24, 0.5, -10)
									else
										udim2 = UDim2.new(0, 4, 0.5, -10)
									end

									tbl19.Position = udim2
									create2(v50, arg2, tweenInfo2, tbl19):Play()
								end

								tbl17 = {
									"ParticleEmitter",
									"Fire",
									"Smoke",
									"Sparkles",
									"Beam",
									"Trail",
									"Decal",
									"Texture",
									"SelectionBox",
									"SelectionSphere",
									"BillboardGui",
								}
							end
						end

						do
							local tbl18 = {
								"BloomEffect",
								"BlurEffect",
								"ColorCorrectionEffect",
								"DepthOfFieldEffect",
								"SunRaysEffect",
							}

							tbl5.getProp = function(arg, arg2)
								return arg[arg2]
							end

							tbl5.setProp = function(arg, arg2, arg3)
								arg[arg2] = arg3
							end

							tbl5.restoredSince = 0

							tbl5.pruneRestored = function()
								local n55 = #tbl3
								local n56 = 0
								E_1 = 1
								h_1 = n55 + 0
								t_1 = 1 - E_1

								while true do
									t_1 = t_1 + E_1

									if t_1 <= h_1 then
										local v49 = t_1
										local exitTo = nil

										while true do
											local v50 = tbl3[v49]
											local obj = v50.obj

											if obj then
												if obj.Parent then
													n56 += 1
													tbl3[n56] = v50
													t_1 = t_1 + E_1
													if t_1 <= h_1 then
														v49 = t_1
														continue
													end
												else
													exitTo = 1
													break
												end
											else
												exitTo = 1
											end
											break
										end

										if exitTo == 1 then
											continue
										end
									end
									break
								end

								t_1 = t_0
								h_1 = h_0
								E_1 = E_0
								E_1 = -1
								h_1 = n56 + 1 + 0
								t_1 = n55 - E_1
								t_1 = t_1 + E_1

								if t_1 >= h_1 then
									local v49 = t_1

									while true do
										tbl3[v49] = nil
										t_1 = t_1 + E_1

										if t_1 >= h_1 then
											v49 = t_1
										else
											break
										end
									end
								end
							end

							fn35 = function(arg, arg2, arg3)
								if arg then
									local ok, result = pcall(tbl5.getProp, arg, arg2)

									if ok then
										table.insert(tbl3, { obj = arg, prop = arg2, old = result })
										pcall(tbl5.setProp, arg, arg2, arg3)
										tbl5.restoredSince = tbl5.restoredSince + 1

										if tbl5.restoredSince >= 300 then
											tbl5.restoredSince = 0
											tbl5.pruneRestored()
											return
										end

										return
									end

									return
								end
							end

							fn36 = function(arg)
								E_1 = -1
								h_1 = 1
								t_1 = #tbl3 - E_1
								t_1 = t_1 + E_1

								if t_1 >= h_1 then
									local v49 = t_1

									while true do
										local v50 = tbl3[v49]
										local flag11 = false

										pcall(function()
											flag11 = arg(v50.obj)
										end)

										if flag11 then
											pcall(function()
												v50.obj[v50.prop] = v50.old
											end)

											table.remove(tbl3, v49)
										end

										t_1 = t_1 + E_1
										if t_1 >= h_1 then
											v49 = t_1
											continue
										end
										break
									end
								end
							end

							fn37 = function(arg)
								if arg then
									local function fn39()
										local level01 = Enum.QualityLevel.Level01
										settings().Rendering.QualityLevel = level01
									end

									pcall(fn39)

									if not tbl5.keepShadows then
										Lighting.GlobalShadows = false
									end

									Lighting.Brightness = 0.7
									Lighting.Ambient = Color3.new(0.27450982, 0.27450982, 0.27450982)
									Lighting.EnvironmentDiffuseScale = 0
									Lighting.EnvironmentSpecularScale = 0
									local v49, v50, v51 = ipairs(Lighting:GetDescendants())
									q_1 = 2
									t_1 = geniter({}, v49, v50, v51)
									local v52 = table.pack(t_1())

									if v52[1] then
										local v53 = v52[3]

										while true do
											for _, v54 in ipairs(tbl18) do
												if v53:IsA(v54) then
													if v53.Enabled then
														fn35(v53, "Enabled", false)
														break
													end
												end
											end

											local v54 = table.pack(t_1())
											if v54[1] then
												v53 = v54[3]
												continue
											end
											break
										end
									end
									t_1 = t_0
									h_1 = h_0
									E_1 = E_0
									q_1 = q_0

									return
								end

								local function fn39()
									local automatic = Enum.QualityLevel.Automatic
									settings().Rendering.QualityLevel = automatic
								end

								pcall(fn39)
								Lighting.GlobalShadows = tbl9.GlobalShadows
								Lighting.Brightness = tbl9.Brightness
								Lighting.Ambient = tbl9.Ambient
								Lighting.EnvironmentDiffuseScale = tbl9.EnvDiff
								Lighting.EnvironmentSpecularScale = tbl9.EnvSpec

								local function fn40(arg2)
									for _, v49 in ipairs(tbl18) do
										if arg2:IsA(v49) then
											return true
										end
									end

									return false
								end

								fn36(fn40)
							end
						end
					end

					do
						tbl5.refreshRoots = function()
							local map = Workspace:FindFirstChild("Map")
							local v49 = tbl5
							local trees

							if map then
								trees = map:FindFirstChild("Trees") or nil
							else
								trees = nil
							end

							v49.treeRoot = trees
							local v50 = tbl5
							local walls

							if map then
								walls = map:FindFirstChild("Walls") or nil
							else
								walls = nil
								v50.wallRoot = walls
								return
							end

							v50.wallRoot = walls
						end

						tbl5.restoreHidden = function(arg)
							for k, v49 in pairs(arg) do
								pcall(function()
									if k.LocalTransparencyModifier ~= 1 then
										return
									end
									k.LocalTransparencyModifier = v49
								end)

								arg[k] = nil
							end
						end

						tbl5.restoreTrees = function()
							tbl5.restoreHidden(tbl5.hidden)
							tbl5.treeRoot = nil
						end

						tbl5.restoreWalls = function()
							tbl5.restoreHidden(tbl5.hiddenWalls)
							tbl5.wallRoot = nil
						end

						do
							local function processTree(arg)
								local v49 = arg

								if flag5 then
									if v49 then
										if not tbl5.hideTrees then
											if not tbl5.hideWalls then
												return
											end
										end

										local n58, wallRoot, flag11, n59

										if tbl5.hideTrees then
											if tbl5.treeRoot and tbl5.treeRoot:IsDescendantOf(Workspace) then
												if tbl5.hideWalls then
													wallRoot = tbl5.wallRoot
													flag11 = not wallRoot

													if wallRoot then
														flag11 = not tbl5.wallRoot:IsDescendantOf(Workspace)
													end

													if not (not flag11 and v49.Name ~= "Map") or v49.Name == "Trees" or v49.Name == "Walls" then
														tbl5.refreshRoots()
													end
												elseif v49.Name ~= "Map" then
													if v49.Name == "Trees" or v49.Name == "Walls" then
														tbl5.refreshRoots()
													end
												else
													tbl5.refreshRoots()
												end
											else
												tbl5.refreshRoots()
											end
										elseif tbl5.hideWalls then
											wallRoot = tbl5.wallRoot
											flag11 = not wallRoot

											if wallRoot then
												flag11 = not tbl5.wallRoot:IsDescendantOf(Workspace)
											end

											if not (not flag11 and v49.Name ~= "Map") or v49.Name == "Trees" or v49.Name == "Walls" then
												tbl5.refreshRoots()
											end
										elseif v49.Name ~= "Map" then
											if v49.Name == "Trees" or v49.Name == "Walls" then
												tbl5.refreshRoots()
											end
										else
											tbl5.refreshRoots()
										end

										local hidden, v50, n60, fn39, v51, v52, n61, fn40

										if tbl5.hideTrees then
											if tbl5.treeRoot then
												if v49 ~= tbl5.treeRoot then
													if v49:IsDescendantOf(tbl5.treeRoot) then
														hidden = tbl5.hidden

														if v49:IsA("BasePart") then
															if hidden[v49] ~= nil then
																return
															end
														else
															if v49:IsA("Decal") then
																if hidden[v49] == nil then
																	v50 = pcall

																	fn39 = function()
																		return v49.LocalTransparencyModifier
																	end

																	v51, v52 = v50(fn39)

																	if v51 then
																		if v52 ~= 1 then
																			fn40 = function()
																				v49.LocalTransparencyModifier = 1
																			end

																			if pcall(fn40) then
																				hidden[v49] = v52
																			end

																			return
																		end

																		return
																	end
																end

																return
															end

															if not v49:IsA("Texture") or hidden[v49] ~= nil then
																return
															end
														end
														v50 = pcall

														fn39 = function()
															return v49.LocalTransparencyModifier
														end

														v51, v52 = v50(fn39)

														if v51 then
															if v52 ~= 1 then
																fn40 = function()
																	v49.LocalTransparencyModifier = 1
																end

																if pcall(fn40) then
																	hidden[v49] = v52
																end

																return
															end

															return
														end

														return
													end

													if tbl5.hideWalls then
														if tbl5.wallRoot then
															if v49 ~= tbl5.wallRoot and v49:IsDescendantOf(tbl5.wallRoot) then
																hidden = tbl5.hiddenWalls

																if v49:IsA("BasePart") or v49:IsA("Decal") then
																	if hidden[v49] == nil then
																		v50 = pcall

																		fn39 = function()
																			return v49.LocalTransparencyModifier
																		end

																		v51, v52 = v50(fn39)

																		if v51 then
																			if v52 ~= 1 then
																				fn40 = function()
																					v49.LocalTransparencyModifier = 1
																				end

																				if pcall(fn40) then
																					hidden[v49] = v52
																				end

																				return
																			end

																			return
																		end
																	end

																	return
																end

																if v49:IsA("Texture") then
																	if hidden[v49] == nil then
																		v50 = pcall

																		fn39 = function()
																			return v49.LocalTransparencyModifier
																		end

																		v51, v52 = v50(fn39)

																		if v51 then
																			if v52 ~= 1 then
																				fn40 = function()
																					v49.LocalTransparencyModifier = 1
																				end

																				if pcall(fn40) then
																					hidden[v49] = v52
																				end

																				return
																			end

																			return
																		end

																		return
																	end
																end

																return
															end
														end
													end

													return
												end

												if tbl5.hideWalls then
													if tbl5.wallRoot then
														if v49 ~= tbl5.wallRoot and v49:IsDescendantOf(tbl5.wallRoot) then
															hidden = tbl5.hiddenWalls

															if v49:IsA("BasePart") or v49:IsA("Decal") then
																if hidden[v49] == nil then
																	v50 = pcall

																	fn39 = function()
																		return v49.LocalTransparencyModifier
																	end

																	v51, v52 = v50(fn39)

																	if v51 then
																		if v52 ~= 1 then
																			fn40 = function()
																				v49.LocalTransparencyModifier = 1
																			end

																			if pcall(fn40) then
																				hidden[v49] = v52
																			end

																			return
																		end

																		return
																	end
																end

																return
															end

															if v49:IsA("Texture") then
																if hidden[v49] == nil then
																	v50 = pcall

																	fn39 = function()
																		return v49.LocalTransparencyModifier
																	end

																	v51, v52 = v50(fn39)

																	if v51 then
																		if v52 ~= 1 then
																			fn40 = function()
																				v49.LocalTransparencyModifier = 1
																			end

																			if pcall(fn40) then
																				hidden[v49] = v52
																			end

																			return
																		end

																		return
																	end

																	return
																end
															end

															return
														end
													end
												end

												return
											end

											if tbl5.hideWalls then
												if tbl5.wallRoot then
													if v49 ~= tbl5.wallRoot and v49:IsDescendantOf(tbl5.wallRoot) then
														hidden = tbl5.hiddenWalls

														if v49:IsA("BasePart") or v49:IsA("Decal") then
															if hidden[v49] == nil then
																v50 = pcall

																fn39 = function()
																	return v49.LocalTransparencyModifier
																end

																v51, v52 = v50(fn39)

																if v51 then
																	if v52 ~= 1 then
																		fn40 = function()
																			v49.LocalTransparencyModifier = 1
																		end

																		if pcall(fn40) then
																			hidden[v49] = v52
																		end

																		return
																	end

																	return
																end
															end

															return
														end

														if v49:IsA("Texture") then
															if hidden[v49] == nil then
																v50 = pcall

																fn39 = function()
																	return v49.LocalTransparencyModifier
																end

																v51, v52 = v50(fn39)

																if v51 then
																	if v52 ~= 1 then
																		fn40 = function()
																			v49.LocalTransparencyModifier = 1
																		end

																		if pcall(fn40) then
																			hidden[v49] = v52
																		end

																		return
																	end

																	return
																end

																return
															end
														end

														return
													end
												end
											end

											return
										end

										if tbl5.hideWalls then
											if tbl5.wallRoot then
												if v49 ~= tbl5.wallRoot and v49:IsDescendantOf(tbl5.wallRoot) then
													hidden = tbl5.hiddenWalls

													if v49:IsA("BasePart") or v49:IsA("Decal") then
														if hidden[v49] == nil then
															v50 = pcall

															fn39 = function()
																return v49.LocalTransparencyModifier
															end

															v51, v52 = v50(fn39)

															if v51 then
																if v52 ~= 1 then
																	fn40 = function()
																		v49.LocalTransparencyModifier = 1
																	end

																	if pcall(fn40) then
																		hidden[v49] = v52
																	end

																	return
																end

																return
															end
														end

														return
													end

													if v49:IsA("Texture") then
														if hidden[v49] == nil then
															v50 = pcall

															fn39 = function()
																return v49.LocalTransparencyModifier
															end

															v51, v52 = v50(fn39)

															if v51 then
																if v52 ~= 1 then
																	fn40 = function()
																		v49.LocalTransparencyModifier = 1
																	end

																	if pcall(fn40) then
																		hidden[v49] = v52
																	end

																	return
																end

																return
															end

															return
														end
													end

													return
												end
											end
										end
									end

									return
								end
							end

							tbl5.processTree = processTree
						end
					end

					local fn39

					do
						_G.KAMUI_FPSTreeCleanup = function()
							if connection2 then
								connection2:Disconnect()
								connection2 = nil
							end

							tbl5.restoreTrees()
							tbl5.restoreWalls()
						end

						tbl5.effClass = {}

						fn39 = function(arg)
							local className = arg.ClassName
							local v49 = tbl5.effClass[className]
							local isDecal, str3, n55, ok, result

							if v49 ~= nil then
								if v49 then
									isDecal = arg:IsA("Decal")

									if isDecal then
										if not tbl5.keepTextures then
											if arg.Name == "SkillTag" then
												if arg:IsA("BillboardGui") then
													return
												end
											elseif arg.Name == "KamuiEvasiveTag" then
												if not arg:IsA("BillboardGui") then
													str3 = "Transparency"
													n55 = 1
													ok, result = pcall(tbl5.getProp, arg, str3)

													if ok then
														if result ~= n55 then
															fn35(arg, str3, n55)
															return
														end
														return
													end
												end

												return
											end

											str3 = "Transparency"
											n55 = 1
											ok, result = pcall(tbl5.getProp, arg, str3)

											if ok then
												if result ~= n55 then
													fn35(arg, str3, n55)
													return
												end
												return
											end
										end

										return
									end

									isDecal = arg:IsA("Texture")

									if isDecal then
										if not tbl5.keepTextures then
											if arg.Name == "SkillTag" then
												if not arg:IsA("BillboardGui") then
													str3 = "Transparency"
													n55 = 1
													ok, result = pcall(tbl5.getProp, arg, str3)

													if ok then
														if result ~= n55 then
															fn35(arg, str3, n55)
															return
														end
														return
													end
												end

												return
											end

											if not (arg.Name == "KamuiEvasiveTag" and arg:IsA("BillboardGui")) then
												str3 = "Transparency"
												n55 = 1
												ok, result = pcall(tbl5.getProp, arg, str3)

												if ok then
													if result ~= n55 then
														fn35(arg, str3, n55)
														return
													end
													return
												end
											end
										end

										return
									end

									if arg.Name == "SkillTag" then
										if arg:IsA("BillboardGui") then
											return
										end
									elseif arg.Name == "KamuiEvasiveTag" then
										if not arg:IsA("BillboardGui") then
											if isDecal then
												str3 = "Transparency"
												n55 = 1
											else
												str3 = "Enabled"
												n55 = false
											end

											ok, result = pcall(tbl5.getProp, arg, str3)

											if ok then
												if result ~= n55 then
													fn35(arg, str3, n55)
													return
												end
												return
											end
										end

										return
									end

									if isDecal then
										str3 = "Transparency"
										n55 = 1
									else
										str3 = "Enabled"
										n55 = false
									end

									ok, result = pcall(tbl5.getProp, arg, str3)

									if ok then
										if result ~= n55 then
											fn35(arg, str3, n55)
											return
										end
										return
									end

									return
								end
							else
								local flag11 = false

								for _, v50 in ipairs(tbl17) do
									if arg:IsA(v50) then
										flag11 = true
										break
									end
								end

								tbl5.effClass[className] = flag11

								if flag11 then
									isDecal = arg:IsA("Decal")

									if isDecal then
										if not tbl5.keepTextures then
											if arg.Name == "SkillTag" then
												if not arg:IsA("BillboardGui") then
													str3 = "Transparency"
													n55 = 1
													ok, result = pcall(tbl5.getProp, arg, str3)

													if ok then
														if result ~= n55 then
															fn35(arg, str3, n55)
															return
														end
														return
													end
												end

												return
											end

											if not (arg.Name == "KamuiEvasiveTag" and arg:IsA("BillboardGui")) then
												str3 = "Transparency"
												n55 = 1
												ok, result = pcall(tbl5.getProp, arg, str3)

												if ok then
													if result ~= n55 then
														fn35(arg, str3, n55)
														return
													end
													return
												end
											end
										end

										return
									end

									isDecal = arg:IsA("Texture")

									if isDecal then
										if not tbl5.keepTextures then
											if arg.Name == "SkillTag" then
												if not arg:IsA("BillboardGui") then
													str3 = "Transparency"
													n55 = 1
													ok, result = pcall(tbl5.getProp, arg, str3)

													if ok then
														if result ~= n55 then
															fn35(arg, str3, n55)
															return
														end
														return
													end
												end

												return
											end

											if not (arg.Name == "KamuiEvasiveTag" and arg:IsA("BillboardGui")) then
												str3 = "Transparency"
												n55 = 1
												ok, result = pcall(tbl5.getProp, arg, str3)

												if ok then
													if result ~= n55 then
														fn35(arg, str3, n55)
														return
													end
													return
												end
											end
										end

										return
									end

									if arg.Name == "SkillTag" then
										if not arg:IsA("BillboardGui") then
											if isDecal then
												str3 = "Transparency"
												n55 = 1
											else
												str3 = "Enabled"
												n55 = false
											end

											ok, result = pcall(tbl5.getProp, arg, str3)

											if ok then
												if result ~= n55 then
													fn35(arg, str3, n55)
													return
												end
												return
											end
										end

										return
									end

									if not (arg.Name == "KamuiEvasiveTag" and arg:IsA("BillboardGui")) then
										if isDecal then
											str3 = "Transparency"
											n55 = 1
										else
											str3 = "Enabled"
											n55 = false
										end

										ok, result = pcall(tbl5.getProp, arg, str3)

										if ok then
											if result ~= n55 then
												fn35(arg, str3, n55)
												return
											end
											return
										end
									end

									return
								end
							end
						end

						do
							local function budget()
								local UserInputService2 = game:GetService("UserInputService")

								if UserInputService2.TouchEnabled then
									if not UserInputService2.KeyboardEnabled then
										return 0.001
									end
								end

								return 0.002
							end

							tbl5.budget = budget
						end
					end

					do
						local function fn40()
							local function fn41()
								local tbl18 = {}

								local n59 = 0
								local tbl19 = { Workspace }
								local n60 = 1
								local n61 = 1
								local obj = setmetatable({}, { __mode = "k" })
								local v50 = tbl5.budget()

								connection2 = Workspace.DescendantAdded:Connect(function(descendant)
									if flag5 then
										n59 += 1
										tbl18[n59] = descendant
										return
									end
								end)

								task.spawn(function()
									while flag5 do
										if fn32() then
											local now2 = os.clock()
											local n62 = 0

											n59 = 0

											while n62 < 120 do
												if os.clock() - now2 < v50 then
													local v51 = tbl19[n60]
													tbl19[n60] = nil
													n60 += 1
													n62 += 1

													if v51 and not obj[v51] then
														if v51 ~= Workspace then
															if not v51:IsDescendantOf(Workspace) then
																continue
															end
														end
													else
														continue
													end

													obj[v51] = true

													if v51 ~= Workspace then
														fn39(v51)
														tbl5.processTree(v51)

														if not tbl5.keepTextures then
															if v51:IsA("BasePart") then
																if v51.Material ~= Enum.Material.SmoothPlastic then
																	table.insert(tbl4, { obj = v51, old = v51.Material })
																	pcall(tbl5.setProp, v51, "Material", Enum.Material.SmoothPlastic)
																end
															end
														end
													end

													for _, child in ipairs(v51:GetChildren()) do
														n61 += 1
														tbl19[n61] = child
													end

													continue
												end

												break
											end

											v26.Heartbeat:Wait()
											continue
										end

										break
									end
								end)
							end

							local function fn42()
								if connection2 then
									connection2:Disconnect()
									connection2 = nil
									return
								end
							end

							return { start = fn41, stop = fn42 }
						end

						v48 = fn40()
					end

					fn38 = function(arg)
						if arg then
							v48.start()
							return
						end
						v48.stop()

						fn36(function(arg2)
							for _, v49 in ipairs(tbl17) do
								if arg2:IsA(v49) then
									return true
								end
							end

							return false
						end)
					end
				end
			end

			local flag11, flag12, fn39

			do
				do
					do
						local function fn40(arg)
							if arg then
								Lighting.FogEnd = 1e10
								Lighting.FogStart = 9e9
								Lighting.FogColor = Color3.new(0, 0, 0)
								local v49, v50, v51 = ipairs(Lighting:GetChildren())
								q_1 = 2
								t_1 = geniter({}, v49, v50, v51)

								for _, v52 in v49, v50, v51 do
									local exitTo = nil

									while true do
										if v52:IsA("Atmosphere") then
											for _, v53 in ipairs({ "Density", "Haze", "Glare", "Offset" }) do
												fn35(v52, v53, 0)
											end

											local t41_115_d1_1 = table.pack(t_1())
											if t41_115_d1_1[1] then
												v52 = t41_115_d1_1[3]
												continue
											end
										else
											exitTo = 1
										end
										break
									end

									if exitTo == 1 then
										if v52:IsA("Sky") then
											fn35(v52, "MoonTextureId", "")
											fn35(v52, "SunTextureId", "")
											fn35(v52, "StarCount", 0)
										end

										continue
									end

									break
								end

								return
							end

							Lighting.FogEnd = tbl9.FogEnd
							Lighting.FogStart = tbl9.FogStart
							Lighting.FogColor = tbl9.FogColor

							local function fn41(arg2)
								local isAtmosphere = arg2:IsA("Atmosphere")
								if isAtmosphere then
									return isAtmosphere
								end
								return (arg2:IsA("Sky"))
							end

							fn36(fn41)
						end

						local function fn41(arg)
							if arg then
								return
							end

							for _, v49 in ipairs(tbl4) do
								pcall(function()
									if v49.obj then
										if v49.obj.Parent then
											v49.obj.Material = v49.old
											return
										end
									end
								end)
							end

							table.clear(tbl4)
						end

						local function fn42(arg)
							if arg then
								pcall(function()
									Workspace.StreamingMinRadius = 64
									Workspace.StreamingTargetRadius = 128
								end)

								connection3 = v26.Heartbeat:Connect(function(deltaTime)
								end)

								return
							end

							pcall(function()
								Workspace.StreamingMinRadius = 64
								Workspace.StreamingTargetRadius = 512
							end)

							if connection3 then
								connection3:Disconnect()
								connection3 = nil
								return
							end
						end

						local function fn43(arg)
							local v49 = arg
							flag5 = v49

							if v49 then
								tbl5.shadowBeforeBoost = Lighting.GlobalShadows
								fn37(true)
								fn38(true)
								fn40(true)
								fn41(true)
								fn42(true)
								Lighting.ClockTime = 14
								Lighting.GeographicLatitude = 0
								Lighting.Brightness = 0.5

								for _, child in ipairs(Lighting:GetChildren()) do
									if child:IsA("PostEffect") then
										if child.Enabled then
											fn35(child, "Enabled", false)
										end
									else
										local parent, v50, n57, fn44

										if not child:IsA("Sky") then
											if not child:IsA("Atmosphere") then
												continue
											end
										end
										parent = child.Parent
										v50 = pcall

										fn44 = function()
											child.Parent = nil
										end

										v50(fn44)
										table.insert(tbl3, { obj = child, prop = "Parent", old = parent })
									end
								end

								local function fn44()
									Workspace.Terrain.WaterWaveSize = 0
									Workspace.Terrain.WaterWaveSpeed = 0
									Workspace.Terrain.WaterReflectance = 0
									Workspace.Terrain.Decoration = false
								end

								pcall(fn44)
								fn34(textButton3, frame13, true)
								local tbl17 = { Color = tbl14.BrightRed }
								TweenService:Create(uiStroke, TweenInfo.new(0.18), tbl17):Play()
								local tbl18 = { Color = tbl14.BrightRed }
								TweenService:Create(uiStroke3, TweenInfo.new(0.18), tbl18):Play()
								frame3.BackgroundColor3 = Color3.new(0.11764706, 0.03137255, 0.043137256)
								return
							end

							fn37(false)
							fn38(false)
							tbl5.restoreTrees()
							tbl5.restoreWalls()
							fn40(false)
							fn41(false)
							fn42(false)
							Lighting.ClockTime = tbl9.ClockTime
							Lighting.GeographicLatitude = tbl9.GeoLat

							local function fn44(arg2)
								local isPostEffect = arg2:IsA("PostEffect")

								if not isPostEffect then
									isPostEffect = arg2:IsA("Sky")
									if not isPostEffect then
										return (arg2:IsA("Atmosphere"))
									end
								end

								return isPostEffect
							end

							fn36(fn44)

							local function fn45()
								Workspace.Terrain.WaterWaveSize = 0.15
								Workspace.Terrain.WaterWaveSpeed = 0.5
								Workspace.Terrain.WaterReflectance = 0.5
								Workspace.Terrain.Decoration = true
							end

							pcall(fn45)
							fn34(textButton3, frame13, false)
							local tbl17 = { Color = tbl14.Red }
							TweenService:Create(uiStroke, TweenInfo.new(0.18), tbl17):Play()
							local tbl18 = { Color = tbl14.Red }
							TweenService:Create(uiStroke3, TweenInfo.new(0.18), tbl18):Play()
							frame3.BackgroundColor3 = tbl14.BackgroundMedium
						end

						tbl5.set = function(arg, arg2)
							local v49 = arg
							local v50 = arg2

							if v49 ~= "keepTextures" then
								if v49 ~= "keepShadows" then
									if v49 ~= "hideTrees" then
										if v49 ~= "hideWalls" then
											return
										end
									end
								end
							end

							tbl5[v49] = v50 == true

							if flag5 then
								if v49 ~= "keepShadows" then
									if v49 ~= "keepTextures" then
										if v49 ~= "hideTrees" then
											if v49 ~= "hideWalls" then
												return
											end
										end

										if tbl5[v49] then
											tbl5.refreshRoots()
											v48.stop()
											v48.start()
											return
										end

										if v49 ~= "hideTrees" then
											tbl5.restoreWalls()
											return
										end
										tbl5.restoreTrees()
										return
									end

									if tbl5.keepTextures then
										local function fn44(arg3)
											local isDecal = arg3:IsA("Decal")
											if isDecal then
												return isDecal
											end
											return (arg3:IsA("Texture"))
										end

										fn36(fn44)
										fn41(false)
										return
									end

									v48.stop()
									v48.start()
									return
								end

								local v51 = Lighting
								local shadowBeforeBoost

								if tbl5.keepShadows then
									shadowBeforeBoost = tbl5.shadowBeforeBoost or false
								else
									shadowBeforeBoost = false
									v51.GlobalShadows = shadowBeforeBoost
									return
								end

								v51.GlobalShadows = shadowBeforeBoost
								return
							end
						end

						textButton3.MouseButton1Click:Connect(function()
							if fn32() then
								flag5 = not flag5
								fn43(flag5)
								return
							end
						end)
					end

					do
						local flag13, tbl17, tbl18, fn40, fn41

						do
							flag13 = false
							tbl17 = {}
							tbl18 = {}

							fn40 = function(arg)
								local v49 = arg
								if flag13 then
									return
								end

								if fn32() then
									if flag6 then
										if v49.Parent == Players then
											local backpack = v49:FindFirstChildOfClass("Backpack")
											local character = v49.Character

											if backpack then
												if character then
													local v50 = fn26(backpack, character)
													local flag14 = tbl8[v49] == true

													if v50 ~= "strong" then
														if v50 ~= "weak" then
															if tbl7[v49] ~= "weak" then
																fn23(character)
															end

															tbl7[v49] = nil
															return
														end

														if flag14 then
															fn25(character, "COUNTER")
															tbl7[v49] = "weak"
															tbl8[v49] = false
															local delay = task.delay
															local n56 = math.random(11, 12)

															local function fn42()
																if not flag13 then
																	if flag6 then
																		if tbl7[v49] == "weak" then
																			fn23(character)
																			tbl7[v49] = nil
																			return
																		end
																	end
																end
															end

															delay(n56, fn42)
															return
														end

														tbl7[v49] = "weak"
														return
													end

													tbl8[v49] = true
													tbl7[v49] = "strong"
													fn25(character, "ULTIMATE")
													return
												end
											end

											return
										end
									end

									return
								end
							end

							fn41 = function(arg)
								local v49 = tbl17[arg]

								if v49 then
									v49.closed = true

									for _, playerConnection in ipairs(v49.playerConnections) do
										playerConnection:Disconnect()
									end

									for _, containerConnection in ipairs(v49.containerConnections) do
										containerConnection:Disconnect()
									end

									tbl17[arg] = nil
									return
								end
							end

							do
								local function fn42(player)
									if player ~= localPlayer then
										if not (tbl17[player] or flag13) then
											local tbl19 = { playerConnections = {}, containerConnections = {}, closed = false, queued = false }
											tbl17[player] = tbl19

											local fn43

											fn43 = function()
												if tbl19.queued or tbl19.closed or flag13 then
													return
												end
												tbl19.queued = true

												task.defer(function()
													tbl19.queued = false
													if tbl19.closed or flag13 then
														return
													end

													if fn32() then
														local character = player.Character
														local backpack = player:FindFirstChildOfClass("Backpack")
														local v49, fn44, n56

														if character ~= tbl19.character or backpack ~= tbl19.backpack then
															for _, containerConnection in ipairs(tbl19.containerConnections) do
																containerConnection:Disconnect()
															end

															table.clear(tbl19.containerConnections)
															v49 = tbl19
															tbl19.character = character
															v49.backpack = backpack

															fn44 = function(arg2)
																if arg2 then
																	table.insert(tbl19.containerConnections, arg2.ChildAdded:Connect(fn43))
																	table.insert(tbl19.containerConnections, arg2.ChildRemoved:Connect(fn43))
																	return 470738713
																end

																return 470738713
															end

															fn44(character)
															n56 = fn44(backpack) + 188156984
														end

														fn40(player)
														return
													end
												end)
											end

											table.insert(tbl19.playerConnections, player.CharacterAdded:Connect(fn43))
											table.insert(tbl19.playerConnections, player.CharacterRemoving:Connect(fn43))

											local function fn44(child)
												if child:IsA("Backpack") then
													fn43()
													return
												end
											end

											table.insert(tbl19.playerConnections, player.ChildAdded:Connect(fn44))

											local function fn45(child)
												if child:IsA("Backpack") then
													fn43()
													return
												end
											end

											table.insert(tbl19.playerConnections, player.ChildRemoved:Connect(fn45))
											fn43()
										end
										return
									end
								end

								local v49, v50, v51 = ipairs(Players:GetPlayers())
								q_1 = 2
								t_1 = geniter({}, v49, v50, v51)

								for _, v52 in v49, v50, v51 do
									fn42(v52)
								end

								t_1 = t_0
								h_1 = h_0
								E_1 = E_0
								q_1 = q_0
								table.insert(tbl18, Players.PlayerAdded:Connect(fn42))
							end
						end

						table.insert(tbl18, Players.PlayerRemoving:Connect(function(player)
							fn41(player)
							tbl7[player] = nil
							tbl8[player] = nil
						end))

						do
							table.insert(tbl18, v26.Heartbeat:Connect(function(deltaTime)
								if flag13 or fn32() then
									return
								end
							end))
						end

						tbl16 = { Disconnect = function()
							if flag13 then
								return
							end
							flag13 = true

							for _, v49 in ipairs(tbl18) do
								v49:Disconnect()
							end

							for k in pairs(tbl17) do
								fn41(k)
							end
						end }
					end
				end

				do
					do
						do
							do
								local frame14 = Instance.new("Frame")
								frame14.Parent = frame
								frame14.Size = UDim2.new(1, 0, 1, 0)
								frame14.Position = UDim2.new(0, 0, 0, 0)
								frame14.BackgroundColor3 = tbl14.Background
								frame14.BackgroundTransparency = 1
								frame14.BorderSizePixel = 0
								frame14.ZIndex = 50
								frame14.Visible = true
								frame14.Active = false
								fn11(frame14, 8)
							end
						end

						v30 = nil

						do
							local function fn40(arg)
								local tbl17 = {}

								local tbl18 = { textButton21, "Settings" }
								local tbl19 = { textButton22, "Profiles" }
								local tbl20 = { textButton23, "Skills Color" }
								local tbl21 = { textButton24, "Others" }
								local tbl22 = { _G.KAMUI_GuiTab.Btn, "GUI" }
								local tbl23 = { _G.KAMUI_MusicTab.Btn, "Music" }
								local tbl24 = { _G.KAMUI_CombatTab.Btn, "Combat" }
								local tbl25 = { _G.KAMUI_MovementTab.Btn, "Movement" }
								tbl17[1] = { textButton20, "Home" }
								tbl17[2] = tbl18
								tbl17[3] = tbl19
								tbl17[4] = tbl20
								tbl17[5] = tbl21
								tbl17[6] = tbl22
								tbl17[7] = tbl23
								tbl17[8] = tbl24
								tbl17[9] = tbl25
								local v49, v50, v51 = ipairs(tbl17)
								q_1 = 2
								t_1 = geniter({}, v49, v50, v51)

								for _, v52 in v49, v50, v51 do
									local exitTo = nil

									while true do
										local v53 = v52[1]
										local flag13 = arg == v52[2]
										local v54 = TweenService
										local create = TweenService.Create
										local tweenInfo = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
										local tbl26 = {}
										local backgroundTransparency

										if flag13 then
											backgroundTransparency = 0
										else
											backgroundTransparency = 1
										end

										tbl26.BackgroundTransparency = backgroundTransparency
										local text

										if flag13 then
											text = tbl14.Text or tbl14.MutedText
										else
											text = tbl14.MutedText
										end

										tbl26.TextColor3 = text
										create(v54, v53, tweenInfo, tbl26):Play()
										local accentBar = v53:FindFirstChild("AccentBar")

										if accentBar then
											local v55 = TweenService
											local create2 = TweenService.Create
											local tweenInfo2 = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
											local tbl27 = {}
											local backgroundTransparency2

											if flag13 then
												backgroundTransparency2 = 0
											else
												backgroundTransparency2 = 1
											end

											tbl27.BackgroundTransparency = backgroundTransparency2
											create2(v55, accentBar, tweenInfo2, tbl27):Play()
										end

										local tabIcon2 = v53:FindFirstChild("TabIcon")

										if tabIcon2 then
											local v55 = TweenService
											local create2 = TweenService.Create
											local tweenInfo2 = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
											local tbl27 = {}
											local brightRed

											if flag13 then
												brightRed = tbl14.BrightRed or tbl14.MutedText
											else
												brightRed = tbl14.MutedText
											end

											tbl27.ImageColor3 = brightRed
											create2(v55, tabIcon2, tweenInfo2, tbl27):Play()
										end

										local tabGlyph = v53:FindFirstChild("TabGlyph")

										if tabGlyph then
											local brightRed

											if flag13 then
												brightRed = tbl14.BrightRed or tbl14.MutedText
											else
												brightRed = tbl14.MutedText
											end

											local tweenInfo2 = TweenInfo.new(0.18, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

											for _, descendant in ipairs(tabGlyph:GetDescendants()) do
												if descendant:IsA("UIStroke") then
													TweenService:Create(descendant, tweenInfo2, { Color = brightRed }):Play()
												elseif descendant:IsA("Frame") then
													if descendant.Name == "Bar" then
														TweenService:Create(descendant, tweenInfo2, { BackgroundColor3 = brightRed }):Play()
													end
												end
											end

											local uiStroke4 = tabGlyph:FindFirstChildOfClass("UIStroke")

											if uiStroke4 then
												TweenService:Create(uiStroke4, tweenInfo2, { Color = brightRed }):Play()
											end

											local bar = tabGlyph:FindFirstChild("Bar")

											if bar then
												TweenService:Create(bar, tweenInfo2, { BackgroundColor3 = brightRed }):Play()
												local t291_400_d1_1 = table.pack(t_1())
												if t291_400_d1_1[1] then
													v52 = t291_400_d1_1[3]
													continue
												end
											else
												exitTo = 1
												break
											end
										else
											exitTo = 1
											break
										end

										break
									end

									if exitTo == 1 then
										continue
									end
									break
								end

								t_1 = t_0
								h_1 = h_0
								E_1 = E_0
								q_1 = q_0
								local sectionTitle = frame10:FindFirstChild("SectionTitle")

								if sectionTitle then
									sectionTitle.Text = tostring(arg)
								end

								local kamuiGuiTab = _G.KAMUI_GuiTab

								if kamuiGuiTab then
									if kamuiGuiTab.Subtabs then
										kamuiGuiTab.Subtabs.Visible = arg == "GUI"
										return
									end
								end
							end

							frame.ClipsDescendants = true

							_G.KAMUI_TabPush = {
								pages = {
									Home = scrollingFrame2,
									Settings = scrollingFrame3,
									Profiles = scrollingFrame4,
									["Skills Color"] = scrollingFrame5,
									Others = scrollingFrame6,
									GUI = _G.KAMUI_GuiTab.Page,
									Music = _G.KAMUI_MusicTab.Page,
									Combat = _G.KAMUI_CombatTab.Page,
									Movement = _G.KAMUI_MovementTab.Page,
								},
								index = {
									Home = 1,
									Settings = 2,
									Profiles = 3,
									Combat = 4,
									Movement = 5,
									["Skills Color"] = 6,
									Others = 7,
									GUI = 8,
									Music = 9,
								},
								tweens = {},
								id = 0,
							}

							_G.KAMUI_TabPush.settle = function(arg)
								local kamuiTabPush = _G.KAMUI_TabPush

								for _, tween in ipairs(kamuiTabPush.tweens) do
									tween:Cancel()
								end

								table.clear(kamuiTabPush.tweens)

								for k, page in pairs(kamuiTabPush.pages) do
									page.Position = UDim2.new(0, 0, 0, 0)
									page.Visible = k == arg
								end
							end

							fn14 = function(arg)
								local v49 = arg

								if fn32() then
									if v30 ~= v49 then
										local kamuiTabPush = _G.KAMUI_TabPush
										local v50 = v30
										local v51 = kamuiTabPush.pages[v49]
										local v52

										if v50 then
											v52 = kamuiTabPush.pages[v50] or nil
										else
											v52 = nil
										end

										v30 = v49
										fn40(v49)
										kamuiTabPush.id = kamuiTabPush.id + 1
										local id = kamuiTabPush.id
										kamuiTabPush.settle(v50)

										if v52 then
											if v51 then
												local n56

												if kamuiTabPush.index[v50] < kamuiTabPush.index[v49] then
													n56 = 1
												else
													n56 = -1
												end

												local y = frame.AbsoluteSize.Y

												if y <= 0 then
													y = 268
												end

												v51.Position = UDim2.new(0, 0, 0, n56 * y)
												v51.Visible = true
												v52.Visible = true
												local tweenInfo = TweenInfo.new(0.42, Enum.EasingStyle.Quint, Enum.EasingDirection.Out)
												local tween = TweenService:Create(v52, tweenInfo, { Position = UDim2.new(0, 0, 0, -n56 * y) })
												local tween2 = TweenService:Create(v51, tweenInfo, { Position = UDim2.new(0, 0, 0, 0) })
												kamuiTabPush.tweens = { tween, tween2 }
												local completed = tween2.Completed
												local v53 = completed
												local connect = completed.Connect

												local function fn41(arg2)
													if id ~= kamuiTabPush.id or arg2 ~= Enum.PlaybackState.Completed then
														return
													end
													kamuiTabPush.settle(v49)
												end

												connect(v53, fn41)
												tween:Play()
												tween2:Play()
												return
											end

											kamuiTabPush.settle(v49)
											return
										end

										kamuiTabPush.settle(v49)
										return
									end

									return
								end
							end
						end
					end

					do
						local v49, connect

						do
							textButton20.MouseButton1Click:Connect(function()
								fn14("Home")
							end)

							textButton21.MouseButton1Click:Connect(function()
								fn14("Settings")
							end)

							do
								local mouseButton1Click = textButton22.MouseButton1Click
								v49 = mouseButton1Click
								connect = mouseButton1Click.Connect
							end
						end

						local function fn40()
							fn14("Profiles")
						end

						connect(v49, fn40)
					end
				end

				do
					local uiStroke4

					do
						do
							textButton23.MouseButton1Click:Connect(function()
								fn14("Skills Color")
							end)

							textButton24.MouseButton1Click:Connect(function()
								fn14("Others")
							end)

							_G.KAMUI_GuiTab.Btn.MouseButton1Click:Connect(function()
								fn14("GUI")
							end)

							_G.KAMUI_LoadMusicTab = function()
								local kamuiMusicTab2 = _G.KAMUI_MusicTab

								if kamuiMusicTab2.Loaded or kamuiMusicTab2.Loading then
									return
								end
								kamuiMusicTab2.Loading = true

								if not kamuiMusicTab2.Message then
									local textLabel9 = Instance.new("TextLabel")
									textLabel9.Name = "MusicLoadMessage"
									textLabel9.Parent = kamuiMusicTab2.Page
									textLabel9.Size = UDim2.new(1, -24, 0, 78)
									textLabel9.Position = UDim2.new(0, 12, 0, 16)
									textLabel9.BackgroundTransparency = 1
									textLabel9.TextColor3 = tbl14.MutedText
									textLabel9.Font = Enum.Font.Gotham
									textLabel9.TextSize = 11
									textLabel9.TextWrapped = true
									textLabel9.TextXAlignment = Enum.TextXAlignment.Left
									kamuiMusicTab2.Message = textLabel9
								end

								kamuiMusicTab2.Message.TextColor3 = tbl14.MutedText
								kamuiMusicTab2.Message.Text = "Loading music player..."

								local function fn40()
									local ok, result, result2 = pcall(_G.KAMUI_LoadModule, "Music")

									if fn32() then
										if _G.KAMUI_MusicTab == kamuiMusicTab2 and screenGui.Parent then
											local v49

											if ok then
												v49 = result
												result = result2

												if v49 then
													local ok2, result3, result4 = pcall(v49, {
														UIS = UserInputService,
														RunService = v26,
														HttpService = HttpService,
														TweenService = TweenService,
														ScreenGui = screenGui,
													})

													if fn32() then
														if _G.KAMUI_MusicTab == kamuiMusicTab2 then
															if screenGui.Parent then
																kamuiMusicTab2.Loading = false

																if ok2 then
																	if result3 == true then
																		kamuiMusicTab2.Loaded = true
																		kamuiMusicTab2.Message:Destroy()
																		kamuiMusicTab2.Message = nil
																		return
																	end
																end

																if type(_G.KamuiMusicCleanup) == "function" then
																	pcall(_G.KamuiMusicCleanup)
																end

																for _, child in ipairs(kamuiMusicTab2.Page:GetChildren()) do
																	if child ~= kamuiMusicTab2.Message then
																		child:Destroy()
																	end
																end

																kamuiMusicTab2.Message.TextColor3 = tbl14.BrightRed
																local message = kamuiMusicTab2.Message
																local v50 = tostring

																if ok2 then
																	result4 = result4 or result3
																else
																	result4 = result3
																end

																message.Text = "Music setup failed: " .. v50(result4) .. "\nClick Music to retry."
																return
															end

															return
														end
													end

													return
												end
											else
												v49 = nil
											end

											kamuiMusicTab2.Loading = false
											kamuiMusicTab2.Message.TextColor3 = tbl14.BrightRed
											kamuiMusicTab2.Message.Text = "Music could not load: " .. tostring(result) .. "\nCheck the raw GitHub link, then click Music to retry."
											return
										end

										return
									end
								end

								task.spawn(fn40)
							end

							_G.KAMUI_MusicTab.Btn.MouseButton1Click:Connect(function()
								fn14("Music")
								_G.KAMUI_LoadMusicTab()
							end)

							_G.KAMUI_CombatTab.Btn.MouseButton1Click:Connect(function()
								fn14("Combat")
							end)

							_G.KAMUI_MovementTab.Btn.MouseButton1Click:Connect(function()
								fn14("Movement")
							end)

							textButton7 = Instance.new("TextButton")
							textButton7.Parent = scrollingFrame2
							textButton7.LayoutOrder = 1
							textButton7.Size = UDim2.new(1, 0, 0, 38)
							textButton7.Text = "  Status: ON"
							textButton7.TextColor3 = tbl14.Text
							textButton7.BackgroundColor3 = tbl14.BackgroundMedium
							textButton7.Font = Enum.Font.GothamSemibold
							textButton7.TextSize = 12
							textButton7.TextXAlignment = Enum.TextXAlignment.Left
							fn11(textButton7, 6)
							frame7 = Instance.new("Frame")
							frame7.Parent = textButton7
							frame7.Size = UDim2.new(0, 10, 0, 10)
							frame7.Position = UDim2.new(1, -20, 0.5, -5)
							frame7.BackgroundColor3 = tbl14.Green
							fn11(frame7, 5)
							textButton8 = Instance.new("TextButton")
							textButton8.Parent = scrollingFrame2
							textButton8.LayoutOrder = 2
							textButton8.Size = UDim2.new(1, 0, 0, 38)
							textButton8.Text = "  Mode Switch: V1"
							textButton8.TextColor3 = tbl14.Text
							textButton8.BackgroundColor3 = tbl14.BackgroundMedium
							textButton8.Font = Enum.Font.GothamSemibold
							textButton8.TextSize = 12
							textButton8.TextXAlignment = Enum.TextXAlignment.Left
							fn11(textButton8, 6)
							frame8 = Instance.new("Frame")
							frame8.Parent = scrollingFrame2
							frame8.LayoutOrder = 3
							frame8.Size = UDim2.new(1, 0, 0, 38)
							frame8.BackgroundTransparency = 1
							textButton9 = Instance.new("TextButton")
							textButton9.Parent = frame8
							textButton9.Size = UDim2.new(0.72, -4, 1, 0)
							textButton9.Position = UDim2.new(0, 0, 0, 0)
							textButton9.Text = "  Hide GUI"
							textButton9.TextColor3 = tbl14.Text
							textButton9.BackgroundColor3 = tbl14.BackgroundMedium
							textButton9.Font = Enum.Font.GothamSemibold
							textButton9.TextSize = 12
							textButton9.TextXAlignment = Enum.TextXAlignment.Left
							fn11(textButton9, 6)
							textButton10 = Instance.new("TextButton")
							textButton10.Parent = frame8
							textButton10.Size = UDim2.new(0.28, -4, 1, 0)
							textButton10.Position = UDim2.new(0.72, 4, 0, 0)
							textButton10.Text = tbl13.HideGUIKeybind
							textButton10.TextColor3 = tbl14.Text
							textButton10.BackgroundColor3 = tbl14.BackgroundMedium
							textButton10.Font = Enum.Font.GothamSemibold
							textButton10.TextSize = 11
							fn11(textButton10, 6)
							flag11 = false
							flag12 = false

							do
								local function createFrame(text, arg)
									local frame14 = Instance.new("Frame")
									frame14.Parent = scrollingFrame3
									frame14.Size = UDim2.new(1, 0, 0, 32)
									frame14.BackgroundTransparency = 1
									local textLabel9 = Instance.new("TextLabel")
									textLabel9.Parent = frame14
									textLabel9.Text = text
									textLabel9.Size = UDim2.new(0.5, 0, 1, 0)

									textLabel9.TextColor3 = tbl14.MutedText
									textLabel9.BackgroundTransparency = 1
									textLabel9.Font = Enum.Font.Gotham
									textLabel9.TextSize = 11

									textLabel9.TextXAlignment = Enum.TextXAlignment.Left
									local textBox2 = Instance.new("TextBox")
									textBox2.Parent = frame14
									textBox2.Size = UDim2.new(0.45, 0, 1, 0)
									textBox2.Position = UDim2.new(0.55, 0, 0, 0)
									textBox2.BackgroundColor3 = tbl14.BackgroundMedium
									textBox2.Text = tostring(tbl13[arg])
									textBox2.TextColor3 = tbl14.Red
									textBox2.Font = Enum.Font.Gotham
									textBox2.TextSize = 11
									fn11(textBox2, 4)

									local v49 = ({
										LethalDelay = { 0, 3, 0.001 },
										LethalJump = { 0, 100, 1 },
										LethalAccuracy = { 0, 100, 1 },
										KibaDelay = { 0, 0.5, 0.01 },
										MagnetDelay = { 0, 1, 0.01 },
										DashRange = { 0, 12, 0.5 },
										LethalCancelDelay = { 0, 4, 0.01 },
										DrawTime = { 0.1, 1.5, 0.01 },
										CamSmoothDelay = { 0, 5, 0.01 },
										CamDuration = { 0, 15, 0.05 },
									})[arg]

									local v50, connect, fn40

									if v49 then
										textLabel9.Size = UDim2.new(0.34, 0, 1, 0)

										textBox2.Size = UDim2.new(0.24, 0, 0, 24)
										textBox2.Position = UDim2.new(0.76, 0, 0.5, -12)

										local function fn41()
											if arg == "LethalAccuracy" then
												if tbl13.LethalMode == "V2" then
													return 0, 4, 0.01
												end
											end

											return v49[1], v49[2], v49[3]
										end

										local function fn42(arg3, arg4, arg5, arg6)
											return tonumber(string.format("%.4f", math.floor(math.clamp(arg3, arg4, arg5) / arg6 + 0.5) * arg6))
										end

										local frame15 = Instance.new("TextButton")
										frame15.Name = "SliderHit"
										frame15.Parent = frame14
										frame15.Text = ""
										frame15.AutoButtonColor = false
										frame15.BackgroundTransparency = 1
										frame15.BorderSizePixel = 0
										frame15.Active = true
										frame15.ZIndex = 10
										frame15:SetAttribute("KamuiNoDrag", true)
										frame15:SetAttribute("KamuiSkinned", true)
										frame15.Size = UDim2.new(0.38, 0, 0, 24)
										frame15.Position = UDim2.new(0.35, 0, 0.5, -12)
										local frame16 = Instance.new("Frame")
										frame16.Name = "SliderTrack"
										frame16.Parent = frame15

										frame16.BackgroundColor3 = Color3.new(0.101960786, 0.101960786, 0.10980392)
										frame16.BorderSizePixel = 0
										frame16.Size = UDim2.new(1, -10, 0, 6)
										frame16.Position = UDim2.new(0, 5, 0.5, -3)
										fn11(frame16, 3)
										local uiStroke5 = Instance.new("UIStroke")
										uiStroke5.Color = Color3.new(0.20392157, 0.20392157, 0.21568628)
										uiStroke5.Thickness = 1
										uiStroke5.Parent = frame16
										local frame17 = Instance.new("Frame")
										frame17.Name = "SliderFill"
										frame17.Parent = frame16
										frame17.BackgroundColor3 = tbl14.BrightRed
										frame17.BorderSizePixel = 0
										frame17.Size = UDim2.new(0, 0, 1, 0)
										fn11(frame17, 3)
										local frame18 = Instance.new("Frame")
										frame18.Name = "SliderKnob"
										frame18.Parent = frame16
										frame18.BackgroundColor3 = Color3.new(0.9411765, 0.9254902, 0.9254902)
										frame18.BorderSizePixel = 0
										frame18.Size = UDim2.new(0, 10, 0, 10)

										frame18.Position = UDim2.new(0, -5, 0.5, -5)
										fn11(frame18, 5)
										local flag13 = false
										local fn46

										local function fn43(arg3)
											local v52, v53, v54 = fn41()
											local x = frame16.AbsoluteSize.X
											if x <= 0 then
												return
											end
											tbl13[arg] = fn42(v52 + (v53 - v52) * math.clamp((arg3 - frame16.AbsolutePosition.X) / x, 0, 1), v52, v53, v54)
											if fn46 then
												fn46()
											end
											if not textBox2:IsFocused() then
												textBox2.Text = tostring(tbl13[arg])
											end
										end

										local inputBegan = frame15.InputBegan
										local v52 = inputBegan
										local connect2 = inputBegan.Connect

										local function fn44(arg3)
											if fn32() then
												if arg3.UserInputType ~= Enum.UserInputType.MouseButton1 then
													if arg3.UserInputType ~= Enum.UserInputType.Touch then
														return
													end
												end

												flag13 = true
												_G.KAMUI_SliderHeld = true
												scrollingFrame3.ScrollingEnabled = false
												local x = arg3.Position.X

												if textBox2:IsFocused() then
													textBox2:ReleaseFocus()
													task.defer(fn43, x)
													return
												end

												fn43(x)
												return
											end
										end

										connect2(v52, fn44)
										local inputChanged = UserInputService.InputChanged
										local v53 = inputChanged
										local connect3 = inputChanged.Connect

										local function fn45(arg3)
											if flag13 then
												if arg3.UserInputType ~= Enum.UserInputType.MouseMovement then
													if arg3.UserInputType ~= Enum.UserInputType.Touch then
														return
													end
												end

												fn43(arg3.Position.X)
												return
											end
										end

										connect3(v53, fn45)
										frame15.InputChanged:Connect(fn45)

										UserInputService.InputEnded:Connect(function(input)
											if not flag13 then
												return
											end
											if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
												flag13 = false
												_G.KAMUI_SliderHeld = false
												scrollingFrame3.ScrollingEnabled = true
											end
										end)

										local v54 = nil
										local v55 = nil
										local v56 = nil

										fn46 = function()
											local v57, v58 = fn41()
											local v59 = arg
											local num = tonumber(tbl13[v59])

											if num == v54 then
												if v57 == v55 then
													if v58 == v56 then
														return
													end
												end
											end

											v54 = num
											v55 = v57
											v56 = v58
											local n63 = 0

											if num then
												if v57 < v58 then
													n63 = math.clamp((num - v57) / (v58 - v57), 0, 1)
												end
											end

											frame17.Size = UDim2.new(n63, 0, 1, 0)
											local v60 = frame18

											if v59 then
												v60.Position = UDim2.new(n63, -5, 0.5, -5)
											end
										end

										fn46()

										v26.Heartbeat:Connect(function(deltaTime)
											if not fn32() or not frame14.Parent then
												return
											end
											fn46()
										end)
									end
									local focusLost = textBox2.FocusLost
									v50 = focusLost
									connect = focusLost.Connect

									fn40 = function()
										local num = tonumber(textBox2.Text)
										if num then
											tbl13[arg] = num
											return
										end
										tbl13[arg] = textBox2.Text
									end

									connect(v50, fn40)

									local heartbeat2 = v26.Heartbeat
									local v51 = heartbeat2
									local connect2 = heartbeat2.Connect

									local function fn41(arg3)
										if not fn32() or not frame14.Parent then
											return
										end
										if not textBox2:IsFocused() then
											local str = tostring(tbl13[arg])
											if textBox2.Text ~= str then
												textBox2.Text = str
											end
										end
									end

									connect2(v51, fn41)
									return frame14
								end

								Delay = createFrame("Delay", "LethalDelay")
								createFrame("Jump power", "LethalJump")
								v40 = createFrame("Accuracy / flip", "LethalAccuracy")
								createFrame("Magnet delay", "MagnetDelay")
								createFrame("Connect delay", "KibaDelay")
								createFrame("Dash range", "DashRange")
								createFrame("Cancel delay", "LethalCancelDelay")
								textButton11 = Instance.new("TextButton")
								textButton11.Parent = scrollingFrame3
								textButton11.Size = UDim2.new(1, 0, 0, 32)
								textButton11.Text = "Cam Smooth: ON"
								textButton11.BackgroundColor3 = tbl14.BackgroundMedium
								textButton11.TextColor3 = tbl14.Text
								textButton11.Font = Enum.Font.Gotham
								textButton11.TextSize = 11
								fn11(textButton11, 4)
								smoothDelay = createFrame("Smooth delay", "CamSmoothDelay")
								Duration = createFrame("Duration", "CamDuration")
								textButton12 = Instance.new("TextButton")
								textButton12.Parent = scrollingFrame3
								textButton12.Size = UDim2.new(1, 0, 0, 32)
								textButton12.Text = "Floater Mode: OFF"
								textButton12.BackgroundColor3 = tbl14.BackgroundMedium
								textButton12.TextColor3 = tbl14.MutedText
								textButton12.Font = Enum.Font.Gotham
								textButton12.TextSize = 11
								textButton12.Visible = true
								fn11(textButton12, 4)
								Keybind = createFrame("Keybind", "Keybind")
							end
						end

						textButton13 = Instance.new("TextButton")
						textButton13.Parent = scrollingFrame3
						textButton13.Size = UDim2.new(1, 0, 0, 32)
						textButton13.Text = "Touch Mode: OFF"
						textButton13.BackgroundColor3 = tbl14.BackgroundMedium
						textButton13.TextColor3 = tbl14.MutedText
						textButton13.Font = Enum.Font.Gotham
						textButton13.TextSize = 11
						fn11(textButton13, 4)
						textButton14 = Instance.new("TextButton")
						textButton14.Parent = scrollingFrame3
						textButton14.Size = UDim2.new(1, 0, 0, 32)
						textButton14.Text = "Platform: PC"
						textButton14.BackgroundColor3 = tbl14.BackgroundMedium
						textButton14.TextColor3 = tbl14.MutedText
						textButton14.Font = Enum.Font.Gotham
						textButton14.TextSize = 11
						textButton14.Visible = false
						fn11(textButton14, 4)
						Keybind.Visible = false
						textButton15 = Instance.new("TextButton")
						textButton15.Parent = scrollingFrame3
						textButton15.Size = UDim2.new(1, 0, 0, 32)
						textButton15.Text = "Cooldown System: ON"
						textButton15.BackgroundColor3 = tbl14.BackgroundMedium
						textButton15.TextColor3 = tbl14.MutedText
						textButton15.Font = Enum.Font.Gotham
						textButton15.TextSize = 11
						fn11(textButton15, 4)
						frame11 = Instance.new("Frame")
						frame11.Parent = frame10
						frame11.Name = "CooldownBar"
						frame11.Size = UDim2.new(1, 0, 0, 2)
						frame11.Position = UDim2.new(0, 0, 1, -2)
						frame11.BackgroundColor3 = Color3.new(0, 0, 0)
						frame11.BackgroundTransparency = 0.5
						frame11.BorderSizePixel = 0
						frame11.Visible = false
						frame11.ZIndex = 10
						frame12 = Instance.new("Frame")
						frame12.Parent = frame11
						frame12.Name = "Fill"
						frame12.Size = UDim2.new(1, 0, 1, 0)
						frame12.BackgroundColor3 = tbl14.BrightRed
						frame12.BorderSizePixel = 0
						frame12.ZIndex = 11
						textButton16 = Instance.new("TextButton")
						textButton16.Name = "MobileTrigger"
						textButton16.Parent = screenGui2
						textButton16.ZIndex = 50
						textButton16.AnchorPoint = Vector2.new(0.5, 0.5)
						textButton16.Size = UDim2.new(0, 56, 0, 56)
						textButton16.Position = UDim2.new(0.7, 28, 0.5, 28)
						textButton16.BackgroundColor3 = tbl14.BackgroundLight
						textButton16.BackgroundTransparency = 0
						textButton16.AutoButtonColor = false
						textButton16.Text = ""
						textButton16.Visible = false
						textButton16.Draggable = true
						textButton16.Active = true
						fn11(textButton16, 28)
						uiStroke4 = Instance.new("UIStroke")
						uiStroke4.Parent = textButton16
						uiStroke4.Color = Color3.new(0.22745098, 0.039215688, 0.05882353)
						uiStroke4.Thickness = 1

						do
							local frame14 = Instance.new("Frame")
							frame14.Name = "TriggerDot"
							frame14.Parent = textButton16
							frame14.AnchorPoint = Vector2.new(0.5, 0.5)
							frame14.Position = UDim2.new(0.5, 0, 0.5, -8)
							frame14.Size = UDim2.new(0, 5, 0, 5)
							frame14.BackgroundColor3 = tbl14.BrightRed
							frame14.BorderSizePixel = 0
							fn11(frame14, 100)
						end
					end

					do
						local textLabel9 = Instance.new("TextLabel")
						textLabel9.Name = "TriggerLabel"
						textLabel9.Parent = textButton16
						textLabel9.AnchorPoint = Vector2.new(0.5, 0.5)
						textLabel9.Position = UDim2.new(0.5, 0, 0.5, 7)
						textLabel9.Size = UDim2.new(1, 0, 0, 14)
						textLabel9.BackgroundTransparency = 1
						textLabel9.Text = "DASH"
						textLabel9.TextColor3 = tbl14.Text
						textLabel9.Font = Enum.Font.GothamMedium
						textLabel9.TextSize = 11
					end

					local uiScale = Instance.new("UIScale")
					uiScale.Parent = textButton16
					local tweenInfo = TweenInfo.new(0.12, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

					fn39 = function(arg)
						local v49 = TweenService
						local create = TweenService.Create
						local tbl17 = {}
						local color2

						if arg then
							color2 = Color3.new(0.101960786, 0.101960786, 0.10980392)
						else
							color2 = tbl14.BackgroundLight
						end

						tbl17.BackgroundColor3 = color2
						create(v49, textButton16, tweenInfo, tbl17):Play()
						local v50 = TweenService
						local create2 = TweenService.Create
						local tbl18 = {}
						local red

						if arg then
							red = tbl14.Red or Color3.new(0.22745098, 0.039215688, 0.05882353)
						else
							red = Color3.new(0.22745098, 0.039215688, 0.05882353)
						end

						tbl18.Color = red
						create2(v50, uiStroke4, tweenInfo, tbl18):Play()
						local v51 = TweenService
						local create3 = TweenService.Create
						local tbl19 = {}
						local scale

						if arg then
							scale = 0.94
						else
							scale = 1
						end

						tbl19.Scale = scale
						create3(v51, uiScale, tweenInfo, tbl19):Play()
					end
				end
			end

			do
				do
					local connect, v49, v50, fn40

					do
						local fn41

						do
							do
								fn41 = function(arg)
									local flag13 = arg.UserInputType == Enum.UserInputType.Touch
									if flag13 then
										return flag13
									end
									return arg.UserInputType == Enum.UserInputType.MouseButton1
								end
							end

							textButton16.InputBegan:Connect(function(input)
								if fn41(input) then
									fn39(true)
									return
								end
							end)

							do
								local inputEnded = textButton16.InputEnded
								v49 = inputEnded
								connect = inputEnded.Connect
							end
						end

						fn40 = function(arg)
							if fn41(arg) then
								fn39(false)
								return
							end
						end
					end

					connect(v49, fn40)
				end

				do
					local v49, connect

					do
						do
							local mouseButton1Click = textButton7.MouseButton1Click
							v49 = mouseButton1Click
							connect = mouseButton1Click.Connect
						end
					end

					local function toggleEnabled()
						tbl13.Enabled = not tbl13.Enabled
						local v50 = textButton7
						local text

						if tbl13.Enabled then
							text = "  Status: ON"
						else
							text = "  Status: OFF"
						end

						v50.Text = text
						local v51 = frame7
						local green

						if tbl13.Enabled then
							green = tbl14.Green or tbl14.OffRed
						else
							green = tbl14.OffRed
							v51.BackgroundColor3 = green
							return
						end

						v51.BackgroundColor3 = green
					end

					connect(v49, toggleEnabled)
				end

				textButton12.MouseButton1Click:Connect(function()
					flag8 = not flag8
					local v49 = textButton12
					local text

					if flag8 then
						text = "Floater Mode: ON"
					else
						text = "Floater Mode: OFF"
					end

					v49.Text = text
					local v50 = textButton12
					local text2

					if flag8 then
						text2 = tbl14.Text or tbl14.MutedText
					else
						text2 = tbl14.MutedText
						v50.TextColor3 = text2
						return
					end

					v50.TextColor3 = text2
				end)

				_G.KAMUI_SetLethalMode = function(arg)
					local v49 = arg

					if v49 ~= "V1" then
						if v49 ~= "V2" then
							if v49 ~= "Draw" then
								if v49 ~= "Kiba" then
									return
								end
							end
						end
					end

					local lethalMode = tbl13.LethalMode

					if lethalMode ~= v49 then
						if lethalMode ~= "Draw" then
							tbl13._OtherCamSmooth = tbl13.CamSmooth
						else
							tbl13._DrawCamSmooth = tbl13.CamSmooth
						end
						if v49 ~= "Draw" then
							tbl13.CamSmooth = tbl13._OtherCamSmooth
						else
							tbl13.CamSmooth = tbl13._DrawCamSmooth
						end

						if not tbl13.CamSmooth then
							fn6()
						end

						local v50 = textButton11
						local camSmooth

						if tbl13.CamSmooth then
							camSmooth = "ON"
						else
							camSmooth = "OFF"
						end

						v50.Text = "Cam Smooth: " .. camSmooth
						local v51 = textButton11
						local text

						if tbl13.CamSmooth then
							text = tbl14.Text or tbl14.MutedText
						else
							text = tbl14.MutedText
						end

						v51.TextColor3 = text
					end

					tbl13.LethalMode = v49

					textButton8.Text = "  Mode Switch: " .. tbl13.LethalMode
					textButton11.Visible = true
					smoothDelay.Visible = true
					Duration.Visible = true

					if v49 ~= "V2" then
						if v49 == "V1" then
							v40:FindFirstChildOfClass("TextLabel").Text = "Accuracy / flip"

							if lethalMode ~= "V1" then
								tbl13.LethalAccuracy = 15
							end
						end
					else
						v40:FindFirstChildOfClass("TextLabel").Text = "Flip delay"

						if lethalMode ~= "V2" then
							tbl13.LethalAccuracy = 0.25
						end
					end

					if _G.KAMUI_DrawRefresh then
						_G.KAMUI_DrawRefresh()
						return
					end
				end

				do
					local function kamuiToggleLethalMode()
						_G.KAMUI_SetLethalMode(({ V1 = "V2", V2 = "Draw", Draw = "Kiba", Kiba = "V1" })[tbl13.LethalMode] or "V1")
					end

					_G.KAMUI_ToggleLethalMode = kamuiToggleLethalMode
				end
			end

			do
				do
					local v49, connect

					do
						do
							textButton8.MouseButton1Click:Connect(_G.KAMUI_ToggleLethalMode)

							textButton11.MouseButton1Click:Connect(function()
								if fn32() then
									tbl13.CamSmooth = not tbl13.CamSmooth
									local v50 = textButton11
									local camSmooth

									if tbl13.CamSmooth then
										camSmooth = "ON"
									else
										camSmooth = "OFF"
									end

									v50.Text = "Cam Smooth: " .. camSmooth
									local v51 = textButton11
									local text

									if tbl13.CamSmooth then
										text = tbl14.Text or tbl14.MutedText
									else
										text = tbl14.MutedText
									end

									v51.TextColor3 = text

									if tbl13.CamSmooth then
										if flag2 then
											n8 = os.clock()
											fn7()
											return
										end

										return
									end

									fn6()
									return
								end
							end)

							do
								local kamuiHideAnimationEnabled = _G.KAMUI_HideAnimationEnabled == true

								pcall(function()
									if type(isfile) == "function" then
										if type(readfile) == "function" then
											if isfile("KAMUI_HideAnimation.txt") then
												kamuiHideAnimationEnabled = readfile("KAMUI_HideAnimation.txt") == "on"
												return
											end
										end
									end
								end)

								_G.KAMUI_HideAnimationEnabled = kamuiHideAnimationEnabled

								_G.KAMUI_HideFX = {
									Time = 0.6,
									Tail = 0.3,
									Busy = false,
									Flash = false,
									Enabled = kamuiHideAnimationEnabled,
								}
							end
						end

						_G.KAMUI_HideFX.play = function(arg, arg2, arg3)
							local v50 = arg
							local v51 = arg2
							local v52 = arg3
							local kamuiHideFX = _G.KAMUI_HideFX
							if kamuiHideFX.Busy then
								return
							end

							if kamuiHideFX.Enabled then
								kamuiHideFX.Busy = true
								local windowScale = frame10:FindFirstChild("WindowScale")
								local v53

								if windowScale then
									v53 = windowScale
								else
									local uiScale = Instance.new("UIScale")
									uiScale.Name = "WindowScale"
									uiScale.Parent = frame10
									v53 = uiScale
								end

								local scale

								if v53.Scale > 0 then
									scale = v53.Scale or 1
								else
									scale = 1
								end

								local position = frame10.Position
								local size = frame10.Size
								local vector2 = Vector2.new(size.X.Offset, size.Y.Offset)
								local n56 = kamuiHideFX.Time + kamuiHideFX.Tail
								local frame14 = nil
								local frame15 = nil

								local function fn40()
									if v52 then
										v53.Scale = 0.001
										frame10.Rotation = 0
										screenGui.Enabled = true
										frame10.Visible = true
										v26.RenderStepped:Wait()
									end

									local absolutePosition = frame10.AbsolutePosition
									local n59 = absolutePosition + vector2 * scale * 0.5
									local vector22

									if v50 and v51 then
										vector22 = Vector2.new(v50, v51) or n59
									else
										vector22 = n59
									end

									local n60 = math.max(vector2.X, vector2.Y) * scale * 0.6
									frame14 = Instance.new("Frame")
									frame14.Name = "KamuiVortex"
									frame14.AnchorPoint = Vector2.new(0.5, 0.5)
									frame14.Position = UDim2.fromOffset(vector22.X, vector22.Y)
									frame14.Size = UDim2.new(0, 0, 0, 0)
									frame14.BackgroundTransparency = 1
									frame14.BorderSizePixel = 0
									frame14.ZIndex = 300
									frame14.Parent = screenGui2

									if kamuiHideFX.Flash ~= false then
										frame15 = Instance.new("Frame")
										frame15.Name = "KamuiFlash"
										frame15.Position = UDim2.new(0, 0, 0, -80)
										frame15.Size = UDim2.new(1, 0, 1, 160)
										frame15.BackgroundColor3 = Color3.new(1, 1, 1)
										frame15.BackgroundTransparency = 1
										frame15.BorderSizePixel = 0
										frame15.Active = false
										frame15.ZIndex = 400
										frame15.Parent = screenGui2
									end

									local frame16 = Instance.new("Frame")
									frame16.AnchorPoint = Vector2.new(0.5, 0.5)
									frame16.Position = UDim2.new(0, 0, 0, 0)
									frame16.Size = UDim2.new(0, 0, 0, 0)
									frame16.BackgroundColor3 = tbl14.BrightRed
									frame16.BorderSizePixel = 0
									frame16.ZIndex = 305
									local uiCorner = Instance.new("UICorner")
									uiCorner.CornerRadius = UDim.new(1, 0)
									uiCorner.Parent = frame16
									frame16.Parent = frame14
									local n61 = 16
									local tbl17 = {}
									E_1 = 1
									h_1 = 9
									t_1 = 1 - E_1
									t_1 = t_1 + E_1
									local n62, fn41

									if t_1 <= h_1 then
										local v54 = t_1

										while true do
											local flag13 = v54 % 3 == 0
											local color2

											if flag13 then
												color2 = Color3.new(0.039215688, 0.039215688, 0.0627451)
											elseif v54 % 3 ~= 1 then
												color2 = tbl14.BrightRed:Lerp(Color3.new(1, 1, 1), 0.4)
											else
												color2 = Color3.new(0.93333334, 0.9607843, 1)
											end

											local tbl18 = {}
											E_2 = 1
											h_2 = 16
											t_2 = 1 - E_2
											t_2 = t_2 + E_2

											if t_2 <= h_2 then
												local v55 = t_2

												while true do
													local frame17 = Instance.new("Frame")
													frame17.AnchorPoint = Vector2.new(0.5, 0.5)
													frame17.BorderSizePixel = 0
													frame17.BackgroundColor3 = color2
													local zIndex

													if flag13 then
														zIndex = 301
													else
														zIndex = 302
													end

													frame17.ZIndex = zIndex
													frame17.Size = UDim2.new(0, 0, 0, 0)
													frame17.Parent = frame14
													tbl18[v55] = frame17
													t_2 = t_2 + E_2
													if t_2 <= h_2 then
														v55 = t_2
														continue
													end
													break
												end
											end

											t_2 = t_1
											h_2 = h_1
											E_2 = E_1
											local n63 = v54 * 37 % 10 / 10

											local tbl19 = {
												segs = tbl18,
												a0 = (v54 - 1) * 0.69813170079773179 + n63 * 0.5,
												curl = 1.2 + v54 * 53 % 10 / 10 * 1,
												len = 0.75 + v54 * 29 % 10 / 10 * 0.4,
											}

											local width

											if flag13 then
												width = 7
											else
												width = 4 + n63 * 6
											end

											tbl19.width = width
											tbl17[v54] = tbl19
											t_1 = t_1 + E_1
											if t_1 <= h_1 then
												v54 = t_1
												continue
											end
											break
										end
									end
									t_1 = t_0
									h_1 = h_0
									E_1 = E_0
									q_1 = q_0
									local tbl18 = {}

									fn41 = function(arg4)
										local n63 = math.clamp(arg4 / 0.15, 0, 1) * (1 - math.clamp((arg4 - 0.85) / 0.15, 0, 1))
										local n64 = arg4 * arg4 * 3.1415926535897931 * 5 + arg4 * 1.2
										local n65 = n60 * 1.25 * (1 - 0.7 * arg4 * arg4)
										local v55, v56, v57 = ipairs(tbl17)
										q_1 = 2
										t_1 = geniter({}, v55, v56, v57)
										local v58, v59

										for _, v60 in v55, v56, v57 do
											local n66 = n63 * v60.len
											local visible = n63 > 0.02
											E_2 = 1
											h_2 = 16
											t_2 = 0 - E_2
											t_2 = t_2 + E_2

											if t_2 <= h_2 then
												local v61 = t_2

												while true do
													local n67 = v61 / n61 * n66
													local n68 = 5 + (n65 - 5) * n67 ^ 1.1
													local n69 = v60.a0 + n64 + v60.curl * n67
													tbl18[v61] = Vector2.new(math.cos(n69) * n68, math.sin(n69) * n68)
													t_2 = t_2 + E_2

													if t_2 <= h_2 then
														v61 = t_2
													else
														break
													end
												end
											end

											t_2 = t_1
											h_2 = h_1
											E_2 = E_1
											E_2 = 1
											h_2 = 16
											t_2 = 1 - E_2
											local exitTo = nil

											while true do
												t_2 = t_2 + E_2

												if t_2 <= h_2 then
													v58 = t_2
													v59 = v60.segs[v58]
													v59.Visible = visible
													if visible then
														exitTo = 1
														break
													end
												else
													break
												end
											end

											if exitTo == 1 then
												while true do
													local v61 = tbl18[v58 - 1]
													local v62 = tbl18[v58]
													local n67 = v62 - v61
													local n68 = (v61 + v62) * 0.5
													local n69 = (v58 - 0.5) / n61
													local n70 = v60.width * math.sin(3.1415926535897931 * n69) ^ 0.7 * (0.5 + 0.5 * n63)
													v59.Position = UDim2.fromOffset(n68.X, n68.Y)
													v59.Size = UDim2.fromOffset(n67.Magnitude + 1.5, math.max(n70, 0.5))
													v59.Rotation = math.deg(math.atan2(n67.Y, n67.X))
													v59.BackgroundTransparency = 0.1 + 0.6 * n69
													t_2 = t_2 + E_2

													if t_2 <= h_2 then
														v58 = t_2
														v59 = v60.segs[v58]
														v59.Visible = visible
													else
														break
													end
												end
											end

											t_2 = t_1
											h_2 = h_1
											E_2 = E_1
										end

										t_1 = t_0
										h_1 = h_0
										E_1 = E_0
										q_1 = q_0
										local n66 = 10 * math.clamp(arg4 / 0.06, 0, 1) * (1 - math.clamp((arg4 - 0.9) / 0.1, 0, 1))
										frame16.Size = UDim2.fromOffset(n66, n66)

										if frame15 then
											frame15.BackgroundTransparency = 1 - 0.5 * math.clamp(1 - math.abs(arg4 - 0.9) / 0.12, 0, 1)
										end
									end

									local n63 = 8.4823001646924414

									local function fn42(arg4)
										local v54 = arg4

										local n67 = math.max(0.001, (1 - v54) ^ 1.15)
										local v56 = n63

										local n68 = v56 * v54
										local n69 = n59 - vector22
										local v57 = math.cos(n68 * 0.7)
										local v58 = math.sin(n68 * 0.7)
										local n70 = vector22 + Vector2.new(n69.X * v57 - n69.Y * v58, n69.X * v58 + n69.Y * v57) * (1 - v54) - vector2 * scale * n67 * 0.5
										frame10.Position = UDim2.new(position.X.Scale, position.X.Offset + n70.X - absolutePosition.X, position.Y.Scale, position.Y.Offset + n70.Y - absolutePosition.Y)
										frame10.Rotation = math.deg(n68)
										v53.Scale = scale * n67
									end

									local function fn43(arg5)
										local n67 = math.clamp(arg5 / kamuiHideFX.Time, 0, 1)

										return 0.35 * n67 * n67 * (3 - 2 * n67) + 0.65 * n67 * n67 * n67
									end

									local now2 = os.clock()

									while true do
										local min = math.min
										local now3 = os.clock()
										local v54 = min(now3 - now2, n56)
										local n67 = v52

										if v52 then
											n67 = n56 - v54 or v54
										else
											n67 = n67 or v54
										end

										local v55 = fn43(n67)

										fn42(v55)

										fn41(n67 / n56)

										if not (n56 <= v54) then
											v26.RenderStepped:Wait()
											continue
										end
										break
									end
								end

								local ok, result = pcall(fn40)

								if frame14 then
									frame14:Destroy()
								end
								if frame15 then
									frame15:Destroy()
								end

								frame10.Rotation = 0
								frame10.Position = position
								v53.Scale = scale

								if v52 then
									screenGui.Enabled = true

									if not ok then
										warn("[KAMUI] hide effect failed:", result)
									end
								else
									screenGui.Enabled = false

									if not ok then
										warn("[KAMUI] hide effect failed:", result)
										kamuiHideFX.Busy = false
										return
									end
								end

								kamuiHideFX.Busy = false
								return
							end

							if v52 then
								frame10.Visible = true
							end

							screenGui.Enabled = v52 == true
						end

						_G.KAMUI_HideFX.hide = function(arg, arg2)
							_G.KAMUI_HideFX.play(arg, arg2, false)
						end

						_G.KAMUI_HideFX.show = function(arg, arg2)
							_G.KAMUI_HideFX.play(arg, arg2, true)
						end

						textButton10.MouseButton1Click:Connect(function()
							if fn32() then
								flag11 = true
								textButton10.Text = "Press key..."
								return
							end
						end)

						textButton9.MouseButton1Click:Connect(function()
							if fn32() then
								if not _G.KAMUI_HideFX.Busy and screenGui.Enabled then
									local absoluteSize = screenGui2.AbsoluteSize

									if absoluteSize.X == 0 or absoluteSize.Y == 0 then
										absoluteSize = Workspace.CurrentCamera.ViewportSize
									end

									_G.KAMUI_HideFX.hide(imageButton.Position.X.Scale * absoluteSize.X + imageButton.Position.X.Offset + imageButton.Size.X.Offset * 0.5, imageButton.Position.Y.Scale * absoluteSize.Y + imageButton.Position.Y.Offset + imageButton.Size.Y.Offset * 0.5)
									fn9()
									return
								end

								return
							end
						end)

						textButton13.MouseButton1Click:Connect(function()
							tbl13.TouchMode = not tbl13.TouchMode
							local v50 = textButton13
							local touchMode

							if tbl13.TouchMode then
								touchMode = "ON"
							else
								touchMode = "OFF"
							end

							v50.Text = "Touch Mode: " .. touchMode
							local v51 = textButton13

							local text

							if tbl13.TouchMode then
								text = tbl14.Text or tbl14.MutedText
							else
								text = tbl14.MutedText
							end

							v51.TextColor3 = text
							textButton14.Visible = tbl13.TouchMode
							Delay.Visible = not tbl13.TouchMode
							Keybind.Visible = tbl13.TouchMode and tbl13.Platform == "PC"
							textButton16.Visible = tbl13.TouchMode and tbl13.Platform == "Mobile"
						end)

						textButton14.MouseButton1Click:Connect(function()
							local v50 = tbl13
							local platform

							if tbl13.Platform ~= "PC" then
								platform = "PC"
							else
								platform = "Mobile"
							end

							v50.Platform = platform
							textButton14.Text = "Platform: " .. tbl13.Platform
							Keybind.Visible = tbl13.Platform == "PC"
							textButton16.Visible = tbl13.Platform == "Mobile"
						end)

						do
							local mouseButton1Click = textButton15.MouseButton1Click
							v49 = mouseButton1Click
							connect = mouseButton1Click.Connect
						end
					end

					do
						do
							local function toggleCooldownActive()
								tbl13.CooldownActive = not tbl13.CooldownActive
								local v50 = textButton15
								local cooldownSystem

								if tbl13.CooldownActive then
									cooldownSystem = "ON"
								else
									cooldownSystem = "OFF"
								end

								v50.Text = "Cooldown System: " .. cooldownSystem
								local v51 = textButton15
								local text

								if tbl13.CooldownActive then
									text = tbl14.Text or tbl14.MutedText
								else
									text = tbl14.MutedText
									v51.TextColor3 = text
									return
								end

								v51.TextColor3 = text
							end

							connect(v49, toggleCooldownActive)
						end
					end
				end

				textButton16.InputBegan:Connect(function(input)
					if input.UserInputType ~= Enum.UserInputType.Touch then
						if input.UserInputType == Enum.UserInputType.MouseButton1 then
							fn8(true)
						end
						return
					end

					fn8(true)
				end)

				UserInputService.InputBegan:Connect(function(input)
					local v49 = input

					if fn32() then
						if v49.UserInputType == Enum.UserInputType.Keyboard then
							if v49.KeyCode ~= Enum.KeyCode.Unknown then
								if flag11 then
									tbl13.HideGUIKeybind = v49.KeyCode.Name
									textButton10.Text = tbl13.HideGUIKeybind
									flag11 = false
									return
								end

								if v49.KeyCode == Enum.KeyCode[tbl13.HideGUIKeybind] then
									if flag12 then
										return
									end
									flag12 = true
									fn10()

									if screenGui.Enabled then
										_G.KAMUI_HideFX.hide(frame10.AbsolutePosition.X + frame10.AbsoluteSize.X * 0.5, frame10.AbsolutePosition.Y + frame10.AbsoluteSize.Y * 0.5)
										screenGui.Enabled = false
									else
										_G.KAMUI_HideFX.show()
									end

									flag12 = false
								end
							end
						end

						if tbl13.TouchMode then
							if tbl13.Platform == "PC" then
								if v49.UserInputType == Enum.UserInputType.Keyboard then
									if not UserInputService:GetFocusedTextBox() then
										local str3 = tostring(tbl13.Keybind)

										local function fn40()
											local v50 = Enum.KeyCode[str3:upper()]
											if v50 then
												return v50
											end
											return Enum.KeyCode[str3]
										end

										local ok, result = pcall(fn40)

										if ok then
											if result then
												if v49.KeyCode == result then
													fn8(true)
												end
											end
										end

										return
									end
								end
							end
						end

						return
					end
				end)

				textBox = Instance.new("TextBox")
				textBox.Parent = scrollingFrame4
				textBox.Size = UDim2.new(1, 0, 0, 34)
				textBox.BackgroundColor3 = tbl14.BackgroundMedium
				textBox.TextColor3 = tbl14.Text
				textBox.PlaceholderColor3 = Color3.new(0.47058824, 0.47058824, 0.47058824)
				textBox.PlaceholderText = "Profile code..."
				textBox.Text = ""
				textBox.Font = Enum.Font.Gotham
				textBox.TextSize = 11
				textBox.ClearTextOnFocus = false
				fn11(textBox, 5)
				textBox.ClipsDescendants = true
				textBox.TextWrapped = false
				textBox.TextTruncate = Enum.TextTruncate.AtEnd
				textButton17 = Instance.new("TextButton")
				textButton17.Parent = scrollingFrame4
				textButton17.Size = UDim2.new(1, 0, 0, 34)
				textButton17.BackgroundColor3 = tbl14.DarkRed
				textButton17.TextColor3 = tbl14.Text
				textButton17.Text = "Generate code"
				textButton17.Font = Enum.Font.GothamSemibold
				textButton17.TextSize = 11
				fn11(textButton17, 5)
				textButton18 = Instance.new("TextButton")
				textButton18.Parent = scrollingFrame4
				textButton18.Size = UDim2.new(1, 0, 0, 34)
				textButton18.BackgroundColor3 = tbl14.BackgroundMedium
				textButton18.TextColor3 = tbl14.Text
				textButton18.Text = "Load code"
				textButton18.Font = Enum.Font.GothamSemibold
				textButton18.TextSize = 11
				fn11(textButton18, 5)
				textButton19 = Instance.new("TextButton")
				textButton19.Parent = scrollingFrame4
				textButton19.Size = UDim2.new(1, 0, 0, 34)
				textButton19.BackgroundColor3 = tbl14.BackgroundMedium
				textButton19.TextColor3 = tbl14.Text
				textButton19.Text = "Load default"
				textButton19.Font = Enum.Font.GothamSemibold
				textButton19.TextSize = 11
				fn11(textButton19, 5)
				textLabel8 = Instance.new("TextLabel")
				textLabel8.Parent = scrollingFrame4
				textLabel8.Size = UDim2.new(1, 0, 0, 25)
				textLabel8.BackgroundTransparency = 1
				textLabel8.TextColor3 = tbl14.MutedText
				textLabel8.Text = "Saved Profiles"
				textLabel8.Font = Enum.Font.GothamSemibold
				textLabel8.TextSize = 11
				textLabel8.TextXAlignment = Enum.TextXAlignment.Left
				frame9 = Instance.new("Frame")
				frame9.Parent = scrollingFrame4
				frame9.Size = UDim2.new(1, 0, 0, 10)
				frame9.BackgroundTransparency = 1

				do
					local uiListLayout = Instance.new("UIListLayout")
					uiListLayout.Parent = frame9
					uiListLayout.Padding = UDim.new(0, 6)
				end
			end

			do
				do
					do
						local function fn40()
							return {
								LethalDelay = tbl13.LethalDelay,
								LethalJump = tbl13.LethalJump,
								LethalAccuracy = tbl13.LethalAccuracy,
								LethalCancelDelay = tbl13.LethalCancelDelay,
								LethalMode = tbl13.LethalMode,
								MagnetDelay = tbl13.MagnetDelay,
								FloaterMode = flag8,
								DashRange = tbl13.DashRange,
								TouchMode = tbl13.TouchMode,
								Platform = tbl13.Platform,
								CooldownActive = tbl13.CooldownActive,
								CamSmooth = tbl13.CamSmooth,
								CamSmoothDelay = tbl13.CamSmoothDelay,
								CamDuration = tbl13.CamDuration,
								DrawPts = _G.KAMUI_Draw.encode(),
							}
						end

						_G.KAMUI_ProfileCodec = {}

						_G.KAMUI_ProfileCodec.checksum = function(arg)
							local n55 = 0
							E_1 = 1
							h_1 = #arg + 0
							t_1 = 1 - E_1
							t_1 = t_1 + E_1

							if t_1 <= h_1 then
								local v49 = t_1

								while true do
									n55 = (n55 + v49 * string.byte(arg, v49)) % 65536
									t_1 = t_1 + E_1

									if t_1 <= h_1 then
										v49 = t_1
									else
										break
									end
								end
							end

							return string.format("%04X", n55)
						end

						_G.KAMUI_ProfileCodec.parse = function(arg)
							local n55 = 1

							local function fn41()
								n55 = string.find(arg, "%S", n55) or #arg + 1
								return 294629667
							end

							local fn42

							local function fn43(arg3)
								if arg3 > 4 then
									return false
								end
								n55 += 1
								local tbl17 = {}
								fn41()

								if string.sub(arg, n55, n55) ~= "}" then
									while true do
										fn41()
										local v49 = string.match(arg, "^[%a_][%w_]*", n55)

										if v49 then
											n55 += #v49
											fn41()
											if string.sub(arg, n55, n55) == "=" then
												n55 += 1
												fn41()
												local v50, v51 = fn42(arg3)

												if v50 then
													tbl17[v49] = v51
													fn41()
													local str3 = string.sub(arg, n55, n55)

													if str3 ~= "," then
														if str3 ~= "}" then
															return false
														end
														n55 += 1
														return true, tbl17
													end

													n55 += 1
													fn41()
													if string.sub(arg, n55, n55) ~= "}" then
														continue
													end
													n55 += 1
													return true, tbl17
												end
											end

											return false
										else
											break
										end
									end

									return false
								end

								n55 += 1
								return true, tbl17
							end

							fn42 = function(arg2)
								local v49 = arg2
								local v50 = fn41()

								local str3 = string.sub(arg, n55, n55)
								if str3 == "{" then
									return fn43(v49 + 1)
								end

								if str3 ~= "\"" then
									local v51 = string.match(arg, "^%-?%d+%.?%d*", n55)
									if v51 then
										n55 += #v51
										return true, tonumber(v51)
									end

									if string.match(arg, "^true%f[%W]", n55) then
										n55 += 4
										return true, true
									end

									if string.match(arg, "^false%f[%W]", n55) then
										n55 += 5
										return true, false
									end
									return false
								end

								local v51 = string.match(arg, "^\"([^\"\\]*)\"", n55)
								if v51 then
									n55 = n55 + #v51 + 2
									return true, v51
								end
								return false
							end

							local v49, v50 = fn43(0)
							if v49 then
								return v50
							end
							return nil
						end

						_G.KAMUI_ProfileCodec.decodeScript = function(arg)
							local kamuiProfileCodec = _G.KAMUI_ProfileCodec
							local v49, v50 = string.match(arg, "^%s*KAMUI%.Load%((%b{}),%s*\"(%x%x%x%x)\"%s*%)%s*;?%s*$")

							if v49 then
								if kamuiProfileCodec.checksum(v49) == string.upper(v50) then
									local v51 = kamuiProfileCodec.parse(v49)
									if type(v51) == "table" then
										local lethal = v51.Lethal
										local magnet = v51.Magnet
										local dash = v51.Dash
										local input = v51.Input
										local camera = v51.Camera
										if not (type(lethal) ~= "table" or type(magnet) ~= "table" or type(dash) ~= "table" or type(input) ~= "table") and type(camera) == "table" then
											local tbl17 = {}

											local name

											if type(v51.Name) == "string" then
												name = v51.Name or nil
											else
												name = nil
											end

											tbl17.ProfileName = name
											tbl17.LethalDelay = lethal.Delay
											tbl17.LethalJump = lethal.Jump
											tbl17.LethalAccuracy = lethal.Accuracy
											tbl17.LethalCancelDelay = lethal.CancelDelay
											tbl17.LethalMode = lethal.Mode
											tbl17.MagnetDelay = magnet.Delay
											tbl17.FloaterMode = magnet.Floater
											tbl17.DashRange = dash.Range
											tbl17.TouchMode = input.Touch
											tbl17.Platform = input.Platform

											tbl17.CooldownActive = v51.Cooldown
											tbl17.CamSmooth = camera.Smooth
											tbl17.CamSmoothDelay = camera.Delay
											tbl17.CamDuration = camera.Duration
											local pts

											if type(v51.Draw) ~= "table" then
												pts = nil
											elseif type(v51.Draw.Pts) ~= "string" then
												pts = nil
												tbl17.DrawPts = pts
												return tbl17
											else
												pts = v51.Draw.Pts

												if not pts then
													pts = nil
													tbl17.DrawPts = pts
													return tbl17
												end
											end

											tbl17.DrawPts = pts
											return tbl17
										end
									end
								end
							end

							return nil
						end

						fn15 = function()
							local v49 = fn40()
							local str3 = ""

							if v39 then
								local str4 = tostring(v39):gsub("[%c\"\\{}]", ""):gsub("^%s+", ""):gsub("%s+$", ""):sub(1, 24)

								if str4 ~= "" then
									str3 = "Name=\"" .. str4 .. "\","
								end
							end

							local format = string.format
							local str4 = tostring(v49.LethalDelay)
							local str5 = tostring(v49.LethalJump)
							local str6 = tostring(v49.LethalAccuracy)
							local str7 = tostring(v49.LethalCancelDelay)
							local str8 = tostring(v49.LethalMode)
							local str9 = tostring(v49.MagnetDelay)
							local str10 = tostring(v49.FloaterMode)
							local str11 = tostring(v49.DashRange)
							local str12 = tostring(v49.TouchMode)
							local str13 = tostring(v49.Platform)
							local str14 = tostring(v49.CamSmooth)
							local v50 = format("{%sLethal={Delay=%s,Jump=%s,Accuracy=%s,CancelDelay=%s,Mode=\"%s\"},Magnet={Delay=%s,Floater=%s},Dash={Range=%s},Input={Touch=%s,Platform=\"%s\"},Camera={Smooth=%s,Delay=%s,Duration=%s},Draw={Pts=\"%s\"},Cooldown=%s}", str3, str4, str5, str6, str7, str8, str9, str10, str11, str12, str13, str14, tostring(v49.CamSmoothDelay), tostring(v49.CamDuration), tostring(v49.DrawPts or ""), tostring(v49.CooldownActive))
							return "KAMUI.Load(" .. v50 .. ",\"" .. _G.KAMUI_ProfileCodec.checksum(v50) .. "\")"
						end
					end

					do
						fn16 = function(arg)
							local v49 = arg
							if type(v49) == "string" then
								local result = _G.KAMUI_ProfileCodec.decodeScript(v49)

								if not result then
									local function fn40()
										return HttpService:JSONDecode(v49)
									end

									local ok
									ok, result = pcall(fn40)
									if not ok then
										return nil
									end
								end

								if type(result) == "table" and type(result.LethalDelay) == "number" then
									if type(result.LethalJump) == "number" then
										if type(result.LethalAccuracy) == "number" then
											if type(result.LethalCancelDelay) == "number" then
												if type(result.LethalMode) == "string" then
													if result.MagnetDelay == nil or type(result.MagnetDelay) == "number" then
														if result.FloaterMode ~= nil then
															if type(result.FloaterMode) ~= "boolean" then
																return nil
															end
														end

														if not (type(result.DashRange) ~= "number" or type(result.TouchMode) ~= "boolean" or type(result.Platform) ~= "string" or type(result.CooldownActive) ~= "boolean" or type(result.CamSmooth) ~= "boolean" or type(result.CamSmoothDelay) ~= "number") and type(result.CamDuration) == "number" then
															if result.DrawPts ~= nil then
																if type(result.DrawPts) ~= "string" then
																	return nil
																end
															end

															if result.LethalMode ~= "V1" then
																if result.LethalMode ~= "V2" then
																	if result.LethalMode ~= "Draw" then
																		if result.LethalMode ~= "Kiba" then
																			return nil
																		end
																	end
																end
															end

															if result.Platform ~= "PC" then
																if result.Platform ~= "Mobile" then
																	return nil
																end
															end

															if result.MagnetDelay == nil then
																result.MagnetDelay = tbl13.MagnetDelay
															end

															if result.FloaterMode == nil then
																result.FloaterMode = false
															end
															return result
														end
													end
												end
											end
										end
									end
								end
							end

							return nil
						end
					end
				end

				fn17 = function()
					return (pcall(function()
						writefile("KAMUI_Profiles.json", HttpService:JSONEncode(tbl15))
					end))
				end

				fn18 = function()
					if isfile("KAMUI_Profiles.json") then
						local function fn40()
							return HttpService:JSONDecode(readfile("KAMUI_Profiles.json"))
						end

						local ok, result = pcall(fn40)

						if ok then
							if type(result) == "table" then
								for k, v49 in pairs(result) do
									if type(k) == "string" then
										local json = HttpService:JSONEncode(v49)
										local v50 = fn16(json)

										if v50 then
											tbl15[k] = v50
										end
									end
								end

								return
							end
						end

						return
					end
				end

				do
					local function fn40()
						textButton8.Text = "  Mode Switch: " .. tbl13.LethalMode

						if v40 then
							local textLabel9 = v40:FindFirstChildOfClass("TextLabel")

							if textLabel9 then
								if tbl13.LethalMode ~= "V2" then
									textLabel9.Text = "Accuracy / flip"
								else
									textLabel9.Text = "Flip delay"
								end
							end
						end

						local v49 = textButton13
						local touchMode

						if tbl13.TouchMode then
							touchMode = "ON"
						else
							touchMode = "OFF"
						end

						v49.Text = "Touch Mode: " .. touchMode
						local v50 = textButton13
						local text

						if tbl13.TouchMode then
							text = tbl14.Text or tbl14.MutedText
						else
							text = tbl14.MutedText
						end

						v50.TextColor3 = text
						textButton14.Text = "Platform: " .. tbl13.Platform
						textButton14.Visible = tbl13.TouchMode
						Delay.Visible = not tbl13.TouchMode
						Keybind.Visible = tbl13.TouchMode and tbl13.Platform == "PC"

						textButton16.Visible = tbl13.TouchMode and tbl13.Platform == "Mobile"
						local v51 = textButton15
						local cooldownSystem

						if tbl13.CooldownActive then
							cooldownSystem = "ON"
						else
							cooldownSystem = "OFF"
						end

						v51.Text = "Cooldown System: " .. cooldownSystem
						local v52 = textButton15
						local text2

						if tbl13.CooldownActive then
							text2 = tbl14.Text or tbl14.MutedText
						else
							text2 = tbl14.MutedText
						end

						v52.TextColor3 = text2
						textButton11.Visible = true
						smoothDelay.Visible = true
						Duration.Visible = true
						local v53 = textButton11

						local camSmooth

						if tbl13.CamSmooth then
							camSmooth = "ON"
						else
							camSmooth = "OFF"
						end

						v53.Text = "Cam Smooth: " .. camSmooth
						local v55 = textButton11
						local text3

						if tbl13.CamSmooth then
							text3 = tbl14.Text or tbl14.MutedText
						else
							text3 = tbl14.MutedText
						end

						v55.TextColor3 = text3
						textButton12.Visible = true
						local v56 = textButton12
						local floaterMode

						if flag8 then
							floaterMode = "ON"
						else
							floaterMode = "OFF"
						end

						v56.Text = "Floater Mode: " .. floaterMode
						local v57 = textButton12
						local text4

						if flag8 then
							text4 = tbl14.Text or tbl14.MutedText
						else
							text4 = tbl14.MutedText
						end

						v57.TextColor3 = text4
						local v58 = textButton7
						local text5

						if tbl13.Enabled then
							text5 = "  Status: ON"
						else
							text5 = "  Status: OFF"
						end

						v58.Text = text5
						local v59 = frame7
						local green

						if tbl13.Enabled then
							green = tbl14.Green or tbl14.OffRed
						else
							green = tbl14.OffRed
						end

						v59.BackgroundColor3 = green

						if not flag11 then
							textButton10.Text = tbl13.HideGUIKeybind
						end

						if _G.KAMUI_DrawRefresh then
							_G.KAMUI_DrawRefresh()
							return
						end
					end

					fn19 = function(arg)
						local v49 = arg

						if v49 then
							tbl13.LethalDelay = v49.LethalDelay
							tbl13.LethalJump = v49.LethalJump
							tbl13.LethalAccuracy = v49.LethalAccuracy

							tbl13.LethalCancelDelay = v49.LethalCancelDelay
							tbl13.LethalMode = v49.LethalMode
							tbl13.MagnetDelay = v49.MagnetDelay
							flag8 = v49.FloaterMode
							tbl13.DashRange = v49.DashRange

							if v49.Keybind ~= nil then
								tbl13.Keybind = v49.Keybind
							end

							tbl13.TouchMode = v49.TouchMode
							tbl13.Platform = v49.Platform
							tbl13.CooldownActive = v49.CooldownActive
							tbl13.CamSmooth = v49.CamSmooth

							if tbl13.LethalMode ~= "Draw" then
								tbl13._OtherCamSmooth = tbl13.CamSmooth
							else
								tbl13._DrawCamSmooth = tbl13.CamSmooth
							end

							if not tbl13.CamSmooth then
								fn6()
							end

							tbl13.CamSmoothDelay = v49.CamSmoothDelay
							tbl13.CamDuration = v49.CamDuration

							if v49.DrawPts ~= nil then
								if _G.KAMUI_DrawUI then
									_G.KAMUI_DrawUI.setPts(_G.KAMUI_Draw.decode(v49.DrawPts))
								end
							end

							fn40()
							return
						end
					end

					textButton19.MouseButton1Click:Connect(function()
						tbl13.LethalDelay = 0.232
						tbl13.LethalJump = 55
						tbl13.LethalAccuracy = 15
						tbl13.LethalCancelDelay = 0.4
						tbl13.LethalMode = "V1"
						tbl13.MagnetDelay = 0.24
						flag8 = false
						tbl13.DashRange = 8
						tbl13.Keybind = "E"
						tbl13.TouchMode = false
						tbl13.Platform = "PC"
						tbl13.CooldownActive = true
						tbl13.CamSmooth = true
						tbl13._DrawCamSmooth = false
						tbl13._OtherCamSmooth = true
						tbl13.CamSmoothDelay = 0
						tbl13.CamDuration = 1.5
						fn40()
						v39 = nil
						textBox.Text = ""
						textButton19.Text = "Defaults Loaded!"

						local function fn41()
							textButton19.Text = "Load default"
						end

						task.delay(1.2, fn41)
					end)
				end
			end

			_G.KAMUI_ProfileIcons = {
				Rename = "107672478385801",
				Delete = "118583346271786",
				Copy = "106756826751440",
				Refresh = "89724877180892",
			}

			kamuiMusicTab = _G

			do
				local kamuiImageCache = _G.KAMUI_ImageCache
				local v49, btn

				if kamuiImageCache then
					kamuiMusicTab.KAMUI_ImageCache = kamuiImageCache
				else
					kamuiMusicTab.KAMUI_ImageCache = {}
				end
				v49 = fn_shared_2
				_G.KAMUI_SetImage = v49

				if _G.KAMUI_MusicTab then
					kamuiMusicTab = _G.KAMUI_MusicTab
					btn = kamuiMusicTab.Btn

					if btn then
						kamuiMusicTab = btn.FindFirstChild
						tabIcon = kamuiMusicTab(btn, "TabIcon")

						if tabIcon then
							kamuiMusicTab = _G.KAMUI_MusicIconAsset

							if kamuiMusicTab then
								state = 160
							else
								state = 161
							end
						else
							state = 159
						end
					else
						state = 159
					end
				else
					state = 159
				end
			end
		elseif state == 158 then
			v28 = pcall

			fn13 = function()
				if type(isfile) == "function" then
					if type(readfile) == "function" then
						if isfile("KAMUI_Borders.txt") then
							local txt = readfile("KAMUI_Borders.txt")
							if txt == "on" then
								kamuiBordersEnabled = true
								return
							end

							if txt == "off" then
								kamuiBordersEnabled = false
								return
							end
						end
					end
				end
			end

			state = 157
		elseif state == 159 or state == 160 then
			kamuiMusicTab = function()
				local function fn34(arg, arg2)
					local match, v42 = arg:match("^(.-)%s*(%d+)$")
					local match2, v43 = arg2:match("^(.-)%s*(%d+)$")

					if match then
						if match2 then
							if match:lower() == match2:lower() then
								return tonumber(v42) < tonumber(v43)
							end
						end
					end

					return arg:lower() < arg2:lower()
				end

				local function fn35(arg, arg2)
					local str3 = arg2:gsub("%c", ""):gsub("^%s+", ""):gsub("%s+$", "")

					if #str3 > 24 then
						str3 = str3:sub(1, 24)
					end
					if str3 == "" then
						return false, "empty"
					end

					if tbl15[arg] ~= nil then
						if str3 ~= arg then
							for k in pairs(tbl15) do
								if k ~= arg then
									if k:lower() ~= str3:lower() then
										continue
									end
									return false, "taken"
								end
							end

							tbl15[str3] = tbl15[arg]
							tbl15[arg] = nil

							if v39 == arg then
								v39 = str3
							end

							fn17()
							return true
						end

						return false, "same"
					end

					return false, "missing"
				end

				for _, child in pairs(frame9:GetChildren()) do
					if child:IsA("GuiObject") then
						child:Destroy()
					end
				end

				local tbl17 = {}

				for k in pairs(tbl15) do
					table.insert(tbl17, k)
				end

				table.sort(tbl17, fn34)
				local n58 = #tbl17
				local v42

				for i, v43 in ipairs(tbl17) do
					local v44 = tbl15[v43]
					local frame13 = Instance.new("Frame")
					frame13.Parent = frame9
					frame13.Size = UDim2.new(1, 0, 0, 38)
					frame13.BackgroundTransparency = 1
					frame13.BorderSizePixel = 0

					if i < n58 then
						local frame14 = Instance.new("Frame")
						frame14.Name = "Divider"
						frame14.Parent = frame13
						frame14.BackgroundColor3 = Color3.new(0.101960786, 0.101960786, 0.10980392)
						frame14.BorderSizePixel = 0
						frame14.Size = UDim2.new(1, -24, 0, 1)
						frame14.Position = UDim2.new(0, 12, 1, -1)
					end

					local match = tostring((_G.KAMUI_ProfileIcons or {}).Rename or ""):match("%d+")
					local match2 = tostring(v42.Delete or ""):match("%d+")
					local n59, n60

					if match then
						n59 = 26
					else
						n59 = 56
					end
					if match2 then
						n60 = 26
					else
						n60 = 48
					end

					local n61 = -(8 + n60)
					local n62 = n61 - 4 - n59
					local n63 = n62 - 6 - 46
					local textButton20 = Instance.new("TextButton")
					textButton20:SetAttribute("KamuiSkinned", true)
					textButton20.Parent = frame13
					textButton20.Size = UDim2.new(1, n63 - 8, 1, 0)
					textButton20.BackgroundTransparency = 1
					textButton20.TextColor3 = tbl14.Text
					textButton20.Text = v43
					textButton20.Font = Enum.Font.GothamMedium
					textButton20.TextSize = 12
					textButton20.TextXAlignment = Enum.TextXAlignment.Left
					textButton20.TextTruncate = Enum.TextTruncate.AtEnd
					local uiPadding = Instance.new("UIPadding")
					uiPadding.PaddingLeft = UDim.new(0, 12)
					uiPadding.Parent = textButton20
					local textBox2 = Instance.new("TextBox")
					textBox2:SetAttribute("KamuiSkinned", true)
					textBox2.Parent = frame13
					textBox2.Visible = false
					textBox2.Position = UDim2.new(0, 8, 0.5, -13)
					textBox2.Size = UDim2.new(1, n63 - 16, 0, 26)
					textBox2.BackgroundColor3 = Color3.new(0.078431375, 0.078431375, 0.08627451)
					textBox2.TextColor3 = tbl14.Text
					textBox2.Font = Enum.Font.GothamMedium
					textBox2.TextSize = 12
					textBox2.TextXAlignment = Enum.TextXAlignment.Left
					textBox2.ClearTextOnFocus = false
					textBox2.ClipsDescendants = true
					textBox2.PlaceholderText = "Profile name"
					textBox2.PlaceholderColor3 = tbl14.MutedText
					textBox2.Text = v43
					fn11(textBox2, 7)
					local uiPadding2 = Instance.new("UIPadding")
					uiPadding2.PaddingLeft = UDim.new(0, 8)
					uiPadding2.PaddingRight = UDim.new(0, 8)
					uiPadding2.Parent = textBox2
					local uiStroke3 = Instance.new("UIStroke")
					uiStroke3.Color = tbl14.Red
					uiStroke3.Thickness = 1
					uiStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					uiStroke3.Parent = textBox2

					local function fn36(arg, arg2, arg3, arg4, arg5, arg7)
						local v45 = arg
						local v46 = arg2
						local v47 = arg3
						local v48 = arg4
						local v49 = arg5
						local v50 = arg7
						local textButton21 = Instance.new("TextButton")
						textButton21:SetAttribute("KamuiSkinned", true)
						textButton21.Parent = frame13
						textButton21.Size = UDim2.new(0, v46, 0, 26)
						textButton21.Position = UDim2.new(1, v47, 0.5, -13)
						textButton21.BackgroundColor3 = v48
						textButton21.TextColor3 = v49
						textButton21.Text = v45
						textButton21.Font = Enum.Font.GothamMedium
						textButton21.TextSize = 12
						fn11(textButton21, 7)

						if v50 then
							local uiStroke4 = Instance.new("UIStroke")
							uiStroke4.Color = Color3.new(0.14117648, 0.14117648, 0.14901961)
							uiStroke4.Thickness = 1
							uiStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
							uiStroke4.Parent = textButton21
						end

						return 186554763, textButton21
					end

					local function fn37(parent, arg)
						parent.BackgroundTransparency = 1

						if arg then
							parent.Text = ""
							local imageLabel = Instance.new("ImageLabel")
							imageLabel.Name = "ChipIcon"
							imageLabel.Parent = parent
							imageLabel.BackgroundTransparency = 1
							imageLabel.BorderSizePixel = 0
							imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
							imageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
							imageLabel.Size = UDim2.new(0, 14, 0, 14)
							_G.KAMUI_SetImage(imageLabel, arg)
							imageLabel.ImageColor3 = parent.TextColor3
							imageLabel.Active = false
						end

						local mouseEnter = parent.MouseEnter
						local v45 = mouseEnter
						local connect = mouseEnter.Connect

						local function fn38()
							parent.BackgroundColor3 = tbl14.DarkRed
							TweenService:Create(parent, TweenInfo.new(0.12), { BackgroundTransparency = 0.7 }):Play()
						end

						connect(v45, fn38)
						local mouseLeave = parent.MouseLeave
						local v46 = mouseLeave
						local connect2 = mouseLeave.Connect

						local function fn39()
							TweenService:Create(parent, TweenInfo.new(0.12), { BackgroundTransparency = 1 }):Play()
						end

						connect2(v46, fn39)
					end

					local Rename, v45 = fn36("Rename", n59, n62, Color3.new(0.078431375, 0.078431375, 0.08627451), tbl14.MutedText, false)
					local Load, v46 = fn36("Load", 46, n63, tbl14.DarkRed, tbl14.Text, false)
					local Delete, v47 = fn36("Delete", n60, n61, Color3.new(0.078431375, 0.078431375, 0.08627451), tbl14.BrightRed, false)
					fn37(v45, match)
					fn37(v47, match2)
					local uiStroke4 = Instance.new("UIStroke")
					uiStroke4.Color = Color3.new(0.3529412, 0.07058824, 0.09411765)
					uiStroke4.Thickness = 1
					uiStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					uiStroke4.Parent = v46

					local function fn38()
						fn19(v44)
						v39 = v43
						textBox.Text = fn15()
					end

					textButton20.MouseButton1Click:Connect(fn38)
					v46.MouseButton1Click:Connect(fn38)
					local mouseButton1Click = v45.MouseButton1Click
					local v48 = mouseButton1Click
					local connect = mouseButton1Click.Connect

					local function fn39()
						textBox2.Text = v43
						textBox2.Visible = true
						textButton20.Visible = false

						task.defer(function()
							if textBox2.Parent then
								textBox2:CaptureFocus()
								return
							end
						end)
					end

					connect(v48, fn39)
					local focusLost = textBox2.FocusLost
					local v49 = focusLost
					local connect2 = focusLost.Connect

					local function fn40()
						local text = textBox2.Text
						textBox2.Visible = false
						textButton20.Visible = true
						local v50, v51 = fn35(v43, text)
						if v50 then
							kamuiMusicTab()
							return
						end

						if v51 ~= "taken" then
							return
						end
						textButton20.Text = "Name already used"
						textButton20.TextColor3 = Color3.new(1, 0.47058824, 0.47058824)

						task.delay(1.2, function()
							if textButton20.Parent then
								textButton20.Text = v43
								textButton20.TextColor3 = tbl14.Text
								return
							end
						end)
					end

					connect2(v49, fn40)

					v47.MouseButton1Click:Connect(function()
						tbl15[v43] = nil
						fn17()

						if v39 == v43 then
							v39 = nil
							textBox.Text = ""
						end

						kamuiMusicTab()
					end)
				end

				frame9.Visible = n58 > 0
				frame9.Size = UDim2.new(1, 0, 0, math.max(n58 * 38, 1))
			end

			state = 162
		elseif state == 161 then
			kamuiMusicTab = _G.KAMUI_SetImage
			kamuiMusicTab(tabIcon, "81689627498548")

			kamuiMusicTab = function()
				local function fn34(arg, arg2)
					local match, v42 = arg:match("^(.-)%s*(%d+)$")
					local match2, v43 = arg2:match("^(.-)%s*(%d+)$")

					if match then
						if match2 then
							if match:lower() == match2:lower() then
								return tonumber(v42) < tonumber(v43)
							end
						end
					end

					return arg:lower() < arg2:lower()
				end

				local function fn35(arg, arg2)
					local str3 = arg2:gsub("%c", ""):gsub("^%s+", ""):gsub("%s+$", "")

					if #str3 > 24 then
						str3 = str3:sub(1, 24)
					end
					if str3 == "" then
						return false, "empty"
					end

					if tbl15[arg] ~= nil then
						if str3 ~= arg then
							for k in pairs(tbl15) do
								if k ~= arg then
									if k:lower() ~= str3:lower() then
										continue
									end
									return false, "taken"
								end
							end

							tbl15[str3] = tbl15[arg]
							tbl15[arg] = nil

							if v39 == arg then
								v39 = str3
							end

							fn17()
							return true
						end

						return false, "same"
					end

					return false, "missing"
				end

				for _, child in pairs(frame9:GetChildren()) do
					if child:IsA("GuiObject") then
						child:Destroy()
					end
				end

				local tbl17 = {}

				for k in pairs(tbl15) do
					table.insert(tbl17, k)
				end

				table.sort(tbl17, fn34)
				local n58 = #tbl17
				local v42

				for i, v43 in ipairs(tbl17) do
					local v44 = tbl15[v43]
					local frame13 = Instance.new("Frame")
					frame13.Parent = frame9
					frame13.Size = UDim2.new(1, 0, 0, 38)
					frame13.BackgroundTransparency = 1
					frame13.BorderSizePixel = 0

					if i < n58 then
						local frame14 = Instance.new("Frame")
						frame14.Name = "Divider"
						frame14.Parent = frame13
						frame14.BackgroundColor3 = Color3.new(0.101960786, 0.101960786, 0.10980392)
						frame14.BorderSizePixel = 0
						frame14.Size = UDim2.new(1, -24, 0, 1)
						frame14.Position = UDim2.new(0, 12, 1, -1)
					end

					local match = tostring((_G.KAMUI_ProfileIcons or {}).Rename or ""):match("%d+")
					local match2 = tostring(v42.Delete or ""):match("%d+")
					local n59, n60

					if match then
						n59 = 26
					else
						n59 = 56
					end
					if match2 then
						n60 = 26
					else
						n60 = 48
					end

					local n61 = -(8 + n60)
					local n62 = n61 - 4 - n59
					local n63 = n62 - 6 - 46
					local textButton20 = Instance.new("TextButton")
					textButton20:SetAttribute("KamuiSkinned", true)
					textButton20.Parent = frame13
					textButton20.Size = UDim2.new(1, n63 - 8, 1, 0)
					textButton20.BackgroundTransparency = 1
					textButton20.TextColor3 = tbl14.Text
					textButton20.Text = v43
					textButton20.Font = Enum.Font.GothamMedium
					textButton20.TextSize = 12
					textButton20.TextXAlignment = Enum.TextXAlignment.Left
					textButton20.TextTruncate = Enum.TextTruncate.AtEnd
					local uiPadding = Instance.new("UIPadding")
					uiPadding.PaddingLeft = UDim.new(0, 12)
					uiPadding.Parent = textButton20
					local textBox2 = Instance.new("TextBox")
					textBox2:SetAttribute("KamuiSkinned", true)
					textBox2.Parent = frame13
					textBox2.Visible = false
					textBox2.Position = UDim2.new(0, 8, 0.5, -13)
					textBox2.Size = UDim2.new(1, n63 - 16, 0, 26)
					textBox2.BackgroundColor3 = Color3.new(0.078431375, 0.078431375, 0.08627451)
					textBox2.TextColor3 = tbl14.Text
					textBox2.Font = Enum.Font.GothamMedium
					textBox2.TextSize = 12
					textBox2.TextXAlignment = Enum.TextXAlignment.Left
					textBox2.ClearTextOnFocus = false
					textBox2.ClipsDescendants = true
					textBox2.PlaceholderText = "Profile name"
					textBox2.PlaceholderColor3 = tbl14.MutedText
					textBox2.Text = v43
					fn11(textBox2, 7)
					local uiPadding2 = Instance.new("UIPadding")
					uiPadding2.PaddingLeft = UDim.new(0, 8)
					uiPadding2.PaddingRight = UDim.new(0, 8)
					uiPadding2.Parent = textBox2
					local uiStroke3 = Instance.new("UIStroke")
					uiStroke3.Color = tbl14.Red
					uiStroke3.Thickness = 1
					uiStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					uiStroke3.Parent = textBox2

					local function fn36(arg, arg2, arg3, arg4, arg5, arg7)
						local v45 = arg
						local v46 = arg2
						local v47 = arg3
						local v48 = arg4
						local v49 = arg5
						local v50 = arg7
						local textButton21 = Instance.new("TextButton")
						textButton21:SetAttribute("KamuiSkinned", true)
						textButton21.Parent = frame13
						textButton21.Size = UDim2.new(0, v46, 0, 26)
						textButton21.Position = UDim2.new(1, v47, 0.5, -13)
						textButton21.BackgroundColor3 = v48
						textButton21.TextColor3 = v49
						textButton21.Text = v45
						textButton21.Font = Enum.Font.GothamMedium
						textButton21.TextSize = 12
						fn11(textButton21, 7)

						if v50 then
							local uiStroke4 = Instance.new("UIStroke")
							uiStroke4.Color = Color3.new(0.14117648, 0.14117648, 0.14901961)
							uiStroke4.Thickness = 1
							uiStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
							uiStroke4.Parent = textButton21
						end

						return 186554763, textButton21
					end

					local function fn37(parent, arg)
						parent.BackgroundTransparency = 1

						if arg then
							parent.Text = ""
							local imageLabel = Instance.new("ImageLabel")
							imageLabel.Name = "ChipIcon"
							imageLabel.Parent = parent
							imageLabel.BackgroundTransparency = 1
							imageLabel.BorderSizePixel = 0
							imageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
							imageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
							imageLabel.Size = UDim2.new(0, 14, 0, 14)
							_G.KAMUI_SetImage(imageLabel, arg)
							imageLabel.ImageColor3 = parent.TextColor3
							imageLabel.Active = false
						end

						local mouseEnter = parent.MouseEnter
						local v45 = mouseEnter
						local connect = mouseEnter.Connect

						local function fn38()
							parent.BackgroundColor3 = tbl14.DarkRed
							TweenService:Create(parent, TweenInfo.new(0.12), { BackgroundTransparency = 0.7 }):Play()
						end

						connect(v45, fn38)
						local mouseLeave = parent.MouseLeave
						local v46 = mouseLeave
						local connect2 = mouseLeave.Connect

						local function fn39()
							TweenService:Create(parent, TweenInfo.new(0.12), { BackgroundTransparency = 1 }):Play()
						end

						connect2(v46, fn39)
					end

					local Rename, v45 = fn36("Rename", n59, n62, Color3.new(0.078431375, 0.078431375, 0.08627451), tbl14.MutedText, false)
					local Load, v46 = fn36("Load", 46, n63, tbl14.DarkRed, tbl14.Text, false)
					local Delete, v47 = fn36("Delete", n60, n61, Color3.new(0.078431375, 0.078431375, 0.08627451), tbl14.BrightRed, false)
					fn37(v45, match)
					fn37(v47, match2)
					local uiStroke4 = Instance.new("UIStroke")
					uiStroke4.Color = Color3.new(0.3529412, 0.07058824, 0.09411765)
					uiStroke4.Thickness = 1
					uiStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
					uiStroke4.Parent = v46

					local function fn38()
						fn19(v44)
						v39 = v43
						textBox.Text = fn15()
					end

					textButton20.MouseButton1Click:Connect(fn38)
					v46.MouseButton1Click:Connect(fn38)
					local mouseButton1Click = v45.MouseButton1Click
					local v48 = mouseButton1Click
					local connect = mouseButton1Click.Connect

					local function fn39()
						textBox2.Text = v43
						textBox2.Visible = true
						textButton20.Visible = false

						task.defer(function()
							if textBox2.Parent then
								textBox2:CaptureFocus()
								return
							end
						end)
					end

					connect(v48, fn39)
					local focusLost = textBox2.FocusLost
					local v49 = focusLost
					local connect2 = focusLost.Connect

					local function fn40()
						local text = textBox2.Text
						textBox2.Visible = false
						textButton20.Visible = true
						local v50, v51 = fn35(v43, text)
						if v50 then
							kamuiMusicTab()
							return
						end

						if v51 ~= "taken" then
							return
						end
						textButton20.Text = "Name already used"
						textButton20.TextColor3 = Color3.new(1, 0.47058824, 0.47058824)

						task.delay(1.2, function()
							if textButton20.Parent then
								textButton20.Text = v43
								textButton20.TextColor3 = tbl14.Text
								return
							end
						end)
					end

					connect2(v49, fn40)

					v47.MouseButton1Click:Connect(function()
						tbl15[v43] = nil
						fn17()

						if v39 == v43 then
							v39 = nil
							textBox.Text = ""
						end

						kamuiMusicTab()
					end)
				end

				frame9.Visible = n58 > 0
				frame9.Size = UDim2.new(1, 0, 0, math.max(n58 * 38, 1))
			end

			state = 162
		elseif state == 162 then
			do
				do
					do
						local v43, connect

						do
							textButton17.MouseButton1Click:Connect(function()
								local v44 = fn15()
								textBox.Text = v44
								setclipboard(v44)
								textButton17.Text = "Code generated"

								task.delay(1.2, function()
									textButton17.Text = "Generate code"
								end)
							end)

							do
								local mouseButton1Click = textButton18.MouseButton1Click
								v43 = mouseButton1Click
								connect = mouseButton1Click.Connect
							end
						end

						local function fn34()
							local str3 = textBox.Text:gsub("^%s+", ""):gsub("%s+$", "")

							if str3 ~= "" then
								local v44 = fn16(str3)

								if v44 then
									local profileName = v44.ProfileName

									v44.ProfileName = nil
									local str4, n59, fn35, n60, fn36

									if type(profileName) ~= "string" then
										str4 = nil

										fn35 = function(arg2, arg3)
											for k, v45 in pairs(arg2) do
												if arg3[k] ~= v45 then
													return 352761853, false
												end
											end

											for k, v45 in pairs(arg3) do
												if arg2[k] ~= v45 then
													return 352761853, false
												end
											end

											return 352761853, true
										end

										fn36 = function(arg)
											local v45 = pairs

											for k in v45(tbl15) do
												if k:lower() ~= arg:lower() then
													continue
												end
												return true
											end

											return false
										end
									else
										str4 = profileName:gsub("%c", ""):gsub("^%s+", ""):gsub("%s+$", ""):sub(1, 24)

										if str4 == "" then
											str4 = nil
										end
										fn35 = function(arg2, arg3)
											for k, v45 in pairs(arg2) do
												if arg3[k] ~= v45 then
													return 352761853, false
												end
											end

											for k, v45 in pairs(arg3) do
												if arg2[k] ~= v45 then
													return 352761853, false
												end
											end

											return 352761853, true
										end

										fn36 = function(arg)
											for k in pairs(tbl15) do
												if k:lower() ~= arg:lower() then
													continue
												end
												return true
											end

											return false
										end
									end

									local str5, n62, fn37

									if str4 then
										str5 = nil

										for k, v45 in pairs(tbl15) do
											if k:lower() == str4:lower() then
												local v46, v47 = fn35(v45, v44)

												if v47 then
													str5 = k
													fn19(v44)
													v39 = str5
													kamuiMusicTab()
													textButton18.Text = "Profile loaded"

													fn37 = function()
														textButton18.Text = "Load code"
													end

													task.delay(1.2, fn37)
													return
												end

												str5 = nil
												continue
											end

											str5 = nil
										end

										if not str5 then
											local n63 = 1
											str5 = str4

											while fn36(str5) do
												n63 += 1
												str5 = str4 .. " " .. n63
											end
										end
									else
										str5 = "Profile 1"
										local n63 = 1

										while tbl15[str5] do
											n63 += 1
											str5 = "Profile " .. n63
										end
									end
									tbl15[str5] = v44
									fn17()

									fn19(v44)
									v39 = str5
									kamuiMusicTab()
									textButton18.Text = "Profile loaded"

									fn37 = function()
										textButton18.Text = "Load code"
									end

									task.delay(1.2, fn37)
									return
								end

								textButton18.Text = "Invalid code"

								local function fn35()
									textButton18.Text = "Load code"
								end

								task.delay(1.2, fn35)
								return
							end

							textBox.PlaceholderText = "Enter a profile code"
						end

						connect(v43, fn34)
					end

					fn18()
					kamuiMusicTab()

					do
						local function fn34(character)
							if fn32() then
								character:WaitForChild("Humanoid").AnimationPlayed:Connect(function(arg)
									if fn32() then
										local v43 = fn27(arg.Animation.AnimationId)

										if tbl13.CooldownActive then
											if tbl13.CooldownAnims[v43] then
												fn5(5)
											end
										end

										if not tbl13.TouchMode and tbl13.Enabled then
											if arg.Animation.AnimationId == tbl13.LethalAnim then
												fn8()
												return
											end
										end

										return
									end
								end)

								return
							end
						end

						local function fn35()
							local tbl17 = {}
							local connection4 = nil
							local connection5 = nil
							local flag11 = false

							local function fn36(arg)
								arg.tracking = false

								if arg.added then
									arg.added:Disconnect()
									arg.added = nil
								end

								if arg.removing then
									arg.removing:Disconnect()
									arg.removing = nil
								end

								table.clear(arg.parts)
							end

							local function fn37(arg)
								local v43 = tbl17[arg]

								if v43 then
									fn36(v43)
									tbl17[arg] = nil
									return
								end
							end

							local function fn38(child)
								if child:IsA("Model") then
									if not tbl17[child] then
										tbl17[child] = { parts = {}, tracking = false }
										return
									end
								end
							end

							local function fn39(arg, arg2)
								if arg2.tracking then
									return
								end
								arg2.tracking = true

								arg2.added = arg.DescendantAdded:Connect(function(descendant)
									if tbl17[arg] == arg2 then
										if arg2.tracking then
											if descendant:IsA("BasePart") then
												arg2.parts[descendant] = true
												return
											end
										end
									end
								end)

								arg2.removing = arg.DescendantRemoving:Connect(function(descendant)
									if descendant:IsA("BasePart") then
										task.defer(function()
											if tbl17[arg] == arg2 then
												if arg2.tracking then
													local parts = arg2.parts
													local v43 = descendant
													local flag12

													if descendant:IsDescendantOf(arg) then
														flag12 = true
													else
														flag12 = nil
													end

													parts[v43] = flag12
													return
												end
											end
										end)

										return
									end
								end)

								for _, descendant in ipairs(arg:GetDescendants()) do
									if descendant:IsA("BasePart") then
										arg2.parts[descendant] = true
									end
								end
							end

							local function fn40()
								flag11 = true
								connection4 = Workspace.ChildAdded:Connect(fn38)

								local function fn41(child)
									if child.Parent ~= Workspace then
										fn37(child)
										return
									end
								end

								connection5 = Workspace.ChildRemoved:Connect(fn41)

								for _, child in ipairs(Workspace:GetChildren()) do
									fn38(child)
								end
							end

							local function fn41()
								if flag11 then
									flag11 = false

									if connection4 then
										connection4:Disconnect()
										connection4 = nil
									end

									if connection5 then
										connection5:Disconnect()
										connection5 = nil
									end

									for k in pairs(tbl17) do
										fn37(k)
									end

									return
								end
							end

							local connection6 = nil

							local function fn42()
								if fn32() then
									if tbl13.NoClipEnabled then
										if flag3 then
											if localPlayer.Character then
												if not flag11 then
													fn40()
												end

												local now2 = os.clock()
												local character = localPlayer.Character
												local v43, v44, v45 = pairs(tbl17)
												q_1 = 2
												t_1 = geniter({}, v43, v44, v45)

												for k, v46 in v43, v44, v45 do
													local exitTo = nil

													while true do
														if k.Parent ~= Workspace then
															exitTo = 1
														else
															if not v46.nextClass or now2 >= v46.nextClass then
																v46.nextClass = now2 + 0.5
																v46.isChar = k:FindFirstChildOfClass("Humanoid") ~= nil
															end

															if k ~= character and v46.isChar then
																fn39(k, v46)

																for k2 in pairs(v46.parts) do
																	if k2.CanCollide then
																		k2.CanCollide = false
																	end
																end

																local v47 = table.pack(t_1())

																if v47[1] then
																	k = v47[2]
																	v46 = v47[3]
																	continue
																end
															else
																exitTo = 2
																break
															end
														end
														break
													end

													if exitTo == 1 then
														fn37(k)
														continue
													elseif exitTo == 2 then
														if v46.tracking then
															fn36(v46)
														end

														continue
													end

													break
												end

												return
											end

											fn41()
											return
										end

										fn41()
										return
									end

									fn41()
									return
								end

								fn41()
								connection6:Disconnect()
							end

							connection6 = v26.Stepped:Connect(fn42)
						end

						fn35()

						if localPlayer.Character then
							fn34(localPlayer.Character)
						end

						localPlayer.CharacterAdded:Connect(fn34)
					end
				end

				do
					do
						localPlayer.CharacterAdded:Connect(function()
							if fn32() then
								flag3 = false
								flag2 = false
								fn6()

								if _G.KAMUI_RestoreTouchInput then
									_G.KAMUI_RestoreTouchInput()
									task.delay(0.4, _G.KAMUI_RestoreTouchInput)
									task.delay(1.5, _G.KAMUI_RestoreTouchInput)
								end

								local focusedTextBox = UserInputService:GetFocusedTextBox()

								if focusedTextBox then
									local screenGui3 = focusedTextBox:FindFirstAncestorWhichIsA("ScreenGui")

									if screenGui3 then
										local flag11 = screenGui3 == screenGui

										if flag11 then
										elseif not screenGui3.Name:find("^KAMUI_") then
											return
										end

										local function fn34()
											focusedTextBox:ReleaseFocus()
										end

										pcall(fn34)
										return
									end
								end

								return
							end
						end)

						fn14("Home")

						_G.KAMUI_SkinInit = function()
							local CoreGui = game:GetService("CoreGui")
							local color2 = Color3.new(0.18039216, 0.18039216, 0.1882353)
							local color3 = Color3.new(0.05882353, 0.05882353, 0.0627451)

							local function fn34(arg)
								local name = arg.Name
								local flag11 = name == "RestoreButton"

								if not flag11 then
									flag11 = name == "RestoreImage"

									if not flag11 then
										flag11 = name == "MobileTrigger"

										if not flag11 then
											flag11 = name == "Knob"

											if not flag11 then
												flag11 = name == "TabButton"

												if not flag11 then
													flag11 = name == "RowSwitch"
													if not flag11 then
														return name == "RowKnob"
													end
												end
											end
										end
									end
								end

								return flag11
							end

							local function fn35(parent, cornerRadius)
								local uiCorner = parent:FindFirstChildOfClass("UICorner")

								if not uiCorner then
									uiCorner = Instance.new("UICorner")
									uiCorner.Parent = parent
								end

								uiCorner.CornerRadius = cornerRadius
							end

							local function fn36(parent, transparency)
								if parent:FindFirstChildOfClass("UIStroke") then
									return
								end
								local uiStroke3 = Instance.new("UIStroke")
								uiStroke3.Name = "SkinStroke"
								uiStroke3.Color = color2
								uiStroke3.Thickness = 1
								uiStroke3.Transparency = transparency or 0
								uiStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
								uiStroke3.Parent = parent
							end

							local function fn37(arg)
								local parent = arg.Parent
								local size = arg.Size
								local flag11 = parent ~= nil

								if flag11 then
									flag11 = parent:IsA("ScrollingFrame")

									if flag11 then
										flag11 = parent.Parent == frame

										if flag11 then
											flag11 = size.X.Scale >= 0.95

											if flag11 then
												flag11 = size.Y.Scale == 0

												if flag11 then
													flag11 = size.Y.Offset >= 26
													if flag11 then
														return size.Y.Offset <= 44
													end
												end
											end
										end
									end
								end

								return flag11
							end

							local function fn38(arg)
								local v43 = arg
								v43.BackgroundColor3 = color3
								v43.BackgroundTransparency = 0
								v43.TextTransparency = 1
								fn35(v43, UDim.new(0, 8))
								fn36(v43, 0)

								for _, child in ipairs(v43:GetChildren()) do
									if child:IsA("Frame") then
										if child.Size.X.Scale == 0 then
											if child.Size.Y.Scale == 0 then
												if child.Size.X.Offset <= 12 then
													if child.Size.Y.Offset <= 12 then
														child.Visible = false
													end
												end
											end
										end
									end
								end

								local textLabel9 = Instance.new("TextLabel")
								textLabel9.Name = "RowLabel"
								textLabel9.Parent = v43
								textLabel9.BackgroundTransparency = 1
								textLabel9.Size = UDim2.new(1, -90, 1, 0)
								textLabel9.Position = UDim2.new(0, 12, 0, 0)

								textLabel9.Font = Enum.Font.GothamMedium
								textLabel9.TextSize = 12
								textLabel9.TextXAlignment = Enum.TextXAlignment.Left
								textLabel9.TextColor3 = tbl14.Text
								local textLabel10 = Instance.new("TextLabel")
								textLabel10.Name = "RowValue"
								textLabel10.Parent = v43
								textLabel10.BackgroundTransparency = 1
								textLabel10.Size = UDim2.new(0, 80, 1, 0)
								textLabel10.Position = UDim2.new(1, -92, 0, 0)
								textLabel10.Font = Enum.Font.Gotham
								textLabel10.TextSize = 11
								textLabel10.TextXAlignment = Enum.TextXAlignment.Right
								textLabel10.TextColor3 = tbl14.MutedText
								local frame13 = Instance.new("Frame")
								frame13.Name = "RowSwitch"
								frame13.Parent = v43
								frame13.BorderSizePixel = 0
								frame13.Size = UDim2.new(0, 36, 0, 20)
								frame13.Position = UDim2.new(1, -48, 0.5, -10)
								local uiCorner = Instance.new("UICorner")
								uiCorner.CornerRadius = UDim.new(1, 0)
								uiCorner.Parent = frame13
								local frame14 = Instance.new("Frame")
								frame14.Name = "RowKnob"
								frame14.Parent = frame13
								frame14.BorderSizePixel = 0
								frame14.Size = UDim2.new(0, 14, 0, 14)
								local uiCorner2 = Instance.new("UICorner")
								uiCorner2.CornerRadius = UDim.new(1, 0)
								uiCorner2.Parent = frame14

								local function fn39()
									local str3 = tostring(v43.Text):gsub("^%s+", ""):gsub("%s+$", "")
									local match, v44 = str3:match("^(.-):%s*(.+)$")

									if match then
										str3 = match
									else
										v44 = nil
									end

									local v45 = ({
										["Mode Switch"] = "Mode",
										["Cam Smooth"] = "Cam smooth",
										["Floater Mode"] = "Floater mode",
										["Touch Mode"] = "Touch mode",
										["Cooldown System"] = "Cooldown system",
									})[str3]

									local v46 = textLabel9

									v46.Text = v45 or str3
									local str4

									if v44 then
										str4 = v44:upper() or nil
									else
										str4 = nil
									end

									if str4 ~= "ON" then
										if str4 ~= "OFF" then
											frame13.Visible = false
											textLabel10.Visible = v44 ~= nil and not v43:GetAttribute("KamuiSegmented")
											local v47 = textLabel10

											v47.Text = v44 or ""
											textLabel9.TextColor3 = tbl14.Text
											return
										end
									end

									local flag11 = str4 == "ON"
									frame13.Visible = true
									textLabel10.Visible = false
									local v47 = frame13
									local v48, udim2

									if flag11 then
										local brightRed = tbl14.BrightRed

										if brightRed then
											v47.BackgroundColor3 = brightRed
										else
											v47.BackgroundColor3 = Color3.new(0.16470589, 0.16470589, 0.1764706)
										end
										v48 = frame14
										udim2 = UDim2.new(1, -17, 0.5, -7)
									else
										v47.BackgroundColor3 = Color3.new(0.16470589, 0.16470589, 0.1764706)
										v48 = frame14
										udim2 = UDim2.new(0, 3, 0.5, -7)
									end

									v48.Position = udim2
									local v49 = frame14
									local color4

									if flag11 then
										color4 = Color3.new(1, 1, 1)
									else
										color4 = Color3.new(0.7411765, 0.72156864, 0.72156864)
									end

									v49.BackgroundColor3 = color4
									textLabel9.TextColor3 = tbl14.Text
								end

								fn39()
								v43:GetPropertyChangedSignal("Text"):Connect(fn39)
							end

							local function fn39(arg)
								local v43 = arg

								if v43 then
									if v43.Parent then
										if not (fn34(v43) or v43:GetAttribute("KamuiSkinned")) then
											if v43:IsA("TextButton") then
												if v43.BackgroundTransparency >= 1 then
													return
												end
												v43:SetAttribute("KamuiSkinned", true)

												if fn37(v43) then
													fn38(v43)
													return
												end
												local y = v43.Size.Y

												if y.Scale == 0 then
													if y.Offset > 0 then
														if y.Offset <= 44 then
															fn35(v43, UDim.new(0.5, 0))
														end
													end
												end

												if v43.Text ~= "" then
													fn36(v43, 0.2)
													return
												end
												return
											end

											if v43:IsA("TextBox") then
												v43:SetAttribute("KamuiSkinned", true)
												fn35(v43, UDim.new(0, 8))
												fn36(v43, 0)
												return
											end

											if v43:IsA("Frame") then
												local uiCorner = v43:FindFirstChildOfClass("UICorner")
												local y = v43.Size.Y

												if uiCorner then
													if v43.BackgroundTransparency < 1 then
														if y.Scale == 0 then
															if y.Offset >= 40 then
																if y.Offset <= 90 then
																	if uiCorner.CornerRadius.Offset < 50 then
																		v43:SetAttribute("KamuiSkinned", true)
																		uiCorner.CornerRadius = UDim.new(0, 10)
																		fn36(v43, 0)
																	end
																end
															end
														end
													end

													return
												end
											end

											return
										end
									end

									return
								end
							end

							local function fn40(arg)
								if arg then
									if arg:IsA("ScreenGui") then
										local name = arg.Name
										if not name:find("_Restore$") then
											if name ~= "WOOjIEUI" then
												if not name:find("^KAMUI_") then
													return
												end
											end

											if not arg:GetAttribute("KamuiSkinHooked") then
												arg:SetAttribute("KamuiSkinHooked", true)

												for _, descendant in ipairs(arg:GetDescendants()) do
													fn39(descendant)
												end

												arg.DescendantAdded:Connect(function(descendant)
													task.defer(fn39, descendant)
												end)

												return
											end
										end
									end

									return
								end
							end

							fn40(screenGui)

							for _, child in ipairs(CoreGui:GetChildren()) do
								fn40(child)
							end

							CoreGui.ChildAdded:Connect(function(child)
								if fn32() then
									task.defer(fn40, child)
									return
								end
							end)
						end

						_G.KAMUI_SkinInit()

						_G.KAMUI_DragInit = function()
							local flag11 = false
							local v43 = nil
							local v44 = nil

							local function fn34(arg)
								if _G.KAMUI_SliderHeld then
									return true
								end
								local ok, result = pcall(function()
									return Players.LocalPlayer.PlayerGui:GetGuiObjectsAtPosition(arg.X, arg.Y)
								end)

								if ok then
									for _, v45 in ipairs(result) do
										if v45 ~= frame10 then
											if v45:IsDescendantOf(frame10) then
												if v45:GetAttribute("KamuiNoDrag") or v45:IsA("TextButton") or v45:IsA("TextBox") or v45:IsA("ImageButton") then
													return true
												end
											end
										end
									end

									return false
								end

								return false
							end

							frame10.InputBegan:Connect(function(input)
								if fn32() then
									if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
										if input.UserInputType ~= Enum.UserInputType.Touch then
											return
										end
									end

									if not fn34(input.Position) then
										local position = input.Position
										local position2 = frame10.Position

										task.defer(function()
											if _G.KAMUI_SliderHeld then
												return
											end

											if input.UserInputState ~= Enum.UserInputState.End then
												flag11 = true
												v43 = position
												v44 = position2
												return
											end
										end)

										input.Changed:Connect(function()
											if input.UserInputState ~= Enum.UserInputState.End then
												return
											end
											flag11 = false
										end)
									end

									return
								end
							end)

							UserInputService.InputChanged:Connect(function(input)
								if flag11 then
									if fn32() then
										if _G.KAMUI_SliderHeld then
											flag11 = false
											return
										end

										if input.UserInputType ~= Enum.UserInputType.MouseMovement then
											if input.UserInputType ~= Enum.UserInputType.Touch then
												return
											end
										end

										local n55 = input.Position - v43
										frame10.Position = UDim2.new(v44.X.Scale, v44.X.Offset + n55.X, v44.Y.Scale, v44.Y.Offset + n55.Y)
										return
									end

									return
								end
							end)

							UserInputService.InputEnded:Connect(function(input)
								if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
									if input.UserInputType == Enum.UserInputType.Touch then
										flag11 = false
									end
									return
								end

								flag11 = false
							end)
						end

						_G.KAMUI_DragInit()
						print("KAMUI Client loaded!")
						print("Others section loaded!")
						print("Others camera modification: NONE")
						_G.KAMUI_BackdashCancelUI = _G.KAMUI_BackdashCancelUI or {}
						BDU = _G.KAMUI_BackdashCancelUI
						BDU.Panel = Instance.new("Frame")
						BDU.Panel.Name = "BackdashCancelPanel"
						BDU.Panel.Parent = scrollingFrame6
						BDU.Panel.Size = UDim2.new(1, -10, 0, 58)
						BDU.Panel.Position = UDim2.new(0, 5, 0, 275)
						BDU.Panel.BackgroundColor3 = Color3.new(0.050980393, 0.050980393, 0.05490196)
						BDU.Panel.BorderSizePixel = 0
						BDU.Panel.BackgroundTransparency = 0.05
						fn11(BDU.Panel, 8)
						BDU.Title = Instance.new("TextLabel")
						BDU.Title.Parent = BDU.Panel
						BDU.Title.Size = UDim2.new(1, -105, 1, 0)
						BDU.Title.Position = UDim2.new(0, 14, 0, 0)
						BDU.Title.BackgroundTransparency = 1
						BDU.Title.Font = Enum.Font.GothamBold
						BDU.Title.Text = "Backdash Cancel"
						BDU.Title.TextSize = 11
						BDU.Title.TextColor3 = tbl14.Text
						BDU.Title.TextXAlignment = Enum.TextXAlignment.Left
						BDU.Button = Instance.new("TextButton")
						BDU.Button.Parent = BDU.Panel
						BDU.Button.Size = UDim2.new(0, 78, 0, 28)
						BDU.Button.Position = UDim2.new(1, -88, 0.5, -14)
						BDU.Button.BackgroundColor3 = Color3.new(0.08627451, 0.08627451, 0.09411765)
						BDU.Button.BorderSizePixel = 0
						BDU.Button.Text = "OPEN"
						BDU.Button.Font = Enum.Font.GothamBold
						BDU.Button.TextSize = 10
						BDU.Button.TextColor3 = tbl14.Text
						BDU.Button.AutoButtonColor = false
						fn11(BDU.Button, 7)

						BDU.Button.MouseButton1Click:Connect(function()
							local ok, result = pcall(function()
								local Backdash, v43 = _G.KAMUI_LoadModule("Backdash")

								if not Backdash then
									error(v43 or "Backdash Cancel failed to load")
								end

								task.spawn(Backdash)
							end)

							if ok then
								return
							end
							warn("[KAMUI] Backdash Cancel failed:", result)
						end)

						do
							local v43, kamuiTrueTwistedUI

							if scrollingFrame6:IsA("ScrollingFrame") then
								scrollingFrame6.CanvasSize = UDim2.new(0, 0, 0, math.max(scrollingFrame6.CanvasSize.Y.Offset, 345))
							end
							v43 = _G
							kamuiTrueTwistedUI = _G.KAMUI_TrueTwistedUI or {}

							v43.KAMUI_TrueTwistedUI = kamuiTrueTwistedUI
						end
					end

					do
						local function fn34()
							local kamuiTrueTwistedUI = _G.KAMUI_TrueTwistedUI
							kamuiTrueTwistedUI.Panel = Instance.new("Frame")
							kamuiTrueTwistedUI.Panel.Name = "TrueTwistedPanel"
							kamuiTrueTwistedUI.Panel.Parent = scrollingFrame6
							kamuiTrueTwistedUI.Panel.Size = UDim2.new(1, -10, 0, 58)
							kamuiTrueTwistedUI.Panel.Position = UDim2.new(0, 5, 0, 340)
							kamuiTrueTwistedUI.Panel.BackgroundColor3 = Color3.new(0.050980393, 0.050980393, 0.05490196)
							kamuiTrueTwistedUI.Panel.BorderSizePixel = 0
							kamuiTrueTwistedUI.Panel.BackgroundTransparency = 0.05
							fn11(kamuiTrueTwistedUI.Panel, 8)
							kamuiTrueTwistedUI.Title = Instance.new("TextLabel")
							kamuiTrueTwistedUI.Title.Parent = kamuiTrueTwistedUI.Panel
							kamuiTrueTwistedUI.Title.Size = UDim2.new(1, -105, 1, 0)
							kamuiTrueTwistedUI.Title.Position = UDim2.new(0, 14, 0, 0)
							kamuiTrueTwistedUI.Title.BackgroundTransparency = 1
							kamuiTrueTwistedUI.Title.Font = Enum.Font.GothamBold
							kamuiTrueTwistedUI.Title.Text = "True Twisted"
							kamuiTrueTwistedUI.Title.TextSize = 11
							kamuiTrueTwistedUI.Title.TextColor3 = tbl14.Text
							kamuiTrueTwistedUI.Title.TextXAlignment = Enum.TextXAlignment.Left
							kamuiTrueTwistedUI.Button = Instance.new("TextButton")
							kamuiTrueTwistedUI.Button.Parent = kamuiTrueTwistedUI.Panel
							kamuiTrueTwistedUI.Button.Size = UDim2.new(0, 78, 0, 28)
							kamuiTrueTwistedUI.Button.Position = UDim2.new(1, -88, 0.5, -14)
							kamuiTrueTwistedUI.Button.BackgroundColor3 = Color3.new(0.08627451, 0.08627451, 0.09411765)
							kamuiTrueTwistedUI.Button.BorderSizePixel = 0
							kamuiTrueTwistedUI.Button.Text = "OPEN"
							kamuiTrueTwistedUI.Button.Font = Enum.Font.GothamBold
							kamuiTrueTwistedUI.Button.TextSize = 10
							kamuiTrueTwistedUI.Button.TextColor3 = tbl14.Text
							kamuiTrueTwistedUI.Button.AutoButtonColor = false
							fn11(kamuiTrueTwistedUI.Button, 7)
							local mouseButton1Click = kamuiTrueTwistedUI.Button.MouseButton1Click
							local v43 = mouseButton1Click
							local connect = mouseButton1Click.Connect

							local function fn35()
								local function fn36()
									local TrueTwisted, v44 = _G.KAMUI_LoadModule("TrueTwisted")

									if not TrueTwisted then
										error(v44 or "True Twisted failed to load")
									end

									task.spawn(TrueTwisted)
								end

								local ok, result = pcall(fn36)
								if ok then
									return
								end
								warn("[KAMUI] True Twisted failed:", result)
							end

							connect(v43, fn35)
						end

						fn34()
					end
				end

				do
					local v44, n55, kamuiBuildHome

					if scrollingFrame6:IsA("ScrollingFrame") then
						scrollingFrame6.CanvasSize = UDim2.new(0, 0, 0, math.max(scrollingFrame6.CanvasSize.Y.Offset, 410))
					end
					_G.KAMUI_UIKit = function()
						local color2 = Color3.new(0.050980393, 0.050980393, 0.05490196)
						local color3 = Color3.new(0.078431375, 0.078431375, 0.08627451)
						local color4 = Color3.new(0.14117648, 0.14117648, 0.14901961)
						local color5 = Color3.new(0.101960786, 0.101960786, 0.10980392)
						local color6 = Color3.new(0.4117647, 0.4117647, 0.42352942)
						local color7 = Color3.new(0.16470589, 0.16470589, 0.1764706)
						local color8 = Color3.new(0.7411765, 0.72156864, 0.72156864)
						local color9 = Color3.new(1, 1, 1)
						local tbl17 = { PANEL = color2, CHIP = color3, LINE = color4, DIV = color5, HEAD = color6, ROW = 38, ROW_SUB = 44 }
						local obj = setmetatable({}, { __mode = "k" })

						local function make(arg, arg2, parent)
							local instance = Instance.new(arg)

							for k, v45 in pairs(arg2) do
								instance[k] = v45
							end

							instance.Parent = parent
							return instance
						end

						tbl17.make = make

						tbl17.corner = function(parent, arg)
							local uiCorner = parent:FindFirstChildOfClass("UICorner")

							if not uiCorner then
								uiCorner = Instance.new("UICorner")
								uiCorner.Parent = parent
							end

							uiCorner.CornerRadius = UDim.new(0, arg)
							return uiCorner
						end

						tbl17.stroke = function(parent, color10)
							local uiStroke3 = parent:FindFirstChildOfClass("UIStroke")

							if not uiStroke3 then
								uiStroke3 = Instance.new("UIStroke")
								uiStroke3.Parent = parent
							end

							uiStroke3.Color = color10
							uiStroke3.Thickness = 1
							uiStroke3.Transparency = 0
							uiStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
							uiStroke3.Enabled = true
							return uiStroke3
						end

						tbl17.compactKeybind = function(arg, parent)
							local function fn34(arg3, arg4, parent2)
								local v45 = tbl17.make(arg3, arg4, nil)
								v45:SetAttribute("KamuiSkinned", true)
								v45.Parent = parent2
								return 305902170, v45
							end

							local frame13, v45 = fn34("Frame", {
								Name = "KeybindControl",
								BackgroundColor3 = color3,
								BorderSizePixel = 0,
								AnchorPoint = Vector2.new(1, 0.5),
								Position = UDim2.new(1, -12, 0.5, 0),
								Size = UDim2.new(0, 124, 0, 26),
								ClipsDescendants = true,
							}, arg)

							tbl17.corner(v45, 6)
							local v46 = tbl17.stroke(v45, Color3.new(0.14117648, 0.14117648, 0.14901961))

							local frame14 = fn34("Frame", {
								Name = "UnbindTint",
								BackgroundColor3 = tbl14.Red,
								BackgroundTransparency = 0.91,
								BorderSizePixel = 0,
								Position = UDim2.new(0, 52, 0, 0),
								Size = UDim2.new(1, -52, 1, 0),
							}, v45)

							local frame15 = fn34("Frame", {
								Name = "Divider",
								BackgroundColor3 = color4,
								BorderSizePixel = 0,
								Position = UDim2.new(0, 52, 0, 0),
								Size = UDim2.new(0, 1, 1, 0),
							}, v45)

							parent.Parent = v45
							parent.AnchorPoint = Vector2.new(0, 0)
							parent.Position = UDim2.new(0, 0, 0, 0)
							parent.Size = UDim2.new(0, 52, 1, 0)
							parent.BackgroundTransparency = 1
							parent.TextScaled = true
							parent.TextTruncate = Enum.TextTruncate.AtEnd
							local uiTextSizeConstraint = Instance.new("UITextSizeConstraint")
							uiTextSizeConstraint.MinTextSize = 8
							uiTextSizeConstraint.MaxTextSize = 12
							uiTextSizeConstraint.Parent = parent

							local textButton20, v47 = fn34("TextButton", {
								Name = "Unbind",
								Text = "",
								AutoButtonColor = false,
								BackgroundTransparency = 1,
								BorderSizePixel = 0,
								Position = UDim2.new(0, 53, 0, 0),
								Size = UDim2.new(1, -53, 1, 0),
							}, v45)

							local v48 = v47

							fn34("TextLabel", {
								Name = "ClearIcon",
								BackgroundTransparency = 1,
								BorderSizePixel = 0,
								Position = UDim2.new(0, 7, 0, 0),
								Size = UDim2.new(0, 13, 1, 0),
								Font = Enum.Font.GothamMedium,
								TextSize = 14,
								TextColor3 = tbl14.BrightRed,
								Text = "×",
							}, v48)

							fn34("TextLabel", {
								Name = "Label",
								BackgroundTransparency = 1,
								BorderSizePixel = 0,
								Position = UDim2.new(0, 21, 0, 0),
								Size = UDim2.new(1, -25, 1, 0),
								Font = Enum.Font.GothamMedium,
								TextSize = 10,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = "Unbind",
							}, v48)

							local flag11 = arg.Name == "BlinkKeyRow"

							if flag11 then
								v45.Position = UDim2.new(1, -12, 0, 17)
							else
								flag11 = arg.Name == "FakeLagKeyRow"

								if flag11 then
									v45.Position = UDim2.new(1, -12, 0, 17)
								else
									flag11 = arg.Name == "FlyKeyRow"

									if flag11 then
										v45.Position = UDim2.new(1, -12, 0, 17)
									end
								end
							end

							for _, v49 in ipairs({ "RowLabel", "RowSub" }) do
								local v50 = arg:FindFirstChild(v49)

								if v50 then
									if v50:IsA("TextLabel") then
										if flag11 then
											if v49 == "RowSub" then
												v50.Position = UDim2.new(0, 12, 0, 34)
												v50.Size = UDim2.new(1, -24, 0, 16)
											else
												v50.Position = UDim2.new(0, 12, 0, 7)
												v50.Size = UDim2.new(1, -148, v50.Size.Y.Scale, v50.Size.Y.Offset)
											end
										else
											v50.Size = UDim2.new(1, -148, v50.Size.Y.Scale, v50.Size.Y.Offset)
											v50.TextTruncate = Enum.TextTruncate.AtEnd
											continue
										end

										v50.TextTruncate = Enum.TextTruncate.AtEnd
									end
								end
							end

							return v48, v46
						end

						local function nextOrder(arg)
							obj[arg] = (obj[arg] or 0) + 1
							return obj[arg]
						end

						tbl17.nextOrder = nextOrder

						tbl17.setupPage = function(arg)
							local v45 = arg
							v45.CanvasSize = UDim2.new(0, 0, 0, 0)

							v45.AutomaticCanvasSize = Enum.AutomaticSize.Y
							v45.ScrollingDirection = Enum.ScrollingDirection.Y
							v45.ScrollBarThickness = 2
							v45.ScrollBarImageColor3 = tbl14.Red
							local uiListLayout = v45:FindFirstChildOfClass("UIListLayout")

							if not uiListLayout then
								uiListLayout = Instance.new("UIListLayout")
								uiListLayout.Parent = v45
							end

							uiListLayout.FillDirection = Enum.FillDirection.Vertical
							uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
							uiListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Left
							uiListLayout.Padding = UDim.new(0, 0)
							local uiPadding = v45:FindFirstChildOfClass("UIPadding")

							if not uiPadding then
								uiPadding = Instance.new("UIPadding")
								uiPadding.Parent = v45
							end

							uiPadding.PaddingTop = UDim.new(0, 2)
							uiPadding.PaddingLeft = UDim.new(0, 4)
							uiPadding.PaddingRight = UDim.new(0, 6)
							uiPadding.PaddingBottom = UDim.new(0, 10)
							return uiListLayout
						end

						tbl17.heading = function(arg, arg2)
							local v45 = arg
							local v46 = arg2
							local v47 = tbl17.nextOrder(v45)
							local make2 = tbl17.make
							local tbl18 = { Name = "SectionHeading", BackgroundTransparency = 1 }
							local udim2 = UDim2.new
							local n59

							if v47 ~= 1 then
								n59 = 30
							else
								n59 = 22
							end

							tbl18.Size = udim2(1, 0, 0, n59)
							tbl18.Font = Enum.Font.GothamMedium
							tbl18.TextSize = 11
							tbl18.TextColor3 = color6
							tbl18.Text = string.upper(v46)
							tbl18.TextXAlignment = Enum.TextXAlignment.Left
							tbl18.TextYAlignment = Enum.TextYAlignment.Bottom
							tbl18.LayoutOrder = v47
							local TextLabel = make2("TextLabel", tbl18, v45)
							tbl17.make("UIPadding", { PaddingLeft = UDim.new(0, 4), PaddingBottom = UDim.new(0, 6) }, TextLabel)
							return TextLabel
						end

						tbl17.card = function(arg, arg2)
							local v45 = arg
							local v46 = arg2
							local v47

							if v46 then
								v47 = tbl17.heading(v45, v46) or nil
							else
								v47 = nil
							end

							local Frame = tbl17.make("Frame", {
								Name = "Card",
								BackgroundColor3 = color2,
								BorderSizePixel = 0,
								Size = UDim2.new(1, 0, 0, 0),
								AutomaticSize = Enum.AutomaticSize.Y,
								LayoutOrder = tbl17.nextOrder(v45),
							}, v45)

							tbl17.corner(Frame, 10)
							tbl17.stroke(Frame, Color3.new(0.14117648, 0.14117648, 0.14901961))
							tbl17.make("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder, Padding = UDim.new(0, 0) }, Frame)

							local function fn34()
								local tbl18 = {}

								for _, child in ipairs(Frame:GetChildren()) do
									if child:IsA("GuiObject") then
										local divider = child:FindFirstChild("Divider")

										if divider then
											divider.Visible = false
										end

										if child.Visible then
											table.insert(tbl18, child)
										end
									end
								end

								table.sort(tbl18, function(arg3, arg4)
									return arg3.LayoutOrder < arg4.LayoutOrder
								end)

								for i, v48 in ipairs(tbl18) do
									local divider = v48:FindFirstChild("Divider")

									if divider then
										divider.Visible = i < #tbl18
									end
								end

								Frame.Visible = #tbl18 > 0
								if v47 then
									v47.Visible = #tbl18 > 0
									return
								end
							end

							local childAdded = Frame.ChildAdded

							local v48 = childAdded
							local connect = childAdded.Connect

							local function fn35(arg3)
								if arg3:IsA("GuiObject") then
									arg3:GetPropertyChangedSignal("Visible"):Connect(fn34)
									task.defer(fn34)
									return
								end
							end

							connect(v48, fn35)
							local childRemoved = Frame.ChildRemoved
							local v49 = childRemoved
							local connect2 = childRemoved.Connect

							local function fn36()
								task.defer(fn34)
							end

							connect2(v49, fn36)
							return Frame
						end

						local function flatten(arg)
							arg.BackgroundTransparency = 1
							local uiCorner = arg:FindFirstChildOfClass("UICorner")

							if uiCorner then
								uiCorner.CornerRadius = UDim.new(0, 0)
							end

							local uiStroke3 = arg:FindFirstChildOfClass("UIStroke")
							if uiStroke3 then
								uiStroke3.Enabled = false
								return
							end
						end

						tbl17.flatten = flatten

						local function addRow(parent, arg, arg2)
							arg.Parent = parent
							arg.LayoutOrder = tbl17.nextOrder(parent)
							arg.Size = UDim2.new(1, 0, 0, arg2 or tbl17.ROW)
							arg.BackgroundTransparency = 1
							if not arg:FindFirstChild("Divider") then
								tbl17.make("Frame", {
									Name = "Divider",
									BackgroundColor3 = color5,
									BorderSizePixel = 0,
									Size = UDim2.new(1, -24, 0, 1),
									Position = UDim2.new(0, 12, 1, -1),
								}, arg)
							end

							return arg
						end

						tbl17.addRow = addRow

						tbl17.pinToggle = function(arg, arg2, arg3)
							local v45 = arg
							local v46 = arg2
							local v47 = arg3

							local TextButton = tbl17.make("TextButton", {
								Name = "PinModeRow",
								ZIndex = 3,
								BackgroundTransparency = 1,
								BorderSizePixel = 0,
								AutoButtonColor = false,
								Text = "",
							}, nil)

							tbl17.addRow(v45, TextButton, tbl17.ROW)
							local divider = TextButton:FindFirstChild("Divider")

							if divider then
								divider.ZIndex = 4
							end

							local make2 = tbl17.make

							make2("TextLabel", {
								Name = "RowLabel",
								ZIndex = 4,
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 0),
								Size = UDim2.new(1, -80, 1, 0),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = v47 or "Pin mode",
							}, TextButton)

							local Frame = tbl17.make("Frame", {
								Name = "Track",
								ZIndex = 4,
								BorderSizePixel = 0,
								AnchorPoint = Vector2.new(1, 0.5),
								Position = UDim2.new(1, -12, 0.5, 0),
								Size = UDim2.new(0, 36, 0, 20),
							}, TextButton)

							tbl17.corner(Frame, 10)
							local Frame2 = tbl17.make("Frame", { Name = "Knob", ZIndex = 5, BorderSizePixel = 0, Size = UDim2.new(0, 14, 0, 14) }, Frame)
							tbl17.corner(Frame2, 7)

							local function fn34()
								local flag11 = v46:GetAttribute("KamuiPinned") == true
								local v48 = Frame
								local red

								if flag11 then
									red = tbl14.Red or Color3.new(0.15686275, 0.15686275, 0.17254902)
								else
									red = Color3.new(0.15686275, 0.15686275, 0.17254902)
								end

								v48.BackgroundColor3 = red
								local v49 = Frame2
								local udim2

								if flag11 then
									udim2 = UDim2.new(1, -17, 0.5, -7)
								else
									udim2 = UDim2.new(0, 3, 0.5, -7)
								end

								v49.Position = udim2
								local v50 = Frame2
								local color10

								if flag11 then
									color10 = Color3.new(1, 1, 1)
								else
									color10 = Color3.new(0.5882353, 0.5686275, 0.57254905)
								end

								v50.BackgroundColor3 = color10
							end

							fn34()
							local mouseButton1Click = TextButton.MouseButton1Click
							local v48 = mouseButton1Click
							local connect = mouseButton1Click.Connect

							local function fn35()
								if fn32() then
									if v46.Parent then
										local flag11 = v46:GetAttribute("KamuiPinned") ~= true
										v46:SetAttribute("KamuiPinned", flag11)
										v46.Draggable = not flag11
										fn34()
										return
									end

									return
								end
							end

							connect(v48, fn35)
							return TextButton
						end

						tbl17.subtitle = function(arg, arg2, arg3)
							local v45 = arg
							local v46 = arg2
							local v47 = arg3
							local rowLabel = v45:FindFirstChild("RowLabel")

							if rowLabel then
								rowLabel.Position = UDim2.new(0, 12, 0, 5)
								rowLabel.Size = UDim2.new(1, -(v47 or 100), 0, 20)
							end

							local make2 = tbl17.make
							local tbl18 = { Name = "RowSub", BackgroundTransparency = 1, Position = UDim2.new(0, 12, 0, 24) }
							local udim2 = UDim2.new
							tbl18.Size = udim2(1, -(v47 or 100), 0, 14)
							tbl18.Font = Enum.Font.Gotham
							tbl18.TextSize = 11
							tbl18.TextColor3 = tbl14.MutedText
							tbl18.TextXAlignment = Enum.TextXAlignment.Left
							tbl18.Text = v46
							return make2("TextLabel", tbl18, v45)
						end

						local function segmented(arg, arg2)
							local v45 = arg
							local v46 = arg2
							v45:SetAttribute("KamuiSegmented", true)
							local rowValue = v45:FindFirstChild("RowValue")
							local tbl18 = {}
							local n60 = 4

							for i, v47 in ipairs(v46) do
								local n61

								if #v47 > 3 then
									n61 = 58
								else
									n61 = 44
								end

								tbl18[i] = n61
								n60 += tbl18[i]
							end

							local make2 = tbl17.make

							local Frame = make2("Frame", {
								Name = "Segmented",
								BackgroundColor3 = color3,
								BorderSizePixel = 0,
								Size = UDim2.new(0, n60, 0, 26),
								Position = UDim2.new(1, -(n60 + 12), 0.5, -13),
							}, v45)

							tbl17.corner(Frame, 7)
							local tbl19 = {}
							local v47, v48, v49 = ipairs(v46)
							local n61 = 2

							for k, v50 in v47, v48, v49 do
								local TextLabel = tbl17.make("TextLabel", {
									BackgroundColor3 = tbl14.Red,
									BackgroundTransparency = 1,
									BorderSizePixel = 0,
									Size = UDim2.new(0, tbl18[k], 0, 22),
									Position = UDim2.new(0, n61, 0, 2),
									Font = Enum.Font.GothamMedium,
									TextSize = 11,
									Text = v50,
									TextColor3 = tbl14.MutedText,
								}, Frame)

								tbl17.corner(TextLabel, 5)
								tbl19[k] = TextLabel
								n61 += tbl18[k]
							end

							local function fn34()
								local match = tostring(v45.Text):match(":%s*(.-)%s*$") or ""

								if rowValue then
									rowValue.Visible = false
								end

								for i, v50 in ipairs(v46) do
									local flag11 = match:lower() == v50:lower()
									local v51 = tbl19[i]
									local backgroundTransparency

									if flag11 then
										backgroundTransparency = 0
									else
										backgroundTransparency = 1
									end

									v51.BackgroundTransparency = backgroundTransparency
									local v52 = tbl19[i]
									local color10

									if flag11 then
										color10 = Color3.new(1, 1, 1)
									else
										color10 = tbl14.MutedText
									end

									v52.TextColor3 = color10
								end
							end

							v45:GetPropertyChangedSignal("Text"):Connect(fn34)
							fn34()
						end

						tbl17.segmented = segmented

						tbl17.switch = function(arg)
							local v45 = arg
							v45.Size = UDim2.new(0, 72, 1, 0)
							v45.Position = UDim2.new(1, -72, 0, 0)
							v45.BackgroundTransparency = 1
							local knob = v45:FindFirstChild("Knob")

							if knob then
								knob.Visible = false
							end

							local Frame = tbl17.make("Frame", {
								Name = "NewTrack",
								BorderSizePixel = 0,
								AnchorPoint = Vector2.new(1, 0.5),
								Position = UDim2.new(1, -12, 0.5, 0),
								Size = UDim2.new(0, 36, 0, 20),
								BackgroundColor3 = color7,
							}, v45)

							tbl17.corner(Frame, 10)

							local Frame2 = tbl17.make("Frame", {
								Name = "NewKnob",
								BorderSizePixel = 0,
								Size = UDim2.new(0, 14, 0, 14),
								Position = UDim2.new(0, 3, 0.5, -7),
								BackgroundColor3 = color8,
							}, Frame)

							tbl17.corner(Frame2, 7)
							local color10 = Color3.new(0.08627451, 0.08627451, 0.09411765)
							local v46 = nil

							local function fn34()
								local backgroundColor3 = v45.BackgroundColor3

								local n62 = math.abs(backgroundColor3.R - color10.R) + math.abs(backgroundColor3.G - color10.G) + math.abs(backgroundColor3.B - color10.B)
								local flag11 = n62 > 0.3
								Frame.BackgroundColor3 = (Color3.new(0.16470589, 0.16470589, 0.1764706)):Lerp(backgroundColor3, math.clamp(n62 / 0.6, 0, 1))

								if flag11 ~= v46 then
									local flag12 = v46 == nil
									v46 = flag11
									local udim2, color11

									if flag11 then
										udim2 = UDim2.new(1, -17, 0.5, -7)
										color11 = Color3.new(1, 1, 1)
									else
										udim2 = UDim2.new(0, 3, 0.5, -7)
										color11 = Color3.new(0.7411765, 0.72156864, 0.72156864)
									end
									if flag12 then
										Frame2.Position = udim2
										Frame2.BackgroundColor3 = color11
										return
									end

									TweenService:Create(Frame2, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = udim2, BackgroundColor3 = color11 }):Play()
									return
								end
							end

							v45:GetPropertyChangedSignal("BackgroundColor3"):Connect(fn34)
							fn34()
						end

						tbl17.button = function(arg, arg2)
							arg:SetAttribute("KamuiSkinned", true)
							local red

							if arg2 then
								red = tbl14.Red or Color3.new(0.078431375, 0.078431375, 0.08627451)
							else
								red = Color3.new(0.078431375, 0.078431375, 0.08627451)
							end

							arg.BackgroundColor3 = red
							local color10

							if arg2 then
								color10 = Color3.new(1, 1, 1)
							else
								color10 = tbl14.Text
							end

							arg.TextColor3 = color10
							arg.Font = Enum.Font.GothamMedium
							arg.TextSize = 12
							tbl17.corner(arg, 8)

							if arg2 then
								local uiStroke3 = arg:FindFirstChildOfClass("UIStroke")
								if uiStroke3 then
									uiStroke3.Enabled = false
									return
								end
								return
							end

							tbl17.stroke(arg, Color3.new(0.14117648, 0.14117648, 0.14901961))
						end

						tbl17.openButton = function(arg)
							arg:SetAttribute("KamuiSkinned", true)
							arg.Size = UDim2.new(0, 60, 0, 26)
							arg.Position = UDim2.new(1, -72, 0.5, -13)
							arg.Text = "Open"
							arg.Font = Enum.Font.GothamMedium
							arg.TextSize = 12
							arg.TextColor3 = tbl14.Text
							arg.BackgroundColor3 = color3
							tbl17.corner(arg, 7)
							tbl17.stroke(arg, Color3.new(0.14117648, 0.14117648, 0.14901961))
						end

						tbl17.styleInput = function(arg)
							local v45 = arg
							local flag11 = v45:FindFirstChild("SliderHit") ~= nil
							local textLabel9 = v45:FindFirstChildOfClass("TextLabel")
							local textBox2 = v45:FindFirstChildOfClass("TextBox")
							local uiStroke3, n61

							if textLabel9 then
								textLabel9.Position = UDim2.new(0, 12, 0, 0)
								local udim2

								if flag11 then
									udim2 = UDim2.new(0.34, -12, 1, 0)
								else
									udim2 = UDim2.new(0.5, -12, 1, 0)
								end

								textLabel9.Size = udim2
								textLabel9.Font = Enum.Font.GothamMedium
								textLabel9.TextSize = 12
								textLabel9.TextColor3 = tbl14.Text
							end
							if textBox2 then
								uiStroke3 = textBox2:FindFirstChildOfClass("UIStroke")

								if flag11 then
									textBox2.BackgroundTransparency = 1
									textBox2.Size = UDim2.new(0.24, -12, 0, 24)
									textBox2.Position = UDim2.new(0.76, 0, 0.5, -12)
									textBox2.TextXAlignment = Enum.TextXAlignment.Right
									textBox2.Font = Enum.Font.RobotoMono
									textBox2.TextSize = 12

									textBox2.TextColor3 = tbl14.BrightRed

									if uiStroke3 then
										uiStroke3.Enabled = false
									end

									return
								end

								textBox2.Size = UDim2.new(0, 56, 0, 26)
								textBox2.Position = UDim2.new(1, -68, 0.5, -13)
								textBox2.BackgroundColor3 = color3
								textBox2.TextXAlignment = Enum.TextXAlignment.Center
								textBox2.Font = Enum.Font.GothamMedium
								textBox2.TextSize = 12
								textBox2.TextColor3 = tbl14.Text
								tbl17.corner(textBox2, 6)
								tbl17.stroke(textBox2, Color3.new(0.14117648, 0.14117648, 0.14901961))
								return
							end
						end

						local function modePicker(arg, arg2, arg3, arg4)
							local v45 = arg
							local v46 = arg2
							local v47 = arg3
							local str3 = arg4 or "KAMUI_BackdashMobile"
							local touchEnabled = _G[str3]

							if touchEnabled == nil then
								touchEnabled = game:GetService("UserInputService").TouchEnabled
								_G[str3] = touchEnabled
							end

							local Frame = tbl17.make("Frame", {
								Name = "ModePicker",
								BackgroundColor3 = color3,
								BorderSizePixel = 0,
								Size = UDim2.new(0, 106, 0, 26),
								Position = UDim2.new(1, -(v46 + 106), 0.5, -13),
							}, v45)

							tbl17.corner(Frame, 7)
							local tbl18 = {}

							local function fn34(arg5)
								local v48, v49, v50 = ipairs(tbl18)

								for k, v51 in v48, v49, v50 do
									local flag11 = k == 2 == arg5
									local backgroundTransparency

									if flag11 then
										backgroundTransparency = 0
									else
										backgroundTransparency = 1
									end

									v51.BackgroundTransparency = backgroundTransparency
									local color10

									if flag11 then
										color10 = Color3.new(1, 1, 1)
									else
										color10 = tbl14.MutedText
									end

									v51.TextColor3 = color10
								end

								if v47 then
									local v51 = v47
									local text

									if arg5 then
										text = "Opens touch buttons"
									else
										text = "Opens separate window"
									end

									v51.Text = text
									return
								end
							end

							local v48, v49, v50 = ipairs({ "PC", "Mobile" })

							local n63 = 2

							for k, v51 in v48, v49, v50 do
								local n64

								if k == 1 then
									n64 = 44
								else
									n64 = 58
								end

								local textButton20 = Instance.new("TextButton")
								textButton20:SetAttribute("KamuiSkinned", true)
								textButton20.BackgroundColor3 = tbl14.Red
								textButton20.BorderSizePixel = 0
								textButton20.AutoButtonColor = false
								textButton20.Size = UDim2.new(0, n64, 0, 22)
								textButton20.Position = UDim2.new(0, n63, 0, 2)
								textButton20.Font = Enum.Font.GothamMedium
								textButton20.TextSize = 11
								textButton20.Text = v51
								textButton20.Parent = Frame
								tbl17.corner(textButton20, 5)
								tbl18[k] = textButton20
								n63 += n64
								local mouseButton1Click = textButton20.MouseButton1Click
								local v52 = mouseButton1Click
								local connect = mouseButton1Click.Connect

								local function fn35()
									_G[str3] = k == 2
									fn34(k == 2)
								end

								connect(v52, fn35)
							end

							fn34(touchEnabled)
						end

						tbl17.modePicker = modePicker
						return tbl17
					end

					v44 = _G

					kamuiBuildHome = function(arg)
						local v45 = arg
						v45.setupPage(scrollingFrame2)
						local GuiService = game:GetService("GuiService")
						local v46 = v45.card(scrollingFrame2)
						v45.addRow(v46, textButton7, 72)
						v45.flatten(textButton7)
						textButton7.TextTransparency = 1
						frame7.Visible = false
						local rowLabel = textButton7:FindFirstChild("RowLabel")

						if rowLabel then
							rowLabel.Visible = false
						end

						local Frame = v45.make("Frame", {
							Name = "DashTile",
							BackgroundColor3 = tbl14.DarkRed,
							BorderSizePixel = 0,
							Active = false,
							Position = UDim2.new(0, 12, 0.5, -19),
							Size = UDim2.new(0, 38, 0, 38),
						}, textButton7)

						v45.corner(Frame, 10)
						v45.stroke(Frame, Color3.new(0.3529412, 0.07058824, 0.09411765))
						local match = tostring(""):match("%d+")

						if match and _G.KAMUI_SetImage then
							_G.KAMUI_SetImage(v45.make("ImageLabel", {
								Name = "DashIcon",
								BackgroundTransparency = 1,
								BorderSizePixel = 0,
								Active = false,
								AnchorPoint = Vector2.new(0.5, 0.5),
								Position = UDim2.new(0.5, 0, 0.5, 0),
								Size = UDim2.new(0, 24, 0, 24),
								ScaleType = Enum.ScaleType.Fit,
								ImageColor3 = tbl14.BrightRed,
							}, Frame), match)
						else
							v45.make("TextLabel", {
								Name = "DashIconFallback",
								BackgroundTransparency = 1,
								Size = UDim2.new(1, 0, 1, 0),
								Font = Enum.Font.GothamBold,
								TextSize = 20,
								TextColor3 = tbl14.BrightRed,
								Text = "»",
							}, Frame)
						end

						v45.make("TextLabel", {
							Name = "DashTitle",
							BackgroundTransparency = 1,
							Position = UDim2.new(0, 62, 0, 11),
							Size = UDim2.new(1, -120, 0, 20),
							Font = Enum.Font.GothamMedium,
							TextSize = 13,
							TextColor3 = tbl14.Text,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = "Dash",
						}, textButton7)

						local Frame2 = v45.make("Frame", {
							Name = "StatusDot",
							BackgroundColor3 = tbl14.BrightRed,
							BorderSizePixel = 0,
							Active = false,
							Position = UDim2.new(0, 62, 0, 40),
							Size = UDim2.new(0, 8, 0, 8),
							Visible = false,
						}, textButton7)

						v45.corner(Frame2, 4)

						local TextLabel = v45.make("TextLabel", {
							Name = "StatusText",
							BackgroundTransparency = 1,
							Position = UDim2.new(0, 62, 0, 35),
							Size = UDim2.new(1, -130, 0, 18),
							Font = Enum.Font.Gotham,
							TextSize = 11,
							TextColor3 = tbl14.MutedText,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = "Active",
						}, textButton7)

						local v47 = nil
						local v48 = nil
						local v49, v50

						if textButton7:FindFirstChild("RowSwitch") then
							v49 = v47
							v50 = v48
						else
							local Frame3 = v45.make("Frame", {
								Name = "DashSwitch",
								BorderSizePixel = 0,
								Active = false,
								Position = UDim2.new(1, -48, 0.5, -10),
								Size = UDim2.new(0, 36, 0, 20),
							}, textButton7)

							v45.corner(Frame3, 10)
							local Frame4 = v45.make("Frame", { BorderSizePixel = 0, Size = UDim2.new(0, 14, 0, 14) }, Frame3)
							v45.corner(Frame4, 7)
							v49 = Frame3
							v50 = Frame4
						end

						local function fn34()
							local enabled = tbl13.Enabled
							local v51 = TextLabel
							local text

							if enabled then
								text = "Currently active"
							else
								text = "Currently paused"
							end

							v51.Text = text
							local v52 = Frame2
							local brightRed

							if enabled then
								brightRed = tbl14.BrightRed or v45.HEAD
							else
								brightRed = v45.HEAD
							end

							v52.BackgroundColor3 = brightRed

							if v49 then
								local v53 = v49
								local brightRed2

								if enabled then
									brightRed2 = tbl14.BrightRed or Color3.new(0.16470589, 0.16470589, 0.1764706)
								else
									brightRed2 = Color3.new(0.16470589, 0.16470589, 0.1764706)
								end

								v53.BackgroundColor3 = brightRed2
								local v54 = v50
								local udim2

								if enabled then
									udim2 = UDim2.new(1, -17, 0.5, -7)
								else
									udim2 = UDim2.new(0, 3, 0.5, -7)
								end

								v54.Position = udim2
								local v55 = v50
								local color2

								if enabled then
									color2 = Color3.new(1, 1, 1)
								else
									color2 = Color3.new(0.7411765, 0.72156864, 0.72156864)
								end

								v55.BackgroundColor3 = color2
								return
							end
						end

						textButton7:GetPropertyChangedSignal("Text"):Connect(fn34)
						fn34()
						v46.ZIndex = 2

						local Frame3 = v45.make("Frame", {
							Name = "ModeRow",
							ZIndex = 20,
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							Size = UDim2.new(1, 0, 0, 61),
						}, nil)

						v45.addRow(v46, Frame3, 61)
						textButton8:SetAttribute("KamuiSkinned", true)
						textButton8.Visible = false
						textButton8.Parent = Frame3

						v45.make("TextLabel", {
							Name = "ModeCaption",
							ZIndex = 21,
							BackgroundTransparency = 1,
							Position = UDim2.new(0, 12, 0, 11),
							Size = UDim2.new(1, -130, 0, 18),
							Font = Enum.Font.GothamMedium,
							TextSize = 12,
							TextColor3 = tbl14.Text,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = "Mode",
						}, Frame3)

						v45.make("TextLabel", {
							Name = "ModeSubtitle",
							ZIndex = 21,
							BackgroundTransparency = 1,
							Position = UDim2.new(0, 12, 0, 31),
							Size = UDim2.new(1, -130, 0, 16),
							Font = Enum.Font.Gotham,
							TextSize = 10,
							TextColor3 = tbl14.MutedText,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = "Choose your dash mode",
						}, Frame3)

						local textButton20 = Instance.new("TextButton")
						textButton20:SetAttribute("KamuiSkinned", true)
						textButton20.Name = "ModeField"
						textButton20.AutoButtonColor = false
						textButton20.ZIndex = 21
						textButton20.Text = ""
						textButton20.BackgroundColor3 = v45.CHIP
						textButton20.BorderSizePixel = 0
						textButton20.AnchorPoint = Vector2.new(1, 0.5)

						textButton20.Position = UDim2.new(1, -12, 0.5, 0)
						textButton20.Size = UDim2.new(0, 100, 0, 26)
						textButton20.Parent = Frame3
						v45.corner(textButton20, 7)
						local v52 = v45.stroke(textButton20, v45.LINE)

						local TextLabel2 = v45.make("TextLabel", {
							Name = "ModeValue",
							ZIndex = 22,
							BackgroundTransparency = 1,
							Active = false,
							Position = UDim2.new(0, 12, 0, 0),
							Size = UDim2.new(1, -44, 1, 0),
							Font = Enum.Font.GothamMedium,
							TextSize = 12,
							TextColor3 = tbl14.Text,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = tbl13.LethalMode,
						}, textButton20)

						local Frame4 = v45.make("Frame", {
							Name = "Chevron",
							ZIndex = 22,
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							Active = false,
							AnchorPoint = Vector2.new(0.5, 0.5),
							Position = UDim2.new(1, -18, 0.5, 0),
							Size = UDim2.new(0, 12, 0, 12),
						}, textButton20)

						for _, v53 in ipairs({ { 3.9, 45 }, { 8.1, -45 } }) do
							local frame13 = Instance.new("Frame")
							frame13:SetAttribute("KamuiSkinned", true)
							frame13.BackgroundColor3 = tbl14.MutedText
							frame13.BorderSizePixel = 0
							frame13.Active = false
							frame13.AnchorPoint = Vector2.new(0.5, 0.5)
							frame13.Position = UDim2.new(0, v53[1], 0, 5.5)
							frame13.Size = UDim2.new(0, 7, 0, 2)
							frame13.Rotation = v53[2]
							frame13.ZIndex = 23
							frame13.Parent = Frame4
						end

						local frame13 = Instance.new("Frame")

						frame13:SetAttribute("KamuiSkinned", true)
						frame13:SetAttribute("KamuiThemeKeepBackground", true)
						frame13.Name = "ModeMenu"
						frame13.BackgroundColor3 = Color3.new(0.078431375, 0.078431375, 0.08627451)
						frame13.BorderSizePixel = 0
						frame13.Visible = false
						frame13.ZIndex = 30
						frame13.Position = UDim2.new(0, 0, 1, 6)
						frame13.Size = UDim2.new(1, 0, 0, 128)
						frame13.Parent = textButton20
						v45.corner(frame13, 8)
						v45.stroke(frame13, Color3.new(0.18039216, 0.18039216, 0.1882353))
						local tbl17 = {}

						for i, v53 in ipairs({ "V1", "V2", "Draw", "Kiba" }) do
							local textButton21 = Instance.new("TextButton")
							textButton21:SetAttribute("KamuiSkinned", true)
							textButton21:SetAttribute("KamuiThemeKeepBackground", true)
							textButton21.Name = "Option" .. v53
							textButton21.AutoButtonColor = false
							textButton21.ZIndex = 31
							textButton21.BackgroundColor3 = tbl14.DarkRed
							textButton21.BorderSizePixel = 0
							textButton21.Position = UDim2.new(0, 4, 0, 4 + (i - 1) * 30)
							textButton21.Size = UDim2.new(1, -8, 0, 28)
							textButton21.Font = Enum.Font.GothamMedium
							textButton21.TextSize = 12
							textButton21.TextXAlignment = Enum.TextXAlignment.Left
							textButton21.Text = v53
							textButton21.Parent = frame13
							v45.corner(textButton21, 6)
							v45.make("UIPadding", { PaddingLeft = UDim.new(0, 10) }, textButton21)

							local Frame5 = v45.make("Frame", {
								Name = "Mark",
								ZIndex = 32,
								BackgroundColor3 = tbl14.BrightRed,
								BorderSizePixel = 0,
								Active = false,
								Position = UDim2.new(1, -20, 0.5, -3),
								Size = UDim2.new(0, 6, 0, 6),
							}, textButton21)

							v45.corner(Frame5, 3)
							tbl17[v53] = { btn = textButton21, mark = Frame5 }
						end

						local flag11 = false

						local function fn35(arg2)
							local v53 = arg2
							flag11 = v53

							if v53 then
								local n68

								if textButton20.AbsoluteSize.Y > 0 then
									n68 = textButton20.AbsoluteSize.Y / 26 or 1
								else
									n68 = 1
								end

								local y

								if frame13.AbsoluteSize.Y > 0 then
									y = frame13.AbsoluteSize.Y or 128 * n68
								else
									y = 128 * n68
								end

								local n69 = scrollingFrame2.AbsolutePosition.Y + scrollingFrame2.AbsoluteSize.Y - textButton20.AbsolutePosition.Y + textButton20.AbsoluteSize.Y

								local flag12 = n69 < y + 6 * n68 and textButton20.AbsolutePosition.Y - scrollingFrame2.AbsolutePosition.Y > n69
								local v54 = frame13
								local udim2

								if flag12 then
									udim2 = UDim2.new(0, 0, 0, -134)
								else
									udim2 = UDim2.new(0, 0, 1, 6)
								end

								v54.Position = udim2
							end

							frame13.Visible = v53
							local v54 = v52
							local red

							if v53 then
								red = tbl14.Red or v45.LINE
							else
								red = v45.LINE
							end

							v54.Color = red
							local v55 = TweenService
							local create = TweenService.Create
							local tweenInfo = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
							local tbl18 = {}
							local rotation

							if v53 then
								rotation = 180
							else
								rotation = 0
							end

							tbl18.Rotation = rotation
							create(v55, Frame4, tweenInfo, tbl18):Play()
						end

						local function fn36()
							TextLabel2.Text = tostring(tbl13.LethalMode)

							for k, v53 in pairs(tbl17) do
								local visible = k == tbl13.LethalMode
								local btn = v53.btn
								local backgroundTransparency

								if visible then
									backgroundTransparency = 0
								else
									backgroundTransparency = 1
								end

								btn.BackgroundTransparency = backgroundTransparency
								local btn2 = v53.btn
								local text

								if visible then
									text = tbl14.Text or tbl14.MutedText
								else
									text = tbl14.MutedText
									btn2.TextColor3 = text
									v53.mark.Visible = visible
									continue
								end

								btn2.TextColor3 = text
								v53.mark.Visible = visible
							end
						end

						textButton8:GetPropertyChangedSignal("Text"):Connect(fn36)
						fn36()

						textButton20.MouseButton1Click:Connect(function()
							if fn32() then
								fn35(not flag11)
								return
							end
						end)

						for k, v53 in pairs(tbl17) do
							v53.btn.MouseButton1Click:Connect(function()
								if fn32() then
									if tbl13.LethalMode ~= k then
										if _G.KAMUI_SetLethalMode then
											_G.KAMUI_SetLethalMode(k)
										end
									end

									fn36()
									fn35(false)
									return
								end
							end)
						end

						local function fn37(arg2, arg3)
							local absolutePosition = arg2.AbsolutePosition
							local absoluteSize = arg2.AbsoluteSize
							local flag12 = arg3.X >= absolutePosition.X

							if flag12 then
								flag12 = arg3.X <= absolutePosition.X + absoluteSize.X

								if flag12 then
									flag12 = arg3.Y >= absolutePosition.Y
									if flag12 then
										return arg3.Y <= absolutePosition.Y + absoluteSize.Y
									end
								end
							end

							return flag12
						end

						UserInputService.InputBegan:Connect(function(input)
							if flag11 then
								if fn32() then
									if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
										if input.UserInputType ~= Enum.UserInputType.Touch then
											return
										end
									end

									local guiInset = GuiService:GetGuiInset()
									local vector2 = Vector2.new(input.Position.X, input.Position.Y)

									for _, v53 in ipairs({ vector2, vector2 - guiInset, vector2 + guiInset }) do
										if fn37(frame13, v53) or fn37(textButton20, v53) then
											return
										end
									end

									fn35(false)
									return
								end

								return
							end
						end)

						local function fn38()
							if scrollingFrame2.Visible then
								return
							end
							fn35(false)
						end

						scrollingFrame2:GetPropertyChangedSignal("Visible"):Connect(fn38)

						v45.addRow(v46, frame8, 61)
						textButton9.Position = UDim2.new(0, 0, 0, 0)
						textButton9.Size = UDim2.new(1, -96, 1, 0)
						textButton9.TextTransparency = 1
						v45.flatten(textButton9)

						v45.make("TextLabel", {
							Name = "RowLabel",
							BackgroundTransparency = 1,
							Position = UDim2.new(0, 12, 0, 11),
							Size = UDim2.new(1, -70, 0, 18),
							Font = Enum.Font.GothamMedium,
							TextSize = 12,
							TextColor3 = tbl14.Text,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = "Hide GUI",
						}, textButton9)

						v45.make("TextLabel", {
							Name = "HideSubtitle",
							BackgroundTransparency = 1,
							Position = UDim2.new(0, 12, 0, 31),
							Size = UDim2.new(1, -70, 0, 16),
							Font = Enum.Font.Gotham,
							TextSize = 10,
							TextColor3 = tbl14.MutedText,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = "Hide the client interface",
						}, textButton9)

						local Frame5 = v45.make("Frame", {
							Name = "HidePill",
							BackgroundColor3 = tbl14.DarkRed,
							BorderSizePixel = 0,
							Size = UDim2.new(0, 52, 0, 26),
							Position = UDim2.new(1, -60, 0.5, -13),
						}, textButton9)

						v45.corner(Frame5, 7)
						v45.stroke(Frame5, Color3.new(0.3529412, 0.07058824, 0.09411765))

						v45.make("TextLabel", {
							BackgroundTransparency = 1,
							Size = UDim2.new(1, 0, 1, 0),
							Font = Enum.Font.GothamMedium,
							TextSize = 12,
							TextColor3 = tbl14.Text,
							Text = "Hide",
						}, Frame5)

						textButton10.AnchorPoint = Vector2.new(1, 0.5)
						textButton10.Position = UDim2.new(1, -12, 0.5, 0)
						textButton10.AutomaticSize = Enum.AutomaticSize.X
						textButton10.Size = UDim2.new(0, 0, 0, 26)
						textButton10.BackgroundColor3 = v45.CHIP
						textButton10.TextColor3 = tbl14.Text
						textButton10.Font = Enum.Font.GothamMedium
						textButton10.TextSize = 11
						v45.make("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, textButton10)
						v45.make("UISizeConstraint", { MinSize = Vector2.new(44, 26) }, textButton10)
						v45.corner(textButton10, 6)
						v45.stroke(textButton10, v45.LINE)

						local TextButton = v45.make("TextButton", {
							Name = "NoHideAnimationToggle",
							ZIndex = 3,
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							AutoButtonColor = false,
							Text = "",
						}, nil)

						v45.addRow(v46, TextButton, 40)

						v45.make("TextLabel", {
							Name = "RowLabel",
							ZIndex = 4,
							BackgroundTransparency = 1,
							Position = UDim2.new(0, 12, 0, 0),
							Size = UDim2.new(1, -80, 1, 0),
							Font = Enum.Font.GothamMedium,
							TextSize = 12,
							TextColor3 = tbl14.Text,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = "Hide Animation",
						}, TextButton)

						local Frame6 = v45.make("Frame", {
							Name = "Track",
							ZIndex = 4,
							BorderSizePixel = 0,
							AnchorPoint = Vector2.new(1, 0.5),
							Position = UDim2.new(1, -12, 0.5, 0),
							Size = UDim2.new(0, 36, 0, 20),
						}, TextButton)

						v45.corner(Frame6, 10)
						local Frame7 = v45.make("Frame", { Name = "Knob", ZIndex = 5, BorderSizePixel = 0, Size = UDim2.new(0, 14, 0, 14) }, Frame6)
						v45.corner(Frame7, 7)

						local function fn39()
							local enabled = _G.KAMUI_HideFX.Enabled
							local v53 = Frame6
							local color2

							if enabled then
								color2 = Color3.new(0.15686275, 0.15686275, 0.17254902)
							else
								color2 = tbl14.Red or Color3.new(0.15686275, 0.15686275, 0.17254902)
							end

							v53.BackgroundColor3 = color2
							local v54 = Frame7
							local v55, color3

							if enabled then
								v54.Position = UDim2.new(0, 3, 0.5, -7)
								v55 = Frame7
								color3 = Color3.new(0.5882353, 0.5686275, 0.57254905)
							else
								v54.Position = UDim2.new(1, -17, 0.5, -7)
								v55 = Frame7
								color3 = Color3.new(1, 1, 1)
							end

							v55.BackgroundColor3 = color3
						end

						fn39()
						local mouseButton1Click = TextButton.MouseButton1Click
						local v53 = mouseButton1Click
						local connect = mouseButton1Click.Connect

						local function fn40()
							if fn32() then
								local enabled = not _G.KAMUI_HideFX.Enabled
								_G.KAMUI_HideFX.Enabled = enabled
								_G.KAMUI_HideAnimationEnabled = enabled
								fn39()
								if type(writefile) == "function" then
									local v54 = pcall
									local v55 = writefile
									local str3

									if enabled then
										str3 = "on"
									else
										str3 = "off"
									end

									v54(v55, "KAMUI_HideAnimation.txt", str3)
								end
								return
							end
						end

						connect(v53, fn40)
						local Frame8 = v45.make("Frame", { Name = "ActiveUsersRow", ZIndex = 3, BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
						v45.addRow(v46, Frame8, 60)
						local divider = Frame8:FindFirstChild("Divider")

						if divider then
							divider.ZIndex = 4
						end

						local Frame9 = v45.make("Frame", {
							Name = "UsersIconTile",
							ZIndex = 4,
							BackgroundColor3 = tbl14.DarkRed,
							BorderSizePixel = 0,
							Position = UDim2.new(0, 12, 0.5, -17),
							Size = UDim2.new(0, 34, 0, 34),
						}, Frame8)

						v45.corner(Frame9, 8)

						v45.corner(v45.make("Frame", {
							Name = "Head1",
							ZIndex = 5,
							BorderSizePixel = 0,
							BackgroundColor3 = tbl14.BrightRed,
							Position = UDim2.new(0, 8, 0, 8),
							Size = UDim2.new(0, 7, 0, 7),
						}, Frame9), 7)

						v45.corner(v45.make("Frame", {
							Name = "Head2",
							ZIndex = 5,
							BorderSizePixel = 0,
							BackgroundColor3 = tbl14.BrightRed,
							Position = UDim2.new(0, 19, 0, 9),
							Size = UDim2.new(0, 6, 0, 6),
						}, Frame9), 6)

						v45.corner(v45.make("Frame", {
							Name = "Body1",
							ZIndex = 5,
							BorderSizePixel = 0,
							BackgroundColor3 = tbl14.BrightRed,
							Position = UDim2.new(0, 5, 0, 18),
							Size = UDim2.new(0, 13, 0, 8),
						}, Frame9), 5)

						v45.corner(v45.make("Frame", {
							Name = "Body2",
							ZIndex = 5,
							BorderSizePixel = 0,
							BackgroundColor3 = tbl14.BrightRed,
							Position = UDim2.new(0, 18, 0, 18),
							Size = UDim2.new(0, 11, 0, 8),
						}, Frame9), 5)

						v45.make("TextLabel", {
							Name = "ActiveUsersTitle",
							ZIndex = 4,
							BackgroundTransparency = 1,
							Position = UDim2.new(0, 56, 0, 10),
							Size = UDim2.new(1, -170, 0, 20),
							Font = Enum.Font.GothamMedium,
							TextSize = 12,
							TextColor3 = tbl14.Text,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = "Active users",
						}, Frame8)

						v45.make("TextLabel", {
							Name = "ActiveUsersSubtitle",
							ZIndex = 4,
							BackgroundTransparency = 1,
							Position = UDim2.new(0, 56, 0, 32),
							Size = UDim2.new(1, -170, 0, 15),
							Font = Enum.Font.Gotham,
							TextSize = 10,
							TextColor3 = tbl14.MutedText,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = "Live sessions",
						}, Frame8)

						local Frame10 = v45.make("Frame", {
							Name = "ActiveUsersBadge",
							ZIndex = 4,
							BackgroundColor3 = tbl14.DarkRed,
							BorderSizePixel = 0,
							AnchorPoint = Vector2.new(1, 0.5),
							Position = UDim2.new(1, -12, 0.5, 0),
							Size = UDim2.new(0, 100, 0, 28),
						}, Frame8)

						v45.corner(Frame10, 7)

						local Frame11 = v45.make("Frame", {
							Name = "LiveDot",
							ZIndex = 5,
							BorderSizePixel = 0,
							BackgroundColor3 = tbl14.BrightRed,
							Position = UDim2.new(0, 9, 0.5, -3),
							Size = UDim2.new(0, 6, 0, 6),
							Visible = false,
						}, Frame10)

						v45.corner(Frame11, 6)

						local TextLabel3 = v45.make("TextLabel", {
							Name = "LiveCount",
							ZIndex = 5,
							BackgroundTransparency = 1,
							Position = UDim2.new(0, 17, 0, 0),
							Size = UDim2.new(1, -20, 1, 0),
							Font = Enum.Font.GothamMedium,
							TextSize = 11,
							TextColor3 = tbl14.Text,
							TextXAlignment = Enum.TextXAlignment.Center,
							Text = "Unavailable",
						}, Frame10)

						local spawn_ = task.spawn

						spawn_(function()
							while fn32() do
								if screenGui.Parent then
									if Frame8.Parent then
										if str2 ~= "KEYLESS" and type(n27) == "number" then
											TextLabel3.Text = tostring(math.max(0, math.floor(n27)))
											Frame11.Visible = true
										else
											TextLabel3.Text = "Unavailable"
											Frame11.Visible = false
										end

										task.wait(3)
										continue
									end
								end

								break
							end
						end)

						spawn_ = function(arg2, arg3, zIndex)
							if arg2:IsA("GuiObject") then
								arg2.ZIndex = zIndex
							end

							for _, child in ipairs(arg2:GetChildren()) do
								if child:IsA("GuiObject") then
									spawn_(child, arg3, zIndex + 1)
								end
							end

							return 491919109
						end

						local n75 = spawn_(textButton7, 478355726, 3) + 37527663
						local n76 = spawn_(frame8, 478355726, 3) + 386615594
						local divider2 = Frame3:FindFirstChild("Divider")
						if divider2 then
							divider2.ZIndex = 21
							return
						end
					end

					v44.KAMUI_BuildHome = kamuiBuildHome
				end
			end

			do
				do
					_G.KAMUI_BuildSettings = function(arg)
						local v42 = arg

						local v43 = scrollingFrame3
						local tbl17 = {}

						for _, child in ipairs(v43:GetChildren()) do
							if child:IsA("Frame") then
								local textLabel9 = child:FindFirstChildOfClass("TextLabel")

								if textLabel9 then
									tbl17[textLabel9.Text] = child
								end
							end
						end

						v42.setupPage(v43)

						local function fn34(arg2, arg4)
							if arg4 then
								v42.addRow(arg2, arg4)
								v42.styleInput(arg4)
							end

							return 289614572
						end

						local function fn35(arg2, arg3)
							if arg3 then
								v42.addRow(arg2, arg3)
								v42.flatten(arg3)
								return
							end
						end

						local v44 = v42.card(v43, "Draw pattern")
						local Frame = v42.make("Frame", { Name = "DrawHolder", BackgroundTransparency = 1, BorderSizePixel = 0, Visible = false }, nil)
						v42.addRow(v44, Frame, 192)
						local kamuiDraw = _G.KAMUI_Draw
						local n58 = 130
						local n59 = 340
						local areaHeight = math.clamp(tonumber(kamuiDraw.AreaHeight) or 130, 130, 340)
						kamuiDraw.AreaHeight = areaHeight

						kamuiDraw.Locked = kamuiDraw.Locked == true
						local visible = false
						local flag11 = false
						local vector2 = Vector2.new(0.5, (areaHeight / 2 + 31.2) / areaHeight)
						local vector22 = Vector2.new(0.5, (areaHeight / 2 - 18.2) / areaHeight)

						local Frame2 = v42.make("Frame", {
							Name = "DrawCanvas",
							BackgroundColor3 = Color3.new(0.039215688, 0.039215688, 0.043137256),
							BorderSizePixel = 0,
							Active = true,
							ClipsDescendants = true,
							Position = UDim2.new(0, 12, 0, 12),
							Size = UDim2.new(1, -24, 0, areaHeight),
						}, Frame)

						Frame2:SetAttribute("KamuiNoDrag", true)
						Frame2:SetAttribute("KamuiSkinned", true)
						v42.corner(Frame2, 8)
						v42.stroke(Frame2, v42.LINE)

						v42.make("TextLabel", {
							BackgroundTransparency = 1,
							Position = UDim2.new(0, 0, 0, 5),
							Size = UDim2.new(1, 0, 0, 14),
							Font = Enum.Font.GothamMedium,
							TextSize = 9,
							TextColor3 = tbl14.MutedText,
							Text = "+ AWAY FROM CAMERA",
							Visible = false,
						}, Frame2)

						local Frame3 = v42.make("Frame", { Name = "Strokes", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0) }, Frame2)

						local function fn36(arg2, color2, text, arg3)
							local Frame4 = v42.make("Frame", {
								BackgroundTransparency = 1,
								BorderSizePixel = 0,
								AnchorPoint = Vector2.new(0.5, 0.5),
								Position = UDim2.new(arg2.X, 0, arg2.Y, 0),
								Size = UDim2.new(0, 18, 0, 18),
								ZIndex = 5,
							}, Frame2)

							Frame4:SetAttribute("KamuiSkinned", true)
							v42.corner(Frame4, 9)
							local uiStroke3 = Instance.new("UIStroke")
							uiStroke3.Color = color2
							uiStroke3.Thickness = 2
							uiStroke3.Parent = Frame4

							v42.corner(v42.make("Frame", {
								BackgroundColor3 = color2,
								BorderSizePixel = 0,
								AnchorPoint = Vector2.new(0.5, 0.5),
								Position = UDim2.new(0.5, 0, 0.5, 0),
								Size = UDim2.new(0, 6, 0, 6),
								ZIndex = 6,
							}, Frame4), 3)

							local make = v42.make
							local tbl18 = { BackgroundTransparency = 1 }
							local udim2, n63

							if arg3 then
								tbl18.Position = UDim2.new(0.5, -30, 1, 1)
								udim2 = UDim2.new
								n63 = 60
							else
								tbl18.Position = UDim2.new(1, 6, 0.5, -7)
								udim2 = UDim2.new
								n63 = 40
							end

							tbl18.Size = udim2(0, n63, 0, 14)
							tbl18.Font = Enum.Font.GothamBold
							tbl18.TextSize = 9
							tbl18.TextColor3 = color2
							local center

							if arg3 then
								center = Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
							else
								center = Enum.TextXAlignment.Left
								tbl18.TextXAlignment = center
								tbl18.Text = text
								tbl18.ZIndex = 6
								make("TextLabel", tbl18, Frame4)
								return Frame4, 269118559
							end

							tbl18.TextXAlignment = center
							tbl18.Text = text
							tbl18.ZIndex = 6
							make("TextLabel", tbl18, Frame4)
							return Frame4, 269118559
						end

						local target, v45 = fn36(vector22, Color3.new(0.92156863, 0.39215687, 0.27450982), "TARGET", true)
						local you, v46 = fn36(vector2, Color3.new(0.27450982, 0.8039216, 0.47058824), "YOU", false)

						local TextLabel = v42.make("TextLabel", {
							BackgroundTransparency = 1,
							Position = UDim2.new(0, 12, 0, 148),
							Size = UDim2.new(1, -24, 0, 16),
							Font = Enum.Font.Gotham,
							TextSize = 11,
							TextColor3 = tbl14.MutedText,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = "",
							Visible = false,
						}, Frame)

						local TextButton = v42.make("TextButton", {
							Name = "ClearPattern",
							Position = UDim2.new(0, 12, 0, 148),
							Size = UDim2.new(1, -24, 0, 34),
							Text = "Clear Pattern",
						}, Frame)

						v42.button(TextButton, false)
						TextButton.TextXAlignment = Enum.TextXAlignment.Center
						TextButton:SetAttribute("KamuiNoDrag", true)

						local TextButton2 = v42.make("TextButton", {
							Name = "ResizeDrawArea",
							BorderSizePixel = 0,
							AutoButtonColor = false,
							Text = "Resize area",
							TextSize = 11,
						}, Frame)

						v42.button(TextButton2, false)
						TextButton2.TextSize = 11
						TextButton2:SetAttribute("KamuiNoDrag", true)

						local TextButton3 = v42.make("TextButton", {
							Name = "LockDraw",
							BorderSizePixel = 0,
							AutoButtonColor = false,
							Text = "Draw: Unlocked",
							TextSize = 11,
						}, Frame)

						v42.button(TextButton3, false)
						TextButton3.TextSize = 11
						TextButton3:SetAttribute("KamuiNoDrag", true)
						TextButton2.Text = ""
						TextButton3.Text = ""

						local Frame4 = v42.make("Frame", {
							Name = "ResizeIcon",
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							AnchorPoint = Vector2.new(0, 0.5),
							Position = UDim2.new(0, 10, 0.5, 0),
							Size = UDim2.new(0, 14, 0, 18),
							Active = false,
						}, TextButton2)

						for _, v47 in ipairs({
							{ 7, 9, 2, 14, 0 },
							{ 5, 3, 6, 2, -45 },
							{ 9, 3, 6, 2, 45 },
							{ 5, 15, 6, 2, 45 },
							{ 9, 15, 6, 2, -45 },
						}) do
							v42.make("Frame", {
								BackgroundColor3 = tbl14.BrightRed,
								BorderSizePixel = 0,
								AnchorPoint = Vector2.new(0.5, 0.5),
								Position = UDim2.fromOffset(v47[1], v47[2]),
								Size = UDim2.fromOffset(v47[3], v47[4]),
								Rotation = v47[5],
								Active = false,
							}, Frame4)
						end

						v42.make("TextLabel", {
							Name = "ResizeLabel",
							BackgroundTransparency = 1,
							Active = false,
							Position = UDim2.new(0, 28, 0, 0),
							Size = UDim2.new(1, -50, 1, 0),
							Font = Enum.Font.GothamMedium,
							TextSize = 11,
							TextColor3 = tbl14.Text,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = "Resize area",
						}, TextButton2)

						local Frame5 = v42.make("Frame", {
							Name = "ResizeChevron",
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							Active = false,
							AnchorPoint = Vector2.new(0.5, 0.5),
							Position = UDim2.new(1, -14, 0.5, 0),
							Size = UDim2.new(0, 12, 0, 12),
						}, TextButton2)

						local tbl18 = { 8.5, -45 }

						for _, v47 in ipairs({ { 3.5, 45 }, tbl18 }) do
							v42.make("Frame", {
								BackgroundColor3 = tbl14.MutedText,
								BorderSizePixel = 0,
								Active = false,
								AnchorPoint = Vector2.new(0.5, 0.5),
								Position = UDim2.fromOffset(v47[1], 6),
								Size = UDim2.new(0, 6, 0, 2),
								Rotation = v47[2],
							}, Frame5)
						end

						local Frame6 = v42.make("Frame", {
							Name = "DrawLockIcon",
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							Active = false,
							AnchorPoint = Vector2.new(0, 0.5),
							Position = UDim2.new(0, 10, 0.5, 0),
							Size = UDim2.new(0, 14, 0, 18),
						}, TextButton3)

						local Frame7 = v42.make("Frame", {
							Name = "Shackle",
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							Active = false,
							Position = UDim2.new(0, 3, 0, 1),
							Size = UDim2.new(0, 8, 0, 9),
						}, Frame6)

						v42.corner(Frame7, 4)
						v42.stroke(Frame7, tbl14.MutedText).Thickness = 1

						local Frame8 = v42.make("Frame", {
							BackgroundColor3 = v42.CHIP,
							BorderSizePixel = 0,
							Active = false,
							Position = UDim2.new(0, 1, 0, 8),
							Size = UDim2.new(0, 12, 0, 9),
						}, Frame6)

						v42.corner(Frame8, 2)
						v42.stroke(Frame8, tbl14.MutedText)

						v42.make("TextLabel", {
							Name = "DrawLabel",
							BackgroundTransparency = 1,
							Active = false,
							Position = UDim2.new(0, 28, 0, 0),
							Size = UDim2.new(0, 38, 1, 0),
							Font = Enum.Font.GothamMedium,
							TextSize = 11,
							TextColor3 = tbl14.Text,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = "Draw",
						}, TextButton3)

						local TextLabel2 = v42.make("TextLabel", {
							Name = "DrawState",
							BackgroundTransparency = 1,
							Active = false,
							AnchorPoint = Vector2.new(1, 0),
							Position = UDim2.new(1, -8, 0, 0),
							Size = UDim2.new(0, 55, 1, 0),
							Font = Enum.Font.GothamMedium,
							TextSize = 10,
							TextXAlignment = Enum.TextXAlignment.Right,
							Text = "Unlocked",
						}, TextButton3)

						local Frame9 = v42.make("Frame", {
							Name = "DrawStateDot",
							BorderSizePixel = 0,
							Active = false,
							AnchorPoint = Vector2.new(1, 0.5),
							Position = UDim2.new(1, -65, 0.5, 0),
							Size = UDim2.new(0, 5, 0, 5),
						}, TextButton3)

						v42.corner(Frame9, 3)

						local Frame10 = v42.make("Frame", {
							Name = "DrawHeightPanel",
							BackgroundColor3 = v42.CHIP,
							BorderSizePixel = 0,
							Size = UDim2.new(1, -24, 0, 56),
							Visible = false,
						}, Frame)

						Frame10:SetAttribute("KamuiNoDrag", true)
						v42.corner(Frame10, 8)
						v42.stroke(Frame10, v42.LINE)

						v42.make("TextLabel", {
							Name = "HeightTitle",
							BackgroundTransparency = 1,
							Position = UDim2.new(0, 10, 0, 4),
							Size = UDim2.new(0.6, -10, 0, 16),
							Font = Enum.Font.GothamMedium,
							TextSize = 10,
							TextColor3 = tbl14.Text,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = "Area height",
						}, Frame10)

						local TextLabel3 = v42.make("TextLabel", {
							Name = "HeightValue",
							BackgroundTransparency = 1,
							Position = UDim2.new(0.6, 0, 0, 4),
							Size = UDim2.new(0.4, -10, 0, 16),
							Font = Enum.Font.GothamMedium,
							TextSize = 10,
							TextColor3 = tbl14.BrightRed,
							TextXAlignment = Enum.TextXAlignment.Right,
							Text = "100%",
						}, Frame10)

						local Frame11 = v42.make("Frame", {
							Name = "HeightTrack",
							BackgroundColor3 = Color3.new(0.21176471, 0.21176471, 0.22745098),
							BorderSizePixel = 0,
							Position = UDim2.new(0, 12, 0, 35),
							Size = UDim2.new(1, -24, 0, 5),
						}, Frame10)

						Frame11:SetAttribute("KamuiNoDrag", true)
						v42.corner(Frame11, 3)

						local Frame12 = v42.make("Frame", {
							Name = "HeightFill",
							BackgroundColor3 = tbl14.Red,
							BorderSizePixel = 0,
							Size = UDim2.new(0, 0, 1, 0),
						}, Frame11)

						v42.corner(Frame12, 3)

						local Frame13 = v42.make("Frame", {
							Name = "HeightKnob",
							BackgroundColor3 = Color3.new(0.9607843, 0.9607843, 0.9607843),
							BorderSizePixel = 0,
							AnchorPoint = Vector2.new(0.5, 0.5),
							Position = UDim2.new(0, 0, 0.5, 0),
							Size = UDim2.new(0, 12, 0, 12),
						}, Frame11)

						v42.corner(Frame13, 6)

						local TextButton4 = v42.make("TextButton", {
							Name = "HeightHit",
							BackgroundTransparency = 1,
							Text = "",
							AutoButtonColor = false,
							Position = UDim2.new(0, 0, 0, 22),
							Size = UDim2.new(1, 0, 0, 34),
						}, Frame10)

						TextButton4:SetAttribute("KamuiNoDrag", true)
						local tbl19 = {}

						local function fn37()
							local windowScale = frame10:FindFirstChild("WindowScale")
							local scale

							if windowScale and windowScale.Scale > 0 then
								scale = windowScale.Scale or 1
							else
								scale = 1
							end

							local n65 = Frame2.AbsoluteSize.X / scale

							if n65 < 10 then
								n65 = 336
							end

							return n65, areaHeight
						end

						local function fn38(arg2, arg3)
							local v47 = arg2
							local v48 = arg3
							local v49, v50 = fn37()
							local n66 = v47.X * v49
							local n67 = 5037551
							local n68 = v47.Y * v50
							local n69 = v48.X * v49
							local n70 = v48.Y * v50
							local n71 = n69 - n66
							local n72 = n70 - n68
							local v51 = math.sqrt(n71 * n71 + n72 * n72)
							if v51 < 0.5 then
								return
							end

							v42.make("Frame", {
								BackgroundColor3 = tbl14.BrightRed,
								BorderSizePixel = 0,
								AnchorPoint = Vector2.new(0.5, 0.5),
								Position = UDim2.new(0, (n66 + n69) / 2, 0, (n68 + n70) / 2),
								Size = UDim2.new(0, v51 + 1, 0, 2),
								Rotation = math.deg(math.atan2(n72, n71)),
								ZIndex = 3,
							}, Frame3):SetAttribute("KamuiSkinned", true)
						end

						local function fn39()
							if #kamuiDraw.pts >= 2 then
								TextLabel.Text = string.format("Pattern ready  ·  %d points  ·  starts at you  ·  ends on target", #kamuiDraw.pts)
								return
							end
							TextLabel.Text = "Draw a path from YOU to TARGET (empty = straight dash)"
						end

						local function fn40()
							local v47, v48 = fn37()
							local n65 = math.max(1, (vector2.Y - vector22.Y) * v48)
							local pts = {}

							for i, v49 in ipairs(tbl19) do
								pts[i] = { (vector2.Y - v49.Y) * v48 / n65, (v49.X - vector2.X) * v47 / n65 }
							end

							kamuiDraw.pts = pts
							fn39()
						end

						local function fn41()
							tbl19 = {}
							kamuiDraw.pts = {}
							Frame3:ClearAllChildren()
							fn39()
						end

						local mouseButton1Click = TextButton.MouseButton1Click
						local v47 = mouseButton1Click
						local connect = mouseButton1Click.Connect

						connect(v47, function()
							fn41()
							if kamuiDraw.save then
								kamuiDraw.save()
							end
						end)
						fn39()

						_G.KAMUI_DrawUI = { setPts = function(pts)
							Frame3:ClearAllChildren()
							tbl19 = {}
							kamuiDraw.pts = {}

							if type(pts) == "table" then
								if #pts >= 2 then
									local v48, v49 = fn37()
									local n66 = math.max(1, (vector2.Y - vector22.Y) * v49)

									for i, v50 in ipairs(pts) do
										tbl19[i] = Vector2.new(vector2.X + v50[2] * n66 / v48, vector2.Y - v50[1] * n66 / v49)

										if i > 1 then
											fn38(tbl19[i - 1], tbl19[i])
										end
									end

									kamuiDraw.pts = pts
								end
							end

							fn39()
						end }

						local function fn42(arg2)
							local absolutePosition = Frame2.AbsolutePosition
							local absoluteSize = Frame2.AbsoluteSize
							return Vector2.new(math.clamp((arg2.X - absolutePosition.X) / math.max(1, absoluteSize.X), 0, 1), math.clamp((arg2.Y - absolutePosition.Y) / math.max(1, absoluteSize.Y), 0, 1))
						end

						local function fn43(arg2)
							local flag12 = arg2.UserInputType == Enum.UserInputType.MouseButton1
							if flag12 then
								return flag12
							end
							return arg2.UserInputType == Enum.UserInputType.Touch
						end

						local inputBegan = Frame2.InputBegan
						local v48 = inputBegan
						local connect2 = inputBegan.Connect

						local function fn44(arg2)
							if fn43(arg2) then
								if fn32() then
									if not kamuiDraw.Locked then
										flag11 = true
										_G.KAMUI_SliderHeld = true
										v43.ScrollingEnabled = false
										fn41()
										tbl19[1] = vector2
										local v49 = fn42(arg2.Position)
										tbl19[2] = v49
										fn38(vector2, v49)
										fn40()
										return
									end
								end

								return
							end
						end

						connect2(v48, fn44)

						UserInputService.InputChanged:Connect(function(input)
							if flag11 then
								if fn32() then
									if input.UserInputType ~= Enum.UserInputType.MouseMovement then
										if input.UserInputType ~= Enum.UserInputType.Touch then
											return
										end
									end

									local v49, v50 = fn37()
									local v51 = fn42(input.Position)
									local v52 = tbl19[#tbl19]
									local n67 = (v51.X - v52.X) * v49
									local n68 = (v51.Y - v52.Y) * v50

									if n67 * n67 + n68 * n68 >= 36 then
										if #tbl19 < 150 then
											tbl19[#tbl19 + 1] = v51
											fn38(v52, v51)
											fn40()
											return
										end
									end

									return
								end

								return
							end
						end)

						local function fn45()
							if flag11 then
								flag11 = false
								_G.KAMUI_SliderHeld = false
								v43.ScrollingEnabled = true
								local v49 = tbl19[#tbl19]

								if v49 then
									tbl19[#tbl19 + 1] = vector22
									fn38(v49, vector22)
									fn40()
									if kamuiDraw.save then
										kamuiDraw.save()
									end
									return
								end

								return
							end
						end

						UserInputService.InputEnded:Connect(function(input)
							if flag11 then
								if fn43(input) then
									fn45()
									return
								end
							end
						end)

						local function fn46()
							local v49 = Frame5
							local rotation

							if visible then
								rotation = 180
							else
								rotation = 0
							end

							v49.Rotation = rotation
							local v50 = TextButton2
							local color2

							if visible then
								color2 = Color3.new(0.15686275, 0.09411765, 0.105882354)
							else
								color2 = v42.CHIP
							end

							v50.BackgroundColor3 = color2
							local uiStroke3 = TextButton2:FindFirstChildOfClass("UIStroke")

							if uiStroke3 then
								local red

								if visible then
									red = tbl14.Red or v42.LINE
								else
									red = v42.LINE
								end

								uiStroke3.Color = red
							end

							local v51 = TextLabel2
							local text

							if kamuiDraw.Locked then
								text = "Locked"
							else
								text = "Unlocked"
							end

							v51.Text = text
							local v52 = TextLabel2
							local mutedText

							if kamuiDraw.Locked then
								mutedText = tbl14.MutedText or Color3.new(0.3529412, 0.8039216, 0.54901963)
							else
								mutedText = Color3.new(0.3529412, 0.8039216, 0.54901963)
							end

							v52.TextColor3 = mutedText
							local v53 = Frame9
							local mutedText2

							if kamuiDraw.Locked then
								mutedText2 = tbl14.MutedText or Color3.new(0.3529412, 0.8039216, 0.54901963)
							else
								mutedText2 = Color3.new(0.3529412, 0.8039216, 0.54901963)
							end

							v53.BackgroundColor3 = mutedText2
							local v54 = Frame7
							local udim2

							if kamuiDraw.Locked then
								udim2 = UDim2.new(0, 3, 0, 1)
							else
								udim2 = UDim2.new(0, 1, 0, 1)
							end

							v54.Position = udim2
							local n70 = (areaHeight - n58) / (n59 - n58)
							Frame12.Size = UDim2.new(n70, 0, 1, 0)
							Frame13.Position = UDim2.new(n70, 0, 0.5, 0)
							TextLabel3.Text = string.format("%d%%", math.floor(areaHeight / n58 * 100 + 0.5))
						end

						local function fn47()
							vector2 = Vector2.new(0.5, (areaHeight / 2 + 31.2) / areaHeight)
							vector22 = Vector2.new(0.5, (areaHeight / 2 - 18.2) / areaHeight)
							you.Position = UDim2.new(vector2.X, 0, vector2.Y, 0)
							target.Position = UDim2.new(vector22.X, 0, vector22.Y, 0)
							Frame2.Size = UDim2.new(1, -24, 0, areaHeight)
							local n68 = areaHeight + 20

							TextButton2.Position = UDim2.new(0, 12, 0, n68)
							TextButton2.Size = UDim2.new(0.5, -17, 0, 34)
							TextButton3.Position = UDim2.new(0.5, 5, 0, n68)
							TextButton3.Size = UDim2.new(0.5, -17, 0, 34)
							Frame10.Position = UDim2.new(0, 12, 0, areaHeight + 62)

							Frame10.Visible = visible
							local n71 = areaHeight + 62
							local n72

							if visible then
								n72 = 64
							else
								n72 = 0
							end

							local n73 = n71 + n72
							TextButton.Position = UDim2.new(0, 12, 0, n73)
							TextLabel.Position = UDim2.new(0, 12, 0, n73)
							Frame.Size = UDim2.new(1, 0, 0, n73 + 44)
							fn46()
						end

						local function fn48(arg2)
							if flag11 then
								fn45()
							end

							local n68 = math.clamp(math.floor(arg2 + 0.5), 130, 340)

							if n68 ~= areaHeight then
								areaHeight = n68
								kamuiDraw.AreaHeight = areaHeight
								fn47()
								_G.KAMUI_DrawUI.setPts(kamuiDraw.pts)
								if kamuiDraw.save then
									kamuiDraw.save()
								end
								return
							end
						end

						TextButton2.MouseButton1Click:Connect(function()
							if fn32() then
								visible = not visible
								fn47()
								return
							end
						end)

						TextButton3.MouseButton1Click:Connect(function()
							if fn32() then
								if not kamuiDraw.Locked then
									if flag11 then
										fn45()
									end
								end

								kamuiDraw.Locked = not kamuiDraw.Locked
								fn46()
								if kamuiDraw.save then
									kamuiDraw.save()
								end
								return
							end
						end)

						local v49 = nil
						local flag12 = false

						local function fn49(arg2)
							local n68 = n59 - n58
							fn48(n58 + math.clamp((arg2 - Frame11.AbsolutePosition.X) / math.max(1, Frame11.AbsoluteSize.X), 0, 1) * n68)
						end

						TextButton4.InputBegan:Connect(function(input)
							if fn32() then
								if fn43(input) then
									if flag11 then
										fn45()
									end

									flag12 = true
									v49 = input
									_G.KAMUI_SliderHeld = true
									v43.ScrollingEnabled = false
									fn49(input.Position.X)
									return
								end

								return
							end
						end)

						UserInputService.InputChanged:Connect(function(input)
							if flag12 then
								if fn32() then
									if input ~= v49 then
										if v49.UserInputType == Enum.UserInputType.MouseButton1 then
											if input.UserInputType == Enum.UserInputType.MouseMovement then
												fn49(input.Position.X)
												return
											end
										end

										return
									end

									fn49(input.Position.X)
									return
								end

								return
							end
						end)

						UserInputService.InputEnded:Connect(function(input)
							if flag12 then
								if input ~= v49 then
									if v49.UserInputType == Enum.UserInputType.MouseButton1 then
										if input.UserInputType == Enum.UserInputType.MouseButton1 then
											flag12 = false
											v49 = nil
											_G.KAMUI_SliderHeld = false
											v43.ScrollingEnabled = true
											return
										end
									end

									return
								end

								flag12 = false
								v49 = nil
								_G.KAMUI_SliderHeld = false
								v43.ScrollingEnabled = true
								return
							end
						end)

						Frame2:GetPropertyChangedSignal("AbsoluteSize"):Connect(function()
							if fn32() then
								if not flag11 then
									_G.KAMUI_DrawUI.setPts(kamuiDraw.pts)
									return
								end
							end
						end)

						fn47()
						_G.KAMUI_DrawUI.setPts(kamuiDraw.pts)

						local function kamuiDrawRefresh()
							local lethalMode = tbl13.LethalMode
							local visible2 = lethalMode == "Draw"
							local flag13 = lethalMode == "Kiba"
							Frame.Visible = visible2

							local function fn50(arg3, visible3)
								if arg3 then
									arg3.Visible = visible3
								end

								return 347890329
							end

							local flag14 = not (visible2 or flag13)
							fn50(v40, flag14)
							fn50(tbl17["Cancel delay"], flag14)
							fn50(tbl17["Dash range"], flag14)
							local flag15 = not flag13
							fn50(tbl17["Jump power"], flag15)
							fn50(textButton12, flag15)
							fn50(textButton11, flag15)
							fn50(smoothDelay, flag15)
							fn50(Duration, flag15)
							fn50(tbl17["Magnet delay"], flag15)
							fn50(tbl17["Connect delay"], flag13)
						end

						_G.KAMUI_DrawRefresh = kamuiDrawRefresh
						local v50 = v42.card(v43, "Dash")
						fn34(v50, Delay)
						local v51 = fn34(v50, tbl17["Jump power"])
						fn34(v50, v40)
						fn34(v50, tbl17["Cancel delay"])
						local v52 = v42.card(v43, "Movement")
						fn34(v52, tbl17["Magnet delay"])
						fn34(v52, tbl17["Connect delay"])
						fn34(v52, tbl17["Dash range"])
						fn35(v52, textButton12)
						fn35(v52, textButton15)
						local v53 = v42.card(v43, "Camera")
						fn35(v53, textButton11)
						fn34(v53, smoothDelay)
						fn34(v53, Duration)
						local v54 = v42.card(v43, "Input")
						fn35(v54, textButton13)
						fn35(v54, textButton14)
						v42.segmented(textButton14, { "PC", "Mobile" })
						v42.pinToggle(v54, textButton16, "Pin dash button")
						fn34(v54, Keybind)
						_G.KAMUI_DrawRefresh()
					end

					_G.KAMUI_BuildProfiles = function(arg)
						arg.setupPage(scrollingFrame4).Padding = UDim.new(0, 8)

						local Frame = arg.make("Frame", {
							Name = "ViewSwitch",
							BackgroundColor3 = arg.CHIP,
							BorderSizePixel = 0,
							Size = UDim2.new(1, 0, 0, 32),
							LayoutOrder = 1,
						}, scrollingFrame4)

						arg.corner(Frame, 8)
						arg.stroke(Frame, arg.LINE)

						arg.make("UIPadding", {
							PaddingLeft = UDim.new(0, 2),
							PaddingRight = UDim.new(0, 2),
							PaddingTop = UDim.new(0, 2),
							PaddingBottom = UDim.new(0, 2),
						}, Frame)

						local tbl17 = {}

						local function fn34(arg2, arg3, arg5, arg6)
							local TextButton = arg.make("TextButton", {
								Name = arg2,
								BackgroundColor3 = tbl14.DarkRed,
								BackgroundTransparency = 1,
								BorderSizePixel = 0,
								AutoButtonColor = false,
								Size = UDim2.new(0.5, -1, 1, 0),
								Position = UDim2.new(arg5, arg6, 0, 0),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.MutedText,
								Text = arg3,
							}, Frame)

							arg.corner(TextButton, 6)
							tbl17[arg2] = TextButton
							return 497125261, TextButton
						end

						local Saved = fn34("Saved", "Saved", 0, 0)
						local Export = fn34("Export", "Import / export", 0.5, 1)

						local Frame2 = arg.make("Frame", {
							Name = "SavedPage",
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							Size = UDim2.new(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
							LayoutOrder = 2,
						}, scrollingFrame4)

						arg.make("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, Frame2)
						textLabel8.Visible = false
						frame9.Parent = Frame2
						frame9.LayoutOrder = 1

						frame9.BackgroundColor3 = arg.PANEL
						frame9.BackgroundTransparency = 0
						frame9.BorderSizePixel = 0
						local uiListLayout = frame9:FindFirstChildOfClass("UIListLayout")

						if uiListLayout then
							uiListLayout.Padding = UDim.new(0, 0)
						end

						arg.corner(frame9, 10)
						arg.stroke(frame9, arg.LINE)

						local TextLabel = arg.make("TextLabel", {
							Name = "ProfilesEmpty",
							BackgroundTransparency = 1,
							Size = UDim2.new(1, 0, 0, 34),
							LayoutOrder = 2,
							Font = Enum.Font.Gotham,
							TextSize = 11,
							TextColor3 = tbl14.MutedText,
							TextWrapped = true,
							Text = "No saved profiles yet. Load a code to save one.",
							Visible = not frame9.Visible,
						}, Frame2)

						frame9:GetPropertyChangedSignal("Visible"):Connect(function()
							TextLabel.Visible = not frame9.Visible
						end)

						local Frame3 = arg.make("Frame", {
							Name = "ExportPage",
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							Size = UDim2.new(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
							LayoutOrder = 2,
							Visible = false,
						}, scrollingFrame4)

						arg.make("UIListLayout", { Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, Frame3)
						local Frame4 = arg.make("Frame", { Name = "CodeRow", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 36), LayoutOrder = 1 }, Frame3)
						textBox.Parent = Frame4
						textBox.Position = UDim2.new(0, 0, 0, 0)
						textBox.Size = UDim2.new(1, -108, 1, 0)
						textBox.BackgroundColor3 = arg.CHIP
						textBox.Font = Enum.Font.Gotham
						textBox.TextSize = 12
						textBox.TextXAlignment = Enum.TextXAlignment.Left
						textBox.PlaceholderText = "Paste a profile code"
						arg.make("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12) }, textBox)
						arg.corner(textBox, 8)
						textBox.ClipsDescendants = true
						textBox.TextWrapped = false
						textBox.TextTruncate = Enum.TextTruncate.AtEnd
						textBox.TextYAlignment = Enum.TextYAlignment.Center
						textButton18.Parent = Frame4
						textButton18.Position = UDim2.new(1, -100, 0, 0)
						textButton18.Size = UDim2.new(0, 100, 1, 0)
						arg.button(textButton18, true)
						textButton18.TextXAlignment = Enum.TextXAlignment.Center
						textButton18.TextYAlignment = Enum.TextYAlignment.Center
						textButton18.TextWrapped = false
						textButton18.TextTruncate = Enum.TextTruncate.AtEnd

						arg.make("TextLabel", {
							Name = "ExportHint",
							BackgroundTransparency = 1,
							Size = UDim2.new(1, 0, 0, 0),
							AutomaticSize = Enum.AutomaticSize.Y,
							LayoutOrder = 2,
							Font = Enum.Font.Gotham,
							TextSize = 11,
							TextColor3 = tbl14.MutedText,
							TextWrapped = true,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = "Paste a code and press Load to save it as a profile. Generate code copies your current settings.",
						}, Frame3)

						local Frame5 = arg.make("Frame", { Name = "ActionRow", BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 36), LayoutOrder = 3 }, scrollingFrame4)
						textButton17.Parent = Frame5
						textButton17.Position = UDim2.new(0, 0, 0, 0)
						textButton17.Size = UDim2.new(0.5, -4, 1, 0)
						arg.button(textButton17, false)

						textButton19.Parent = Frame5
						textButton19.Position = UDim2.new(0.5, 4, 0, 0)
						textButton19.Size = UDim2.new(0.5, -4, 1, 0)
						arg.button(textButton19, false)
						local kamuiProfileIcons = _G.KAMUI_ProfileIcons or {}

						local function fn35(arg2, arg3)
							local v42 = arg2
							local v43 = arg3
							local match = tostring(v43 or ""):match("%d+")

							if match then
								local n62 = 14
								local n63 = 6

								local Frame6 = arg.make("Frame", {
									Name = "IconRow",
									BackgroundTransparency = 1,
									BorderSizePixel = 0,
									Active = false,
									Size = UDim2.new(1, 0, 1, 0),
									ZIndex = v42.ZIndex + 1,
								}, v42)

								local ImageLabel = arg.make("ImageLabel", {
									Name = "BtnIcon",
									BackgroundTransparency = 1,
									BorderSizePixel = 0,
									Size = UDim2.new(0, 14, 0, 14),
									ImageColor3 = tbl14.Text,
									Active = false,
									ZIndex = v42.ZIndex + 1,
								}, Frame6)

								_G.KAMUI_SetImage(ImageLabel, match)

								local TextLabel2 = arg.make("TextLabel", {
									Name = "BtnText",
									BackgroundTransparency = 1,
									BorderSizePixel = 0,
									TextWrapped = false,
									TextXAlignment = Enum.TextXAlignment.Left,
									TextYAlignment = Enum.TextYAlignment.Center,
									ZIndex = v42.ZIndex + 1,
								}, Frame6)

								TextLabel2:SetAttribute("KamuiKeepFont", true)
								local text = v42.Text

								local function fn36()
									if v42.Text ~= "" then
										text = v42.Text
										v42.Text = ""
									end

									TextLabel2.Text = text
									TextLabel2.Font = v42.Font
									TextLabel2.TextSize = v42.TextSize
									TextLabel2.TextColor3 = v42.TextColor3
									local n67 = #text * v42.TextSize * 0.55

									local function fn37()
										local TextService = game:GetService("TextService")
										return TextService:GetTextSize(text, v42.TextSize, v42.Font, Vector2.new(10000, 1000))
									end

									local ok, result = pcall(fn37)

									if ok then
										if result then
											n67 = result.X
										end
									end

									local n69 = math.ceil(n67) + 2
									local n70 = -math.floor((n62 + n63 + n69) / 2)
									ImageLabel.Position = UDim2.new(0.5, n70, 0.5, -n62 / 2)
									TextLabel2.Position = UDim2.new(0.5, n70 + n62 + n63, 0, 0)
									TextLabel2.Size = UDim2.new(0, n69, 1, 0)
								end

								v42.TextTransparency = 1
								fn36()

								for _, v44 in ipairs({ "Text", "Font", "TextSize", "TextColor3" }) do
									v42:GetPropertyChangedSignal(v44):Connect(fn36)
								end

								return 221448640
							end

							return 221448640
						end

						fn35(textButton17, kamuiProfileIcons.Copy)
						fn35(textButton19, kamuiProfileIcons.Refresh)

						local function fn36(arg2)
							Frame2.Visible = arg2 == "Saved"
							Frame3.Visible = arg2 == "Export"

							for k, v42 in pairs(tbl17) do
								local flag11 = k == arg2
								local v43 = TweenService
								local create = TweenService.Create
								local tweenInfo = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
								local tbl18 = {}
								local backgroundTransparency

								if flag11 then
									backgroundTransparency = 0
								else
									backgroundTransparency = 1
								end

								tbl18.BackgroundTransparency = backgroundTransparency
								local text, v44

								if flag11 then
									text = tbl14.Text or tbl14.MutedText
								else
									text = tbl14.MutedText
									tbl18.TextColor3 = text
									v44 = create(v43, v42, tweenInfo, tbl18)
									v44:Play()
									continue
								end

								tbl18.TextColor3 = text
								v44 = create(v43, v42, tweenInfo, tbl18)
								v44:Play()
							end
						end

						local mouseButton1Click = tbl17.Saved.MouseButton1Click

						local v42 = mouseButton1Click
						local connect = mouseButton1Click.Connect

						local function fn37()
							fn36("Saved")
						end

						connect(v42, fn37)
						local mouseButton1Click2 = tbl17.Export.MouseButton1Click
						local v43 = mouseButton1Click2
						local connect2 = mouseButton1Click2.Connect

						local function fn38()
							fn36("Export")
						end

						connect2(v43, fn38)

						textButton17.MouseButton1Click:Connect(function()
							fn36("Export")
						end)

						fn36("Saved")
					end

					do
						local function kamuiBuildSkills(arg)
							local v42 = scrollingFrame5
							v42.CanvasSize = UDim2.new(0, 0, 0, 200)
							v42.ScrollBarThickness = 2
							v42.ScrollBarImageColor3 = tbl14.Red
							textLabel2.Visible = false

							local Frame = arg.make("Frame", {
								Name = "SkillsWrap",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 4, 0, 2),
								Size = UDim2.new(1, -12, 0, 190),
							}, scrollingFrame5)

							local TextLabel = arg.make("TextLabel", {
								Name = "SectionHeading",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 0, 0, 0),
								Size = UDim2.new(0.5, 0, 0, 22),
								Font = Enum.Font.GothamMedium,
								TextSize = 11,
								TextColor3 = arg.HEAD,
								Text = "SKILLS COLOR",
								TextXAlignment = Enum.TextXAlignment.Left,
								TextYAlignment = Enum.TextYAlignment.Center,
							}, Frame)

							arg.make("UIPadding", { PaddingLeft = UDim.new(0, 4) }, TextLabel)

							local Frame2 = arg.make("Frame", {
								Name = "StatusPill",
								BackgroundColor3 = arg.CHIP,
								BorderSizePixel = 0,
								Position = UDim2.new(1, -96, 0, 1),
								Size = UDim2.new(0, 96, 0, 20),
							}, Frame)

							arg.corner(Frame2, 10)
							arg.stroke(Frame2, arg.LINE)

							local Frame3 = arg.make("Frame", {
								Name = "Dot",
								BackgroundColor3 = arg.HEAD,
								BorderSizePixel = 0,
								Position = UDim2.new(0, 10, 0.5, -3),
								Size = UDim2.new(0, 6, 0, 6),
							}, Frame2)

							arg.corner(Frame3, 3)

							local TextLabel2 = arg.make("TextLabel", {
								Name = "StatusText",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 22, 0, 0),
								Size = UDim2.new(1, -26, 1, 0),
								Font = Enum.Font.Gotham,
								TextSize = 11,
								TextColor3 = tbl14.MutedText,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = "Not applied",
							}, Frame2)

							local Frame4 = arg.make("Frame", {
								Name = "ColorCard",
								BackgroundColor3 = arg.PANEL,
								BorderSizePixel = 0,
								Position = UDim2.new(0, 0, 0, 26),
								Size = UDim2.new(1, 0, 0, 120),
							}, Frame)

							arg.corner(Frame4, 10)

							arg.stroke(Frame4, arg.LINE)
							frame2:SetAttribute("KamuiSkinned", true)
							frame2.Size = UDim2.new(0, 92, 0, 74)
							frame2.Position = UDim2.new(0, 12, 0, 14)
							frame2.Parent = Frame4
							arg.corner(frame2, 8)
							local uiStroke3 = frame2:FindFirstChildOfClass("UIStroke")

							if uiStroke3 then
								uiStroke3.Color = arg.LINE
							end

							textLabel3.Parent = Frame4
							textLabel3.Visible = false

							local TextLabel3 = arg.make("TextLabel", {
								Name = "HexValue",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 94),
								Size = UDim2.new(0, 92, 0, 14),
								Font = Enum.Font.RobotoMono,
								TextSize = 11,
								TextColor3 = tbl14.Text,
								Text = "",
							}, Frame4)

							local function fn34()
								local backgroundColor3 = frame2.BackgroundColor3
								TextLabel3.Text = string.format("#%02X%02X%02X", math.floor(backgroundColor3.R * 255 + 0.5), math.floor(backgroundColor3.G * 255 + 0.5), math.floor(backgroundColor3.B * 255 + 0.5))
							end

							frame2:GetPropertyChangedSignal("BackgroundColor3"):Connect(fn34)
							fn34()

							local function fn35()
								local text

								if textLabel3.Text ~= "Applied color" then
									if flag4 then
										text = "Pending"
									else
										text = "Not applied"
									end
								else
									text = "Applied"
								end

								TextLabel2.Text = text
								local v44 = Frame3
								local head

								if text ~= "Applied" then
									head = arg.HEAD
								else
									head = tbl14.BrightRed

									if not head then
										head = arg.HEAD
										v44.BackgroundColor3 = head
										return
									end
								end

								v44.BackgroundColor3 = head
							end

							textLabel3:GetPropertyChangedSignal("Text"):Connect(fn35)
							fn35()
							local tbl17 = {}
							local v44, v45, v46 = ipairs(scrollingFrame5:GetChildren())
							q_1 = 2
							t_1 = geniter({}, v44, v45, v46)
							local t629_370_d1_1 = table.pack(t_1())
							local sort, n60, fn36

							if t629_370_d1_1[1] then
								local v47 = t629_370_d1_1[3]
								local exitTo = nil

								while true do
									if v47:IsA("Frame") then
										exitTo = 1
									else
										local v48 = table.pack(t_1())
										if v48[1] then
											v47 = v48[3]
											continue
										end
									end
									break
								end

								if exitTo == 1 then
									local exitTo3 = nil

									while true do
										local exitTo2

										if v47.Size.X.Offset ~= 210 then
											exitTo2 = nil

											while true do
												local v48 = table.pack(t_1())

												if v48[1] then
													v47 = v48[3]
													if not v47:IsA("Frame") then
														continue
													end
												else
													exitTo2 = 1
												end
												break
											end

											if exitTo2 == 1 then
												exitTo3 = 1
												break
											end
										else
											if v47.Size.Y.Offset ~= 30 then
												exitTo2 = nil

												while true do
													local v48 = table.pack(t_1())

													if v48[1] then
														v47 = v48[3]
														if not v47:IsA("Frame") then
															continue
														end
													else
														exitTo2 = 1
													end
													break
												end

												if exitTo2 == 1 then
													exitTo3 = 1
													break
												else
													continue
												end
											end

											break
										end
									end

									if exitTo3 ~= 1 then
										while true do
											table.insert(tbl17, v47)
											local v48 = table.pack(t_1())

											if v48[1] then
												v47 = v48[3]
												local exitTo4 = nil
												local exitTo5 = nil

												while true do
													if v47:IsA("Frame") then
														exitTo5 = 1
													else
														local v49 = table.pack(t_1())
														if v49[1] then
															v47 = v49[3]
															continue
														end
													end
													break
												end

												if exitTo5 == 1 then
													local exitTo7, exitTo6, exitTo9, exitTo8

													if v47.Size.X.Offset ~= 210 then
														exitTo7 = nil

														while true do
															local v49 = table.pack(t_1())

															if v49[1] then
																v47 = v49[3]
																exitTo6 = nil

																while true do
																	if v47:IsA("Frame") then
																		exitTo6 = 1
																	else
																		local v50 = table.pack(t_1())
																		if v50[1] then
																			v47 = v50[3]
																			continue
																		end
																	end
																	break
																end

																if exitTo6 == 1 then
																	if v47.Size.X.Offset ~= 210 then
																		continue
																	else
																		exitTo7 = 1
																		break
																	end
																end
															end
															break
														end

														if exitTo7 == 1 then
															if v47.Size.Y.Offset ~= 30 then
																exitTo9 = nil

																while true do
																	local v49 = table.pack(t_1())

																	if v49[1] then
																		v47 = v49[3]
																		exitTo8 = nil

																		while true do
																			if v47:IsA("Frame") then
																				exitTo8 = 1
																			else
																				local v50 = table.pack(t_1())
																				if v50[1] then
																					v47 = v50[3]
																					continue
																				end
																			end
																			break
																		end

																		if exitTo8 == 1 then
																			if v47.Size.X.Offset ~= 210 then
																				exitTo9 = 1
																				break
																			elseif v47.Size.Y.Offset ~= 30 then
																				continue
																			else
																				exitTo9 = 2
																				break
																			end
																		end
																	end
																	break
																end

																if exitTo9 == 1 then
																	while true do
																		exitTo7 = nil

																		while true do
																			local v49 = table.pack(t_1())

																			if v49[1] then
																				v47 = v49[3]
																				exitTo6 = nil

																				while true do
																					if v47:IsA("Frame") then
																						exitTo6 = 1
																					else
																						local v50 = table.pack(t_1())
																						if v50[1] then
																							v47 = v50[3]
																							continue
																						end
																					end
																					break
																				end

																				if exitTo6 == 1 then
																					if v47.Size.X.Offset ~= 210 then
																						continue
																					else
																						exitTo7 = 1
																						break
																					end
																				end
																			end
																			break
																		end

																		if exitTo7 == 1 then
																			if v47.Size.Y.Offset ~= 30 then
																				exitTo9 = nil

																				while true do
																					local v49 = table.pack(t_1())

																					if v49[1] then
																						v47 = v49[3]
																						exitTo8 = nil

																						while true do
																							if v47:IsA("Frame") then
																								exitTo8 = 1
																							else
																								local v50 = table.pack(t_1())
																								if v50[1] then
																									v47 = v50[3]
																									continue
																								end
																							end
																							break
																						end

																						if exitTo8 == 1 then
																							if v47.Size.X.Offset ~= 210 then
																								exitTo9 = 1
																								break
																							elseif v47.Size.Y.Offset ~= 30 then
																								continue
																							else
																								exitTo9 = 2
																								break
																							end
																						end
																					end
																					break
																				end

																				if exitTo9 == 1 then
																					continue
																				else
																					if exitTo9 == 2 then
																						exitTo4 = 1
																					end

																					break
																				end
																			else
																				exitTo4 = 1
																				break
																			end
																		end

																		break
																	end
																elseif exitTo9 == 2 then
																	exitTo4 = 1
																end
															else
																exitTo4 = 1
															end
														end
													elseif v47.Size.Y.Offset ~= 30 then
														exitTo9 = nil

														while true do
															local v49 = table.pack(t_1())

															if v49[1] then
																v47 = v49[3]
																exitTo8 = nil

																while true do
																	if v47:IsA("Frame") then
																		exitTo8 = 1
																	else
																		local v50 = table.pack(t_1())
																		if v50[1] then
																			v47 = v50[3]
																			continue
																		end
																	end
																	break
																end

																if exitTo8 == 1 then
																	if v47.Size.X.Offset ~= 210 then
																		exitTo9 = 1
																		break
																	elseif v47.Size.Y.Offset ~= 30 then
																		continue
																	else
																		exitTo9 = 2
																		break
																	end
																end
															end
															break
														end

														if exitTo9 == 1 then
															while true do
																exitTo7 = nil
																local exitTo10 = nil

																while true do
																	local v49 = table.pack(t_1())

																	if v49[1] then
																		v47 = v49[3]
																		exitTo6 = nil

																		while true do
																			if v47:IsA("Frame") then
																				exitTo6 = 1
																			else
																				local v50 = table.pack(t_1())
																				if v50[1] then
																					v47 = v50[3]
																					continue
																				end
																			end
																			break
																		end

																		if exitTo6 == 1 then
																			if v47.Size.X.Offset == 210 then
																				exitTo10 = 2
																				break
																			end
																		else
																			exitTo10 = 1
																			break
																		end
																	else
																		break
																	end
																end

																if exitTo10 == 1 then
																	if exitTo7 == 1 then
																		if v47.Size.Y.Offset ~= 30 then
																			exitTo9 = nil

																			while true do
																				local v49 = table.pack(t_1())

																				if v49[1] then
																					v47 = v49[3]
																					exitTo8 = nil

																					while true do
																						if v47:IsA("Frame") then
																							exitTo8 = 1
																						else
																							local v50 = table.pack(t_1())
																							if v50[1] then
																								v47 = v50[3]
																								continue
																							end
																						end
																						break
																					end

																					if exitTo8 == 1 then
																						if v47.Size.X.Offset ~= 210 then
																							exitTo9 = 1
																							break
																						elseif v47.Size.Y.Offset ~= 30 then
																							continue
																						else
																							exitTo9 = 2
																							break
																						end
																					end
																				end
																				break
																			end

																			if exitTo9 == 1 then
																				continue
																			else
																				if exitTo9 == 2 then
																					exitTo4 = 1
																				end

																				break
																			end
																		else
																			exitTo4 = 1
																			break
																		end
																	end
																elseif exitTo10 == 2 then
																	exitTo7 = 1

																	if exitTo7 == 1 then
																		if v47.Size.Y.Offset ~= 30 then
																			exitTo9 = nil

																			while true do
																				local v49 = table.pack(t_1())

																				if v49[1] then
																					v47 = v49[3]
																					exitTo8 = nil

																					while true do
																						if v47:IsA("Frame") then
																							exitTo8 = 1
																						else
																							local v50 = table.pack(t_1())
																							if v50[1] then
																								v47 = v50[3]
																								continue
																							end
																						end
																						break
																					end

																					if exitTo8 == 1 then
																						if v47.Size.X.Offset ~= 210 then
																							exitTo9 = 1
																							break
																						elseif v47.Size.Y.Offset ~= 30 then
																							continue
																						else
																							exitTo9 = 2
																							break
																						end
																					end
																				end
																				break
																			end

																			if exitTo9 == 1 then
																				continue
																			else
																				if exitTo9 == 2 then
																					exitTo4 = 1
																				end

																				break
																			end
																		else
																			exitTo4 = 1
																			break
																		end
																	end
																elseif exitTo7 == 1 then
																	if v47.Size.Y.Offset ~= 30 then
																		exitTo9 = nil

																		while true do
																			local v49 = table.pack(t_1())

																			if v49[1] then
																				v47 = v49[3]
																				exitTo8 = nil

																				while true do
																					if v47:IsA("Frame") then
																						exitTo8 = 1
																					else
																						local v50 = table.pack(t_1())
																						if v50[1] then
																							v47 = v50[3]
																							continue
																						end
																					end
																					break
																				end

																				if exitTo8 == 1 then
																					if v47.Size.X.Offset ~= 210 then
																						exitTo9 = 1
																						break
																					elseif v47.Size.Y.Offset ~= 30 then
																						continue
																					else
																						exitTo9 = 2
																						break
																					end
																				end
																			end
																			break
																		end

																		if exitTo9 == 1 then
																			continue
																		else
																			if exitTo9 == 2 then
																				exitTo4 = 1
																			end

																			break
																		end
																	else
																		exitTo4 = 1
																		break
																	end
																end

																break
															end
														elseif exitTo9 == 2 then
															exitTo4 = 1
														end
													else
														exitTo4 = 1
													end
												end

												if exitTo4 == 1 then
													continue
												end
											end
											break
										end
									end
								end
							end
							t_1 = t_0
							h_1 = h_0
							E_1 = E_0
							q_1 = q_0
							sort = table.sort

							fn36 = function(arg2, arg3)
								return arg2.Position.Y.Offset < arg3.Position.Y.Offset
							end

							sort(tbl17, fn36)
							local v47, v48, v49 = ipairs(tbl17)
							q_1 = 2
							t_1 = geniter({}, v47, v48, v49)

							for k, v50 in v47, v48, v49 do
								v50.Parent = Frame4
								v50.Position = UDim2.new(0, 116, 0, 14 + (k - 1) * 30)
								v50.Size = UDim2.new(1, -128, 0, 22)

								for _, child in ipairs(v50:GetChildren()) do
									if child:IsA("TextLabel") then
										child.Position = UDim2.new(0, 0, 0, 0)
										child.Size = UDim2.new(0, 14, 1, 0)
										child.Font = Enum.Font.GothamMedium
										child.TextSize = 12
										child.TextColor3 = tbl14.MutedText
									elseif child:IsA("TextBox") then
										child.BackgroundTransparency = 1
										child.Size = UDim2.new(0, 30, 1, 0)
										child.Position = UDim2.new(1, -30, 0, 0)
										child.TextXAlignment = Enum.TextXAlignment.Right
										child.Font = Enum.Font.RobotoMono
										child.TextSize = 11
										child.TextColor3 = tbl14.MutedText
										local uiStroke4 = child:FindFirstChildOfClass("UIStroke")

										if uiStroke4 then
											uiStroke4.Enabled = false
										end
									elseif child:IsA("Frame") then
										if child:GetAttribute("KamuiNoDrag") then
											child.Position = UDim2.new(0, 22, 0.5, -4)
											child.Size = UDim2.new(1, -60, 0, 8)
											child.BackgroundColor3 = Color3.new(0.14901961, 0.14901961, 0.16078432)
											arg.corner(child, 4)
											local frame13 = child:FindFirstChildOfClass("Frame")

											if frame13 then
												arg.corner(frame13, 4)
											end
										end
									end
								end
							end

							t_1 = t_0
							h_1 = h_0
							E_1 = E_0
							q_1 = q_0
							local match = tostring((_G.KAMUI_ProfileIcons or {}).Refresh or ""):match("%d+")
							local flag11 = match ~= nil and _G.KAMUI_SetImage ~= nil
							textButton.Parent = Frame
							textButton.Position = UDim2.new(0, 0, 0, 154)
							textButton2.Parent = Frame

							if flag11 then
								textButton.Size = UDim2.new(1, -48, 0, 36)
								textButton2.Position = UDim2.new(1, -40, 0, 154)
								textButton2.Size = UDim2.new(0, 40, 0, 36)
								arg.button(textButton, true)
								arg.button(textButton2, false)

								local function fn37()
									if textButton2.Text ~= "" then
										textButton2.Text = ""
										return
									end
								end

								fn37()
								textButton2:GetPropertyChangedSignal("Text"):Connect(fn37)

								local ImageLabel = arg.make("ImageLabel", {
									Name = "ResetIcon",
									BackgroundTransparency = 1,
									BorderSizePixel = 0,
									AnchorPoint = Vector2.new(0.5, 0.5),
									Position = UDim2.new(0.5, 0, 0.5, 0),
									Size = UDim2.new(0, 16, 0, 16),
									ImageColor3 = tbl14.Text,
									Active = false,
									ZIndex = textButton2.ZIndex + 1,
								}, textButton2)

								_G.KAMUI_SetImage(ImageLabel, match)
								local mouseButton1Click = textButton2.MouseButton1Click
								local v50 = mouseButton1Click
								local connect = mouseButton1Click.Connect

								local function fn38()
									ImageLabel.Rotation = 0
									TweenService:Create(ImageLabel, TweenInfo.new(0.45, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Rotation = -360 }):Play()
								end

								connect(v50, fn38)
								return
							end

							textButton.Size = UDim2.new(0.5, -4, 0, 36)
							textButton2.Position = UDim2.new(0.5, 4, 0, 154)
							textButton2.Size = UDim2.new(0.5, -4, 0, 36)
							arg.button(textButton, true)
							arg.button(textButton2, false)
						end

						_G.KAMUI_BuildSkills = kamuiBuildSkills
					end
				end

				do
					local function kamuiBuildOthers(arg)
						local v42 = scrollingFrame6
						arg.setupPage(v42)
						local chip = arg.CHIP
						local line = arg.LINE
						local color2 = Color3.new(1, 1, 1)

						local function fn34(arg3, arg4, parent)
							local v43 = arg.make(arg3, arg4, nil)
							v43:SetAttribute("KamuiSkinned", true)
							v43.Parent = parent
							return 278604702, v43
						end

						local frame13, v43 = fn34("Frame", {
							Name = "OthersDashboard",
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							Size = UDim2.new(1, 0, 0, 329),
							LayoutOrder = arg.nextOrder(v42),
						}, v42)

						local function fn35(arg2, arg3, arg5, text)
							local frame14, v44 = fn34("Frame", { Name = arg2, Position = arg3, Size = arg5, BorderSizePixel = 0, BackgroundColor3 = arg.PANEL }, v43)

							arg.corner(v44, 8)
							arg.stroke(v44, line)

							local tbl17 = {
								Name = "Heading",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 9, 0, 5),
								Size = UDim2.new(1, -18, 0, 16),
							}

							if arg2 then
								tbl17.Font = Enum.Font.GothamMedium
								tbl17.TextSize = 10
								tbl17.TextColor3 = tbl14.MutedText
								tbl17.TextXAlignment = Enum.TextXAlignment.Left
								tbl17.Text = text
								fn34("TextLabel", tbl17, v44)
								return v44
							end

							return v44
						end

						local Performance = fn35("Performance", UDim2.new(0, 0, 0, 0), UDim2.new(0.48, -4, 0, 88), "PERFORMANCE")
						local Visuals = fn35("Visuals", UDim2.new(0, 0, 0, 96), UDim2.new(0.48, -4, 0, 225), "VISUALS")
						local Tools = fn35("Tools", UDim2.new(0.48, 4, 0, 0), UDim2.new(0.52, -4, 0, 140), "TOOLS")

						local function fn36(parent, arg3, arg4, arg5, arg6, arg7)
							local v44 = arg3
							local v45 = arg4
							local v46 = arg5
							local v47 = arg6
							local v48 = arg7
							v44.Parent = parent
							v44.Position = UDim2.new(0, 0, 0, v48)
							v44.Size = UDim2.new(1, 0, 0, 28)
							arg.flatten(v44)
							v44:SetAttribute("KamuiSkinned", true)
							v45.Text = v47
							v45.Position = UDim2.new(0, 9, 0, 0)
							v45.Size = UDim2.new(1, -58, 1, 0)
							v45.Font = Enum.Font.GothamMedium
							v45.TextSize = 11
							v45.TextScaled = true
							v45.TextXAlignment = Enum.TextXAlignment.Left
							v45.TextTruncate = Enum.TextTruncate.AtEnd
							local uiTextSizeConstraint = v45:FindFirstChildOfClass("UITextSizeConstraint") or Instance.new("UITextSizeConstraint")
							uiTextSizeConstraint.MinTextSize = 8
							uiTextSizeConstraint.MaxTextSize = 11
							uiTextSizeConstraint.Parent = v45
							arg.switch(v46)
							v46.Size = UDim2.new(0, 48, 1, 0)
							v46.Position = UDim2.new(1, -48, 0, 0)
						end

						fn36(Performance, frame3, textLabel4, textButton3, "FPS boost", 20)

						local textButton20, v44 = fn34("TextButton", {
							Name = "FPSCustomize",
							Position = UDim2.new(0, 0, 0, 53),
							Size = UDim2.new(1, 0, 0, 28),
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							AutoButtonColor = false,
							Text = "",
						}, Performance)

						fn34("TextLabel", {
							BackgroundTransparency = 1,
							Position = UDim2.new(0, 9, 0, 0),
							Size = UDim2.new(1, -65, 1, 0),
							Font = Enum.Font.GothamMedium,
							TextSize = 10,
							TextColor3 = tbl14.Text,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = "Customize",
						}, v44)

						local textLabel9, v45 = fn34("TextLabel", {
							BackgroundColor3 = chip,
							BorderSizePixel = 0,
							AnchorPoint = Vector2.new(1, 0.5),
							Position = UDim2.new(1, -8, 0.5, 0),
							Size = UDim2.new(0, 52, 0, 22),
							Font = Enum.Font.GothamMedium,
							TextSize = 10,
							TextColor3 = tbl14.Text,
							Text = "Open",
						}, v44)

						arg.corner(v45, 6)
						local v46 = arg.card(v42, "FPS boost / Customize")
						local tbl17 = {}

						local function fn37(arg2, arg3, arg4)
							local textButton21, v47 = fn34("TextButton", { Text = "", AutoButtonColor = false, BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
							arg.addRow(v46, v47, arg.ROW)

							fn34("TextLabel", {
								Name = "RowLabel",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 0),
								Size = UDim2.new(1, -100, 1, 0),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = arg2,
							}, v47)

							local frame14, v48 = fn34("Frame", {
								BorderSizePixel = 0,
								AnchorPoint = Vector2.new(1, 0.5),
								Position = UDim2.new(1, -12, 0.5, 0),
								Size = UDim2.new(0, 36, 0, 20),
							}, v47)

							arg.corner(v48, 10)
							local frame15, v49 = fn34("Frame", { BorderSizePixel = 0, Size = UDim2.new(0, 14, 0, 14) }, v48)
							arg.corner(v49, 7)

							local function fn38()
								local flag11 = tbl5[arg3] == true

								if arg4 then
									flag11 = not flag11
								end

								local v50 = v48
								local red

								if flag11 then
									red = tbl14.Red or Color3.new(0.16470589, 0.16470589, 0.1764706)
								else
									red = Color3.new(0.16470589, 0.16470589, 0.1764706)
								end

								v50.BackgroundColor3 = red
								local v51 = v49
								local color3

								if flag11 then
									color3 = Color3.new(1, 1, 1)
								else
									color3 = Color3.new(0.7411765, 0.72156864, 0.72156864)
								end

								v51.BackgroundColor3 = color3
								local v52 = v49
								local udim2

								if flag11 then
									udim2 = UDim2.new(1, -17, 0.5, -7)
								else
									udim2 = UDim2.new(0, 3, 0.5, -7)
								end

								v52.Position = udim2
							end

							fn38()
							local mouseButton1Click = v47.MouseButton1Click
							local v50 = mouseButton1Click
							local connect = mouseButton1Click.Connect

							local function fn39()
								if fn32() then
									tbl5.set(arg3, not tbl5[arg3])
									fn38()
									return
								end
							end

							connect(v50, fn39)
							tbl17[#tbl17 + 1] = v47
						end

						fn37("Hide textures", "keepTextures", true)
						fn37("Shadows", "keepShadows", false)
						fn37("Trees", "hideTrees", true)
						fn37("Walls", "hideWalls", true)
						local flag11 = false

						local function fn38(visible)
							flag11 = visible

							for _, v47 in ipairs(tbl17) do
								v47.Visible = visible
							end

							local v47 = v45
							local text

							if visible then
								text = "Close"
							else
								text = "Open"
							end

							v47.Text = text
						end

						v44.MouseButton1Click:Connect(function()
							fn38(not flag11)
						end)

						fn38(false)
						fn36(Visuals, frame4, textLabel5, textButton4, "Death counter notifier", 20)
						fn36(Visuals, frame5, textLabel6, textButton5, "Evasive counter", 49)

						fn36(Visuals, frame6, textLabel7, textButton6, "Headless & Korblox", 78)

						fn34("Frame", {
							Name = "Divider",
							BackgroundColor3 = arg.DIV,
							BorderSizePixel = 0,
							Position = UDim2.new(0, 9, 0, 48),
							Size = UDim2.new(1, -18, 0, 1),
						}, Visuals)

						fn34("TextLabel", {
							Name = "AvatarSpooferTitle",
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							Position = UDim2.new(0, 9, 0, 112),
							Size = UDim2.new(1, -18, 0, 16),
							Font = Enum.Font.GothamMedium,
							TextSize = 11,
							TextColor3 = tbl14.Text,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = "Avatar spoofer",
						}, Visuals)

						fn34("TextLabel", {
							Name = "AvatarSpooferHint",
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							Position = UDim2.new(0, 9, 0, 129),
							Size = UDim2.new(1, -18, 0, 22),
							Font = Enum.Font.Gotham,
							TextSize = 9,
							TextColor3 = tbl14.MutedText,
							TextXAlignment = Enum.TextXAlignment.Left,
							TextYAlignment = Enum.TextYAlignment.Top,
							TextWrapped = true,
							Text = "Copy an avatar by username or user ID",
						}, Visuals)

						local textBox2, v47 = fn34("TextBox", {
							Name = "AvatarSpooferInput",
							BackgroundColor3 = chip,
							BorderSizePixel = 0,
							Position = UDim2.new(0, 9, 0, 155),
							Size = UDim2.new(1, -18, 0, 27),
							Font = Enum.Font.Gotham,
							TextSize = 10,
							TextColor3 = tbl14.Text,
							PlaceholderColor3 = tbl14.MutedText,
							PlaceholderText = "Username or user ID",
							ClearTextOnFocus = false,
							Text = "",
							TextXAlignment = Enum.TextXAlignment.Left,
						}, Visuals)

						arg.corner(v47, 6)
						arg.stroke(v47, line)
						arg.make("UIPadding", { PaddingLeft = UDim.new(0, 7), PaddingRight = UDim.new(0, 7) }, v47)

						local textButton21, v48 = fn34("TextButton", {
							Name = "ApplyAvatar",
							Text = "Apply",
							AutoButtonColor = false,
							BorderSizePixel = 0,
							Position = UDim2.new(0, 9, 0, 189),
							Size = UDim2.new(0.5, -12, 0, 27),
						}, Visuals)

						arg.button(v48, true)

						local textButton22, v50 = fn34("TextButton", {
							Name = "RestoreAvatar",
							Text = "Restore",
							AutoButtonColor = false,
							BorderSizePixel = 0,
							Position = UDim2.new(0.5, 3, 0, 189),
							Size = UDim2.new(0.5, -12, 0, 27),
						}, Visuals)

						arg.button(v50, false)

						local v51 = nil
						local v52 = nil

						local tbl18 = {
							Head = true,
							Torso = true,
							["Left Arm"] = true,
							["Right Arm"] = true,
							["Left Leg"] = true,
							["Right Leg"] = true,
							UpperTorso = true,
							LowerTorso = true,
							LeftUpperArm = true,
							LeftLowerArm = true,
							LeftHand = true,
							RightUpperArm = true,
							RightLowerArm = true,
							RightHand = true,
							LeftUpperLeg = true,
							LeftLowerLeg = true,
							LeftFoot = true,
							RightUpperLeg = true,
							RightLowerLeg = true,
							RightFoot = true,
							HumanoidRootPart = true,
						}

						local function fn39()
						end

						local function fn40()
							local v53 = v52
							v52 = nil
							if not v53 then
								return
							end

							if v53.connection then
								v53.connection:Disconnect()
							end

							if v53.renderBinding then
								pcall(function()
									v26:UnbindFromRenderStep(v53.renderBinding)
								end)
							end

							if v53.renderConnection then
								v53.renderConnection:Disconnect()
							end

							if v53.model then
								pcall(function()
									v53.model:Destroy()
								end)
							end

							for _, v54 in ipairs(v53.hidden) do
								pcall(function()
									if v54.obj.Parent then
										v54.obj[v54.prop] = v54.value
										return
									end
								end)
							end
						end

						local function fn41(arg2, arg3)
							if arg3 then
								if not arg2.seen[arg3] then
									local tbl19

									if arg3:IsA("BasePart") then
										tbl19 = { "Transparency", "LocalTransparencyModifier" }
									else
										if not arg3:IsA("Decal") then
											if not arg3:IsA("Texture") then
												return
											end
										end

										tbl19 = { "Transparency" }
									end

									arg2.seen[arg3] = true

									for _, v53 in ipairs(tbl19) do
										local ok, result = pcall(function()
											return arg3[v53]
										end)

										if ok then
											arg2.hidden[#arg2.hidden + 1] = { obj = arg3, prop = v53, value = result }

											pcall(function()
												arg3[v53] = 1
											end)
										end
									end

									return
								end
							end
						end

						local function fn42(arg2, arg3)
							local flag12 = false

							if arg3 then
								while arg3 ~= arg2 do
									if arg3:IsA("Tool") then
										return false
									end

									if arg3:IsA("Accessory") or arg3:IsA("Hat") then
										flag12 = true
									end

									local v53 = string.lower(arg3.Name)

									if v53:find("hair", 1, true) or v53:find("wig", 1, true) or v53:find("hat", 1, true) or v53:find("beard", 1, true) or v53:find("cosmetic", 1, true) or v53:find("accessor", 1, true) then
										flag12 = true
									end

									if arg3.Parent == arg2 then
										if arg3:IsA("BasePart") then
											if arg3.Name ~= "HumanoidRootPart" then
												if tbl18[arg3.Name] then
													flag12 = true
												end
											end
										end
									end

									arg3 = arg3.Parent
									if arg3 then
										continue
									end
									break
								end
							end

							local flag13 = arg3 == arg2
							if flag13 then
								return flag12
							end
							return flag13
						end

						local function fn43(arg2, arg3)
							local __fic231, __fis231, __fit231, q_2
							local v53 = arg2
							local v54 = arg3
							local humanoid = v54:FindFirstChildOfClass("Humanoid")
							local tbl19, tbl20, tbl21, v55, v56, v57, n62, v58, v59, v60, v61

							if humanoid then
								local function fn44()
									humanoid.RequiresNeck = false
								end

								pcall(fn44)

								local function fn45()
									humanoid.BreakJointsOnDeath = false
								end

								pcall(fn45)

								pcall(function()
									humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
								end)

								local function fn46()
									humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
								end

								pcall(fn46)

								pcall(function()
									humanoid.EvaluateStateMachine = false
								end)

								local function fn47()
									humanoid.PlatformStand = true
								end

								pcall(fn47)
								tbl19 = {}
								tbl20 = {}
								tbl21 = {}
								v55, v56, v57 = ipairs(v54:GetChildren())
								n62 = 0
								q_1 = 2
								t_1 = geniter({}, v55, v56, v57)

								for _, v62 in v55, v56, v57 do
									if v62:IsA("BasePart") then
										if tbl18[v62.Name] then
											v58 = v53:FindFirstChild(v62.Name)

											if v58 and v58:IsA("BasePart") then
												tbl20[v62] = v58
												local n67 = #tbl19 + 1
												tbl19[n67] = { visual = v62, real = v58, offset = CFrame.new() }

												if v62.Name ~= "HumanoidRootPart" then
													n62 += 1
												end
											else
												v62.Transparency = 1
											end

											if v62.Name == "HumanoidRootPart" then
												v62.Transparency = 1
											end
										end
									end
								end
							else
								tbl19 = {}
								tbl20 = {}
								tbl21 = {}
								v55, v56, v57 = ipairs(v54:GetChildren())
								n62 = 0
								q_1 = 2
								t_1 = geniter({}, v55, v56, v57)

								for _, v62 in v55, v56, v57 do
									if v62:IsA("BasePart") then
										if tbl18[v62.Name] then
											v58 = v53:FindFirstChild(v62.Name)

											if v58 and v58:IsA("BasePart") then
												tbl20[v62] = v58
												tbl19[#tbl19 + 1] = { visual = v62, real = v58, offset = CFrame.new() }

												if v62.Name ~= "HumanoidRootPart" then
													n62 += 1
												end
											else
												v62.Transparency = 1
											end

											if v62.Name == "HumanoidRootPart" then
												v62.Transparency = 1
											end
										end
									end
								end
							end
							t_1 = t_0
							h_1 = h_0
							E_1 = E_0
							q_1 = q_0
							if n62 == 0 then
								return false
							end
							v59, v60, v61 = ipairs(v54:GetChildren())
							q_1 = 2
							t_1 = geniter({}, v59, v60, v61)

							state = 1
							local v62, handle, v63, v64, v65, part1, n63

							while true do
								if state == 1 then
									__fit231, __fis231, __fic231 = v59, v60, v61
									state = 2
								elseif state == 2 then
									local v66
									v66, v62 = (__fit231(__fis231, __fic231))
									__fic231 = v66
									if v66 == nil then
										return
									end
									state = 3
								elseif state == 3 then
									if v62:IsA("Accessory") or v62:IsA("Hat") then
										handle = v62:FindFirstChild("Handle")

										if handle and handle:IsA("BasePart") then
											v63, v64, v65 = ipairs(handle:GetChildren())
											q_2 = 2
											t_2 = geniter({}, v63, v64, v65)
											part1 = nil
											n63 = nil
											state = 4
										else
											state = 2
										end
									else
										state = 2
									end
								elseif state == 4 then
									for _, v66 in v63, v64, v65 do
										if v66:IsA("Weld") then
											if v66.Part0 == handle then
												if tbl20[v66.Part1] then
													part1 = v66.Part1
													n63 = v66.C1 * v66.C0:Inverse()
													break
												elseif v66.Part1 == handle then
													if tbl20[v66.Part0] then
														part1 = v66.Part0
														n63 = v66.C0 * v66.C1:Inverse()
														break
													else
														part1 = nil
														n63 = nil
													end
												else
													part1 = nil
													n63 = nil
												end
											elseif v66.Part1 == handle then
												if tbl20[v66.Part0] then
													part1 = v66.Part0
													n63 = v66.C0 * v66.C1:Inverse()
													break
												else
													part1 = nil
													n63 = nil
												end
											else
												part1 = nil
												n63 = nil
											end
										else
											part1 = nil
											n63 = nil
										end
									end

									t_2 = t_1
									h_2 = h_1
									E_2 = E_1
									q_2 = q_1
									local v66, v67, v68, cframe, n64, v69, v70, v71

									if part1 then
										if n63 then
											v66, v67, v68 = ipairs(v62:GetDescendants())
											q_2 = 2
											t_2 = geniter({}, v66, v67, v68)

											for _, v72 in v66, v67, v68 do
												if v72:IsA("BasePart") then
													if v72 == handle then
														cframe = CFrame.new() or handle.CFrame:ToObjectSpace(v72.CFrame)
													else
														cframe = handle.CFrame:ToObjectSpace(v72.CFrame)
														n64 = #tbl19 + 1
														tbl19[n64] = { visual = v72, real = tbl20[part1], offset = n63 * cframe }
														continue
													end

													n64 = #tbl19 + 1
													tbl19[n64] = { visual = v72, real = tbl20[part1], offset = n63 * cframe }
												end
											end
										else
											v69, v70, v71 = ipairs(v62:GetDescendants())
											q_2 = 2
											t_2 = geniter({}, v69, v70, v71)

											for _, v72 in v69, v70, v71 do
												if v72:IsA("BasePart") then
													v72.Transparency = 1
												end
											end
										end
									else
										local v72, v73, v74 = ipairs(handle:GetChildren())
										q_2 = 2
										t_2 = geniter({}, v72, v73, v74)

										for _, v75 in v72, v73, v74 do
											if v75:IsA("Attachment") then
												for k in pairs(tbl20) do
													local v76 = k:FindFirstChild(v75.Name)

													if v76 then
														if v76:IsA("Attachment") then
															n63 = v76.CFrame * v75.CFrame:Inverse()
															part1 = k
															break
														end
													end
												end

												if not part1 then
													continue
												end
											else
												continue
											end

											break
										end

										t_2 = t_1
										h_2 = h_1
										E_2 = E_1
										q_2 = q_1

										if part1 and n63 then
											v66, v67, v68 = ipairs(v62:GetDescendants())
											q_2 = 2
											t_2 = geniter({}, v66, v67, v68)

											for _, v75 in v66, v67, v68 do
												if v75:IsA("BasePart") then
													if v75 == handle then
														cframe = CFrame.new() or handle.CFrame:ToObjectSpace(v75.CFrame)
													else
														cframe = handle.CFrame:ToObjectSpace(v75.CFrame)
														n64 = #tbl19 + 1
														tbl19[n64] = { visual = v75, real = tbl20[part1], offset = n63 * cframe }
														continue
													end

													n64 = #tbl19 + 1
													tbl19[n64] = { visual = v75, real = tbl20[part1], offset = n63 * cframe }
												end
											end
										else
											v69, v70, v71 = ipairs(v62:GetDescendants())
											q_2 = 2
											t_2 = geniter({}, v69, v70, v71)

											for _, v75 in v69, v70, v71 do
												if v75:IsA("BasePart") then
													v75.Transparency = 1
												end
											end
										end
									end
									t_2 = t_1
									h_2 = h_1
									E_2 = E_1
									q_2 = q_1
									local v72 = table.pack(t_1())
									if not v72[1] then
										return
									end
									v62 = v72[3]

									state = 3
								end
							end

							t_1 = t_0
							h_1 = h_0
							E_1 = E_0
							q_1 = q_0
							local v66, v67, v68 = ipairs(v54:GetDescendants())
							q_1 = 2
							t_1 = geniter({}, v66, v67, v68)

							for _, v69 in v66, v67, v68 do
								if v69:IsA("LuaSourceContainer") or v69:IsA("JointInstance") or v69:IsA("WeldConstraint") then
									v69:Destroy()
								elseif v69:IsA("BasePart") then
									v69.Anchored = true
									v69.CanCollide = false
									v69.CanTouch = false
									v69.CanQuery = false
									v69.Massless = true
									tbl21[#tbl21 + 1] = v69
								end
							end

							t_1 = t_0
							h_1 = h_0
							E_1 = E_0
							q_1 = q_0
							local currentCamera = Workspace.CurrentCamera

							if currentCamera then
								v54.Name = "KamuiAvatarVisual"
								v54.Parent = currentCamera
								return true, tbl19, tbl21
							else
								return false
							end
						end

						local function fn44(arg2, arg3)
							local v53 = arg2
							local v54 = arg3

							if v54 then
								local humanoid = v54:FindFirstChildOfClass("Humanoid")

								if humanoid then
									local function fn45()
										local function fn46()
											return Players:GetHumanoidDescriptionFromUserIdAsync(v53)
										end

										local ok, result = pcall(fn46)
										local humanoidDescriptionFromUserId

										if ok then
											humanoidDescriptionFromUserId = result
										else
											humanoidDescriptionFromUserId = Players:GetHumanoidDescriptionFromUserId(v53)
										end

										local ok2, result2 = pcall(function()
											return Players:CreateHumanoidModelFromDescriptionAsync(humanoidDescriptionFromUserId, humanoid.RigType)
										end)

										if ok2 then
											return result2
										end
										return Players:CreateHumanoidModelFromDescription(humanoidDescriptionFromUserId, humanoid.RigType)
									end

									local ok, result = pcall(fn45)

									if fn32() then
										if localPlayer.Character == v54 then
											if ok then
												if result then
													if result:IsA("Model") then
														local ok2, result2, result3, result4 = pcall(fn43, v54, result)

														if ok2 then
															if result2 then
																fn40()

																local tbl19 = {
																	character = v54,
																	model = result,
																	hidden = {},
																	seen = {},
																	follow = result3,
																	parts = result4,
																}

																v52 = tbl19
																local v55, v56, v57 = ipairs(v54:GetDescendants())
																t_1 = geniter({}, v55, v56, v57)
																local t215_179_d1_1 = table.pack(t_1())
																local descendantAdded, v58, connect, fn46

																if t215_179_d1_1[1] then
																	local v59 = t215_179_d1_1[3]
																	local exitTo = nil

																	while true do
																		if fn42(v54, v59) then
																			fn41(tbl19, v59)
																			local t212_198_d1_1 = table.pack(t_1())

																			if t212_198_d1_1[1] then
																				v59 = t212_198_d1_1[3]
																			else
																				exitTo = 1
																				break
																			end
																		else
																			local v60 = table.pack(t_1())
																			if v60[1] then
																				v59 = v60[3]
																				continue
																			end
																			break
																		end
																	end

																	if exitTo == 1 then
																		t_1 = t_0
																		descendantAdded = v54.DescendantAdded
																		v58 = descendantAdded
																		connect = descendantAdded.Connect
																	else
																		t_1 = t_0
																		local descendantAdded2 = v54.DescendantAdded
																		v58 = descendantAdded2
																		connect = descendantAdded2.Connect
																	end
																else
																	t_1 = t_0
																	descendantAdded = v54.DescendantAdded
																	v58 = descendantAdded
																	connect = descendantAdded.Connect
																end
																fn46 = function(arg4)
																	if v52 ~= tbl19 then
																		return
																	end

																	if fn42(v54, arg4) then
																		fn41(tbl19, arg4)

																		for _, descendant in ipairs(arg4:GetDescendants()) do
																			if fn42(v54, descendant) then
																				fn41(tbl19, descendant)
																			end
																		end

																		return
																	end
																end

																tbl19.connection = connect(v58, fn46)

																local function fn47()
																	if v52 ~= tbl19 then
																		return
																	end

																	if fn32() then
																		if localPlayer.Character == v54 then
																			local v59, v60, v61 = ipairs(tbl19.hidden)
																			t_1 = geniter({}, v59, v60, v61)
																			local v62 = table.pack(t_1())

																			if v62[1] then
																				local v63 = v62[3]

																				local function fn48()
																					if v63.obj.Parent then
																						if v63.obj[v63.prop] ~= 1 then
																							v63.obj[v63.prop] = 1
																							return
																						end
																						return
																					end
																				end

																				pcall(fn48)

																				while true do
																					local v64 = table.pack(t_1())

																					if v64[1] then
																						local v65 = v64[3]

																						local function fn49()
																							if v65.obj.Parent then
																								if v65.obj[v65.prop] ~= 1 then
																									v65.obj[v65.prop] = 1
																									return
																								end
																								return
																							end
																						end

																						pcall(fn49)
																					else
																						break
																					end
																				end
																			end

																			t_1 = t_0
																			local currentCamera = Workspace.CurrentCamera

																			if currentCamera then
																				if tbl19.model.Parent ~= currentCamera then
																					tbl19.model.Parent = currentCamera
																				end
																			end

																			local v63, v64, v65 = ipairs(tbl19.parts)
																			t_1 = geniter({}, v63, v64, v65)

																			for _, v66 in v63, v64, v65 do
																				if v66.Parent then
																					if not v66.Anchored then
																						v66.Anchored = true
																					end

																					if v66.CanCollide then
																						v66.CanCollide = false
																					end

																					if v66.CanTouch then
																						v66.CanTouch = false
																					end

																					if v66.CanQuery then
																						v66.CanQuery = false
																					end
																				end
																			end

																			t_1 = t_0
																			local v66, v67, v68 = ipairs(tbl19.follow)
																			t_1 = geniter({}, v66, v67, v68)

																			for _, v69 in v66, v67, v68 do
																				if v69.visual.Parent then
																					if v69.real.Parent then
																						v69.visual.CFrame = v69.real.CFrame * v69.offset
																					end
																				end
																			end
																		end

																		return
																	end
																end

																local renderBinding = "KAMUI_AvatarSpoofHide_" .. tostring(skidwareId)

																local function fn48()
																	v26:BindToRenderStep(renderBinding, Enum.RenderPriority.Last.Value + 1, fn47)
																end

																if pcall(fn48) then
																	tbl19.renderBinding = renderBinding
																else
																	tbl19.renderConnection = v26.RenderStepped:Connect(fn47)
																end

																fn47()
																v51 = v53
																fn39()
																return
															end
														end

														local function fn46()
															result:Destroy()
														end

														pcall(fn46)
														fn39()
														return
													end

													fn39()
													return
												end
											end

											fn39()
											return
										end
									end

									if ok then
										if result then
											local function fn46()
												result:Destroy()
											end

											pcall(fn46)
											return
										end
									end

									return
								end
							end

							fn39()
						end

						local function fn45(arg2)
							local str3 = tostring(arg2 or ""):match("^%s*(.-)%s*$"):gsub("^@", "")

							if str3 ~= "" then
								fn39()

								task.spawn(function()
									local num = tonumber(str3)

									if num then
										if not (num <= 0) then
											if not (num % 1 ~= 0) then
												if fn32() then
													fn44(num, localPlayer.Character)
													return
												end
												return
											end
										end

										fn39()
										return
									end

									local ok

									ok, num = pcall(function()
										return Players:GetUserIdFromNameAsync(str3)
									end)

									if fn32() then
										if ok then
											if num then
												if fn32() then
													fn44(num, localPlayer.Character)
													return
												end
												return
											end

											fn39()
											return
										end

										fn39()
										return
									end
								end)

								return
							end

							fn39()
						end

						v48.MouseButton1Click:Connect(function()
							if fn32() then
								fn45(v47.Text)
								return
							end
						end)

						v50.MouseButton1Click:Connect(function()
							if fn32() then
								v51 = nil
								fn40()
								fn39()
								return
							end
						end)

						local connection4 = localPlayer.CharacterAdded:Connect(function(character)
							if fn32() then
								fn40()
								local v54 = v51
								if v54 then
									fn39()

									task.spawn(function()
										character:WaitForChild("Humanoid", 10)
										task.wait(1.5)

										if fn32() then
											if localPlayer.Character == character then
												if v51 == v54 then
													fn44(v54, character)
													return
												end
											end
										end
									end)
								end

								return
							end
						end)

						_G.KAMUI_AvatarSpoofCleanup = function()
							v51 = nil
							fn40()

							if connection4 then
								connection4:Disconnect()
								connection4 = nil
								return
							end
						end

						local frame14, v53 = fn34("Frame", {
							Name = "LauncherStorage",
							BackgroundTransparency = 1,
							Visible = false,
							Size = UDim2.new(0, 0, 0, 0),
						}, v43)

						local tbl19 = {}

						local function fn46(arg2, arg3, arg5, arg6)
							local v54 = arg2
							local v55 = arg3

							local v57 = arg5
							local v58 = arg6

							if v57 then
								if v58 then
									v57.Parent = v53
									v58.Parent = Tools

									v58.Name = "Open" .. tostring(#tbl19 + 1)
									v58:SetAttribute("KamuiSkinned", true)
									v58.Position = UDim2.new(0, 9, 0, 98)
									v58.Size = UDim2.new(1, -18, 0, 29)
									v58.Visible = false
									v58.Text = "Open"
									v58.TextSize = 11
									v58.AutoButtonColor = false
									arg.button(v58, true)

									if _G[v55] == nil then
										_G[v55] = UserInputService.TouchEnabled
									end

									tbl19[#tbl19 + 1] = { name = v54, flag = v55, button = v58 }
									return
								end

								return
							end
						end

						fn46("M1 reset & emote dash", "KAMUI_M1Mobile", M1EmoteLauncherPanel, M1EmoteOpenButton)
						fn46("Backdash cancel", "KAMUI_BackdashMobile", BDU.Panel, BDU.Button)
						local kamuiTrueTwistedUI = _G.KAMUI_TrueTwistedUI

						if kamuiTrueTwistedUI then
							fn46("True twisted", "KAMUI_TwistedMobile", kamuiTrueTwistedUI.Panel, kamuiTrueTwistedUI.Button)
						end

						if #tbl19 ~= 0 then
							local n61 = 1

							local textButton23, v54 = fn34("TextButton", {
								Name = "ToolDropdown",
								BackgroundColor3 = chip,
								BorderSizePixel = 0,
								Position = UDim2.new(0, 9, 0, 25),
								Size = UDim2.new(1, -18, 0, 27),
								AutoButtonColor = false,
								Text = "",
								ZIndex = 4,
							}, Tools)

							arg.corner(v54, 6)
							arg.stroke(v54, line)

							local textLabel10, v55 = fn34("TextLabel", {
								Name = "Value",
								BackgroundTransparency = 1,
								Active = false,
								ZIndex = 5,
								Position = UDim2.new(0, 8, 0, 0),
								Size = UDim2.new(1, -29, 1, 0),
								Font = Enum.Font.GothamMedium,
								TextSize = 10,
								TextScaled = true,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = "",
							}, v54)

							arg.make("UITextSizeConstraint", { MinTextSize = 8, MaxTextSize = 10 }, v55)

							local frame15, v56 = fn34("Frame", {
								Name = "Chevron",
								BackgroundTransparency = 1,
								Active = false,
								ZIndex = 5,
								AnchorPoint = Vector2.new(0.5, 0.5),
								Position = UDim2.new(1, -13, 0.5, 0),
								Size = UDim2.new(0, 12, 0, 12),
							}, v54)

							local v57 = v56
							local v58, v59, v60 = ipairs({ { 3.4, 40 }, { 8.6, -40 } })
							t_1 = geniter({}, v58, v59, v60)

							for _, v61 in v58, v59, v60 do
								fn34("Frame", {
									BackgroundColor3 = tbl14.MutedText,
									BorderSizePixel = 0,
									Active = false,
									ZIndex = 6,
									AnchorPoint = Vector2.new(0.5, 0.5),
									Position = UDim2.new(0, v61[1], 0, 5.5),
									Size = UDim2.new(0, 6, 0, 2),
									Rotation = v61[2],
								}, v57)
							end

							t_1 = t_0

							local frame16, v61 = fn34("Frame", {
								Name = "ToolOptions",
								BackgroundColor3 = chip,
								BorderSizePixel = 0,
								Position = UDim2.new(0, 0, 1, 4),
								Size = UDim2.new(1, 0, 0, #tbl19 * 25 + 8),
								Visible = false,
								ZIndex = 10,
							}, v54)

							arg.corner(v61, 7)
							arg.stroke(v61, line)

							local frame17, v62 = fn34("Frame", {
								Name = "PlatformPicker",
								BackgroundColor3 = chip,
								BorderSizePixel = 0,
								Position = UDim2.new(0, 9, 0, 62),
								Size = UDim2.new(1, -18, 0, 28),
							}, Tools)

							arg.corner(v62, 6)
							arg.stroke(v62, line)
							local tbl20 = {}
							local tbl21 = {}
							local tbl22 = {}
							local tbl23 = {}
							local tbl24 = {}
							local v63, v64, v65 = ipairs({ "PC", "Mobile" })
							t_1 = geniter({}, v63, v64, v65)
							local t1119_1059_d1_1 = table.pack(t_1())
							local tbl25, fn47, fn48

							if t1119_1059_d1_1[1] then
								local v66 = t1119_1059_d1_1[2]
								local v67 = t1119_1059_d1_1[3]

								while true do
									local textButton24, v68 = fn34("TextButton", {
										Name = v67,
										BackgroundColor3 = chip,
										BackgroundTransparency = 1,
										BorderSizePixel = 0,
										AutoButtonColor = false,
										Position = UDim2.new((v66 - 1) * 0.5, 2, 0, 2),
										Size = UDim2.new(0.5, -4, 1, -4),
										Text = "",
									}, v62)

									arg.corner(v68, 5)
									local v69 = arg.stroke(v68, tbl14.Red)
									v69.Thickness = 1

									local frame18, v70 = fn34("Frame", {
										Name = v67 .. "Icon",
										BackgroundTransparency = 1,
										BorderSizePixel = 0,
										Active = false,
										AnchorPoint = Vector2.new(0.5, 0.5),
										Position = UDim2.new(0.5, -15, 0.5, 0),
										Size = UDim2.new(0, 17, 0, 16),
									}, v68)

									local tbl26 = {
										Name = "Outline",
										BackgroundTransparency = 1,
										BorderSizePixel = 0,
										Active = false,
										AnchorPoint = Vector2.new(0.5, 0.5),
									}

									local udim2

									if v66 == 1 then
										udim2 = UDim2.new(0.5, 0, 0.5, -2)
									else
										udim2 = UDim2.new(0.5, 0, 0.5, 0)
									end

									tbl26.Position = udim2
									local udim22

									if v66 == 1 then
										udim22 = UDim2.new(0, 13, 0, 9)
									else
										udim22 = UDim2.new(0, 9, 0, 14)
									end

									tbl26.Size = udim22
									local frame19, v71 = fn34("Frame", tbl26, v70)
									arg.corner(v71, 2)
									local v72 = arg.stroke(v71, tbl14.MutedText)
									local tbl27 = {}

									if v66 ~= 1 then
										local frame20, v73 = fn34("Frame", {
											BorderSizePixel = 0,
											Active = false,
											BackgroundColor3 = tbl14.MutedText,
											AnchorPoint = Vector2.new(0.5, 0.5),
											Position = UDim2.new(0.5, 0, 1, -3),
											Size = UDim2.new(0, 2, 0, 2),
										}, v70)

										tbl27[1] = v73
										arg.corner(tbl27[1], 1)
									else
										local frame20, v73 = fn34("Frame", {
											BorderSizePixel = 0,
											Active = false,
											BackgroundColor3 = tbl14.MutedText,
											AnchorPoint = Vector2.new(0.5, 0),
											Position = UDim2.new(0.5, 0, 0, 11),
											Size = UDim2.new(0, 1, 0, 2),
										}, v70)

										tbl27[1] = v73

										local frame21, v74 = fn34("Frame", {
											BorderSizePixel = 0,
											Active = false,
											BackgroundColor3 = tbl14.MutedText,
											AnchorPoint = Vector2.new(0.5, 0),
											Position = UDim2.new(0.5, 0, 0, 13),
											Size = UDim2.new(0, 7, 0, 1),
										}, v70)

										tbl27[2] = v74
									end

									local textLabel11, v73 = fn34("TextLabel", {
										Name = "Label",
										BackgroundTransparency = 1,
										Active = false,
										Position = UDim2.new(0.5, -3, 0, 0),
										Size = UDim2.new(0, 38, 1, 0),
										Font = Enum.Font.GothamMedium,
										TextSize = 10,
										TextColor3 = tbl14.MutedText,
										TextXAlignment = Enum.TextXAlignment.Left,
										Text = v67,
									}, v68)

									tbl20[v66] = v68
									tbl21[v66] = v73
									tbl22[v66] = v69
									tbl23[v66] = v72
									tbl24[v66] = tbl27

									local v74 = table.pack(t_1())

									if v74[1] then
										v66 = v74[2]
										v67 = v74[3]
										continue
									end

									break
								end
							end
							t_1 = t_0
							tbl25 = {}

							fn47 = function()
								v61.Visible = false
								v57.Rotation = 0
							end

							fn48 = function()
								local v68 = tbl19[n61]
								v55.Text = v68.name
								local v69, v70, v71 = ipairs(tbl19)
								q_1 = 2
								t_1 = geniter({}, v69, v70, v71)

								for k, v72 in v69, v70, v71 do
									v72.button.Visible = k == n61
								end

								t_1 = t_0
								h_1 = h_0
								E_1 = E_0
								q_1 = q_0
								local flag12 = _G[v68.flag] == true
								local v72, v73, v74 = ipairs(tbl20)
								q_1 = 2
								t_1 = geniter({}, v72, v73, v74)

								for k, v75 in v72, v73, v74 do
									local enabled = k == 2 == flag12
									local color3

									if enabled then
										color3 = Color3.new(1, 1, 1)
									else
										color3 = tbl14.MutedText
									end

									v75.BackgroundTransparency = 1
									tbl22[k].Color = tbl14.Red
									tbl22[k].Enabled = enabled
									tbl21[k].TextColor3 = color3
									tbl23[k].Color = color3

									for _, v76 in ipairs(tbl24[k]) do
										v76.BackgroundColor3 = color3
									end
								end

								t_1 = t_0
								h_1 = h_0
								E_1 = E_0
								q_1 = q_0
								local v75, v76, v77 = ipairs(tbl25)
								q_1 = 2
								t_1 = geniter({}, v75, v76, v77)

								for k, v78 in v75, v76, v77 do
									v78.BackgroundColor3 = tbl14.DarkRed
									local backgroundTransparency

									if k == n61 then
										backgroundTransparency = 0
									else
										backgroundTransparency = 1
									end

									v78.BackgroundTransparency = backgroundTransparency
									local text

									if k == n61 then
										text = tbl14.Text or tbl14.MutedText
									else
										text = tbl14.MutedText
										v78.TextColor3 = text
										continue
									end

									v78.TextColor3 = text
								end
							end

							local v66, v67, v68 = ipairs(tbl19)
							t_1 = geniter({}, v66, v67, v68)

							for k, v69 in v66, v67, v68 do
								local textButton24, v70 = fn34("TextButton", {
									Name = "ToolOption" .. k,
									BackgroundColor3 = tbl14.DarkRed,
									BorderSizePixel = 0,
									AutoButtonColor = false,
									ZIndex = 11,
									Position = UDim2.new(0, 4, 0, 4 + (k - 1) * 25),
									Size = UDim2.new(1, -8, 0, 24),
									Font = Enum.Font.GothamMedium,
									TextSize = 10,
									TextXAlignment = Enum.TextXAlignment.Left,
									TextTruncate = Enum.TextTruncate.AtEnd,
									Text = v69.name,
								}, v61)

								arg.corner(v70, 5)
								arg.make("UIPadding", { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 4) }, v70)
								tbl25[k] = v70
								local mouseButton1Click = v70.MouseButton1Click
								local v71 = mouseButton1Click
								local connect = mouseButton1Click.Connect

								local function fn49()
									if fn32() then
										n61 = k
										fn47()
										fn48()
										return
									end
								end

								connect(v71, fn49)
							end

							t_1 = t_0
							local v69, v70, v71 = ipairs(tbl20)
							t_1 = geniter({}, v69, v70, v71)
							local t161_1101_d1_1 = table.pack(t_1())

							if t161_1101_d1_1[1] then
								local v72 = t161_1101_d1_1[2]
								local mouseButton1Click = (t161_1101_d1_1[3]).MouseButton1Click
								local v73 = mouseButton1Click
								local connect = mouseButton1Click.Connect

								local function fn49()
									if fn32() then
										_G[tbl19[n61].flag] = v72 == 2
										fn48()
										return
									end
								end

								while true do
									connect(v73, fn49)
									local v74 = table.pack(t_1())

									if v74[1] then
										local v75 = v74[2]
										local mouseButton1Click2 = (v74[3]).MouseButton1Click
										v73 = mouseButton1Click2
										connect = mouseButton1Click2.Connect

										fn49 = function()
											if fn32() then
												_G[tbl19[n61].flag] = v75 == 2
												fn48()
												return
											end
										end
									else
										break
									end
								end
							end

							v54.MouseButton1Click:Connect(function()
								if fn32() then
									v61.Visible = not v61.Visible
									local v72 = v57
									local rotation

									if v61.Visible then
										rotation = 180
									else
										rotation = 0
									end

									v72.Rotation = rotation
									return
								end
							end)

							local function fn49(arg2, arg3)
								local absolutePosition = arg2.AbsolutePosition
								local absoluteSize = arg2.AbsoluteSize
								local flag12 = arg3.X >= absolutePosition.X

								if flag12 then
									flag12 = arg3.X <= absolutePosition.X + absoluteSize.X

									if flag12 then
										flag12 = arg3.Y >= absolutePosition.Y
										if flag12 then
											return arg3.Y <= absolutePosition.Y + absoluteSize.Y
										end
									end
								end

								return flag12
							end

							UserInputService.InputBegan:Connect(function(input)
								if fn32() then
									if v61.Visible then
										if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
											if input.UserInputType ~= Enum.UserInputType.Touch then
												return
											end
										end

										local guiInset = game:GetService("GuiService"):GetGuiInset()
										local vector2 = Vector2.new(input.Position.X, input.Position.Y)

										for _, v73 in ipairs({ vector2, vector2 - guiInset, vector2 + guiInset }) do
											if fn49(v54, v73) or fn49(v61, v73) then
												return
											end
										end

										fn47()
										return
									end

									return
								end
							end)

							local function fn50()
								if v42.Visible then
									return
								end
								fn47()
							end

							v42:GetPropertyChangedSignal("Visible"):Connect(fn50)
							fn48()
							return
						end
					end

					_G.KAMUI_BuildOthers = kamuiBuildOthers
				end

				do
					local n55 = 220756381

					local function kamuiBuildGUI(arg)
						local Frame, Frame11, Frame2, Frame3, Frame4, Frame5, Frame7, Frame8, ScrollingFrame, TextBox, TextBox2, TextLabel
						local v42
						v42 = arg
						local page
						local kamuiGuiTab = _G.KAMUI_GuiTab
						page = kamuiGuiTab and kamuiGuiTab.Page
						if not page then
							return
						end
						v42.setupPage(page)
						local panel
						panel = v42.PANEL
						local chip
						chip = v42.CHIP
						local line
						line = v42.LINE
						local head
						head = v42.HEAD
						local color2
						color2 = Color3.new(1, 1, 1)
						local color3
						color3 = Color3.new(0.16470589, 0.16470589, 0.1764706)
						local color4
						color4 = Color3.new(0.7411765, 0.72156864, 0.72156864)

						local fn34

						fn34 = function(arg2, arg3, arg4, arg5)
							local v43 = v42.make(arg2, arg4, arg5)
							v43:SetAttribute("KamuiSkinned", true)
							return bit32.bxor(arg3, 478646971), v43
						end

						local tbl17, kamuiGuiState, fn35, fn36, fn37, fn38, fn39, tbl18, tbl19, tbl20
						local fn40, fn41, fn42, fn43, flag11, v43, v44, v45

						do
							local function fn44(arg2)
								return math.floor(arg2.R * 255 + 0.5) * 65536 + math.floor(arg2.G * 255 + 0.5) * 256 + math.floor(arg2.B * 255 + 0.5)
							end

							local tbl21 = {}
							local tbl22 = {}

							local v46, v47, v48 = ipairs({
								{ 52, 8, 12 },
								{ 58, 10, 15 },
								{ 80, 0, 8 },
								{ 90, 18, 24 },
								{ 92, 12, 18 },
								{ 100, 12, 20 },
								{ 110, 0, 10 },
								{ 205, 18, 20 },
								{ 215, 12, 22 },
								{ 235, 24, 22 },
								{ 240, 30, 24 },
								{ 255, 24, 30 },
							})

							t_1 = geniter({}, v46, v47, v48)

							for _, v49 in v46, v47, v48 do
								local color5 = Color3.fromRGB(v49[1], v49[2], v49[3])
								local v50, v51, v52 = color5:ToHSV()
								tbl21[fn44(color5)] = { h = v50, s = v51, v = v52 }
							end

							t_1 = t_0
							local v49, v50, v51 = (Color3.new(0.8039216, 0.07058824, 0.078431375)):ToHSV()
							local v52 = fn44(Color3.new(0.8039216, 0.07058824, 0.078431375))
							local v53 = fn44(Color3.new(0.9411765, 0.11764706, 0.09411765))
							local v54 = fn44(Color3.new(0.20392157, 0.03137255, 0.047058824))
							tbl17 = { h = v49, s = v50, v = v51 }
							kamuiGuiState = { h = v49, s = v50, v = v51, rainbow = false, font = "Gotham", speed = 1, phase = 0 }

							local function fn45()
								if isfile("KAMUI_GUI.json") then
									local data = HttpService:JSONDecode(readfile("KAMUI_GUI.json"))

									if type(data) == "table" then
										if type(data.h) == "number" then
											if type(data.s) == "number" then
												if type(data.v) == "number" then
													kamuiGuiState.h = math.clamp(data.h, 0, 1)
													kamuiGuiState.s = math.clamp(data.s, 0, 1)
													kamuiGuiState.v = math.clamp(data.v, 0, 1)
												end
											end
										end

										if type(data.rainbow) == "boolean" then
											kamuiGuiState.rainbow = data.rainbow
										end

										if type(data.font) == "string" then
											kamuiGuiState.font = data.font
										end

										if type(data.speed) == "number" then
											kamuiGuiState.speed = math.clamp(data.speed, 0.25, 3)
										end

										if type(data.al) == "table" then
											_G.KAMUI_ArraylistSaved = data.al
										end

										return
									end
								end
							end

							pcall(fn45)
							_G.KAMUI_GuiState = kamuiGuiState
							local tbl23 = {}
							local tbl24 = {}
							local tbl25 = {}
							local tbl26 = {}

							local function fn46(arg2, arg3)
								if tbl21[arg2] then
									return arg2
								end

								if arg3 then
									if tbl25[arg2] then
										return nil
									end
								end

								local v55 = tbl26[arg2]

								if v55 ~= nil then
									if v55 then
										return v55
									end
									return nil
								end

								local v56 = tbl23[arg2]

								if not v56 then
									E_1 = 1
									h_1 = #tbl24 + 0
									t_1 = 1 - E_1

									while true do
										t_1 = t_1 + E_1

										if t_1 <= h_1 then
											v56 = tbl24[t_1][arg2]
											if not v56 then
												continue
											end
										end
										break
									end

									t_1 = t_0
									h_1 = h_0
									E_1 = E_0
								end

								tbl26[arg2] = v56 or false
								return v56
							end

							local function fn47()
								local h = kamuiGuiState.h
								local s = kamuiGuiState.s
								local v55 = kamuiGuiState.v
								local n60, n61

								if kamuiGuiState.rainbow then
									h = kamuiGuiState.phase % 1
									n60 = math.max(s, 0.7)
									n61 = math.max(v55, 0.85)
								else
									n60 = s
									n61 = v55
								end

								for k, v56 in pairs(tbl21) do
									local n62 = v56.h - v49

									if n62 > 0.5 then
										n62 -= 1
									elseif n62 < -0.5 then
										n62 += 1
									end

									local clamp = math.clamp
									local n63 = v56.v * n61 / v51
									tbl22[k] = Color3.fromHSV((h + n62) % 1, math.clamp(v56.s * n60 / v50, 0, 1), clamp(n63, 0, 1))
								end

								return h, n60, n61
							end

							local tbl27 = {}

							local function fn48(arg2)
								local v55 = arg2
								local className = v55.ClassName
								local tbl28 = tbl27[className]

								if tbl28 == nil then
									if v55:IsA("UIStroke") then
										tbl28 = { "Color" }
									else
										tbl28 = false

										if v55:IsA("GuiObject") then
											tbl28 = { "BackgroundColor3", "BorderColor3" }
											local n61, n62, n63

											if v55:IsA("TextLabel") or v55:IsA("TextButton") then
												n61 = #tbl28 + 1
												tbl28[n61] = "TextColor3"
												n62 = #tbl28 + 1
												tbl28[n62] = "TextStrokeColor3"

												if v55:IsA("TextBox") then
													n63 = #tbl28 + 1
													tbl28[n63] = "PlaceholderColor3"
												end
											elseif v55:IsA("TextBox") then
												tbl28[#tbl28 + 1] = "TextColor3"
												tbl28[#tbl28 + 1] = "TextStrokeColor3"

												if v55:IsA("TextBox") then
													tbl28[#tbl28 + 1] = "PlaceholderColor3"
												end
											end

											if v55:IsA("ImageLabel") or v55:IsA("ImageButton") then
												tbl28[#tbl28 + 1] = "ImageColor3"
											end

											if v55:IsA("ScrollingFrame") then
												tbl28[#tbl28 + 1] = "ScrollBarImageColor3"
											end

											tbl27[className] = tbl28
											return tbl28
										end
									end

									tbl27[className] = tbl28
								end
								if tbl28 then
									return tbl28
								end

								return nil
							end

							local obj = setmetatable({}, { __mode = "k" })

							fn35 = function(arg2)
								local v55 = fn48(arg2)

								if v55 then
									if not (arg2:IsDescendantOf(page) or arg2:GetAttribute("KamuiKeepColor")) then
										for _, v56 in ipairs(v55) do
											if fn46(fn44(arg2[v56]), true) then
												local tbl28 = obj[arg2]

												if not tbl28 then
													tbl28 = {}
													obj[arg2] = tbl28
												end

												tbl28[v56] = true
											end
										end
									end

									return
								end
							end

							fn36 = function()
								local tbl28 = { screenGui }

								if screenGui2.Parent then
									tbl28[#tbl28 + 1] = screenGui2
								end

								local ok, result = pcall(function()
									return game:GetService("CoreGui"):GetChildren()
								end)

								if ok then
									for _, v55 in ipairs(result) do
										if v55 ~= screenGui then
											if v55:IsA("ScreenGui") then
												if v55.Name:find("^KAMUI_") then
													if not v55.Name:find("_Restore$") then
														tbl28[#tbl28 + 1] = v55
													end
												end
											end
										end
									end

									return tbl28
								end

								return tbl28
							end

							fn37 = function()
								local v55, v56, v57 = ipairs(fn36())
								q_1 = 2
								t_1 = geniter({}, v55, v56, v57)

								for _, v58 in v55, v56, v57 do
									for _, descendant in ipairs(v58:GetDescendants()) do
										fn35(descendant)
									end
								end
							end

							fn38 = function()
								local v55, v56, v57 = fn47()
								table.insert(tbl24, 1, tbl23)

								if #tbl24 > 10 then
									table.remove(tbl24)
								end

								tbl23 = {}
								local v58, v59, v60 = pairs(tbl22)
								q_1 = 2
								t_1 = geniter({}, v58, v59, v60)

								for k, v61 in v58, v59, v60 do
									local v62 = fn44(v61)

									if tbl23[v62] == nil then
										tbl23[v62] = k
									end

									if math.max(v61.R, v61.G, v61.B) - math.min(v61.R, v61.G, v61.B) < 0.12 then
										tbl25[v62] = true
									end
								end

								t_1 = t_0
								h_1 = h_0
								E_1 = E_0
								q_1 = q_0
								table.clear(tbl26)
								tbl14.Red = tbl22[v52]

								tbl14.BrightRed = tbl22[v53]
								tbl14.DarkRed = tbl22[v54]
								tbl14.Green = tbl22[v53]
								local v61 = obj
								local v62, v63, v64 = pairs(obj)
								q_1 = 2
								t_1 = geniter({}, v62, v63, v64)

								for k, v65 in v62, v63, v64 do
									local exitTo = nil

									while true do
										if k.Parent then
											for k2 in pairs(v65) do
												local v66 = k[k2]
												local v67 = fn46(fn44(v66), false)

												if v67 then
													local v68 = tbl22[v67]

													if v66 ~= v68 then
														k[k2] = v68
													end
												end
											end

											local t184_231_d1_1 = table.pack(t_1())

											if t184_231_d1_1[1] then
												k = t184_231_d1_1[2]
												v65 = t184_231_d1_1[3]
												continue
											end
										else
											exitTo = 1
										end
										break
									end

									if exitTo == 1 then
										continue
									end
									break
								end

								t_1 = t_0
								h_1 = h_0
								E_1 = E_0
								q_1 = q_0

								if textLabel.Parent then
									if textLabel.TextColor3 ~= tbl14.BrightRed then
										textLabel.TextColor3 = tbl14.BrightRed
									end
								end

								local kamuiBorderSeq = _G.KAMUI_BorderSeq
								local kamuiBorderGradients = _G.KAMUI_BorderGradients

								if kamuiBorderSeq then
									if kamuiBorderGradients then
										local tbl28 = {}
										local v65 = ipairs

										if v61 then
											kamuiBorderSeq = kamuiBorderSeq.Keypoints
										end

										local v66, v67, v68 = v65(kamuiBorderSeq)
										q_1 = 2
										t_1 = geniter({}, v66, v67, v68)

										for k, v69 in v66, v67, v68 do
											tbl28[k] = ColorSequenceKeypoint.new(v69.Time, tbl22[fn44(v69.Value)] or v69.Value)
										end

										t_1 = t_0
										h_1 = h_0
										E_1 = E_0
										q_1 = q_0
										local colorSequence = ColorSequence.new(tbl28)
										local v69, v70, v71 = ipairs(kamuiBorderGradients)
										q_1 = 2
										t_1 = geniter({}, v69, v70, v71)

										for _, v72 in v69, v70, v71 do
											v72.Color = colorSequence
										end

										return v55, v56, v57
									end
								end

								return v55, v56, v57
							end

							local n61 = 453697349

							local tbl28 = {}

							fn39 = function(arg2)
								local result = tbl28[arg2]

								if result == nil then
									local ok

									ok, result = pcall(function()
										return Enum.Font[arg2]
									end)

									if ok then
										result = result or false
									else
										result = false
									end

									tbl28[arg2] = result
								end
								if result then
									return result
								end

								return nil
							end

							tbl18 = {}
							tbl19 = {}

							local v55, v56, v57 = ipairs({
								{ "Gotham", "Gotham", "GothamMedium", "GothamSemibold", "GothamBold" },
								{ "Montserrat", "Montserrat", "MontserratMedium", "MontserratSemiBold", "MontserratBold" },
								{
									"Builder Sans",
									"BuilderSans",
									"BuilderSansMedium",
									"BuilderSansMedium",
									"BuilderSansBold",
								},
								{ "Source Sans", "SourceSans", "SourceSans", "SourceSansSemibold", "SourceSansBold" },
								{ "Ubuntu", "Ubuntu", "Ubuntu", "Ubuntu", "Ubuntu" },
								{ "Roboto", "Roboto", "Roboto", "Roboto", "Roboto" },
								{ "Nunito", "Nunito", "Nunito", "Nunito", "Nunito" },
								{ "Oswald", "Oswald", "Oswald", "Oswald", "Oswald" },
								{ "Josefin Sans", "JosefinSans", "JosefinSans", "JosefinSans", "JosefinSans" },
								{ "Titillium Web", "TitilliumWeb", "TitilliumWeb", "TitilliumWeb", "TitilliumWeb" },
								{ "Arial", "Arial", "Arial", "ArialBold", "ArialBold" },
								{ "Roboto Mono", "RobotoMono", "RobotoMono", "RobotoMono", "RobotoMono" },
								{ "Code", "Code", "Code", "Code", "Code" },
								{ "Highway", "Highway", "Highway", "Highway", "Highway" },
								{ "Jura", "Jura", "Jura", "Jura", "Jura" },
								{ "Michroma", "Michroma", "Michroma", "Michroma", "Michroma" },
								{ "Sci-Fi", "SciFi", "SciFi", "SciFi", "SciFi" },
								{ "Fantasy", "Fantasy", "Fantasy", "Fantasy", "Fantasy" },
							})

							t_1 = geniter({}, v55, v56, v57)

							for _, v58 in v55, v56, v57 do
								if fn39(v58[2]) then
									local tbl29 = { name = v58[1], f = { v58[2], v58[3], v58[4], v58[5] } }
									tbl18[#tbl18 + 1] = tbl29
									tbl19[tbl29.name] = tbl29
								end
							end

							t_1 = t_0

							if not tbl19[kamuiGuiState.font] then
								kamuiGuiState.font = "Gotham"
							end

							tbl20 = {}
							local TextService = game:GetService("TextService")

							local function fn49(arg2)
								local function fn50()
									return TextService:GetTextSize("The quick brown fox jumps over the lazy dog", 12, arg2, Vector2.new(100000, 1000))
								end

								local ok, result = pcall(fn50)

								if ok then
									if result then
										local x = result.X
										if x then
											return x
										end
									end
								end

								return nil
							end

							local v58 = fn49(Enum.Font.Gotham)
							local v59, v60, v61 = ipairs(tbl18)
							t_1 = geniter({}, v59, v60, v61)

							for _, v62 in v59, v60, v61 do
								local n64 = 1

								if v58 then
									if v62.name ~= "Gotham" then
										local v63 = fn49(fn39(v62.f[1]))

										if v63 then
											if v63 > 0 then
												n64 = math.floor(math.clamp(math.sqrt(v58 / v63), 0.8, 1.2) * 20 + 0.5) / 20
											end
										end
									end
								end

								tbl20[v62.name] = n64
							end

							t_1 = t_0
							local obj2 = setmetatable({}, { __mode = "k" })

							local function fn50(arg2)
								local name = arg2.Name

								if name:find("^Gotham") then
									if name:find("Bold") then
										return 4
									end

									if name:find("Semibold") then
										return 3
									end

									if name:find("Medium") then
										return 2
									end
									return 1
								end

								return nil
							end

							fn40 = function(arg2, arg3)
								local v62 = arg2
								local v63 = arg3

								if not v62:IsA("TextLabel") then
									if not v62:IsA("TextButton") then
										if not v62:IsA("TextBox") then
											return
										end
									end
								end

								if v62:GetAttribute("KamuiKeepFont") then
									return
								end
								local v64 = fn50(v62.Font)

								if v64 then
									obj2[v62] = v64
								elseif obj2[v62] == nil then
									obj2[v62] = false
								end

								local v65 = obj2[v62]

								if v65 then
									local gotham = fn39(v63.f[v65]) or fn39(v63.f[1]) or Enum.Font.Gotham

									if v62.Font ~= gotham then
										v62.Font = gotham
									end

									if not v62.TextScaled then
										local attribute = v62:GetAttribute("KamuiBaseSize")
										local attribute2 = v62:GetAttribute("KamuiWantSize")

										if attribute then
											if attribute2 then
												if v62.TextSize ~= attribute2 then
													attribute = v62.TextSize
													v62:SetAttribute("KamuiBaseSize", attribute)
												end
											end
										else
											attribute = v62.TextSize
											v62:SetAttribute("KamuiBaseSize", attribute)
										end

										local v66 = tbl20[v63.name]

										if v66 then
											if v66 ~= 1 then
												attribute = math.max(8, math.floor(attribute * v66 + 0.5))
											else
												attribute = attribute or math.max(8, math.floor(attribute * v66 + 0.5))
											end
										else
											attribute = attribute or math.max(8, math.floor(attribute * 1 + 0.5))
										end

										v62:SetAttribute("KamuiWantSize", attribute)
										if v62.TextSize ~= attribute then
											v62.TextSize = attribute
											return
										end
									end
									return
								end
							end

							fn41 = function()
								local gotham = tbl19[kamuiGuiState.font] or tbl19.Gotham
								local v62, v63, v64 = ipairs(fn36())
								q_1 = 2
								t_1 = geniter({}, v62, v63, v64)

								for _, v65 in v62, v63, v64 do
									for _, descendant in ipairs(v65:GetDescendants()) do
										fn40(descendant, gotham)
									end
								end
							end

							local obj3 = setmetatable({}, { __mode = "k" })
							local tbl29 = {}

							local function fn51(arg2)
								local v62 = tbl29[arg2]
								if v62 then
									return v62
								end

								local ok, result = pcall(function()
									return game:GetService("TextService"):GetTextSize("a a", arg2, Enum.Font.Gotham, Vector2.new(100000, 1000)).X
								end)

								local function fn52()
									return game:GetService("TextService"):GetTextSize("aa", arg2, Enum.Font.Gotham, Vector2.new(100000, 1000)).X
								end

								local ok2, result2 = pcall(fn52)
								local n64

								if ok and ok2 then
									n64 = math.max(2, result - result2) or arg2 * 0.28
								else
									n64 = arg2 * 0.28
									tbl29[arg2] = n64
									return n64
								end

								tbl29[arg2] = n64
								return n64
							end

							local fn52

							fn52 = function(arg2)
								local v62 = arg2

								if not v62:IsA("TextLabel") then
									if not v62:IsA("TextButton") then
										return
									end
								end

								if v62.TextXAlignment ~= Enum.TextXAlignment.Left then
									return
								end
								local text = v62.Text
								local match = text:match("^( +)")
								local n67

								if match then
									n67 = #match or 0
								else
									n67 = 0
								end

								if not obj3[v62] then
									if n67 < 2 or v62:FindFirstChild("TabPad") then
										return
									end

									for _, child in ipairs(v62:GetChildren()) do
										if child:IsA("GuiObject") then
											return
										end
									end

									obj3[v62] = true

									local function fn53()
										fn52(v62)
									end

									v62:GetPropertyChangedSignal("Text"):Connect(fn53)
								end

								local kamuiIndent = v62:FindFirstChild("KamuiIndent")

								if not kamuiIndent then
									kamuiIndent = Instance.new("UIPadding")
									kamuiIndent.Name = "KamuiIndent"
									kamuiIndent.Parent = v62
								end

								kamuiIndent.PaddingLeft = UDim.new(0, math.floor(n67 * fn51(v62:GetAttribute("KamuiBaseSize") or v62.TextSize) + 0.5))
								if n67 > 0 then
									v62.Text = text:sub(n67 + 1)
									return
								end
							end

							local obj4 = setmetatable({}, { __mode = "k" })

							fn42 = function()
								local v63, v64, v65 = ipairs(fn36())
								q_1 = 2
								t_1 = geniter({}, v63, v64, v65)

								for _, v66 in v63, v64, v65 do
									local exitTo = nil

									while true do
										if obj4[v66] then
											exitTo = 1
										else
											obj4[v66] = true

											v66.DescendantAdded:Connect(function(descendant)
												task.defer(function()
													if descendant.Parent then
														if fn32() then
															fn52(descendant)
															if kamuiGuiState.font ~= "Gotham" then
																fn40(descendant, tbl19[kamuiGuiState.font] or tbl19.Gotham)
																return
															end
															return
														end
													end
												end)
											end)

											for _, descendant in ipairs(v66:GetDescendants()) do
												fn52(descendant)
											end

											if kamuiGuiState.font ~= "Gotham" then
												local gotham = tbl19[kamuiGuiState.font] or tbl19.Gotham

												for _, descendant in ipairs(v66:GetDescendants()) do
													fn40(descendant, gotham)
												end
											end
											local v67 = table.pack(t_1())
											if v67[1] then
												v66 = v67[3]
												continue
											end
										end
										break
									end

									if exitTo == 1 then
										continue
									end
									break
								end
							end

							fn43 = function()
								task.delay(0.6, function()
									pcall(function()
										local v63 = writefile
										local v64 = HttpService
										local jsonEncode = HttpService.JSONEncode
										local tbl30 = { h = kamuiGuiState.h, s = kamuiGuiState.s, v = kamuiGuiState.v, rainbow = kamuiGuiState.rainbow, font = kamuiGuiState.font, speed = kamuiGuiState.speed }
										local v65

										if _G.KAMUI_ArraylistSnapshot then
											v65 = _G.KAMUI_ArraylistSnapshot() or nil
										else
											v65 = nil
											tbl30.al = v65
											v63("KAMUI_GUI.json", jsonEncode(v64, tbl30))
											return
										end

										tbl30.al = v65
										v63("KAMUI_GUI.json", jsonEncode(v64, tbl30))
									end)
								end)
							end

							flag11 = true
							v43 = v42.card(page, "Accent color")

							Frame, v44 = fn34("Frame", 465864195, { Name = "PickerRow", BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
							v42.addRow(v43, v44, 150)

							Frame2, v45 = fn34("Frame", n61 + 12166846, {
								Name = "SV",
								BackgroundColor3 = Color3.fromHSV(kamuiGuiState.h, 1, 1),
								BorderSizePixel = 0,
								Position = UDim2.new(0, 12, 0, 12),
								Size = UDim2.new(0, 170, 0, 126),
								Active = true,
								ClipsDescendants = true,
							}, v44)
						end

						v45:SetAttribute("KamuiNoDrag", true)
						v42.corner(v45, 6)
						v42.stroke(v45, line)

						do
							local Frame, v46 = fn34("Frame", 465864195, { BackgroundColor3 = color2, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0), Active = false }, v45)
							v42.corner(v46, 6)
							local new = NumberSequenceKeypoint.new
							v42.make("UIGradient", { Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0), new(1, 1) }) }, v46)
						end

						do
							local v46

							Frame, v46 = fn34("Frame", 465864195, {
								BackgroundColor3 = Color3.new(0, 0, 0),
								BorderSizePixel = 0,
								Size = UDim2.new(1, 0, 1, 0),
								Active = false,
							}, v45)

							v42.corner(v46, 6)
							local new = NumberSequenceKeypoint.new

							v42.make("UIGradient", {
								Rotation = 90,
								Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1), new(1, 0) }),
							}, v46)
						end

						local v46

						Frame2, v46 = fn34("Frame", 465864195, {
							Name = "Marker",
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							AnchorPoint = Vector2.new(0.5, 0.5),
							Size = UDim2.new(0, 12, 0, 12),
							Position = UDim2.new(kamuiGuiState.s, 0, 1 - kamuiGuiState.v, 0),
							ZIndex = 3,
							Active = false,
						}, v45)

						v42.corner(v46, 6)
						v42.make("UIStroke", { Color = color2, Thickness = 2 }, v46)
						local v47

						Frame3, v47 = fn34("Frame", 465864195, {
							Name = "Hue",
							BackgroundColor3 = color2,
							BorderSizePixel = 0,
							Position = UDim2.new(0, 194, 0, 12),
							Size = UDim2.new(0, 14, 0, 126),
							Active = true,
						}, v44)

						v47:SetAttribute("KamuiNoDrag", true)
						v42.corner(v47, 7)

						local new = ColorSequenceKeypoint.new

						v42.make("UIGradient", {
							Rotation = 90,
							Color = ColorSequence.new({
								ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0)),
								ColorSequenceKeypoint.new(0.16666666666666666, Color3.new(1, 1, 0)),
								ColorSequenceKeypoint.new(0.33333333333333331, Color3.new(0, 1, 0)),
								ColorSequenceKeypoint.new(0.5, Color3.new(0, 1, 1)),
								ColorSequenceKeypoint.new(0.66666666666666663, Color3.new(0, 0, 1)),
								ColorSequenceKeypoint.new(0.83333333333333337, Color3.new(1, 0, 1)),
								new(1, Color3.new(1, 0, 0)),
							}),
						}, v47)

						local v48

						Frame4, v48 = fn34("Frame", 465864195, {
							Name = "Marker",
							BackgroundColor3 = color2,
							BorderSizePixel = 0,
							AnchorPoint = Vector2.new(0.5, 0.5),
							Size = UDim2.new(1, 8, 0, 3),
							Position = UDim2.new(0.5, 0, kamuiGuiState.h, 0),
							ZIndex = 3,
							Active = false,
						}, v47)

						v42.corner(v48, 2)
						v42.make("UIStroke", { Color = Color3.new(0, 0, 0), Thickness = 1, Transparency = 0.45 }, v48)
						local v49

						Frame5, v49 = fn34("Frame", 465864195, {
							Name = "Swatch",
							BackgroundColor3 = tbl14.Red,
							BorderSizePixel = 0,
							Position = UDim2.new(0, 222, 0, 12),
							Size = UDim2.new(1, -234, 0, 44),
						}, v44)

						v42.corner(v49, 8)
						v42.stroke(v49, line)

						fn34("TextLabel", 465864195, {
							BackgroundTransparency = 1,
							Position = UDim2.new(0, 222, 0, 62),
							Size = UDim2.new(1, -234, 0, 12),
							Font = Enum.Font.GothamMedium,
							TextSize = 9,
							TextColor3 = head,
							TextXAlignment = Enum.TextXAlignment.Left,
							Text = "HEX",
						}, v44)

						local v51

						TextBox, v51 = fn34("TextBox", 465864195, {
							Name = "HexBox",
							BackgroundColor3 = chip,
							BorderSizePixel = 0,
							Position = UDim2.new(0, 222, 0, 76),
							Size = UDim2.new(1, -234, 0, 26),
							Font = Enum.Font.RobotoMono,
							TextSize = 11,
							TextColor3 = tbl14.BrightRed,
							Text = "#CD1214",
							PlaceholderText = "#RRGGBB",
							ClearTextOnFocus = false,
						}, v44)

						v42.corner(v51, 6)
						v42.stroke(v51, line)
						local v52

						TextBox2, v52 = fn34("TextBox", 465864195, {
							Name = "RgbBox",
							BackgroundColor3 = chip,
							BorderSizePixel = 0,
							Position = UDim2.new(0, 222, 0, 108),
							Size = UDim2.new(1, -234, 0, 26),
							Font = Enum.Font.RobotoMono,
							TextSize = 11,
							TextColor3 = tbl14.MutedText,
							Text = "205  18  20",
							PlaceholderText = "R  G  B",
							ClearTextOnFocus = false,
						}, v44)

						v42.corner(v52, 6)
						v42.stroke(v52, line)
						local tbl21, fn44, fn45

						do
							local Frame6, v53 = fn34("Frame", 465864195, { Name = "PresetRow", BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
							v42.addRow(v43, v53, 40)
							local n58 = 402339837

							fn34("TextLabel", 465864195, {
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 0),
								Size = UDim2.new(0, 64, 1, 0),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = "Presets",
							}, v53)

							local n59 = 1043282642
							tbl21 = {}

							local function fn46(arg2)
								local v54 = kamuiGuiState
								local v55 = kamuiGuiState
								local v56 = kamuiGuiState
								local v57, v58, v59 = arg2:ToHSV()
								v54.h = v57
								v55.s = v58
								v56.v = v59
								kamuiGuiState.rainbow = false
								flag11 = true
								fn43()
							end

							local v54, v55, v56 = ipairs({
								{ 205, 18, 20 },
								{ 249, 115, 22 },
								{ 250, 190, 40 },
								{ 52, 199, 89 },
								{ 34, 200, 230 },
								{ 59, 110, 255 },
								{ 140, 80, 255 },
								{ 255, 79, 163 },
								{ 235, 235, 235 },
							})

							t_1 = geniter({}, v54, v55, v56)
							local t1896_1392_d1_1 = table.pack(t_1())

							if t1896_1392_d1_1[1] then
								local v57 = t1896_1392_d1_1[2]
								local v58 = t1896_1392_d1_1[3]

								while true do
									local color5 = Color3.fromRGB(v58[1], v58[2], v58[3])

									local Frame7, v59 = fn34("Frame", 465864195, {
										Name = "Ring",
										BackgroundTransparency = 1,
										BorderSizePixel = 0,
										Position = UDim2.new(0, 82 + (v57 - 1) * 28, 0.5, -12),
										Size = UDim2.new(0, 24, 0, 24),
									}, v53)

									v42.corner(v59, 12)
									local UIStroke = v42.make("UIStroke", { Color = color2, Thickness = 1.5, Enabled = false }, v59)

									local ImageButton, v60 = fn34("ImageButton", 465864195, {
										Name = "Preset",
										AutoButtonColor = false,
										BackgroundColor3 = color5,
										BorderSizePixel = 0,
										Position = UDim2.new(0.5, -9, 0.5, -9),
										Size = UDim2.new(0, 18, 0, 18),
										Image = "",
									}, v59)

									v42.corner(v60, 9)
									local mouseButton1Click = v60.MouseButton1Click
									local v61 = mouseButton1Click
									local connect = mouseButton1Click.Connect

									local function fn47()
										fn46(color5)
									end

									connect(v61, fn47)
									local v62, v63, v64 = color5:ToHSV()
									tbl21[v57] = { stroke = UIStroke, h = v62, s = v63, v = v64 }
									local v65 = table.pack(t_1())

									if v65[1] then
										v57 = v65[2]
										v58 = v65[3]
									else
										break
									end
								end
							end
							t_1 = t_0

							fn44 = function(arg3, arg4)
								local flag12 = false
								local inputBegan = arg3.InputBegan
								local v59 = inputBegan
								local connect = inputBegan.Connect

								local function fn47(arg5)
									if arg5.UserInputType ~= Enum.UserInputType.MouseButton1 then
										if arg5.UserInputType ~= Enum.UserInputType.Touch then
											return
										end
									end

									flag12 = true
									_G.KAMUI_SliderHeld = true
									arg4(arg5.Position)
								end

								connect(v59, fn47)
								local inputChanged = UserInputService.InputChanged
								local v60 = inputChanged
								local connect2 = inputChanged.Connect

								local function fn48(arg5)
									if flag12 then
										if fn32() then
											if arg5.UserInputType == Enum.UserInputType.MouseMovement or arg5.UserInputType == Enum.UserInputType.Touch then
												arg4(arg5.Position)
												return
											end
										end
									end
								end

								connect2(v60, fn48)
								local inputEnded = UserInputService.InputEnded
								local v61 = inputEnded
								local connect3 = inputEnded.Connect

								local function fn49(arg5)
									if flag12 then
										if arg5.UserInputType ~= Enum.UserInputType.MouseButton1 then
											if arg5.UserInputType ~= Enum.UserInputType.Touch then
												return
											end
										end

										flag12 = false
										_G.KAMUI_SliderHeld = false
										fn43()
										return
									end
								end

								connect3(v61, fn49)
							end

							local function fn47(arg2)
								local absolutePosition = v45.AbsolutePosition
								local absoluteSize = v45.AbsoluteSize
								if absoluteSize.X <= 0 or absoluteSize.Y <= 0 then
									return
								end
								kamuiGuiState.s = math.clamp((arg2.X - absolutePosition.X) / absoluteSize.X, 0, 1)
								kamuiGuiState.v = 1 - math.clamp((arg2.Y - absolutePosition.Y) / absoluteSize.Y, 0, 1)
								kamuiGuiState.rainbow = false
								flag11 = true
							end

							fn44(v45, fn47)

							fn44(v47, function(arg2)
								local absolutePosition = v47.AbsolutePosition
								local absoluteSize = v47.AbsoluteSize
								if absoluteSize.Y <= 0 then
									return
								end
								kamuiGuiState.h = math.clamp((arg2.Y - absolutePosition.Y) / absoluteSize.Y, 0, 0.999)
								kamuiGuiState.rainbow = false
								flag11 = true
							end)

							local function fn48(arg2)
								local str4 = arg2:gsub("%s", ""):gsub("^#", "")

								if #str4 == 3 then
									str4 = str4:sub(1, 1):rep(2) .. str4:sub(2, 2):rep(2) .. str4:sub(3, 3):rep(2)
								end

								if #str4 ~= 6 or str4:find("%X") then
									return nil
								end
								local v57 = tonumber
								local t51_148_d1_1 = table.pack(Color3.fromRGB(tonumber(str4:sub(1, 2), 16), tonumber(str4:sub(3, 4), 16), v57(str4:sub(5, 6), 16)))
								return table.unpack(t51_148_d1_1, 1, t51_148_d1_1.n)
							end

							v51.FocusLost:Connect(function()
								local v57 = fn48(v51.Text)
								if v57 then
									fn46(v57)
									return
								end
								flag11 = true
							end)

							v52.FocusLost:Connect(function()
								local match, v57, v58 = v52.Text:match("(%d+)%D+(%d+)%D+(%d+)")

								if match then
									local color5 = Color3.fromRGB
									local n61 = math.clamp(tonumber(match), 0, 255)
									local clamp = math.clamp
									fn46(color5(n61, math.clamp(tonumber(v57), 0, 255), clamp(tonumber(v58), 0, 255)))
									return
								end

								flag11 = true
							end)

							local v57 = v42.card(page, "Borders")
							local Frame7, v58 = fn34("Frame", n58 + 63524358, { Name = "BordersRow", BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
							v42.addRow(v57, v58, v42.ROW_SUB)

							fn34("TextLabel", n59 - 577418447, {
								Name = "RowLabel",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 5),
								Size = UDim2.new(1, -100, 0, 20),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = "Borders",
							}, v58)

							v42.subtitle(v58, "Animated window border and glow", 100)

							local Frame8, v59 = fn34("Frame", 465864195, {
								Name = "BordersTrack",
								BorderSizePixel = 0,
								AnchorPoint = Vector2.new(1, 0.5),
								Position = UDim2.new(1, -12, 0.5, 0),
								Size = UDim2.new(0, 36, 0, 20),
								BackgroundColor3 = color3,
							}, v58)

							v42.corner(v59, 10)

							local Frame9, v60 = fn34("Frame", 465864195, {
								Name = "BordersKnob",
								BorderSizePixel = 0,
								Size = UDim2.new(0, 14, 0, 14),
								Position = UDim2.new(0, 3, 0.5, -7),
								BackgroundColor3 = color4,
							}, v59)

							v42.corner(v60, 7)

							fn45 = function(backgroundColor3)
								local flag12 = _G.KAMUI_BordersEnabled == true
								local v61 = v59

								if flag12 then
									backgroundColor3 = backgroundColor3 or tbl14.Red or Color3.new(0.16470589, 0.16470589, 0.1764706)
								else
									backgroundColor3 = Color3.new(0.16470589, 0.16470589, 0.1764706)
								end

								v61.BackgroundColor3 = backgroundColor3
								local v62 = v60
								local udim2

								if flag12 then
									udim2 = UDim2.new(1, -17, 0.5, -7)
								else
									udim2 = UDim2.new(0, 3, 0.5, -7)
								end

								v62.Position = udim2
								local v63 = v60
								local color5

								if flag12 then
									color5 = Color3.new(1, 1, 1)
								else
									color5 = Color3.new(0.7411765, 0.72156864, 0.72156864)
								end

								v63.BackgroundColor3 = color5
							end

							local TextButton, v61 = fn34("TextButton", 465864195, {
								Name = "BordersHit",
								BackgroundTransparency = 1,
								Text = "",
								Size = UDim2.new(0, 72, 1, 0),
								Position = UDim2.new(1, -72, 0, 0),
							}, v58)

							local mouseButton1Click = v61.MouseButton1Click
							local v62 = mouseButton1Click
							local connect = mouseButton1Click.Connect

							local function fn49()
								if fn32() then
									if type(_G.KAMUI_SetBordersEnabled) == "function" then
										_G.KAMUI_SetBordersEnabled(not _G.KAMUI_BordersEnabled)
										fn45()
									end
									return
								end
							end

							connect(v62, fn49)
						end

						fn45()
						local v53, v54, v55, fn46

						do
							local v56 = v42.card(page, "Rainbow")
							local Frame6, v57 = fn34("Frame", 465864195, { Name = "RainbowRow", BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
							v42.addRow(v56, v57, v42.ROW_SUB)
							local n58 = 3069 // n55

							fn34("TextLabel", 465864195, {
								Name = "RowLabel",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 5),
								Size = UDim2.new(1, -100, 0, 20),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = "Rainbow mode",
							}, v57)

							v42.subtitle(v57, "Cycles every colored part of the menu", 100)

							Frame7, v53 = fn34("Frame", n58 + 465864195, {
								Name = "RbTrack",
								BorderSizePixel = 0,
								AnchorPoint = Vector2.new(1, 0.5),
								Position = UDim2.new(1, -12, 0.5, 0),
								Size = UDim2.new(0, 36, 0, 20),
								BackgroundColor3 = color3,
							}, v57)

							v42.corner(v53, 10)

							Frame8, v54 = fn34("Frame", 1006431994 - 540567799, {
								Name = "RbKnob",
								BorderSizePixel = 0,
								Size = UDim2.new(0, 14, 0, 14),
								Position = UDim2.new(0, 3, 0.5, -7),
								BackgroundColor3 = color4,
							}, v53)

							v42.corner(v54, 7)

							local TextButton, v58 = fn34("TextButton", 465864195, {
								Name = "RbHit",
								BackgroundTransparency = 1,
								Text = "",
								Size = UDim2.new(0, 72, 1, 0),
								Position = UDim2.new(1, -72, 0, 0),
							}, v57)

							v58.MouseButton1Click:Connect(function()
								kamuiGuiState.rainbow = not kamuiGuiState.rainbow
								flag11 = true
								fn43()
							end)

							local n59 = 0.25
							local n60 = 3
							local n61 = 0.05
							local Frame9, v59 = fn34("Frame", 465864195, { Name = "SpeedRow", BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
							v42.addRow(v56, v59, v42.ROW_SUB)

							fn34("TextLabel", 465864195, {
								Name = "RowLabel",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 5),
								Size = UDim2.new(1, -100, 0, 20),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = "Cycle speed",
							}, v59)

							local TextLabel, v60 = fn34("TextLabel", 465864195, {
								Name = "SpeedValue",
								BackgroundTransparency = 1,
								AnchorPoint = Vector2.new(1, 0),
								Position = UDim2.new(1, -12, 0, 5),
								Size = UDim2.new(0, 70, 0, 20),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.MutedText,
								TextXAlignment = Enum.TextXAlignment.Right,
								Text = "",
							}, v59)

							local Frame10, v61 = fn34("Frame", 465864195, {
								Name = "SpeedTrack",
								BorderSizePixel = 0,
								Position = UDim2.new(0, 12, 0, 31),
								Size = UDim2.new(1, -24, 0, 4),
								BackgroundColor3 = color3,
							}, v59)

							v42.corner(v61, 2)

							Frame11, v55 = fn34("Frame", n58 + n55 + 181030446, {
								Name = "SpeedFill",
								BorderSizePixel = 0,
								Size = UDim2.new(0, 0, 1, 0),
								BackgroundColor3 = color2,
							}, v61)

							v42.corner(v55, 2)

							local Frame12, v62 = fn34("Frame", 465864195, {
								Name = "SpeedKnob",
								BorderSizePixel = 0,
								AnchorPoint = Vector2.new(0.5, 0.5),
								Position = UDim2.new(0, 0, 0.5, 0),
								Size = UDim2.new(0, 12, 0, 12),
								BackgroundColor3 = color2,
								ZIndex = 2,
							}, v61)

							v42.corner(v62, 6)

							local TextButton2, v63 = fn34("TextButton", 465864195, {
								Name = "SpeedHit",
								BackgroundTransparency = 1,
								Text = "",
								AutoButtonColor = false,
								Position = UDim2.new(0, 0, 0, 22),
								Size = UDim2.new(1, 0, 0, 20),
								ZIndex = 3,
							}, v59)

							v63:SetAttribute("KamuiNoDrag", true)

							fn46 = function()
								local n62 = math.clamp((kamuiGuiState.speed - n59) / (n60 - n59), 0, 1)
								v55.Size = UDim2.new(n62, 0, 1, 0)
								v62.Position = UDim2.new(n62, 0, 0.5, 0)
								v60.Text = string.format("%.2fx", kamuiGuiState.speed)
							end

							fn46()

							fn44(v63, function(arg2)
								local absolutePosition = v61.AbsolutePosition
								local absoluteSize = v61.AbsoluteSize
								if absoluteSize.X <= 0 then
									return
								end
								kamuiGuiState.speed = math.clamp(math.floor((n59 + (n60 - n59) * math.clamp((arg2.X - absolutePosition.X) / absoluteSize.X, 0, 1)) / n61 + 0.5) * n61, 0.25, 3)
								fn46()
							end)
						end

						local v56, v57, tbl22, fn47, v58, TextService

						do
							local v59 = v42.card(page, "Font")
							local Frame6, v60 = fn34("Frame", 465864195, { Name = "FontRow", BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
							v42.addRow(v59, v60, 38)

							fn34("TextLabel", 465864195, {
								Name = "RowLabel",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 0),
								Size = UDim2.new(0.4, 0, 1, 0),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = "Font",
							}, v60)

							local n58 = 1006567423 // n55

							local Frame7, v61 = fn34("Frame", 465864195, {
								Name = "Dropdown",
								BackgroundColor3 = chip,
								BorderSizePixel = 0,
								AnchorPoint = Vector2.new(1, 0.5),
								Position = UDim2.new(1, -12, 0.5, 0),
								Size = UDim2.new(0, 160, 0, 26),
							}, v60)

							v42.corner(v61, 7)
							v42.stroke(v61, line)

							TextLabel, v56 = fn34("TextLabel", 465864195, {
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 0),
								Size = UDim2.new(1, -34, 1, 0),
								Font = Enum.Font.GothamBold,
								TextSize = 11,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = kamuiGuiState.font,
							}, v61)

							local Frame8, v62 = fn34("Frame", 465864195, {
								Name = "Chevron",
								BackgroundTransparency = 1,
								BorderSizePixel = 0,
								AnchorPoint = Vector2.new(0.5, 0.5),
								Position = UDim2.new(1, -16, 0.5, 0),
								Size = UDim2.new(0, 12, 0, 12),
							}, v61)

							local v63, v64, v65 = ipairs({ { 3.4, 40 }, { 8.6, -40 } })
							t_1 = geniter({}, v63, v64, v65)

							for _, v66 in v63, v64, v65 do
								fn34("Frame", n58 + 465864192, {
									BackgroundColor3 = tbl14.MutedText,
									BorderSizePixel = 0,
									AnchorPoint = Vector2.new(0.5, 0.5),
									Position = UDim2.new(0, v66[1], 0, 5.5),
									Size = UDim2.new(0, 7, 0, 2),
									Rotation = v66[2],
								}, v62)
							end

							t_1 = t_0
							local TextButton, v66 = fn34("TextButton", 465864195, { Name = "Hit", BackgroundTransparency = 1, Text = "", Size = UDim2.new(1, 0, 1, 0) }, v61)

							ScrollingFrame, v57 = fn34("ScrollingFrame", 465864195, {
								Name = "FontList",
								BackgroundTransparency = 1,
								BorderSizePixel = 0,
								Size = UDim2.new(1, 0, 0, 0),
								Visible = false,
								LayoutOrder = v42.nextOrder(v59),
								ScrollBarThickness = 2,
								ScrollBarImageColor3 = tbl14.Red,
								CanvasSize = UDim2.new(0, 0, 0, 0),
								AutomaticCanvasSize = Enum.AutomaticSize.Y,
							}, v59)

							v42.make("UIListLayout", { SortOrder = Enum.SortOrder.LayoutOrder }, v57)

							v42.make("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), PaddingBottom = UDim.new(0, 6) }, v57)
							tbl22 = {}

							fn47 = function(visible)
								v57.Visible = visible
								local v68 = v57
								local udim2 = UDim2.new
								local n60

								if visible then
									n60 = math.min(#tbl18 * 28 + 6, 140) or 0
								else
									n60 = 0
								end

								v68.Size = udim2(1, 0, 0, n60)
								local v69 = v62
								local rotation

								if visible then
									rotation = 180
								else
									rotation = 0
								end

								v69.Rotation = rotation
							end

							local function fn48(font)
								kamuiGuiState.font = font
								fn41()
								v56.Text = font
								fn47(false)
								flag11 = true
								fn43()
							end

							local v68, v69, v70 = ipairs(tbl18)
							t_1 = geniter({}, v68, v69, v70)
							local t1302_2357_d1_1 = table.pack(t_1())
							local v71, connect, fn49

							if t1302_2357_d1_1[1] then
								local v72 = t1302_2357_d1_1[2]
								local v73 = t1302_2357_d1_1[3]

								while true do
									local TextButton2, v74 = fn34("TextButton", 465864195, {
										Name = "FontOption",
										BackgroundTransparency = 1,
										BorderSizePixel = 0,
										AutoButtonColor = false,
										Size = UDim2.new(1, 0, 0, 28),
										LayoutOrder = v72,
										Text = v73.name,
										Font = fn39(v73.f[1]) or Enum.Font.Gotham,
										TextSize = math.max(8, math.floor(12 * (tbl20[v73.name] or 1) + 0.5)),
										TextColor3 = tbl14.MutedText,
										TextXAlignment = Enum.TextXAlignment.Left,
										TextYAlignment = Enum.TextYAlignment.Center,
										TextWrapped = false,
										TextTruncate = Enum.TextTruncate.AtEnd,
									}, v57)

									v74:SetAttribute("KamuiKeepFont", true)
									v42.make("UIPadding", { PaddingLeft = UDim.new(0, 8) }, v74)

									v74.MouseButton1Click:Connect(function()
										fn48(v73.name)
									end)

									tbl22[v73.name] = v74
									local v75 = table.pack(t_1())

									if v75[1] then
										v72 = v75[2]
										v73 = v75[3]
										continue
									end

									break
								end
							end
							t_1 = t_0
							local mouseButton1Click = v66.MouseButton1Click
							v71 = mouseButton1Click
							connect = mouseButton1Click.Connect

							fn49 = function()
								fn47(not v57.Visible)
							end

							connect(v71, fn49)
							local Frame9, v72 = fn34("Frame", 465864195, { Name = "PreviewRow", BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
							v42.addRow(v59, v72, 36)

							fn34("TextLabel", 465864195, {
								Name = "RowLabel",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 0),
								Size = UDim2.new(0.3, 0, 1, 0),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = "Preview",
							}, v72)

							fn34("TextLabel", 465864195, {
								Name = "PreviewText",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 100, 0, 0),
								Size = UDim2.new(1, -112, 1, 0),
								Font = Enum.Font.Gotham,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								TextTruncate = Enum.TextTruncate.AtEnd,
								Text = "The quick brown fox jumps",
							}, v72)

							_G.KAMUI_ArraylistOn = _G.KAMUI_ArraylistOn or false
							v58 = v42.card(page, "Arraylist")
							TextService = game:GetService("TextService")
						end

						local tbl23

						tbl23 = {
							Corner = "TR",
							OffX = 8,
							OffY = 44,
							Draggable = false,
							Size = 12,
							Spacing = 1,
							Pad = 8,
							BG = true,
							BGTrans = 0.35,
							Bar = "Right",
							BarThick = 2,
							Outline = "Off",
							Radius = 0,
							Shadow = false,
							Font = "Default",
							Case = "Normal",
							Sort = "Longest",
							Details = "Off",
							Suffix = "None",
							Anim = true,
							AnimSpeed = 1,
							Title = true,
						}

						local tbl24, tbl25, kamuiArraylistCfg, hidden, ver, tbl26, fn48, fn49, fn50, fn51
						local n59, fn52, fn53, fn54, fn55

						do
							local tbl27 = {
								Corner = { "TR", "TL", "BR", "BL" },
								Bar = { "Right", "Left", "Off" },
								Outline = { "Off", "Outline", "Glow" },
								Case = { "Normal", "lower", "UPPER" },
								Sort = { "Longest", "Shortest", "A-Z", "By tab" },
								Details = { "Off", "Keys", "Values", "Both" },
								Suffix = { "None", "[ON]", "~ ON", "- ON" },
								Font = { "Default" },
							}

							local v59, v60, v61 = ipairs(tbl18)
							t_1 = geniter({}, v59, v60, v61)

							for _, v62 in v59, v60, v61 do
								tbl27.Font[#tbl27.Font + 1] = v62.name
							end

							t_1 = t_0
							local tbl28 = { Corner = { TR = "Top right", TL = "Top left", BR = "Bottom right", BL = "Bottom left" } }

							tbl24 = {
								OffX = { 0, 1200 },
								OffY = { 0, 800 },
								Size = { 8, 24 },
								Spacing = { 0, 8 },
								Pad = { 2, 14 },
								BGTrans = { 0, 1 },
								BarThick = { 1, 6 },
								Radius = { 0, 10 },
								AnimSpeed = { 0.25, 3 },
							}

							tbl25 = {
								{ "dash", "Dash" },
								{ "m1catch", "M1 catch" },
								{ "aimbot", "Aimbot" },
								{ "block", "Auto block" },
								{ "reach", "M1 reach" },
								{ "dashassist", "Dash Assist" },
								{ "dashmult", "Dash multiplier" },
								{ "nosidecd", "No side dash cooldown" },
								{ "nostun", "No stun" },
								{ "nofatigue", "No fatigue" },
								{ "walkjump", "WalkSpeed / Jump height" },
								{ "blink", "Blink" },
								{ "fakelag", "Fake lag" },
								{ "fly", "Fly" },
								{ "fps", "FPS boost" },
								{ "death", "Death counter" },
								{ "headless", "Headless & Korblox" },
							}

							kamuiArraylistCfg = {}
							hidden = {}
							local v62, v63, v64 = pairs(tbl23)
							t_1 = geniter({}, v62, v63, v64)

							for k, v65 in v62, v63, v64 do
								kamuiArraylistCfg[k] = v65
							end

							t_1 = t_0
							local kamuiArraylistSaved = _G.KAMUI_ArraylistSaved
							local kamuiArraylistSnapshot

							if type(kamuiArraylistSaved) == "table" then
								local v65, v66, v67 = pairs(tbl23)
								t_1 = geniter({}, v65, v66, v67)

								for k, v68 in v65, v66, v67 do
									local v69 = kamuiArraylistSaved[k]

									if type(v69) == type(v68) then
										if tbl27[k] then
											if table.find(tbl27[k], v69) then
												kamuiArraylistCfg[k] = v69
											end
										elseif tbl24[k] then
											kamuiArraylistCfg[k] = math.clamp(v69, tbl24[k][1], tbl24[k][2])
										else
											kamuiArraylistCfg[k] = v69
										end
									end
								end

								t_1 = t_0

								if type(kamuiArraylistSaved.Hidden) == "table" then
									local v68, v69, v70 = pairs(kamuiArraylistSaved.Hidden)
									t_1 = geniter({}, v68, v69, v70)

									for k, v71 in v68, v69, v70 do
										if v71 == true then
											hidden[k] = true
										end
									end

									t_1 = t_0
								end

								if type(kamuiArraylistSaved.On) == "boolean" then
									_G.KAMUI_ArraylistOn = kamuiArraylistSaved.On
								end
							end
							_G.KAMUI_ArraylistCfg = kamuiArraylistCfg

							kamuiArraylistSnapshot = function()
								local tbl29 = {}

								for k in pairs(tbl23) do
									tbl29[k] = kamuiArraylistCfg[k]
								end

								tbl29.Hidden = hidden
								tbl29.On = _G.KAMUI_ArraylistOn == true
								return tbl29
							end

							_G.KAMUI_ArraylistSnapshot = kamuiArraylistSnapshot
							ver = 0
							local handlers = {}
							tbl26 = {}

							fn48 = function()
								ver += 1
								fn43()
							end

							fn49 = function()
								E_1 = 1
								h_1 = #handlers + 0
								t_1 = 1 - E_1
								t_1 = t_1 + E_1

								if t_1 <= h_1 then
									local v65 = t_1

									while true do
										handlers[v65]()
										t_1 = t_1 + E_1

										if t_1 <= h_1 then
											v65 = t_1
										else
											break
										end
									end
								end
							end

							local function fn56(arg2)
								return math.round(arg2 * 100) / 100
							end

							fn50 = function(arg3, arg4, arg5, arg6, arg7)
								local v65 = arg3
								local v66 = arg4
								local v67 = arg5
								local v68 = arg6
								local v69 = arg7
								local TextButton, v70 = fn34("TextButton", 465864195, { Text = "", AutoButtonColor = false, BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
								local addRow = v42.addRow
								local rowSub

								if v67 then
									rowSub = v42.ROW_SUB or v42.ROW
								else
									rowSub = v42.ROW
								end

								addRow(v65, v70, rowSub)
								local flag12 = not v69
								local n65, tbl29

								if flag12 then
									n65 = 5
								else
									tbl29 = { Name = "RowLabel", BackgroundTransparency = 1 }
									flag12 = UDim2.new

									if v67 then
										n65 = 5
									else
										n65 = 0
									end
								end

								tbl29.Position = flag12(0, 12, 0, n65)
								local udim2

								if v67 then
									udim2 = UDim2.new(1, -100, 0, 20)
								else
									udim2 = UDim2.new(1, -100, 1, 0)
								end

								tbl29.Size = udim2
								tbl29.Font = Enum.Font.GothamMedium
								tbl29.TextSize = 12
								tbl29.TextColor3 = tbl14.Text
								tbl29.TextXAlignment = Enum.TextXAlignment.Left
								tbl29.Text = v66
								fn34("TextLabel", 465864195, tbl29, v70)

								if v67 then
									v42.subtitle(v70, v67, 100)
								end

								local Frame6, v71 = fn34("Frame", 465864195, {
									BorderSizePixel = 0,
									AnchorPoint = Vector2.new(1, 0.5),
									Position = UDim2.new(1, -12, 0.5, 0),
									Size = UDim2.new(0, 36, 0, 20),
									BackgroundColor3 = color3,
								}, v70)

								v42.corner(v71, 10)

								local Frame7, v72 = fn34("Frame", 465864195, {
									BorderSizePixel = 0,
									Size = UDim2.new(0, 14, 0, 14),
									Position = UDim2.new(0, 3, 0.5, -7),
									BackgroundColor3 = color4,
								}, v71)

								v42.corner(v72, 7)
								local v73 = nil

								local function fn57()
									local flag13 = v68() == true
									local v74 = v71
									local red

									if flag13 then
										red = tbl14.Red or Color3.new(0.16470589, 0.16470589, 0.1764706)
									else
										red = Color3.new(0.16470589, 0.16470589, 0.1764706)
									end

									v74.BackgroundColor3 = red
									local v75 = v72
									local color5

									if flag13 then
										color5 = Color3.new(1, 1, 1)
									else
										color5 = Color3.new(0.7411765, 0.72156864, 0.72156864)
									end

									v75.BackgroundColor3 = color5

									if flag13 ~= v73 then
										local udim22

										if flag13 then
											udim22 = UDim2.new(1, -17, 0.5, -7)
										else
											udim22 = UDim2.new(0, 3, 0.5, -7)
										end

										if v73 ~= nil then
											TweenService:Create(v72, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = udim22 }):Play()
										else
											v72.Position = udim22
										end

										v73 = flag13
										return
									end
								end

								fn57()
								handlers[#handlers + 1] = fn57
								local mouseButton1Click = v70.MouseButton1Click
								local v74 = mouseButton1Click
								local connect = mouseButton1Click.Connect

								local function fn58()
									v69(not v68())
									fn57()
								end

								connect(v74, fn58)
								return v70
							end

							local function fn57(arg2, arg3)
								local v65 = arg2
								local v66 = arg3

								local flag12 = v66.sub ~= nil
								local Frame6, v67 = fn34("Frame", 465864195, { BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
								local addRow = v42.addRow
								local rowSub

								if flag12 then
									rowSub = v42.ROW_SUB or v42.ROW
								else
									rowSub = v42.ROW
								end

								addRow(v65, v67, rowSub)

								local tbl29 = { Name = "RowLabel", BackgroundTransparency = 1 }
								local udim2 = UDim2.new
								local n67

								if flag12 then
									n67 = 5
								else
									n67 = 0
								end

								tbl29.Position = udim2(0, 12, 0, n67)
								local udim22

								if flag12 then
									udim22 = UDim2.new(0.5, -12, 0, 20)
								else
									udim22 = UDim2.new(0.5, -12, 1, 0)
								end

								tbl29.Size = udim22
								tbl29.Font = Enum.Font.GothamMedium
								tbl29.TextSize = 12
								tbl29.TextColor3 = tbl14.Text

								tbl29.TextXAlignment = Enum.TextXAlignment.Left
								tbl29.Text = v66.label
								fn34("TextLabel", 465864195, tbl29, v67)

								if flag12 then
									fn34("TextLabel", 465864195, {
										Name = "RowSub",
										BackgroundTransparency = 1,
										Position = UDim2.new(0, 12, 0, 24),
										Size = UDim2.new(0.5, -12, 0, 14),
										Font = Enum.Font.Gotham,
										TextSize = 11,
										TextColor3 = tbl14.MutedText,
										TextXAlignment = Enum.TextXAlignment.Left,
										TextTruncate = Enum.TextTruncate.AtEnd,
										Text = v66.sub,
									}, v67)
								end

								local Frame7, v69 = fn34("Frame", 465864195, {
									Name = "SliderBack",
									BackgroundColor3 = chip,
									BorderSizePixel = 0,
									Position = UDim2.new(0.52, 0, 0.5, -3),
									Size = UDim2.new(0.28, 0, 0, 6),
								}, v67)

								v42.corner(v69, 3)
								v69:SetAttribute("KamuiNoDrag", true)
								local Frame8, v70 = fn34("Frame", 465864195, { BackgroundColor3 = tbl14.Red, BorderSizePixel = 0, Size = UDim2.new(0, 0, 1, 0) }, v69)
								v42.corner(v70, 3)

								local TextBox3, v71 = fn34("TextBox", 465864195, {
									Name = "ValueBox",
									BackgroundTransparency = 1,
									BorderSizePixel = 0,
									AnchorPoint = Vector2.new(1, 0.5),
									Position = UDim2.new(1, -12, 0.5, 0),
									Size = UDim2.new(0.18, 0, 0, 24),
									Font = Enum.Font.RobotoMono,
									TextSize = 12,
									TextColor3 = tbl14.BrightRed,
									TextXAlignment = Enum.TextXAlignment.Right,
									ClearTextOnFocus = false,
									Text = "",
								}, v67)

								v71:SetAttribute("KamuiNoDrag", true)

								local function fn58()
									local v72 = v66.get()

									v70.Size = UDim2.new(math.clamp((v72 - v66.min) / (v66.max - v66.min), 0, 1), 0, 1, 0)
									local flag13 = v66.isOn == nil or v66.isOn()
									local v73 = v70
									local red

									if flag13 then
										red = tbl14.Red or tbl14.OffRed
									else
										red = tbl14.OffRed
									end

									v73.BackgroundColor3 = red
									local v74 = v71
									local brightRed

									if flag13 then
										brightRed = tbl14.BrightRed or tbl14.MutedText
									else
										brightRed = tbl14.MutedText
									end

									v74.TextColor3 = brightRed
									if v71:IsFocused() then
										return
									end
									local v75 = v71
									local format = string.format
									v75.Text = format(v66.fmt or "%g", v72)
								end

								fn58()
								handlers[#handlers + 1] = fn58

								local TextButton, v72 = fn34("TextButton", 465864195, {
									Name = "SliderHit",
									BackgroundTransparency = 1,
									Text = "",
									Position = UDim2.new(0.5, 0, 0, 0),
									Size = UDim2.new(0.32, 0, 1, 0),
								}, v67)

								v72:SetAttribute("KamuiNoDrag", true)
								local flag13 = false
								local v73 = nil

								local function fn59(arg5)
									local step = v66.step
									local min = v66.min
									local max = v66.max
									v66.set(math.clamp(fn56(math.round((v66.min + math.clamp((arg5 - v69.AbsolutePosition.X) / math.max(1, v69.AbsoluteSize.X), 0, 1) * (v66.max - v66.min)) / v66.step) * step), min, max))
									fn58()
								end

								local inputBegan = v72.InputBegan
								local v74 = inputBegan
								local connect = inputBegan.Connect

								connect(v74, function(arg5)
									if arg5.UserInputType ~= Enum.UserInputType.MouseButton1 then
										if arg5.UserInputType ~= Enum.UserInputType.Touch then
											return
										end
									end

									flag13 = true
									v73 = arg5
									_G.KAMUI_SliderHeld = true
									local sf = v72:FindFirstAncestorWhichIsA("ScrollingFrame")
									if sf then sf.ScrollingEnabled = false end
									fn59(arg5.Position.X)
								end)

								tbl26[#tbl26 + 1] = UserInputService.InputChanged:Connect(function(input)
									if flag13 then
										if fn32() then
											if input ~= v73 then
												if input.UserInputType == Enum.UserInputType.MouseMovement then
													if v73.UserInputType == Enum.UserInputType.MouseButton1 then
														fn59(input.Position.X)
														return
													end
												end

												return
											end

											fn59(input.Position.X)
											return
										end

										return
									end
								end)

								local n71 = #tbl26 + 1

								local function fn60(input)
									if flag13 then
										if input == v73 or input.UserInputType == Enum.UserInputType.MouseButton1 then
											flag13 = false
											v73 = nil
											_G.KAMUI_SliderHeld = false
											local sf = v72:FindFirstAncestorWhichIsA("ScrollingFrame")
											if sf then sf.ScrollingEnabled = true end
											return
										end
									end
								end

								tbl26[n71] = UserInputService.InputEnded:Connect(fn60)
								local focused = v71.Focused
								local v75 = focused
								local connect2 = focused.Connect

								local function fn61()
									v71.Text = string.format("%g", v66.get())
								end

								connect2(v75, fn61)
								local focusLost = v71.FocusLost
								local v76 = focusLost
								local connect3 = focusLost.Connect

								local function fn62()
									local v77 = tonumber
									local str4 = v71.Text:gsub(",", "."):gsub("[xXmMsS%s]", "")
									local v78 = v77(str4)

									if v78 then
										local min = v66.min
										local max = v66.max
										v66.set(math.clamp(fn56(v78), min, max))
									end

									fn58()
								end

								connect3(v76, fn62)
								return v67
							end

							fn51 = function(arg2, arg3, arg5, arg6)
								local v65 = arg2
								local v66 = arg3

								local v68 = arg5
								local v69 = arg6
								local v70 = tbl27[v69]
								local v71 = tbl28[v69]
								local Frame6, v72 = fn34("Frame", 465864195, { BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
								local addRow = v42.addRow
								local rowSub

								if v68 then
									rowSub = v42.ROW_SUB or v42.ROW
								else
									rowSub = v42.ROW
								end

								addRow(v65, v72, rowSub)
								local tbl29 = { Name = "RowLabel", BackgroundTransparency = 1 }
								local udim2 = UDim2.new
								local n65

								if v68 then
									n65 = 5
								else
									n65 = 0
								end

								tbl29.Position = udim2(0, 12, 0, n65)
								local udim22

								if v68 then
									udim22 = UDim2.new(1, -184, 0, 20)
								else
									udim22 = UDim2.new(1, -184, 1, 0)
								end

								tbl29.Size = udim22
								tbl29.Font = Enum.Font.GothamMedium
								tbl29.TextSize = 12
								tbl29.TextColor3 = tbl14.Text
								tbl29.TextXAlignment = Enum.TextXAlignment.Left
								tbl29.Text = v66
								fn34("TextLabel", 465864195, tbl29, v72)

								if v68 then
									v42.subtitle(v72, v68, 184)
								end

								local Frame7, v73 = fn34("Frame", 465864195, {
									BackgroundColor3 = chip,
									BorderSizePixel = 0,
									AnchorPoint = Vector2.new(1, 0.5),
									Position = UDim2.new(1, -12, 0.5, 0),
									Size = UDim2.new(0, 160, 0, 26),
								}, v72)

								v42.corner(v73, 7)

								local TextLabel, v74 = fn34("TextLabel", 465864195, {
									BackgroundTransparency = 1,
									Position = UDim2.new(0, 26, 0, 0),
									Size = UDim2.new(1, -52, 1, 0),
									Font = Enum.Font.GothamMedium,
									TextSize = 11,
									TextColor3 = tbl14.Text,
									TextTruncate = Enum.TextTruncate.AtEnd,
									Text = "",
								}, v73)

								local function fn58()
									local v75 = kamuiArraylistCfg[v69]
									local v76 = v74
									local text

									if v71 then
										text = v71[v75] or tostring(v75)
									else
										text = tostring(v75)
										v76.Text = text
										return
									end

									v76.Text = text
								end

								fn58()
								handlers[#handlers + 1] = fn58

								local function fn59(arg7)
									kamuiArraylistCfg[v69] = v70[((table.find(v70, kamuiArraylistCfg[v69]) or 1) - 1 + arg7) % #v70 + 1]
									fn48()
									fn58()
								end

								for _, v75 in ipairs({ { "<", 0, -1 }, { ">", 1, 1 } }) do
									local TextButton, v76 = fn34("TextButton", 465864195, {
										AutoButtonColor = false,
										BackgroundTransparency = 1,
										AnchorPoint = Vector2.new(v75[2], 0),
										Position = UDim2.new(v75[2], 0, 0, 0),
										Size = UDim2.new(0, 26, 1, 0),
										Font = Enum.Font.GothamBold,
										TextSize = 12,
										TextColor3 = tbl14.MutedText,
										Text = v75[1],
									}, v73)

									local mouseButton1Click = v76.MouseButton1Click
									local v77 = mouseButton1Click
									local connect = mouseButton1Click.Connect

									local function fn60()
										fn59(v75[3])
									end

									connect(v77, fn60)
								end

								return v72
							end

							fn52 = function(arg2, arg3, arg5)
								local Frame6, v65 = fn34("Frame", 465864195, { BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
								v42.addRow(arg2, v65, v42.ROW)

								local TextButton, v66 = fn34("TextButton", 465864195, {
									Text = arg3,
									Position = UDim2.new(0, 12, 0.5, -13),
									Size = UDim2.new(1, -24, 0, 26),
									AutoButtonColor = false,
									BorderSizePixel = 0,
								}, v65)

								v42.button(v66, false)
								v66.MouseButton1Click:Connect(arg5)

								return v65
							end

							fn53 = function(arg2, arg3, arg5, arg6, arg7, arg8, arg9)
								local function fn58()
									return kamuiArraylistCfg[arg6]
								end

								local function fn59(arg10)
									kamuiArraylistCfg[arg6] = arg10
									fn48()
								end

								return fn57(arg2, {
									label = arg3,
									sub = arg5,
									get = fn58,
									set = fn59,
									min = tbl24[arg6][1],
									max = tbl24[arg6][2],
									step = arg7,
									fmt = arg8,
									isOn = arg9,
								})
							end

							fn54 = function(arg2, arg3, arg4, arg6)
								local function fn58()
									return kamuiArraylistCfg[arg6]
								end

								local function fn59(arg7)
									kamuiArraylistCfg[arg6] = arg7
									fn48()
								end

								return fn50(arg2, arg3, arg4, fn58, fn59)
							end

							fn50(v58, "Arraylist", "Shows everything you have switched on", function()
								return _G.KAMUI_ArraylistOn
							end, function(kamuiArraylistOn)
								_G.KAMUI_ArraylistOn = kamuiArraylistOn
								fn48()
							end)

							local tbl29 = {}
							local flag12 = false
							local v65 = nil

							fn55 = function(visible)
								flag12 = visible
								local v66, v67, v68 = ipairs(tbl29)
								q_1 = 2
								t_1 = geniter({}, v66, v67, v68)

								for _, v69 in v66, v67, v68 do
									for _, child in ipairs(v69:GetChildren()) do
										if child:IsA("GuiObject") then
											child.Visible = visible
										end
									end
								end

								t_1 = t_0
								h_1 = h_0
								E_1 = E_0
								q_1 = q_0

								if v65 then
									local v69 = v65
									local text

									if visible then
										text = "Close"
									else
										text = "Open"
									end

									v69.Text = text
								end
								if visible then
									fn49()
									return
								end
							end

							local TextButton, v66 = fn34("TextButton", 465864195, { Text = "", AutoButtonColor = false, BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
							v42.addRow(v58, v66, v42.ROW_SUB)

							fn34("TextLabel", 465864195, {
								Name = "RowLabel",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 5),
								Size = UDim2.new(1, -110, 0, 20),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = "Customize",
							}, v66)

							v42.subtitle(v66, "Layout, style, content, animation, modules", 110)

							TextLabel, v65 = fn34("TextLabel", 465864195, {
								BackgroundColor3 = chip,
								BorderSizePixel = 0,
								AnchorPoint = Vector2.new(1, 0.5),
								Position = UDim2.new(1, -12, 0.5, 0),
								Size = UDim2.new(0, 64, 0, 26),
								Font = Enum.Font.GothamMedium,
								TextSize = 11,
								TextColor3 = tbl14.Text,
								Text = "Open",
							}, v66)

							v42.corner(v65, 7)

							v66.MouseButton1Click:Connect(function()
								fn55(not flag12)
							end)

							local function fn58(arg3)
								local v67 = v42.card(page, arg3)
								tbl29[#tbl29 + 1] = v67
								return v67
							end

							local v67 = fn58("Arraylist / Layout")
							fn51(v67, "Corner", nil, "Corner")
							fn53(v67, "Offset X", "Distance from the side", "OffX", 1)
							fn53(v67, "Offset Y", "Distance from the top / bottom", "OffY", 1)
							fn54(v67, "Drag to move", "Grab the list with mouse or finger", "Draggable")
							fn53(v67, "Text size", nil, "Size", 1)
							fn53(v67, "Row spacing", nil, "Spacing", 1)
							fn53(v67, "Padding", "Space inside each row", "Pad", 1)
							local v68 = fn58("Arraylist / Style")
							fn54(v68, "Title", "Bold KAMUI header on top of the list", "Title")
							fn54(v68, "Background", nil, "BG")

							fn53(v68, "Background transparency", nil, "BGTrans", 0.05, "%.2f", function()
								return kamuiArraylistCfg.BG
							end)

							fn51(v68, "Side bar", nil, "Bar")

							fn53(v68, "Bar thickness", nil, "BarThick", 1, "%g", function()
								return kamuiArraylistCfg.Bar ~= "Off"
							end)

							fn51(v68, "Outline", "Outline or soft glow around rows", "Outline")
							fn53(v68, "Rounded corners", nil, "Radius", 1)
							fn54(v68, "Text shadow", "Keeps text readable without a background", "Shadow")
							fn51(v68, "Font", "Separate from the main UI font", "Font")
							local v69 = fn58("Arraylist / Content")
							fn51(v69, "Text case", nil, "Case")
							fn51(v69, "Sort", nil, "Sort")
							fn51(v69, "Details", "Keys = [V]   Values = (range, speed...)", "Details")
							fn51(v69, "Suffix", "Tag added after each name", "Suffix")
							local v70 = fn58("Arraylist / Animation")
							fn54(v70, "Animations", "Slide + fade when a feature turns on / off", "Anim")

							fn53(v70, "Animation speed", nil, "AnimSpeed", 0.05, "%.2fx", function()
								return kamuiArraylistCfg.Anim
							end)

							local v71 = fn58("Arraylist / Modules")

							local v72, v73, v74 = ipairs(tbl25)
							t_1 = geniter({}, v72, v73, v74)
							local t1039_3573_d1_1 = table.pack(t_1())
							local fn59

							if t1039_3573_d1_1[1] then
								local v75 = t1039_3573_d1_1[3]
								local v76 = v75[1]
								local v77 = v75[2]

								local function fn60()
									return not hidden[v76]
								end

								local function fn61(arg2)
									local v78 = hidden
									local v79 = v76
									local flag13 = not arg2

									if arg2 then
										flag13 = nil
									end

									v78[v79] = flag13
									fn48()
								end

								while true do
									fn50(v71, v77, nil, fn60, fn61)
									local v78 = table.pack(t_1())

									if v78[1] then
										local v79 = v78[3]
										local v80 = v79[1]
										v77 = v79[2]

										fn60 = function()
											return not hidden[v80]
										end

										fn61 = function(arg2)
											local v81 = hidden
											local v82 = v80
											local flag13 = not arg2

											if arg2 then
												flag13 = nil
											end

											v81[v82] = flag13
											fn48()
										end
									else
										break
									end
								end
							end
							t_1 = t_0

							fn59 = function()
								for k, v78 in pairs(tbl23) do
									kamuiArraylistCfg[k] = v78
								end

								for k in pairs(hidden) do
									hidden[k] = nil
								end

								fn48()
								fn49()
							end

							fn52(v71, "Reset arraylist settings", fn59)
						end

						do
							fn55(false)

							if _G.KAMUI_ArraylistGui then
								pcall(function()
									_G.KAMUI_ArraylistGui:Destroy()
								end)
							end

							local screenGui3 = Instance.new("ScreenGui")
							screenGui3.Name = "KamuiArraylist"
							screenGui3.ResetOnSpawn = false
							screenGui3.IgnoreGuiInset = true
							screenGui3.DisplayOrder = 50
							screenGui3.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

							if not pcall(function()
								screenGui3.Parent = game.CoreGui
							end) then
								screenGui3.Parent = localPlayer:WaitForChild("PlayerGui")
							end

							_G.KAMUI_ArraylistGui = screenGui3
							local frame13 = Instance.new("Frame")
							frame13.BackgroundTransparency = 1
							frame13.BorderSizePixel = 0
							frame13.Size = UDim2.new(0, 480, 1, -60)
							frame13.Parent = screenGui3
							local uiListLayout = Instance.new("UIListLayout")
							uiListLayout.FillDirection = Enum.FillDirection.Vertical
							uiListLayout.SortOrder = Enum.SortOrder.LayoutOrder
							uiListLayout.Parent = frame13

							local function fn56()
								local flag12 = kamuiArraylistCfg.Corner == "TR"
								if flag12 then
									return flag12
								end
								return kamuiArraylistCfg.Corner == "BR"
							end

							local function fn57()
								local flag12 = kamuiArraylistCfg.Corner == "BR"
								if flag12 then
									return flag12
								end
								return kamuiArraylistCfg.Corner == "BL"
							end

							local function fn58()
								local v61 = fn56()
								local v62 = fn57()
								local v63 = frame13
								local vector2 = Vector2.new
								local n62

								if v61 then
									n62 = 1
								else
									n62 = 0
								end

								local n64

								if v62 then
									n64 = 1
								else
									n64 = 0
								end

								v63.AnchorPoint = vector2(n62, n64)
								local v64 = frame13
								local udim2 = UDim2.new
								local n65, n66, n67, offY

								if v61 then
									n65 = 1
									n66 = -kamuiArraylistCfg.OffX

									if not n66 then
										n66 = kamuiArraylistCfg.OffX
									end
								else
									n65 = 0
									n66 = kamuiArraylistCfg.OffX
								end
								if v62 then
									n67 = 1
									offY = -kamuiArraylistCfg.OffY or kamuiArraylistCfg.OffY
								else
									n67 = 0
									offY = kamuiArraylistCfg.OffY
								end

								v64.Position = udim2(n65, n66, n67, offY)
								local v65 = uiListLayout
								local right

								if v61 then
									right = Enum.HorizontalAlignment.Right or Enum.HorizontalAlignment.Left
								else
									right = Enum.HorizontalAlignment.Left
								end

								v65.HorizontalAlignment = right
								local v66 = uiListLayout
								local bottom

								if v62 then
									bottom = Enum.VerticalAlignment.Bottom or Enum.VerticalAlignment.Top
								else
									bottom = Enum.VerticalAlignment.Top
									v66.VerticalAlignment = bottom
									uiListLayout.Padding = UDim.new(0, kamuiArraylistCfg.Spacing)
									return
								end

								v66.VerticalAlignment = bottom
								uiListLayout.Padding = UDim.new(0, kamuiArraylistCfg.Spacing)
							end

							local function fn59(arg2)
								local gothamBold

								if kamuiArraylistCfg.Font ~= "Default" then
									local v60 = tbl19[kamuiArraylistCfg.Font]

									if v60 then
										local v61, v62

										if arg2 then
											local v63 = fn39(v60.f[4])

											if v63 then
												v61 = v63
											else
												local v64 = fn39(v60.f[3])

												if v64 then
													v61 = v64
												else
													local v65 = fn39(v60.f[2])

													if v65 then
														v61 = v65
													else
														v62 = fn39(v60.f[2])

														if v62 then
															v61 = v62
														else
															v61 = fn39(v60.f[1])

															if not v61 then
																gothamBold = Enum.Font.GothamBold
																if gothamBold then
																	return gothamBold
																end
																return Enum.Font.GothamMedium
															end
														end
													end
												end
											end

											return v61
										else
											v62 = fn39(v60.f[2])
											if v62 then
												v61 = v62
												return v61
											end
											v61 = fn39(v60.f[1])
											if v61 then
												return v61
											end
										end
									elseif arg2 then
										gothamBold = Enum.Font.GothamBold
										if gothamBold then
											return gothamBold
										end
									end
								elseif arg2 then
									gothamBold = Enum.Font.GothamBold
									if gothamBold then
										return gothamBold
									end
								end

								return Enum.Font.GothamMedium
							end

							local function fn60(arg2)
								if kamuiArraylistCfg.Case ~= "lower" then
									if kamuiArraylistCfg.Case ~= "UPPER" then
										return arg2
									end
									return arg2:upper()
								end

								return arg2:lower()
							end

							local function fn61(arg2)
								return string.format("%g", math.floor((tonumber(arg2) or 0) * 100 + 0.5) / 100)
							end

							local function fn62()
								local tbl27 = {}
								local kamuiCombat = _G.KAMUI_Combat or {}
								local kamuiMovement = _G.KAMUI_Movement or {}

								local flag12 = kamuiArraylistCfg.Details == "Keys" or kamuiArraylistCfg.Details == "Both"
								local flag13 = kamuiArraylistCfg.Details == "Values"
								local n64, fn63

								if flag13 then
									fn63 = function(arg2, arg4, arg5, arg6, arg7, arg8)
										if arg5 then
											if not hidden[arg2] then
												if arg8 then
													arg6 ..= " (" .. arg8 .. ")"
												end

												if flag12 then
													if arg7 then
														arg6 ..= " [" .. tostring(arg7) .. "]"
													end
												end

												if kamuiArraylistCfg.Suffix ~= "None" then
													arg6 ..= " " .. kamuiArraylistCfg.Suffix
												end

												local v61 = tbl27
												local v62 = tbl27

												v61[#v62 + 1] = { id = arg2, cat = arg4, text = fn60(arg6), idx = #tbl27 + 1 }
												return 487078909
											end
										end

										return 487078909
									end
								else
									local flag14 = kamuiArraylistCfg.Details == "Both"

									fn63 = function(arg2, arg4, arg5, arg6, arg7, arg8)
										if arg5 then
											if not hidden[arg2] then
												if flag14 then
													if arg8 then
														arg6 ..= " (" .. arg8 .. ")"
													end
												end

												if flag12 then
													if arg7 then
														arg6 ..= " [" .. tostring(arg7) .. "]"
													end
												end

												if kamuiArraylistCfg.Suffix ~= "None" then
													arg6 ..= " " .. kamuiArraylistCfg.Suffix
												end

												local v60 = tbl27
												local v61 = tbl27

												v60[#v61 + 1] = { id = arg2, cat = arg4, text = fn60(arg6), idx = #tbl27 + 1 }
												return 487078909
											end
										end

										return 487078909
									end
								end

								local enabled = tbl13.Enabled
								local str4 = tostring(tbl13.LethalMode)
								local keybind = tbl13.Keybind

								local dash = fn63("dash", 1, enabled, "Dash (" .. str4 .. ")", keybind, nil)
								fn63("m1catch", 2, kamuiCombat.Enabled, "M1 catch", nil, kamuiCombat.Range and fn61(kamuiCombat.Range))
								local aimbot = kamuiCombat.Aimbot
								local aimKey = kamuiCombat.AimKey
								local str5

								if kamuiCombat.Smooth and kamuiCombat.Smooth > 0 then
									str5 = "smooth " .. fn61(kamuiCombat.Smooth)
								else
									str5 = nil
								end

								local aimbot2 = fn63("aimbot", 2, aimbot, "Aimbot", aimKey, str5)
								local block = fn63("block", 2, kamuiCombat.Block, "Auto block", nil, kamuiCombat.BlockRange and fn61(kamuiCombat.BlockRange))
								fn63("reach", 2, kamuiCombat.Reach, "M1 reach", nil, kamuiCombat.ReachStuds and fn61(kamuiCombat.ReachStuds))
								local sideDashAssist = kamuiCombat.SideDashAssist
								local enabled2, key

								if sideDashAssist then
									enabled2 = sideDashAssist.Enabled
									key = sideDashAssist.Key
									sideDashAssist = sideDashAssist.Mode
								else
									enabled2 = sideDashAssist
									key = sideDashAssist
								end

								fn63("dashassist", 2, enabled2, "Dash Assist", key, sideDashAssist)
								fn63("dashmult", 3, kamuiMovement.Enabled and kamuiMovement.Distance ~= 1, "Dash multiplier", nil, kamuiMovement.Distance and string.format("%.2fx", kamuiMovement.Distance))
								fn63("nosidecd", 3, kamuiMovement.NoSideCD, "No side dash cooldown")

								fn63("nostun", 3, kamuiMovement.NoStun, "No stun")

								fn63("nofatigue", 3, kamuiMovement.NoFatigue, "No fatigue")
								fn63("walkjump", 3, kamuiMovement.SJEnabled, "WalkSpeed / Jump height", nil, kamuiMovement.WalkSpeed and fn61(kamuiMovement.WalkSpeed) .. " / " .. fn61(kamuiMovement.JumpPower))
								fn63("blink", 3, kamuiMovement.Blinking, "Blink", kamuiMovement.BlinkKey, nil)
								local fakeLag = kamuiMovement.FakeLag
								local fakeLagKey = kamuiMovement.FakeLagKey
								local str6

								if kamuiMovement.FakeLagMs then
									str6 = fn61(kamuiMovement.FakeLagMs) .. "ms"
								else
									str6 = nil
								end

								fn63("fakelag", 3, fakeLag, "Fake lag", fakeLagKey, str6)
								local flying = kamuiMovement.Flying
								local flyKey = kamuiMovement.FlyKey
								local v60

								if kamuiMovement.FlySpeed then
									v60 = fn61(kamuiMovement.FlySpeed) or nil
								else
									v60 = nil
								end

								fn63("fly", 3, flying, "Fly", flyKey, v60)
								fn63("fps", 4, flag5, "FPS boost")
								fn63("death", 4, flag6, "Death counter")
								fn63("headless", 4, flag7, "Headless & Korblox")

								if #tbl27 == 0 then
									if kamuiArraylistCfg.Draggable then
										if not kamuiArraylistCfg.Title then
											tbl27[1] = { id = "__preview", cat = 0, text = fn60("Arraylist"), idx = 1 }
										end
									end
								end

								if kamuiArraylistCfg.Title then
									table.insert(tbl27, 1, { id = "__title", cat = -1, text = "KAMUI", idx = 0, title = true })
									return tbl27
								end
								return tbl27
							end

							local function fn63(arg2)
								if kamuiGuiState.rainbow then
									local max = math.max
									local v60 = kamuiGuiState.v
									return Color3.fromHSV((kamuiGuiState.phase + arg2) % 1, math.max(kamuiGuiState.s, 0.7), max(v60, 0.85))
								end

								return Color3.fromHSV(kamuiGuiState.h, kamuiGuiState.s, kamuiGuiState.v)
							end

							local tbl27 = {}

							local function fn64(arg2)
								local v60 = arg2
								local value = v60.vis.Value

								v60.slot.Size = UDim2.new(0, v60.w, 0, math.floor(v60.h * value + 0.5))
								v60.fr.Position = UDim2.new(0, v60.dir * (1 - value) * (v60.w + 24), 0, 0)
								local fr = v60.fr
								local backgroundTransparency

								if kamuiArraylistCfg.BG and not v60.title then
									backgroundTransparency = 1 - (1 - kamuiArraylistCfg.BGTrans) * value or 1
								else
									backgroundTransparency = 1
								end

								fr.BackgroundTransparency = backgroundTransparency

								v60.label.TextTransparency = 1 - value
								local label = v60.label
								local textStrokeTransparency

								if v60.title then
									textStrokeTransparency = 1 - 0.65 * value

									if not textStrokeTransparency then
										if kamuiArraylistCfg.Shadow then
											textStrokeTransparency = 1 - 0.45 * value or 1
										else
											textStrokeTransparency = 1
										end
									end
								elseif kamuiArraylistCfg.Shadow then
									textStrokeTransparency = 1 - 0.45 * value or 1
								else
									textStrokeTransparency = 1
								end

								label.TextStrokeTransparency = textStrokeTransparency
								v60.bar.BackgroundTransparency = 1 - value
								v60.stroke.Transparency = 1 - (1 - v60.strokeT) * value

								if v60.logoL then
									v60.logoL.ImageTransparency = 1 - value
									v60.logoA.ImageTransparency = 1 - value
									return
								end
							end

							local function fn65(arg2, value, arg3)
								if arg2.tween then
									arg2.tween:Cancel()
									arg2.tween = nil
								end

								if kamuiArraylistCfg.Anim then
									local tween = TweenService:Create(arg2.vis, TweenInfo.new(0.22 / kamuiArraylistCfg.AnimSpeed, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Value = value })
									arg2.tween = tween

									tween.Completed:Connect(function(playbackState)
										if playbackState == Enum.PlaybackState.Completed then
											if arg3 then
												arg3()
												return
											end
										end
									end)

									tween:Play()
									return
								end

								arg2.vis.Value = value
								if arg3 then
									arg3()
									return
								end
							end

							local function fn66(arg2)
								local v60 = arg2
								local size = kamuiArraylistCfg.Size
								local n64

								if v60.title then
									n64 = 10
								else
									n64 = 0
								end

								local textSize = size + n64
								local v61 = fn59(v60.title)
								local v62 = fn56()

								local visible = kamuiArraylistCfg.Bar ~= "Off"
								local barThick

								if visible then
									visible = not v60.title

									if visible then
										barThick = kamuiArraylistCfg.BarThick or 0
									else
										barThick = 0
									end
								else
									barThick = 0
								end

								local pad = kamuiArraylistCfg.Pad
								local n67

								if kamuiArraylistCfg.Bar ~= "Left" then
									n67 = 0
								else
									n67 = barThick
								end

								local n68 = pad + n67

								local pad2 = kamuiArraylistCfg.Pad
								local n70

								if kamuiArraylistCfg.Bar ~= "Right" then
									n70 = 0
								else
									n70 = barThick
								end

								local n71 = pad2 + n70
								local x = TextService:GetTextSize(v60.text, textSize, v61, Vector2.new(1000, 100)).X
								local n72

								if v60.title and v60.logoL then
									n72 = textSize + 4 or 0
								else
									n72 = 0
								end

								v60.w = math.ceil(x) + n68 + n71 + n72
								v60.h = textSize + 6
								local dir

								if v62 then
									dir = 1
								else
									dir = -1
								end

								v60.dir = dir

								v60.fr.Size = UDim2.new(0, v60.w, 0, v60.h)
								v60.fr.Active = kamuiArraylistCfg.Draggable
								v60.fr.ClipsDescendants = kamuiArraylistCfg.Radius > 0

								v60.corner.CornerRadius = UDim.new(0, kamuiArraylistCfg.Radius)

								if v60.title then
									v60.stroke.Enabled = false
									v60.strokeT = 1
								elseif kamuiArraylistCfg.Outline ~= "Outline" then
									if kamuiArraylistCfg.Outline ~= "Glow" then
										v60.stroke.Enabled = false
										v60.strokeT = 1
									else
										local stroke = v60.stroke
										v60.stroke.Enabled = true
										stroke.Thickness = 3
										v60.strokeT = 0.65
									end
								else
									local stroke = v60.stroke
									v60.stroke.Enabled = true
									stroke.Thickness = 1
									v60.strokeT = 0.15
								end

								local label = v60.label
								label.Font = v61
								label.TextSize = textSize
								label.Text = v60.text
								label.Position = UDim2.new(0, n68 + n72, 0, 0)
								label.Size = UDim2.new(1, -(n68 + n71 + n72), 1, 0)
								local right

								if v60.logoL then
									for _, v63 in ipairs({ v60.logoL, v60.logoA }) do
										v63.Size = UDim2.new(0, textSize, 0, textSize)
										v63.Position = UDim2.new(0, n68, 0.5, -math.floor(textSize / 2))
									end

									if v62 then
										right = Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
									else
										right = Enum.TextXAlignment.Left
									end
								elseif v62 then
									right = Enum.TextXAlignment.Right or Enum.TextXAlignment.Left
								else
									right = Enum.TextXAlignment.Left
								end

								label.TextXAlignment = right
								local n75 = math.floor(kamuiArraylistCfg.Radius * 0.6)
								local bar = v60.bar
								bar.Visible = visible
								bar.Size = UDim2.new(0, barThick, 1, -2 * n75)

								if kamuiArraylistCfg.Bar ~= "Left" then
									local udim2 = UDim2.new(1, 0, 0, n75)
									bar.AnchorPoint = Vector2.new(1, 0)
									bar.Position = udim2
								else
									local udim2 = UDim2.new(0, 0, 0, n75)
									bar.AnchorPoint = Vector2.new(0, 0)
									bar.Position = udim2
								end

								v60.ver = ver
								fn64(v60)
							end

							local tbl28 = nil

							local function fn67(arg2)
								local LogoAccent, LogoLight
								local v60 = arg2
								local frame14 = Instance.new("Frame")
								frame14.BackgroundTransparency = 1
								frame14.BorderSizePixel = 0
								frame14.Size = UDim2.new(0, 10, 0, 0)
								local frame15 = Instance.new("Frame")
								frame15.BackgroundColor3 = Color3.new(0.03137255, 0.03137255, 0.03529412)
								frame15.BorderSizePixel = 0
								frame15:SetAttribute("KamuiSkinned", true)
								frame15.Parent = frame14
								local uiCorner = Instance.new("UICorner")
								uiCorner.Parent = frame15
								local uiStroke3 = Instance.new("UIStroke")
								uiStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
								uiStroke3.Enabled = false
								uiStroke3.Parent = frame15
								local textLabel9 = Instance.new("TextLabel")
								textLabel9.BackgroundTransparency = 1
								textLabel9.TextStrokeColor3 = Color3.new(0, 0, 0)
								textLabel9:SetAttribute("KamuiSkinned", true)
								textLabel9:SetAttribute("KamuiKeepFont", true)
								textLabel9.Parent = frame15
								local frame16 = Instance.new("Frame")
								frame16.BorderSizePixel = 0
								frame16:SetAttribute("KamuiSkinned", true)
								frame16.Parent = frame15
								local v61 = nil
								local v62 = nil

								if v60 == "__title" then
									v61 = nil
									v62 = nil

									if _G.KAMUI_LogoLight then
										v61 = nil
										v62 = nil

										if _G.KAMUI_LogoAccent then
											local function fn68(name, image, imageColor3)
												local imageLabel = Instance.new("ImageLabel")
												imageLabel.Name = name
												imageLabel.BackgroundTransparency = 1
												imageLabel.BorderSizePixel = 0
												imageLabel.Image = image
												imageLabel.ImageColor3 = imageColor3
												imageLabel.ScaleType = Enum.ScaleType.Fit
												imageLabel:SetAttribute("KamuiSkinned", true)
												imageLabel.Parent = frame15
												return 231919606, imageLabel
											end

											LogoLight, v61 = fn68("LogoLight", _G.KAMUI_LogoLight, Color3.new(1, 1, 1))

											LogoAccent, v62 = fn68("LogoAccent", _G.KAMUI_LogoAccent, Color3.fromHSV(kamuiGuiState.h, kamuiGuiState.s, kamuiGuiState.v))
										end
									end
								end

								local numberValue = Instance.new("NumberValue")
								numberValue.Parent = frame14

								local tbl29 = {
									id = v60,
									slot = frame14,
									fr = frame15,
									corner = uiCorner,
									stroke = uiStroke3,
									label = textLabel9,
									bar = frame16,
									vis = numberValue,
									logoL = v61,
									logoA = v62,
									text = "",
									cat = 0,
									idx = 0,
									w = 10,
									h = 18,
									dir = 1,
									strokeT = 1,
									ver = -1,
									leaving = false,
								}

								local changed = numberValue.Changed
								local v63 = changed
								local connect = changed.Connect

								local function fn68()
									fn64(tbl29)
								end

								connect(v63, fn68)
								local inputBegan = frame15.InputBegan
								local v64 = inputBegan
								local connect2 = inputBegan.Connect

								local function fn69(arg3)
									if kamuiArraylistCfg.Draggable then
										if arg3.UserInputType ~= Enum.UserInputType.MouseButton1 then
											if arg3.UserInputType ~= Enum.UserInputType.Touch then
												return
											end
										end

										tbl28 = { input = arg3, sx = arg3.Position.X, sy = arg3.Position.Y, ox = kamuiArraylistCfg.OffX, oy = kamuiArraylistCfg.OffY }
										return
									end
								end

								connect2(v64, fn69)
								frame14.Parent = frame13
								return tbl29
							end

							tbl26[#tbl26 + 1] = UserInputService.InputChanged:Connect(function(input)
								local v60 = input

								if tbl28 then
									if fn32() then
										local n64, n65, n66, n67, v61, floor, clamp, ox, v62, floor2, clamp2, oy

										if v60 ~= tbl28.input then
											if v60.UserInputType == Enum.UserInputType.MouseMovement then
												if tbl28.input.UserInputType == Enum.UserInputType.MouseButton1 then
													n64 = v60.Position.X - tbl28.sx

													n67 = v60.Position.Y - tbl28.sy
													v61 = kamuiArraylistCfg
													floor = math.floor
													clamp = math.clamp
													ox = tbl28.ox

													if fn56() then
														local n68 = -n64
														n64 = n68 or n64
													end

													v61.OffX = floor(clamp(ox + n64, tbl24.OffX[1], tbl24.OffX[2]) + 0.5)
													v62 = kamuiArraylistCfg
													floor2 = math.floor
													clamp2 = math.clamp
													oy = tbl28.oy

													if fn57() then
														local n68 = -n67
														n67 = n68 or n67
													end

													v62.OffY = floor2(clamp2(oy + n67, tbl24.OffY[1], tbl24.OffY[2]) + 0.5)
													fn58()
													return
												end
											end

											return
										end

										n64 = v60.Position.X - tbl28.sx

										n67 = v60.Position.Y - tbl28.sy
										v61 = kamuiArraylistCfg
										floor = math.floor
										clamp = math.clamp
										ox = tbl28.ox

										if fn56() then
											n64 = -n64 or n64
										end

										v61.OffX = floor(clamp(ox + n64, tbl24.OffX[1], tbl24.OffX[2]) + 0.5)
										v62 = kamuiArraylistCfg
										floor2 = math.floor
										clamp2 = math.clamp
										oy = tbl28.oy

										if fn57() then
											n67 = -n67 or n67
										end

										v62.OffY = floor2(clamp2(oy + n67, tbl24.OffY[1], tbl24.OffY[2]) + 0.5)
										fn58()
										return
									end

									return
								end
							end)

							local n62 = #tbl26 + 1

							local function fn68(input)
								if tbl28 then
									if input ~= tbl28.input then
										if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
											return
										end
									end

									tbl28 = nil
									fn43()
									fn49()
									return
								end
							end

							tbl26[n62] = UserInputService.InputEnded:Connect(fn68)

							local connection4 = nil

							connection4 = v26.Heartbeat:Connect(function(deltaTime)
								if fn32() then
									return
								end
								connection4:Disconnect()

								for _, v61 in ipairs(tbl26) do
									local function fn69()
										v61:Disconnect()
									end

									pcall(fn69)
								end

								local function fn69()
									screenGui3:Destroy()
								end

								pcall(fn69)
							end)
						end

						fn34("Frame", 465864195, {
							Name = "Spacer",
							BackgroundTransparency = 1,
							BorderSizePixel = 0,
							Size = UDim2.new(1, 0, 0, 10),
							LayoutOrder = v42.nextOrder(page),
						}, page)

						do
							local Frame6, v59 = fn34("Frame", 465864195, {
								Name = "ResetCard",
								BackgroundColor3 = panel,
								BorderSizePixel = 0,
								Size = UDim2.new(1, 0, 0, 34),
								LayoutOrder = v42.nextOrder(page),
							}, page)

							v42.corner(v59, 10)
							v42.stroke(v59, line)

							local TextButton, v60 = fn34("TextButton", 465864195, {
								Name = "ResetBtn",
								BackgroundTransparency = 1,
								Size = UDim2.new(1, 0, 1, 0),
								Font = Enum.Font.GothamBold,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								Text = "Reset to default",
							}, v59)

							v60.MouseButton1Click:Connect(function()
								local v61 = kamuiGuiState
								local v62 = kamuiGuiState
								local s = tbl17.s
								local v63 = tbl17.v
								kamuiGuiState.h = tbl17.h
								v61.s = s
								v62.v = v63
								kamuiGuiState.rainbow = false
								kamuiGuiState.speed = 1
								fn46()
								kamuiGuiState.font = "Gotham"
								fn41()
								v56.Text = "Gotham"
								fn47(false)
								flag11 = true
								fn43()
							end)
						end

						do
							local function fn56(arg2, arg3, arg4)
								local v59 = arg2
								local v60 = arg3
								local v61 = arg4
								local color5 = Color3.fromHSV(v59, v60, v61)
								local n61 = math.floor(color5.R * 255 + 0.5)
								local n62 = math.floor(color5.G * 255 + 0.5)

								local n63 = math.floor(color5.B * 255 + 0.5)
								v49.BackgroundColor3 = color5

								if not v51:IsFocused() then
									v51.Text = string.format("#%02X%02X%02X", n61, n62, n63)
								end

								if not v52:IsFocused() then
									v52.Text = string.format("%d  %d  %d", n61, n62, n63)
								end

								local v63 = v51

								local text

								if v61 > 0.35 then
									text = color5
								else
									text = tbl14.Text
								end

								v63.TextColor3 = text
								v45.BackgroundColor3 = Color3.fromHSV(v59, 1, 1)
								v46.Position = UDim2.new(v60, 0, 1 - v61, 0)
								v48.Position = UDim2.new(0.5, 0, v59, 0)

								for _, v64 in ipairs(tbl21) do
									local stroke = v64.stroke
									local rainbow = kamuiGuiState.rainbow
									local enabled = not rainbow

									if not rainbow then
										enabled = math.abs(v64.s - kamuiGuiState.s) < 0.02 and math.abs(v64.v - kamuiGuiState.v) < 0.02 and (v64.s < 0.08 or math.min(math.abs(v64.h - kamuiGuiState.h), 1 - math.abs(v64.h - kamuiGuiState.h)) < 0.01)
									end

									stroke.Enabled = enabled
								end

								fn45(color5)
								local v64 = v53
								local color6

								if kamuiGuiState.rainbow then
									color6 = color5
								else
									color6 = Color3.new(0.16470589, 0.16470589, 0.1764706)
								end

								v64.BackgroundColor3 = color6
								local v65 = v54
								local udim2

								if kamuiGuiState.rainbow then
									udim2 = UDim2.new(1, -17, 0.5, -7)
								else
									udim2 = UDim2.new(0, 3, 0.5, -7)
								end

								v65.Position = udim2
								local v66 = v54
								local color7

								if kamuiGuiState.rainbow then
									color7 = Color3.new(1, 1, 1)
								else
									color7 = Color3.new(0.7411765, 0.72156864, 0.72156864)
								end

								v66.BackgroundColor3 = color7
								v55.BackgroundColor3 = color5
								v57.ScrollBarImageColor3 = color5

								for k, v67 in pairs(tbl22) do
									local mutedText

									if k == kamuiGuiState.font then
										mutedText = color5
									else
										mutedText = tbl14.MutedText
									end

									v67.TextColor3 = mutedText
								end
							end

							fn37()
							fn38()
							fn56(kamuiGuiState.h, kamuiGuiState.s, kamuiGuiState.v)
							fn42()
							v56.Text = kamuiGuiState.font
							local n60 = 0
							local now2 = os.clock()
							local now3 = os.clock()
							local tbl27 = {}

							local function fn57(arg2, arg3)
								if tbl27[arg2] then
									return
								end
								tbl27[arg2] = true

								task.spawn(function()
									local v59, v60, v61 = ipairs(fn36())
									local n61 = 0
									q_1 = 2
									t_1 = geniter({}, v59, v60, v61)

									for _, v62 in v59, v60, v61 do
										for _, descendant in ipairs(v62:GetDescendants()) do
											arg3(descendant)
											n61 += 1
											if n61 % 300 ~= 0 then
												continue
											end
											v26.Heartbeat:Wait()
											if fn32() then
												continue
											end
											tbl27[arg2] = false
											return
										end
									end

									tbl27[arg2] = false
								end)
							end

							local connection4 = nil

							connection4 = v26.RenderStepped:Connect(function(deltaTime)
								local v59 = deltaTime

								if fn32() then
									if page.Parent then
										local now4 = os.clock()

										if kamuiGuiState.rainbow then
											flag11 = true
											kamuiGuiState.phase = (kamuiGuiState.phase + v59 * 0.12 * kamuiGuiState.speed) % 1
										end

										local rainbow = kamuiGuiState.rainbow or math.abs(kamuiGuiState.h - tbl17.h) > 0.0001 or math.abs(kamuiGuiState.s - tbl17.s) > 0.0001 or math.abs(kamuiGuiState.v - tbl17.v) > 0.0001

										if flag11 then
											if now4 - n60 >= 0.04 then
												flag11 = false
												n60 = now4

												if now4 - now2 >= 1.5 then
													now2 = now4
													fn57("accent", fn35)
												end

												local h, s, v60 = fn38()

												if not kamuiGuiState.rainbow then
													h = kamuiGuiState.h
													s = kamuiGuiState.s
													v60 = kamuiGuiState.v
												end

												fn56(h, s, v60)
											elseif rainbow then
												if now4 - now2 >= 4 then
													now2 = now4
													fn57("accent", fn35)
												end
											end
										elseif rainbow then
											if now4 - now2 >= 4 then
												now2 = now4
												fn57("accent", fn35)
											end
										end

										if now4 - now3 >= 4 then
											now3 = now4
											fn42()

											if kamuiGuiState.font ~= "Gotham" then
												local v60 = tbl19[kamuiGuiState.font]
												local n64, fn58

												if v60 then
													fn58 = function(arg2)
														fn40(arg2, v60)
													end
												else
													local gotham = tbl19.Gotham

													fn58 = function(arg2)
														fn40(arg2, gotham)
													end
												end

												fn57("font", fn58)
												return
											end

											return
										end

										return
									end

									connection4:Disconnect()
									return
								end

								connection4:Disconnect()
							end)
						end
					end

					n55 = 284833749
					_G.KAMUI_BuildGUI = kamuiBuildGUI
				end
			end

			do
				local v42 = _G
				local kamuiCombat = _G.KAMUI_Combat
				local n55, fn34

				if kamuiCombat then
					v42.KAMUI_Combat = kamuiCombat
				else
					v42.KAMUI_Combat = {}
				end
				fn34 = function()
					local kamuiCombat2 = _G.KAMUI_Combat
					kamuiCombat2.Enabled = false
					kamuiCombat2.Range = 18
					kamuiCombat2.CatchPredictionMs = 180
					kamuiCombat2.CatchReach = 15
					kamuiCombat2.CatchGhostBlock = false
					kamuiCombat2.CatchGhostHoldSeconds = 0.06
					kamuiCombat2.CatchKeyMode = false
					kamuiCombat2.CatchKey = "None"
					kamuiCombat2.CatchManualMobile = false
					kamuiCombat2.CatchManualButtonSize = 84
					kamuiCombat2.Speed = 60
					kamuiCombat2.Cooldown = 0
					kamuiCombat2.LockAim = false
					kamuiCombat2.LockAimMode = "Legit"
					kamuiCombat2.Aimbot = false
					kamuiCombat2.AimKey = "V"

					if kamuiCombat2.ShiftlockDetect == nil then
						kamuiCombat2.ShiftlockDetect = true
					end

					kamuiCombat2.AimMobile = false
					kamuiCombat2.Method = "Remote"
					kamuiCombat2.FOV = false
					kamuiCombat2.Smooth = 0
					kamuiCombat2.Block = false
					kamuiCombat2.BlockRange = 12
					kamuiCombat2.BlockFOV = false
					kamuiCombat2.BlockLockAim = false
					kamuiCombat2.BlockLockAimMode = "Legit"
					kamuiCombat2.BlockAutoM1 = false
					kamuiCombat2.BlockDashPredict = false
					local v44, v45, v46 = ipairs(_G.KAMUI_PlayersConns or {})
					t_1 = geniter({}, v44, v45, v46)
					local t57_92_d1_1 = table.pack(t_1())

					if t57_92_d1_1[1] then
						local v47 = t57_92_d1_1[3]
						local v48 = pcall

						local function fn35()
							v47:Disconnect()
						end

						while true do
							v48(fn35)
							local v49 = table.pack(t_1())

							if v49[1] then
								local v50 = v49[3]
								v48 = pcall

								fn35 = function()
									v50:Disconnect()
								end
							else
								break
							end
						end
					end

					local Players2 = game:GetService("Players")
					local players = Players2:GetPlayers()

					local function fn35()
						players = Players2:GetPlayers()
					end

					local playerRemoving = Players2.PlayerRemoving
					local connect = playerRemoving.Connect

					local function fn36()
						task.defer(fn35)
					end

					_G.KAMUI_PlayersConns = { Players2.PlayerAdded:Connect(fn35), connect(playerRemoving, fn36) }

					local function getPlayers()
						return players
					end

					kamuiCombat2.GetPlayers = getPlayers
					local obj = setmetatable({}, { __mode = "k" })

					kamuiCombat2.PartsOf = function(arg2)
						local v47 = obj[arg2]

						if v47 then
							if v47.root.Parent == arg2 then
								if v47.hum.Parent == arg2 then
									return v47
								end
							end
						end

						local humanoidRootPart = arg2:FindFirstChild("HumanoidRootPart")
						local humanoid = arg2:FindFirstChildOfClass("Humanoid")

						if humanoidRootPart then
							if humanoid then
								local tbl17 = { root = humanoidRootPart, hum = humanoid }
								obj[arg2] = tbl17
								return tbl17
							end

							obj[arg2] = nil
							return nil
						end

						obj[arg2] = nil
						return nil
					end
				end

				fn34()
			end

			do
				do
					local function kamuiBuildCombat(arg)
						local manualMode, textButton21
						local v42 = arg
						local kamuiCombatTab = _G.KAMUI_CombatTab
						local page = kamuiCombatTab and kamuiCombatTab.Page
						if not page then
							return
						end
						v42.setupPage(page)
						local kamuiCombat = _G.KAMUI_Combat

						local kamuiM1TestBridge = {
							toggles = {},
							sliders = {},
							groups = {},
							valid = fn32,
							accent = function()
								return tbl14.Red
							end,
						}

						_G.KAMUI_M1TestBridge = kamuiM1TestBridge
						local chip = v42.CHIP
						local line = v42.LINE
						local color2 = Color3.new(1, 1, 1)
						local color3 = Color3.new(0.16470589, 0.16470589, 0.1764706)
						local color4 = Color3.new(0.7411765, 0.72156864, 0.72156864)

						local function fn34(arg3, arg4, arg5)
							local v43 = v42.make(arg3, arg4, arg5)
							v43:SetAttribute("KamuiSkinned", true)
							return 432474117, v43
						end

						local v43 = v42.card(page, "M1 catch")

						local function fn35(arg2, text, arg3)
							local tbl17 = { Name = "RowLabel", BackgroundTransparency = 1 }
							local udim2

							if arg3 then
								udim2 = UDim2.new(0, 12, 0, 5)
							else
								udim2 = UDim2.new(0, 12, 0, 0)
							end

							tbl17.Position = udim2
							local udim22

							if arg3 then
								udim22 = UDim2.new(1, -100, 0, 20)
							else
								udim22 = UDim2.new(1, -90, 1, 0)
							end

							tbl17.Size = udim22
							tbl17.Font = Enum.Font.GothamMedium
							tbl17.TextSize = 12
							tbl17.TextColor3 = tbl14.Text
							tbl17.TextXAlignment = Enum.TextXAlignment.Left
							tbl17.Text = text
							fn34("TextLabel", tbl17, arg2)
							if arg3 then
								v42.subtitle(arg2, arg3, 100)
								return
							end
						end

						local function fn36(arg2, arg3, arg4, arg6, arg7, arg8)
							local v44 = arg2
							local v45 = arg3
							local v46 = arg4
							local v47 = arg6
							local v48 = arg7
							local v49 = arg8
							local frame13, v50 = fn34("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
							local addRow = v42.addRow
							local v51, rowSub

							if v48 then
								v51 = v48
							else
								v51 = v43
							end
							if v45 then
								rowSub = v42.ROW_SUB or v42.ROW
							else
								rowSub = v42.ROW
							end

							addRow(v51, v50, rowSub)
							fn35(v50, v44, v45)

							local frame14, v52 = fn34("Frame", {
								BorderSizePixel = 0,
								AnchorPoint = Vector2.new(1, 0.5),
								Position = UDim2.new(1, -12, 0.5, 0),
								Size = UDim2.new(0, 36, 0, 20),
								BackgroundColor3 = color3,
							}, v50)

							v42.corner(v52, 10)

							local frame15, v53 = fn34("Frame", {
								BorderSizePixel = 0,
								Size = UDim2.new(0, 14, 0, 14),
								Position = UDim2.new(0, 3, 0.5, -7),
								BackgroundColor3 = color4,
							}, v52)

							v42.corner(v53, 7)

							local function fn37()
								local v54 = v46()
								local v55 = v52
								local red

								if v54 then
									red = tbl14.Red or Color3.new(0.16470589, 0.16470589, 0.1764706)
								else
									red = Color3.new(0.16470589, 0.16470589, 0.1764706)
								end

								v55.BackgroundColor3 = red
								local v56 = v53
								local udim2

								if v54 then
									udim2 = UDim2.new(1, -17, 0.5, -7)
								else
									udim2 = UDim2.new(0, 3, 0.5, -7)
								end

								v56.Position = udim2
								local v57 = v53
								local color5

								if v54 then
									color5 = Color3.new(1, 1, 1)
								else
									color5 = Color3.new(0.7411765, 0.72156864, 0.72156864)
								end

								v57.BackgroundColor3 = color5
							end

							fn37()
							local textButton20, v54 = fn34("TextButton", { BackgroundTransparency = 1, Text = "", Size = UDim2.new(1, 0, 1, 0) }, v50)

							local function fn38()
								if fn32() then
									if v49 then
										if not v49() then
											return
										end
									end

									v47(not v46())
									fn37()
									return
								end
							end

							v54.MouseButton1Click:Connect(fn38)

							if v48 then
								for _, group in pairs(kamuiM1TestBridge.groups) do
									if group.card == v48 then
										group.toggles[v44] = { get = v46, toggle = fn38, row = v50 }
									end
								end

								return v50, fn37
							end

							kamuiM1TestBridge.toggles[v44] = { get = v46, toggle = fn38, row = v50 }
							return v50, fn37
						end

						local function fn37(arg3, arg4, arg5, arg6, arg7, arg8)
							local frame13, v44 = fn34("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
							v42.addRow(v43, v44, v42.ROW)
							fn35(v44, arg3, nil)

							local function fn38(arg9)
								return string.format("%." .. arg8 .. "f", arg9)
							end

							local textBox2, v45 = fn34("TextBox", {
								BackgroundColor3 = chip,
								BorderSizePixel = 0,
								Position = UDim2.new(1, -68, 0.5, -13),
								Size = UDim2.new(0, 56, 0, 26),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								ClearTextOnFocus = false,
								Text = fn38(arg4()),
							}, v44)

							v42.corner(v45, 6)
							v42.stroke(v45, line)

							local function fn39(arg9)
								if fn32() then
									local num = tonumber(arg9)

									if num then
										arg5(math.clamp(num, arg6, arg7))
									end

									v45.Text = fn38(arg4())
									return
								end
							end

							local focusLost = v45.FocusLost

							local v46 = focusLost
							local connect = focusLost.Connect

							local function fn40()
								fn39(v45.Text)
							end

							connect(v46, fn40)
							kamuiM1TestBridge.range = { get = arg4, set = fn39, min = arg6, max = arg7 }

							return v44
						end

						local function fn38(arg2, arg3, arg4, arg6, arg7, arg8, arg9)
							local v44 = arg2
							local v45 = arg3
							local v46 = arg4

							local v48 = arg6
							local v49 = arg7
							local v50 = arg8
							local v51 = arg9
							local frame13, v52 = fn34("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
							v42.addRow(v51 or v43, v52, v42.ROW)

							fn34("TextLabel", {
								Name = "RowLabel",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 0),
								Size = UDim2.new(0.34, -12, 1, 0),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = v44,
							}, v52)

							local frame14, v53 = fn34("Frame", {
								Name = "SliderBack",
								BackgroundColor3 = chip,
								BorderSizePixel = 0,
								Position = UDim2.new(0.36, 0, 0.5, -3),
								Size = UDim2.new(0.42, 0, 0, 6),
							}, v52)

							v42.corner(v53, 3)
							v53:SetAttribute("KamuiNoDrag", true)
							local frame15, v54 = fn34("Frame", { BackgroundColor3 = tbl14.Red, BorderSizePixel = 0, Size = UDim2.new(0, 0, 1, 0) }, v53)
							local v55 = v54
							v42.corner(v55, 3)

							local textLabel9, v56 = fn34("TextLabel", {
								BackgroundTransparency = 1,
								AnchorPoint = Vector2.new(1, 0),
								Position = UDim2.new(1, -12, 0, 0),
								Size = UDim2.new(0.2, 0, 1, 0),
								Font = Enum.Font.RobotoMono,
								TextSize = 12,
								TextColor3 = tbl14.BrightRed,
								TextXAlignment = Enum.TextXAlignment.Right,
								Text = "",
							}, v52)

							local v57 = v56

							local function fn39()
								local n65 = v49 - v48
								v55.Size = UDim2.new(math.clamp((v45() - v48) / n65, 0, 1), 0, 1, 0)
								v57.Text = v50(v45())
							end

							fn39()

							local textButton20, v58 = fn34("TextButton", {
								Name = "SliderHit",
								BackgroundTransparency = 1,
								Text = "",
								ZIndex = 10,
								Position = UDim2.new(0.34, 0, 0, 0),
								Size = UDim2.new(0.46, 0, 1, 0),
							}, v52)

							v58:SetAttribute("KamuiNoDrag", true)
							local flag11 = false

							local function fn40(arg10)
								if fn32() then
									v46(math.clamp(tonumber(arg10) or v48, v48, v49))
									fn39()
									return
								end
							end

							local n67, fn41

							if v51 then
								for _, group in pairs(kamuiM1TestBridge.groups) do
									if group.card == v51 then
										group.sliders[v44] = { get = v45, set = fn40, min = v48, max = v49, format = v50, row = v52 }
									end
								end
							else
								kamuiM1TestBridge.sliders[v44] = { get = v45, set = fn40, min = v48, max = v49, format = v50, row = v52 }
							end
							fn41 = function(arg10)
								local n68 = v49 - v48
								fn40(v48 + math.clamp((arg10 - v53.AbsolutePosition.X) / math.max(1, v53.AbsoluteSize.X), 0, 1) * n68)
							end

							local inputBegan = v58.InputBegan
							local v59 = inputBegan
							local connect = inputBegan.Connect

							connect(v59, function(arg10)
								if arg10.UserInputType ~= Enum.UserInputType.MouseButton1 then
									if arg10.UserInputType ~= Enum.UserInputType.Touch then
										return
									end
								end

								flag11 = true
								_G.KAMUI_SliderHeld = true
								local sf = v58:FindFirstAncestorWhichIsA("ScrollingFrame")
								if sf then sf.ScrollingEnabled = false end
								fn41(arg10.Position.X)
							end)

							local inputChanged = UserInputService.InputChanged
							local v60 = inputChanged
							local connect2 = inputChanged.Connect

							local function fn42(arg10)
								if flag11 then
									if fn32() then
										if arg10.UserInputType ~= Enum.UserInputType.MouseMovement then
											if arg10.UserInputType ~= Enum.UserInputType.Touch then
												return
											end
										end

										fn41(arg10.Position.X)
										return
									end
								end
							end

							connect2(v60, fn42)

							UserInputService.InputEnded:Connect(function(input)
								if flag11 then
									if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
										flag11 = false
										_G.KAMUI_SliderHeld = false
										local sf = v58:FindFirstAncestorWhichIsA("ScrollingFrame")
										if sf then sf.ScrollingEnabled = true end
										return
									end
								end
							end)

							return v52
						end

						local v44 = nil
						local v45 = nil
						local v46 = nil
						local v47 = nil
						local v48 = nil

						fn36("M1 catch", "Catch someone dashing at you", function()
							return kamuiCombat.Enabled
						end, function(enabled)
							kamuiCombat.Enabled = enabled

							if not enabled then
								if kamuiCombat.CancelCatchGhostBlock then
									kamuiCombat.CancelCatchGhostBlock()
								end

								if kamuiCombat.StopCatchLock then
									kamuiCombat.StopCatchLock()
								end

								local v49 = kamuiCombat
								kamuiCombat.FOV = false
								v49.LockAim = false
								local v50 = kamuiCombat
								local v51 = kamuiCombat
								kamuiCombat.CatchGhostBlock = false
								v50.CatchKeyMode = false
								v51.CatchManualMobile = false

								if v44 then
									v44()
								end

								if v45 then
									v45()
								end

								if v46 then
									v46()
								end

								if v47 then
									v47()
								end

								if v48 then
									v48()
								end
							end

							if kamuiCombat.RefreshCatchManualUI then
								kamuiCombat.RefreshCatchManualUI()
								return
							end
						end)

						local v49 = nil
						local mobileButton = nil
						local buttonSize = nil
						local textButton20 = nil
						local textLabel9 = nil
						local frame13 = nil
						local uiStroke3 = nil
						local v50 = nil
						local flag11 = false
						local flag12 = false
						local v51 = nil

						local function refreshCatchManualUI()
							local catchKeyMode = kamuiCombat.CatchKeyMode

							if v49 then
								v49.Visible = catchKeyMode
							end

							if mobileButton then
								mobileButton.Visible = catchKeyMode
							end

							if buttonSize then
								buttonSize.Visible = catchKeyMode
							end

							if textButton20 then
								local v52 = textButton20

								v52.Visible = kamuiCombat.Enabled and catchKeyMode and kamuiCombat.CatchManualMobile
								local v53 = frame13
								local brightRed

								if kamuiCombat.Enabled then
									brightRed = tbl14.BrightRed or Color3.new(0.27450982, 0.27450982, 0.2901961)
								else
									brightRed = Color3.new(0.27450982, 0.27450982, 0.2901961)
								end

								v53.BackgroundColor3 = brightRed
								local v54 = textLabel9
								local text

								if kamuiCombat.Enabled then
									text = tbl14.Text or tbl14.MutedText
								else
									text = tbl14.MutedText
								end

								v54.TextColor3 = text
								local v55 = uiStroke3

								local red

								if kamuiCombat.Enabled then
									red = tbl14.Red or Color3.new(0.22745098, 0.039215688, 0.05882353)
								else
									red = Color3.new(0.22745098, 0.039215688, 0.05882353)
								end

								v55.Color = red
							end
							if not catchKeyMode then
								flag11 = false
								flag12 = false
								v51 = nil
								if v50 then
									v50.Text = kamuiCombat.CatchKey
									return
								end
							end
						end

						kamuiCombat.RefreshCatchManualUI = refreshCatchManualUI

						manualMode, v46 = fn36("Manual mode", nil, function()
							return kamuiCombat.CatchKeyMode
						end, function(catchKeyMode)
							if kamuiCombat.CancelCatchGhostBlock then
								kamuiCombat.CancelCatchGhostBlock()
							end

							kamuiCombat.CatchKeyMode = catchKeyMode
							refreshCatchManualUI()
						end, nil, function()
							return kamuiCombat.Enabled
						end)

						local frame14, v53 = fn34("Frame", { Name = "M1CatchKeyRow", BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
						v49 = v53
						v42.addRow(v43, v49, v42.ROW)
						fn35(v49, "M1 catch keybind", nil)

						textButton21, v50 = fn34("TextButton", {
							Name = "M1CatchKey",
							BackgroundColor3 = chip,
							BorderSizePixel = 0,
							AutoButtonColor = false,
							AnchorPoint = Vector2.new(1, 0.5),
							Position = UDim2.new(1, -12, 0.5, 0),
							Size = UDim2.new(0, 80, 0, 26),
							Font = Enum.Font.GothamMedium,
							TextSize = 12,
							TextColor3 = tbl14.Text,
							Text = kamuiCombat.CatchKey,
						}, v49)

						v42.compactKeybind(v49, v50).MouseButton1Click:Connect(function()
							if fn32() then
								flag11 = false
								flag12 = false
								v51 = nil
								kamuiCombat.CatchKey = "None"
								v50.Text = kamuiCombat.CatchKey
								return
							end
						end)

						local function fn39()
							if fn32() then
								flag11 = true
								v50.Text = "Press key..."
								return
							end
						end

						local function fn40()
							if fn32() then
								flag11 = false
								flag12 = false
								v51 = nil
								kamuiCombat.CatchKey = "None"
								v50.Text = kamuiCombat.CatchKey
								return
							end
						end

						v50.MouseButton1Click:Connect(fn39)

						kamuiM1TestBridge.key = {
							capture = fn39,
							clear = fn40,
							get = function()
								return kamuiCombat.CatchKey
							end,
							capturing = function()
								return flag11
							end,
						}

						UserInputService.InputBegan:Connect(function(input, gameProcessed)
							local v54 = input
							local v55 = gameProcessed

							if fn32() then
								if v54.UserInputType == Enum.UserInputType.Keyboard then
									if flag11 then
										flag11 = false

										if v54.KeyCode ~= Enum.KeyCode.Escape then
											if v54.KeyCode ~= Enum.KeyCode.Unknown then
												kamuiCombat.CatchKey = v54.KeyCode.Name
											end
										end

										local keyCode = v54.KeyCode
										flag12 = true
										v51 = keyCode
										v50.Text = kamuiCombat.CatchKey
										return
									end

									if not (v55 or UserInputService:GetFocusedTextBox() or flag12) and kamuiCombat.Enabled then
										if kamuiCombat.CatchKeyMode then
											if kamuiCombat.CatchKey ~= "None" then
												if v54.KeyCode.Name == kamuiCombat.CatchKey then
													local keyCode = v54.KeyCode
													flag12 = true
													v51 = keyCode

													if kamuiCombat.TriggerCatchKey then
														kamuiCombat.TriggerCatchKey()
													end

													return
												end
											end

											return
										end

										return
									end
								end

								return
							end
						end)

						UserInputService.InputEnded:Connect(function(input)
							if input.UserInputType == Enum.UserInputType.Keyboard then
								if input.KeyCode == v51 then
									flag12 = false
									v51 = nil
									return
								end
							end
						end)

						mobileButton, v47 = fn36("Mobile button", "Show an on-screen M1 catch button", function()
							return kamuiCombat.CatchManualMobile
						end, function(catchManualMobile)
							kamuiCombat.CatchManualMobile = catchManualMobile
							refreshCatchManualUI()
						end, nil, function()
							local enabled = kamuiCombat.Enabled
							if enabled then
								return kamuiCombat.CatchKeyMode
							end
							return enabled
						end)

						local m1CatchManualButton = screenGui2:FindFirstChild("M1CatchManualButton")

						if m1CatchManualButton then
							m1CatchManualButton:Destroy()
						end

						textButton20 = Instance.new("TextButton")
						textButton20.Name = "M1CatchManualButton"
						textButton20:SetAttribute("KamuiSkinned", true)
						textButton20.ZIndex = 50
						textButton20.AnchorPoint = Vector2.new(0.5, 0.5)
						textButton20.Position = UDim2.new(0.7, 28, 0.52, 0)
						textButton20.Size = UDim2.fromOffset(kamuiCombat.CatchManualButtonSize, kamuiCombat.CatchManualButtonSize)
						textButton20.BackgroundColor3 = tbl14.BackgroundLight
						textButton20.BackgroundTransparency = 0
						textButton20.BorderSizePixel = 0
						textButton20.AutoButtonColor = false
						textButton20.Text = ""
						textButton20.Visible = false
						textButton20.Draggable = true
						textButton20.Active = true
						textButton20.Parent = screenGui2
						v42.pinToggle(v43, textButton20, "Pin mode")
						v42.corner(textButton20, kamuiCombat.CatchManualButtonSize / 2)
						uiStroke3 = Instance.new("UIStroke")
						uiStroke3.Thickness = 1
						uiStroke3.Parent = textButton20
						frame13 = Instance.new("Frame")
						frame13.Name = "M1CatchDot"
						frame13.AnchorPoint = Vector2.new(0.5, 0.5)
						frame13.Position = UDim2.new(0.5, 0, 0.68, 0)
						frame13.Size = UDim2.new(0, 5, 0, 5)
						frame13.BorderSizePixel = 0
						frame13.ZIndex = 51
						frame13.Parent = textButton20
						v42.corner(frame13, 100)
						textLabel9 = Instance.new("TextLabel")
						textLabel9.Name = "M1CatchLabel"
						textLabel9.BackgroundTransparency = 1
						textLabel9.AnchorPoint = Vector2.new(0.5, 0.5)
						textLabel9.Position = UDim2.new(0.5, 0, 0.42, 0)
						textLabel9.Size = UDim2.new(1, -8, 0, 22)
						textLabel9.TextXAlignment = Enum.TextXAlignment.Center
						textLabel9.TextYAlignment = Enum.TextYAlignment.Center
						textLabel9.Font = Enum.Font.GothamMedium
						textLabel9.TextSize = 11
						textLabel9.Text = "M1 catch"
						textLabel9.ZIndex = 51
						textLabel9.Parent = textButton20

						buttonSize = fn38("Button size", function()
							return kamuiCombat.CatchManualButtonSize
						end, function(arg2)
							local catchManualButtonSize = math.clamp(math.floor(arg2 + 0.5), 48, 140)
							kamuiCombat.CatchManualButtonSize = catchManualButtonSize
							textButton20.Size = UDim2.fromOffset(catchManualButtonSize, catchManualButtonSize)
							v42.corner(textButton20, catchManualButtonSize / 2)
							textLabel9.TextSize = math.clamp(math.floor(catchManualButtonSize * 0.13 + 0.5), 8, 18)
							local n62 = math.clamp(math.floor(catchManualButtonSize * 5 / 84 + 0.5), 4, 8)
							frame13.Size = UDim2.fromOffset(n62, n62)
						end, 48, 140, function(arg2)
							return string.format("%d px", math.floor(arg2 + 0.5))
						end)

						textButton20.InputBegan:Connect(function(input)
							if input.UserInputType ~= Enum.UserInputType.Touch then
								if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
									return
								end
							end

							if fn32() then
								if textButton20.Visible then
									if kamuiCombat.Enabled then
										if kamuiCombat.CatchKeyMode then
											if kamuiCombat.CatchManualMobile then
												if kamuiCombat.TriggerCatchKey then
													kamuiCombat.TriggerCatchKey()
													return
												end
											end
										end
									end
								end
							end
						end)

						refreshCatchManualUI()

						fn37("Range (studs)", function()
							return kamuiCombat.Range
						end, function(range)
							kamuiCombat.Range = range
						end, 4, 60, 0)

						local fovDisplay, v54 = fn36("FOV Display", "Ring around your character showing the range", function()
							return kamuiCombat.FOV
						end, function(fov)
							kamuiCombat.FOV = fov
						end, nil, function()
							return kamuiCombat.Enabled
						end)

					end

					_G.KAMUI_BuildCombat = kamuiBuildCombat
				end
			end

			do
				_G.KAMUI_BuildMovement = function(arg)
					local TextButton5
					local n55 = 4284251944
					local n56 = 632643039
					local v42 = arg
					local kamuiMovementTab = _G.KAMUI_MovementTab

					if kamuiMovementTab then
						local page = kamuiMovementTab.Page

						if page then
							v42.setupPage(page)
							local kamuiMovement = _G.KAMUI_Movement
							local chip = v42.CHIP
							local kamuiMovementConns = _G.KAMUI_MovementConns
							local kamuiMovementConns2, fn34

							if kamuiMovementConns then
								kamuiMovementConns2 = kamuiMovementConns
							else
								kamuiMovementConns2 = {}
							end
							_G.KAMUI_MovementConns = kamuiMovementConns2

							fn34 = function(arg2, arg3, arg4, arg5)
								local v43 = v42.make(arg2, arg4, arg5)
								v43:SetAttribute("KamuiSkinned", true)
								return bit32.bxor(arg3, 333312496), v43
							end

							local function fn35(arg2)
								return math.round(arg2 * 100) / 100
							end

							local function fn36(arg2, arg4)
								local v43 = arg2

								local v45 = arg4

								local flag11 = v45.sub ~= nil
								local Frame, v46 = fn34("Frame", 431310984, { BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
								local addRow = v42.addRow
								local rowSub

								if flag11 then
									rowSub = v42.ROW_SUB or v42.ROW
								else
									rowSub = v42.ROW
								end

								addRow(v43, v46, rowSub)
								local tbl17 = { Name = "RowLabel", BackgroundTransparency = 1 }
								local udim2 = UDim2.new
								local n60

								if flag11 then
									n60 = 5
								else
									n60 = 0
								end

								tbl17.Position = udim2(0, 12, 0, n60)
								local udim22

								if flag11 then
									udim22 = UDim2.new(0.5, -12, 0, 20)
								else
									udim22 = UDim2.new(0.5, -12, 1, 0)
								end

								tbl17.Size = udim22
								tbl17.Font = Enum.Font.GothamMedium
								tbl17.TextSize = 12
								tbl17.TextColor3 = tbl14.Text

								tbl17.TextXAlignment = Enum.TextXAlignment.Left
								tbl17.Text = v45.label
								fn34("TextLabel", 431310984, tbl17, v46)

								if flag11 then
									fn34("TextLabel", 431310984, {
										Name = "RowSub",
										BackgroundTransparency = 1,
										Position = UDim2.new(0, 12, 0, 24),
										Size = UDim2.new(0.5, -12, 0, 14),
										Font = Enum.Font.Gotham,
										TextSize = 11,
										TextColor3 = tbl14.MutedText,
										TextXAlignment = Enum.TextXAlignment.Left,
										TextTruncate = Enum.TextTruncate.AtEnd,
										Text = v45.sub,
									}, v46)
								end

								local Frame2, v47 = fn34("Frame", 431310984, {
									Name = "SliderBack",
									BackgroundColor3 = chip,
									BorderSizePixel = 0,
									Position = UDim2.new(0.52, 0, 0.5, -3),
									Size = UDim2.new(0.28, 0, 0, 6),
								}, v46)

								local v48 = v47
								v42.corner(v48, 3)
								v48:SetAttribute("KamuiNoDrag", true)
								local Frame3, v49 = fn34("Frame", 431310984, { BackgroundColor3 = tbl14.Red, BorderSizePixel = 0, Size = UDim2.new(0, 0, 1, 0) }, v48)
								v42.corner(v49, 3)

								local TextBox, v50 = fn34("TextBox", 431310984, {
									Name = "ValueBox",
									BackgroundTransparency = 1,
									BorderSizePixel = 0,
									AnchorPoint = Vector2.new(1, 0.5),
									Position = UDim2.new(1, -12, 0.5, 0),
									Size = UDim2.new(0.18, 0, 0, 24),
									Font = Enum.Font.RobotoMono,
									TextSize = 12,
									TextColor3 = tbl14.BrightRed,
									TextXAlignment = Enum.TextXAlignment.Right,
									ClearTextOnFocus = false,
									Text = "",
								}, v46)

								local v51 = v50
								v51:SetAttribute("KamuiNoDrag", true)

								local function fn37()
									local v52 = v45.get()
									v49.Size = UDim2.new(math.clamp((v52 - v45.min) / (v45.max - v45.min), 0, 1), 0, 1, 0)
									local flag12 = v45.isOn == nil or v45.isOn()
									local v53 = v49
									local red

									if flag12 then
										red = tbl14.Red or tbl14.OffRed
									else
										red = tbl14.OffRed
									end

									v53.BackgroundColor3 = red
									local v54 = v51
									local brightRed

									if flag12 then
										brightRed = tbl14.BrightRed or tbl14.MutedText
									else
										brightRed = tbl14.MutedText
									end

									v54.TextColor3 = brightRed
									if v51:IsFocused() then
										return
									end
									local v55 = v51
									local format = string.format

									v55.Text = format(v45.fmt or "%.2fx", v52)
								end

								fn37()

								local TextButton, v52 = fn34("TextButton", 431310984, {
									Name = "SliderHit",
									BackgroundTransparency = 1,
									Text = "",
									Position = UDim2.new(0.5, 0, 0, 0),
									Size = UDim2.new(0.32, 0, 1, 0),
								}, v46)

								v52:SetAttribute("KamuiNoDrag", true)
								local flag12 = false
								local v53 = nil

								local function fn38(arg5)
									local v54 = v45
									local step = v45.step
									local snap = fn35(math.round((v54.min + math.clamp((arg5 - v48.AbsolutePosition.X) / math.max(1, v48.AbsoluteSize.X), 0, 1) * (v45.max - v45.min)) / v45.step) * step)

									if v45.snap then
										local snapZone = v45.snapZone

										if math.abs(snap - v45.snap) < snapZone then
											snap = v45.snap
										end
									end

									v45.set(math.clamp(snap, v45.min, v45.max))
									fn37()
								end

								local inputBegan = v52.InputBegan
								local v54 = inputBegan
								local connect = inputBegan.Connect

								local function fn39(arg5)
									if arg5.UserInputType ~= Enum.UserInputType.MouseButton1 then
										if arg5.UserInputType ~= Enum.UserInputType.Touch then
											return
										end
									end

									flag12 = true
									v53 = arg5
									_G.KAMUI_SliderHeld = true
									local sf = v52:FindFirstAncestorWhichIsA("ScrollingFrame")
									if sf then sf.ScrollingEnabled = false end
									fn38(arg5.Position.X)
								end

								connect(v54, fn39)
								local n64 = #kamuiMovementConns2 + 1

								local function fn40(input)
									if flag12 then
										if fn32() then
											if input ~= v53 then
												if input.UserInputType == Enum.UserInputType.MouseMovement then
													if v53.UserInputType == Enum.UserInputType.MouseButton1 then
														fn38(input.Position.X)
														return
													end
												end

												return
											end

											fn38(input.Position.X)
											return
										end

										return
									end
								end

								kamuiMovementConns2[n64] = UserInputService.InputChanged:Connect(fn40)

								kamuiMovementConns2[#kamuiMovementConns2 + 1] = UserInputService.InputEnded:Connect(function(input)
									if flag12 then
										if input == v53 or input.UserInputType == Enum.UserInputType.MouseButton1 then
											flag12 = false
											v53 = nil
											_G.KAMUI_SliderHeld = false
											local sf = v52:FindFirstAncestorWhichIsA("ScrollingFrame")
											if sf then sf.ScrollingEnabled = true end
											return
										end
									end
								end)

								v51.Focused:Connect(function()
									v51.Text = string.format("%g", v45.get())
								end)

								local focusLost = v51.FocusLost
								local v55 = focusLost
								local connect2 = focusLost.Connect

								local function fn41()
									local str3 = v51.Text:gsub(",", "."):gsub("[xXmMsS%s]", "")
									local num = tonumber(str3)

									if num then
										local min = v45.min
										local max = v45.max
										v45.set(math.clamp(fn35(num), min, max))
									end

									fn37()
								end

								connect2(v55, fn41)
								return fn37
							end

							local function fn37(arg2, arg3, arg4, arg5)
								local Frame, v43 = fn34("Frame", 431310984, { BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
								v42.addRow(arg2, v43, v42.ROW)

								local TextButton, v44 = fn34("TextButton", 431310984, {
									Name = arg3,
									Text = arg4,
									Position = UDim2.new(0, 12, 0.5, -13),
									Size = UDim2.new(1, -24, 0, 26),
									AutoButtonColor = false,
									BorderSizePixel = 0,
								}, v43)

								v42.button(v44, false)
								v44.MouseButton1Click:Connect(arg5)
							end

							local v43 = v42.card(page, "Dash multiplier")

							local TextButton, v44 = fn34("TextButton", 431310984, {
								Name = "DashMultiplierToggle",
								Text = "",
								AutoButtonColor = false,
								BackgroundTransparency = 1,
								BorderSizePixel = 0,
							}, nil)

							local n58 = n55 // 8
							v42.addRow(v43, v44, v42.ROW)

							fn34("TextLabel", n56 - 201332055, {
								Name = "RowLabel",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 0),
								Size = UDim2.new(1, -100, 1, 0),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = "Dash multiplier",
							}, v44)

							local color2 = Color3.new(0.15686275, 0.15686275, 0.17254902)
							local color3 = Color3.new(0.5882353, 0.5686275, 0.57254905)

							local Frame, v45 = fn34("Frame", 431310984, {
								Name = "Track",
								BorderSizePixel = 0,
								AnchorPoint = Vector2.new(1, 0.5),
								Position = UDim2.new(1, -12, 0.5, 0),
								Size = UDim2.new(0, 36, 0, 20),
								BackgroundColor3 = color2,
							}, v44)

							v42.corner(v45, 10)

							local Frame2, v46 = fn34("Frame", 431310984, {
								Name = "Knob",
								BorderSizePixel = 0,
								Size = UDim2.new(0, 14, 0, 14),
								Position = UDim2.new(0, 3, 0.5, -7),
								BackgroundColor3 = color3,
							}, v45)

							v42.corner(v46, 7)

							local function fn38(arg2)
								local enabled = kamuiMovement.Enabled
								local v47 = v45
								local red

								if enabled then
									red = tbl14.Red or Color3.new(0.15686275, 0.15686275, 0.17254902)
								else
									red = Color3.new(0.15686275, 0.15686275, 0.17254902)
								end

								v47.BackgroundColor3 = red
								local udim2, color4

								if enabled then
									udim2 = UDim2.new(1, -17, 0.5, -7)
									color4 = Color3.new(1, 1, 1)

									if arg2 then
										local tween = TweenService:Create(v46, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = udim2, BackgroundColor3 = color4 })
										tween:Play()
										return
									end
								else
									udim2 = UDim2.new(0, 3, 0.5, -7)
									color4 = Color3.new(0.5882353, 0.5686275, 0.57254905)
									if arg2 then
										TweenService:Create(v46, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = udim2, BackgroundColor3 = color4 }):Play()
										return
									end
								end

								local v48 = v46
								v46.Position = udim2
								v48.BackgroundColor3 = color4
							end

							fn38(false)
							local v47 = nil

							v44.MouseButton1Click:Connect(function()
								kamuiMovement.Enabled = not kamuiMovement.Enabled
								fn38(true)
								if v47 then
									v47()
									return
								end
							end)

							v47 = fn36(v43, {
								label = "Distance",
								sub = "Distance the dash goes",
								get = function()
									return kamuiMovement.Distance
								end,
								set = function(distance)
									kamuiMovement.Distance = distance
								end,
								min = kamuiMovement.DistMin,
								max = kamuiMovement.DistMax,
								step = 0.1,
								snap = 1,
								snapZone = 0.15,
								isOn = function()
									return kamuiMovement.Enabled
								end,
							})

							local TextButton2, v48 = fn34("TextButton", 431310984, {
								Name = "NoSideDashCooldownToggle",
								Text = "",
								AutoButtonColor = false,
								BackgroundTransparency = 1,
								BorderSizePixel = 0,
							}, nil)

							v42.addRow(v43, v48, v42.ROW)
							local n59 = n58 // 7

							fn34("TextLabel", 431310984, {
								Name = "RowLabel",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 0),
								Size = UDim2.new(1, -100, 1, 0),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = "No side dash cooldown",
							}, v48)

							local Frame3, v49 = fn34("Frame", 431310984, {
								Name = "Track",
								BorderSizePixel = 0,
								AnchorPoint = Vector2.new(1, 0.5),
								Position = UDim2.new(1, -12, 0.5, 0),
								Size = UDim2.new(0, 36, 0, 20),
								BackgroundColor3 = color2,
							}, v48)

							v42.corner(v49, 10)

							local Frame4, v50 = fn34("Frame", n59 + 354806485, {
								Name = "Knob",
								BorderSizePixel = 0,
								Size = UDim2.new(0, 14, 0, 14),
								Position = UDim2.new(0, 3, 0.5, -7),
								BackgroundColor3 = color3,
							}, v49)

							v42.corner(v50, 7)

							local function fn39(arg2)
								local noSideCD = kamuiMovement.NoSideCD
								local v51 = v49
								local red

								if noSideCD then
									red = tbl14.Red or Color3.new(0.15686275, 0.15686275, 0.17254902)
								else
									red = Color3.new(0.15686275, 0.15686275, 0.17254902)
								end

								v51.BackgroundColor3 = red
								local udim2, color4

								if noSideCD then
									udim2 = UDim2.new(1, -17, 0.5, -7)
									color4 = Color3.new(1, 1, 1)

									if arg2 then
										local tween = TweenService:Create(v50, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = udim2, BackgroundColor3 = color4 })
										tween:Play()
										return
									end
								else
									udim2 = UDim2.new(0, 3, 0.5, -7)
									color4 = Color3.new(0.5882353, 0.5686275, 0.57254905)
									if arg2 then
										TweenService:Create(v50, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = udim2, BackgroundColor3 = color4 }):Play()
										return
									end
								end

								local v52 = v50
								v50.Position = udim2
								v52.BackgroundColor3 = color4
							end

							fn39(false)

							v48.MouseButton1Click:Connect(function()
								kamuiMovement.NoSideCD = not kamuiMovement.NoSideCD
								fn39(true)
							end)

							fn37(v43, "ResetDashDistance", "Reset to 1.00x", function()
								kamuiMovement.Distance = 1
								v47()
							end)

							local function fn40(arg2, arg4, arg5, arg6, arg7, arg8)
								local v51 = arg2

								local v53 = arg5
								local v54 = arg6
								local v55 = arg7
								local v56 = arg8
								local TextButton3, v57 = fn34("TextButton", 431310984, { Name = arg4, Text = "", AutoButtonColor = false, BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
								local addRow = v42.addRow
								local rowSub

								if v56 then
									rowSub = v42.ROW_SUB or v42.ROW
								else
									rowSub = v42.ROW
								end

								addRow(v51, v57, rowSub)
								local tbl17 = { Name = "RowLabel", BackgroundTransparency = 1 }
								local udim2 = UDim2.new
								local n61

								if v56 then
									n61 = 5
								else
									n61 = 0
								end

								tbl17.Position = udim2(0, 12, 0, n61)
								local udim22

								if v56 then
									udim22 = UDim2.new(1, -100, 0, 20)
								else
									udim22 = UDim2.new(1, -100, 1, 0)
								end

								tbl17.Size = udim22
								tbl17.Font = Enum.Font.GothamMedium
								tbl17.TextSize = 12
								tbl17.TextColor3 = tbl14.Text
								tbl17.TextXAlignment = Enum.TextXAlignment.Left
								tbl17.Text = v53
								fn34("TextLabel", 431310984, tbl17, v57)

								if v56 then
									fn34("TextLabel", 431310984, {
										Name = "RowSub",
										BackgroundTransparency = 1,
										Position = UDim2.new(0, 12, 0, 24),
										Size = UDim2.new(1, -100, 0, 14),
										Font = Enum.Font.Gotham,
										TextSize = 11,
										TextColor3 = tbl14.MutedText,
										TextXAlignment = Enum.TextXAlignment.Left,
										TextTruncate = Enum.TextTruncate.AtEnd,
										Text = v56,
									}, v57)
								end

								local Frame5, v58 = fn34("Frame", 431310984, {
									Name = "Track",
									BorderSizePixel = 0,
									AnchorPoint = Vector2.new(1, 0.5),
									Position = UDim2.new(1, -12, 0.5, 0),
									Size = UDim2.new(0, 36, 0, 20),
									BackgroundColor3 = color2,
								}, v57)

								v42.corner(v58, 10)

								local Frame6, v59 = fn34("Frame", 431310984, {
									Name = "Knob",
									BorderSizePixel = 0,
									Size = UDim2.new(0, 14, 0, 14),
									Position = UDim2.new(0, 3, 0.5, -7),
									BackgroundColor3 = color3,
								}, v58)

								v42.corner(v59, 7)

								local function fn41(arg9)
									local v60 = v54()
									local v61 = v58
									local red

									if v60 then
										red = tbl14.Red or Color3.new(0.15686275, 0.15686275, 0.17254902)
									else
										red = Color3.new(0.15686275, 0.15686275, 0.17254902)
									end

									v61.BackgroundColor3 = red
									local udim23, color4

									if v60 then
										udim23 = UDim2.new(1, -17, 0.5, -7)
										color4 = Color3.new(1, 1, 1)

										if arg9 then
											local tween = TweenService:Create(v59, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = udim23, BackgroundColor3 = color4 })
											tween:Play()
											return
										end
									else
										udim23 = UDim2.new(0, 3, 0.5, -7)
										color4 = Color3.new(0.5882353, 0.5686275, 0.57254905)
										if arg9 then
											TweenService:Create(v59, TweenInfo.new(0.14, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), { Position = udim23, BackgroundColor3 = color4 }):Play()
											return
										end
									end

									local v62 = v59
									v59.Position = udim23
									v62.BackgroundColor3 = color4
								end

								fn41(false)
								local mouseButton1Click = v57.MouseButton1Click
								local v60 = mouseButton1Click
								local connect = mouseButton1Click.Connect

								local function fn42()
									v55(not v54())
									fn41(true)
								end

								connect(v60, fn42)
								return fn41
							end

							fn40(v42.card(page, "No stun"), "NoStunToggle", "No stun", function()
								return kamuiMovement.NoStun
							end, function(noStun)
								kamuiMovement.NoStun = noStun
							end)

							fn40(v42.card(page, "No fatigue"), "NoFatigueToggle", "No fatigue", function()
								return kamuiMovement.NoFatigue
							end, function(noFatigue)
								kamuiMovement.NoFatigue = noFatigue
							end, "keeps same jump height forever")

							local v51 = v42.card(page, "WALKSPEED/JUMP HEIGHT")
							local v52 = nil
							local v53 = nil

							fn40(v51, "WalkJumpToggle", "WalkSpeed / Jump height", function()
								return kamuiMovement.SJEnabled
							end, function(sjEnabled)
								kamuiMovement.SJEnabled = sjEnabled

								if v52 then
									v52()
								end

								if v53 then
									v53()
									return
								end
							end, "default is 25 / 50")

							v52 = fn36(v51, {
								label = "WalkSpeed",
								sub = "How fast you walk (25 = default)",
								get = function()
									return kamuiMovement.WalkSpeed
								end,
								set = function(walkSpeed)
									kamuiMovement.WalkSpeed = walkSpeed
								end,
								min = 0,
								max = 150,
								step = 1,
								snap = 25,
								snapZone = 1.5,
								fmt = "%g",
								isOn = function()
									return kamuiMovement.SJEnabled
								end,
							})

							v53 = fn36(v51, {
								label = "Jump height",
								sub = "How high you jump (50 = default)",
								get = function()
									return kamuiMovement.JumpPower
								end,
								set = function(jumpPower)
									kamuiMovement.JumpPower = jumpPower
								end,
								min = 0,
								max = 300,
								step = 1,
								snap = 50,
								snapZone = 3,
								fmt = "%g",
								isOn = function()
									return kamuiMovement.SJEnabled
								end,
							})

							fn37(v51, "ResetWalkJump", "Reset to default", function()
								local v54 = kamuiMovement
								kamuiMovement.WalkSpeed = 25
								v54.JumpPower = 50
								v52()
								v53()
							end)

							local v54 = v42.card(page, "BLINK")
							local v55 = nil
							local Frame5, v56 = fn34("Frame", 431310984, { Name = "BlinkKeyRow", BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
							v42.addRow(v54, v56, 56)

							fn34("TextLabel", 431310984, {
								Name = "RowLabel",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 5),
								Size = UDim2.new(1, -110, 0, 20),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = "Blink",
							}, v56)

							fn34("TextLabel", 431310984, {
								Name = "RowSub",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 24),
								Size = UDim2.new(1, -110, 0, 14),
								Font = Enum.Font.Gotham,
								TextSize = 11,
								TextColor3 = tbl14.MutedText,
								TextXAlignment = Enum.TextXAlignment.Left,
								TextTruncate = Enum.TextTruncate.AtEnd,
								Text = "others see you frozen, press again to snap",
							}, v56)

							local TextButton3, v57 = fn34("TextButton", 431310984, {
								Name = "BlinkKeyButton",
								BackgroundColor3 = chip,
								BorderSizePixel = 0,
								AutoButtonColor = false,
								AnchorPoint = Vector2.new(1, 0.5),
								Position = UDim2.new(1, -12, 0.5, 0),
								Size = UDim2.new(0, 80, 0, 26),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								Text = kamuiMovement.BlinkKey,
							}, v56)

							local v58, v59 = v42.compactKeybind(v56, v57)
							local textButton20 = nil
							local frame13 = nil
							local textLabel9 = nil
							local uiStroke3 = nil

							local function blinkPaint()
								local blinking = kamuiMovement.Blinking

								if kamuiMovement.BlinkCapturing then
									v57.Text = "Press key..."
								else
									v57.Text = kamuiMovement.BlinkKey
								end

								local v60 = v57
								local brightRed

								if blinking then
									brightRed = tbl14.BrightRed or tbl14.Text
								else
									brightRed = tbl14.Text
								end

								v60.TextColor3 = brightRed

								local v61 = v59
								local red

								if blinking then
									red = tbl14.Red or v42.LINE
								else
									red = v42.LINE
								end

								v61.Color = red

								if textButton20 then
									textButton20.Visible = kamuiMovement.BlinkMobile
									local v62 = textLabel9
									local v63, text

									if blinking then
										v62.Text = "Blink: " .. "ON"
										v63 = textLabel9
										text = tbl14.Text or tbl14.MutedText
									else
										v62.Text = "Blink: " .. "OFF"
										v63 = textLabel9
										text = tbl14.MutedText
									end

									v63.TextColor3 = text
									local v64 = uiStroke3
									local red2

									if blinking then
										red2 = tbl14.Red or Color3.new(0.22745098, 0.039215688, 0.05882353)
									else
										red2 = Color3.new(0.22745098, 0.039215688, 0.05882353)
									end

									v64.Color = red2
									local v65 = frame13
									local brightRed2

									if blinking then
										brightRed2 = tbl14.BrightRed or Color3.new(0.27450982, 0.27450982, 0.2901961)
									else
										brightRed2 = Color3.new(0.27450982, 0.27450982, 0.2901961)
										v65.BackgroundColor3 = brightRed2
										return
									end

									v65.BackgroundColor3 = brightRed2
									return
								end
							end

							kamuiMovement.BlinkPaint = blinkPaint
							kamuiMovement.BlinkKeyPaint = blinkPaint
							local mouseButton1Click = v58.MouseButton1Click
							local v60 = mouseButton1Click
							local connect = mouseButton1Click.Connect

							local function fn41()
								if fn32() then
									kamuiMovement.BlinkCapturing = false
									kamuiMovement.BlinkKey = "None"
									blinkPaint()
									return
								end
							end

							connect(v60, fn41)

							v57.MouseButton1Click:Connect(function()
								kamuiMovement.FlyCapturing = false

								if kamuiMovement.FlyPaint then
									kamuiMovement.FlyPaint()
								end

								kamuiMovement.BlinkCapturing = true
								blinkPaint()
							end)

							fn40(v54, "BlinkAutoStopToggle", "Auto Stop", function()
								return kamuiMovement.AutoStop
							end, function(autoStop)
								kamuiMovement.AutoStop = autoStop
								if v55 then
									v55()
									return
								end
							end, "release after the max blink time")

							v55 = fn36(v54, {
								label = "Max blink time",
								sub = "Only used when Auto Stop is on",
								get = function()
									return kamuiMovement.BlinkMax
								end,
								set = function(blinkMax)
									kamuiMovement.BlinkMax = blinkMax
								end,
								min = 0.5,
								max = 5,
								step = 0.1,
								fmt = "%.1fs",
								isOn = function()
									return kamuiMovement.AutoStop
								end,
							})

							fn40(v54, "BlinkMobileToggle", "Mobile mode", function()
								return kamuiMovement.BlinkMobile
							end, function(blinkMobile)
								kamuiMovement.BlinkMobile = blinkMobile
								blinkPaint()
							end, "shows a Blink: ON/OFF button on screen")

							textButton20 = Instance.new("TextButton")
							textButton20.Name = "BlinkButton"
							textButton20:SetAttribute("KamuiSkinned", true)
							textButton20.Parent = screenGui2
							textButton20.ZIndex = 50
							textButton20.AnchorPoint = Vector2.new(0.5, 0.5)
							textButton20.Size = UDim2.new(0, 112, 0, 34)
							textButton20.Position = UDim2.new(0.7, 28, 0.2, 0)
							textButton20.BackgroundColor3 = tbl14.BackgroundLight
							textButton20.BackgroundTransparency = 0
							textButton20.AutoButtonColor = false
							textButton20.Text = ""
							textButton20.Visible = false
							textButton20.Draggable = true
							textButton20.Active = true
							v42.pinToggle(v54, textButton20, "Pin mode")
							v42.corner(textButton20, 17)
							uiStroke3 = Instance.new("UIStroke")
							uiStroke3.Parent = textButton20
							uiStroke3.Color = Color3.new(0.22745098, 0.039215688, 0.05882353)
							uiStroke3.Thickness = 1
							frame13 = Instance.new("Frame")
							frame13.Name = "BlinkDot"
							frame13.Parent = textButton20
							frame13.AnchorPoint = Vector2.new(0, 0.5)
							frame13.Position = UDim2.new(0, 12, 0.5, 0)
							frame13.Size = UDim2.new(0, 5, 0, 5)
							frame13.BackgroundColor3 = Color3.new(0.27450982, 0.27450982, 0.2901961)
							frame13.BorderSizePixel = 0
							v42.corner(frame13, 100)
							textLabel9 = Instance.new("TextLabel")
							textLabel9.Name = "BlinkLabel"
							textLabel9.Parent = textButton20
							textLabel9.BackgroundTransparency = 1
							textLabel9.Position = UDim2.new(0, 22, 0, 0)
							textLabel9.Size = UDim2.new(1, -28, 1, 0)
							textLabel9.Font = Enum.Font.GothamMedium
							textLabel9.TextSize = 11
							textLabel9.TextColor3 = tbl14.MutedText
							textLabel9.Text = "Blink: OFF"

							textButton20.MouseButton1Click:Connect(function()
								kamuiMovement.BlinkSet(not kamuiMovement.Blinking)
							end)

							blinkPaint()
							local v61 = v42.card(page, "FAKE LAG")
							local textButton21 = nil
							local frame14 = nil
							local textLabel10 = nil
							local uiStroke4 = nil

							local fakeLagToggle = fn40(v61, "FakeLagToggle", "Fake lag", function()
								return kamuiMovement.FakeLag
							end, function(arg2)
								kamuiMovement.FakeLagSet(arg2)
							end, "adds extra ping while it is on")

							local Frame6, v62 = fn34("Frame", 431310984, { Name = "FakeLagKeyRow", BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
							v42.addRow(v61, v62, 56)

							fn34("TextLabel", 431310984, {
								Name = "RowLabel",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 5),
								Size = UDim2.new(1, -110, 0, 20),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = "Keybind",
							}, v62)

							fn34("TextLabel", 431310984, {
								Name = "RowSub",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 24),
								Size = UDim2.new(1, -110, 0, 14),
								Font = Enum.Font.Gotham,
								TextSize = 11,
								TextColor3 = tbl14.MutedText,
								TextXAlignment = Enum.TextXAlignment.Left,
								TextTruncate = Enum.TextTruncate.AtEnd,
								Text = "click it, then press a key to turn fake lag on/off",
							}, v62)

							local TextButton4, v63 = fn34("TextButton", 431310984, {
								Name = "FakeLagKeyButton",
								BackgroundColor3 = chip,
								BorderSizePixel = 0,
								AutoButtonColor = false,
								AnchorPoint = Vector2.new(1, 0.5),
								Position = UDim2.new(1, -12, 0.5, 0),
								Size = UDim2.new(0, 80, 0, 26),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								Text = kamuiMovement.FakeLagKey,
							}, v62)

							local v64, v65 = v42.compactKeybind(v62, v63)

							local v66 = fn36(v61, {
								label = "Ping",
								get = function()
									return kamuiMovement.FakeLagMs
								end,
								set = function(arg2)
									kamuiMovement.FakeLagMs = math.clamp(math.floor(arg2 + 0.5), 50, 5000)
									kamuiMovement.FakeLagApply()
								end,
								min = 50,
								max = 5000,
								step = 10,
								fmt = "%.0fms",
								isOn = function()
									return kamuiMovement.FakeLag
								end,
							})

							local function fakeLagPaint()
								local fakeLag = kamuiMovement.FakeLag
								local v67 = v63
								local text

								if kamuiMovement.FakeLagCapturing then
									text = "Press key..."
								else
									text = kamuiMovement.FakeLagKey
								end

								v67.Text = text
								local v68 = v63
								local brightRed

								if fakeLag then
									brightRed = tbl14.BrightRed or tbl14.Text
								else
									brightRed = tbl14.Text
								end

								v68.TextColor3 = brightRed
								local v69 = v65
								local red

								if fakeLag then
									red = tbl14.Red or v42.LINE
								else
									red = v42.LINE
								end

								v69.Color = red
								fakeLagToggle(true)

								v66()

								if textButton21 then
									textButton21.Visible = kamuiMovement.FakeLagMobile
									local v71 = textLabel10
									local fakeLag2

									if fakeLag then
										fakeLag2 = "ON"
									else
										fakeLag2 = "OFF"
									end

									v71.Text = "Fake lag: " .. fakeLag2
									local v72 = textLabel10
									local text2

									if fakeLag then
										text2 = tbl14.Text or tbl14.MutedText
									else
										text2 = tbl14.MutedText
									end

									v72.TextColor3 = text2
									local v73 = uiStroke4
									local red2

									if fakeLag then
										red2 = tbl14.Red or Color3.new(0.22745098, 0.039215688, 0.05882353)
									else
										red2 = Color3.new(0.22745098, 0.039215688, 0.05882353)
									end

									v73.Color = red2
									local v74 = frame14
									local brightRed2

									if fakeLag then
										brightRed2 = tbl14.BrightRed or Color3.new(0.27450982, 0.27450982, 0.2901961)
									else
										brightRed2 = Color3.new(0.27450982, 0.27450982, 0.2901961)
										v74.BackgroundColor3 = brightRed2
										return
									end

									v74.BackgroundColor3 = brightRed2
									return
								end
							end

							kamuiMovement.FakeLagPaint = fakeLagPaint

							v64.MouseButton1Click:Connect(function()
								if fn32() then
									kamuiMovement.FakeLagCapturing = false
									kamuiMovement.FakeLagKey = "None"
									fakeLagPaint()
									return
								end
							end)

							local mouseButton1Click2 = v63.MouseButton1Click
							local v67 = mouseButton1Click2
							local connect2 = mouseButton1Click2.Connect

							local function fn42()
								kamuiMovement.FlyCapturing = false

								if kamuiMovement.FlyPaint then
									kamuiMovement.FlyPaint()
								end

								kamuiMovement.FakeLagCapturing = true
								fakeLagPaint()
							end

							connect2(v67, fn42)

							fn40(v61, "FakeLagMobileToggle", "Mobile mode", function()
								return kamuiMovement.FakeLagMobile
							end, function(fakeLagMobile)
								kamuiMovement.FakeLagMobile = fakeLagMobile
								fakeLagPaint()
							end, "shows a Fake lag: ON/OFF button on screen")

							textButton21 = Instance.new("TextButton")
							textButton21.Name = "FakeLagButton"
							textButton21:SetAttribute("KamuiSkinned", true)
							textButton21.Parent = screenGui2
							textButton21.ZIndex = 50
							textButton21.AnchorPoint = Vector2.new(0.5, 0.5)
							textButton21.Size = UDim2.new(0, 128, 0, 34)
							textButton21.Position = UDim2.new(0.7, 28, 0.3, 0)
							textButton21.BackgroundColor3 = tbl14.BackgroundLight
							textButton21.BackgroundTransparency = 0
							textButton21.AutoButtonColor = false
							textButton21.Text = ""
							textButton21.Visible = false
							textButton21.Draggable = true
							textButton21.Active = true
							v42.pinToggle(v61, textButton21, "Pin mode")
							v42.corner(textButton21, 17)
							uiStroke4 = Instance.new("UIStroke")
							uiStroke4.Parent = textButton21
							uiStroke4.Color = Color3.new(0.22745098, 0.039215688, 0.05882353)
							uiStroke4.Thickness = 1
							frame14 = Instance.new("Frame")
							frame14.Name = "FakeLagDot"
							frame14.Parent = textButton21
							frame14.AnchorPoint = Vector2.new(0, 0.5)
							frame14.Position = UDim2.new(0, 12, 0.5, 0)
							frame14.Size = UDim2.new(0, 5, 0, 5)
							frame14.BackgroundColor3 = Color3.new(0.27450982, 0.27450982, 0.2901961)
							frame14.BorderSizePixel = 0
							v42.corner(frame14, 100)
							textLabel10 = Instance.new("TextLabel")
							textLabel10.Name = "FakeLagLabel"
							textLabel10.Parent = textButton21
							textLabel10.BackgroundTransparency = 1
							textLabel10.Position = UDim2.new(0, 22, 0, 0)
							textLabel10.Size = UDim2.new(1, -28, 1, 0)
							textLabel10.Font = Enum.Font.GothamMedium
							textLabel10.TextSize = 11
							textLabel10.TextColor3 = tbl14.MutedText
							textLabel10.Text = "Fake lag: OFF"

							textButton21.MouseButton1Click:Connect(function()
								kamuiMovement.FakeLagSet(not kamuiMovement.FakeLag)
							end)

							fakeLagPaint()
							local v68 = v42.card(page, "FLY")
							local v69 = nil
							local v70 = nil
							local flag11 = false
							local textButton22 = nil
							local frame15 = nil
							local textLabel11 = nil
							local uiStroke5 = nil
							local v71 = nil
							local v72 = nil
							local flyToggle = nil
							local keyCode = nil

							local function flyPaint()
								if v71 then
									local v73 = v71
									local text

									if kamuiMovement.FlyCapturing then
										text = "Press key..."
									else
										text = kamuiMovement.FlyKey
									end

									v73.Text = text
									local v74 = v71
									local brightRed

									if kamuiMovement.Flying then
										brightRed = tbl14.BrightRed or tbl14.Text
									else
										brightRed = tbl14.Text
									end

									v74.TextColor3 = brightRed
								end

								if v72 then
									local v73 = v72
									local red

									if kamuiMovement.Flying then
										red = tbl14.Red or v42.LINE
									else
										red = v42.LINE
									end

									v73.Color = red
								end

								if flyToggle then
									flyToggle(false)
								end

								if textButton22 then
									textButton22.Visible = kamuiMovement.FlyMobile
									textLabel11.Text = "Fly"
									local v73 = textLabel11
									local text

									if kamuiMovement.Flying then
										text = tbl14.Text or tbl14.MutedText
									else
										text = tbl14.MutedText
									end

									v73.TextColor3 = text
									local v74 = uiStroke5
									local red

									if kamuiMovement.Flying then
										red = tbl14.Red or Color3.new(0.22745098, 0.039215688, 0.05882353)
									else
										red = Color3.new(0.22745098, 0.039215688, 0.05882353)
									end

									v74.Color = red
									local v75 = frame15
									local brightRed

									if kamuiMovement.Flying then
										brightRed = tbl14.BrightRed or Color3.new(0.27450982, 0.27450982, 0.2901961)
									else
										brightRed = Color3.new(0.27450982, 0.27450982, 0.2901961)
										v75.BackgroundColor3 = brightRed
										return
									end

									v75.BackgroundColor3 = brightRed
									return
								end
							end

							kamuiMovement.FlyPaint = flyPaint

							local function fn43()
								local v73 = v69
								local v74 = kamuiMovement
								v69 = nil
								v74.Flying = false

								if v73 then
									if v73.flyTrack then
										local function fn44()
											v73.flyTrack:Stop(0.15)
											v73.flyTrack:Destroy()
										end

										pcall(fn44)
										v73.flyTrack = nil
									end

									if v73.flyAnimation then
										v73.flyAnimation:Destroy()
										v73.flyAnimation = nil
									end

									if v73.velocity then
										v73.velocity:Destroy()
									end

									if v73.gyro then
										v73.gyro:Destroy()
									end

									if v73.humanoid then
										if v73.humanoid.Parent then
											pcall(function()
												v73.humanoid.PlatformStand = v73.platformStand
												v73.humanoid.AutoRotate = v73.autoRotate
											end)
										end
									end

									if v73.root then
										if v73.root.Parent then
											if v73.humanoid.Health > 0 then
												pcall(function()
													v73.root.AssemblyLinearVelocity = Vector3.zero
												end)
											end
										end
									end
								end

								if flag11 then
									return
								end
								flyPaint()
							end

							local function flySet(arg2)
								if arg2 then
									if not flag11 and fn32() then
										if not kamuiMovement.Flying then
											if kamuiMovement.Blinking then
												warn("[KAMUI fly] Turn off Blink before flying.")
												flyPaint()
												return
											end

											local character = localPlayer.Character
											local humanoidRootPart, humanoid

											if character then
												humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
												humanoid = character:FindFirstChildOfClass("Humanoid")
											else
												humanoidRootPart = character
												humanoid = character
											end

											if humanoidRootPart then
												if humanoid then
													if not (humanoid.Health <= 0) then
														if not humanoidRootPart.Anchored then
															local tbl17 = {
																char = character,
																root = humanoidRootPart,
																humanoid = humanoid,
																platformStand = humanoid.PlatformStand,
																autoRotate = humanoid.AutoRotate,
															}

															local function fn44()
																tbl17.velocity = Instance.new("BodyVelocity")
																tbl17.velocity.Name = "KAMUI_FlyVelocity"
																tbl17.velocity.MaxForce = Vector3.new(1e9, 1e9, 1e9)
																tbl17.velocity.P = 1250
																tbl17.velocity.Velocity = Vector3.zero
																tbl17.velocity.Parent = humanoidRootPart
																tbl17.gyro = Instance.new("BodyGyro")
																tbl17.gyro.Name = "KAMUI_FlyGyro"
																tbl17.gyro.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
																tbl17.gyro.P = 40000
																tbl17.gyro.D = 500
																tbl17.gyro.CFrame = humanoidRootPart.CFrame
																tbl17.gyro.Parent = humanoidRootPart
																humanoid.AutoRotate = false
																humanoid.PlatformStand = true
															end

															local ok, result = pcall(fn44)
															v69 = tbl17

															if ok then
																kamuiMovement.Flying = true
																flyPaint()

																local function fn45()
																	local animator = humanoid:FindFirstChildOfClass("Animator")
																	local animator2, animation, n68, fn46, ok2, flyTrack, v73, n69, fn47, ok3, result2, n70, fn48, v74

																	if animator then
																		animator2 = animator

																		if not flag11 then
																			if fn32() then
																				if kamuiMovement.Flying then
																					if not (v69 ~= tbl17 or localPlayer.Character ~= character) then
																						animation = Instance.new("Animation")
																						animation.Name = "KAMUI_FlyAnimation"
																						animation.AnimationId = "rbxassetid://17862998594"

																						fn46 = function()
																							return animator2:LoadAnimation(animation)
																						end

																						ok2, flyTrack = pcall(fn46)

																						if ok2 then
																							if flyTrack then
																								if not flag11 then
																									local v75 = fn32()

																									if v75 then
																										local flying = kamuiMovement.Flying

																										if flying then
																											if v69 == tbl17 then
																												if localPlayer.Character == character then
																													v73 = tbl17
																													tbl17.flyAnimation = animation
																													v73.flyTrack = flyTrack

																													fn47 = function()
																														flyTrack.Looped = true
																														flyTrack.Priority = Enum.AnimationPriority.Action
																														flyTrack:Play(0.15)
																													end

																													ok3, result2 = pcall(fn47)
																													if not ok3 then
																														warn("[KAMUI fly] Could not play fly animation: " .. tostring(result2))

																														fn48 = function()
																															flyTrack:Destroy()
																														end

																														pcall(fn48)
																														animation:Destroy()
																														v74 = tbl17
																														tbl17.flyAnimation = nil
																														v74.flyTrack = nil
																													end
																													return
																												end
																											end
																										end
																									end
																								end

																								flyTrack:Destroy()
																								animation:Destroy()
																								return
																							end
																						end

																						animation:Destroy()
																						warn("[KAMUI fly] Could not load fly animation: " .. tostring(flyTrack))
																						return
																					end
																				end

																				return
																			end

																			return
																		end
																	else
																		animator2 = humanoid:WaitForChild("Animator", 5)

																		if animator2 then
																			if not flag11 then
																				if fn32() then
																					if kamuiMovement.Flying then
																						if not (v69 ~= tbl17 or localPlayer.Character ~= character) then
																							animation = Instance.new("Animation")
																							animation.Name = "KAMUI_FlyAnimation"
																							animation.AnimationId = "rbxassetid://17862998594"

																							fn46 = function()
																								return animator2:LoadAnimation(animation)
																							end

																							ok2, flyTrack = pcall(fn46)

																							if ok2 then
																								if flyTrack then
																									if not flag11 then
																										if fn32() then
																											if kamuiMovement.Flying then
																												if v69 == tbl17 then
																													if localPlayer.Character == character then
																														v73 = tbl17
																														tbl17.flyAnimation = animation
																														v73.flyTrack = flyTrack

																														fn47 = function()
																															flyTrack.Looped = true
																															flyTrack.Priority = Enum.AnimationPriority.Action
																															flyTrack:Play(0.15)
																														end

																														ok3, result2 = pcall(fn47)
																														if not ok3 then
																															warn("[KAMUI fly] Could not play fly animation: " .. tostring(result2))

																															fn48 = function()
																																flyTrack:Destroy()
																															end

																															pcall(fn48)
																															animation:Destroy()
																															v74 = tbl17
																															tbl17.flyAnimation = nil
																															v74.flyTrack = nil
																														end
																														return
																													end
																												end
																											end
																										end
																									end

																									flyTrack:Destroy()
																									animation:Destroy()
																									return
																								end
																							end

																							animation:Destroy()
																							warn("[KAMUI fly] Could not load fly animation: " .. tostring(flyTrack))
																							return
																						end
																					end

																					return
																				end

																				return
																			end
																		end
																	end
																end

																task.spawn(fn45)
																return
															end

															warn("[KAMUI fly] Could not start: " .. tostring(result))
															fn43()
															return
														end
													end
												end
											end

											warn("[KAMUI fly] A living, unanchored character is required.")
											flyPaint()
											return
										end
									end

									return
								end

								fn43()
							end

							kamuiMovement.FlySet = flySet

							task.spawn(function()
								local playerScripts = localPlayer:FindFirstChild("PlayerScripts")

								if playerScripts then
									local playerModule = playerScripts:FindFirstChild("PlayerModule")
									playerScripts = playerModule or playerScripts:WaitForChild("PlayerModule", 5)
								else
									playerScripts = localPlayer:WaitForChild("PlayerScripts", 5)

									if playerScripts then
										playerScripts = playerScripts:FindFirstChild("PlayerModule") or playerScripts:WaitForChild("PlayerModule", 5)
									end
								end

								if playerScripts then
									if not flag11 then
										if fn32() then
											local ok, result = pcall(function()
												return require(playerScripts):GetControls()
											end)

											if ok then
												if not flag11 then
													if fn32() then
														v70 = result
														return
													end
												end
											end

											return
										end

										return
									end
								end
							end)

							local function fn44()
								return kamuiMovement.Flying
							end

							local function fn45(arg2)
								flySet(arg2)
							end

							flyToggle = fn40(v68, "FlyToggle", "Fly", fn44, fn45, "Fly in the direction of the camera")
							local Frame7, v73 = fn34("Frame", 431310984, { Name = "FlyKeyRow", BackgroundTransparency = 1, BorderSizePixel = 0 }, nil)
							v42.addRow(v68, v73, 56)

							fn34("TextLabel", 431310984, {
								Name = "RowLabel",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 5),
								Size = UDim2.new(1, -110, 0, 20),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								TextXAlignment = Enum.TextXAlignment.Left,
								Text = "Keybind",
							}, v73)

							fn34("TextLabel", 431310984, {
								Name = "RowSub",
								BackgroundTransparency = 1,
								Position = UDim2.new(0, 12, 0, 24),
								Size = UDim2.new(1, -110, 0, 14),
								Font = Enum.Font.Gotham,
								TextSize = 11,
								TextColor3 = tbl14.MutedText,
								TextXAlignment = Enum.TextXAlignment.Left,
								TextTruncate = Enum.TextTruncate.AtEnd,
								Text = "press the key to turn fly on/off",
							}, v73)

							TextButton5, v71 = fn34("TextButton", 431310984, {
								Name = "FlyKeyButton",
								BackgroundColor3 = chip,
								BorderSizePixel = 0,
								AutoButtonColor = false,
								AnchorPoint = Vector2.new(1, 0.5),
								Position = UDim2.new(1, -12, 0.5, 0),
								Size = UDim2.new(0, 80, 0, 26),
								Font = Enum.Font.GothamMedium,
								TextSize = 12,
								TextColor3 = tbl14.Text,
								Text = kamuiMovement.FlyKey,
							}, v73)

							local v74
							v74, v72 = v42.compactKeybind(v73, v71)

							v74.MouseButton1Click:Connect(function()
								if fn32() then
									local v75 = kamuiMovement
									kamuiMovement.FlyCapturing = false
									v75.FlyKey = "None"
									flyPaint()
									return
								end
							end)

							v71.MouseButton1Click:Connect(function()
								if fn32() then
									local v75 = kamuiMovement
									kamuiMovement.BlinkCapturing = false
									v75.FakeLagCapturing = false

									if kamuiMovement.BlinkPaint then
										kamuiMovement.BlinkPaint()
									end

									if kamuiMovement.FakeLagPaint then
										kamuiMovement.FakeLagPaint()
									end

									kamuiMovement.FlyCapturing = true
									flyPaint()
									return
								end
							end)

							fn36(v68, {
								label = "Fly speed",
								get = function()
									return kamuiMovement.FlySpeed
								end,
								set = function(arg2)
									kamuiMovement.FlySpeed = math.clamp(math.floor(arg2 + 0.5), 10, 200)
								end,
								min = 10,
								max = 200,
								step = 1,
								fmt = "%g",
							})

							fn40(v68, "FlyMobileToggle", "Mobile mode", function()
								return kamuiMovement.FlyMobile
							end, function(flyMobile)
								kamuiMovement.FlyMobile = flyMobile
								flyPaint()
							end, "shows an on-screen fly button")

							textButton22 = Instance.new("TextButton")
							textButton22.Name = "FlyButton"
							textButton22:SetAttribute("KamuiSkinned", true)
							textButton22.Parent = screenGui2
							textButton22.ZIndex = 50
							textButton22.AnchorPoint = Vector2.new(0.5, 0.5)
							textButton22.Size = UDim2.fromOffset(kamuiMovement.FlyMobileSize, kamuiMovement.FlyMobileSize)
							textButton22.Position = UDim2.new(0.7, 28, 0.78, 0)
							textButton22.BackgroundColor3 = tbl14.BackgroundLight
							textButton22.AutoButtonColor = false
							textButton22.Text = ""
							textButton22.Visible = false
							textButton22.Draggable = true
							textButton22.Active = true
							v42.pinToggle(v68, textButton22, "Pin mode")
							v42.corner(textButton22, kamuiMovement.FlyMobileSize / 2)
							uiStroke5 = Instance.new("UIStroke")
							uiStroke5.Thickness = 1
							uiStroke5.Parent = textButton22
							frame15 = Instance.new("Frame")
							frame15.Name = "FlyDot"
							frame15.AnchorPoint = Vector2.new(0.5, 0.5)
							frame15.Position = UDim2.new(0.5, 0, 0.68, 0)
							frame15.Size = UDim2.new(0, 5, 0, 5)
							frame15.BorderSizePixel = 0
							frame15.Parent = textButton22
							v42.corner(frame15, 100)
							textLabel11 = Instance.new("TextLabel")
							textLabel11.Name = "FlyLabel"
							textLabel11.BackgroundTransparency = 1
							textLabel11.AnchorPoint = Vector2.new(0.5, 0.5)
							textLabel11.Position = UDim2.new(0.5, 0, 0.42, 0)
							textLabel11.Size = UDim2.new(1, -8, 0, 22)
							textLabel11.TextXAlignment = Enum.TextXAlignment.Center
							textLabel11.TextYAlignment = Enum.TextYAlignment.Center
							textLabel11.Font = Enum.Font.GothamMedium
							textLabel11.TextSize = 11
							textLabel11.Parent = textButton22

							fn36(v68, {
								label = "Button size",
								get = function()
									return kamuiMovement.FlyMobileSize
								end,
								set = function(arg2)
									local flyMobileSize = math.clamp(math.floor(arg2 + 0.5), 48, 140)
									kamuiMovement.FlyMobileSize = flyMobileSize
									textButton22.Size = UDim2.fromOffset(flyMobileSize, flyMobileSize)
									v42.corner(textButton22, flyMobileSize / 2)
									textLabel11.TextSize = math.clamp(math.floor(flyMobileSize * 0.13 + 0.5), 8, 18)
									local n66 = math.clamp(math.floor(flyMobileSize * 5 / 84 + 0.5), 4, 8)
									frame15.Size = UDim2.fromOffset(n66, n66)
								end,
								min = 48,
								max = 140,
								step = 1,
								fmt = "%g",
							})

							textButton22.MouseButton1Click:Connect(function()
								flySet(not kamuiMovement.Flying)
							end)

							flyPaint()
							local n66 = #kamuiMovementConns2 + 1

							local function fn46(input)
								local v75 = input

								if fn32() then
									if not (flag11 or v75.UserInputType ~= Enum.UserInputType.Keyboard) then
										if kamuiMovement.FlyCapturing then
											kamuiMovement.FlyCapturing = false
											kamuiMovement.LastCapturedInput = v75
											keyCode = v75.KeyCode

											if v75.KeyCode ~= Enum.KeyCode.Escape then
												if v75.KeyCode ~= Enum.KeyCode.Unknown then
													kamuiMovement.FlyKey = v75.KeyCode.Name
												end
											end

											flyPaint()
											return
										end

										if not (UserInputService:GetFocusedTextBox() or kamuiMovement.BlinkCapturing or kamuiMovement.FakeLagCapturing) and kamuiMovement.LastCapturedInput ~= v75 then
											if kamuiMovement.FlyKey ~= "None" then
												if v75.KeyCode.Name == kamuiMovement.FlyKey then
													if keyCode ~= v75.KeyCode then
														keyCode = v75.KeyCode

														flySet(not kamuiMovement.Flying)
														return
													end

													return
												end
											end

											return
										end
									end

									return
								end
							end

							kamuiMovementConns2[n66] = UserInputService.InputBegan:Connect(fn46)

							kamuiMovementConns2[#kamuiMovementConns2 + 1] = UserInputService.InputEnded:Connect(function(input)
								if input.UserInputType ~= Enum.UserInputType.Keyboard then
									return
								end

								if keyCode == input.KeyCode then
									keyCode = nil
								end

								if kamuiMovement.LastCapturedInput then
									if kamuiMovement.LastCapturedInput.KeyCode == input.KeyCode then
										kamuiMovement.LastCapturedInput = nil
										return
									end
								end
							end)

							kamuiMovementConns2[#kamuiMovementConns2 + 1] = UserInputService.WindowFocusReleased:Connect(function()
								keyCode = nil
								kamuiMovement.LastCapturedInput = nil
							end)

							kamuiMovementConns2[#kamuiMovementConns2 + 1] = v26.Heartbeat:Connect(function()
								if kamuiMovement.Flying then
									local v75 = v69

									if not flag11 then
										if fn32() then
											if v75 then
												if localPlayer.Character == v75.char then
													if not kamuiMovement.Blinking then
														if v75.root.Parent then
															if v75.humanoid.Parent then
																if not (v75.humanoid.Health <= 0) then
																	if v75.flyTrack then
																		if not v75.flyTrack.IsPlaying then
																			local now2 = os.clock()
																			local nextFlyAnimRetry = v75.nextFlyAnimRetry
																			local n71, fn47

																			if nextFlyAnimRetry and nextFlyAnimRetry <= now2 or not nextFlyAnimRetry and now2 >= 0 then
																				v75.nextFlyAnimRetry = os.clock() + 0.2

																				fn47 = function()
																					v75.flyTrack:Play(0.1)
																				end

																				pcall(fn47)
																			end
																		end
																	end

																	local currentCamera = Workspace.CurrentCamera

																	if currentCamera then
																		local vector, n71, n72, vector2, v76, s, moveDirection, cFrame, n73, vector3, n74, vector4, dot

																		if v70 then
																			local function fn47()
																				return v70:GetMoveVector()
																			end

																			local ok, result = pcall(fn47)
																			vector = nil

																			if ok then
																				vector = nil

																				if typeof(result) == "Vector3" then
																					vector = result
																				end
																			end

																			if not vector then
																				n71 = 0
																				n72 = 0

																				if UserInputService:GetFocusedTextBox() then
																					vector2 = Vector3.new
																				else
																					if UserInputService:IsKeyDown(Enum.KeyCode.A) then
																						n71 = -1
																					end

																					if UserInputService:IsKeyDown(Enum.KeyCode.D) then
																						n71 += 1
																					end

																					if UserInputService:IsKeyDown(Enum.KeyCode.W) then
																						n72 = -1
																					end

																					v76 = UserInputService
																					vector2 = UserInputService.IsKeyDown
																					s = Enum.KeyCode.S

																					while true do
																						if vector2(v76, s) then
																							n72 += 1
																						end

																						vector2 = Vector3.new
																						if not n72 then
																							continue
																						end
																						break
																					end
																				end

																				vector = vector2(n71, 0, n72)
																				local magnitude = vector.Magnitude

																				if magnitude == 0 then
																					moveDirection = v75.humanoid.MoveDirection
																					cFrame = currentCamera.CFrame

																					vector3 = Vector3.new(cFrame.LookVector.X, 0, cFrame.LookVector.Z)

																					vector4 = Vector3.new(cFrame.RightVector.X, 0, cFrame.RightVector.Z)

																					if vector3.Magnitude > 0.01 then
																						if vector4.Magnitude > 0.01 then
																							dot = moveDirection.Dot
																							vector = Vector3.new(moveDirection:Dot(vector4.Unit), 0, -dot(moveDirection, vector3.Unit))
																						end
																					end
																				end
																			end
																		else
																			n71 = 0
																			n72 = 0

																			if UserInputService:GetFocusedTextBox() then
																				vector2 = Vector3.new
																			else
																				if UserInputService:IsKeyDown(Enum.KeyCode.A) then
																					n71 = -1
																				end

																				if UserInputService:IsKeyDown(Enum.KeyCode.D) then
																					n71 += 1
																				end

																				if UserInputService:IsKeyDown(Enum.KeyCode.W) then
																					n72 = -1
																				end

																				v76 = UserInputService
																				vector2 = UserInputService.IsKeyDown
																				s = Enum.KeyCode.S

																				while true do
																					if vector2(v76, s) then
																						n72 += 1
																					end

																					vector2 = Vector3.new
																					if not n72 then
																						continue
																					end
																					break
																				end
																			end

																			vector = vector2(n71, 0, n72)

																			if vector.Magnitude == 0 then
																				moveDirection = v75.humanoid.MoveDirection
																				cFrame = currentCamera.CFrame

																				vector3 = Vector3.new(cFrame.LookVector.X, 0, cFrame.LookVector.Z)

																				vector4 = Vector3.new(cFrame.RightVector.X, 0, cFrame.RightVector.Z)

																				if vector3.Magnitude > 0.01 then
																					if vector4.Magnitude > 0.01 then
																						dot = moveDirection.Dot
																						vector = Vector3.new(moveDirection:Dot(vector4.Unit), 0, -dot(moveDirection, vector3.Unit))
																					end
																				end
																			end
																		end

																		local n75 = 0

																		if not UserInputService:GetFocusedTextBox() then
																			if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
																				n75 = 1
																			end

																			if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) or UserInputService:IsKeyDown(Enum.KeyCode.RightControl) then
																				n75 -= 1
																			end
																		end

																		local cFrame2 = currentCamera.CFrame
																		local n77 = cFrame2.RightVector * vector.X + cFrame2.LookVector * -vector.Z + Vector3.new(0, math.clamp(n75, -1, 1), 0)

																		if n77.Magnitude > 1 then
																			n77 = n77.Unit
																		end

																		v75.velocity.Velocity = n77 * kamuiMovement.FlySpeed
																		local vector5 = Vector3.new(cFrame2.LookVector.X, 0, cFrame2.LookVector.Z)
																		if vector5.Magnitude > 0.01 then
																			v75.gyro.CFrame = CFrame.lookAt(v75.root.Position, v75.root.Position + vector5.Unit)
																			return
																		end
																		return
																	end

																	v75.velocity.Velocity = Vector3.zero
																	return
																end
															end

															fn43()
															return
														end

														fn43()
														return
													end
												end
											end
										end
									end

									fn43()
									return
								end
							end)

							local n68 = #kamuiMovementConns2 + 1
							local characterRemoving = localPlayer.CharacterRemoving
							local v75 = characterRemoving
							local connect3 = characterRemoving.Connect

							kamuiMovementConns2[n68] = connect3(v75, function(arg2)
								if v69 then
									if v69.char == arg2 then
										fn43()
										return
									end
								end
							end)

							connect3 = function()
								if flag11 then
									return
								end
								fn43()
								flag11 = true
								kamuiMovement.FlyCapturing = false
								keyCode = nil
								kamuiMovement.LastCapturedInput = nil
								textButton22:Destroy()
								if _G.KAMUI_FlyCleanup ~= connect3 then
									return
								end
								_G.KAMUI_FlyCleanup = nil
							end

							_G.KAMUI_FlyCleanup = connect3
							return
						end
					end
				end

				_G.KAMUI_ContentInit = function()
					local ok, result = pcall(_G.KAMUI_UIKit)

					if ok then
						for _, v42 in ipairs({ "Home", "Settings", "Profiles", "Skills", "Others", "GUI", "Combat", "Movement" }) do
							local ok2, result2 = pcall(_G["KAMUI_Build" .. v42], result)

							if not ok2 then
								warn("[dw] " .. v42 .. " tab redesign failed:", result2)
							end
						end

						return
					end

					warn("[KAMUI] content kit failed:", result)
				end

				_G.KAMUI_ContentInit()

				do
					local function fn34(arg)
						local mainFrame = arg.MainFrame
						local theme = arg.THEME
						local httpService = arg.HttpService
						local runService = arg.RunService
						local uis = arg.UIS
						local isCurrent = arg.isCurrent
						local getCurrentTab = arg.getCurrentTab

						return function()
							local lockRatio, manualImageEditor, v49, v50, v51
							local kamuiGuiTab = _G.KAMUI_GuiTab
							local page, content

							if kamuiGuiTab then
								page = kamuiGuiTab.Page
								content = kamuiGuiTab.Content
							else
								page = kamuiGuiTab
								content = kamuiGuiTab
							end

							local backgroundImage = mainFrame:FindFirstChild("BackgroundImage")

							if page then
								if content then
									if backgroundImage then
										local image
										image = backgroundImage.Image
										local imageTransparency
										imageTransparency = backgroundImage.ImageTransparency
										local backgroundTransparency, backgroundColor3, backgroundTransparency2, clipsDescendants, tbl17, flag11, v42, fn35, fn36, fn37
										local fn38, fn39, fn40, ImageLabel, UICorner, miniPill, visible, connection4, ScrollingFrame, Frame
										local Frame2, TextButton, v43, choose, TextButton2, v44, choose2, v45, v46, TextBox
										local apply, v47, v48

										do
											backgroundTransparency = mainFrame.BackgroundTransparency
											backgroundColor3 = backgroundImage.BackgroundColor3
											backgroundTransparency2 = backgroundImage.BackgroundTransparency
											clipsDescendants = backgroundImage.ClipsDescendants

											tbl17 = {
												url = "",
												opacity = 0.5,
												backgroundOpacity = 0.94,
												path = "",
												active = false,
												selectedTheme = "Default",
												imageMode = "Fill",
												imageZoom = 1,
												imageX = 0,
												imageY = 0,
												manualWidth = 540,
												manualHeight = 330,
												ratioW = 18,
												ratioH = 11,
												lockRatio = false,
												manualSidesVersion = 1,
											}

											flag11 = type(writefile) == "function"
											v42 = getcustomasset

											fn35 = function(arg2, arg4, parent)
												local instance = Instance.new(arg2)
												instance:SetAttribute("KamuiSkinned", true)
												local v49 = pairs
												arg4 = arg4 or {}

												for k, v50 in v49(arg4) do
													instance[k] = v50
												end

												instance.Parent = parent

												return instance
											end

											fn36 = function(arg3, arg4)
												fn35("UICorner", { CornerRadius = UDim.new(0, arg4 or 7) }, arg3)
												return 225015461
											end

											fn37 = function(arg2, arg4)
												return 31786485, fn35("UIStroke", {
													Color = arg4 or Color3.new(0.16862746, 0.16862746, 0.18039216),
													Thickness = 1,
													ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
												}, arg2)
											end

											fn38 = function(arg2, arg4, arg5, arg6, arg7, arg8, arg9)
												local tbl18 = {
													BackgroundTransparency = 1,
													BorderSizePixel = 0,
													Position = arg5,
													Size = arg6,
													Text = arg4,
													TextSize = arg8 or 11,
													TextColor3 = arg7 or theme.Text,
												}

												local gothamMedium

												if arg9 then
													gothamMedium = Enum.Font.GothamMedium or Enum.Font.Gotham
												else
													gothamMedium = Enum.Font.Gotham
													tbl18.Font = gothamMedium
													tbl18.TextXAlignment = Enum.TextXAlignment.Left
													tbl18.TextTruncate = Enum.TextTruncate.AtEnd
													return 314236700, fn35("TextLabel", tbl18, arg2)
												end

												tbl18.Font = gothamMedium
												tbl18.TextXAlignment = Enum.TextXAlignment.Left
												tbl18.TextTruncate = Enum.TextTruncate.AtEnd
												return 314236700, fn35("TextLabel", tbl18, arg2)
											end

											fn39 = function(arg2, arg3, arg5, arg6, arg7)
												local TextButton3 = fn35("TextButton", {
													Position = arg5,
													Size = arg6,
													BorderSizePixel = 0,
													BackgroundColor3 = arg7,
													Text = arg3,
													TextColor3 = theme.Text,
													Font = Enum.Font.GothamMedium,
													TextSize = 11,
													AutoButtonColor = false,
												}, arg2)

												TextButton3:SetAttribute("KamuiNoDrag", true)
												local n60 = fn36(TextButton3, 6) + 6256938
												return TextButton3
											end

											fn40 = function()
												if flag11 then
													pcall(function()
														writefile("KAMUI_CustomTheme.json", httpService:JSONEncode(tbl17))
													end)

													return
												end
											end

											if type(isfile) == "function" then
												if type(readfile) == "function" then
													pcall(function()
														if isfile("KAMUI_CustomTheme.json") then
															local jsonDecode = httpService.JSONDecode
															local v49 = jsonDecode(httpService, readfile("KAMUI_CustomTheme.json"))

															if type(v49) == "table" then
																if type(v49.url) == "string" then
																	jsonDecode = v49.url
																	tbl17.url = jsonDecode
																end

																local n63

																if type(v49.opacity) == "number" then
																	if v49.opacity == v49.opacity then
																		jsonDecode = 0
																		n63 = 1
																		tbl17.opacity = math.clamp(v49.opacity, jsonDecode, n63)
																	end
																end

																local kind = type(v49.backgroundOpacity)

																if kind == "number" then
																	if v49.backgroundOpacity == v49.backgroundOpacity then
																		jsonDecode = 0
																		n63 = 1
																		tbl17.backgroundOpacity = math.clamp(v49.backgroundOpacity, jsonDecode, n63)
																	end
																end

																if v49.imageMode == "Fit" or v49.imageMode == "Fill" or v49.imageMode == "Stretch" or v49.imageMode == "Manual" then
																	jsonDecode = v49.imageMode
																	tbl17.imageMode = jsonDecode
																end

																if type(v49.imageZoom) == "number" then
																	if v49.imageZoom == v49.imageZoom then
																		jsonDecode = 0.25
																		n63 = 2
																		tbl17.imageZoom = math.clamp(v49.imageZoom, jsonDecode, n63)
																	end
																end

																if type(v49.imageX) == "number" then
																	if v49.imageX == v49.imageX then
																		jsonDecode = -1
																		n63 = 1
																		tbl17.imageX = math.clamp(v49.imageX, jsonDecode, n63)
																	end
																end

																if type(v49.imageY) == "number" then
																	if v49.imageY == v49.imageY then
																		jsonDecode = -1
																		n63 = 1
																		tbl17.imageY = math.clamp(v49.imageY, jsonDecode, n63)
																	end
																end

																if type(v49.manualWidth) == "number" then
																	if v49.manualWidth == v49.manualWidth then
																		jsonDecode = 16
																		n63 = 2160
																		tbl17.manualWidth = math.clamp(v49.manualWidth, jsonDecode, n63)
																	end
																end

																if type(v49.manualHeight) == "number" then
																	local manualHeight = v49.manualHeight

																	if manualHeight == v49.manualHeight then
																		tbl17.manualHeight = manualHeight(not not kind, jsonDecode, n63)
																	end
																end

																if type(v49.ratioW) == "number" then
																	if v49.ratioW == v49.ratioW then
																		tbl17.ratioW = math.clamp(v49.ratioW, 0.01, 1000)
																	end
																end

																if type(v49.ratioH) == "number" then
																	if v49.ratioH == v49.ratioH then
																		tbl17.ratioH = math.clamp(v49.ratioH, 0.01, 1000)
																	end
																end

																if v49.manualSidesVersion == 1 then
																	if type(v49.lockRatio) == "boolean" then
																		tbl17.lockRatio = v49.lockRatio
																	end
																end

																if type(v49.path) == "string" then
																	if v49.path:match("^KAMUI_theme_%d+%.%a+$") then
																		tbl17.path = v49.path
																	end
																end

																tbl17.active = v49.active == true and (v49.selectedTheme == nil or v49.selectedTheme == "Custom")
																local v50 = tbl17

																local selectedTheme

																if v49.selectedTheme ~= "Custom" then
																	if tbl17.active then
																		selectedTheme = "Custom"
																	else
																		selectedTheme = "Default"
																	end
																else
																	selectedTheme = "Custom"
																	v50.selectedTheme = selectedTheme
																	return
																end

																v50.selectedTheme = selectedTheme
																return
															end
														end
													end)
												end
											end

											local CanvasGroup = fn35("CanvasGroup", {
												Name = "CustomThemeMask",
												BackgroundTransparency = 1,
												BorderSizePixel = 0,
												Size = UDim2.new(1, 0, 1, 0),
												ClipsDescendants = true,
												Active = false,
												ZIndex = backgroundImage.ZIndex,
											}, backgroundImage)

											fn36(CanvasGroup, 16)

											ImageLabel = fn35("ImageLabel", {
												Name = "CustomThemeImage",
												BackgroundTransparency = 1,
												BorderSizePixel = 0,
												AnchorPoint = Vector2.new(0.5, 0.5),
												Position = UDim2.new(0.5, 0, 0.5, 0),
												Size = UDim2.new(1, 0, 1, 0),
												Image = "",
												Visible = false,
												Active = false,
												Selectable = false,
												ZIndex = backgroundImage.ZIndex,
											}, CanvasGroup)

											UICorner = fn35("UICorner", { CornerRadius = UDim.new(0, 16) }, ImageLabel)
											miniPill = mainFrame:FindFirstChild("MiniPill")

											visible = backgroundImage.Visible

											local function fn41()
												local v49 = backgroundImage
												local visible2 = visible

												if visible then
													visible2 = not (miniPill and miniPill.Visible)
												end

												v49.Visible = visible2
											end

											connection4 = miniPill and miniPill:GetPropertyChangedSignal("Visible"):Connect(fn41)
											fn41()

											ScrollingFrame = fn35("ScrollingFrame", {
												Name = "ThemesPage",
												BackgroundTransparency = 1,
												BorderSizePixel = 0,
												Size = UDim2.new(1, 0, 1, 0),
												CanvasSize = UDim2.new(0, 0, 0, 300),
												ScrollBarThickness = 2,
												ScrollBarImageColor3 = theme.Red,
												ScrollingDirection = Enum.ScrollingDirection.Y,
												Visible = false,
											}, page)

											Frame = fn35("Frame", {
												Name = "ThemeGallery",
												BackgroundTransparency = 1,
												Size = UDim2.new(1, -8, 0, 154),
											}, ScrollingFrame)

											Frame2 = fn35("Frame", {
												Name = "CustomImageSettings",
												BackgroundTransparency = 1,
												Size = UDim2.new(1, -8, 0, 640),
												Visible = false,
											}, ScrollingFrame)

											fn38(Frame, "THEMES", UDim2.new(0, 4, 0, 3), UDim2.new(1, -8, 0, 18), theme.MutedText, 10)
											fn38(Frame, "Choose a theme", UDim2.new(0, 4, 0, 25), UDim2.new(1, -8, 0, 18), theme.MutedText, 11)

											TextButton = fn35("TextButton", {
												Text = "",
												AutoButtonColor = false,
												Name = "DefaultTheme",
												BackgroundColor3 = Color3.new(0.078431375, 0.078431375, 0.08627451),
												BorderSizePixel = 0,
												Position = UDim2.new(0, 4, 0, 52),
												Size = UDim2.new(0, 132, 0, 91),
											}, Frame)

											fn36(TextButton, 4)

											v49, v43 = fn37(TextButton)

											fn38(TextButton, "Default", UDim2.new(0, 8, 0, 47), UDim2.new(1, -16, 0, 17), theme.Text, 10, true)
											choose = fn39(TextButton, "Choose", UDim2.new(0, 8, 0, 66), UDim2.new(1, -16, 0, 20), theme.Red)
											choose.Name = "ChooseDefaultTheme"
											choose.TextSize = 10
											choose:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0, 4)

											TextButton2 = fn35("TextButton", {
												Text = "",
												AutoButtonColor = false,
												Name = "CustomTheme",
												BackgroundColor3 = Color3.new(0.078431375, 0.078431375, 0.08627451),
												BorderSizePixel = 0,
												Position = UDim2.new(0, 148, 0, 52),
												Size = UDim2.new(0, 132, 0, 91),
											}, Frame)

											fn36(TextButton2, 4)

											v50, v44 = fn37(TextButton2)
											fn38(TextButton2, "Custom", UDim2.new(0, 8, 0, 47), UDim2.new(1, -16, 0, 17), theme.Text, 10, true)
											choose2 = fn39(TextButton2, "Choose", UDim2.new(0, 8, 0, 66), UDim2.new(0, 64, 0, 20), theme.Red)
											choose2.Name = "ChooseCustomTheme"
											choose2.TextSize = 10
											choose2:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0, 4)
											v45 = fn39(TextButton2, "", UDim2.new(0, 77, 0, 66), UDim2.new(0, 47, 0, 20), Color3.new(0.14509805, 0.14509805, 0.15686275))
											v45.Name = "EditCustomTheme"
											v45:FindFirstChildOfClass("UICorner").CornerRadius = UDim.new(0, 4)

											fn37(v45, Color3.new(0.21568628, 0.21568628, 0.23137255))

											local ImageLabel2 = fn35("ImageLabel", {
												Name = "EditIcon",
												BackgroundTransparency = 1,
												BorderSizePixel = 0,
												AnchorPoint = Vector2.new(0.5, 0.5),
												Position = UDim2.new(0.5, 0, 0.5, 0),
												Size = UDim2.new(0, 14, 0, 14),
												ImageColor3 = theme.MutedText,
												Active = false,
											}, v45)

											local match = tostring((_G.KAMUI_ProfileIcons or {}).Rename or "107672478385801"):match("%d+")
											local fn42

											if match then
												if type(_G.KAMUI_SetImage) == "function" then
													_G.KAMUI_SetImage(ImageLabel2, match)
												end
											end
											fn42 = function(arg3, arg4, arg5)
												local Frame3 = fn35("Frame", {
													Name = "ThemePreview",
													BackgroundColor3 = arg4,
													BorderSizePixel = 0,
													Position = UDim2.new(0, 8, 0, 7),
													Size = UDim2.new(1, -16, 0, 35),
													Active = false,
												}, arg3)

												fn36(Frame3, 4)
												fn37(Frame3, Color3.new(0.20392157, 0.19607843, 0.21568628))

												local Frame4 = fn35("Frame", {
													BackgroundColor3 = Color3.new(0.13725491, 0.13333334, 0.15294118),
													BorderSizePixel = 0,
													Size = UDim2.new(0, 22, 1, 0),
													Active = false,
												}, Frame3)

												fn36(Frame4, 3)
												E_1 = 1
												h_1 = 3
												t_1 = 1 - E_1
												t_1 = t_1 + E_1

												if t_1 <= h_1 then
													local v51 = t_1
													local tbl18 = {}

													while true do
														local color2 = Color3.new(0.40392157, 0.39607844, 0.42352942)
														local exitTo = nil

														while true do
															tbl18.BackgroundColor3 = color2
															tbl18.BorderSizePixel = 0
															tbl18.Position = UDim2.new(0, 5, 0, 5 + v51 * 6)
															tbl18.Size = UDim2.new(0, 11, 0, 2)
															tbl18.Active = false
															fn35("Frame", tbl18, Frame4)
															t_1 = t_1 + E_1

															if t_1 <= h_1 then
																v51 = t_1
																tbl18 = {}

																if v51 == 2 then
																	color2 = arg5
																	if not color2 then
																		exitTo = 1
																		break
																	end
																else
																	exitTo = 1
																	break
																end
															else
																break
															end
														end

														if exitTo == 1 then
															continue
														end
														break
													end
												end

												t_1 = t_0
												h_1 = h_0
												E_1 = E_0
												E_1 = 1
												h_1 = 3
												t_1 = 1 - E_1
												t_1 = t_1 + E_1

												if t_1 <= h_1 then
													local v51 = t_1
													local tbl18 = {}

													while true do
														local color2 = Color3.new(0.21176471, 0.20784314, 0.22745098)
														local exitTo2 = nil

														while true do
															tbl18.BackgroundColor3 = color2
															tbl18.BorderSizePixel = 0
															tbl18.Position = UDim2.new(0, 28, 0, 4 + v51 * 7)
															local udim2 = UDim2.new
															local n67

															if v51 == 3 then
																n67 = 0.25
															else
																n67 = 0.56
															end

															tbl18.Size = udim2(n67, 0, 0, 3)
															tbl18.Active = false
															fn36(fn35("Frame", tbl18, Frame3), 2)
															t_1 = t_1 + E_1

															if t_1 <= h_1 then
																v51 = t_1
																tbl18 = {}

																if v51 == 3 then
																	color2 = arg5

																	if color2 then
																		continue
																	else
																		exitTo2 = 1
																		break
																	end
																else
																	exitTo2 = 1
																	break
																end
															end

															break
														end

														if exitTo2 == 1 then
															continue
														end
														break
													end
												end
											end

											fn42(TextButton, Color3.new(0.05490196, 0.05490196, 0.06666667), theme.Red)
											fn42(TextButton2, Color3.new(0.13725491, 0.11764706, 0.13333334), theme.Red)
											v46 = fn39(Frame2, "<  Themes", UDim2.new(0, 0, 0, 2), UDim2.new(0, 80, 0, 25), Color3.new(0.10980392, 0.10980392, 0.12156863))
											fn38(Frame2, "CUSTOM", UDim2.new(0, 4, 0, 32), UDim2.new(1, -8, 0, 18), theme.MutedText, 10)

											local Frame3 = fn35("Frame", {
												BackgroundColor3 = Color3.new(0.05882353, 0.05882353, 0.06666667),
												BorderSizePixel = 0,
												Position = UDim2.new(0, 0, 0, 53),
												Size = UDim2.new(1, 0, 0, 112),
											}, Frame2)

											fn36(Frame3, 9)
											fn37(Frame3)
											fn38(Frame3, "Image or GIF URL", UDim2.new(0, 12, 0, 8), UDim2.new(1, -24, 0, 18), theme.Text, 12, true)
											fn38(Frame3, "Direct Imgur / Pinterest image or GIPHY GIF link", UDim2.new(0, 12, 0, 28), UDim2.new(1, -24, 0, 17), theme.MutedText, 10)

											local Frame4 = fn35("Frame", {
												Name = "ImageUrlField",
												BackgroundColor3 = Color3.new(0.08235294, 0.08235294, 0.09019608),
												BorderSizePixel = 0,
												Position = UDim2.new(0, 12, 0, 49),
												Size = UDim2.new(1, -108, 0, 29),
												ClipsDescendants = true,
											}, Frame3)

											fn36(Frame4, 6)
											fn37(Frame4)

											TextBox = fn35("TextBox", {
												Name = "ImageUrlInput",
												BackgroundTransparency = 1,
												BorderSizePixel = 0,
												Position = UDim2.new(0, 0, 0, 0),
												Size = UDim2.new(1, 0, 1, 0),
												Text = tbl17.url,
												PlaceholderText = "Paste a direct image or GIF URL",
												PlaceholderColor3 = theme.MutedText,
												TextColor3 = theme.Text,
												Font = Enum.Font.Gotham,
												TextSize = 10,
												TextXAlignment = Enum.TextXAlignment.Left,
												TextWrapped = false,
												MultiLine = false,
												TextTruncate = Enum.TextTruncate.AtEnd,
												ClearTextOnFocus = false,
											}, Frame4)

											TextBox:SetAttribute("KamuiNoDrag", true)

											fn35("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 5) }, TextBox)

											TextBox.Focused:Connect(function()
												TextBox.TextTruncate = Enum.TextTruncate.None
											end)

											TextBox.FocusLost:Connect(function()
												TextBox.TextTruncate = Enum.TextTruncate.AtEnd
											end)

											apply = fn39(Frame3, "Apply", UDim2.new(1, -88, 0, 49), UDim2.new(0, 76, 0, 29), theme.Red)
											v47, v48 = fn38(Frame3, "Recommended: 540 x 330 px", UDim2.new(0, 12, 0, 82), UDim2.new(1, -24, 0, 20), theme.MutedText, 10)
										end

										v48.TextTruncate = Enum.TextTruncate.AtEnd
										fn38(Frame2, "IMAGE LAYOUT", UDim2.new(0, 4, 0, 173), UDim2.new(1, -8, 0, 18), theme.MutedText, 10)

										local v49

										do
											local Frame3 = fn35("Frame", {
												BackgroundColor3 = Color3.new(0.05882353, 0.05882353, 0.06666667),
												BorderSizePixel = 0,
												Position = UDim2.new(0, 0, 0, 194),
												Size = UDim2.new(1, 0, 0, 42),
												ZIndex = 3,
											}, Frame2)

											fn36(Frame3, 9)
											fn37(Frame3)
											local displayMode, v50 = fn38(Frame3, "Display mode", UDim2.new(0, 12, 0, 8), UDim2.new(1, -128, 0, 26), theme.Text, 11, true)
											v50.ZIndex = 4
											v49 = fn39(Frame3, "", UDim2.new(1, -116, 0, 8), UDim2.new(0, 104, 0, 26), Color3.new(0.12156863, 0.12156863, 0.13333334))
										end

										v49.Name = "DisplayModeDropdown"
										v49.ZIndex = 4
										fn37(v49)
										local v50

										v51, v50 = fn38(v49, "", UDim2.new(0, 10, 0, 0), UDim2.new(1, -35, 1, 0), theme.Text, 11, true)
										v50.Active = false
										v50.ZIndex = 5

										local Frame3

										Frame3 = fn35("Frame", {
											BackgroundTransparency = 1,
											BorderSizePixel = 0,
											Active = false,
											AnchorPoint = Vector2.new(0.5, 0.5),
											Position = UDim2.new(1, -15, 0.5, 0),
											Size = UDim2.new(0, 12, 0, 12),
											ZIndex = 5,
										}, v49)

										do
											local v52, v53, v54 = ipairs({ { 3.4, 40 }, { 8.6, -40 } })
											t_1 = geniter({}, v52, v53, v54)

											for _, v55 in v52, v53, v54 do
												fn35("Frame", {
													BackgroundColor3 = theme.MutedText,
													BorderSizePixel = 0,
													Active = false,
													AnchorPoint = Vector2.new(0.5, 0.5),
													Position = UDim2.new(0, v55[1], 0, 5.5),
													Size = UDim2.new(0, 7, 0, 2),
													Rotation = v55[2],
													ZIndex = 6,
												}, Frame3)
											end
										end

										t_1 = t_0
										local Frame4

										Frame4 = fn35("Frame", {
											Name = "DisplayModeOptions",
											BackgroundColor3 = Color3.new(0.12156863, 0.12156863, 0.13333334),
											BorderSizePixel = 0,
											Position = UDim2.new(0, 0, 1, 4),
											Size = UDim2.new(1, 0, 0, 116),
											Visible = false,
											ZIndex = 10,
										}, v49)

										Frame4:SetAttribute("KamuiThemeKeepBackground", true)
										fn36(Frame4, 7)
										local visible2, tbl18

										do
											local v52, v53 = fn37(Frame4)
											v53:SetAttribute("KamuiThemeKeepBackground", true)
											visible2 = false
											tbl18 = {}
											local v54, v55, v56 = ipairs({ "Fit", "Fill", "Stretch", "Manual" })
											t_1 = geniter({}, v54, v55, v56)

											for k, v57 in v54, v55, v56 do
												local v58 = fn39(Frame4, v57, UDim2.new(0, 4, 0, 4 + (k - 1) * 27), UDim2.new(1, -8, 0, 26), Color3.new(0.20784314, 0.09019608, 0.101960786))
												v58.Name = "Option" .. v57
												v58.ZIndex = 11
												v58.TextSize = 11
												v58.TextXAlignment = Enum.TextXAlignment.Left
												fn35("UIPadding", { PaddingLeft = UDim.new(0, 10) }, v58)
												tbl18[v57] = v58
											end
										end

										t_1 = t_0
										local Frame5

										Frame5 = fn35("Frame", {
											BackgroundTransparency = 1,
											BorderSizePixel = 0,
											Position = UDim2.new(0, 4, 0, 304),
											Size = UDim2.new(1, -8, 0, 42),
										}, Frame2)

										local fn41

										fn41 = function(arg3, arg4, arg5, arg6)
											local Frame6 = fn35("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, Position = arg5, Size = arg6 }, arg3)
											local v52, v53 = fn38(Frame6, arg4, UDim2.new(0, 0, 0, 0), UDim2.new(1, -40, 0, 17), theme.Text, 10)
											local v54, v55 = fn38(Frame6, "", UDim2.new(1, -40, 0, 0), UDim2.new(0, 40, 0, 17), theme.MutedText, 10)
											v55.TextXAlignment = Enum.TextXAlignment.Right

											local Frame7 = fn35("Frame", {
												BackgroundColor3 = Color3.new(0.3529412, 0.3529412, 0.36862746),
												BorderSizePixel = 0,
												Position = UDim2.new(0, 0, 0, 25),
												Size = UDim2.new(1, 0, 0, 4),
											}, Frame6)

											fn36(Frame7, 3)
											local Frame8 = fn35("Frame", { BackgroundColor3 = theme.Red, BorderSizePixel = 0 }, Frame7)
											fn36(Frame8, 3)

											local Frame9 = fn35("Frame", {
												BackgroundColor3 = Color3.new(0.9490196, 0.9490196, 0.9490196),
												BorderSizePixel = 0,
												AnchorPoint = Vector2.new(0.5, 0.5),
												Size = UDim2.new(0, 12, 0, 12),
											}, Frame7)

											fn36(Frame9, 6)

											local TextButton3 = fn35("TextButton", {
												BackgroundTransparency = 1,
												Text = "",
												Size = UDim2.new(1, 0, 0, 24),
												Position = UDim2.new(0, 0, 0.5, -12),
												AutoButtonColor = false,
											}, Frame7)

											TextButton3:SetAttribute("KamuiNoDrag", true)
											return { group = Frame6, title = v53, value = v55, track = Frame7, fill = Frame8, knob = Frame9, hit = TextButton3 }
										end

										local horizontalPosition
										horizontalPosition = fn41(Frame5, "Horizontal position", UDim2.new(0, 0, 0, 0), UDim2.new(0.5, -10, 1, 0))
										local verticalPosition
										verticalPosition = fn41(Frame5, "Vertical position", UDim2.new(0.5, 10, 0, 0), UDim2.new(0.5, -10, 1, 0))
										local Frame6

										Frame6 = fn35("Frame", {
											BackgroundTransparency = 1,
											BorderSizePixel = 0,
											Position = UDim2.new(0, 4, 0, 354),
											Size = UDim2.new(1, -8, 0, 48),
										}, Frame2)

										local imageSize
										imageSize = fn41(Frame6, "Image size", UDim2.new(0, 0, 0, 0), UDim2.new(0.46, -8, 1, 0))
										local center
										center = fn39(Frame6, "Center", UDim2.new(0.48, 2, 0, 8), UDim2.new(0.23, -4, 0, 26), theme.Red)
										local resetLayout
										resetLayout = fn39(Frame6, "Reset layout", UDim2.new(0.71, 2, 0, 8), UDim2.new(0.29, -4, 0, 26), Color3.new(0.14509805, 0.14509805, 0.15686275))
										resetLayout.TextSize = 10
										local v52

										manualImageEditor, v52 = fn38(Frame2, "MANUAL IMAGE EDITOR", UDim2.new(0, 4, 0, 348), UDim2.new(1, -8, 0, 18), theme.MutedText, 10)
										local Frame7

										Frame7 = fn35("Frame", {
											Name = "ManualImageEditor",
											BackgroundColor3 = Color3.new(0.05882353, 0.05882353, 0.06666667),
											BorderSizePixel = 0,
											Position = UDim2.new(0, 0, 0, 370),
											Size = UDim2.new(1, 0, 0, 170),
											Visible = false,
										}, Frame2)

										fn36(Frame7, 9)
										fn37(Frame7)
										fn38(Frame7, "Dimensions", UDim2.new(0, 12, 0, 8), UDim2.new(0.5, -12, 0, 18), theme.Text, 11, true)

										do
											local dragThePreviewToEdit, v53 = fn38(Frame7, "Drag the preview to edit", UDim2.new(0.5, 0, 0, 8), UDim2.new(0.5, -12, 0, 18), theme.MutedText, 9)
											v53.TextXAlignment = Enum.TextXAlignment.Right
										end

										local v53, v54, v55, v56, v57, Frame8, Frame9, v58, center2, resetLayout2

										do
											local Frame10 = fn35("Frame", {
												BackgroundTransparency = 1,
												BorderSizePixel = 0,
												Position = UDim2.new(0, 12, 0, 30),
												Size = UDim2.new(1, -164, 0, 130),
											}, Frame7)

											local function fn42(arg2, arg3, arg5)
												local mutedText = theme.MutedText
												fn38(Frame10, arg2, arg3, UDim2.new(arg5.X.Scale, arg5.X.Offset, 0, 16), mutedText, 10)

												local TextBox2 = fn35("TextBox", {
													BackgroundColor3 = Color3.new(0.12156863, 0.12156863, 0.13333334),
													BorderSizePixel = 0,
													Position = UDim2.new(arg3.X.Scale, arg3.X.Offset, arg3.Y.Scale, arg3.Y.Offset + 17),
													Size = UDim2.new(arg5.X.Scale, arg5.X.Offset, 0, 25),
													Text = "",
													TextColor3 = theme.Text,
													Font = Enum.Font.Gotham,
													TextSize = 11,
													ClearTextOnFocus = false,
												}, Frame10)

												TextBox2:SetAttribute("KamuiNoDrag", true)
												fn36(TextBox2, 5)
												fn37(TextBox2)
												return TextBox2
											end

											v53 = fn42("Width (px)", UDim2.new(0, 0, 0, 0), UDim2.new(0.5, -4, 0, 0))
											v54 = fn42("Height (px)", UDim2.new(0.5, 4, 0, 0), UDim2.new(0.5, -4, 0, 0))
											fn38(Frame10, "Aspect ratio", UDim2.new(0, 0, 0, 50), UDim2.new(0, 94, 0, 16), theme.MutedText, 10)
											v55 = fn42("", UDim2.new(0, 0, 0, 50), UDim2.new(0, 50, 0, 0))
											v56 = fn42("", UDim2.new(0, 65, 0, 50), UDim2.new(0, 50, 0, 0))
											fn38(Frame10, "×", UDim2.new(0, 53, 0, 67), UDim2.new(0, 10, 0, 24), theme.MutedText, 11)
											v57 = fn39(Frame10, "", UDim2.new(1, -82, 0, 46), UDim2.new(0, 82, 0, 24), Color3.new(0.13725491, 0.13725491, 0.14901961))
											v57.BackgroundTransparency = 1

											Frame8 = fn35("Frame", {
												BackgroundColor3 = Color3.new(0.24313726, 0.22352941, 0.23529412),
												BorderSizePixel = 0,
												Position = UDim2.new(0, 0, 0.5, -6),
												Size = UDim2.new(0, 22, 0, 12),
												Active = false,
											}, v57)

											Frame8:SetAttribute("KamuiThemeKeepBackground", true)
											fn36(Frame8, 6)

											Frame9 = fn35("Frame", {
												BackgroundColor3 = Color3.new(0.92156863, 0.9019608, 0.90588236),
												BorderSizePixel = 0,
												Position = UDim2.new(0, 2, 0, 2),
												Size = UDim2.new(0, 8, 0, 8),
												Active = false,
											}, Frame8)

											fn36(Frame9, 4)

											lockRatio, v58 = fn38(v57, "Lock ratio", UDim2.new(0, 27, 0, 0), UDim2.new(1, -27, 1, 0), theme.MutedText, 9)
											v58.Active = false
											center2 = fn39(Frame10, "Center", UDim2.new(0, 0, 0, 100), UDim2.new(0, 66, 0, 26), theme.Red)
											resetLayout2 = fn39(Frame10, "Reset layout", UDim2.new(0, 72, 0, 100), UDim2.new(1, -72, 0, 26), Color3.new(0.14509805, 0.14509805, 0.15686275))
										end

										resetLayout2.TextSize = 10
										local Frame10

										Frame10 = fn35("Frame", {
											Name = "ManualPreview",
											BackgroundColor3 = theme.Background,
											BorderSizePixel = 0,
											Position = UDim2.new(1, -142, 0, 34),
											Size = UDim2.new(0, 130, 0, 80),
											ClipsDescendants = true,
										}, Frame7)

										Frame10:SetAttribute("KamuiThemeKeepBackground", true)
										fn36(Frame10, 5)
										fn37(Frame10, Color3.new(0.3529412, 0.33333334, 0.34509805))
										fn35("UIAspectRatioConstraint", { AspectRatio = 1.6363636363636365, DominantAxis = Enum.DominantAxis.Width }, Frame10)
										local ImageLabel2

										ImageLabel2 = fn35("ImageLabel", {
											BackgroundTransparency = 1,
											BorderSizePixel = 0,
											AnchorPoint = Vector2.new(0.5, 0.5),
											Image = "",
											ScaleType = Enum.ScaleType.Stretch,
											Active = false,
											ZIndex = 1,
										}, Frame10)

										local TextButton3

										do
											TextButton3 = fn35("TextButton", {
												BackgroundTransparency = 1,
												BorderSizePixel = 0,
												Text = "",
												AutoButtonColor = false,
												Size = UDim2.new(1, 0, 1, 0),
												ZIndex = 2,
											}, Frame10)

											TextButton3:SetAttribute("KamuiNoDrag", true)
										end

										local Frame11
										Frame11 = fn35("Frame", { BackgroundTransparency = 1, BorderSizePixel = 0, Active = false, ZIndex = 3 }, Frame10)
										fn37(Frame11, theme.Red)
										local tbl19
										tbl19 = {}

										do
											local v59, v60, v61 = ipairs({
												{ "tl", -1, -1 },
												{ "t", 0, -1 },
												{ "tr", 1, -1 },
												{ "l", -1, 0 },
												{ "r", 1, 0 },
												{ "bl", -1, 1 },
												{ "b", 0, 1 },
												{ "br", 1, 1 },
											})

											t_1 = geniter({}, v59, v60, v61)

											for _, v62 in v59, v60, v61 do
												local red = theme.Red
												local v63 = fn39(Frame10, "", UDim2.new(), UDim2.new(0, 12, 0, 12), red)
												v63.Name = "Resize_" .. v62[1]
												v63.AnchorPoint = Vector2.new(0.5, 0.5)
												v63.ZIndex = 4
												tbl19[#tbl19 + 1] = { button = v63, sx = v62[2], sy = v62[3] }
											end
										end

										t_1 = t_0
										fn38(Frame7, "Drag handles to resize", UDim2.new(1, -142, 0, 119), UDim2.new(0, 130, 0, 18), theme.MutedText, 9)
										local track, hit, track2, hit2, n61, reset, fn42, fn43, fn44, fn45
										local fn46, n62, fn47

										do
											local background, v59 = fn38(Frame2, "BACKGROUND", UDim2.new(0, 4, 0, 548), UDim2.new(1, -8, 0, 18), theme.MutedText, 10)

											local Frame12 = fn35("Frame", {
												BackgroundColor3 = Color3.new(0.05882353, 0.05882353, 0.06666667),
												BorderSizePixel = 0,
												Position = UDim2.new(0, 0, 0, 570),
												Size = UDim2.new(1, 0, 0, 110),
											}, Frame2)

											fn36(Frame12, 9)
											fn37(Frame12)
											local imageOpacity = fn41(Frame12, "Image opacity", UDim2.new(0, 12, 0, 8), UDim2.new(0.5, -22, 0, 40))
											local backgroundOpacity = fn41(Frame12, "Background opacity", UDim2.new(0.5, 10, 0, 8), UDim2.new(0.5, -22, 0, 40))
											local value = imageOpacity.value
											track = imageOpacity.track
											local fill = imageOpacity.fill
											local knob = imageOpacity.knob
											hit = imageOpacity.hit
											local value2 = backgroundOpacity.value
											track2 = backgroundOpacity.track
											local fill2 = backgroundOpacity.fill
											local knob2 = backgroundOpacity.knob
											hit2 = backgroundOpacity.hit

											fn35("Frame", {
												BackgroundColor3 = Color3.new(0.23529412, 0.21568628, 0.22745098),
												BackgroundTransparency = 0.25,
												BorderSizePixel = 0,
												Position = UDim2.new(0, 12, 0, 58),
												Size = UDim2.new(1, -24, 0, 1),
											}, Frame12)

											fn38(Frame12, "Restore original background", UDim2.new(0, 12, 0, 72), UDim2.new(1, -100, 0, 20), theme.MutedText, 10)
											reset = fn39(Frame12, "Reset", UDim2.new(1, -76, 0, 68), UDim2.new(0, 64, 0, 27), Color3.new(0.11764706, 0.11764706, 0.12941177))
											fn37(reset)

											fn42 = function(arg2, arg3)
												local str4
												if arg2 ~= "Default background restored." then
													str4 = tostring(arg2)
												end

												local v60 = v48
												local text

												if arg2 ~= "Default background restored." and arg2 ~= "" then
													text = tostring(arg2)
												else
													text = "Recommended: 540 x 330 px"
												end

												v60.Text = text

												if arg3 then
													warn("[KAMUI theme] " .. tostring(arg2))
													apply.Text = "Error"

													task.delay(3, function()
														if apply.Parent then
															if apply.Text == "Error" then
																apply.Text = "Apply"
																return
															end
														end
													end)

													return
												end
											end

											local obj = setmetatable({}, { __mode = "k" })
											local connection5 = nil
											local connection6 = nil
											local connection7 = nil
											local flag13 = false
											local tbl20 = {}

											local n64 = 0
											local tbl21 = nil

											local flag14 = false

											local function fn48(arg2)
												local n66 = math.max(arg2.R, arg2.G, arg2.B)
												local n67 = math.min(arg2.R, arg2.G, arg2.B)
												local flag15 = n66 <= 0.28
												if flag15 then
													return n66 - n67 <= 0.1
												end
												return flag15
											end

											local function fn49(arg2)
												local object = arg2.object

												if object.Parent then
													local transparencyProperty = arg2.transparencyProperty
													local v60 = object[transparencyProperty]

													if arg2.applied == nil or v60 ~= arg2.applied then
														arg2.intendedTransparency = v60
													end

													local v61 = flag13
													local v62 = flag13

													if v61 then
														v62 = fn48(object[arg2.colorProperty])
													end

													local intendedTransparency = arg2.intendedTransparency

													if v62 then
														if arg2.full == nil then
															arg2.full = object.Name == "SidebarBG" or object.Name == "SidebarCover" or object:IsA("UIStroke")
														end

														if arg2.full then
															intendedTransparency = 1
														else
															intendedTransparency = math.max(intendedTransparency, 0.8)
														end
													end

													arg2.hidden = v62

													if v60 ~= intendedTransparency then
														object[transparencyProperty] = intendedTransparency

														if v62 then
															intendedTransparency = intendedTransparency or nil
														else
															intendedTransparency = nil
															arg2.applied = intendedTransparency
															return
														end
													elseif v62 then
														if not intendedTransparency then
															intendedTransparency = nil
															arg2.applied = intendedTransparency
															return
														end
													else
														intendedTransparency = nil
														arg2.applied = intendedTransparency
														return
													end

													arg2.applied = intendedTransparency
													return
												end
											end

											local function fn50(arg2)
												if obj[arg2] then
													return
												end

												if arg2 ~= backgroundImage then
													if not (arg2:IsDescendantOf(backgroundImage) or arg2:GetAttribute("KamuiThemeKeepBackground")) then
														if miniPill then
															if arg2 == miniPill or arg2:IsDescendantOf(miniPill) then
																return
															end
														end

														if not arg2:IsA("UIStroke") and arg2:IsDescendantOf(mainFrame) then
															local str4, str5

															if arg2:IsA("GuiObject") then
																str4 = "BackgroundColor3"
																str5 = "BackgroundTransparency"
															else
																if not arg2:IsA("UIStroke") then
																	return
																end
																str4 = "Color"
																str5 = "Transparency"
															end

															local tbl22 = {
																object = arg2,
																colorProperty = str4,
																transparencyProperty = str5,
																intendedTransparency = arg2[str5],
															}

															obj[arg2] = tbl22
															fn49(tbl22)
															return
														end
													end

													return
												end
											end

											local function fn51()
												local screenGui3 = mainFrame:FindFirstAncestorOfClass("ScreenGui")
												local miniPill2 = mainFrame:FindFirstChild("MiniPill")

												if screenGui3 then
													screenGui3 = screenGui3.Enabled

													if screenGui3 then
														screenGui3 = mainFrame.Visible
														if screenGui3 then
															return not (miniPill2 and miniPill2.Visible)
														end
													end
												end

												return screenGui3
											end

											local function fn52()
												flag14 = true
											end

											local function fn53(deltaTime)
												if flag13 then
													if isCurrent() then
														n64 = 0

														if not tbl21 then
															if flag14 then
																if fn51() then
																	flag14 = false
																	local tbl22 = {}
																	local v61, v62, v63 = pairs(obj)
																	t_1 = geniter({}, v61, v62, v63)

																	for _, v64 in v61, v62, v63 do
																		tbl22[#tbl22 + 1] = v64
																	end

																	t_1 = t_0
																	h_1 = h_0
																	E_1 = E_0
																	tbl21 = { list = tbl22, index = 1 }
																end
															end
														end

														if tbl21 then
															local list = tbl21.list
															local index = tbl21.index

															local n69 = math.min(index + 299, #list)
															E_1 = 1
															h_1 = n69 + 0
															t_1 = index - E_1
															t_1 = t_1 + E_1

															if t_1 <= h_1 then
																local v61 = t_1

																while true do
																	local v62 = list[v61]

																	if v62.object.Parent then
																		fn49(v62)
																	else
																		obj[v62.object] = nil
																	end
																	t_1 = t_1 + E_1
																	if t_1 <= h_1 then
																		v61 = t_1
																		continue
																	end
																	break
																end
															end

															t_1 = t_0
															h_1 = h_0
															E_1 = E_0

															if #list <= n69 then
																tbl21 = nil
															else
																tbl21.index = n69 + 1
															end

															return
														end

														return
													end

													return
												end
											end

											fn43 = function(arg2)
												local v60 = arg2

												if flag13 ~= v60 then
													flag13 = v60

													if v60 then
														local function fn54(descendant)
															n64 += 1
															tbl20[n64] = descendant
														end

														connection5 = mainFrame.DescendantAdded:Connect(fn54)

														local function fn55(input)
															if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
																if input.UserInputType ~= Enum.UserInputType.Touch then
																	return
																end
															end

															task.delay(0.12, fn52)
															task.delay(0.45, fn52)
														end

														connection6 = uis.InputEnded:Connect(fn55)
														connection7 = runService.Heartbeat:Connect(fn53)

														for _, descendant in ipairs(mainFrame:GetDescendants()) do
															n64 += 1
															tbl20[n64] = descendant
														end

														return
													end

													if connection5 then
														connection5:Disconnect()
														connection5 = nil
													end

													if connection6 then
														connection6:Disconnect()
														connection6 = nil
													end

													if connection7 then
														connection7:Disconnect()
														connection7 = nil
													end

													tbl20 = {}

													n64 = 0
													tbl21 = nil

													for k, v61 in pairs(obj) do
														if v61.applied ~= nil then
															if k.Parent then
																k[v61.transparencyProperty] = v61.intendedTransparency
															end
														end
													end

													table.clear(obj)
													return
												end
											end

											local function fn54(arg2, arg3)
												local v81, v82, v83
												local state = 1
												local fn55, n68, v60, v61, n69, fn56, fn57, fn58, v62, v63, v64, fn59, v65, v66, fn60, n70, v67, n71, max, v68, fn61, n72, fn62, v69, tbl22, tbl23, n73, n74, v70, n75, tbl24, v71, v72, v73, v74, v75, v76, v77, v78, tbl25, n76, n77, n78, n79, v79, n80, v80

												while true do
													if state == 1 then
														local v81 = arg2
														local v82 = arg3
														local now2 = os.clock()

														fn55 = function(arg4)
															if not arg4 then
																if not (os.clock() - now2 >= 0.004) then
																	return
																end
															end

															if v82 then
																if not v82() then
																	error("GIF load cancelled", 0)
																end
															end

															task.wait()

															if v82 then
																if not v82() then
																	error("GIF load cancelled", 0)
																end
															end

															now2 = os.clock()
														end

														n68 = 300518592
														v60 = buffer.fromstring(v81)
														v61 = buffer.len(v60)
														n69 = 0

														fn56 = function(arg4)
															if arg4 < 0 or v61 < n69 + arg4 then
																error("Truncated GIF")
															end

															local v83 = n69
															n69 += arg4
															return v83
														end

														fn57 = function()
															local readu8 = buffer.readu8

															return readu8(v60, fn56(1))
														end

														fn58 = function()
															return 484856564, buffer.readu16(v60, fn56(2))
														end

														local v83 = buffer.readstring(v60, fn56(6), 6)
														local v84, v85, v86, v87, v88

														if v83 ~= "GIF87a" then
															if v83 ~= "GIF89a" then
																error("Invalid GIF header")
															end
														end
														v84, v85 = fn58()

														v62 = v85
														v87, v88 = fn58()
														v63 = v88

														if v62 < 1 or v63 < 1 or v62 > 1024 or v63 > 1024 then
															error("GIF dimensions must be at most 1024x1024")
														end
														if v62 * v63 > 409600 then
															error("GIF is larger than 640x640; resize it first (the window is only 540x330)")
														end

														local v89 = fn57()
														v64 = fn57()
														fn57()

														fn59 = function(arg4)
															local tbl26 = {}
															E_1 = 1
															h_1 = arg4 - 1 + 0
															t_1 = 0 - E_1
															t_1 = t_1 + E_1

															if t_1 <= h_1 then
																local v90 = t_1

																while true do
																	tbl26[v90] = { fn57(), fn57(), fn57() }
																	t_1 = t_1 + E_1

																	if t_1 <= h_1 then
																		v90 = t_1
																	else
																		break
																	end
																end
															end

															return tbl26
														end

														local v90 = bit32.band(v89, 128)

														if v90 ~= 0 then
															v65 = fn59(2 ^ (bit32.band(v89, 7) + 1))

															if not v65 then
																v65 = nil
															end
														else
															v65 = nil
														end
														v66 = n69

														fn60 = function()
															while true do
																local v91 = fn57()

																if v91 ~= 0 then
																	fn56(v91)
																else
																	break
																end
															end
														end

														n70 = 0

														if n69 < v61 then
															state = 3
														else
															state = 2
														end
													elseif state == 2 then
														error("GIF contains no frames", 0)
														state = 4
													elseif state == 3 then
														v67 = fn57()

														if v67 ~= 59 then
															state = 5
														elseif n70 ~= 0 then
															state = 4
														else
															state = 2
														end
													elseif state == 4 then
														n69 = v66
														local n81 = math.min(1, math.sqrt(25165824 / n70 * 4 / v62 * v63), math.sqrt(204929.99999999997 / v62 * v63))
														n71 = math.max(1, math.floor(v62 * n81))
														max = math.max
														v68 = max(1, math.floor(v63 * n81))
														fn55(true)

														fn61 = function()
															local tbl26 = {}
															local n82 = 0

															while true do
																local v81 = fn57()

																if v81 ~= 0 then
																	n82 += v81

																	if n82 > 8388608 then
																		error("GIF data too large")
																	end

																	tbl26[#tbl26 + 1] = buffer.readstring(v60, fn56(v81), v81)
																else
																	break
																end
															end

															return table.concat(tbl26)
														end

														n72 = 190341364

														fn62 = function(arg4, arg6, arg7)
															local v81 = arg4

															local v83 = arg6
															local v84 = arg7

															if v83 < 2 or v83 > 8 then
																error("Unsupported GIF LZW code size")
															end

															local n83 = 2 ^ v83
															local n84 = 2 ^ v83 + 1
															local tbl26 = {}
															local tbl27 = {}
															local n85 = n84 + 1
															local n86 = v83 + 1
															local n87 = 0

															local v85 = buffer.create(v84)

															local function fn63()
																if #v81 * 8 < n87 + n86 then
																	return nil
																end
																local n90 = 0
																E_1 = 1
																h_1 = n86 - 1 + 0
																t_1 = 0 - E_1
																t_1 = t_1 + E_1

																if t_1 <= h_1 then
																	local v86 = t_1

																	while true do
																		local n91 = n87 + v86
																		n90 += bit32.band(bit32.rshift(string.byte(v81, math.floor(n91 / 8) + 1), n91 % 8), 1) * 2 ^ v86
																		t_1 = t_1 + E_1

																		if t_1 <= h_1 then
																			v86 = t_1
																		else
																			break
																		end
																	end
																end

																n87 += n86
																return n90
															end

															local v86 = nil
															local v87 = nil
															local n90 = 0
															local n91 = 1

															while true do
																local v88 = fn63()

																if v88 == nil then
																	error("Truncated GIF image data")
																end
																if v88 == n83 then
																	tbl26 = {}
																	tbl27 = {}
																	n85 = n84 + 1
																	n86 = v83 + 1
																	v86 = nil
																	n91 += 1
																	if n91 % 4096 == 0 then
																		fn55(false)
																	end
																	continue
																end

																if v88 ~= n84 then
																	local tbl28 = {}

																	if v88 == n85 then
																		if v86 ~= nil then
																			tbl28[#tbl28 + 1] = v87
																			v87 = v86
																		elseif n85 <= v88 then
																			error("Invalid GIF LZW code")
																			v87 = v88
																		else
																			v87 = v88
																		end
																	elseif n85 <= v88 then
																		error("Invalid GIF LZW code")
																		v87 = v88
																	else
																		v87 = v88
																	end

																	local n92 = 0

																	if n83 <= v87 then
																		local n93 = n92 + 1

																		while true do
																			if tbl26[v87] == nil then
																				error("Invalid GIF LZW dictionary")
																			end

																			local exitTo = nil

																			while true do
																				tbl28[#tbl28 + 1] = tbl27[v87]
																				v87 = tbl26[v87]

																				if n83 <= v87 then
																					n93 += 1

																					if n93 > 4096 then
																						error("Invalid GIF LZW dictionary")
																					else
																						exitTo = 1
																						break
																					end
																				else
																					break
																				end
																			end

																			if exitTo == 1 then
																				continue
																			end
																			break
																		end
																	end

																	tbl28[#tbl28 + 1] = v87
																	E_1 = -1
																	h_1 = 1
																	t_1 = #tbl28 - E_1
																	t_1 = t_1 + E_1

																	if t_1 >= h_1 then
																		local v89 = t_1

																		while true do
																			if v84 <= n90 then
																				error("GIF frame has too many pixels")
																			end

																			buffer.writeu8(v85, n90, tbl28[v89])
																			n90 += 1
																			t_1 = t_1 + E_1
																			if t_1 >= h_1 then
																				v89 = t_1
																				continue
																			end
																			break
																		end
																	end

																	t_1 = t_0
																	h_1 = h_0
																	E_1 = E_0

																	if v86 ~= nil then
																		if n85 < 4096 then
																			tbl26[n85] = v86
																			tbl27[n85] = v87
																			n85 += 1

																			if n85 == 2 ^ n86 then
																				if n86 < 12 then
																					n86 += 1
																				end
																			end
																		end
																	end

																	v86 = v88
																	n91 += 1

																	if n91 % 4096 == 0 then
																		fn55(false)
																	end

																	continue
																end

																break
															end

															if n90 ~= v84 then
																error("Incomplete GIF frame")
															end

															n72 = 190341365
															return v85
														end

														v69 = buffer.create(n71 * v68 * 4)
														tbl22 = {}
														tbl23 = {}
														n73 = 0
														n74 = 0.1
														v70 = nil
														n75 = 0
														tbl24 = nil
														v71 = nil
														v72 = nil

														if n69 < v61 then
															state = 7
														else
															state = 6
														end
													elseif state == 5 then
														if v67 ~= 33 then
															if v67 ~= 44 then
																error("Invalid GIF block", 0)

																if n69 < v61 then
																	state = 3
																elseif n70 ~= 0 then
																	state = 4
																else
																	state = 2
																end
															else
																fn58()
																fn58()
																fn58()
																fn58()
																local v81 = fn57()

																if bit32.band(v81, 128) ~= 0 then
																	fn56(3 * 2 ^ (bit32.band(v81, 7) + 1))
																	fn57()
																	fn60()
																	n70 += 1

																	if n70 > 200 then
																		error("GIF has more than 200 frames", 0)

																		if n69 < v61 then
																			v67 = fn57()

																			if v67 ~= 59 then
																				state = 5
																			else
																				state = 4
																			end
																		else
																			state = 4
																		end
																	elseif n69 < v61 then
																		v67 = fn57()

																		if v67 ~= 59 then
																			state = 5
																		else
																			state = 4
																		end
																	else
																		state = 4
																	end
																else
																	fn57()
																	fn60()
																	n70 += 1

																	if n70 > 200 then
																		error("GIF has more than 200 frames", 0)

																		if n69 < v61 then
																			state = 3
																		else
																			state = 4
																		end
																	elseif n69 < v61 then
																		state = 3
																	else
																		state = 4
																	end
																end
															end
														else
															fn57()
															fn60()

															if n69 < v61 then
																state = 3
															elseif n70 ~= 0 then
																state = 4
															else
																state = 2
															end
														end
													elseif state == 6 then
														if #tbl22 ~= 0 then
															return { width = n71, height = v68, frames = tbl22, delays = tbl23 }
														end
														local v81 = error

														if n68 + 66101260 ~= 219083610 then
															v81("GIF contains no frames")
															return { width = n71, height = v68, frames = tbl22, delays = tbl23 }
														end

														while true do
															local v82, n82

															if max % 16 == 0 then
																fn55(false)
															end
															if v71 then
																E_1 = 1
																h_1 = tbl24.x + tbl24.w - 1 + 0
																t_1 = tbl24.x - E_1
																t_1 = t_1 + E_1

																if t_1 <= h_1 then
																	v82 = t_1

																	while true do
																		n82 = (max * n71 + v82) * 4
																		buffer.writeu8(v69, n82, v71[1])
																		buffer.writeu8(v69, n82 + 1, v71[2])
																		buffer.writeu8(v69, n82 + 2, v71[3])
																		buffer.writeu8(v69, n82 + 3, 255)
																		t_1 = t_1 + E_1

																		if t_1 <= h_1 then
																			v82 = t_1
																		else
																			break
																		end
																	end
																end
																t_1 = t_0
																h_1 = h_0
																E_1 = E_0
																q_1 = q_0
															else
																buffer.fill(v69, (max * n71 + tbl24.x) * 4, 0, tbl24.w * 4)
															end
															t_0 = t_0 + E_0

															if E_0 <= 0 then
																if not (t_0 >= h_0) then
																	error("devirt: index nil @0,185016 - 0,185020 (at 214:235)")
																end
															else
																if not (t_0 <= h_0) then
																	error("devirt: index nil @0,185016 - 0,185020 (at 214:235)")
																end
															end
															max = t_0
														end
													elseif state == 7 then
														local v81 = fn57()

														if v81 ~= 59 then
															if v81 ~= 33 then
																if v81 ~= 44 then
																	error("Invalid GIF block")

																	if n69 < v61 then
																		state = 7
																	else
																		state = 6
																	end
																else
																	state = 8
																end
															elseif fn57() ~= 249 then
																fn61()

																if n69 < v61 then
																	state = 7
																else
																	state = 6
																end
															else
																state = 9
															end
														else
															state = 6
														end
													elseif state == 8 then
														v81, v73 = fn58()

														v82, v74 = fn58()

														v83, v75 = fn58()
														local v84, v85 = fn58()
														local v86 = fn57()

														if v75 < 1 or v85 < 1 or v62 < v73 + v75 or v63 < v74 + v85 then
															error("Invalid GIF frame dimensions")

															if bit32.band(v86, 128) ~= 0 then
																v76 = fn59(2 ^ (bit32.band(v86, 7) + 1))

																if not v76 then
																	v76 = v65

																	if not v76 then
																		error("GIF has no color palette")
																	end
																end
															else
																v76 = v65

																if not v76 then
																	error("GIF has no color palette")
																end
															end
														elseif bit32.band(v86, 128) ~= 0 then
															v76 = fn59(2 ^ (bit32.band(v86, 7) + 1))

															if not v76 then
																v76 = v65

																if not v76 then
																	error("GIF has no color palette")
																end
															end
														else
															v76 = v65

															if not v76 then
																error("GIF has no color palette")
															end
														end

														local v87 = fn57()
														v77 = fn62(fn61(), v87, v75 * v85)
														v78 = bit32.bxor(300518592, n72)

														if v70 == nil and v65 then
															v71 = v65[v64]

															if v71 then
																if #tbl22 == 0 then
																	E_1 = 4
																	h_1 = n71 * v68 * 4 - 1 + 0
																	t_1 = 0 - E_1
																	t_1 = t_1 + E_1

																	if t_1 <= h_1 then
																		local v88 = t_1

																		while true do
																			if v88 % 65536 == 0 then
																				fn55(false)
																			end
																			buffer.writeu8(v69, v88, v71[1])
																			buffer.writeu8(v69, v88 + 1, v71[2])
																			buffer.writeu8(v69, v88 + 2, v71[3])
																			buffer.writeu8(v69, v88 + 3, 255)
																			t_1 = t_1 + E_1

																			if t_1 <= h_1 then
																				v88 = t_1
																			else
																				break
																			end
																		end
																	end
																	t_1 = t_0
																	h_1 = h_0
																	E_1 = E_0
																	q_1 = q_0
																end
															else
																v71 = nil
															end
														else
															v71 = nil
														end

														v72 = nil
														local v88, v89, v90, v91, v92, n81, v93, n82, v94, v95

														if n73 == 3 then
															v72 = buffer.create(n71 * v68 * 4)
															buffer.copy(v72, 0, v69, 0, n71 * v68 * 4)
														end
														tbl25 = {}

														if bit32.band(v86, 64) ~= 0 then
															v88 = ipairs
															v89 = bit32.bxor(v78, 484856564)
															v90, v91, v92 = v88({ { 0, 8 }, { 4, 8 }, { 2, 4 }, { 1, 2 } })
															n81 = 0
															q_1 = 2
															t_1 = geniter({}, v90, v91, v92)

															for _, v96 in v90, v91, v92 do
																v93 = v96[1]
																n82 = v85 - 1
																v94 = v96[2]
																E_2 = v94 + 0
																h_2 = n82 + 0
																t_2 = v93 - E_2

																for i = v93, n82, v94 do
																	tbl25[i] = n81
																	n81 += 1
																end

																t_2 = t_1
																h_2 = h_1
																E_2 = E_1
															end

															t_1 = t_0
															h_1 = h_0
															E_1 = E_0
															q_1 = q_0
															v78 = bit32.bxor(v89, 484856564)
														else
															E_1 = 1
															h_1 = v85 - 1 + 0
															t_1 = 0 - E_1
															t_1 = t_1 + E_1

															if t_1 <= h_1 then
																v95 = t_1

																while true do
																	tbl25[v95] = v95
																	t_1 = t_1 + E_1

																	if t_1 <= h_1 then
																		v95 = t_1
																	else
																		break
																	end
																end
															end
															t_1 = t_0
															h_1 = h_0
															E_1 = E_0
															q_1 = q_0
														end
														n76 = math.clamp(math.ceil(v73 * n71 / v62 - 0.5), 0, n71)
														n77 = math.clamp(math.ceil((v73 + v75) * n71 / v62 - 0.5), 0, n71)
														n78 = math.clamp(math.ceil(v74 * v68 / v63 - 0.5), 0, v68)
														n79 = math.clamp(math.ceil((v74 + v85) * v68 / v63 - 0.5), 0, v68)
														E_1 = 1
														h_1 = n79 - 1 + 0
														t_1 = n78 - E_1
														t_1 = t_1 + E_1

														if t_1 <= h_1 then
															v79 = t_1
															state = 10
														else
															state = 11
														end
													elseif state == 9 then
														local v81, v82, v83, flag15

														if fn57() ~= 4 then
															error("Invalid GIF control extension")
														end
														v81 = fn57()
														v82, v83 = fn58()
														v70 = fn57()

														if fn57() ~= 0 then
															error("Invalid GIF control terminator")
														end
														n73 = bit32.band(bit32.rshift(v81, 2), 7)

														if v83 > 0 then
															max = math.max(v83 / 100, 0.02)
															n74 = max

															if not n74 then
																n74 = 0.1
															end
														else
															n74 = 0.1
														end
														flag15 = bit32.band(v81, 1) ~= 0

														if not flag15 or not v70 then
															v70 = nil
														end
														if n69 < v61 then
															state = 12
														else
															state = 6
														end
													elseif state == 10 then
														if v79 % 16 == 0 then
															fn55(false)
														end
														n80 = tbl25[math.floor((v79 + 0.5) * v63 / v68) - v74] * v75
														E_2 = 1
														h_2 = n77 - 1 + 0
														t_2 = n76 - E_2
														t_2 = t_2 + E_2

														if t_2 <= h_2 then
															v80 = t_2
															state = 13
														else
															state = 14
														end
													elseif state == 11 then
														t_1 = t_0
														h_1 = h_0
														E_1 = E_0
														q_1 = q_0
														max = n71 * v68 * 4
														local v81 = buffer.create(max)
														buffer.copy(v81, 0, v69, 0, n71 * v68 * 4)
														tbl22[#tbl22 + 1] = v81
														tbl23[#tbl23 + 1] = n74
														tbl24 = { x = n76, y = n78, w = n77 - n76, h = n79 - n78 }
														fn55(false)
														n68 = bit32.bxor(v78, 190341365)
														n74 = 0.1
														v70 = nil
														n75 = n73
														n73 = 0

														if n69 < v61 then
															state = 12
														else
															state = 6
														end
													elseif state == 12 then
														local v81 = fn57()

														if v81 ~= 59 then
															if v81 ~= 33 then
																if v81 ~= 44 then
																	error("Invalid GIF block")

																	if n69 < v61 then
																		state = 12
																	else
																		state = 6
																	end
																else
																	if n75 == 2 then
																		if tbl24 then
																			E_1 = 1
																			h_1 = tbl24.y + tbl24.h - 1 + 0
																			t_1 = tbl24.y - E_1
																			t_1 = t_1 + E_1

																			if t_1 <= h_1 then
																				local v82 = t_1

																				while true do
																					local v83, n81

																					if v82 % 16 == 0 then
																						fn55(false)
																					end
																					if v71 then
																						E_2 = 1
																						h_2 = tbl24.x + tbl24.w - 1 + 0
																						t_2 = tbl24.x - E_2
																						t_2 = t_2 + E_2

																						if t_2 <= h_2 then
																							v83 = t_2

																							while true do
																								n81 = (v82 * n71 + v83) * 4
																								buffer.writeu8(v69, n81, v71[1])
																								buffer.writeu8(v69, n81 + 1, v71[2])
																								buffer.writeu8(v69, n81 + 2, v71[3])
																								buffer.writeu8(v69, n81 + 3, 255)
																								t_2 = t_2 + E_2

																								if t_2 <= h_2 then
																									v83 = t_2
																								else
																									break
																								end
																							end
																						end
																						t_2 = t_1
																						h_2 = h_1
																						E_2 = E_1
																					else
																						buffer.fill(v69, (v82 * n71 + tbl24.x) * 4, 0, tbl24.w * 4)
																					end
																					t_1 = t_1 + E_1

																					if t_1 <= h_1 then
																						v82 = t_1
																					else
																						break
																					end
																				end
																			end
																			t_1 = t_0
																			h_1 = h_0
																			E_1 = E_0
																			q_1 = q_0
																		elseif n75 == 3 then
																			if v72 then
																				buffer.copy(v69, 0, v72, 0, n71 * v68 * 4)
																			end
																		end
																	elseif n75 == 3 then
																		if v72 then
																			buffer.copy(v69, 0, v72, 0, n71 * v68 * 4)
																		end
																	end

																	state = 8
																end
															elseif fn57() ~= 249 then
																fn61()

																if n69 < v61 then
																	state = 12
																else
																	state = 6
																end
															else
																state = 9
															end
														else
															state = 6
														end
													elseif state == 13 then
														while true do
															local v81 = buffer.readu8(v77, n80 + math.floor((v80 + 0.5) * v62 / n71) - v73)

															if v81 ~= v70 then
																local v82 = v76[v81]
																local n81

																if not v82 then
																	error("Invalid GIF palette index")
																end
																n81 = (v79 * n71 + v80) * 4
																buffer.writeu8(v69, n81, v82[1])
																buffer.writeu8(v69, n81 + 1, v82[2])
																buffer.writeu8(v69, n81 + 2, v82[3])
																buffer.writeu8(v69, n81 + 3, 255)
															end
															t_2 = t_2 + E_2

															if t_2 <= h_2 then
																v80 = t_2
															else
																break
															end
														end

														state = 14
													elseif state == 14 then
														t_2 = t_1
														h_2 = h_1
														E_2 = E_1
														t_1 = t_1 + E_1

														if t_1 <= h_1 then
															v79 = t_1
															state = 10
														else
															state = 11
														end
													end
												end
											end

											local v60 = nil
											local connection8 = nil

											fn44 = function()
												if connection8 then
													connection8:Disconnect()
													connection8 = nil
												end

												if v60 then
													v60:Destroy()
													v60 = nil
													return
												end
											end

											local function fn55(arg2)
												local v61 = game:GetService("AssetService"):CreateEditableImage({ Size = Vector2.new(arg2.width, arg2.height) })

												if not v61 then
													error("EditableImage is unavailable in this game")
												end

												local ok, result = pcall(function()
													local v62 = arg2.frames[1]
													v61:WritePixelsBuffer(Vector2.zero, Vector2.new(arg2.width, arg2.height), v62)
													local v63 = Content.fromObject(v61)
													ImageLabel.ImageContent = v63
													ImageLabel2.ImageContent = v63
												end)

												if not ok then
													v61:Destroy()
													error(result)
												end

												fn44()
												v60 = v61
												local n68 = 1
												local n69 = 0
												local frames = arg2.frames
												local delays = arg2.delays
												local n70 = #arg2.frames
												local vector2 = Vector2.new(arg2.width, arg2.height)
												local writePixelsBuffer = v61.WritePixelsBuffer
												local flag15 = true
												local n71 = 0

												connection8 = runService.Heartbeat:Connect(function(deltaTime)
													local v62 = deltaTime

													if isCurrent() then
														if page.Parent then
															if tbl17.active then
																if not (n70 < 2) then
																	local now2 = os.clock()

																	if n71 <= now2 then
																		n71 = now2 + 0.25
																		local screenGui3 = mainFrame:FindFirstAncestorOfClass("ScreenGui")
																		local miniPill2 = mainFrame:FindFirstChild("MiniPill")
																		local flag16 = screenGui3 ~= nil

																		if flag16 then
																			flag16 = screenGui3.Enabled

																			if flag16 then
																				flag16 = mainFrame.Visible

																				if flag16 then
																					flag16 = not (miniPill2 and miniPill2.Visible)
																				end
																			end
																		end

																		flag15 = flag16
																	end

																	if flag15 then
																		n69 += v62
																		local n74 = delays[n68]

																		if not (n74 < 0.08) then
																			if n74 <= n69 then
																				while true do
																					n69 -= n74
																					n68 = n68 % n70 + 1
																					n74 = delays[n68]

																					if n74 < 0.08 then
																						n74 = 0.08
																					end

																					if n74 <= n69 then
																						continue
																					end
																					break
																				end

																				if not pcall(writePixelsBuffer, v61, Vector2.zero, vector2, frames[n68]) then
																					fn44()
																					return
																				end
																			end
																		end

																		return
																	end

																	return
																end
															end

															return
														end

														fn44()
														return
													end

													fn44()
												end)
											end

											fn45 = function()
												local tbl22 = { Fit = Enum.ScaleType.Fit, Fill = Enum.ScaleType.Crop, Stretch = Enum.ScaleType.Stretch }
												v50.Text = tbl17.imageMode
												Frame4.Visible = visible2
												local v61 = Frame3

												local rotation

												if visible2 then
													rotation = 180
												else
													rotation = 0
												end

												v61.Rotation = rotation
												local v62, v63, v64 = pairs(tbl18)
												t_1 = geniter({}, v62, v63, v64)
												local t664_94_d1_1 = table.pack(t_1())
												local n71, fn56

												if t664_94_d1_1[1] then
													local v65 = t664_94_d1_1[3]
													local flag15 = t664_94_d1_1[2] == tbl17.imageMode
													local backgroundTransparency3

													if flag15 then
														backgroundTransparency3 = 0
													else
														backgroundTransparency3 = 1
													end

													while true do
														v65.BackgroundTransparency = backgroundTransparency3
														local exitTo, text

														if flag15 then
															exitTo = nil

															while true do
																text = theme.Text

																text = text or theme.MutedText
																v65.TextColor3 = text
																local v66 = table.pack(t_1())

																if v66[1] then
																	v65 = v66[3]
																	flag15 = v66[2] == tbl17.imageMode

																	if flag15 then
																		v65.BackgroundTransparency = 0
																		continue
																	else
																		exitTo = 1
																		break
																	end
																end

																break
															end

															if exitTo == 1 then
																backgroundTransparency3 = 1
																continue
															end
														else
															text = theme.MutedText
															v65.TextColor3 = text
															local v66 = table.pack(t_1())

															if v66[1] then
																v65 = v66[3]
																flag15 = v66[2] == tbl17.imageMode

																if flag15 then
																	v65.BackgroundTransparency = 0
																	exitTo = nil

																	while true do
																		text = theme.Text

																		text = text or theme.MutedText
																		v65.TextColor3 = text
																		local v67 = table.pack(t_1())

																		if v67[1] then
																			v65 = v67[3]
																			flag15 = v67[2] == tbl17.imageMode

																			if flag15 then
																				v65.BackgroundTransparency = 0
																				continue
																			else
																				exitTo = 1
																				break
																			end
																		end

																		break
																	end

																	if exitTo == 1 then
																		backgroundTransparency3 = 1
																		continue
																	end
																else
																	backgroundTransparency3 = 1
																	continue
																end
															end
														end
														break
													end
												end
												t_1 = t_0

												fn56 = function(arg2, arg4, text)
													local n72 = math.clamp(arg4, 0, 1)
													arg2.value.Text = text
													arg2.fill.Size = UDim2.new(n72, 0, 1, 0)
													arg2.knob.Position = UDim2.new(n72, 0, 0.5, 0)
													return 90475957
												end

												local v65 = fn56(imageSize, (tbl17.imageZoom - 0.25) / 1.75, tostring(math.floor(tbl17.imageZoom * 100 + 0.5)) .. "%")
												local v66 = fn56(horizontalPosition, (tbl17.imageX + 1) / 2, tostring(math.floor(tbl17.imageX * 100 + 0.5)) .. "%")

												local v67 = fn56(verticalPosition, (tbl17.imageY + 1) / 2, tostring(math.floor(tbl17.imageY * 100 + 0.5)) .. "%")
												local visible3 = tbl17.imageMode == "Manual"
												local n73, imageZoom

												if visible3 then
													n73 = tbl17.manualWidth / 540

													if not n73 then
														n73 = tbl17.imageZoom
													end
													imageZoom = tbl17.manualHeight / 330 or tbl17.imageZoom
												else
													n73 = tbl17.imageZoom
													imageZoom = tbl17.imageZoom
												end

												local flag15 = math.abs(n73 - 1) < 0.0001 and math.abs(imageZoom - 1) < 0.0001 and math.abs(tbl17.imageX) < 0.0001 and math.abs(tbl17.imageY) < 0.0001
												local v68 = UICorner
												local udim = UDim.new
												local n74

												if flag15 then
													n74 = 16
												else
													n74 = 0
												end

												v68.CornerRadius = udim(0, n74)
												local v69, v70, v71 = ipairs({ ImageLabel, ImageLabel2 })
												t_1 = geniter({}, v69, v70, v71)

												for _, v72 in v69, v70, v71 do
													local stretch

													if visible3 then
														stretch = Enum.ScaleType.Stretch

														stretch = stretch or tbl22[tbl17.imageMode]
													else
														stretch = tbl22[tbl17.imageMode]
														v72.ScaleType = stretch
														v72.Size = UDim2.new(n73, 0, imageZoom, 0)
														v72.Position = UDim2.new(0.5 + tbl17.imageX, 0, 0.5 + tbl17.imageY, 0)
														v72.ImageTransparency = 1 - tbl17.opacity
														continue
													end

													v72.ScaleType = stretch
													v72.Size = UDim2.new(n73, 0, imageZoom, 0)
													v72.Position = UDim2.new(0.5 + tbl17.imageX, 0, 0.5 + tbl17.imageY, 0)
													v72.ImageTransparency = 1 - tbl17.opacity
												end

												t_1 = t_0

												if v60 then
													ImageLabel2.ImageContent = Content.fromObject(v60)
												else
													ImageLabel2.Image = ImageLabel.Image
												end

												Frame10.BackgroundColor3 = mainFrame.BackgroundColor3

												Frame10.BackgroundTransparency = 1 - tbl17.backgroundOpacity
												v52.Visible = visible3
												Frame7.Visible = visible3
												Frame6.Visible = not visible3
												Frame5.Position = UDim2.new(0, 4, 0, 246)
												Frame6.Position = UDim2.new(0, 4, 0, 296)
												v52.Position = UDim2.new(0, 4, 0, 290)

												Frame7.Position = UDim2.new(0, 0, 0, 312)
												local v72 = v59
												local udim2 = UDim2.new
												local n77

												if visible3 then
													n77 = 490
												else
													n77 = 352
												end

												v72.Position = udim2(0, 4, 0, n77)
												local v73 = Frame12
												local udim22 = UDim2.new
												local n79

												if visible3 then
													n79 = 512
												else
													n79 = 374
												end

												v73.Position = udim22(0, 0, 0, n79)
												local n80

												if visible3 then
													n80 = 637
												else
													n80 = 497
												end

												Frame2.Size = UDim2.new(1, -8, 0, n80)
												local v74 = ScrollingFrame
												local udim23 = UDim2.new

												if not Frame2.Visible then
													n80 = 154
												end

												v74.CanvasSize = udim23(0, 0, 0, n80)
												local v75 = Frame8
												local red

												if tbl17.lockRatio then
													red = theme.Red or Color3.new(0.24313726, 0.22352941, 0.23529412)
												else
													red = Color3.new(0.24313726, 0.22352941, 0.23529412)
												end

												v75.BackgroundColor3 = red
												local v76 = Frame9
												local udim24

												if tbl17.lockRatio then
													udim24 = UDim2.new(1, -10, 0, 2)
												else
													udim24 = UDim2.new(0, 2, 0, 2)
												end

												v76.Position = udim24
												local v77 = v58
												local n81, fn57

												if tbl17.lockRatio then
													local text = theme.Text

													if text then
														v77.TextColor3 = text
													else
														v77.TextColor3 = theme.MutedText
													end
												else
													v77.TextColor3 = theme.MutedText
												end
												fn57 = function(arg2, arg4)
													if not arg2:IsFocused() then
														arg2.Text = tostring(arg4)
													end

													return 418046873
												end

												fn57(v55, tbl17.ratioW)
												fn57(v56, tbl17.ratioH)
												fn57(v53, math.floor(tbl17.manualWidth + 0.5))
												fn57(v54, math.floor(tbl17.manualHeight + 0.5))
												local n82 = 0.5 + tbl17.imageX
												local n83 = 0.5 + tbl17.imageY
												local n84 = math.clamp(n82 - n73 / 2, 0.02, 0.98)
												local n85 = math.clamp(n82 + n73 / 2, 0.02, 0.98)
												local n86 = math.clamp(n83 - imageZoom / 2, 0.02, 0.98)
												local n87 = math.clamp(n83 + imageZoom / 2, 0.02, 0.98)
												Frame11.Position = UDim2.new(n84, 0, n86, 0)
												Frame11.Size = UDim2.new(n85 - n84, 0, n87 - n86, 0)
												local v78, v79, v80 = ipairs(tbl19)
												t_1 = geniter({}, v78, v79, v80)

												for _, v81 in v78, v79, v80 do
													v81.button.Position = UDim2.new(math.clamp(n82 + v81.sx * n73 / 2, 0.02, 0.98), 0, math.clamp(n83 + v81.sy * imageZoom / 2, 0.02, 0.98), 0)
												end
											end

											fn46 = function()
												mainFrame:SetAttribute("KamuiCustomThemeActive", tbl17.active)
												fn43(tbl17.active)
												value.Text = tostring(math.floor(tbl17.opacity * 100 + 0.5)) .. "%"
												fill.Size = UDim2.new(tbl17.opacity, 0, 1, 0)
												knob.Position = UDim2.new(tbl17.opacity, 0, 0.5, 0)

												value2.Text = tostring(math.floor(tbl17.backgroundOpacity * 100 + 0.5)) .. "%"
												fill2.Size = UDim2.new(tbl17.backgroundOpacity, 0, 1, 0)
												knob2.Position = UDim2.new(tbl17.backgroundOpacity, 0, 0.5, 0)

												if tbl17.active then
													backgroundImage.BackgroundColor3 = mainFrame.BackgroundColor3
													backgroundImage.BackgroundTransparency = 1 - tbl17.backgroundOpacity
													backgroundImage.ClipsDescendants = true
													backgroundImage.Image = ""
													ImageLabel.Visible = true
													mainFrame.BackgroundTransparency = 1
												else
													ImageLabel.Visible = false
													backgroundImage.ClipsDescendants = clipsDescendants
													backgroundImage.Image = image
													backgroundImage.ImageTransparency = imageTransparency
													mainFrame.BackgroundTransparency = backgroundTransparency
													backgroundImage.BackgroundColor3 = backgroundColor3
													backgroundImage.BackgroundTransparency = backgroundTransparency2
												end

												fn45()
											end

											local function fn56(visible3)
												Frame.Visible = not visible3
												Frame2.Visible = visible3
												ScrollingFrame.CanvasPosition = Vector2.new(0, 0)
												visible2 = false
												fn45()
											end

											v45.MouseButton1Click:Connect(function()
												fn56(true)
											end)

											v46.MouseButton1Click:Connect(function()
												fn56(false)
											end)

											local Frame13 = fn35("Frame", {
												Name = "GuiSubtabs",
												BackgroundTransparency = 1,
												BorderSizePixel = 0,
												Position = UDim2.new(0, 218, 0, 5),
												Size = UDim2.new(0, 150, 0, 28),
												Visible = getCurrentTab() == "GUI",
												ZIndex = 5,
											}, mainFrame)

											kamuiGuiTab.Subtabs = Frame13
											local settings_ = fn39(Frame13, "Settings", UDim2.new(0, 2, 0, 2), UDim2.new(0, 70, 0, 22), theme.Background)
											local themes = fn39(Frame13, "Themes", UDim2.new(0, 74, 0, 2), UDim2.new(0, 74, 0, 22), theme.Background)
											settings_.BackgroundTransparency = 1
											themes.BackgroundTransparency = 1
											local uiCorner = settings_:FindFirstChildOfClass("UICorner")
											local uiCorner2 = themes:FindFirstChildOfClass("UICorner")

											if uiCorner then
												uiCorner:Destroy()
											end
											if uiCorner2 then
												uiCorner2:Destroy()
											end

											settings_.ZIndex = 6
											themes.ZIndex = 6

											local Frame14 = fn35("Frame", {
												Name = "ActiveUnderline",
												BackgroundColor3 = theme.Red,
												BorderSizePixel = 0,
												AnchorPoint = Vector2.new(0.5, 0),
												Position = UDim2.new(0.5, 0, 1, -1),
												Size = UDim2.new(0, 22, 0, 2),
												ZIndex = 7,
											}, settings_)

											local Frame15 = fn35("Frame", {
												Name = "ActiveUnderline",
												BackgroundColor3 = theme.Red,
												BorderSizePixel = 0,
												AnchorPoint = Vector2.new(0.5, 0),
												Position = UDim2.new(0.5, 0, 1, -1),
												Size = UDim2.new(0, 45, 0, 2),
												ZIndex = 7,
											}, themes)

											fn36(Frame14, 1)
											fn36(Frame15, 1)

											local function fn57(arg2)
												local visible3 = arg2 == "Themes"
												local visible4 = not visible3
												content.Visible = visible4
												ScrollingFrame.Visible = visible3
												local v62 = settings_
												local mutedText

												if visible3 then
													mutedText = theme.MutedText or theme.Text
												else
													mutedText = theme.Text
												end

												v62.TextColor3 = mutedText
												local v63 = themes
												local text

												if visible3 then
													text = theme.Text or theme.MutedText
												else
													text = theme.MutedText
												end

												v63.TextColor3 = text
												Frame14.Visible = visible4
												Frame15.Visible = visible3
												if visible3 then
													fn56(false)
													return
												end
											end

											settings_.MouseButton1Click:Connect(function()
												fn57("GUI")
											end)

											themes.MouseButton1Click:Connect(function()
												fn57("Themes")
											end)

											fn57("GUI")

											local function fn58(arg2)
												local match = tostring(arg2 or ""):match("^%s*(.-)%s*$")
												if #match > 2048 or match:find("[%c%s]") then
													return nil, "Invalid image URL."
												end
												local match2, v62 = match:match("^https://([^/]+)(/[^?#]*)")

												if match2 then
													local str4 = match2:lower()
													local match3 = v62:match("%.([%a]+)$")
													match3 = match3 and match3:lower()
													local match4 = str4 == "i.imgur.com" and v62:match("^/[%w]+%.[%a]+$")
													local flag15 = str4 == "i.pinimg.com"
													flag15 = flag15 and v62:match("^/[%w_/%-]+%.[%a]+$")
													local match5 = str4:match("^media%d*%.giphy%.com$")

													if match5 then
														match5 = v62:match("^/media/[%w_/%-%.]+%.gif$")

														if match4 then
															if match3 ~= "png" then
																if match3 ~= "jpg" then
																	if match3 ~= "jpeg" then
																		if match5 then
																			if match3 == "gif" then
																				return match
																			end
																		end

																		return nil, "Use a direct Imgur/Pinterest PNG or JPG, or GIPHY GIF."
																	end
																end

																return match
															end

															return match
														end

														if flag15 and (match3 == "png" or match3 == "jpg" or match3 == "jpeg") then
															return match
														end
													else
														if match4 then
															if match3 ~= "png" then
																if match3 ~= "jpg" then
																	if match3 ~= "jpeg" then
																		return nil, "Use a direct Imgur/Pinterest PNG or JPG, or GIPHY GIF."
																	end
																end

																return match
															end

															return match
														end

														if not flag15 then
															return nil, "Use a direct Imgur/Pinterest PNG or JPG, or GIPHY GIF."
														end

														if match3 == "png" or match3 == "jpg" or match3 == "jpeg" then
															return match
														end
													end

													if match5 then
														if match3 == "gif" then
															return match
														end
													end

													return nil, "Use a direct Imgur/Pinterest PNG or JPG, or GIPHY GIF."
												end

												return nil, "Use a direct HTTPS image link."
											end

											local function fn59(arg2)
												local v62 = request

												local body = nil
												local n70, fn60, ok, result, n71, v64

												if type(v62) ~= "function" then
													if not (type(body) == "string" and body ~= "") then
														fn60 = function()
															return game:HttpGet(arg2, true)
														end

														ok, result = pcall(fn60)

														if ok then
															body = result
														end
													end

													if type(body) == "string" and body ~= "" then
														n71 = #body
														if n71 > 8388608 then
															return nil, "Image is too large (8 MB maximum)."
														end

														body:sub(1, 8)
														error("devirt: symbolic next pc/mode: (r3 Add 1) / 214 (at 214:177)")
													end

													return nil, "Download failed. Check the link or executor."
												end

												local ok2, result2 = pcall(v62, { Url = arg2, Method = "GET" })
												body = nil

												if ok2 then
													body = nil

													if type(result2) == "table" then
														local statusCode = result2.StatusCode

														if statusCode then
															if tonumber(statusCode) ~= nil then
																if not (tonumber(statusCode) < 200) then
																	if not (tonumber(statusCode) >= 300) then
																		body = result2.Body

																		if not body then
																			body = result2.body
																		end

																		if type(body) ~= "string" then
																			fn60 = function()
																				return game:HttpGet(arg2, true)
																			end

																			ok, result = pcall(fn60)

																			if ok then
																				body = result
																			end
																		elseif body == "" then
																			fn60 = function()
																				return game:HttpGet(arg2, true)
																			end

																			ok, result = pcall(fn60)

																			if ok then
																				body = result
																			end

																			if type(body) == "string" and body ~= "" then
																				n71 = #body
																				if n71 > 8388608 then
																					return nil, "Image is too large (8 MB maximum)."
																				end

																				body:sub(1, 8)
																				error("devirt: symbolic next pc/mode: (r3 Add 1) / 214 (at 214:177)")
																			end

																			return nil, "Download failed. Check the link or executor."
																		end

																		if type(body) == "string" and body ~= "" then
																			n71 = #body
																			if n71 > 8388608 then
																				return nil, "Image is too large (8 MB maximum)."
																			end

																			body:sub(1, 8)
																			error("devirt: symbolic next pc/mode: (r3 Add 1) / 214 (at 214:177)")
																		end

																		return nil, "Download failed. Check the link or executor."
																	end
																end
															end

															return nil, "Image host returned HTTP " .. tostring(statusCode) .. "."
														end

														statusCode = result2.Status

														if statusCode then
															if tonumber(statusCode) ~= nil then
																if not (tonumber(statusCode) < 200) then
																	if not (tonumber(statusCode) >= 300) then
																		body = result2.Body

																		if not body then
																			body = result2.body
																		end

																		if type(body) ~= "string" then
																			fn60 = function()
																				return game:HttpGet(arg2, true)
																			end

																			ok, result = pcall(fn60)

																			if ok then
																				body = result
																			end
																		elseif body == "" then
																			fn60 = function()
																				return game:HttpGet(arg2, true)
																			end

																			ok, result = pcall(fn60)

																			if ok then
																				body = result
																			end

																			if type(body) == "string" and body ~= "" then
																				n71 = #body
																				if n71 > 8388608 then
																					return nil, "Image is too large (8 MB maximum)."
																				end

																				body:sub(1, 8)
																				error("devirt: symbolic next pc/mode: (r3 Add 1) / 214 (at 214:177)")
																			end

																			return nil, "Download failed. Check the link or executor."
																		end

																		if type(body) == "string" and body ~= "" then
																			n71 = #body
																			if n71 > 8388608 then
																				return nil, "Image is too large (8 MB maximum)."
																			end

																			body:sub(1, 8)
																			error("devirt: symbolic next pc/mode: (r3 Add 1) / 214 (at 214:177)")
																		end

																		return nil, "Download failed. Check the link or executor."
																	end
																end
															end

															return nil, "Image host returned HTTP " .. tostring(statusCode) .. "."
														end

														statusCode = result2.status_code

														if statusCode then
															if tonumber(statusCode) ~= nil then
																if not (tonumber(statusCode) < 200) then
																	if not (tonumber(statusCode) >= 300) then
																		body = result2.Body

																		if not body then
																			body = result2.body
																		end

																		if type(body) ~= "string" then
																			fn60 = function()
																				return game:HttpGet(arg2, true)
																			end

																			ok, result = pcall(fn60)

																			if ok then
																				body = result
																			end
																		elseif body == "" then
																			fn60 = function()
																				return game:HttpGet(arg2, true)
																			end

																			ok, result = pcall(fn60)

																			if ok then
																				body = result
																			end

																			if type(body) == "string" and body ~= "" then
																				n71 = #body
																				if n71 > 8388608 then
																					return nil, "Image is too large (8 MB maximum)."
																				end

																				body:sub(1, 8)
																				error("devirt: symbolic next pc/mode: (r3 Add 1) / 214 (at 214:177)")
																			end

																			return nil, "Download failed. Check the link or executor."
																		end

																		if type(body) == "string" and body ~= "" then
																			n71 = #body
																			if n71 > 8388608 then
																				return nil, "Image is too large (8 MB maximum)."
																			end

																			body:sub(1, 8)
																			error("devirt: symbolic next pc/mode: (r3 Add 1) / 214 (at 214:177)")
																		end

																		return nil, "Download failed. Check the link or executor."
																	end
																end
															end

															return nil, "Image host returned HTTP " .. tostring(statusCode) .. "."
														end

														body = result2.Body

														if not body then
															body = result2.body

															if type(body) ~= "string" then
																fn60 = function()
																	return game:HttpGet(arg2, true)
																end

																ok, result = pcall(fn60)

																if ok then
																	body = result
																end
															elseif body == "" then
																fn60 = function()
																	return game:HttpGet(arg2, true)
																end

																ok, result = pcall(fn60)

																if ok then
																	body = result
																end

																if type(body) == "string" and body ~= "" then
																	n71 = #body
																	if n71 > 8388608 then
																		return nil, "Image is too large (8 MB maximum)."
																	end

																	body:sub(1, 8)
																	error("devirt: symbolic next pc/mode: (r3 Add 1) / 214 (at 214:177)")
																end

																return nil, "Download failed. Check the link or executor."
															end

															if type(body) == "string" and body ~= "" then
																n71 = #body
																if n71 > 8388608 then
																	return nil, "Image is too large (8 MB maximum)."
																end

																body:sub(1, 8)
																error("devirt: symbolic next pc/mode: (r3 Add 1) / 214 (at 214:177)")
															end

															return nil, "Download failed. Check the link or executor."
														end
													end
												end

												if type(body) ~= "string" then
													fn60 = function()
														return game:HttpGet(arg2, true)
													end

													ok, result = pcall(fn60)

													if ok then
														body = result
													end
												elseif body == "" then
													fn60 = function()
														return game:HttpGet(arg2, true)
													end

													ok, result = pcall(fn60)

													if ok then
														body = result
													end

													if type(body) == "string" and body ~= "" then
														n71 = #body
														if n71 > 8388608 then
															return nil, "Image is too large (8 MB maximum)."
														end

														body:sub(1, 8)
														error("devirt: symbolic next pc/mode: (r3 Add 1) / 214 (at 214:177)")
													end

													return nil, "Download failed. Check the link or executor."
												end

												if type(body) == "string" and body ~= "" then
													n71 = #body
													if n71 > 8388608 then
														return nil, "Image is too large (8 MB maximum)."
													end

													body:sub(1, 8)
													error("devirt: symbolic next pc/mode: (r3 Add 1) / 214 (at 214:177)")
												end

												return nil, "Download failed. Check the link or executor."
											end

											fn47 = function()
												local selectedTheme = tbl17.selectedTheme
												local v62 = v43
												local color2

												if selectedTheme ~= "Default" then
													color2 = Color3.new(0.16862746, 0.16862746, 0.18039216)
												else
													color2 = theme.Red or Color3.new(0.16862746, 0.16862746, 0.18039216)
												end

												v62.Color = color2
												local v63 = v44
												local color3

												if selectedTheme ~= "Custom" then
													color3 = Color3.new(0.16862746, 0.16862746, 0.18039216)
												else
													color3 = theme.Red or Color3.new(0.16862746, 0.16862746, 0.18039216)
												end

												v63.Color = color3
												local v64 = choose
												local text

												if selectedTheme ~= "Default" then
													text = "Choose"
												else
													text = "Selected"
												end

												v64.Text = text
												local v65 = choose2
												local v66, red

												if selectedTheme ~= "Custom" then
													v65.Text = "Choose"
													local v67 = choose

													if selectedTheme ~= "Default" then
														v67.BackgroundColor3 = theme.Red
														v66 = choose2

														if selectedTheme ~= "Custom" then
															red = theme.Red
														else
															red = theme.DarkRed

															if not red then
																red = theme.Red
																v66.BackgroundColor3 = red
																return
															end
														end
													else
														v67.BackgroundColor3 = theme.DarkRed or theme.Red
														v66 = choose2
														red = theme.Red
														v66.BackgroundColor3 = red
														return
													end
												else
													v65.Text = "Selected"
													choose.BackgroundColor3 = theme.Red
													v66 = choose2
													red = theme.DarkRed

													if not red then
														red = theme.Red
														v66.BackgroundColor3 = red
														return
													end
												end

												v66.BackgroundColor3 = red
											end

											local function fn60()
												tbl17.active = false
												tbl17.selectedTheme = "Default"
												fn44()
												backgroundImage.Image = image
												backgroundImage.ImageTransparency = imageTransparency
												fn46()
												fn47()
												fn40()
												fn42("Default background restored.", false)
											end

											choose.MouseButton1Click:Connect(fn60)

											TextButton.MouseButton1Click:Connect(fn60)

											local function fn61()
												if tbl17.active then
													return
												end

												if tbl17.path ~= "" then
													if type(isfile) == "function" then
														if isfile(tbl17.path) then
															local path = tbl17.path
															choose2.Text = "Loading..."

															task.spawn(function()
																local flag15 = path:match("%.gif$") ~= nil

																local ok, image2 = pcall(function()
																	if flag15 then
																		local kind = type(readfile)

																		if kind ~= "function" then
																			error("readfile unavailable")
																		end

																		local v63 = readfile(path)
																		local n72 = #v63

																		if kind then
																			if n72 > 8388608 then
																				error("GIF exceeds 8 MB")
																			end
																		end

																		return fn54(v63, function()
																			local v64 = isCurrent()
																			if v64 then
																				return page.Parent ~= nil
																			end
																			return v64
																		end)
																	end

																	if type(v42) ~= "function" then
																		error("getcustomasset unavailable")
																	end

																	local v63 = v42(path)
																	if not (type(v63) == "string" and v63 ~= "") then
																		error("Image asset unavailable")
																	end
																	return v63
																end)

																if isCurrent() then
																	if page.Parent then
																		if ok then
																			if flag15 then
																				if not pcall(fn55, image2) then
																					fn47()
																					fn56(true)
																					fn42("Saved image unavailable; press Apply again.", true)
																					return
																				end
																			else
																				fn44()
																				ImageLabel.Image = image2
																			end

																			tbl17.active = true
																			tbl17.selectedTheme = "Custom"
																			fn46()
																			fn47()
																			fn40()
																			fn42("Saved image selected.", false)
																			return
																		end

																		fn47()
																		fn56(true)
																		fn42("Saved image unavailable; press Apply again.", true)
																		return
																	end

																	return
																end
															end)

															return
														end
													end
												end

												fn56(true)
												fn42("Add an image or GIF, then press Apply.", false)
											end

											choose2.MouseButton1Click:Connect(fn61)

											TextButton2.MouseButton1Click:Connect(fn61)

											apply.MouseButton1Click:Connect(function()
												local v62, v63 = fn58(TextBox.Text)
												if not v62 then
													fn42(v63, true)
													return
												end

												if flag11 then
													if type(v42) ~= "function" then
														fn42("Executor needs writefile and getcustomasset.", true)
														return
													end

													fn42("Downloading image...", false)

													task.spawn(function()
														local v65, v66 = fn59(v62)

														if isCurrent() then
															if page.Parent then
																if not v65 then
																	fn42(v66, true)
																	return
																end
																local v67 = nil
																local v68

																if v66 ~= "gif" then
																	v68 = v67
																else
																	fn42("Decoding GIF...", false)

																	local function fn62()
																		local v69 = isCurrent()
																		if v69 then
																			return page.Parent ~= nil
																		end
																		return v69
																	end

																	local ok, result = pcall(fn54, v65, fn62)

																	if not isCurrent() or not page.Parent then
																		return
																	end

																	if not ok then
																		fn42("GIF decode failed: " .. tostring(result), true)
																		return
																	end

																	v68 = result
																end

																local path = "KAMUI_theme_" .. tostring(os.time()) .. tostring(math.random(100000, 999999)) .. "." .. v66

																local function fn62()
																	writefile(path, v65)
																	if v68 then
																		fn55(v68)
																		return true
																	end
																	return v42(path)
																end

																local ok, image2 = pcall(fn62)

																if isCurrent() then
																	if page.Parent then
																		if ok then
																			if image2 then
																				local str4

																				if v68 then
																					if not v68 then
																						fn44()
																						ImageLabel.Image = image2
																					end

																					tbl17.url = v62
																					tbl17.path = path
																					tbl17.active = true
																					tbl17.selectedTheme = "Custom"
																					TextBox.Text = v62
																					fn46()
																					fn47()
																					fn40()

																					if v68 then
																						str4 = "Animated GIF applied!"
																					else
																						str4 = "Image applied!"
																					end

																					fn42(str4, false)
																					return
																				end

																				if type(image2) == "string" then
																					if image2 ~= "" then
																						if not v68 then
																							fn44()
																							ImageLabel.Image = image2
																						end

																						tbl17.url = v62
																						tbl17.path = path
																						tbl17.active = true
																						tbl17.selectedTheme = "Custom"
																						TextBox.Text = v62
																						fn46()
																						fn47()
																						fn40()

																						if v68 then
																							str4 = "Animated GIF applied!"
																						else
																							str4 = "Image applied!"
																						end

																						fn42(str4, false)
																						return
																					end
																				end
																			end
																		end

																		fn42("Could not load image: " .. tostring(image2), true)
																		return
																	end

																	return
																end

																return
															end

															return
														end
													end)

													return
												end

												fn42("Executor needs writefile and getcustomasset.", true)
											end)
										end

										reset.MouseButton1Click:Connect(function()
											tbl17.url = ""
											tbl17.path = ""
											tbl17.active = false
											tbl17.opacity = 0.5
											tbl17.backgroundOpacity = 0.94
											tbl17.imageMode = "Fill"
											tbl17.imageZoom = 1
											tbl17.imageX = 0
											tbl17.imageY = 0
											tbl17.manualWidth = 540
											tbl17.manualHeight = 330
											tbl17.ratioW = 18
											tbl17.ratioH = 11
											tbl17.lockRatio = false
											fn44()
											ImageLabel.Image = ""
											TextBox.Text = ""
											backgroundImage.Image = image
											backgroundImage.ImageTransparency = imageTransparency
											fn46()
											fn47()
											fn40()
											fn42("Custom background reset.", false)
										end)

										v49.MouseButton1Click:Connect(function()
											if isCurrent() then
												if not visible2 then
													local n63 = v49.AbsolutePosition.Y - ScrollingFrame.AbsolutePosition.Y
													local v59 = Frame4
													local udim2

													if ScrollingFrame.AbsolutePosition.Y + ScrollingFrame.AbsoluteSize.Y - v49.AbsolutePosition.Y + v49.AbsoluteSize.Y < 120 then
														if n63 >= 120 then
															udim2 = UDim2.new(0, 0, 0, -120)
														else
															udim2 = UDim2.new(0, 0, 1, 4)
														end
													else
														udim2 = UDim2.new(0, 0, 1, 4)
														v59.Position = udim2
														visible2 = not visible2
														fn45()
														return
													end

													v59.Position = udim2
												end

												visible2 = not visible2
												fn45()
												return
											end
										end)

										local connection5

										do
											local function fn48(arg2, arg3)
												local absolutePosition = arg2.AbsolutePosition
												local absoluteSize = arg2.AbsoluteSize
												local flag12 = arg3.X >= absolutePosition.X

												if flag12 then
													flag12 = arg3.X <= absolutePosition.X + absoluteSize.X

													if flag12 then
														flag12 = arg3.Y >= absolutePosition.Y
														if flag12 then
															return arg3.Y <= absolutePosition.Y + absoluteSize.Y
														end
													end
												end

												return flag12
											end

											connection5 = nil

											connection5 = uis.InputBegan:Connect(function(input)
												if isCurrent() then
													if page.Parent then
														if visible2 then
															if input.UserInputType ~= Enum.UserInputType.MouseButton1 then
																if input.UserInputType ~= Enum.UserInputType.Touch then
																	return
																end
															end

															local guiInset = game:GetService("GuiService"):GetGuiInset()
															local vector2 = Vector2.new(input.Position.X, input.Position.Y)

															for _, v59 in ipairs({ vector2, vector2 - guiInset, vector2 + guiInset }) do
																if fn48(v49, v59) or fn48(Frame4, v59) then
																	return
																end
															end

															visible2 = false
															fn45()
															return
														end

														return
													end

													connection5:Disconnect()
													return
												end

												connection5:Disconnect()
											end)
										end

										page.Destroying:Connect(function()
											if connection5 then
												connection5:Disconnect()
												connection5 = nil
												return
											end
										end)

										ScrollingFrame:GetPropertyChangedSignal("Visible"):Connect(function()
											if not ScrollingFrame.Visible then
												if visible2 then
													visible2 = false
													fn45()
													return
												end
											end
										end)

										do
											local v59, v60, v61 = pairs(tbl18)
											t_1 = geniter({}, v59, v60, v61)
										end

										local t883_2334_d1_1 = table.pack(t_1())
										local fn48

										if t883_2334_d1_1[1] then
											local v59 = t883_2334_d1_1[2]
											local v60 = t883_2334_d1_1[3]

											while true do
												v60.MouseButton1Click:Connect(function()
													visible2 = false
													tbl17.imageMode = v59

													if v59 == "Stretch" then
														tbl17.imageZoom = 1
														tbl17.imageX = 0
														tbl17.imageY = 0
													end

													fn45()
													fn40()
												end)

												local v61 = table.pack(t_1())

												if v61[1] then
													v59 = v61[2]
													v60 = v61[3]
												else
													break
												end
											end
										end
										t_1 = t_0

										fn48 = function()
											tbl17.imageX = 0
											tbl17.imageY = 0
											fn45()
											fn40()
										end

										center2.MouseButton1Click:Connect(fn48)
										center.MouseButton1Click:Connect(fn48)

										do
											local function fn49()
												tbl17.imageMode = "Fill"
												tbl17.imageZoom = 1
												tbl17.imageX = 0
												tbl17.imageY = 0
												tbl17.manualWidth = 540
												tbl17.manualHeight = 330
												tbl17.ratioW = 18
												tbl17.ratioH = 11
												tbl17.lockRatio = false
												fn45()
												fn40()
											end

											resetLayout2.MouseButton1Click:Connect(fn49)
											resetLayout.MouseButton1Click:Connect(fn49)
										end

										do
											local function fn49(arg2)
												local n63 = tbl17.ratioW / tbl17.ratioH
												local n64 = math.max(16, 16 * n63)
												local n65 = math.min(2160, 1320 * n63)
												if n65 < n64 then
													return false
												end
												tbl17.manualWidth = math.clamp(arg2, n64, n65)
												tbl17.manualHeight = tbl17.manualWidth / n63
												return true
											end

											local function fn50(arg2, arg3, arg4)
												local num = tonumber(arg2.Text)

												if num then
													if not (num ~= num or num < arg3) and not (arg4 < num) then
														return num
													end
												end

												return nil
											end

											local function fn51(arg2, arg3)
												local v59, v60

												if arg3 ~= "ratioW" and arg3 ~= "ratioH" then
													if arg3 ~= "manualWidth" then
														if arg3 == "manualHeight" then
															local v62 = fn50(arg2, 16, 1320)

															if v62 then
																if tbl17.lockRatio then
																	fn49(v62 * tbl17.ratioW / tbl17.ratioH)
																else
																	tbl17.manualHeight = v62
																end
															end
														end
													else
														local v61 = fn50(arg2, 16, 2160)

														if v61 then
															if tbl17.lockRatio then
																fn49(v61)
															else
																tbl17.manualWidth = v61
															end
														end
													end
												else
													v59 = fn50(arg2, 0.01, 1000)

													if v59 then
														v60 = tbl17[arg3]
														tbl17[arg3] = v59

														if not fn49(tbl17.manualWidth) then
															tbl17[arg3] = v60
														end
													end
												end

												fn45()
												fn40()
											end

											local v59, v60, v61 = ipairs({
												{ v55, "ratioW" },
												{ v56, "ratioH" },
												{ v53, "manualWidth" },
												{ v54, "manualHeight" },
											})

											t_1 = geniter({}, v59, v60, v61)
											local t466_2418_d1_1 = table.pack(t_1())
											local toggleLockRatio

											if t466_2418_d1_1[1] then
												local v62 = t466_2418_d1_1[3]
												local focusLost = v62[1].FocusLost
												local v63 = focusLost
												local connect = focusLost.Connect

												local function fn52()
													fn51(v62[1], v62[2])
												end

												connect(v63, fn52)

												while true do
													local v64 = table.pack(t_1())

													if v64[1] then
														local v65 = v64[3]
														local focusLost2 = v65[1].FocusLost
														local v66 = focusLost2
														local connect2 = focusLost2.Connect

														local function fn53()
															fn51(v65[1], v65[2])
														end

														connect2(v66, fn53)
													else
														break
													end
												end
											end
											t_1 = t_0

											toggleLockRatio = function()
												tbl17.lockRatio = not tbl17.lockRatio

												if tbl17.lockRatio then
													fn49(tbl17.manualWidth)
												end

												fn45()
												fn40()
											end

											v57.MouseButton1Click:Connect(toggleLockRatio)
											local v62 = nil

											local function fn52(arg2, arg3, arg4, arg5)
												local v63 = arg2
												local v64 = arg3
												local v65 = arg4
												local v66 = arg5
												if tbl17.imageMode ~= "Manual" then
													return
												end

												if v63.UserInputType ~= Enum.UserInputType.MouseButton1 then
													if v63.UserInputType ~= Enum.UserInputType.Touch then
														return
													end
												end

												if v62 then
													if not v66 then
														if v62.moving then
															if v62.sourceInput == v63 then
																v62.sx = v64
																v62.sy = v65
																v62.moving = false
															end

															return
														end
													end

													return
												end

												if Frame10.AbsoluteSize.X <= 0 or Frame10.AbsoluteSize.Y <= 0 then
													return
												end
												ScrollingFrame.ScrollingEnabled = false
												local tbl20 = { sourceInput = v63 }
												local v67

												if v63.UserInputType ~= Enum.UserInputType.Touch then
													v67 = nil
												else
													v67 = v63
												end

												tbl20.touch = v67
												tbl20.startX = v63.Position.X
												tbl20.startY = v63.Position.Y
												tbl20.sx = v64
												tbl20.sy = v65
												tbl20.moving = v66
												tbl20.width = tbl17.manualWidth
												tbl20.height = tbl17.manualHeight
												tbl20.x = tbl17.imageX
												tbl20.y = tbl17.imageY
												v62 = tbl20
											end

											local function fn53(arg2)
												local vector2 = Vector2.new(arg2.Position.X, arg2.Position.Y)
												local guiInset = game:GetService("GuiService"):GetGuiInset()
												local v63, v64, v65 = ipairs({ vector2, vector2 - guiInset, vector2 + guiInset })
												q_1 = 2
												t_1 = geniter({}, v63, v64, v65)

												for _, v66 in v63, v64, v65 do
													local huge = math.huge
													local v67 = nil

													for _, v68 in ipairs(tbl19) do
														local absolutePosition = v68.button.AbsolutePosition
														local absoluteSize = v68.button.AbsoluteSize
														local n63 = v66.X - absolutePosition.X + absoluteSize.X / 2
														local n64 = v66.Y - absolutePosition.Y + absoluteSize.Y / 2
														local n65 = absoluteSize.X / 2 + 2

														if math.abs(n63) <= n65 then
															local n66 = absoluteSize.Y / 2 + 2

															if math.abs(n64) <= n66 then
																local n67 = n63 * n63 + n64 * n64

																if n67 < huge then
																	huge = n67
																	v67 = v68
																end
															end
														end
													end

													if v67 then
														return v67
													end
												end

												return nil
											end

											TextButton3.InputBegan:Connect(function(input)
												local v63 = fn53(input)
												if v63 then
													fn52(input, v63.sx, v63.sy, false)
													return
												end
												fn52(input, 0, 0, true)
											end)

											local v63, v64, v65 = ipairs(tbl19)
											t_1 = geniter({}, v63, v64, v65)
											local t910_2472_d1_1 = table.pack(t_1())
											local fn54

											if t910_2472_d1_1[1] then
												local v66 = t910_2472_d1_1[3]
												local inputBegan = v66.button.InputBegan
												local v67 = inputBegan
												local connect = inputBegan.Connect

												local function fn55(arg2)
													fn52(arg2, v66.sx, v66.sy, false)
												end

												while true do
													connect(v67, fn55)
													local v68 = table.pack(t_1())

													if v68[1] then
														local v69 = v68[3]
														local inputBegan2 = v69.button.InputBegan
														v67 = inputBegan2
														connect = inputBegan2.Connect

														fn55 = function(arg2)
															fn52(arg2, v69.sx, v69.sy, false)
														end
													else
														break
													end
												end
											end
											t_1 = t_0

											fn54 = function(arg2)
												local v68 = arg2
												local v69 = v62

												if v69 then
													local x = Frame10.AbsoluteSize.X
													if not (x <= 0) then
														local v70 = Frame10

														if x then
															if not (v70.AbsoluteSize.Y <= 0) then
																local n65 = (v68.Position.X - v69.startX) / Frame10.AbsoluteSize.X
																local position = v68.Position

																local n67 = (position.Y - v69.startY) / Frame10.AbsoluteSize.Y

																if v69.moving then
																	tbl17.imageX = math.clamp(v69.x + n65, -1, 1)
																	tbl17.imageY = math.clamp(v69.y + n67, -1, 1)
																else
																	local n68 = v69.width + v69.sx * n65 * 540
																	local n69 = v69.height + v69.sy * n67 * 330

																	if tbl17.lockRatio then
																		local n71 = tbl17.ratioW / tbl17.ratioH

																		if v69.sx ~= 0 then
																			if v69.sy ~= 0 then
																				local n72 = math.abs((n69 - v69.height) / v69.height)

																				if math.abs((n68 - v69.width) / v69.width) < n72 then
																					n68 = n69 * n71
																				end
																			end
																		else
																			n68 = n69 * n71
																		end

																		fn49(n68)
																	else
																		tbl17.manualWidth = math.clamp(n68, 16, 2160)
																		tbl17.manualHeight = math.clamp(n69, 16, 1320)
																	end

																	tbl17.imageX = math.clamp(v69.x + v69.sx * (tbl17.manualWidth - v69.width) / 1080, -1, 1)
																	tbl17.imageY = math.clamp(v69.y + v69.sy * (tbl17.manualHeight - v69.height) / 660, -1, 1)
																end

																fn45()
																return
															end
														end
													end

													return
												end
											end

											local flag12 = false
											local v66 = nil
											local v67 = nil
											local v68 = nil
											local n63 = 0
											local n64 = 1

											local function fn55(arg2)
												if v67 then
													if not (v67.AbsoluteSize.X <= 0) then
														local n65 = n64 - n63
														tbl17[v68] = n63 + math.clamp((arg2 - v67.AbsolutePosition.X) / v67.AbsoluteSize.X, 0, 1) * n65
														fn46()
													end
													return
												end
											end

											local function fn56(arg2, arg3, arg5, arg6, arg7)
												local inputBegan = arg2.InputBegan
												local v69 = inputBegan
												local connect = inputBegan.Connect

												local function fn57(arg8)
													if arg8.UserInputType ~= Enum.UserInputType.MouseButton1 then
														if arg8.UserInputType ~= Enum.UserInputType.Touch then
															return
														end
													end

													flag12 = true
													local v70 = arg5
													v67 = arg3
													v68 = v70
													local n66 = arg6 or 0
													local n67 = arg7 or 1
													n63 = n66
													n64 = n67
													local v71

													if arg8.UserInputType ~= Enum.UserInputType.Touch then
														v71 = nil
													else
														v71 = arg8
													end

													v66 = v71
													fn55(arg8.Position.X)
												end

												connect(v69, fn57)
											end

											fn56(hit, track, "opacity")
											fn56(hit2, track2, "backgroundOpacity")
											fn56(imageSize.hit, imageSize.track, "imageZoom", 0.25, 2)
											fn56(horizontalPosition.hit, horizontalPosition.track, "imageX", -1, 1)
											local hit3 = verticalPosition.hit
											fn56(hit3, verticalPosition.track, "imageY", -1, 1)
											local v69, connection6, v70, connect, fn57

											if type(_G.KAMUI_ThemeDisconnect) == "function" then
												pcall(_G.KAMUI_ThemeDisconnect)
											end
											_G.KAMUI_ThemesTestBridge = nil
											v69 = nil
											connection6 = nil
											local inputChanged = uis.InputChanged
											v70 = inputChanged
											connect = inputChanged.Connect

											fn57 = function(arg2)
												if isCurrent() then
													if page.Parent then
														if flag12 then
															if v66 then
																if arg2 ~= v66 then
																	if not v66 then
																		if arg2.UserInputType == Enum.UserInputType.MouseMovement then
																			fn55(arg2.Position.X)
																		end
																	end
																else
																	fn55(arg2.Position.X)
																end
															elseif not v66 then
																if arg2.UserInputType == Enum.UserInputType.MouseMovement then
																	fn55(arg2.Position.X)
																end
															end
														end

														if v62 then
															if v62.touch then
																if arg2 == v62.touch then
																	fn54(arg2)
																	return
																end
															end

															if not v62.touch then
																if arg2.UserInputType == Enum.UserInputType.MouseMovement then
																	fn54(arg2)
																	return
																end
															end
														end

														return
													end

													v69:Disconnect()
													return
												end

												v69:Disconnect()
											end

											v69 = connect(v70, fn57)

											connection6 = uis.InputEnded:Connect(function(input)
												local v71 = input

												if isCurrent() then
													if page.Parent then
														if flag12 then
															if v66 then
																if v71 ~= v66 then
																	if not v66 then
																		if v71.UserInputType == Enum.UserInputType.MouseButton1 then
																			flag12 = false
																			v66 = nil
																			v67 = nil
																			v68 = nil
																			fn40()
																		end
																	end
																else
																	flag12 = false
																	v66 = nil
																	v67 = nil
																	v68 = nil
																	fn40()
																end
															elseif not v66 then
																if v71.UserInputType == Enum.UserInputType.MouseButton1 then
																	flag12 = false
																	v66 = nil
																	v67 = nil
																	v68 = nil
																	fn40()
																end
															end
														end

														if v62 then
															if v62.touch then
																if v71 ~= v62.touch then
																	local touch = v62.touch

																	if not touch then
																		if v71.UserInputType == Enum.UserInputType.MouseButton1 then
																			v62 = nil
																			ScrollingFrame.ScrollingEnabled = true
																			fn40()
																			return
																		end
																	end

																	return
																end

																v62 = nil
																ScrollingFrame.ScrollingEnabled = true
																fn40()
																return
															elseif not v62.touch then
																if v71.UserInputType == Enum.UserInputType.MouseButton1 then
																	v62 = nil
																	ScrollingFrame.ScrollingEnabled = true
																	fn40()
																	return
																end
															end
														end

														return
													end

													connection6:Disconnect()
													return
												end

												connection6:Disconnect()
											end)

											local flag13 = false

											hit3 = function()
												if flag13 then
													return
												end
												flag13 = true

												if connection5 then
													connection5:Disconnect()
													connection5 = nil
												end

												if ScrollingFrame.Parent then
													ScrollingFrame.ScrollingEnabled = true
												end

												v69:Disconnect()
												connection6:Disconnect()

												if connection4 then
													connection4:Disconnect()
													connection4 = nil
												end

												if backgroundImage.Parent then
													backgroundImage.Visible = visible
												end

												fn44()
												fn43(false)
												if _G.KAMUI_ThemeDisconnect ~= hit3 then
													return
												end
												_G.KAMUI_ThemeDisconnect = nil
											end

											_G.KAMUI_ThemeDisconnect = hit3
											page.Destroying:Connect(hit3)
										end

										fn46()
										fn47()
										return
									end

									return
								end
							end
						end
					end

					local kamuiGuiTab = _G.KAMUI_GuiTab
					local page

					if kamuiGuiTab then
						page = kamuiGuiTab.Page

						if page then
							local parent = page.Parent

							if parent then
								local frame13 = Instance.new("Frame")
								frame13.Name = "GuiPageRoot"
								frame13.BackgroundTransparency = 1
								frame13.BorderSizePixel = 0
								frame13.Size = page.Size
								frame13.Position = page.Position
								frame13.Visible = page.Visible
								frame13.Parent = parent
								local position = page.Position
								local visible = page.Visible
								page.Position = UDim2.new(0, 0, 0, 0)
								page.Parent = frame13
								kamuiGuiTab.Page = frame13
								kamuiGuiTab.Content = page
								_G.KAMUI_TabPush.pages.GUI = frame13

								local ok, result = pcall(function()
									fn34({
										MainFrame = frame10,
										THEME = tbl14,
										HttpService = HttpService,
										RunService = v26,
										UIS = UserInputService,
										isCurrent = fn32,
										getCurrentTab = function()
											return v30
										end,
									})()
								end)

								if not ok then
									warn("[KAMUI themes] Could not initialize; original GUI restored:", result)

									do
										local subtabs, backgroundImage, customThemeMask

										if type(_G.KAMUI_ThemeDisconnect) == "function" then
											pcall(_G.KAMUI_ThemeDisconnect)
										end
										subtabs = kamuiGuiTab.Subtabs

										if subtabs then
											subtabs:Destroy()
											kamuiGuiTab.Subtabs = nil
										end
										backgroundImage = frame10:FindFirstChild("BackgroundImage")

										if backgroundImage then
											customThemeMask = backgroundImage:FindFirstChild("CustomThemeMask")

											if customThemeMask then
												customThemeMask:Destroy()
											end
										end
										page.Parent = parent
										page.Position = position
										page.Visible = visible
										kamuiGuiTab.Page = page
										kamuiGuiTab.Content = nil
										_G.KAMUI_TabPush.pages.GUI = page
										frame13:Destroy()
									end
								end
							end
						end
					else
						page = kamuiGuiTab
					end
				end
			end

			task.delay(3, function()
				for k in pairs(_G.KAMUI_Modules) do
					task.spawn(function()
						pcall(_G.KAMUI_FetchModule, k)
					end)
				end
			end)

			break
		end
	end
end
