
if loadstring(game:HttpGet('https://raw.githubusercontent.com/JustLevel/keyless/main/Keyless.lua'))() then
    local _VirtualUser = game:GetService('VirtualUser')

    game:GetService('Players').LocalPlayer.Idled:connect(function()
        _VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        wait(1)
        _VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    end)

    if not game:IsLoaded() then
        game.Loaded:Wait()
    end

    local _TouchEnabled = game:GetService('UserInputService').TouchEnabled
    local _CoreGui = game:GetService('CoreGui')

    local function u6(p4)
        if p4:FindFirstChildOfClass('UIScale') then
            p4.UIScale.Scale = 0.7
        else
            local _UIScale = Instance.new('UIScale')

            _UIScale.Scale = 0.7
            _UIScale.Parent = p4
        end
    end
    local function v12()
        local v7 = _CoreGui
        local v8, v9, v10 = pairs(v7:GetChildren())

        while true do
            local v11

            v10, v11 = v8(v9, v10)

            if v10 == nil then
                break
            end
            if v11.Name:match('Rayfield') then
                u6(v11)
            end
        end
    end

    _CoreGui.ChildAdded:Connect(function(p13)
        if p13.Name:match('Rayfield') and _TouchEnabled then
            u6(p13)
        end
    end)

    if _TouchEnabled then
        v12()
    end

    local u14 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
    local v15 = u14
    local v16 = u14.CreateWindow(v15, {
        Name = 'Goomba Hub * https://discord.gg/AtXE4Taxgy',
        LoadingTitle = 'Loading',
        LoadingSubtitle = 'Goomba Hub',
        ConfigurationSaving = {
            Enabled = true,
            FolderName = 'GoombaHub',
            FileName = 'Goomba Hub Settings',
        },
        Discord = {
            Enabled = true,
            Invite = 'ePzY3DnXAM',
            RememberJoins = true,
        },
        KeySystem = false,
    })
    local _Main = v16:CreateTab('Main')
    local _Skills = v16:CreateTab('Skills')
    local _Misc = v16:CreateTab('Misc')
    local _Players = game:GetService('Players')
    local _LocalPlayer = _Players.LocalPlayer
    local _TeleportService = game:GetService('TeleportService')
    local u23 = 'https://discord.gg/zby6MC9aUV'
    local u24 = false
    local u25 = false
    local u26 = false
    local u27 = false
    local u28 = false
    local u29 = false
    local u30 = false
    local u31 = false
    local u32 = false
    local u33 = 9704927237

    local function u35()
        local _Character = _LocalPlayer.Character

        if not (_Character and _Character:IsDescendantOf(game)) then
            _Character = _LocalPlayer.CharacterAdded:Wait()
        end

        return _Character:WaitForChild('HumanoidRootPart')
    end
    local function u45()
        local _Alive = workspace:FindFirstChild('Alive')

        if not _Alive then
            return nil
        end

        local _huge = math.huge
        local _Position = u35().Position
        local v39, v40, v41 = ipairs(_Alive:GetChildren())
        local v42 = nil

        while true do
            local v43

            v41, v43 = v39(v40, v41)

            if v41 == nil then
                break
            end
            if v43:IsA('Model') and (v43:FindFirstChild('HumanoidRootPart') and v43 ~= _LocalPlayer.Character) then
                local _Magnitude = (_Position - v43.HumanoidRootPart.Position).Magnitude

                if _Magnitude < _huge then
                    v42 = v43
                    _huge = _Magnitude
                end
            end
        end

        return v42
    end
    local function u52(p46)
        local _Character2 = game.Players.LocalPlayer.Character

        if _Character2 then
            local v48, v49, v50 = pairs(_Character2:GetDescendants())

            while true do
                local v51

                v50, v51 = v48(v49, v50)

                if v50 == nil then
                    break
                end
                if v51:IsA('BasePart') and (v51.CanCollide and v51.Name ~= 'FloatPart') then
                    v51.CanCollide = not p46
                end
            end
        end
    end
    local function u54()
        local _LocalPlayer2 = game:GetService('Players').LocalPlayer

        if _LocalPlayer2 and _LocalPlayer2:FindFirstChild('Data') and (_LocalPlayer2.Data:FindFirstChild('Settings') and _LocalPlayer2.Data.Settings:FindFirstChild('MouseAssist')) then
            _LocalPlayer2.Data.Settings.MouseAssist.Value = false
        end
    end
    local function u61()
        u54()
        task.wait(0.1)

        while u30 do
            u52(true)

            local v55 = u45()

            if v55 and (v55:FindFirstChild('HumanoidRootPart') and not v55:FindFirstChild('AnimLoad')) then
                local v56 = u35()

                if v56 then
                    local _Position2 = v55.HumanoidRootPart.Position
                    local v58 = _Position2 + Vector3.new(0, 8, 0)

                    v56.CFrame = CFrame.new(v58, _Position2)

                    local v59 = {
                        'M1',
                        'D',
                    }
                    local _KeyInputs = game:GetService('ReplicatedStorage'):WaitForChild('RemoteObjects'):WaitForChild('KeyInputs')

                    if _KeyInputs then
                        _KeyInputs:FireServer(unpack(v59))
                    end
                end
            else
                u52(false)
            end

            task.wait()
        end

        u52(false)
    end
    local function u65(p62)
        local v63 = {
            p62,
            'D',
        }
        local _KeyInputs2 = game:GetService('ReplicatedStorage'):WaitForChild('RemoteObjects'):WaitForChild('KeyInputs')

        if _KeyInputs2 then
            _KeyInputs2:FireServer(unpack(v63))
        end
    end
    local function u67()
        while u24 or (u25 or (u26 or (u27 or u28))) do
            if u30 then
                local v66 = u45()

                if v66 and (u35().Position - v66.HumanoidRootPart.Position).Magnitude <= 20 then
                    if u24 then
                        u65('A1')
                    end
                    if u25 then
                        u65('A2')
                    end
                    if u26 then
                        u65('A3')
                    end
                    if u27 then
                        u65('A4')
                    end
                    if u28 then
                        u65('A6')
                    end
                end
            end

            task.wait(1)
        end
    end
    local function u68()
        return game.PlaceId ~= u33
    end

    function autoCollectDrops()
        if u30 then
            return
        else
            u29 = true

            local _Props = workspace.Map:FindFirstChild('Props')
            local _Drops = workspace.Map:FindFirstChild('Drops')

            if _Props and _Drops then
                local v71 = false

                while u29 and not (u30 or v71) do
                    local v72, v73, v74 = pairs(_Props:GetChildren())

                    v71 = true

                    while true do
                        local v75

                        v74, v75 = v72(v73, v74)

                        if v74 == nil then
                            break
                        end
                        if not u30 and u29 then
                            local _Active = v75:FindFirstChild('Active')

                            if _Active and (_Active:IsA('BoolValue') and _Active.Value) then
                                v71 = false

                                local _Main2 = v75:FindFirstChild('Main')

                                if _Main2 and _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                                    _LocalPlayer.Character.HumanoidRootPart.CFrame = _Main2.CFrame

                                    task.wait(0.1)
                                end

                                game:GetService('ReplicatedStorage'):WaitForChild('RemoteObjects'):WaitForChild('KeyInputs'):FireServer(unpack({
                                    'M1',
                                    'D',
                                }))
                                task.wait(0.1)

                                while#_Drops:GetChildren() > 0 do
                                    local v78, v79, v80 = pairs(_Drops:GetChildren())

                                    while true do
                                        local v81

                                        v80, v81 = v78(v79, v80)

                                        if v80 == nil then
                                            break
                                        end

                                        local _Middle = v81:FindFirstChild('Middle')

                                        if _Middle and _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                                            _Middle.CFrame = _LocalPlayer.Character.HumanoidRootPart.CFrame
                                        end
                                    end

                                    task.wait(0.2)
                                end
                            end
                        end
                    end
                end

                u29 = false
            else
                u29 = false
            end
        end
    end

    local u83 = {
        'AS3',
        '15KLIKES',
        '10KLIKES',
        '5KLIKES',
        '2KLIKES',
        'SORRY4DELAY',
        'RELEASE',
        'RELEASE2',
        '1MILVISITS',
        '20KLIKES',
        'ANIMESWITCHER',
        'ANIMESWITCHER2',
        'RELEASE3',
    }

    local function v89()
        local v84, v85, v86 = ipairs(u83)

        while true do
            local v87

            v86, v87 = v84(v85, v86)

            if v86 == nil then
                break
            end

            local v88 = {
                {
                    Type = 'Codes',
                    Code = v87,
                },
            }

            game:GetService('ReplicatedStorage'):WaitForChild('RemoteObjects'):WaitForChild('CTS'):FireServer(unpack(v88))
            task.wait(0.1)
        end
    end
    local function v96()
        local _PlaceId = game.PlaceId
        local _JobId = game.JobId
        local v92 = u14
        local _Notify = v92.Notify
        local v94 = {
            Title = 'Game Rejoin',
            Content = 'Rejoining the game...',
            Duration = 5,
        }
        local v95 = {
            Ignore = {
                Name = 'Okay',
                Callback = function() end,
            },
        }

        v94.Actions = v95

        _Notify(v92, v94)

        if #_Players:GetPlayers() > 1 then
            _TeleportService:TeleportToPlaceInstance(_PlaceId, _JobId, _LocalPlayer)
        else
            _TeleportService:Teleport(_PlaceId, _LocalPlayer)
        end
    end
    local function u100()
        local _ScreenGui = game:GetService('Players').LocalPlayer.PlayerGui:FindFirstChild('ScreenGui')

        if _ScreenGui then
            _ScreenGui = _ScreenGui:FindFirstChild('Rewards')
        end
        if _ScreenGui then
            task.spawn(function()
                while true do
                    while _ScreenGui.Visible do
                        local v98 = {
                            {
                                Type = 'AddToQueue',
                                Queue = 'Restart',
                            },
                        }
                        local _CTS = game:GetService('ReplicatedStorage'):WaitForChild('RemoteObjects'):WaitForChild('CTS')

                        if _CTS then
                            _CTS:FireServer(unpack(v98))
                        end

                        task.wait(3)
                    end

                    task.wait(3)
                end
            end)
        end
    end
    local function u104()
        local _ScreenGui2 = game:GetService('Players').LocalPlayer.PlayerGui:FindFirstChild('ScreenGui')

        if _ScreenGui2 then
            _ScreenGui2 = _ScreenGui2:FindFirstChild('Rewards')
        end
        if _ScreenGui2 then
            task.spawn(function()
                while true do
                    while _ScreenGui2.Visible do
                        local v102 = {
                            {
                                Type = 'AddToQueue',
                                Queue = 'NextLevel',
                            },
                        }
                        local _CTS2 = game:GetService('ReplicatedStorage'):WaitForChild('RemoteObjects'):WaitForChild('CTS')

                        if _CTS2 then
                            _CTS2:FireServer(unpack(v102))
                        end

                        task.wait(3)
                    end

                    task.wait(3)
                end
            end)
        end
    end
    local function u108(p105)
        local v106 = workspace.Docks:FindFirstChild(p105)

        if v106 and _LocalPlayer.Character then
            local _HumanoidRootPart = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart then
                _HumanoidRootPart.CFrame = v106.CFrame

                print('Teleported to:', p105)
            else
                print('HumanoidRootPart not found in character.')
            end
        else
            print('Epic Fail:', p105)
        end
    end

    _Main:CreateDropdown({
        Name = 'Select Map',
        Options = {
            'Cut Island',
            'Bamek',
            'Titan Village',
            'Snow Village',
            'Sorcerer City',
            'Crusade Mode',
        },
        CurrentOption = 'Cut Island',
        MultipleOptions = false,
        Flag = 'mapDropdown',
        Callback = function(p109)
            if type(p109) ~= 'table' then
                print('Expected a table but received:', type(p109))
            elseif type(p109[1]) ~= 'string' then
                print('Unexpected data type for map name:', type(p109[1]))
            else
                u108(p109[1])
            end
        end,
    })

    local u110 = '1'
    local u111 = 'Normal'

    _Main:CreateDropdown({
        Name = 'Select Stage',
        Options = {
            '1',
            '2',
            '3',
            '4',
            '5',
            '99',
        },
        CurrentOption = u110,
        Callback = function(p112)
            u110 = p112
        end,
    })
    _Main:CreateDropdown({
        Name = 'Select Difficulty',
        Options = {
            'Normal',
            'Nightmare',
        },
        CurrentOption = u111,
        Callback = function(p113)
            u111 = p113
        end,
    })
    _Main:CreateButton({
        Name = 'Start',
        Callback = function()
            local v114 = {
                Option = 'Create',
                Type = 'Room',
                Stage = u110,
                Difficulty = u111,
            }
            local _CTS3 = game:GetService('ReplicatedStorage'):WaitForChild('RemoteObjects'):WaitForChild('CTS')

            if _CTS3 then
                _CTS3:FireServer(v114)
                task.wait(1)
                _CTS3:FireServer(unpack({
                    {
                        Option = 'Start',
                        Type = 'Room',
                    },
                }))
            end
        end,
    })
    _Main:CreateToggle({
        Name = 'Auto Farm',
        CurrentValue = false,
        Flag = 'autoFarm',
        Callback = function(p116)
            if not u68() then
                u14:Notify('Notice', 'Auto Farm is disabled in this game.')

                p116 = false
            end

            u30 = p116

            if p116 then
                task.spawn(u61)
            else
                u30 = false
            end
        end,
    })
    _Main:CreateToggle({
        Name = 'Auto Collect Drops',
        CurrentValue = false,
        Flag = 'autoCollect',
        Callback = function(p117)
            if p117 then
                if u30 then
                    u14:Notify('Error', 'AutoFarm is currently active. Cannot start Auto Collect Drops.')

                    return
                end

                task.spawn(autoCollectDrops)

                u29 = true
            else
                u29 = false
            end
        end,
    })
    _Main:CreateToggle({
        Name = 'Auto Replay',
        CurrentValue = false,
        Flag = 'autoReplay',
        Callback = function(p118)
            if p118 and not u32 then
                u31 = true

                u14:Notify({
                    Title = 'Toggle Active',
                    Content = 'Auto Replay Enabled',
                    Duration = 5,
                })
                task.spawn(function()
                    while u31 do
                        u100()
                        task.wait(1)
                    end
                end)
            else
                u31 = false

                u14:Notify({
                    Title = 'Toggle Disabled',
                    Content = 'Auto Replay Disabled',
                    Duration = 5,
                })
            end
        end,
    })
    _Main:CreateToggle({
        Name = 'Auto Next Level',
        CurrentValue = false,
        Flag = 'autoNextLevel',
        Callback = function(p119)
            if p119 and not u31 then
                u32 = true

                u14:Notify({
                    Title = 'Toggle Active',
                    Content = 'Auto Next Level Enabled',
                    Duration = 5,
                })
                task.spawn(function()
                    while u32 do
                        u104()
                        task.wait(1)
                    end
                end)
            else
                u32 = false

                u14:Notify({
                    Title = 'Toggle Disabled',
                    Content = 'Auto Next Level Disabled',
                    Duration = 5,
                })
            end
        end,
    })

    local function v124()
        setclipboard(u23)

        local v120 = u14
        local _Notify2 = v120.Notify
        local v122 = {
            Title = 'Join Our Discord!',
            Content = 'Discord link copied to clipboard. Paste it into your browser to join!',
            Duration = 6.5,
            Image = nil,
        }
        local v123 = {
            Ignore = {
                Name = 'Okay!',
                Callback = function() end,
            },
        }

        v122.Actions = v123

        _Notify2(v120, v122)
    end

    _Main:CreateButton({
        Name = 'Redeem All Codes',
        Callback = v89,
    })
    _Main:CreateButton({
        Name = 'Rollback Enable',
        Callback = function()
            local v125 = {
                {
                    Type = 'RegisterSaveStone',
                    SaveStone = 'Bamek\0\u{fffd}',
                },
            }

            game:GetService('ReplicatedStorage'):WaitForChild('RemoteObjects'):WaitForChild('CTS'):FireServer(unpack(v125))
        end,
    })
    _Main:CreateButton({
        Name = 'Rollback Disabler',
        Callback = function()
            local v126 = {
                {
                    Type = 'SaveStoneSetSpawn',
                    SaveStone = 'Cut Island',
                },
            }

            game:GetService('ReplicatedStorage'):WaitForChild('RemoteObjects'):WaitForChild('CTS'):FireServer(unpack(v126))
        end,
    })
    _Main:CreateButton({
        Name = 'Rejoin Game',
        Callback = v96,
    })
    _Skills:CreateToggle({
        Name = 'Auto Skill 1',
        CurrentValue = false,
        Flag = 'autoSkill1',
        Callback = function(p127)
            u24 = p127

            if p127 and u30 then
                task.spawn(u67)
            end
        end,
    })
    _Skills:CreateToggle({
        Name = 'Auto Skill 2',
        CurrentValue = false,
        Flag = 'autoSkill2',
        Callback = function(p128)
            u25 = p128

            if p128 and u30 then
                task.spawn(u67)
            end
        end,
    })
    _Skills:CreateToggle({
        Name = 'Auto Skill 3',
        CurrentValue = false,
        Flag = 'autoSkill3',
        Callback = function(p129)
            u26 = p129

            if p129 and u30 then
                task.spawn(u67)
            end
        end,
    })
    _Skills:CreateToggle({
        Name = 'Auto Skill 4',
        CurrentValue = false,
        Flag = 'autoSkill4',
        Callback = function(p130)
            u27 = p130

            if p130 and (u30 or otherConditions) then
                task.spawn(u67)
            end
        end,
    })
    _Skills:CreateToggle({
        Name = 'Auto Skill G',
        CurrentValue = false,
        Flag = 'autoSkill6',
        Callback = function(p131)
            u28 = p131

            if p131 and (u30 or otherConditions) then
                task.spawn(u67)
            end
        end,
    })
    _Misc:CreateSlider({
        Name = 'Walkspeed',
        Range = {16, 250},
        Increment = 10,
        Suffix = 'Walkspeed',
        CurrentValue = 16,
        Flag = 'Slider1',
        Callback = function(p132)
            local _Character3 = _LocalPlayer.Character

            if _Character3 then
                _Character3 = _LocalPlayer.Character:FindFirstChildOfClass('Humanoid')
            end
            if _Character3 then
                _Character3.WalkSpeed = p132
            end
        end,
    })
    _Misc:CreateButton({
        Name = 'Join Discord',
        Callback = v124,
    })
else
    game.Players.LocalPlayer:Kick('File not found. JOIN DISCORD')
    setclipboard('https://discord.gg/sq2S7pJNTJ')
end
