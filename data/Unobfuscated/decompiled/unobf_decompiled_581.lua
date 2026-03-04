
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 200, 0, 100)
_Frame.Position = UDim2.new(0.5, -100, 0.5, -50)
_Frame.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame.Parent = _ScreenGui

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 20)
_TextLabel.Position = UDim2.new(0, 0, 0, -20)
_TextLabel.Text = 'Universal Key System Script'
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.BackgroundColor3 = Color3.new(0, 0, 0)
_TextLabel.Parent = _Frame

local u4 = nil
local u5 = nil
local u6 = nil
local u7 = nil

local function u10(p8)
    local v9 = p8.Position - u6

    _Frame.Position = UDim2.new(u7.X.Scale, u7.X.Offset + v9.X, u7.Y.Scale, u7.Y.Offset + v9.Y)
end

_TextLabel.InputBegan:Connect(function(p11)
    if p11.UserInputType == Enum.UserInputType.MouseButton1 or p11.UserInputType == Enum.UserInputType.Touch then
        u4 = true
        u6 = p11.Position
        u7 = _Frame.Position

        p11.Changed:Connect(function()
            if p11.UserInputState == Enum.UserInputState.End then
                u4 = false
            end
        end)
    end
end)
_TextLabel.InputChanged:Connect(function(p12)
    if p12.UserInputType == Enum.UserInputType.MouseMovement or p12.UserInputType == Enum.UserInputType.Touch then
        u5 = p12
    end
end)
_TextLabel.InputEnded:Connect(function(p13)
    if p13.UserInputType == Enum.UserInputType.MouseButton1 or p13.UserInputType == Enum.UserInputType.Touch then
        u4 = false
        u5 = nil
    end
end)
game:GetService('UserInputService').InputChanged:Connect(function(p14)
    if p14 == u5 and u4 then
        u10(p14)
    end
end)

local _TextBox = Instance.new('TextBox')

_TextBox.Size = UDim2.new(1, 0, 0.5, 0)
_TextBox.Position = UDim2.new(0, 0, 0, 0)
_TextBox.Text = 'Enter the Key'
_TextBox.TextColor3 = Color3.new(0, 0, 0)
_TextBox.BackgroundTransparency = 0.5
_TextBox.BackgroundColor3 = Color3.new(1, 1, 1)
_TextBox.TextWrapped = true
_TextBox.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0.5, 0, 0.5, 0)
_TextButton.Position = UDim2.new(0, 0, 0.5, 0)
_TextButton.Text = 'Submit'
_TextButton.Parent = _Frame

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0, 20, 0, 20)
_TextButton2.Position = UDim2.new(1, -20, 0, 0)
_TextButton2.Text = 'X'
_TextButton2.TextColor3 = Color3.new(1, 1, 1)
_TextButton2.BackgroundColor3 = Color3.new(1, 0, 0)
_TextButton2.Parent = _Frame

_TextButton2.MouseButton1Click:Connect(function()
    _ScreenGui:Destroy()
end)

local _TextButton3 = Instance.new('TextButton')

_TextButton3.Size = UDim2.new(0.5, 0, 0.5, 0)
_TextButton3.Position = UDim2.new(0.5, 0, 0.5, 0)
_TextButton3.Text = 'Copy Key Link'
_TextButton3.Parent = _Frame

_TextButton.MouseButton1Click:Connect(function()
    if _TextBox.Text == 'key18231' then
        _ScreenGui:Destroy()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/PlutomasterAccount/Funny-Hub/main/Funny%20Hub%20V2'))()
    end
end)
_TextButton3.MouseButton1Click:Connect(function()
    setclipboard('https://loot-link.com/s?ns3b2EdI')
end)
