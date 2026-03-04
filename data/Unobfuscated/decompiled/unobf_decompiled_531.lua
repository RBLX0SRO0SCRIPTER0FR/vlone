
local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v2 = u1
local v3 = {
    Name = 'Esan HUB by Dextralon v.2',
    Icon = 0,
    LoadingTitle = 'Esan HUB Loading',
    LoadingSubtitle = 'by Dextralon',
    Theme = 'dark',
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = 'EsanHUB',
        FileName = 'Big Hub',
    },
    Discord = {
        Enabled = true,
        Invite = 'nT4KBnykqs',
        RememberJoins = false,
    },
    KeySystem = true,
    KeySettings = {
        Title = 'Esan hub',
        Subtitle = 'https://discord.gg/nT4KBnykqs',
        Note = 'Join Our Discord Esan hub for key',
        FileName = 'Esan HUB key',
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = {
            'EsanHub is my life im Esan ngl',
        },
    },
}
local v4 = u1.CreateWindow(v2, v3)
local v5 = u1

u1.Notify(v5, {
    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Esan HUB',
    Content = 'Welcome! Enjoy your game!',
    Duration = 3,
})
hookfunction(game.Players.LocalPlayer.Kick, function()
    return nil
end)

local v6 = u1

u1.Notify(v6, {
    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fe0f} Bypass Kick',
    Content = 'Enabled Successfully!',
    Duration = 2,
})

local _MainFeatures = v4:CreateTab('Main Features')
local _PlayerMods = v4:CreateTab('Player Mods')

v4:CreateTab('GK Service')

local _ServerService = v4:CreateTab('Server Service')
local _LocalPlayer = game.Players.LocalPlayer
local v11 = require(game:GetService('ReplicatedStorage'):WaitForChild('Packages'):WaitForChild('Knit'))
local _ActionService = v11.GetService('ActionService')
local _MatchController = v11.GetController('MatchController')
local u14 = false

_MainFeatures:CreateToggle({
    Name = 'Super Fast Auto Goal (Ultra instinct)',
    CurrentValue = false,
    Callback = function(p15)
        u14 = p15

        task.spawn(function()
            while u14 do
                pcall(function()
                    local _Football = workspace:FindFirstChild('Junk'):FindFirstChild('Football')

                    if _Football then
                        if _LocalPlayer:GetAttribute('HasBall') then
                            _Football:SetAttribute('NetworkOwner', _LocalPlayer.Name)

                            local v17, v18, v19 = pairs(workspace.Stadium.Teams:GetChildren())

                            while true do
                                local v20

                                v19, v20 = v17(v18, v19)

                                if v19 == nil then
                                    break
                                end
                                if v20.Name ~= _LocalPlayer.Team.Name then
                                    local _Position = v20.Goal.Hitbox.Position

                                    game:GetService('ReplicatedStorage'):WaitForChild('__GamemodeComm'):WaitForChild('RE'):WaitForChild('SetBallTouchResult'):FireServer(true)

                                    local _Football2 = _MatchController:GetComponent('Football')
                                    local v23 = _Football2:GetPossessedFootball()
                                    local v24 = _Football2:GetFootballComponent(v23)

                                    if v23 and v24 then
                                        v23:SetAttribute('State', 'Released')
                                        v24:Shoot(_Position, Vector3.new(0, 100, 0))
                                    end

                                    task.wait(0.05)
                                end
                            end
                        elseif _Football:GetAttribute('State') == 'Released' or _Football:GetAttribute('Possessor') ~= _LocalPlayer.Name then
                            _ActionService.PerformAction:Fire('PickUpBall', _Football, _Football:GetAttribute('ReleaseId'))
                        end
                    end
                end)
                task.wait(0.005)
            end
        end)
    end,
})
_MainFeatures:CreateToggle({
    Name = 'Teleport Tackle',
    CurrentValue = false,
    Callback = function(p25)
        Tackle = p25

        if Tackle then
            task.spawn(function()
                while Tackle and task.wait() do
                    xpcall(function()
                        local v26, v27, v28 = pairs(game:GetService('Players'):GetPlayers())

                        while true do
                            local v29

                            v28, v29 = v26(v27, v28)

                            if v28 == nil then
                                break
                            end
                            if v29 ~= game.Players.LocalPlayer and (v29.Team and (v29.Team ~= game.Players.LocalPlayer.Team and (v29:GetAttribute('HasBall') and (v29:GetAttribute('TeamPosition') ~= 'GK' and (v29.Character and v29.Character.PrimaryPart))))) then
                                game.Players.LocalPlayer.Character:PivotTo(v29.Character.PrimaryPart.CFrame * CFrame.new(0, 0, 2))
                                task.wait()

                                local v30 = {
                                    'TackleActivated',
                                    tick(),
                                }

                                game:GetService('ReplicatedStorage').Packages.Knit.Services.ActionService.RF.PerformActionThenGet:InvokeServer(unpack(v30))
                            end
                        end
                    end, print)
                end
            end)
        end
    end,
})
_MainFeatures:CreateToggle({
    Name = 'Magnet Ball Mode',
    CurrentValue = false,
    Callback = function(p31)
        MagnetBall = p31

        task.spawn(function()
            while MagnetBall and task.wait(0.4) do
                xpcall(function()
                    workspace.Junk.Football.CFrame = game.Players.LocalPlayer.Character.Hitbox.CFrame
                end, print)
            end
        end)
    end,
})

local u32 = false
local u33 = 20
local u34 = 0.5
local u35 = Color3.fromRGB(0, 255, 0)
local _Football3 = workspace:WaitForChild('Junk'):WaitForChild('Football')
local _LocalPlayer2 = game.Players.LocalPlayer
local u38 = nil

local function u39()
    if u38 then
        u38:Destroy()
    end

    u38 = Instance.new('Part')
    u38.Shape = Enum.PartType.Ball
    u38.Size = Vector3.new(u33 * 2, u33 * 2, u33 * 2)
    u38.Anchored = true
    u38.CanCollide = false
    u38.Transparency = u34
    u38.Color = u35
    u38.Material = Enum.Material.ForceField
    u38.Parent = workspace
end

_MainFeatures:CreateToggle({
    Name = 'Ball Aura (with Visualization (Ez crack))',
    CurrentValue = false,
    Callback = function(p40)
        u32 = p40

        if u32 then
            u1:Notify({
                Title = 'Ball Aura Enabled',
                Content = 'The ball will be attracted to you, and the range is visible!',
                Duration = 2,
            })
            u39()
            task.spawn(function()
                while u32 do
                    pcall(function()
                        if _Football3 and _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart') then
                            local _Magnitude = (_Football3.Position - _LocalPlayer2.Character.HumanoidRootPart.Position).Magnitude

                            u38.CFrame = _LocalPlayer2.Character.HumanoidRootPart.CFrame

                            if _Magnitude <= u33 then
                                _Football3.CFrame = _LocalPlayer2.Character.HumanoidRootPart.CFrame
                            end
                        end
                    end)
                    task.wait(0.1)
                end

                if u38 then
                    u38:Destroy()
                end
            end)
        else
            u1:Notify({
                Title = 'Ball Aura Disabled',
                Content = 'Ball attraction and visualization turned off.',
                Duration = 2,
            })

            if u38 then
                u38:Destroy()
            end
        end
    end,
})
_MainFeatures:CreateSlider({
    Name = 'Ball Aura Range',
    Range = {5, 1000},
    Increment = 1,
    Suffix = ' studs',
    CurrentValue = u33,
    Callback = function(p42)
        u33 = p42

        if u38 then
            u38.Size = Vector3.new(u33 * 2, u33 * 2, u33 * 2)
        end
    end,
})
_MainFeatures:CreateSlider({
    Name = 'Aura Transparency',
    Range = {0, 1},
    Increment = 0.1,
    Suffix = '',
    CurrentValue = u34,
    Callback = function(p43)
        u34 = p43

        if u38 then
            u38.Transparency = u34
        end
    end,
})
_MainFeatures:CreateColorPicker({
    Name = 'Aura Color',
    Color = u35,
    Callback = function(p44)
        u35 = p44

        if u38 then
            u38.Color = u35
        end
    end,
})

local u45 = false
local _LocalPlayer3 = game.Players.LocalPlayer
local _ActionService2 = game:GetService('ReplicatedStorage').Packages.Knit.Services.ActionService

_MainFeatures:CreateToggle({
    Name = 'Anti Tackle',
    CurrentValue = false,
    Callback = function(p48)
        u45 = p48

        if u45 then
            u1:Notify({
                Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fe0f} OP Anti Tackle Enabled',
                Content = 'Tackle disabled successfully!',
                Duration = 2,
            })
            task.spawn(function()
                while u45 do
                    pcall(function()
                        if _LocalPlayer3.Character and _LocalPlayer3.Character:FindFirstChild('Hitbox') then
                            _LocalPlayer3.Character.Hitbox.CanCollide = false
                            _LocalPlayer3.Character.Hitbox.Size = Vector3.new(0, 0, 0)
                        end

                        _ActionService2.RF.PerformActionThenGet:InvokeServer('EvadeActivated')
                    end)
                    task.wait(0.02)
                end
            end)
        else
            if _LocalPlayer3.Character and _LocalPlayer3.Character:FindFirstChild('Hitbox') then
                _LocalPlayer3.Character.Hitbox.CanCollide = true
                _LocalPlayer3.Character.Hitbox.Size = Vector3.new(4.5, 5.7, 2.4)
            end

            u1:Notify({
                Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fe0f} OP Anti Tackle Disabled',
                Content = 'You can be tackled now.',
                Duration = 2,
            })
        end
    end,
})
_MainFeatures:CreateButton({
    Name = 'Break Ball (Need to Shoot ball)',
    Callback = function()
        local _Football4 = workspace:FindFirstChild('Junk'):FindFirstChild('Football')

        if _Football4 then
            _Football4:SetAttribute('State', 'Released')

            _Football4.CFrame = CFrame.new(0, -5000, 0)

            u1:Notify({
                Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Ball Removed',
                Content = 'The ball has been removed from the field.',
                Duration = 2,
            })
        else
            u1:Notify({
                Title = '\u{fffd}\u{fffd}\u{fe0f} No Ball Found',
                Content = "Couldn't find the ball in the game.",
                Duration = 2,
            })
        end
    end,
})

local function v51()
    local _Football5 = workspace:FindFirstChild('Junk'):FindFirstChild('Football')

    if _Football5 then
        game:GetService('ReplicatedStorage').Packages.Knit.Services.ActionService.RE.PerformAction:FireServer('PickUpBall', _Football5, _Football5:GetAttribute('ReleaseId'))
        u1:Notify({
            Title = '\u{fffd}\u{fffd} Ball Collected',
            Content = 'You have successfully picked up the ball!',
            Duration = 2,
        })
    else
        u1:Notify({
            Title = '\u{fffd}\u{fffd}\u{fe0f} No Ball Found',
            Content = 'The ball is not available in the game!',
            Duration = 2,
        })
    end
end

local _LocalPlayer4 = game.Players.LocalPlayer
local _CurrentCamera = workspace.CurrentCamera
local v54 = require(game:GetService('ReplicatedStorage'):WaitForChild('Packages'):WaitForChild('Knit'))

v54.GetService('ActionService')

local _MatchController2 = v54.GetController('MatchController')
local u56 = 1000

_MainFeatures:CreateSlider({
    Name = 'Adjust Shoot Power',
    Range = {100, 3000},
    Increment = 10,
    Suffix = 'Power',
    CurrentValue = u56,
    Callback = function(p57)
        u56 = p57
    end,
})
_MainFeatures:CreateKeybind({
    Name = 'Shoot Ball (Ez Crack)',
    CurrentKeybind = 'F',
    HoldToInteract = false,
    Flag = 'ShootBallKeybind',
    Callback = function()
        local _Character = _LocalPlayer4.Character

        if _Character then
            _Character = _LocalPlayer4.Character:FindFirstChild('HumanoidRootPart')
        end
        if _Character then
            local _Football6 = _MatchController2:GetComponent('Football')

            if _Football6 then
                local v60 = _Football6:GetPossessedFootball()

                if v60 then
                    local v61 = _Football6:GetFootballComponent(v60)

                    if v61 then
                        local _LookVector = _CurrentCamera.CFrame.LookVector
                        local v63 = Vector3.new(_LookVector.X, 0, _LookVector.Z).Unit * u56

                        v60:SetAttribute('State', 'Released')
                        v61:Shoot(_Character.Position, v63)
                        u1:Notify({
                            Title = 'Ball Shot',
                            Content = 'The ball has been shot with power: ' .. u56,
                            Duration = 2,
                        })
                    else
                        u1:Notify({
                            Title = '\u{fffd}\u{fffd}\u{fe0f} No Ball Component',
                            Content = "The ball component couldn't be found!",
                            Duration = 2,
                        })
                    end
                else
                    u1:Notify({
                        Title = '\u{fffd}\u{fffd}\u{fe0f} No Possession',
                        Content = "You don't have the ball!",
                        Duration = 2,
                    })

                    return
                end
            else
                u1:Notify({
                    Title = '\u{fffd}\u{fffd}\u{fe0f} No Ball Found',
                    Content = 'The ball is not available in the game!',
                    Duration = 2,
                })

                return
            end
        else
            u1:Notify({
                Title = '\u{fffd}\u{fffd} Error',
                Content = 'Character not found!',
                Duration = 2,
            })

            return
        end
    end,
})
_MainFeatures:CreateKeybind({
    Name = 'Get Ball (Ez Crack)',
    CurrentKeybind = 'G',
    HoldToInteract = false,
    Flag = 'GetBallKeybind',
    Callback = v51,
})

local _Football7 = workspace:WaitForChild('Junk'):WaitForChild('Football')
local u65 = false
local u66 = 5
local u67 = nil

_MainFeatures:CreateToggle({
    Name = 'Enable Ball Floating',
    CurrentValue = false,
    Callback = function(p68)
        u65 = p68

        if u65 then
            if _Football7 and not _Football7:FindFirstChild('FloatingForce') then
                u67 = Instance.new('BodyVelocity')
                u67.Name = 'FloatingForce'
                u67.Velocity = Vector3.new(0, u66, 0)
                u67.MaxForce = Vector3.new(0, math.huge, 0)
                u67.Parent = _Football7
            end
        elseif _Football7:FindFirstChild('FloatingForce') then
            _Football7:FindFirstChild('FloatingForce'):Destroy()
        end
    end,
})
_MainFeatures:CreateSlider({
    Name = 'Adjust Float Power',
    Range = {1, 20},
    Increment = 1,
    Suffix = 'Speed',
    CurrentValue = u66,
    Callback = function(p69)
        u66 = p69

        if _Football7 and _Football7:FindFirstChild('FloatingForce') then
            _Football7.FloatingForce.Velocity = Vector3.new(0, u66, 0)
        end
    end,
})

local _UserInputService = game:GetService('UserInputService')
local _RunService = game:GetService('RunService')
local _LocalPlayer5 = game.Players.LocalPlayer
local u73 = false
local u74 = 100
local u75 = nil

local function u79()
    local _HumanoidRootPart = (_LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')

    u75 = Instance.new('BodyVelocity')
    u75.Velocity = Vector3.new(0, 0, 0)
    u75.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    u75.P = 1250
    u75.Parent = _HumanoidRootPart

    u1:Notify({
        Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Fly Mode Activated',
        Content = "You're now flying! Use W/A/S/D to control.",
        Duration = 2,
    })
    _RunService.RenderStepped:Connect(function()
        if u73 then
            local _CurrentCamera2 = workspace.CurrentCamera
            local v78 = Vector3.new()

            if _UserInputService:IsKeyDown(Enum.KeyCode.W) then
                v78 = v78 + _CurrentCamera2.CFrame.LookVector
            end
            if _UserInputService:IsKeyDown(Enum.KeyCode.S) then
                v78 = v78 - _CurrentCamera2.CFrame.LookVector
            end
            if _UserInputService:IsKeyDown(Enum.KeyCode.A) then
                v78 = v78 - _CurrentCamera2.CFrame.RightVector
            end
            if _UserInputService:IsKeyDown(Enum.KeyCode.D) then
                v78 = v78 + _CurrentCamera2.CFrame.RightVector
            end
            if _UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                v78 = v78 + Vector3.new(0, 1, 0)
            end
            if _UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
                v78 = v78 - Vector3.new(0, 1, 0)
            end
            if v78.Magnitude <= 0 then
                u75.Velocity = Vector3.new(0, 0, 0)
            else
                u75.Velocity = v78.Unit * u74
            end
        end
    end)
end
local function u80()
    if u75 then
        u75:Destroy()

        u75 = nil
    end

    u1:Notify({
        Title = 'Fly Mode Deactivated',
        Content = "You've stopped flying.",
        Duration = 2,
    })
end

_PlayerMods:CreateToggle({
    Name = 'Fly Mode',
    CurrentValue = false,
    Callback = function(p81)
        u73 = p81

        if u73 then
            u79()
        else
            u80()
        end
    end,
})
_PlayerMods:CreateSlider({
    Name = 'Fly Speed',
    Range = {50, 300},
    Increment = 10,
    CurrentValue = u74,
    Suffix = 'Speed',
    Callback = function(p82)
        u74 = p82
    end,
})

local u83 = false
local u84 = 75

_PlayerMods:CreateToggle({
    Name = 'Enable Super Jump',
    CurrentValue = false,
    Callback = function(p85)
        u83 = p85
    end,
})
_PlayerMods:CreateSlider({
    Name = 'Adjust Jump Power',
    Range = {50, 150},
    Increment = 5,
    Suffix = 'Power',
    CurrentValue = u84,
    Callback = function(p86)
        u84 = p86
    end,
})
task.spawn(function()
    while task.wait() do
        local _Character2 = game.Players.LocalPlayer.Character

        if _Character2 and _Character2:FindFirstChildOfClass('Humanoid') then
            _Character2.Humanoid.JumpPower = u83 and u84 or 50
        end
    end
end)
_PlayerMods:CreateToggle({
    Name = 'Infinite Stamina',
    CurrentValue = false,
    Callback = function(p88)
        InfiniteStamina = p88
    end,
})
task.spawn(function()
    local v89 = require(game:GetService('ReplicatedStorage').Packages.Knit)

    while task.wait() do
        if InfiniteStamina then
            v89.SharedInterfaceStates.Stamina.Amount:set(math.huge)
        end
    end
end)
_PlayerMods:CreateToggle({
    Name = 'Infinite Jump',
    CurrentValue = false,
    Callback = function(p90)
        getgenv().InfiniteJump = p90

        game:GetService('UserInputService').JumpRequest:Connect(function()
            if getgenv().InfiniteJump then
                game.Players.LocalPlayer.Character.Humanoid:ChangeState('Jumping')
            end
        end)
    end,
})

local u91 = false
local u92 = 32
local u93 = 16
local u94 = u93

_PlayerMods:CreateSlider({
    Name = 'Sprint Speed',
    Range = {16, 100},
    Increment = 1,
    Suffix = 'Speed',
    CurrentValue = u92,
    Callback = function(p95)
        u92 = p95
    end,
})
_PlayerMods:CreateToggle({
    Name = 'Enable Sprint',
    CurrentValue = false,
    Callback = function(p96)
        u91 = p96
    end,
})

local _UserInputService2 = game:GetService('UserInputService')

_UserInputService2.InputBegan:Connect(function(p98, p99)
    if not p99 and (p98.KeyCode == Enum.KeyCode.LeftShift and u91) then
        u94 = u92

        local _LocalPlayer6 = game.Players.LocalPlayer
        local v101 = _LocalPlayer6 and _LocalPlayer6.Character and _LocalPlayer6.Character:FindFirstChildOfClass('Humanoid')

        if v101 then
            v101.WalkSpeed = u94
        end
    end
end)
_UserInputService2.InputEnded:Connect(function(p102)
    if p102.KeyCode == Enum.KeyCode.LeftShift then
        u94 = u93

        local _LocalPlayer7 = game.Players.LocalPlayer
        local v104 = _LocalPlayer7 and _LocalPlayer7.Character and _LocalPlayer7.Character:FindFirstChildOfClass('Humanoid')

        if v104 then
            v104.WalkSpeed = u94
        end
    end
end)

local u105 = 4.521276473999023
local u106 = 31.327247619628906
local u107 = false
local u108 = false

_PlayerMods:CreateToggle({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Enable OP Hitbox',
    CurrentValue = false,
    Callback = function(p109)
        u107 = p109
    end,
})
_PlayerMods:CreateSlider({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Adjust Hitbox Size',
    Range = {10, 1000},
    Increment = 1,
    Suffix = 'Size',
    CurrentValue = u105,
    Callback = function(p110)
        u105 = p110
    end,
})
_PlayerMods:CreateToggle({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Enable OP Hitbox Goal',
    CurrentValue = false,
    Callback = function(p111)
        u108 = p111
    end,
})
_PlayerMods:CreateSlider({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Adjust Hitbox Goal Size',
    Range = {10, 1000},
    Increment = 1,
    Suffix = 'Size',
    CurrentValue = u106,
    Callback = function(p112)
        u106 = p112
    end,
})
_PlayerMods:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Reset Hitbox',
    Callback = function()
        local _Character3 = game.Players.LocalPlayer.Character

        if _Character3 and _Character3:FindFirstChild('Hitbox') then
            _Character3.Hitbox.Size = Vector3.new(4.521, 5.73, 2.398)
            u107 = false

            u1:Notify({
                Title = '\u{fffd}\u{fffd} Hitbox Reset',
                Content = 'Hitbox has been reset to default!',
                Duration = 2,
            })
        end
    end,
})
_PlayerMods:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Reset Goal Hitbox',
    Callback = function()
        local v114, v115, v116 = pairs(workspace.Stadium.Teams:GetChildren())

        while true do
            local v117

            v116, v117 = v114(v115, v116)

            if v116 == nil then
                break
            end
            if v117.Name ~= game.Players.LocalPlayer.Team.Name and v117.Goal and v117.Goal:FindFirstChild('Hitbox') then
                v117.Goal.Hitbox.Size = Vector3.new(31.327, 11.277, 8.339)
                u108 = false

                u1:Notify({
                    Title = '\u{fffd}\u{fffd} Goal Hitbox Reset',
                    Content = 'Goal Hitbox has been reset to default!',
                    Duration = 2,
                })
            end
        end
    end,
})
_PlayerMods:CreateSlider({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Hitbox Transparency',
    Range = {0, 1},
    Increment = 0.1,
    Suffix = 'Transparency',
    CurrentValue = 0.1,
    Callback = function(p118)
        local _Character4 = game.Players.LocalPlayer.Character

        if _Character4 and _Character4:FindFirstChild('Hitbox') then
            _Character4.Hitbox.Transparency = p118
        end
    end,
})
_PlayerMods:CreateSlider({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Hitbox Goal Transparency',
    Range = {0, 1},
    Increment = 0.1,
    Suffix = 'Transparency',
    CurrentValue = 0.1,
    Callback = function(p120)
        local v121, v122, v123 = pairs(workspace.Stadium.Teams:GetChildren())

        while true do
            local v124

            v123, v124 = v121(v122, v123)

            if v123 == nil then
                break
            end
            if v124.Name ~= game.Players.LocalPlayer.Team.Name and v124.Goal and v124.Goal:FindFirstChild('Hitbox') then
                v124.Goal.Hitbox.Transparency = p120
            end
        end
    end,
})
task.spawn(function()
    while task.wait() do
        local _Character5 = game.Players.LocalPlayer.Character

        if u107 and (_Character5 and _Character5:FindFirstChild('Hitbox')) then
            _Character5.Hitbox.Size = Vector3.new(u105, u105, u105)
        end
    end
end)
task.spawn(function()
    while task.wait() do
        local v126, v127, v128 = pairs(workspace.Stadium.Teams:GetChildren())

        while true do
            local v129

            v128, v129 = v126(v127, v128)

            if v128 == nil then
                break
            end
            if u108 and (v129.Name ~= game.Players.LocalPlayer.Team.Name and v129.Goal) and v129.Goal:FindFirstChild('Hitbox') then
                v129.Goal.Hitbox.Size = Vector3.new(u106, u106, u106)
            end
        end
    end
end)

local u130 = 'Home'
local u131 = 'CF'

_PlayerMods:CreateDropdown({
    Name = 'Choose Team',
    Options = {
        'Home',
        'Away',
    },
    CurrentOption = {u130},
    MultipleOptions = false,
    Callback = function(p132)
        u130 = p132[1]
    end,
})
_PlayerMods:CreateDropdown({
    Name = 'Pick a Positons',
    Options = {
        'CF',
        'LF',
        'RF',
        'CM',
        'LB',
        'RB',
        'GK',
    },
    CurrentOption = {u131},
    MultipleOptions = false,
    Flag = 'PositionDropdown',
    Callback = function(p133)
        u131 = p133[1]
    end,
})
_PlayerMods:CreateButton({
    Name = 'Join',
    Callback = function()
        local v134 = {}
        local v135 = {
            Team = game:GetService('Teams'):WaitForChild(u130),
            TeamPosition = u131,
        }

        v134[1] = v135

        game:GetService('ReplicatedStorage'):WaitForChild('__GamemodeComm'):WaitForChild('RE'):WaitForChild('_RequestJoin'):FireServer(unpack(v134))
    end,
})
_ServerService:CreateButton({
    Name = 'Rejoin Server',
    Callback = function()
        local _TeleportService = game:GetService('TeleportService')
        local _LocalPlayer8 = game:GetService('Players').LocalPlayer

        if _LocalPlayer8 then
            _TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, _LocalPlayer8)
        end
    end,
})

local v138 = u1

u1.Notify(v138, {
    Title = '\u{fffd}\u{fffd} Loaded!',
    Content = 'Esan HUB is ready to use!',
    Duration = 3,
})
