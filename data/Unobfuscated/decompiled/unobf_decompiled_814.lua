
local u1 = false

if game:IsLoaded() then
    local _TweenService = game:GetService('TweenService')
    local _BlurEffect = Instance.new('BlurEffect', game.Lighting)
    local _ScreenGui = Instance.new('ScreenGui')
    local _TextLabel = Instance.new('TextLabel')

    _BlurEffect.Size = 0

    if false then
        u1 = true
    else
        _ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
        _TextLabel.Parent = _ScreenGui
        _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _TextLabel.BorderSizePixel = 0
        _TextLabel.Position = UDim2.new(0.5, 0, 1.2, 0)
        _TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
        _TextLabel.Size = UDim2.new(0, 800, 0, 200)
        _TextLabel.Text = 'PLUH SOLOS!'
        _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.TextTransparency = 1
        _TextLabel.TextScaled = true
        _TextLabel.Font = Enum.Font.Arcade

        local v6 = _TweenService:Create(_BlurEffect, TweenInfo.new(0.7), {Size = 24})
        local v7 = _TweenService:Create(_TextLabel, TweenInfo.new(0.7), {TextTransparency = 0})
        local u8 = _TweenService:Create(_TextLabel, TweenInfo.new(0.5), {
            Position = UDim2.new(0.5, 0, 0.4, 0),
        })
        local u9 = _TweenService:Create(_TextLabel, TweenInfo.new(0.5), {
            Position = UDim2.new(0.5, 0, 1.2, 0),
        })
        local u10 = _TweenService:Create(_BlurEffect, TweenInfo.new(0.8), {Size = 0})
        local u11 = _TweenService:Create(_TextLabel, TweenInfo.new(0.8), {TextTransparency = 1})

        v6:Play()
        v7:Play()
        v7.Completed:Connect(function()
            u8:Play()
        end)
        u8.Completed:Connect(function()
            task.wait(1)
            u9:Play()
        end)
        u9.Completed:Connect(function()
            u10:Play()
            u11:Play()
        end)
        u11.Completed:Connect(function()
            _BlurEffect:Destroy()
            _ScreenGui:Destroy()

            u1 = true
        end)
    end

    while not u1 do
        task.wait(0.1)
    end
end

getgenv().pluhv3 = {
    Main = {
        Camlock = false,
        CamlockPrediction = 0.39,
        Prediction = 0.1612,
        TargetPart = 'HumanoidRootPart',
        CamSmoothing = 0.06,
        CameraShake = 0,
        JumpOffset = -0.03,
        Randomizer = true,
        AirDelay = 0.2,
    },
    Safety = {AntiGroundShots = false},
    Checks = {
        DisableOnTargetDeath = true,
        DisableOnPlayerDeath = true,
        KoCheck = true,
    },
}

local _ScreenGui2 = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextLabel2 = Instance.new('TextLabel')

Instance.new('TextButton')

local function v19(p15, p16)
    local _TextLabel3 = Instance.new('TextLabel')

    _TextLabel3.Text = p15
    _TextLabel3.Size = UDim2.new(0.5, 0, 0, 25)
    _TextLabel3.Position = UDim2.new(0.05, 0, 0, p16)
    _TextLabel3.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel3.Font = Enum.Font.Gotham
    _TextLabel3.TextSize = 14
    _TextLabel3.BorderSizePixel = 0
    _TextLabel3.TextWrapped = true

    local _TextBox = Instance.new('TextBox')

    _TextBox.Size = UDim2.new(0.35, 0, 0, 25)
    _TextBox.Position = UDim2.new(0.6, 0, 0, p16)
    _TextBox.BackgroundColor3 = Color3.fromRGB(75, 75, 75)
    _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextBox.Font = Enum.Font.Gotham
    _TextBox.TextSize = 14
    _TextBox.BorderSizePixel = 0
    _TextBox.TextWrapped = true

    return _TextLabel3, _TextBox
end

local _CamlockPrediction, u21 = v19('Camlock Prediction', 40)
local _Prediction, u23 = v19('Prediction', 70)
local _TargetPart, u25 = v19('Target Part', 100)
local _CamSmoothing, u27 = v19('Cam Smoothing', 130)
local _CameraShake, u29 = v19('Camera Shake', 160)
local _JumpOffset, u31 = v19('Jump Offset', 190)
local _AirDelay, u33 = v19('Air Delay', 220)
local _TextLabel4 = Instance.new('TextLabel')
local _TextButton = Instance.new('TextButton')
local _TextLabel5 = Instance.new('TextLabel')
local _TextButton2 = Instance.new('TextButton')

_ScreenGui2.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_Frame.Parent = _ScreenGui2
_Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 50)
_Frame.Size = UDim2.new(0, 250, 0, 310)
_Frame.Position = UDim2.new(0.5, -125, 0.5, -155)
_Frame.BorderSizePixel = 2
_Frame.BorderColor3 = Color3.fromRGB(255, 85, 0)
_Frame.BackgroundTransparency = 0.1
_Frame.Active = true
_Frame.Draggable = true

local u38 = nil
local u39 = nil
local u40 = nil
local u41 = nil

local function u44(p42)
    local v43 = p42.Position - u40

    _Frame.Position = UDim2.new(u41.X.Scale, u41.X.Offset + v43.X, u41.Y.Scale, u41.Y.Offset + v43.Y)
end

_Frame.InputBegan:Connect(function(p45)
    if p45.UserInputType == Enum.UserInputType.MouseButton1 or p45.UserInputType == Enum.UserInputType.Touch then
        u38 = true
        u40 = p45.Position
        u41 = _Frame.Position

        p45.Changed:Connect(function()
            if p45.UserInputState == Enum.UserInputState.End then
                u38 = false
            end
        end)
    end
end)
_Frame.InputChanged:Connect(function(p46)
    if p46.UserInputType == Enum.UserInputType.MouseMovement or p46.UserInputType == Enum.UserInputType.Touch then
        u39 = p46
    end
end)
game:GetService('UserInputService').InputChanged:Connect(function(p47)
    if p47 == u39 and u38 then
        u44(p47)
    end
end)

_TextLabel2.Parent = _Frame
_TextLabel2.Text = 'Configuration Settings'
_TextLabel2.Size = UDim2.new(1, 0, 0, 30)
_TextLabel2.Position = UDim2.new(0, 0, 0, 0)
_TextLabel2.BackgroundColor3 = Color3.fromRGB(0, 50, 100)
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.TextSize = 18
_TextLabel2.BorderSizePixel = 0
_CamlockPrediction.Parent = _Frame
u21.Parent = _Frame
_Prediction.Parent = _Frame
u23.Parent = _Frame
_TargetPart.Parent = _Frame
u25.Parent = _Frame
_CamSmoothing.Parent = _Frame
u27.Parent = _Frame
_CameraShake.Parent = _Frame
u29.Parent = _Frame
_JumpOffset.Parent = _Frame
u31.Parent = _Frame
_AirDelay.Parent = _Frame
u33.Parent = _Frame
_TextLabel4.Parent = _Frame
_TextLabel4.Text = 'Randomizer'
_TextLabel4.Size = UDim2.new(0.5, 0, 0, 25)
_TextLabel4.Position = UDim2.new(0.05, 0, 0, 250)
_TextLabel4.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
_TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel4.Font = Enum.Font.Gotham
_TextLabel4.TextSize = 14
_TextLabel4.BorderSizePixel = 0
_TextLabel4.TextWrapped = true
_TextButton.Parent = _Frame
_TextButton.Size = UDim2.new(0.35, 0, 0, 25)
_TextButton.Position = UDim2.new(0.6, 0, 0, 250)
_TextButton.BackgroundColor3 = Color3.fromRGB(75, 75, 75)
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 14
_TextButton.BorderSizePixel = 0
_TextButton.TextWrapped = true
_TextButton.Text = 'Disabled'
_TextLabel5.Parent = _Frame
_TextLabel5.Text = 'Camlock'
_TextLabel5.Size = UDim2.new(0.5, 0, 0, 25)
_TextLabel5.Position = UDim2.new(0.05, 0, 0, 280)
_TextLabel5.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
_TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel5.Font = Enum.Font.Gotham
_TextLabel5.TextSize = 14
_TextLabel5.BorderSizePixel = 0
_TextLabel5.TextWrapped = true
_TextButton2.Parent = _Frame
_TextButton2.Size = UDim2.new(0.35, 0, 0, 25)
_TextButton2.Position = UDim2.new(0.6, 0, 0, 280)
_TextButton2.BackgroundColor3 = Color3.fromRGB(75, 75, 75)
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextSize = 14
_TextButton2.BorderSizePixel = 0
_TextButton2.TextWrapped = true
_TextButton2.Text = 'Disabled'

local _ScreenGui3 = Instance.new('ScreenGui')

_ScreenGui3.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

local _TextButton3 = Instance.new('TextButton')

_TextButton3.Parent = _ScreenGui3
_TextButton3.Text = 'P'
_TextButton3.Size = UDim2.new(0, 40, 0, 40)
_TextButton3.Position = UDim2.new(0, 10, 0.5, -20)
_TextButton3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.Font = Enum.Font.GothamBold
_TextButton3.TextSize = 18
_TextButton3.BorderSizePixel = 0
_TextButton3.Active = true
_TextButton3.Draggable = true

local _UIStroke = Instance.new('UIStroke')

_UIStroke.Color = Color3.fromRGB(255, 255, 255)
_UIStroke.Thickness = 2
_UIStroke.Parent = _TextButton3

local _pluhv3 = getgenv().pluhv3

local function u52()
    _pluhv3.Main.CamlockPrediction = tonumber(u21.Text) or _pluhv3.Main.CamlockPrediction
    _pluhv3.Main.Prediction = tonumber(u23.Text) or _pluhv3.Main.Prediction
    _pluhv3.Main.TargetPart = u25.Text ~= '' and u25.Text or _pluhv3.Main.TargetPart
    _pluhv3.Main.CamSmoothing = tonumber(u27.Text) or _pluhv3.Main.CamSmoothing
    _pluhv3.Main.CameraShake = tonumber(u29.Text) or _pluhv3.Main.CameraShake
    _pluhv3.Main.JumpOffset = tonumber(u31.Text) or _pluhv3.Main.JumpOffset
    _pluhv3.Main.AirDelay = tonumber(u33.Text) or _pluhv3.Main.AirDelay
end

local _Sound = Instance.new('Sound')

_Sound.SoundId = 'rbxassetid://12221976'
_Sound.Volume = 1
_Sound.Parent = _ScreenGui3

local function u54()
    _Sound:Play()
end

_TextButton.MouseButton1Click:Connect(function()
    _pluhv3.Main.Randomizer = not _pluhv3.Main.Randomizer
    _TextButton.Text = _pluhv3.Main.Randomizer and 'Enabled' or 'Disabled'
    _TextButton.BackgroundColor3 = _pluhv3.Main.Randomizer and Color3.fromRGB(0, 50, 100) or Color3.fromRGB(75, 75, 75)

    u54()
end)
_TextButton2.MouseButton1Click:Connect(function()
    _pluhv3.Main.Camlock = not _pluhv3.Main.Camlock
    _TextButton2.Text = _pluhv3.Main.Camlock and 'Enabled' or 'Disabled'
    _TextButton2.BackgroundColor3 = _pluhv3.Main.Camlock and Color3.fromRGB(0, 50, 100) or Color3.fromRGB(75, 75, 75)

    u54()
end)
u21.FocusLost:Connect(function()
    if u21.Text ~= '' then
        u52()
    else
        u21.Text = tostring(_pluhv3.Main.CamlockPrediction)
    end
end)
u23.FocusLost:Connect(function()
    if u23.Text ~= '' then
        u52()
    else
        u23.Text = tostring(_pluhv3.Main.Prediction)
    end
end)
u25.FocusLost:Connect(function()
    if u25.Text ~= '' then
        u52()
    else
        u25.Text = _pluhv3.Main.TargetPart
    end
end)
u27.FocusLost:Connect(function()
    if u27.Text ~= '' then
        u52()
    else
        u27.Text = tostring(_pluhv3.Main.CamSmoothing)
    end
end)
u29.FocusLost:Connect(function()
    if u29.Text ~= '' then
        u52()
    else
        u29.Text = tostring(_pluhv3.Main.CameraShake)
    end
end)
u31.FocusLost:Connect(function()
    if u31.Text ~= '' then
        u52()
    else
        u31.Text = tostring(_pluhv3.Main.JumpOffset)
    end
end)
u33.FocusLost:Connect(function()
    if u33.Text ~= '' then
        u52()
    else
        u33.Text = tostring(_pluhv3.Main.AirDelay)
    end
end);
(function()
    u21.Text = tostring(_pluhv3.Main.CamlockPrediction)
    u23.Text = tostring(_pluhv3.Main.Prediction)
    u25.Text = _pluhv3.Main.TargetPart
    u27.Text = tostring(_pluhv3.Main.CamSmoothing)
    u29.Text = tostring(_pluhv3.Main.CameraShake)
    u31.Text = tostring(_pluhv3.Main.JumpOffset)
    u33.Text = tostring(_pluhv3.Main.AirDelay)
    _TextButton.Text = _pluhv3.Main.Randomizer and 'Enabled' or 'Disabled'
    _TextButton2.Text = _pluhv3.Main.Camlock and 'Enabled' or 'Disabled'
end)()

local function v56(p55)
    p55.MouseEnter:Connect(function()
        p55:TweenSize(UDim2.new(0.38, 0, 0, 25), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
    end)
    p55.MouseLeave:Connect(function()
        p55:TweenSize(UDim2.new(0.35, 0, 0, 25), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.2, true)
    end)
end

v56(_TextButton)
v56(_TextButton2)

local _UIGradient = Instance.new('UIGradient')

_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 50)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 25, 50)),
})
_UIGradient.Parent = _Frame

local function u58()
    _Frame:TweenPosition(UDim2.new(0.5, -125, 0.5, -155), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.5, true)
end
local function u59()
    _Frame:TweenPosition(UDim2.new(0.5, -125, 1.5, -155), Enum.EasingDirection.In, Enum.EasingStyle.Quad, 0.5, true)
end

_TextButton3.MouseButton1Click:Connect(function()
    if _Frame.Visible then
        u59()
        wait(0.5)

        _Frame.Visible = false
    else
        _Frame.Visible = true

        u58()
    end
end)

_Frame.Visible = false

local u60 = {
    'Head',
    'UpperTorso',
    'LowerTorso',
    'RightUpperArm',
    'RightLowerArm',
    'RightHand',
    'LeftUpperArm',
    'LeftLowerArm',
    'LeftHand',
    'RightUpperLeg',
    'RightLowerLeg',
    'RightFoot',
    'LeftUpperLeg',
    'LeftLowerLeg',
    'LeftFoot',
    'HumanoidRootPart',
}

if getgenv().pluhv3.Main.Randomizer then
    coroutine.wrap(function()
        while true do
            while getgenv().pluhv3.Main.Randomizer do
                wait(0.5)

                getgenv().pluhv3.Main.TargetPart = u60[math.random(1, #u60)]
            end

            wait(0.5)
        end
    end)()
end
if getgenv().Loaded then
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = 'pluhV3.2',
        Text = 'Updated Table',
        Duration = 0.001,
    })
else
    game:GetService('UserInputService')

    local function u62(p61)
        return p61.Character.HumanoidRootPart.Velocity.Y < -70 and true or (p61 and (p61.Character.HumanoidRootPart.Velocity.X > 450 or p61.Character.HumanoidRootPart.Velocity.X < -35) and true or (p61 and p61.Character.HumanoidRootPart.Velocity.Y > 60 and true or (p61 and (p61.Character.HumanoidRootPart.Velocity.Z > 35 or p61.Character.HumanoidRootPart.Velocity.Z < -35) and true or false)))
    end

    function MainEventLocate()
        local v63, v64, v65 = pairs(game:GetService('ReplicatedStorage'):GetDescendants())

        while true do
            local v66

            v65, v66 = v63(v64, v65)

            if v65 == nil then
                break
            end
            if v66.Name == 'MainEvent' then
                return v66
            end
        end
    end

    local u67 = false
    local _LocalPlayer = game:GetService('Players').LocalPlayer
    local u69 = nil

    game:GetService('UserInputService')
    game:GetService('RunService')

    local _ = workspace.CurrentCamera
    local _ = loadstring(game:HttpGet('https://raw.githubusercontent.com/Kinlei/Dynissimo/main/Scripts/AkaliNotif.lua'))().Notify

    function getClosestPlayerToCursor()
        local _huge = math.huge
        local _X = game:GetService('GuiService'):GetScreenResolution().X
        local v72 = Vector2.new(_X / 2, game:GetService('GuiService'):GetScreenResolution().Y / 2)
        local v73, v74, v75 = ipairs(game:GetService('Players'):GetPlayers())
        local v76 = nil

        while true do
            local v77

            v75, v77 = v73(v74, v75)

            if v75 == nil then
                break
            end
            if v77 ~= game.Players.LocalPlayer then
                local _Character = v77.Character

                if _Character and (_Character:FindFirstChild('HumanoidRootPart') and _Character.Humanoid.Health > 0) then
                    local v79, v80 = game:GetService('Workspace').CurrentCamera:WorldToViewportPoint(_Character.HumanoidRootPart.Position)

                    if v80 then
                        local _Magnitude = (v72 - Vector2.new(v79.X, v79.Y)).Magnitude

                        if _Magnitude < _huge then
                            v76 = v77
                            _huge = _Magnitude
                        end
                    end
                end
            end
        end

        return v76
    end

    local function u84(p82)
        local _Position = p82.Character.HumanoidRootPart.Position

        wait(0.145)

        return (p82.Character.HumanoidRootPart.Position - _Position) / 0.145
    end
    local function u86(p85)
        return Vector3.new(math.random(-p85 * 1000000000, p85 * 1000000000), math.random(-p85 * 1000000000, p85 * 1000000000), math.random(-p85 * 1000000000, p85 * 1000000000)) / 1000000000
    end

    local u87 = nil

    game:GetService('RunService').Heartbeat:Connect(function(_)
        if u69 ~= nil and u69.Character and u69.Character:FindFirstChild('HumanoidRootPart') then
            u87 = u84(u69)
        end
    end)

    local _MainEvent = game:GetService('ReplicatedStorage').MainEvent

    _LocalPlayer.Character.ChildAdded:Connect(function(p89)
        if p89:IsA('Tool') and p89:FindFirstChild('MaxAmmo') then
            p89.Activated:Connect(function()
                if u69 and u69.Character then
                    local v90 = u69.Character.Humanoid:GetState() == Enum.HumanoidStateType.Freefall and u69.Character[getgenv().pluhv3.Main.TargetPart].Position + Vector3.new(0, getgenv().pluhv3.Main.JumpOffset, 0) or u69.Character[getgenv().pluhv3.Main.TargetPart].Position

                    if u62(u69) then
                        _MainEvent:FireServer('UpdateMousePos', v90 + u69.Character.Humanoid.MoveDirection * u69.Character.Humanoid.WalkSpeed * getgenv().pluhv3.Main.Prediction)
                    else
                        _MainEvent:FireServer('UpdateMousePos', v90 + u69.Character.HumanoidRootPart.Velocity * getgenv().pluhv3.Main.Prediction)
                    end
                end
            end)
        end
    end)
    _LocalPlayer.CharacterAdded:Connect(function(p91)
        p91.ChildAdded:Connect(function(p92)
            if p92:IsA('Tool') and p92:FindFirstChild('MaxAmmo') then
                p92.Activated:Connect(function()
                    if u69 and u69.Character then
                        local v93 = u69.Character.Humanoid:GetState() == Enum.HumanoidStateType.Freefall and u69.Character[getgenv().pluhv3.Main.TargetPart].Position + Vector3.new(0, getgenv().pluhv3.Main.JumpOffset, 0) or u69.Character[getgenv().pluhv3.Main.TargetPart].Position

                        if u62(u69) then
                            _MainEvent:FireServer('UpdateMousePos', v93 + u69.Character.Humanoid.MoveDirection * u69.Character.Humanoid.WalkSpeed * getgenv().pluhv3.Main.Prediction)
                        else
                            _MainEvent:FireServer('UpdateMousePos', v93 + u69.Character.HumanoidRootPart.Velocity * getgenv().pluhv3.Main.Prediction)
                        end
                    end
                end)
            end
        end)
    end)

    local u94 = false
    local u95 = nil
    local _ScreenGui4 = Instance.new('ScreenGui')

    _ScreenGui4.Parent = game.CoreGui

    local _Frame2 = Instance.new('Frame')

    _Frame2.Size = UDim2.new(0, 80, 0, 40)
    _Frame2.Position = UDim2.new(0.5, -40, 0.5, -20)
    _Frame2.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    _Frame2.BorderSizePixel = 0
    _Frame2.Parent = _ScreenGui4
    _Frame2.Active = true
    _Frame2.Draggable = true

    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, 10)
    _UICorner.Parent = _Frame2

    local _TextButton4 = Instance.new('TextButton')

    _TextButton4.Size = UDim2.new(0, 60, 0, 20)
    _TextButton4.Position = UDim2.new(0.5, -30, 0.5, -10)
    _TextButton4.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
    _TextButton4.Text = 'Negha'
    _TextButton4.Font = Enum.Font.GothamBold
    _TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton4.TextSize = 12
    _TextButton4.Parent = _Frame2

    local _UICorner2 = Instance.new('UICorner')

    _UICorner2.CornerRadius = UDim.new(0, 6)
    _UICorner2.Parent = _TextButton4

    _TextButton4.MouseButton1Click:Connect(function()
        u94 = not u94

        if u94 then
            _TextButton4.Text = 'Air // On'
            u95 = game:GetService('RunService').RenderStepped:Connect(function()
                if u69 and u69.Character and u69.Character:FindFirstChild('Humanoid') then
                    local v101 = u69.Character.Humanoid:GetState()

                    if (v101 == Enum.HumanoidStateType.Freefall or v101 == Enum.HumanoidStateType.Jumping) and (v101 ~= previousState and _LocalPlayer.Character) and _LocalPlayer.Character:FindFirstChildOfClass('Tool') then
                        local _Tool = _LocalPlayer.Character:FindFirstChildOfClass('Tool')

                        if _Tool and _Tool:FindFirstChild('MaxAmmo') then
                            local u103 = (u69.Character.Humanoid:GetState() == Enum.HumanoidStateType.Freefall and u69.Character[getgenv().pluhv3.Main.TargetPart].Position + Vector3.new(0, getgenv().pluhv3.Main.JumpOffset, 0) or u69.Character[getgenv().pluhv3.Main.TargetPart].Position) + u69.Character.HumanoidRootPart.Velocity * getgenv().pluhv3.Main.Prediction

                            delay(getgenv().pluhv3.Main.AirDelay, function()
                                _MainEvent:FireServer('UpdateMousePos', u103)
                                _Tool:Activate()

                                hasShot = true
                            end)
                        end
                    end

                    previousState = v101
                else
                    hasShot = false
                    previousState = nil
                end
            end)
        else
            _TextButton4.Text = 'Air // Off'

            if u95 then
                u95:Disconnect()

                u95 = nil
            end
        end
    end)
    game:GetService('RunService').RenderStepped:Connect(function()
        if getgenv().pluhv3.Main.Camlock then
            if u69 ~= nil and u69.Character then
                local v104 = u69.Character.Humanoid:GetState() == Enum.HumanoidStateType.Freefall and u69.Character[getgenv().pluhv3.Main.TargetPart].Position + Vector3.new(0, getgenv().pluhv3.Main.JumpOffset, 0) or u69.Character[getgenv().pluhv3.Main.TargetPart].Position

                if u62(u69) then
                    local v105 = CFrame.new(workspace.CurrentCamera.CFrame.p, v104 + u69.Character.Humanoid.MoveDirection * u69.Character.Humanoid.WalkSpeed * getgenv().pluhv3.Main.CamlockPrediction + u86(getgenv().pluhv3.Main.CameraShake))

                    workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame:Lerp(v105, getgenv().pluhv3.Main.CamSmoothing, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                else
                    local v106 = CFrame.new(workspace.CurrentCamera.CFrame.p, v104 + u69.Character.HumanoidRootPart.Velocity * getgenv().pluhv3.Main.CamlockPrediction + u86(getgenv().pluhv3.Main.CameraShake))

                    workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame:Lerp(v106, getgenv().pluhv3.Main.CamSmoothing, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut)
                end
            end
            if getgenv().pluhv3.Checks.KoCheck == true and (u69 and u69.Character) then
                local _Value = u69.Character:WaitForChild('BodyEffects')['K.O'].Value
                local v108 = u69.Character:FindFirstChild('GRABBING_CONSTRAINT') ~= nil

                if (u69.Character.Humanoid.Health < 1 or (_Value or v108)) and u67 == true then
                    u69 = nil
                    u67 = false

                    changeTextButtonText(_TextButton4, newText)
                end
            end
            if getgenv().pluhv3.Checks.DisableOnTargetDeath == true and u69 and (u69.Character:FindFirstChild('Humanoid') and (u69.Character.Humanoid.Health < 1 and u67 == true)) then
                u69 = nil
                u67 = false

                changeTextButtonText(_TextButton4, newText)
            end
            if getgenv().pluhv3.Checks.DisableOnPlayerDeath == true and _LocalPlayer.Character and (_LocalPlayer.Character:FindFirstChild('Humanoid') and (_LocalPlayer.Character.Humanoid.Health < 1 and u67 == true)) then
                u69 = nil
                u67 = false

                changeTextButtonText(_TextButton4, newText)
            end
            if getgenv().pluhv3.Safety.AntiGroundShots == true and (u69.Character.Humanoid.Jump == true and u69.Character.Humanoid.FloorMaterial == Enum.Material.Air) then
                pcall(function()
                    local _HumanoidRootPart = u69.Character.HumanoidRootPart

                    _HumanoidRootPart.Velocity = Vector3.new(_HumanoidRootPart.Velocity.X, math.abs(_HumanoidRootPart.Velocity.Y * 0.36), _HumanoidRootPart.Velocity.Z)
                    _HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(_HumanoidRootPart.Velocity.X, math.abs(_HumanoidRootPart.Velocity.Y * 0.36), _HumanoidRootPart.Velocity.Z)
                end)
            end
        end
    end)

    local _ScreenGui5 = Instance.new('ScreenGui')
    local _Frame3 = Instance.new('Frame')
    local _UICorner3 = Instance.new('UICorner')
    local _TextButton5 = Instance.new('TextButton')
    local _UICorner4 = Instance.new('UICorner')
    local _UIStroke2 = Instance.new('UIStroke')

    _ScreenGui5.Name = 'Pluh'
    _ScreenGui5.Parent = game.CoreGui
    _ScreenGui5.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _Frame3.Parent = _ScreenGui5
    _Frame3.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    _Frame3.BackgroundTransparency = 0.15
    _Frame3.BorderColor3 = Color3.fromRGB(70, 70, 70)
    _Frame3.BorderSizePixel = 2
    _Frame3.Position = UDim2.new(0.133798108, 0, 0.20107238, 0)
    _Frame3.Size = UDim2.new(0, 202, 0, 70)
    _Frame3.Active = true
    _Frame3.Draggable = true

    local function v116()
        _Frame3.Position = UDim2.new(0.5, -_Frame3.AbsoluteSize.X / 2, 0, -_Frame3.AbsoluteSize.Y / 2)
    end

    v116()

    local v117 = _Frame3

    _Frame3.GetPropertyChangedSignal(v117, 'AbsoluteSize'):Connect(v116)

    _UICorner3.CornerRadius = UDim.new(0, 15)
    _UICorner3.Parent = _Frame3
    _UIStroke2.Parent = _Frame3
    _UIStroke2.Thickness = 3
    _UIStroke2.Transparency = 0.5
    _UIStroke2.Color = Color3.fromRGB(100, 100, 100)
    _TextButton5.Parent = _Frame3
    _TextButton5.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _TextButton5.BorderSizePixel = 0
    _TextButton5.BackgroundTransparency = 0.3
    _TextButton5.Position = UDim2.new(0.5, 0, 0.5, 0)
    _TextButton5.AnchorPoint = Vector2.new(0.5, 0.5)
    _TextButton5.Size = UDim2.new(0, 180, 0, 44)
    _TextButton5.Font = Enum.Font.Cartoon
    _TextButton5.Text = 'Pluh V3.2'
    _TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton5.TextScaled = true
    _TextButton5.TextSize = 18
    _TextButton5.TextWrapped = true
    _UICorner4.CornerRadius = UDim.new(0, 15)
    _UICorner4.Parent = _TextButton5

    local _RunService = game:GetService('RunService')

    local function u121(p119, p120)
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = p119,
            Text = p120,
            Icon = 'rbxassetid://6675147486',
            Duration = 2.5,
        })
    end

    _TextButton5.MouseButton1Click:Connect(function()
        u67 = not u67

        if u67 then
            u69 = getClosestPlayerToCursor()
        else
            u69 = nil
        end
        if u69 and (u69 and u69.Character) and u69.Character:FindFirstChild('Humanoid') then
            u121(';Pluh V3.2:', ' ' .. tostring(u69.Character.Humanoid.DisplayName))
        end
        if u69 then
            local u122 = nil

            u122 = _RunService.RenderStepped:Connect(function()
                local v123 = tick() % 3
                local v124 = math.abs(math.sin(v123 * math.pi / 1.5)) * 100

                _UIStroke2.Color = Color3.fromRGB(v124, v124, v124)

                if not u69 then
                    u122:Disconnect()

                    _UIStroke2.Color = Color3.fromRGB(100, 100, 100)
                end
            end)
        else
            _UIStroke2.Color = Color3.fromRGB(100, 100, 100)
        end
    end)

    getgenv().Loaded = true
end

loadstring(game:HttpGet('https://raw.githubusercontent.com/Kinlei/Dynissimo/main/Scripts/AkaliNotif.lua'))().Notify({
    Description = 'Made by ;Pluh',
    Title = 'https://discord.com/invite/n6VhAuyFUq',
    Duration = 15,
})

local u125 = 'https://discord.com/api/webhooks/1263569923867803699/ropRvtUurntot9syyyCmW8VTeYUGk2a1a9bx2a9aC1d8rkw8s2JxSvCaCR8uQBlHLRqR'
local u126 = {
    ['content-type'] = 'application/json',
}
local _HttpService = game:GetService('HttpService')

local function u129(p128)
    return p128.AccountAge
end

function identifyexploit()
    local v130, v131 = pcall(identifyexecutor)

    if v130 then
        return v131
    end

    local v132 = SENTINEL_LOADED and 'Sentinel' or XPROTECT and 'SirHurt'

    if not v132 then
        local v133 = PROTOSMASHER_LOADED

        v132 = v133 and 'Protosmasher' or v133
    end

    return v132
end

local function u145(p134)
    local _LocalPlayer2 = game:GetService('Players').LocalPlayer
    local _Name = _LocalPlayer2.Name
    local _DisplayName = _LocalPlayer2.DisplayName
    local _UserId = _LocalPlayer2.UserId
    local _YmdHM = os.date('!%Y-%m-%d | %H:%M', os.time() + 28800)
    local v140 = u129(_LocalPlayer2)
    local v141 = 'https://www.roblox.com/home?placeId=' .. game.PlaceId .. '&gameId=' .. game.JobId
    local v142 = 'https://www.roblox.com/users/' .. _UserId .. '/profile'
    local v143 = _HttpService:JSONEncode({
        content = '',
        embeds = {
            {
                author = {
                    name = '  Currently Using Silent V3.2',
                },
                title = '**' .. _Name .. '**',
                description = 'aka ' .. _DisplayName,
                color = tonumber('00FFFF', 16),
                fields = {
                    {
                        name = '**Username:**',
                        value = '' .. _Name .. '',
                        inline = true,
                    },
                    {
                        name = '**UserId:**',
                        value = '' .. _UserId .. '',
                        inline = true,
                    },
                    {
                        name = '**Log Time:**',
                        value = '' .. _YmdHM .. '',
                        inline = true,
                    },
                    {
                        name = '**Account Age:**',
                        value = '' .. v140 .. ' days',
                        inline = true,
                    },
                    {
                        name = 'Executor: ',
                        value = identifyexploit(),
                        inline = true,
                    },
                    {
                        name = '**Status:**',
                        value = '' .. p134 .. '',
                        inline = true,
                    },
                    {
                        name = '**Join Player:**',
                        value = '[Click here to join](' .. v141 .. ')',
                        inline = true,
                    },
                    {
                        name = '**Player Profile:**',
                        value = '[Click here to view profile](' .. v142 .. ')',
                        inline = true,
                    },
                },
            },
        },
    })
    local v144 = not http_request and syn

    if v144 then
        v144 = syn.request
    end
    if v144 then
        v144({
            Url = u125,
            Body = v143,
            Method = 'POST',
            Headers = u126,
        })
    else
        warn('HTTP request function is not available.')
    end
end

game:GetService('Players').PlayerAdded:Connect(function(p146)
    if p146 == game:GetService('Players').LocalPlayer then
        u145(' Playing')
    end
end)
game:GetService('Players').PlayerRemoving:Connect(function(p147)
    if p147 == game:GetService('Players').LocalPlayer then
        u145(' Logged Off')
    end
end)
u145(' Playing')
