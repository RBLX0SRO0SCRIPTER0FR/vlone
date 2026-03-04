
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _TextLabel2 = Instance.new('TextLabel')
local _TextBox = Instance.new('TextBox')
local _TextButton = Instance.new('TextButton')
local _TextButton2 = Instance.new('TextButton')
local _TextButton3 = Instance.new('TextButton')

_ScreenGui.Name = 'KeySystem'
_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.ResetOnSpawn = false
_Frame.Name = 'MainFrame'
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_Frame.Size = UDim2.new(0, 300, 0, 200)
_Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.BorderSizePixel = 0
_Frame.Active = true
_Frame.Draggable = true
_TextLabel.Name = 'Title'
_TextLabel.Parent = _Frame
_TextLabel.BackgroundTransparency = 1
_TextLabel.Size = UDim2.new(1, 0, 0, 40)
_TextLabel.Font = Enum.Font.SourceSansSemibold
_TextLabel.Text = 'ShifeScripts - Key System'
_TextLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
_TextLabel.TextSize = 20
_TextLabel.TextStrokeTransparency = 0.9
_TextLabel2.Name = 'GetKeyLabel'
_TextLabel2.Parent = _Frame
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Position = UDim2.new(0.5, -100, 0.2, 0)
_TextLabel2.Size = UDim2.new(0, 200, 0, 25)
_TextLabel2.Font = Enum.Font.SourceSans
_TextLabel2.Text = 'Get Key For ShifeScripts'
_TextLabel2.TextColor3 = Color3.fromRGB(180, 180, 180)
_TextLabel2.TextSize = 16
_TextBox.Name = 'KeyBox'
_TextBox.Parent = _Frame
_TextBox.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_TextBox.Position = UDim2.new(0.5, -125, 0.4, 0)
_TextBox.Size = UDim2.new(0, 250, 0, 30)
_TextBox.Font = Enum.Font.SourceSans
_TextBox.PlaceholderText = 'Enter Key...'
_TextBox.Text = ''
_TextBox.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextBox.TextSize = 18
_TextBox.TextXAlignment = Enum.TextXAlignment.Center
_TextButton.Name = 'CheckKeyBtn'
_TextButton.Parent = _Frame
_TextButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_TextButton.Position = UDim2.new(0.1, 0, 0.7, 0)
_TextButton.Size = UDim2.new(0, 120, 0, 30)
_TextButton.Font = Enum.Font.SourceSansBold
_TextButton.Text = 'Check Key'
_TextButton.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextButton.TextSize = 18
_TextButton2.Name = 'GetKeyBtn'
_TextButton2.Parent = _Frame
_TextButton2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_TextButton2.Position = UDim2.new(0.55, 0, 0.7, 0)
_TextButton2.Size = UDim2.new(0, 120, 0, 30)
_TextButton2.Font = Enum.Font.SourceSansBold
_TextButton2.Text = 'Get Key'
_TextButton2.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextButton2.TextSize = 18
_TextButton3.Name = 'CloseButton'
_TextButton3.Parent = _Frame
_TextButton3.BackgroundTransparency = 1
_TextButton3.Position = UDim2.new(0.92, 0, 0, 0)
_TextButton3.Size = UDim2.new(0, 25, 0, 25)
_TextButton3.Font = Enum.Font.SourceSansBold
_TextButton3.Text = 'X'
_TextButton3.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextButton3.TextSize = 16

_TextButton3.MouseButton1Click:Connect(function()
    _ScreenGui:Destroy()
end)
_TextButton.MouseButton1Click:Connect(function()
    if _TextBox.Text ~= 'UCrvd63k' then
        _TextBox.Text = 'Incorrect Key!'

        wait(2)

        _TextBox.Text = ''
    else
        print('Key Correct')
        loadstring(game:HttpGet('https://pastebin.com/raw/faiW9LWZ'))()
        _ScreenGui:Destroy()
    end
end)
_TextButton2.MouseButton1Click:Connect(function()
    setclipboard('https://gateway.platoboost.com/l/56965/GetKey')
    print('Link copied to clipboard!')

    _TextBox.Text = 'Copied! Paste in your Browser.'

    wait(5)

    _TextBox.Text = ''
end)
