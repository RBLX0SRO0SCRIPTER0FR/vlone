
local v1 = game:GetService('RbxAnalyticsService'):GetClientId()
local u2 = {
    'bfd75f66-ef18-4ab2-a22a-00417a4c5ef0',
    '92a3c556-657a-434b-a58c-36b62d96d332',
    '3fa65c86-ff99-420a-8bc6-35338dba0688',
}

function CheckHWID(p3)
    local v4, v5, v6 = pairs(u2)

    while true do
        local v7

        v6, v7 = v4(v5, v6)

        if v6 == nil then
            break
        end
        if p3 == v7 then
            return true
        end
    end

    return false
end

local _Blad = loadstring(game:HttpGet('https://paste.gg/p/anonymous/f7007ff58759486d9f826d6badee8f7d/files/3948cb3dbd044852af51a171c242d7cf/raw'))():CreateWindow('Blad\u{a5}\u{2022} \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}  \u{a5}\u{2022} \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', Vector2.new(310, 310), Enum.KeyCode.P)
local _Legit = _Blad:CreateTab('Legit')
local _Locks = _Legit:CreateSector('Locks \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', 'left')
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _LocalPlayer = _Players.LocalPlayer
local u14 = game.Players.LocalPlayer:GetMouse()
local u15 = false
local u16 = 0.16574
local u17 = 0.12
local u18 = 0.17
local u19 = 0.001
local u20 = 0.185
local u21 = 0.1
local u22 = 0.01
local u23 = 0.01

getgenv().Key = 'q'

_Locks:AddButton('BladLock', function()
    function FindNearestEnemy()
        local _huge = math.huge
        local v25 = Vector2.new(game:GetService('GuiService'):GetScreenResolution().X / 2, game:GetService('GuiService'):GetScreenResolution().Y / 2)
        local v26, v27, v28 = ipairs(game:GetService('Players'):GetPlayers())
        local v29 = nil

        while true do
            local v30

            v28, v30 = v26(v27, v28)

            if v28 == nil then
                break
            end
            if v30 ~= _LocalPlayer then
                local _Character = v30.Character

                if _Character and (_Character:FindFirstChild('HumanoidRootPart') and _Character.Humanoid.Health > 0) then
                    local v32, v33 = game:GetService('Workspace').CurrentCamera:WorldToViewportPoint(_Character.HumanoidRootPart.Position)

                    if v33 then
                        local _Magnitude = (v25 - Vector2.new(v32.X, v32.Y)).Magnitude

                        if _Magnitude < _huge then
                            v29 = _Character.HumanoidRootPart
                            _huge = _Magnitude
                        end
                    end
                end
            end
        end

        return v29
    end

    local u35 = nil

    _RunService.Heartbeat:Connect(function()
        if u15 and u35 then
            local _CurrentCamera = workspace.CurrentCamera
            local v37 = u35.Position + u35.Velocity * u16
            local v38 = Vector3.new(v37.X + u20, v37.Y, v37.Z)
            local v39 = _CurrentCamera.CFrame.Position:Lerp(v38, u22 * u19)

            _CurrentCamera.CFrame = CFrame.new(v39, v38)
        end
    end)
    u14.KeyDown:Connect(function(p40)
        if p40 == getgenv().Key then
            u15 = not u15

            if u15 then
                u35 = FindNearestEnemy()
            else
                u35 = nil
            end
        end
    end)

    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'BladLock'
    _ScreenGui.Parent = game.CoreGui
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    local _Frame = Instance.new('Frame')

    _Frame.Parent = _ScreenGui
    _Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame.BorderSizePixel = 0
    _Frame.Position = UDim2.new(0.133798108, 0, 0.20107238, 0)
    _Frame.Size = UDim2.new(0, 80, 0, 70)
    _Frame.Active = true
    _Frame.Draggable = true

    local _ImageLabel = Instance.new('ImageLabel')

    _ImageLabel.Name = 'Logo'
    _ImageLabel.Parent = _Frame
    _ImageLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _ImageLabel.BackgroundTransparency = 5
    _ImageLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _ImageLabel.BorderSizePixel = 0
    _ImageLabel.Position = UDim2.new(0.326732665, 0, 0, 0)
    _ImageLabel.Size = UDim2.new(0, 43, 0, 43)
    _ImageLabel.Image = 'rbxassetid://16792732223'
    _ImageLabel.ImageTransparency = 0.2

    local _TextButton = Instance.new('TextButton')

    _TextButton.Parent = _Frame
    _TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.BackgroundTransparency = 5
    _TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton.BorderSizePixel = 0
    _TextButton.Position = UDim2.new(0.0792079195, 0, 0.18571429, 0)
    _TextButton.Size = UDim2.new(0, 80, 0, 44)
    _TextButton.Font = Enum.Font.SourceSansSemibold
    _TextButton.Text = 'Toggle Blad'
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.TextScaled = true
    _TextButton.TextSize = 14
    _TextButton.TextWrapped = true
    Instance.new('UICorner').Parent = _Frame

    local u45 = true

    _TextButton.MouseButton1Click:Connect(function()
        u45 = not u45

        if u45 then
            _TextButton.Text = 'BladLock OFF'
            u15 = false
            u35 = nil
        else
            _TextButton.Text = 'BladLock ON'
            u15 = true
            u35 = FindNearestEnemy()
        end
    end)

    Instance.new('UICorner').Parent = _TextButton
end)
_Locks:AddTextbox('Prediction', tostring(u16), function(p46)
    u16 = tonumber(p46) or u16
end)
_Locks:AddTextbox('Horizontal Prediction', tostring(u17), function(p47)
    u17 = tonumber(p47) or u17
end)
_Locks:AddTextbox('Vertical Prediction', tostring(u18), function(p48)
    u18 = tonumber(p48) or u18
end)
_Locks:AddTextbox('Cam Prediction', tostring(u20), function(p49)
    u20 = tonumber(p49) or u20
end)
_Locks:AddTextbox('Cam Jump Prediction', tostring(u21), function(p50)
    u21 = tonumber(p50) or u21
end)
_Locks:AddTextbox('Horizontal Smoothness', tostring(u22), function(p51)
    u22 = tonumber(p51) or u22
end)
_Locks:AddTextbox('Vertical Smoothness', tostring(u23), function(p52)
    u23 = tonumber(p52) or u23
end)
_Locks:AddDropdown('Prediction Type', {
    'Normal',
    'Yun',
}, 'Yun', false, function(p53)
    getgenv().Prediction = p53
end)
_Locks:AddDropdown('HitPart', {
    'Head',
    'HumanoidRootPart',
    'UpperTorso',
    'LowerTorso',
    'Penis',
}, 'HumanoidRootPart', false, function(p54)
    getgenv().SelectedPart = p54
end)
_Locks:AddToggle('Auto SetUp', false, function(p55)
    getgenv().Settings.Zephylua.AUTOPRED = p55
end)
_Locks:AddToggle('Dot', false, function(p56)
    getgenv().Settings.Zephylua.DOT = p56
end)
_Locks:AddToggle('Target Stats', false, function(p57)
    getgenv().Settings.Zephylua.TargetStats = p57
end)
_Locks:AddToggle('Notification', true, function(p58)
    getgenv().Settings.Zephylua.NOTIF = p58
end)
_Locks:AddButton('BladDotLock', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/BladLockk/BladDotLocK/main/DotLockBlad'))()
end)
_Locks:AddTextbox('BladDotLock Pred', '0.16574', function(p59)
    getgenv().PredictionValue = tonumber(p59) or 0.16574
end)

local _Settings = _Blad:CreateTab('Settings')
local _GeneralSettings = _Settings:CreateSector('General Settings', 'left')

_GeneralSettings:AddButton('no jump cooldown', function()
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end

    local _IsA = game.IsA
    local u63 = nil

    u63 = setreadonly(game, false, function(p64, p65, p66)
        if getcallingscript() or (not _IsA(p64, 'Humanoid') or p65 ~= 'JumpPower') then
            return u63(p64, p65, p66)
        end
    end)
end)
_GeneralSettings:AddButton('Rightclick', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/BalligusapoTT/BalligusapoTT/main/Leftclickballi'))()
end)

local _ConfigsNotDone = _Settings:CreateSector('Configs: (Not Done)', 'right')
local u68 = {}

local function u70(p69)
    u68[p69] = {
        AimPart = 'UpperTorso',
        Prediction = 0.18,
        WallCheck = true,
    }

    _ConfigsNotDone:AddButton(p69, function()
        LoadConfig(p69)
    end)
end

local v71 = _ConfigsNotDone

_ConfigsNotDone.AddButton(v71, 'New Config', function()
    u70('ConfigName')
end)

local _Silentaim = _Legit:CreateSector('Silent-aim', 'right')

getgenv().BladLock_Silent_Aim = {
    targetPart = 'HumanoidRootPart',
    prediction = 0.1485436,
    isActive = false,
}
getgenv().BladLock_Silent_Aim_fovSettings = {
    showFOV = true,
    fill = false,
    size = 60,
    transparency = 0.1,
    thickness = 0.2,
    color = Color3.fromRGB(200, 120, 250),
}

_Silentaim:AddButton('Enable', function()
    local _Circle = Drawing.new('Circle')
    local _CurrentCamera2 = workspace.CurrentCamera

    _Circle.Position = Vector2.new(_CurrentCamera2.ViewportSize.X / 2, _CurrentCamera2.ViewportSize.Y / 2)

    local function u86()
        local _Players2 = game:GetService('Players')
        local _LocalPlayer2 = _Players2.LocalPlayer
        local _huge2 = math.huge
        local v78, v79, v80 = ipairs(_Players2:GetPlayers())
        local v81 = nil

        while true do
            local v82

            v80, v82 = v78(v79, v80)

            if v80 == nil then
                break
            end
            if v82 ~= _LocalPlayer2 and v82.Character and v82.Character:FindFirstChild(getgenv().BladLock_Silent_Aim.targetPart) then
                local v83, v84 = _CurrentCamera2:WorldToViewportPoint(v82.Character[getgenv().BladLock_Silent_Aim.targetPart].Position)

                if v84 then
                    local _Magnitude2 = (_Circle.Position - Vector2.new(v83.X, v83.Y)).Magnitude

                    if _Magnitude2 < _huge2 then
                        if _Magnitude2 <= _Circle.Radius then
                            v81 = v82
                            _huge2 = _Magnitude2
                        end
                    end
                end
            end
        end

        return v81
    end

    local u87 = nil

    game:GetService('RunService').RenderStepped:Connect(function()
        u87 = u86()
        _Circle.Color = getgenv().BladLock_Silent_Aim_fovSettings.color
        _Circle.Visible = getgenv().BladLock_Silent_Aim_fovSettings.showFOV
        _Circle.Filled = getgenv().BladLock_Silent_Aim_fovSettings.fill
        _Circle.Radius = getgenv().BladLock_Silent_Aim_fovSettings.size
        _Circle.Transparency = getgenv().BladLock_Silent_Aim_fovSettings.transparency
        _Circle.Thickness = getgenv().BladLock_Silent_Aim_fovSettings.thickness
    end)

    local v88 = getrawmetatable(game)
    local ___namecall = v88.__namecall

    setreadonly(v88, false)

    local function v91(...)
        local v90 = {...}

        if not getgenv().BladLock_Silent_Aim.isActive or (u87 == nil or (not u87.Character or (getnamecallmethod() ~= 'FireServer' or v90[2] ~= 'UpdateMousePos'))) then
            return ___namecall(...)
        end

        v90[3] = u87.Character[getgenv().BladLock_Silent_Aim.targetPart].Position + u87.Character[getgenv().BladLock_Silent_Aim.targetPart].Velocity * getgenv().BladLock_Silent_Aim.prediction

        return ___namecall(unpack(v90))
    end

    v88.__namecall = newcclosure(v91)

    local function v92()
        getgenv().BladLock_Silent_Aim.isActive = not getgenv().BladLock_Silent_Aim.isActive
        _Circle.Visible = getgenv().BladLock_Silent_Aim.isActive
    end

    local _Tool = Instance.new('Tool')

    _Tool.Name = 'SilentAimTool'
    _Tool.RequiresHandle = false
    _Tool.Parent = game:GetService('Players').LocalPlayer.Backpack

    local _ClickDetector = Instance.new('ClickDetector')

    _ClickDetector.Parent = _Tool

    _Tool.Equipped:Connect(v92)
    _ClickDetector.MouseClick:Connect(v92)
end)
_Silentaim:AddToggle('Enable Silent Aim', false, function(p95)
    getgenv().BladLock_Silent_Aim.isActive = tonumber(p95) or getgenv().BladLock_Silent_Aim.isActive
end)
_Silentaim:AddTextbox('Prediction', tostring(getgenv().BladLock_Silent_Aim.prediction), function(p96)
    getgenv().BladLock_Silent_Aim.prediction = tonumber(p96) or getgenv().BladLock_Silent_Aim.prediction
end)
_Silentaim:AddTextbox('Size', tostring(getgenv().BladLock_Silent_Aim_fovSettings.size), function(p97)
    getgenv().BladLock_Silent_Aim_fovSettings.size = tonumber(p97) or getgenv().BladLock_Silent_Aim_fovSettings.size
end)
_Silentaim:AddDropdown('Target Part', {
    'Head',
    'HumanoidRootPart',
    'UpperTorso',
    'LowerTorso',
}, 'HumanoidRootPart', false, function(p98)
    getgenv().BladLock_Silent_Aim.targetPart = p98
end)
_Silentaim:AddToggle('Show FOV', false, function(p99)
    getgenv().BladLock_Silent_Aim_fovSettings.showFOV = tonumber(p99) or getgenv().BladLock_Silent_Aim_fovSettings.showFOV
end)
_Silentaim:AddToggle('Fill', false, function(p100)
    getgenv().BladLock_Silent_Aim_fovSettings.fill = tonumber(p100) or getgenv().BladLock_Silent_Aim_fovSettings.fill
end)
_Locks:AddToggle('LOGO', false, function(_)
    print('hoohaaas')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/BladLockk/Uilib/main/Uilib'))()
end)
loadstring(game:HttpGet('https://raw.githubusercontent.com/BladLockk/Uilib/main/Uilib'))()

if CheckHWID(v1) then
    print('Yay!')
end
