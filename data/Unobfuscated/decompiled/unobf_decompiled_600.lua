
local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _TextBox = Instance.new('TextBox')
local _TextButton = Instance.new('TextButton')
local _TextButton2 = Instance.new('TextButton')

_ScreenGui.Name = 'HugOrPassKeySystem'
_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.ResetOnSpawn = false
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(7, 7, 7)
_Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BorderSizePixel = 0
_Frame.Position = UDim2.new(0.37719968, 0, 0.378140718, 0)
_Frame.Size = UDim2.new(0.245600611, 0, 0.242462307, 0)
_TextLabel.Parent = _Frame
_TextLabel.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.BorderSizePixel = 0
_TextLabel.Position = UDim2.new(-0.0031152647, 0, 0, 0)
_TextLabel.Size = UDim2.new(1, 0, 0.259067357, 0)
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.Text = 'Hug Or Pass Script Key System'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 24
_TextLabel.TextStrokeTransparency = 0
_TextBox.Name = 'KeyInput'
_TextBox.Parent = _Frame
_TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_TextBox.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextBox.BorderSizePixel = 0
_TextBox.Position = UDim2.new(0.186915889, 0, 0.321243525, 0)
_TextBox.Size = UDim2.new(0.623052955, 0, 0.259067357, 0)
_TextBox.Font = Enum.Font.SourceSans
_TextBox.Text = 'Put Key Here'
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.TextScaled = true
_TextBox.TextSize = 14
_TextBox.TextStrokeTransparency = 0
_TextBox.TextWrapped = true
_TextButton.Name = 'GetKeyLink'
_TextButton.Parent = _Frame
_TextButton.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(0.186915889, 0, 0.62176168, 0)
_TextButton.Size = UDim2.new(0.295950145, 0, 0.259067357, 0)
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = 'Get Key Link'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextScaled = true
_TextButton.TextSize = 14
_TextButton.TextStrokeTransparency = 0
_TextButton.TextWrapped = true

_TextButton.MouseButton1Click:Connect(function()
    setclipboard('https://link-target.net/664926/oczy7gqnALiJ')
    game.StarterGui:SetCore('SendNotification', {
        Title = 'Key Link Copied to Clipboard!',
        Text = 'The Key Link has been sent to your Clipboard',
        Duration = 30,
    })
end)

_TextButton2.Name = 'CheckKey'
_TextButton2.Parent = _Frame
_TextButton2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.BorderSizePixel = 0
_TextButton2.Position = UDim2.new(0.514018714, 0, 0.62176168, 0)
_TextButton2.Size = UDim2.new(0.295950145, 0, 0.259067357, 0)
_TextButton2.Font = Enum.Font.SourceSans
_TextButton2.Text = 'Check Key'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.TextSize = 21
_TextButton2.TextStrokeTransparency = 0
_TextButton2.TextWrapped = true

_TextButton2.MouseButton1Click:Connect(function()
    if _TextBox.Text ~= 'HUH2025AP40493827OC' then
        if _TextBox then
            _TextBox.Text = 'Wrong Key'
            _TextBox.TextColor3 = Color3.fromRGB(255, 0, 0)

            wait(1)

            _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
        end
    else
        _TextBox.Text = 'Key Accepted'
        _TextBox.TextColor3 = Color3.fromRGB(0, 255, 0)

        wait(1)

        _ScreenGui.Enabled = false

        wait(1)
        loadstring(game:HttpGet('https://pastefy.app/fz1H49ZB/raw'))()
    end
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
