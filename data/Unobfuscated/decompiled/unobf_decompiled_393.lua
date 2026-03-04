
local _RunPlayerScripts = game:GetService('Players').LocalPlayer:WaitForChild('PlayerScripts'):FindFirstChild('RunPlayerScripts')

if _RunPlayerScripts then
    _RunPlayerScripts:Destroy()
end

game:GetService('RunService')
print('SCRIPT LOADED\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')

local _Players = game:GetService('Players')
local _UserInputService = game:GetService('UserInputService')
local _VirtualInputManager = game:GetService('VirtualInputManager')
local _RunService = game:GetService('RunService')
local _HttpService = game:GetService('HttpService')
local _TweenService = game:GetService('TweenService')
local _LocalPlayer = _Players.LocalPlayer
local u9 = Vector3.new(8, 517, 334)
local u10 = Vector3.new(11, 517, 446)
local u11 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local _HumanoidRootPart = u11:WaitForChild('HumanoidRootPart')
local _Humanoid = u11:WaitForChild('Humanoid')
local u14 = {
    autofarm = Enum.KeyCode.Z,
    invisibility = Enum.KeyCode.T,
    flight = Enum.KeyCode.X,
}

local function u16(p15)
    pcall(function()
        _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.E, false, game)
        wait(p15)
        _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.E, false, game)
    end)
end
local function u17()
    pcall(function()
        _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
        wait(0.01)
        _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
    end)
end

local u18 = nil
local u19 = nil
local u20 = nil
local u21 = 50
local u22 = nil
local u23 = nil

local function u25()
    local v24 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()

    return v24, v24:WaitForChild('HumanoidRootPart')
end

local u26 = nil
local u27 = false
local u28 = false
local u29 = false
local u30 = nil
local u31 = nil
local u32 = false
local u33 = false

repeat
    task.wait()
until game:IsLoaded()

local u34 = cloneref or function(...)
    return ...
end
local v36 = {
    __index = function(_, p35)
        return u34(game:GetService(p35))
    end,
}

setmetatable({}, v36)

local u37 = CFrame

_LocalPlayer.CharacterAdded:Connect(function(p38)
    u11 = p38
    _HumanoidRootPart = u11:WaitForChild('HumanoidRootPart')
    _Humanoid = u11:WaitForChild('Humanoid')
end)

if not u11:FindFirstChild('Torso') then
    return game.StarterGui:SetCore('SendNotification', {
        Title = 'FAILED',
        Text = 'Must be R6 for invisibility to work',
        Duration = 5,
    })
end

local function u40()
    local v39 = _Humanoid and _Humanoid.Parent

    if v39 then
        v39 = _Humanoid.FloorMaterial ~= Enum.Material.Air
    end

    return v39
end
local function u41()
    u27 = not u27
    workspace.CurrentCamera.CameraSubject = workspace.CurrentCamera.CameraSubject == _Humanoid and _HumanoidRootPart or _Humanoid
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'WarningGUI'
_ScreenGui.Parent = game:GetService('CoreGui')

local _TextLabel = Instance.new('TextLabel', _ScreenGui)

_TextLabel.Text = '\u{fffd}\u{fffd}\u{fe0f}You are visible\u{26a0}\u{fe0f}'
_TextLabel.Visible = false
_TextLabel.Position = UDim2.new(0.5, 0, 0.75, 0)
_TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
_TextLabel.Size = UDim2.new(0, 200, 0, 50)
_TextLabel.BackgroundTransparency = 1
_TextLabel.TextSize = 24
_TextLabel.TextColor3 = Color3.fromRGB(255, 100, 100)
_TextLabel.Font = Enum.Font.GothamBold

_RunService.Heartbeat:Connect(function(_)
    if u27 or not u11 then
        if u27 then
            _TextLabel.Visible = not u40()

            local _, v44 = workspace.CurrentCamera.CFrame:ToOrientation()

            _HumanoidRootPart.CFrame = u37.new(_HumanoidRootPart.CFrame.Position) * u37.fromOrientation(0, v44, 0)

            local _ = _HumanoidRootPart.CFrame
            local _ = _Humanoid.CameraOffset

            _HumanoidRootPart.CFrame = _HumanoidRootPart.CFrame * u37.Angles(math.rad(90), 0, 0)
            _Humanoid.CameraOffset = Vector3.new(0, 1.44, 0)

            local _Animation = Instance.new('Animation')

            _Animation.AnimationId = 'rbxassetid://215384594'

            local v46 = _Humanoid:LoadAnimation(_Animation)

            v46.Priority = Enum.AnimationPriority.Action4

            v46:Play()
            v46:AdjustSpeed(0)

            v46.TimePosition = 0.3

            _RunService.RenderStepped:Wait()
            v46:Stop()

            local _LookVector = workspace.CurrentCamera.CFrame.LookVector
            local _Unit = Vector3.new(_LookVector.X, 0, _LookVector.Z).Unit

            _HumanoidRootPart.CFrame = CFrame.new(_HumanoidRootPart.Position, _HumanoidRootPart.Position + _Unit)

            local v49 = u11
            local v50, v51, v52 = pairs(v49:GetDescendants())

            while true do
                local v53

                v52, v53 = v50(v51, v52)

                if v52 == nil then
                    break
                end
                if v53:IsA('BasePart') and v53.Transparency ~= 1 then
                    v53.Transparency = 0.5
                end
            end
        else
            _TextLabel.Visible = false
        end
    else
        local v54 = u11
        local v55, v56, v57 = pairs(v54:GetDescendants())

        while true do
            local v58

            v57, v58 = v55(v56, v57)

            if v57 == nil then
                break
            end
            if v58:IsA('BasePart') and v58.Transparency == 0.5 then
                v58.Transparency = 0
            end
        end

        _TextLabel.Visible = false

        return
    end
end)

local u59 = {
    w = false,
    a = false,
    s = false,
    d = false,
    space = false,
    shift = false,
}

_UserInputService.InputBegan:Connect(function(p60, p61)
    if not p61 then
        local _KeyCode = p60.KeyCode

        if _KeyCode ~= Enum.KeyCode.W then
            if _KeyCode ~= Enum.KeyCode.A then
                if _KeyCode ~= Enum.KeyCode.S then
                    if _KeyCode ~= Enum.KeyCode.D then
                        if _KeyCode ~= Enum.KeyCode.Space then
                            if _KeyCode == Enum.KeyCode.LeftShift then
                                u59.shift = true
                            end
                        else
                            u59.space = true
                        end
                    else
                        u59.d = true
                    end
                else
                    u59.s = true
                end
            else
                u59.a = true
            end
        else
            u59.w = true
        end
    end
end)
_UserInputService.InputEnded:Connect(function(p63, p64)
    if not p64 then
        local _KeyCode2 = p63.KeyCode

        if _KeyCode2 ~= Enum.KeyCode.W then
            if _KeyCode2 ~= Enum.KeyCode.A then
                if _KeyCode2 ~= Enum.KeyCode.S then
                    if _KeyCode2 ~= Enum.KeyCode.D then
                        if _KeyCode2 ~= Enum.KeyCode.Space then
                            if _KeyCode2 == Enum.KeyCode.LeftShift then
                                u59.shift = false
                            end
                        else
                            u59.space = false
                        end
                    else
                        u59.d = false
                    end
                else
                    u59.s = false
                end
            else
                u59.a = false
            end
        else
            u59.w = false
        end
    end
end)

local function u75()
    if not u28 then
        u28 = true
        _Humanoid.PlatformStand = true
        u20 = _RunService.RenderStepped:Connect(function()
            if u28 then
                local _Character = _LocalPlayer.Character

                if _Character then
                    local _HumanoidRootPart2 = _Character:FindFirstChild('HumanoidRootPart')

                    if _HumanoidRootPart2 then
                        local _CurrentCamera = workspace.CurrentCamera

                        if _CurrentCamera then
                            local _CFrame = _CurrentCamera.CFrame
                            local _LookVector2 = _CFrame.LookVector
                            local _RightVector = _CFrame.RightVector
                            local _unit = Vector3.new(_LookVector2.X, 0, _LookVector2.Z).unit
                            local _unit2 = Vector3.new(_RightVector.X, 0, _RightVector.Z).unit
                            local v74 = Vector3.new(0, 0, 0)

                            if u59.w then
                                v74 = v74 + _unit
                            end
                            if u59.s then
                                v74 = v74 - _unit
                            end
                            if u59.a then
                                v74 = v74 - _unit2
                            end
                            if u59.d then
                                v74 = v74 + _unit2
                            end
                            if u59.space then
                                v74 = v74 + Vector3.new(0, 1, 0)
                            end
                            if u59.shift then
                                v74 = v74 - Vector3.new(0, 1, 0)
                            end
                            if v74.Magnitude > 0 then
                                v74 = v74.unit
                            end

                            _HumanoidRootPart2.Velocity = v74 * u21
                            _HumanoidRootPart2.RotVelocity = Vector3.new(0, 0, 0)
                        end
                    else
                        return
                    end
                else
                    return
                end
            else
                return
            end
        end)
    end
end
local function u76()
    u28 = false

    if u20 then
        u20:Disconnect()

        u20 = nil
    end

    _Humanoid.PlatformStand = false

    if _HumanoidRootPart then
        _HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
        _HumanoidRootPart.RotVelocity = Vector3.new(0, 0, 0)
    end
end
local function u99()
    local _ScreenGui2 = Instance.new('ScreenGui')

    _ScreenGui2.Name = 'FlightUI'
    _ScreenGui2.Parent = _LocalPlayer:WaitForChild('PlayerGui')
    _ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    local _Frame = Instance.new('Frame')

    _Frame.Size = UDim2.new(0, 300, 0, 200)
    _Frame.Position = UDim2.new(0.5, -150, 0.5, -100)
    _Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    _Frame.BorderSizePixel = 0
    _Frame.Parent = _ScreenGui2

    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, 16)
    _UICorner.Parent = _Frame

    local _UIStroke = Instance.new('UIStroke')

    _UIStroke.Color = Color3.fromRGB(90, 90, 140)
    _UIStroke.Thickness = 2
    _UIStroke.Parent = _Frame

    local _UIGradient = Instance.new('UIGradient')

    _UIGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 60)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 25, 40)),
    })
    _UIGradient.Parent = _Frame

    local _Frame2 = Instance.new('Frame')

    _Frame2.Size = UDim2.new(1, 0, 0, 40)
    _Frame2.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    _Frame2.BorderSizePixel = 0
    _Frame2.Parent = _Frame
    Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(0, 16)

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Size = UDim2.new(1, -40, 1, 0)
    _TextLabel2.Position = UDim2.new(0, 15, 0, 0)
    _TextLabel2.Text = 'Flight System'
    _TextLabel2.Font = Enum.Font.GothamBold
    _TextLabel2.TextColor3 = Color3.fromRGB(240, 240, 255)
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel2.TextSize = 18
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Parent = _Frame2

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0, 30, 0, 30)
    _TextButton.Position = UDim2.new(1, -40, 0.5, -15)
    _TextButton.Text = '\u{fffd}\u{fffd}'
    _TextButton.TextColor3 = Color3.fromRGB(255, 100, 100)
    _TextButton.Font = Enum.Font.GothamBold
    _TextButton.TextSize = 20
    _TextButton.BackgroundTransparency = 1
    _TextButton.Parent = _Frame2

    _TextButton.MouseButton1Click:Connect(function()
        _ScreenGui2:Destroy()
    end)

    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = UDim2.new(0, 120, 0, 40)
    _TextButton2.Position = UDim2.new(0.5, -60, 0, 55)
    _TextButton2.Text = u28 and 'Disable Flight' or 'Enable Flight'
    _TextButton2.Font = Enum.Font.GothamSemibold
    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.TextSize = 16
    _TextButton2.BackgroundColor3 = u28 and Color3.fromRGB(220, 100, 100) or Color3.fromRGB(100, 200, 120)
    _TextButton2.Parent = _Frame
    Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 8)

    local _UIStroke2 = Instance.new('UIStroke', _TextButton2)

    _UIStroke2.Color = Color3.fromRGB(100, 100, 140)
    _UIStroke2.Thickness = 1

    _TextButton2.MouseButton1Click:Connect(function()
        if u28 then
            u76()

            _TextButton2.Text = 'Enable Flight'
            _TextButton2.BackgroundColor3 = Color3.fromRGB(100, 200, 120)
        else
            u75()

            _TextButton2.Text = 'Disable Flight'
            _TextButton2.BackgroundColor3 = Color3.fromRGB(220, 100, 100)
        end
    end)

    local _TextLabel3 = Instance.new('TextLabel')

    _TextLabel3.Size = UDim2.new(1, 0, 0, 25)
    _TextLabel3.Position = UDim2.new(0, 0, 0, 105)
    _TextLabel3.Text = 'Flight Speed: ' .. u21
    _TextLabel3.Font = Enum.Font.GothamSemibold
    _TextLabel3.TextColor3 = Color3.fromRGB(200, 200, 220)
    _TextLabel3.TextSize = 15
    _TextLabel3.BackgroundTransparency = 1
    _TextLabel3.Parent = _Frame

    local _TextBox = Instance.new('TextBox')

    _TextBox.Size = UDim2.new(0, 120, 0, 30)
    _TextBox.Position = UDim2.new(0.5, -60, 0, 135)
    _TextBox.Text = tostring(u21)
    _TextBox.Font = Enum.Font.Gotham
    _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextBox.TextSize = 15
    _TextBox.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    _TextBox.Parent = _Frame
    _TextBox.ClearTextOnFocus = false
    Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 6)

    local _UIStroke3 = Instance.new('UIStroke', _TextBox)

    _UIStroke3.Color = Color3.fromRGB(80, 80, 120)
    _UIStroke3.Thickness = 1

    _TextBox.FocusLost:Connect(function()
        local v90 = tonumber(_TextBox.Text)

        if v90 then
            u21 = math.clamp(v90, 1, 200)
            _TextBox.Text = tostring(u21)
            _TextLabel3.Text = 'Flight Speed: ' .. u21
        end
    end)

    local u91 = false
    local u92 = nil
    local u93 = nil
    local u94 = nil

    _Frame2.InputBegan:Connect(function(p95)
        if p95.UserInputType == Enum.UserInputType.MouseButton1 or p95.UserInputType == Enum.UserInputType.Touch then
            u91 = true
            u93 = p95.Position
            u94 = _Frame.Position

            p95.Changed:Connect(function()
                if p95.UserInputState == Enum.UserInputState.End then
                    u91 = false
                end
            end)
        end
    end)
    _Frame2.InputChanged:Connect(function(p96)
        if p96.UserInputType == Enum.UserInputType.MouseMovement or p96.UserInputType == Enum.UserInputType.Touch then
            u92 = p96
        end
    end)
    _UserInputService.InputChanged:Connect(function(p97)
        if p97 == u92 and u91 then
            local v98 = p97.Position - u93

            _Frame.Position = UDim2.new(u94.X.Scale, u94.X.Offset + v98.X, u94.Y.Scale, u94.Y.Offset + v98.Y)
        end
    end)
end
local function u105()
    if not u32 then
        u32 = true
        u26 = _RunService.Heartbeat:Connect(function()
            if u32 then
                local v100 = u11
                local v101, v102, v103 = pairs(v100:GetDescendants())

                while true do
                    local v104

                    v103, v104 = v101(v102, v103)

                    if v103 == nil then
                        break
                    end
                    if v104:IsA('BasePart') then
                        v104.CanCollide = false
                    end
                end
            end
        end)
    end
end
local function u111()
    u32 = false

    if u26 then
        u26:Disconnect()

        u26 = nil
    end

    local v106 = u11
    local v107, v108, v109 = pairs(v106:GetDescendants())

    while true do
        local v110

        v109, v110 = v107(v108, v109)

        if v109 == nil then
            break
        end
        if v110:IsA('BasePart') then
            v110.CanCollide = true
        end
    end
end
local function u118()
    if not u33 then
        u33 = true

        local u112 = u9
        local u113 = tick()

        u23 = _RunService.Heartbeat:Connect(function()
            if u33 then
                local v114, v115 = u25()

                if v114 and v115 then
                    if tick() - u113 < 10 then
                        if (v115.Position - u112).Magnitude < 5 then
                            u112 = u112 == u9 and u10 or u9
                        end

                        local _Unit2 = (u112 - v115.Position).Unit
                        local v117 = 30

                        v115.Velocity = Vector3.new(_Unit2.X * v117, v115.Velocity.Y, _Unit2.Z * v117)
                    else
                        v115.CFrame = CFrame.new(u9)
                        u112 = u10
                        u113 = tick()
                    end
                else
                    return
                end
            else
                return
            end
        end)
    end
end
local function u119()
    u33 = false

    if u23 then
        u23:Disconnect()

        u23 = nil
    end
end
local function u124(p120, p121)
    if u22 then
        u22.Text = 'Status: ' .. p120

        local v122 = _TweenService
        local v123 = {
            TextColor3 = p121 or Color3.fromRGB(190, 190, 210),
        }

        v122:Create(u22, TweenInfo.new(0.3), v123):Play()
    end
end
local function u126(p125)
    if u30 then
        u30.Text = p125
    end
end
local function u128()
    u124('Collecting Apple', Color3.fromRGB(255, 255, 120))
    u126('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Teleporting to apple...')

    local _, v127 = u25()

    v127.CFrame = CFrame.new(59, 257, -666)

    u126('\u{fffd}\u{fffd} Waiting for apple prompt...')
    wait(2)
    u126('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Collecting apple...')
    u16(2)
end
local function u132()
    u124('Going to Cutting Station', Color3.fromRGB(255, 220, 120))
    u126('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Teleporting to cutting station...')

    local _, v129 = u25()

    v129.CFrame = CFrame.new(70, 257, -645)

    u126('\u{fffd}\u{fffd} Waiting for cutting station...')
    wait(2)
    u124('Waiting for Cooldown', Color3.fromRGB(255, 170, 70))
    u126('\u{fffd}\u{fffd} Handling cooldown...')

    local _PlayerGui = _LocalPlayer:WaitForChild('PlayerGui')
    local v131 = 0

    while u29 do
        v131 = v131 + 1

        u16(2)
        wait(0.5)

        if _PlayerGui:FindFirstChild('FruitMinigameGui') then
            u126('\u{fffd}\u{fffd} Minigame ready!')

            break
        end

        u126('\u{fffd}\u{fffd} Cooldown active... Hold attempt #' .. v131)
        wait(1)

        if v131 > 25 then
            u126('\u{fffd}\u{fffd}\u{fe0f} Too many attempts, check console')

            break
        end
    end
end
local function u136()
    u124('Playing Minigame', Color3.fromRGB(120, 255, 120))
    u126('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Playing minigame...')
    wait(1)

    local _FruitMinigameGui = _LocalPlayer:WaitForChild('PlayerGui'):WaitForChild('FruitMinigameGui', 5)

    if _FruitMinigameGui then
        local _Bar = _FruitMinigameGui:WaitForChild('Bar')
        local _Zone = _Bar:WaitForChild('Zone')

        _Bar:WaitForChild('Pointer')

        _Zone.Position = UDim2.new(0, 0, 0, 0)

        spawn(function()
            while _FruitMinigameGui.Parent and u29 do
                _Zone.Size = UDim2.new(999, 999, 999, 999)

                wait(0.001)
            end
        end)
        u126('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Auto-playing...')

        u31 = _RunService.RenderStepped:Connect(function()
            if _FruitMinigameGui.Parent then
                u17()
            elseif u31 then
                u31:Disconnect()

                u31 = nil
            end
        end)

        repeat
            wait(0.1)
        until not (_FruitMinigameGui.Parent and _FruitMinigameGui)

        u126('\u{fffd}\u{fffd} Minigame completed!')

        if u31 then
            u31:Disconnect()

            u31 = nil
        end
    else
        u126('\u{fffd}\u{fffd} Minigame GUI not found!')
    end
end
local function u138()
    local v137 = 0

    while u29 do
        v137 = v137 + 1

        u124('Running - Iteration #' .. v137 .. ' (God Mode: ' .. (u27 and 'ON' or 'OFF') .. ')', Color3.fromRGB(120, 255, 120))
        u128()
        wait(1)
        u132()
        wait(1)
        u136()
        u126('\u{fffd}\u{fffd} Preparing next cycle...')
        wait(0.3)

        if not u29 then
            break
        end
    end

    u124('Stopped', Color3.fromRGB(255, 120, 120))
    u126('Press Z to start/stop | Press T to toggle invisibility')
end
local function u139()
    if u29 then
        return
    elseif u27 then
        u29 = true

        u124('Starting...', Color3.fromRGB(120, 255, 120))
        u126('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Starting autofarm...')
        spawn(u138)
    else
        u124('Error: Enable Invisibility First!', Color3.fromRGB(255, 70, 70))
        u126('\u{fffd}\u{fffd}\u{fe0f} Please press T to enable invisibility!')
        wait(2)
        u126('Press Z to start/stop | Press T to toggle invisibility')
    end
end
local function u140()
    if u29 then
        u29 = false

        u124('Stopping...', Color3.fromRGB(255, 220, 120))
        u126('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Stopping autofarm...')

        if u31 then
            u31:Disconnect()

            u31 = nil
        end

        wait(1)
        u124('Stopped', Color3.fromRGB(255, 120, 120))
        u126('Press Z to start/stop | Press T to toggle invisibility')
    end
end
local function u141()
    if u29 then
        u140()
    else
        u139()
    end
end
local function u167()
    if u18 and u18.Parent then
        u18:Destroy()
    end

    u18 = Instance.new('ScreenGui')
    u18.Name = 'FeedbackUI'
    u18.Parent = _LocalPlayer:WaitForChild('PlayerGui')
    u18.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    local _Frame3 = Instance.new('Frame')

    _Frame3.Size = UDim2.new(0, 450, 0, 350)
    _Frame3.Position = UDim2.new(0.5, -225, 0.5, -175)
    _Frame3.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    _Frame3.BorderSizePixel = 0
    _Frame3.Parent = u18
    Instance.new('UICorner', _Frame3).CornerRadius = UDim.new(0, 16)

    local _UIStroke4 = Instance.new('UIStroke', _Frame3)

    _UIStroke4.Color = Color3.fromRGB(100, 100, 140)
    _UIStroke4.Thickness = 2

    local _UIGradient2 = Instance.new('UIGradient')

    _UIGradient2.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(45, 45, 65)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(30, 30, 45)),
    })
    _UIGradient2.Parent = _Frame3

    local _Frame4 = Instance.new('Frame')

    _Frame4.Size = UDim2.new(1, 0, 0, 45)
    _Frame4.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    _Frame4.BorderSizePixel = 0
    _Frame4.Parent = _Frame3
    Instance.new('UICorner', _Frame4).CornerRadius = UDim.new(0, 16)

    local _TextLabel4 = Instance.new('TextLabel')

    _TextLabel4.Size = UDim2.new(1, -40, 1, 0)
    _TextLabel4.Position = UDim2.new(0, 15, 0, 0)
    _TextLabel4.Text = 'Feedback & Bug Reports'
    _TextLabel4.Font = Enum.Font.GothamBold
    _TextLabel4.TextColor3 = Color3.fromRGB(240, 240, 255)
    _TextLabel4.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel4.TextSize = 19
    _TextLabel4.BackgroundTransparency = 1
    _TextLabel4.Parent = _Frame4

    local _TextButton3 = Instance.new('TextButton')

    _TextButton3.Size = UDim2.new(0, 30, 0, 30)
    _TextButton3.Position = UDim2.new(1, -40, 0.5, -15)
    _TextButton3.Text = '\u{fffd}\u{fffd}'
    _TextButton3.TextColor3 = Color3.fromRGB(255, 100, 100)
    _TextButton3.Font = Enum.Font.GothamBold
    _TextButton3.TextSize = 20
    _TextButton3.BackgroundTransparency = 1
    _TextButton3.Parent = _Frame4

    _TextButton3.MouseButton1Click:Connect(function()
        u18:Destroy()

        u18 = nil
    end)

    local u148 = false
    local u149 = nil
    local u150 = nil
    local u151 = nil

    _Frame4.InputBegan:Connect(function(p152)
        if p152.UserInputType == Enum.UserInputType.MouseButton1 or p152.UserInputType == Enum.UserInputType.Touch then
            u148 = true
            u150 = p152.Position
            u151 = _Frame3.Position

            p152.Changed:Connect(function()
                if p152.UserInputState == Enum.UserInputState.End then
                    u148 = false
                end
            end)
        end
    end)
    _Frame4.InputChanged:Connect(function(p153)
        if p153.UserInputType == Enum.UserInputType.MouseMovement or p153.UserInputType == Enum.UserInputType.Touch then
            u149 = p153
        end
    end)
    _UserInputService.InputChanged:Connect(function(p154)
        if p154 == u149 and u148 then
            local v155 = p154.Position - u150

            _Frame3.Position = UDim2.new(u151.X.Scale, u151.X.Offset + v155.X, u151.Y.Scale, u151.Y.Offset + v155.Y)
        end
    end)

    local _TextBox2 = Instance.new('TextBox')

    _TextBox2.Size = UDim2.new(1, -30, 0, 200)
    _TextBox2.Position = UDim2.new(0, 15, 0, 60)
    _TextBox2.PlaceholderText = 'Enter your feedback or bug report here...'
    _TextBox2.Font = Enum.Font.Gotham
    _TextBox2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextBox2.TextSize = 16
    _TextBox2.TextWrapped = true
    _TextBox2.ClearTextOnFocus = false
    _TextBox2.MultiLine = true
    _TextBox2.BackgroundColor3 = Color3.fromRGB(55, 55, 75)
    _TextBox2.TextXAlignment = Enum.TextXAlignment.Left
    _TextBox2.TextYAlignment = Enum.TextYAlignment.Top
    _TextBox2.Parent = _Frame3
    Instance.new('UICorner', _TextBox2).CornerRadius = UDim.new(0, 10)

    local _UIStroke5 = Instance.new('UIStroke', _TextBox2)

    _UIStroke5.Color = Color3.fromRGB(90, 90, 120)
    _UIStroke5.Thickness = 1

    local _TextButton4 = Instance.new('TextButton')

    _TextButton4.Size = UDim2.new(0, 120, 0, 40)
    _TextButton4.Position = UDim2.new(0.5, -60, 1, -60)
    _TextButton4.Text = 'Submit Report'
    _TextButton4.Font = Enum.Font.GothamBold
    _TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton4.TextSize = 17
    _TextButton4.BackgroundColor3 = Color3.fromRGB(90, 90, 130)
    _TextButton4.Parent = _Frame3
    Instance.new('UICorner', _TextButton4).CornerRadius = UDim.new(0, 10)

    local _UIStroke6 = Instance.new('UIStroke', _TextButton4)

    _UIStroke6.Color = Color3.fromRGB(110, 110, 140)
    _UIStroke6.Thickness = 1

    local _TextLabel5 = Instance.new('TextLabel')

    _TextLabel5.Size = UDim2.new(1, 0, 0, 25)
    _TextLabel5.Position = UDim2.new(0, 0, 1, -85)
    _TextLabel5.Text = ''
    _TextLabel5.Font = Enum.Font.GothamSemibold
    _TextLabel5.TextColor3 = Color3.fromRGB(120, 255, 120)
    _TextLabel5.TextSize = 15
    _TextLabel5.BackgroundTransparency = 1
    _TextLabel5.Parent = _Frame3

    _TextButton4.MouseButton1Click:Connect(function()
        local _Text = _TextBox2.Text

        if _Text == '' or _Text == _TextBox2.PlaceholderText then
            _TextLabel5.Text = 'Please enter a message.'
            _TextLabel5.TextColor3 = Color3.fromRGB(255, 120, 120)
        else
            _TextButton4.Text = 'Sending...'
            _TextButton4.BackgroundColor3 = Color3.fromRGB(120, 120, 150)
            _TextButton4.Active = false

            local u162 = {
                content = '**New Feedback Report**',
                embeds = {
                    {
                        title = 'Feedback from ' .. _LocalPlayer.Name,
                        description = _Text,
                        color = 5763719,
                        timestamp = os.date('!%Y-%m-%dT%H:%M:%S+00:00'),
                    },
                },
            }
            local u163 = not request and (not http_request and syn)

            if u163 then
                u163 = syn.request
            end
            if u163 then
                local v166, _ = pcall(function()
                    local v164 = u163
                    local v165 = {
                        Url = 'https://discord.com/api/webhooks/1411813118236950588/AdPWVorcfLCxO77uIMsa2lmVt0xO7BaN3D6t30CeYfCapRYJjIli0IqHgk5K2Yci3hLT',
                        Method = 'POST',
                        Headers = {
                            ['Content-Type'] = 'application/json',
                        },
                        Body = _HttpService:JSONEncode(u162),
                    }

                    return v164(v165)
                end)

                if v166 then
                    _TextLabel5.Text = 'Feedback sent successfully!'
                    _TextLabel5.TextColor3 = Color3.fromRGB(120, 255, 120)
                    _TextBox2.Text = ''
                else
                    _TextLabel5.Text = 'Failed to send feedback.'
                    _TextLabel5.TextColor3 = Color3.fromRGB(255, 120, 120)
                end
            else
                _TextLabel5.Text = 'HTTP requests not supported.'
                _TextLabel5.TextColor3 = Color3.fromRGB(255, 120, 120)
            end

            wait(2)

            _TextButton4.Text = 'Submit Report'
            _TextButton4.BackgroundColor3 = Color3.fromRGB(90, 90, 130)
            _TextButton4.Active = true
        end
    end)
end
local function u195()
    local _ScreenGui3 = Instance.new('ScreenGui')

    _ScreenGui3.Name = 'ConfigUI'
    _ScreenGui3.Parent = _LocalPlayer:WaitForChild('PlayerGui')
    _ScreenGui3.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    local _Frame5 = Instance.new('Frame')

    _Frame5.Size = UDim2.new(0, 400, 0, 300)
    _Frame5.Position = UDim2.new(0.5, -200, 0.5, -150)
    _Frame5.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    _Frame5.BorderSizePixel = 0
    _Frame5.Parent = _ScreenGui3

    local _UICorner2 = Instance.new('UICorner')

    _UICorner2.CornerRadius = UDim.new(0, 16)
    _UICorner2.Parent = _Frame5

    local _UIStroke7 = Instance.new('UIStroke')

    _UIStroke7.Color = Color3.fromRGB(90, 90, 140)
    _UIStroke7.Thickness = 2
    _UIStroke7.Parent = _Frame5

    local _UIGradient3 = Instance.new('UIGradient')

    _UIGradient3.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 60)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 25, 40)),
    })
    _UIGradient3.Parent = _Frame5

    local _Frame6 = Instance.new('Frame')

    _Frame6.Size = UDim2.new(1, 0, 0, 40)
    _Frame6.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    _Frame6.BorderSizePixel = 0
    _Frame6.Parent = _Frame5
    Instance.new('UICorner', _Frame6).CornerRadius = UDim.new(0, 16)

    local _TextLabel6 = Instance.new('TextLabel')

    _TextLabel6.Size = UDim2.new(1, -40, 1, 0)
    _TextLabel6.Position = UDim2.new(0, 15, 0, 0)
    _TextLabel6.Text = 'Keybind Configuration'
    _TextLabel6.Font = Enum.Font.GothamBold
    _TextLabel6.TextColor3 = Color3.fromRGB(240, 240, 255)
    _TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel6.TextSize = 18
    _TextLabel6.BackgroundTransparency = 1
    _TextLabel6.Parent = _Frame6

    local _TextButton5 = Instance.new('TextButton')

    _TextButton5.Size = UDim2.new(0, 30, 0, 30)
    _TextButton5.Position = UDim2.new(1, -40, 0.5, -15)
    _TextButton5.Text = '\u{fffd}\u{fffd}'
    _TextButton5.TextColor3 = Color3.fromRGB(255, 100, 100)
    _TextButton5.Font = Enum.Font.GothamBold
    _TextButton5.TextSize = 20
    _TextButton5.BackgroundTransparency = 1
    _TextButton5.Parent = _Frame6

    _TextButton5.MouseButton1Click:Connect(function()
        _ScreenGui3:Destroy()
    end)

    local v176, v177, v178 = ipairs({
        {
            name = 'Autofarm Toggle',
            key = 'autofarm',
        },
        {
            name = 'Invisibility Toggle',
            key = 'invisibility',
        },
        {
            name = 'Flight Toggle',
            key = 'flight',
        },
    })
    local v179 = 60

    while true do
        local v180, u181 = v176(v177, v178)

        if v180 == nil then
            break
        end

        v178 = v180

        local _TextLabel7 = Instance.new('TextLabel')

        _TextLabel7.Size = UDim2.new(0, 150, 0, 30)
        _TextLabel7.Position = UDim2.new(0, 20, 0, v179 + (v180 - 1) * 50)
        _TextLabel7.Text = u181.name
        _TextLabel7.Font = Enum.Font.Gotham
        _TextLabel7.TextColor3 = Color3.fromRGB(200, 200, 220)
        _TextLabel7.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel7.TextSize = 15
        _TextLabel7.BackgroundTransparency = 1
        _TextLabel7.Parent = _Frame5

        local _TextButton6 = Instance.new('TextButton')

        _TextButton6.Name = u181.key
        _TextButton6.Size = UDim2.new(0, 100, 0, 30)
        _TextButton6.Position = UDim2.new(0, 200, 0, v179 + (v180 - 1) * 50)
        _TextButton6.Text = tostring(u14[u181.key])
        _TextButton6.Font = Enum.Font.Gotham
        _TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton6.TextSize = 15
        _TextButton6.BackgroundColor3 = Color3.fromRGB(65, 65, 90)
        _TextButton6.Parent = _Frame5
        Instance.new('UICorner', _TextButton6).CornerRadius = UDim.new(0, 6)

        local _UIStroke8 = Instance.new('UIStroke', _TextButton6)

        _UIStroke8.Color = Color3.fromRGB(90, 90, 120)
        _UIStroke8.Thickness = 1

        _TextButton6.MouseButton1Click:Connect(function()
            _TextButton6.Text = 'Press a key...'

            local u185 = nil

            u185 = _UserInputService.InputBegan:Connect(function(p186)
                if p186.UserInputType == Enum.UserInputType.Keyboard then
                    u14[u181.key] = p186.KeyCode
                    _TextButton6.Text = tostring(p186.KeyCode)

                    u185:Disconnect()
                end
            end)
        end)
    end

    local u187 = false
    local u188 = nil
    local u189 = nil
    local u190 = nil

    _Frame6.InputBegan:Connect(function(p191)
        if p191.UserInputType == Enum.UserInputType.MouseButton1 or p191.UserInputType == Enum.UserInputType.Touch then
            u187 = true
            u189 = p191.Position
            u190 = _Frame5.Position

            p191.Changed:Connect(function()
                if p191.UserInputState == Enum.UserInputState.End then
                    u187 = false
                end
            end)
        end
    end)
    _Frame6.InputChanged:Connect(function(p192)
        if p192.UserInputType == Enum.UserInputType.MouseMovement or p192.UserInputType == Enum.UserInputType.Touch then
            u188 = p192
        end
    end)
    _UserInputService.InputChanged:Connect(function(p193)
        if p193 == u188 and u187 then
            local v194 = p193.Position - u189

            _Frame5.Position = UDim2.new(u190.X.Scale, u190.X.Offset + v194.X, u190.Y.Scale, u190.Y.Offset + v194.Y)
        end
    end)
end
local function v232()
    u19 = Instance.new('ScreenGui')
    u19.Name = 'AppleAutofarmUI'
    u19.Parent = _LocalPlayer:WaitForChild('PlayerGui')
    u19.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    u19.ResetOnSpawn = false

    local _Frame7 = Instance.new('Frame')

    _Frame7.Name = 'MainFrame'
    _Frame7.Size = UDim2.new(0, 420, 0, 400)
    _Frame7.Position = UDim2.new(0.5, -210, 0.5, -200)
    _Frame7.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
    _Frame7.BorderSizePixel = 0
    _Frame7.Active = true
    _Frame7.Draggable = true
    _Frame7.Parent = u19

    local _UICorner3 = Instance.new('UICorner')

    _UICorner3.CornerRadius = UDim.new(0, 16)
    _UICorner3.Parent = _Frame7

    local _UIStroke9 = Instance.new('UIStroke')

    _UIStroke9.Color = Color3.fromRGB(90, 90, 140)
    _UIStroke9.Thickness = 2
    _UIStroke9.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    _UIStroke9.Parent = _Frame7

    local _UIGradient4 = Instance.new('UIGradient')

    _UIGradient4.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 60)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 25, 40)),
    })
    _UIGradient4.Parent = _Frame7

    local _Frame8 = Instance.new('Frame')

    _Frame8.Name = 'TitleBar'
    _Frame8.Size = UDim2.new(1, 0, 0, 45)
    _Frame8.BackgroundColor3 = Color3.fromRGB(25, 25, 40)
    _Frame8.BorderSizePixel = 0
    _Frame8.Parent = _Frame7
    Instance.new('UICorner', _Frame8).CornerRadius = UDim.new(0, 16)

    local _ImageLabel = Instance.new('ImageLabel')

    _ImageLabel.Name = 'TitleIcon'
    _ImageLabel.Image = 'rbxassetid://6034842263'
    _ImageLabel.BackgroundTransparency = 1
    _ImageLabel.Position = UDim2.new(0, 15, 0.5, -12)
    _ImageLabel.Size = UDim2.new(0, 24, 0, 24)
    _ImageLabel.Parent = _Frame8

    local _TextLabel8 = Instance.new('TextLabel')

    _TextLabel8.Name = 'TitleLabel'
    _TextLabel8.Size = UDim2.new(1, -100, 1, 0)
    _TextLabel8.Position = UDim2.new(0, 45, 0, 0)
    _TextLabel8.Text = 'ASYLUM LIFE'
    _TextLabel8.Font = Enum.Font.GothamBold
    _TextLabel8.TextColor3 = Color3.fromRGB(240, 240, 255)
    _TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel8.TextSize = 20
    _TextLabel8.BackgroundTransparency = 1
    _TextLabel8.Parent = _Frame8

    local _TextButton7 = Instance.new('TextButton')

    _TextButton7.Name = 'CloseButton'
    _TextButton7.Size = UDim2.new(0, 30, 0, 30)
    _TextButton7.Position = UDim2.new(1, -45, 0.5, -15)
    _TextButton7.Text = '\u{fffd}\u{fffd}'
    _TextButton7.TextColor3 = Color3.fromRGB(255, 100, 100)
    _TextButton7.Font = Enum.Font.GothamBold
    _TextButton7.TextSize = 20
    _TextButton7.BackgroundTransparency = 1
    _TextButton7.Parent = _Frame8

    _TextButton7.MouseButton1Click:Connect(function()
        _Frame7.Visible = false
    end)

    local _TextButton8 = Instance.new('TextButton')

    _TextButton8.Name = 'MinimizeButton'
    _TextButton8.Size = UDim2.new(0, 30, 0, 30)
    _TextButton8.Position = UDim2.new(1, -80, 0.5, -15)
    _TextButton8.Text = '_'
    _TextButton8.TextColor3 = Color3.fromRGB(200, 200, 220)
    _TextButton8.Font = Enum.Font.GothamBold
    _TextButton8.TextSize = 20
    _TextButton8.BackgroundTransparency = 1
    _TextButton8.Parent = _Frame8

    local u205 = false

    _TextButton8.MouseButton1Click:Connect(function()
        u205 = not u205

        if u205 then
            _Frame7.Size = UDim2.new(0, 420, 0, 45)
            _TextButton8.Text = '\u{fffd}\u{fffd}'
        else
            _Frame7.Size = UDim2.new(0, 420, 0, 400)
            _TextButton8.Text = '_'
        end
    end)

    local _Frame9 = Instance.new('Frame')

    _Frame9.Name = 'ContentFrame'
    _Frame9.Size = UDim2.new(1, 0, 1, -45)
    _Frame9.Position = UDim2.new(0, 0, 0, 45)
    _Frame9.BackgroundTransparency = 1
    _Frame9.Parent = _Frame7
    u22 = Instance.new('TextLabel')
    u22.Name = 'StatusLabel'
    u22.Size = UDim2.new(1, -30, 0, 30)
    u22.Position = UDim2.new(0, 15, 0, 10)
    u22.Text = 'Status: Idle'
    u22.Font = Enum.Font.GothamSemibold
    u22.TextColor3 = Color3.fromRGB(190, 190, 210)
    u22.TextXAlignment = Enum.TextXAlignment.Left
    u22.TextSize = 17
    u22.BackgroundTransparency = 1
    u22.Parent = _Frame9

    local _TextLabel9 = Instance.new('TextLabel')

    _TextLabel9.Name = 'WarningLabel'
    _TextLabel9.Size = UDim2.new(1, -30, 0, 50)
    _TextLabel9.Position = UDim2.new(0, 15, 0, 45)
    _TextLabel9.Text = '\u{fffd}\u{fffd}\u{fe0f} Please enable invisibility (T) before starting autofarm!'
    _TextLabel9.Font = Enum.Font.GothamSemibold
    _TextLabel9.TextColor3 = Color3.fromRGB(255, 170, 70)
    _TextLabel9.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel9.TextYAlignment = Enum.TextYAlignment.Top
    _TextLabel9.TextSize = 15
    _TextLabel9.BackgroundTransparency = 1
    _TextLabel9.TextWrapped = true
    _TextLabel9.Parent = _Frame9
    u30 = Instance.new('TextLabel')
    u30.Name = 'TipLabel'
    u30.Size = UDim2.new(1, -30, 0, 40)
    u30.Position = UDim2.new(0, 15, 0, 100)
    u30.Text = 'Press Z to start/stop | Press T to toggle invisibility'
    u30.Font = Enum.Font.Gotham
    u30.TextColor3 = Color3.fromRGB(160, 210, 255)
    u30.TextXAlignment = Enum.TextXAlignment.Left
    u30.TextYAlignment = Enum.TextYAlignment.Top
    u30.TextSize = 15
    u30.BackgroundTransparency = 1
    u30.TextWrapped = true
    u30.Parent = _Frame9

    local _Frame10 = Instance.new('Frame')

    _Frame10.Name = 'ButtonsContainer'
    _Frame10.Size = UDim2.new(1, -30, 0, 220)
    _Frame10.Position = UDim2.new(0, 15, 0, 145)
    _Frame10.BackgroundTransparency = 1
    _Frame10.Parent = _Frame9

    local _TextButton9 = Instance.new('TextButton')

    _TextButton9.Name = 'StartButton'
    _TextButton9.Size = UDim2.new(0, 185, 0, 45)
    _TextButton9.Position = UDim2.new(0, 0, 0, 0)
    _TextButton9.Text = u29 and 'Stop Autofarm' or 'Start Autofarm'
    _TextButton9.Font = Enum.Font.GothamSemibold
    _TextButton9.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton9.TextSize = 17
    _TextButton9.BackgroundColor3 = u29 and Color3.fromRGB(220, 100, 100) or Color3.fromRGB(100, 200, 120)
    _TextButton9.Parent = _Frame10
    Instance.new('UICorner', _TextButton9).CornerRadius = UDim.new(0, 8)

    local _UIStroke10 = Instance.new('UIStroke', _TextButton9)

    _UIStroke10.Color = Color3.fromRGB(120, 120, 150)
    _UIStroke10.Thickness = 1

    _TextButton9.MouseButton1Click:Connect(function()
        u141()

        _TextButton9.Text = u29 and 'Stop Autofarm' or 'Start Autofarm'
        _TextButton9.BackgroundColor3 = u29 and Color3.fromRGB(220, 100, 100) or Color3.fromRGB(100, 200, 120)
    end)

    local _TextButton10 = Instance.new('TextButton')

    _TextButton10.Name = 'InvisButton'
    _TextButton10.Size = UDim2.new(0, 185, 0, 45)
    _TextButton10.Position = UDim2.new(0, 0, 0, 55)
    _TextButton10.Text = 'Toggle Invisibility'
    _TextButton10.Font = Enum.Font.GothamSemibold
    _TextButton10.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton10.TextSize = 17
    _TextButton10.BackgroundColor3 = Color3.fromRGB(120, 170, 220)
    _TextButton10.Parent = _Frame10
    Instance.new('UICorner', _TextButton10).CornerRadius = UDim.new(0, 8)

    local _UIStroke11 = Instance.new('UIStroke', _TextButton10)

    _UIStroke11.Color = Color3.fromRGB(120, 120, 150)
    _UIStroke11.Thickness = 1

    _TextButton10.MouseButton1Click:Connect(function()
        u41()
    end)

    local _TextButton11 = Instance.new('TextButton')

    _TextButton11.Name = 'FlightButton'
    _TextButton11.Size = UDim2.new(0, 185, 0, 45)
    _TextButton11.Position = UDim2.new(0, 0, 0, 110)
    _TextButton11.Text = 'Flight System'
    _TextButton11.Font = Enum.Font.GothamSemibold
    _TextButton11.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton11.TextSize = 17
    _TextButton11.BackgroundColor3 = Color3.fromRGB(200, 120, 220)
    _TextButton11.Parent = _Frame10
    Instance.new('UICorner', _TextButton11).CornerRadius = UDim.new(0, 8)

    local _UIStroke12 = Instance.new('UIStroke', _TextButton11)

    _UIStroke12.Color = Color3.fromRGB(120, 120, 150)
    _UIStroke12.Thickness = 1

    _TextButton11.MouseButton1Click:Connect(function()
        u99()
    end)

    local _TextButton12 = Instance.new('TextButton')

    _TextButton12.Name = 'AutoEscapeButton'
    _TextButton12.Size = UDim2.new(0, 185, 0, 45)
    _TextButton12.Position = UDim2.new(0, 0, 0, 165)
    _TextButton12.Text = u33 and 'Disable Auto Escape' or 'Enable Auto Escape'
    _TextButton12.Font = Enum.Font.GothamSemibold
    _TextButton12.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton12.TextSize = 17
    _TextButton12.BackgroundColor3 = u33 and Color3.fromRGB(220, 100, 100) or Color3.fromRGB(120, 200, 220)
    _TextButton12.Parent = _Frame10
    Instance.new('UICorner', _TextButton12).CornerRadius = UDim.new(0, 8)

    local _UIStroke13 = Instance.new('UIStroke', _TextButton12)

    _UIStroke13.Color = Color3.fromRGB(120, 120, 150)
    _UIStroke13.Thickness = 1

    _TextButton12.MouseButton1Click:Connect(function()
        if u33 then
            u119()

            _TextButton12.Text = 'Enable Auto Escape'
            _TextButton12.BackgroundColor3 = Color3.fromRGB(120, 200, 220)
        else
            u118()

            _TextButton12.Text = 'Disable Auto Escape'
            _TextButton12.BackgroundColor3 = Color3.fromRGB(220, 100, 100)
        end
    end)

    local _TextButton13 = Instance.new('TextButton')

    _TextButton13.Name = 'NoclipButton'
    _TextButton13.Size = UDim2.new(0, 185, 0, 45)
    _TextButton13.Position = UDim2.new(1, -185, 0, 55)
    _TextButton13.Text = u32 and 'Disable Noclip' or 'Enable Noclip'
    _TextButton13.Font = Enum.Font.GothamSemibold
    _TextButton13.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton13.TextSize = 17
    _TextButton13.BackgroundColor3 = u32 and Color3.fromRGB(220, 100, 100) or Color3.fromRGB(220, 180, 120)
    _TextButton13.Parent = _Frame10
    Instance.new('UICorner', _TextButton13).CornerRadius = UDim.new(0, 8)

    local _UIStroke14 = Instance.new('UIStroke', _TextButton13)

    _UIStroke14.Color = Color3.fromRGB(120, 120, 150)
    _UIStroke14.Thickness = 1

    _TextButton13.MouseButton1Click:Connect(function()
        if u32 then
            u111()

            _TextButton13.Text = 'Enable Noclip'
            _TextButton13.BackgroundColor3 = Color3.fromRGB(220, 180, 120)
        else
            u105()

            _TextButton13.Text = 'Disable Noclip'
            _TextButton13.BackgroundColor3 = Color3.fromRGB(220, 100, 100)
        end
    end)

    local _TextButton14 = Instance.new('TextButton')

    _TextButton14.Name = 'ConfigButton'
    _TextButton14.Size = UDim2.new(0, 185, 0, 45)
    _TextButton14.Position = UDim2.new(1, -185, 0, 110)
    _TextButton14.Text = 'Keybinds'
    _TextButton14.Font = Enum.Font.GothamSemibold
    _TextButton14.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton14.TextSize = 17
    _TextButton14.BackgroundColor3 = Color3.fromRGB(80, 80, 110)
    _TextButton14.Parent = _Frame10
    Instance.new('UICorner', _TextButton14).CornerRadius = UDim.new(0, 8)

    local _UIStroke15 = Instance.new('UIStroke', _TextButton14)

    _UIStroke15.Color = Color3.fromRGB(100, 100, 130)
    _UIStroke15.Thickness = 1

    _TextButton14.MouseButton1Click:Connect(function()
        u195()
    end)

    local _TextButton15 = Instance.new('TextButton')

    _TextButton15.Name = 'FeedbackButton'
    _TextButton15.Size = UDim2.new(0, 185, 0, 45)
    _TextButton15.Position = UDim2.new(1, -185, 0, 165)
    _TextButton15.Text = 'Feedback'
    _TextButton15.Font = Enum.Font.GothamSemibold
    _TextButton15.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton15.TextSize = 17
    _TextButton15.BackgroundColor3 = Color3.fromRGB(80, 80, 110)
    _TextButton15.Parent = _Frame10
    Instance.new('UICorner', _TextButton15).CornerRadius = UDim.new(0, 8)

    local _UIStroke16 = Instance.new('UIStroke', _TextButton15)

    _UIStroke16.Color = Color3.fromRGB(100, 100, 130)
    _UIStroke16.Thickness = 1

    _TextButton15.MouseButton1Click:Connect(function()
        u167()
    end)

    local _TextLabel10 = Instance.new('TextLabel')

    _TextLabel10.Name = 'CreditLabel'
    _TextLabel10.Size = UDim2.new(1, -30, 0, 25)
    _TextLabel10.Position = UDim2.new(0, 15, 1, -35)
    _TextLabel10.Text = 'Made by Flex '
    _TextLabel10.Font = Enum.Font.Gotham
    _TextLabel10.TextColor3 = Color3.fromRGB(160, 160, 180)
    _TextLabel10.TextXAlignment = Enum.TextXAlignment.Right
    _TextLabel10.TextSize = 14
    _TextLabel10.BackgroundTransparency = 1
    _TextLabel10.Parent = _Frame9

    local u224 = false
    local u225 = nil
    local u226 = nil
    local u227 = nil

    _Frame8.InputBegan:Connect(function(p228)
        if p228.UserInputType == Enum.UserInputType.MouseButton1 or p228.UserInputType == Enum.UserInputType.Touch then
            u224 = true
            u226 = p228.Position
            u227 = _Frame7.Position

            p228.Changed:Connect(function()
                if p228.UserInputState == Enum.UserInputState.End then
                    u224 = false
                end
            end)
        end
    end)
    _Frame8.InputChanged:Connect(function(p229)
        if p229.UserInputType == Enum.UserInputType.MouseMovement or p229.UserInputType == Enum.UserInputType.Touch then
            u225 = p229
        end
    end)
    _UserInputService.InputChanged:Connect(function(p230)
        if p230 == u225 and u224 then
            local v231 = p230.Position - u226

            _Frame7.Position = UDim2.new(u227.X.Scale, u227.X.Offset + v231.X, u227.Y.Scale, u227.Y.Offset + v231.Y)
        end
    end)
end

_UserInputService.InputBegan:Connect(function(p233, p234)
    if not p234 then
        if p233.KeyCode ~= u14.autofarm then
            if p233.KeyCode ~= u14.invisibility then
                if p233.KeyCode == u14.flight then
                    if u28 then
                        u76()
                    else
                        u75()
                    end
                end
            else
                u41()
            end
        else
            u141()
        end
    end
end)
v232()
game.StarterGui:SetCore('SendNotification', {
    Title = 'ULTIMATE AUTOFARM LOADED',
    Text = 'Invisibility + Apple Autofarm Ready!',
    Duration = 5,
})
_Players.PlayerRemoving:Connect(function(p235)
    if p235 == _LocalPlayer then
        u140()
        u76()
        u111()
        u119()

        if u19 then
            u19:Destroy()
        end
        if _ScreenGui then
            _ScreenGui:Destroy()
        end
        if u18 then
            u18:Destroy()
        end
        if u20 then
            u20:Disconnect()

            u20 = nil
        end
        if u26 then
            u26:Disconnect()

            u26 = nil
        end
        if u23 then
            u23:Disconnect()

            u23 = nil
        end
    end
end)

local _ShopGrid = workspace.A_MAP.Infrastructure.Facility.UndergroundFacility.ShopGrid

if _ShopGrid then
    local v237 = _ShopGrid:GetChildren()
    local v238, v239, v240 = ipairs(v237)

    while true do
        local v241

        v240, v241 = v238(v239, v240)

        if v240 == nil then
            break
        end
        if v241.Name == 'BowlOfTomatos' then
            v241:Destroy()
        end
    end
end
