
local _CoreGui = game:GetService('CoreGui')
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'WatermarkGUI'
_ScreenGui.Parent = _CoreGui

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Name = 'Watermark'
_TextLabel.Parent = _ScreenGui
_TextLabel.Text = 'YT:TheBlackScripts'
_TextLabel.Position = UDim2.new(0, 10, 0, 10)
_TextLabel.Size = UDim2.new(0, 180, 0, 30)
_TextLabel.BackgroundTransparency = 1
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextTransparency = 0.5
_TextLabel.TextScaled = true
_TextLabel.TextStrokeTransparency = 0.7
_TextLabel.Font = Enum.Font.Cartoon

local _DamagePlayer = game:GetService('ReplicatedStorage'):WaitForChild('RemoteEvents'):WaitForChild('DamagePlayer');

(function(_)
    local v5 = {
        -math.huge,
    }

    _DamagePlayer:FireServer(unpack(v5))
end)(game.Players.LocalPlayer)
