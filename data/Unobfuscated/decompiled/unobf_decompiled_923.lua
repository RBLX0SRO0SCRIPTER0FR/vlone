
local _Players = game:GetService('Players')
local _TweenService = game:GetService('TweenService')

game:GetService('RunService')

local _PlayerGui = _Players.LocalPlayer:WaitForChild('PlayerGui')
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'MONSTER_ACROBATIC_GUI'
_ScreenGui.Parent = _PlayerGui

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(1, 0, 1, 0)
_Frame.Position = UDim2.new(0, 0, 0, 0)
_Frame.BackgroundColor3 = Color3.fromRGB(5, 5, 5)
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui

local _UIGradient = Instance.new('UIGradient')

_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
    ColorSequenceKeypoint.new(0.3, Color3.fromRGB(0, 20, 0)),
    ColorSequenceKeypoint.new(0.7, Color3.fromRGB(0, 40, 0)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
})
_UIGradient.Rotation = 90
_UIGradient.Parent = _Frame

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(5, 0, 5, 0)
_Frame2.Position = UDim2.new(0.5, 0, 0.5, 0)
_Frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame2.BackgroundTransparency = 1
_Frame2.BorderSizePixel = 0
_Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame2.Parent = _ScreenGui
_Frame2.Rotation = 720

local _UIGradient2 = Instance.new('UIGradient')

_UIGradient2.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
    ColorSequenceKeypoint.new(0.2, Color3.fromRGB(0, 50, 0)),
    ColorSequenceKeypoint.new(0.4, Color3.fromRGB(0, 100, 20)),
    ColorSequenceKeypoint.new(0.6, Color3.fromRGB(0, 150, 30)),
    ColorSequenceKeypoint.new(0.8, Color3.fromRGB(0, 100, 20)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
})
_UIGradient2.Rotation = 0
_UIGradient2.Parent = _Frame2

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 50)
_UICorner.Parent = _Frame2

local u10 = {}

for v11 = 1, 10 do
    local v12 = v11
    local _UIStroke = Instance.new('UIStroke')

    _UIStroke.Thickness = v12 * 3
    _UIStroke.Color = Color3.fromRGB(0, 255 - v12 * 15, 0)
    _UIStroke.Transparency = 0.1 + v12 * 0.08
    _UIStroke.LineJoinMode = Enum.LineJoinMode.Round
    _UIStroke.Parent = _Frame2

    table.insert(u10, _UIStroke)
end

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1.2, 0, 0.3, 0)
_TextLabel.Position = UDim2.new(-0.1, 0, 0.05, 0)
_TextLabel.Text = '\u{26a1}\u{fe0e}SnOoBy12345678 ACCESS\u{26a1}\u{fe0e} \u{2622} \u{2620}\u{26a1}'
_TextLabel.TextColor3 = Color3.fromRGB(0, 255, 0)
_TextLabel.TextScaled = true
_TextLabel.Font = Enum.Font.Fantasy
_TextLabel.BackgroundTransparency = 1
_TextLabel.TextStrokeTransparency = 0
_TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.Parent = _Frame2

for v15 = 1, 5 do
    local v16 = v15
    local _UIStroke2 = Instance.new('UIStroke')

    _UIStroke2.Thickness = v16 * 2
    _UIStroke2.Color = Color3.fromRGB(0, 255 - v16 * 30, 0)
    _UIStroke2.Transparency = 0.3 + v16 * 0.1
    _UIStroke2.Parent = _TextLabel
end

local _TextBox = Instance.new('TextBox')

_TextBox.Size = UDim2.new(0.8, 0, 0.2, 0)
_TextBox.Position = UDim2.new(0.1, 0, 0.4, 0)
_TextBox.PlaceholderText = '\u{3df}\u{21af}\u{3df}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} ENTER KEY \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{3df}\u{21af}\u{3df}'
_TextBox.Text = ''
_TextBox.TextColor3 = Color3.fromRGB(0, 255, 50)
_TextBox.TextScaled = true
_TextBox.Font = Enum.Font.Code
_TextBox.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextBox.BorderSizePixel = 0
_TextBox.Parent = _Frame2

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 25)
_UICorner2.Parent = _TextBox

for v20 = 1, 7 do
    local v21 = v20
    local _UIStroke3 = Instance.new('UIStroke')

    _UIStroke3.Thickness = v21 * 2
    _UIStroke3.Color = Color3.fromRGB(0, 200 - v21 * 20, 0)
    _UIStroke3.Transparency = 0.2 + v21 * 0.1
    _UIStroke3.Parent = _TextBox
end

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0.7, 0, 0.18, 0)
_TextButton.Position = UDim2.new(0.15, 0, 0.7, 0)
_TextButton.Text = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} UNLEASH N\u{130}GGER \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{26a1}'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextScaled = true
_TextButton.Font = Enum.Font.Fantasy
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 100, 0)
_TextButton.BorderSizePixel = 0
_TextButton.Parent = _Frame2

local _UICorner3 = Instance.new('UICorner')

_UICorner3.CornerRadius = UDim.new(0, 30)
_UICorner3.Parent = _TextButton

for v25 = 1, 8 do
    local v26 = v25
    local _UIStroke4 = Instance.new('UIStroke')

    _UIStroke4.Thickness = v26 * 3
    _UIStroke4.Color = Color3.fromRGB(0, 255 - v26 * 25, 0)
    _UIStroke4.Transparency = 0.1 + v26 * 0.08
    _UIStroke4.Parent = _TextButton
end

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(0.9, 0, 0.12, 0)
_TextLabel2.Position = UDim2.new(0.05, 0, 0.9, 0)
_TextLabel2.Text = ''
_TextLabel2.TextColor3 = Color3.fromRGB(255, 0, 0)
_TextLabel2.TextScaled = true
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Parent = _Frame2

local u29 = {}

for _ = 1, 100 do
    local _Frame3 = Instance.new('Frame')

    _Frame3.Size = UDim2.new(0, math.random(3, 12), 0, math.random(3, 12))
    _Frame3.BackgroundColor3 = Color3.fromRGB(0, math.random(100, 255), 0)
    _Frame3.BorderSizePixel = 0
    _Frame3.Position = UDim2.new(math.random(-20, 120) / 100, 0, math.random(-20, 120) / 100, 0)
    _Frame3.Parent = _Frame2

    local _UICorner4 = Instance.new('UICorner')

    _UICorner4.CornerRadius = UDim.new(0.5, 0)
    _UICorner4.Parent = _Frame3

    table.insert(u29, _Frame3)
end

_TweenService:Create(_Frame2, TweenInfo.new(2, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 600, 0, 450),
    BackgroundTransparency = 0.05,
    Rotation = 0,
}):Play()
_TweenService:Create(_Frame, TweenInfo.new(1.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {BackgroundTransparency = 0.3}):Play()
spawn(function()
    while _Frame2.Parent do
        local v32, v33, v34 = pairs(u10)

        while true do
            local v35

            v34, v35 = v32(v33, v34)

            if v34 == nil then
                break
            end

            local v36 = math.sin(tick() * 3 + v34) * 0.5 + 0.5

            v35.Color = Color3.fromHSV(0.33 + v36 * 0.1, 1, 0.5 + v36 * 0.5)
        end

        wait(0.03)
    end
end)
spawn(function()
    while _Frame2.Parent do
        _TweenService:Create(_TextLabel, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
            Size = UDim2.new(1.3, 0, 0.35, 0),
        }):Play()
        wait(0.5)
        _TweenService:Create(_TextLabel, TweenInfo.new(0.5, Enum.EasingStyle.Sine), {
            Size = UDim2.new(1.2, 0, 0.3, 0),
        }):Play()
        wait(0.5)

        _TextLabel.TextColor3 = Color3.fromHSV(tick() * 2 % 1, 1, 1)
    end
end)
spawn(function()
    local v37 = UDim2.new(0.5, 0, 0.5, 0)

    while _Frame2.Parent do
        _Frame2.Position = v37 + UDim2.new(0, math.random(-8, 8), 0, math.random(-8, 8))

        wait(0.02)
    end
end)
spawn(function()
    while _Frame2.Parent do
        _UIGradient2.Rotation = (_UIGradient2.Rotation + 2) % 360

        wait(0.05)
    end
end)
spawn(function()
    while _Frame2.Parent do
        local v38, v39, v40 = pairs(u29)

        while true do
            local v41

            v40, v41 = v38(v39, v40)

            if v40 == nil then
                break
            end

            local v42 = tick() * 3 + v40 * 0.1
            local v43 = math.sin(v42) * 0.3 + 0.5
            local v44 = math.cos(v42 * 1.5) * 0.3 + 0.5

            v41.Position = UDim2.new(v43, 0, v44, 0)
            v41.BackgroundColor3 = Color3.fromHSV((0.33 + math.sin(v42) * 0.1) % 1, 1, 0.5 + math.sin(v42 * 2) * 0.5)
            v41.Rotation = v42 * 180
        end

        wait(0.03)
    end
end)
spawn(function()
    while _Frame2.Parent do
        for v45 = 0, 1, 0.05 do
            _TextButton.Size = UDim2.new(0.7 + v45 * 0.1, 0, 0.18 + v45 * 0.05, 0)
            _TextButton.BackgroundColor3 = Color3.fromRGB(v45 * 50, 100 + v45 * 155, v45 * 30)

            wait(0.02)
        end
        for v46 = 1, 0, -0.05 do
            _TextButton.Size = UDim2.new(0.7 + v46 * 0.1, 0, 0.18 + v46 * 0.05, 0)
            _TextButton.BackgroundColor3 = Color3.fromRGB(v46 * 50, 100 + v46 * 155, v46 * 30)

            wait(0.02)
        end
    end
end)
spawn(function()
    while _Frame2.Parent do
        _TextBox.BackgroundColor3 = Color3.fromHSV(0.33 + math.sin(tick() * 4) * 0.05, 1, math.sin(tick() * 6) * 0.1 + 0.1)

        wait(0.05)
    end
end)
_TextButton.MouseButton1Click:Connect(function()
    if _TextBox.Text ~= 'ataturksikerim' then
        _TextLabel2.Text = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} WRONG KEY! \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}'
        _TextBox.Text = ''

        local v47 = UDim2.new(0.5, 0, 0.5, 0)

        for _ = 1, 20 do
            _Frame2.Position = v47 + UDim2.new(0, math.random(-15, 15), 0, math.random(-15, 15))
            _Frame2.BackgroundColor3 = Color3.fromRGB(math.random(50, 100), 0, 0)

            wait(0.05)
        end

        wait(2)

        _TextLabel2.Text = ''
        _Frame2.Position = v47
        _Frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    else
        _TweenService:Create(_Frame2, TweenInfo.new(1, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 0, 0, 0),
            Rotation = 360,
            BackgroundTransparency = 1,
        }):Play()
        _TweenService:Create(_Frame, TweenInfo.new(0.5, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {
            BackgroundColor3 = Color3.fromRGB(0, 255, 0),
        }):Play()
        wait(1.2)
        _ScreenGui:Destroy()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/SnOoBy1234567/gfgdf/refs/heads/main/fsffdfsdss.lua'))()
    end
end)
_TextButton.MouseEnter:Connect(function()
    _TweenService:Create(_TextButton, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
        Size = UDim2.new(0.85, 0, 0.22, 0),
    }):Play()
end)
_TextButton.MouseLeave:Connect(function()
    _TweenService:Create(_TextButton, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
        Size = UDim2.new(0.7, 0, 0.18, 0),
    }):Play()
end)
