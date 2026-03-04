
game.StarterGui:SetCore('SendNotification', {
    Title = 'Loading..',
    Text = 'This script made By Touka',
    Duration = 4,
})
wait(1)
game.StarterGui:SetCore('SendNotification', {
    Title = 'Loading..',
    Text = 'Bypassing anti cheat......',
    Duration = 2,
})
wait(2)
task.spawn(function()
    local _Players = game:GetService('Players')
    local _RunService = game:GetService('RunService')
    local _LocalPlayer = _Players.LocalPlayer
    local u4 = nil
    local u5 = false
    local u6 = nil
    local u7 = nil

    local function u11()
        local _Character = _LocalPlayer.Character

        if _Character then
            local _Humanoid = _Character:FindFirstChildOfClass('Humanoid')
            local _HumanoidRootPart = _Character:FindFirstChild('HumanoidRootPart')

            if _Humanoid and _HumanoidRootPart then
                u6 = _RunService.Heartbeat:Connect(function()
                    if not u5 then
                        u4 = _HumanoidRootPart.CFrame
                    end
                end)
                u7 = _HumanoidRootPart:GetPropertyChangedSignal('CFrame'):Connect(function()
                    if not u5 then
                        u5 = true
                        _HumanoidRootPart.CFrame = u4

                        _RunService.Heartbeat:Wait()

                        u5 = false
                    end
                end)

                _Humanoid.Died:Connect(function()
                    if u6 then
                        u6:Disconnect()
                    end
                    if u7 then
                        u7:Disconnect()
                    end
                end)
            end
        else
            return
        end
    end

    _LocalPlayer.CharacterAdded:Connect(function(p12)
        p12:WaitForChild('Humanoid')
        p12:WaitForChild('HumanoidRootPart')
        u11()
    end)
    _LocalPlayer.CharacterRemoving:Connect(function()
        if u6 then
            u6:Disconnect()
        end
        if u7 then
            u7:Disconnect()
        end
    end)

    if _LocalPlayer.Character and (_LocalPlayer.Character:FindFirstChild('Humanoid') and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')) then
        u11()
    end
end)
game.StarterGui:SetCore('SendNotification', {
    Title = 'Message',
    Text = 'Loaded!..',
    Duration = 1,
})

local _Players2 = game:GetService('Players')
local _UserInputService = game:GetService('UserInputService')
local _RunService2 = game:GetService('RunService')
local _LocalPlayer2 = _Players2.LocalPlayer
local u17 = _LocalPlayer2:GetMouse()
local _TouchEnabled = _UserInputService.TouchEnabled

if _TouchEnabled then
    _TouchEnabled = not _UserInputService.KeyboardEnabled
end

local u19 = false
local u20 = {
    F = 0,
    B = 0,
    L = 0,
    R = 0,
    Q = 0,
    E = 0,
}
local u21 = {
    F = 0,
    B = 0,
    L = 0,
    R = 0,
    Q = 0,
    E = 0,
}
local u22 = 0
local u23 = 1
local u24 = false
local u25 = true
local u26 = nil
local u27 = nil

local function u29(p28)
    return p28:FindFirstChild('HumanoidRootPart') or (p28:FindFirstChild('Torso') or p28:FindFirstChild('UpperTorso'))
end
local function u37()
    local u30 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()
    local v31 = u29(u30)
    local _BodyGyro = Instance.new('BodyGyro')
    local _BodyVelocity = Instance.new('BodyVelocity')

    _BodyGyro.P = 90000
    _BodyGyro.Parent = v31
    _BodyVelocity.Parent = v31
    _BodyGyro.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
    _BodyGyro.cframe = v31.CFrame
    _BodyVelocity.velocity = Vector3.new(0, 0, 0)
    _BodyVelocity.maxForce = Vector3.new(9000000000, 9000000000, 9000000000)
    u19 = true
    u26 = u17.KeyDown:Connect(function(p34)
        if p34:lower() ~= 'w' then
            if p34:lower() ~= 's' then
                if p34:lower() ~= 'a' then
                    if p34:lower() ~= 'd' then
                        if u25 and p34:lower() == 'e' then
                            u20.Q = u23 * 2
                        elseif u25 and p34:lower() == 'q' then
                            u20.E = -u23 * 2
                        end
                    else
                        u20.R = u23
                    end
                else
                    u20.L = -u23
                end
            else
                u20.B = -u23
            end
        else
            u20.F = u23
        end

        pcall(function()
            workspace.CurrentCamera.CameraType = Enum.CameraType.Track
        end)
    end)
    u27 = u17.KeyUp:Connect(function(p35)
        if p35:lower() ~= 'w' then
            if p35:lower() ~= 's' then
                if p35:lower() ~= 'a' then
                    if p35:lower() ~= 'd' then
                        if p35:lower() ~= 'e' then
                            if p35:lower() == 'q' then
                                u20.E = 0
                            end
                        else
                            u20.Q = 0
                        end
                    else
                        u20.R = 0
                    end
                else
                    u20.L = 0
                end
            else
                u20.B = 0
            end
        else
            u20.F = 0
        end
    end)

    task.spawn(function()
        while true do
            task.wait()

            local _Humanoid2 = u30:FindFirstChildOfClass('Humanoid')

            if _Humanoid2 then
                _Humanoid2.PlatformStand = true
            end
            if u20.L + u20.R ~= 0 or (u20.F + u20.B ~= 0 or u20.Q + u20.E ~= 0) then
                u22 = 50
            else
                u22 = 0
            end
            if u20.L + u20.R ~= 0 or (u20.F + u20.B ~= 0 or u20.Q + u20.E ~= 0) then
                _BodyVelocity.velocity = (workspace.CurrentCamera.CFrame.LookVector * (u20.F + u20.B) + (workspace.CurrentCamera.CFrame * CFrame.new(u20.L + u20.R, (u20.F + u20.B + u20.Q + u20.E) * 0.2, 0).p - workspace.CurrentCamera.CFrame.p)) * u22
                u21 = {
                    F = u20.F,
                    B = u20.B,
                    L = u20.L,
                    R = u20.R,
                }
            elseif u22 == 0 then
                _BodyVelocity.velocity = Vector3.new(0, 0, 0)
            else
                _BodyVelocity.velocity = (workspace.CurrentCamera.CFrame.LookVector * (u21.F + u21.B) + (workspace.CurrentCamera.CFrame * CFrame.new(u21.L + u21.R, (u21.F + u21.B + u20.Q + u20.E) * 0.2, 0).p - workspace.CurrentCamera.CFrame.p)) * u22
            end

            _BodyGyro.cframe = workspace.CurrentCamera.CFrame

            if not u19 then
                u20 = {
                    F = 0,
                    B = 0,
                    L = 0,
                    R = 0,
                    Q = 0,
                    E = 0,
                }
                u21 = {
                    F = 0,
                    B = 0,
                    L = 0,
                    R = 0,
                    Q = 0,
                    E = 0,
                }
                u22 = 0

                _BodyGyro:Destroy()
                _BodyVelocity:Destroy()

                if humanoid then
                    humanoid.PlatformStand = false
                end

                pcall(function()
                    workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
                end)

                return
            end
        end
    end)
end

local u38 = 'FlyVelocity'
local u39 = 'FlyGyro'
local u40 = nil
local u41 = nil

local function u45(p42)
    pcall(function()
        u19 = false

        local v43 = u29(p42.Character)

        if v43:FindFirstChild(u38) then
            v43[u38]:Destroy()
        end
        if v43:FindFirstChild(u39) then
            v43[u39]:Destroy()
        end

        local _Humanoid3 = p42.Character:FindFirstChildWhichIsA('Humanoid')

        if _Humanoid3 then
            _Humanoid3.PlatformStand = false
        end
        if u40 then
            u40:Disconnect()
        end
        if u41 then
            u41:Disconnect()
        end
    end)
end
local function u62(p46)
    u45(p46)

    u19 = true

    local u47 = u29(p46.Character)
    local _CurrentCamera = workspace.CurrentCamera
    local u49 = Vector3.new()
    local u50 = Vector3.new(0, 0, 0)
    local u51 = Vector3.new(9000000000, 9000000000, 9000000000)
    local u52 = require(p46.PlayerScripts:WaitForChild('PlayerModule'):WaitForChild('ControlModule'))
    local _BodyVelocity2 = Instance.new('BodyVelocity')

    _BodyVelocity2.Name = u38
    _BodyVelocity2.Parent = u47
    _BodyVelocity2.MaxForce = u50
    _BodyVelocity2.Velocity = u50

    local _BodyGyro2 = Instance.new('BodyGyro')

    _BodyGyro2.Name = u39
    _BodyGyro2.Parent = u47
    _BodyGyro2.MaxTorque = u51
    _BodyGyro2.P = 1000
    _BodyGyro2.D = 50
    u40 = p46.CharacterAdded:Connect(function()
        local v55 = u29(p46.Character)
        local _BodyVelocity3 = Instance.new('BodyVelocity')

        _BodyVelocity3.Name = u38
        _BodyVelocity3.Parent = v55
        _BodyVelocity3.MaxForce = u50
        _BodyVelocity3.Velocity = u50

        local _BodyGyro3 = Instance.new('BodyGyro')

        _BodyGyro3.Name = u39
        _BodyGyro3.Parent = v55
        _BodyGyro3.MaxTorque = u51
        _BodyGyro3.P = 1000
        _BodyGyro3.D = 50
    end)
    u41 = _RunService2.RenderStepped:Connect(function()
        u47 = u29(p46.Character)
        _CurrentCamera = workspace.CurrentCamera

        local _Humanoid4 = p46.Character:FindFirstChildWhichIsA('Humanoid')

        if _Humanoid4 and u47 and (u47:FindFirstChild(u38) and u47:FindFirstChild(u39)) then
            local v59 = u47[u38]
            local v60 = u47[u39]

            v59.MaxForce = u51
            v60.MaxTorque = u51

            if not u24 then
                _Humanoid4.PlatformStand = true
            end

            v60.CFrame = _CurrentCamera.CFrame
            v59.Velocity = u49

            local v61 = u52:GetMoveVector()

            if v61.X ~= 0 then
                v59.Velocity = v59.Velocity + _CurrentCamera.CFrame.RightVector * (v61.X * u23 * 50)
            end
            if v61.Z ~= 0 then
                v59.Velocity = v59.Velocity - _CurrentCamera.CFrame.LookVector * (v61.Z * u23 * 50)
            end
        end
    end)
end
local function u65()
    u19 = false

    if u26 then
        u26:Disconnect()

        u26 = nil
    end
    if u27 then
        u27:Disconnect()

        u27 = nil
    end

    local _Character2 = _LocalPlayer2.Character
    local v64 = _Character2 and _Character2:FindFirstChildOfClass('Humanoid')

    if v64 then
        v64.PlatformStand = false
    end

    pcall(function()
        workspace.CurrentCamera.CameraType = Enum.CameraType.Custom
    end)
end

local _ScreenGui = Instance.new('ScreenGui', _LocalPlayer2.PlayerGui)

_ScreenGui.Name = 'FlyGui'
_ScreenGui.ResetOnSpawn = false

local _TextButton = Instance.new('TextButton', _ScreenGui)

_TextButton.Size = UDim2.new(0, 150, 0, 50)
_TextButton.Position = UDim2.new(0.5, -75, 0.5, -25)
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 160, 230)
_TextButton.TextColor3 = Color3.new(1, 1, 1)
_TextButton.Font = Enum.Font.SourceSansBold
_TextButton.TextSize = 20
_TextButton.Text = 'FLY : OFF'
_TextButton.Name = 'FlyToggleButton'
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 12)

local _UIStroke = Instance.new('UIStroke', _TextButton)

_UIStroke.Thickness = 2
_UIStroke.Color = Color3.new(0, 0, 0)

local u69 = false
local u70 = nil
local u71 = nil
local u72 = nil

_TextButton.InputBegan:Connect(function(p73)
    if p73.UserInputType == Enum.UserInputType.MouseButton1 or p73.UserInputType == Enum.UserInputType.Touch then
        u69 = true
        u71 = p73.Position
        u72 = _TextButton.Position

        p73.Changed:Connect(function()
            if p73.UserInputState == Enum.UserInputState.End then
                u69 = false
            end
        end)
    end
end)
_TextButton.InputChanged:Connect(function(p74)
    if p74.UserInputType == Enum.UserInputType.MouseMovement or p74.UserInputType == Enum.UserInputType.Touch then
        u70 = p74
    end
end)
_UserInputService.InputChanged:Connect(function(p75)
    if p75 == u70 and u69 then
        local v76 = p75.Position - u71

        _TextButton.Position = UDim2.new(u72.X.Scale, u72.X.Offset + v76.X, u72.Y.Scale, u72.Y.Offset + v76.Y)
    end
end)
_TextButton.MouseButton1Click:Connect(function()
    if u19 then
        if _TouchEnabled then
            u45(_LocalPlayer2)
        else
            u65()
        end

        u19 = false
        _TextButton.Text = 'FLY : OFF'
    else
        if _TouchEnabled then
            u62(_LocalPlayer2)
        else
            u37()
        end

        u19 = true
        _TextButton.Text = 'FLY : ON'
    end
end)
