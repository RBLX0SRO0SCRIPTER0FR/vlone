
local u1 = getfenv and getfenv() or _G
local v2 = getgenv or function()
    return u1
end

for v3 = 1, 10 do
    local v4 = v3

    u1['Aimbot' .. v4] = nil
    v2()['Aimbot' .. v4] = nil
    u1['AimAssist' .. v4] = nil
    v2()['AimAssist' .. v4] = nil
end

u1.Aimbot = nil
u1.AimAssist = nil
u1._A = nil
v2().Aimbot = nil
v2().AimAssist = nil
v2()._A = nil

local u13 = {
    Players = (function()
        local v5, v6 = pcall(function()
            return game:GetService('Players')
        end)

        return v5 and v6 and v6 or nil
    end)(),
    RunService = (function()
        local v7, v8 = pcall(function()
            return game:GetService('RunService')
        end)

        return v7 and v8 and v8 or nil
    end)(),
    UserInputService = (function()
        local v9, v10 = pcall(function()
            return game:GetService('UserInputService')
        end)

        return v9 and v10 and v10 or nil
    end)(),
    Camera = (function()
        local v11, v12 = pcall(function()
            return workspace.CurrentCamera
        end)

        return v11 and v12 and v12 or nil
    end)(),
}

if u13.Players and u13.RunService then
    local u14 = {
        Active = false,
        InputActive = false,
        Smoothing = 0.12,
        DetectionRange = 120,
        CheckTeam = false,
        TargetBone = 'Head',
        InterfaceVisible = true,
        ShowRangeIndicator = false,
        RangeIndicatorSize = 120,
        _lastTargetUpdate = 0,
        _targetUpdateDelay = 0.15,
        _currentTarget = nil,
        _playerCache = {},
        _lastRangeUpdate = 0,
        _rangeUpdateDelay = 0.08,
    }
    local u26 = {
        RandomDelay = function(p15, p16)
            return math.random(p15 * 1000, p16 * 1000) / 1000
        end,
        ShallowCopy = function(p17)
            local v18, v19, v20 = pairs(p17)
            local v21 = {}

            while true do
                local v22

                v20, v22 = v18(v19, v20)

                if v20 == nil then
                    break
                end

                v21[v20] = v22
            end

            return v21
        end,
        Clamp = function(p23, p24, p25)
            return math.max(p24, math.min(p25, p23))
        end,
    }

    local function u66()
        local v64, v65 = pcall(function()
            local _ScreenGui = Instance.new('ScreenGui')

            _ScreenGui.Name = 'UI_' .. tostring(math.random(10000, 99999))
            _ScreenGui.ResetOnSpawn = false

            if syn and syn.protect_gui then
                pcall(syn.protect_gui, _ScreenGui)
            end

            _ScreenGui.Parent = game:GetService('CoreGui')

            local _Frame = Instance.new('Frame')

            _Frame.Size = UDim2.new(0, 175, 0, 180)
            _Frame.Position = UDim2.new(0, 15, 0, 15)
            _Frame.BackgroundColor3 = Color3.new(0.1, 0.1, 0.1)
            _Frame.BackgroundTransparency = 0.3
            _Frame.BorderSizePixel = 0
            _Frame.Visible = u14.InterfaceVisible
            _Frame.Parent = _ScreenGui

            local _UICorner = Instance.new('UICorner')

            _UICorner.CornerRadius = UDim.new(0, 6)
            _UICorner.Parent = _Frame

            local _Frame2 = Instance.new('Frame')

            _Frame2.Size = UDim2.new(1, 0, 0, 20)
            _Frame2.Position = UDim2.new(0, 0, 0, 0)
            _Frame2.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
            _Frame2.BackgroundTransparency = 0.5
            _Frame2.BorderSizePixel = 0
            _Frame2.Parent = _Frame

            local _UICorner2 = Instance.new('UICorner')

            _UICorner2.CornerRadius = UDim.new(0, 6)
            _UICorner2.Parent = _Frame2

            local _TextLabel = Instance.new('TextLabel')

            _TextLabel.Size = UDim2.new(1, -10, 1, 0)
            _TextLabel.Position = UDim2.new(0, 5, 0, 0)
            _TextLabel.BackgroundTransparency = 1
            _TextLabel.Text = '#1 Aimbot Universal'
            _TextLabel.TextColor3 = Color3.new(1, 1, 1)
            _TextLabel.TextSize = 12
            _TextLabel.Font = Enum.Font.Gotham
            _TextLabel.TextXAlignment = Enum.TextXAlignment.Left
            _TextLabel.Parent = _Frame2

            local _TextButton = Instance.new('TextButton')

            _TextButton.Size = UDim2.new(0.4, 0, 0, 24)
            _TextButton.Position = UDim2.new(0.05, 0, 0, 25)
            _TextButton.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
            _TextButton.BackgroundTransparency = 0.4
            _TextButton.TextColor3 = Color3.new(1, 1, 1)
            _TextButton.Text = 'INACTIVE'
            _TextButton.TextSize = 11
            _TextButton.Font = Enum.Font.Gotham
            _TextButton.Parent = _Frame

            local _UICorner3 = Instance.new('UICorner')

            _UICorner3.CornerRadius = UDim.new(0, 4)
            _UICorner3.Parent = _TextButton

            local _Frame3 = Instance.new('Frame')

            _Frame3.Size = UDim2.new(0.4, 0, 0, 24)
            _Frame3.Position = UDim2.new(0.55, 0, 0, 25)
            _Frame3.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
            _Frame3.BackgroundTransparency = 0.4
            _Frame3.BorderSizePixel = 0
            _Frame3.Parent = _Frame

            local _UICorner4 = Instance.new('UICorner')

            _UICorner4.CornerRadius = UDim.new(0, 4)
            _UICorner4.Parent = _Frame3

            local _TextButton2 = Instance.new('TextButton')

            _TextButton2.Size = UDim2.new(1, 0, 1, 0)
            _TextButton2.Position = UDim2.new(0, 0, 0, 0)
            _TextButton2.BackgroundTransparency = 1
            _TextButton2.Text = u14.TargetBone
            _TextButton2.TextColor3 = Color3.new(1, 1, 1)
            _TextButton2.TextSize = 10
            _TextButton2.Font = Enum.Font.Gotham
            _TextButton2.Parent = _Frame3

            local _Frame4 = Instance.new('Frame')

            _Frame4.Size = UDim2.new(1, 0, 0, 75)
            _Frame4.Position = UDim2.new(0, 0, 1, 2)
            _Frame4.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
            _Frame4.BackgroundTransparency = 0.2
            _Frame4.BorderSizePixel = 0
            _Frame4.Visible = false
            _Frame4.Parent = _Frame3

            local _UICorner5 = Instance.new('UICorner')

            _UICorner5.CornerRadius = UDim.new(0, 4)
            _UICorner5.Parent = _Frame4

            local _UIListLayout = Instance.new('UIListLayout')

            _UIListLayout.Padding = UDim.new(0, 1)
            _UIListLayout.Parent = _Frame4

            local v41, v42, v43 = ipairs({
                'Head',
                'Torso',
                'Random',
            })
            local u44 = false

            while true do
                local u45

                v43, u45 = v41(v42, v43)

                if v43 == nil then
                    break
                end

                local _TextButton3 = Instance.new('TextButton')

                _TextButton3.Size = UDim2.new(1, 0, 0, 24)
                _TextButton3.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
                _TextButton3.BackgroundTransparency = 0.4
                _TextButton3.Text = u45
                _TextButton3.TextColor3 = Color3.new(1, 1, 1)
                _TextButton3.TextSize = 10
                _TextButton3.Font = Enum.Font.Gotham
                _TextButton3.Parent = _Frame4

                _TextButton3.MouseButton1Click:Connect(function()
                    u14.TargetBone = u45
                    _TextButton2.Text = u45
                    _Frame4.Visible = false
                    u44 = false
                end)
            end

            local _TextButton4 = Instance.new('TextButton')

            _TextButton4.Size = UDim2.new(0.4, 0, 0, 24)
            _TextButton4.Position = UDim2.new(0.05, 0, 0, 85)
            _TextButton4.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
            _TextButton4.BackgroundTransparency = 0.4
            _TextButton4.TextColor3 = Color3.new(1, 1, 1)
            _TextButton4.Text = 'TEAM: OFF'
            _TextButton4.TextSize = 10
            _TextButton4.Font = Enum.Font.Gotham
            _TextButton4.Parent = _Frame

            local _UICorner6 = Instance.new('UICorner')

            _UICorner6.CornerRadius = UDim.new(0, 4)
            _UICorner6.Parent = _TextButton4

            local _TextButton5 = Instance.new('TextButton')

            _TextButton5.Size = UDim2.new(0.4, 0, 0, 24)
            _TextButton5.Position = UDim2.new(0.55, 0, 0, 85)
            _TextButton5.BackgroundColor3 = Color3.new(0.3, 0.3, 0.3)
            _TextButton5.BackgroundTransparency = 0.4
            _TextButton5.TextColor3 = Color3.new(1, 1, 1)
            _TextButton5.Text = 'RANGE: OFF'
            _TextButton5.TextSize = 10
            _TextButton5.Font = Enum.Font.Gotham
            _TextButton5.Parent = _Frame

            local _UICorner7 = Instance.new('UICorner')

            _UICorner7.CornerRadius = UDim.new(0, 4)
            _UICorner7.Parent = _TextButton5

            local _TextLabel2 = Instance.new('TextLabel')

            _TextLabel2.Size = UDim2.new(0.9, 0, 0, 12)
            _TextLabel2.Position = UDim2.new(0.05, 0, 0, 55)
            _TextLabel2.BackgroundTransparency = 1
            _TextLabel2.Text = 'SMOOTHING: ' .. u14.Smoothing
            _TextLabel2.TextColor3 = Color3.new(1, 1, 1)
            _TextLabel2.TextSize = 9
            _TextLabel2.Font = Enum.Font.Gotham
            _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
            _TextLabel2.Parent = _Frame

            local _Frame5 = Instance.new('Frame')

            _Frame5.Size = UDim2.new(0.9, 0, 0, 4)
            _Frame5.Position = UDim2.new(0.05, 0, 0, 70)
            _Frame5.BackgroundColor3 = Color3.new(0.4, 0.4, 0.4)
            _Frame5.BorderSizePixel = 0
            _Frame5.Parent = _Frame

            local _Frame6 = Instance.new('Frame')

            _Frame6.Size = UDim2.new(u14.Smoothing / 0.5, 0, 1, 0)
            _Frame6.BackgroundColor3 = Color3.new(0.8, 0.8, 0.8)
            _Frame6.BorderSizePixel = 0
            _Frame6.Parent = _Frame5

            local _UICorner8 = Instance.new('UICorner')

            _UICorner8.CornerRadius = UDim.new(0, 2)
            _UICorner8.Parent = _Frame5

            local _TextButton6 = Instance.new('TextButton')

            _TextButton6.Size = UDim2.new(0, 12, 0, 12)
            _TextButton6.Position = UDim2.new(u14.Smoothing / 0.5, -6, 0, -4)
            _TextButton6.BackgroundColor3 = Color3.new(1, 1, 1)
            _TextButton6.BorderSizePixel = 0
            _TextButton6.Text = ''
            _TextButton6.ZIndex = 2
            _TextButton6.Parent = _Frame5

            local _UICorner9 = Instance.new('UICorner')

            _UICorner9.CornerRadius = UDim.new(1, 0)
            _UICorner9.Parent = _TextButton6

            local _TextLabel3 = Instance.new('TextLabel')

            _TextLabel3.Size = UDim2.new(0.9, 0, 0, 12)
            _TextLabel3.Position = UDim2.new(0.05, 0, 0, 115)
            _TextLabel3.BackgroundTransparency = 1
            _TextLabel3.Text = 'RANGE: ' .. u14.RangeIndicatorSize
            _TextLabel3.TextColor3 = Color3.new(1, 1, 1)
            _TextLabel3.TextSize = 9
            _TextLabel3.Font = Enum.Font.Gotham
            _TextLabel3.TextXAlignment = Enum.TextXAlignment.Left
            _TextLabel3.Parent = _Frame

            local _Frame7 = Instance.new('Frame')

            _Frame7.Size = UDim2.new(0.9, 0, 0, 4)
            _Frame7.Position = UDim2.new(0.05, 0, 0, 130)
            _Frame7.BackgroundColor3 = Color3.new(0.4, 0.4, 0.4)
            _Frame7.BorderSizePixel = 0
            _Frame7.Parent = _Frame

            local _Frame8 = Instance.new('Frame')

            _Frame8.Size = UDim2.new(u14.RangeIndicatorSize / 250, 0, 1, 0)
            _Frame8.BackgroundColor3 = Color3.new(0.8, 0.8, 0.8)
            _Frame8.BorderSizePixel = 0
            _Frame8.Parent = _Frame7

            local _UICorner10 = Instance.new('UICorner')

            _UICorner10.CornerRadius = UDim.new(0, 2)
            _UICorner10.Parent = _Frame7

            local _TextButton7 = Instance.new('TextButton')

            _TextButton7.Size = UDim2.new(0, 12, 0, 12)
            _TextButton7.Position = UDim2.new(u14.RangeIndicatorSize / 250, -6, 0, -4)
            _TextButton7.BackgroundColor3 = Color3.new(1, 1, 1)
            _TextButton7.BorderSizePixel = 0
            _TextButton7.Text = ''
            _TextButton7.ZIndex = 2
            _TextButton7.Parent = _Frame7

            local _UICorner11 = Instance.new('UICorner')

            _UICorner11.CornerRadius = UDim.new(1, 0)
            _UICorner11.Parent = _TextButton7

            local _TextLabel4 = Instance.new('TextLabel')

            _TextLabel4.Size = UDim2.new(1, 0, 0, 15)
            _TextLabel4.Position = UDim2.new(0, 0, 0, 160)
            _TextLabel4.BackgroundTransparency = 1
            _TextLabel4.Text = 'Credit: Scripybara'
            _TextLabel4.TextColor3 = Color3.new(1, 1, 1)
            _TextLabel4.TextSize = 9
            _TextLabel4.Font = Enum.Font.Gotham
            _TextLabel4.Parent = _Frame

            return {
                ScreenGui = _ScreenGui,
                MainFrame = _Frame,
                TitleBar = _Frame2,
                ToggleBtn = _TextButton,
                DropdownFrame = _Frame3,
                DropdownButton = _TextButton2,
                OptionsFrame = _Frame4,
                TeamToggle = _TextButton4,
                RangeToggle = _TextButton5,
                SmoothLabel = _TextLabel2,
                SmoothSlider = _Frame5,
                SmoothFill = _Frame6,
                SmoothHandle = _TextButton6,
                RangeLabel = _TextLabel3,
                RangeSlider = _Frame7,
                RangeFill = _Frame8,
                RangeHandle = _TextButton7,
            }
        end)

        return v64 and v65 and v65 or nil
    end
    local function u79(p67, p68)
        local u69 = false
        local u70 = nil
        local u71 = nil
        local u72 = nil

        local function u75(p73)
            local v74 = p73.Position - u71

            p67.Position = UDim2.new(u72.X.Scale, u72.X.Offset + v74.X, u72.Y.Scale, u72.Y.Offset + v74.Y)
        end

        p68.InputBegan:Connect(function(p76)
            if p76.UserInputType == Enum.UserInputType.MouseButton1 then
                u69 = true
                u71 = p76.Position
                u72 = p67.Position

                p76.Changed:Connect(function()
                    if p76.UserInputState == Enum.UserInputState.End then
                        u69 = false
                    end
                end)
            end
        end)
        p68.InputChanged:Connect(function(p77)
            if p77.UserInputType == Enum.UserInputType.MouseMovement then
                u70 = p77
            end
        end)
        u13.UserInputService.InputChanged:Connect(function(p78)
            if p78 == u70 and u69 then
                u75(p78)
            end
        end)
    end
    local function u101()
        local v80 = tick()

        if v80 - u14._lastTargetUpdate < u14._targetUpdateDelay and u14._currentTarget then
            return u14._currentTarget
        end

        u14._lastTargetUpdate = v80

        local _LocalPlayer = u13.Players.LocalPlayer

        if not (_LocalPlayer and _LocalPlayer.Character) then
            u14._currentTarget = nil

            return nil
        end

        local v82 = nil
        local _RangeIndicatorSize = u14.RangeIndicatorSize
        local v84 = Vector2.new(u13.UserInputService:GetMouseLocation().X, u13.UserInputService:GetMouseLocation().Y)

        if #u14._playerCache == 0 then
            local v85, v86, v87 = pairs(u13.Players:GetPlayers())

            while true do
                local v88

                v87, v88 = v85(v86, v87)

                if v87 == nil then
                    break
                end
                if v88 ~= _LocalPlayer then
                    table.insert(u14._playerCache, v88)
                end
            end
        end

        local v89, v90, v91 = ipairs(u14._playerCache)

        while true do
            local v92

            v91, v92 = v89(v90, v91)

            if v91 == nil then
                v92 = v82

                break
            end

            local u93 = false

            local function v94()
                u93 = true
            end

            local v95

            if u14.CheckTeam and (v92.Team and (_LocalPlayer.Team and v92.Team == _LocalPlayer.Team)) then
                v95 = _RangeIndicatorSize
                v92 = v82
            else
                if not v92.Character then
                    v94()
                end

                local _Humanoid = v92.Character:FindFirstChildOfClass('Humanoid')

                if not _Humanoid or _Humanoid.Health <= 0 then
                    v94()
                end

                local _TargetBone = u14.TargetBone

                if _TargetBone == 'Random' then
                    _TargetBone = ({
                        'Head',
                        'Torso',
                        'HumanoidRootPart',
                    })[math.random(1, 3)]
                end

                local v98 = v92.Character:FindFirstChild(_TargetBone)

                if not v98 then
                    v94()
                end

                local v99, v100 = u13.Camera:WorldToViewportPoint(v98.Position)

                if v100 then
                    v95 = (v84 - Vector2.new(v99.X, v99.Y)).Magnitude

                    if v95 >= _RangeIndicatorSize then
                        v95 = _RangeIndicatorSize
                        v92 = v82
                    end
                else
                    v95 = _RangeIndicatorSize
                    v92 = v82
                end
            end
            if u93 then
                break
            end

            _RangeIndicatorSize = v95
            v82 = v92
        end

        u14._currentTarget = v92

        return v92
    end
    local function u108()
        if u14.Active and u14.InputActive then
            local v102 = u101()

            if v102 and v102.Character then
                local _TargetBone2 = u14.TargetBone

                if _TargetBone2 == 'Random' then
                    _TargetBone2 = ({
                        'Head',
                        'Torso',
                        'HumanoidRootPart',
                    })[math.random(1, 3)]
                end

                local v104 = v102.Character:FindFirstChild(_TargetBone2)

                if v104 then
                    local _Position = v104.Position
                    local _Position2 = u13.Camera.CFrame.Position

                    if u14.Smoothing > 0.02 then
                        local v107 = CFrame.new(_Position2, _Position)

                        u13.Camera.CFrame = u13.Camera.CFrame:Lerp(v107, u14.Smoothing * u26.RandomDelay(0.8, 1.2))
                    else
                        u13.Camera.CFrame = CFrame.new(_Position2, _Position)
                    end
                end
            else
                return
            end
        else
            return
        end
    end

    local u109 = nil

    local function u115()
        if u14.ShowRangeIndicator then
            local v110 = tick()

            if v110 - u14._lastRangeUpdate >= u14._rangeUpdateDelay then
                u14._lastRangeUpdate = v110

                if not u109 then
                    local v112, v113 = pcall(function()
                        local _Circle = Drawing.new('Circle')

                        _Circle.Visible = false
                        _Circle.Radius = u14.RangeIndicatorSize
                        _Circle.Color = Color3.new(1, 1, 1)
                        _Circle.Thickness = 1.5
                        _Circle.Filled = false
                        _Circle.Transparency = 0.7

                        return _Circle
                    end)

                    if v112 then
                        u109 = v113
                    end
                end
                if u109 then
                    local v114 = u13.UserInputService:GetMouseLocation()

                    u109.Position = Vector2.new(v114.X, v114.Y)
                    u109.Radius = u14.RangeIndicatorSize
                    u109.Visible = true
                end
            end
        else
            if u109 then
                u109.Visible = false
            end

            return
        end
    end
    local function u121()
        local u116 = false

        UI.DropdownButton.MouseButton1Click:Connect(function()
            u116 = not u116
            UI.OptionsFrame.Visible = u116
        end)
        u13.UserInputService.InputBegan:Connect(function(p117)
            if p117.UserInputType == Enum.UserInputType.MouseButton1 and u116 then
                local _Position3 = p117.Position
                local _AbsolutePosition = UI.DropdownFrame.AbsolutePosition
                local _AbsoluteSize = UI.DropdownFrame.AbsoluteSize

                if _Position3.X < _AbsolutePosition.X or (_Position3.X > _AbsolutePosition.X + _AbsoluteSize.X or (_Position3.Y < _AbsolutePosition.Y or _Position3.Y > _AbsolutePosition.Y + _AbsoluteSize.Y + 75)) then
                    UI.OptionsFrame.Visible = false
                    u116 = false
                end
            end
        end)
    end
    local function u136()
        local u122 = false

        UI.SmoothHandle.MouseButton1Down:Connect(function()
            u122 = true
        end)

        local u123 = false

        UI.RangeHandle.MouseButton1Down:Connect(function()
            u123 = true
        end)
        u13.UserInputService.InputEnded:Connect(function(p124)
            if p124.UserInputType == Enum.UserInputType.MouseButton1 then
                u122 = false
                u123 = false
            end
        end)
        u13.UserInputService.InputChanged:Connect(function(p125)
            if p125.UserInputType == Enum.UserInputType.MouseMovement then
                if u122 then
                    local _X = UI.SmoothSlider.AbsolutePosition.X
                    local _X2 = UI.SmoothSlider.AbsoluteSize.X
                    local _X3 = p125.Position.X
                    local v129 = math.clamp(_X3 - _X, 0, _X2) / _X2 * 0.5
                    local v130 = u26.Clamp(v129, 0.001, 0.5)

                    u14.Smoothing = v130
                    UI.SmoothFill.Size = UDim2.new(v130 / 0.5, 0, 1, 0)
                    UI.SmoothHandle.Position = UDim2.new(v130 / 0.5, -6, 0, -4)
                    UI.SmoothLabel.Text = 'SMOOTHING: ' .. string.format('%.3f', v130)
                end
                if u123 then
                    local _X4 = UI.RangeSlider.AbsolutePosition.X
                    local _X5 = UI.RangeSlider.AbsoluteSize.X
                    local _X6 = p125.Position.X
                    local v134 = math.clamp(_X6 - _X4, 0, _X5) / _X5 * 250
                    local v135 = u26.Clamp(v134, 10, 250)

                    u14.RangeIndicatorSize = v135
                    u14.DetectionRange = v135
                    UI.RangeFill.Size = UDim2.new(v135 / 250, 0, 1, 0)
                    UI.RangeHandle.Position = UDim2.new(v135 / 250, -6, 0, -4)
                    UI.RangeLabel.Text = 'RANGE: ' .. math.floor(v135)
                end
            end
        end)
    end
    local function u139()
        u13.UserInputService.InputBegan:Connect(function(p137)
            if p137.UserInputType == Enum.UserInputType.MouseButton2 then
                u14.InputActive = true
            end
            if p137.KeyCode == Enum.KeyCode.F12 then
                u14.InterfaceVisible = not u14.InterfaceVisible

                if UI and UI.MainFrame then
                    UI.MainFrame.Visible = u14.InterfaceVisible
                end
            end
        end)
        u13.UserInputService.InputEnded:Connect(function(p138)
            if p138.UserInputType == Enum.UserInputType.MouseButton2 then
                u14.InputActive = false
            end
        end)
    end
    local function u146()
        UI = u66()

        if UI then
            u79(UI.MainFrame, UI.TitleBar)
            UI.ToggleBtn.MouseButton1Click:Connect(function()
                u14.Active = not u14.Active
                UI.ToggleBtn.Text = u14.Active and 'ACTIVE' or 'INACTIVE'
                UI.ToggleBtn.BackgroundColor3 = u14.Active and Color3.new(0.2, 0.6, 0.2) or Color3.new(0.3, 0.3, 0.3)
            end)
            UI.TeamToggle.MouseButton1Click:Connect(function()
                u14.CheckTeam = not u14.CheckTeam
                UI.TeamToggle.Text = 'TEAM: ' .. (u14.CheckTeam and 'ON' or 'OFF')
                UI.TeamToggle.BackgroundColor3 = u14.CheckTeam and Color3.new(0.2, 0.4, 0.8) or Color3.new(0.3, 0.3, 0.3)
            end)
            UI.RangeToggle.MouseButton1Click:Connect(function()
                u14.ShowRangeIndicator = not u14.ShowRangeIndicator
                UI.RangeToggle.Text = 'RANGE: ' .. (u14.ShowRangeIndicator and 'ON' or 'OFF')
                UI.RangeToggle.BackgroundColor3 = u14.ShowRangeIndicator and Color3.new(0.8, 0.6, 0.2) or Color3.new(0.3, 0.3, 0.3)

                u115()
            end)
            u121()
            u136()
            u139()
            u13.RunService.Heartbeat:Connect(function()
                u108()
                u115()
            end)
            u13.Players.PlayerAdded:Connect(function(p140)
                table.insert(u14._playerCache, p140)
            end)
            u13.Players.PlayerRemoving:Connect(function(p141)
                local v142, v143, v144 = ipairs(u14._playerCache)

                while true do
                    local v145

                    v144, v145 = v142(v143, v144)

                    if v144 == nil then
                        break
                    end
                    if v145 == p141 then
                        table.remove(u14._playerCache, v144)

                        break
                    end
                end
            end)
        end
    end
    local function u151()
        if u109 then
            pcall(function()
                u109:Remove()
            end)

            u109 = nil
        end
        if UI and UI.ScreenGui then
            pcall(function()
                UI.ScreenGui:Destroy()
            end)

            UI = nil
        end

        local v147 = getgenv()
        local v148, v149, v150 = pairs(v147)

        while true do
            v150 = v148(v149, v150)

            if v150 == nil then
                break
            end
            if type(v150) == 'string' and (v150:lower():find('aim') or v150:lower():find('bot')) then
                v147[v150] = nil
            end
        end

        collectgarbage()
    end

    local v152, _ = pcall(function()
        wait(u26.RandomDelay(1, 3))
        u146()
    end)

    if not v152 then
        u151()
    end

    spawn(function()
        while true do
            wait(300)
            pcall(u151)
        end
    end)

    getgenv().Aimbot = nil
    getgenv().AimAssist = nil
    getgenv()._A = nil

    collectgarbage()
end
