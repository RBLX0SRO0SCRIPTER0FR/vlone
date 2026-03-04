
local _Players = game:GetService('Players')
local _PlaySoundOthers = game:GetService('ReplicatedStorage'):WaitForChild('Remotes'):WaitForChild('PlaySoundOthers')
local _ScreenGui = Instance.new('ScreenGui', game:GetService('CoreGui'))

_ScreenGui.Name = 'SoundGui'
_ScreenGui.ResetOnSpawn = false

local _Frame = Instance.new('Frame', _ScreenGui)

_Frame.Size = UDim2.new(0, 300, 0, 120)
_Frame.Position = UDim2.new(0.5, -150, 0.5, -60)
_Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
_Frame.BorderSizePixel = 0
_Frame.Active = true
_Frame.Draggable = true
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 12)

local _UIStroke = Instance.new('UIStroke', _Frame)

_UIStroke.Color = Color3.fromRGB(0, 0, 0)
_UIStroke.Transparency = 0.5
_UIStroke.Thickness = 1.5

local _TextBox = Instance.new('TextBox', _Frame)

_TextBox.Size = UDim2.new(1, -20, 0, 40)
_TextBox.Position = UDim2.new(0, 10, 0, 10)
_TextBox.PlaceholderText = 'Enter Sound ID (numbers only)'
_TextBox.Text = ''
_TextBox.ClearTextOnFocus = true
_TextBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.Font = Enum.Font.SourceSans
_TextBox.TextSize = 18
Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 8)

local _TextButton = Instance.new('TextButton', _Frame)

_TextButton.Size = UDim2.new(1, -20, 0, 40)
_TextButton.Position = UDim2.new(0, 10, 0, 65)
_TextButton.Text = 'Play Sound'
_TextButton.BackgroundColor3 = Color3.fromRGB(80, 80, 80)
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Font = Enum.Font.SourceSansBold
_TextButton.TextSize = 18
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 8)

local _TextLabel = Instance.new('TextLabel', _ScreenGui)

_TextLabel.Size = UDim2.new(0, 300, 0, 20)
_TextLabel.Position = _Frame.Position + UDim2.new(0, 0, 0, 130)
_TextLabel.Text = 'Epic script by xploitware'
_TextLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextLabel.BackgroundTransparency = 1
_TextLabel.TextSize = 14
_TextLabel.Font = Enum.Font.SourceSans
_TextLabel.TextStrokeTransparency = 0.7
_TextLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)

local v9 = _Frame

_Frame.GetPropertyChangedSignal(v9, 'Position'):Connect(function()
    _TextLabel.Position = _Frame.Position + UDim2.new(0, 0, 0, 130)
end)
_TextButton.MouseButton1Click:Connect(function()
    local v10 = tonumber(_TextBox.Text)

    if v10 then
        local _Character = _Players.LocalPlayer.Character

        if _Character then
            _Character = _Character:FindFirstChild('HumanoidRootPart')
        end
        if _Character then
            _PlaySoundOthers:FireServer(unpack({
                v10,
                {
                    Pitch = 1,
                    Volume = 0.25,
                    Parent = _Character,
                },
            }))

            local _Sound = Instance.new('Sound')

            _Sound.SoundId = 'rbxassetid://' .. v10
            _Sound.Pitch = 1
            _Sound.Volume = 50
            _Sound.Parent = _Character

            local v13 = _Sound

            _Sound.Play(v13)
            _Sound.Ended:Connect(function()
                _Sound:Destroy()
            end)
        else
            warn('Character or HumanoidRootPart not found.')
        end
    else
        warn('Invalid ID. Use numbers only.')
    end
end)
