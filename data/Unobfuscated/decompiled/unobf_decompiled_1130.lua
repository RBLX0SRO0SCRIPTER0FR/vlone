
local v1 = 'Volleyball 4.2'
local v2 = 'Volleyball-4.2'
local u3 = 'v0.3.4'
local v4 = {
    Main = {3840352284, 5696406278},
    9195046885,
}
local v5 = false
local u6 = false
local u7 = false
local u8 = false

if getgenv then
    if NHR_ConfigSave ~= nil then
        if typeof(NHR_ConfigSave) == 'boolean' then
            if NHR_ConfigSave == true then
                v5 = true
            end
        else
            u8 = true
        end
    else
        u7 = true
    end
else
    u6 = true
end

local _Message = Instance.new('Message')

_Message.Parent = workspace
_Message.Text = "NoobyHub Reborn is now running, please wait until it's loaded. Thank you for your patience."

local u10 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v11 = u10
local u12 = u10.CreateWindow(v11, {
    Name = v1,
    Icon = 118544628668028,
    LoadingTitle = 'NoobyHub Reborn',
    LoadingSubtitle = 'by NoobySploits',
    Theme = 'Amethyst',
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = v5,
        FolderName = 'NHReborn',
        FileName = v2,
    },
    Discord = {
        Enabled = true,
        Invite = 'https://discord.com/invite/PCFQwndZyE',
        RememberJoins = false,
    },
    KeySystem = false,
    KeySettings = {
        Title = 'None',
        Subtitle = 'None',
        Note = 'None',
        FileName = 'Key',
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = {
            'Hello',
        },
    },
})
local _Workspace = game:GetService('Workspace')
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local _TweenService = game:GetService('TweenService')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _VirtualInputManager = game:GetService('VirtualInputManager')

local function u23(p21, p22)
    u10:Notify({
        Title = 'NoobyHub',
        Content = p21,
        Duration = p22 or 4,
        Image = 'circle-alert',
    })
end

local v24 = u12
local v25 = u12.CreateTab(v24, 'Informations', 'info')
local u26 = v25:CreateParagraph({
    Title = '[ NoobyHub ]',
    Content = 'Place Supported: ...\nVersion: ...',
})
local u27 = v25:CreateParagraph({
    Title = '[ Changelog ]',
    Content = '...',
})

local function v29(p28)
    u26:Set({
        Title = '[ NoobyHub ]',
        Content = 'Place Supported: ' .. p28 .. '\nVersion: ' .. u3,
    })
    u27:Set({
        Title = '[ Changelog ]',
        Content = [[v0.3.4 -> Fixed the Infinite Stamina feature
v0.3.3 -> Fixed the config save & added loading message
v0.3.2 -> Fixed the discord invite error
v0.3.1 -> Changed the config save, you can now set whether to save your configs or not
v0.3 -> Added config save, added new features, & fixed other features
v0.2 -> Added new features
v0.1 -> Created cheat script]],
    })
    _Message:Destroy()
end
local function v261()
    if u6 then
        u23("Your executor doesn't support getgenv(), config save setted to false.")
    elseif u7 then
        u23('No NHR_ConfigSave, config save setted to false.')
    elseif u8 then
        u23("NHR_ConfigSave isn't a boolean, config save setted to false.")
    end

    local u30 = TweenInfo.new(0.9, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)

    local function u32(p31)
        return p31:FindFirstChild('HumanoidRootPart') or (p31:FindFirstChild('Torso') or p31:FindFirstChild('UpperTorso'))
    end

    local u33 = nil
    local u34 = nil
    local u35 = nil
    local u36 = nil
    local u37 = nil
    local u38 = nil
    local u39 = nil
    local u40 = nil
    local u41 = nil
    local u42 = nil
    local u43 = nil
    local u44 = nil
    local u45 = nil
    local u46 = nil
    local u47 = 3000
    local u48 = 500
    local u49 = 11
    local u50 = 0.1
    local u51 = 2
    local u52 = 8
    local u53 = 6
    local u54 = 5
    local u55 = 10
    local u56 = nil
    local u57 = {
        DisableCollisions = nil,
        RotateOnAir = nil,
        ModifySpikeAngle = nil,
        ModifyTilt = nil,
        BoomJump = nil,
        CustomJP = nil,
        Speedhack = nil,
        InfiniteStamina = nil,
        AimWhereCameraLooks = nil,
        PredictBallLand = nil,
        AutoAimToCenterOfTheCourt = nil,
        ChangeHipheight = nil,
        AutoAction = nil,
        AlwaysAction = nil,
        Waypoint = nil,
    }
    local v58 = {
        'DisableCollisions',
        'RotateOnAir',
        'ModifySpikeAngle',
        'ModifyTilt',
        'BoomJump',
        'CustomJP',
        'Speedhack',
        'InfiniteStamina',
        'AimWhereCameraLooks',
        'PredictBallLand',
        'AutoAimToCenterOfTheCourt',
        'ChangeHipheight',
        'AutoAction',
        'AlwaysAction',
        'Waypoint',
    }
    local _Part = Instance.new('Part')

    _Part.Parent = _Workspace:FindFirstChild('Terrain')
    _Part.Name = 'NHR_Part'
    _Part.Anchored = true
    _Part.BottomSurface = Enum.SurfaceType.Smooth
    _Part.CanCollide = false
    _Part.TopSurface = Enum.SurfaceType.Smooth
    _Part.Position = Vector3.new(0, 4, 0)
    _Part.Size = Vector3.new(0.2, 1, 0.3)
    _Part.CanTouch = false
    _Part.Transparency = 1

    local function u67()
        local _Part2 = Instance.new('Part')

        _Part2.Parent = _LocalPlayer.Character:FindFirstChild('LowerTorso')
        _Part2.Name = 'NHR_Effect'
        _Part2.Position = Vector3.new(_LocalPlayer.Character:FindFirstChild('LowerTorso').Position.X, _LocalPlayer.Character:FindFirstChild('LeftFoot').Position.Y, _LocalPlayer.Character:FindFirstChild('LowerTorso').Position.Z)
        _Part2.CastShadow = false
        _Part2.Transparency = 1
        _Part2.Size = Vector3.new(1, 1, 1)
        _Part2.Anchored = true
        _Part2.CanCollide = false

        local _Attachment = Instance.new('Attachment')

        _Attachment.Parent = _Part2
        _Attachment.Name = 'Main'

        local _ParticleEmitter = Instance.new('ParticleEmitter')

        _ParticleEmitter.Parent = _Attachment
        _ParticleEmitter.Name = 'Smoke1'
        _ParticleEmitter.Brightness = 0
        _ParticleEmitter.Color = ColorSequence.new(Color3.fromRGB(140, 140, 140))
        _ParticleEmitter.LightEmission = 1
        _ParticleEmitter.LightInfluence = 0
        _ParticleEmitter.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
        _ParticleEmitter.Size = NumberSequence.new(5)
        _ParticleEmitter.Texture = 'rbxassetid://14595543880'
        _ParticleEmitter.Transparency = NumberSequence.new(0.7)
        _ParticleEmitter.Lifetime = NumberRange.new(0.6)
        _ParticleEmitter.Rate = 2
        _ParticleEmitter.Rotation = NumberRange.new(-360, 360)
        _ParticleEmitter.RotSpeed = NumberRange.new(15)
        _ParticleEmitter.Speed = NumberRange.new(0.001)
        _ParticleEmitter.SpreadAngle = Vector2.new(10, 10)
        _ParticleEmitter.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
        _ParticleEmitter.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
        _ParticleEmitter.FlipbookStartRandom = false
        _ParticleEmitter.Drag = 0
        _ParticleEmitter.TimeScale = 0.1
        _ParticleEmitter.LockedToPart = true

        local _ParticleEmitter2 = Instance.new('ParticleEmitter')

        _ParticleEmitter2.Parent = _Attachment
        _ParticleEmitter2.Name = 'Smoke2'
        _ParticleEmitter2.Brightness = 0
        _ParticleEmitter2.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
        _ParticleEmitter2.LightEmission = 0
        _ParticleEmitter2.LightInfluence = 0
        _ParticleEmitter2.Orientation = Enum.ParticleOrientation.FacingCamera
        _ParticleEmitter2.Size = NumberSequence.new(4)
        _ParticleEmitter2.Texture = 'rbxassetid://12144047227'
        _ParticleEmitter2.Transparency = NumberSequence.new(1)
        _ParticleEmitter2.ZOffset = 1.028
        _ParticleEmitter2.Lifetime = NumberRange.new(0.3, 1)
        _ParticleEmitter2.Rate = 5
        _ParticleEmitter2.Rotation = NumberRange.new(-360, 360)
        _ParticleEmitter2.RotSpeed = NumberRange.new(0)
        _ParticleEmitter2.Speed = NumberRange.new(30)
        _ParticleEmitter2.SpreadAngle = Vector2.new(0, 360)
        _ParticleEmitter2.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
        _ParticleEmitter2.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
        _ParticleEmitter2.FlipbookStartRandom = false
        _ParticleEmitter2.Drag = 9
        _ParticleEmitter2.TimeScale = 0.1
        _ParticleEmitter2.LockedToPart = true

        local _ParticleEmitter3 = Instance.new('ParticleEmitter')

        _ParticleEmitter3.Parent = _Attachment
        _ParticleEmitter3.Name = 'Wind1'
        _ParticleEmitter3.Brightness = 0
        _ParticleEmitter3.Color = ColorSequence.new(Color3.fromRGB(83, 83, 83))
        _ParticleEmitter3.LightEmission = 1
        _ParticleEmitter3.LightInfluence = 0
        _ParticleEmitter3.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
        _ParticleEmitter3.Size = NumberSequence.new(5)
        _ParticleEmitter3.Texture = 'rbxassetid://12685367098'
        _ParticleEmitter3.Transparency = NumberSequence.new(0.7)
        _ParticleEmitter3.Lifetime = NumberRange.new(0.3, 1)
        _ParticleEmitter3.Rate = 10
        _ParticleEmitter3.Rotation = NumberRange.new(-360, 360)
        _ParticleEmitter3.RotSpeed = NumberRange.new(-60, 60)
        _ParticleEmitter3.Speed = NumberRange.new(0, 9.6)
        _ParticleEmitter3.SpreadAngle = Vector2.new(14, 14)
        _ParticleEmitter3.FlipbookLayout = Enum.ParticleFlipbookLayout.None
        _ParticleEmitter3.Drag = 9
        _ParticleEmitter3.TimeScale = 0.1
        _ParticleEmitter3.LockedToPart = true

        local _ParticleEmitter4 = Instance.new('ParticleEmitter')

        _ParticleEmitter4.Parent = _Attachment
        _ParticleEmitter4.Name = 'Wind2'
        _ParticleEmitter4.Brightness = 0
        _ParticleEmitter4.Color = ColorSequence.new(Color3.fromRGB(255, 255, 255))
        _ParticleEmitter4.LightEmission = 1
        _ParticleEmitter4.LightInfluence = 0
        _ParticleEmitter4.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
        _ParticleEmitter4.Size = NumberSequence.new(3)
        _ParticleEmitter4.Texture = 'rbxassetid://16950679789'
        _ParticleEmitter4.Transparency = NumberSequence.new(0.91)
        _ParticleEmitter4.Lifetime = NumberRange.new(0.4, 0.8)
        _ParticleEmitter4.Rate = 30
        _ParticleEmitter4.Rotation = NumberRange.new(-360, 360)
        _ParticleEmitter4.RotSpeed = NumberRange.new(0)
        _ParticleEmitter4.Speed = NumberRange.new(3)
        _ParticleEmitter4.SpreadAngle = Vector2.new(10, 10)
        _ParticleEmitter4.FlipbookLayout = Enum.ParticleFlipbookLayout.None
        _ParticleEmitter4.Drag = 3
        _ParticleEmitter4.TimeScale = 0.1
        _ParticleEmitter4.LockedToPart = true

        local _Sound = Instance.new('Sound')

        _Sound.Parent = _LocalPlayer.Character:FindFirstChild('UpperTorso')
        _Sound.Name = 'NHR_Sound'
        _Sound.SoundId = 'rbxassetid://6290067239'
        _Sound.Volume = 0.7
    end

    u67()

    local _Game = u12:CreateTab('Game')

    _Game:CreateSection('Toggles')
    _Game:CreateToggle({
        Name = 'Access Frontrows',
        CurrentValue = false,
        Flag = 'Toggle1',
        Callback = function(p69)
            local _BackrowLF = _Workspace:FindFirstChild('BackrowLF')

            if _BackrowLF then
                if p69 then
                    _BackrowLF.Size = Vector3.new(0.01, 0.01, 0.01)
                else
                    _BackrowLF.Size = Vector3.new(33, 1.5, 80)
                end
            end
        end,
    })
    _Game:CreateToggle({
        Name = 'No Serve Line Fault',
        CurrentValue = false,
        Flag = 'Toggle2',
        Callback = function(p71)
            local _ServeLF = _Workspace:FindFirstChild('ServeLF')

            if _ServeLF then
                if p71 then
                    _ServeLF.Size = Vector3.new(0.01, 0.01, 0.01)
                else
                    _ServeLF.Size = Vector3.new(95, 1, 120)
                end
            end
        end,
    })
    _Game:CreateToggle({
        Name = 'Unlock Court',
        CurrentValue = false,
        Flag = 'Toggle3',
        Callback = function(p73)
            local _LockCourt = _Workspace:FindFirstChild('LockCourt')

            if _LockCourt then
                if p73 then
                    _LockCourt.Size = Vector3.new(0.01, 0.01, 0.01)
                else
                    _LockCourt.Size = Vector3.new(60, 50, 100)
                end
            end
        end,
    })
    _Game:CreateToggle({
        Name = 'Remove Ceiling',
        CurrentValue = false,
        Flag = 'Toggle4',
        Callback = function(p75)
            local _Ceiling = _Workspace:FindFirstChild('Ceiling')

            if _Ceiling then
                if p75 then
                    _Ceiling.Size = Vector3.new(0.01, 0.01, 0.01)
                else
                    _Ceiling.Size = Vector3.new(60, 1, 100)
                end
            end
        end,
    })

    local _Player = u12:CreateTab('Player')

    _Player:CreateSection('Dropdowns')

    local u78 = _Player:CreateDropdown({
        Name = 'Team?',
        Options = {
            'Red Team',
            'Blue Team',
        },
        CurrentOption = {
            '...',
        },
        MultipleOptions = false,
        Flag = 'Dropdown1',
        Callback = function(_) end,
    })
    local u79 = _Player:CreateDropdown({
        Name = 'Auto Do Action?',
        Options = {
            'Bumping',
            'Setting',
            'Spiking',
            'Diving',
        },
        CurrentOption = {
            '...',
        },
        MultipleOptions = false,
        Flag = 'Dropdown2',
        Callback = function(_) end,
    })
    local u80 = _Player:CreateDropdown({
        Name = 'Always Do Action?',
        Options = {
            'Bumping',
            'Setting',
            'Spiking',
            'Diving',
            'Blocking',
        },
        CurrentOption = {
            '...',
        },
        MultipleOptions = false,
        Flag = 'Dropdown3',
        Callback = function(_) end,
    })
    local u81 = _Player:CreateDropdown({
        Name = 'Keybind 1?',
        Options = v58,
        CurrentOption = {
            '...',
        },
        MultipleOptions = false,
        Flag = 'Dropdown4',
        Callback = function(_) end,
    })
    local u82 = _Player:CreateDropdown({
        Name = 'Keybind 2?',
        Options = v58,
        CurrentOption = {
            '...',
        },
        MultipleOptions = false,
        Flag = 'Dropdown5',
        Callback = function(_) end,
    })
    local u83 = _Player:CreateDropdown({
        Name = 'Keybind 3?',
        Options = v58,
        CurrentOption = {
            '...',
        },
        MultipleOptions = false,
        Flag = 'Dropdown6',
        Callback = function(_) end,
    })
    local u84 = _Player:CreateDropdown({
        Name = 'Keybind 4?',
        Options = v58,
        CurrentOption = {
            '...',
        },
        MultipleOptions = false,
        Flag = 'Dropdown7',
        Callback = function(_) end,
    })
    local u85 = _Player:CreateDropdown({
        Name = 'Keybind 5?',
        Options = v58,
        CurrentOption = {
            '...',
        },
        MultipleOptions = false,
        Flag = 'Dropdown8',
        Callback = function(_) end,
    })
    local u86 = _Player:CreateDropdown({
        Name = 'Keybind 6?',
        Options = v58,
        CurrentOption = {
            '...',
        },
        MultipleOptions = false,
        Flag = 'Dropdown9',
        Callback = function(_) end,
    })

    _Player:CreateSection('Keybinds')
    _Player:CreateKeybind({
        Name = 'Keybind 1',
        CurrentKeybind = 'Y',
        HoldToInteract = false,
        Flag = 'Keybind1',
        Callback = function(_)
            local v87 = u81.CurrentOption[1]

            if v87 == '...' then
                u23('Please choose a toggle.')
            else
                local v88 = u57[v87]

                if v88 then
                    if v88.CurrentValue ~= true then
                        v88:Set(true)
                    else
                        v88:Set(false)
                    end
                end
            end
        end,
    })
    _Player:CreateKeybind({
        Name = 'Keybind 2',
        CurrentKeybind = 'U',
        HoldToInteract = false,
        Flag = 'Keybind2',
        Callback = function(_)
            local v89 = u82.CurrentOption[1]

            if v89 == '...' then
                u23('Please choose a toggle.')
            else
                local v90 = u57[v89]

                if v90 then
                    if v90.CurrentValue ~= true then
                        v90:Set(true)
                    else
                        v90:Set(false)
                    end
                end
            end
        end,
    })
    _Player:CreateKeybind({
        Name = 'Keybind 3',
        CurrentKeybind = 'P',
        HoldToInteract = false,
        Flag = 'Keybind3',
        Callback = function(_)
            local v91 = u83.CurrentOption[1]

            if v91 == '...' then
                u23('Please choose a toggle.')
            else
                local v92 = u57[v91]

                if v92 then
                    if v92.CurrentValue ~= true then
                        v92:Set(true)
                    else
                        v92:Set(false)
                    end
                end
            end
        end,
    })
    _Player:CreateKeybind({
        Name = 'Keybind 4',
        CurrentKeybind = 'H',
        HoldToInteract = false,
        Flag = 'Keybind4',
        Callback = function(_)
            local v93 = u84.CurrentOption[1]

            if v93 == '...' then
                u23('Please choose a toggle.')
            else
                local v94 = u57[v93]

                if v94 then
                    if v94.CurrentValue ~= true then
                        v94:Set(true)
                    else
                        v94:Set(false)
                    end
                end
            end
        end,
    })
    _Player:CreateKeybind({
        Name = 'Keybind 5',
        CurrentKeybind = 'J',
        HoldToInteract = false,
        Flag = 'Keybind5',
        Callback = function(_)
            local v95 = u85.CurrentOption[1]

            if v95 == '...' then
                u23('Please choose a toggle.')
            else
                local v96 = u57[v95]

                if v96 then
                    if v96.CurrentValue ~= true then
                        v96:Set(true)
                    else
                        v96:Set(false)
                    end
                end
            end
        end,
    })
    _Player:CreateKeybind({
        Name = 'Keybind 6',
        CurrentKeybind = 'L',
        HoldToInteract = false,
        Flag = 'Keybind6',
        Callback = function(_)
            local v97 = u86.CurrentOption[1]

            if v97 == '...' then
                u23('Please choose a toggle.')
            else
                local v98 = u57[v97]

                if v98 then
                    if v98.CurrentValue ~= true then
                        v98:Set(true)
                    else
                        v98:Set(false)
                    end
                end
            end
        end,
    })
    _Player:CreateSection('Buttons')
    _Player:CreateButton({
        Name = 'Spawn Ball',
        Callback = function()
            local _Remotes = _ReplicatedStorage:FindFirstChild('Remotes')
            local v100 = _Remotes and _Remotes:FindFirstChild('PlayerAction')

            if v100 then
                v100:FireServer('SpawnBall', 'Spawn')
            end
        end,
    })
    _Player:CreateButton({
        Name = 'Join Random Frontrows',
        Callback = function()
            local v101 = _ReplicatedStorage:FindFirstChild('Remotes') and _ReplicatedStorage:FindFirstChild('Pickups')

            if v101 then
                local v102 = u78.CurrentOption[1]

                if v102 == '...' then
                    u23('Please pick a team.')
                elseif v102 == 'Red Team' then
                    for v103 = 2, 4 do
                        v101:FireServer('JoinTeam', {
                            teamName = 'RedPlayers',
                            position = v103,
                        })
                    end
                elseif v102 == 'Blue Team' then
                    for v104 = 2, 4 do
                        v101:FireServer('JoinTeam', {
                            teamName = 'BluePlayers',
                            position = v104,
                        })
                    end
                end
            end
        end,
    })
    _Player:CreateButton({
        Name = 'Join Random Backrows',
        Callback = function()
            local _Remotes2 = _ReplicatedStorage:FindFirstChild('Remotes')
            local v106 = _Remotes2 and _Remotes2:FindFirstChild('Pickups')

            if v106 then
                local v107 = u78.CurrentOption[1]
                local v108 = {1, 5, 6}

                if v107 == '...' then
                    u23('Please pick a team.')
                elseif v107 == 'Red Team' then
                    local v109, v110, v111 = ipairs(v108)

                    while true do
                        local v112

                        v111, v112 = v109(v110, v111)

                        if v111 == nil then
                            break
                        end

                        v106:FireServer('JoinTeam', {
                            teamName = 'RedPlayers',
                            position = v112,
                        })
                    end
                elseif v107 == 'Blue Team' then
                    local v113, v114, v115 = ipairs(v108)

                    while true do
                        local v116

                        v115, v116 = v113(v114, v115)

                        if v115 == nil then
                            break
                        end

                        v106:FireServer('JoinTeam', {
                            teamName = 'BluePlayers',
                            position = v116,
                        })
                    end
                end
            end
        end,
    })
    _Player:CreateSection('Toggles')

    u57.DisableCollisions = _Player:CreateToggle({
        Name = 'Disable Collisions (May lag)',
        CurrentValue = false,
        Flag = 'Toggle5',
        Callback = function(p117)
            if u33 then
                u33:Disconnect()
            end
            if p117 then
                u33 = _RunService.Stepped:Connect(function()
                    local v118 = _Players
                    local v119, v120, v121 = pairs(v118:GetPlayers())

                    while true do
                        local v122

                        v121, v122 = v119(v120, v121)

                        if v121 == nil then
                            break
                        end
                        if v122 ~= _LocalPlayer and v122.Character then
                            local v123, v124, v125 = pairs(v122.Character:GetDescendants())

                            while true do
                                local v126

                                v125, v126 = v123(v124, v125)

                                if v125 == nil then
                                    break
                                end
                                if v126:IsA('BasePart') then
                                    v126.CanCollide = false
                                end
                            end
                        end
                    end
                end)
            end
        end,
    })
    u57.RotateOnAir = _Player:CreateToggle({
        Name = 'Rotate On Air',
        CurrentValue = false,
        Flag = 'Toggle6',
        Callback = function(p127)
            if u34 then
                u34:Disconnect()
            end

            local _Character = _LocalPlayer.Character
            local u129 = _Character and (p127 and _Character:FindFirstChildOfClass('Humanoid'))

            if u129 then
                u34 = _RunService.Stepped:Connect(function()
                    u129.AutoRotate = true
                end)
            end
        end,
    })
    u57.ModifySpikeAngle = _Player:CreateToggle({
        Name = 'Modify Spike Angle',
        CurrentValue = false,
        Flag = 'Toggle7',
        Callback = function(p130)
            if u35 then
                u35:Disconnect()
            end

            local _Character2 = _LocalPlayer.Character

            if _Character2 then
                if p130 then
                    local _Tilt = u32(_Character2):FindFirstChild('Tilt')

                    if _Tilt then
                        u35 = _RunService.Heartbeat:Connect(function()
                            _Tilt.P = u47
                        end)
                    end
                else
                    local _Tilt2 = u32(_Character2):FindFirstChild('Tilt')

                    if _Tilt2 then
                        _Tilt2.P = 3000
                    end
                end
            end
        end,
    })
    u57.ModifyTilt = _Player:CreateToggle({
        Name = 'Modify Tilt',
        CurrentValue = false,
        Flag = 'Toggle8',
        Callback = function(p134)
            if u36 then
                u36:Disconnect()
            end

            local _Character3 = _LocalPlayer.Character

            if _Character3 then
                if p134 then
                    local _Tilt3 = u32(_Character3):FindFirstChild('Tilt')

                    if _Tilt3 then
                        u36 = _RunService.Heartbeat:Connect(function()
                            _Tilt3.D = u48
                        end)
                    end
                else
                    local _Tilt4 = u32(_Character3):FindFirstChild('Tilt')

                    if _Tilt4 then
                        _Tilt4.D = 500
                    end
                end
            end
        end,
    })
    u57.BoomJump = _Player:CreateToggle({
        Name = 'Boom Jump',
        CurrentValue = false,
        Flag = 'Toggle9',
        Callback = function(p138)
            if u37 then
                u37:Disconnect()
            end
            if u38 then
                u38:Disconnect()
            end

            local _Character4 = _LocalPlayer.Character
            local _PlayerGui = _LocalPlayer.PlayerGui

            if _Character4 and _PlayerGui then
                local _Humanoid = _Character4:FindFirstChildOfClass('Humanoid')
                local _ControlsHints = _PlayerGui:FindFirstChild('HUD'):FindFirstChild('Hints'):FindFirstChild('ControlsHints')

                if p138 then
                    u57.CustomJP:Set(false)

                    _Humanoid.UseJumpPower = false
                    _Humanoid.JumpHeight = 14.5

                    if _ControlsHints:FindFirstChild('Jump') then
                        _ControlsHints:FindFirstChild('Jump'):FindFirstChild('TextLabel').Text = 'BOOM JUMP'
                    end

                    u37 = _Humanoid.Jumping:Connect(function(p143)
                        if p143 then
                            task.spawn(function()
                                local _LowerTorso = _Character4:FindFirstChild('LowerTorso')
                                local _UpperTorso = _Character4:FindFirstChild('UpperTorso')
                                local _LeftFoot = _Character4:FindFirstChild('LeftFoot')

                                if not _LowerTorso:FindFirstChild('NHR_Effect') then
                                    u67()
                                end

                                _LowerTorso:FindFirstChild('NHR_Effect').Position = Vector3.new(_LowerTorso.Position.X, _LeftFoot.Position.Y, _LowerTorso.Position.Z)

                                _UpperTorso:FindFirstChild('NHR_Sound'):Play()

                                local v147, v148, v149 = pairs(_LowerTorso:FindFirstChild('NHR_Effect'):GetDescendants())

                                while true do
                                    local v150

                                    v149, v150 = v147(v148, v149)

                                    if v149 == nil then
                                        break
                                    end
                                    if v150:IsA('ParticleEmitter') then
                                        local v151 = _TweenService:Create(v150, u30, {Brightness = 0})

                                        v151:Cancel()

                                        v150.Brightness = 1

                                        v150:Emit(5)
                                        v151:Play()
                                        v151.Completed:Connect(function()
                                            _LowerTorso:FindFirstChild('NHR_Effect'):FindFirstChild('Main'):FindFirstChild('Smoke2').Transparency = NumberSequence.new(1)
                                        end)
                                    end
                                end
                            end)
                        end
                    end)

                    u23('The effects are just client-sided.')
                else
                    _Humanoid.UseJumpPower = true
                    _Humanoid.JumpHeight = 0

                    if _ControlsHints:FindFirstChild('Jump') then
                        _ControlsHints:FindFirstChild('Jump'):FindFirstChild('TextLabel').Text = 'JUMP'
                    end
                end
            end
        end,
    })
    u57.CustomJP = _Player:CreateToggle({
        Name = 'Custom Jump Power',
        CurrentValue = false,
        Flag = 'Toggle10',
        Callback = function(p152)
            if u38 then
                u38:Disconnect()
            end

            local _Character5 = _LocalPlayer.Character

            if _Character5 then
                if p152 then
                    if u37 then
                        u37:Disconnect()
                    end

                    u57.BoomJump:Set(false)

                    local _Humanoid2 = _Character5:FindFirstChildOfClass('Humanoid')

                    if _Humanoid2 then
                        _Humanoid2.UseJumpPower = false
                        u38 = _RunService.Heartbeat:Connect(function()
                            _Humanoid2.JumpHeight = u49
                        end)
                    end
                else
                    local _Humanoid3 = _Character5:FindFirstChildOfClass('Humanoid')

                    if _Humanoid3 then
                        _Humanoid3.UseJumpPower = true
                        _Humanoid3.JumpHeight = 0
                    end
                end
            end
        end,
    })
    u57.Speedhack = _Player:CreateToggle({
        Name = 'Speedhack',
        CurrentValue = false,
        Flag = 'Toggle11',
        Callback = function(p156)
            if u39 then
                u39:Disconnect()
            end

            local _Character6 = _LocalPlayer.Character

            if _Character6 and p156 then
                local u158 = u32(_Character6)
                local _Humanoid4 = _Character6:FindFirstChildOfClass('Humanoid')

                if _Humanoid4 then
                    u39 = _RunService.Heartbeat:Connect(function()
                        u158.CFrame = u158.CFrame + _Humanoid4.MoveDirection * u50
                    end)
                end
            end
        end,
    })
    u57.InfiniteStamina = _Player:CreateToggle({
        Name = 'Infinite Stamina',
        CurrentValue = false,
        Flag = 'Toggle12',
        Callback = function(p160)
            if u46 then
                u46:Disconnect()
            end

            local _Character7 = _LocalPlayer.Character
            local _PlayerGui2 = _LocalPlayer.PlayerGui

            if _Character7 then
                local _CharacterScript = _Character7:FindFirstChild('CharacterScript')
                local v164 = _CharacterScript and _CharacterScript:FindFirstChild('CharacterActions')

                if v164 then
                    task.spawn(function()
                        if p160 then
                            u23("If it gave a callback error, that means your executor doesn't support it.")
                        end
                    end)

                    local u165 = require(v164)

                    if table.find(u165, 'State') and table.find(u165.State, 'Stamina') then
                        if p160 then
                            u46 = _RunService.Heartbeat:Connect(function()
                                u165.State.Stamina = 10
                            end)

                            if _PlayerGui2:FindFirstChild('HUD') then
                                local _HUD = _PlayerGui2:FindFirstChild('HUD')

                                if _HUD:FindFirstChild('Bars') then
                                    local _Bars = _HUD:FindFirstChild('Bars')

                                    if _Bars:FindFirstChild('Stamina') then
                                        local _Stamina = _Bars:FindFirstChild('Stamina')

                                        if _Stamina:FindFirstChild('Progress') then
                                            _Stamina:FindFirstChild('Progress').Size = UDim2.fromScale(1, 1)
                                        end
                                    end
                                end
                            end
                        else
                            u165.State.Stamina = 10

                            if _PlayerGui2:FindFirstChild('HUD') then
                                local _HUD2 = _PlayerGui2:FindFirstChild('HUD')

                                if _HUD2:FindFirstChild('Bars') then
                                    local _Bars2 = _HUD2:FindFirstChild('Bars')

                                    if _Bars2:FindFirstChild('Stamina') then
                                        local _Stamina2 = _Bars2:FindFirstChild('Stamina')

                                        if _Stamina2:FindFirstChild('Progress') then
                                            _Stamina2:FindFirstChild('Progress').Size = UDim2.fromScale(1, 1)
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end,
    })
    u57.AimWhereCameraLooks = _Player:CreateToggle({
        Name = 'Aim Where Camera Looks',
        CurrentValue = false,
        Flag = 'Toggle13',
        Callback = function(p172)
            if u40 then
                u40:Disconnect()
            end

            local _Character8 = _LocalPlayer.Character

            if _Character8 and p172 then
                local u174 = u32(_Character8)
                local _Humanoid5 = _Character8:FindFirstChildOfClass('Humanoid')

                if _Humanoid5 then
                    u40 = _UserInputService.JumpRequest:Connect(function()
                        if _Humanoid5.AutoRotate then
                            local _LookVector = _Workspace.CurrentCamera.CFrame.LookVector

                            u174.CFrame = CFrame.new(u174.Position, u174.Position + Vector3.new(_LookVector.X, 0, _LookVector.Z))
                        end
                    end)
                end
            end
        end,
    })
    u57.PredictBallLand = _Player:CreateToggle({
        Name = 'Predict Ball Land',
        CurrentValue = false,
        Flag = 'Toggle14',
        Callback = function(p177)
            if u41 then
                u41:Disconnect()
            end

            local function u183(p178, p179, p180)
                local v181 = (-p179 + math.sqrt(p179 * p179 - 4 * p178 * p180)) / (2 * p178)
                local v182 = (-p179 - math.sqrt(p179 * p179 - 4 * p178 * p180)) / (2 * p178)

                if v181 < v182 then
                    return v182
                else
                    return v181
                end
            end
            local function u187(p184, p185)
                local v186 = u183(0.5 * -_Workspace.Gravity, p184.Y, p185.Y)

                return p185 + Vector3.new(p184.x, 0, p184.Z) * v186 + Vector3.new(0, -p185.Y, 0)
            end

            if p177 then
                u41 = _RunService.Stepped:Connect(function()
                    local v188 = _Workspace
                    local v189, v190, v191 = pairs(v188:GetChildren())

                    while true do
                        local v192

                        v191, v192 = v189(v190, v191)

                        if v191 == nil then
                            break
                        end
                        if v192.Name == 'Ball' and (v192:FindFirstChild('BallPart') and v192:FindFirstChild('Velocity')) then
                            if v192:FindFirstChild('NHR_Part') then
                                if v192:FindFirstChild('Marker') then
                                    v192:FindFirstChild('NHR_Part'):Destroy()
                                else
                                    v192:FindFirstChild('NHR_Part').CFrame = CFrame.new(u187(v192:FindFirstChild('Velocity').Value, v192:FindFirstChild('BallPart').Position))
                                end
                            elseif not v192:FindFirstChild('Marker') then
                                local _Part3 = Instance.new('Part')

                                _Part3.Name = 'NHR_Part'
                                _Part3.Parent = v192
                                _Part3.CanCollide = false
                                _Part3.Anchored = true
                                _Part3.Size = Vector3.new(3, 3, 3)
                                _Part3.CFrame = CFrame.new(u187(v192:FindFirstChild('Velocity').Value, v192:FindFirstChild('BallPart').Position))
                                _Part3.Shape = Enum.PartType.Ball
                                _Part3.Material = Enum.Material.SmoothPlastic
                                _Part3.CastShadow = false
                                _Part3.Color = Color3.fromRGB(255, 0, 0)
                                _Part3.Transparency = 0.5
                            end
                        end
                    end
                end)
            else
                local v194 = _Workspace
                local v195, v196, v197 = pairs(v194:GetChildren())

                while true do
                    local v198

                    v197, v198 = v195(v196, v197)

                    if v197 == nil then
                        break
                    end
                    if v198.Name == 'Ball' and v198:FindFirstChild('NHR_Part') then
                        v198:FindFirstChild('NHR_Part'):Destroy()
                    end
                end
            end
        end,
    })
    u57.AutoAimToCenterOfTheCourt = _Player:CreateToggle({
        Name = 'Auto Aim To Center Of The Court',
        CurrentValue = false,
        Flag = 'Toggle15',
        Callback = function(p199)
            if u42 then
                u42:Disconnect()
            end

            local _Character9 = _LocalPlayer.Character

            if _Character9 and p199 then
                u32(_Character9)

                u42 = _RunService.Stepped:Connect(function()
                    local _Position = _Character9.PrimaryPart.Position
                    local _Position2 = _Part.Position
                    local v203 = Vector3.new(_Position2.X, _Position2.Y, _Position2.Z)

                    _Character9:PivotTo((CFrame.new(_Position, v203)))
                end)
            end
        end,
    })
    u57.ChangeHipheight = _Player:CreateToggle({
        Name = 'Change Hipheight',
        CurrentValue = false,
        Flag = 'Toggle16',
        Callback = function(p204)
            if u43 then
                u43:Disconnect()
            end

            local _Character10 = _LocalPlayer.Character

            if _Character10 then
                if p204 then
                    local _Humanoid6 = _Character10:FindFirstChildOfClass('Humanoid')

                    if _Humanoid6 then
                        u43 = _RunService.Heartbeat:Connect(function()
                            _Humanoid6.HipHeight = u51
                        end)
                    end
                else
                    local _Humanoid7 = _Character10:FindFirstChildOfClass('Humanoid')

                    if _Humanoid7 then
                        _Humanoid7.HipHeight = 2
                    end
                end
            end
        end,
    })
    u57.AutoAction = _Player:CreateToggle({
        Name = 'Auto Action',
        CurrentValue = false,
        Flag = 'Toggle17',
        Callback = function(p208)
            if u44 then
                u44:Disconnect()
            end

            local function u214(p209, p210, p211)
                local v212 = (-p210 + math.sqrt(p210 * p210 - 4 * p209 * p211)) / (2 * p209)
                local v213 = (-p210 - math.sqrt(p210 * p210 - 4 * p209 * p211)) / (2 * p209)

                if v212 < v213 then
                    return v213
                else
                    return v212
                end
            end
            local function u218(p215, p216)
                local v217 = u214(0.5 * -_Workspace.Gravity, p215.Y, p216.Y)

                return p216 + Vector3.new(p215.x, 0, p215.Z) * v217 + Vector3.new(0, -p216.Y, 0)
            end

            if p208 then
                if u45 then
                    u45:Disconnect()
                end

                u57.AlwaysAction:Set(false)

                local u219 = u79.CurrentOption[1]
                local _Character11 = _LocalPlayer.Character
                local _PlayerGui3 = _LocalPlayer.PlayerGui

                if _Character11 and _PlayerGui3 then
                    if u219 == '...' then
                        u23('Please choose an action.')
                        u57.AutoAction:Set(false)
                    else
                        local u222 = u32(_Character11)
                        local _Humanoid8 = _Character11:FindFirstChildOfClass('Humanoid')
                        local v224 = _Humanoid8
                        local u225 = _Humanoid8.FindFirstChildOfClass(v224, 'Animator')
                        local _Available = _PlayerGui3:FindFirstChild('HUD').MainFrame.MenuDisplay.Cosmetics.Animations.Holder.Available
                        local u227 = true

                        u44 = _RunService.RenderStepped:Connect(function()
                            u219 = u79.CurrentOption[1]

                            local v228 = _Workspace
                            local v229, v230, v231 = pairs(v228:GetChildren())

                            while true do
                                local v232

                                v231, v232 = v229(v230, v231)

                                if v231 == nil then
                                    break
                                end
                                if v232.Name == 'Ball' and (v232:FindFirstChild('BallPart') and not v232:FindFirstChild('Marker')) then
                                    local v233 = _LocalPlayer:DistanceFromCharacter(v232:FindFirstChild('BallPart').Position)

                                    if u219 ~= 'Bumping' then
                                        if u219 ~= 'Setting' then
                                            if u219 ~= 'Spiking' then
                                                if u219 == 'Diving' and (v233 <= u55 and (_Humanoid8.FloorMaterial ~= Enum.Material.Air and u227)) then
                                                    u227 = false

                                                    local v234 = u218(v232:FindFirstChild('Velocity').Value, v232:FindFirstChild('BallPart').Position)
                                                    local u235 = _PlayerGui3:FindFirstChild('HUD').MainFrame.MenuDisplay.Keybinds.KeybindsFrame.Keyboard.Dive.BindSelect.Text or Enum.KeyCode.Three

                                                    u222.CFrame = CFrame.lookAt(u222.Position, Vector3.new(v234.X, u222.Position.Y, v234.Z))

                                                    task.spawn(function()
                                                        _VirtualInputManager:SendKeyEvent(true, u235, false, game)
                                                        task.wait(0.1)
                                                        _VirtualInputManager:SendKeyEvent(false, u235, false, game)
                                                    end)
                                                    task.wait(1)

                                                    u227 = true
                                                end
                                            elseif v233 <= u54 and (_Humanoid8.FloorMaterial == Enum.Material.Air and u227) then
                                                u227 = false

                                                local _Selected = _Available:FindFirstChild('Spike'):FindFirstChild('Selected')
                                                local u237 = u225:LoadAnimation((_ReplicatedStorage:FindFirstChild('Assets'):FindFirstChild('Animations'):FindFirstChild('Spike'):FindFirstChild(_Selected.Text):FindFirstChild('Spike')))

                                                u237.Stopped:Once(function()
                                                    u227 = true

                                                    u237:Stop()
                                                end)
                                                _ReplicatedStorage:FindFirstChild('Remotes'):FindFirstChild('PlayerAction'):FireServer('Spiking')

                                                local v238 = u237

                                                u237.Play(v238)
                                            end
                                        elseif v233 <= u53 and u227 then
                                            u227 = false

                                            local u239 = u225:LoadAnimation((_ReplicatedStorage:FindFirstChild('Assets'):FindFirstChild('Animations'):FindFirstChild('Set'):FindFirstChild('Default'):FindFirstChild('Front')))

                                            u239.Stopped:Once(function()
                                                u227 = true

                                                u239:Stop()
                                            end)
                                            _ReplicatedStorage:FindFirstChild('Remotes'):FindFirstChild('PlayerAction'):FireServer('Setting')

                                            local v240 = u239

                                            u239.Play(v240)
                                        end
                                    elseif v233 <= u52 and (_Humanoid8.FloorMaterial ~= Enum.Material.Air and u227) then
                                        u227 = false

                                        local _Selected2 = _Available:FindFirstChild('Receive'):FindFirstChild('Selected')
                                        local u242 = u225:LoadAnimation((_ReplicatedStorage:FindFirstChild('Assets'):FindFirstChild('Animations'):FindFirstChild('Receive'):FindFirstChild(_Selected2.Text)))

                                        u242.Stopped:Once(function()
                                            u227 = true

                                            u242:Stop()
                                        end)
                                        _ReplicatedStorage:FindFirstChild('Remotes'):FindFirstChild('PlayerAction'):FireServer('Receiving')

                                        local v243 = u242

                                        u242.Play(v243)
                                    end
                                end
                            end
                        end)
                    end
                end
            end
        end,
    })
    u57.AlwaysAction = _Player:CreateToggle({
        Name = 'Always Action',
        CurrentValue = false,
        Flag = 'Toggle18',
        Callback = function(p244)
            if u45 then
                u45:Disconnect()
            end
            if p244 then
                if u44 then
                    u44:Disconnect()
                end

                u57.AutoAction:Set(false)

                local u245 = u80.CurrentOption[1]

                if u245 == '...' then
                    u23('Please pick an action.')
                    u57.AlwaysAction:Set(false)
                else
                    local u246 = true
                    local _Character12 = _LocalPlayer.Character

                    if _Character12 then
                        _Character12:FindFirstChildOfClass('Humanoid'):FindFirstChildOfClass('Animator')

                        u45 = _RunService.Stepped:Connect(function()
                            u245 = u80.CurrentOption[1]

                            if u246 then
                                u246 = false

                                if u245 ~= 'Bumping' then
                                    _ReplicatedStorage:FindFirstChild('Remotes'):FindFirstChild('PlayerAction'):FireServer(u245)
                                else
                                    _ReplicatedStorage:FindFirstChild('Remotes'):FindFirstChild('PlayerAction'):FireServer('Receiving')
                                end

                                task.wait(0.5)

                                u246 = true
                            end
                        end)

                        u23("It's now running, but it doesn't play the animations.")
                    end
                end
            end
        end,
    })
    u57.Waypoint = _Player:CreateToggle({
        Name = 'Waypoint',
        CurrentValue = false,
        Flag = 'Toggle19',
        Callback = function(p248)
            local _Character13 = _LocalPlayer.Character
            local v250 = _Character13 and u32(_Character13)

            if v250 then
                if p248 then
                    u56 = Instance.new('Part')
                    u56.Name = 'NHR_TpPart'
                    u56.Parent = v250
                    u56.Transparency = 0.5
                    u56.Size = Vector3.new(1, 1, 1)
                    u56.Material = Enum.Material.SmoothPlastic
                    u56.Anchored = true
                    u56.CanCollide = false
                    u56.CanQuery = false
                    u56.CanTouch = false
                    u56.CFrame = v250.CFrame

                    local _SelectionBox = Instance.new('SelectionBox')

                    _SelectionBox.Parent = u56
                    _SelectionBox.Adornee = u56
                    _SelectionBox.LineThickness = 0.05
                elseif u56 then
                    v250.CFrame = u56.CFrame

                    task.wait()
                    u56:Destroy()
                end
            end
        end,
    })

    _Player:CreateSection('Sliders')
    _Player:CreateSlider({
        Name = 'Spike Angle',
        Range = {1, 4},
        Increment = 0.1,
        Suffix = 'Angle',
        CurrentValue = 1,
        Flag = 'Slider1',
        Callback = function(p252)
            u47 = 3000 * p252
        end,
    })
    _Player:CreateSlider({
        Name = 'Tilt Smoothness',
        Range = {1, 10},
        Increment = 0.1,
        Suffix = 'Smooth',
        CurrentValue = 1,
        Flag = 'Slider2',
        Callback = function(p253)
            u48 = 500 / p253
        end,
    })
    _Player:CreateSlider({
        Name = 'Jump Power',
        Range = {11, 50},
        Increment = 0.1,
        Suffix = 'Power',
        CurrentValue = 11,
        Flag = 'Slider3',
        Callback = function(p254)
            u49 = p254
        end,
    })
    _Player:CreateSlider({
        Name = 'Player Speed',
        Range = {0.1, 1},
        Increment = 0.1,
        Suffix = 'Speed',
        CurrentValue = 0.1,
        Flag = 'Slider4',
        Callback = function(p255)
            u50 = p255
        end,
    })
    _Player:CreateSlider({
        Name = 'Hipheight',
        Range = {2, 10},
        Increment = 0.1,
        Suffix = 'Height',
        CurrentValue = 2,
        Flag = 'Slider5',
        Callback = function(p256)
            u51 = p256
        end,
    })
    _Player:CreateSlider({
        Name = 'Auto Bump Distance',
        Range = {1, 20},
        Increment = 0.1,
        Suffix = 'Distance',
        CurrentValue = 8,
        Flag = 'Slider6',
        Callback = function(p257)
            u52 = p257
        end,
    })
    _Player:CreateSlider({
        Name = 'Auto Set Distance',
        Range = {1, 20},
        Increment = 0.1,
        Suffix = 'Distance',
        CurrentValue = 6,
        Flag = 'Slider7',
        Callback = function(p258)
            u53 = p258
        end,
    })
    _Player:CreateSlider({
        Name = 'Auto Spike Distance',
        Range = {1, 20},
        Increment = 0.1,
        Suffix = 'Distance',
        CurrentValue = 5,
        Flag = 'Slider8',
        Callback = function(p259)
            u54 = p259
        end,
    })
    _Player:CreateSlider({
        Name = 'Auto Dive Distance',
        Range = {1, 20},
        Increment = 0.1,
        Suffix = 'Distance',
        CurrentValue = 10,
        Flag = 'Slider9',
        Callback = function(p260)
            u55 = p260
        end,
    })
end

local v262, v263, v264 = pairs(v4.Main)
local u265 = u10
local v266 = u12
local v267 = false

while true do
    local v268

    v264, v268 = v262(v263, v264)

    if v264 == nil then
        break
    end
    if game.PlaceId == v268 then
        v267 = true

        break
    end
end

if v267 then
    v29('\u{2705}')
    v261()
elseif game.PlaceId ~= v4[1] then
    v29('\u{274c}')
    v25:CreateLabel('Unknown place, please join the game.')
else
    v29('\u{2705}')
    v25:CreateLabel('Please join queue or 6v6.')
end

local _GUI = v266:CreateTab('GUI')

_GUI:CreateSection('Quick Access')
_GUI:CreateButton({
    Name = 'Destroy GUI',
    Callback = function()
        pcall(function()
            u265:Destroy()
        end)
    end,
})

if v5 then
    u265:LoadConfiguration()
end
