
local _Players = game:GetService('Players')
local _TweenService = game:GetService('TweenService')
local _LocalPlayer = _Players.LocalPlayer
local _ScreenGui = Instance.new('ScreenGui')
local _TextButton = Instance.new('TextButton')
local _UICorner = Instance.new('UICorner')

_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_TextButton.Parent = _ScreenGui
_TextButton.BackgroundColor3 = Color3.fromRGB(160, 160, 160)
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(0.6826, 0, 0.1626, 0)
_TextButton.Size = UDim2.new(0.0666, 0, 0.1169, 0)
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = 'OFF'
_TextButton.TextColor3 = Color3.fromRGB(245, 245, 245)
_TextButton.TextScaled = true
_TextButton.TextWrapped = true
_TextButton.Draggable = true
_UICorner.Parent = _TextButton

local u7 = false
local u8 = nil
local u9 = 'rbxassetid://12309835105'

local function u12()
    local _HumanoidRootPart = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
    local v11 = _HumanoidRootPart.CFrame * CFrame.new(0, 2, -10)

    _TweenService:Create(_HumanoidRootPart, TweenInfo.new(0.1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out), {CFrame = v11}):Play()
end

_TextButton.MouseButton1Click:Connect(function()
    u7 = not u7
    _TextButton.Text = u7 and 'ON' or 'OFF'

    if u7 then
        u8 = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p13)
            if p13.Animation and p13.Animation.AnimationId == u9 then
                task.wait(1.1)
                u12()
            end
        end)
    elseif u8 then
        u8:Disconnect()

        u8 = nil
    end
end)
_LocalPlayer.CharacterAdded:Connect(function()
    u7 = false
    _TextButton.Text = 'OFF'

    if u8 then
        u8:Disconnect()

        u8 = nil
    end
end)
