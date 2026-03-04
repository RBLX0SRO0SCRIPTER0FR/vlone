
if game.PlaceId ~= 17625359962 then
    warn('[\u{ff32}\u{a5}\u{4e59}\u{4e47}\u{30e1}] Script pr\u{e9}vu pour RIVALS (17625359962).')
end

local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local u3 = '71f18923566'

local function u182()
    local _RunService = game:GetService('RunService')
    local _UserInputService = game:GetService('UserInputService')
    local _TweenService = game:GetService('TweenService')
    local _Lighting = game:GetService('Lighting')
    local _CurrentCamera = workspace.CurrentCamera

    if not (getgenv and getgenv().Ryze_RivalsLoaded) then
        if getgenv then
            getgenv().Ryze_RivalsLoaded = true
        end

        local v9 = Color3.fromRGB(80, 0, 60)
        local u10 = Color3.fromRGB(255, 0, 120)
        local v11 = Color3.fromRGB(15, 0, 20)
        local _BlurEffect = Instance.new('BlurEffect')

        _BlurEffect.Size = 0
        _BlurEffect.Name = 'RyzeRivalsBlur'
        _BlurEffect.Parent = _Lighting

        _TweenService:Create(_BlurEffect, TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = 18}):Play()

        local _ScreenGui = Instance.new('ScreenGui')

        _ScreenGui.Name = 'Ryze_Rivals'
        _ScreenGui.ResetOnSpawn = false
        _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
        _ScreenGui.Parent = (function()
            local v14, v15 = pcall(function()
                return gethui()
            end)

            return v14 and v15 and v15 or game.CoreGui
        end)()

        local _Frame = Instance.new('Frame', _ScreenGui)

        _Frame.AnchorPoint = Vector2.new(0.5, 0.5)
        _Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
        _Frame.Size = UDim2.new(0, 680, 0, 380)
        _Frame.BackgroundColor3 = v11
        _Frame.BorderSizePixel = 0
        Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 12)

        local _UIStroke = Instance.new('UIStroke', _Frame)

        _UIStroke.Thickness = 1
        _UIStroke.Color = u10
        _UIStroke.Transparency = 0.25

        local _UIGradient = Instance.new('UIGradient', _Frame)

        _UIGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(25, 0, 30)),
            ColorSequenceKeypoint.new(0.5, v9),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(120, 0, 60)),
        })
        _UIGradient.Rotation = 45

        local _Frame2 = Instance.new('Frame', _Frame)

        _Frame2.Size = UDim2.new(1, 0, 0, 40)
        _Frame2.BackgroundTransparency = 1

        local _TextLabel = Instance.new('TextLabel', _Frame2)

        _TextLabel.Size = UDim2.new(0, 300, 1, 0)
        _TextLabel.Position = UDim2.new(0, 20, 0, 0)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.Text = '\u{fffd}\u{fffd}\u{a5}\u{4e59}\u{4e47}\u{30e1} | Rivals'
        _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.Font = Enum.Font.GothamBold
        _TextLabel.TextSize = 22
        _TextLabel.TextXAlignment = Enum.TextXAlignment.Left

        local _TextLabel2 = Instance.new('TextLabel', _Frame2)

        _TextLabel2.Size = UDim2.new(0, 320, 1, 0)
        _TextLabel2.Position = UDim2.new(0, 200, 0, 0)
        _TextLabel2.BackgroundTransparency = 1
        _TextLabel2.Text = 'Combat \u{2022} ESP \u{2022} Player \u{2022} ReadMe'
        _TextLabel2.TextColor3 = Color3.fromRGB(200, 160, 220)
        _TextLabel2.Font = Enum.Font.Gotham
        _TextLabel2.TextSize = 14
        _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left

        local _TextLabel3 = Instance.new('TextLabel', _Frame2)

        _TextLabel3.AnchorPoint = Vector2.new(1, 0)
        _TextLabel3.Position = UDim2.new(1, -20, 0, 0)
        _TextLabel3.Size = UDim2.new(0, 160, 1, 0)
        _TextLabel3.BackgroundTransparency = 1
        _TextLabel3.Text = '[RightShift] toggle'
        _TextLabel3.TextColor3 = Color3.fromRGB(200, 160, 220)
        _TextLabel3.Font = Enum.Font.Gotham
        _TextLabel3.TextSize = 14
        _TextLabel3.TextXAlignment = Enum.TextXAlignment.Right

        local _Frame3 = Instance.new('Frame', _Frame)

        _Frame3.Position = UDim2.new(0, 0, 0, 40)
        _Frame3.Size = UDim2.new(0, 180, 1, -40)
        _Frame3.BackgroundTransparency = 1

        local _UIListLayout = Instance.new('UIListLayout', _Frame3)

        _UIListLayout.FillDirection = Enum.FillDirection.Vertical
        _UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
        _UIListLayout.Padding = UDim.new(0, 4)

        local u25 = {}
        local u26 = nil

        local function u37(p27)
            u26 = p27

            local v28 = _Frame3
            local v29, v30, v31 = ipairs(v28:GetChildren())

            while true do
                local v32

                v31, v32 = v29(v30, v31)

                if v31 == nil then
                    break
                end
                if v32:IsA('TextButton') then
                    if v32.Name ~= p27 then
                        _TweenService:Create(v32, TweenInfo.new(0.15), {
                            BackgroundColor3 = Color3.fromRGB(20, 0, 25),
                            TextColor3 = Color3.fromRGB(180, 150, 190),
                        }):Play()
                    else
                        _TweenService:Create(v32, TweenInfo.new(0.15), {
                            BackgroundColor3 = Color3.fromRGB(90, 0, 70),
                            TextColor3 = Color3.new(1, 1, 1),
                        }):Play()
                    end
                end
            end

            local v33, v34, v35 = pairs(u25)

            while true do
                local v36

                v35, v36 = v33(v34, v35)

                if v35 == nil then
                    break
                end

                v36.Visible = v35 == p27
            end
        end

        local v38, v39, v40 = ipairs({
            {
                id = 'Combat',
                text = 'Combat',
                icon = '\u{fffd}\u{fffd}',
            },
            {
                id = 'ESP',
                text = 'ESP',
                icon = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
            },
            {
                id = 'Player',
                text = 'Player',
                icon = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
            },
            {
                id = 'ReadMe',
                text = 'ReadMe',
                icon = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
            },
        })
        local u41 = u25
        local v42 = _Frame3

        while true do
            local u43

            v40, u43 = v38(v39, v40)

            if v40 == nil then
                break
            end

            local _TextButton = Instance.new('TextButton', v42)

            _TextButton.Name = u43.id
            _TextButton.Size = UDim2.new(1, -10, 0, 34)
            _TextButton.Position = UDim2.new(0, 5, 0, 0)
            _TextButton.BackgroundColor3 = Color3.fromRGB(20, 0, 25)
            _TextButton.BorderSizePixel = 0
            _TextButton.AutoButtonColor = false
            _TextButton.Text = string.format('%s  %s', u43.icon, u43.text)
            _TextButton.TextColor3 = Color3.fromRGB(180, 150, 190)
            _TextButton.Font = Enum.Font.Gotham
            _TextButton.TextSize = 15
            Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 8)

            _TextButton.MouseButton1Click:Connect(function()
                u37(u43.id)
            end)
        end

        local _Frame4 = Instance.new('Frame', _Frame)

        _Frame4.Position = UDim2.new(0, 190, 0, 46)
        _Frame4.Size = UDim2.new(1, -200, 1, -56)
        _Frame4.BackgroundColor3 = Color3.fromRGB(12, 0, 16)
        _Frame4.BorderSizePixel = 0
        Instance.new('UICorner', _Frame4).CornerRadius = UDim.new(0, 10)

        local _UIStroke2 = Instance.new('UIStroke', _Frame4)

        _UIStroke2.Thickness = 1
        _UIStroke2.Color = Color3.fromRGB(120, 0, 80)
        _UIStroke2.Transparency = 0.4

        local function v51(p47)
            local _Frame5 = Instance.new('Frame', _Frame4)

            _Frame5.Size = UDim2.new(1, 0, 1, 0)
            _Frame5.BackgroundTransparency = 1
            _Frame5.Visible = false
            u41[p47] = _Frame5

            local _TextLabel4 = Instance.new('TextLabel', _Frame5)

            _TextLabel4.Position = UDim2.new(0, 16, 0, 8)
            _TextLabel4.Size = UDim2.new(1, -32, 0, 24)
            _TextLabel4.BackgroundTransparency = 1
            _TextLabel4.Text = p47
            _TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel4.Font = Enum.Font.GothamBold
            _TextLabel4.TextSize = 20
            _TextLabel4.TextXAlignment = Enum.TextXAlignment.Left

            local _Frame6 = Instance.new('Frame', _Frame5)

            _Frame6.Position = UDim2.new(0, 16, 0, 34)
            _Frame6.Size = UDim2.new(1, -32, 0, 1)
            _Frame6.BackgroundColor3 = Color3.fromRGB(80, 0, 60)
            _Frame6.BorderSizePixel = 0

            return _Frame5
        end

        local _Combat = v51('Combat')
        local _ESP = v51('ESP')
        local _Player = v51('Player')
        local _ReadMe = v51('ReadMe')

        u37('Combat')

        _Frame.Visible = true

        local u56 = true

        _UserInputService.InputBegan:Connect(function(p57, p58)
            if not p58 then
                if p57.KeyCode == Enum.KeyCode.RightShift then
                    u56 = not u56
                    _ScreenGui.Enabled = u56

                    local v59 = {
                        Size = u56 and 18 or 0,
                    }

                    _TweenService:Create(_BlurEffect, TweenInfo.new(0.25), v59):Play()
                end
            end
        end)

        local function u63(p60)
            if not p60 then
                return false
            end

            local _Character = p60.Character

            if not _Character then
                return false
            end

            local _Humanoid = _Character:FindFirstChildOfClass('Humanoid')

            if _Humanoid then
                _Humanoid = _Humanoid.Health > 0
            end

            return _Humanoid
        end
        local function u65(p64)
            if p64 then
                p64 = p64:FindFirstChild('HumanoidRootPart') or p64:FindFirstChild('Torso')
            end

            return p64
        end

        local u66 = {
            ESP = false,
            Tracer = false,
            ESPNames = false,
            Fly = false,
            FlySpeed = 60,
        }

        local function u68(p67)
            if p67 ~= _LocalPlayer then
                if u63(p67) then
                    return (not _LocalPlayer.Team or (not p67.Team or _LocalPlayer.Team ~= p67.Team)) and true or false
                else
                    return false
                end
            else
                return false
            end
        end
        local function v80(p69, p70, p71, p72, p73)
            local _TextButton2 = Instance.new('TextButton', p69)

            _TextButton2.Position = UDim2.new(0, 18, 0, p72)
            _TextButton2.Size = UDim2.new(0, 220, 0, 28)
            _TextButton2.BackgroundColor3 = Color3.fromRGB(40, 0, 30)
            _TextButton2.BorderSizePixel = 0
            _TextButton2.AutoButtonColor = false
            _TextButton2.TextColor3 = Color3.fromRGB(220, 200, 240)
            _TextButton2.Font = Enum.Font.Gotham
            _TextButton2.TextSize = 14
            _TextButton2.TextXAlignment = Enum.TextXAlignment.Left
            _TextButton2.Text = p70
            Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 8)

            local u75 = p71
            local _Frame7 = Instance.new('Frame', _TextButton2)

            _Frame7.AnchorPoint = Vector2.new(1, 0.5)
            _Frame7.Position = UDim2.new(1, -6, 0.5, 0)
            _Frame7.Size = UDim2.new(0, 40, 0, 18)
            _Frame7.BackgroundColor3 = u75 and u10 or Color3.fromRGB(60, 0, 40)
            _Frame7.BorderSizePixel = 0
            Instance.new('UICorner', _Frame7).CornerRadius = UDim.new(0, 8)

            local _Frame8 = Instance.new('Frame', _Frame7)

            _Frame8.AnchorPoint = Vector2.new(0, 0.5)
            _Frame8.Position = u75 and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0)
            _Frame8.Size = UDim2.new(0, 14, 0, 14)
            _Frame8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _Frame8.BorderSizePixel = 0
            Instance.new('UICorner', _Frame8).CornerRadius = UDim.new(1, 0)

            local function u79(p78)
                u75 = p78

                _TweenService:Create(_Frame7, TweenInfo.new(0.15), {
                    BackgroundColor3 = u75 and u10 or Color3.fromRGB(60, 0, 40),
                }):Play()
                _TweenService:Create(_Frame8, TweenInfo.new(0.15), {
                    Position = u75 and UDim2.new(1, -18, 0.5, 0) or UDim2.new(0, 2, 0.5, 0),
                }):Play()

                if p73 then
                    task.spawn(p73, u75)
                end
            end

            _TextButton2.MouseButton1Click:Connect(function()
                u79(not u75)
            end)
            u79(p71)

            return u79
        end

        local u81 = false

        (function(p82, p83, p84, p85)
            local _TextButton3 = Instance.new('TextButton', p82)

            _TextButton3.Position = UDim2.new(0, 18, 0, p84)
            _TextButton3.Size = UDim2.new(0, 260, 0, 30)
            _TextButton3.BackgroundColor3 = Color3.fromRGB(40, 0, 30)
            _TextButton3.BorderSizePixel = 0
            _TextButton3.AutoButtonColor = true
            _TextButton3.TextColor3 = Color3.fromRGB(220, 200, 240)
            _TextButton3.Font = Enum.Font.GothamBold
            _TextButton3.TextSize = 14
            _TextButton3.TextXAlignment = Enum.TextXAlignment.Center
            _TextButton3.Text = p83
            Instance.new('UICorner', _TextButton3).CornerRadius = UDim.new(0, 8)

            _TextButton3.MouseButton1Click:Connect(function()
                if p85 then
                    p85()
                end
            end)

            return _TextButton3
        end)(_Combat, 'Activer Silent Aim (Bolts)', 60, function()
            if not u81 then
                u81 = true

                local _Players2 = game:GetService('Players')
                local _RunService2 = game:GetService('RunService')
                local _UserInputService2 = game:GetService('UserInputService')
                local _LocalPlayer2 = _Players2.LocalPlayer
                local _CurrentCamera2 = workspace.CurrentCamera
                local u92 = nil
                local u93 = false
                local u94 = false
                local u95 = nil

                local function u96()
                    return _LocalPlayer2.PlayerGui.MainGui.MainFrame.Lobby.Currency.Visible == true
                end
                local function u108()
                    local _huge = math.huge
                    local v98 = _UserInputService2:GetMouseLocation()
                    local v99 = _Players2
                    local v100, v101, v102 = ipairs(v99:GetPlayers())
                    local v103 = nil

                    while true do
                        local v104

                        v102, v104 = v100(v101, v102)

                        if v102 == nil then
                            break
                        end
                        if v104 ~= _LocalPlayer2 and v104.Character and v104.Character:FindFirstChild('Head') then
                            local v105, v106 = _CurrentCamera2:WorldToViewportPoint(v104.Character.Head.Position)

                            if v106 then
                                local _Magnitude = (Vector2.new(v105.X, v105.Y) - v98).Magnitude

                                if _Magnitude < _huge then
                                    v103 = v104
                                    _huge = _Magnitude
                                end
                            end
                        end
                    end

                    return v103
                end
                local function u111()
                    if u92 and u92.Character and u92.Character:FindFirstChild('Head') then
                        local _Head = u92.Character.Head

                        if _CurrentCamera2:WorldToViewportPoint(_Head.Position).Z > 0 then
                            local _Position = _CurrentCamera2.CFrame.Position
                            local _ = (_Head.Position - _Position).Unit

                            _CurrentCamera2.CFrame = CFrame.new(_Position, _Head.Position)
                        end
                    end
                end
                local function u112()
                    if u95 then
                        u95:Disconnect()
                    end

                    u95 = _RunService2.Heartbeat:Connect(function()
                        if u93 or u94 then
                            if not u96() then
                                mouse1click()
                            end
                        else
                            u95:Disconnect()
                        end
                    end)
                end

                _UserInputService2.InputBegan:Connect(function(p113, p114)
                    if p113.UserInputType ~= Enum.UserInputType.MouseButton1 or p114 then
                        if p113.UserInputType == Enum.UserInputType.MouseButton2 and not (p114 or u94) then
                            u94 = true

                            u112()
                        end
                    elseif not u93 then
                        u93 = true

                        u112()
                    end
                end)
                _UserInputService2.InputEnded:Connect(function(p115, p116)
                    if p115.UserInputType ~= Enum.UserInputType.MouseButton1 or p116 then
                        if p115.UserInputType == Enum.UserInputType.MouseButton2 and not p116 then
                            u94 = false
                        end
                    else
                        u93 = false
                    end
                end)
                _RunService2.Heartbeat:Connect(function()
                    u92 = not u96() and u108()

                    if u92 then
                        u111()
                    end
                end)
            end
        end)

        local u117 = {}

        local function u120(p118)
            local v119 = u117[p118]

            if not v119 then
                v119 = {
                    Box = Drawing.new('Square'),
                    Name = Drawing.new('Text'),
                    Tracer = Drawing.new('Line'),
                }
                v119.Box.Color = Color3.fromRGB(255, 0, 120)
                v119.Box.Thickness = 1
                v119.Box.Filled = false
                v119.Name.Color = Color3.fromRGB(255, 255, 255)
                v119.Name.Size = 13
                v119.Name.Center = true
                v119.Name.Outline = true
                v119.Tracer.Color = Color3.fromRGB(255, 0, 120)
                v119.Tracer.Thickness = 1
                u117[p118] = v119
            end

            return v119
        end
        local function u123(p121)
            local v122 = u117[p121]

            if v122 then
                v122.Box.Visible = false
                v122.Name.Visible = false
                v122.Tracer.Visible = false
            end
        end

        _Players.PlayerRemoving:Connect(function(p124)
            local v125 = u117[p124]

            if v125 then
                v125.Box:Remove()
                v125.Name:Remove()
                v125.Tracer:Remove()

                u117[p124] = nil
            end
        end)
        v80(_ESP, 'ESP Boxes', u66.ESP, 48, function(p126)
            u66.ESP = p126
        end)
        v80(_ESP, 'ESP Names', u66.ESPNames, 82, function(p127)
            u66.ESPNames = p127
        end)
        v80(_ESP, 'ESP Tracers', u66.Tracer, 116, function(p128)
            u66.Tracer = p128
        end)
        _RunService.RenderStepped:Connect(function()
            if u66.ESP or (u66.Tracer or u66.ESPNames) then
                local v129 = _Players
                local v130, v131, v132 = ipairs(v129:GetPlayers())

                while true do
                    local v133

                    v132, v133 = v130(v131, v132)

                    if v132 == nil then
                        break
                    end
                    if v133 == _LocalPlayer or not u68(v133) then
                        u123(v133)
                    else
                        local _Character2 = v133.Character
                        local v135 = u65(_Character2)

                        if _Character2 then
                            _Character2 = _Character2:FindFirstChildOfClass('Humanoid')
                        end
                        if v135 and (_Character2 and _Character2.Health > 0) then
                            local v136, v137 = _CurrentCamera:WorldToViewportPoint(v135.Position)

                            if v137 then
                                local v138 = u120(v133)
                                local _Magnitude2 = (_CurrentCamera.CFrame.Position - v135.Position).Magnitude
                                local v140 = math.clamp(3200 / _Magnitude2, 40, 260)
                                local v141 = v140 * 0.5
                                local v142 = Vector2.new(v136.X - v141 / 2, v136.Y - v140 / 2)

                                v138.Box.Position = v142
                                v138.Box.Size = Vector2.new(v141, v140)
                                v138.Box.Visible = u66.ESP
                                v138.Name.Text = v133.Name .. ' [' .. math.floor(_Magnitude2) .. ']'
                                v138.Name.Position = Vector2.new(v136.X, v136.Y - v140 / 2 - 12)
                                v138.Name.Visible = u66.ESPNames
                                v138.Tracer.From = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y)
                                v138.Tracer.To = Vector2.new(v136.X, v136.Y + v140 / 2)
                                v138.Tracer.Visible = u66.Tracer
                            else
                                u123(v133)
                            end
                        else
                            u123(v133)
                        end
                    end
                end
            else
                local v143, v144, v145 = pairs(u117)

                while true do
                    local v146

                    v145, v146 = v143(v144, v145)

                    if v145 == nil then
                        break
                    end

                    v146.Box.Visible = false
                    v146.Name.Visible = false
                    v146.Tracer.Visible = false
                end
            end
        end)

        local u147 = false
        local u148 = nil

        local function u156(p149)
            u147 = p149

            if u147 and not u148 then
                local v150 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
                local _HumanoidRootPart = v150:WaitForChild('HumanoidRootPart')
                local _Humanoid2 = v150:FindFirstChildOfClass('Humanoid')

                if _Humanoid2 then
                    _Humanoid2.PlatformStand = true
                end

                u148 = _RunService.Heartbeat:Connect(function()
                    if u147 and (_HumanoidRootPart and _HumanoidRootPart.Parent) then
                        local v153 = Vector3.new()

                        if _UserInputService:IsKeyDown(Enum.KeyCode.W) then
                            v153 = v153 + _CurrentCamera.CFrame.LookVector
                        end
                        if _UserInputService:IsKeyDown(Enum.KeyCode.S) then
                            v153 = v153 - _CurrentCamera.CFrame.LookVector
                        end
                        if _UserInputService:IsKeyDown(Enum.KeyCode.A) then
                            v153 = v153 - _CurrentCamera.CFrame.RightVector
                        end
                        if _UserInputService:IsKeyDown(Enum.KeyCode.D) then
                            v153 = v153 + _CurrentCamera.CFrame.RightVector
                        end
                        if _UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                            v153 = v153 + Vector3.new(0, 1, 0)
                        end
                        if _UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then
                            v153 = v153 - Vector3.new(0, 1, 0)
                        end
                        if v153.Magnitude > 0 then
                            v153 = v153.Unit * u66.FlySpeed
                        end

                        _HumanoidRootPart.Velocity = v153
                    end
                end)
            elseif not u147 and u148 then
                u148:Disconnect()

                u148 = nil

                local _Character3 = _LocalPlayer.Character
                local v155 = _Character3 and _Character3:FindFirstChildOfClass('Humanoid')

                if v155 then
                    v155.PlatformStand = false

                    v155:ChangeState(Enum.HumanoidStateType.Running)
                end
            end
        end

        v80(_Player, 'Fly (WASD + SPACE/CTRL)', false, 48, function(p157)
            u66.Fly = p157

            u156(p157)
        end);
        (function(p158, p159, p160, p161, p162, p163, p164)
            local _Frame9 = Instance.new('Frame', p158)

            _Frame9.Position = UDim2.new(0, 18, 0, p163)
            _Frame9.Size = UDim2.new(0, 260, 0, 46)
            _Frame9.BackgroundTransparency = 1

            local _TextLabel5 = Instance.new('TextLabel', _Frame9)

            _TextLabel5.Size = UDim2.new(1, 0, 0, 18)
            _TextLabel5.BackgroundTransparency = 1
            _TextLabel5.Text = p159 .. ': ' .. tostring(p162)
            _TextLabel5.TextColor3 = Color3.fromRGB(220, 200, 240)
            _TextLabel5.Font = Enum.Font.Gotham
            _TextLabel5.TextSize = 13
            _TextLabel5.TextXAlignment = Enum.TextXAlignment.Left

            local _Frame10 = Instance.new('Frame', _Frame9)

            _Frame10.Position = UDim2.new(0, 0, 0, 26)
            _Frame10.Size = UDim2.new(1, 0, 0, 6)
            _Frame10.BackgroundColor3 = Color3.fromRGB(50, 0, 40)
            _Frame10.BorderSizePixel = 0
            Instance.new('UICorner', _Frame10).CornerRadius = UDim.new(0, 4)

            local _Frame11 = Instance.new('Frame', _Frame10)

            _Frame11.AnchorPoint = Vector2.new(0.5, 0.5)
            _Frame11.Size = UDim2.new(0, 12, 0, 12)
            _Frame11.BackgroundColor3 = u10
            _Frame11.BorderSizePixel = 0
            Instance.new('UICorner', _Frame11).CornerRadius = UDim.new(1, 0)

            local u169 = false
            local u170 = p162

            local function u173(p171)
                local v172 = math.clamp((p171 - _Frame10.AbsolutePosition.X) / _Frame10.AbsoluteSize.X, 0, 1)

                u170 = math.floor(p160 + (p161 - p160) * v172)
                _Frame11.Position = UDim2.new(v172, 0, 0.5, 0)
                _TextLabel5.Text = p159 .. ': ' .. tostring(u170)

                if p164 then
                    task.spawn(p164, u170)
                end
            end

            _Frame11.InputBegan:Connect(function(p174)
                if p174.UserInputType == Enum.UserInputType.MouseButton1 then
                    u169 = true
                end
            end)
            _Frame10.InputBegan:Connect(function(p175)
                if p175.UserInputType == Enum.UserInputType.MouseButton1 then
                    u169 = true

                    u173(p175.Position.X)
                end
            end)
            _UserInputService.InputEnded:Connect(function(p176)
                if p176.UserInputType == Enum.UserInputType.MouseButton1 then
                    u169 = false
                end
            end)
            _UserInputService.InputChanged:Connect(function(p177)
                if u169 and p177.UserInputType == Enum.UserInputType.MouseMovement then
                    u173(p177.Position.X)
                end
            end)
            task.delay(0.1, function()
                if _Frame10.AbsoluteSize.X > 0 then
                    u173(_Frame10.AbsolutePosition.X + _Frame10.AbsoluteSize.X * ((p162 - p160) / (p161 - p160)))
                end
            end)

            return function(p178)
                local v179 = math.clamp(p178, p160, p161)

                u173(_Frame10.AbsolutePosition.X + _Frame10.AbsoluteSize.X * ((v179 - p160) / (p161 - p160)))
            end
        end)(_Player, 'Fly Speed', 20, 200, u66.FlySpeed, 94, function(p180)
            u66.FlySpeed = p180
        end)
        _LocalPlayer.CharacterAdded:Connect(function(_)
            if u147 then
                task.wait(0.2)
                u156(true)
            end
        end)

        local _TextLabel6 = Instance.new('TextLabel', _ReadMe)

        _TextLabel6.Position = UDim2.new(0, 18, 0, 60)
        _TextLabel6.Size = UDim2.new(1, -36, 0, 80)
        _TextLabel6.BackgroundTransparency = 1
        _TextLabel6.TextWrapped = true
        _TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
        _TextLabel6.TextYAlignment = Enum.TextYAlignment.Top
        _TextLabel6.TextColor3 = Color3.fromRGB(220, 200, 240)
        _TextLabel6.Font = Enum.Font.Gotham
        _TextLabel6.TextSize = 14
        _TextLabel6.Text = '\u{fffd}\u{fffd}\u{a5}\u{4e59}\u{4e47}\u{30e1} Rivals \u{2013} ESP, Silent Aim, Fly\nOptimis\u{e9}.'
    end
end

local _ScreenGui2 = Instance.new('ScreenGui')

_ScreenGui2.Name = 'Ryze_KeySystem'
_ScreenGui2.ResetOnSpawn = false
_ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Global
_ScreenGui2.Parent = game.CoreGui

local _Frame12 = Instance.new('Frame', _ScreenGui2)

_Frame12.Size = UDim2.new(0, 300, 0, 150)
_Frame12.Position = UDim2.new(0.5, -150, 0.5, -75)
_Frame12.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_Frame12.BorderSizePixel = 0
Instance.new('UICorner', _Frame12).CornerRadius = UDim.new(0, 8)

local _TextLabel7 = Instance.new('TextLabel', _Frame12)

_TextLabel7.Size = UDim2.new(1, 0, 0, 40)
_TextLabel7.Position = UDim2.new(0, 0, 0, 0)
_TextLabel7.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_TextLabel7.Text = '\u{fffd}\u{fffd}\u{a5}\u{4e59}\u{4e47}\u{30e1} | Rivals Key'
_TextLabel7.TextColor3 = Color3.new(1, 1, 1)
_TextLabel7.Font = Enum.Font.SourceSansSemibold
_TextLabel7.TextSize = 20

local _TextBox = Instance.new('TextBox', _Frame12)

_TextBox.PlaceholderText = 'Enter key here...'
_TextBox.Size = UDim2.new(0.8, 0, 0, 30)
_TextBox.Position = UDim2.new(0.1, 0, 0.45, 0)
_TextBox.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_TextBox.TextColor3 = Color3.new(1, 1, 1)
_TextBox.Font = Enum.Font.SourceSans
_TextBox.TextSize = 18
_TextBox.ClearTextOnFocus = false

local _TextButton4 = Instance.new('TextButton', _Frame12)

_TextButton4.Size = UDim2.new(0.8, 0, 0, 30)
_TextButton4.Position = UDim2.new(0.1, 0, 0.75, 0)
_TextButton4.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
_TextButton4.Text = 'Submit'
_TextButton4.TextColor3 = Color3.new(1, 1, 1)
_TextButton4.Font = Enum.Font.SourceSansBold
_TextButton4.TextSize = 18

_TextButton4.MouseButton1Click:Connect(function()
    if _TextBox.Text ~= u3 then
        _TextBox.Text = 'Invalid key!'

        task.delay(1, function()
            if _TextBox then
                _TextBox.Text = ''
            end
        end)
    else
        _ScreenGui2:Destroy()
        u182()
    end
end)
