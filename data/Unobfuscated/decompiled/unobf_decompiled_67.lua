
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _TextBox = Instance.new('TextBox')
local _TextButton = Instance.new('TextButton')
local _TextButton2 = Instance.new('TextButton')

_ScreenGui.Name = 'KeySystem'
_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.ResetOnSpawn = false
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(27, 27, 27)
_Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BorderSizePixel = 0
_Frame.Position = UDim2.new(0.363984674, 0, 0.380653262, 0)
_Frame.Size = UDim2.new(0, 355, 0, 190)
_TextLabel.Parent = _Frame
_TextLabel.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextLabel.BorderColor3 = Color3.fromRGB(48, 48, 48)
_TextLabel.BorderSizePixel = 0
_TextLabel.Size = UDim2.new(1, 0, 0.187764883, 0)
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.Text = 'Build Ur Base Key System'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 24
_TextLabel.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextWrapped = true
_TextBox.Name = 'KeyInput'
_TextBox.Parent = _Frame
_TextBox.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextBox.BorderSizePixel = 0
_TextBox.Position = UDim2.new(0.216901407, 0, 0.257894725, 0)
_TextBox.Size = UDim2.new(0, 200, 0, 50)
_TextBox.Font = Enum.Font.SourceSans
_TextBox.Text = 'Input Key Here'
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.TextScaled = true
_TextBox.TextSize = 14
_TextBox.TextStrokeTransparency = 0
_TextBox.TextWrapped = true
_TextButton.Name = 'CheckKey'
_TextButton.Parent = _Frame
_TextButton.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(0.216901407, 0, 0.573684216, 0)
_TextButton.Size = UDim2.new(0, 95, 0, 57)
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = 'Check Key'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextScaled = true
_TextButton.TextSize = 15
_TextButton.TextStrokeTransparency = 0
_TextButton.TextWrapped = true

_TextButton.MouseButton1Click:Connect(function()
    if _TextBox.Text ~= 'BUBBLLBB93028387' then
        _TextBox.TextColor3 = Color3.fromRGB(255, 43, 43)
        _TextBox.Text = 'Invalid Key!'

        wait(1)

        _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    else
        _TextBox.TextColor3 = Color3.fromRGB(43, 255, 78)
        _TextBox.Text = 'Valid Key!'

        wait(1)

        _ScreenGui.Enabled = false

        loadstring(game:HttpGet('https://pastefy.app/4OERCZSW/raw'))()
    end
end)

_TextButton2.Name = 'GetKeyLink'
_TextButton2.Parent = _Frame
_TextButton2.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
_TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.BorderSizePixel = 0
_TextButton2.Position = UDim2.new(0.51267606, 0, 0.573684216, 0)
_TextButton2.Size = UDim2.new(0, 95, 0, 57)
_TextButton2.Font = Enum.Font.SourceSans
_TextButton2.Text = 'Get Key Link'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.TextScaled = true
_TextButton2.TextSize = 15
_TextButton2.TextStrokeTransparency = 0
_TextButton2.TextWrapped = true

_TextButton2.MouseButton1Click:Connect(function()
    setclipboard('https://workink.net/2OQ/zizd5ksq')
    wait(0.5)
    game.StarterGui:SetCore('SendNotification', {
        Title = 'Key Link Copied to Clipboard!',
        Text = 'The Key Link has been copied to your Keyboard!',
        Duration = 10,
    })
end)

local function v20()
    local _LocalScript = Instance.new('LocalScript', _Frame)
    local _UserInputService = game:GetService('UserInputService')
    local _Parent = _LocalScript.Parent
    local u10 = nil
    local u11 = 0.25
    local u12 = nil
    local u13 = nil

    local function u17(p14)
        local v15 = p14.Position - u12
        local v16 = UDim2.new(u13.X.Scale, u13.X.Offset + v15.X, u13.Y.Scale, u13.Y.Offset + v15.Y)

        game:GetService('TweenService'):Create(_Parent, TweenInfo.new(u11), {Position = v16}):Play()
    end

    _Parent.InputBegan:Connect(function(p18)
        if p18.UserInputType == Enum.UserInputType.MouseButton1 or p18.UserInputType == Enum.UserInputType.Touch then
            u10 = true
            u12 = p18.Position
            u13 = _Parent.Position

            p18.Changed:Connect(function()
                if p18.UserInputState == Enum.UserInputState.End then
                    u10 = false
                end
            end)
        end
    end)
    _UserInputService.InputChanged:Connect(function(p19)
        if (p19.UserInputType == Enum.UserInputType.MouseMovement or p19.UserInputType == Enum.UserInputType.Touch) and u10 then
            u17(p19)
        end
    end)
end

coroutine.wrap(v20)()
