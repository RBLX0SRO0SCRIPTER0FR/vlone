
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Panda-Repositories/PandaKS_Libraries/main/library/LuaLib/ROBLOX/PandaBetaLib.lua'))()
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 400, 0, 300)
_Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
_Frame.BorderSizePixel = 0
_Frame.Active = true
_Frame.Draggable = true
_Frame.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 10)
_UICorner.Parent = _Frame

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 40, 0, 40)
_TextButton.Position = UDim2.new(1, -40, 0, 0)
_TextButton.BackgroundTransparency = 1
_TextButton.Text = '\u{d7}'
_TextButton.TextScaled = true
_TextButton.TextColor3 = Color3.fromRGB(150, 150, 150)
_TextButton.Parent = _Frame

_TextButton.MouseButton1Click:Connect(function()
    _ScreenGui:Destroy()
end)

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 30)
_TextLabel.Position = UDim2.new(0, 0, 0.05, 0)
_TextLabel.Text = 'Key System'
_TextLabel.TextSize = 18
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Parent = _Frame

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(1, 0, 0, 30)
_TextLabel2.Position = UDim2.new(0, 0, 0.2, 0)
_TextLabel2.Text = 'Enter Key To Access The Script'
_TextLabel2.TextSize = 13
_TextLabel2.TextColor3 = Color3.fromRGB(150, 150, 150)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Parent = _Frame

local _TextBox = Instance.new('TextBox')

_TextBox.Size = UDim2.new(0.8, 0, 0.2, 0)
_TextBox.Position = UDim2.new(0.1, 0, 0.4, 0)
_TextBox.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_TextBox.PlaceholderText = 'Enter Key...'
_TextBox.Text = ''
_TextBox.TextSize = 18
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.Parent = _Frame

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 5)
_UICorner2.Parent = _TextBox

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0.35, 0, 0.15, 0)
_TextButton2.Position = UDim2.new(0.1, 0, 0.7, 0)
_TextButton2.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_TextButton2.Text = 'Get Key'
_TextButton2.TextSize = 18
_TextButton2.TextColor3 = Color3.fromRGB(150, 150, 150)
_TextButton2.Parent = _Frame

local _UICorner3 = Instance.new('UICorner')

_UICorner3.CornerRadius = UDim.new(0, 5)
_UICorner3.Parent = _TextButton2

local _TextButton3 = Instance.new('TextButton')

_TextButton3.Size = UDim2.new(0.35, 0, 0.15, 0)
_TextButton3.Position = UDim2.new(0.55, 0, 0.7, 0)
_TextButton3.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
_TextButton3.Text = 'Check Key'
_TextButton3.TextSize = 18
_TextButton3.TextColor3 = Color3.fromRGB(150, 150, 150)
_TextButton3.Parent = _Frame

local _UICorner4 = Instance.new('UICorner')

_UICorner4.CornerRadius = UDim.new(0, 5)
_UICorner4.Parent = _TextButton3

_TextButton2.MouseButton1Click:Connect(function()
    local v14 = u1

    setclipboard(v14:GetKey('xacioushub'))
end)

local function u16(p15)
    return u1:ValidateKey('xacioushub', p15)
end

_TextButton3.MouseButton1Click:Connect(function()
    if u16(_TextBox.Text) then
        _TextBox.PlaceholderText = 'Correct Key!'
        _TextBox.Text = ''

        wait(1)
        _ScreenGui:Destroy()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ZxScripts/Xacious-Hub-Paid/main/Main'))()
    else
        _TextBox.PlaceholderText = 'Invalid key. Try again.'
        _TextBox.Text = ''

        wait(1)

        _TextBox.PlaceholderText = 'Enter Key...'
        _TextBox.Text = ''
    end
end)
