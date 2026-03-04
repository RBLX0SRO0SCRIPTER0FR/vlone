
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextButton = Instance.new('TextButton')
local _TextLabel = Instance.new('TextLabel')
local _TextButton2 = Instance.new('TextButton')
local _TextLabel2 = Instance.new('TextLabel')
local _TextBox = Instance.new('TextBox')
local _TextButton3 = Instance.new('TextButton')
local _TextButton4 = Instance.new('TextButton')
local _TextLabel3 = Instance.new('TextLabel')
local _UICorner = Instance.new('UICorner')
local _UIGradient = Instance.new('UIGradient')

_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui.ResetOnSpawn = false
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame.Position = UDim2.new(0.35, 0, 0.35, 0)
_Frame.Size = UDim2.new(0, 280, 0, 280)
_Frame.Active = true
_Frame.Draggable = true
_UICorner.CornerRadius = UDim.new(0, 12)
_UICorner.Parent = _Frame
_UIGradient.Parent = _Frame
_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 150, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 50, 255)),
})
_TextLabel.Parent = _Frame
_TextLabel.BackgroundTransparency = 1
_TextLabel.Size = UDim2.new(1, 0, 0.2, 0)
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.Text = 'FLN-X'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 26
_TextButton.Parent = _Frame
_TextButton.Position = UDim2.new(0.1, 0, 0.25, 0)
_TextButton.Size = UDim2.new(0.8, 0, 0.15, 0)
_TextButton.Font = Enum.Font.SourceSansBold
_TextButton.Text = 'OFF'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
_TextButton.TextSize = 24
_UICorner:Clone().Parent = _TextButton
_TextLabel2.Parent = _Frame
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Position = UDim2.new(0.1, 0, 0.45, 0)
_TextLabel2.Size = UDim2.new(0.8, 0, 0.1, 0)
_TextLabel2.Font = Enum.Font.SourceSansBold
_TextLabel2.Text = 'Fling Power:'
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextSize = 18
_TextBox.Parent = _Frame
_TextBox.Position = UDim2.new(0.1, 0, 0.55, 0)
_TextBox.Size = UDim2.new(0.8, 0, 0.1, 0)
_TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_TextBox.Font = Enum.Font.SourceSansBold
_TextBox.PlaceholderText = '1 - 1000'
_TextBox.Text = '1000'
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.TextSize = 18
_TextBox.ClearTextOnFocus = false
_UICorner:Clone().Parent = _TextBox
_TextButton3.Parent = _Frame
_TextButton3.Position = UDim2.new(0.1, 0, 0.7, 0)
_TextButton3.Size = UDim2.new(0.35, 0, 0.1, 0)
_TextButton3.Font = Enum.Font.SourceSansBold
_TextButton3.Text = '+'
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.BackgroundColor3 = Color3.fromRGB(0, 150, 0)
_TextButton3.TextSize = 24
_UICorner:Clone().Parent = _TextButton3
_TextButton4.Parent = _Frame
_TextButton4.Position = UDim2.new(0.55, 0, 0.7, 0)
_TextButton4.Size = UDim2.new(0.35, 0, 0.1, 0)
_TextButton4.Font = Enum.Font.SourceSansBold
_TextButton4.Text = '-'
_TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton4.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
_TextButton4.TextSize = 24
_UICorner:Clone().Parent = _TextButton4
_TextLabel3.Parent = _Frame
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Position = UDim2.new(0.1, 0, 0.85, 0)
_TextLabel3.Size = UDim2.new(0.8, 0, 0.1, 0)
_TextLabel3.Font = Enum.Font.SourceSans
_TextLabel3.Text = 'Credit: x3fr (on YouTube)'
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.TextSize = 18

local _UIGradient2 = Instance.new('UIGradient', _TextLabel3)

_UIGradient2.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
    ColorSequenceKeypoint.new(0.2, Color3.fromRGB(255, 255, 0)),
    ColorSequenceKeypoint.new(0.4, Color3.fromRGB(0, 255, 0)),
    ColorSequenceKeypoint.new(0.6, Color3.fromRGB(0, 255, 255)),
    ColorSequenceKeypoint.new(0.8, Color3.fromRGB(0, 0, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 255)),
})

task.spawn(function()
    while true do
        _UIGradient2.Rotation = (_UIGradient2.Rotation + 1) % 360

        task.wait(0.03)
    end
end)

_TextButton2.Parent = _ScreenGui
_TextButton2.Position = UDim2.new(0.05, 0, 0.9, 0)
_TextButton2.Size = UDim2.new(0, 40, 0, 40)
_TextButton2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.Text = ''
_TextButton2.Active = true
_TextButton2.Draggable = true
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(1, 0)

local _RunService = game:GetService('RunService')
local _LocalPlayer = game.Players.LocalPlayer
local u16 = false
local u17 = 1000

_TextButton.MouseButton1Click:Connect(function()
    u16 = not u16
    _TextButton.Text = u16 and 'ON' or 'OFF'
    _TextButton.BackgroundColor3 = u16 and Color3.fromRGB(0, 150, 0) or Color3.fromRGB(150, 0, 0)
end)
_TextButton2.MouseButton1Click:Connect(function()
    _Frame.Visible = not _Frame.Visible
end)
_TextButton3.MouseButton1Click:Connect(function()
    u17 = math.clamp(u17 + 100, 1, 1000)
    _TextBox.Text = tostring(u17)
end)
_TextButton4.MouseButton1Click:Connect(function()
    u17 = math.clamp(u17 - 100, 1, 1000)
    _TextBox.Text = tostring(u17)
end)
_TextBox.FocusLost:Connect(function()
    local v18 = tonumber(_TextBox.Text)

    if v18 then
        u17 = math.clamp(math.floor(v18), 1, 1000)
    else
        _TextBox.Text = tostring(u17)
    end
end)
coroutine.wrap(function()
    while true do
        repeat
            _RunService.Heartbeat:Wait()
        until u16

        local _Character = _LocalPlayer.Character

        if _Character then
            _Character = _Character:FindFirstChild('HumanoidRootPart')
        end
        if _Character then
            local _Velocity = _Character.Velocity

            _Character.Velocity = _Velocity * u17 + Vector3.new(0, u17, 0)

            _RunService.RenderStepped:Wait()

            _Character.Velocity = _Velocity
        end
    end
end)()
