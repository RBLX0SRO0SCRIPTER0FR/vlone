
local _TweenService = game:GetService('TweenService')
local _CoreGui = game:GetService('CoreGui')

game:GetService('Players')
game:GetService('HttpService')

local _UserInputService = game:GetService('UserInputService')
local u4 = {
    Games = {
        {
            name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} The Survival Game',
            description = '\u{fffd}Convi\u{e9}rtete en el m\u{e1}s fuerte!\nBecome the strongest!',
            scriptUrl = 'https://raw.githubusercontent.com/Neonrb1/The-Survival-Game/refs/heads/main/The%20survival%20game',
            imageId = 'rbxassetid://115784122962257',
            features = {
                'Player',
                'Combat',
                'Teleports',
                'ESP',
                'Settings',
            },
            primaryColor = Color3.fromRGB(255, 128, 0),
        },
        {
            name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Dead Rails [Alpha]',
            description = '\u{fffd}Convi\u{e9}rtete en el mejor jugador!\nBecome the best player!',
            scriptUrl = 'https://raw.githubusercontent.com/ALP9831MR/Dead-Rails-Alpha-NEON/refs/heads/main/Dead%20Rails%20%5BAlpha%5D',
            imageId = 'rbxassetid://105173690081391',
            features = {
                'Player',
                'Combat',
                'Teleports',
                'ESP',
                'Settings',
                'Auto Farm',
                'And more',
            },
            primaryColor = Color3.fromRGB(255, 128, 0),
        },
        {
            name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Brookhaven RP',
            description = 'Molesta a las personas en Brookhaven!\nAnnoying people in Brookhaven!',
            scriptUrl = 'https://raw.githubusercontent.com/Neonrb1/BrookhavenRP-/refs/heads/main/BrookhavenRP',
            imageId = 'rbxassetid://121664466917259',
            features = {
                'Player',
                'Combat',
                'Teleports',
                'ESP',
                'Settings',
            },
            primaryColor = Color3.fromRGB(50, 168, 82),
        },
        {
            name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fe0f} Murder Mystery 2',
            description = 'Se el mejor jugador profesional\nBe the best professional player',
            scriptUrl = 'https://raw.githubusercontent.com/Neonrb1/mm2-public/refs/heads/main/mm2',
            imageId = 'rbxassetid://70904061965943',
            features = {
                'Player',
                'Combat',
                'Teleports',
                'ESP',
                'Settings',
            },
            primaryColor = Color3.fromRGB(50, 168, 82),
        },
        {
            name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Condo Universal',
            description = 'Explora y divi\u{e9}rtete con animaciones Universal!\nExplore and have fun with Universal animations!',
            scriptUrl = 'https://raw.githubusercontent.com/Neonrb1/Condo-Public/refs/heads/main/Public',
            imageId = 'rbxassetid://72189060401710',
            features = {
                'Player',
                'Animations',
                'Animations',
                'Animations',
            },
            primaryColor = Color3.fromRGB(128, 0, 255),
        },
    },
    Colors = {
        primary = Color3.fromRGB(65, 105, 225),
        secondary = Color3.fromRGB(35, 35, 45),
        background = Color3.fromRGB(20, 20, 30),
        success = Color3.fromRGB(46, 204, 113),
        error = Color3.fromRGB(231, 76, 60),
        text = Color3.fromRGB(255, 255, 255),
        textDim = Color3.fromRGB(180, 180, 180),
        accent = Color3.fromRGB(123, 31, 162),
        glow = Color3.fromRGB(123, 31, 162),
    },
    Animation = {
        duration = 0.3,
        bounceAmplitude = 0.1,
        rippleDuration = 0.6,
    },
}
local u28 = {
    createTweenInfo = function(p5, p6, p7)
        return TweenInfo.new(p5 or u4.Animation.duration, p6 or Enum.EasingStyle.Quint, p7 or Enum.EasingDirection.Out)
    end,
    makeRounded = function(p8, p9)
        local _UICorner = Instance.new('UICorner')

        _UICorner.CornerRadius = UDim.new(0, p9 or 12)
        _UICorner.Parent = p8

        return p8
    end,
    createRipple = function(p11, p12)
        local _Frame = Instance.new('Frame')
        local v14 = math.max(p11.AbsoluteSize.X, p11.AbsoluteSize.Y) * 2
        local v15 = Vector2.new(p12.X - p11.AbsolutePosition.X, p12.Y - p11.AbsolutePosition.Y)

        _Frame.Size = UDim2.new(0, 0, 0, 0)
        _Frame.Position = UDim2.new(0, v15.X, 0, v15.Y)
        _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        _Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _Frame.BackgroundTransparency = 0.7
        _Frame.Parent = p11

        u28.makeRounded(_Frame, v14)

        local v16 = _TweenService:Create(_Frame, TweenInfo.new(u4.Animation.rippleDuration, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, v14, 0, v14),
            BackgroundTransparency = 1,
        })

        v16:Play()
        v16.Completed:Connect(function()
            _Frame:Destroy()
        end)
    end,
    createGlowEffect = function(p17)
        local _ImageLabel = Instance.new('ImageLabel')

        _ImageLabel.Size = UDim2.new(1, 40, 1, 40)
        _ImageLabel.Position = UDim2.new(0, -20, 0, -20)
        _ImageLabel.BackgroundTransparency = 1
        _ImageLabel.Image = 'rbxassetid://7131316274'
        _ImageLabel.ImageColor3 = u4.Colors.glow
        _ImageLabel.ImageTransparency = 1
        _ImageLabel.Parent = p17

        return _ImageLabel
    end,
    createNotification = function(p19, p20)
        local u21 = _CoreGui:FindFirstChild('NotificationGui') or Instance.new('ScreenGui', _CoreGui)

        u21.Name = 'NotificationGui'

        local _Frame2 = Instance.new('Frame')

        _Frame2.Size = UDim2.new(0, 300, 0, 80)
        _Frame2.Position = UDim2.new(1, 20, 0.8, 0)
        _Frame2.BackgroundColor3 = p20 == 'success' and u4.Colors.success or u4.Colors.error
        _Frame2.BackgroundTransparency = 0.1
        _Frame2.Parent = u21

        u28.makeRounded(_Frame2)

        local _ImageLabel2 = Instance.new('ImageLabel')

        _ImageLabel2.Size = UDim2.new(1, 0, 1, 0)
        _ImageLabel2.BackgroundTransparency = 1
        _ImageLabel2.Image = 'rbxassetid://7131316274'
        _ImageLabel2.ImageColor3 = Color3.fromRGB(255, 255, 255)
        _ImageLabel2.ImageTransparency = 0.9
        _ImageLabel2.Parent = _Frame2

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Size = UDim2.new(0, 30, 0, 30)
        _TextLabel.Position = UDim2.new(0, 15, 0, 25)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.Text = p20 == 'success' and '\u{fffd}\u{fffd}' or '\u{fffd}\u{fffd}\u{fe0f}'
        _TextLabel.TextSize = 20
        _TextLabel.Parent = _Frame2

        local _TextLabel2 = Instance.new('TextLabel')

        _TextLabel2.Size = UDim2.new(1, -60, 1, 0)
        _TextLabel2.Position = UDim2.new(0, 50, 0, 0)
        _TextLabel2.BackgroundTransparency = 1
        _TextLabel2.Text = p19
        _TextLabel2.TextColor3 = u4.Colors.text
        _TextLabel2.TextSize = 16
        _TextLabel2.Font = Enum.Font.GothamBold
        _TextLabel2.TextWrapped = true
        _TextLabel2.Parent = _Frame2

        local function v27()
            _TweenService:Create(_Frame2, u28.createTweenInfo(0.7, Enum.EasingStyle.Elastic), {
                Position = UDim2.new(1, -320, 0.8, 0),
            }):Play()
            wait(3)

            local v26 = _TweenService:Create(_Frame2, u28.createTweenInfo(0.5), {
                Position = UDim2.new(1, 20, 0.8, 0),
                BackgroundTransparency = 1,
            })

            v26:Play()
            v26.Completed:Connect(function()
                _Frame2:Destroy()

                if #u21:GetChildren() == 0 then
                    u21:Destroy()
                end
            end)
        end

        coroutine.wrap(v27)()
    end,
}

local function u40(p29)
    local u30 = nil
    local u31 = nil
    local u32 = nil
    local u33 = nil

    local function u36(p34)
        local v35 = p34.Position - u33

        p29.Position = UDim2.new(u30.X.Scale, u30.X.Offset + v35.X, u30.Y.Scale, u30.Y.Offset + v35.Y)
    end

    p29.InputBegan:Connect(function(p37)
        if p37.UserInputType == Enum.UserInputType.MouseButton1 or p37.UserInputType == Enum.UserInputType.Touch then
            u31 = true
            u33 = p37.Position
            u30 = p29.Position

            p37.Changed:Connect(function()
                if p37.UserInputState == Enum.UserInputState.End then
                    u31 = false
                end
            end)
        end
    end)
    p29.InputChanged:Connect(function(p38)
        if p38.UserInputType == Enum.UserInputType.MouseMovement or p38.UserInputType == Enum.UserInputType.Touch then
            u32 = p38
        end
    end)
    _UserInputService.InputChanged:Connect(function(p39)
        if p39 == u32 and u31 then
            u36(p39)
        end
    end)
end
local function v82()
    local _GameSelectorGui = _CoreGui:FindFirstChild('GameSelectorGui')

    if _GameSelectorGui then
        _GameSelectorGui:Destroy()
    end

    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'GameSelectorGui'
    _ScreenGui.Parent = _CoreGui

    local _BlurEffect = Instance.new('BlurEffect')

    _BlurEffect.Size = 0
    _BlurEffect.Parent = game.Lighting

    local _Frame3 = Instance.new('Frame')

    _Frame3.Size = UDim2.new(0, 500, 0, 400)
    _Frame3.Position = UDim2.new(0.5, -250, 0.5, -200)
    _Frame3.BackgroundColor3 = u4.Colors.background
    _Frame3.BackgroundTransparency = 0.1
    _Frame3.ClipsDescendants = true
    _Frame3.Parent = _ScreenGui

    u28.makeRounded(_Frame3)
    u40(_Frame3)

    local _ImageLabel3 = Instance.new('ImageLabel')

    _ImageLabel3.Size = UDim2.new(1, 0, 1, 0)
    _ImageLabel3.BackgroundTransparency = 1
    _ImageLabel3.Image = 'rbxassetid://7131316274'
    _ImageLabel3.ImageColor3 = Color3.fromRGB(255, 255, 255)
    _ImageLabel3.ImageTransparency = 0.9
    _ImageLabel3.Parent = _Frame3

    local _Frame4 = Instance.new('Frame')

    _Frame4.Size = UDim2.new(1, 0, 0, 60)
    _Frame4.BackgroundColor3 = u4.Colors.primary
    _Frame4.Parent = _Frame3

    u28.makeRounded(_Frame4)

    local _UIGradient = Instance.new('UIGradient')

    _UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, u4.Colors.primary),
        ColorSequenceKeypoint.new(0.5, u4.Colors.accent),
        ColorSequenceKeypoint.new(1, u4.Colors.primary),
    })
    _UIGradient.Parent = _Frame4

    local u48 = 0

    game:GetService('RunService').Heartbeat:Connect(function()
        u48 = (u48 + 1) % 360
        _UIGradient.Rotation = u48
    end)

    local _TextLabel3 = Instance.new('TextLabel')

    _TextLabel3.Size = UDim2.new(1, -20, 1, 0)
    _TextLabel3.Position = UDim2.new(0, 10, 0, 0)
    _TextLabel3.BackgroundTransparency = 1
    _TextLabel3.Text = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Premium Game Selector Pro'
    _TextLabel3.TextSize = 28
    _TextLabel3.Font = Enum.Font.GothamBlack
    _TextLabel3.TextColor3 = u4.Colors.text
    _TextLabel3.Parent = _Frame4

    local _ScrollingFrame = Instance.new('ScrollingFrame')

    _ScrollingFrame.Size = UDim2.new(1, -40, 1, -140)
    _ScrollingFrame.Position = UDim2.new(0, 20, 0, 80)
    _ScrollingFrame.BackgroundTransparency = 1
    _ScrollingFrame.ScrollBarThickness = 4
    _ScrollingFrame.ScrollBarImageColor3 = u4.Colors.primary
    _ScrollingFrame.Parent = _Frame3

    local v51, v52, v53 = ipairs(u4.Games)
    local u54 = nil
    local u55 = nil

    while true do
        local v56, u57 = v51(v52, v53)

        if v56 == nil then
            break
        end

        v53 = v56

        local _Frame5 = Instance.new('Frame')

        _Frame5.Size = UDim2.new(1, 0, 0, 120)
        _Frame5.Position = UDim2.new(0, 0, 0, (v56 - 1) * 130)
        _Frame5.BackgroundColor3 = u4.Colors.secondary
        _Frame5.Parent = _ScrollingFrame

        u28.makeRounded(_Frame5)

        local u59 = u28.createGlowEffect(_Frame5)
        local _ImageLabel4 = Instance.new('ImageLabel')

        _ImageLabel4.Size = UDim2.new(0, 100, 0, 100)
        _ImageLabel4.Position = UDim2.new(0, 10, 0, 10)
        _ImageLabel4.BackgroundTransparency = 1
        _ImageLabel4.Image = u57.imageId
        _ImageLabel4.Parent = _Frame5

        u28.makeRounded(_ImageLabel4, 16)

        local v61 = u28.createGlowEffect(_ImageLabel4)

        v61.ImageColor3 = u57.primaryColor
        v61.ImageTransparency = 0.8

        local _TextLabel4 = Instance.new('TextLabel')

        _TextLabel4.Size = UDim2.new(1, -130, 0, 30)
        _TextLabel4.Position = UDim2.new(0, 120, 0, 10)
        _TextLabel4.BackgroundTransparency = 1
        _TextLabel4.Text = u57.name
        _TextLabel4.TextSize = 22
        _TextLabel4.Font = Enum.Font.GothamBlack
        _TextLabel4.TextColor3 = u4.Colors.text
        _TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel4.Parent = _Frame5

        local _TextLabel5 = Instance.new('TextLabel')

        _TextLabel5.Size = UDim2.new(1, -130, 0, 25)
        _TextLabel5.Position = UDim2.new(0, 120, 0, 40)
        _TextLabel5.BackgroundTransparency = 1
        _TextLabel5.Text = u57.description
        _TextLabel5.TextSize = 16
        _TextLabel5.Font = Enum.Font.Gotham
        _TextLabel5.TextColor3 = u4.Colors.textDim
        _TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel5.Parent = _Frame5

        local _TextLabel6 = Instance.new('TextLabel')

        _TextLabel6.Size = UDim2.new(1, -130, 0, 25)
        _TextLabel6.Position = UDim2.new(0, 120, 0, 70)
        _TextLabel6.BackgroundTransparency = 1
        _TextLabel6.Text = '\u{fffd}\u{fffd} ' .. table.concat(u57.features, ' \u{2022} ')
        _TextLabel6.TextSize = 14
        _TextLabel6.Font = Enum.Font.GothamMedium
        _TextLabel6.TextColor3 = u57.primaryColor
        _TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel6.Parent = _Frame5

        _Frame5.InputBegan:Connect(function(p65)
            if p65.UserInputType == Enum.UserInputType.MouseButton1 or p65.UserInputType == Enum.UserInputType.Touch then
                u28.createRipple(_Frame5, p65.Position)

                if u54 then
                    _TweenService:Create(u54, u28.createTweenInfo(), {
                        BackgroundColor3 = u4.Colors.secondary,
                    }):Play()

                    local _UIGlow = u54:FindFirstChild('UIGlow')

                    if _UIGlow then
                        _TweenService:Create(_UIGlow, u28.createTweenInfo(), {ImageTransparency = 1}):Play()
                    end
                end

                u54 = _Frame5
                u55 = u57

                _TweenService:Create(_Frame5, u28.createTweenInfo(), {
                    BackgroundColor3 = u57.primaryColor,
                }):Play()
                _TweenService:Create(u59, u28.createTweenInfo(), {ImageTransparency = 0.7}):Play()

                local _Position = _Frame5.Position
                local v68 = {
                    {
                        Offset = UDim2.new(0, -10, 0, 0),
                        Time = 0.1,
                    },
                    {
                        Offset = UDim2.new(0, 5, 0, 0),
                        Time = 0.1,
                    },
                    {
                        Offset = UDim2.new(0, 0, 0, 0),
                        Time = 0.1,
                    },
                }
                local v69, v70, v71 = ipairs(v68)

                while true do
                    local v72

                    v71, v72 = v69(v70, v71)

                    if v71 == nil then
                        break
                    end

                    _TweenService:Create(_Frame5, u28.createTweenInfo(v72.Time), {
                        Position = _Position + v72.Offset,
                    }):Play()
                    wait(v72.Time)
                end
            end
        end)
        _Frame5.MouseEnter:Connect(function()
            if _Frame5 ~= u54 then
                _TweenService:Create(_Frame5, u28.createTweenInfo(), {
                    BackgroundColor3 = Color3.fromRGB(45, 45, 55),
                }):Play()
                _TweenService:Create(u59, u28.createTweenInfo(), {ImageTransparency = 0.8}):Play()
                _TweenService:Create(_Frame5, u28.createTweenInfo(), {
                    Size = UDim2.new(1, 10, 0, 120),
                }):Play()
            end
        end)
        _Frame5.MouseLeave:Connect(function()
            if _Frame5 ~= u54 then
                _TweenService:Create(_Frame5, u28.createTweenInfo(), {
                    BackgroundColor3 = u4.Colors.secondary,
                    Size = UDim2.new(1, 0, 0, 120),
                }):Play()
                _TweenService:Create(u59, u28.createTweenInfo(), {ImageTransparency = 1}):Play()
            end
        end)
    end

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(1, -40, 0, 50)
    _TextButton.Position = UDim2.new(0, 20, 1, -70)
    _TextButton.BackgroundColor3 = u4.Colors.success
    _TextButton.Text = '\u{fffd}\u{fffd}\u{fe0f} PLAY'
    _TextButton.TextSize = 22
    _TextButton.Font = Enum.Font.GothamBlack
    _TextButton.TextColor3 = u4.Colors.text
    _TextButton.Parent = _Frame3

    u28.makeRounded(_TextButton)

    local u74 = u28.createGlowEffect(_TextButton)

    u74.ImageColor3 = u4.Colors.success
    u74.ImageTransparency = 1

    _TextButton.MouseEnter:Connect(function()
        _TweenService:Create(_TextButton, u28.createTweenInfo(), {
            BackgroundColor3 = Color3.fromRGB(39, 174, 96),
            Size = UDim2.new(1, -35, 0, 50),
        }):Play()
        _TweenService:Create(u74, u28.createTweenInfo(), {ImageTransparency = 0.7}):Play()
    end)
    _TextButton.MouseLeave:Connect(function()
        _TweenService:Create(_TextButton, u28.createTweenInfo(), {
            BackgroundColor3 = u4.Colors.success,
            Size = UDim2.new(1, -40, 0, 50),
        }):Play()
        _TweenService:Create(u74, u28.createTweenInfo(), {ImageTransparency = 1}):Play()
    end)
    _TextButton.MouseButton1Click:Connect(function()
        local v75 = _UserInputService

        u28.createRipple(_TextButton, v75:GetMouseLocation())

        if u55 then
            _TweenService:Create(_TextButton, u28.createTweenInfo(0.1), {
                Size = UDim2.new(1, -44, 0, 48),
            }):Play()

            _TextButton.Text = '\u{fffd}\u{fffd} CARGANDO SCRIPT...'

            pcall(function()
                wait(1)
                _ScreenGui:Destroy()

                if _BlurEffect then
                    _BlurEffect:Destroy()
                end

                loadstring(game:HttpGet(u55.scriptUrl))()
                u28.createNotification('\u{fffd}\u{fffd} Script cargado exitosamente', 'success')
            end)
        else
            _TextButton.Text = '\u{fffd}\u{fffd} Selecciona un juego primero'

            local _Position2 = _TextButton.Position
            local v77 = 0.1
            local v78 = 5

            for _ = 1, 0.4 / v77 do
                local v79 = UDim2.new(0, math.random(-v78, v78), 0, math.random(-v78, v78))

                _TweenService:Create(_TextButton, u28.createTweenInfo(v77 / 2), {
                    Position = _Position2 + v79,
                }):Play()
                wait(v77)
            end

            _TweenService:Create(_TextButton, u28.createTweenInfo(), {
                Position = _Position2,
                BackgroundColor3 = u4.Colors.error,
            }):Play()
            wait(1)

            _TextButton.Text = '\u{fffd}\u{fffd}\u{fe0f} INICIAR SCRIPT'

            _TweenService:Create(_TextButton, u28.createTweenInfo(), {
                BackgroundColor3 = u4.Colors.success,
            }):Play()
            u28.createNotification('\u{fffd}\u{fffd}\u{fe0f} Please select a game before continuing', 'error')
        end
    end)

    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = UDim2.new(0, 35, 0, 35)
    _TextButton2.Position = UDim2.new(1, -45, 0, 12)
    _TextButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.BackgroundTransparency = 0.9
    _TextButton2.Text = '\u{fffd}\u{fffd}'
    _TextButton2.TextSize = 20
    _TextButton2.TextColor3 = u4.Colors.text
    _TextButton2.Parent = _Frame3

    u28.makeRounded(_TextButton2, 8)
    _TextButton2.MouseEnter:Connect(function()
        _TweenService:Create(_TextButton2, u28.createTweenInfo(), {
            BackgroundTransparency = 0.7,
            TextColor3 = u4.Colors.error,
        }):Play()
    end)
    _TextButton2.MouseLeave:Connect(function()
        _TweenService:Create(_TextButton2, u28.createTweenInfo(), {
            BackgroundTransparency = 0.9,
            TextColor3 = u4.Colors.text,
        }):Play()
    end)
    _TextButton2.MouseButton1Click:Connect(function()
        local v81 = _UserInputService

        u28.createRipple(_TextButton2, v81:GetMouseLocation())
        _ScreenGui:Destroy()

        if _BlurEffect then
            _BlurEffect:Destroy()
        end
    end)

    _Frame3.Position = UDim2.new(0.5, -250, -0.5, -200)
    _Frame3.BackgroundTransparency = 1
    _Frame3.Rotation = -5

    _TweenService:Create(_Frame3, u28.createTweenInfo(0.7, Enum.EasingStyle.Back), {
        BackgroundTransparency = 0.1,
        Position = UDim2.new(0.5, -250, 0.5, -200),
        Rotation = 0,
    }):Play()
    _TweenService:Create(_BlurEffect, u28.createTweenInfo(0.5), {Size = 15}):Play()
end

local v83, v84 = pcall(v82)

if not v83 then
    warn('Error al crear la interfaz: ' .. tostring(v84))
    u28.createNotification('\u{fffd}\u{fffd} Error al iniciar la interfaz. Por favor, int\u{e9}ntalo de nuevo.', 'error')
end
