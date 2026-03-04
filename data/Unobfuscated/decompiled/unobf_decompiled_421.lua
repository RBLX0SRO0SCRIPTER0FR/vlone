
local _UserInputService = game:GetService('UserInputService')
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _TweenService = game:GetService('TweenService')
local _CoreGui = game:GetService('CoreGui')
local u6 = false
local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = game.Workspace.CurrentCamera
local _MouseButton2 = Enum.UserInputType.MouseButton2
local u10 = 0.1
local u11 = 'Hold'
local u12 = false
local u13 = false
local u14 = false
local u15 = false
local u16 = false
local v17 = 20
local v18 = 40
local v19 = 300
local v20 = 300
local u21 = 40
local v22 = 30
local v23 = 350
local u24 = 1000
local u25 = 1000
local u26 = false
local u27 = 16
local u28 = nil
local u29 = {}
local u30 = nil
local u31 = 0
local u32 = {
    Dark = {
        Background = Color3.fromRGB(0, 0, 0),
        Panel = Color3.fromRGB(15, 15, 15),
        Accent = Color3.fromRGB(100, 100, 100),
        Highlight = Color3.fromRGB(150, 150, 150),
        Text = Color3.fromRGB(255, 255, 255),
        Danger = Color3.fromRGB(255, 255, 255),
    },
    Light = {
        Background = Color3.fromRGB(255, 255, 255),
        Panel = Color3.fromRGB(230, 230, 230),
        Accent = Color3.fromRGB(128, 128, 128),
        Highlight = Color3.fromRGB(100, 100, 100),
        Text = Color3.fromRGB(0, 0, 0),
        Danger = Color3.fromRGB(0, 0, 0),
    },
}
local u33 = 'Dark'
local u34 = 50
local u35 = 10000
local u36 = 0.9
local u37 = {
    [Enum.KeyCode.W] = Vector3.new(0, 0, -1),
    [Enum.KeyCode.S] = Vector3.new(0, 0, 1),
    [Enum.KeyCode.A] = Vector3.new(-1, 0, 0),
    [Enum.KeyCode.D] = Vector3.new(1, 0, 0),
    [Enum.KeyCode.Space] = Vector3.new(0, 1, 0),
    [Enum.KeyCode.LeftControl] = Vector3.new(0, -1, 0),
}
local u38 = {}
local u39 = Vector3.new(0, 0, 0)

local function u43(p40)
    u34 = p40

    if u16 then
        local _Character = _LocalPlayer.Character
        local v42 = _Character and _Character:FindFirstChildOfClass('Humanoid')

        if v42 then
            v42.WalkSpeed = p40
        end
    end
end
local function v51(p44)
    local _Humanoid = p44:WaitForChild('Humanoid')
    local _HumanoidRootPart = p44:WaitForChild('HumanoidRootPart')

    if u16 then
        local _BodyVelocity = Instance.new('BodyVelocity')

        _BodyVelocity.MaxForce = Vector3.new(u35, u35, u35)
        _BodyVelocity.P = 1250
        _BodyVelocity.Velocity = Vector3.zero
        _BodyVelocity.Parent = _HumanoidRootPart

        local _BodyGyro = Instance.new('BodyGyro')

        _BodyGyro.MaxTorque = Vector3.new(400000, 400000, 400000)
        _BodyGyro.D = 150
        _BodyGyro.P = 5000
        _BodyGyro.CFrame = _HumanoidRootPart.CFrame
        _BodyGyro.Parent = _HumanoidRootPart
        _Humanoid.PlatformStand = true
    else
        _Humanoid.PlatformStand = false

        local _BodyVelocity2 = _HumanoidRootPart:FindFirstChild('BodyVelocity')

        if _BodyVelocity2 then
            _BodyVelocity2:Destroy()
        end

        local _BodyGyro2 = _HumanoidRootPart:FindFirstChild('BodyGyro')

        if _BodyGyro2 then
            _BodyGyro2:Destroy()
        end
    end
end

_LocalPlayer.CharacterAdded:Connect(v51)
_UserInputService.InputBegan:Connect(function(p52, p53)
    if not p53 then
        if u37[p52.KeyCode] then
            u38[p52.KeyCode] = true
        end
    end
end)
_UserInputService.InputEnded:Connect(function(p54, _)
    if u37[p54.KeyCode] then
        u38[p54.KeyCode] = nil
    end
end)
_RunService.RenderStepped:Connect(function(_)
    local _Character2 = _LocalPlayer.Character
    local v56

    if _Character2 then
        v56 = _Character2:FindFirstChild('Humanoid')
    else
        v56 = _Character2
    end

    local v57

    if _Character2 then
        v57 = _Character2:FindFirstChild('HumanoidRootPart')
    else
        v57 = _Character2
    end
    if _Character2 and (v56 and v56:GetState() ~= Enum.HumanoidStateType.Dead) then
        if u16 then
            local _CFrame = workspace.CurrentCamera.CFrame
            local v59 = Vector3.new(0, 0, 0)
            local v60, v61, v62 = pairs(u37)

            while true do
                local v63

                v62, v63 = v60(v61, v62)

                if v62 == nil then
                    break
                end
                if u38[v62] then
                    if v63.Y == 0 then
                        local v64 = _CFrame:VectorToWorldSpace(v63)

                        v59 = v59 + Vector3.new(v64.X, 0, v64.Z).Unit
                    else
                        v59 = v59 + v63
                    end
                end
            end

            if v59.Magnitude > 0 then
                v59 = v59.Unit
            end

            u39 = u39 * u36 + v59 * (1 - u36)

            local _BodyVelocity3 = v57:FindFirstChild('BodyVelocity')

            if _BodyVelocity3 then
                _BodyVelocity3.Velocity = u39 * u34
            end
        end
    end
end)

local function v88(p66, p67, p68, p69, p70, p71, p72)
    local _Frame = Instance.new('Frame')

    _Frame.Size = UDim2.new(0, 250, 0, 50)
    _Frame.Position = p67
    _Frame.BackgroundTransparency = 1
    _Frame.Parent = p66

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Size = UDim2.new(0, 250, 0, 20)
    _TextLabel.Position = UDim2.new(0, 0, 0, 0)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Text = p68
    _TextLabel.TextColor3 = u32[u33].Text
    _TextLabel.TextSize = 14
    _TextLabel.Font = Enum.Font.Gotham
    _TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel.Parent = _Frame

    local _Frame2 = Instance.new('Frame')

    _Frame2.Size = UDim2.new(0, 250, 0, 6)
    _Frame2.Position = UDim2.new(0, 0, 0, 25)
    _Frame2.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    _Frame2.BorderSizePixel = 0
    _Frame2.Parent = _Frame

    local _Frame3 = Instance.new('Frame')

    _Frame3.Size = UDim2.new(0, 0, 1, 0)
    _Frame3.Position = UDim2.new(0, 0, 0, 0)
    _Frame3.BackgroundColor3 = u32[u33].Accent
    _Frame3.BorderSizePixel = 0
    _Frame3.Parent = _Frame2

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0, 20, 0, 20)
    _TextButton.Position = UDim2.new(0, 0, 0.5, -10)
    _TextButton.BackgroundColor3 = u32[u33].Accent
    _TextButton.Text = ''
    _TextButton.AutoButtonColor = false
    _TextButton.Parent = _Frame

    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(1, 0)
    _UICorner.Parent = _TextButton

    local function u81(p79)
        local v80 = (p79 - p69) / (p70 - p69)

        _Frame3.Size = UDim2.new(v80, 0, 1, 0)
        _TextButton.Position = UDim2.new(v80, -10, 0.5, -10)

        p72(p79)
    end

    _TextButton.InputBegan:Connect(function(p82)
        if p82.UserInputType == Enum.UserInputType.MouseButton1 then
            local u87 = _RunService.RenderStepped:Connect(function()
                local _X = _UserInputService:GetMouseLocation().X
                local _X2 = _Frame2.AbsolutePosition.X
                local _X3 = _Frame2.AbsoluteSize.X
                local v86 = math.clamp((_X - _X2) / _X3, 0, 1)

                u81(p69 + (p70 - p69) * v86)
            end)

            p82.Changed:Connect(function()
                if p82.UserInputState == Enum.UserInputState.End then
                    u87:Disconnect()
                end
            end)
        end
    end)
    u81(p71)

    return _Frame
end
local function u91(p89)
    if not (p89 and p89.Character) then
        return true
    end

    local _Humanoid2 = p89.Character:FindFirstChildOfClass('Humanoid')

    return (not _Humanoid2 or _Humanoid2.Health <= 0) and true or false
end
local function u93(p92)
    if u6 then
        if _LocalPlayer and p92 then
            if _LocalPlayer.Team and p92.Team then
                return _LocalPlayer.Team == p92.Team
            else
                return false
            end
        else
            return false
        end
    else
        return false
    end
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'EnhancedGameUI'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.Parent = _CoreGui

local _BlurEffect = Instance.new('BlurEffect')

_BlurEffect.Size = 0
_BlurEffect.Parent = game.Lighting

local function v111(p96, p97, p98, p99)
    local _Frame4 = Instance.new('Frame')

    _Frame4.Size = UDim2.new(0, 200, 0, 30)
    _Frame4.Position = p97
    _Frame4.BackgroundTransparency = 1
    _Frame4.Parent = p96

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Size = UDim2.new(0, 130, 1, 0)
    _TextLabel2.Position = UDim2.new(0, 0, 0, 0)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Text = p98
    _TextLabel2.TextColor3 = u32[u33].Text
    _TextLabel2.TextSize = 14
    _TextLabel2.Font = Enum.Font.Gotham
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel2.Parent = _Frame4

    local _Frame5 = Instance.new('Frame')

    _Frame5.Size = UDim2.new(0, 50, 0, 24)
    _Frame5.Position = UDim2.new(0, 140, 0, 3)
    _Frame5.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
    _Frame5.BackgroundTransparency = 0.3
    _Frame5.Parent = _Frame4

    local _UICorner2 = Instance.new('UICorner')

    _UICorner2.CornerRadius = UDim.new(1, 0)
    _UICorner2.Parent = _Frame5

    local _Frame6 = Instance.new('Frame')

    _Frame6.Size = UDim2.new(0, 20, 0, 20)
    _Frame6.Position = UDim2.new(0, p99 and 27 or 2, 0, 2)
    _Frame6.BackgroundColor3 = p99 and u32[u33].Accent or Color3.fromRGB(150, 150, 170)
    _Frame6.Parent = _Frame5

    local _UICorner3 = Instance.new('UICorner')

    _UICorner3.CornerRadius = UDim.new(1, 0)
    _UICorner3.Parent = _Frame6

    local u106 = p99

    local function u107()
        _TweenService:Create(_Frame6, TweenInfo.new(0.3, Enum.EasingStyle.Quint), {
            Position = UDim2.new(0, u106 and 27 or 2, 0, 2),
            BackgroundColor3 = u106 and u32[u33].Accent or Color3.fromRGB(150, 150, 170),
        }):Play()
        _TweenService:Create(_Frame5, TweenInfo.new(0.3, Enum.EasingStyle.Quint), {
            BackgroundColor3 = u106 and Color3.fromRGB(60, 60, 70) or Color3.fromRGB(50, 50, 60),
        }):Play()
    end

    _Frame5.InputBegan:Connect(function(p108)
        if p108.UserInputType == Enum.UserInputType.MouseButton1 then
            u106 = not u106

            u107()
        end
    end)
    _TextLabel2.InputBegan:Connect(function(p109)
        if p109.UserInputType == Enum.UserInputType.MouseButton1 then
            u106 = not u106

            u107()
        end
    end)

    return _Frame4, function()
        return u106
    end, function(p110)
        u106 = p110

        u107()
    end
end
local function v120(p112, p113, p114, p115)
    local _Frame7 = Instance.new('Frame')

    _Frame7.Size = p113
    _Frame7.Position = p114
    _Frame7.BackgroundColor3 = u32[u33].Panel
    _Frame7.BackgroundTransparency = 0.4
    _Frame7.BorderSizePixel = 0
    _Frame7.Parent = p112

    local _UICorner4 = Instance.new('UICorner')

    _UICorner4.CornerRadius = UDim.new(0, p115 or 12)
    _UICorner4.Parent = _Frame7

    local _UIStroke = Instance.new('UIStroke')

    _UIStroke.Color = u32[u33].Text
    _UIStroke.Thickness = 1.5
    _UIStroke.Transparency = 0.7
    _UIStroke.Parent = _Frame7

    local _UIGradient = Instance.new('UIGradient')

    _UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 200, 200)),
    })
    _UIGradient.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.7),
        NumberSequenceKeypoint.new(1, 0.9),
    })
    _UIGradient.Rotation = 45
    _UIGradient.Parent = _Frame7

    return _Frame7
end
local function v129(p121, p122, p123, p124, p125)
    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = p122
    _TextButton2.Position = p123
    _TextButton2.Text = p124
    _TextButton2.BackgroundColor3 = u32[u33].Accent
    _TextButton2.BackgroundTransparency = 0.3
    _TextButton2.TextColor3 = u32[u33].Text
    _TextButton2.TextSize = 14
    _TextButton2.Font = Enum.Font.GothamSemibold
    _TextButton2.AutoButtonColor = false
    _TextButton2.Parent = p121

    local _UICorner5 = Instance.new('UICorner')

    _UICorner5.CornerRadius = UDim.new(0, p125 or 8)
    _UICorner5.Parent = _TextButton2

    _TextButton2.MouseEnter:Connect(function()
        _TweenService:Create(_TextButton2, TweenInfo.new(0.3), {
            BackgroundColor3 = Color3.fromRGB(255, 255, 255),
            TextColor3 = Color3.fromRGB(0, 0, 0),
            BackgroundTransparency = 0.1,
            TextSize = 15,
        }):Play()
    end)
    _TextButton2.MouseLeave:Connect(function()
        _TweenService:Create(_TextButton2, TweenInfo.new(0.3), {
            BackgroundColor3 = u32[u33].Accent,
            TextColor3 = u32[u33].Text,
            BackgroundTransparency = 0.3,
            TextSize = 14,
        }):Play()
    end)
    _TextButton2.MouseButton1Down:Connect(function()
        _TweenService:Create(_TextButton2, TweenInfo.new(0.1), {
            Size = p122 - UDim2.new(0, 4, 0, 4),
            Position = p123 + UDim2.new(0, 2, 0, 2),
        }):Play()
    end)
    _TextButton2.MouseButton1Up:Connect(function()
        local v128 = {
            Size = p122,
            Position = p123,
        }

        _TweenService:Create(_TextButton2, TweenInfo.new(0.1), v128):Play()
    end)

    return _TextButton2
end

local v130 = v120(_ScreenGui, UDim2.new(0, 240, 0, v23), UDim2.new(1, -230, 0.5, -v23 / 2))
local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Size = UDim2.new(0, 200, 0, 30)
_TextLabel3.Position = UDim2.new(0.1, 0, 0.05, 0)
_TextLabel3.Text = 'Active Features'
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.TextColor3 = u32[u33].Text
_TextLabel3.TextSize = 18
_TextLabel3.Font = Enum.Font.GothamBold
_TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel3.Parent = v130

local function v139(p132, p133, p134, p135)
    local _Frame8 = Instance.new('Frame')

    _Frame8.Size = UDim2.new(0, 180, 0, 40)
    _Frame8.Position = p133
    _Frame8.BackgroundTransparency = 1
    _Frame8.Parent = p132

    local _TextLabel4 = Instance.new('TextLabel')

    _TextLabel4.Size = UDim2.new(0, 40, 1, 0)
    _TextLabel4.Position = UDim2.new(0, 0, 0, 0)
    _TextLabel4.Text = p134
    _TextLabel4.BackgroundTransparency = 1
    _TextLabel4.TextColor3 = Color3.fromRGB(150, 150, 150)
    _TextLabel4.TextSize = 20
    _TextLabel4.Font = Enum.Font.GothamBold
    _TextLabel4.TextYAlignment = Enum.TextYAlignment.Center
    _TextLabel4.Parent = _Frame8

    local _TextLabel5 = Instance.new('TextLabel')

    _TextLabel5.Size = UDim2.new(0, 140, 1, 0)
    _TextLabel5.Position = UDim2.new(0, 40, 0, 0)
    _TextLabel5.Text = p135
    _TextLabel5.BackgroundTransparency = 1
    _TextLabel5.TextColor3 = Color3.fromRGB(150, 150, 150)
    _TextLabel5.TextSize = 14
    _TextLabel5.Font = Enum.Font.Gotham
    _TextLabel5.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel5.TextYAlignment = Enum.TextYAlignment.Center
    _TextLabel5.Parent = _Frame8

    return _TextLabel5, _TextLabel4
end

local u140, u141 = v139(v130, UDim2.new(0.1, 0, 0.15, 0), '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fe0f}', 'ESP: Off', v22)
local u142, u143 = v139(v130, UDim2.new(0.1, 0, 0.25, 0), '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', 'Infinite Jump: Off', v22)
local u144, u145 = v139(v130, UDim2.new(0.1, 0, 0.35, 0), '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', 'Aimbot: Off', v22)
local u146, u147 = v139(v130, UDim2.new(0.1, 0, 0.45, 0), '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', 'Auto Shoot: Off', v22)
local u148, u149 = v139(v130, UDim2.new(0.1, 0, 0.55, 0), '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', 'NoClip: Off', v22)
local u150, u151 = v139(v130, UDim2.new(0.1, 0, 0.65, 0), '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', 'WalkSpeed: Off', v22)
local u152, u153 = v139(v130, UDim2.new(0.1, 0, 0.75, 0), '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', 'Team Check: Off', v22)
local u154 = v129(_ScreenGui, UDim2.new(0, 110, 0, 40), UDim2.new(0.9, -120, 0.05, 0), 'Settings')

spawn(function()
    while true do
        _TweenService:Create(u154, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {BackgroundTransparency = 0.1}):Play()
        wait(1.5)
        _TweenService:Create(u154, TweenInfo.new(1.5, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {BackgroundTransparency = 0.3}):Play()
        wait(1.5)
    end
end)

local u155 = v120(_ScreenGui, UDim2.new(0, v19, 0, v20), UDim2.new(0.5, -v19 / 2, 0.5, -v20 / 2))

u155.Visible = false

local _ScrollingFrame = Instance.new('ScrollingFrame')

_ScrollingFrame.Size = UDim2.new(1, 0, 1, 0)
_ScrollingFrame.Position = UDim2.new(0, 0, 0, 0)
_ScrollingFrame.BackgroundTransparency = 1
_ScrollingFrame.ScrollBarThickness = 0
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
_ScrollingFrame.Parent = u155

local _TextLabel6 = Instance.new('TextLabel')

_TextLabel6.Size = UDim2.new(0, 250, 0, 40)
_TextLabel6.Position = UDim2.new(0.5, -125, 0, u21)
_TextLabel6.Text = 'Rivals Script'
_TextLabel6.BackgroundTransparency = 1
_TextLabel6.TextColor3 = u32[u33].Text
_TextLabel6.TextSize = 22
_TextLabel6.Font = Enum.Font.GothamBold
_TextLabel6.TextXAlignment = Enum.TextXAlignment.Center
_TextLabel6.Parent = _ScrollingFrame

local _ScrollingFrame2 = Instance.new('ScrollingFrame')

_ScrollingFrame2.Size = UDim2.new(1, 0, 1, 0)
_ScrollingFrame2.Position = UDim2.new(0, 0, 0, 0)
_ScrollingFrame2.BackgroundTransparency = 1
_ScrollingFrame2.ScrollBarThickness = 0
_ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, 0)
_ScrollingFrame2.Parent = u155

local _UICorner6 = Instance.new('UICorner')

_UICorner6.CornerRadius = UDim.new(0, 12)
_UICorner6.Parent = _ScrollingFrame2

local _Frame9 = Instance.new('Frame')

_Frame9.Name = 'ScrollBar'
_Frame9.Size = UDim2.new(0, 8, 1, -24)
_Frame9.Position = UDim2.new(1, -8, 0, 12)
_Frame9.BackgroundColor3 = u32[u33].Accent
_Frame9.BackgroundTransparency = 0.5
_Frame9.BorderSizePixel = 0
_Frame9.Visible = false
_Frame9.Parent = _ScrollingFrame2

local _UICorner7 = Instance.new('UICorner')

_UICorner7.CornerRadius = UDim.new(1, 0)
_UICorner7.Parent = _Frame9

local _Frame10 = Instance.new('Frame')

_Frame10.Name = 'ScrollThumb'
_Frame10.Size = UDim2.new(1, 0, 0, 50)
_Frame10.BackgroundColor3 = u32[u33].Highlight
_Frame10.BackgroundTransparency = 0.3
_Frame10.BorderSizePixel = 0
_Frame10.Parent = _Frame9

local _UICorner8 = Instance.new('UICorner')

_UICorner8.CornerRadius = UDim.new(1, 0)
_UICorner8.Parent = _Frame10

local function v170()
    local _Offset = _ScrollingFrame2.CanvasSize.Y.Offset
    local _Y = _ScrollingFrame2.AbsoluteWindowSize.Y
    local v166 = _Y < _Offset

    _Frame9.Visible = v166

    if v166 then
        local v167 = math.max(20, _Y / _Offset * _Frame9.AbsoluteSize.Y)

        _Frame10.Size = UDim2.new(1, 0, 0, v167)

        local v168 = _Offset - _Y
        local v169 = _ScrollingFrame2.CanvasPosition.Y / v168 * (_Frame9.AbsoluteSize.Y - _Frame10.AbsoluteSize.Y)

        _Frame10.Position = UDim2.new(0, 0, 0, v169)
    end
end

local v171 = _ScrollingFrame2

_ScrollingFrame2.GetPropertyChangedSignal(v171, 'CanvasSize'):Connect(v170)

local v172 = _ScrollingFrame2

_ScrollingFrame2.GetPropertyChangedSignal(v172, 'CanvasPosition'):Connect(v170)

local v173 = _ScrollingFrame2

_ScrollingFrame2.GetPropertyChangedSignal(v173, 'CanvasPosition'):Connect(function()
    local v174 = _ScrollingFrame2.CanvasSize.Y.Offset - _ScrollingFrame2.AbsoluteWindowSize.Y
    local v175 = _ScrollingFrame2.CanvasPosition.Y / v174 * (_Frame9.AbsoluteSize.Y - _Frame10.AbsoluteSize.Y)

    _TweenService:Create(_Frame10, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
        Position = UDim2.new(0, 0, 0, v175),
    }):Play()
end)

local u176 = false
local u177 = nil
local u178 = nil

_Frame10.InputBegan:Connect(function(p179)
    if p179.UserInputType == Enum.UserInputType.MouseButton1 then
        u176 = true
        u177 = p179.Position.Y
        u178 = _ScrollingFrame2.CanvasPosition.Y
    end
end)
_UserInputService.InputChanged:Connect(function(p180)
    if u176 and p180.UserInputType == Enum.UserInputType.MouseMovement then
        local v181 = p180.Position.Y - u177
        local _Offset2 = _ScrollingFrame2.CanvasSize.Y.Offset
        local v183 = _Offset2 - _ScrollingFrame2.AbsoluteWindowSize.Y
        local v184 = u178 + v181 / _Frame9.AbsoluteSize.Y * _Offset2

        _ScrollingFrame2.CanvasPosition = Vector2.new(0, math.clamp(v184, 0, v183))
    end
end)
_UserInputService.InputEnded:Connect(function(p185)
    if p185.UserInputType == Enum.UserInputType.MouseButton1 then
        u176 = false
    end
end)

local v186 = v129(_ScrollingFrame2, UDim2.new(0, 40, 0, 40), UDim2.new(0.9, -45, 0.02, 0), 'X')

v186.TextSize = 20
v186.BackgroundColor3 = u32[u33].Danger

local v187, _, _ = v111(_ScrollingFrame2, UDim2.new(0.1, 0, 0, (u21 or 0) + (v18 or 0) + (v17 or 0)), 'ESP', u12)
local _TextLabel7 = Instance.new('TextLabel')

_TextLabel7.Size = UDim2.new(0, 250, 0, 30)
_TextLabel7.Position = UDim2.new(0.1, 0, 0, u21 + (v18 + v17) * 6 + 20)
_TextLabel7.Text = 'Aimbot Keybind: Right Click'
_TextLabel7.BackgroundTransparency = 1
_TextLabel7.TextColor3 = u32[u33].Text
_TextLabel7.TextSize = 14
_TextLabel7.Font = Enum.Font.Gotham
_TextLabel7.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel7.Parent = _ScrollingFrame2

local v189 = v129(_ScrollingFrame2, UDim2.new(0, 250, 0, v18), UDim2.new(0.1, 0, 0, u21 + (v18 + v17) * 6 + 50), 'Change Keybind')

u154.MouseButton1Click:Connect(function()
    if u155.Visible then
        _TweenService:Create(_BlurEffect, TweenInfo.new(0.3), {Size = 0}):Play()
        _TweenService:Create(u155, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 400, 0, 0),
            Position = UDim2.new(0.5, -200, 0.5, 0),
        }):Play()
        wait(0.5)

        u155.Visible = false
    else
        u155.Size = UDim2.new(0, 400, 0, 800)
        u155.Position = UDim2.new(0.5, -200, 0.5, -400)
        u155.Visible = true

        _TweenService:Create(_BlurEffect, TweenInfo.new(0.3), {Size = 10}):Play()
        _TweenService:Create(u155, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 400, 0, 800),
            Position = UDim2.new(0.5, -200, 0.5, -400),
        }):Play()
    end
end)
v186.MouseButton1Click:Connect(function()
    _TweenService:Create(_BlurEffect, TweenInfo.new(0.3), {Size = 0}):Play()
    _TweenService:Create(u155, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 400, 0, 0),
        Position = UDim2.new(0.5, -200, 0.5, 0),
    }):Play()
    wait(0.5)

    u155.Visible = false
end)
v189.MouseButton1Click:Connect(function()
    _TextLabel7.Text = 'Press any key...'
    _TextLabel7.TextColor3 = u32[u33].Highlight

    local u190 = nil

    u190 = _UserInputService.InputBegan:Connect(function(p191)
        if p191.UserInputType == Enum.UserInputType.Keyboard or (p191.UserInputType == Enum.UserInputType.MouseButton1 or p191.UserInputType == Enum.UserInputType.MouseButton2) then
            if p191.UserInputType ~= Enum.UserInputType.Keyboard then
                _MouseButton2 = p191.UserInputType
            else
                _MouseButton2 = p191.KeyCode
            end

            _TextLabel7.Text = 'Aimbot Keybind: ' .. (p191.UserInputType == Enum.UserInputType.MouseButton1 and 'Left Click' or (p191.UserInputType == Enum.UserInputType.MouseButton2 and 'Right Click' or tostring(p191.KeyCode):gsub('Enum.KeyCode.', '')))
            _TextLabel7.TextColor3 = u32[u33].Text

            _TweenService:Create(_TextLabel7, TweenInfo.new(0.3), {TextSize = 16}):Play()
            wait(0.3)
            _TweenService:Create(_TextLabel7, TweenInfo.new(0.3), {TextSize = 14}):Play()
            u190:Disconnect()
        end
    end)
end)
v88(_ScrollingFrame2, UDim2.new(0.1, 0, 0, u21 + (v18 + v17) * 8 + 100), 'WalkSpeed', 16, 100, 50, function(p192)
    u43(p192)
end)

local function u197(p193)
    if u12 and p193.Character then
        local _Character3 = _LocalPlayer.Character

        if _Character3 then
            _Character3 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
        end
        if _Character3 then
            local _HumanoidRootPart2 = p193.Character:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart2 then
                if u24 >= (_Character3.Position - _HumanoidRootPart2.Position).Magnitude then
                    if u29[p193] then
                        u29[p193]:Destroy()
                    end

                    local _Highlight = Instance.new('Highlight')

                    _Highlight.Adornee = p193.Character
                    _Highlight.FillColor = Color3.new(0, 0, 0)
                    _Highlight.OutlineColor = Color3.new(1, 1, 1)
                    _Highlight.FillTransparency = 0.5
                    _Highlight.OutlineTransparency = 0.3
                    _Highlight.Parent = p193.Character
                    u29[p193] = _Highlight
                end
            else
                return
            end
        else
            return
        end
    else
        return
    end
end
local function u199(p198)
    if u29[p198] then
        u29[p198]:Destroy()

        u29[p198] = nil
    end
end
local function u205()
    if u12 then
        local v200 = _Players
        local v201, v202, v203 = pairs(v200:GetPlayers())

        while true do
            local v204

            v203, v204 = v201(v202, v203)

            if v203 == nil then
                break
            end
            if v204 ~= _LocalPlayer and v204.Character then
                u197(v204)
            end
        end
    end
end
local function u210()
    local v206, v207, v208 = pairs(u29)

    while true do
        local v209

        v208, v209 = v206(v207, v208)

        if v208 == nil then
            break
        end

        u199(v208)
    end
end

_Players.PlayerAdded:Connect(function(p211)
    p211.CharacterAdded:Connect(function(_)
        if u12 then
            wait(0.5)
            u197(p211)
        end
    end)
end)
_LocalPlayer.CharacterAdded:Connect(function(_)
    if u12 then
        wait(0.5)
        u205()
    end
end)
_Players.PlayerRemoving:Connect(function(p212)
    if u29[p212] then
        u199(p212)
    end
end)
_LocalPlayer.CharacterAdded:Connect(function(p213)
    local _Humanoid3 = p213:WaitForChild('Humanoid')
    local _HumanoidRootPart3 = p213:WaitForChild('HumanoidRootPart')

    if u16 then
        local _BodyVelocity4 = Instance.new('BodyVelocity')

        _BodyVelocity4.MaxForce = Vector3.new(u35, u35, u35)
        _BodyVelocity4.P = 1250
        _BodyVelocity4.Velocity = Vector3.zero
        _BodyVelocity4.Parent = _HumanoidRootPart3

        local _BodyGyro3 = Instance.new('BodyGyro')

        _BodyGyro3.MaxTorque = Vector3.new(400000, 400000, 400000)
        _BodyGyro3.D = 150
        _BodyGyro3.P = 5000
        _BodyGyro3.CFrame = _HumanoidRootPart3.CFrame
        _BodyGyro3.Parent = _HumanoidRootPart3
        _Humanoid3.PlatformStand = true
    else
        _Humanoid3.PlatformStand = false
    end
end)
_Players.PlayerRemoving:Connect(function(p218)
    if u29[p218] then
        u199(p218)
    end
end)
v187:GetChildren()[2].InputBegan:Connect(function(p219)
    if p219.UserInputType == Enum.UserInputType.MouseButton1 then
        u12 = not u12
        u140.Text = 'ESP: ' .. (u12 and 'On' or 'Off')
        u140.TextColor3 = u12 and u32[u33].Accent or Color3.fromRGB(150, 150, 150)
        u141.TextColor3 = u12 and u32[u33].Accent or Color3.fromRGB(150, 150, 150)

        if u12 then
            u205()
        else
            u210()
        end
    end
end)

local function u225()
    local _Character4 = _LocalPlayer.Character

    if _Character4 then
        local v221, v222, v223 = pairs(_Character4:GetDescendants())

        while true do
            local v224

            v223, v224 = v221(v222, v223)

            if v223 == nil then
                break
            end
            if v224:IsA('BasePart') then
                v224.CanCollide = false
                v224.Velocity = Vector3.zero
                v224.RotVelocity = Vector3.zero
            end
        end
    end
end
local function u231()
    local _Character5 = _LocalPlayer.Character

    if _Character5 then
        local v227, v228, v229 = pairs(_Character5:GetDescendants())

        while true do
            local v230

            v229, v230 = v227(v228, v229)

            if v229 == nil then
                break
            end
            if v230:IsA('BasePart') then
                v230.CanCollide = true
            end
        end
    end
end
local function u232()
    u15 = not u15

    if u15 then
        u225()
    else
        u231()
    end

    u148.Text = 'NoClip: ' .. (u15 and 'On' or 'Off')
    u148.TextColor3 = u15 and u32[u33].Accent or Color3.fromRGB(150, 150, 150)
    u149.TextColor3 = u15 and u32[u33].Accent or Color3.fromRGB(150, 150, 150)
end

_LocalPlayer.CharacterAdded:Connect(function(_)
    wait(1)

    if u15 then
        u225()
    end
end)

local v233, _, _ = v111(_ScrollingFrame2, UDim2.new(0.1, 0, 0, u21 + (v18 + v17) * 9 + 100), 'NoClip', u15)

v233:GetChildren()[2].InputBegan:Connect(function(p234)
    if p234.UserInputType == Enum.UserInputType.MouseButton1 then
        u232()
    end
end)
_RunService.Heartbeat:Connect(function()
    if u12 then
        local v235 = _Players
        local v236, v237, v238 = pairs(v235:GetPlayers())

        while true do
            local v239

            v238, v239 = v236(v237, v238)

            if v238 == nil then
                break
            end
            if v239 ~= _LocalPlayer and v239.Character then
                local _Character6 = _LocalPlayer.Character

                if _Character6 then
                    _Character6 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
                end

                local _HumanoidRootPart4 = v239.Character:FindFirstChild('HumanoidRootPart')

                if _Character6 and _HumanoidRootPart4 then
                    if (_Character6.Position - _HumanoidRootPart4.Position).Magnitude > u24 then
                        u199(v239)
                    elseif not u29[v239] then
                        u197(v239)
                    end
                end
            end
        end
    end
end)

local function u256()
    local v242 = nil
    local _huge = math.huge
    local v244 = _UserInputService:GetMouseLocation()
    local _Character7 = _LocalPlayer.Character

    if _Character7 then
        _Character7 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
    end
    if not _Character7 then
        return nil
    end

    local v246 = _Players
    local v247, v248, v249 = pairs(v246:GetPlayers())

    while true do
        local v250

        v249, v250 = v247(v248, v249)

        if v249 == nil then
            break
        end
        if v250 ~= _LocalPlayer and (v250.Character and not (u6 and u93(v250))) and not u91(v250) then
            local _Head = v250.Character:FindFirstChild('Head')

            if _Head then
                local _Magnitude = (_Character7.Position - _Head.Position).Magnitude

                if _Magnitude <= u25 then
                    local v253, v254 = _CurrentCamera:WorldToViewportPoint(_Head.Position)

                    if v254 then
                        local _Magnitude2 = (Vector2.new(v253.X, v253.Y) - v244).Magnitude

                        if _Magnitude2 < _huge then
                            v242 = _Head
                            _huge = _Magnitude2
                        end
                    elseif _Magnitude < _huge then
                        v242 = _Head
                        _huge = _Magnitude
                    end
                end
            end
        end
    end

    return v242
end
local function u262(p257, p258)
    if not (p257 and p257.Position) then
        return Vector3.zero
    end
    if not p257:FindFirstChild('LastPosition') then
        local _Vector3Value = Instance.new('Vector3Value')

        _Vector3Value.Name = 'LastPosition'
        _Vector3Value.Value = p257.Position
        _Vector3Value.Parent = p257
    end

    local _Value = p257.LastPosition.Value
    local v261 = (p257.Position - _Value) / p258

    p257.LastPosition.Value = p257.Position

    return v261
end
local function u266(p263, p264)
    if not p263 then
        return nil
    end

    local v265 = u262(p263, p264)

    return p263.Position + v265 * p264 * 2
end

local u267 = tick()
local _TextLabel8 = Instance.new('TextLabel')

_TextLabel8.Size = UDim2.new(0, 250, 0, 30)
_TextLabel8.Position = UDim2.new(0.1, 0, 0, u21 + (v18 + v17) * 7 + 70)
_TextLabel8.Text = 'Aimbot Sensitivity: ' .. u10
_TextLabel8.BackgroundTransparency = 1
_TextLabel8.TextColor3 = u32[u33].Text
_TextLabel8.TextSize = 14
_TextLabel8.Font = Enum.Font.Gotham
_TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel8.Parent = _ScrollingFrame2

local _TextBox = Instance.new('TextBox')

_TextBox.Size = UDim2.new(0, 250, 0, v18)
_TextBox.Position = UDim2.new(0.1, 0, 0, u21 + (v18 + v17) * 7 + 100)
_TextBox.Text = tostring(u10)
_TextBox.BackgroundColor3 = u32[u33].Panel
_TextBox.BackgroundTransparency = 0.3
_TextBox.TextColor3 = u32[u33].Text
_TextBox.TextSize = 14
_TextBox.Font = Enum.Font.Gotham
_TextBox.PlaceholderText = 'Enter sensitivity (0-5)'
_TextBox.Parent = _ScrollingFrame2

local _UICorner9 = Instance.new('UICorner')

_UICorner9.CornerRadius = UDim.new(0, 8)
_UICorner9.Parent = _TextBox;

(function()
    local v271 = _ScrollingFrame2
    local v272, v273, v274 = pairs(v271:GetChildren())
    local v275 = 0

    while true do
        local v276

        v274, v276 = v272(v273, v274)

        if v274 == nil then
            break
        end
        if v276:IsA('GuiObject') then
            v275 = v275 + v276.Size.Y.Offset + v276.Position.Y.Offset
        end
    end

    _ScrollingFrame2.CanvasSize = UDim2.new(0, 0, 0, v275 + u21 * 2)
end)()

local function u278()
    local v277 = tonumber(_TextBox.Text)

    if v277 and (1e-9 <= v277 and v277 <= 5) then
        u10 = v277
        _TextLabel8.Text = 'Aimbot Sensitivity: ' .. string.format('%.9f', u10)
    else
        _TextBox.Text = tostring(u10)
    end
end

_TextBox.FocusLost:Connect(function(p279)
    if p279 then
        u278()
    end
end)

local v280 = _TextBox

_TextBox.GetPropertyChangedSignal(v280, 'Text'):Connect(function()
    local _d = _TextBox.Text:gsub('[^%d.]', '')
    local v282, v283, v284 = _d:gmatch('%.')
    local v285 = 0

    while true do
        v284 = v282(v283, v284)

        if v284 == nil then
            break
        end

        v285 = v285 + 1

        if v285 > 1 then
            _d = _d:sub(1, -2)
        end
    end

    _TextBox.Text = _d
end)

local function u287(p286)
    if p286 and p286.Parent then
        return _LocalPlayer.Character and p286:IsDescendantOf(_LocalPlayer.Character) and true or false
    else
        return false
    end
end
local function u289()
    if AimbotEnabled and u26 then
        local v288 = u256()

        if v288 and not u287(v288) then
            u28 = v288
        else
            u28 = nil
        end
    end
end

spawn(function()
    while wait(0.1) do
        u289()
    end
end)

local _TextLabel9 = Instance.new('TextLabel')

_TextLabel9.Size = UDim2.new(0, 250, 0, 30)
_TextLabel9.Position = UDim2.new(0.1, 0, 0, u21 + (v18 + v17) * 5)
_TextLabel9.Text = 'Aimbot Mode: ' .. u11
_TextLabel9.BackgroundTransparency = 1
_TextLabel9.TextColor3 = u32[u33].Text
_TextLabel9.TextSize = 14
_TextLabel9.Font = Enum.Font.Gotham
_TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
_TextLabel9.Parent = _ScrollingFrame2

v129(_ScrollingFrame2, UDim2.new(0, 250, 0, v18), UDim2.new(0.1, 0, 0, u21 + (v18 + v17) * 5 + 30), 'Switch Aimbot Mode').MouseButton1Click:Connect(function()
    if u11 ~= 'Hold' then
        u11 = 'Hold'
    else
        u11 = 'Toggle'
    end

    _TextLabel9.Text = 'Aimbot Mode: ' .. u11

    _TweenService:Create(_TextLabel9, TweenInfo.new(0.3), {TextSize = 16}):Play()
    wait(0.3)
    _TweenService:Create(_TextLabel9, TweenInfo.new(0.3), {TextSize = 14}):Play()
end)
_UserInputService.InputBegan:Connect(function(p291, p292)
    if not p292 and (p291.UserInputType == _MouseButton2 or p291.KeyCode and (p291.UserInputType == Enum.UserInputType.Keyboard and p291.KeyCode == _MouseButton2)) and u26 then
        if u11 ~= 'Toggle' then
            AimbotEnabled = true
            u28 = u256()
            _UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        else
            AimbotEnabled = not AimbotEnabled

            if AimbotEnabled then
                u28 = u256()
                _UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
            else
                u28 = nil
                _UserInputService.MouseBehavior = Enum.MouseBehavior.Default
            end
        end
    end
end)
_UserInputService.InputEnded:Connect(function(p293, _)
    if (p293.UserInputType == _MouseButton2 or p293.KeyCode and (p293.UserInputType == Enum.UserInputType.Keyboard and p293.KeyCode == _MouseButton2)) and u11 == 'Hold' then
        AimbotEnabled = false
        u28 = nil
        _UserInputService.MouseBehavior = Enum.MouseBehavior.Default
    end
end)
_RunService.RenderStepped:Connect(function()
    local v294 = tick()
    local v295 = v294 - u267

    u267 = v294

    if AimbotEnabled and u26 then
        if not u28 then
            u28 = u256()
        end
        if u28 and (u28.Parent and not (u287(u28) or u93(u28.Parent))) then
            if (_LocalPlayer.Character.HumanoidRootPart.Position - u28.Position).Magnitude > u25 then
                u28 = nil
            else
                local v296 = u266(u28, v295)

                if v296 then
                    local v297 = _CurrentCamera:WorldToViewportPoint(v296)
                    local v298 = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
                    local v299 = (v297.X - v298.X) * u10
                    local v300 = (v297.Y - v298.Y) * u10

                    mousemoverel(v299, v300)
                end
            end
        else
            u28 = nil
        end
    else
        u28 = nil
        AimbotEnabled = false
    end
end)

local v301, _, _ = v111(_ScrollingFrame2, UDim2.new(0.1, 0, 0, u21 + (v18 + v17) * 11 + 100), 'Team Check', u6)

v301:GetChildren()[2].InputBegan:Connect(function(p302)
    if p302.UserInputType == Enum.UserInputType.MouseButton1 then
        u6 = not u6
    end
end)

local v303, _, _ = v111(_ScrollingFrame2, UDim2.new(0.1, 0, 0, u21 + (v18 + v17) * 3), 'Aimbot', u26)

v303:GetChildren()[2].InputBegan:Connect(function(p304)
    if p304.UserInputType == Enum.UserInputType.MouseButton1 then
        u26 = not u26
        AimbotEnabled = false
        u28 = nil
        u144.Text = 'Aimbot: ' .. (not u26 or AimbotEnabled and 'On' or 'Off')
        u144.TextColor3 = u26 and (AimbotEnabled and u32[u33].Accent) or Color3.fromRGB(150, 150, 150)
        u145.TextColor3 = u26 and (AimbotEnabled and u32[u33].Accent) or Color3.fromRGB(150, 150, 150)
    end
end)

local function u307()
    if u14 then
        if u30 then
            u30:Disconnect()

            u30 = nil
        end

        u30 = _UserInputService.JumpRequest:Connect(function()
            local _Character8 = _LocalPlayer.Character

            if _Character8 then
                local _Humanoid4 = _Character8:FindFirstChildOfClass('Humanoid')

                if _Humanoid4 and _Humanoid4:GetState() ~= Enum.HumanoidStateType.Dead then
                    _Humanoid4:ChangeState(Enum.HumanoidStateType.Jumping)
                end
            end
        end)
    elseif u30 then
        u30:Disconnect()

        u30 = nil
    end
end

_LocalPlayer.CharacterAdded:Connect(function()
    if u14 then
        u307()
    end
end)

local v308, _, _ = v111(_ScrollingFrame2, UDim2.new(0.1, 0, 0, u21 + (v18 + v17) * 2), 'Infinite Jump', u14)

v308:GetChildren()[2].InputBegan:Connect(function(p309)
    if p309.UserInputType == Enum.UserInputType.MouseButton1 then
        u14 = not u14
        u142.Text = 'Infinite Jump: ' .. (u14 and 'On' or 'Off')
        u142.TextColor3 = u14 and u32[u33].Accent or Color3.fromRGB(150, 150, 150)
        u143.TextColor3 = u14 and u32[u33].Accent or Color3.fromRGB(150, 150, 150)

        if u14 then
            u307()
        elseif u30 then
            u30:Disconnect()

            u30 = nil
        end
    end
end)

local function v333()
    local v310 = tick()

    if u13 then
        if UserIsHoldingMouse then
            AutoShootIsControllingMouse = false

            return
        elseif v310 - u31 >= 0.05 then
            local v311 = _UserInputService:GetMouseLocation()
            local v312 = _Players
            local v313, v314, v315 = pairs(v312:GetPlayers())
            local v316 = 100
            local v317 = nil
            local u318 = false

            while true do
                local v319

                v315, v319 = v313(v314, v315)

                if v315 == nil then
                    break
                end
                if v319 ~= _LocalPlayer and (v319.Character and (_LocalPlayer.Character and not (u6 and u93(v319)))) and not u91(v319) then
                    local _Character9 = v319.Character
                    local _HumanoidRootPart5 = _Character9:FindFirstChild('HumanoidRootPart')
                    local v322 = {
                        _Character9:FindFirstChild('Head'),
                        _HumanoidRootPart5,
                    }
                    local v323, v324, v325 = pairs(v322)

                    while true do
                        local v326

                        v325, v326 = v323(v324, v325)

                        if v325 == nil then
                            break
                        end
                        if v326 and not u287(v326) then
                            local v327, v328 = _CurrentCamera:WorldToViewportPoint(v326.Position)

                            if v328 then
                                local _Magnitude3 = (Vector2.new(v327.X, v327.Y) - v311).Magnitude

                                if _Magnitude3 < v316 then
                                    v317 = v326
                                    v316 = _Magnitude3
                                end
                            end
                        end
                    end
                end
            end

            local v330 = AutoShootIsControllingMouse

            if v317 then
                local v331 = Ray.new(_CurrentCamera.CFrame.Position, (v317.Position - _CurrentCamera.CFrame.Position).Unit * 1000)
                local v332, _ = workspace:FindPartOnRayWithIgnoreList(v331, {
                    _LocalPlayer.Character,
                })

                if v332 and (v332:IsDescendantOf(v317.Parent) and not u287(v332)) then
                    u318 = true
                    u31 = v310

                    if not _UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                        mouse1press()

                        AutoShootIsControllingMouse = true
                    end
                end
            end
            if not u318 and (v330 and not AutoShootCooldown) then
                AutoShootCooldown = true

                spawn(function()
                    wait(0.2)

                    if AutoShootIsControllingMouse and not u318 then
                        mouse1release()

                        AutoShootIsControllingMouse = false
                    end

                    AutoShootCooldown = false
                end)
            end
        end
    else
        if _UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) and AutoShootIsControllingMouse then
            mouse1release()

            AutoShootIsControllingMouse = false
        end

        return
    end
end

local u334 = false
local u335 = false

_UserInputService.InputBegan:Connect(function(p336, _)
    if p336.UserInputType == Enum.UserInputType.MouseButton1 then
        u334 = true
        u335 = false
    end
end)
_UserInputService.InputEnded:Connect(function(p337, _)
    if p337.UserInputType == Enum.UserInputType.MouseButton1 then
        u334 = false
    end
end)
_RunService.Heartbeat:Connect(v333)

local v338, _, _ = v111(_ScrollingFrame2, UDim2.new(0.1, 0, 0, u21 + (v18 + v17) * 4), 'Auto Shoot', u13)

v338:GetChildren()[2].InputBegan:Connect(function(p339)
    if p339.UserInputType == Enum.UserInputType.MouseButton1 then
        u13 = not u13
        u146.Text = 'Auto Shoot: ' .. (u13 and 'On' or 'Off')
        u146.TextColor3 = u13 and u32[u33].Accent or Color3.fromRGB(150, 150, 150)
        u147.TextColor3 = u13 and u32[u33].Accent or Color3.fromRGB(150, 150, 150)
    end
end)
_RunService.RenderStepped:Connect(v333)
_LocalPlayer.CharacterAdded:Connect(function(_)
    if u12 then
        u205()
    end
end)
game:GetService('Players').PlayerRemoving:Connect(function(p340)
    if u29[p340] then
        u199(p340)
    end
end)

local u341 = 0
local v342, _, _ = v111(_ScrollingFrame2, UDim2.new(0.1, 0, 0, u21 + (v18 + v17) * 10 + 100), 'WalkSpeed', u16)

v342:GetChildren()[2].InputBegan:Connect(function(p343)
    if p343.UserInputType == Enum.UserInputType.MouseButton1 then
        u16 = not u16
        u150.Text = 'WalkSpeed: ' .. (u16 and 'On' or 'Off')
        u150.TextColor3 = u16 and u32[u33].Accent or Color3.fromRGB(150, 150, 170)
        u151.TextColor3 = u16 and u32[u33].Accent or Color3.fromRGB(150, 150, 170)

        local _Character10 = _LocalPlayer.Character

        if _Character10 then
            local _Humanoid5 = _Character10:FindFirstChildOfClass('Humanoid')
            local _HumanoidRootPart6 = _Character10:FindFirstChild('HumanoidRootPart')

            if u16 then
                local _BodyVelocity5 = Instance.new('BodyVelocity')

                _BodyVelocity5.MaxForce = Vector3.new(u35, u35, u35)
                _BodyVelocity5.P = 1250
                _BodyVelocity5.Velocity = Vector3.zero
                _BodyVelocity5.Parent = _HumanoidRootPart6

                local _BodyGyro4 = Instance.new('BodyGyro')

                _BodyGyro4.MaxTorque = Vector3.new(400000, 400000, 400000)
                _BodyGyro4.D = 150
                _BodyGyro4.P = 5000
                _BodyGyro4.CFrame = _HumanoidRootPart6.CFrame
                _BodyGyro4.Parent = _HumanoidRootPart6
                _Humanoid5.PlatformStand = true
            else
                _Humanoid5.PlatformStand = false

                local _BodyVelocity6 = _HumanoidRootPart6:FindFirstChild('BodyVelocity')

                if _BodyVelocity6 then
                    _BodyVelocity6:Destroy()
                end

                local _BodyGyro5 = _HumanoidRootPart6:FindFirstChild('BodyGyro')

                if _BodyGyro5 then
                    _BodyGyro5:Destroy()
                end
            end
        end
    end
end)
_LocalPlayer.CharacterAdded:Connect(function(p351)
    local _Humanoid6 = p351:WaitForChild('Humanoid')
    local _HumanoidRootPart7 = p351:WaitForChild('HumanoidRootPart')
    local _BodyVelocity7 = Instance.new('BodyVelocity')

    _BodyVelocity7.MaxForce = Vector3.new(u35, u35, u35)
    _BodyVelocity7.P = 1250
    _BodyVelocity7.Velocity = Vector3.zero
    _BodyVelocity7.Parent = _HumanoidRootPart7

    if u16 then
        _Humanoid6.WalkSpeed = u34
    else
        _Humanoid6.WalkSpeed = u27
        _BodyVelocity7.Velocity = Vector3.zero
    end
end)

local u355 = v129(_ScreenGui, UDim2.new(0, 110, 0, 40), UDim2.new(0.9, -240, 0.05, 0), 'Discord')

local function u358(p356)
    local v357 = not (setclipboard or toclipboard) and (not set_clipboard and Clipboard)

    if v357 then
        v357 = Clipboard.set
    end
    if v357 then
        v357(p356)
    else
        warn('Clipboard function not found. Unable to copy text.')
    end
end

u355.MouseButton1Click:Connect(function()
    u358('https://discord.gg/gdpCUVj6uS')

    u355.Text = 'Copied'

    wait(2)

    u355.Text = 'Discord'
end);
(function()
    local v359 = tick()

    if v359 - u341 >= 0.2 then
        u341 = v359
        u140.Text = 'ESP: ' .. (u12 and 'On' or 'Off')
        u140.TextColor3 = u12 and u32[u33].Accent or Color3.fromRGB(150, 150, 170)
        u141.TextColor3 = u12 and u32[u33].Accent or Color3.fromRGB(150, 150, 170)
        u142.Text = 'Infinite Jump: ' .. (u14 and 'On' or 'Off')
        u142.TextColor3 = u14 and u32[u33].Accent or Color3.fromRGB(150, 150, 170)
        u143.TextColor3 = u14 and u32[u33].Accent or Color3.fromRGB(150, 150, 170)
        u144.Text = 'Aimbot: ' .. (not u26 or AimbotEnabled and 'On' or 'Off')
        u144.TextColor3 = u26 and (AimbotEnabled and u32[u33].Accent) or Color3.fromRGB(150, 150, 170)
        u145.TextColor3 = u26 and (AimbotEnabled and u32[u33].Accent) or Color3.fromRGB(150, 150, 170)
        u146.Text = 'Auto Shoot: ' .. (u13 and 'On' or 'Off')
        u146.TextColor3 = u13 and u32[u33].Accent or Color3.fromRGB(150, 150, 170)
        u147.TextColor3 = u13 and u32[u33].Accent or Color3.fromRGB(150, 150, 170)
        u150.Text = 'WalkSpeed: ' .. (u16 and 'On' or 'Off')
        u150.TextColor3 = u16 and u32[u33].Accent or Color3.fromRGB(150, 150, 170)
        u151.TextColor3 = u16 and u32[u33].Accent or Color3.fromRGB(150, 150, 170)
        u152.Text = 'Team Check: ' .. (u6 and 'On' or 'Off')
        u152.TextColor3 = u6 and u32[u33].Accent or Color3.fromRGB(150, 150, 170)
        u153.TextColor3 = u6 and u32[u33].Accent or Color3.fromRGB(150, 150, 170)
    end
end)()
