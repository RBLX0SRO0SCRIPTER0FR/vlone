
local _LocalPlayer = game.Players.LocalPlayer
local _RunService = game:GetService('RunService')
local _ScreenGui = Instance.new('ScreenGui')
local _TextButton = Instance.new('TextButton')
local _UICorner = Instance.new('UICorner')

_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_TextButton.Parent = _ScreenGui
_TextButton.BackgroundColor3 = Color3.fromRGB(1, 1, 1)
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(0.6826, 0, 0.1626, 0)
_TextButton.Size = UDim2.new(0.0666, 0, 0.1169, 0)
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = 'Instant Twisted'
_TextButton.TextColor3 = Color3.fromRGB(245, 245, 245)
_TextButton.TextScaled = true
_TextButton.TextWrapped = true
_TextButton.Draggable = true
_UICorner.Parent = _TextButton

local u6 = {
    'rbxassetid://13294471966',
    'rbxassetid://134775406437626',
}
local u7 = false
local u8 = nil
local u9 = false
local u10 = nil

local function u19()
    local v11 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
    local _HumanoidRootPart = v11:WaitForChild('HumanoidRootPart')
    local _Humanoid = v11:WaitForChild('Humanoid')

    u9 = true
    u10 = _RunService.RenderStepped:Connect(function()
        if u9 and _Humanoid.AutoRotate then
            _Humanoid.AutoRotate = false
        end
    end)

    local _CFrame = _HumanoidRootPart.CFrame
    local v15 = _CFrame * CFrame.Angles(0, math.rad(-135), 0)
    local v16 = _CFrame * CFrame.Angles(0, math.rad(0), 0)

    task.wait(0.39)

    local v17 = {
        {
            Dash = Enum.KeyCode.W,
            Key = Enum.KeyCode.Q,
            Goal = 'KeyPress',
        },
    }
    local _Communicate = v11:FindFirstChild('Communicate')

    if _Communicate then
        _Communicate:FireServer(unpack(v17))
    end

    _HumanoidRootPart.CFrame = v15

    task.wait(0.125)

    _HumanoidRootPart.CFrame = v16

    task.wait(0.8)

    u9 = false

    if u10 then
        u10:Disconnect()

        u10 = nil
    end
end
local function v25()
    u7 = not u7
    _TextButton.Text = u7 and 'ON' or 'OFF'

    if u7 then
        u8 = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p20)
            local v21, v22, v23 = ipairs(u6)

            while true do
                local v24

                v23, v24 = v21(v22, v23)

                if v23 == nil then
                    break
                end
                if p20.Animation.AnimationId == v24 then
                    task.spawn(u19)

                    break
                end
            end
        end)
    elseif u8 then
        u8:Disconnect()

        u8 = nil
    end
end

_TextButton.MouseButton1Click:Connect(v25)
_LocalPlayer.CharacterAdded:Connect(function()
    u7 = false
    _TextButton.Text = 'OFF'

    if u8 then
        u8:Disconnect()

        u8 = nil
    end
    if u10 then
        u10:Disconnect()

        u10 = nil
    end
end)
