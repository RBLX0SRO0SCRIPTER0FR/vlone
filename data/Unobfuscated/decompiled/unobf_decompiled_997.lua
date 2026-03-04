
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _GuiService = game:GetService('GuiService')
local _Workspace = game:GetService('Workspace')
local _CoreGui = game:GetService('CoreGui')
local _TweenService = game:GetService('TweenService')
local _Stats = game:GetService('Stats')
local _LocalPlayer = _Players.LocalPlayer

_LocalPlayer:GetMouse()

local u9 = false
local u10 = 0.1642
local u11 = 'HumanoidRootPart'
local u12 = nil
local u13 = {
    [10] = 0.1287,
    [20] = 0.1312,
    [30] = 0.1312,
    [40] = 0.142,
    [50] = 0.14267,
    [60] = 7.217,
    [70] = 0.1642,
    [80] = 0.1745,
    [90] = 0.1749573,
    [100] = 0.18533,
    [110] = 0.18642271,
    [120] = 0.1966,
    [130] = 0.12057,
    [140] = 0.25,
    [150] = 0.271,
    [160] = 0.2754,
    [170] = 0.28,
    [180] = 0.28291198328,
    [190] = 0.2911,
    [200] = 0.2915,
    [210] = 0.295,
    [220] = 0.3,
    [230] = 0.33,
    [240] = 0.34,
    [250] = 0.3148,
    [260] = 0.4158,
    [270] = 0.4385,
    [280] = 0.44,
    [290] = 0.422,
    [300] = 0.434,
}
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'Ballware'
_ScreenGui.Parent = _CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local _Frame = Instance.new('Frame')

_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
_Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BorderSizePixel = 0
_Frame.Position = UDim2.new(0.5, -75, 0, 50)
_Frame.Size = UDim2.new(0, 150, 0, 150)
_Frame.Active = true
_Frame.Draggable = true
_Frame.Visible = true
Instance.new('UICorner').Parent = _Frame

local _Ballware = _CoreGui:WaitForChild('Ballware')
local _Frame2 = _Ballware:WaitForChild('Frame')
local _ImageButton = Instance.new('ImageButton')

_ImageButton.Parent = _Ballware
_ImageButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
_ImageButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton.Position = UDim2.new(0.5, -15, 0, 10)
_ImageButton.Size = UDim2.new(0, 40, 0, 40)
_ImageButton.Image = 'rbxassetid://18183097463'
_ImageButton.ImageColor3 = Color3.fromRGB(255, 255, 255)
_ImageButton.ImageTransparency = 0
_ImageButton.Active = true
_ImageButton.Draggable = true

local u19 = true

local function v20()
    u19 = not u19
    _Frame2.Visible = u19
end

_ImageButton.MouseButton1Click:Connect(v20)

local _UIGradient = Instance.new('UIGradient')

_UIGradient.Parent = _Frame2
_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(45, 45, 45)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(85, 85, 85)),
})

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Name = 'Logo'
_ImageLabel.Parent = _Frame2
_ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
_ImageLabel.BorderSizePixel = 0
_ImageLabel.Position = UDim2.new(0, 0, 0, 0)
_ImageLabel.Size = UDim2.new(1, 0, 1, 0)
_ImageLabel.Image = 'rbxassetid://18183196007'
_ImageLabel.ImageTransparency = 0
_ImageLabel.ScaleType = Enum.ScaleType.Stretch

local _TextButton = Instance.new('TextButton')

_TextButton.Parent = _Frame2
_TextButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
_TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.BorderSizePixel = 0
_TextButton.Position = UDim2.new(0.5, -50, 0, 30)
_TextButton.Size = UDim2.new(0, 100, 0, 20)
_TextButton.Font = Enum.Font.ArialBold
_TextButton.Text = 'OFF'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextScaled = true
Instance.new('UICorner').Parent = _TextButton

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Name = 'TitleLabel'
_TextLabel.Parent = _Frame2
_TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.BackgroundTransparency = 1
_TextLabel.BorderSizePixel = 0
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.Size = UDim2.new(1, 0, 0, 30)
_TextLabel.Font = Enum.Font.SourceSansBold
_TextLabel.Text = 'Ballware Lock'
_TextLabel.TextColor3 = Color3.fromRGB(192, 192, 192)
_TextLabel.TextScaled = true

local _UIGradient2 = Instance.new('UIGradient')

_UIGradient2.Parent = _TextLabel
_UIGradient2.Rotation = 45
_UIGradient2.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(192, 192, 192)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 255)),
})
_UIGradient2.Offset = Vector2.new(-1, 0);

(function()
    _TweenService:Create(_UIGradient2, TweenInfo.new(2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut, -1, true), {
        Offset = Vector2.new(1, 0),
    }):Play()
end)()

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Parent = _Frame2
_TextButton2.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
_TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.BorderSizePixel = 0
_TextButton2.Position = UDim2.new(0.5, -50, 0, 105)
_TextButton2.Size = UDim2.new(0, 100, 0, 20)
_TextButton2.Font = Enum.Font.ArialBold
_TextButton2.Text = 'Auto Stomp OFF'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.TextScaled = true
Instance.new('UICorner').Parent = _TextButton2

_TextButton2.MouseButton1Click:Connect(function()
    _G.Toggle = not _G.Toggle

    if _G.Toggle then
        _TextButton2.Text = 'Auto Stomp ON'

        while _G.Toggle do
            wait()
            game.ReplicatedStorage.MainEvent:FireServer('Stomp')
        end
    else
        _TextButton2.Text = 'Auto Stomp OFF'
    end
end)

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Parent = _Frame2
_TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.BorderSizePixel = 0
_TextLabel2.Position = UDim2.new(0, 0, 0, 220)
_TextLabel2.Size = UDim2.new(1, 0, 0, 20)
_TextLabel2.Font = Enum.Font.ArialBold
_TextLabel2.Text = 'FPS: 0 | Ping: 0 ms'
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextScaled = true
_TextLabel2.TextWrapped = true

local u28 = tick()
local u29 = 0
local u30 = 60

_RunService.RenderStepped:Connect(function()
    u29 = u29 + 1

    if tick() - u28 >= 1 then
        u30 = u29
        u28 = tick()
        u29 = 0
    end

    local v31 = math.floor(_Stats.Network.ServerStatsItem['Data Ping']:GetValue())

    _TextLabel2.Text = ('FPS: %s | Ping: %s ms'):format(u30, v31)

    local v32, v33, v34 = pairs(u13)
    local v35 = nil

    while true do
        v34 = v32(v33, v34)

        if v34 == nil then
            break
        end
        if v35 == nil or math.abs(v31 - v34) < math.abs(v31 - v35) then
            v35 = v34
        end
    end

    if v35 then
        u10 = u13[v35]
    end
end)

local _TextButton3 = Instance.new('TextButton')

_TextButton3.Parent = _Frame2
_TextButton3.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
_TextButton3.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton3.BorderSizePixel = 0
_TextButton3.Position = UDim2.new(0.5, -50, 0, 175)
_TextButton3.Size = UDim2.new(0, 100, 0, 20)
_TextButton3.Font = Enum.Font.ArialBold
_TextButton3.Text = 'Resolver OFF'
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.TextScaled = true
Instance.new('UICorner').Parent = _TextButton3

local u37 = nil
local _RunService2 = game:GetService('RunService')
local u39 = nil

local function v45()
    _G.Toggle = not _G.Toggle

    if _G.Toggle then
        _TextButton3.Text = 'Resolver ON'
        u39 = _RunService2.Heartbeat:Connect(function()
            pcall(function()
                local v40, v41, v42 = pairs(game.Players:GetChildren())

                while true do
                    local v43

                    v42, v43 = v40(v41, v42)

                    if v42 == nil then
                        break
                    end
                    if v43 ~= game.Players.LocalPlayer then
                        local _Character = v43.Character

                        if _Character then
                            _Character = v43.Character:FindFirstChild('HumanoidRootPart')
                        end

                        u37 = _Character

                        if u37 then
                            u37.Velocity = Vector3.new(u37.Velocity.X, 0, u37.Velocity.Z)
                        end
                    end
                end
            end)
        end)
    else
        _TextButton3.Text = 'Resolver OFF'

        if u39 then
            u39:Disconnect()
        end
    end
end

_TextButton3.MouseButton1Click:Connect(v45)

local _TextButton4 = Instance.new('TextButton')

_TextButton4.Parent = _Frame2
_TextButton4.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
_TextButton4.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton4.BorderSizePixel = 0
_TextButton4.Position = UDim2.new(0.5, -50, 0, 200)
_TextButton4.Size = UDim2.new(0, 100, 0, 20)
_TextButton4.Font = Enum.Font.ArialBold
_TextButton4.Text = 'Anti Lock OFF'
_TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton4.TextScaled = true
Instance.new('UICorner').Parent = _TextButton4
getgenv().minMax = 27
getgenv().aboveValue = -100
getgenv().backwardsAA = true
getgenv().aboveAA = true
getgenv().stillAA = false
getgenv().visibleAA = true

if Inj ~= true then
    Inj = true

    game:GetService('UserInputService')

    local u47 = true
    local _Part = Instance.new('Part')

    _Part.Anchored = true
    _Part.Size = Vector3.new(0.5, 0.5, 0.5)
    _Part.Color = Color3.new(0.72549, 1, 0.854902)
    _Part.Transparency = 1
    _Part.CanCollide = false
    _Part.Name = 'anti'

    function ran(p49, p50)
        return Random.new():NextNumber(p49, p50)
    end

    local u51 = nil

    local function v63()
        _G.AntiLockToggle = not _G.AntiLockToggle

        if _G.AntiLockToggle then
            _TextButton4.Text = 'Anti Lock ON'
            u51 = game:GetService('RunService').Heartbeat:Connect(function()
                local _HumanoidRootPart = game.Players.LocalPlayer.Character.HumanoidRootPart
                local _Velocity = _HumanoidRootPart.Velocity
                local _Magnitude = Vector3.new(_Velocity.X, 0, _Velocity.Z).Magnitude
                local v55 = ran(-2, 2)
                local v56 = 8
                local v57 = _Part
                local v58

                if getgenv().visibleAA ~= true or (u47 ~= true or not _HumanoidRootPart) then
                    v58 = nil
                else
                    v58 = _HumanoidRootPart
                end

                v57.Parent = v58

                if u47 then
                    local v59 = getgenv().aboveAA ~= true and 0 or (getgenv().aboveValue + v55 or 0)
                    local v60 = Vector3.new(math.clamp((getgenv().backwardsAA == true and -_Velocity.X or _Velocity.X) * v56, -getgenv().minMax, getgenv().minMax) + v55, v59, math.clamp((getgenv().backwardsAA == true and -_Velocity.Z or _Velocity.Z) * v56, -getgenv().minMax, getgenv().minMax) + v55)
                    local v61 = math.random(1, 2) == 1 and 1 or -1
                    local v62 = Vector3.new(getgenv().minMax + v55, 0, getgenv().minMax + v55)

                    if _Magnitude < 10 and getgenv().stillAA == true then
                        v60 = Vector3.new(0, v59, 0) + v62 * (_HumanoidRootPart.CFrame.RightVector * v61) or v60
                    end

                    _HumanoidRootPart.Velocity = v60

                    if getgenv().visibleAA == true then
                        _Part.CFrame = _Part.CFrame:lerp(_HumanoidRootPart.CFrame + _HumanoidRootPart.Velocity * 0.125, 0.85)
                    end

                    game:GetService('RunService').RenderStepped:Wait()

                    _HumanoidRootPart.Velocity = _Velocity
                end
            end)
        else
            _TextButton4.Text = 'Anti Lock OFF'

            if u51 then
                u51:Disconnect()

                u51 = nil
            end

            _Part.Parent = nil
        end
    end

    _TextButton4.MouseButton1Click:Connect(v63)

    local _TextButton5 = Instance.new('TextButton')

    _TextButton5.Parent = _Frame2
    _TextButton5.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    _TextButton5.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton5.BorderSizePixel = 0
    _TextButton5.Position = UDim2.new(0.5, -50, 0, 55)
    _TextButton5.Size = UDim2.new(0, 100, 0, 20)
    _TextButton5.Font = Enum.Font.ArialBold
    _TextButton5.Text = 'Cframe OFF'
    _TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton5.TextScaled = true
    Instance.new('UICorner').Parent = _TextButton5

    local u65 = false

    _TextButton5.MouseButton1Click:Connect(function()
        u65 = not u65

        if u65 then
            _TextButton5.Text = 'Cframe ON'

            local _Heartbeat = _RunService.Heartbeat

            while u65 do
                local _Character2 = _LocalPlayer.Character
                local v68

                if _Character2 then
                    v68 = _Character2:FindFirstChildWhichIsA('Humanoid')
                else
                    v68 = _Character2
                end
                if not (_Character2 and (v68 and v68.Parent)) then
                    break
                end

                local v69 = _Heartbeat:Wait()

                if v68.MoveDirection.Magnitude > 0 then
                    local _Unit = v68.MoveDirection.Unit
                    local v71 = _Character2.PrimaryPart.Position + _Unit * v69 * 50

                    _Character2:SetPrimaryPartCFrame(CFrame.new(v71, v71 + _Character2.PrimaryPart.CFrame.LookVector))
                end
            end
        else
            _TextButton5.Text = 'Cframe OFF'
        end
    end)

    local _TextButton6 = Instance.new('TextButton')

    _TextButton6.Parent = _Frame2
    _TextButton6.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    _TextButton6.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton6.BorderSizePixel = 0
    _TextButton6.Position = UDim2.new(0.5, -50, 0, 80)
    _TextButton6.Size = UDim2.new(0, 100, 0, 20)
    _TextButton6.Font = Enum.Font.ArialBold
    _TextButton6.Text = 'Lock Target: HumanoidRootPart'
    _TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton6.TextScaled = true
    Instance.new('UICorner').Parent = _TextButton6

    local u73 = {
        'Head',
        'HumanoidRootPart',
        'LowerTorso',
        'UpperTorso',
    }
    local u74 = 2

    _TextButton6.MouseButton1Click:Connect(function()
        u74 = u74 % #u73 + 1
        u11 = u73[u74]
        _TextButton6.Text = 'Lock Target: ' .. u11
    end)

    local function u89()
        local _huge = math.huge
        local v76 = _GuiService
        local v77 = _GuiService
        local v78 = Vector2.new(v76:GetScreenResolution().X / 2, v77:GetScreenResolution().Y / 2)
        local v79 = _Players
        local v80, v81, v82 = ipairs(v79:GetPlayers())
        local v83 = nil

        while true do
            local v84

            v82, v84 = v80(v81, v82)

            if v82 == nil then
                break
            end
            if v84 ~= _LocalPlayer then
                local _Character3 = v84.Character

                if _Character3 and (_Character3:FindFirstChild(u11) and _Character3.Humanoid.Health > 0) then
                    local v86, v87 = _Workspace.CurrentCamera:WorldToViewportPoint(_Character3[u11].Position)

                    if v87 then
                        local _Magnitude2 = (v78 - Vector2.new(v86.X, v86.Y)).Magnitude

                        if _Magnitude2 < _huge then
                            v83 = _Character3[u11]
                            _huge = _Magnitude2
                        end
                    end
                end
            end
        end

        return v83
    end
    local function u91(p90)
        if u12 then
            u12:Destroy()
        end

        u12 = Instance.new('Highlight')
        u12.FillColor = Color3.fromRGB(13, 105, 172)
        u12.FillTransparency = 0.5
        u12.OutlineColor = Color3.fromRGB(13, 105, 172)
        u12.OutlineTransparency = 0
        u12.Adornee = p90
        u12.Parent = _CoreGui
    end
    local function u92()
        if u12 then
            u12:Destroy()

            u12 = nil
        end
    end
    local function u94()
        local _ = _Frame2.Size
        local v93 = UDim2.new(0, 150, 0, 235)

        _TweenService:Create(_Frame2, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out, 0, false), {Size = v93}):Play()
    end

    (function()
        _Frame2.Position = UDim2.new(0.5, -_Frame2.AbsoluteSize.X / 2, 0, -_Frame2.AbsoluteSize.Y / 2)

        u94()
    end)()

    local u95 = false
    local u96 = nil

    _TextButton.MouseButton1Click:Connect(function()
        u95 = not u95

        if u95 then
            _TextButton.Text = 'ON'
            u9 = true
            u96 = u89()

            if u96 then
                u91(u96.Parent)
            end
        else
            _TextButton.Text = 'OFF'
            u9 = false
            u96 = nil

            u92()
        end
    end)

    local u97 = false

    _RunService.Heartbeat:Connect(function()
        if u9 and u96 then
            local _CurrentCamera = _Workspace.CurrentCamera
            local v99 = u96.Velocity * u10
            local v100 = Vector3.new(0, u96.Velocity.Y * u10, 0)

            _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, u96.Position + v99 + v100)

            local _DisplayName = _Players:GetPlayerFromCharacter(u96.Parent).DisplayName

            if not u97 then
                game.StarterGui:SetCore('SendNotification', {
                    Title = 'Ballware',
                    Text = 'Locked on: ' .. _DisplayName,
                    Icon = 'rbxassetid://18183097463',
                    Duration = 3,
                })

                u97 = true
            end
        else
            if u97 then
                game.StarterGui:SetCore('SendNotification', {
                    Title = 'Ballware',
                    Text = 'Unlocked',
                    Icon = 'rbxassetid://18183097463',
                    Duration = 3,
                })

                u97 = false
            end

            u97 = false

            u92()
        end
    end)

    local u102 = {}
    local u103 = 0

    local function u109(p104)
        local _Character4 = p104.Character

        if _Character4 and _Character4:FindFirstChild('HumanoidRootPart') then
            local v106 = u102[p104]

            if u103 ~= 1 or v106 then
                if u103 == 0 and v106 then
                    v106.Line:Remove()
                    v106.Label:Remove()

                    u102[p104] = nil

                    print('Removed ESP line for player:', p104.Name)
                end
            else
                local _Line = Drawing.new('Line')

                _Line.Thickness = 2
                _Line.Color = Color3.new(13, 105, 172)

                local _Text = Drawing.new('Text')

                _Text.Size = 14
                _Text.Color = Color3.new(1, 1, 1)
                _Text.Center = true
                _Text.Outline = true
                _Text.Visible = true
                u102[p104] = {
                    Line = _Line,
                    Label = _Text,
                }

                print('Created ESP line for player:', p104.Name)
            end
        end
    end
    local function u115()
        local v110 = _Players
        local v111, v112, v113 = ipairs(v110:GetPlayers())

        while true do
            local v114

            v113, v114 = v111(v112, v113)

            if v113 == nil then
                break
            end
            if v114 ~= _LocalPlayer then
                u109(v114)
            end
        end
    end
    local function u126()
        local _CurrentCamera2 = _Workspace.CurrentCamera
        local v117, v118, v119 = pairs(u102)

        while true do
            local v120

            v119, v120 = v117(v118, v119)

            if v119 == nil then
                break
            end

            local _Character5 = v119.Character

            if _Character5 and _Character5:FindFirstChild('HumanoidRootPart') then
                local v122, v123 = _CurrentCamera2:WorldToViewportPoint(_Character5.HumanoidRootPart.Position)

                if v123 then
                    local _Magnitude3 = (_Character5.HumanoidRootPart.Position - _LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
                    local _DisplayName2 = v119.DisplayName

                    v120.Line.From = Vector2.new(_CurrentCamera2.ViewportSize.X / 2, _CurrentCamera2.ViewportSize.Y)
                    v120.Line.To = Vector2.new(v122.X, v122.Y)
                    v120.Line.Visible = true
                    v120.Label.Position = Vector2.new(v122.X, v122.Y - 20)
                    v120.Label.Text = string.format('%s\n%.1f studs', _DisplayName2, _Magnitude3)
                    v120.Label.Visible = true
                else
                    v120.Line.Visible = false
                    v120.Label.Visible = false
                end
            else
                v120.Line.Visible = false
                v120.Label.Visible = false
            end
        end
    end

    local _TextButton7 = Instance.new('TextButton')

    _TextButton7.Name = 'ESPButton'
    _TextButton7.AnchorPoint = Vector2.new(0.5, 0)
    _TextButton7.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    _TextButton7.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton7.Position = UDim2.new(0.83, -50, 0, 155)
    _TextButton7.Size = UDim2.new(0, 100, 0, 16)
    _TextButton7.Font = Enum.Font.ArialBold
    _TextButton7.Text = 'ESP OFF'
    _TextButton7.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton7.TextScaled = true
    _TextButton7.Parent = _Frame2
    Instance.new('UICorner').Parent = _TextButton7

    _TextButton7.MouseButton1Click:Connect(function()
        u103 = (u103 + 1) % 2

        if u103 ~= 0 then
            if u103 == 1 then
                _TextButton7.Text = 'ESP ON'

                print('ESP Enabled')
            end
        else
            _TextButton7.Text = 'ESP OFF'

            print('ESP Disabled')
        end

        u115()
    end)
    u115()
    _RunService.Heartbeat:Connect(function()
        if u103 == 1 then
            u126()
        end
    end)

    local _TextButton8 = Instance.new('TextButton')

    _TextButton8.Parent = _Frame2
    _TextButton8.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    _TextButton8.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton8.BorderSizePixel = 0
    _TextButton8.Position = UDim2.new(0.5, -50, 0, 130)
    _TextButton8.Size = UDim2.new(0, 100, 0, 20)
    _TextButton8.Font = Enum.Font.ArialBold
    _TextButton8.Text = 'Auto Reload OFF'
    _TextButton8.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton8.TextScaled = true
    Instance.new('UICorner').Parent = _TextButton8

    local _LocalPlayer2 = game:GetService('Players').LocalPlayer
    local u130 = nil

    local function u133()
        local _Character6 = _LocalPlayer2.Character

        if _Character6 then
            _Character6 = _LocalPlayer2.Character:FindFirstChildWhichIsA('Tool')
        end
        if _Character6 then
            local _Ammo = _Character6:FindFirstChild('Ammo')

            if _Ammo and _Ammo.Value <= 0 then
                game:GetService('ReplicatedStorage').MainEvent:FireServer('Reload', _Character6)
            end
        end
    end
    local function v134()
        _G.AutoReloadToggle = not _G.AutoReloadToggle

        if _G.AutoReloadToggle then
            _TextButton8.Text = 'Auto Reload ON'
            u130 = game:GetService('RunService').Heartbeat:Connect(u133)
        else
            _TextButton8.Text = 'Auto Reload OFF'

            if u130 then
                u130:Disconnect()

                u130 = nil
            end
        end
    end

    _TextButton8.MouseButton1Click:Connect(v134)
end
