
local u1 = 'UrbanScripts'
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = game.CoreGui

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 300, 0, 250)
_Frame.Position = UDim2.new(0.5, -150, 0.5, -125)
_Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 10)
_UICorner.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(1, 0, 0, 30)
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'UrbanScripts Key System'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextScaled = true
_TextLabel.Parent = _Frame

local _TextBox = Instance.new('TextBox')

_TextBox.Size = UDim2.new(0, 250, 0, 50)
_TextBox.Position = UDim2.new(0.5, -125, 0.3, 0)
_TextBox.PlaceholderText = 'Enter Key'
_TextBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.Font = Enum.Font.Gotham
_TextBox.TextScaled = true
_TextBox.Parent = _Frame

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 8)
_UICorner2.Parent = _TextBox

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 120, 0, 40)
_TextButton.Position = UDim2.new(0.5, -130, 0.65, 0)
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
_TextButton.Text = 'Submit Key'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextScaled = true
_TextButton.Parent = _Frame

local _UICorner3 = Instance.new('UICorner')

_UICorner3.CornerRadius = UDim.new(0, 8)
_UICorner3.Parent = _TextButton

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0, 120, 0, 40)
_TextButton2.Position = UDim2.new(0.5, 10, 0.65, 0)
_TextButton2.BackgroundColor3 = Color3.fromRGB(255, 100, 0)
_TextButton2.Text = 'Get Key'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextScaled = true
_TextButton2.Parent = _Frame

local _UICorner4 = Instance.new('UICorner')

_UICorner4.CornerRadius = UDim.new(0, 8)
_UICorner4.Parent = _TextButton2

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Size = UDim2.new(1, 0, 0, 30)
_TextLabel2.Position = UDim2.new(0, 0, 0.85, 0)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = ''
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.TextScaled = true
_TextLabel2.Parent = _Frame

_TextButton.MouseButton1Click:Connect(function()
    if _TextBox.Text ~= u1 then
        print('Incorrect Key! Join the Discord for the key.')

        _TextLabel2.Text = 'Wrong Key!'
        _TextLabel2.TextColor3 = Color3.fromRGB(255, 0, 0)
        _TextBox.Text = ''

        task.wait(1)

        _TextLabel2.Text = ''
    else
        print('Key Correct! Running Script...')

        _TextLabel2.Text = 'Correct Key!'
        _TextLabel2.TextColor3 = Color3.fromRGB(0, 255, 0)

        _ScreenGui:Destroy()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/UrbanDEV0/Bloxfruits-FruitStealer/refs/heads/main/lua', true))()
    end
end)
_TextButton2.MouseButton1Click:Connect(function()
    setclipboard('https://discord.gg/MwnzSADk')
    print('Discord invite copied! Paste in your browser to join.')

    _TextLabel2.Text = 'Join the Discord server!'
    _TextLabel2.TextColor3 = Color3.fromRGB(0, 102, 255)

    task.wait(2)

    _TextLabel2.Text = ''
end)
