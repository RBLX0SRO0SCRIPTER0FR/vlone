
local _LocalPlayer = game.Players.LocalPlayer
local u2 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local u3 = true

task.spawn(function()
    while u3 do
        local _Sound = Instance.new('Sound', u2)

        _Sound.SoundId = 'rbxassetid://81360328853634'
        _Sound.Volume = 1
        _Sound.PlaybackSpeed = 1

        _Sound:Play()
        _Sound.Ended:Wait()
        _Sound:Destroy()
        task.wait(167)
    end
end)

local _ScreenGui = Instance.new('ScreenGui', game.CoreGui)

_ScreenGui.Name = 'HataiKeyGui'
_ScreenGui.ResetOnSpawn = false

local _Frame = Instance.new('Frame', _ScreenGui)

_Frame.Size = UDim2.new(0, 250, 0, 150)
_Frame.Position = UDim2.new(0.5, 0, 0.45, 0)
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.BackgroundColor3 = Color3.fromRGB(218, 0, 255)
_Frame.Name = 'MainFrame'

local _ImageLabel = Instance.new('ImageLabel', _Frame)

_ImageLabel.Size = UDim2.new(0, 60, 0, 60)
_ImageLabel.Position = UDim2.new(0, -30, 0, -30)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Image = 'rbxassetid://118411844807643'

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(1, 0, 0, 30)
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'Hatai Key'
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.TextSize = 20

local _TextBox = Instance.new('TextBox', _Frame)

_TextBox.Size = UDim2.new(0.9, 0, 0, 30)
_TextBox.Position = UDim2.new(0.05, 0, 0.35, 0)
_TextBox.PlaceholderText = 'Key Here'
_TextBox.Text = ''
_TextBox.TextColor3 = Color3.new(1, 1, 1)
_TextBox.Font = Enum.Font.SourceSans
_TextBox.TextSize = 18
_TextBox.BackgroundColor3 = Color3.fromRGB(160, 0, 200)

local _TextButton = Instance.new('TextButton', _Frame)

_TextButton.Size = UDim2.new(0.45, -5, 0, 30)
_TextButton.Position = UDim2.new(0.05, 0, 0.7, 0)
_TextButton.Text = 'Check'
_TextButton.Font = Enum.Font.SourceSansBold
_TextButton.TextSize = 18
_TextButton.TextColor3 = Color3.new(1, 1, 1)
_TextButton.BackgroundColor3 = Color3.fromRGB(120, 0, 150)

local _TextButton2 = Instance.new('TextButton', _Frame)

_TextButton2.Size = UDim2.new(0.45, -5, 0, 30)
_TextButton2.Position = UDim2.new(0.5, 5, 0.7, 0)
_TextButton2.Text = 'Get Key'
_TextButton2.Font = Enum.Font.SourceSansBold
_TextButton2.TextSize = 18
_TextButton2.TextColor3 = Color3.new(1, 1, 1)
_TextButton2.BackgroundColor3 = Color3.fromRGB(120, 0, 150)

_TextButton.MouseButton1Click:Connect(function()
    if _TextBox.Text ~= 'HatPool' then
        _TextBox.Text = '\u{fffd}\u{435}\u{432}\u{435}\u{440}\u{43d}\u{44b}\u{439} \u{43a}\u{43b}\u{44e}\u{447}!'
    else
        u3 = false

        local v12 = u2
        local v13, v14, v15 = pairs(v12:GetChildren())

        while true do
            local v16

            v15, v16 = v13(v14, v15)

            if v15 == nil then
                break
            end
            if v16:IsA('Sound') then
                v16:Stop()
                v16:Destroy()
            end
        end

        _ScreenGui:Destroy()
        loadstring(game:HttpGet('https://gist.githubusercontent.com/hataifnx/e66570812a50824fd62374a983113fa5/raw/e9f1831f669415d6f0fa60a6f3a392cfd5eed2a3/gistfile1.txt'))()
    end
end)
_TextButton2.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard('soon')
    end
end)
