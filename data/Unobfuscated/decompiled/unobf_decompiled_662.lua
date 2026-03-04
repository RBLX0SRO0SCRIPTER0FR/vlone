
local _StarterGui = game:GetService('StarterGui')
local _Sound = Instance.new('Sound', FlyButton)

_Sound.SoundId = 'rbxassetid://550209561'
_Sound.Volume = 1

if game:GetService('ReplicatedStorage'):FindFirstChild('BZn2q91BzN') then
    _StarterGui:SetCore('SendNotification', {
        Title = 'Note',
        Text = 'The script is already running.',
        Icon = 'rbxassetid://109859515597007',
        Duration = 4,
    })
    _Sound:Play()
else
    local _ScreenGui = Instance.new('ScreenGui')
    local _Frame = Instance.new('Frame')
    local _UICorner = Instance.new('UICorner')
    local _TextBox = Instance.new('TextBox')
    local _UICorner2 = Instance.new('UICorner')
    local _TextButton = Instance.new('TextButton')
    local _UICorner3 = Instance.new('UICorner')
    local _Sound2 = Instance.new('Sound', _TextButton)

    _Sound2.SoundId = 'rbxassetid://9086208751'
    _Sound2.Volume = 1

    function Notify(p11, p12)
        _StarterGui:SetCore('SendNotification', {
            Title = 'FE R15 Animated Mobile Fly',
            Text = p11,
            Icon = 'rbxassetid://117303393612962',
            Duration = p12,
        })
        _Sound2:Play()
    end

    Instance.new('StringValue', game:GetService('ReplicatedStorage')).Name = 'BZn2q91BzN'

    Notify('Scripted by sinister (@0sinister)', 5)

    local _LocalPlayer = game:GetService('Players').LocalPlayer
    local _RunService = game:GetService('RunService')
    local u15 = require(_LocalPlayer.PlayerScripts:WaitForChild('PlayerModule'):WaitForChild('ControlModule'))
    local _CurrentCamera = workspace.CurrentCamera
    local u17 = false
    local u18 = 50

    _ScreenGui.Parent = game:GetService('CoreGui')
    _ScreenGui.ResetOnSpawn = false
    _Frame.Parent = _ScreenGui
    _Frame.Size = UDim2.new(0, 200, 0, 100)
    _Frame.Position = UDim2.new(0.05, 0, 0.1, 0)
    _Frame.BackgroundColor3 = Color3.new(0, 0, 0)
    _Frame.BackgroundTransparency = 0.3

    local _UserInputService = game:GetService('UserInputService')
    local u20 = false
    local u21 = nil
    local u22 = nil

    local function v24(p23)
        if p23.UserInputType == Enum.UserInputType.MouseButton1 or p23.UserInputType == Enum.UserInputType.Touch then
            u20 = true
            u21 = p23.Position
            u22 = _Frame.Position

            p23.Changed:Connect(function()
                if p23.UserInputState == Enum.UserInputState.End then
                    u20 = false
                end
            end)
        end
    end
    local function v27(p25)
        if u20 and (p25.UserInputType == Enum.UserInputType.MouseMovement or p25.UserInputType == Enum.UserInputType.Touch) then
            local v26 = p25.Position - u21

            _Frame.Position = UDim2.new(u22.X.Scale, u22.X.Offset + v26.X, u22.Y.Scale, u22.Y.Offset + v26.Y)
        end
    end

    _Frame.InputBegan:Connect(v24)
    _UserInputService.InputChanged:Connect(v27)

    _UICorner.Parent = _Frame
    _UICorner.CornerRadius = UDim.new(0, 10)
    _TextBox.Parent = _Frame
    _TextBox.Size = UDim2.new(1, -20, 0, 30)
    _TextBox.Position = UDim2.new(0, 10, 0, 10)
    _TextBox.BackgroundColor3 = Color3.new(0, 0, 0)
    _TextBox.TextColor3 = Color3.new(1, 1, 1)
    _TextBox.PlaceholderText = 'Speed'
    _TextBox.Text = ''
    _TextBox.Font = Enum.Font.Gotham
    _TextBox.TextSize = 16
    _UICorner2.Parent = _TextBox
    _UICorner2.CornerRadius = UDim.new(0, 6)
    _TextButton.Parent = _Frame
    _TextButton.Size = UDim2.new(1, -20, 0, 40)
    _TextButton.Position = UDim2.new(0, 10, 0, 50)
    _TextButton.BackgroundColor3 = Color3.new(1, 0, 0)
    _TextButton.TextColor3 = Color3.new(1, 1, 1)
    _TextButton.Text = 'Fly: Off'
    _TextButton.Font = Enum.Font.Gotham
    _TextButton.TextSize = 16
    _UICorner3.Parent = _TextButton
    _UICorner3.CornerRadius = UDim.new(0, 6)

    local _Humanoid = _LocalPlayer.Character:FindFirstChildOfClass('Humanoid')
    local v29 = _Humanoid:FindFirstChild('Animator') or Instance.new('Animator', _Humanoid)
    local _HumanoidRootPart = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
    local _BodyVelocity = Instance.new('BodyVelocity', _HumanoidRootPart)

    _BodyVelocity.Name = 'VelocityHandler'
    _BodyVelocity.MaxForce = Vector3.new(0, 0, 0)
    _BodyVelocity.Velocity = Vector3.new(0, 0, 0)

    local _BodyGyro = Instance.new('BodyGyro', _HumanoidRootPart)

    _BodyGyro.Name = 'GyroHandler'
    _BodyGyro.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
    _BodyGyro.P = 1000
    _BodyGyro.D = 50

    local u33 = {
        idle = {
            id = 'rbxassetid://707742142',
            time = 0,
        },
        forward = {
            id = 'rbxassetid://10147823318',
            time = 4.11,
        },
        backward = {
            id = 'rbxassetid://616010382',
            time = 0,
        },
        left = {
            id = 'rbxassetid://10147823318',
            time = 3.55,
        },
        right = {
            id = 'rbxassetid://10147823318',
            time = 4.81,
        },
    }
    local v34, v35, v36 = pairs(u33)
    local u37 = {}

    while true do
        local v38

        v36, v38 = v34(v35, v36)

        if v36 == nil then
            break
        end

        local _Animation = Instance.new('Animation')

        _Animation.AnimationId = v38.id
        u37[v36] = v29:LoadAnimation(_Animation)
    end

    local u40 = nil

    local function u47(p41)
        if u40 ~= p41 then
            local v42, v43, v44 = pairs(u37)

            while true do
                local v45

                v44, v45 = v42(v43, v44)

                if v44 == nil then
                    break
                end

                v45:Stop()
            end

            local v46 = u37[p41]

            if v46 then
                v46:Play()

                v46.TimePosition = u33[p41].time
                v46.Looped = false

                v46:AdjustSpeed(0)

                u40 = p41
            end
        end
    end
    local function u55()
        if _LocalPlayer.Character and (_Humanoid and _HumanoidRootPart) then
            if u17 then
                _TextButton.Text = 'Fly: On'
                _TextButton.BackgroundColor3 = Color3.new(0, 255, 0)
                _BodyVelocity.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)
                _BodyGyro.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
                _Humanoid.PlatformStand = true

                local v48 = u15:GetMoveVector()
                local v49 = Vector3.new()
                local _LookVector = _CurrentCamera.CFrame.LookVector
                local _ = _CurrentCamera.CFrame.RightVector
                local _ = _CurrentCamera.CFrame.UpVector

                if v48.Z > 0 then
                    u47('forward')

                    _HumanoidRootPart.CFrame = _HumanoidRootPart.CFrame * CFrame.Angles(math.rad(-30), 0, 0)
                end

                _HumanoidRootPart.CFrame = CFrame.new(_HumanoidRootPart.Position, _HumanoidRootPart.Position + Vector3.new(_LookVector.X, 0, _LookVector.Z))

                if v48.Magnitude ~= 0 then
                    if math.abs(v48.X) <= math.abs(v48.Z) then
                        if v48.Z <= 0 then
                            u47('backward')
                        else
                            u47('forward')
                        end
                    elseif v48.X <= 0 then
                        u47('left')
                    else
                        u47('right')
                    end

                    v49 = _CurrentCamera.CFrame.RightVector * (v48.X * u18) - _CurrentCamera.CFrame.LookVector * (v48.Z * u18)
                else
                    u47('idle')
                end

                _BodyVelocity.Velocity = v49
            else
                _TextButton.Text = 'Fly: Off'
                _TextButton.BackgroundColor3 = Color3.new(255, 0, 0)
                _BodyVelocity.MaxForce = Vector3.new(0, 0, 0)
                _BodyGyro.MaxTorque = Vector3.new(0, 0, 0)
                _Humanoid.PlatformStand = false

                local v51, v52, v53 = pairs(u37)

                while true do
                    local v54

                    v53, v54 = v51(v52, v53)

                    if v53 == nil then
                        break
                    end

                    v54:Stop()
                end

                u40 = nil
            end
        end
    end

    _RunService.RenderStepped:Connect(u55)
    _TextButton.MouseButton1Click:Connect(function()
        u17 = not u17
    end)
    _TextBox:GetPropertyChangedSignal('Text'):Connect(function()
        if tonumber(_TextBox.Text) then
            u18 = tonumber(_TextBox.Text)
        end
    end)
    _LocalPlayer.Chatted:Connect(function(p56)
        if p56:sub(1, 5) == '/e stop' then
            _RunService.RenderStepped:Disconnect(u55)
            game:GetService('ReplicatedStorage'):FindFirstChild('BZn2q91BzN'):Destroy()
            _ScreenGui:Destroy()

            _Humanoid.Health = 0
        end
    end)
end
