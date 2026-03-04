
local _LocalPlayer = game.Players.LocalPlayer
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'CustomGui'

local v3 = _LocalPlayer

_ScreenGui.Parent = _LocalPlayer.WaitForChild(v3, 'PlayerGui')
_ScreenGui.ResetOnSpawn = false

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 200, 0, 150)
_Frame.Position = UDim2.new(0.5, -100, 0.5, -75)
_Frame.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 30)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.Text = 'Credit X'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 20
_TextLabel.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 100, 0, 30)
_TextButton.Position = UDim2.new(0.5, -50, 1, -40)
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
_TextButton.BorderSizePixel = 0
_TextButton.Font = Enum.Font.SourceSansBold
_TextButton.Text = 'Add'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextSize = 20
_TextButton.Parent = _Frame

local _ScrollingFrame = Instance.new('ScrollingFrame')

_ScrollingFrame.Size = UDim2.new(1, 0, 1, -70)
_ScrollingFrame.Position = UDim2.new(0, 0, 0, 30)
_ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
_ScrollingFrame.BackgroundTransparency = 1
_ScrollingFrame.Parent = _Frame

local function u22(p8)
    local _Frame2 = Instance.new('Frame')

    _Frame2.Size = UDim2.new(1, 0, 0, 30)

    local v10 = _ScrollingFrame

    _Frame2.Position = UDim2.new(0, 0, 0, #v10:GetChildren() * 30)
    _Frame2.BackgroundTransparency = 1
    _Frame2.Parent = _ScrollingFrame

    local _ImageButton = Instance.new('ImageButton')

    _ImageButton.Size = UDim2.new(0, 30, 0, 30)
    _ImageButton.Position = UDim2.new(0, 0, 0, 0)
    _ImageButton.Image = 'rbxassetid://9680049925'
    _ImageButton.Parent = _Frame2

    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = UDim2.new(1, -30, 0, 30)
    _TextButton2.Position = UDim2.new(0, 30, 0, 0)
    _TextButton2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.BorderSizePixel = 0
    _TextButton2.Font = Enum.Font.SourceSansBold

    local v13 = _ScrollingFrame

    _TextButton2.Text = 'Place ' .. tostring(#v13:GetChildren())
    _TextButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton2.TextSize = 20
    _TextButton2.Parent = _Frame2

    local v14 = _ScrollingFrame

    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, #v14:GetChildren() * 30)

    _TextButton2.MouseButton1Click:Connect(function()
        _LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(p8)
    end)
    _ImageButton.MouseButton1Click:Connect(function()
        local _UserInputService = game:GetService('UserInputService')
        local _TextBox = Instance.new('TextBox')

        _TextBox.Size = _TextButton2.Size
        _TextBox.Position = _TextButton2.Position
        _TextBox.BackgroundColor3 = _TextButton2.BackgroundColor3
        _TextBox.BorderSizePixel = 0
        _TextBox.Font = _TextButton2.Font
        _TextBox.Text = _TextButton2.Text
        _TextBox.TextColor3 = _TextButton2.TextColor3
        _TextBox.TextSize = _TextButton2.TextSize
        _TextBox.Parent = _Frame2
        _TextButton2.Visible = false

        local function u17()
            _TextButton2.Text = _TextBox.Text
            _TextButton2.Visible = true

            _TextBox:Destroy()
        end

        _TextBox.FocusLost:Connect(function(p18)
            if p18 then
                u17()
            end
        end)
        _UserInputService.InputBegan:Connect(function(p19, p20)
            if p19.KeyCode == Enum.KeyCode.Escape and not p20 then
                u17()
            end
        end)

        local v21 = _TextBox

        _TextBox.CaptureFocus(v21)
    end)
end

_TextButton.MouseButton1Click:Connect(function()
    u22(_LocalPlayer.Character.HumanoidRootPart.Position)
end)

local u23 = false
local u24 = nil
local u25 = nil

local function u28(p26)
    local v27 = p26.Position - u24

    _Frame.Position = UDim2.new(u25.X.Scale, u25.X.Offset + v27.X, u25.Y.Scale, u25.Y.Offset + v27.Y)
end

_Frame.InputBegan:Connect(function(p29)
    if p29.UserInputType == Enum.UserInputType.MouseButton1 or p29.UserInputType == Enum.UserInputType.Touch then
        u23 = true
        u24 = p29.Position
        u25 = _Frame.Position

        p29.Changed:Connect(function()
            if p29.UserInputState == Enum.UserInputState.End then
                u23 = false
            end
        end)
    end
end)
_Frame.InputChanged:Connect(function(p30)
    if (p30.UserInputType == Enum.UserInputType.MouseMovement or p30.UserInputType == Enum.UserInputType.Touch) and u23 then
        u28(p30)
    end
end)
