
local u1 = 'PuZkIfijE1'
local u2 = 'https://dsvplay.com/e/q8be8ve4q8jn'
local u3 = 'https://youtube.com/shorts/6zVoqEqlYyE?si=EMrCqY23q1pz81cl'
local _ScreenGui = Instance.new('ScreenGui', game.CoreGui)

_ScreenGui.Name = 'KeySystemGUI'

local _Frame = Instance.new('Frame', _ScreenGui)

_Frame.Size = UDim2.new(0, 300, 0, 230)
_Frame.Position = UDim2.new(0.5, -150, 0.5, -115)
_Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
_Frame.BorderSizePixel = 0

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Text = 'Key System'
_TextLabel.Size = UDim2.new(1, 0, 0, 40)
_TextLabel.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextSize = 20

local _TextBox = Instance.new('TextBox', _Frame)

_TextBox.PlaceholderText = 'Enter your key here'
_TextBox.Size = UDim2.new(0.9, 0, 0, 30)
_TextBox.Position = UDim2.new(0.05, 0, 0, 60)
_TextBox.Text = ''
_TextBox.Font = Enum.Font.Gotham
_TextBox.TextSize = 16
_TextBox.TextColor3 = Color3.new(1, 1, 1)
_TextBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)

local _TextButton = Instance.new('TextButton', _Frame)

_TextButton.Text = 'Get Key'
_TextButton.Size = UDim2.new(0.4, 0, 0, 30)
_TextButton.Position = UDim2.new(0.05, 0, 0, 110)
_TextButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
_TextButton.TextColor3 = Color3.new(1, 1, 1)
_TextButton.Font = Enum.Font.Gotham
_TextButton.TextSize = 14

local _TextButton2 = Instance.new('TextButton', _Frame)

_TextButton2.Text = '\u{2705} Submit'
_TextButton2.Size = UDim2.new(0.5, 0, 0, 30)
_TextButton2.Position = UDim2.new(0.5, -5, 0, 110)
_TextButton2.BackgroundColor3 = Color3.fromRGB(70, 120, 70)
_TextButton2.TextColor3 = Color3.new(1, 1, 1)
_TextButton2.Font = Enum.Font.Gotham
_TextButton2.TextSize = 14

local _TextButton3 = Instance.new('TextButton', _Frame)

_TextButton3.Text = 'Tutorial Get Key'
_TextButton3.Size = UDim2.new(0.9, 0, 0, 25)
_TextButton3.Position = UDim2.new(0.05, 0, 0, 150)
_TextButton3.BackgroundColor3 = Color3.fromRGB(100, 80, 50)
_TextButton3.TextColor3 = Color3.new(1, 1, 1)
_TextButton3.Font = Enum.Font.Gotham
_TextButton3.TextSize = 14

local _TextLabel2 = Instance.new('TextLabel', _Frame)

_TextLabel2.Text = 'Waiting for input...'
_TextLabel2.Size = UDim2.new(1, -10, 0, 30)
_TextLabel2.Position = UDim2.new(0, 5, 0, 185)
_TextLabel2.TextColor3 = Color3.new(1, 1, 1)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Font = Enum.Font.GothamSemibold
_TextLabel2.TextSize = 14
_TextLabel2.TextWrapped = true

local _UserInputService = game:GetService('UserInputService')
local u13 = nil
local u14 = nil
local u15 = nil
local u16 = nil

_Frame.InputBegan:Connect(function(p17)
    if p17.UserInputType == Enum.UserInputType.MouseButton1 then
        u13 = true
        u15 = p17.Position
        u16 = _Frame.Position

        p17.Changed:Connect(function()
            if p17.UserInputState == Enum.UserInputState.End then
                u13 = false
            end
        end)
    end
end)
_Frame.InputChanged:Connect(function(p18)
    if p18.UserInputType == Enum.UserInputType.MouseMovement then
        u14 = p18
    end
end)
_UserInputService.InputChanged:Connect(function(p19)
    if p19 == u14 and u13 then
        local v20 = p19.Position - u15

        _Frame.Position = UDim2.new(u16.X.Scale, u16.X.Offset + v20.X, u16.Y.Scale, u16.Y.Offset + v20.Y)
    end
end)
_TextButton.MouseButton1Click:Connect(function()
    setclipboard(u2)

    _TextLabel2.Text = 'Key link copied to clipboard!'
end)
_TextButton2.MouseButton1Click:Connect(function()
    if _TextBox.Text ~= u1 then
        _TextLabel2.Text = '\u{274c} Invalid key. Try again.'
    else
        _TextLabel2.Text = '\u{2705} Correct key! Loading script...'

        wait(1)
        _ScreenGui:Destroy()
        loadstring(game:HttpGet('https://pastefy.app/sqFyeypq/raw'))()
    end
end)
_TextButton3.MouseButton1Click:Connect(function()
    setclipboard(u3)

    _TextLabel2.Text = 'Tutorial link copied! Paste it in your browser.'
end)
