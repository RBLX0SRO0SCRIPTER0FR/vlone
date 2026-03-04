
local _ScreenGui = Instance.new('ScreenGui')
local _TextButton = Instance.new('TextButton')
local _UICorner = Instance.new('UICorner')

_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_TextButton.Parent = _ScreenGui
_TextButton.BackgroundColor3 = Color3.fromRGB(51, 153, 255)
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(0.6826, 0, 0.1626, 0)
_TextButton.Size = UDim2.new(0.0666, 0, 0.1169, 0)
_TextButton.Font = Enum.Font.SourceSans
_TextButton.Text = 'Oreo Tech'
_TextButton.TextColor3 = Color3.fromRGB(250, 250, 250)
_TextButton.TextSize = 30
_TextButton.TextWrapped = true
_TextButton.Draggable = true
_UICorner.Parent = _TextButton

local _LocalPlayer = game:GetService('Players').LocalPlayer
local _CurrentCamera = workspace.CurrentCamera
local u6 = {
    'rbxassetid://10503381238',
    'rbxassetid://13379003796',
}
local u7 = false
local u8 = true
local u9 = 5
local u10 = nil
local _HumanoidRootPart = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')

local function u16()
    local v12 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
    local _HumanoidRootPart2 = v12:WaitForChild('HumanoidRootPart')

    v12:WaitForChild('Humanoid').AutoRotate = false

    local v14 = _HumanoidRootPart2.CFrame * CFrame.Angles(0, math.rad(180), 0)

    _HumanoidRootPart2.CFrame = v14

    local _Magnitude = (_CurrentCamera.CFrame.Position - v14.Position).Magnitude

    _CurrentCamera.CFrame = CFrame.new(v14.Position - v14.LookVector * _Magnitude + Vector3.new(0, 2), v14.Position)
end
local function u17()
    (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').AssemblyLinearVelocity = Vector3.new(0, 57, 0)
end
local function u18()
    u7 = false
    _TextButton.Text = 'OFF'

    if u10 then
        u10:Disconnect()

        u10 = nil
    end
end
local function v27()
    if u7 then
        u18()
    else
        u7 = true
        _TextButton.Text = 'ON'
        u10 = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('Humanoid').AnimationPlayed:Connect(function(p19)
            if not u8 then
                return
            end

            local v20, v21, v22 = ipairs(u6)

            while true do
                local v23

                v22, v23 = v20(v21, v22)

                if v22 == nil then
                    break
                end
                if p19.Animation.AnimationId == v23 then
                    u8 = false

                    task.spawn(function()
                        task.wait(0.421)
                        u17()
                        task.wait(0.13)

                        local v24 = {
                            {
                                Dash = Enum.KeyCode.W,
                                Key = Enum.KeyCode.Q,
                                Goal = 'KeyPress',
                            },
                        }
                        local _Communicate = _LocalPlayer.Character:FindFirstChild('Communicate')

                        if _Communicate then
                            _Communicate:FireServer(unpack(v24))
                        end

                        u16()
                        task.wait(0.16)
                        u16()

                        local _Unit = _HumanoidRootPart.CFrame.LookVector.Unit

                        _HumanoidRootPart.CFrame = _HumanoidRootPart.CFrame + _Unit * 3.5
                    end)
                    task.delay(u9, function()
                        u8 = true
                    end)

                    break
                end
            end
        end)
    end
end

_TextButton.MouseButton1Click:Connect(v27)
_LocalPlayer.CharacterAdded:Connect(function()
    u18()
end)
