
local _LocalPlayer = game:GetService('Players').LocalPlayer
local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer:WaitForChild('PlayerGui'))

_ScreenGui.Name = 'KeySystem'
_ScreenGui.ResetOnSpawn = false

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 320, 0, 250)
_Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 10)

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(1, 0, 0, 40)
_TextLabel.Position = UDim2.new(0, 0, 0, 5)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'Key System - Made by Crazy'
_TextLabel.TextColor3 = Color3.new(0, 0, 0)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextScaled = true

local _TextLabel2 = Instance.new('TextLabel', _Frame)

_TextLabel2.Size = UDim2.new(1, -20, 0, 30)
_TextLabel2.Position = UDim2.new(0, 10, 0, 45)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Text = 'Enter your key below or get it from Discord:'
_TextLabel2.TextColor3 = Color3.new(0, 0, 0)
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.TextScaled = true

local _TextBox = Instance.new('TextBox', _Frame)

_TextBox.Size = UDim2.new(0.8, 0, 0, 40)
_TextBox.Position = UDim2.new(0.1, 0, 0, 85)
_TextBox.PlaceholderText = 'Enter Key Here'
_TextBox.Text = ''
_TextBox.Font = Enum.Font.Gotham
_TextBox.TextScaled = true
_TextBox.TextColor3 = Color3.new(0, 0, 0)
_TextBox.BackgroundColor3 = Color3.new(0.95, 0.95, 0.95)
Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 6)

local _TextButton = Instance.new('TextButton', _Frame)

_TextButton.Size = UDim2.new(0.6, 0, 0, 40)
_TextButton.Position = UDim2.new(0.2, 0, 0, 135)
_TextButton.Text = 'Submit'
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextScaled = true
_TextButton.TextColor3 = Color3.new(1, 1, 1)
_TextButton.BackgroundColor3 = Color3.new(0, 0, 0)
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 6)

local _TextButton2 = Instance.new('TextButton', _Frame)

_TextButton2.Size = UDim2.new(0.6, 0, 0, 35)
_TextButton2.Position = UDim2.new(0.2, 0, 0, 185)
_TextButton2.Text = 'Get Key'
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextScaled = true
_TextButton2.TextColor3 = Color3.new(1, 1, 1)
_TextButton2.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 6)

local u9, u10 = pcall(function()
    return setclipboard
end)

_TextButton.MouseButton1Click:Connect(function()
    if _TextBox.Text ~= 'ARACOMBO' then
        _TextBox.Text = ''
        _TextBox.PlaceholderText = 'Invalid Key!'
    else
        _ScreenGui:Destroy()
        loadstring('loadstring(game:HttpGet("https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/My%20gui%20intro"))()')()
    end
end)
_TextButton2.MouseButton1Click:Connect(function()
    if u9 and u10 then
        setclipboard('https://discord.gg/4myWDtW8yj')

        _TextButton2.Text = 'Copied!'

        wait(2)

        _TextButton2.Text = 'Get Key'
    else
        _TextButton2.Text = 'Not Supported'

        wait(2)

        _TextButton2.Text = 'Get Key'
    end
end)
