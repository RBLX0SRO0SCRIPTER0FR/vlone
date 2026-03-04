
local u1 = loadstring(game:HttpGet('https://cdn.keyguardian.org/library/v1.0.0.lua'))()
local u2 = 'c54a0abe68a54a168bb38a287893946c'
local v3 = {
    publicToken = 'c9bde1381f654ce4bd79eced5aafd321',
    privateToken = 'f175ef057e784e9d993eb72e5a9164de',
    trueData = u2,
    falseData = 'd805ab11834b4a1a96b69f5669f8db8a',
}

u1.Set(v3)

local v4 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local u5 = ''
local u6 = 'Nx_Hub_Key.txt'
local u7 = v4:CreateWindow({
    Title = 'Key System',
    SubTitle = 'Nx_Hub',
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 340),
    Acrylic = false,
    Theme = 'Dark',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local v8 = {}
local v9 = u7

v8.KeySys = u7.AddTab(v9, {
    Title = 'Key System',
    Icon = 'key',
})

local _Input = v8.KeySys:AddInput('Input', {
    Title = 'Enter Key',
    Description = 'Enter Key Here',
    Default = '',
    Placeholder = 'Enter key\u{2026}',
    Numeric = false,
    Finished = false,
    Callback = function(p10)
        u5 = p10
    end,
})

local function u167(p12)
    if u1.validateDefaultKey(p12) ~= u2 then
        print('\u{274c} Key is invalid')
    else
        writefile(u6, p12)
        print('\u{2705} Key is valid')
        u7:Destroy()

        local v13 = 'https://raw.githubusercontent.com/violin-suzutsuki/LinoriaLib/main/'

        if not ({
            [17850641257] = true,
            [17850769550] = true,
        })[game.PlaceId] then
            return warn('Execute in Anime Saga')
        end

        local u14 = loadstring(game:HttpGet(v13 .. 'Library.lua'))()
        local v15 = loadstring(game:HttpGet(v13 .. 'addons/ThemeManager.lua'))()
        local v16 = loadstring(game:HttpGet(v13 .. 'addons/SaveManager.lua'))()
        local v17 = u14:CreateWindow({
            Title = 'Nx_Hub | by NeXo',
            Center = true,
            AutoShow = true,
            TabPadding = 8,
            MenuFadeTime = 0.2,
        })
        local v18 = {
            Main = v17:AddTab('Main'),
            Lobby = v17:AddTab('Lobby'),
            ['UI Settings'] = v17:AddTab('UI Settings'),
        }

        game:GetService('TweenService')

        local _Players = game:GetService('Players')

        game:GetService('Workspace')

        local _ = _Players.LocalPlayer

        getgenv().FakeGroundEnabled = true

        task.spawn(function()
            game:GetService('RunService')

            local _Debris = game:GetService('Debris')
            local _LocalPlayer = game.Players.LocalPlayer

            while getgenv().FakeGroundEnabled do
                local _Character = _LocalPlayer.Character

                if _Character then
                    _Character = _Character:FindFirstChild('HumanoidRootPart')
                end
                if _Character then
                    local _Part = Instance.new('Part')

                    _Part.Size = Vector3.new(20, 3, 20)
                    _Part.Anchored = true
                    _Part.CanCollide = false
                    _Part.Transparency = 1
                    _Part.Name = 'FakeFloor'
                    _Part.Position = _Character.Position - Vector3.new(0, 4, 0)
                    _Part.Parent = workspace

                    _Debris:AddItem(_Part, 0.15)
                end

                task.wait(0.1)
            end
        end)

        local _AutoFarm = v18.Main:AddLeftGroupbox('AutoFarm')

        getgenv().AutoStartRemote = false

        _AutoFarm:AddToggle('AutoStartRemoteToggle', {
            Text = 'Auto Start',
            Default = false,
            Callback = function(p25)
                getgenv().AutoStartRemote = p25

                if p25 then
                    task.spawn(function()
                        while getgenv().AutoStartRemote do
                            local _RemoteEvent = game:GetService('Players').LocalPlayer.PlayerGui.RoomUi.Ready.Frame.StartButton.Butom.LocalScript:FindFirstChild('RemoteEvent')

                            if _RemoteEvent and _RemoteEvent:IsA('RemoteEvent') then
                                _RemoteEvent:FireServer()
                            else
                                warn('RemoteEvent introuvable ou invalide.')
                            end

                            task.wait(0.75)
                        end
                    end)
                end
            end,
        })

        getgenv().AutoRPlay = false

        _AutoFarm:AddToggle('AutoRPlayToggle', {
            Text = 'Auto Replay',
            Default = false,
            Callback = function(p27)
                getgenv().AutoRPlay = p27

                if p27 then
                    task.spawn(function()
                        while getgenv().AutoRPlay do
                            local _PlayerGui = game:GetService('Players').LocalPlayer.PlayerGui
                            local _Win = _PlayerGui:FindFirstChild('Win')

                            if _Win then
                                _Win = _PlayerGui.Win.Frame.progmain.buttons:FindFirstChild('replay')
                            end
                            if _Win and _Win.Visible then
                                game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('WinEvent'):WaitForChild('Buttom'):FireServer(unpack({
                                    'RPlay',
                                }))
                            end

                            task.wait(0.75)
                        end
                    end)
                end
            end,
        })

        getgenv().AutoReplayLost = false

        _AutoFarm:AddToggle('AutoReplayLostToggle', {
            Text = 'Auto Replay (Lost)',
            Default = false,
            Callback = function(p30)
                getgenv().AutoReplayLost = p30

                if p30 then
                    task.spawn(function()
                        while getgenv().AutoReplayLost do
                            local _PlayerGui2 = game:GetService('Players').LocalPlayer.PlayerGui
                            local _Lost = _PlayerGui2:FindFirstChild('Lost')

                            if _Lost then
                                _Lost = _PlayerGui2.Lost.Frame.progmain.buttons:FindFirstChild('replay')
                            end
                            if _Lost and _Lost.Visible then
                                game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('WinEvent'):WaitForChild('Buttom'):FireServer(unpack({
                                    'RPlay',
                                }))
                            end

                            task.wait(0.75)
                        end
                    end)
                end
            end,
        })

        getgenv().AutoNextLv = false

        _AutoFarm:AddToggle('AutoNextLvToggle', {
            Text = 'Auto Next Level',
            Default = false,
            Callback = function(p33)
                getgenv().AutoNextLv = p33

                if p33 then
                    task.spawn(function()
                        while getgenv().AutoNextLv do
                            local _PlayerGui3 = game:GetService('Players').LocalPlayer.PlayerGui
                            local _Win2 = _PlayerGui3:FindFirstChild('Win')

                            if _Win2 then
                                _Win2 = _PlayerGui3.Win.Frame.progmain.buttons:FindFirstChild('next')
                            end
                            if _Win2 and _Win2.Visible then
                                game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('WinEvent'):WaitForChild('Buttom'):FireServer(unpack({
                                    'NextLv',
                                }))
                            end

                            task.wait(0.75)
                        end
                    end)
                end
            end,
        })

        local _AutoFarm2 = v18.Main:AddLeftGroupbox('AutoFarm')

        _AutoFarm2:AddToggle('AutoAttackToggle', {
            Text = 'Auto Attack',
            Default = false,
            Callback = function(p37)
                getgenv().AutoFarmClicking = p37

                if p37 then
                    task.spawn(function()
                        local _VirtualInputManager = game:GetService('VirtualInputManager')

                        game:GetService('UserInputService'):GetMouseLocation()

                        while getgenv().AutoFarmClicking do
                            local v39 = workspace.CurrentCamera.ViewportSize.X - 5
                            local v40 = 5

                            _VirtualInputManager:SendMouseButtonEvent(v39, v40, 0, true, game, 0)
                            _VirtualInputManager:SendMouseButtonEvent(v39, v40, 0, false, game, 0)
                            task.wait(0.15)
                        end
                    end)
                end
            end,
        })

        getgenv().AutoFarm = true
        getgenv().BehindDistance = 7
        getgenv().HeightOffset = 0

        local _RunService = game:GetService('RunService')
        local _Players2 = game:GetService('Players')
        local _Workspace = game:GetService('Workspace')
        local _LocalPlayer2 = _Players2.LocalPlayer
        local u45 = nil

        local function u56()
            local _Character2 = _LocalPlayer2.Character

            if _Character2 then
                _Character2 = _Character2:FindFirstChild('HumanoidRootPart')
            end
            if not _Character2 then
                return nil
            end

            local _Enemy = _Workspace:FindFirstChild('Enemy')

            if _Enemy then
                _Enemy = _Workspace.Enemy:FindFirstChild('Mob')
            end
            if not _Enemy then
                return nil
            end

            local v48, v49, v50 = ipairs(_Enemy:GetChildren())
            local v51 = nil
            local v52 = nil

            while true do
                local v53

                v50, v53 = v48(v49, v50)

                if v50 == nil then
                    break
                end
                if v53:IsA('Model') then
                    local v54 = v53:GetPivot()

                    if v54 then
                        local _Magnitude = (v54.Position - _Character2.Position).Magnitude

                        if not v51 or _Magnitude < v51 then
                            v52 = v53
                            v51 = _Magnitude
                        end
                    end
                end
            end

            return v52
        end
        local function u62()
            if not u45 then
                u45 = _RunService.RenderStepped:Connect(function()
                    if getgenv().AutoFarm then
                        local _Character3 = _LocalPlayer2.Character

                        if _Character3 then
                            _Character3 = _Character3:FindFirstChild('HumanoidRootPart')
                        end
                        if _Character3 then
                            local v58 = u56()

                            if v58 then
                                local v59 = v58:GetPivot()

                                if v59 then
                                    local v60 = v59.Position - v59.LookVector * getgenv().BehindDistance
                                    local v61 = Vector3.new(v60.X, v59.Position.Y + getgenv().HeightOffset, v60.Z)

                                    _Character3.CFrame = CFrame.new(v61, v59.Position)
                                end
                            else
                                return
                            end
                        else
                            return
                        end
                    else
                        if u45 then
                            u45:Disconnect()

                            u45 = nil
                        end

                        return
                    end
                end)
            end
        end

        _AutoFarm2:AddToggle('AutoFarmToggle', {
            Text = 'Auto Farm',
            Default = true,
            Callback = function(p63)
                getgenv().AutoFarm = p63

                if p63 then
                    u62()
                elseif u45 then
                    u45:Disconnect()

                    u45 = nil
                end
            end,
        })
        _AutoFarm2:AddSlider('BehindDistanceSlider', {
            Text = 'Behind Distance',
            Min = 1,
            Max = 20,
            Default = 7,
            Rounding = 1,
            Suffix = ' studs',
            Callback = function(p64)
                getgenv().BehindDistance = p64
            end,
        })
        _AutoFarm2:AddSlider('HeightOffsetSlider', {
            Text = 'Y Offset',
            Min = -10,
            Max = 20,
            Default = 0,
            Rounding = 1,
            Suffix = ' studs',
            Callback = function(p65)
                getgenv().HeightOffset = p65
            end,
        })

        if getgenv().AutoFarm then
            u62()
        end

        local _Players3 = game:GetService('Players')
        local _ReplicatedStorage = game:GetService('ReplicatedStorage')

        getgenv().ChangeCharLoop = false
        getgenv().ChangeCharDelay = 5

        _AutoFarm2:AddToggle('ChangeCharToggle', {
            Text = 'Auto Switch Character',
            Default = false,
            Callback = function(p68)
                getgenv().ChangeCharLoop = p68

                if p68 then
                    task.spawn(function()
                        while getgenv().ChangeCharLoop do
                            local v69 = {
                                _Players3.LocalPlayer,
                            }

                            _ReplicatedStorage:WaitForChild('Events'):WaitForChild('ChangeChar'):FireServer(unpack(v69))
                            task.wait(getgenv().ChangeCharDelay)
                        end
                    end)
                end
            end,
        })
        _AutoFarm2:AddSlider('ChangeCharDelaySlider', {
            Text = 'Delay (seconds)',
            Min = 1,
            Max = 150,
            Default = 5,
            Rounding = 0,
            Suffix = 's',
            Callback = function(p70)
                getgenv().ChangeCharDelay = p70
            end,
        })

        local _VirtualInputManager2 = game:GetService('VirtualInputManager')
        local _AutoSkills = v18.Main:AddRightGroupbox('Auto Skills')
        local v73 = _AutoSkills
        local v79 = {
            Text = 'Auto All Skills (Z/X/C/V)',
            Default = false,
            Callback = function(p74)
                getgenv().AutoAllSkills = p74

                if p74 then
                    task.spawn(function()
                        while getgenv().AutoAllSkills do
                            local v75, v76, v77 = ipairs({
                                'Z',
                                'X',
                                'C',
                                'V',
                            })

                            while true do
                                local v78

                                v77, v78 = v75(v76, v77)

                                if v77 == nil then
                                    break
                                end

                                _VirtualInputManager2:SendKeyEvent(true, Enum.KeyCode[v78], false, game)
                                _VirtualInputManager2:SendKeyEvent(false, Enum.KeyCode[v78], false, game)
                                task.wait(0.075)
                            end
                        end
                    end)
                end
            end,
        }

        _AutoSkills.AddToggle(v73, 'AutoAllSkills', v79)

        local function v82(p80)
            _AutoSkills:AddToggle('AutoSkill' .. p80, {
                Text = 'Auto Skill ' .. p80,
                Default = false,
                Callback = function(p81)
                    getgenv()['AutoSkill' .. p80] = p81

                    if p81 then
                        task.spawn(function()
                            while getgenv()['AutoSkill' .. p80] do
                                _VirtualInputManager2:SendKeyEvent(true, Enum.KeyCode[p80], false, game)
                                _VirtualInputManager2:SendKeyEvent(false, Enum.KeyCode[p80], false, game)
                                task.wait(0.1)
                            end
                        end)
                    end
                end,
            })
        end

        local v83, v84, v85 = ipairs({
            'Z',
            'X',
            'C',
            'V',
        })

        while true do
            local v86

            v85, v86 = v83(v84, v85)

            if v85 == nil then
                break
            end

            v82(v86)
        end

        local _HoldSkills = v18.Main:AddRightGroupbox('Hold Skills')
        local _VirtualInputManager3 = game:GetService('VirtualInputManager')

        local function v91(p89)
            _HoldSkills:AddToggle('HoldSkill' .. p89, {
                Text = 'Hold ' .. p89,
                Default = false,
                Callback = function(p90)
                    getgenv()['HoldSkill' .. p89] = p90

                    if p90 then
                        task.spawn(function()
                            while getgenv()['HoldSkill' .. p89] do
                                _VirtualInputManager3:SendKeyEvent(true, Enum.KeyCode[p89], false, game)
                                task.wait(getgenv().HoldDuration)
                                _VirtualInputManager3:SendKeyEvent(false, Enum.KeyCode[p89], false, game)
                                task.wait(0.5)
                            end
                        end)
                    end
                end,
            })
        end

        local v92 = _HoldSkills

        _HoldSkills.AddSlider(v92, 'HoldDuration', {
            Text = 'Hold Duration',
            Default = 3,
            Min = 0.5,
            Max = 15,
            Rounding = 1,
            Suffix = 's',
            Callback = function(p93)
                getgenv().HoldDuration = p93
            end,
        })

        getgenv().HoldDuration = getgenv().HoldDuration or 3

        local v94, v95, v96 = ipairs({
            'Z',
            'X',
            'C',
            'V',
        })

        while true do
            local v97

            v96, v97 = v94(v95, v96)

            if v96 == nil then
                break
            end

            v91(v97)
        end

        local _Misc = v18.Main:AddRightGroupbox('Misc')

        getgenv().AutoCollectPotions = false

        _Misc:AddToggle('AutoCollectToggle', {
            Text = 'Auto Collect',
            Default = false,
            Callback = function(p99)
                getgenv().AutoCollectPotions = p99

                if p99 then
                    task.spawn(function()
                        while getgenv().AutoCollectPotions do
                            local _Potion = workspace:FindFirstChild('Potion')

                            if _Potion then
                                local v101, v102, v103 = ipairs(_Potion:GetDescendants())

                                while true do
                                    local v104

                                    v103, v104 = v101(v102, v103)

                                    if v103 == nil then
                                        break
                                    end
                                    if v104:IsA('ProximityPrompt') then
                                        fireproximityprompt(v104)
                                    end
                                end
                            end

                            task.wait(0.5)
                        end
                    end)
                end
            end,
        })
        _Misc:AddButton('Force Next Level', function()
            local u105 = {
                'NextLv',
            }
            local _Buttom = game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('WinEvent'):WaitForChild('Buttom')
            local v107, v108 = pcall(function()
                _Buttom:FireServer(unpack(u105))
            end)

            if not v107 then
                warn('Erreur lors de l\u{2019}envoi de Force Next Level :', v108)
            end
        end)
        _Misc:AddToggle('LockManaToggle', {
            Text = 'Inf Mana',
            Default = false,
            Callback = function(p109)
                getgenv().ManaLocked = p109

                if p109 then
                    task.spawn(function()
                        local _Name = game.Players.LocalPlayer.Name
                        local v111 = workspace:WaitForChild('PlayerFodel'):WaitForChild(_Name)
                        local _Mana = v111:WaitForChild('Mana')
                        local _MaxMana = v111:WaitForChild('MaxMana')

                        local function v116(p114)
                            p114.Value = 999999

                            p114.Changed:Connect(function(p115)
                                if getgenv().ManaLocked and p115 ~= 999999 then
                                    p114.Value = 999999
                                end
                            end)
                        end

                        v116(_Mana)
                        v116(_MaxMana)
                    end)
                end
            end,
        })

        local _Player = v18.Main:AddRightGroupbox('Player')

        getgenv().WalkSpeed = 16
        getgenv().JumpPower = 50

        task.spawn(function()
            while true do
                local _Character4 = game.Players.LocalPlayer.Character

                if _Character4 then
                    _Character4 = _Character4:FindFirstChildWhichIsA('Humanoid')
                end
                if _Character4 then
                    _Character4.WalkSpeed = getgenv().WalkSpeed
                    _Character4.JumpPower = getgenv().JumpPower
                end

                task.wait(0.1)
            end
        end)
        _Player:AddSlider('WalkSpeedSlider', {
            Text = 'WalkSpeed',
            Min = 1,
            Max = 300,
            Default = 16,
            Rounding = 0,
            Suffix = ' speed',
            Callback = function(p119)
                getgenv().WalkSpeed = p119
            end,
        })
        _Player:AddSlider('JumpPowerSlider', {
            Text = 'JumpPower',
            Min = 1,
            Max = 300,
            Default = 50,
            Rounding = 0,
            Suffix = ' power',
            Callback = function(p120)
                getgenv().JumpPower = p120
            end,
        })

        local _Lobby = v18.Lobby
        local _AutoSummon = _Lobby:AddLeftGroupbox('Auto Summon')

        getgenv().AutoSummon10 = false

        _AutoSummon:AddToggle('AutoSummon10Toggle', {
            Text = 'Auto Summon x10',
            Default = false,
            Callback = function(p123)
                getgenv().AutoSummon10 = p123

                if p123 then
                    task.spawn(function()
                        while getgenv().AutoSummon10 do
                            local u124 = {10}
                            local v125, v126 = pcall(function()
                                game:GetService('ReplicatedStorage'):WaitForChild('Event'):WaitForChild('Summon'):FireServer(unpack(u124))
                            end)

                            if not v125 then
                                warn('Error Summon x10:', v126)
                            end

                            task.wait(0.1)
                        end
                    end)
                end
            end,
        })

        getgenv().AutoSummon1 = false

        _AutoSummon:AddToggle('AutoSummon1Toggle', {
            Text = 'Auto Summon x1',
            Default = false,
            Callback = function(p127)
                getgenv().AutoSummon1 = p127

                if p127 then
                    task.spawn(function()
                        while getgenv().AutoSummon1 do
                            local u128 = {1}
                            local v129, v130 = pcall(function()
                                game:GetService('ReplicatedStorage'):WaitForChild('Event'):WaitForChild('Summon'):FireServer(unpack(u128))
                            end)

                            if not v129 then
                                warn('Error Summon x1:', v130)
                            end

                            task.wait(0.1)
                        end
                    end)
                end
            end,
        })

        getgenv().AutoJoinEnabled = false
        getgenv().SelectedChapter = 1
        getgenv().SelectedAct = 1
        getgenv().SelectedDifficulty = 1
        getgenv().FriendsOnly = false

        local u131 = {
            ['Leaf Village'] = 1,
            ['Marine Island'] = 2,
            ['Red Light District'] = 3,
            ['West City'] = 4,
        }
        local u132 = {
            Normal = 1,
            Hard = 2,
            Nightmare = 3,
        }
        local _AutoJoin = _Lobby:AddRightGroupbox('Auto Join')

        _AutoJoin:AddDropdown('ChapterDropdown', {
            Title = 'Chapter',
            Values = {
                'Leaf Village',
                'Marine Island',
                'Red Light District',
                'West City',
            },
            Default = 1,
            Multi = false,
        }):OnChanged(function(p134)
            getgenv().SelectedChapter = u131[p134]
        end)
        _AutoJoin:AddDropdown('ActDropdown', {
            Title = 'Act',
            Values = {
                '1',
                '2',
                '3',
                '4',
                '5',
            },
            Default = 1,
            Multi = false,
        }):OnChanged(function(p135)
            getgenv().SelectedAct = tonumber(p135)
        end)
        _AutoJoin:AddDropdown('DifficultyDropdown', {
            Title = 'Difficulty',
            Values = {
                'Normal',
                'Hard',
                'Nightmare',
            },
            Default = 1,
            Multi = false,
        }):OnChanged(function(p136)
            getgenv().SelectedDifficulty = u132[p136]
        end)
        _AutoJoin:AddToggle('FriendsOnlyToggle', {
            Text = 'Friends Only',
            Default = false,
        }):OnChanged(function(p137)
            getgenv().FriendsOnly = p137
        end)
        _AutoJoin:AddToggle('AutoJoinToggle', {
            Text = 'Enable Auto Join',
            Default = false,
        }):OnChanged(function(p138)
            getgenv().AutoJoinEnabled = p138

            if p138 then
                task.spawn(function()
                    while getgenv().AutoJoinEnabled do
                        local v139 = {
                            'Create',
                            'Story',
                            getgenv().SelectedChapter or 1,
                            getgenv().SelectedAct or 1,
                            getgenv().SelectedDifficulty or 1,
                            getgenv().FriendsOnly or false,
                        }

                        game:GetService('ReplicatedStorage'):WaitForChild('Event'):WaitForChild('JoinRoom'):FireServer(unpack(v139))
                        task.wait(0.5)
                    end
                end)
            end
        end)
        _AutoJoin:AddToggle('AutoStartToggle', {
            Text = 'Auto Start',
            Default = false,
        }):OnChanged(function(p140)
            getgenv().AutoStartEnabled = p140

            if p140 then
                task.spawn(function()
                    while getgenv().AutoStartEnabled do
                        local v141 = {
                            'TeleGameplay',
                            'Story',
                            getgenv().SelectedChapter or 1,
                            getgenv().SelectedAct or 1,
                            getgenv().SelectedDifficulty or 1,
                            getgenv().FriendsOnly or false,
                        }

                        game:GetService('ReplicatedStorage'):WaitForChild('Event'):WaitForChild('JoinRoom'):FireServer(unpack(v141))
                        task.wait(0.5)
                    end
                end)
            end
        end)

        getgenv().AutoJoinRaidEnabled = false
        getgenv().RaidFriendsOnly = false

        _AutoJoin:AddToggle('AutoJoinRaidToggle', {
            Text = 'Auto Join Raid',
            Default = false,
        }):OnChanged(function(p142)
            getgenv().AutoJoinRaidEnabled = p142

            if p142 then
                task.spawn(function()
                    while getgenv().AutoJoinRaidEnabled do
                        local v143 = {
                            'Create',
                            'Raid',
                            1,
                            1,
                            1,
                            getgenv().RaidFriendsOnly,
                        }

                        game:GetService('ReplicatedStorage'):WaitForChild('Event'):WaitForChild('JoinRoom'):FireServer(unpack(v143))
                        task.wait(0.1)
                    end
                end)
            end
        end)
        _AutoJoin:AddToggle('RaidFriendsOnlyToggle', {
            Text = 'Friends Only',
            Default = false,
        }):OnChanged(function(p144)
            getgenv().RaidFriendsOnly = p144
        end)

        getgenv().AutoStartRaidEnabled = false
        getgenv().StartRaidFriendsOnly = false

        _AutoJoin:AddToggle('AutoStartRaidToggle', {
            Text = 'Auto Start Raid',
            Default = false,
        }):OnChanged(function(p145)
            getgenv().AutoStartRaidEnabled = p145

            if p145 then
                task.spawn(function()
                    while getgenv().AutoStartRaidEnabled do
                        local v146 = {
                            'TeleGameplay',
                            'Raid',
                            1,
                            1,
                            1,
                            getgenv().RaidFriendsOnly,
                        }

                        game:GetService('ReplicatedStorage'):WaitForChild('Event'):WaitForChild('JoinRoom'):FireServer(unpack(v146))
                        task.wait(0.1)
                    end
                end)
            end
        end)

        getgenv().AutoLeave = false

        _AutoJoin:AddToggle('AutoLeave', {
            Text = 'Auto Leave',
            Default = false,
        }):OnChanged(function(p147)
            getgenv().AutoLeave = p147

            if p147 then
                task.spawn(function()
                    local _PlayerGui4 = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')
                    local v151, v152 = pcall(function()
                        local _lobby = _PlayerGui4:WaitForChild('Win'):WaitForChild('Frame'):WaitForChild('progmain'):WaitForChild('buttons'):WaitForChild('lobby')
                        local _RemoteEvent2 = _PlayerGui4:WaitForChild('Window'):WaitForChild('Settings'):WaitForChild('Frame'):WaitForChild('ScrollingFrame'):WaitForChild('ReturnLobby'):WaitForChild('Background'):WaitForChild('Main'):WaitForChild('Button'):WaitForChild('Button'):WaitForChild('LocalScript'):WaitForChild('RemoteEvent')

                        while getgenv().AutoLeave do
                            if _lobby.Visible and _lobby.Active then
                                _RemoteEvent2:FireServer()

                                break
                            end

                            task.wait(0.5)
                        end
                    end)

                    if not v151 then
                        warn('Auto Leave error:', v152)
                    end
                end)
            end
        end)
        game:GetService('TweenService')

        local _Players4 = game:GetService('Players')
        local _Workspace2 = game:GetService('Workspace')
        local _LocalPlayer3 = _Players4.LocalPlayer
        local _Heal = v18.Main:AddLeftGroupbox('Heal')

        getgenv().HealWhenLowHp = false

        _Heal:AddToggle('HealWhenLowHpToggle', {
            Text = 'heal when low hp | NOT FINISHED',
            Default = false,
            Callback = function(p157)
                getgenv().HealWhenLowHp = p157

                if p157 then
                    task.spawn(function()
                        while true do
                            if not getgenv().HealWhenLowHp then
                                return
                            end

                            local _CharValue = _LocalPlayer3:FindFirstChild('CharValue')

                            if _CharValue and _CharValue:FindFirstChild('Slot1') then
                                local _Slot1 = _CharValue.Slot1
                                local _Health = _Slot1:FindFirstChild('Health')
                                local _MaxHealth = _Slot1:FindFirstChild('MaxHealth')

                                if _Health and (_MaxHealth and _Health.Value / _MaxHealth.Value <= 0.2) then
                                    local _Enemy2 = _Workspace2:FindFirstChild('Enemy')

                                    if _Enemy2 then
                                        _Enemy2 = _Workspace2.Enemy:FindFirstChild('Crate')
                                    end
                                    if _Enemy2 then
                                        local v163, v164, v165 = ipairs(_Enemy2:GetChildren())

                                        while true do
                                            local v166

                                            v165, v166 = v163(v164, v165)

                                            if v165 == nil or not getgenv().HealWhenLowHp then
                                                break
                                            end
                                            if v166:IsA('Model') and v166.PrimaryPart then
                                                _LocalPlayer3.Character.HumanoidRootPart.CFrame = v166.PrimaryPart.CFrame + Vector3.new(-5, 0, 0)

                                                while v166.Parent and (v166.PrimaryPart and getgenv().HealWhenLowHp) and (1 > (v166.PrimaryPart:IsA('BasePart') and (v166.PrimaryPart.Transparency or 0) or 0) and _Health.Value / _MaxHealth.Value < 0.7) do
                                                    task.wait(0.5)
                                                end

                                                if _Health.Value / _MaxHealth.Value >= 0.7 then
                                                    break
                                                end
                                            end
                                        end
                                    end
                                end
                            end

                            task.wait(1)
                        end
                    end)
                end
            end,
        })
        v15:SetLibrary(u14)
        v16:SetLibrary(u14)
        v15:SetFolder('Nx_Hub')
        v16:SetFolder('Nx_Hub/configs')
        v16:IgnoreThemeSettings()
        v16:SetIgnoreIndexes({
            'MenuKeybind',
        })
        v16:BuildConfigSection(v18['UI Settings'])
        v15:ApplyToTab(v18['UI Settings'])
        v18['UI Settings']:AddLeftGroupbox('Menu'):AddLabel('Menu Bind'):AddKeyPicker('MenuKeybind', {
            Default = 'End',
            NoUI = true,
            Text = 'Toggle Menu',
        })

        u14.ToggleKeybind = Options.MenuKeybind

        v18['UI Settings']:AddRightGroupbox('Menu'):AddButton('Unload', function()
            u14:Unload()
        end)

        u14.ToggleKeybind = Options.MenuKeybind

        v16:LoadAutoloadConfig()
    end
end

v8.KeySys:AddButton({
    Title = 'Check Key',
    Description = 'Enter Key before pressing this button',
    Callback = function()
        u167(u5)
    end,
})
v8.KeySys:AddButton({
    Title = 'Get Key',
    Description = 'Get Key here',
    Callback = function()
        setclipboard(u1.getLink())
    end,
})

if isfile and isfile(u6) then
    local v168 = readfile(u6)

    if v168 and v168 ~= '' then
        u5 = v168

        _Input:SetValue(v168)
        u167(v168)
    end
end

local v169 = u7

u7.SelectTab(v169, 1)
