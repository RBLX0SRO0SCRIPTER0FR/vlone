
local v1, u2 = pcall(game.GetService, game, 'RunService')

if v1 then
    local _TweenService = game:GetService('TweenService')
    local _Players = game:GetService('Players')
    local _Lighting = game:GetService('Lighting')
    local _CoreGui = game:GetService('CoreGui')
    local _MarketplaceService = game:GetService('MarketplaceService')
    local _UserInputService = game:GetService('UserInputService')
    local _HttpService = game:GetService('HttpService')
    local u10 = {}
    local u11 = {
        MUSIC_ID = 'rbxassetid://16190782181',
        PART_SPACING = 3.6,
        BASE_RADIUS = 6,
        RADIUS_MULTIPLIER = 10,
        SIZE_X = 0.2,
        SIZE_Z = 0.05,
        SIZE_MULTIPLIER = 4,
        COLOR_SEQUENCE = ColorSequence.new(Color3.fromRGB(0, 255, 255)),
        LIGHT_RANGE = 7,
        LIGHT_BRIGHTNESS_MULT = 0.25,
        WAVE_SPEED = 10,
        WAVE_HEIGHT = 0.25,
        ROTATION_SPEED_MULT = 1,
        DEATH_FADE_DURATION = 2,
        SPAWN_DURATION = 1.5,
        CAMERA_SHAKE_INTENSITY = 0.01,
        CAMERA_FOV_INCREASE = 8,
        BLOOM_INTENSITY_MULTIPLIER = 2,
        SUNRAYS_INTENSITY_MULTIPLIER = 0.1,
    }
    local u12 = {}

    local function u16(p13, p14, p15)
        return p13 + (p14 - p13) * p15
    end
    local function u26(p17, p18)
        local v19, v20, v21 = ipairs(p17.Keypoints)
        local v22 = nil
        local v23 = nil

        while true do
            local v24

            v21, v24 = v19(v20, v21)

            if v21 == nil then
                break
            end
            if v22 then
                if v24.Time > v22.Time and v24.Time <= p18 then
                    v23 = p17.Keypoints[v21 + 1] or v24
                    v22 = v24
                end
            else
                v23 = p17.Keypoints[v21 + 1] or v24
                v22 = v24
            end
        end

        local v25 = (p18 - v22.Time) / (v23.Time - v22.Time)

        if v25 == v25 then
            return v22.Value:lerp(v23.Value, v25)
        else
            return v22.Value
        end
    end

    function u10.Stop(_)
        if u12.IsActive then
            u12.IsActive = false

            local v27, v28, v29 = pairs(u12.connections or {})

            while true do
                local v30

                v29, v30 = v27(v28, v29)

                if v29 == nil then
                    break
                end

                v30:Disconnect()
            end

            if u12.mainRenderConnection then
                u12.mainRenderConnection:Disconnect()
            end

            local v31, v32, v33 = ipairs({
                'effectFolder',
                'bloomEffect',
                'sunRaysEffect',
                'sound',
            })

            while true do
                local v34

                v33, v34 = v31(v32, v33)

                if v33 == nil then
                    break
                end
                if u12[v34] and u12[v34].Parent then
                    u12[v34]:Destroy()
                end
            end

            u12 = {}
        end
    end
    function u10.Start(p35)
        if u12.IsActive then
            p35:Stop()
        end

        u12 = {
            IsActive = true,
            connections = {},
            isDying = false,
            startTime = tick(),
        }

        local _LocalPlayer = _Players.LocalPlayer
        local u37 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
        local _Humanoid = u37:WaitForChild('Humanoid')
        local _HumanoidRootPart = u37:WaitForChild('HumanoidRootPart')
        local _CurrentCamera = workspace.CurrentCamera

        u12.defaultFieldOfView = _CurrentCamera.FieldOfView
        u12.sound = Instance.new('Sound')
        u12.effectFolder = Instance.new('Folder')
        u12.bloomEffect = Instance.new('BloomEffect')
        u12.sunRaysEffect = Instance.new('SunRaysEffect')
        u12.sound.SoundId = u11.MUSIC_ID
        u12.sound.Looped = true
        u12.sound.Parent = _HumanoidRootPart

        u12.sound:Play()

        u12.effectFolder.Name = 'AudioVisualizerFolder'
        u12.effectFolder.Parent = u37
        u12.bloomEffect.Name = 'WaveBloom'
        u12.bloomEffect.Enabled = true
        u12.bloomEffect.Parent = _Lighting
        u12.sunRaysEffect.Name = 'WaveSunRays'
        u12.sunRaysEffect.Enabled = true
        u12.sunRaysEffect.Parent = _Lighting

        for v41 = 0, math.floor(360 / u11.PART_SPACING) - 1 do
            local v42 = v41 * u11.PART_SPACING
            local _Part = Instance.new('Part')

            _Part.Size = Vector3.new()
            _Part.Anchored = true
            _Part.CanCollide = false
            _Part.Material = Enum.Material.Neon
            _Part.Transparency = 0.7
            _Part.Color = Color3.new(1, 1, 1)
            _Part.Name = tostring(v42)

            _Part:SetAttribute('RelativePos', Vector3.new(math.sin(math.rad(v42)), 0, math.cos(math.rad(v42))))

            _Part.Parent = u12.effectFolder
        end

        local function v58()
            if not u12.isDying and u12.IsActive then
                u12.isDying = true

                if u12.mainRenderConnection then
                    u12.mainRenderConnection:Disconnect()

                    u12.mainRenderConnection = nil
                end

                _TweenService:Create(u12.sound, TweenInfo.new(u11.DEATH_FADE_DURATION), {Volume = 0}):Play()

                local u44 = tick()
                local u45 = u12.sound.TimePosition / u12.sound.TimeLength * 3600
                local u46 = nil

                u46 = u2.RenderStepped:Connect(function()
                    if u12.effectFolder and u12.effectFolder.Parent then
                        local v47 = tick() - u44
                        local v48 = math.clamp((tick() - u44) / u11.DEATH_FADE_DURATION, 0, 1)
                        local v49 = u16(u45, 15000, v48)
                        local v50 = u16(u11.BASE_RADIUS, 0, v48)
                        local v51, v52, v53 = ipairs(u12.effectFolder:GetChildren())

                        while true do
                            local v54

                            v53, v54 = v51(v52, v53)

                            if v53 == nil then
                                break
                            end
                            if v54:IsA('BasePart') then
                                v54.Transparency = u16(v54.Transparency, 1, v48)
                                v54.Size = v54.Size:Lerp(Vector3.new(), v48)

                                local v55 = tonumber(v54.Name)

                                if v55 then
                                    local v56 = CFrame.Angles(0, math.rad(v49 * v47 + v55), 0)
                                    local _Position = (CFrame.new(_HumanoidRootPart.Position) * v56 * CFrame.new(v54:GetAttribute('RelativePos') * v50)).Position

                                    v54.CFrame = CFrame.new(_Position)
                                end
                            end
                        end

                        if u11.DEATH_FADE_DURATION <= v47 then
                            u46:Disconnect()
                            u10:Stop()
                        end
                    else
                        u46:Disconnect()
                        u10:Stop()
                    end
                end)

                table.insert(u12.connections, u46)
            end
        end

        table.insert(u12.connections, _Humanoid.Died:Connect(v58))

        u12.mainRenderConnection = u2.RenderStepped:Connect(function(p59)
            if u12.isDying or not u37.Parent then
                u10:Stop()

                return
            elseif u12.effectFolder and u12.effectFolder.Parent then
                local v63 = (function(p60, p61, p62)
                    return (p61 - p60) * (-math.pow(2, -10 * p62) + 1) + p60
                end)(0, 1, math.clamp((tick() - u12.startTime) / u11.SPAWN_DURATION, 0, 1))
                local v64 = u12.sound.PlaybackLoudness / 1000
                local v65 = math.clamp(v64, 0, 1)
                local v66 = v65 * u11.CAMERA_SHAKE_INTENSITY

                _CurrentCamera.CFrame = _CurrentCamera.CFrame * CFrame.Angles(math.random() * v66 - v66 / 2, math.random() * v66 - v66 / 2, math.random() * v66 - v66 / 2)
                _CurrentCamera.FieldOfView = u16(_CurrentCamera.FieldOfView, u12.defaultFieldOfView + u11.CAMERA_FOV_INCREASE * v65, p59 * 10)
                u12.bloomEffect.Intensity = v65 * u11.BLOOM_INTENSITY_MULTIPLIER
                u12.sunRaysEffect.Intensity = v65 * u11.SUNRAYS_INTENSITY_MULTIPLIER

                local v67 = math.abs(math.sin(math.rad(v64 * 360))) * 360
                local v68 = u12.sound.TimePosition / u12.sound.TimeLength * 3600
                local v69 = math.sin(math.rad(v67)) + 1
                local v70 = u16(u11.BASE_RADIUS, v64 * u11.RADIUS_MULTIPLIER + u11.BASE_RADIUS, p59 * 4) * v63
                local v71, v72, v73 = ipairs(u12.effectFolder:GetChildren())

                while true do
                    local v74

                    v73, v74 = v71(v72, v73)

                    if v73 == nil then
                        break
                    end
                    if v74:IsA('BasePart') then
                        local v75 = tonumber(v74.Name)
                        local v76 = math.sin(math.rad(v75)) + 1 - v69
                        local v77 = (2 - math.abs(v76) * 3) / 2
                        local v78 = math.clamp(v77, 0, 1) * math.clamp(v64 * 10, 0, 1)
                        local v82 = (function(p79, p80, p81)
                            return (p80 - p79) * math.pow(2, 10 * (p81 - 1)) + p79
                        end)(0, 1, v78) * u11.SIZE_MULTIPLIER * v63

                        v74.Size = v74.Size:Lerp(Vector3.new(u11.SIZE_X, v82, u11.SIZE_Z), math.clamp(v78, p59 * 4, 1))

                        local v83 = u26(u11.COLOR_SEQUENCE, v78)

                        v74.Color = v74.Color:Lerp(v83, math.clamp(v78, p59 * 4, 1))

                        local v84 = math.sin(tick() * u11.WAVE_SPEED + v75 / 30) * u11.WAVE_HEIGHT
                        local _Position2 = (CFrame.new(_HumanoidRootPart.Position + Vector3.new(0, v74.Size.Y / 2 + v84, 0)) * CFrame.Angles(0, math.rad(v68 * u11.ROTATION_SPEED_MULT), 0) * CFrame.new(v74:GetAttribute('RelativePos') * v70)).Position

                        v74.CFrame = CFrame.new(_Position2, _HumanoidRootPart.Position + Vector3.new(0, v74.Size.Y / 2, 0))

                        local _PointLight = v74:FindFirstChildOfClass('PointLight')

                        if _PointLight then
                            _PointLight:Destroy()
                        end

                        local _PointLight2 = Instance.new('PointLight')

                        _PointLight2.Color = v74.Color
                        _PointLight2.Brightness = v78 * u11.LIGHT_BRIGHTNESS_MULT * v63
                        _PointLight2.Range = u11.LIGHT_RANGE
                        _PointLight2.Shadows = false
                        _PointLight2.Parent = v74
                    end
                end
            else
                u10:Stop()
            end
        end)
    end
    function u10.SetMusic(p88, p89)
        if tostring(p89):match('%d+') then
            p89 = 'rbxassetid://' .. tostring(p89):match('%d+') or p89
        end

        u11.MUSIC_ID = p89

        if u12.IsActive then
            p88:Stop()
            p88:Start()
        end
    end
    function u10.SetConfigValue(_, p90, p91)
        u11[p90] = p91
    end
    function u10.SetColorSequence(_, p92)
        u11.COLOR_SEQUENCE = p92
    end
    function u10.SetPlaybackSpeed(_, p93)
        if u12.sound then
            u12.sound.PlaybackSpeed = p93
        end
    end
    function u10.SetTimePosition(_, p94)
        if u12.sound then
            u12.sound.TimePosition = p94
        end
    end
    function u10.GetSoundObject(_)
        return u12.sound
    end
    function u10.GetCurrentConfig(_)
        return u11
    end
    function u10.LoadConfig(p95, p96)
        local v97, v98, v99 = pairs(p96)

        while true do
            local v100, v101 = v97(v98, v99)

            if v100 == nil then
                break
            end
            if v100 == 'COLOR_SEQUENCE' then
                local v102, v103, v104 = ipairs(v101.Keypoints)

                v99 = v100

                local v105 = {}

                while true do
                    local v106

                    v104, v106 = v102(v103, v104)

                    if v104 == nil then
                        break
                    end

                    table.insert(v105, ColorSequenceKeypoint.new(v106.Time, Color3.new(v106.Value.R, v106.Value.G, v106.Value.B)))
                end

                u11[v100] = ColorSequence.new(v105)
            else
                u11[v100] = v101
                v99 = v100
            end
        end

        if u12.IsActive then
            p95:Stop()
            p95:Start()
        end
    end

    local v107 = {}
    local u108 = {
        ['Fire & Ice'] = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 255)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 100, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0)),
        }),
        ['Neon Night'] = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(75, 0, 130)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(238, 130, 238)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 20, 147)),
        }),
        ['Forest Vibe'] = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(34, 139, 34)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(85, 107, 47)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(154, 205, 50)),
        }),
        ['Ocean Depths'] = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 105, 148)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(20, 165, 200)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(173, 216, 230)),
        }),
        Sunset = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(253, 94, 83)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 150, 113)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 209, 163)),
        }),
        Vaporwave = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 110, 199)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(155, 89, 182)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 200, 255)),
        }),
        ['Lava Flow'] = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 20, 0)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(255, 150, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 0)),
        }),
        Cyberpunk = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(247, 255, 0)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 171)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 132, 255)),
        }),
        Monochrome = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(50, 50, 50)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(150, 150, 150)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
        }),
        ['Cotton Candy'] = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 182, 193)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(137, 207, 240)),
        }),
        Matrix = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 50, 0)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 150, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 255, 0)),
        }),
        Gold = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 215, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 224)),
        }),
        Toxic = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(128, 0, 128)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(173, 255, 47)),
        }),
        Ice = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(175, 238, 238)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(240, 255, 255)),
        }),
        Rainbow = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
            ColorSequenceKeypoint.new(0.2, Color3.fromRGB(255, 255, 0)),
            ColorSequenceKeypoint.new(0.4, Color3.fromRGB(0, 255, 0)),
            ColorSequenceKeypoint.new(0.6, Color3.fromRGB(0, 255, 255)),
            ColorSequenceKeypoint.new(0.8, Color3.fromRGB(0, 0, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 255)),
        }),
        ['Just Red'] = ColorSequence.new(Color3.fromRGB(255, 0, 0)),
    }
    local u109 = {
        '16190782181',
        '74968963477163',
        '122761529841977',
        '113315560178270',
        '95945175209701',
        '94489672980216',
        '118462387831337',
        '93807022050390',
        '118939739460633',
    }

    function v107.Initialize(_)
        local _ScreenGui = Instance.new('ScreenGui', _CoreGui)

        _ScreenGui.Name = 'VisualizerControlGui_Rework'
        _ScreenGui.ResetOnSpawn = false
        _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

        local _Frame = Instance.new('Frame')

        _Frame.Name = 'MainFrame'
        _Frame.Parent = _ScreenGui
        _Frame.BackgroundColor3 = Color3.fromRGB(25, 26, 33)
        _Frame.Position = UDim2.new(1, 10, 0.5, -225)
        _Frame.Active = true
        _Frame.Draggable = true
        _Frame.ClipsDescendants = true
        _Frame.Size = UDim2.new(0, 320, 0, 450)
        Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 8)
        _Frame.Visible = false

        local _TextLabel = Instance.new('TextLabel', _Frame)

        _TextLabel.Size = UDim2.new(1, 0, 0, 40)
        _TextLabel.BackgroundColor3 = Color3.fromRGB(31, 32, 41)
        _TextLabel.Text = "Secret's Music Player v1"
        _TextLabel.Font = Enum.Font.GothamBold
        _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.TextSize = 18

        local _Frame2 = Instance.new('Frame', _Frame)

        _Frame2.Size = UDim2.new(1, 0, 0, 35)
        _Frame2.Position = UDim2.new(0, 0, 0, 40)
        _Frame2.BackgroundTransparency = 1

        local _UIListLayout = Instance.new('UIListLayout', _Frame2)

        _UIListLayout.FillDirection = Enum.FillDirection.Horizontal
        _UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        _UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        _UIListLayout.Padding = UDim.new(0, 5)

        local _Frame3 = Instance.new('Frame', _Frame)

        _Frame3.Size = UDim2.new(1, -20, 1, -135)
        _Frame3.Position = UDim2.new(0, 10, 0, 85)
        _Frame3.BackgroundTransparency = 1

        local _ScrollingFrame = Instance.new('ScrollingFrame', _Frame3)

        _ScrollingFrame.Name = 'Controls'
        _ScrollingFrame.Size = UDim2.new(1, 0, 1, 0)
        _ScrollingFrame.BackgroundTransparency = 1
        _ScrollingFrame.BorderSizePixel = 0
        _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
        _ScrollingFrame.ScrollBarThickness = 4
        Instance.new('UIListLayout', _ScrollingFrame).Padding = UDim.new(0, 10)

        local _ScrollingFrame2 = Instance.new('ScrollingFrame', _Frame3)

        _ScrollingFrame2.Name = 'Songs'
        _ScrollingFrame2.Size = UDim2.new(1, 0, 1, 0)
        _ScrollingFrame2.BackgroundTransparency = 1
        _ScrollingFrame2.Visible = false
        _ScrollingFrame2.BorderSizePixel = 0
        _ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, 0)
        _ScrollingFrame2.ScrollBarThickness = 4
        Instance.new('UIListLayout', _ScrollingFrame2).Padding = UDim.new(0, 5)

        local _ScrollingFrame3 = Instance.new('ScrollingFrame', _Frame3)

        _ScrollingFrame3.Name = 'Themes'
        _ScrollingFrame3.Size = UDim2.new(1, 0, 1, 0)
        _ScrollingFrame3.BackgroundTransparency = 1
        _ScrollingFrame3.Visible = false
        _ScrollingFrame3.BorderSizePixel = 0
        _ScrollingFrame3.CanvasSize = UDim2.new(0, 0, 0, 0)
        _ScrollingFrame3.ScrollBarThickness = 4

        local _UIGridLayout = Instance.new('UIGridLayout', _ScrollingFrame3)

        _UIGridLayout.CellSize = UDim2.new(0, 85, 0, 25)
        _UIGridLayout.CellPadding = UDim2.new(0, 5, 0, 5)

        local _ScrollingFrame4 = Instance.new('ScrollingFrame', _Frame3)

        _ScrollingFrame4.Name = 'Settings'
        _ScrollingFrame4.Size = UDim2.new(1, 0, 1, 0)
        _ScrollingFrame4.BackgroundTransparency = 1
        _ScrollingFrame4.Visible = false
        _ScrollingFrame4.BorderSizePixel = 0
        _ScrollingFrame4.CanvasSize = UDim2.new(0, 0, 0, 0)
        _ScrollingFrame4.ScrollBarThickness = 4
        Instance.new('UIListLayout', _ScrollingFrame4).Padding = UDim.new(0, 10)

        local u121 = {
            _ScrollingFrame,
            _ScrollingFrame2,
            _ScrollingFrame3,
            _ScrollingFrame4,
        }

        local function v124(p122)
            local _TextButton = Instance.new('TextButton', _Frame2)

            _TextButton.Size = UDim2.new(0, 70, 1, 0)
            _TextButton.BackgroundColor3 = Color3.fromRGB(45, 47, 59)
            _TextButton.TextColor3 = Color3.fromRGB(180, 180, 180)
            _TextButton.Font = Enum.Font.GothamBold
            _TextButton.TextSize = 14
            _TextButton.Text = p122
            Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 4)

            return _TextButton
        end
        local function u137(p125, p126)
            local v127, v128, v129 = ipairs(u121)

            while true do
                local v130

                v129, v130 = v127(v128, v129)

                if v129 == nil then
                    break
                end

                v130.Visible = v130 == p126
            end

            local v131 = _Frame2
            local v132, v133, v134 = ipairs(v131:GetChildren())

            while true do
                local v135

                v134, v135 = v132(v133, v134)

                if v134 == nil then
                    break
                end
                if v135:IsA('TextButton') then
                    local v136 = v135 == p125

                    _TweenService:Create(v135, TweenInfo.new(0.2), {
                        BackgroundColor3 = v136 and Color3.fromRGB(88, 101, 242) or Color3.fromRGB(45, 47, 59),
                    }):Play()
                    _TweenService:Create(v135, TweenInfo.new(0.2), {
                        TextColor3 = v136 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(180, 180, 180),
                    }):Play()
                end
            end
        end

        local _Controls = v124('Controls')
        local _Songs = v124('Songs')
        local _Themes = v124('Themes')
        local _Settings = v124('Settings')

        _Controls.MouseButton1Click:Connect(function()
            u137(_Controls, _ScrollingFrame)
        end)
        _Songs.MouseButton1Click:Connect(function()
            u137(_Songs, _ScrollingFrame2)
        end)
        _Themes.MouseButton1Click:Connect(function()
            u137(_Themes, _ScrollingFrame3)
        end)
        _Settings.MouseButton1Click:Connect(function()
            u137(_Settings, _ScrollingFrame4)
        end)

        local u142 = {}

        local function u166(p143, p144, p145, p146, p147, p148, p149, p150)
            local _Frame4 = Instance.new('Frame', p143)

            _Frame4.Size = UDim2.new(1, 0, 0, 50)
            _Frame4.BackgroundTransparency = 1

            local _TextLabel2 = Instance.new('TextLabel', _Frame4)

            _TextLabel2.Size = UDim2.new(1, 0, 0, 20)
            _TextLabel2.Text = p145
            _TextLabel2.Font = Enum.Font.Gotham
            _TextLabel2.TextColor3 = Color3.fromRGB(220, 222, 230)
            _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
            _TextLabel2.TextSize = 14
            _TextLabel2.BackgroundTransparency = 1

            local _TextLabel3 = Instance.new('TextLabel', _TextLabel2)

            _TextLabel3.Size = UDim2.new(0.5, 0, 1, 0)
            _TextLabel3.AnchorPoint = Vector2.new(1, 0)
            _TextLabel3.Position = UDim2.new(1, 0, 0, 0)
            _TextLabel3.Font = Enum.Font.GothamBold
            _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel3.TextXAlignment = Enum.TextXAlignment.Right
            _TextLabel3.TextSize = 14
            _TextLabel3.BackgroundTransparency = 1

            local _Frame5 = Instance.new('Frame', _Frame4)

            _Frame5.Size = UDim2.new(1, 0, 0, 6)
            _Frame5.Position = UDim2.new(0, 0, 0, 25)
            _Frame5.BackgroundColor3 = Color3.fromRGB(25, 26, 33)
            Instance.new('UICorner', _Frame5).CornerRadius = UDim.new(0, 3)

            local _Frame6 = Instance.new('Frame', _Frame5)

            _Frame6.BackgroundColor3 = Color3.fromRGB(115, 134, 242)
            Instance.new('UICorner', _Frame6).CornerRadius = UDim.new(0, 3)

            local _TextButton2 = Instance.new('TextButton', _Frame5)

            _TextButton2.Size = UDim2.new(0, 14, 0, 14)
            _TextButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _TextButton2.Text = ''
            Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(1, 0)

            local u157 = false
            local u158 = nil

            local function u162(p159)
                local v160 = (p159 - p146) / (p147 - p146)
                local v161 = math.clamp(v160, 0, 1)

                _Frame6.Size = UDim2.new(v161, 0, 1, 0)
                _TextButton2.Position = UDim2.new(v161, -7, 0.5, -7)
                _TextLabel3.Text = p149(p159)
            end

            _TextButton2.MouseButton1Down:Connect(function()
                u157 = true
                u158 = _UserInputService.InputChanged:Connect(function(p163)
                    if u157 and (p163.UserInputType == Enum.UserInputType.MouseMovement or p163.UserInputType == Enum.UserInputType.Touch) then
                        local v164 = (p163.Position.X - _Frame5.AbsolutePosition.X) / _Frame5.AbsoluteSize.X
                        local v165 = p146 + (p147 - p146) * math.clamp(v164, 0, 1)

                        u162(v165)

                        if p150 then
                            p150(v165)
                        end
                    end
                end)
            end)
            _TextButton2.MouseButton1Up:Connect(function()
                u157 = false

                if u158 then
                    u158:Disconnect()
                end
            end)
            u162(p148)

            if p144 then
                u142[p144] = {Update = u162}
            end

            return {
                Container = _Frame4,
                Update = u162,
                Handle = _TextButton2,
            }
        end

        local u169 = u166(_ScrollingFrame, nil, 'Playback Speed', 0.5, 2, 1, function(p167)
            return string.format('%.2fx', p167)
        end, function(p168)
            u10:SetPlaybackSpeed(p168)
        end)
        local u175 = u166(_ScrollingFrame, nil, 'Time Position', 0, 1, 0, function(p170)
            local v171 = u10:GetSoundObject()
            local v172 = p170 * (v171 and (v171.TimeLength > 0 and v171.TimeLength or 0) or 0)

            return string.format('%d:%02d', math.floor(v172 / 60), v172 % 60)
        end, function(p173)
            local v174 = u10:GetSoundObject()

            if v174 and v174.TimeLength > 0 then
                u10:SetTimePosition(p173 * v174.TimeLength)
            end
        end)
        local _Frame7 = Instance.new('Frame', _ScrollingFrame2)

        _Frame7.BackgroundTransparency = 1
        _Frame7.Size = UDim2.new(1, 0, 0, 35)
        _Frame7.LayoutOrder = -1

        local _UIListLayout2 = Instance.new('UIListLayout', _Frame7)

        _UIListLayout2.FillDirection = Enum.FillDirection.Horizontal
        _UIListLayout2.Padding = UDim.new(0, 5)

        local _TextBox = Instance.new('TextBox', _Frame7)

        _TextBox.Size = UDim2.new(0.7, -5, 1, 0)
        _TextBox.BackgroundColor3 = Color3.fromRGB(45, 47, 59)
        _TextBox.TextColor3 = Color3.fromRGB(220, 222, 230)
        _TextBox.Font = Enum.Font.Gotham
        _TextBox.TextSize = 14
        _TextBox.PlaceholderText = 'Paste Music ID'
        Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 4)

        local _TextButton3 = Instance.new('TextButton', _Frame7)

        _TextButton3.Size = UDim2.new(0.3, 0, 1, 0)
        _TextButton3.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
        _TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton3.Text = 'Set Music ID'
        _TextButton3.Font = Enum.Font.GothamBold
        _TextButton3.TextSize = 14
        Instance.new('UICorner', _TextButton3).CornerRadius = UDim.new(0, 4)

        _TextButton3.MouseButton1Click:Connect(function()
            u10:SetMusic(_TextBox.Text)
        end)
        task.spawn(function()
            local v180, v181, v182 = ipairs(u109)

            while true do
                local u183

                v182, u183 = v180(v181, v182)

                if v182 == nil then
                    break
                end

                local v184, v185 = pcall(function()
                    return _MarketplaceService:GetProductInfo(tonumber(u183), Enum.InfoType.Asset)
                end)
                local v186 = v184 and v185.Name or 'Song ' .. v182
                local _TextButton4 = Instance.new('TextButton', _ScrollingFrame2)

                _TextButton4.Size = UDim2.new(1, 0, 0, 30)
                _TextButton4.BackgroundColor3 = Color3.fromRGB(45, 47, 59)
                _TextButton4.TextColor3 = Color3.fromRGB(220, 222, 230)
                _TextButton4.Font = Enum.Font.Gotham
                _TextButton4.TextSize = 12
                _TextButton4.Text = v186
                _TextButton4.TextTruncate = Enum.TextTruncate.AtEnd
                Instance.new('UICorner', _TextButton4).CornerRadius = UDim.new(0, 4)

                _TextButton4.MouseButton1Click:Connect(function()
                    u10:SetMusic(u183)
                end)
            end
        end)

        local v188, v189, v190 = pairs(u108)
        local u191 = u142
        local u192 = u121
        local v193 = _ScrollingFrame
        local v194 = _Controls
        local v195 = u137
        local u196 = _ScrollingFrame4
        local v197 = _ScrollingFrame3

        while true do
            local u198

            v190, u198 = v188(v189, v190)

            if v190 == nil then
                break
            end

            local _TextButton5 = Instance.new('TextButton', v197)

            _TextButton5.BackgroundColor3 = Color3.fromRGB(25, 26, 33)
            _TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextButton5.Font = Enum.Font.Gotham
            _TextButton5.TextSize = 11
            _TextButton5.Text = v190
            Instance.new('UICorner', _TextButton5).CornerRadius = UDim.new(0, 3)

            _TextButton5.MouseButton1Click:Connect(function()
                u10:SetColorSequence(u198)
            end)
        end

        local function v206(p200, p201, p202, p203, p204)
            return u166(u196, p200, p201, p202, p203, u10:GetCurrentConfig()[p200], p204, function(p205)
                u10:SetConfigValue(p200, p205)
            end)
        end

        v206('BASE_RADIUS', 'Base Radius', 2, 20, function(p207)
            return string.format('%.1f', p207)
        end)
        v206('RADIUS_MULTIPLIER', 'Radius Multiplier', 5, 50, function(p208)
            return string.format('%.1f', p208)
        end)
        v206('SIZE_MULTIPLIER', 'Size Multiplier', 1, 10, function(p209)
            return string.format('%.1f', p209)
        end)
        v206('WAVE_HEIGHT', 'Wave Height', 0, 2, function(p210)
            return string.format('%.2f', p210)
        end)
        v206('ROTATION_SPEED_MULT', 'Rotation Speed', 0, 5, function(p211)
            return string.format('%.1fx', p211)
        end)

        local _Frame8 = Instance.new('Frame', u196)

        _Frame8.BackgroundTransparency = 1
        _Frame8.Size = UDim2.new(1, 0, 0, 0)
        _Frame8.AutomaticSize = Enum.AutomaticSize.Y
        Instance.new('UIListLayout', _Frame8).Padding = UDim.new(0, 5)

        local _TextLabel4 = Instance.new('TextLabel', _Frame8)

        _TextLabel4.Size = UDim2.new(1, 0, 0, 20)
        _TextLabel4.BackgroundTransparency = 1
        _TextLabel4.Text = 'Config Management'
        _TextLabel4.Font = Enum.Font.GothamBold
        _TextLabel4.TextColor3 = Color3.fromRGB(220, 222, 230)
        _TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel4.TextSize = 14

        local _Frame9 = Instance.new('Frame', _Frame8)

        _Frame9.BackgroundTransparency = 1
        _Frame9.Size = UDim2.new(1, 0, 0, 35)

        local _UIListLayout3 = Instance.new('UIListLayout', _Frame9)

        _UIListLayout3.FillDirection = Enum.FillDirection.Horizontal
        _UIListLayout3.Padding = UDim.new(0, 5)

        local _TextBox2 = Instance.new('TextBox', _Frame9)

        _TextBox2.Size = UDim2.new(0.7, -5, 1, 0)
        _TextBox2.BackgroundColor3 = Color3.fromRGB(45, 47, 59)
        _TextBox2.TextColor3 = Color3.fromRGB(220, 222, 230)
        _TextBox2.Font = Enum.Font.Gotham
        _TextBox2.TextSize = 14
        _TextBox2.PlaceholderText = 'Config Name'
        Instance.new('UICorner', _TextBox2).CornerRadius = UDim.new(0, 4)

        local _TextButton6 = Instance.new('TextButton', _Frame9)

        _TextButton6.Size = UDim2.new(0.3, 0, 1, 0)
        _TextButton6.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
        _TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton6.Text = 'SAVE'
        _TextButton6.Font = Enum.Font.GothamBold
        _TextButton6.TextSize = 14
        Instance.new('UICorner', _TextButton6).CornerRadius = UDim.new(0, 4)

        local _Frame10 = Instance.new('Frame', _Frame8)

        _Frame10.BackgroundTransparency = 1
        _Frame10.Size = UDim2.new(1, 0, 0, 0)
        _Frame10.AutomaticSize = Enum.AutomaticSize.Y
        Instance.new('UIListLayout', _Frame10).Padding = UDim.new(0, 2)

        local u219 = 'VisualizerConfigs'

        if not isfolder(u219) then
            makefolder(u219)
        end

        local function u241()
            _Frame10:ClearAllChildren()

            Instance.new('UIListLayout', _Frame10).Padding = UDim.new(0, 2)

            local v220, v221 = pcall(listfiles, u219)

            if v220 then
                local v222, v223, v224 = ipairs(v221)

                while true do
                    local u225

                    v224, u225 = v222(v223, v224)

                    if v224 == nil then
                        break
                    end
                    if u225:sub(-5) == '.json' then
                        local u226 = u225:sub(#u219 + 2, -6)
                        local _Frame11 = Instance.new('Frame', _Frame10)

                        _Frame11.Size = UDim2.new(1, 0, 0, 30)
                        _Frame11.BackgroundTransparency = 1

                        local _UIListLayout4 = Instance.new('UIListLayout', _Frame11)

                        _UIListLayout4.FillDirection = Enum.FillDirection.Horizontal
                        _UIListLayout4.Padding = UDim.new(0, 5)

                        local _TextLabel5 = Instance.new('TextLabel', _Frame11)

                        _TextLabel5.Size = UDim2.new(0.4, -10, 1, 0)
                        _TextLabel5.BackgroundColor3 = Color3.fromRGB(45, 47, 59)
                        _TextLabel5.TextColor3 = Color3.fromRGB(220, 222, 230)
                        _TextLabel5.Font = Enum.Font.Gotham
                        _TextLabel5.TextSize = 11
                        _TextLabel5.Text = ' ' .. u226
                        _TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
                        Instance.new('UICorner', _TextLabel5).CornerRadius = UDim.new(0, 4)

                        local _TextButton7 = Instance.new('TextButton', _Frame11)

                        _TextButton7.Size = UDim2.new(0.2, 0, 1, 0)
                        _TextButton7.BackgroundColor3 = Color3.fromRGB(60, 60, 75)
                        _TextButton7.TextColor3 = Color3.fromRGB(255, 255, 255)
                        _TextButton7.Font = Enum.Font.GothamBold
                        _TextButton7.TextSize = 11
                        _TextButton7.Text = 'Load'
                        Instance.new('UICorner', _TextButton7).CornerRadius = UDim.new(0, 4)

                        local _TextButton8 = Instance.new('TextButton', _Frame11)

                        _TextButton8.Size = UDim2.new(0.2, 0, 1, 0)
                        _TextButton8.BackgroundColor3 = Color3.fromRGB(60, 60, 75)
                        _TextButton8.TextColor3 = Color3.fromRGB(255, 255, 255)
                        _TextButton8.Font = Enum.Font.GothamBold
                        _TextButton8.TextSize = 11
                        _TextButton8.Text = 'Auto'
                        Instance.new('UICorner', _TextButton8).CornerRadius = UDim.new(0, 4)

                        local _TextButton9 = Instance.new('TextButton', _Frame11)

                        _TextButton9.Size = UDim2.new(0.2, 0, 1, 0)
                        _TextButton9.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
                        _TextButton9.TextColor3 = Color3.fromRGB(255, 255, 255)
                        _TextButton9.Font = Enum.Font.GothamBold
                        _TextButton9.TextSize = 11
                        _TextButton9.Text = 'Del'
                        Instance.new('UICorner', _TextButton9).CornerRadius = UDim.new(0, 4)

                        _TextButton7.MouseButton1Click:Connect(function()
                            local v233, u234 = pcall(readfile, u225)

                            if v233 and u234 then
                                local v235, v236 = pcall(function()
                                    return _HttpService:JSONDecode(u234)
                                end)

                                if v235 then
                                    u10:LoadConfig(v236)

                                    local v237, v238, v239 = pairs(u191)

                                    while true do
                                        local v240

                                        v239, v240 = v237(v238, v239)

                                        if v239 == nil then
                                            break
                                        end

                                        v240.Update(v236[v239] or 0)
                                    end
                                end
                            end
                        end)
                        _TextButton8.MouseButton1Click:Connect(function()
                            pcall(writefile, u219 .. '/autoload.txt', u226)
                        end)
                        _TextButton9.MouseButton1Click:Connect(function()
                            pcall(delfile, u225)
                            u241()
                        end)
                    end
                end
            end
        end

        _TextButton6.MouseButton1Click:Connect(function()
            local _Text = _TextBox2.Text

            if _Text:gsub('%s', '') ~= '' then
                local v243 = _HttpService:JSONEncode(u10:GetCurrentConfig())

                pcall(writefile, u219 .. '/' .. _Text .. '.json', v243)
                u241()
            end
        end)

        local v244, v245 = pcall(readfile, u219 .. '/autoload.txt')

        if v244 and v245 then
            local v246, u247 = pcall(readfile, u219 .. '/' .. v245 .. '.json')

            if v246 and u247 then
                local v248, v249 = pcall(function()
                    return _HttpService:JSONDecode(u247)
                end)

                if v248 then
                    u10:LoadConfig(v249)
                end
            end
        end

        u241()

        local _TextButton10 = Instance.new('TextButton', _Frame)

        _TextButton10.Name = 'ToggleButton'
        _TextButton10.Size = UDim2.new(1, -20, 0, 40)
        _TextButton10.Position = UDim2.new(0.5, 0, 1, -30)
        _TextButton10.AnchorPoint = Vector2.new(0.5, 1)
        _TextButton10.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
        _TextButton10.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton10.Text = 'ENABLE'
        _TextButton10.Font = Enum.Font.GothamBold
        _TextButton10.TextSize = 16
        Instance.new('UICorner', _TextButton10).CornerRadius = UDim.new(0, 4)

        local u251 = false

        _TextButton10.MouseButton1Click:Connect(function()
            u251 = not u251

            if u251 then
                u10:Start()

                _TextButton10.Text = 'DISABLE'
                _TextButton10.BackgroundColor3 = Color3.fromRGB(237, 66, 69)
            else
                u10:Stop()

                _TextButton10.Text = 'ENABLE'
                _TextButton10.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
            end
        end)

        local _TextButton11 = Instance.new('TextButton', _ScreenGui)

        _TextButton11.Size = UDim2.new(0, 50, 0, 50)
        _TextButton11.Position = UDim2.new(1, -60, 1, -60)
        _TextButton11.BackgroundColor3 = Color3.fromRGB(25, 26, 33)
        _TextButton11.Text = 'UI'
        _TextButton11.Font = Enum.Font.GothamBold
        _TextButton11.TextColor3 = Color3.fromRGB(255, 255, 255)
        Instance.new('UICorner', _TextButton11).CornerRadius = UDim.new(1, 0)

        _TextButton11.MouseButton1Click:Connect(function()
            _Frame.Visible = not _Frame.Visible

            if _Frame.Visible then
                _Frame:TweenPosition(UDim2.new(1, -330, 0.5, -225), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.5, true)
            else
                _Frame:TweenPosition(UDim2.new(1, 10, 0.5, -225), Enum.EasingDirection.In, Enum.EasingStyle.Quint, 0.3, true)
            end
        end)
        v195(v194, v193)

        local u253 = false

        u175.Handle.MouseButton1Down:Connect(function()
            u253 = true
        end)
        u175.Handle.MouseButton1Up:Connect(function()
            u253 = false
        end)
        u2.Heartbeat:Connect(function()
            local v254 = u10:GetSoundObject()

            if v254 and (v254.IsLoaded and v254.TimeLength > 0) then
                if not u253 then
                    u175.Update(v254.TimePosition / v254.TimeLength)
                end

                u169.Update(v254.PlaybackSpeed)
            end

            local v255, v256, v257 = ipairs(u192)

            while true do
                local v258

                v257, v258 = v255(v256, v257)

                if v257 == nil then
                    break
                end
                if v258:IsA('ScrollingFrame') then
                    local _UILayout = v258:FindFirstChildOfClass('UILayout')

                    if _UILayout then
                        v258.CanvasSize = UDim2.new(0, 0, 0, _UILayout.AbsoluteContentSize.Y)
                    end
                end
            end
        end)
    end

    v107:Initialize()
    _Players.LocalPlayer.CharacterAdded:Connect(function(_)
        task.wait(2)
        pcall(function()
            local _VisualizerControlGui_Rework = _CoreGui:FindFirstChild('VisualizerControlGui_Rework', true)

            if _VisualizerControlGui_Rework then
                local _ToggleButton = _VisualizerControlGui_Rework:FindFirstChild('ToggleButton', true)

                if _ToggleButton and _ToggleButton.Text == 'DISABLE' then
                    u10:Start()
                end
            end
        end)
    end)
end
