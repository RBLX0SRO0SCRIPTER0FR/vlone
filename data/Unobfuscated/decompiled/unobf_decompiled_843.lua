
local u1 = 6
local u2 = nil

u2 = hookmetamethod(game.Players.LocalPlayer.Character.Humanoid.Animator, '__namecall', function(p3, ...)
    local v4 = {...}
    local v5 = getnamecallmethod()

    if v5 == 'Play' then
        v4[1] = 0
        v4[2] = 1
        v4[3] = u1
    elseif v5 == 'AdjustSpeed' then
        v4[1] = u1
    end

    return u2(p3, unpack(v4))
end)

local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _TextButton = Instance.new('TextButton')
local _TextButton2 = Instance.new('TextButton')
local _TextLabel2 = Instance.new('TextLabel')

_ScreenGui.Parent = game.Players.LocalPlayer.PlayerGui
_Frame.Parent = _ScreenGui
_TextLabel.Parent = _Frame
_TextButton.Parent = _Frame
_TextButton2.Parent = _Frame
_TextLabel2.Parent = _Frame
_Frame.BackgroundColor3 = Color3.fromRGB(58, 58, 58)
_Frame.BorderSizePixel = 0
_Frame.Position = UDim2.new(0.5, -125, 0.5, -50)
_Frame.Size = UDim2.new(0, 250, 0, 100)
_Frame.Active = true
_Frame.Draggable = true
_TextLabel.BackgroundColor3 = Color3.fromRGB(44, 44, 44)
_TextLabel.BorderSizePixel = 0
_TextLabel.Size = UDim2.new(1, 0, 0.4, 0)
_TextLabel.Font = Enum.Font.SourceSans
_TextLabel.Text = 'Credits X'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 24
_TextLabel2.BackgroundColor3 = Color3.fromRGB(58, 58, 58)
_TextLabel2.BorderSizePixel = 0
_TextLabel2.Position = UDim2.new(0.5, -50, 0.5, -15)
_TextLabel2.Size = UDim2.new(0, 100, 0, 30)
_TextLabel2.Font = Enum.Font.SourceSans
_TextLabel2.Text = 'Speed: ' .. u1
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextSize = 18
_TextButton.BackgroundColor3 = Color3.fromRGB(46, 204, 113)
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(0.1, 0, 0.5, 0)
_TextButton.Size = UDim2.new(0.35, 0, 0.4, 0)
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = '+'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextSize = 24
_TextButton2.BackgroundColor3 = Color3.fromRGB(231, 76, 60)
_TextButton2.BorderSizePixel = 0
_TextButton2.Position = UDim2.new(0.55, 0, 0.5, 0)
_TextButton2.Size = UDim2.new(0.35, 0, 0.4, 0)
_TextButton2.Font = Enum.Font.SourceSans
_TextButton2.Text = '-'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.TextSize = 24

_TextButton.MouseButton1Click:Connect(function()
    u1 = u1 + 1
    _TextLabel2.Text = 'Speed: ' .. u1
end)
_TextButton2.MouseButton1Click:Connect(function()
    u1 = u1 - 1

    if u1 < 0 then
        u1 = 0
    end

    _TextLabel2.Text = 'Speed: ' .. u1
end)
