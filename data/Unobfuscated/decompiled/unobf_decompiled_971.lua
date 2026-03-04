
local _LocalPlayer = game:GetService('Players').LocalPlayer
local v2 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local _Humanoid = v2:WaitForChild('Humanoid')
local _HumanoidRootPart = v2:WaitForChild('HumanoidRootPart')
local _CurrentCamera = workspace.CurrentCamera
local _UserInputService = game:GetService('UserInputService')
local _RunService = game:GetService('RunService')
local _TweenService = game:GetService('TweenService');

(function()
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Parent = _LocalPlayer.PlayerGui

    local _Frame = Instance.new('Frame')

    _Frame.Size = UDim2.new(1, 0, 1, 0)
    _Frame.BackgroundColor3 = Color3.new(0, 0, 0)
    _Frame.BorderSizePixel = 0
    _Frame.Parent = _ScreenGui

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Text = 'ZORARATEACH SYSTEMS'
    _TextLabel.TextSize = 5
    _TextLabel.TextTransparency = 1
    _TextLabel.TextColor3 = Color3.new(1, 0.3, 0)
    _TextLabel.Font = Enum.Font.GothamBlack
    _TextLabel.Position = UDim2.new(0.5, 0, 0.3, 0)
    _TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Parent = _ScreenGui

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Text = 'FLIGHT MODULE LOADED'
    _TextLabel2.TextSize = 18
    _TextLabel2.TextTransparency = 1
    _TextLabel2.TextColor3 = Color3.new(1, 1, 1)
    _TextLabel2.Font = Enum.Font.GothamMedium
    _TextLabel2.Position = UDim2.new(0.5, 0, 0.6, 0)
    _TextLabel2.AnchorPoint = Vector2.new(0.5, 0.5)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Parent = _ScreenGui

    _TweenService:Create(_TextLabel, TweenInfo.new(1.5, Enum.EasingStyle.Quint), {
        TextTransparency = 0,
        TextSize = 48,
        Position = UDim2.new(0.5, 0, 0.4, 0),
    }):Play()
    task.wait(0.3)
    _TweenService:Create(_TextLabel2, TweenInfo.new(1.2, Enum.EasingStyle.Quad), {
        TextTransparency = 0,
        Position = UDim2.new(0.5, 0, 0.55, 0),
    }):Play()
    task.wait(3)
    _TweenService:Create(_TextLabel, TweenInfo.new(1, Enum.EasingStyle.Circular), {
        TextTransparency = 1,
        Position = UDim2.new(-0.5, 0, 0.4, 0),
    }):Play()
    _TweenService:Create(_TextLabel2, TweenInfo.new(1, Enum.EasingStyle.Circular), {
        TextTransparency = 1,
        Position = UDim2.new(1.5, 0, 0.55, 0),
    }):Play()
    task.wait(1)
    _ScreenGui:Destroy()
end)()

local u13 = 100
local u14 = false
local u15 = nil
local u16 = nil

local function v19()
    if u14 then
        local _CFrame = _CurrentCamera.CFrame
        local v18 = Vector3.new(0, 0, 0)

        if _UserInputService:IsKeyDown(Enum.KeyCode.W) then
            v18 = v18 + _CFrame.LookVector
        end
        if _UserInputService:IsKeyDown(Enum.KeyCode.S) then
            v18 = v18 - _CFrame.LookVector
        end
        if _UserInputService:IsKeyDown(Enum.KeyCode.A) then
            v18 = v18 - _CFrame.RightVector
        end
        if _UserInputService:IsKeyDown(Enum.KeyCode.D) then
            v18 = v18 + _CFrame.RightVector
        end
        if _UserInputService:IsKeyDown(Enum.KeyCode.Space) then
            v18 = v18 + Vector3.new(0, 1, 0)
        end
        if _UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
            v18 = v18 - Vector3.new(0, 1, 0)
        end

        u15.Velocity = v18 * u13
        u16.CFrame = CFrame.lookAt(_HumanoidRootPart.Position, _CFrame.Position + _CFrame.LookVector * 100)
    end
end

_UserInputService.InputBegan:Connect(function(p20)
    if p20.KeyCode == Enum.KeyCode.F then
        u14 = not u14

        if u14 then
            u15 = Instance.new('BodyVelocity')
            u15.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)
            u15.Parent = _HumanoidRootPart
            u16 = Instance.new('BodyGyro')
            u16.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
            u16.P = 12000
            u16.D = 1000
            u16.CFrame = _CurrentCamera.CFrame
            u16.Parent = _HumanoidRootPart
            _Humanoid.PlatformStand = true
        else
            if u15 then
                u15:Destroy()
            end
            if u16 then
                u16:Destroy()
            end

            _Humanoid.PlatformStand = false
        end
    end
end)
_RunService.Heartbeat:Connect(v19)
v2.Humanoid.Died:Connect(function()
    u14 = false

    if u15 then
        u15:Destroy()
    end
    if u16 then
        u16:Destroy()
    end
end)
