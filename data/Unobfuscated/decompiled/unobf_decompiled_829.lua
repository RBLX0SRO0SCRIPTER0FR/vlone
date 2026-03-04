
game:GetService('HttpService')

local v1 = 'Version2'
local u2 = 'https://pastebin.com/raw/0xZ4XPNJ'
local v3, v4 = pcall(function()
    return game:HttpGet(u2)
end)

if v3 then
    if v4:gsub('%s+', '') ~= v1 then
        game.Players.LocalPlayer:Kick('\u{fffd}\u{fffd}\u{c6a9}\u{bd88}\u{ac00} : \u{d604}\u{c7ac} \u{c5c5}\u{b370}\u{c774}\u{d2b8}\u{c911}\u{c785}\u{b2c8}\u{b2e4}.')
    else
        local u5 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
        local v6 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
        local u7 = u5:CreateWindow({
            Title = 'Biom Script Hub V2',
            SubTitle = 'By Biom Script',
            TabWidth = 160,
            Size = UDim2.fromOffset(580, 460),
            Acrylic = true,
            Theme = 'Dark',
            MinimizeKey = Enum.KeyCode.LeftControl,
        })
        local v8 = {
            Main = u7:AddTab({
                Title = 'Main',
                Icon = 'box',
            }),
            Tools = u7:AddTab({
                Title = 'Tools',
                Icon = 'hammer',
            }),
            Teleport = u7:AddTab({
                Title = 'Teleport',
                Icon = 'map-pin',
            }),
            ACS = u7:AddTab({
                Title = 'ACS Engine',
                Icon = 'swords',
            }),
            CE = u7:AddTab({
                Title = 'CE Engine',
                Icon = 'swords',
            }),
            GunKit = u7:AddTab({
                Title = '\u{fffd}\u{fffd}\u{ccb4} \u{cd1d}\u{d0b7}',
                Icon = 'swords',
            }),
            Misc = u7:AddTab({
                Title = 'Misc',
                Icon = 'layers',
            }),
            Settings = u7:AddTab({
                Title = 'Settings',
                Icon = 'settings',
            }),
        }

        u5:Notify({
            Title = 'Biom Script Hub V2',
            Content = '\u{fffd}\u{fffd}\u{adf8} \u{b610}\u{b294} \u{bb38}\u{c758} \u{c0ac}\u{d56d}\u{c740} \u{c544}\u{b798}\u{c758} \u{b514}\u{c2a4}\u{cf54}\u{b4dc}\u{b97c} \u{c774}\u{c6a9}\u{d574}\u{c8fc}\u{c138}\u{c694}.',
            SubContent = 'https://discord.gg/PFsMCPUH5x',
            Duration = 10,
        })
        v6:SetLibrary(u5)
        v6:SetFolder('FluentScriptHub')
        v6:BuildInterfaceSection(v8.Settings)
        v8.Main:AddSlider('Slider', {
            Title = 'Speed',
            Description = '\u{fffd}\u{fffd}\u{b808}\u{c774}\u{c5b4}\u{c758} \u{c18d}\u{b3c4}\u{b97c} \u{c870}\u{c808}\u{d569}\u{b2c8}\u{b2e4}.',
            Default = 16,
            Min = 0,
            Max = 1000,
            Rounding = 1,
            Callback = function(p9)
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p9
            end,
        })
        v8.Main:AddSlider('Slider', {
            Title = 'Jump',
            Description = '\u{fffd}\u{fffd}\u{b808}\u{c774}\u{c5b4}\u{c758} \u{c810}\u{d504} \u{ac15}\u{b3c4}\u{b97c} \u{c870}\u{c808}\u{d569}\u{b2c8}\u{b2e4}.',
            Default = 50,
            Min = 0,
            Max = 1000,
            Rounding = 1,
            Callback = function(p10)
                game.Players.LocalPlayer.Character.Humanoid.JumpPower = p10
            end,
        })

        local _Players = game:GetService('Players')
        local _RunService = game:GetService('RunService')
        local _LocalPlayer = _Players.LocalPlayer

        repeat
            wait()
        until _LocalPlayer and _LocalPlayer.Character and (_LocalPlayer.Character:FindFirstChild('Head') and _LocalPlayer.Character:FindFirstChild('Humanoid'))

        local v14 = _LocalPlayer:GetMouse()

        repeat
            wait()
        until v14

        local _Head = _LocalPlayer.Character.Head
        local u16 = false
        local u17 = {
            f = 0,
            b = 0,
            l = 0,
            r = 0,
        }
        local u18 = {
            f = 0,
            b = 0,
            l = 0,
            r = 0,
        }
        local u19 = 400
        local u20 = 5000
        local u21 = nil
        local u22 = nil
        local u23 = nil

        function StartFly()
            u21 = Instance.new('BodyGyro', _Head)
            u21.P = 90000
            u21.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
            u21.CFrame = _Head.CFrame
            u22 = Instance.new('BodyVelocity', _Head)
            u22.Velocity = Vector3.new(0, 0.1, 0)
            u22.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)
            u23 = _RunService.RenderStepped:Connect(function()
                _LocalPlayer.Character.Humanoid.PlatformStand = true

                if u17.l + u17.r ~= 0 or u17.f + u17.b ~= 0 then
                    u20 = u20 + 0.5 + u20 / u19

                    if u19 < u20 then
                        u20 = u19
                    end
                elseif u20 ~= 0 then
                    u20 = u20 - 1

                    if u20 < 0 then
                        u20 = 0
                    end
                end

                local _CFrame = workspace.CurrentCamera.CFrame

                if Vector3.new(u17.l + u17.r, 0, u17.f + u17.b).Magnitude <= 0 then
                    if u20 == 0 then
                        u22.Velocity = Vector3.new(0, 0.1, 0)
                    else
                        u22.Velocity = (_CFrame.LookVector * u18.f + _CFrame.RightVector * u18.r + _CFrame.LookVector * u18.b + _CFrame.RightVector * u18.l).Unit * u20
                    end
                else
                    u22.Velocity = (_CFrame.LookVector * u17.f + _CFrame.RightVector * u17.r + _CFrame.LookVector * u17.b + _CFrame.RightVector * u17.l).Unit * u20
                    u18 = {
                        f = u17.f,
                        b = u17.b,
                        l = u17.l,
                        r = u17.r,
                    }
                end

                u21.CFrame = _CFrame * CFrame.Angles(-math.rad((u17.f + u17.b) * 50 * u20 / u19), 0, 0)
            end)
        end
        function StopFly()
            if u23 then
                u23:Disconnect()
            end
            if u21 then
                u21:Destroy()
            end
            if u22 then
                u22:Destroy()
            end

            _LocalPlayer.Character.Humanoid.PlatformStand = false
            u17 = {
                f = 0,
                b = 0,
                l = 0,
                r = 0,
            }
            u18 = {
                f = 0,
                b = 0,
                l = 0,
                r = 0,
            }
            u20 = 0
        end

        v8.Main:AddKeybind('FlyKeybind', {
            Title = 'Fly',
            Mode = 'Toggle',
            Default = 'F',
            Description = '\u{fffd}\u{fffd}\u{b808}\u{c774}\u{c5b4}\u{ac00} \u{b0a0}\u{c218}\u{c788}\u{ac8c} \u{bc14}\u{afd4}\u{c90d}\u{b2c8}\u{b2e4}.',
            Callback = function(p25)
                u16 = p25

                if u16 then
                    StartFly()
                else
                    StopFly()
                end
            end,
        })
        v14.KeyDown:Connect(function(p26)
            local v27 = p26:lower()

            if v27 == 'w' then
                u17.f = 1
            end
            if v27 == 's' then
                u17.b = -1
            end
            if v27 == 'a' then
                u17.l = -1
            end
            if v27 == 'd' then
                u17.r = 1
            end
        end)
        v14.KeyUp:Connect(function(p28)
            local v29 = p28:lower()

            if v29 == 'w' then
                u17.f = 0
            end
            if v29 == 's' then
                u17.b = 0
            end
            if v29 == 'a' then
                u17.l = 0
            end
            if v29 == 'd' then
                u17.r = 0
            end
        end)

        local _Players2 = game:GetService('Players')
        local _RunService2 = game:GetService('RunService')
        local _LocalPlayer2 = _Players2.LocalPlayer

        repeat
            wait()
        until _LocalPlayer2 and _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('Humanoid')

        local u33 = _LocalPlayer2:GetMouse()

        repeat
            wait()
        until u33

        local _HumanoidRootPart = _LocalPlayer2.Character:WaitForChild('HumanoidRootPart')
        local u35 = false
        local u36 = {
            f = 0,
            b = 0,
            l = 0,
            r = 0,
        }
        local u37 = {
            f = 0,
            b = 0,
            l = 0,
            r = 0,
        }
        local u38 = 500
        local u39 = 0
        local u40 = nil
        local u41 = nil
        local u42 = nil

        local function u44()
            u40 = Instance.new('BodyGyro', _HumanoidRootPart)
            u40.P = 90000
            u40.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
            u40.CFrame = _HumanoidRootPart.CFrame
            u41 = Instance.new('BodyVelocity', _HumanoidRootPart)
            u41.Velocity = Vector3.new(0, 0.1, 0)
            u41.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)
            u42 = _RunService2.RenderStepped:Connect(function()
                if u35 then
                    _LocalPlayer2.Character.Humanoid.PlatformStand = false

                    if u36.l + u36.r ~= 0 or u36.f + u36.b ~= 0 then
                        u39 = u39 + 125 + u39 / u38

                        if u38 < u39 then
                            u39 = u38
                        end
                    elseif u39 ~= 0 then
                        u39 = u39 - 250

                        if u39 < 0 then
                            u39 = 0
                        end
                    end

                    local _CFrame2 = workspace.CurrentCamera.CFrame

                    if u36.l + u36.r ~= 0 or u36.f + u36.b ~= 0 then
                        u41.Velocity = (_CFrame2.LookVector * (u36.f + u36.b) + (_CFrame2 * CFrame.new(u36.l + u36.r, (u36.f + u36.b) * 0.2, 0).p - _CFrame2.p)) * u39
                        u37 = {
                            f = u36.f,
                            b = u36.b,
                            l = u36.l,
                            r = u36.r,
                        }
                    elseif u39 == 0 then
                        u41.Velocity = Vector3.new(0, 0.1, 0)
                    else
                        u41.Velocity = (_CFrame2.LookVector * (u37.f + u37.b) + (_CFrame2 * CFrame.new(u37.l + u37.r, (u37.f + u37.b) * 0.2, 0).p - _CFrame2.p)) * u39
                    end

                    u40.CFrame = _CFrame2 * CFrame.Angles(-math.rad((u36.f + u36.b) * 50 * u39 / u38), 0, 0)
                end
            end)
        end
        local function u45()
            if u42 then
                u42:Disconnect()
            end
            if u40 then
                u40:Destroy()
            end
            if u41 then
                u41:Destroy()
            end

            _LocalPlayer2.Character.Humanoid.PlatformStand = false
            u36 = {
                f = 0,
                b = 0,
                l = 0,
                r = 0,
            }
            u37 = {
                f = 0,
                b = 0,
                l = 0,
                r = 0,
            }
            u39 = 0
        end

        v8.Main:AddKeybind('VehicleFlyKeybind', {
            Title = 'CFly',
            Mode = 'Toggle',
            Default = 'Z',
            Description = '\u{fffd}\u{fffd}\u{b808}\u{c774}\u{c5b4}\u{ac00} \u{cc28}\u{b97c} \u{d0c0}\u{ace0} \u{b0a0}\u{c218}\u{c788}\u{ac8c} \u{bc14}\u{afd4}\u{c90d}\u{b2c8}\u{b2e4}.',
            Callback = function(p46)
                u35 = p46

                if u35 then
                    u44()
                else
                    u45()
                end
            end,
        })
        u33.KeyDown:Connect(function(p47)
            local v48 = p47:lower()

            if v48 == 'w' then
                u36.f = 1
            end
            if v48 == 's' then
                u36.b = -1
            end
            if v48 == 'a' then
                u36.l = -1
            end
            if v48 == 'd' then
                u36.r = 1
            end
        end)
        u33.KeyUp:Connect(function(p49)
            local v50 = p49:lower()

            if v50 == 'w' then
                u36.f = 0
            end
            if v50 == 's' then
                u36.b = 0
            end
            if v50 == 'a' then
                u36.l = 0
            end
            if v50 == 'd' then
                u36.r = 0
            end
        end)

        local _RunService3 = game:GetService('RunService')
        local _LocalPlayer3 = game:GetService('Players').LocalPlayer
        local u53 = false
        local u54 = nil

        local function u60()
            if u54 then
                u54:Disconnect()
            end

            u53 = true
            u54 = _RunService3.Stepped:Connect(function()
                if u53 then
                    local _Character = _LocalPlayer3.Character

                    if _Character then
                        local v56, v57, v58 = pairs(_Character:GetChildren())

                        while true do
                            local v59

                            v58, v59 = v56(v57, v58)

                            if v58 == nil then
                                break
                            end
                            if v59:IsA('BasePart') then
                                v59.CanCollide = false
                            end
                        end
                    end
                end
            end)
        end
        local function u66()
            if u54 then
                u54:Disconnect()

                u54 = nil
            end

            u53 = false

            local _Character2 = _LocalPlayer3.Character

            if _Character2 then
                local v62, v63, v64 = pairs(_Character2:GetChildren())

                while true do
                    local v65

                    v64, v65 = v62(v63, v64)

                    if v64 == nil then
                        break
                    end
                    if v65:IsA('BasePart') then
                        v65.CanCollide = true
                    end
                end
            end
        end

        local _NoclipToggle = v8.Main:AddToggle('NoclipToggle', {
            Title = 'Noclip',
            Default = false,
            Description = '\u{fffd}\u{fffd}\u{b808}\u{c774}\u{c5b4}\u{ac00} \u{bcbd}\u{c744} \u{b6ab}\u{c744} \u{c218} \u{c788}\u{ac8c} \u{bc14}\u{afd4}\u{c90d}\u{b2c8}\u{b2e4}.',
        })
        local v68 = _NoclipToggle

        _NoclipToggle.OnChanged(v68, function()
            if _NoclipToggle.Value then
                u60()
            else
                u66()
            end
        end)

        local _Players3 = game:GetService('Players')
        local _UserInputService = game:GetService('UserInputService')
        local _LocalPlayer4 = _Players3.LocalPlayer
        local u72 = false
        local u73 = 50
        local u74 = nil

        local function u78()
            if u74 then
                u74:Disconnect()
            end

            u74 = _UserInputService.InputBegan:Connect(function(p75)
                if p75.UserInputType == Enum.UserInputType.Keyboard and p75.KeyCode == Enum.KeyCode.Space then
                    local _Character3 = _LocalPlayer4.Character

                    if _Character3 and (_Character3:FindFirstChild('Humanoid') and _Character3:FindFirstChild('HumanoidRootPart')) then
                        local _Humanoid = _Character3.Humanoid

                        if _Humanoid:GetState() == Enum.HumanoidStateType.Jumping or _Humanoid:GetState() == Enum.HumanoidStateType.Freefall then
                            _Character3.HumanoidRootPart.Velocity = Vector3.new(0, u73, 0)
                        end
                    end
                end
            end)
        end
        local function u79()
            if u74 then
                u74:Disconnect()

                u74 = nil
            end
        end

        local _InfiniteJumpToggle = v8.Main:AddToggle('InfiniteJumpToggle', {
            Title = 'Infinite Jump',
            Default = false,
            Description = '\u{fffd}\u{fffd}\u{b808}\u{c774}\u{c5b4}\u{ac00} \u{bb34}\u{d55c}\u{c73c}\u{b85c} \u{c810}\u{d504}\u{b97c} \u{d560}\u{c218}\u{c788}\u{ac8c} \u{bc14}\u{afd4}\u{c90d}\u{b2c8}\u{b2e4}.',
        })
        local v81 = _InfiniteJumpToggle

        _InfiniteJumpToggle.OnChanged(v81, function()
            u72 = _InfiniteJumpToggle.Value

            if u72 then
                u78()
            else
                u79()
            end
        end)

        local _Players4 = game:GetService('Players')
        local _RunService4 = game:GetService('RunService')
        local _LocalPlayer5 = _Players4.LocalPlayer
        local u85 = _LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()

        u85.Archivable = true

        local u86 = u85:Clone()
        local _Part = Instance.new('Part', workspace)

        _Part.Anchored = true
        _Part.Size = Vector3.new(200, 1, 200)
        _Part.CFrame = CFrame.new(0, -500, 0)
        _Part.CanCollide = true
        u86.Parent = workspace
        u86.HumanoidRootPart.CFrame = _Part.CFrame * CFrame.new(0, 5, 0)

        local v88, v89, v90 = ipairs(u85:GetChildren())
        local v91 = true
        local u92 = false
        local u93 = false

        while true do
            local v94, v95 = v88(v89, v90)

            if v94 == nil then
                break
            end

            v90 = v94

            if v95:IsA('LocalScript') then
                local v96 = v95:Clone()

                v96.Disabled = true
                v96.Parent = u86
            end
        end

        if v91 then
            local v97, v98, v99 = ipairs(u86:GetDescendants())

            while true do
                local v100, v101 = v97(v98, v99)

                if v100 == nil then
                    break
                end

                v99 = v100

                if v101:IsA('BasePart') then
                    v101.Transparency = 0.7
                end
            end
        end

        local _HumanoidRootPart2 = u86.HumanoidRootPart

        _RunService4.RenderStepped:Connect(function()
            if _HumanoidRootPart2 then
                _HumanoidRootPart2.CFrame = _Part.CFrame * CFrame.new(0, 5, 0)
            end
            if u92 and u93 then
                u86.Humanoid:ChangeState(11)
            end
        end)

        local function u116(p103)
            if p103 and not u93 then
                local _CFrame3 = u85.HumanoidRootPart.CFrame

                u85.HumanoidRootPart.CFrame = u86.HumanoidRootPart.CFrame
                u86.HumanoidRootPart.CFrame = _CFrame3

                u85.Humanoid:UnequipTools()

                _LocalPlayer5.Character = u86
                workspace.CurrentCamera.CameraSubject = u86.Humanoid
                _HumanoidRootPart2 = u85.HumanoidRootPart

                local v105 = u86
                local v106, v107, v108 = ipairs(v105:GetChildren())

                while true do
                    local v109

                    v108, v109 = v106(v107, v108)

                    if v108 == nil then
                        break
                    end
                    if v109:IsA('LocalScript') then
                        v109.Disabled = false
                    end
                end

                u93 = true
            elseif not p103 and u93 then
                local _CFrame4 = u86.HumanoidRootPart.CFrame

                u86.HumanoidRootPart.CFrame = u85.HumanoidRootPart.CFrame
                u85.HumanoidRootPart.CFrame = _CFrame4

                u86.Humanoid:UnequipTools()

                _LocalPlayer5.Character = u85
                workspace.CurrentCamera.CameraSubject = u85.Humanoid
                _HumanoidRootPart2 = u86.HumanoidRootPart

                local v111 = u86
                local v112, v113, v114 = ipairs(v111:GetChildren())

                while true do
                    local v115

                    v114, v115 = v112(v113, v114)

                    if v114 == nil then
                        break
                    end
                    if v115:IsA('LocalScript') then
                        v115.Disabled = true
                    end
                end

                u93 = false
            end
        end

        v8.Main:AddToggle('InvisibilityToggle', {
            Title = 'Invisibility',
            Description = '\u{fffd}\u{fffd}\u{b808}\u{c774}\u{c5b4}\u{b97c} \u{d22c}\u{ba85} \u{c0c1}\u{d0dc}\u{b85c} \u{bc14}\u{afd4}\u{c90d}\u{b2c8}\u{b2e4}.',
            Default = false,
            Callback = function(p117)
                u116(p117)
            end,
        })

        local u118 = ''

        v8.Teleport:AddInput('TeleportInput', {
            Title = 'Target Name',
            Description = '\u{fffd}\u{fffd}\u{b808}\u{d3ec}\u{d2b8} \u{d560} \u{d50c}\u{b808}\u{c774}\u{c5b4}\u{c758} \u{c774}\u{b984}\u{c744} \u{c785}\u{b825}\u{d558}\u{c138}\u{c694}.',
            Placeholder = 'Target Name',
            Numeric = false,
            CharacterLimit = 20,
            Callback = function(p119)
                u118 = p119

                print(u118)
            end,
        })
        v8.Teleport:AddButton({
            Title = 'Teleport by Target',
            Description = '\u{fffd}\u{fffd}\u{b984}\u{c744} \u{c801}\u{c740} \u{d50c}\u{b808}\u{c774}\u{c5b4}\u{c5d0}\u{ac8c} \u{d154}\u{b808}\u{d3ec}\u{d2b8}\u{d569}\u{b2c8}\u{b2e4}.',
            Callback = function()
                local v120 = u7
                local _Dialog = v120.Dialog
                local v122 = {
                    Title = u118 .. '\u{fffd}\u{fffd}\u{c5d0}\u{ac8c} \u{d154}\u{b808}\u{d3ec}\u{d2b8} \u{d558}\u{c2dc}\u{aca0}\u{c2b5}\u{b2c8}\u{ae4c}?',
                    Buttons = {
                        {
                            Title = 'Confirm',
                            Callback = function()
                                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace[u118].HumanoidRootPart.CFrame
                            end,
                        },
                        {
                            Title = 'Cancel',
                            Callback = function()
                                u5:Notify({
                                    Title = 'Biom Script Hub V2',
                                    Content = 'Teleport by Target',
                                    SubContent = '\u{fffd}\u{fffd}\u{b808}\u{d3ec}\u{d2b8}\u{ac00} \u{cde8}\u{c18c} \u{b418}\u{c5c8}\u{c2b5}\u{b2c8}\u{b2e4}.',
                                    Duration = 5,
                                })
                            end,
                        },
                    },
                }

                _Dialog(v120, v122)
            end,
        })
        v8.Tools:AddButton({
            Title = 'Btools',
            Description = 'Btool\u{c744} \u{d50c}\u{b808}\u{c774}\u{c5b4}\u{c5d0}\u{ac8c} \u{c9c0}\u{ae09}\u{d569}\u{b2c8}\u{b2e4}.',
            Callback = function()
                u7:Dialog({
                    Title = 'Btool\u{c744} \u{c778}\u{bca4}\u{d1a0}\u{b9ac}\u{c5d0} \u{c9c0}\u{ae09}\u{d558}\u{aca0}\u{c2b5}\u{b2c8}\u{ae4c}?',
                    Buttons = {
                        {
                            Title = 'Confirm',
                            Callback = function()
                                a = Instance.new('HopperBin', game.Players.LocalPlayer.Backpack)
                                a.BinType = 2
                                b = Instance.new('HopperBin', game.Players.LocalPlayer.Backpack)
                                b.BinType = 3
                                c = Instance.new('HopperBin', game.Players.LocalPlayer.Backpack)
                                c.BinType = 4
                            end,
                        },
                        {
                            Title = 'Cancel',
                            Callback = function()
                                u5:Notify({
                                    Title = 'Biom Script Hub V2',
                                    Content = 'Btools',
                                    SubContent = 'Btool \u{c9c0}\u{ae09}\u{c744} \u{cde8}\u{c18c}\u{d558}\u{c168}\u{c2b5}\u{b2c8}\u{b2e4}.',
                                    Duration = 5,
                                })
                            end,
                        },
                    },
                })
            end,
        })
        v8.Tools:AddButton({
            Title = 'TP Tool',
            Description = 'Tp Tool\u{c744} \u{d50c}\u{b808}\u{c774}\u{c5b4}\u{c5d0}\u{ac8c} \u{c9c0}\u{ae09}\u{d569}\u{b2c8}\u{b2e4}.',
            Callback = function()
                u7:Dialog({
                    Title = 'Tp Tool\u{c744} \u{c778}\u{bca4}\u{d1a0}\u{b9ac}\u{c5d0} \u{c9c0}\u{ae09}\u{d558}\u{aca0}\u{c2b5}\u{b2c8}\u{ae4c}?',
                    Buttons = {
                        {
                            Title = 'Confirm',
                            Callback = function()
                                u33 = game.Players.LocalPlayer:GetMouse()
                                tool = Instance.new('Tool')
                                tool.RequiresHandle = false
                                tool.Name = 'TP Tool'

                                tool.Activated:connect(function()
                                    local v123 = u33.Hit + Vector3.new(0, 2.5, 0)
                                    local v124 = CFrame.new(v123.X, v123.Y, v123.Z)

                                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v124
                                end)

                                tool.Parent = game.Players.LocalPlayer.Backpack
                            end,
                        },
                        {
                            Title = 'Cancel',
                            Callback = function()
                                u5:Notify({
                                    Title = 'Biom Script Hub V2',
                                    Content = 'Tp Tool',
                                    SubContent = 'Tp Tool \u{c9c0}\u{ae09}\u{c744} \u{cde8}\u{c18c}\u{d558}\u{c168}\u{c2b5}\u{b2c8}\u{b2e4}.',
                                    Duration = 5,
                                })
                            end,
                        },
                    },
                })
            end,
        })
        v8.Tools:AddButton({
            Title = 'Get all tools',
            Description = '\u{fffd}\u{fffd}\u{b4e0} \u{c544}\u{c774}\u{d15c}\u{c744} \u{d50c}\u{b808}\u{c774}\u{c5b4}\u{c5d0}\u{ac8c} \u{c9c0}\u{ae09}\u{d569}\u{b2c8}\u{b2e4}.',
            Callback = function()
                u7:Dialog({
                    Title = '\u{fffd}\u{fffd}\u{b4e0} \u{c544}\u{c774}\u{d15c}\u{c744} \u{c778}\u{bca4}\u{d1a0}\u{b9ac}\u{c5d0} \u{c9c0}\u{ae09}\u{d558}\u{aca0}\u{c2b5}\u{b2c8}\u{ae4c}?',
                    Buttons = {
                        {
                            Title = 'Confirm',
                            Callback = function()
                                local v125, v126, v127 = pairs(game.Players:GetChildren())

                                while true do
                                    local v128

                                    v127, v128 = v125(v126, v127)

                                    if v127 == nil then
                                        break
                                    end

                                    wait()

                                    local v129, v130, v131 = pairs(v128.Backpack:GetChildren())

                                    while true do
                                        local v132

                                        v131, v132 = v129(v130, v131)

                                        if v131 == nil then
                                            break
                                        end

                                        v132.Parent = game.Players.LocalPlayer.Backpack
                                    end
                                end
                            end,
                        },
                        {
                            Title = 'Cancel',
                            Callback = function()
                                u5:Notify({
                                    Title = 'Biom Script Hub V2',
                                    Content = 'Get all tools',
                                    SubContent = '\u{fffd}\u{fffd}\u{b4e0} \u{c544}\u{c774}\u{d15c} \u{c9c0}\u{ae09}\u{c744} \u{cde8}\u{c18c}\u{d558}\u{c168}\u{c2b5}\u{b2c8}\u{b2e4}.',
                                    Duration = 5,
                                })
                            end,
                        },
                    },
                })
            end,
        })
        v8.Misc:AddButton({
            Title = 'Reset',
            Description = '\u{fffd}\u{fffd}\u{b9ad}\u{d130}\u{b97c} \u{cd08}\u{ae30}\u{d654} \u{c2dc}\u{d0b5}\u{b2c8}\u{b2e4}.',
            Callback = function()
                u7:Dialog({
                    Title = '\u{fffd}\u{fffd}\u{b9ad}\u{d130}\u{b97c} \u{cd08}\u{ae30}\u{d654} \u{c2dc}\u{d0a4}\u{c2dc}\u{aca0}\u{c2b5}\u{b2c8}\u{ae4c}?',
                    Buttons = {
                        {
                            Title = 'Confirm',
                            Callback = function()
                                game.Players.LocalPlayer.Character.Humanoid.Health = 0
                            end,
                        },
                        {
                            Title = 'Cancel',
                            Callback = function()
                                u5:Notify({
                                    Title = 'Biom Script Hub V2',
                                    Content = 'Reset',
                                    SubContent = '\u{fffd}\u{fffd}\u{b9ad}\u{d130} \u{cd08}\u{ae30}\u{d654}\u{b97c} \u{cde8}\u{c18c}\u{d558}\u{c168}\u{c2b5}\u{b2c8}\u{b2e4}.',
                                    Duration = 5,
                                })
                            end,
                        },
                    },
                })
            end,
        })
        v8.Misc:AddButton({
            Title = 'Rejoin',
            Description = '\u{fffd}\u{fffd}\u{bc84} \u{c7ac}\u{c811}\u{c18d}\u{c744} \u{d569}\u{b2c8}\u{b2e4}',
            Callback = function()
                u7:Dialog({
                    Title = '\u{fffd}\u{fffd}\u{bc84}\u{c5d0} \u{c7ac}\u{c811}\u{c18d}\u{c744} \u{d558}\u{c2dc}\u{aca0}\u{c2b5}\u{b2c8}\u{ae4c}?',
                    Buttons = {
                        {
                            Title = 'Confirm',
                            Callback = function()
                                queue_on_teleport("loadstring(game:HttpGet('https://github.com/BIOMSCRIPT/Biom-Script-Hub-V2/raw/refs/heads/main/Script.lua'))()")
                                game:GetService('TeleportService'):Teleport(game.PlaceId)
                            end,
                        },
                        {
                            Title = 'Cancel',
                            Callback = function()
                                u5:Notify({
                                    Title = 'Biom Script Hub V2',
                                    Content = 'Rejoin',
                                    SubContent = '\u{fffd}\u{fffd}\u{bc84}\u{c7ac}\u{c811}\u{c18d}\u{c744} \u{cde8}\u{c18c}\u{d558}\u{c168}\u{c2b5}\u{b2c8}\u{b2e4}.',
                                    Duration = 5,
                                })
                            end,
                        },
                    },
                })
            end,
        })
        v8.ACS:AddButton({
            Title = '\u{fffd}\u{fffd}\u{b9ac}\u{c7ac}\u{b2e8} \u{c62c}\u{d0ac}',
            Description = '\u{fffd}\u{fffd}\u{b4e0} \u{d50c}\u{b808}\u{c774}\u{c5b4}\u{b97c} \u{c8fd}\u{c785}\u{b2c8}\u{b2e4}.',
            Callback = function()
                u7:Dialog({
                    Title = '\u{fffd}\u{fffd}\u{b4e0} \u{d50c}\u{b808}\u{c774}\u{c5b4}\u{b97c} \u{c8fd}\u{c774}\u{c2dc}\u{aca0}\u{c2b5}\u{b2c8}\u{ae4c}?',
                    Buttons = {
                        {
                            Title = 'Confirm',
                            Callback = function()
                                function getAcsGun()
                                    return game:FindFirstChild('ACS_Settings', true).Parent
                                end

                                local v133 = getAcsGun()
                                local v134 = require(v133.ACS_Settings)
                                local v135 = game:GetService('ReplicatedStorage').ACS_Engine.Events.AcessId:InvokeServer(game:GetService('Players').LocalPlayer.UserId)
                                local _UserId = game:GetService('Players').LocalPlayer.UserId
                                local _Players5 = game:GetService('Players')
                                local v138, v139, v140 = ipairs(_Players5:GetPlayers())

                                while true do
                                    local v141

                                    v140, v141 = v138(v139, v140)

                                    if v140 == nil then
                                        break
                                    end

                                    local _Character4 = v141.Character

                                    if _Character4 then
                                        _Character4 = v141.Character:FindFirstChildOfClass('Humanoid')
                                    end
                                    if _Character4 then
                                        game:GetService('ReplicatedStorage').ACS_Engine.Events.Damage:InvokeServer(v133, _Character4, 100, 2, v134, {
                                            SpreadRM = 1,
                                            RecoilPowerStepAmount = 1,
                                            Zoom2Value = 60,
                                            MaxSpread = 1,
                                            MinRecoilPower = 1,
                                            DamageMod = 1,
                                            gunRecoilMod = {
                                                RecoilRight = 1,
                                                RecoilUp = 1,
                                                RecoilTilt = 1,
                                                RecoilLeft = 1,
                                            },
                                            MaxRecoilPower = 1,
                                            AimInaccuracyStepAmount = 1,
                                            WalkMult = 1,
                                            AimRM = 1,
                                            minDamageMod = 1,
                                            adsTime = 1,
                                            ZoomValue = 60,
                                            MinSpread = 1,
                                            AimInaccuracyDecrease = 1,
                                            camRecoilMod = {
                                                RecoilRight = 1,
                                                RecoilTilt = 1,
                                                RecoilUp = 1,
                                                RecoilLeft = 1,
                                            },
                                            MuzzleVelocity = 1,
                                        }, nil, nil, v135 .. '-' .. tostring(_UserId), v135)
                                    end
                                end
                            end,
                        },
                        {
                            Title = 'Cancel',
                            Callback = function()
                                u5:Notify({
                                    Title = 'Biom Script Hub V2',
                                    Content = '\u{fffd}\u{fffd}\u{b9ac}\u{c7ac}\u{b2e8} \u{c62c}\u{d0ac}',
                                    SubContent = '\u{fffd}\u{fffd}\u{b9ac}\u{c7ac}\u{b2e8} \u{c62c}\u{d0ac}\u{c744} \u{cde8}\u{c18c}\u{d558}\u{c168}\u{c2b5}\u{b2c8}\u{b2e4}.',
                                    Duration = 5,
                                })
                            end,
                        },
                    },
                })
            end,
        })
        v8.ACS:AddButton({
            Title = '\u{fffd}\u{fffd}\u{c131}\u{c7ac}\u{b2e8} \u{ace0}\u{c720} \u{c544}\u{c774}\u{b514} \u{cd94}\u{cd9c}',
            Description = '\u{fffd}\u{fffd}\u{d0ac} \u{c0ac}\u{c6a9}\u{c804}  \u{ba3c}\u{c800} \u{c2e4}\u{d589}\u{d574}\u{c8fc}\u{c138}\u{c694}.',
            Callback = function()
                u7:Dialog({
                    Title = '\u{fffd}\u{fffd}\u{c131}\u{c7ac}\u{b2e8} \u{ace0}\u{c720} \u{c544}\u{c774}\u{b514}\u{b97c} \u{cd94}\u{cd9c}\u{d558}\u{c2dc}\u{aca0}\u{c2b5}\u{b2c8}\u{ae4c}?',
                    Buttons = {
                        {
                            Title = 'Confirm',
                            Callback = function()
                                queue_on_teleport('\r\n\t\t\t\t\t\t\t\t\t\t\tlocal event = game:GetService("ReplicatedStorage"):WaitForChild(\'ACS_Engine\', 9e9).Events.AcessId\r\n\t\t\t\t\t\t\t\t\t\t\tlocal old\r\n\t\t\t\t\t\t\t\t\t\t\told = hookmetamethod(game, "__namecall", function(self, ...)\r\n\t\t\t\t\t\t\t\t\t\t\tlocal args = { ... }\r\n\t\t\t\t\t\t\t\t\t\t\tlocal method = getnamecallmethod()\r\n\r\n\t\t\t\t\t\t\t\t\t\t\tif self == event then\r\n\t\t\t\t\t\t\t\t\t\t\t\tif method == "InvokeServer" then\r\n\t\t\t\t\t\t\t\t\t\t\t\tlocal oldReturn = old(self, unpack(args))\r\n\t\t\t\t\t\t\t\t\t\t\t\t\t_G.GD = oldReturn\r\n\t\t\t\t\t\t\t\t\t\t\t\t\treturn oldReturn\r\n\t\t\t\t\t\t\t\t\t\t\t\tend\r\n\t\t\t\t\t\t\t\t\t\t\tend\r\n\r\n\t\t\t\t\t\t\t\t\t\t\treturn old(self, unpack(args))\r\n\t\t\t\t\t\t\t\t\t\t\tend)\r\n\t\t\t\t\t\t\t\t\t\t\t')
                                game:GetService('TeleportService'):Teleport(game.PlaceId)
                            end,
                        },
                        {
                            Title = 'Cancel',
                            Callback = function()
                                u5:Notify({
                                    Title = 'Biom Script Hub V2',
                                    Content = '\u{fffd}\u{fffd}\u{c131}\u{c7ac}\u{b2e8} \u{ace0}\u{c720} \u{c544}\u{c774}\u{b514} \u{cd94}\u{cd9c}',
                                    SubContent = '\u{fffd}\u{fffd}\u{c131}\u{c7ac}\u{b2e8} \u{ace0}\u{c720} \u{c544}\u{c774}\u{b514} \u{cd94}\u{cd9c}\u{c744} \u{cde8}\u{c18c}\u{d558}\u{c168}\u{c2b5}\u{b2c8}\u{b2e4}.',
                                    Duration = 5,
                                })
                            end,
                        },
                    },
                })
            end,
        })
        v8.ACS:AddButton({
            Title = '\u{fffd}\u{fffd}\u{c131}\u{c7ac}\u{b2e8} \u{c62c}\u{d0ac}',
            Description = '\u{fffd}\u{fffd}\u{b4e0} \u{d50c}\u{b808}\u{c774}\u{c5b4}\u{b97c} \u{c8fd}\u{c785}\u{b2c8}\u{b2e4}.',
            Callback = function()
                u7:Dialog({
                    Title = '\u{fffd}\u{fffd}\u{b4e0} \u{d50c}\u{b808}\u{c774}\u{c5b4}\u{b97c} \u{c8fd}\u{c774}\u{c2dc}\u{aca0}\u{c2b5}\u{b2c8}\u{ae4c}?',
                    Buttons = {
                        {
                            Title = 'Confirm',
                            Callback = function()
                                if _G.GD ~= nil then
                                    local _UserId2 = game:GetService('Players').LocalPlayer.UserId

                                    function getAcsGun()
                                        return game:FindFirstChild('ACS_Settings', true).Parent
                                    end

                                    local v144 = getAcsGun()
                                    local v145 = require(v144.ACS_Settings)
                                    local _Players6 = game:GetService('Players')
                                    local v147, v148, v149 = ipairs(_Players6:GetPlayers())

                                    while true do
                                        local v150

                                        v149, v150 = v147(v148, v149)

                                        if v149 == nil then
                                            break
                                        end

                                        local _Character5 = v150.Character

                                        if _Character5 then
                                            _Character5 = v150.Character:FindFirstChildOfClass('Humanoid')
                                        end
                                        if _Character5 then
                                            game:GetService('ReplicatedStorage').ACS_Engine.Events.Damage:InvokeServer(v144, _Character5, 100, 2, v145, {
                                                SpreadRM = 1,
                                                RecoilPowerStepAmount = 1,
                                                Zoom2Value = 60,
                                                MaxSpread = 1,
                                                MinRecoilPower = 1,
                                                DamageMod = 1,
                                                minDamageMod = 1,
                                                MaxRecoilPower = 1,
                                                AimInaccuracyStepAmount = 1,
                                                WalkMult = 1,
                                                AimRM = 1,
                                                gunRecoilMod = {
                                                    RecoilRight = 1,
                                                    RecoilUp = 1,
                                                    RecoilTilt = 1,
                                                    RecoilLeft = 1,
                                                },
                                                MuzzleVelocity = 1,
                                                ZoomValue = 60,
                                                MinSpread = 1,
                                                AimInaccuracyDecrease = 1,
                                                camRecoilMod = {
                                                    RecoilRight = 1,
                                                    RecoilTilt = 1,
                                                    RecoilUp = 1,
                                                    RecoilLeft = 1,
                                                },
                                                adsTime = 1,
                                            }, nil, nil, _G.GD .. '-' .. tostring(_UserId2))
                                        end
                                    end
                                else
                                    u5:Notify({
                                        Title = 'Biom Script Hub V2',
                                        Content = '\u{fffd}\u{fffd}\u{c131}\u{c7ac}\u{b2e8} \u{c62c}\u{d0ac} [\u{c5d0}\u{b7ec} \u{ba54}\u{c138}\u{c9c0}]',
                                        SubContent = '\u{fffd}\u{fffd}\u{d0ac}\u{c744} \u{c0ac}\u{c6a9}\u{d558}\u{ae30}\u{c804} \u{c6b0}\u{c120} \u{ace0}\u{c720} \u{c544}\u{c774}\u{b514}\u{b97c} \u{cd94}\u{cd9c} \u{d574}\u{c8fc}\u{c138}\u{c694}.',
                                        Duration = 5,
                                    })
                                end
                            end,
                        },
                        {
                            Title = 'Cancel',
                            Callback = function()
                                u5:Notify({
                                    Title = 'Biom Script Hub V2',
                                    Content = '\u{fffd}\u{fffd}\u{c131}\u{c7ac}\u{b2e8} \u{c62c}\u{d0ac}',
                                    SubContent = '\u{fffd}\u{fffd}\u{c131}\u{c7ac}\u{b2e8} \u{c62c}\u{d0ac}\u{c744} \u{cde8}\u{c18c}\u{d558}\u{c168}\u{c2b5}\u{b2c8}\u{b2e4}.',
                                    Duration = 5,
                                })
                            end,
                        },
                    },
                })
            end,
        })
        v8.ACS:AddButton({
            Title = '\u{fffd}\u{fffd}\u{c131}\u{c7ac}\u{b2e8} \u{ce74}\u{c624}\u{c2a4}\u{b85c} \u{d300}\u{bcc0}\u{acbd}',
            Description = '\u{fffd}\u{fffd}\u{c624}\u{c2a4}\u{d300}\u{c73c}\u{b85c} \u{bcc0}\u{acbd}\u{d569}\u{b2c8}\u{b2e4}',
            Callback = function()
                u7:Dialog({
                    Title = '\u{fffd}\u{fffd}\u{c624}\u{c2a4}\u{d300}\u{c73c}\u{b85c} \u{bcc0}\u{acbd}\u{d558}\u{c2dc}\u{aca0}\u{c2b5}\u{b2c8}\u{ae4c}?',
                    Buttons = {
                        {
                            Title = 'Confirm',
                            Callback = function()
                                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace['\u{fffd}\u{fffd}\u{c124}'].SpawnLocation
                            end,
                        },
                        {
                            Title = 'Cancel',
                            Callback = function()
                                u5:Notify({
                                    Title = 'Biom Script Hub V2',
                                    Content = '\u{fffd}\u{fffd}\u{c131}\u{c7ac}\u{b2e8} \u{ce74}\u{c624}\u{c2a4}\u{b85c} \u{d300} \u{bcc0}\u{acbd}',
                                    SubContent = '\u{fffd}\u{fffd}\u{c131}\u{c7ac}\u{b2e8} \u{ce74}\u{c624}\u{c2a4}\u{b85c} \u{d300} \u{bcc0}\u{acbd}\u{c744} \u{cde8}\u{c18c}\u{d558}\u{c168}\u{c2b5}\u{b2c8}\u{b2e4}.',
                                    Duration = 5,
                                })
                            end,
                        },
                    },
                })
            end,
        })
        v8.GunKit:AddButton({
            Title = '\u{fffd}\u{fffd}\u{ce74}\u{c774}\u{bd80}\u{b300} \u{c62c}\u{d0ac}',
            Description = '\u{fffd}\u{fffd}\u{b4e0} \u{d50c}\u{b808}\u{c774}\u{c5b4}\u{b97c} \u{c8fd}\u{c785}\u{b2c8}\u{b2e4}.',
            Callback = function()
                u7:Dialog({
                    Title = '\u{fffd}\u{fffd}\u{b4e0} \u{d50c}\u{b808}\u{c774}\u{c5b4}\u{b97c} \u{c8fd}\u{c774}\u{c2dc}\u{aca0}\u{c2b5}\u{b2c8}\u{ae4c}?',
                    Buttons = {
                        {
                            Title = 'Confirm',
                            Callback = function()
                                local _Players7 = game:GetService('Players')
                                local _LocalPlayer6 = _Players7.LocalPlayer
                                local _InflictTarget = _LocalPlayer6.Character:WaitForChild('K2'):WaitForChild('GunScript_Server'):WaitForChild('InflictTarget')
                                local v155, v156, v157 = ipairs(_Players7:GetPlayers())

                                while true do
                                    local v158

                                    v157, v158 = v155(v156, v157)

                                    if v157 == nil then
                                        break
                                    end
                                    if v158 ~= _LocalPlayer6 and v158.Character and (v158.Character:FindFirstChild('Humanoid') and v158.Character:FindFirstChild('HumanoidRootPart')) then
                                        _InflictTarget:FireServer(v158.Character.Humanoid, v158.Character.HumanoidRootPart, 100, Vector3.new(0.30808401107788086, -0.07751668244600296, 0.9481958150863647), 0, 0, false)
                                    end
                                end
                            end,
                        },
                        {
                            Title = 'Cancel',
                            Callback = function()
                                u5:Notify({
                                    Title = 'Biom Script Hub V2',
                                    Content = '\u{fffd}\u{fffd}\u{ce74}\u{c774}\u{bd80}\u{b300} \u{c62c}\u{d0ac}',
                                    SubContent = '\u{fffd}\u{fffd}\u{ce74}\u{c774}\u{bd80}\u{b300} \u{c62c}\u{d0ac}\u{c744} \u{cde8}\u{c18c}\u{d558}\u{c168}\u{c2b5}\u{b2c8}\u{b2e4}.',
                                    Duration = 5,
                                })
                            end,
                        },
                    },
                })
            end,
        })
    end
else
    game.Players.LocalPlayer:Kick('\u{fffd}\u{fffd}\u{c6a9}\u{bd88}\u{ac00} : \u{c5c5}\u{b370}\u{c774}\u{d2b8} \u{d0a4}\u{ac00} \u{b9de}\u{c9c0}\u{c54a}\u{c2b5}\u{b2c8}\u{b2e4}. \u{b514}\u{c2a4}\u{cf54}\u{b4dc} biom_script \u{b85c} \u{bb38}\u{c758}\u{d574}\u{c8fc}\u{c138}\u{c694}.')
end
