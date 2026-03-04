
local u1 = {
    ESPEnabled = false,
    ShowNames = false,
    ShowHealth = false,
    ShowDistance = false,
    ShowSpeed = false,
    ShowPredictedPos = false,
    PlayerESPColor = Color3.fromRGB(255, 165, 0),
    PlayerESPTextSize = 20,
    AimbotEnabled = false,
    GodlyAimEnabled = false,
    ShowFOV = false,
    FOVSize = 100,
    TargetPart = 'Head',
    MaxAimDistance = 1000,
    lockedTarget = nil,
    NoClipEnabled = false,
    bulletSpeed = 500,
    speedTrackingInterval = 0.1,
    predictionFactor = 1.2,
    velocityHistoryLength = 5,
    AnimalESPEnabled = false,
    AnimalESPTextSize = 18,
    AnimalESPColor = Color3.fromRGB(0, 255, 0),
    AnimalHighlightEnabled = false,
    AnimalHighlightColor = Color3.fromRGB(255, 215, 0),
    AnimalAimbotEnabled = false,
    AnimalFOVEnabled = false,
    AnimalFOVSize = 100,
    ChestESPEnabled = false,
    ChestESPTextSize = 18,
    ChestESPColor = Color3.fromRGB(138, 52, 74),
}
local _UserInputService = game:GetService('UserInputService')
local _RunService = game:GetService('RunService')
local _Players = game:GetService('Players')
local _TweenService = game:GetService('TweenService')
local _CurrentCamera = workspace.CurrentCamera
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _Workspace = game:GetService('Workspace')
local _LocalPlayer = _Players.LocalPlayer
local u10 = {}

local function v19(p11, p12, p13, p14, p15)
    local _Frame = Instance.new('Frame')

    _Frame.Size = UDim2.new(1, -20, 0, 30)
    _Frame.Position = UDim2.new(0, 10, 0, p13)
    _Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _Frame.Parent = p11

    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, 8)
    _UICorner.Parent = _Frame

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(1, 0, 1, 0)
    _TextButton.BackgroundTransparency = 1
    _TextButton.Text = p12 .. ': ' .. (p14 and 'ON' or 'OFF')
    _TextButton.TextColor3 = p14 and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
    _TextButton.Font = Enum.Font.GothamBold
    _TextButton.TextSize = 18
    _TextButton.TextStrokeTransparency = 0.7
    _TextButton.Parent = _Frame

    _TextButton.MouseEnter:Connect(function()
        _TweenService:Create(_Frame, TweenInfo.new(0.3), {
            BackgroundColor3 = Color3.fromRGB(60, 60, 60),
        }):Play()
    end)
    _TextButton.MouseLeave:Connect(function()
        _TweenService:Create(_Frame, TweenInfo.new(0.3), {
            BackgroundColor3 = Color3.fromRGB(40, 40, 40),
        }):Play()
    end)
    _TextButton.MouseButton1Click:Connect(function()
        p14 = not p14
        _TextButton.Text = p12 .. ': ' .. (p14 and 'ON' or 'OFF')

        _TweenService:Create(_TextButton, TweenInfo.new(0.2), {
            TextColor3 = p14 and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0),
        }):Play()
        p15(p14)
    end)
end
local function v43(p20, p21, p22, p23, p24, p25, p26)
    local _Frame2 = Instance.new('Frame')

    _Frame2.Size = UDim2.new(1, -20, 0, 50)
    _Frame2.Position = UDim2.new(0, 10, 0, p22)
    _Frame2.BackgroundTransparency = 1
    _Frame2.Parent = p20

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Size = UDim2.new(0.4, 0, 1, 0)
    _TextLabel.Position = UDim2.new(0, 0, 0, 0)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Text = p21 .. ': ' .. p25
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.Font = Enum.Font.GothamBold
    _TextLabel.TextSize = 18
    _TextLabel.TextStrokeTransparency = 0.7
    _TextLabel.TextScaled = false
    _TextLabel.Parent = _Frame2

    local _Frame3 = Instance.new('Frame')

    _Frame3.Size = UDim2.new(0.6, -10, 0.3, 0)
    _Frame3.Position = UDim2.new(0.4, 5, 0.35, 0)
    _Frame3.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    _Frame3.Parent = _Frame2

    local _UICorner2 = Instance.new('UICorner')

    _UICorner2.CornerRadius = UDim.new(0, 5)
    _UICorner2.Parent = _Frame3

    local _Frame4 = Instance.new('Frame')

    _Frame4.Size = UDim2.new((p25 - p23) / (p24 - p23), 0, 1, 0)
    _Frame4.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
    _Frame4.Parent = _Frame3

    local _UICorner3 = Instance.new('UICorner')

    _UICorner3.CornerRadius = UDim.new(0, 5)
    _UICorner3.Parent = _Frame4

    local u33 = false

    _Frame3.InputBegan:Connect(function(p34)
        if p34.UserInputType == Enum.UserInputType.MouseButton1 then
            u33 = true
        end
    end)
    _UserInputService.InputEnded:Connect(function(p35)
        if p35.UserInputType == Enum.UserInputType.MouseButton1 then
            u33 = false
        end
    end)
    _UserInputService.InputChanged:Connect(function(p36)
        if u33 and p36.UserInputType == Enum.UserInputType.MouseMovement then
            local _X = _UserInputService:GetMouseLocation().X
            local _X2 = _Frame3.AbsolutePosition.X
            local _X3 = _Frame3.AbsoluteSize.X
            local v40 = math.clamp(_X - _X2, 0, _X3) / _X3

            _Frame4.Size = UDim2.new(v40, 0, 1, 0)

            local v41 = p23 + (p24 - p23) * v40
            local v42

            if p24 - p23 < 1 then
                v42 = tonumber(string.format('%.2f', v41))
            else
                v42 = math.floor(v41 + 0.5)
            end

            _TextLabel.Text = p21 .. ': ' .. v42

            p26(v42)
        end
    end)
end
local function v96(p44, p45, p46, p47, p48)
    local _Frame5 = Instance.new('Frame')

    _Frame5.Size = UDim2.new(1, -20, 0, 160)
    _Frame5.Position = UDim2.new(0, 10, 0, p46)
    _Frame5.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _Frame5.Parent = p44

    local _UICorner4 = Instance.new('UICorner')

    _UICorner4.CornerRadius = UDim.new(0, 8)
    _UICorner4.Parent = _Frame5

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Size = UDim2.new(1, -70, 0, 30)
    _TextLabel2.Position = UDim2.new(0, 0, 0, 5)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Text = p45
    _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel2.Font = Enum.Font.GothamBold
    _TextLabel2.TextSize = 18
    _TextLabel2.TextStrokeTransparency = 0.7
    _TextLabel2.TextScaled = false
    _TextLabel2.Parent = _Frame5

    local _Frame6 = Instance.new('Frame')

    _Frame6.Size = UDim2.new(0, 50, 0, 50)
    _Frame6.Position = UDim2.new(1, -60, 0, 5)
    _Frame6.BackgroundColor3 = p47 or Color3.fromRGB(255, 255, 255)
    _Frame6.Parent = _Frame5

    local _UICorner5 = Instance.new('UICorner')

    _UICorner5.CornerRadius = UDim.new(0, 8)
    _UICorner5.Parent = _Frame6

    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = UDim2.new(1, 0, 1, 0)
    _TextButton2.Position = UDim2.new(0, 0, 0, 0)
    _TextButton2.BackgroundTransparency = 1
    _TextButton2.Text = ''
    _TextButton2.Parent = _Frame6

    local u55 = p47.R * 255
    local u56 = p47.G * 255
    local u57 = p47.B * 255
    local u58 = {}

    local function u60()
        if u55 and (u56 and u57) then
            local v59 = Color3.fromRGB(u55, u56, u57)

            _Frame6.BackgroundColor3 = v59

            if u58.R then
                u58.R.Size = UDim2.new(u55 / 255, 0, 1, 0)
            end
            if u58.G then
                u58.G.Size = UDim2.new(u56 / 255, 0, 1, 0)
            end
            if u58.B then
                u58.B.Size = UDim2.new(u57 / 255, 0, 1, 0)
            end
            if p48 then
                p48(v59)
            end
        end
    end
    local function v78(p61, p62, p63, p64)
        local _TextLabel3 = Instance.new('TextLabel')

        _TextLabel3.Size = UDim2.new(0, 30, 0, 20)
        _TextLabel3.Position = UDim2.new(0, 5, 0, p62)
        _TextLabel3.BackgroundTransparency = 1
        _TextLabel3.Text = p61
        _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel3.Font = Enum.Font.GothamBold
        _TextLabel3.TextSize = 14
        _TextLabel3.TextStrokeTransparency = 0.7
        _TextLabel3.Parent = _Frame5

        local _Frame7 = Instance.new('Frame')

        _Frame7.Size = UDim2.new(1, -80, 0, 10)
        _Frame7.Position = UDim2.new(0, 40, 0, p62 + 5)
        _Frame7.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        _Frame7.Parent = _Frame5

        local _UICorner6 = Instance.new('UICorner')

        _UICorner6.CornerRadius = UDim.new(0, 5)
        _UICorner6.Parent = _Frame7

        local _Frame8 = Instance.new('Frame')

        _Frame8.Size = UDim2.new(p63 / 255, 0, 1, 0)
        _Frame8.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
        _Frame8.Parent = _Frame7

        local _UICorner7 = Instance.new('UICorner')

        _UICorner7.CornerRadius = UDim.new(0, 5)
        _UICorner7.Parent = _Frame8

        local u70 = false

        _Frame7.InputBegan:Connect(function(p71)
            if p71.UserInputType == Enum.UserInputType.MouseButton1 then
                u70 = true
            end
        end)
        _UserInputService.InputEnded:Connect(function(p72)
            if p72.UserInputType == Enum.UserInputType.MouseButton1 then
                u70 = false
            end
        end)
        _UserInputService.InputChanged:Connect(function(p73)
            if u70 and p73.UserInputType == Enum.UserInputType.MouseMovement then
                local _X4 = _UserInputService:GetMouseLocation().X
                local _X5 = _Frame7.AbsolutePosition.X
                local _X6 = _Frame7.AbsoluteSize.X
                local v77 = math.clamp(_X4 - _X5, 0, _X6) / _X6

                _Frame8.Size = UDim2.new(v77, 0, 1, 0)

                p64((math.floor(v77 * 255 + 0.5)))
                u60()
            end
        end)

        return _Frame8
    end

    u58.R = v78('R', 60, u55, function(p79)
        u55 = p79 or 255

        u60()
    end)
    u58.G = v78('G', 90, u56, function(p80)
        u56 = p80 or 255

        u60()
    end)
    u58.B = v78('B', 120, u57, function(p81)
        u57 = p81 or 255

        u60()
    end)

    u60()
    _TextButton2.MouseButton1Click:Connect(function()
        local _Frame9 = Instance.new('Frame')

        _Frame9.Size = UDim2.new(0, 220, 0, 140)
        _Frame9.Position = UDim2.new(0.5, -110, 0.5, -70)
        _Frame9.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        _Frame9.Name = 'PickerFrame'
        _Frame9.Parent = screenGui

        local _UICorner8 = Instance.new('UICorner')

        _UICorner8.CornerRadius = UDim.new(0, 10)
        _UICorner8.Parent = _Frame9
        _Frame9.Active = true
        _Frame9.Draggable = true

        local _TextButton3 = Instance.new('TextButton')

        _TextButton3.Size = UDim2.new(0, 25, 0, 25)
        _TextButton3.Position = UDim2.new(1, -30, 0, 5)
        _TextButton3.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        _TextButton3.Text = 'X'
        _TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton3.Font = Enum.Font.GothamBold
        _TextButton3.TextSize = 18
        _TextButton3.Parent = _Frame9

        _TextButton3.MouseButton1Click:Connect(function()
            _Frame9:Destroy()
        end)

        local _TextLabel4 = Instance.new('TextLabel')

        _TextLabel4.Size = UDim2.new(1, -20, 0, 25)
        _TextLabel4.Position = UDim2.new(0, 10, 0, 10)
        _TextLabel4.BackgroundTransparency = 1
        _TextLabel4.Text = 'Enter Hex Code:'
        _TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel4.Font = Enum.Font.GothamBold
        _TextLabel4.TextSize = 18
        _TextLabel4.TextStrokeTransparency = 0.7
        _TextLabel4.Parent = _Frame9

        local _TextBox = Instance.new('TextBox')

        _TextBox.Size = UDim2.new(1, -20, 0, 30)
        _TextBox.Position = UDim2.new(0, 10, 0, 40)
        _TextBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
        _TextBox.Text = string.format('#%02X%02X%02X', u55, u56, u57)
        _TextBox.PlaceholderText = '#FFFFFF'
        _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextBox.Font = Enum.Font.GothamBold
        _TextBox.TextSize = 18
        _TextBox.TextStrokeTransparency = 0.7
        _TextBox.ClearTextOnFocus = true
        _TextBox.Parent = _Frame9

        local _UICorner9 = Instance.new('UICorner')

        _UICorner9.CornerRadius = UDim.new(0, 5)
        _UICorner9.Parent = _TextBox

        local _TextButton4 = Instance.new('TextButton')

        _TextButton4.Size = UDim2.new(1, -20, 0, 30)
        _TextButton4.Position = UDim2.new(0, 10, 0, 80)
        _TextButton4.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        _TextButton4.Text = 'Apply'
        _TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton4.Font = Enum.Font.GothamBold
        _TextButton4.TextSize = 18
        _TextButton4.TextStrokeTransparency = 0.7
        _TextButton4.Parent = _Frame9

        local _UICorner10 = Instance.new('UICorner')

        _UICorner10.CornerRadius = UDim.new(0, 5)
        _UICorner10.Parent = _TextButton4

        _TextButton4.MouseButton1Click:Connect(function()
            local _Text = _TextBox.Text

            if _Text:sub(1, 1) == '#' then
                _Text = _Text:sub(2)
            end
            if #_Text ~= 6 then
                warn('Invalid hex code length.')
            else
                local v91 = tonumber(_Text:sub(1, 2), 16)
                local v92 = tonumber(_Text:sub(3, 4), 16)
                local v93 = tonumber(_Text:sub(5, 6), 16)

                if v91 and (v92 and v93) then
                    u55 = v91
                    u56 = v92
                    u57 = v93

                    p48(Color3.fromRGB(u55, u56, u57))
                    _Frame9:Destroy()
                else
                    warn('Invalid hex code.')
                end
            end
        end)
    end)

    u10.ColorPickerCloseConnection = _UserInputService.InputBegan:Connect(function(p94)
        if p94.UserInputType == Enum.UserInputType.MouseButton1 then
            _UserInputService:GetMouseLocation()

            local _PickerFrame = screenGui:FindFirstChild('PickerFrame')

            if _PickerFrame and not _PickerFrame:IsAncestorOf(p94.Target) then
                _PickerFrame:Destroy()
            end
        end
    end)
end

local u97 = {}

local function u99(p98)
    u97[p98] = {
        positionHistory = {},
        currentVelocity = Vector3.new(0, 0, 0),
        predictedPosition = Vector3.new(0, 0, 0),
    }
end
local function u112()
    local v100 = tick()
    local v101 = _Players
    local v102, v103, v104 = pairs(v101:GetPlayers())

    while true do
        local v105

        v104, v105 = v102(v103, v104)

        if v104 == nil then
            break
        end
        if v105.Character and v105.Character:FindFirstChild('HumanoidRootPart') then
            if not u97[v105] then
                u99(v105)
            end

            local v106 = u97[v105]
            local _Position = v105.Character.HumanoidRootPart.Position

            table.insert(v106.positionHistory, {
                position = _Position,
                time = v100,
            })

            if #v106.positionHistory > u1.velocityHistoryLength then
                table.remove(v106.positionHistory, 1)
            end
            if #v106.positionHistory >= 2 then
                local v108 = v106.positionHistory[1]
                local v109 = v106.positionHistory[#v106.positionHistory]
                local v110 = v109.time - v108.time

                if v110 > 0 then
                    v106.currentVelocity = (v109.position - v108.position) / v110
                end
            end

            local v111 = (_CurrentCamera.CFrame.Position - _Position).Magnitude / u1.bulletSpeed

            v106.predictedPosition = _Position + v106.currentVelocity * v111 * u1.predictionFactor
        end
    end
end

u10.SpeedTrackingConnection = _RunService.Heartbeat:Connect(function()
    if tick() % u1.speedTrackingInterval < 0.02 then
        u112()
    end
end)

local function u115(p113, p114)
    if p113 and p113:IsA('Model') then
        return p113:FindFirstChild(p114) or (p113:FindFirstChild('UpperTorso') or p113:FindFirstChild('Torso'))
    else
        return nil
    end
end
local function u118(p116)
    if not p116 then
        return nil
    end
    if u1.TargetPart == 'Head' then
        return u115(p116, 'Head')
    end
    if u1.TargetPart == 'Torso' then
        return u115(p116, 'Torso') or u115(p116, 'UpperTorso')
    end
    if u1.TargetPart == 'RightLeg' then
        return u115(p116, 'Right Leg') or u115(p116, 'RightLowerLeg')
    end
    if u1.TargetPart == 'LeftLeg' then
        return u115(p116, 'Left Leg') or u115(p116, 'LeftLowerLeg')
    end
    if u1.TargetPart == 'RightArm' then
        return u115(p116, 'Right Arm') or u115(p116, 'RightLowerArm')
    end
    if u1.TargetPart == 'LeftArm' then
        return u115(p116, 'Left Arm') or u115(p116, 'LeftLowerArm')
    end
    if u1.TargetPart ~= 'Random' then
        return nil
    end

    local v117 = {
        'Head',
        'Torso',
        'UpperTorso',
        'LowerTorso',
        'Left Leg',
        'Right Leg',
        'Left Arm',
        'Right Arm',
    }

    return u115(p116, v117[math.random(1, #v117)])
end
local function u126(p119)
    if not p119 then
        return false
    end

    local _Position2 = _CurrentCamera.CFrame.Position
    local v121 = p119.Position - _Position2
    local _Magnitude = v121.Magnitude

    if u1.MaxAimDistance < _Magnitude then
        return false
    end

    local _Unit = v121.Unit
    local v124 = RaycastParams.new()

    v124.FilterType = Enum.RaycastFilterType.Blacklist
    v124.FilterDescendantsInstances = {
        _LocalPlayer.Character,
    }

    local v125 = _Workspace:Raycast(_Position2, _Unit * _Magnitude, v124)

    return not v125 and true or v125.Instance:IsDescendantOf(p119.Parent)
end
local function u130(p127)
    local _Team = _LocalPlayer.Team
    local _Team2 = p127.Team

    if not _Team then
        return false
    end
    if _Team.Name == 'Cowboys' then
        if _Team2 then
            _Team2 = _Team2.Name == 'Outlaws'
        end

        return _Team2
    end
    if _Team.Name ~= 'Outlaws' then
        return false
    end
    if _Team2 then
        _Team2 = _Team2.Name == 'Cowboys' or _Team2.Name == 'Outlaws'
    end

    return _Team2
end
local function u144()
    local _FOVSize = u1.FOVSize
    local v132 = _Players
    local v133, v134, v135 = pairs(v132:GetPlayers())
    local v136 = nil

    while true do
        local v137

        v135, v137 = v133(v134, v135)

        if v135 == nil then
            break
        end
        if v137 ~= _LocalPlayer and (u130(v137) and v137.Character) and v137.Character:FindFirstChildOfClass('Humanoid') then
            local _Humanoid = v137.Character:FindFirstChildOfClass('Humanoid')

            if _Humanoid and _Humanoid.Health > 0 then
                local v139 = u115(v137.Character, 'HumanoidRootPart')

                if v139 and u126(v139) then
                    local v140, v141 = _CurrentCamera:WorldToScreenPoint(v139.Position)

                    if v141 then
                        local v142 = _UserInputService:GetMouseLocation()
                        local _Magnitude2 = (Vector2.new(v140.X, v140.Y) - Vector2.new(v142.X, v142.Y)).Magnitude

                        if _Magnitude2 < _FOVSize then
                            if v140.Z > 0 then
                                v136 = v137
                                _FOVSize = _Magnitude2
                            end
                        end
                    end
                end
            end
        end
    end

    return v136
end
local function u154(p145)
    local v146 = _Players
    local v147, v148, v149 = pairs(v146:GetPlayers())

    while true do
        local v150

        v149, v150 = v147(v148, v149)

        if v149 == nil then
            break
        end
        if v150 ~= _LocalPlayer and (u130(v150) and v150.Character) and v150.Character:FindFirstChildOfClass('Humanoid') then
            local _Humanoid2 = v150.Character:FindFirstChildOfClass('Humanoid')

            if _Humanoid2 and _Humanoid2.Health > 0 then
                local v152 = u115(v150.Character, 'HumanoidRootPart')

                if v152 and u126(v152) then
                    local v153 = u118(v150.Character)

                    if v153 then
                        if _ReplicatedStorage:FindFirstChild('GunScripts') and (_ReplicatedStorage.GunScripts:FindFirstChild('Events') and _ReplicatedStorage.GunScripts.Events:FindFirstChild('Hit')) then
                            _ReplicatedStorage.GunScripts.Events.Hit:FireServer(v153, p145)
                        else
                            warn('Gun hit event not found.')
                        end
                    end
                end
            end
        end
    end
end
local function u174(p155)
    if p155 ~= _Players.LocalPlayer then
        local v156 = ((not _Players.LocalPlayer.Team or (not p155.Team or (_Players.LocalPlayer.Team.Name ~= 'Cowboys' or p155.Team.Name ~= 'Outlaws'))) and true or false) and (_Players.LocalPlayer.Team and p155.Team)

        if v156 then
            v156 = _Players.LocalPlayer.Team.Name == 'Outlaws' and (p155.Team.Name == 'Cowboys' or p155.Team.Name == 'Outlaws')
        end
        if u1.ESPEnabled and (v156 and p155.Character) then
            if p155.Character:FindFirstChild('Highlight') then
                local _Highlight = p155.Character:FindFirstChild('Highlight')

                _Highlight.FillColor = u1.PlayerESPColor
                _Highlight.OutlineColor = u1.PlayerESPColor
            else
                local _Highlight2 = Instance.new('Highlight')

                _Highlight2.FillTransparency = 0.5
                _Highlight2.OutlineTransparency = 0.5
                _Highlight2.FillColor = u1.PlayerESPColor
                _Highlight2.OutlineColor = u1.PlayerESPColor
                _Highlight2.Parent = p155.Character
            end
        elseif p155.Character and p155.Character:FindFirstChild('Highlight') then
            p155.Character.Highlight:Destroy()
        end

        local _Character = p155.Character

        if _Character then
            _Character = p155.Character:FindFirstChild('NameTag')
        end
        if v156 and (u1.ShowNames or (u1.ShowHealth or (u1.ShowDistance or (u1.ShowSpeed or u1.ShowPredictedPos)))) then
            if not _Character then
                local _BillboardGui = Instance.new('BillboardGui')

                _BillboardGui.Name = 'NameTag'
                _BillboardGui.Adornee = p155.Character.HumanoidRootPart
                _BillboardGui.Size = UDim2.new(0, 200, 0, 200)
                _BillboardGui.StudsOffset = Vector3.new(0, 4, 0)
                _BillboardGui.AlwaysOnTop = true
                _BillboardGui.Parent = p155.Character

                local function v164(p161, p162)
                    local _TextLabel5 = Instance.new('TextLabel')

                    _TextLabel5.Name = p161
                    _TextLabel5.Size = UDim2.new(1, 0, 0.2, 0)
                    _TextLabel5.Position = UDim2.new(0, 0, p162, 0)
                    _TextLabel5.BackgroundTransparency = 1
                    _TextLabel5.TextStrokeTransparency = 0.5
                    _TextLabel5.TextScaled = false
                    _TextLabel5.TextSize = u1.PlayerESPTextSize
                    _TextLabel5.Font = Enum.Font.SourceSansBold
                    _TextLabel5.Parent = _BillboardGui

                    return _TextLabel5
                end

                local _NameLabel = v164('NameLabel', 0)

                _NameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                _NameLabel.Text = p155.Name
                v164('HealthLabel', 0.2).TextColor3 = Color3.fromRGB(255, 0, 0)
                v164('DistanceLabel', 0.4).TextColor3 = Color3.fromRGB(0, 255, 0)
                v164('SpeedLabel', 0.6).TextColor3 = Color3.fromRGB(0, 0, 255)
                v164('PredictedPosLabel', 0.8).TextColor3 = Color3.fromRGB(255, 255, 0)
                _Character = _BillboardGui
            end

            _Character.NameLabel.Visible = u1.ShowNames
            _Character.HealthLabel.Visible = u1.ShowHealth
            _Character.DistanceLabel.Visible = u1.ShowDistance
            _Character.SpeedLabel.Visible = u1.ShowSpeed
            _Character.PredictedPosLabel.Visible = u1.ShowPredictedPos

            if u1.ShowHealth then
                local _Humanoid3 = p155.Character:FindFirstChildOfClass('Humanoid')

                if _Humanoid3 then
                    _Character.HealthLabel.Text = 'HP: ' .. math.floor(_Humanoid3.Health)
                else
                    _Character.HealthLabel.Text = ''
                end
            end
            if u1.ShowDistance then
                local _Magnitude3 = (_CurrentCamera.CFrame.Position - p155.Character.HumanoidRootPart.Position).Magnitude

                _Character.DistanceLabel.Text = 'Distance: ' .. math.floor(_Magnitude3) .. 'm'
            end
            if u1.ShowSpeed and u97[p155] then
                local _Magnitude4 = u97[p155].currentVelocity.Magnitude

                _Character.SpeedLabel.Text = string.format('Speed: %.2f studs/sec', _Magnitude4)
            end
            if u1.ShowPredictedPos and u97[p155] then
                local _predictedPosition = u97[p155].predictedPosition

                _Character.PredictedPosLabel.Text = string.format('Predicted Pos:\n(%.2f, %.2f, %.2f)', _predictedPosition.X, _predictedPosition.Y, _predictedPosition.Z)
            end

            local v170, v171, v172 = pairs(_Character:GetChildren())

            while true do
                local v173

                v172, v173 = v170(v171, v172)

                if v172 == nil then
                    break
                end
                if v173:IsA('TextLabel') then
                    v173.TextSize = u1.PlayerESPTextSize
                end
            end
        elseif _Character then
            _Character:Destroy()
        end
    end
end
local function u180()
    local v175 = _Players
    local v176, v177, v178 = pairs(v175:GetPlayers())

    while true do
        local v179

        v178, v179 = v176(v177, v178)

        if v178 == nil then
            break
        end

        u174(v179)
    end
end

_Players.PlayerAdded:Connect(function(p181)
    p181.CharacterAdded:Connect(function()
        wait(1)
        u174(p181)
    end)
end)
u180()

u10.ESPUpdateConnection = _RunService.Heartbeat:Connect(function()
    local v182 = _Players
    local v183, v184, v185 = pairs(v182:GetPlayers())

    while true do
        local v186

        v185, v186 = v183(v184, v185)

        if v185 == nil then
            break
        end
        if v186.Character then
            u174(v186)
        end
    end
end)

local v187 = _Workspace
local u188 = _Workspace.WaitForChild(v187, 'Animals')
local u189 = {}

local function u191(p190)
    return p190:match('^[^{]+'):gsub('%s+', '')
end
local function u194(p192)
    local _Rarity = p192:FindFirstChild('Rarity')

    if _Rarity and _Rarity:IsA('StringValue') then
        return _Rarity.Value
    elseif p192:GetAttribute('Rarity') then
        return p192:GetAttribute('Rarity')
    else
        return nil
    end
end
local function u199(p195, p196)
    if p195:FindFirstChild('AnimalOutline') then
        local _AnimalOutline = p195.AnimalOutline

        if p196 then
            _AnimalOutline.FillColor = u1.AnimalHighlightColor
            _AnimalOutline.OutlineColor = u1.AnimalHighlightColor
        else
            _AnimalOutline.FillColor = u1.AnimalESPColor
            _AnimalOutline.OutlineColor = u1.AnimalESPColor
        end
    else
        local _Highlight3 = Instance.new('Highlight')

        _Highlight3.Name = 'AnimalOutline'
        _Highlight3.Adornee = p195

        if p196 then
            _Highlight3.FillColor = u1.AnimalHighlightColor
            _Highlight3.OutlineColor = u1.AnimalHighlightColor
        else
            _Highlight3.FillColor = u1.AnimalESPColor
            _Highlight3.OutlineColor = u1.AnimalESPColor
        end

        _Highlight3.FillTransparency = 0.7
        _Highlight3.OutlineTransparency = 0
        _Highlight3.Parent = p195
    end
end
local function u201(p200)
    if p200:FindFirstChild('AnimalOutline') then
        p200.AnimalOutline:Destroy()
    end
end
local function u209(p202)
    if u189[p202] then
        return
    elseif p202:FindFirstChild('HumanoidRootPart') then
        local _BillboardGui2 = Instance.new('BillboardGui')

        _BillboardGui2.Name = 'AnimalESP'
        _BillboardGui2.AlwaysOnTop = true
        _BillboardGui2.Size = UDim2.new(0, 150, 0, 50)
        _BillboardGui2.StudsOffset = Vector3.new(0, 3, 0)

        local _TextLabel6 = Instance.new('TextLabel', _BillboardGui2)

        _TextLabel6.Size = UDim2.new(1, 0, 1, 0)
        _TextLabel6.BackgroundTransparency = 1
        _TextLabel6.TextColor3 = u1.AnimalESPColor
        _TextLabel6.TextStrokeTransparency = 0.2
        _TextLabel6.TextScaled = false
        _TextLabel6.Font = Enum.Font.SourceSansBold
        _TextLabel6.TextSize = u1.AnimalESPTextSize

        local u205 = u191(p202.Name)
        local u206 = u194(p202)

        if u206 then
            _TextLabel6.Text = u205 .. ' (' .. u206 .. ') - Distance: N/A'
        else
            _TextLabel6.Text = u205 .. ' - Distance: N/A'
        end

        _BillboardGui2.Parent = p202:FindFirstChild('HumanoidRootPart')

        local u207 = false

        if u206 then
            u207 = u206:lower():find('legendary') and true or u207
        end
        if u207 then
            _TextLabel6.TextColor3 = u1.AnimalHighlightColor
        else
            _TextLabel6.TextColor3 = u1.AnimalESPColor
        end

        u199(p202, u207)

        u189[p202] = {
            BillboardGui = _BillboardGui2,
            Connection = _RunService.RenderStepped:Connect(function()
                if p202 and p202:FindFirstChild('HumanoidRootPart') then
                    local _Magnitude5 = (_CurrentCamera.CFrame.Position - p202.HumanoidRootPart.Position).Magnitude

                    if u206 then
                        _TextLabel6.Text = u205 .. ' (' .. u206 .. ') - Distance: ' .. math.floor(_Magnitude5) .. ' studs'
                    else
                        _TextLabel6.Text = u205 .. ' - Distance: ' .. math.floor(_Magnitude5) .. ' studs'
                    end
                    if u207 then
                        _TextLabel6.TextColor3 = u1.AnimalHighlightColor
                    else
                        _TextLabel6.TextColor3 = u1.AnimalESPColor
                    end

                    _TextLabel6.TextSize = u1.AnimalESPTextSize
                else
                    if _BillboardGui2 then
                        _BillboardGui2:Destroy()
                    end
                    if u189[p202] then
                        u189[p202] = nil
                    end
                    if renderSteppedConnection then
                        renderSteppedConnection:Disconnect()
                    end
                end
            end),
        }
    end
end
local function u241()
    if u1.AnimalESPEnabled then
        local v210 = u188
        local v211, v212, v213 = pairs(v210:GetChildren())

        while true do
            local v214

            v213, v214 = v211(v212, v213)

            if v213 == nil then
                break
            end
            if v214:IsA('Model') and (v214:FindFirstChild('HumanoidRootPart') and not u189[v214]) then
                u209(v214)
            end
        end

        if not u10.AnimalsChildAddedConnection then
            u10.AnimalsChildAddedConnection = u188.ChildAdded:Connect(function(p215)
                if p215:IsA('Model') and p215:FindFirstChild('HumanoidRootPart') then
                    u209(p215)
                end
            end)
        end
    else
        local v216, v217, v218 = pairs(u189)

        while true do
            local v219

            v218, v219 = v216(v217, v218)

            if v218 == nil then
                break
            end
            if v219.BillboardGui then
                v219.BillboardGui:Destroy()
            end
            if v219.Connection then
                v219.Connection:Disconnect()
            end

            u189[v218] = nil
        end

        if u10.AnimalsChildAddedConnection then
            u10.AnimalsChildAddedConnection:Disconnect()

            u10.AnimalsChildAddedConnection = nil
        end
    end
    if u1.AnimalHighlightEnabled then
        local v220 = u188
        local v221, v222, v223 = pairs(v220:GetChildren())

        while true do
            local v224

            v223, v224 = v221(v222, v223)

            if v223 == nil then
                break
            end
            if v224:IsA('Model') then
                local v225 = false
                local v226 = u194(v224)

                if v226 then
                    v225 = v226:lower():find('legendary') and true or v225
                end

                u199(v224, v225)
            end
        end

        if not u10.AnimalsHighlightChildAddedConnection then
            u10.AnimalsHighlightChildAddedConnection = u188.ChildAdded:Connect(function(p227)
                if p227:IsA('Model') then
                    local v228 = false
                    local v229 = u194(p227)

                    if v229 then
                        v228 = v229:lower():find('legendary') and true or v228
                    end

                    u199(p227, v228)
                end
            end)
        end
    else
        local v230 = u188
        local v231, v232, v233 = pairs(v230:GetChildren())

        while true do
            local v234

            v233, v234 = v231(v232, v233)

            if v233 == nil then
                break
            end
            if v234:IsA('Model') then
                u201(v234)
            end
        end

        if u10.AnimalsHighlightChildAddedConnection then
            u10.AnimalsHighlightChildAddedConnection:Disconnect()

            u10.AnimalsHighlightChildAddedConnection = nil
        end
    end
    if u1.AnimalESPEnabled then
        local v235, v236, v237 = pairs(u189)

        while true do
            local v238

            v237, v238 = v235(v236, v237)

            if v237 == nil then
                break
            end
            if v238.BillboardGui and v238.BillboardGui:FindFirstChild('TextLabel') then
                local _TextLabel7 = v238.BillboardGui.TextLabel
                local v240 = u194(v238.BillboardGui.Parent.Parent)

                if v240 and v240:lower():find('legendary') then
                    _TextLabel7.TextColor3 = u1.AnimalHighlightColor
                else
                    _TextLabel7.TextColor3 = u1.AnimalESPColor
                end

                _TextLabel7.TextSize = u1.AnimalESPTextSize
            end
        end
    end
end

local v242 = _Workspace
local u243 = _Workspace.WaitForChild(v242, 'ChestFolder')
local u244 = {}

local function u253(p245)
    if u244[p245] then
        return
    elseif p245:FindFirstChild('Lid') and p245.Lid:FindFirstChild('Top') then
        local _BillboardGui3 = Instance.new('BillboardGui')

        _BillboardGui3.Name = 'ChestESP'
        _BillboardGui3.AlwaysOnTop = true
        _BillboardGui3.Size = UDim2.new(0, 80, 0, 20)
        _BillboardGui3.StudsOffset = Vector3.new(0, 3, 0)

        local _TextLabel8 = Instance.new('TextLabel', _BillboardGui3)

        _TextLabel8.Size = UDim2.new(0.7, 0, 0.7, 0)
        _TextLabel8.BackgroundTransparency = 1
        _TextLabel8.TextColor3 = u1.ChestESPColor
        _TextLabel8.TextStrokeTransparency = 0.2
        _TextLabel8.TextScaled = false
        _TextLabel8.Font = Enum.Font.SourceSansBold
        _TextLabel8.TextSize = u1.ChestESPTextSize
        _TextLabel8.Text = 'Treasure Chest - Distance: N/A'
        _BillboardGui3.Parent = p245.Lid.Top

        local _Highlight4 = Instance.new('Highlight')

        _Highlight4.Name = 'ChestOutline'
        _Highlight4.Adornee = p245
        _Highlight4.FillColor = u1.ChestESPColor
        _Highlight4.OutlineColor = u1.ChestESPColor
        _Highlight4.FillTransparency = 0.7
        _Highlight4.OutlineTransparency = 0
        _Highlight4.Parent = p245

        local v251 = _RunService.RenderStepped:Connect(function()
            if p245 and (p245:FindFirstChild('Lid') and p245.Lid:FindFirstChild('Top')) then
                local _Magnitude6 = (_CurrentCamera.CFrame.Position - p245.Lid.Top.Position).Magnitude

                _TextLabel8.Text = 'Treasure Chest - Distance: ' .. math.floor(_Magnitude6) .. ' studs'

                local _Opened = p245:FindFirstChild('Opened')

                if _Opened then
                    _Opened = p245.Opened.Value
                end
                if _Opened then
                    _TextLabel8.Text = 'Chest Opened'
                    _TextLabel8.Visible = false
                    _Highlight4.FillTransparency = 1
                    _Highlight4.OutlineTransparency = 1
                else
                    _TextLabel8.TextColor3 = u1.ChestESPColor
                    _Highlight4.FillColor = u1.ChestESPColor
                    _Highlight4.OutlineColor = u1.ChestESPColor
                    _TextLabel8.TextSize = u1.ChestESPTextSize
                    _TextLabel8.Visible = true
                    _Highlight4.FillTransparency = 0.7
                    _Highlight4.OutlineTransparency = 0
                end
            else
                if _BillboardGui3 then
                    _BillboardGui3:Destroy()
                end
                if _Highlight4 then
                    _Highlight4:Destroy()
                end
                if u244[p245] then
                    u244[p245] = nil
                end
                if renderSteppedConnection then
                    renderSteppedConnection:Disconnect()
                end
            end
        end)

        if p245:FindFirstChild('Opened') and p245.Opened:IsA('BoolValue') then
            p245.Opened.Changed:Connect(function(p252)
                if p252 and u244[p245] then
                    if u244[p245].BillboardGui then
                        u244[p245].BillboardGui:Destroy()
                    end
                    if u244[p245].Highlight then
                        u244[p245].Highlight:Destroy()
                    end
                    if u244[p245].Connection then
                        u244[p245].Connection:Disconnect()
                    end

                    u244[p245] = nil
                end
            end)
        end

        u244[p245] = {
            BillboardGui = _BillboardGui3,
            Highlight = _Highlight4,
            Connection = v251,
        }
    end
end
local function u268()
    if u1.ChestESPEnabled then
        local v254 = u243
        local v255, v256, v257 = pairs(v254:GetChildren())

        while true do
            local v258

            v257, v258 = v255(v256, v257)

            if v257 == nil then
                break
            end
            if v258:IsA('Model') and v258:FindFirstChild('Lid') and (v258.Lid:FindFirstChild('Top') and not u244[v258]) then
                u253(v258)
            end
        end

        if not u10.ChestsChildAddedConnection then
            u10.ChestsChildAddedConnection = u243.ChildAdded:Connect(function(p259)
                if p259:IsA('Model') and p259:FindFirstChild('Lid') and p259.Lid:FindFirstChild('Top') then
                    u253(p259)
                end
            end)
        end
    else
        local v260, v261, v262 = pairs(u244)

        while true do
            local v263

            v262, v263 = v260(v261, v262)

            if v262 == nil then
                break
            end
            if v263.BillboardGui then
                v263.BillboardGui:Destroy()
            end
            if v263.Highlight then
                v263.Highlight:Destroy()
            end
            if v263.Connection then
                v263.Connection:Disconnect()
            end

            u244[v262] = nil
        end

        if u10.ChestsChildAddedConnection then
            u10.ChestsChildAddedConnection:Disconnect()

            u10.ChestsChildAddedConnection = nil
        end
    end
    if u1.ChestESPEnabled then
        local v264, v265, v266 = pairs(u244)

        while true do
            local v267

            v266, v267 = v264(v265, v266)

            if v266 == nil then
                break
            end
            if v267.BillboardGui and v267.BillboardGui:FindFirstChild('TextLabel') then
                v267.BillboardGui.TextLabel.TextSize = u1.ChestESPTextSize
            end
            if v267.Highlight then
                v267.Highlight.FillColor = u1.ChestESPColor
                v267.Highlight.OutlineColor = u1.ChestESPColor
            end
        end
    end
end

local _Circle = Drawing.new('Circle')

_Circle.Color = u1.PlayerESPColor
_Circle.Thickness = 2
_Circle.Filled = false
_Circle.Visible = false
_Circle.NumSides = 100
_Circle.Radius = u1.FOVSize
_Circle.Transparency = 0.5

local _Circle2 = Drawing.new('Circle')

_Circle2.Color = u1.AnimalESPColor
_Circle2.Thickness = 2
_Circle2.Filled = false
_Circle2.Visible = false
_Circle2.NumSides = 100
_Circle2.Radius = u1.AnimalFOVSize
_Circle2.Transparency = 0.5

local _Circle3 = Drawing.new('Circle')

_Circle3.Color = u1.ChestESPColor
_Circle3.Thickness = 2
_Circle3.Filled = false
_Circle3.Visible = false
_Circle3.NumSides = 100
_Circle3.Radius = 100
_Circle3.Transparency = 0.5

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'WestWarePremiumUI'
_ScreenGui.Parent = game.CoreGui

local _Frame10 = Instance.new('Frame')

_Frame10.Size = UDim2.new(0, 200, 0, 100)
_Frame10.Position = UDim2.new(0.5, -100, 0.5, -50)
_Frame10.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_Frame10.Parent = _ScreenGui

local _UICorner11 = Instance.new('UICorner')

_UICorner11.CornerRadius = UDim.new(0, 10)
_UICorner11.Parent = _Frame10

local _TextLabel9 = Instance.new('TextLabel')

_TextLabel9.Size = UDim2.new(1, -40, 0.4, 0)
_TextLabel9.Position = UDim2.new(0, 20, 0.1, 0)
_TextLabel9.BackgroundTransparency = 1
_TextLabel9.Text = 'Loading...'
_TextLabel9.TextSize = 20
_TextLabel9.TextColor3 = u1.PlayerESPColor
_TextLabel9.Font = Enum.Font.GothamBold
_TextLabel9.TextStrokeTransparency = 0.8
_TextLabel9.Parent = _Frame10

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Size = UDim2.new(0, 40, 0, 40)
_ImageLabel.Position = UDim2.new(0.5, -20, 0.6, -20)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Image = 'rbxassetid://6031090993'
_ImageLabel.Parent = _Frame10

local _Frame11 = Instance.new('Frame')

_Frame11.Size = UDim2.new(0, 160, 0, 10)
_Frame11.Position = UDim2.new(0.5, -80, 0.9, -15)
_Frame11.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
_Frame11.Parent = _Frame10

local _UICorner12 = Instance.new('UICorner')

_UICorner12.CornerRadius = UDim.new(0, 5)
_UICorner12.Parent = _Frame11

local _Frame12 = Instance.new('Frame')

_Frame12.Size = UDim2.new(0, 0, 1, 0)
_Frame12.BackgroundColor3 = u1.PlayerESPColor
_Frame12.Parent = _Frame11

local _UICorner13 = Instance.new('UICorner')

_UICorner13.CornerRadius = UDim.new(0, 5)
_UICorner13.Parent = _Frame12

local _Frame13 = Instance.new('Frame')

_Frame13.Size = UDim2.new(0, 700, 0, 600)
_Frame13.Position = UDim2.new(0.5, -350, 0.5, -300)
_Frame13.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_Frame13.BorderSizePixel = 0
_Frame13.Active = true
_Frame13.Draggable = false
_Frame13.Visible = false
_Frame13.ClipsDescendants = true
_Frame13.Parent = _ScreenGui

local _UICorner14 = Instance.new('UICorner')

_UICorner14.CornerRadius = UDim.new(0, 10)
_UICorner14.Parent = _Frame13

local _UIStroke = Instance.new('UIStroke')

_UIStroke.Thickness = 2
_UIStroke.Color = u1.PlayerESPColor
_UIStroke.Parent = _Frame13

local _Frame14 = Instance.new('Frame')

_Frame14.Size = UDim2.new(1, 0, 0, 40)
_Frame14.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_Frame14.BorderSizePixel = 0
_Frame14.Parent = _Frame13

local _UICorner15 = Instance.new('UICorner')

_UICorner15.CornerRadius = UDim.new(0, 10)
_UICorner15.Parent = _Frame14

local _TextLabel10 = Instance.new('TextLabel')

_TextLabel10.Size = UDim2.new(1, 0, 1, 0)
_TextLabel10.BackgroundTransparency = 1
_TextLabel10.Text = 'WestWare'
_TextLabel10.TextSize = 24
_TextLabel10.TextColor3 = u1.PlayerESPColor
_TextLabel10.Font = Enum.Font.GothamBold
_TextLabel10.TextStrokeTransparency = 0.8
_TextLabel10.Parent = _Frame14

local u287 = false
local u288 = nil
local u289 = nil
local u290 = nil

_Frame14.InputBegan:Connect(function(p291)
    if p291.UserInputType == Enum.UserInputType.MouseButton1 then
        u287 = true
        u289 = p291.Position
        u290 = _Frame13.Position

        p291.Changed:Connect(function()
            if p291.UserInputState == Enum.UserInputState.End then
                u287 = false
            end
        end)
    end
end)
_Frame14.InputChanged:Connect(function(p292)
    if p292.UserInputType == Enum.UserInputType.MouseMovement then
        u288 = p292
    end
end)
_UserInputService.InputChanged:Connect(function(p293)
    if p293 == u288 and u287 then
        local v294 = p293.Position - u289

        _Frame13.Position = UDim2.new(u290.X.Scale, u290.X.Offset + v294.X, u290.Y.Scale, u290.Y.Offset + v294.Y)
    end
end);
(function(p295)
    coroutine.wrap(function()
        while p295 and p295.Parent do
            for v296 = 0, 255, 5 do
                p295.TextColor3 = Color3.fromHSV(v296 / 255, 1, 1)

                wait(0.05)
            end
        end
    end)()
end)(_TextLabel10)

local _LeftAlt = Enum.KeyCode.LeftAlt
local u298 = false

local function u299()
    u298 = not u298

    if u298 then
        _Frame13.Visible = true
        _Frame13.Size = UDim2.new(0, 0, 0, 0)
        _Frame13.Position = UDim2.new(0.5, 0, 0.5, 0)

        _TweenService:Create(_Frame13, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, 700, 0, 600),
            Position = UDim2.new(0.5, -350, 0.5, -300),
        }):Play()
    else
        _TweenService:Create(_Frame13, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 0, 0, 0),
            Position = UDim2.new(0.5, 0, 0.5, 0),
        }):Play()
        delay(0.5, function()
            _Frame13.Visible = false
        end)
    end
end

_UserInputService.InputBegan:Connect(function(p300)
    if p300.KeyCode == _LeftAlt then
        u299()
    end
end)

u10.LoaderAnimationConnection = _RunService.RenderStepped:Connect(function()
    if _ImageLabel and _ImageLabel.Rotation then
        _ImageLabel.Rotation = _ImageLabel.Rotation + 5
    end
end)

local u301 = tick()
local u302 = 3

u10.LoaderProgressConnection = _RunService.RenderStepped:Connect(function()
    local v303 = tick() - u301
    local v304 = math.clamp(v303 / u302, 0, 1)

    _Frame12.Size = UDim2.new(v304, 0, 1, 0)
end)

delay(u302, function()
    _TweenService:Create(_Frame10, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 1}):Play()
    _TweenService:Create(_TextLabel9, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 1}):Play()
    _TweenService:Create(_ImageLabel, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {ImageTransparency = 1}):Play()
    _TweenService:Create(_Frame12, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(1, 0, 1, 0),
    }):Play()
    _TweenService:Create(_Frame10, TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0),
    }):Play()

    _Frame10.Visible = false
    _Frame13.Visible = true
    _Frame13.Size = UDim2.new(0, 0, 0, 0)
    _Frame13.Position = UDim2.new(0.5, 0, 0.5, 0)

    _TweenService:Create(_Frame13, TweenInfo.new(1, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 700, 0, 600),
        Position = UDim2.new(0.5, -350, 0.5, -300),
    }):Play()
end)

local u305 = {}
local u306 = 'ESP'

local function u312(p307)
    u306 = p307

    local v308, v309, v310 = pairs(u305)

    while true do
        local v311

        v310, v311 = v308(v309, v310)

        if v310 == nil then
            break
        end

        v311.Visible = v310 == p307
    end
end

local v313, v314, v315 = ipairs({
    'ESP',
    'Aimbot',
    'Settings',
    'Misc',
    'Animals',
    'Info',
})
local u316 = u99
local u317 = u1
local u318 = _ReplicatedStorage
local u319 = u244
local u320 = u188
local u321 = _UserInputService
local u322 = _TweenService
local v323 = u10
local u324 = _Players
local u325 = u118
local u326 = _CurrentCamera
local u327 = u97
local u328 = u126
local v329 = _RunService
local u330 = u189
local u331 = _LocalPlayer
local u332 = u130
local v333 = u306
local u334 = u305
local u335 = _Frame13

while true do
    local u336

    v315, u336 = v313(v314, v315)

    if v315 == nil then
        break
    end

    local _TextButton5 = Instance.new('TextButton')

    _TextButton5.Size = UDim2.new(0, 90, 0, 30)
    _TextButton5.Position = UDim2.new(0, 55 + (v315 - 1) * 100, 0, 50)
    _TextButton5.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _TextButton5.Text = u336
    _TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton5.Font = Enum.Font.GothamBold
    _TextButton5.TextSize = 18
    _TextButton5.TextStrokeTransparency = 0.7
    _TextButton5.Parent = u335

    _TextButton5.MouseButton1Click:Connect(function()
        u312(u336)
    end)

    u334[u336] = Instance.new('Frame')
    u334[u336].Size = UDim2.new(1, -40, 1, -100)
    u334[u336].Position = UDim2.new(0, 20, 0, 90)
    u334[u336].BackgroundTransparency = 1
    u334[u336].Visible = u336 == v333
    u334[u336].Parent = u335
end

v19(u334.ESP, 'Enable ESP', 0, u317.ESPEnabled, function(p338)
    u317.ESPEnabled = p338

    u180()
end)
v19(u334.ESP, 'Show Names', 40, u317.ShowNames, function(p339)
    u317.ShowNames = p339

    u180()
end)
v19(u334.ESP, 'Show Health', 80, u317.ShowHealth, function(p340)
    u317.ShowHealth = p340

    u180()
end)
v19(u334.ESP, 'Show Distance', 120, u317.ShowDistance, function(p341)
    u317.ShowDistance = p341

    u180()
end)
v19(u334.ESP, 'Show Speed', 160, u317.ShowSpeed, function(p342)
    u317.ShowSpeed = p342

    u180()
end)
v19(u334.ESP, 'Show Predicted Pos', 200, u317.ShowPredictedPos, function(p343)
    u317.ShowPredictedPos = p343

    u180()
end)
v43(u334.ESP, 'Player ESP Text Size', 240, 10, 100, u317.PlayerESPTextSize, function(p344)
    u317.PlayerESPTextSize = p344

    u180()
end)
v96(u334.ESP, 'Player ESP Color', 280, u317.PlayerESPColor, function(p345)
    u317.PlayerESPColor = p345

    local v346 = u324
    local v347, v348, v349 = pairs(v346:GetPlayers())

    while true do
        local v350

        v349, v350 = v347(v348, v349)

        if v349 == nil then
            break
        end
        if v350 ~= u331 and (u332(v350) and v350.Character) and v350.Character:FindFirstChild('Highlight') then
            local _Highlight5 = v350.Character:FindFirstChild('Highlight')

            if _Highlight5 then
                _Highlight5.FillColor = u317.PlayerESPColor
                _Highlight5.OutlineColor = u317.PlayerESPColor
            end
        end
    end

    _Circle.Color = u317.PlayerESPColor
    _UIStroke.Color = u317.PlayerESPColor
end)
v19(u334.Aimbot, 'Aimbot', 0, u317.AimbotEnabled, function(p352)
    u317.AimbotEnabled = p352
end)
v19(u334.Aimbot, 'Godly Aim', 40, u317.GodlyAimEnabled, function(p353)
    u317.GodlyAimEnabled = p353
end)
v19(u334.Aimbot, 'Show FOV', 80, u317.ShowFOV, function(p354)
    u317.ShowFOV = p354
    _Circle.Visible = p354
end)
v43(u334.Aimbot, 'FOV Size', 120, 50, 500, u317.FOVSize, function(p355)
    u317.FOVSize = p355
    _Circle.Radius = p355
end)

local _TextLabel11 = Instance.new('TextLabel')

_TextLabel11.Size = UDim2.new(1, -20, 0, 30)
_TextLabel11.Position = UDim2.new(0, 10, 0, 190)
_TextLabel11.BackgroundTransparency = 1
_TextLabel11.Text = 'Target Part: ' .. u317.TargetPart
_TextLabel11.TextSize = 18
_TextLabel11.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel11.Font = Enum.Font.GothamBold
_TextLabel11.TextStrokeTransparency = 0.7
_TextLabel11.Parent = u334.Aimbot

local u357 = {
    'Head',
    'Torso',
    'RightLeg',
    'LeftLeg',
    'RightArm',
    'LeftArm',
    'Random',
}
local _TextButton6 = Instance.new('TextButton')

_TextButton6.Size = UDim2.new(1, -20, 0, 30)
_TextButton6.Position = UDim2.new(0, 10, 0, 230)
_TextButton6.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
_TextButton6.Text = 'Select Target Part'
_TextButton6.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton6.Font = Enum.Font.GothamBold
_TextButton6.TextSize = 18
_TextButton6.TextStrokeTransparency = 0.7
_TextButton6.Parent = u334.Aimbot

local u366 = (function()
    local _Frame15 = Instance.new('Frame')

    _Frame15.Size = UDim2.new(1, -20, 0, #u357 * 30)
    _Frame15.Position = UDim2.new(0, 10, 0, 270)
    _Frame15.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _Frame15.Visible = false
    _Frame15.Parent = u334.Aimbot

    local _UICorner16 = Instance.new('UICorner')

    _UICorner16.CornerRadius = UDim.new(0, 8)
    _UICorner16.Parent = _Frame15

    local v361, v362, v363 = ipairs(u357)

    while true do
        local u364

        v363, u364 = v361(v362, v363)

        if v363 == nil then
            break
        end

        local _TextButton7 = Instance.new('TextButton')

        _TextButton7.Size = UDim2.new(1, -10, 0, 30)
        _TextButton7.Position = UDim2.new(0, 5, 0, (v363 - 1) * 30)
        _TextButton7.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        _TextButton7.Text = u364
        _TextButton7.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton7.Font = Enum.Font.GothamBold
        _TextButton7.TextSize = 18
        _TextButton7.TextStrokeTransparency = 0.7
        _TextButton7.Parent = _Frame15

        _TextButton7.MouseButton1Click:Connect(function()
            u317.TargetPart = u364
            _TextLabel11.Text = 'Target Part: ' .. u317.TargetPart
            _Frame15.Visible = false
        end)
    end

    return _Frame15
end)()

_TextButton6.MouseButton1Click:Connect(function()
    u366.Visible = not u366.Visible
end)
v43(u334.Settings, 'Prediction Factor', 0, 0.5, 2, u317.predictionFactor, function(p367)
    u317.predictionFactor = p367
end)
v43(u334.Settings, 'Velocity History', 60, 2, 20, u317.velocityHistoryLength, function(p368)
    u317.velocityHistoryLength = p368
end)
v19(u334.Misc, 'No Clip', 0, u317.NoClipEnabled, function(p369)
    u317.NoClipEnabled = p369
end)
v19(u334.Misc, 'Chest ESP', 40, u317.ChestESPEnabled, function(p370)
    u317.ChestESPEnabled = p370

    u268()
end)
v43(u334.Misc, 'Chest ESP Text Size', 80, 10, 100, u317.ChestESPTextSize, function(p371)
    u317.ChestESPTextSize = p371

    u268()
end)
v19(u334.Animals, 'Animal ESP', 0, u317.AnimalESPEnabled, function(p372)
    u317.AnimalESPEnabled = p372

    u241()
end)
v43(u334.Animals, 'ESP Text Size', 40, 10, 40, u317.AnimalESPTextSize, function(p373)
    u317.AnimalESPTextSize = p373

    u241()
end)
v19(u334.Animals, 'Animal Highlight', 100, u317.AnimalHighlightEnabled, function(p374)
    u317.AnimalHighlightEnabled = p374

    u241()
end)
v43(u334.Animals, 'Animal FOV Size', 140, 50, 500, u317.AnimalFOVSize, function(p375)
    u317.AnimalFOVSize = p375
    _Circle2.Radius = p375
end)
v19(u334.Animals, 'Animal Aimbot', 180, u317.AnimalAimbotEnabled, function(p376)
    u317.AnimalAimbotEnabled = p376
end)
v19(u334.Animals, 'Show FOV for Animals', 220, u317.AnimalFOVEnabled, function(p377)
    u317.AnimalFOVEnabled = p377
    _Circle2.Visible = p377
end)
v96(u334.Animals, 'Animal ESP Color', 260, u317.AnimalESPColor, function(p378)
    u317.AnimalESPColor = p378

    u241()
end)
v96(u334.Animals, 'Animal Highlight Color', 320, u317.AnimalHighlightColor, function(p379)
    u317.AnimalHighlightColor = p379

    u241()
end)

local _TextLabel12 = Instance.new('TextLabel')

_TextLabel12.Size = UDim2.new(1, -40, 1, -40)
_TextLabel12.Position = UDim2.new(0, 20, 0, 20)
_TextLabel12.BackgroundTransparency = 1
_TextLabel12.Text = [[Made by: Sebi
Version: 1.0
WestWare - Enhanced Script
Features:
- ESP
- Aimbot
- Godly Aim
- No Clip
- Advanced Speed Tracking
- Dynamic Speed Prediction
- Comprehensive UI
- FOV-Based Targeting
- Animals ESP with Adjustable Text Size
- Customizable ESP Colors for Players and Animals
- Highlight Feature for Animals
- Animal Aimbot
- Separate FOV for Animals]]
_TextLabel12.TextSize = 18
_TextLabel12.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel12.Font = Enum.Font.GothamBold
_TextLabel12.TextStrokeTransparency = 0.7
_TextLabel12.TextWrapped = true
_TextLabel12.Parent = u334.Info

local _TextButton8 = Instance.new('TextButton')

_TextButton8.Size = UDim2.new(0, 180, 0, 30)
_TextButton8.Position = UDim2.new(0.5, -90, 1, -40)
_TextButton8.Text = 'Destroy Script'
_TextButton8.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
_TextButton8.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton8.Font = Enum.Font.GothamBold
_TextButton8.TextSize = 18
_TextButton8.TextStrokeTransparency = 0.5
_TextButton8.Parent = u335

_TextButton8.MouseButton1Click:Connect(function()
    local v382 = u322:Create(u335, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 0, 0, 0),
        Position = UDim2.new(0.5, 0, 0.5, 0),
    })

    v382:Play()
    v382.Completed:Connect(function()
        _ScreenGui:Destroy()
        _Circle:Remove()
        _Circle2:Remove()
        _Circle3:Remove()

        local v383 = u324
        local v384, v385, v386 = pairs(v383:GetPlayers())

        while true do
            local v387

            v386, v387 = v384(v385, v386)

            if v386 == nil then
                break
            end
            if v387.Character then
                local _Highlight6 = v387.Character:FindFirstChild('Highlight')

                if _Highlight6 then
                    _Highlight6:Destroy()
                end

                local _NameTag = v387.Character:FindFirstChild('NameTag')

                if _NameTag then
                    _NameTag:Destroy()
                end
            end
        end

        local v390, v391, v392 = pairs(u330)

        while true do
            local v393

            v392, v393 = v390(v391, v392)

            if v392 == nil then
                break
            end
            if v393.BillboardGui then
                v393.BillboardGui:Destroy()
            end
            if v393.Connection then
                v393.Connection:Disconnect()
            end

            u330[v392] = nil
        end

        local v394, v395, v396 = pairs(u319)

        while true do
            local v397

            v396, v397 = v394(v395, v396)

            if v396 == nil then
                break
            end
            if v397.BillboardGui then
                v397.BillboardGui:Destroy()
            end
            if v397.Highlight then
                v397.Highlight:Destroy()
            end
            if v397.Connection then
                v397.Connection:Disconnect()
            end

            u319[v396] = nil
        end
    end)
end)

v323.AimbotConnection = v329.RenderStepped:Connect(function()
    if u317.ShowFOV then
        local v398 = u321:GetMouseLocation()

        _Circle.Position = Vector2.new(v398.X, v398.Y)
        _Circle.Radius = u317.FOVSize
        _Circle.Visible = true
    else
        _Circle.Visible = false
    end
    if u317.AnimalFOVEnabled then
        local v399 = u321:GetMouseLocation()

        _Circle2.Position = Vector2.new(v399.X, v399.Y)
        _Circle2.Radius = u317.AnimalFOVSize
        _Circle2.Visible = true
    else
        _Circle2.Visible = false
    end
    if u317.NoClipEnabled and u331.Character then
        local v400, v401, v402 = pairs(u331.Character:GetDescendants())

        while true do
            local v403

            v402, v403 = v400(v401, v402)

            if v402 == nil then
                break
            end
            if v403:IsA('BasePart') and v403.CanCollide then
                v403.CanCollide = false
            end
        end
    elseif u331.Character then
        local v404, v405, v406 = pairs(u331.Character:GetDescendants())

        while true do
            local v407

            v406, v407 = v404(v405, v406)

            if v406 == nil then
                break
            end
            if v407:IsA('BasePart') and not v407.CanCollide then
                v407.CanCollide = true
            end
        end
    end

    local _Character2 = u331.Character

    if _Character2 then
        _Character2 = u331.Character:FindFirstChildOfClass('Tool')
    end
    if u317.AimbotEnabled and _Character2 then
        if u321:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
            if u317.lockedTarget and (u317.lockedTarget:FindFirstChild('HumanoidRootPart') and (u317.lockedTarget:FindFirstChildOfClass('Humanoid') and u317.lockedTarget:FindFirstChildOfClass('Humanoid').Health > 0)) then
                local _lockedTarget = u317.lockedTarget

                _lockedTarget:FindFirstChildOfClass('Humanoid')

                local v410 = u325(_lockedTarget)

                if v410 and u328(v410) then
                    local v411 = u327[_lockedTarget]
                    local v412 = v411 and v411.predictedPosition or v410.Position
                    local _ = u326.CFrame
                    local _Unit2 = (v412 - u326.CFrame.Position).Unit

                    u326.CFrame = CFrame.new(u326.CFrame.Position, u326.CFrame.Position + _Unit2)

                    if u321:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                        task.wait(0.02)

                        if u318:FindFirstChild('GunScripts') and (u318.GunScripts:FindFirstChild('Events') and u318.GunScripts.Events:FindFirstChild('Hit')) then
                            u318.GunScripts.Events.Hit:FireServer(v410, _Character2)
                        else
                            warn('Gun hit event not found.')
                        end
                    end
                else
                    u317.lockedTarget = nil
                end
            else
                local v414 = u144()

                if v414 and v414.Character then
                    u317.lockedTarget = v414.Character
                end
            end
        else
            u317.lockedTarget = nil
        end
    elseif u317.GodlyAimEnabled and _Character2 then
        u154(_Character2)
    end
    if u317.AnimalAimbotEnabled and u321:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
        local _AnimalFOVSize = u317.AnimalFOVSize
        local v416 = u320
        local v417, v418, v419 = pairs(v416:GetChildren())
        local v420 = nil

        while true do
            local v421

            v419, v421 = v417(v418, v419)

            if v419 == nil then
                break
            end
            if v421:IsA('Model') and v421:FindFirstChild('HumanoidRootPart') then
                local _Humanoid4 = v421:FindFirstChildOfClass('Humanoid')

                if _Humanoid4 and _Humanoid4.Health > 0 then
                    local _Head = v421:FindFirstChild('Head')

                    if _Head and u328(_Head) then
                        local v424, v425 = u326:WorldToScreenPoint(_Head.Position)

                        if v425 then
                            local v426 = u321:GetMouseLocation()
                            local _Magnitude7 = (Vector2.new(v424.X, v424.Y) - Vector2.new(v426.X, v426.Y)).Magnitude

                            if _Magnitude7 < _AnimalFOVSize then
                                if v424.Z > 0 then
                                    v420 = v421
                                    _AnimalFOVSize = _Magnitude7
                                end
                            end
                        end
                    end
                end
            end
        end

        if v420 then
            local v428 = u325(v420)

            if v428 and u328(v428) then
                local _Humanoid5 = v420:FindFirstChildOfClass('Humanoid')

                if _Humanoid5 and _Humanoid5.Health > 0 then
                    u326.CFrame = CFrame.new(u326.CFrame.Position, v428.Position)

                    if u321:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) then
                        task.wait(0.02)

                        if u318:FindFirstChild('GunScripts') and (u318.GunScripts:FindFirstChild('Events') and u318.GunScripts.Events:FindFirstChild('Hit')) then
                            u318.GunScripts.Events.Hit:FireServer(v428, _Character2)
                        else
                            warn('Gun hit event not found.')
                        end
                    end
                end
            end
        end
    end
end)

local v430, v431, v432 = pairs(u324:GetPlayers())

while true do
    local v433

    v432, v433 = v430(v431, v432)

    if v432 == nil then
        break
    end
    if v433.Character and v433.Character:FindFirstChild('HumanoidRootPart') then
        u316(v433)
    end
end

v323.PlayerRemovingConnection = u324.PlayerRemoving:Connect(function(p434)
    if u327[p434] then
        u327[p434] = nil
    end
end)
v323.PlayerAddedConnection = u324.PlayerAdded:Connect(function(p435)
    p435.CharacterAdded:Connect(function(_)
        wait(1)
        u316(p435)
        u180()
    end)
end)
