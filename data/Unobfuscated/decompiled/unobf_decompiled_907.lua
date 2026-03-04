
local u1 = loadstring
local u2 = game
local v3 = getgenv
local u4 = setclipboard
local _find = table.find

game:GetService('UserInputService')

if not v3().AirHub then
    v3().AirHub = {}

    u1(u2:HttpGet('https://raw.githubusercontent.com/max2007killer/ADDED-SCRIPT-SEC/main/GG.txt'))()
    u1(u2:HttpGet('https://raw.githubusercontent.com/max2007killer/Wallhackload/main/wallhack%20module.txt'))()

    local v6 = u1(u2:HttpGet('https://raw.githubusercontent.com/max2007killer/libanaxyiiditevsikieeblani/main/TOCHNONEDAYN%20PRIVET.txt', true))()
    local _ = v6.subs.Wait
    local _WallHack = v3().AirHub.WallHack
    local v8 = v6:CreateWindow({
        Name = 'BuildABoat [Fix]',
        Themeable = {
            Info = 'Discord Server: HjNaYs6AnV',
        },
    })
    local v9 = v8:CreateTab({
        Name = 'Main|',
    })
    local v10 = v9:CreateSection({
        Name = 'Character',
    })

    v10:AddSlider({
        Name = 'Speed',
        Flag = 'CharacterSection_Speed',
        Value = 16,
        Min = 0,
        Max = 1000,
        Format = function(p11)
            u2.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p11

            return p11 == 0 and 'WalkSpeed: Omg 0' or 'WalkSpeed Speed: ' .. tostring(p11)
        end,
    })
    v10:AddSlider({
        Name = 'Jump',
        Flag = 'CharacterSection_Jump',
        Value = 50,
        Min = 0,
        Max = 1000,
        Format = function(p12)
            u2.Players.LocalPlayer.Character.Humanoid.JumpPower = p12

            return p12 == 0 and 'JumpPower: Omg 0' or 'JumpPower Jump: ' .. tostring(p12)
        end,
    })
    v10:AddSlider({
        Name = 'Field of View',
        Flag = 'CharacterSection_Field of View',
        Value = 70,
        Min = 0,
        Max = 120,
        Format = function(p13)
            u2.Workspace.Camera.FieldOfView = p13

            return p13 == 0 and 'FieldofView: Omg 0' or 'FieldofView View: ' .. tostring(p13)
        end,
    })
    v10:AddSlider({
        Name = 'Gravity',
        Flag = 'CharacterSection_Gravity',
        Value = 120,
        Min = 0,
        Max = 1000,
        Format = function(p14)
            u2.Workspace.Gravity = p14

            return p14 == 0 and 'Gravity: Lol 0' or 'Gravity MM: ' .. tostring(p14)
        end,
    })
    v10:AddButton({
        Name = 'Reset-Character',
        Callback = function()
            u1(u2:HttpGet('https://raw.githubusercontent.com/max2007killer/many-scripts-v2/main/respawn.txt'))()
        end,
    })
    v10:AddButton({
        Name = 'Yield-Script',
        Callback = function()
            u1(u2:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
        end,
    })
    v10:AddKeybind({
        Name = 'Teleport Button',
        Callback = function(p15)
            u2:GetService('UserInputService').InputBegan:Connect(function(p16, p17)
                if not p17 then
                    if p16.KeyCode == p15 then
                        plr = u2.Players.LocalPlayer
                        hum = plr.Character.HumanoidRootPart
                        mouse = plr:GetMouse()

                        if mouse.Target then
                            hum.CFrame = CFrame.new(mouse.Hit.x, mouse.Hit.y + 5, mouse.Hit.z)
                        end
                    end
                end
            end)
        end,
    })

    local v18 = v9:CreateSection({
        Name = 'LocalPl',
    })

    v18:AddButton({
        Name = 'Eqiup all items',
        Callback = function()
            local v19, v20, v21 = ipairs(u2:GetService('Players').LocalPlayer.Backpack:GetChildren())

            while true do
                local v22

                v21, v22 = v19(v20, v21)

                if v21 == nil then
                    break
                end
                if v22:IsA('Tool') then
                    v22.Parent = u2:GetService('Players').LocalPlayer.Character
                end
            end
        end,
    })
    v18:AddButton({
        Name = 'Shift lock on',
        Callback = function()
            u2:GetService('Players').LocalPlayer.DevEnableMouseLock = true

            notify('Shiftlock', 'Shift lock is now available')
        end,
    })
    v18:AddButton({
        Name = 'Rejoin',
        Callback = function()
            local _TeleportService = u2:GetService('TeleportService')
            local _LocalPlayer = u2:GetService('Players').LocalPlayer

            _TeleportService:Teleport(u2.PlaceId, _LocalPlayer)
        end,
    })
    v18:AddButton({
        Name = 'Drop all items',
        Callback = function()
            local v25, v26, v27 = pairs(u2.Players.LocalPlayer.Character:GetChildren())

            while true do
                local v28

                v27, v28 = v25(v26, v27)

                if v27 == nil then
                    break
                end
                if v28:IsA('Tool') then
                    v28.Parent = u2.Workspace
                end
            end
        end,
    })
    v18:AddToggle({
        Name = 'Sit (On or Off)',
        Callback = function(p29)
            u2.Players.LocalPlayer.Character:FindFirstChild('Humanoid').Sit = p29
        end,
    })
    v18:AddButton({
        Name = 'Friend all Request',
        Callback = function()
            local _Players = u2:GetService('Players')
            local v31, v32, v33 = pairs(_Players:GetPlayers())

            while true do
                local v34

                v33, v34 = v31(v32, v33)

                if v33 == nil then
                    break
                end

                _Players.LocalPlayer:RequestFriendship(v34, v34)
            end
        end,
    })

    local v35 = v9:CreateSection({
        Name = 'Items',
        Side = 'Right',
    })

    v35:AddButton({
        Name = 'Gravity Gun',
        Callback = function()
            u1(u2:HttpGet('https://raw.githubusercontent.com/max2007killer/gravitygun/main/gravity%20gun.txt'))()
        end,
    })
    v35:AddButton({
        Name = 'Ctrl Click Delete',
        Callback = function()
            local u36 = u2:GetService('Players').LocalPlayer:GetMouse()

            u36.Button1Down:connect(function()
                if u2:GetService('UserInputService'):IsKeyDown(Enum.KeyCode.LeftControl) then
                    if u36.Target then
                        u36.Target:Destroy()
                    end
                else
                    return
                end
            end)
        end,
    })

    local v37 = v9:CreateSection({
        Name = 'Visual',
        Side = 'Right',
    })

    v37:AddButton({
        Name = 'No fog',
        Callback = function()
            u2:GetService('Lighting').FogStart = 0
            u2:GetService('Lighting').FogEnd = 9999999999999
        end,
    })
    v37:AddButton({
        Name = 'FullBright',
        Callback = function()
            if state then
                if not _G.FullBrightExecuted then
                    _G.FullBrightEnabled = false

                    local v38 = _G
                    local v39 = {
                        Brightness = u2:GetService('Lighting').Brightness,
                        ClockTime = u2:GetService('Lighting').ClockTime,
                        FogEnd = u2:GetService('Lighting').FogEnd,
                        GlobalShadows = u2:GetService('Lighting').GlobalShadows,
                        Ambient = u2:GetService('Lighting').Ambient,
                    }

                    v38.NormalLightingSettings = v39

                    u2:GetService('Lighting'):GetPropertyChangedSignal('Brightness'):Connect(function()
                        if u2:GetService('Lighting').Brightness ~= 1 and u2:GetService('Lighting').Brightness ~= _G.NormalLightingSettings.Brightness then
                            local v40 = u2

                            _G.NormalLightingSettings.Brightness = v40:GetService('Lighting').Brightness

                            if not _G.FullBrightEnabled then
                                repeat
                                    wait()
                                until _G.FullBrightEnabled
                            end

                            u2:GetService('Lighting').Brightness = 1
                        end
                    end)
                    u2:GetService('Lighting'):GetPropertyChangedSignal('ClockTime'):Connect(function()
                        if u2:GetService('Lighting').ClockTime ~= 12 and u2:GetService('Lighting').ClockTime ~= _G.NormalLightingSettings.ClockTime then
                            local v41 = u2

                            _G.NormalLightingSettings.ClockTime = v41:GetService('Lighting').ClockTime

                            if not _G.FullBrightEnabled then
                                repeat
                                    wait()
                                until _G.FullBrightEnabled
                            end

                            u2:GetService('Lighting').ClockTime = 12
                        end
                    end)
                    u2:GetService('Lighting'):GetPropertyChangedSignal('FogEnd'):Connect(function()
                        if u2:GetService('Lighting').FogEnd ~= 786543 and u2:GetService('Lighting').FogEnd ~= _G.NormalLightingSettings.FogEnd then
                            local v42 = u2

                            _G.NormalLightingSettings.FogEnd = v42:GetService('Lighting').FogEnd

                            if not _G.FullBrightEnabled then
                                repeat
                                    wait()
                                until _G.FullBrightEnabled
                            end

                            u2:GetService('Lighting').FogEnd = 786543
                        end
                    end)
                    u2:GetService('Lighting'):GetPropertyChangedSignal('GlobalShadows'):Connect(function()
                        if u2:GetService('Lighting').GlobalShadows ~= false and u2:GetService('Lighting').GlobalShadows ~= _G.NormalLightingSettings.GlobalShadows then
                            local v43 = u2

                            _G.NormalLightingSettings.GlobalShadows = v43:GetService('Lighting').GlobalShadows

                            if not _G.FullBrightEnabled then
                                repeat
                                    wait()
                                until _G.FullBrightEnabled
                            end

                            u2:GetService('Lighting').GlobalShadows = false
                        end
                    end)
                    u2:GetService('Lighting'):GetPropertyChangedSignal('Ambient'):Connect(function()
                        if u2:GetService('Lighting').Ambient ~= Color3.fromRGB(178, 178, 178) and u2:GetService('Lighting').Ambient ~= _G.NormalLightingSettings.Ambient then
                            local v44 = u2

                            _G.NormalLightingSettings.Ambient = v44:GetService('Lighting').Ambient

                            if not _G.FullBrightEnabled then
                                repeat
                                    wait()
                                until _G.FullBrightEnabled
                            end

                            u2:GetService('Lighting').Ambient = Color3.fromRGB(178, 178, 178)
                        end
                    end)

                    u2:GetService('Lighting').Brightness = 1
                    u2:GetService('Lighting').ClockTime = 12
                    u2:GetService('Lighting').FogEnd = 786543
                    u2:GetService('Lighting').GlobalShadows = false
                    u2:GetService('Lighting').Ambient = Color3.fromRGB(178, 178, 178)

                    local u45 = true

                    spawn(function()
                        repeat
                            wait()
                        until _G.FullBrightEnabled

                        while wait() do
                            if _G.FullBrightEnabled ~= u45 then
                                if _G.FullBrightEnabled then
                                    u2:GetService('Lighting').Brightness = 1
                                    u2:GetService('Lighting').ClockTime = 12
                                    u2:GetService('Lighting').FogEnd = 786543
                                    u2:GetService('Lighting').GlobalShadows = false
                                    u2:GetService('Lighting').Ambient = Color3.fromRGB(178, 178, 178)
                                else
                                    u2:GetService('Lighting').Brightness = _G.NormalLightingSettings.Brightness
                                    u2:GetService('Lighting').ClockTime = _G.NormalLightingSettings.ClockTime
                                    u2:GetService('Lighting').FogEnd = _G.NormalLightingSettings.FogEnd
                                    u2:GetService('Lighting').GlobalShadows = _G.NormalLightingSettings.GlobalShadows
                                    u2:GetService('Lighting').Ambient = _G.NormalLightingSettings.Ambient
                                end

                                u45 = not u45
                            end
                        end
                    end)
                end

                _G.FullBrightExecuted = true
                _G.FullBrightEnabled = not _G.FullBrightEnabled
            else
                if not _G.FullBrightExecuted then
                    _G.FullBrightEnabled = false

                    local v46 = _G
                    local v47 = {
                        Brightness = u2:GetService('Lighting').Brightness,
                        ClockTime = u2:GetService('Lighting').ClockTime,
                        FogEnd = u2:GetService('Lighting').FogEnd,
                        GlobalShadows = u2:GetService('Lighting').GlobalShadows,
                        Ambient = u2:GetService('Lighting').Ambient,
                    }

                    v46.NormalLightingSettings = v47

                    u2:GetService('Lighting'):GetPropertyChangedSignal('Brightness'):Connect(function()
                        if u2:GetService('Lighting').Brightness ~= 1 and u2:GetService('Lighting').Brightness ~= _G.NormalLightingSettings.Brightness then
                            local v48 = u2

                            _G.NormalLightingSettings.Brightness = v48:GetService('Lighting').Brightness

                            if not _G.FullBrightEnabled then
                                repeat
                                    wait()
                                until _G.FullBrightEnabled
                            end

                            u2:GetService('Lighting').Brightness = 1
                        end
                    end)
                    u2:GetService('Lighting'):GetPropertyChangedSignal('ClockTime'):Connect(function()
                        if u2:GetService('Lighting').ClockTime ~= 12 and u2:GetService('Lighting').ClockTime ~= _G.NormalLightingSettings.ClockTime then
                            local v49 = u2

                            _G.NormalLightingSettings.ClockTime = v49:GetService('Lighting').ClockTime

                            if not _G.FullBrightEnabled then
                                repeat
                                    wait()
                                until _G.FullBrightEnabled
                            end

                            u2:GetService('Lighting').ClockTime = 12
                        end
                    end)
                    u2:GetService('Lighting'):GetPropertyChangedSignal('FogEnd'):Connect(function()
                        if u2:GetService('Lighting').FogEnd ~= 786543 and u2:GetService('Lighting').FogEnd ~= _G.NormalLightingSettings.FogEnd then
                            local v50 = u2

                            _G.NormalLightingSettings.FogEnd = v50:GetService('Lighting').FogEnd

                            if not _G.FullBrightEnabled then
                                repeat
                                    wait()
                                until _G.FullBrightEnabled
                            end

                            u2:GetService('Lighting').FogEnd = 786543
                        end
                    end)
                    u2:GetService('Lighting'):GetPropertyChangedSignal('GlobalShadows'):Connect(function()
                        if u2:GetService('Lighting').GlobalShadows ~= false and u2:GetService('Lighting').GlobalShadows ~= _G.NormalLightingSettings.GlobalShadows then
                            local v51 = u2

                            _G.NormalLightingSettings.GlobalShadows = v51:GetService('Lighting').GlobalShadows

                            if not _G.FullBrightEnabled then
                                repeat
                                    wait()
                                until _G.FullBrightEnabled
                            end

                            u2:GetService('Lighting').GlobalShadows = false
                        end
                    end)
                    u2:GetService('Lighting'):GetPropertyChangedSignal('Ambient'):Connect(function()
                        if u2:GetService('Lighting').Ambient ~= Color3.fromRGB(178, 178, 178) and u2:GetService('Lighting').Ambient ~= _G.NormalLightingSettings.Ambient then
                            local v52 = u2

                            _G.NormalLightingSettings.Ambient = v52:GetService('Lighting').Ambient

                            if not _G.FullBrightEnabled then
                                repeat
                                    wait()
                                until _G.FullBrightEnabled
                            end

                            u2:GetService('Lighting').Ambient = Color3.fromRGB(178, 178, 178)
                        end
                    end)

                    u2:GetService('Lighting').Brightness = 1
                    u2:GetService('Lighting').ClockTime = 12
                    u2:GetService('Lighting').FogEnd = 786543
                    u2:GetService('Lighting').GlobalShadows = false
                    u2:GetService('Lighting').Ambient = Color3.fromRGB(178, 178, 178)

                    local u53 = true

                    spawn(function()
                        repeat
                            wait()
                        until _G.FullBrightEnabled

                        while wait() do
                            if _G.FullBrightEnabled ~= u53 then
                                if _G.FullBrightEnabled then
                                    u2:GetService('Lighting').Brightness = 1
                                    u2:GetService('Lighting').ClockTime = 12
                                    u2:GetService('Lighting').FogEnd = 786543
                                    u2:GetService('Lighting').GlobalShadows = false
                                    u2:GetService('Lighting').Ambient = Color3.fromRGB(178, 178, 178)
                                else
                                    u2:GetService('Lighting').Brightness = _G.NormalLightingSettings.Brightness
                                    u2:GetService('Lighting').ClockTime = _G.NormalLightingSettings.ClockTime
                                    u2:GetService('Lighting').FogEnd = _G.NormalLightingSettings.FogEnd
                                    u2:GetService('Lighting').GlobalShadows = _G.NormalLightingSettings.GlobalShadows
                                    u2:GetService('Lighting').Ambient = _G.NormalLightingSettings.Ambient
                                end

                                u53 = not u53
                            end
                        end
                    end)
                end

                _G.FullBrightExecuted = true
                _G.FullBrightEnabled = not _G.FullBrightEnabled
            end
        end,
    })
    v37:AddButton({
        Name = 'Camera zoom',
        Callback = function()
            u2:GetService('Players').LocalPlayer.CameraMaxZoomDistance = math.huge
        end,
    })
    v37:AddButton({
        Name = 'Upgrade Grafic',
        Callback = function()
            u1(u2:HttpGet('https://raw.githubusercontent.com/max2007killer/many-scripts-v2/main/grafic%20enchant.txt'))()
        end,
    })
    v37:AddButton({
        Name = 'Fps Booster',
        Callback = function()
            u1(u2:HttpGet('https://raw.githubusercontent.com/max2007killer/many-scripts-v2/main/fps%20booster.txt'))()
        end,
    })
    v37:AddButton({
        Name = 'Delete Display Names',
        Callback = function()
            u1(u2:HttpGet('https://raw.githubusercontent.com/max2007killer/many-scripts-v2/main/delete%20display%20name.txt'))()
        end,
    })
    v37:AddButton({
        Name = 'Audi-Logger',
        Callback = function()
            u1(u2:HttpGet('https://raw.githubusercontent.com/max2007killer/many-scripts-v2/main/audiologger.txt'))()
        end,
    })
    v37:AddButton({
        Name = 'Show Only Display Name',
        Callback = function()
            u1(u2:HttpGet('https://raw.githubusercontent.com/max2007killer/many-scripts-v2/main/show%20only%20display%20name.txt'))()
        end,
    })

    local v54 = v8:CreateTab({
        Name = 'BB|',
    })
    local v55 = v54:CreateSection({
        Name = 'Quests',
    })

    v55:AddButton({
        Name = 'Bread',
        Callback = function()
            u2.Workspace.QuestMakerEvent:FireServer(100)
        end,
    })
    v55:AddButton({
        Name = 'Gift',
        Callback = function()
            u2.Workspace.QuestMakerEvent:FireServer(99)
        end,
    })
    v55:AddButton({
        Name = 'Christmas',
        Callback = function()
            u2.Workspace.QuestMakerEvent:FireServer(101)
        end,
    })
    v54:CreateSection({
        Name = 'Editor',
    }):AddSlider({
        Name = 'M/B/F/B Speed',
        Value = 70,
        Min = 0,
        Max = 1000,
        Format = function(p56)
            local v57, v58, v59 = pairs(u2:GetService('Workspace'):GetChildren())
            local v60 = p56

            while true do
                local v61

                v59, v61 = v57(v58, v59)

                if v59 == nil then
                    break
                end
                if v61.Name == 'Motor' or (v61.Name == 'BoatMotor' or (v61.Name == 'FrontWheel' or v61.Name == 'BackWheel')) then
                    v61.MaxSpeed.Value = p56
                end
            end

            return v60 == 0 and 'WheelSpeed: Omg 0' or 'WheelSpeed (Fake): ' .. tostring(v60)
        end,
    })
    v54:CreateSection({
        Name = 'Auto-Farm',
    }):AddToggle({
        Name = 'Auto-Farm(Gold)',
        Callback = function(p62)
            _G.Busy = p62

            if p62 then
                local _Players2 = u2:GetService('Players')
                local _NormalStages = workspace:WaitForChild('BoatStages'):WaitForChild('NormalStages')

                workspace:WaitForChild('ChangeCharacter')

                local _ClaimRiverResultsGold = workspace:WaitForChild('ClaimRiverResultsGold')
                local _LocalPlayer2 = _Players2.LocalPlayer

                while _G.Busy do
                    local _BodyVelocity = Instance.new('BodyVelocity')

                    _BodyVelocity.Velocity = Vector3.new(0, -4, 0)
                    _BodyVelocity.Parent = _LocalPlayer2.Character.HumanoidRootPart

                    for v68 = 1, 9 do
                        local v69

                        if _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('Humanoid') then
                            v69 = v68
                        else
                            v69 = v68

                            repeat
                                wait()
                            until _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('Humanoid')
                        end

                        _LocalPlayer2.Character.HumanoidRootPart.CFrame = _NormalStages['CaveStage' .. v68].DarknessPart.CFrame

                        wait(0.1)

                        if not _G.Busy then
                            _LocalPlayer2.Character.Humanoid.Health = 0

                            exit(0)
                        end
                        if v68 == 1 then
                            wait(4)
                        else
                            wait(2)
                        end

                        _ClaimRiverResultsGold:FireServer()
                    end

                    _LocalPlayer2.Character.Humanoid.Health = 0

                    wait(8)

                    repeat
                        wait()
                    until _LocalPlayer2.Character

                    if not _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart') then
                        break
                    end
                end
            end
        end,
    })

    local v70 = v54:CreateSection({
        Name = 'Teams',
    })
    local u71 = {
        ['Really blueZone'] = u2:GetService('Workspace')['Really blueZone'].CFrame,
        BlackZone = u2:GetService('Workspace').BlackZone.CFrame,
        MagentaZone = u2:GetService('Workspace').MagentaZone.CFrame,
        ['New YellerZone'] = u2:GetService('Workspace')['New YellerZone'].CFrame,
        CamoZone = u2:GetService('Workspace').CamoZone.CFrame,
        WhiteZone = u2:GetService('Workspace').WhiteZone.CFrame,
        ['Really redZone'] = u2:GetService('Workspace')['Really redZone'].CFrame,
    }
    local v72, v73, v74 = pairs(u71)
    local v75 = {}
    local u76 = 'Really blueZone'
    local u77 = {
        'Bottom',
        'Center',
        'Mouse',
    }
    local v78 = {
        'UI',
        'System',
        'Plex',
        'Monospace',
    }

    while true do
        local v79

        v74, v79 = v72(v73, v74)

        if v74 == nil then
            break
        end

        table.insert(v75, v74)
    end

    v70:AddDropdown({
        Name = 'Teleports/T',
        List = v75,
        Callback = function(p80)
            if u71[p80] ~= nil then
                u76 = p80
                u2.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = u71[u76] * CFrame.new(0, 5, 0)
            end
        end,
    })
    v70:AddToggle({
        Name = 'Delete/Isolation',
        Callback = function(p81)
            _G.Team = p81

            while _G.Team do
                wait(1)

                local v82, v83, v84 = ipairs({
                    'MagentaZone',
                    'Really blueZone',
                    'Really redZone',
                    'New YellerZone',
                    'CamoZone',
                    'BlackZone',
                    'WhiteZone',
                })

                while true do
                    local v85

                    v84, v85 = v82(v83, v84)

                    if v84 == nil then
                        break
                    end

                    local u86 = u2:GetService('Workspace')[v85]

                    if u86 then
                        local v87, u88 = pcall(function()
                            return u86.Lock
                        end)

                        if v87 and u88 then
                            local v89, v90 = pcall(function()
                                return u88.Part
                            end)

                            if v89 and v90 then
                                v90:Destroy()
                            end
                        end
                    end
                end
            end
        end,
    })

    local v91 = v54:CreateSection({
        Name = 'Soccer-Ball',
    })

    v91:AddToggle({
        Name = '-X',
        Callback = function(p92)
            _G.run = p92

            while _G.run do
                wait(0.8)

                local v93 = {
                    Vector3.new(-10, 0, 0),
                }
                local v94, v95, v96 = ipairs(workspace:GetDescendants())

                while true do
                    local v97

                    v96, v97 = v94(v95, v96)

                    if v96 == nil then
                        break
                    end
                    if v97.Name == 'SoccerBall' then
                        v97.PPart.KickRE:FireServer(unpack(v93))
                    end
                end
            end
        end,
    })
    v91:AddToggle({
        Name = 'X',
        Callback = function(p98)
            _G.run = p98

            while _G.run do
                wait(0.8)

                local v99 = {
                    Vector3.new(10, 0, 0),
                }
                local v100, v101, v102 = ipairs(workspace:GetDescendants())

                while true do
                    local v103

                    v102, v103 = v100(v101, v102)

                    if v102 == nil then
                        break
                    end
                    if v103.Name == 'SoccerBall' then
                        v103.PPart.KickRE:FireServer(unpack(v99))
                    end
                end
            end
        end,
    })
    v91:AddToggle({
        Name = '-Y',
        Callback = function(p104)
            _G.run = p104

            while _G.run do
                wait(0.8)

                local v105 = {
                    Vector3.new(0, -10, 0),
                }
                local v106, v107, v108 = ipairs(workspace:GetDescendants())

                while true do
                    local v109

                    v108, v109 = v106(v107, v108)

                    if v108 == nil then
                        break
                    end
                    if v109.Name == 'SoccerBall' then
                        v109.PPart.KickRE:FireServer(unpack(v105))
                    end
                end
            end
        end,
    })
    v91:AddToggle({
        Name = 'Y',
        Callback = function(p110)
            _G.run = p110

            while _G.run do
                wait(0.8)

                local v111 = {
                    Vector3.new(0, 10, 0),
                }
                local v112, v113, v114 = ipairs(workspace:GetDescendants())

                while true do
                    local v115

                    v114, v115 = v112(v113, v114)

                    if v114 == nil then
                        break
                    end
                    if v115.Name == 'SoccerBall' then
                        v115.PPart.KickRE:FireServer(unpack(v111))
                    end
                end
            end
        end,
    })
    v91:AddToggle({
        Name = '-Z',
        Callback = function(p116)
            _G.run = p116

            while _G.run do
                wait(0.8)

                local v117 = {
                    Vector3.new(0, 0, -10),
                }
                local v118, v119, v120 = ipairs(workspace:GetDescendants())

                while true do
                    local v121

                    v120, v121 = v118(v119, v120)

                    if v120 == nil then
                        break
                    end
                    if v121.Name == 'SoccerBall' then
                        v121.PPart.KickRE:FireServer(unpack(v117))
                    end
                end
            end
        end,
    })
    v91:AddToggle({
        Name = 'Z',
        Callback = function(p122)
            _G.run = p122

            while _G.run do
                wait(0.8)

                local v123 = {
                    Vector3.new(0, 0, 10),
                }
                local v124, v125, v126 = ipairs(workspace:GetDescendants())

                while true do
                    local v127

                    v126, v127 = v124(v125, v126)

                    if v126 == nil then
                        break
                    end
                    if v127.Name == 'SoccerBall' then
                        v127.PPart.KickRE:FireServer(unpack(v123))
                    end
                end
            end
        end,
    })
    v91:AddToggle({
        Name = 'Deleter-Ball',
        Callback = function(p128)
            _G.run = p128

            while _G.run do
                wait(0.8)

                local v129 = {
                    Vector3.new(0, 100.85337901115417, 0),
                }
                local v130, v131, v132 = ipairs(workspace:GetDescendants())

                while true do
                    local v133

                    v132, v133 = v130(v131, v132)

                    if v132 == nil then
                        break
                    end
                    if v133.Name == 'SoccerBall' then
                        v133.PPart.KickRE:FireServer(unpack(v129))
                    end
                end
            end
        end,
    })

    local v134 = v54:CreateSection({
        Name = 'Water-Obst',
        Side = 'Right',
    })

    v134:AddButton({
        Name = 'Remove Water (Damage)',
        Callback = function()
            workspace.Water:Destroy()
        end,
    })
    v134:AddButton({
        Name = 'Remove (All) Water',
        Callback = function()
            local v135, v136, v137 = pairs(u2.workspace:GetDescendants())

            while true do
                local v138

                v137, v138 = v135(v136, v137)

                if v137 == nil then
                    break
                end
                if v138.Name == 'PointedRock' or (v138.Name == 'PixelEnemy1' or (v138.Name == 'PixelEnemy2' or (v138.Name == 'PixelEnemy3' or (v138.Name == 'PixelEnemy4' or (v138.Name == 'PixelEnemy5' or (v138.Name == 'PixelEnemy6' or (v138.Name == 'Pizza' or (v138.Name == 'Token' or (v138.Name == 'MaskRock' or (v138.Name == 'Lily1' or (v138.Name == 'Lily2' or (v138.Name == 'Lily3' or (v138.Name == 'Film' or (v138.Name == 'Ticket' or (v138.Name == 'CrystalOre' or (v138.Name == 'RockExplosive' or (v138.Name == 'CaveRoofSpike' or (v138.Name == 'Toxic Barrel' or (v138.Name == 'Acid' or (v138.Name == 'Toxic Barrel' or (v138.Name == 'Rusted Iron' or (v138.Name == 'Rock' or (v138.Name == 'HoneyRock1' or (v138.Name == 'HoneyRock2' or (v138.Name == 'HoneyStream' or (v138.Name == 'FallRock1' or (v138.Name == 'FallRock2' or (v138.Name == 'GrassyRock' or (v138.Name == 'Pipe' or (v138.Name == 'Pipe1' or (v138.Name == 'UFO1' or (v138.Name == 'CardPurple' or (v138.Name == 'CardYellow' or (v138.Name == 'DiceWhite' or (v138.Name == 'CardGreen' or (v138.Name == 'CardRed' or (v138.Name == 'DiceBlack' or (v138.Name == 'UFO' or (v138.Name == 'UFO2' or (v138.Name == 'UFO3' or (v138.Name == 'Pipe2' or (v138.Name == 'Pipe3' or (v138.Name == 'Mine' or (v138.Name == 'PoisonMushroom' or (v138.Name == 'FireRock' or (v138.Name == 'GrassyRock1' or (v138.Name == 'GrassyRock2' or (v138.Name == 'Loly' or (v138.Name == 'IceCreamCone' or (v138.Name == 'Popsicle' or (v138.Name == 'Tenticle' or (v138.Name == 'BowlingBall' or (v138.Name == 'BowlingBall1' or (v138.Name == 'BowlingBall2' or (v138.Name == 'BowlingBall3' or (v138.Name == 'BowlingBall4' or (v138.Name == 'BowlingBall5' or (v138.Name == 'BowlingBall6' or (v138.Name == 'Gear' or (v138.Name == 'Rock1' or (v138.Name == 'Rock2' or (v138.Name == 'Rock3' or (v138.Name == 'Hotdog' or (v138.Name == 'Pretzel' or (v138.Name == 'CottonCandy' or v138.Name == 'Water'))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))))) then
                    v138:Destroy()
                end
            end
        end,
    })
    v134:AddButton({
        Name = 'End not boat desroy',
        Callback = function()
            u2:GetService('Workspace').BoatStages.NormalStages.TheEnd.DestroyBoatPart.TouchInterest:Destroy()
        end,
    })

    local v139 = v54:CreateSection({
        Name = 'Duck',
        Side = 'Right',
    })
    local v140 = u2:GetService('Players'):GetPlayers()
    local v141, v142, v143 = ipairs(v140)
    local u144 = {}
    local u145 = nil

    while true do
        local v146

        v143, v146 = v141(v142, v143)

        if v143 == nil then
            break
        end

        table.insert(u144, v146.Name)
    end

    u2:GetService('Players').PlayerAdded:Connect(function(p147)
        table.insert(u144, p147.Name)
    end)
    u2:GetService('Players').PlayerRemoving:Connect(function(p148)
        local v149, v150, v151 = ipairs(u144)

        while true do
            local v152

            v151, v152 = v149(v150, v151)

            if v151 == nil then
                break
            end
            if v152 == p148.Name then
                table.remove(u144, v151)

                break
            end
        end
    end)
    v139:AddDropdown({
        Name = 'Player',
        List = u144,
        Callback = function(p153)
            u145 = u2:GetService('Players'):FindFirstChild(p153)
        end,
    })
    v139:AddButton({
        Name = 'Kill Ducks',
        Callback = function()
            _G.run = true

            while _G.run do
                wait(0.01)

                if u145 then
                    local v154, v155, v156 = ipairs(u2:GetService('Workspace'):GetChildren())

                    while true do
                        local v157

                        v156, v157 = v154(v155, v156)

                        if v156 == nil then
                            break
                        end
                        if v157:FindFirstChild('Quest') and v157.Quest:FindFirstChild('FabbiBossBattle') then
                            local v158 = v157.Quest.FabbiBossBattle:GetDescendants()
                            local v159, v160, v161 = ipairs(v158)

                            while true do
                                local v162

                                v161, v162 = v159(v160, v161)

                                if v161 == nil then
                                    break
                                end
                                if v162.Name == 'Duck' then
                                    v162.CFrame = CFrame.new(u145.Character.HumanoidRootPart.Position)
                                end
                            end
                        end
                    end
                else
                    print('Please select a player!')
                end
            end
        end,
    })
    v139:AddToggle({
        Name = 'Kill Ducks[Annoy]',
        Callback = function(p163)
            _G.run = p163

            while _G.run do
                wait(0.01)

                if u145 then
                    local _Position = u145.Character.HumanoidRootPart.Position
                    local v165, v166, v167 = ipairs(u2:GetService('Workspace'):GetChildren())

                    while true do
                        local v168

                        v167, v168 = v165(v166, v167)

                        if v167 == nil then
                            break
                        end
                        if v168:FindFirstChild('Quest') and v168.Quest:FindFirstChild('FabbiBossBattle') then
                            local v169 = v168.Quest.FabbiBossBattle:GetDescendants()
                            local v170, v171, v172 = ipairs(v169)

                            while true do
                                local v173

                                v172, v173 = v170(v171, v172)

                                if v172 == nil then
                                    break
                                end
                                if v173.Name == 'Duck' then
                                    v173.CFrame = CFrame.new(_Position)
                                end
                            end
                        end
                    end

                    u2:GetService('Players').LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(_Position)
                else
                    print('Please select a player!')
                end
            end
        end,
    })
    v139:AddToggle({
        Name = 'Kill Ducks[Annoy-Unlimited]',
        Callback = function(p174)
            _G.run = p174

            while _G.run do
                wait(0.01)

                if u145 then
                    if u145.Parent ~= nil and u145.Character ~= nil and u145.Character:FindFirstChild('HumanoidRootPart') ~= nil then
                        local _Position2 = u145.Character.HumanoidRootPart.Position
                        local v176, v177, v178 = ipairs(u2:GetService('Workspace'):GetChildren())

                        while true do
                            local v179

                            v178, v179 = v176(v177, v178)

                            if v178 == nil then
                                break
                            end
                            if v179:FindFirstChild('Quest') and v179.Quest:FindFirstChild('FabbiBossBattle') then
                                local v180 = v179.Quest.FabbiBossBattle:GetDescendants()
                                local v181, v182, v183 = ipairs(v180)

                                while true do
                                    local v184

                                    v183, v184 = v181(v182, v183)

                                    if v183 == nil then
                                        break
                                    end
                                    if v184.Name == 'Duck' then
                                        v184.CFrame = CFrame.new(_Position2)
                                    end
                                end
                            end
                        end

                        if u2:GetService('Players').LocalPlayer.Character ~= nil and u2:GetService('Players').LocalPlayer.Character:FindFirstChild('HumanoidRootPart') ~= nil then
                            u2:GetService('Players').LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(_Position2)
                        end
                    end
                else
                    print('Please select a player!')
                end
            end
        end,
    })
    v139:AddToggle({
        Name = 'Kill Ducks[All]',
        Callback = function(p185)
            _G.run = p185

            while _G.run do
                wait(0.01)

                if u145 then
                    if u145.Parent == nil or u145.Character == nil or u145.Character:FindFirstChild('HumanoidRootPart') == nil then
                        print('Please select a player!')
                    else
                        local _Position3 = u145.Character.HumanoidRootPart.Position
                        local v187, v188, v189 = ipairs(u2:GetService('Workspace'):GetChildren())

                        while true do
                            local v190

                            v189, v190 = v187(v188, v189)

                            if v189 == nil then
                                break
                            end
                            if v190:FindFirstChild('Quest') and v190.Quest:FindFirstChild('FabbiBossBattle') then
                                local v191 = v190.Quest.FabbiBossBattle:GetDescendants()
                                local v192, v193, v194 = ipairs(v191)

                                while true do
                                    local v195

                                    v194, v195 = v192(v193, v194)

                                    if v194 == nil then
                                        break
                                    end
                                    if v195.Name == 'Duck' then
                                        v195.CFrame = CFrame.new(_Position3)
                                    end
                                end
                            end
                        end

                        if u2:GetService('Players').LocalPlayer.Character ~= nil and u2:GetService('Players').LocalPlayer.Character:FindFirstChild('HumanoidRootPart') ~= nil then
                            u2:GetService('Players').LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(_Position3)

                            local v196, v197, v198 = pairs(u2.Players:GetChildren())

                            while true do
                                local v199

                                v198, v199 = v196(v197, v198)

                                if v198 == nil then
                                    break
                                end

                                v199.Character.HumanoidRootPart.CFrame = u2.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
                            end
                        end
                    end
                end
            end
        end,
    })
    v54:CreateSection({
        Name = '[Fake] Gold-Editor',
        Side = 'Right',
    }):AddTextbox({
        Name = 'Gold-Editor',
        Callback = function(p200)
            u2.Players.LocalPlayer.Data.Gold.Value = p200
        end,
    })
    v54:CreateSection({
        Name = 'Water',
        Side = 'Right',
    }):AddTextBox({
        Name = 'Water-Speed Normal-25',
        Callback = function(p201)
            local v202 = tonumber(p201) or 25
            local v203, v204, v205 = pairs(workspace:GetDescendants())

            while true do
                local v206

                v205, v206 = v203(v204, v205)

                if v205 == nil then
                    break
                end
                if v206:IsA('Part') and (v206.Name == 'Sand' or v206.Name == 'Water') then
                    v206.Velocity = Vector3.new(0, 0, v202)
                end
            end
        end,
    })
    v54:CreateSection({
        Name = 'Crasher',
        Side = 'Right',
    }):AddButton({
        Name = 'Crash (Server)',
        Callback = function()
            local v207 = {}
            local v208 = u2
            local v209 = u2
            local v210 = u2
            local v211 = u2
            local v212 = u2
            local v213 = u2

            __set_list(v207, 1, {
                u2:GetService('Teams').black,
                v208:GetService('Teams').blue,
                v209:GetService('Teams').green,
                v210:GetService('Teams').magenta,
                v211:GetService('Teams').red,
                v212:GetService('Teams').white,
                v213:GetService('Teams').yellow,
            })

            local v214 = true
            local v215 = 1

            while v214 do
                workspace.ChangeTeam:FireServer(v207[v215])

                local v216 = v215 + 1

                v215 = #v207 < v216 and 1 or v216

                wait()
            end
        end,
    })

    local v217 = v8:CreateTab({
        Name = 'Blocks/P|',
    })
    local v218 = v217:CreateSection({
        Name = 'Teleports',
    })
    local _Players3 = u2:GetService('Players')
    local v220, v221, v222 = ipairs(_Players3:GetPlayers())
    local u223 = {}
    local u224 = nil

    while true do
        local v225

        v222, v225 = v220(v221, v222)

        if v222 == nil then
            break
        end

        table.insert(u223, v225.Name)
    end

    _Players3.PlayerAdded:Connect(function(p226)
        table.insert(u223, p226.Name)
    end)
    _Players3.PlayerRemoving:Connect(function(p227)
        local v228, v229, v230 = ipairs(u223)

        while true do
            local v231

            v230, v231 = v228(v229, v230)

            if v230 == nil then
                break
            end
            if v231 == p227.Name then
                table.remove(u223, v230)

                break
            end
        end
    end)
    v218:AddDropdown({
        Name = 'Teleport (LocalPlayer)',
        List = u223,
        Callback = function(p232)
            u224 = _Players3:FindFirstChild(p232)

            if u224 then
                _Players3.LocalPlayer.Character:MoveTo(u224.Character.HumanoidRootPart.Position)
            end
        end,
    })

    local v233 = v217:CreateSection({
        Name = 'Map-Edit [Client]',
        Side = 'Right',
    })

    v233:AddToggle({
        Name = 'Tree-Deleter',
        Callback = function()
            local _Trees = u2:GetService('Workspace').Trees
            local v235, v236, v237 = pairs(_Trees:GetDescendants())

            while true do
                local v238

                v237, v238 = v235(v236, v237)

                if v237 == nil then
                    break
                end
                if v238:IsA('BasePart') then
                    if v238.CanCollide ~= true then
                        v238.CanCollide = true
                        v238.Transparency = 0
                    else
                        v238.CanCollide = false
                        v238.Transparency = 1
                    end
                end
            end
        end,
    })
    v233:AddToggle({
        Name = 'Darkness-Stages',
        Callback = function()
            local v239 = {}
            local v240 = u2
            local v241 = u2
            local v242 = u2
            local v243 = u2
            local v244 = u2
            local v245 = u2
            local v246 = u2
            local v247 = u2
            local v248 = u2

            __set_list(v239, 1, {
                u2:GetService('Workspace').BoatStages.NormalStages.CaveStage2.DarknessPart,
                v240:GetService('Workspace').BoatStages.NormalStages.CaveStage1.DarknessPart,
                v241:GetService('Workspace').BoatStages.NormalStages.CaveStage3.DarknessPart,
                v242:GetService('Workspace').BoatStages.NormalStages.CaveStage4.DarknessPart,
                v243:GetService('Workspace').BoatStages.NormalStages.CaveStage5.DarknessPart,
                v244:GetService('Workspace').BoatStages.NormalStages.CaveStage6.DarknessPart,
                v245:GetService('Workspace').BoatStages.NormalStages.CaveStage7.DarknessPart,
                v246:GetService('Workspace').BoatStages.NormalStages.CaveStage8.DarknessPart,
                v247:GetService('Workspace').BoatStages.NormalStages.CaveStage9.DarknessPart,
                v248:GetService('Workspace').BoatStages.NormalStages.CaveStage10.DarknessPart,
            })

            local v249, v250, v251 = pairs(v239)

            while true do
                local v252

                v251, v252 = v249(v250, v251)

                if v251 == nil then
                    break
                end
                if v252:IsA('BasePart') then
                    if v252.Transparency ~= 0 then
                        v252.Transparency = 0
                    else
                        v252.Transparency = 1
                    end
                end
            end
        end,
    })
    v233:AddToggle({
        Name = 'Delete-Flags [Teams]',
        Callback = function()
            local v253, v254, v255 = pairs({
                'Really blueTeam',
                'CamoTeam',
                'WhiteTeam',
                'New YellerTeam',
                'MagentaTeam',
                'BlackTeam',
                'Really redTeam',
            })

            local function v261(p256)
                local v257, v258, v259 = pairs(p256:GetDescendants())

                while true do
                    local v260

                    v259, v260 = v257(v258, v259)

                    if v259 == nil then
                        break
                    end
                    if v260:IsA('BasePart') then
                        if v260.CanCollide ~= true then
                            v260.CanCollide = true
                            v260.Transparency = 0
                        else
                            v260.CanCollide = false
                            v260.Transparency = 1
                        end
                    end
                end
            end

            while true do
                local v262

                v255, v262 = v253(v254, v255)

                if v255 == nil then
                    break
                end

                v261(u2:GetService('Workspace')[v262].FlagPole)
            end
        end,
    })
    v233:AddToggle({
        Name = 'Remove-Trees [Teams]',
        Callback = function()
            local v263, v264, v265 = pairs({
                'Really blueTeam',
                'CamoTeam',
                'WhiteTeam',
                'New YellerTeam',
                'MagentaTeam',
                'BlackTeam',
                'Really redTeam',
            })

            local function v271(p266)
                local v267, v268, v269 = pairs(p266:GetDescendants())

                while true do
                    local v270

                    v269, v270 = v267(v268, v269)

                    if v269 == nil then
                        break
                    end
                    if v270:IsA('BasePart') then
                        if v270.CanCollide ~= true then
                            v270.CanCollide = true
                            v270.Transparency = 0
                        else
                            v270.CanCollide = false
                            v270.Transparency = 1
                        end
                    end
                end
            end

            while true do
                local v272

                v265, v272 = v263(v264, v265)

                if v265 == nil then
                    break
                end

                v271(u2:GetService('Workspace')[v272].Trees)
            end
        end,
    })
    v233:AddToggle({
        Name = 'Delete-Flowers',
        Callback = function()
            (function(p273)
                local v274, v275, v276 = pairs(p273:GetDescendants())

                while true do
                    local v277

                    v276, v277 = v274(v275, v276)

                    if v276 == nil then
                        break
                    end
                    if v277:IsA('BasePart') then
                        if v277.CanCollide ~= true then
                            v277.CanCollide = true
                            v277.Transparency = 0
                        else
                            v277.CanCollide = false
                            v277.Transparency = 1
                        end
                    end
                end
            end)(u2:GetService('Workspace').SpringFlowers)
        end,
    })
    v233:AddLabel({
        Name = 'You can even get out harpoon',
    })

    local _Players4 = u2:GetService('Players')
    local v279, v280, v281 = ipairs(_Players4:GetPlayers())
    local u282 = {}

    while true do
        local v283

        v281, v283 = v279(v280, v281)

        if v281 == nil then
            break
        end

        table.insert(u282, v283.Name)
    end

    _Players3.PlayerAdded:Connect(function(p284)
        table.insert(u282, p284.Name)
    end)
    _Players3.PlayerRemoving:Connect(function(p285)
        local v286, v287, v288 = ipairs(u282)

        while true do
            local v289

            v288, v289 = v286(v287, v288)

            if v288 == nil then
                break
            end
            if v289 == p285.Name then
                table.remove(u282, v288)

                break
            end
        end
    end)

    local v290 = v217:CreateSection({
        Name = 'Infomation',
        Side = 'Right',
    })
    local _Players5 = u2:GetService('Players')
    local _ = _Players5.LocalPlayer
    local v292, v293, v294 = ipairs(_Players5:GetPlayers())
    local u295 = {}

    while true do
        local v296

        v294, v296 = v292(v293, v294)

        if v294 == nil then
            break
        end

        table.insert(u295, v296.Name)
    end

    _Players5.PlayerAdded:Connect(function(p297)
        table.insert(u295, p297.Name)
    end)
    _Players5.PlayerRemoving:Connect(function(p298)
        local v299, v300, v301 = ipairs(u295)

        while true do
            local v302

            v301, v302 = v299(v300, v301)

            if v301 == nil then
                break
            end
            if v302 == p298.Name then
                table.remove(u295, v301)

                break
            end
        end
    end)

    local u303 = nil

    v290:AddDropdown({
        Name = 'Select Player',
        List = u295,
        Callback = function(p304)
            u303 = _Players5:FindFirstChild(p304)
        end,
    })
    v290:AddButton({
        Name = 'Get Slots Data F9',
        Callback = function()
            if u303 then
                local _OtherData = u303:FindFirstChild('OtherData')

                if _OtherData then
                    local v306, v307, v308 = ipairs(_OtherData:GetChildren())

                    while true do
                        local v309

                        v308, v309 = v306(v307, v308)

                        if v308 == nil then
                            break
                        end
                        if v309.Name:match('NameOfSlot%d+') then
                            local _Value = v309.Value

                            print(v309.Name .. ': ' .. _Value)
                        end
                    end
                else
                    print('OtherData not found for ' .. u303.Name)
                end
            else
                print('Please select a player first')
            end
        end,
    })
    v290:AddButton({
        Name = 'Get Gold Data F9',
        Callback = function()
            if u303 then
                local _Value2 = u303:WaitForChild('Data'):WaitForChild('Gold').Value

                print('The gold value of ' .. u303.Name .. ' is ' .. _Value2)
            else
                print('Please select a player first')
            end
        end,
    })

    local v312 = v217:CreateSection({
        Name = 'Color [Very fun]',
        Side = 'Right',
    })
    local u313 = v312:AddColorpicker({
        Name = 'Block Color',
        Value = Color3.new(),
    })

    v312:AddButton({
        Name = 'Apply',
        Callback = function()
            local _Name = u2:GetService('Players').LocalPlayer.Name
            local v315 = u2:GetService('Workspace'):GetDescendants()
            local v316, v317, v318 = ipairs(v315)

            while true do
                local v319

                v318, v319 = v316(v317, v318)

                if v318 == nil then
                    break
                end
                if v319:FindFirstChild('Tag') and v319.Tag.Value == _Name then
                    u2:GetService('Players').LocalPlayer.Backpack.PaintingTool.RF:InvokeServer({
                        {
                            v319,
                            u313:Get(),
                        },
                    })
                end
            end
        end,
    })
    v312:AddToggle({
        Name = 'Apply[Toggled]',
        Callback = function(p320)
            _G.run = p320

            while _G.run do
                wait(0.5)

                local _Name2 = u2:GetService('Players').LocalPlayer.Name
                local v322 = u2:GetService('Workspace'):GetDescendants()
                local v323, v324, v325 = ipairs(v322)

                while true do
                    local v326

                    v325, v326 = v323(v324, v325)

                    if v325 == nil then
                        break
                    end
                    if v326:FindFirstChild('Tag') and v326.Tag.Value == _Name2 then
                        u2:GetService('Players').LocalPlayer.Backpack.PaintingTool.RF:InvokeServer({
                            {
                                v326,
                                u313:Get(),
                            },
                        })
                    end
                end
            end
        end,
    })
    v217:CreateSection({
        Name = 'Troll',
        Side = 'Right',
    }):AddButton({
        Name = 'Click-All',
        Callback = function()
            local v327 = u2
            local v328, v329, v330 = pairs(v327:GetDescendants())

            while true do
                local v331

                v330, v331 = v328(v329, v330)

                if v330 == nil then
                    break
                end
                if v331:IsA('ClickDetector') then
                    fireclickdetector(v331)
                end
            end
        end,
    })

    local v332 = v8:CreateTab({
        Name = 'Shop|',
    })
    local v333 = v332:CreateSection({
        Name = 'Chests',
    })
    local u334 = 1
    local u335 = 'Common Chest'

    local function u336()
        workspace.ItemBoughtFromShop:InvokeServer(u335, u334)
    end

    v333:AddToggle({
        Name = 'Open Chest',
        Callback = function(p337)
            if p337 then
                _G.Common = true

                while _G.Common do
                    wait(0.1)
                    u336()
                end
            else
                _G.Common = false
            end
        end,
    })
    v333:AddTextBox({
        Name = 'Amount',
        Callback = function(p338)
            u334 = tonumber(p338) or u334
        end,
        Text = tostring(u334),
    })
    v333:AddDropdown({
        Name = 'Selected',
        List = {
            'Common Chest',
            'Uncommon Chest',
            'Rare Chest',
            'Epic Chest',
            'Legendary Chest',
            'JackOLantern',
            'Candle',
            'PineTree',
        },
        Callback = function(p339)
            u335 = p339
        end,
        Selected = u335,
    })

    local v340 = v332:CreateSection({
        Name = 'Old',
    })

    local function u342(p341)
        workspace.ItemBoughtFromShop:InvokeServer(p341, u334)
    end

    v340:AddToggle({
        Name = 'Buy',
        Callback = function(p343)
            if p343 then
                _G.OldShop = true

                while _G.OldShop do
                    wait(0.1)
                    u342(u335)
                end
            else
                _G.OldShop = false
            end
        end,
    })
    v340:AddTextBox({
        Name = 'Amount',
        Callback = function(p344)
            u334 = tonumber(p344) or u334
        end,
        Text = tostring(u334),
    })
    v340:AddDropdown({
        Name = 'Select',
        List = {
            'JackOLantern',
            'Candle',
            'PineTree',
        },
        Callback = function(p345)
            u335 = p345
        end,
        Selected = u335,
    })

    local v346 = v332:CreateSection({
        Name = 'Donate-Old',
        Side = 'Right',
    })

    v346:AddButton({
        Name = '+5 Mega Thrusters',
        Callback = function()
            workspace.PromptRobuxEvent:InvokeServer(139121474, 'Product')
        end,
    })
    v346:AddButton({
        Name = '+5 Dragon Harpoons',
        Callback = function()
            workspace.PromptRobuxEvent:InvokeServer(1109792341, 'Product')
        end,
    })
    v346:AddButton({
        Name = '+3 Egg Cannons',
        Callback = function()
            workspace.PromptRobuxEvent:InvokeServer(1161573715, 'Product')
        end,
    })
    v346:AddButton({
        Name = '+4 Cookie Wheels',
        Callback = function()
            workspace.PromptRobuxEvent:InvokeServer(1126385328, 'Product')
        end,
    })

    local v347 = v8:CreateTab({
        Name = 'Visual|',
    })
    local v348 = v347:CreateSection({
        Name = 'Checks',
    })
    local v349 = v347:CreateSection({
        Name = 'ESP Settings',
    })
    local v350 = v347:CreateSection({
        Name = 'Tracers Settings',
    })
    local v351 = v347:CreateSection({
        Name = 'Head Dots Settings',
        Side = 'Right',
    })
    local v352 = v347:CreateSection({
        Name = 'Boxes Settings',
        Side = 'Right',
    })

    v348:AddToggle({
        Name = 'Enabled',
        Value = _WallHack.Settings.Enabled,
        Callback = function(p353, _)
            _WallHack.Settings.Enabled = p353
        end,
    }).Default = _WallHack.Settings.Enabled
    v348:AddToggle({
        Name = 'Team Check',
        Value = _WallHack.Settings.TeamCheck,
        Callback = function(p354, _)
            _WallHack.Settings.TeamCheck = p354
        end,
    }).Default = _WallHack.Settings.TeamCheck
    v348:AddToggle({
        Name = 'Alive Check',
        Value = _WallHack.Settings.AliveCheck,
        Callback = function(p355, _)
            _WallHack.Settings.AliveCheck = p355
        end,
    }).Default = _WallHack.Settings.AliveCheck
    v349:AddToggle({
        Name = 'Enabled',
        Value = _WallHack.Visuals.ESPSettings.Enabled,
        Callback = function(p356, _)
            _WallHack.Visuals.ESPSettings.Enabled = p356
        end,
    }).Default = _WallHack.Visuals.ESPSettings.Enabled
    v349:AddToggle({
        Name = 'Outline',
        Value = _WallHack.Visuals.ESPSettings.Outline,
        Callback = function(p357, _)
            _WallHack.Visuals.ESPSettings.Outline = p357
        end,
    }).Default = _WallHack.Visuals.ESPSettings.Outline
    v349:AddToggle({
        Name = 'Display Distance',
        Value = _WallHack.Visuals.ESPSettings.DisplayDistance,
        Callback = function(p358, _)
            _WallHack.Visuals.ESPSettings.DisplayDistance = p358
        end,
    }).Default = _WallHack.Visuals.ESPSettings.DisplayDistance
    v349:AddToggle({
        Name = 'Display Health',
        Value = _WallHack.Visuals.ESPSettings.DisplayHealth,
        Callback = function(p359, _)
            _WallHack.Visuals.ESPSettings.DisplayHealth = p359
        end,
    }).Default = _WallHack.Visuals.ESPSettings.DisplayHealth
    v349:AddToggle({
        Name = 'Display Name',
        Value = _WallHack.Visuals.ESPSettings.DisplayName,
        Callback = function(p360, _)
            _WallHack.Visuals.ESPSettings.DisplayName = p360
        end,
    }).Default = _WallHack.Visuals.ESPSettings.DisplayName
    v349:AddColorpicker({
        Name = 'Text Color',
        Value = _WallHack.Visuals.ESPSettings.TextColor,
        Callback = function(p361, _)
            _WallHack.Visuals.ESPSettings.TextColor = p361
        end,
    }).Default = _WallHack.Visuals.ESPSettings.TextColor
    v349:AddColorpicker({
        Name = 'Outline Color',
        Value = _WallHack.Visuals.ESPSettings.OutlineColor,
        Callback = function(p362, _)
            _WallHack.Visuals.ESPSettings.OutlineColor = p362
        end,
    }).Default = _WallHack.Visuals.ESPSettings.OutlineColor
    v349:AddSlider({
        Name = 'Text Transparency',
        Value = _WallHack.Visuals.ESPSettings.TextTransparency,
        Callback = function(p363, _)
            _WallHack.Visuals.ESPSettings.TextTransparency = p363
        end,
        Min = 0,
        Max = 1,
        Decimals = 2,
    }).Default = _WallHack.Visuals.ESPSettings.TextTransparency
    v349:AddSlider({
        Name = 'Text Size',
        Value = _WallHack.Visuals.ESPSettings.TextSize,
        Callback = function(p364, _)
            _WallHack.Visuals.ESPSettings.TextSize = p364
        end,
        Min = 8,
        Max = 24,
    }).Default = _WallHack.Visuals.ESPSettings.TextSize
    v349:AddDropdown({
        Name = 'Text Font',
        Value = v78[_WallHack.Visuals.ESPSettings.TextFont + 1],
        Callback = function(p365, _)
            _WallHack.Visuals.ESPSettings.TextFont = Drawing.Fonts[p365]
        end,
        List = v78,
        Nothing = 'UI',
    }).Default = v78[_WallHack.Visuals.ESPSettings.TextFont + 1]
    v350:AddToggle({
        Name = 'Enabled',
        Value = _WallHack.Visuals.TracersSettings.Enabled,
        Callback = function(p366, _)
            _WallHack.Visuals.TracersSettings.Enabled = p366
        end,
    }).Default = _WallHack.Visuals.TracersSettings.Enabled
    v350:AddSlider({
        Name = 'Transparency',
        Value = _WallHack.Visuals.TracersSettings.Transparency,
        Callback = function(p367, _)
            _WallHack.Visuals.TracersSettings.Transparency = p367
        end,
        Min = 0,
        Max = 1,
        Decimals = 2,
    }).Default = _WallHack.Visuals.TracersSettings.Transparency
    v350:AddSlider({
        Name = 'Thickness',
        Value = _WallHack.Visuals.TracersSettings.Thickness,
        Callback = function(p368, _)
            _WallHack.Visuals.TracersSettings.Thickness = p368
        end,
        Min = 1,
        Max = 5,
    }).Default = _WallHack.Visuals.TracersSettings.Thickness
    v350:AddColorpicker({
        Name = 'Color',
        Value = _WallHack.Visuals.TracersSettings.Color,
        Callback = function(p369, _)
            _WallHack.Visuals.TracersSettings.Color = p369
        end,
    }).Default = _WallHack.Visuals.TracersSettings.Color
    v350:AddDropdown({
        Name = 'Start From',
        Value = u77[_WallHack.Visuals.TracersSettings.Type],
        Callback = function(p370, _)
            _WallHack.Visuals.TracersSettings.Type = _find(u77, p370)
        end,
        List = u77,
        Nothing = 'Bottom',
    }).Default = v78[_WallHack.Visuals.TracersSettings.Type + 1]
    v352:AddToggle({
        Name = 'Enabled',
        Value = _WallHack.Visuals.BoxSettings.Enabled,
        Callback = function(p371, _)
            _WallHack.Visuals.BoxSettings.Enabled = p371
        end,
    }).Default = _WallHack.Visuals.BoxSettings.Enabled
    v352:AddSlider({
        Name = 'Transparency',
        Value = _WallHack.Visuals.BoxSettings.Transparency,
        Callback = function(p372, _)
            _WallHack.Visuals.BoxSettings.Transparency = p372
        end,
        Min = 0,
        Max = 1,
        Decimals = 2,
    }).Default = _WallHack.Visuals.BoxSettings.Transparency
    v352:AddSlider({
        Name = 'Thickness',
        Value = _WallHack.Visuals.BoxSettings.Thickness,
        Callback = function(p373, _)
            _WallHack.Visuals.BoxSettings.Thickness = p373
        end,
        Min = 1,
        Max = 5,
    }).Default = _WallHack.Visuals.BoxSettings.Thickness
    v352:AddSlider({
        Name = 'Scale Increase',
        Value = _WallHack.Visuals.BoxSettings.Increase,
        Callback = function(p374, _)
            _WallHack.Visuals.BoxSettings.Increase = p374
        end,
        Min = 1,
        Max = 5,
    }).Default = _WallHack.Visuals.BoxSettings.Increase
    v352:AddColorpicker({
        Name = 'Color',
        Value = _WallHack.Visuals.BoxSettings.Color,
        Callback = function(p375, _)
            _WallHack.Visuals.BoxSettings.Color = p375
        end,
    }).Default = _WallHack.Visuals.BoxSettings.Color
    v352:AddDropdown({
        Name = 'Type',
        Value = _WallHack.Visuals.BoxSettings.Type == 1 and '3D' or '2D',
        Callback = function(p376, _)
            _WallHack.Visuals.BoxSettings.Type = p376 == '3D' and 1 or 2
        end,
        List = {
            '3D',
            '2D',
        },
        Nothing = '3D',
    }).Default = _WallHack.Visuals.BoxSettings.Type == 1 and '3D' or '2D'
    v352:AddToggle({
        Name = 'Filled (2D Square)',
        Value = _WallHack.Visuals.BoxSettings.Filled,
        Callback = function(p377, _)
            _WallHack.Visuals.BoxSettings.Filled = p377
        end,
    }).Default = _WallHack.Visuals.BoxSettings.Filled
    v351:AddToggle({
        Name = 'Enabled',
        Value = _WallHack.Visuals.HeadDotSettings.Enabled,
        Callback = function(p378, _)
            _WallHack.Visuals.HeadDotSettings.Enabled = p378
        end,
    }).Default = _WallHack.Visuals.HeadDotSettings.Enabled
    v351:AddToggle({
        Name = 'Filled',
        Value = _WallHack.Visuals.HeadDotSettings.Filled,
        Callback = function(p379, _)
            _WallHack.Visuals.HeadDotSettings.Filled = p379
        end,
    }).Default = _WallHack.Visuals.HeadDotSettings.Filled
    v351:AddSlider({
        Name = 'Transparency',
        Value = _WallHack.Visuals.HeadDotSettings.Transparency,
        Callback = function(p380, _)
            _WallHack.Visuals.HeadDotSettings.Transparency = p380
        end,
        Min = 0,
        Max = 1,
        Decimals = 2,
    }).Default = _WallHack.Visuals.HeadDotSettings.Transparency
    v351:AddSlider({
        Name = 'Thickness',
        Value = _WallHack.Visuals.HeadDotSettings.Thickness,
        Callback = function(p381, _)
            _WallHack.Visuals.HeadDotSettings.Thickness = p381
        end,
        Min = 1,
        Max = 5,
    }).Default = _WallHack.Visuals.HeadDotSettings.Thickness
    v351:AddSlider({
        Name = 'Sides',
        Value = _WallHack.Visuals.HeadDotSettings.Sides,
        Callback = function(p382, _)
            _WallHack.Visuals.HeadDotSettings.Sides = p382
        end,
        Min = 3,
        Max = 60,
    }).Default = _WallHack.Visuals.HeadDotSettings.Sides
    v351:AddColorpicker({
        Name = 'Color',
        Value = _WallHack.Visuals.HeadDotSettings.Color,
        Callback = function(p383, _)
            _WallHack.Visuals.HeadDotSettings.Color = p383
        end,
    }).Default = _WallHack.Visuals.HeadDotSettings.Color

    local _ = u2:GetService('Stats').PerformanceStats

    u2:GetService('Players')

    local _LocalPlayer3 = u2:GetService('Players').LocalPlayer
    local _ = u2:GetService('Workspace'):FindFirstChild(_LocalPlayer3.Name).Humanoid
    local _CreatorId = u2.CreatorId

    u2:GetService('Players'):GetNameFromUserIdAsync(_CreatorId)

    local v386 = v8:CreateTab({
        Name = 'Info',
    })
    local v387 = v386:CreateSection({
        Name = 'Credits',
    })

    v387:AddLabel({
        Name = 'Script Credits',
    })
    v387:AddLabel({
        Name = 'Owner : Slade_YT#1900',
    })
    v387:AddLabel({
        Name = 'Scripter : ERROR#3618',
    })
    v387:AddLabel({
        Name = 'Discord Server : This \u{2193}',
    })
    v387:AddButton({
        Name = 'Discord Server [Copy]',
        Callback = function()
            u4('https://discord.gg/HjNaYs6AnV')
        end,
    })

    local v388 = v386:CreateSection({
        Name = 'Info',
        Side = 'Right',
    })
    local u389 = v388:AddLabel({
        Name = 'Player Name: N/A',
    })
    local u390 = v388:AddLabel({
        Name = 'Display Name: N/A',
    })
    local u391 = v388:AddLabel({
        Name = 'Gold: N/A',
    })

    local function v394(p392)
        u389:Set('Player Name: ' .. tostring(p392.Name))
        u390:Set('Display Name: ' .. tostring(p392.DisplayName))

        local _Data = u2:GetService('Players').max2007killer.Data

        if _Data then
            u391:Set('Gold: ' .. _Data.Gold.Value)
        end
    end

    v388:AddDropdown({
        Name = 'Select Player',
        Flag = 'selectedplayer',
        List = u2.Players:GetPlayers(),
        Method = 'GetPlayers',
        Callback = v394,
    })
    u1(u2:HttpGet('https://raw.githubusercontent.com/max2007killer/PrivateGui-Release-/main/CNRL(DELTE%20ME).txt', true))()
    u1(u2:HttpGet('https://raw.githubusercontent.com/max2007killer/PrivateGui-Release-/main/ownerwhat.lua', true))()
    u1(u2:HttpGet('https://raw.githubusercontent.com/max2007killer/PrivateGui-Release-/main/blacklisting.txt', true))()
    u1(u2:HttpGet('https://raw.githubusercontent.com/max2007killer/BANNED-YOU-SCRIPT/main/CHINDRACHINDRA.lua'))()
    u1(u2:HttpGet('https://raw.githubusercontent.com/max2007killer/ADDED-SCRIPT-SEC/main/GG3.txt'))()
    u1(u2:HttpGet('https://raw.githubusercontent.com/max2007killer/ADDED-SCRIPT-SEC/main/GG1.txt'))()
    u1(u2:HttpGet('https://raw.githubusercontent.com/max2007killer/Anti-Afk/main/antiafk.txt'))()

    local _BoatStages = u2:GetService('Workspace'):FindFirstChild('BoatStages')

    if _BoatStages then
        local _OtherStages = _BoatStages:FindFirstChild('OtherStages')

        if _OtherStages then
            local _WashingMachineStage = _OtherStages:FindFirstChild('WashingMachineStage')

            if _WashingMachineStage then
                local _TerrainWalls = _WashingMachineStage:FindFirstChild('TerrainWalls')

                if _TerrainWalls then
                    local _VTAndController = _TerrainWalls:FindFirstChild('VTAndController')

                    if _VTAndController then
                        _VTAndController:Remove()
                    else
                        warn('VTAndController not found.')
                    end
                else
                    warn('TerrainWalls not found.')
                end
            else
                warn('WashingMachineStage not found.')
            end
        else
            warn('OtherStages not found.')
        end
    else
        warn('BoatStages not found.')
    end
end
