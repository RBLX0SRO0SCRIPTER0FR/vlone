
local _TweenService = game:GetService('TweenService')
local _CoreGui = game:GetService('CoreGui')

game:GetService('Players')

local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local u5 = {
    COLORS = {
        PRIMARY = Color3.fromRGB(17, 17, 25),
        SECONDARY = Color3.fromRGB(22, 22, 30),
        ACCENT = Color3.fromRGB(90, 105, 255),
        TEXT_PRIMARY = Color3.fromRGB(255, 255, 255),
        TEXT_SECONDARY = Color3.fromRGB(180, 180, 180),
        BUTTON = Color3.fromRGB(30, 30, 40),
        BUTTON_HOVER = Color3.fromRGB(40, 40, 50),
        LOADING_BAR = Color3.fromRGB(90, 105, 255),
        SUCCESS = Color3.fromRGB(70, 200, 120),
    },
    LINKS = {
        YOUTUBE = 'https://youtu.be/pb3or3ny9Go?si=bg9jtHwphXNdsY1z',
        DISCORD = 'https://discord.gg/nilhub',
    },
    TWEEN_INFO = {
        SHORT = TweenInfo.new(0.3, Enum.EasingStyle.Quart),
        MEDIUM = TweenInfo.new(0.5, Enum.EasingStyle.Quart),
        LONG = TweenInfo.new(0.8, Enum.EasingStyle.Quart),
    },
}
local u23 = {
    create = function(p6, p7, p8)
        local v9 = Instance.new(p6)
        local v10, v11, v12 = pairs(p7 or {})

        while true do
            local v13

            v12, v13 = v10(v11, v12)

            if v12 == nil then
                break
            end

            v9[v12] = v13
        end

        local v14, v15, v16 = ipairs(p8 or {})

        while true do
            local v17

            v16, v17 = v14(v15, v16)

            if v16 == nil then
                break
            end

            v17.Parent = v9
        end

        return v9
    end,
    tween = function(p18, p19, p20)
        local v21 = _TweenService:Create(p18, TweenInfo.new(p19, Enum.EasingStyle.Quart), p20)

        v21:Play()

        return v21
    end,
    gradient = function(p22)
        return ColorSequence.new({
            ColorSequenceKeypoint.new(0, p22[1]),
            ColorSequenceKeypoint.new(1, p22[2]),
        })
    end,
}
local v35 = {
    new = function()
        local v24 = {
            Name = 'NilHubInterface',
            Parent = _CoreGui,
        }
        local _ScreenGui = u23.create('ScreenGui', v24)
        local _Frame = u23.create('Frame', {
            Parent = _ScreenGui,
            Size = UDim2.new(0, 400, 0, 250),
            Position = UDim2.new(0.5, -200, 0.5, -125),
            BackgroundColor3 = u5.COLORS.PRIMARY,
            BorderSizePixel = 0,
        })

        u23.create('UICorner', {
            Parent = _Frame,
            CornerRadius = UDim.new(0, 6),
        })

        local _Frame2 = u23.create('Frame', {
            Parent = _Frame,
            Size = UDim2.new(0, 80, 0, 24),
            Position = UDim2.new(0.7, 0, 0, -12),
            BackgroundColor3 = u5.COLORS.ACCENT,
            ZIndex = 2,
        })

        u23.create('UICorner', {
            Parent = _Frame2,
            CornerRadius = UDim.new(0, 4),
        })
        u23.create('TextLabel', {
            Parent = _Frame2,
            Size = UDim2.new(1, 0, 1, 0),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            Text = 'PREMIUM',
            TextColor3 = u5.COLORS.TEXT_PRIMARY,
            TextSize = 12,
            ZIndex = 2,
        })
        u23.create('TextLabel', {
            Parent = _Frame,
            Size = UDim2.new(1, 0, 0, 40),
            Position = UDim2.new(0, 0, 0.1, 0),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            Text = 'NilHub Private',
            TextColor3 = u5.COLORS.TEXT_PRIMARY,
            TextSize = 28,
        })
        u23.create('TextLabel', {
            Parent = _Frame,
            Size = UDim2.new(1, 0, 0, 60),
            Position = UDim2.new(0, 0, 0.3, 0),
            BackgroundTransparency = 1,
            Font = Enum.Font.Gotham,
            Text = 'Premium Script\nJoin Discord & Open Ticket to Purchase\nWatch Showcase for Features',
            TextColor3 = u5.COLORS.TEXT_SECONDARY,
            TextSize = 14,
        })

        local _Frame3 = u23.create('Frame', {
            Parent = _Frame,
            Size = UDim2.new(0.9, 0, 0, 45),
            Position = UDim2.new(0.05, 0, 0.7, 0),
            BackgroundTransparency = 1,
        })

        local function v32(p29, p30)
            local _TextButton = u23.create('TextButton', {
                Parent = _Frame3,
                Size = UDim2.new(0.48, 0, 1, 0),
                Position = p30,
                BackgroundColor3 = u5.COLORS.BUTTON,
                Font = Enum.Font.GothamSemibold,
                Text = p29,
                TextColor3 = u5.COLORS.TEXT_PRIMARY,
                TextSize = 14,
                AutoButtonColor = false,
            })

            u23.create('UICorner', {
                Parent = _TextButton,
                CornerRadius = UDim.new(0, 4),
            })
            _TextButton.MouseEnter:Connect(function()
                u23.tween(_TextButton, 0.3, {
                    BackgroundColor3 = u5.COLORS.BUTTON_HOVER,
                })
            end)
            _TextButton.MouseLeave:Connect(function()
                u23.tween(_TextButton, 0.3, {
                    BackgroundColor3 = u5.COLORS.BUTTON,
                })
            end)

            return _TextButton
        end

        local _CopyYouTube = v32('Copy YouTube', UDim2.new(0, 0, 0, 0))
        local _CopyDiscord = v32('Copy Discord', UDim2.new(0.52, 0, 0, 0))

        _CopyYouTube.MouseButton1Click:Connect(function()
            setclipboard(u5.LINKS.YOUTUBE)

            _CopyYouTube.Text = 'Copied!'

            wait(1)

            _CopyYouTube.Text = 'Copy YouTube'
        end)
        _CopyDiscord.MouseButton1Click:Connect(function()
            setclipboard(u5.LINKS.DISCORD)

            _CopyDiscord.Text = 'Copied!'

            wait(1)

            _CopyDiscord.Text = 'Copy Discord'
        end)

        return {
            gui = _ScreenGui,
            mainFrame = _Frame,
        }
    end,
}
local v48 = ({
    new = function()
        local v36 = {
            Name = 'NilHubLoading',
            Parent = _CoreGui,
        }
        local _ScreenGui2 = u23.create('ScreenGui', v36)
        local _BlurEffect = u23.create('BlurEffect', {
            Parent = game.Lighting,
            Size = 0,
        })

        u23.tween(_BlurEffect, 0.5, {Size = 15})

        local _Frame4 = u23.create('Frame', {
            Name = 'Container',
            Parent = _ScreenGui2,
            Size = UDim2.new(0, 300, 0, 150),
            Position = UDim2.new(0.5, -150, 0.5, -75),
            BackgroundColor3 = u5.COLORS.PRIMARY,
            BorderSizePixel = 0,
        })

        u23.create('UICorner', {
            Parent = _Frame4,
            CornerRadius = UDim.new(0, 6),
        })
        u23.create('UIGradient', {
            Parent = _Frame4,
            Color = u23.gradient({
                u5.COLORS.PRIMARY,
                u5.COLORS.SECONDARY,
            }),
            Rotation = 45,
        })
        u23.create('TextLabel', {
            Parent = _Frame4,
            Size = UDim2.new(1, 0, 0, 40),
            Position = UDim2.new(0, 0, 0.1, 0),
            BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold,
            Text = 'NILHUB PRIVATE',
            TextColor3 = u5.COLORS.TEXT_PRIMARY,
            TextSize = 22,
        })

        local _TextLabel = u23.create('TextLabel', {
            Parent = _Frame4,
            Size = UDim2.new(1, 0, 0, 20),
            Position = UDim2.new(0, 0, 0.4, 0),
            BackgroundTransparency = 1,
            Font = Enum.Font.Gotham,
            Text = 'Initializing...',
            TextColor3 = u5.COLORS.TEXT_SECONDARY,
            TextSize = 14,
        })
        local _Frame5 = u23.create('Frame', {
            Parent = _Frame4,
            Size = UDim2.new(0.8, 0, 0, 2),
            Position = UDim2.new(0.1, 0, 0.7, 0),
            BackgroundColor3 = u5.COLORS.SECONDARY,
            BorderSizePixel = 0,
        })
        local _Frame6 = u23.create('Frame', {
            Parent = _Frame5,
            Size = UDim2.new(0, 0, 1, 0),
            BackgroundColor3 = u5.COLORS.LOADING_BAR,
            BorderSizePixel = 0,
        })
        local u43 = {
            {
                text = 'Initializing Script...',
                duration = 0.3,
            },
            {
                text = "Checking If You're Black...",
                duration = 0.2,
            },
            {
                text = 'Loading modules...',
                duration = 0.2,
            },
            {
                text = 'Preparing interface...',
                duration = 0.3,
            },
        }

        return {
            gui = _ScreenGui2,
            blur = _BlurEffect,
            container = _Frame4,
            status = _TextLabel,
            animateLoading = function()
                local v44, v45, v46 = ipairs(u43)

                while true do
                    local v47

                    v46, v47 = v44(v45, v46)

                    if v46 == nil then
                        break
                    end

                    _TextLabel.Text = v47.text

                    u23.tween(_Frame6, v47.duration, {
                        Size = UDim2.new(v46 / #u43, 0, 1, 0),
                    })
                    wait(v47.duration)
                end
            end,
        }
    end,
}).new()

wait(0.5)
v48.animateLoading()
wait(0.5)

local u49 = v35.new()

u49.mainFrame.BackgroundTransparency = 1

u23.tween(v48.container, 0.5, {BackgroundTransparency = 1})
wait(0.3)
v48.gui:Destroy()
v48.blur:Destroy()
u23.tween(u49.mainFrame, 0.5, {BackgroundTransparency = 0})

local u50 = nil
local u51 = nil
local u52 = nil
local u53 = nil

u49.mainFrame.InputBegan:Connect(function(p54)
    if p54.UserInputType == Enum.UserInputType.MouseButton1 then
        u50 = true
        u52 = p54.Position
        u53 = u49.mainFrame.Position
    end
end)
u49.mainFrame.InputEnded:Connect(function(p55)
    if p55.UserInputType == Enum.UserInputType.MouseButton1 then
        u50 = false
    end
end)
_UserInputService.InputChanged:Connect(function(p56)
    if p56.UserInputType == Enum.UserInputType.MouseMovement then
        u51 = p56
    end
end)
_RunService.RenderStepped:Connect(function()
    if u50 and u51 then
        local v57 = u51.Position - u52

        u49.mainFrame.Position = UDim2.new(u53.X.Scale, u53.X.Offset + v57.X, u53.Y.Scale, u53.Y.Offset + v57.Y)
    end
end)
