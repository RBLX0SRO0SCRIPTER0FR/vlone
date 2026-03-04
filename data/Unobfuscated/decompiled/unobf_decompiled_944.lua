
local _UserInputService = game:GetService('UserInputService')
local _RunService = game:GetService('RunService')
local _LocalPlayer = game:GetService('Players').LocalPlayer
local u4 = 16
local u5 = u4
local u6 = 200
local u7 = u5
local u8 = true
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'SpeedGlitchGUI'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.Parent = _LocalPlayer:WaitForChild('PlayerGui')

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 220, 0, 160)
_Frame.Position = UDim2.new(0, 20, 0, 100)
_Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_Frame.BackgroundTransparency = 0.2
_Frame.Active = true
_Frame.Draggable = true
_Frame.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 12)
_UICorner.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, -20, 0, 25)
_TextLabel.Position = UDim2.new(0, 10, 0, 5)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'by cat wljz'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextStrokeTransparency = 0.5
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.TextSize = 18
_TextLabel.Parent = _Frame

local _UIGradient = Instance.new('UIGradient')

_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 0, 0)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(0, 255, 0)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 170, 255)),
})
_UIGradient.Rotation = 0
_UIGradient.Parent = _TextLabel

task.spawn(function()
    while task.wait(0.05) do
        _UIGradient.Rotation = (_UIGradient.Rotation + 2) % 360
    end
end)

local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(0.8, 0, 0, 20)
_Frame2.Position = UDim2.new(0.1, 0, 0, 45)
_Frame2.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
_Frame2.Parent = _Frame
Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(0, 6)

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 14, 0, 28)
_TextButton.Position = UDim2.new(0, -7, -0.25, 0)
_TextButton.BackgroundColor3 = Color3.fromRGB(100, 180, 255)
_TextButton.BorderSizePixel = 0
_TextButton.Text = ''
_TextButton.Parent = _Frame2
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(1, 0)

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(1, 0, 0, 20)
_TextLabel2.Position = UDim2.new(0, 0, 0, 80)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.Text = 'Speed: ' .. tostring(math.floor(u7))
_TextLabel2.Font = Enum.Font.SourceSansBold
_TextLabel2.TextSize = 16
_TextLabel2.Parent = _Frame

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0.8, 0, 0, 30)
_TextButton2.Position = UDim2.new(0.1, 0, 0, 115)
_TextButton2.BackgroundColor3 = Color3.fromRGB(80, 180, 80)
_TextButton2.TextColor3 = Color3.new(1, 1, 1)
_TextButton2.Text = 'Speed Glitch: ON'
_TextButton2.Font = Enum.Font.SourceSansBold
_TextButton2.TextSize = 16
_TextButton2.Parent = _Frame
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 8)

local u18 = false

_TextButton2.MouseButton1Click:Connect(function()
    u8 = not u8

    if u8 then
        _TextButton2.Text = 'Speed Glitch: ON'
        _TextButton2.BackgroundColor3 = Color3.fromRGB(80, 180, 80)
    else
        _TextButton2.Text = 'Speed Glitch: OFF'
        _TextButton2.BackgroundColor3 = Color3.fromRGB(180, 80, 80)
    end
end)
_TextButton.InputBegan:Connect(function(p19)
    if p19.UserInputType == Enum.UserInputType.MouseButton1 or p19.UserInputType == Enum.UserInputType.Touch then
        u18 = true
    end
end)
_UserInputService.InputEnded:Connect(function(p20)
    if p20.UserInputType == Enum.UserInputType.MouseButton1 or p20.UserInputType == Enum.UserInputType.Touch then
        u18 = false
    end
end)
_UserInputService.InputChanged:Connect(function(p21)
    if u18 and (p21.UserInputType == Enum.UserInputType.MouseMovement or p21.UserInputType == Enum.UserInputType.Touch) then
        local _X = _Frame2.AbsoluteSize.X
        local _X2 = _Frame2.AbsolutePosition.X
        local v24 = math.clamp(p21.Position.X - _X2, 0, _X) / _X

        _TextButton.Position = UDim2.new(v24, -_TextButton.AbsoluteSize.X / 2, -0.25, 0)
        u7 = u5 + (u6 - u5) * v24
        _TextLabel2.Text = 'Speed: ' .. tostring(math.floor(u7))
    end
end)

local u25 = nil

local function v29(p26)
    local _Humanoid = p26:WaitForChild('Humanoid')

    if u25 then
        u25:Disconnect()
    end

    _Humanoid.WalkSpeed = u4
    u25 = _RunService.RenderStepped:Connect(function()
        if _Humanoid and _Humanoid:GetState() ~= Enum.HumanoidStateType.Dead then
            if u8 then
                local v28 = _Humanoid:GetState()

                if (v28 == Enum.HumanoidStateType.Jumping or v28 == Enum.HumanoidStateType.Freefall) and _Humanoid.MoveDirection.Magnitude > 0.1 then
                    _Humanoid.WalkSpeed = u7
                else
                    _Humanoid.WalkSpeed = u4
                end
            else
                _Humanoid.WalkSpeed = u4
            end
        else
            return
        end
    end)
end

_LocalPlayer.CharacterAdded:Connect(v29)

if _LocalPlayer.Character then
    v29(_LocalPlayer.Character)
end
