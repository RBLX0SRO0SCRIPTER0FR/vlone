
local _ScreenGui = Instance.new('ScreenGui')
local _TextLabel = Instance.new('TextLabel')

_ScreenGui.Name = 'PizzaTower'
_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.ResetOnSpawn = false
_TextLabel.Parent = _ScreenGui
_TextLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.BorderColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.BorderSizePixel = 4
_TextLabel.Position = UDim2.new(0.0282074604, 0, 0.0588235296, 0)
_TextLabel.Size = UDim2.new(0.338489532, 0, 0.0713012516, 0)
_TextLabel.Font = Enum.Font.Arcade
_TextLabel.Text = 'Status: Searching for boss...'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextScaled = true
_TextLabel.TextSize = 14
_TextLabel.TextWrapped = true
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left
dodges = game.Workspace

if not wait(1) then
    return
end

local v3, v4, v5 = pairs(game.Workspace.TempFightStuff:GetChildren())

if v6.Humanoid.Health == 0 then
end

_TextLabel.Text = 'Status: Found boss!'

wait(2)

_TextLabel.Text = 'Status: Searching for boss...'

local v6

v5, v6 = v3(v4, v5)

if v5 == nil then
end
if v6:FindFirstChild('Humanoid') then
else
end

wait(1)

_TextLabel.Text = 'Dodges:' .. dodges.Value

repeat
    _TextLabel.Text = 'Dodges:' .. dodges.Value

    wait(0.01)
until dodges.Value == 1 or game.Players.LocalPlayer.Character.Humanoid.Health == 0

_TextLabel.Text = 'Status: Boss/Player has died!'

wait(2)

_TextLabel.Text = 'Status: Searching for boss...'
dodges = v6:FindFirstChild('Dodges')

if dodges == nil then
    _TextLabel.Text = 'Stauts: Waiting for cutscene to end..'
end

wait()

if dodges == nil then
else
end
