
game:GetService('StarterGui'):SetCore('SendNotification', {
    Title = 'Velo.CC',
    Text = 'Executed Succesfully',
    Duration = 5,
})
pcall(function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Unknownproootest/Permanent-Shift-Lock-Alt/alt/PermShiftlockAlt'))()
end)
pcall(function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/NexarionN/NexarionN/refs/heads/main/README.md'))()
end)
pcall(function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/AvianProjects/Dahood/main/AntilockerV2', true))()
end)

local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _StarterGui = game:GetService('StarterGui')
local _LocalPlayer = _Players.LocalPlayer
local u5 = false
local u6 = 0.1356875
local u7 = nil
local _ScreenGui = Instance.new('ScreenGui')
local _ImageButton = Instance.new('ImageButton')

_ScreenGui.Parent = game.CoreGui
_ImageButton.Name = 'CamLockButton'
_ImageButton.Parent = _ScreenGui
_ImageButton.BackgroundTransparency = 1
_ImageButton.Size = UDim2.new(0, 100, 0, 100)
_ImageButton.Position = UDim2.new(0.1, 0, 0.1, 0)
_ImageButton.Image = 'rbxassetid://140136554647024'
_ImageButton.ImageColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton.Active = true
_ImageButton.Draggable = true

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Parent = _ScreenGui
_TextLabel.Text = 'Velo.CC On Top!'
_TextLabel.TextSize = 50
_TextLabel.Font = Enum.Font.Arcade
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Size = UDim2.new(0, 300, 0, 75)
_TextLabel.Position = UDim2.new(0.5, -150, 0.5, -37)
_TextLabel.Visible = false

(function()
    _TextLabel.Visible = true
    _TextLabel.Position = UDim2.new(0.5, -150, 0.5, -37)
    _TextLabel.TextTransparency = 1

    local _TweenService = game:GetService('TweenService')
    local v12 = TweenInfo.new(5, Enum.EasingStyle.Bounce, Enum.EasingDirection.Out)
    local v13 = _TweenService:Create(_TextLabel, v12, {
        TextTransparency = 0,
        Position = UDim2.new(0.5, -150, 0.55, -37),
    })

    v13:Play()
    v13.Completed:Wait()
    _TweenService:Create(_TextLabel, TweenInfo.new(5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true), {
        TextColor3 = Color3.fromRGB(255, 255, 255),
    }):Play()

    local v14 = _TweenService:Create(_TextLabel, v12, {
        TextTransparency = 1,
        Position = UDim2.new(0.5, -150, 0.4, -37),
    })

    v14:Play()
    v14.Completed:Wait()

    _TextLabel.Visible = false
end)()

local _Square = Drawing.new('Square')

_Square.Color = Color3.fromRGB(255, 255, 255)
_Square.Thickness = 2
_Square.Filled = false
_Square.Visible = false

local _Circle = Drawing.new('Circle')

_Circle.Color = Color3.fromRGB(50, 50, 50)
_Circle.Transparency = 0.5
_Circle.Radius = 55
_Circle.Filled = true
_Circle.Visible = false

function FindNearestEnemy()
    local _huge = math.huge
    local _CurrentCamera = workspace.CurrentCamera
    local v19 = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
    local v20 = _Players
    local v21, v22, v23 = ipairs(v20:GetPlayers())
    local v24 = nil

    while true do
        local v25

        v23, v25 = v21(v22, v23)

        if v23 == nil then
            break
        end
        if v25 ~= _LocalPlayer and v25.Character and (v25.Character:FindFirstChild('HumanoidRootPart') and v25.Character:FindFirstChildOfClass('Humanoid').Health > 0) then
            local v26, v27 = _CurrentCamera:WorldToViewportPoint(v25.Character.HumanoidRootPart.Position)

            if v27 then
                local _Magnitude = (v19 - Vector2.new(v26.X, v26.Y)).Magnitude

                if _Magnitude < _huge then
                    v24 = v25
                    _huge = _Magnitude
                end
            end
        end
    end

    return v24
end
function UpdateESP()
    if u5 and (u7 and u7.Character) and u7.Character:FindFirstChild('HumanoidRootPart') then
        local _CurrentCamera2 = workspace.CurrentCamera
        local _HumanoidRootPart = u7.Character.HumanoidRootPart
        local _Head = u7.Character:FindFirstChild('Head')
        local _LowerTorso = u7.Character:FindFirstChild('LowerTorso')
        local _Humanoid = u7.Character:FindFirstChildOfClass('Humanoid')

        if _Head and (_LowerTorso and _Humanoid) then
            local v34, v35 = _CurrentCamera2:WorldToViewportPoint(_Head.Position + Vector3.new(0, 0.5, 0))
            local v36, v37 = _CurrentCamera2:WorldToViewportPoint(_LowerTorso.Position - Vector3.new(0, _Humanoid.HipHeight, 0))
            local v38, v39 = _CurrentCamera2:WorldToViewportPoint(_HumanoidRootPart.Position)

            if v35 and v37 then
                local v40 = (v36.Y - v34.Y) * 1.05
                local v41 = v40 / 2.2

                _Square.Position = Vector2.new(v34.X - v41 / 2, v34.Y)
                _Square.Size = Vector2.new(v41, v40)
                _Square.Visible = true

                if v39 then
                    _Circle.Position = Vector2.new(v38.X, v38.Y)
                    _Circle.Visible = true
                else
                    _Circle.Visible = false
                end
            else
                _Square.Visible = false
                _Circle.Visible = false
            end
        else
            _Square.Visible = false
            _Circle.Visible = false
        end
    else
        _Square.Visible = false
        _Circle.Visible = false
    end
end

_RunService.RenderStepped:Connect(function()
    if u5 and (u7 and u7.Character) and u7.Character:FindFirstChild('HumanoidRootPart') then
        local _CurrentCamera3 = workspace.CurrentCamera
        local _HumanoidRootPart2 = u7.Character.HumanoidRootPart

        _CurrentCamera3.CFrame = CFrame.new(_CurrentCamera3.CFrame.Position, _HumanoidRootPart2.Position + _HumanoidRootPart2.Velocity * u6)
    else
        u7 = nil
        u5 = false
    end

    UpdateESP()
end)
_ImageButton.MouseButton1Click:Connect(function()
    u5 = not u5

    if u5 then
        u7 = FindNearestEnemy()

        if u7 and u7.Character then
            _StarterGui:SetCore('SendNotification', {
                Title = 'Locked onto Enemy',
                Text = 'Player: ' .. u7.DisplayName,
                Duration = 2,
            })

            _ImageButton.ImageColor3 = Color3.fromRGB(150, 150, 150)
            _Circle.Visible = true
        else
            u5 = false
            u7 = nil

            _StarterGui:SetCore('SendNotification', {
                Title = 'No Enemy Found',
                Text = 'No valid target available.',
                Duration = 2,
            })
        end
    else
        _StarterGui:SetCore('SendNotification', {
            Title = 'Spared',
            Text = 'Untargeted',
            Duration = 2,
        })

        u7 = nil
        _Square.Visible = false
        _Circle.Visible = false
        _ImageButton.ImageColor3 = Color3.fromRGB(255, 255, 255)
    end
end)

local _Players2 = game:GetService('Players')

game:GetService('RunService')
game:GetService('StarterGui')

local _ = _Players2.LocalPlayer
local _Players3 = game:GetService('Players')
local _RunService2 = game:GetService('RunService')
local _StarterGui2 = game:GetService('StarterGui')
local _LocalPlayer2 = _Players3.LocalPlayer
local u49 = false
local u50 = nil
local _ScreenGui2 = Instance.new('ScreenGui')
local _TextButton = Instance.new('TextButton')

_ScreenGui2.Parent = game.CoreGui
_TextButton.Parent = _ScreenGui2
_TextButton.Size = UDim2.new(0, 150, 0, 50)
_TextButton.Position = UDim2.new(0.5, -75, 0.1, 0)
_TextButton.Text = 'Resolver OFF'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextSize = 18
_TextButton.Font = Enum.Font.Code
_TextButton.BackgroundColor3 = Color3.fromRGB(128, 128, 128)
_TextButton.BorderSizePixel = 0

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 16)
_UICorner.Parent = _TextButton

local u54 = nil
local u55 = nil
local u56 = nil

_TextButton.InputBegan:Connect(function(p57)
    if p57.UserInputType == Enum.UserInputType.MouseButton1 or p57.UserInputType == Enum.UserInputType.Touch then
        u54 = true
        u55 = _TextButton.Position
        u56 = p57.Position

        p57.Changed:Connect(function()
            if p57.UserInputState == Enum.UserInputState.End then
                u54 = false
            end
        end)
    end
end)
_TextButton.InputChanged:Connect(function(p58)
    if u54 and (p58.UserInputType == Enum.UserInputType.MouseMovement or p58.UserInputType == Enum.UserInputType.Touch) then
        local v59 = p58.Position - u56

        _TextButton.Position = UDim2.new(u55.X.Scale, u55.X.Offset + v59.X, u55.Y.Scale, u55.Y.Offset + v59.Y)
    end
end)

local function u73()
    local v60 = _Players3
    local v61, v62, v63 = pairs(v60:GetPlayers())

    while true do
        local v64

        v63, v64 = v61(v62, v63)

        if v63 == nil then
            break
        end
        if v64 ~= _LocalPlayer2 and v64.Character then
            local _Character = v64.Character
            local _Humanoid2 = _Character:FindFirstChildOfClass('Humanoid')

            if _Humanoid2 and _Humanoid2.MoveDirection.Magnitude > 0 then
                local v67 = _Humanoid2.MoveDirection * 16
                local v68, v69, v70 = ipairs({
                    'HumanoidRootPart',
                    'UpperTorso',
                    'LowerTorso',
                    'LeftUpperLeg',
                    'LeftLowerLeg',
                    'RightUpperLeg',
                    'RightLowerLeg',
                    'Head',
                    'LeftHand',
                    'RightHand',
                })

                while true do
                    local v71

                    v70, v71 = v68(v69, v70)

                    if v70 == nil then
                        break
                    end

                    local v72 = _Character:FindFirstChild(v71)

                    if v72 then
                        v72.Velocity = v67
                        v72.AssemblyLinearVelocity = v67
                    end
                end
            end
        end
    end
end
local function v74()
    u49 = not u49

    if u49 then
        _TextButton.Text = 'Resolver ON'
        _TextButton.BackgroundColor3 = Color3.fromRGB(128, 0, 0)
        u50 = _RunService2.Heartbeat:Connect(u73)

        _StarterGui2:SetCore('SendNotification', {
            Title = 'Resolver Activated',
            Text = 'Resolving Anti-Lock...',
            Duration = 2,
        })
    else
        _TextButton.Text = 'Resolver OFF'
        _TextButton.BackgroundColor3 = Color3.fromRGB(128, 128, 128)

        if u50 then
            u50:Disconnect()

            u50 = nil
        end

        _StarterGui2:SetCore('SendNotification', {
            Title = 'Resolver Disabled',
            Text = 'Stopped resolving.',
            Duration = 2,
        })
    end
end

_TextButton.MouseButton1Click:Connect(v74)

while true do
    local _Animate = game.Players.LocalPlayer.Character.Animate

    _Animate.walk.WalkAnim.AnimationId = 'http://www.roblox.com/asset/?id=616168032'
    _Animate.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=616163682'
    _Animate.jump.JumpAnim.AnimationId = 'http://www.roblox.com/asset/?id=656117878'
    _Animate.fall.FallAnim.AnimationId = 'http://www.roblox.com/asset/?id=656115606'
    game.Players.LocalPlayer.Character.Humanoid.Jump = false

    wait(1)
end
