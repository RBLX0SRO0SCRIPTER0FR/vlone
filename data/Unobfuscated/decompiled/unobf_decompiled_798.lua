
local u1 = '500'
local u2 = false
local u3 = 'LexusHub_KeyVerified.txt'
local u4 = 'https://discord.gg/K992QwFZr4'

if isfile and isfile(u3) then
    u2 = true
else
    writefile(u3, '')
end

local function u5()
    loadstring(game:HttpGet('https://pastebin.com/raw/w1qTB3ep'))()
end

if u2 then
    u5()
else
    local _ScreenGui = Instance.new('ScreenGui')
    local _Frame = Instance.new('Frame')
    local _TextLabel = Instance.new('TextLabel')
    local _TextBox = Instance.new('TextBox')
    local _TextButton = Instance.new('TextButton')
    local _TextButton2 = Instance.new('TextButton')

    _ScreenGui.Parent = game:GetService('CoreGui')
    _ScreenGui.Name = 'KeySystemUI'
    _Frame.Parent = _ScreenGui
    _Frame.Size = UDim2.new(0, 450, 0, 300)
    _Frame.Position = UDim2.new(0.5, -225, 0.5, -150)
    _Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    _Frame.BorderSizePixel = 0
    _TextLabel.Parent = _Frame
    _TextLabel.Size = UDim2.new(1, 0, 0.2, 0)
    _TextLabel.Position = UDim2.new(0, 0, 0, 0)
    _TextLabel.Text = 'LexusHub Key System'
    _TextLabel.TextScaled = true
    _TextLabel.Font = Enum.Font.SourceSansBold
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.BackgroundTransparency = 1
    _TextBox.Parent = _Frame
    _TextBox.Size = UDim2.new(0.8, 0, 0.2, 0)
    _TextBox.Position = UDim2.new(0.1, 0, 0.3, 0)
    _TextBox.PlaceholderText = 'Enter Key Here'
    _TextBox.Text = ''
    _TextBox.TextScaled = true
    _TextBox.Font = Enum.Font.SourceSans
    _TextBox.BackgroundColor3 = Color3.fromRGB(55, 55, 55)
    _TextBox.BorderSizePixel = 0
    _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.Parent = _Frame
    _TextButton.Size = UDim2.new(0.6, 0, 0.2, 0)
    _TextButton.Position = UDim2.new(0.2, 0, 0.55, 0)
    _TextButton.Text = 'Submit'
    _TextButton.TextScaled = true
    _TextButton.Font = Enum.Font.SourceSansBold
    _TextButton.BackgroundColor3 = Color3.fromRGB(44, 44, 44)
    _TextButton.BorderSizePixel = 0
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.Parent = _Frame
    _TextButton2.Size = UDim2.new(0.6, 0, 0.15, 0)
    _TextButton2.Position = UDim2.new(0.2, 0, 0.75, 0)
    _TextButton2.Text = 'Join Discord for Key'
    _TextButton2.TextScaled = true
    _TextButton2.Font = Enum.Font.SourceSansBold
    _TextButton2.BackgroundColor3 = Color3.fromRGB(35, 55, 85)
    _TextButton2.BorderSizePixel = 0
    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)

    _TextButton2.MouseButton1Click:Connect(function()
        setclipboard(u4)
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Discord Link Copied',
            Text = 'The Discord link has been copied to your clipboard!',
            Duration = 5,
        })
    end)
    _TextButton.MouseButton1Click:Connect(function()
        if _TextBox.Text ~= u1 then
            _TextBox.Text = ''
            _TextBox.PlaceholderText = 'Invalid Key, Try Again'
        else
            u2 = true

            writefile(u3, 'Key Verified')
            _ScreenGui:Destroy()
            u5()
        end
    end)
end
