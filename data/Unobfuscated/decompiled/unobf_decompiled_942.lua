
local v1 = {}

v1.__index = v1

local _TweenService = game:GetService('TweenService')
local _RunService = game:GetService('RunService')
local _LocalPlayer = game:GetService('Players').LocalPlayer
local u5 = false
local u6 = 0
local u7 = 1

local function u14(p8, p9)
    local v10, v11, v12 = pairs(p9)

    while true do
        local v13

        v12, v13 = v10(v11, v12)

        if v12 == nil then
            break
        end
        if p8 == v13 then
            return true
        end
    end

    return false
end
local function u23(p15, p16, p17)
    local v18 = Instance.new(p15)
    local v19, v20, v21 = pairs(p16)

    while true do
        local v22

        v21, v22 = v19(v20, v21)

        if v21 == nil then
            break
        end

        v18[v21] = v22
    end

    if p17 then
        v18.Parent = p17
    end

    return v18
end

function v1.CreateKeySystem(_, p24)
    local u25 = 'Zenx Hub'
    local v26 = p24.Description or 'Premium Access Required'
    local u27 = p24.Keys or {
        'Zenx-FREE-KEY',
        'Zenx key',
    }
    local v28 = p24.KeyNote or 'Get your key from our Discord server!'
    local u29 = p24.Callback or function(_) end
    local u30 = p24.SaveKey ~= false
    local u31 = p24.FileName or 'Byhalis.txt'
    local u32 = Color3.fromRGB(138, 43, 226)
    local v33 = Color3.fromRGB(155, 89, 182)
    local v34 = Color3.fromRGB(75, 0, 130)
    local v35 = Color3.fromRGB(148, 0, 211)
    local u36 = Color3.fromRGB(191, 64, 191)

    Color3.fromRGB(102, 51, 153)

    if not (u30 and (isfile and (readfile and (isfile(u31) and u14(readfile(u31), u27))))) then
        local _ScreenGui = u23('ScreenGui', {
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
            IgnoreGuiInset = true,
            Name = 'KeySystemGui',
        }, _RunService:IsStudio() and _LocalPlayer.PlayerGui or gethui and gethui() or game:GetService('CoreGui'))
        local _Frame = u23('Frame', {
            BackgroundColor3 = Color3.fromRGB(20, 10, 35),
            BackgroundTransparency = 0.3,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 1, 0),
            Position = UDim2.new(0, 0, 0, 0),
            Name = 'BlurBackground',
        }, _ScreenGui)

        _TweenService:Create(u23('UIGradient', {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 10, 35)),
                ColorSequenceKeypoint.new(0.3, Color3.fromRGB(35, 15, 50)),
                ColorSequenceKeypoint.new(0.7, Color3.fromRGB(25, 5, 40)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 20, 45)),
            }),
            Rotation = 45,
        }, _Frame), TweenInfo.new(8, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {Rotation = 225}):Play()

        for v39 = 1, 25 do
            local v40 = v39
            local v41 = math.random(1, 6)
            local _Frame2 = u23('Frame', {
                BackgroundColor3 = v40 <= 15 and u32 and u32 or (v40 <= 20 and u36 and u36 or v33),
                BackgroundTransparency = math.random(70, 90) / 100,
                BorderSizePixel = 0,
                Size = UDim2.new(0, v41, 0, v41),
                Position = UDim2.new(math.random(0, 100) / 100, 0, math.random(0, 100) / 100, 0),
                Name = 'Particle' .. v40,
            }, _Frame)

            u23('UICorner', {
                CornerRadius = UDim.new(1, 0),
            }, _Frame2)

            if v40 <= 10 then
                local _Frame3 = u23('Frame', {
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Size = UDim2.new(1, 4, 1, 4),
                    BackgroundColor3 = _Frame2.BackgroundColor3,
                    BackgroundTransparency = 0.9,
                    BorderSizePixel = 0,
                    ZIndex = _Frame2.ZIndex - 1,
                }, _Frame2)

                u23('UICorner', {
                    CornerRadius = UDim.new(1, 0),
                }, _Frame3)
                _TweenService:Create(_Frame3, TweenInfo.new(math.random(2, 4), Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                    BackgroundTransparency = 0.95,
                    Size = UDim2.new(1, 8, 1, 8),
                }):Play()
            end

            local v44 = math.random(8, 30)

            _TweenService:Create(_Frame2, TweenInfo.new(v44, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                Position = UDim2.new(math.random(0, 100) / 100, 0, math.random(0, 100) / 100, 0),
                BackgroundTransparency = math.random(40, 95) / 100,
                Rotation = math.random(-180, 180),
            }):Play()
        end

        local _Frame4 = u23('Frame', {
            AnchorPoint = Vector2.new(0.5, 0.5),
            BackgroundColor3 = Color3.fromRGB(35, 20, 50),
            BackgroundTransparency = 0.05,
            BorderSizePixel = 0,
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(0, 340, 0, 320),
            Name = 'KeyContainer',
        }, _Frame)

        u23('UICorner', {
            CornerRadius = UDim.new(0, 18),
        }, _Frame4)

        for v46 = 1, 3 do
            local v47 = v46
            local _Frame5 = u23('Frame', {
                BackgroundColor3 = Color3.fromRGB(200 + v47 * 10, 150 + v47 * 20, 255),
                BackgroundTransparency = 0.94 + v47 * 0.02,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 1, 0),
                Name = 'GlassLayer' .. v47,
            }, _Frame4)

            u23('UICorner', {
                CornerRadius = UDim.new(0, 18),
            }, _Frame5)
        end

        local _UIStroke = u23('UIStroke', {
            Color = u32,
            Thickness = 2.5,
            Transparency = 0.2,
            ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        }, _Frame4)

        for v50 = 1, 3 do
            local v51 = 8 + v50 * 4
            local _Frame6 = u23('Frame', {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.new(1, v51, 1, v51),
                BackgroundColor3 = v50 == 1 and u32 and u32 or (v50 == 2 and u36 and u36 or v33),
                BackgroundTransparency = 0.8 + v50 * 0.05,
                BorderSizePixel = 0,
                ZIndex = _Frame4.ZIndex - v50,
            }, _Frame)

            u23('UICorner', {
                CornerRadius = UDim.new(0, 22 + v50 * 2),
            }, _Frame6)
            _TweenService:Create(_Frame6, TweenInfo.new(2 + v50, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                BackgroundTransparency = 0.95,
                Size = UDim2.new(1, v51 + 8, 1, v51 + 8),
            }):Play()
        end

        local _TextButton = u23('TextButton', {
            Font = Enum.Font.GothamBold,
            Text = '\u{d7}',
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextSize = 22,
            BackgroundColor3 = Color3.fromRGB(150, 50, 150),
            BackgroundTransparency = 0.1,
            BorderSizePixel = 0,
            Position = UDim2.new(1, -35, 0, 8),
            Size = UDim2.new(0, 28, 0, 28),
            Name = 'CloseButton',
        }, _Frame4)

        u23('UICorner', {
            CornerRadius = UDim.new(0, 8),
        }, _TextButton)

        local _Frame7 = u23('Frame', {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(1, 6, 1, 6),
            BackgroundColor3 = Color3.fromRGB(255, 100, 200),
            BackgroundTransparency = 0.9,
            BorderSizePixel = 0,
            ZIndex = _TextButton.ZIndex - 1,
        }, _TextButton)

        u23('UICorner', {
            CornerRadius = UDim.new(0, 12),
        }, _Frame7)

        local _TextLabel = u23('TextLabel', {
            Font = Enum.Font.GothamBold,
            Text = '',
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextSize = 32,
            TextStrokeColor3 = Color3.fromRGB(138, 43, 226),
            TextStrokeTransparency = 0.3,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0, 35),
            Size = UDim2.new(0, 300, 0, 40),
            TextXAlignment = Enum.TextXAlignment.Center,
            Name = 'TitleLabel',
        }, _Frame4)
        local _UIGradient = u23('UIGradient', {
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
                ColorSequenceKeypoint.new(0.3, Color3.fromRGB(220, 180, 255)),
                ColorSequenceKeypoint.new(0.7, Color3.fromRGB(180, 120, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(138, 43, 226)),
            }),
            Rotation = 45,
        }, _TextLabel)
        local _TextLabel2 = u23('TextLabel', {
            Font = Enum.Font.GothamBold,
            Text = '',
            TextColor3 = Color3.fromRGB(0, 0, 0),
            TextSize = 32,
            TextTransparency = 0.7,
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 2, 0, 37),
            Size = UDim2.new(0, 300, 0, 40),
            TextXAlignment = Enum.TextXAlignment.Center,
            ZIndex = _TextLabel.ZIndex - 1,
            Name = 'TitleShadow',
        }, _Frame4)

        for v58 = 1, 3 do
            local _Frame8 = u23('Frame', {
                BackgroundColor3 = v58 == 1 and Color3.fromRGB(138, 43, 226) or (v58 == 2 and u36 and u36 or v33),
                BackgroundTransparency = 0.85 + v58 * 0.03,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0, 35),
                Size = UDim2.new(0, 180 + v58 * 20, 0, 35 + v58 * 5),
                ZIndex = _TextLabel.ZIndex - (v58 + 1),
                Name = 'TitleGlow' .. v58,
            }, _Frame4)

            u23('UICorner', {
                CornerRadius = UDim.new(0, 15 + v58),
            }, _Frame8)
            _TweenService:Create(_Frame8, TweenInfo.new(1.5 + v58, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                BackgroundTransparency = 0.7 + v58 * 0.05,
                Size = UDim2.new(0, 200 + v58 * 25, 0, 40 + v58 * 8),
            }):Play()
        end

        _TweenService:Create(_UIGradient, TweenInfo.new(6, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, false), {Rotation = 405}):Play()

        local function v71()
            local u60 = '|'
            local u61 = true

            local function v62()
                while _ScreenGui.Parent and u61 do
                    _TextLabel.Text = _TextLabel.Text:gsub('|', '') .. u60
                    _TextLabel2.Text = _TextLabel.Text

                    wait(0.5)

                    if u61 then
                        _TextLabel.Text = _TextLabel.Text:gsub('|', '')
                        _TextLabel2.Text = _TextLabel.Text

                        wait(0.5)
                    end
                end
            end

            while true do
                if not _ScreenGui.Parent then
                    return
                end

                u61 = false

                for v63 = 1, #u25 do
                    if not _ScreenGui.Parent then
                        break
                    end

                    local v64 = string.sub(u25, 1, v63)

                    _TextLabel.Text = v64
                    _TextLabel2.Text = v64
                    _TextLabel.TextSize = 38
                    _TextLabel2.TextSize = 38

                    _TweenService:Create(_TextLabel, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {TextSize = 32}):Play()
                    _TweenService:Create(_TextLabel2, TweenInfo.new(0.15, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {TextSize = 32}):Play()

                    local v65 = {
                        Color3.fromRGB(255, 255, 255),
                        Color3.fromRGB(255, 200, 255),
                        Color3.fromRGB(200, 255, 255),
                    }
                    local _TextStrokeColor3 = _TextLabel.TextStrokeColor3

                    _TextLabel.TextStrokeColor3 = v65[math.random(1, 3)]

                    _TweenService:Create(_TextLabel, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextStrokeColor3 = _TextStrokeColor3}):Play()

                    local v67 = {
                        Color = u36,
                        Transparency = 0.1,
                    }

                    _TweenService:Create(_UIStroke, TweenInfo.new(0.1, Enum.EasingStyle.Quad), v67):Play()

                    local v68 = {
                        Color = u32,
                        Transparency = 0.2,
                    }

                    _TweenService:Create(_UIStroke, TweenInfo.new(0.2, Enum.EasingStyle.Quad), v68):Play()
                    wait(0.1)
                end

                u61 = true

                spawn(v62)
                wait(3)

                u61 = false

                for v69 = #u25, 0, -1 do
                    if not _ScreenGui.Parent then
                        break
                    end

                    local v70 = string.sub(u25, 1, v69)

                    _TextLabel.Text = v70
                    _TextLabel2.Text = v70
                    _TextLabel.TextSize = 34
                    _TextLabel2.TextSize = 34

                    _TweenService:Create(_TextLabel, TweenInfo.new(0.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextSize = 32}):Play()
                    _TweenService:Create(_TextLabel2, TweenInfo.new(0.05, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextSize = 32}):Play()
                    _TweenService:Create(_TextLabel, TweenInfo.new(0.04, Enum.EasingStyle.Quad), {TextTransparency = 0.5}):Play()
                    _TweenService:Create(_TextLabel, TweenInfo.new(0.04, Enum.EasingStyle.Quad), {TextTransparency = 0}):Play()
                    wait(0.05)
                end

                wait(1)
            end
        end

        spawn(v71)

        for v72 = 1, 20 do
            local v73 = v72
            local v74 = v73 <= 8 and 1 or (v73 <= 14 and 2 or 3)
            local v75 = v74 == 1 and 2 or (v74 == 2 and 3 or 1)
            local _Frame9 = u23('Frame', {
                BackgroundColor3 = v74 == 1 and Color3.fromRGB(255, 255, 255) or (v74 == 2 and u36 and u36 or v33),
                BackgroundTransparency = 0.6,
                BorderSizePixel = 0,
                Size = UDim2.new(0, v75, 0, v75),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, math.random(-120, 120), 0, 35 + math.random(-30, 30)),
                ZIndex = _TextLabel.ZIndex + 1,
                Name = 'Sparkle' .. v73,
            }, _Frame4)

            if v74 == 3 then
                u23('UICorner', {
                    CornerRadius = UDim.new(0, 1),
                }, _Frame9)
            else
                u23('UICorner', {
                    CornerRadius = UDim.new(1, 0),
                }, _Frame9)
            end

            local v77 = math.random(10, 40) / 10

            _TweenService:Create(_Frame9, TweenInfo.new(v77, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut, -1, true), {
                BackgroundTransparency = 0.2,
                Size = UDim2.new(0, v75 + 2, 0, v75 + 2),
                Position = UDim2.new(0.5, math.random(-140, 140), 0, 35 + math.random(-35, 35)),
                Rotation = math.random(-360, 360),
            }):Play()
        end

        local _TextLabel3 = u23('TextLabel', {
            Font = Enum.Font.Gotham,
            Text = v26,
            TextColor3 = Color3.fromRGB(220, 200, 255),
            TextSize = 15,
            TextWrapped = true,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 20, 0, 65),
            Size = UDim2.new(1, -40, 0, 30),
            TextXAlignment = Enum.TextXAlignment.Center,
            Name = 'DescLabel',
        }, _Frame4)

        u23('TextLabel', {
            Font = Enum.Font.Gotham,
            Text = v26,
            TextColor3 = Color3.fromRGB(180, 120, 255),
            TextTransparency = 0.8,
            TextSize = 15,
            TextWrapped = true,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 21, 0, 66),
            Size = UDim2.new(1, -40, 0, 30),
            TextXAlignment = Enum.TextXAlignment.Center,
            ZIndex = _TextLabel3.ZIndex - 1,
            Name = 'DescGlow',
        }, _Frame4)

        local _Frame10 = u23('Frame', {
            BackgroundColor3 = Color3.fromRGB(50, 35, 70),
            BackgroundTransparency = 0.1,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 20, 0, 110),
            Size = UDim2.new(1, -40, 0, 45),
            Name = 'InputFrame',
        }, _Frame4)

        u23('UICorner', {
            CornerRadius = UDim.new(0, 12),
        }, _Frame10)

        local _UIStroke2 = u23('UIStroke', {
            Color = Color3.fromRGB(160, 120, 200),
            Thickness = 1.5,
            Transparency = 0.4,
        }, _Frame10)
        local _Frame11 = u23('Frame', {
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.new(0.5, 0, 0.5, 0),
            Size = UDim2.new(1, 4, 1, 4),
            BackgroundColor3 = Color3.fromRGB(160, 120, 200),
            BackgroundTransparency = 0.9,
            BorderSizePixel = 0,
            ZIndex = _Frame10.ZIndex - 1,
        }, _Frame10)

        u23('UICorner', {
            CornerRadius = UDim.new(0, 14),
        }, _Frame11)

        local _TextBox = u23('TextBox', {
            Font = Enum.Font.Gotham,
            PlaceholderText = 'Enter your premium key...',
            PlaceholderColor3 = Color3.fromRGB(170, 140, 200),
            Text = '',
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextSize = 14,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 15, 0, 0),
            Size = UDim2.new(1, -30, 1, 0),
            TextXAlignment = Enum.TextXAlignment.Left,
            ClearTextOnFocus = false,
            Name = 'KeyInput',
        }, _Frame10)

        _TextBox.Focused:Connect(function()
            local v83 = {
                Color = u36,
                Transparency = 0.1,
                Thickness = 3,
            }

            _TweenService:Create(_UIStroke2, TweenInfo.new(0.3, Enum.EasingStyle.Quad), v83):Play()
            _TweenService:Create(_Frame10, TweenInfo.new(0.3, Enum.EasingStyle.Back), {
                Size = UDim2.new(1, -32, 0, 50),
            }):Play()
            _TweenService:Create(_Frame11, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                BackgroundTransparency = 0.7,
                Size = UDim2.new(1, 8, 1, 8),
            }):Play()
        end)
        _TextBox.FocusLost:Connect(function()
            _TweenService:Create(_UIStroke2, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                Color = Color3.fromRGB(160, 120, 200),
                Transparency = 0.4,
                Thickness = 1.5,
            }):Play()
            _TweenService:Create(_Frame10, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                Size = UDim2.new(1, -40, 0, 45),
            }):Play()
            _TweenService:Create(_Frame11, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                BackgroundTransparency = 0.9,
                Size = UDim2.new(1, 4, 1, 4),
            }):Play()
        end)

        local _Frame12 = u23('Frame', {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 20, 0, 170),
            Size = UDim2.new(1, -40, 0, 80),
            Name = 'ButtonsFrame',
        }, _Frame4)

        local function v89(p85, p86)
            local _TextButton2 = u23('TextButton', p85, p86)

            u23('UICorner', {
                CornerRadius = UDim.new(0, 10),
            }, _TextButton2)

            local _Frame13 = u23('Frame', {
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Size = UDim2.new(1, 4, 1, 4),
                BackgroundColor3 = p85.BackgroundColor3,
                BackgroundTransparency = 0.9,
                BorderSizePixel = 0,
                ZIndex = _TextButton2.ZIndex - 1,
            }, _TextButton2)

            u23('UICorner', {
                CornerRadius = UDim.new(0, 12),
            }, _Frame13)

            return _TextButton2, _Frame13
        end

        local u90, v91 = v89({
            Font = Enum.Font.GothamBold,
            Text = 'JOIN DISCORD',
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextSize = 13,
            BackgroundColor3 = v34,
            BackgroundTransparency = 0.05,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 35),
            Name = 'DiscordButton',
        }, _Frame12)
        local u92, v93 = v89({
            Font = Enum.Font.GothamBold,
            Text = 'GET KEY',
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextSize = 13,
            BackgroundColor3 = v35,
            BackgroundTransparency = 0.05,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 0, 0, 42),
            Size = UDim2.new(0.48, 0, 0, 35),
            Name = 'GetKeyButton',
        }, _Frame12)
        local v94, v95 = v89({
            Font = Enum.Font.GothamBold,
            Text = 'VERIFY KEY',
            TextColor3 = Color3.fromRGB(255, 255, 255),
            TextSize = 13,
            BackgroundColor3 = v33,
            BackgroundTransparency = 0.05,
            BorderSizePixel = 0,
            Position = UDim2.new(0.52, 0, 0, 42),
            Size = UDim2.new(0.48, 0, 0, 35),
            Name = 'VerifyButton',
        }, _Frame12)
        local _TextLabel4 = u23('TextLabel', {
            Font = Enum.Font.Gotham,
            Text = v28,
            TextColor3 = Color3.fromRGB(200, 180, 220),
            TextSize = 12,
            TextWrapped = true,
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 20, 0, 260),
            Size = UDim2.new(1, -40, 0, 30),
            TextXAlignment = Enum.TextXAlignment.Center,
            Name = 'KeyNoteLabel',
        }, _Frame4)
        local _TextLabel5 = u23('TextLabel', {
            Font = Enum.Font.GothamBold,
            Text = '',
            TextColor3 = Color3.fromRGB(255, 150, 255),
            TextSize = 12,
            BackgroundColor3 = Color3.fromRGB(40, 30, 50),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Position = UDim2.new(0, 20, 0, 290),
            Size = UDim2.new(1, -40, 0, 20),
            TextXAlignment = Enum.TextXAlignment.Center,
            Visible = false,
            Name = 'StatusLabel',
        }, _Frame4)

        u23('UICorner', {
            CornerRadius = UDim.new(0, 6),
        }, _TextLabel5)

        local function v102(p98, p99, p100, p101)
            p98.MouseEnter:Connect(function()
                _TweenService:Create(p98, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                    BackgroundColor3 = p100,
                    Size = UDim2.new(p98.Size.X.Scale, p98.Size.X.Offset, p98.Size.Y.Scale, p98.Size.Y.Offset + 3),
                    TextSize = p98.TextSize + 1,
                }):Play()
                _TweenService:Create(p99, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                    BackgroundTransparency = 0.7,
                    Size = UDim2.new(1, 8, 1, 8),
                }):Play()
            end)
            p98.MouseLeave:Connect(function()
                _TweenService:Create(p98, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                    BackgroundColor3 = p101,
                    Size = UDim2.new(p98.Size.X.Scale, p98.Size.X.Offset, p98.Size.Y.Scale, p98.Size.Y.Offset - 3),
                    TextSize = p98.TextSize - 1,
                }):Play()
                _TweenService:Create(p99, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                    BackgroundTransparency = 0.9,
                    Size = UDim2.new(1, 4, 1, 4),
                }):Play()
            end)
        end

        v102(u90, v91, Color3.fromRGB(95, 15, 150), v34)
        v102(u92, v93, Color3.fromRGB(168, 20, 231), v35)
        v102(v94, v95, Color3.fromRGB(175, 109, 202), v33)

        local function u113()
            local _Frame14 = u23('Frame', {
                BackgroundColor3 = Color3.fromRGB(150, 50, 255),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 1, 0),
                Name = 'ScreenFlash',
            }, _Frame)

            _TweenService:Create(_Frame14, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {BackgroundTransparency = 0.8}):Play()
            _TweenService:Create(_Frame14, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {BackgroundTransparency = 1}):Play()

            local _Frame15 = u23('Frame', {
                BackgroundColor3 = Color3.fromRGB(150, 50, 255),
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 1, 0),
                Name = 'SuccessOverlay',
            }, _Frame4)

            u23('UICorner', {
                CornerRadius = UDim.new(0, 18),
            }, _Frame15)

            for v105 = 1, 3 do
                local _TextLabel6 = u23('TextLabel', {
                    Font = Enum.Font.GothamBold,
                    Text = '\u{2713}',
                    TextColor3 = Color3.fromRGB(255, 255, 255),
                    TextTransparency = v105 == 1 and 0 or 0.5,
                    TextSize = 80 + v105 * 5,
                    BackgroundTransparency = 1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.new(0.5, (v105 - 1) * 2, 0.5, (v105 - 1) * 2),
                    Size = UDim2.new(0, 100, 0, 100),
                    TextScaled = true,
                    ZIndex = 10 - v105,
                    Name = 'CheckMark' .. v105,
                }, _Frame15)

                _TextLabel6.Size = UDim2.new(0, 0, 0, 0)

                _TweenService:Create(_TextLabel6, TweenInfo.new(0.8 + v105 * 0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                    Size = UDim2.new(0, 100, 0, 100),
                }):Play()
            end

            local _TextLabel7 = u23('TextLabel', {
                Font = Enum.Font.GothamBold,
                Text = 'ACCESS GRANTED!',
                TextColor3 = Color3.fromRGB(255, 255, 255),
                TextSize = 20,
                TextTransparency = 1,
                BackgroundTransparency = 1,
                Position = UDim2.new(0, 0, 0.7, 0),
                Size = UDim2.new(1, 0, 0, 30),
                TextXAlignment = Enum.TextXAlignment.Center,
                Name = 'SuccessText',
            }, _Frame15)

            _TweenService:Create(_Frame15, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {BackgroundTransparency = 0.1}):Play()
            wait(0.3)
            _TweenService:Create(_TextLabel7, TweenInfo.new(0.5, Enum.EasingStyle.Back), {
                TextTransparency = 0,
                TextSize = 22,
            }):Play()
            _TweenService:Create(_UIStroke, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {
                Color = Color3.fromRGB(150, 50, 255),
                Thickness = 4,
            }):Play()

            for v108 = 1, 40 do
                local _Frame16 = u23('Frame', {
                    BackgroundColor3 = v108 <= 20 and Color3.fromRGB(150, 50, 255) or (v108 <= 30 and u36 or Color3.fromRGB(255, 255, 255)),
                    BackgroundTransparency = 0,
                    BorderSizePixel = 0,
                    Size = UDim2.new(0, math.random(2, 12), 0, math.random(2, 12)),
                    Position = UDim2.new(0.5, 0, 0.5, 0),
                    Name = 'SuccessParticle' .. v108,
                }, _Frame4)

                u23('UICorner', {
                    CornerRadius = UDim.new(math.random(0, 1), 0),
                }, _Frame16)

                local v110 = math.random(-300, 300)
                local v111 = math.random(-300, 300)
                local u112 = math.random(15, 35) / 10

                _TweenService:Create(_Frame16, TweenInfo.new(u112, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    Position = UDim2.new(0.5, v110, 0.5, v111),
                    BackgroundTransparency = 1,
                    Rotation = math.random(-720, 720),
                    Size = UDim2.new(0, 0, 0, 0),
                }):Play()
                spawn(function()
                    wait(u112)
                    _Frame16:Destroy()
                end)
            end

            wait(0.5)
            spawn(function()
                wait(2)
                _Frame14:Destroy()
            end)
        end
        local function u123()
            local v114 = tick()

            if u5 then
                _TextLabel5.Text = '\u{23f3} Please wait...'
                _TextLabel5.TextColor3 = Color3.fromRGB(255, 200, 100)
                _TextLabel5.BackgroundColor3 = Color3.fromRGB(60, 50, 30)
                _TextLabel5.BackgroundTransparency = 0.2
                _TextLabel5.Visible = true

                wait(1)

                _TextLabel5.Visible = false

                return
            elseif v114 - u6 >= u7 then
                u5 = true
                u6 = v114

                local _Text = _TextBox.Text

                if _Text == '' then
                    _TextLabel5.Text = '\u{26a0} Please enter a key!'
                    _TextLabel5.TextColor3 = Color3.fromRGB(255, 180, 255)
                    _TextLabel5.BackgroundColor3 = Color3.fromRGB(60, 30, 60)
                    _TextLabel5.BackgroundTransparency = 0.2
                    _TextLabel5.Visible = true

                    local _Position = _Frame10.Position

                    for v117 = 1, 8 do
                        _Frame10.Position = _Position + UDim2.new(0, v117 % 2 == 0 and 10 or -10, 0, 0)

                        wait(0.06)
                    end

                    _Frame10.Position = _Position

                    wait(2)

                    _TextLabel5.Visible = false
                    u5 = false
                else
                    if u14(_Text, u27) then
                        _TextLabel5.Text = '\u{2713} Key Verified! Loading...'
                        _TextLabel5.TextColor3 = Color3.fromRGB(200, 150, 255)
                        _TextLabel5.BackgroundColor3 = Color3.fromRGB(50, 30, 70)
                        _TextLabel5.BackgroundTransparency = 0.2
                        _TextLabel5.Visible = true

                        u113()

                        if u30 and writefile then
                            writefile(u31, _Text)
                        end

                        wait(2.5)
                        _ScreenGui:Destroy()
                        u29(true)
                    else
                        _TextLabel5.Text = '\u{2717} Invalid Key!'
                        _TextLabel5.TextColor3 = Color3.fromRGB(255, 120, 255)
                        _TextLabel5.BackgroundColor3 = Color3.fromRGB(60, 35, 60)
                        _TextLabel5.BackgroundTransparency = 0.2
                        _TextLabel5.Visible = true

                        local _Position2 = _Frame4.Position

                        for v119 = 1, 12 do
                            _Frame4.Position = _Position2 + UDim2.new(0, v119 % 2 == 0 and 15 or -15, 0, 0)

                            wait(0.04)
                        end

                        _Frame4.Position = _Position2

                        _TweenService:Create(_UIStroke, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                            Color = Color3.fromRGB(255, 0, 0),
                            Thickness = 4,
                        }):Play()
                        _TweenService:Create(_UIStroke, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                            Color = Color3.fromRGB(255, 120, 255),
                            Thickness = 3,
                        }):Play()
                        wait(0.5)

                        local v120 = {
                            Color = u32,
                            Thickness = 2.5,
                        }

                        _TweenService:Create(_UIStroke, TweenInfo.new(0.5, Enum.EasingStyle.Quad), v120):Play()

                        _TextBox.Text = ''

                        wait(2)

                        _TextLabel5.Visible = false
                    end

                    u5 = false
                end
            else
                _TextLabel5.Text = '\u{26a0} Too fast! Slow down.'
                _TextLabel5.TextColor3 = Color3.fromRGB(255, 150, 100)
                _TextLabel5.BackgroundColor3 = Color3.fromRGB(60, 40, 30)
                _TextLabel5.BackgroundTransparency = 0.2
                _TextLabel5.Visible = true

                local _Position3 = _Frame4.Position

                for v122 = 1, 4 do
                    _Frame4.Position = _Position3 + UDim2.new(0, v122 % 2 == 0 and 5 or -5, 0, 0)

                    wait(0.05)
                end

                _Frame4.Position = _Position3

                wait(1.5)

                _TextLabel5.Visible = false

                return
            end
        end

        u90.Activated:Connect(function()
            if setclipboard then
                setclipboard('https://discord.gg/7xQhk5nD6R')
            end

            _TextLabel5.Text = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Discord link copied!'
            _TextLabel5.TextColor3 = Color3.fromRGB(180, 120, 255)
            _TextLabel5.BackgroundColor3 = Color3.fromRGB(40, 30, 60)
            _TextLabel5.BackgroundTransparency = 0.2
            _TextLabel5.Visible = true

            _TweenService:Create(u90, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
                Size = UDim2.new(1, -4, 0, 33),
            }):Play()
            _TweenService:Create(u90, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
                Size = UDim2.new(1, 0, 0, 35),
            }):Play()
            wait(2.5)

            _TextLabel5.Visible = false
        end)
        u92.Activated:Connect(function()
            if setclipboard then
                setclipboard('https://discord.gg/7xQhk5nD6R')
            end

            _TextLabel5.Text = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Key link copied!'
            _TextLabel5.TextColor3 = Color3.fromRGB(200, 150, 255)
            _TextLabel5.BackgroundColor3 = Color3.fromRGB(50, 30, 60)
            _TextLabel5.BackgroundTransparency = 0.2
            _TextLabel5.Visible = true

            _TweenService:Create(u92, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
                Size = UDim2.new(0.48, -2, 0, 33),
            }):Play()
            _TweenService:Create(u92, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
                Size = UDim2.new(0.48, 0, 0, 35),
            }):Play()
            wait(2.5)

            _TextLabel5.Visible = false
        end)
        v94.Activated:Connect(u123)
        _TextButton.Activated:Connect(function()
            _TweenService:Create(_Frame4, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
                Size = UDim2.new(0, 0, 0, 0),
                BackgroundTransparency = 1,
                Rotation = 180,
            }):Play()
            _TweenService:Create(_Frame, TweenInfo.new(0.5, Enum.EasingStyle.Quad), {BackgroundTransparency = 1}):Play()
            wait(0.6)
            _ScreenGui:Destroy()
        end)
        _TextBox.FocusLost:Connect(function(p124)
            if p124 then
                u123()
            end
        end)

        _Frame4.Size = UDim2.new(0, 0, 0, 0)
        _Frame4.BackgroundTransparency = 1
        _Frame4.Rotation = -180

        _TweenService:Create(_Frame4, TweenInfo.new(1.2, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 340, 0, 320),
            BackgroundTransparency = 0.05,
            Rotation = 0,
        }):Play()

        local v125 = {
            _TextLabel,
            _TextLabel3,
            _Frame10,
            _Frame12,
            _TextLabel4,
        }
        local v126, v127, v128 = pairs(v125)

        while true do
            local v129

            v128, v129 = v126(v127, v128)

            if v128 == nil then
                break
            end

            v129.Position = v129.Position + UDim2.new(0, 0, 0, 50)
            v129.BackgroundTransparency = 1
            v129.Rotation = math.random(-45, 45)

            _TweenService:Create(v129, TweenInfo.new(0.8 + v128 * 0.1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
                Position = v129.Position - UDim2.new(0, 0, 0, 50),
                Rotation = 0,
            }):Play()

            if v129.BackgroundTransparency then
                _TweenService:Create(v129, TweenInfo.new(0.6 + v128 * 0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                    BackgroundTransparency = v129.BackgroundTransparency,
                }):Play()
            end
        end

        return _ScreenGui
    end

    u29(true)
end

v1:CreateKeySystem({
    Description = '',
    Keys = {
        'ZenxOnTop',
        'ZenxOnTop',
        '',
    },
    KeyNote = '',
    SaveKey = false,
    FileName = 'BlaBla.txt',
    Callback = function(p130)
        if p130 then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/GLAMZORO/Los/refs/heads/main/Los'))()
        end
    end,
})
