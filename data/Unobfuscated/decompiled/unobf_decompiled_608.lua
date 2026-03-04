
local v1, u2 = pcall(function()
    return loadstring(game:HttpGet('https://github.com/Footagesus/WindUI/releases/latest/download/main.lua'))()
end)

if v1 then
    local _Players = game:GetService('Players')
    local _RunService = game:GetService('RunService')
    local _UserInputService = game:GetService('UserInputService')
    local _Workspace = game:GetService('Workspace')
    local _Lighting = game:GetService('Lighting')
    local _ReplicatedStorage = game:GetService('ReplicatedStorage')
    local _SoundService = game:GetService('SoundService')
    local _LocalPlayer = _Players.LocalPlayer
    local u11 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
    local _Humanoid = u11:WaitForChild('Humanoid')
    local _HumanoidRootPart = u11:WaitForChild('HumanoidRootPart')
    local u14 = {
        speedEnabled = false,
        speedValue = 16,
        moonLightSpeedBoost = 0,
        noclip = false,
        unlockJump = false,
        autoHP = false,
        targetHP = 100,
        espEnabled = false,
        espDoors = false,
        espKeys = false,
        espLever = false,
        espWardrobe = false,
        espNormalDoor = false,
        espDupeDoor = false,
        espLockedChest = false,
        espChest = false,
        espSmoothie = false,
        espDeerGod = false,
        espRipper = false,
        espRebound = false,
        espRush = false,
        espSilence = false,
        espCease = false,
        espAmbush = false,
        espA60Hardcore = false,
        espFrostbite = false,
        espBrightness = 0.7,
        lastJumpTime = 0,
        lastKillClick = 0,
        lastKillClickTime = 0,
        fullbrightEnabled = false,
        autoDeleteEntities = false,
        autoDeleteEyes = false,
        espUpdateInterval = 0.05,
        lastEspUpdate = 0,
        notifyRush = false,
        notifyRipper = false,
        notifyCease = false,
        notifyRebound = false,
        notifyDeerGod = false,
        notifySilence = false,
        notifyAmbush = false,
        notifyA60Hardcore = false,
        notifyFrostbite = false,
        notifyAll = false,
        entityStates = {
            Rush = {
                exists = false,
                lastNotified = 0,
                instance = nil,
            },
            Ripper = {
                exists = false,
                lastNotified = 0,
                instance = nil,
            },
            Cease = {
                exists = false,
                lastNotified = 0,
                instance = nil,
            },
            Rebound = {
                exists = false,
                lastNotified = 0,
                instance = nil,
            },
            DeerGod = {
                exists = false,
                lastNotified = 0,
                instance = nil,
            },
            Silence = {
                exists = false,
                lastNotified = 0,
                instance = nil,
            },
            Ambush = {
                exists = false,
                lastNotified = 0,
                instance = nil,
            },
            A60Hardcore = {
                exists = false,
                lastNotified = 0,
                instance = nil,
            },
            Frostbite = {
                exists = false,
                lastNotified = 0,
                instance = nil,
            },
        },
        targetDurationEnabled = false,
        targetDistanceEnabled = false,
        targetDistance = 5,
        wardrobeDistanceEnabled = false,
        wardrobeDistance = 5,
        lastWardrobeUpdate = 0,
        lastDresserUpdate = 0,
        lastInteractionUpdate = 0,
        lastKeyUpdate = 0,
        outlineBrightness = 20,
        maxDresserDistanceEnabled = false,
        maxKeyDistanceEnabled = false,
        entitySoundEnabled = false,
    }
    local _Brightness = _Lighting.Brightness
    local _OutdoorAmbient = _Lighting.OutdoorAmbient
    local u17 = _Lighting:FindFirstChild('ColorCorrection') and ({
        Brightness = _Lighting.ColorCorrection.Brightness,
        Contrast = _Lighting.ColorCorrection.Contrast,
        Saturation = _Lighting.ColorCorrection.Saturation,
        TintColor = _Lighting.ColorCorrection.TintColor,
    } or nil) or nil

    u2:AddTheme({
        Name = 'PrycGreen',
        Accent = '#1a3c34',
        Outline = '#a3e635',
        Text = '#e6fffa',
        Placeholder = '#4a7043',
        Background = '#0a1f1a',
        Button = '#2e7d32',
        Icon = '#81c784',
    })

    local v18 = u2:CreateWindow({
        Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}Pryc Hub\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
        Size = UDim2.new(0, 700, 0, 600),
        Position = UDim2.new(0.5, -350, 0.5, -300),
        Blur = true,
        Transparent = true,
        Transparency = 0.2,
        Theme = 'PrycGreen',
        CornerRadius = 10,
        Shadow = true,
        Animation = {
            Open = {
                Type = 'FadeIn',
                Duration = 0.3,
            },
            TabSwitch = {
                Type = 'Slide',
                Duration = 0.2,
            },
        },
    })

    if v18 then
        local u19 = {
            'rbxassetid://1847269119',
            'rbxassetid://130421410253633',
            'rbxassetid://1835274270',
            'rbxassetid://132177567959178',
            'rbxassetid://108494214109378',
            'rbxassetid://131861323885359',
        }

        spawn(function()
            wait(0.5)

            local _Sound = Instance.new('Sound')

            _Sound.SoundId = u19[math.random(1, #u19)]
            _Sound.Volume = 1
            _Sound.Parent = _SoundService

            local v21 = _Sound

            _Sound.Play(v21)
            _Sound.Ended:Connect(function()
                _Sound:Destroy()
            end)
        end)

        local function u23()
            local _Sound2 = Instance.new('Sound')

            _Sound2.SoundId = 'rbxassetid://122926057446151'
            _Sound2.Volume = 0.5
            _Sound2.Parent = _SoundService

            _Sound2:Play()
            game.Debris:AddItem(_Sound2, 2)
        end
        local function u25()
            if u14.entitySoundEnabled then
                for _ = 1, 3 do
                    local _Sound3 = Instance.new('Sound')

                    _Sound3.SoundId = 'rbxassetid://73209036495953'
                    _Sound3.Volume = 0.8
                    _Sound3.Parent = _SoundService

                    _Sound3:Play()
                    game.Debris:AddItem(_Sound3, 2)
                    wait(0.5)
                end
            end
        end
        local function u28(p26, p27)
            u2:Notify({
                Title = p26 .. ' - ' .. p27,
                Text = '',
                Duration = 8,
                BackgroundColor = Color3.fromRGB(10, 31, 26),
                BorderColor = Color3.fromRGB(163, 230, 53),
            })
            u25()
        end

        local v29 = v18:Tab({
            Title = 'Main',
            Icon = 'settings',
            Color = Color3.fromRGB(46, 125, 50),
        })

        v29:Section({
            Title = 'Basic Functions',
            BackgroundColor = Color3.fromRGB(10, 31, 26),
            BorderColor = Color3.fromRGB(46, 125, 50),
            Padding = 10,
        })
        v29:Toggle({
            Title = 'Speed',
            Value = false,
            Callback = function(p30)
                u23()

                u14.speedEnabled = p30

                if _Humanoid:IsDescendantOf(game) then
                    _Humanoid.WalkSpeed = p30 and u14.speedValue or 16
                end
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        v29:Slider({
            Title = 'Speed Value',
            Value = {
                Min = 1,
                Max = 100,
                Default = 16,
            },
            Callback = function(p31)
                u23()

                u14.speedValue = p31

                if u14.speedEnabled and _Humanoid:IsDescendantOf(game) then
                    _Humanoid.WalkSpeed = p31
                end
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            SliderColor = Color3.fromRGB(46, 125, 50),
        })
        _RunService.Heartbeat:Connect(function()
            if _Humanoid:IsDescendantOf(game) then
                _Humanoid.WalkSpeed = (u14.speedEnabled and u14.speedValue or 16) + u14.moonLightSpeedBoost
            end
        end)
        v29:Toggle({
            Title = 'Noclip',
            Value = false,
            Callback = function(p32)
                u23()

                u14.noclip = p32
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        _RunService.Stepped:Connect(function()
            if u14.noclip and u11:IsDescendantOf(game) then
                local v33 = u11
                local v34, v35, v36 = pairs(v33:GetDescendants())

                while true do
                    local v37

                    v36, v37 = v34(v35, v36)

                    if v36 == nil then
                        break
                    end
                    if v37:IsA('BasePart') then
                        v37.CanCollide = false
                    end
                end
            end
        end)
        v29:Toggle({
            Title = 'Unlock Jump (PC only)',
            Value = false,
            Callback = function(p38)
                u23()

                u14.unlockJump = p38

                if _Humanoid:IsDescendantOf(game) then
                    if p38 then
                        _Humanoid.JumpPower = 20
                        _Humanoid.UseJumpPower = true
                        game:GetService('StarterPlayer').JumpHeight = 7.2
                    else
                        _Humanoid.JumpPower = 0
                        _Humanoid.UseJumpPower = false
                        game:GetService('StarterPlayer').JumpHeight = 0
                    end
                end
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        _UserInputService.JumpRequest:Connect(function()
            if u14.unlockJump and _Humanoid:IsDescendantOf(game) then
                local v39 = tick()

                if v39 - u14.lastJumpTime >= 0.5 then
                    if _Humanoid:GetState() ~= Enum.HumanoidStateType.Jumping and _Humanoid:GetState() ~= Enum.HumanoidStateType.Freefall then
                        local _BodyVelocity = Instance.new('BodyVelocity')

                        _BodyVelocity.MaxForce = Vector3.new(0, math.huge, 0)
                        _BodyVelocity.Velocity = Vector3.new(0, 20, 0)
                        _BodyVelocity.Parent = _HumanoidRootPart

                        game.Debris:AddItem(_BodyVelocity, 0.1)
                    end

                    u14.lastJumpTime = v39
                end
            end
        end)
        v29:Toggle({
            Title = 'Fullbright',
            Value = false,
            Callback = function(p41)
                u23()

                u14.fullbrightEnabled = p41

                if p41 then
                    _Brightness = _Lighting.Brightness
                    _OutdoorAmbient = _Lighting.Learning.OutdoorAmbient
                    _Lighting.Brightness = 3
                    _Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)

                    if not _Lighting:FindFirstChild('ColorCorrection') then
                        local _ColorCorrectionEffect = Instance.new('ColorCorrectionEffect')

                        _ColorCorrectionEffect.Name = 'ColorCorrection'
                        _ColorCorrectionEffect.Brightness = 0.2
                        _ColorCorrectionEffect.Contrast = 0.1
                        _ColorCorrectionEffect.Saturation = 0.1
                        _ColorCorrectionEffect.TintColor = Color3.fromRGB(255, 255, 255)
                        _ColorCorrectionEffect.Parent = _Lighting
                    end
                else
                    _Lighting.Brightness = _Brightness
                    _Lighting.OutdoorAmbient = _OutdoorAmbient

                    if _Lighting:FindFirstChild('ColorCorrection') then
                        if u17 then
                            _Lighting.ColorCorrection.Brightness = u17.Brightness
                            _Lighting.ColorCorrection.Contrast = u17.Contrast
                            _Lighting.ColorCorrection.Saturation = u17.Saturation
                            _Lighting.ColorCorrection.TintColor = u17.TintColor
                        else
                            _Lighting.ColorCorrection:Destroy()
                        end
                    end
                end
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })

        local v43 = v18:Tab({
            Title = 'Misc',
            Icon = 'sliders',
            Color = Color3.fromRGB(67, 160, 71),
        })

        v43:Section({
            Title = 'Health Settings (Work only for Shocker)',
            BackgroundColor = Color3.fromRGB(10, 31, 26),
            BorderColor = Color3.fromRGB(67, 160, 71),
            Padding = 10,
        })
        v43:Slider({
            Title = 'Set HP',
            Value = {
                Min = 1,
                Max = 1000,
                Default = 100,
            },
            Callback = function(p44)
                u23()

                if _Humanoid:IsDescendantOf(game) then
                    _Humanoid.MaxHealth = p44
                    _Humanoid.Health = p44
                end
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 77, 34),
            SliderColor = Color3.fromRGB(67, 160, 71),
        })
        v43:Toggle({
            Title = 'Auto HP Restore',
            Value = false,
            Callback = function(p45)
                u23()

                u14.autoHP = p45
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        v43:Slider({
            Title = 'Target HP',
            Value = {
                Min = 5,
                Max = 1000,
                Default = 100,
            },
            Callback = function(p46)
                u23()

                u14.targetHP = p46
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            SliderColor = Color3.fromRGB(67, 160, 71),
        })
        _RunService.Heartbeat:Connect(function()
            if u14.autoHP and (_Humanoid:IsDescendantOf(game) and _Humanoid.Health < u14.targetHP) then
                _Humanoid.Health = u14.targetHP
            end
        end)
        v43:Section({
            Title = 'Game Settings',
            BackgroundColor = Color3.fromRGB(10, 31, 26),
            BorderColor = Color3.fromRGB(67, 160, 71),
            Padding = 10,
        })
        v43:Toggle({
            Title = 'Instant Interact',
            Value = false,
            Callback = function(p47)
                u23()

                u14.targetDurationEnabled = p47
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        v43:Toggle({
            Title = 'Target Distance',
            Value = false,
            Callback = function(p48)
                u23()

                u14.targetDistanceEnabled = p48
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        v43:Slider({
            Title = 'Target Distance lock Door',
            Value = {
                Min = 5,
                Max = 17,
                Default = 5,
            },
            Callback = function(p49)
                u23()

                u14.targetDistance = p49
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            SliderColor = Color3.fromRGB(67, 160, 71),
        })
        v43:Slider({
            Title = 'Wardrobe Distance',
            Value = {
                Min = 5,
                Max = 17,
                Default = 5,
            },
            Callback = function(p50)
                u23()

                u14.wardrobeDistance = p50
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            SliderColor = Color3.fromRGB(67, 160, 71),
        })
        _RunService.Heartbeat:Connect(function()
            local v51 = tick()

            if v51 - u14.lastInteractionUpdate >= 0.5 then
                for v52 = 0, 100 do
                    local v53 = _Workspace.CurrentRooms:FindFirstChild(tostring(v52))

                    if v53 then
                        local _Door = v53:FindFirstChild('Door')

                        if _Door then
                            local _Lock = _Door:FindFirstChild('Lock')

                            if _Lock then
                                local _UnlockPrompt = _Lock:FindFirstChild('UnlockPrompt')

                                if _UnlockPrompt then
                                    if _UnlockPrompt:IsA('ProximityPrompt') then
                                        _UnlockPrompt.HoldDuration = u14.targetDurationEnabled and 0 or 1
                                        _UnlockPrompt.MaxActivationDistance = u14.targetDistanceEnabled and u14.targetDistance or 17
                                    end
                                end
                            end
                        end
                    end
                end

                u14.lastInteractionUpdate = v51
            end
        end)
        _RunService.Heartbeat:Connect(function()
            local v57 = tick()

            if v57 - u14.lastWardrobeUpdate >= 0.5 then
                for v58 = 0, 100 do
                    local v59 = _Workspace.CurrentRooms:FindFirstChild(tostring(v58))

                    if v59 then
                        local _Assets = v59:FindFirstChild('Assets')

                        if _Assets then
                            local v61 = _Assets:GetChildren()
                            local v62, v63, v64 = pairs(v61)

                            while true do
                                local v65

                                v64, v65 = v62(v63, v64)

                                if v64 == nil then
                                    break
                                end
                                if v65:IsA('Model') and v65:FindFirstChild('HidePrompt') then
                                    local _HidePrompt = v65:FindFirstChild('HidePrompt')

                                    if _HidePrompt and _HidePrompt:IsA('ProximityPrompt') then
                                        _HidePrompt.MaxActivationDistance = u14.wardrobeDistance
                                    end
                                end
                            end
                        end

                        local _Sideroom = v59:FindFirstChild('Sideroom')

                        if _Sideroom then
                            local _Assets2 = _Sideroom:FindFirstChild('Assets')

                            if _Assets2 then
                                local v69 = _Assets2:GetChildren()
                                local v70, v71, v72 = pairs(v69)

                                while true do
                                    local v73

                                    v72, v73 = v70(v71, v72)

                                    if v72 == nil then
                                        break
                                    end
                                    if v73:IsA('Model') and (v73.Name == 'Wardrobe' and v73:FindFirstChild('HidePrompt')) then
                                        local _HidePrompt2 = v73:FindFirstChild('HidePrompt')

                                        if _HidePrompt2 and _HidePrompt2:IsA('ProximityPrompt') then
                                            _HidePrompt2.MaxActivationDistance = u14.wardrobeDistance
                                        end
                                    end
                                end
                            end
                        end
                    end
                end

                u14.lastWardrobeUpdate = v57
            end
        end)
        _RunService.Heartbeat:Connect(function()
            local v75 = tick()

            if v75 - u14.lastDresserUpdate >= 0.5 then
                for v76 = 0, 100 do
                    local v77 = _Workspace.CurrentRooms:FindFirstChild(tostring(v76))

                    if v77 then
                        local _Assets3 = v77:FindFirstChild('Assets')

                        if _Assets3 then
                            local v79 = _Assets3:GetChildren()
                            local v80, v81, v82 = ipairs(v79)

                            while true do
                                local v83

                                v82, v83 = v80(v81, v82)

                                if v82 == nil then
                                    break
                                end
                                if v83:IsA('Model') and v83.Name == 'Dresser' then
                                    local v84 = v83:GetChildren()
                                    local v85, v86, v87 = pairs(v84)

                                    while true do
                                        local v88

                                        v87, v88 = v85(v86, v87)

                                        if v87 == nil then
                                            break
                                        end
                                        if v88 and (v88:IsA('Model') and v88.Name == 'DrawerContainer') then
                                            local _Knobs = v88:FindFirstChild('Knobs')

                                            if _Knobs then
                                                local _ActivateEventPrompt = _Knobs:FindFirstChild('ActivateEventPrompt')

                                                if _ActivateEventPrompt and _ActivateEventPrompt:IsA('ProximityPrompt') then
                                                    if u14.maxDresserDistanceEnabled then
                                                        _ActivateEventPrompt.MaxActivationDistance = 12
                                                    else
                                                        _ActivateEventPrompt.MaxActivationDistance = 8
                                                    end
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end

                u14.lastDresserUpdate = v75
            end
        end)
        _RunService.Heartbeat:Connect(function()
            local v91 = tick()

            if v91 - u14.lastKeyUpdate >= 0.5 then
                for v92 = 0, 100 do
                    local v93 = _Workspace.CurrentRooms:FindFirstChild(tostring(v92))

                    if v93 then
                        local _Assets4 = v93:FindFirstChild('Assets')

                        if _Assets4 then
                            local v95 = _Assets4:GetChildren()
                            local v96, v97, v98 = ipairs(v95)

                            while true do
                                local v99

                                v98, v99 = v96(v97, v98)

                                if v98 == nil then
                                    break
                                end
                                if v99:IsA('Model') and v99.Name == 'KeyObtain' then
                                    local _ModulePrompt = v99:FindFirstChild('ModulePrompt')

                                    if _ModulePrompt and _ModulePrompt:IsA('ProximityPrompt') then
                                        if u14.maxKeyDistanceEnabled then
                                            _ModulePrompt.MaxActivationDistance = 10
                                        else
                                            _ModulePrompt.MaxActivationDistance = 8
                                        end
                                    end
                                end
                            end
                        end
                    end
                end

                u14.lastKeyUpdate = v91
            end
        end)
        v43:Toggle({
            Title = 'Max Dresser Distance',
            Value = false,
            Callback = function(p101)
                u23()

                u14.maxDresserDistanceEnabled = p101
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        v43:Toggle({
            Title = 'Max Distance Key',
            Value = false,
            Callback = function(p102)
                u23()

                u14.maxKeyDistanceEnabled = p102
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        _LocalPlayer.CharacterAdded:Connect(function(p103)
            u11 = p103
            _Humanoid = u11:WaitForChild('Humanoid')
            _HumanoidRootPart = u11:WaitForChild('HumanoidRootPart')

            if _Humanoid:IsDescendantOf(game) then
                _Humanoid.WalkSpeed = (u14.speedEnabled and u14.speedValue or 16) + u14.moonLightSpeedBoost

                if u14.unlockJump then
                    _Humanoid.JumpPower = 20
                    _Humanoid.UseJumpPower = true
                    game:GetService('StarterPlayer').JumpHeight = 7.2
                else
                    _Humanoid.JumpPower = 0
                    _Humanoid.UseJumpPower = false
                    game:GetService('StarterPlayer').JumpHeight = 0
                end
            end
        end)

        local v104 = v18:Tab({
            Title = 'Items',
            Icon = 'box',
            Color = Color3.fromRGB(129, 199, 132),
        })

        v104:Section({
            Title = 'Tools',
            BackgroundColor = Color3.fromRGB(10, 31, 26),
            BorderColor = Color3.fromRGB(129, 199, 132),
            Padding = 10,
        })
        v104:Button({
            Title = 'Laser Gun',
            Callback = function()
                u23()

                local _Tool = Instance.new('Tool')

                _Tool.Name = 'LaserGun'
                _Tool.RequiresHandle = true
                _Tool.TextureId = 'rbxassetid://111033119374780'
                _Tool.Parent = _LocalPlayer.Backpack

                local _Part = Instance.new('Part')

                _Part.Name = 'Handle'
                _Part.Size = Vector3.new(0.3, 1, 0.3)
                _Part.BrickColor = BrickColor.new('Bright green')
                _Part.Material = 'Neon'
                _Part.Anchored = false
                _Part.Parent = _Tool

                local _Weld = Instance.new('Weld')

                _Weld.Part0 = _Part
                _Weld.Part1 = u11:WaitForChild('RightHand')
                _Weld.C0 = CFrame.new(0, -0.5, 0) * CFrame.Angles(math.rad(90), 0, 0)
                _Weld.Parent = _Part

                local _PointLight = Instance.new('PointLight')

                _PointLight.Color = Color3.fromRGB(129, 199, 132)
                _PointLight.Brightness = 2
                _PointLight.Range = 8
                _PointLight.Parent = _Part

                local function u118(p109, p110)
                    local _Magnitude = (p109 - p110).Magnitude
                    local u112 = 16
                    local u113 = math.ceil(_Magnitude / u112)
                    local _Unit = (p110 - p109).Unit

                    spawn(function()
                        for v115 = 0, u113 do
                            local _Part2 = Instance.new('Part')

                            _Part2.Size = Vector3.new(1, 1, 2)
                            _Part2.BrickColor = BrickColor.new('Bright green')
                            _Part2.Material = 'Neon'
                            _Part2.CanCollide = false
                            _Part2.Anchored = true
                            _Part2.Position = p109 + _Unit * (v115 * u112)
                            _Part2.CFrame = CFrame.new(_Part2.Position, p110)
                            _Part2.Parent = _Workspace

                            local _PointLight2 = Instance.new('PointLight')

                            _PointLight2.Color = Color3.fromRGB(129, 199, 132)
                            _PointLight2.Brightness = 5
                            _PointLight2.Range = 10
                            _PointLight2.Parent = _Part2

                            game.Debris:AddItem(_Part2, 0.05)
                            wait(0.02)
                        end
                    end)
                end
                local function u131(p119)
                    if p119 and (p119.Parent and p119:IsA('BasePart')) then
                        if not p119.BrickColor then
                            BrickColor.new('Medium stone grey')
                        end

                        spawn(function()
                            local _PointLight3 = Instance.new('PointLight')

                            _PointLight3.Brightness = 6
                            _PointLight3.Range = 10
                            _PointLight3.Parent = p119

                            local v121 = {
                                {
                                    BrickColor.new('Lime green'),
                                    Color3.fromRGB(0, 255, 0),
                                },
                                {
                                    BrickColor.new('Bright green'),
                                    Color3.fromRGB(0, 200, 0),
                                },
                                {
                                    BrickColor.new('Gold'),
                                    Color3.fromRGB(200, 200, 0),
                                },
                                {
                                    BrickColor.new('Bright orange'),
                                    Color3.fromRGB(255, 165, 0),
                                },
                                {
                                    BrickColor.new('Bright red'),
                                    Color3.fromRGB(255, 0, 0),
                                },
                                {
                                    BrickColor.new('Black'),
                                    Color3.fromRGB(0, 0, 0),
                                },
                            }
                            local v122 = 30
                            local v123 = 1.15 / v122

                            for v124 = 1, v122 do
                                local v125 = v124 / v122
                                local v126 = math.floor(v125 * (#v121 - 1)) + 1
                                local v127 = math.min(v126 + 1, #v121)
                                local v128 = v125 * (#v121 - 1) % 1
                                local v129 = v121[v126][1].Color:Lerp(v121[v127][1].Color, v128)
                                local v130 = v121[v126][2]:Lerp(v121[v127][2], v128)

                                p119.BrickColor = BrickColor.new(v129)
                                _PointLight3.Color = v130
                                _PointLight3.Brightness = 20 * (1 - v125)
                                p119.Transparency = v125

                                wait(v123)
                            end

                            p119.Transparency = 1

                            p119:Destroy()
                        end)
                    end
                end

                _Tool.Activated:Connect(function()
                    local _Character = _LocalPlayer.Character

                    if _Character and _Part.Parent then
                        local v133 = _LocalPlayer:GetMouse()
                        local v134 = _Part.Position + Vector3.new(0, 0, -1)
                        local _Position = v133.Hit.Position

                        u118(v134, _Position)

                        local v136 = RaycastParams.new()

                        v136.FilterDescendantsInstances = {_Character}
                        v136.FilterType = Enum.RaycastFilterType.Blacklist

                        local v137 = _Workspace:Raycast(v134, (_Position - v134).Unit * 1000, v136)

                        if v137 then
                            u131(v137.Instance)
                        end
                    end
                end)
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            HoverColor = Color3.fromRGB(50, 97, 54),
        })
        v104:Button({
            Title = 'Teleport Tool',
            Callback = function()
                u23()

                local _Tool2 = Instance.new('Tool')

                _Tool2.Name = 'TeleportTool'
                _Tool2.RequiresHandle = false
                _Tool2.Parent = _LocalPlayer.Backpack

                _Tool2.Activated:Connect(function()
                    local v139 = _LocalPlayer:GetMouse()

                    if v139.Hit and _HumanoidRootPart:IsDescendantOf(game) then
                        _HumanoidRootPart.CFrame = CFrame.new(v139.Hit.Position + Vector3.new(0, 3, 0))
                    end
                end)
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            HoverColor = Color3.fromRGB(50, 97, 54),
        })
        v104:Button({
            Title = 'Path Finder Tool',
            Callback = function()
                u23()

                local _Tool3 = Instance.new('Tool')

                _Tool3.Name = 'PathFinderTool'
                _Tool3.RequiresHandle = false
                _Tool3.Parent = _LocalPlayer.Backpack

                _Tool3.Activated:Connect(function()
                    local _Target = _LocalPlayer:GetMouse().Target

                    if _Target then
                        local v142 = _Target
                        local v143 = ''

                        while _Target and _Target ~= game do
                            v143 = _Target.Name .. (v143 == '' and '' or '.' .. v143)
                            _Target = _Target.Parent
                        end

                        print('Path: ' .. v143)

                        local _BrickColor = v142.BrickColor
                        local _Transparency = v142.Transparency

                        v142.BrickColor = BrickColor.new('Bright green')
                        v142.Transparency = 0.5

                        wait(2)

                        if v142 and v142.Parent then
                            v142.BrickColor = _BrickColor
                            v142.Transparency = _Transparency
                        end
                    end
                end)
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            HoverColor = Color3.fromRGB(50, 97, 54),
        })
        v104:Button({
            Title = 'MoonLight',
            Callback = function()
                u23()

                local _Tool4 = Instance.new('Tool')

                _Tool4.Name = 'MoonLight'
                _Tool4.RequiresHandle = true
                _Tool4.TextureId = 'rbxassetid://11719595104'
                _Tool4.Grip = CFrame.new(0, -0.5, 0) * CFrame.Angles(math.rad(90), 0, 0)
                _Tool4.Parent = _LocalPlayer.Backpack

                local _Part3 = Instance.new('Part')

                _Part3.Name = 'Handle'
                _Part3.Size = Vector3.new(0.3, 1, 0.3)
                _Part3.BrickColor = BrickColor.new('Bright green')
                _Part3.Material = 'Neon'
                _Part3.Parent = _Tool4

                local _Weld2 = Instance.new('Weld')

                _Weld2.Part0 = _Part3
                _Weld2.Part1 = u11:WaitForChild('RightHand')
                _Weld2.C0 = CFrame.new(0, -0.5, 0) * CFrame.Angles(math.rad(90), 0, 0)
                _Weld2.Parent = _Part3

                local _PointLight4 = Instance.new('PointLight')

                _PointLight4.Range = 80
                _PointLight4.Brightness = 0.8
                _PointLight4.Color = Color3.fromRGB(129, 199, 132)
                _PointLight4.Parent = _Part3

                local u150 = 0
                local u151 = 0.01
                local u152 = tick()

                _RunService.RenderStepped:Connect(function()
                    if _Tool4.Parent ~= u11 then
                        if tick() - u152 >= 0.5 then
                            if u14.moonLightSpeedBoost > 0 then
                                u14.moonLightSpeedBoost = math.max(u14.moonLightSpeedBoost - 0.5, 0)

                                if _Humanoid:IsDescendantOf(game) then
                                    _Humanoid.WalkSpeed = (u14.speedEnabled and u14.speedValue or 16) + u14.moonLightSpeedBoost
                                end
                            end

                            u152 = tick()
                        end
                    else
                        u150 = (u150 + u151) % 2

                        local v153 = u150 <= 1 and u150 or 2 - u150

                        _PointLight4.Color = Color3.fromRGB(129, 199, 132):Lerp(Color3.fromRGB(46, 125, 50), v153)

                        if tick() - u152 >= 0.5 then
                            if u14.moonLightSpeedBoost < 10 then
                                u14.moonLightSpeedBoost = math.min(u14.moonLightSpeedBoost + 0.5, 10)

                                if _Humanoid:IsDescendantOf(game) then
                                    _Humanoid.WalkSpeed = (u14.speedEnabled and u14.speedValue or 16) + u14.moonLightSpeedBoost
                                end
                            end

                            u152 = tick()
                        end
                    end
                end)
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            HoverColor = Color3.fromRGB(50, 97, 54),
        })
        v104:Button({
            Title = 'Star Jug',
            Callback = function()
                u23()
                loadstring(game:HttpGet('https://raw.githubusercontent.com/notpoiu/Scripts/refs/heads/main/StarJug.lua'))()
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            HoverColor = Color3.fromRGB(50, 97, 54),
        })
        v104:Button({
            Title = 'Moon Bottle',
            Callback = function()
                u23()
                loadstring(game:HttpGet('https://gist.githubusercontent.com/IdkMyNameLoll/04d7dd5e02688624b958b8c2604b924c/raw/9e86b34249f44ed2dd433176e67daaf3db30cde8/MoonBottle'))()
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            HoverColor = Color3.fromRGB(50, 97, 54),
        })
        v104:Button({
            Title = 'Seek Gun',
            Callback = function()
                u23()
                loadstring(game:HttpGet('https://raw.githubusercontent.com/notpoiu/Scripts/main/seekgun.lua'))()
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            HoverColor = Color3.fromRGB(50, 97, 54),
        })
        v104:Button({
            Title = 'Rocket Launcher (use only with fly)',
            Callback = function()
                u23()
                loadstring(game:HttpGet('https://raw.githubusercontent.com/notpoiu/Scripts/main/rocketLauncher.lua'))()
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            HoverColor = Color3.fromRGB(50, 97, 54),
        })

        local v154 = v18:Tab({
            Title = 'Scripts',
            Icon = 'code',
            Color = Color3.fromRGB(56, 142, 60),
        })

        v154:Section({
            Title = 'Scripts',
            BackgroundColor = Color3.fromRGB(10, 31, 26),
            BorderColor = Color3.fromRGB(56, 142, 60),
            Padding = 10,
        })
        v154:Button({
            Title = 'Load Infinite Yield',
            Callback = function()
                u23()
                pcall(function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
                end)
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            HoverColor = Color3.fromRGB(50, 97, 54),
        })
        v154:Button({
            Title = 'Load Dex Explorer',
            Callback = function()
                u23()
                pcall(function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/BigBoyTimme/New.Loadstring.Scripts/refs/heads/main/Dex.Explorer'))()
                end)
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            HoverColor = Color3.fromRGB(50, 97, 54),
        })
        v154:Section({
            Title = 'Entity Management',
            BackgroundColor = Color3.fromRGB(10, 31, 26),
            BorderColor = Color3.fromRGB(56, 142, 60),
            Padding = 10,
        })
        v154:Button({
            Title = 'Remove Shocker',
            Callback = function()
                u23()

                local v155 = _Players
                local v156, v157, v158 = pairs(v155:GetPlayers())

                while true do
                    local v159

                    v158, v159 = v156(v157, v158)

                    if v158 == nil then
                        break
                    end

                    local v160 = _Workspace:FindFirstChild(v159.Name)

                    if v160 then
                        local _ENTITIES = v160:FindFirstChild('ENTITIES')

                        if _ENTITIES then
                            local _SHOCKER = _ENTITIES:FindFirstChild('SHOCKER')

                            if _SHOCKER then
                                _SHOCKER:Destroy()
                            end
                        end
                    end
                end
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            HoverColor = Color3.fromRGB(50, 97, 54),
        })
        v154:Button({
            Title = 'Delete Entities',
            Callback = function()
                u23()

                local v163 = _Players
                local v164, v165, v166 = pairs(v163:GetPlayers())

                while true do
                    local v167

                    v166, v167 = v164(v165, v166)

                    if v166 == nil then
                        break
                    end

                    local v168 = _Workspace:FindFirstChild(v167.Name)

                    if v168 then
                        local _ENTITIES2 = v168:FindFirstChild('ENTITIES')

                        if _ENTITIES2 then
                            _ENTITIES2:Destroy()
                        end
                    end
                end

                local _Entities = _ReplicatedStorage:FindFirstChild('Entities')

                if _Entities then
                    _Entities:Destroy()
                end
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            HoverColor = Color3.fromRGB(50, 97, 54),
        })
        v154:Toggle({
            Title = 'Auto-delete Eyes',
            Value = false,
            Callback = function(p171)
                u23()

                u14.autoDeleteEyes = p171
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        v154:Button({
            Title = 'Kill Me',
            Callback = function()
                u23()

                local v172 = tick()

                if v172 - u14.lastKillClickTime >= 1 then
                    u14.lastKillClick = 1
                    u14.lastKillClickTime = v172
                else
                    u14.lastKillClick = u14.lastKillClick + 1

                    if u14.lastKillClick >= 2 then
                        if _Humanoid:IsDescendantOf(game) then
                            _Humanoid.Health = 0
                        end

                        u14.lastKillClick = 0
                        u14.lastKillClickTime = 0
                    end
                end
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            HoverColor = Color3.fromRGB(50, 97, 54),
        })
        _RunService.Heartbeat:Connect(function()
            local v173 = u14.autoDeleteEyes and _Workspace:FindFirstChild('Eyes')

            if v173 then
                v173:Destroy()
            end

            local v174 = {}
            local v175 = {
                name = 'Rush',
            }
            local _RushMoving = _Workspace:FindFirstChild('RushMoving')

            if _RushMoving then
                _RushMoving = _Workspace.RushMoving:FindFirstChild('RushNew')
            end

            v175.path = _RushMoving
            v175.flag = u14.notifyRush
            v175.state = u14.entityStates.Rush
            v175.message = 'Hide'

            local v177 = {
                name = 'Ripper',
            }
            local _Death = _Workspace:FindFirstChild('Death')

            if _Death then
                _Death = _Workspace.Death:FindFirstChild('Ripe')
            end

            v177.path = _Death
            v177.flag = u14.notifyRipper
            v177.state = u14.entityStates.Ripper
            v177.message = 'Hide'

            local v179 = {
                name = 'Cease',
            }
            local _RushCounterpart = _Workspace:FindFirstChild('RushCounterpart')

            if _RushCounterpart then
                _RushCounterpart = _Workspace.RushCounterpart:FindFirstChild('HSUR')
            end

            v179.path = _RushCounterpart
            v179.flag = u14.notifyCease
            v179.state = u14.entityStates.Cease
            v179.message = 'Stop!!!'

            local v181 = {
                name = 'Rebound',
            }
            local _ReboundMoving = _Workspace:FindFirstChild('ReboundMoving')

            if _ReboundMoving then
                _ReboundMoving = _Workspace.ReboundMoving:FindFirstChild('Rebound')
            end

            v181.path = _ReboundMoving
            v181.flag = u14.notifyRebound
            v181.state = u14.entityStates.Rebound
            v181.message = 'Hide!!!'

            local v183 = {
                name = 'DeerGod',
            }
            local _DeerGod = _Workspace:FindFirstChild('Deer God')

            if _DeerGod then
                _DeerGod = _Workspace['Deer God']:FindFirstChild('RushNew')
            end

            v183.path = _DeerGod
            v183.flag = u14.notifyDeerGod
            v183.state = u14.entityStates.DeerGod
            v183.message = 'RUN'

            local v185 = {
                name = 'Silence',
            }
            local _Silence = _Workspace:FindFirstChild('Silence')

            if _Silence then
                _Silence = _Workspace.Silence:FindFirstChild('RushNew')
            end

            v185.path = _Silence
            v185.flag = u14.notifySilence
            v185.state = u14.entityStates.Silence
            v185.message = 'Hide... in 100 years'

            local v187 = {
                name = 'Ambush',
            }
            local _AmbushMoving = _Workspace:FindFirstChild('AmbushMoving')

            if _AmbushMoving then
                _AmbushMoving = _Workspace.AmbushMoving:FindFirstChild('RushNew')
            end

            v187.path = _AmbushMoving
            v187.flag = u14.notifyAmbush
            v187.state = u14.entityStates.Ambush
            v187.message = 'Survive'

            local v189 = {
                name = 'A60Hardcore',
            }
            local _A60 = _Workspace:FindFirstChild('A-60')

            if _A60 then
                _A60 = _Workspace['A-60']:FindFirstChild('RushNew')
            end

            v189.path = _A60
            v189.flag = u14.notifyA60Hardcore
            v189.state = u14.entityStates.A60Hardcore
            v189.message = 'You dead...'

            __set_list(v174, 1, {
                v175,
                v177,
                v179,
                v181,
                v183,
                v185,
                v187,
                v189,
                {
                    name = 'Frostbite',
                    path = _Workspace:FindFirstChild('Frostbite'),
                    flag = u14.notifyFrostbite,
                    state = u14.entityStates.Frostbite,
                    message = 'Open Door!',
                },
            })

            local v191, v192, v193 = pairs(v174)

            while true do
                local v194

                v193, v194 = v191(v192, v193)

                if v193 == nil then
                    break
                end

                local _path = v194.path
                local v196 = tick()

                if _path then
                    if not v194.state.exists or v194.state.instance ~= _path then
                        v194.state.exists = true
                        v194.state.instance = _path
                        v194.state.lastNotified = v196

                        if v194.flag then
                            u28(v194.name, v194.message)
                        end
                    end
                elseif v194.state.exists then
                    v194.state.exists = false
                    v194.state.instance = nil
                end
            end
        end)

        local v197 = v18:Tab({
            Title = 'Notifications',
            Icon = 'bell',
            Color = Color3.fromRGB(104, 159, 56),
        })

        v197:Section({
            Title = 'Notifications',
            BackgroundColor = Color3.fromRGB(10, 31, 26),
            BorderColor = Color3.fromRGB(104, 159, 56),
            Padding = 10,
        })
        v197:Toggle({
            Title = 'All Notifications',
            Value = false,
            Callback = function(p198)
                u23()

                u14.notifyAll = p198
                u14.notifyRush = p198
                u14.notifyRipper = p198
                u14.notifyCease = p198
                u14.notifyRebound = p198
                u14.notifyDeerGod = p198
                u14.notifySilence = p198
                u14.notifyAmbush = p198
                u14.notifyA60Hardcore = p198
                u14.notifyFrostbite = p198
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        v197:Toggle({
            Title = 'Rush Notify',
            Value = false,
            Callback = function(p199)
                u23()

                u14.notifyRush = p199
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        v197:Toggle({
            Title = 'Ripper Notify',
            Value = false,
            Callback = function(p200)
                u23()

                u14.notifyRipper = p200
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        v197:Toggle({
            Title = 'Cease Notify',
            Value = false,
            Callback = function(p201)
                u23()

                u14.notifyCease = p201
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        v197:Toggle({
            Title = 'Rebound Notify',
            Value = false,
            Callback = function(p202)
                u23()

                u14.notifyRebound = p202
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        v197:Toggle({
            Title = 'Deer God Notify',
            Value = false,
            Callback = function(p203)
                u23()

                u14.notifyDeerGod = p203
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        v197:Toggle({
            Title = 'Silence Notify',
            Value = false,
            Callback = function(p204)
                u23()

                u14.notifySilence = p204
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        v197:Toggle({
            Title = 'Ambush Notify',
            Value = false,
            Callback = function(p205)
                u23()

                u14.notifyAmbush = p205
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        v197:Toggle({
            Title = 'A60 Hardcore Notify',
            Value = false,
            Callback = function(p206)
                u23()

                u14.notifyA60Hardcore = p206
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        v197:Toggle({
            Title = 'Frostbite Notify',
            Value = false,
            Callback = function(p207)
                u23()

                u14.notifyFrostbite = p207
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
        v197:Toggle({
            Title = 'Entity Alert Sound',
            Value = false,
            Callback = function(p208)
                u23()

                u14.entitySoundEnabled = p208
            end,
            HoverAnimation = true,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })

        local v209 = v18:Tab({
            Title = 'ESP',
            Icon = 'eye',
            Color = Color3.fromRGB(76, 175, 80),
        })

        v209:Section({
            Title = 'ESP Settings',
            BackgroundColor = Color3.fromRGB(10, 31, 26),
            BorderColor = Color3.fromRGB(76, 175, 80),
            Padding = 10,
        })
        v209:Button({
            Title = 'Load ESP Script',
            Callback = function()
                u23()
                loadstring(game:HttpGet('https://raw.githubusercontent.com/Qiwikox12/stubrawl/refs/heads/main/DoorsHardcoreESP.txt'))()
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            HoverColor = Color3.fromRGB(50, 97, 54),
        })

        local v210 = v18:Tab({
            Title = 'Teleports',
            Icon = 'map',
            Color = Color3.fromRGB(165, 214, 167),
        })

        v210:Section({
            Title = 'Teleport Options',
            BackgroundColor = Color3.fromRGB(10, 31, 26),
            BorderColor = Color3.fromRGB(165, 214, 167),
            Padding = 10,
        })
        v210:Button({
            Title = 'TP To Key',
            Callback = function()
                u23()

                local __0 = _Workspace.CurrentRooms:FindFirstChild('0')
                local v212 = __0 and __0:FindFirstChild('Assets')

                if v212 then
                    local _KeyObtain = v212:FindFirstChild('KeyObtain')
                    local v214 = _KeyObtain and _KeyObtain:FindFirstChild('Hitbox')

                    if v214 then
                        local _Key = v214:FindFirstChild('Key')

                        if _Key and _Key:IsA('BasePart') and _HumanoidRootPart:IsDescendantOf(game) then
                            _HumanoidRootPart.CFrame = CFrame.new(_Key.Position + Vector3.new(0, 3, 0))
                        end
                    end
                end
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            HoverColor = Color3.fromRGB(50, 97, 54),
        })

        local v216 = v18:Tab({
            Title = 'Auto-Safe',
            Icon = 'shield',
            Color = Color3.fromRGB(51, 105, 30),
        })

        v216:Section({
            Title = 'Auto-Safe Features',
            BackgroundColor = Color3.fromRGB(10, 31, 26),
            BorderColor = Color3.fromRGB(51, 105, 30),
            Padding = 10,
        })
        v216:Button({
            Title = 'Load Auto-Safe Script',
            Callback = function()
                u23()
                pcall(function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Qiwikox12/stubrawl/refs/heads/main/AutoSafeScript.txt'))()
                end)
            end,
            BackgroundColor = Color3.fromRGB(30, 77, 34),
            HoverColor = Color3.fromRGB(50, 97, 54),
        })

        local v217 = v18:Tab({
            Title = 'Info',
            Icon = 'info',
            Color = Color3.fromRGB(139, 195, 74),
        })

        v217:Section({
            Title = 'Script Release By AI Grok 3',
            BackgroundColor = Color3.fromRGB(10, 31, 26),
            BorderColor = Color3.fromRGB(139, 195, 74),
            Padding = 10,
        })
        v217:Label({
            Text = 'This script made with AI Grok 3',
            TextColor = Color3.fromRGB(230, 255, 250),
            BackgroundColor = Color3.fromRGB(30, 77, 34),
        })
    end
else
    return
end
