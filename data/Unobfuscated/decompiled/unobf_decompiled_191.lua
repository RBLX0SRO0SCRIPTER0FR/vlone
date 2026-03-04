
local function v4(p1, p2, p3)
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = p1,
        Text = p2,
        Duration = p3,
    })
end

print('-------------------------------------------')
print('Cheat Is Being Loaded')
v4('Lirp', 'Lirp Is Loading...', 1.5)

local _, v5 = pcall(function()
    return loadstring(game:HttpGet('https://raw.githubusercontent.com/Kompotas/ActualLirp/refs/heads/main/Random', true))()
end)
local u6 = {
    a = '$512@',
    b = '*8#74',
    c = '#9$63',
    d = '/2$34',
    e = '%7!86',
    f = '@1$45',
    g = '!67#8',
    h = '&90!1',
    i = '~4$32',
    j = '+7#89',
    k = '|2@10',
    l = '^5$43',
    m = '=87#6',
    n = '(32!1)',
    o = '[6$54]',
    p = ']98@7[',
    q = '$1#23',
    r = '#4$56',
    s = '%7#89',
    t = '+2$34',
    u = '&5$67',
    v = '@8$90',
    w = '^32#1',
    x = '~65$4',
    y = '[9#87]',
    z = '$43@2',
    A = '!12#5',
    B = '$67#8',
    C = '#9$01',
    D = '%4#32',
    E = '~78$9',
    F = '&21@0',
    G = '^5$43',
    H = '@87#6',
    I = '!3$21',
    J = '+6#54',
    K = '=9$87',
    L = '[1$23]',
    M = '$4#56',
    N = '&7$89',
    O = '#2$34',
    P = '%5$67',
    Q = '~8$90',
    R = '$3#21',
    S = '^6$54',
    T = '#9$87',
    U = '&4$32',
    V = '+7$65',
    W = '[8$76]',
    X = '~1$23',
    Y = '[2#34]',
    Z = '!3$45',
    ['0'] = '+6$78',
    ['1'] = '/9$01',
    ['2'] = '^4#32',
    ['3'] = '|7$89',
    ['4'] = '#2@10',
    ['5'] = '~5$43',
    ['6'] = '-8$76',
    ['7'] = '=3#21',
    ['8'] = '%6$54',
    ['9'] = '*9$87',
    ['!'] = '$/1#25',
    ['@'] = '+$2#15',
    ['#'] = '^8$76',
    ['$'] = '*+4$32',
    ['%'] = '-5#43',
    ['^'] = '|=2$34',
    ['&'] = '~9$87',
    ['*'] = '#|6$78',
    ['('] = '><3$21',
    [')'] = '[9$87]',
}

if (function(p7)
    local v8 = nil
    local v9 = ''

    for v10 = 1, #p7 do
        local v11 = u6[p7:sub(v10, v10)]

        if v11 then
            if v8 then
                v9 = v9 .. v8 .. '8(!5'
                v8 = nil
            else
                v8 = v11
            end

            v9 = v9 .. v11
        end
    end

    local v12 = math.floor(#v9 / 2)

    return v9:sub(1, v12) .. 'x9G#1L' .. v9:sub(v12 + 1)
end)(getgenv().Key) == v5 then
    getgenv().Key = nil

    if _G.Injected then
        warn('Cheat Injected Twice Returning.')
    else
        print('-------------------------------------------')
        print('Loaded Succesfuly')

        _G.Injected = true

        local _RunService = game:GetService('RunService')
        local _UserInputService = game:GetService('UserInputService')
        local _Players = game:GetService('Players')
        local _LocalPlayer = _Players.LocalPlayer
        local _CurrentCamera = game.Workspace.CurrentCamera
        local u18 = _LocalPlayer:GetMouse()
        local u19 = {
            MasterAimbot = false,
            AimbotEnabled = false,
            AimbotPlayer = false,
            AimbotSmoothness = 1,
            SilentHitChance = 100,
            Prediction = false,
            PredictionMultiplier = 500,
            StickyAim = false,
            SilentAimbot = false,
            AutoShoot = false,
            WallCheck = false,
            TPAura = false,
            TPAuraActive = false,
            TPAuraTargetDistance = 5,
            TPDelay = 0.01,
            TPTime = tick(),
            ShowTarget = false,
            ShowTargetVisibleState = false,
            AimPart = 'Head',
            FOVCircle = Drawing.new('Circle'),
            AimbotFov = 100,
            FovVisible = false,
            FovColor = Color3.fromRGB(129, 210, 255),
            LastTarget = nil,
            InfinityJump = false,
            SpeedHackToggle = false,
            SpeedHackActive = false,
            SpeedHackSpeed = 17,
            WeaponESP = false,
            WeaponColor = Color3.fromRGB(0, 210, 255),
            Xray = false,
            Path = nil,
        }
        local u20 = {
            AntiAim = false,
            AntiAimActive = false,
            Offset = 4,
        }

        if game.Workspace:FindFirstChild('Players') then
            u19.Path = game.Workspace:FindFirstChild('Players')
        else
            u19.Path = _Players
        end

        local u21 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Kompotas/ActualLirp/refs/heads/main/ESP'))()

        u19.FOVCircle.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
        u19.FOVCircle.Visible = u19.FovVisible
        u19.FOVCircle.NumSides = 64
        u19.FOVCircle.Radius = u19.AimbotFov
        u19.FOVCircle.Thickness = 3
        u19.FOVCircle.Transparency = 0.5
        u19.FOVCircle.Color = Color3.fromRGB(129, 210, 255)

        local _ScreenGui = Instance.new('ScreenGui', game:GetService('CoreGui'))

        _ScreenGui.ResetOnSpawn = false
        _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Global
        _ScreenGui.Name = 'DontWorry404'

        local u23 = nil
        local _BillboardGui = Instance.new('BillboardGui')
        local _TextLabel = Instance.new('TextLabel', _BillboardGui)

        _BillboardGui.ResetOnSpawn = false
        _BillboardGui.AlwaysOnTop = true
        _BillboardGui.LightInfluence = 0
        _BillboardGui.Size = UDim2.new(1.75, 0, 1.75, 0)
        _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.Text = ''
        _TextLabel.Size = UDim2.new(0.0001, 0.0001, 0.0001, 0.0001)
        _TextLabel.BorderSizePixel = 4
        _TextLabel.BorderColor3 = Color3.new(255, 255, 255)
        _TextLabel.BorderSizePixel = 0
        _TextLabel.Font = 'GothamSemibold'
        _TextLabel.TextSize = 11
        _TextLabel.TextColor3 = Color3.fromRGB(255)
        Instance.new('Highlight').Parent = nil

        if _ScreenGui then
            u23 = Instance.new('TextLabel', _ScreenGui)
            u23.Size = UDim2.new(0, 100, 0, 15)
            u23.Position = UDim2.new(0.5, 0, 0.535, 0)
            u23.AnchorPoint = Vector2.new(0.5, 0.5)
            u23.BackgroundTransparency = 1
            u23.TextColor3 = Color3.new(1, 0, 0)
            u23.Visible = false
            u23.TextScaled = true
        else
            warn('No ScreenGui Found')
        end

        print('-------------------------------------------')
        print('Loading UI Almost Done.')

        local u26 = 25
        local u27 = false
        local u28 = nil
        local u29 = nil
        local u30 = nil

        local function u38(p31)
            local v32 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
            local _HumanoidRootPart = v32:WaitForChild('HumanoidRootPart')
            local _Humanoid = v32:FindFirstChild('Humanoid')

            if p31 and not u27 then
                u27 = true
                u28 = Instance.new('BodyGyro')
                u28.P = 90000
                u28.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
                u28.Parent = _HumanoidRootPart
                u29 = Instance.new('BodyVelocity')
                u29.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)
                u29.Parent = _HumanoidRootPart

                if _Humanoid then
                    _Humanoid.PlatformStand = true
                end

                u30 = _RunService.RenderStepped:Connect(function()
                    if u27 then
                        local _CurrentCamera2 = workspace.CurrentCamera

                        u28.CFrame = CFrame.new(_HumanoidRootPart.Position, _HumanoidRootPart.Position + _CurrentCamera2.CFrame.LookVector)

                        local v36 = Vector3.new(0, 0, 0)

                        if _UserInputService:IsKeyDown(Enum.KeyCode.W) then
                            v36 = v36 + _CurrentCamera2.CFrame.LookVector
                        end
                        if _UserInputService:IsKeyDown(Enum.KeyCode.S) then
                            v36 = v36 - _CurrentCamera2.CFrame.LookVector
                        end
                        if _UserInputService:IsKeyDown(Enum.KeyCode.A) then
                            v36 = v36 - _CurrentCamera2.CFrame.RightVector
                        end
                        if _UserInputService:IsKeyDown(Enum.KeyCode.D) then
                            v36 = v36 + _CurrentCamera2.CFrame.RightVector
                        end

                        local v37 = 0

                        if _UserInputService:IsKeyDown(Enum.KeyCode.E) then
                            v37 = u26
                        elseif _UserInputService:IsKeyDown(Enum.KeyCode.Q) then
                            v37 = -u26
                        end

                        u29.Velocity = v36 * u26 + Vector3.new(0, v37, 0)
                    end
                end)
            elseif not p31 and u27 then
                u27 = false

                if u30 then
                    u30:Disconnect()
                end
                if u28 then
                    u28:Destroy()
                end
                if u29 then
                    u29:Destroy()
                end
                if _Humanoid then
                    _Humanoid.PlatformStand = false
                end
            end
        end

        local _Lighting = game:GetService('Lighting')

        function FullBrightness(p40)
            if p40 then
                _Lighting.Brightness = 10
                _Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
                _Lighting.Ambient = Color3.fromRGB(255, 255, 255)
            else
                _Lighting.Brightness = 2
                _Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
                _Lighting.Ambient = Color3.fromRGB(128, 128, 128)
            end
        end

        local function u46(p41)
            local v42, v43, v44 = pairs(game.workspace:GetDescendants())

            while true do
                local v45

                v44, v45 = v42(v43, v44)

                if v44 == nil then
                    break
                end
                if v45:IsA('BasePart') and (not v45:FindFirstChild('Humanoid') or v45.Parent:FindFirstChild('Humanoid')) then
                    if p41 then
                        if v45.Transparency == 0 then
                            v45.Transparency = 0.5
                        end
                    elseif v45.Transparency == 0.5 then
                        v45.Transparency = 0
                    end
                end
            end
        end

        local _LirpUniversal3282025 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Kompotas/ActualLirp/refs/heads/main/Libary'))().new('Lirp | Universal | 3/28/2025', 'Universal')
        local _rbxassetid4483345998 = _LirpUniversal3282025.new_tab('rbxassetid://4483345998')
        local _rbxassetid44833459982 = _LirpUniversal3282025.new_tab('rbxassetid://4483345998')
        local _rbxassetid44833459983 = _LirpUniversal3282025.new_tab('rbxassetid://4483345998')
        local _Aimbot = _rbxassetid4483345998.new_section('Aimbot')
        local _ESP = _rbxassetid4483345998.new_section('ESP')
        local _Player = _rbxassetid44833459982.new_section('Player')
        local _World = _rbxassetid44833459982.new_section('World')
        local _Settings = _rbxassetid44833459983.new_section('Settings')
        local _Aimbot2 = _Aimbot.new_sector('Aimbot', 'Left')
        local _AimbotToggles = _Aimbot.new_sector('Aimbot Toggles', 'Right')
        local _Player2 = _Player.new_sector('Player', 'Left')
        local _World2 = _World.new_sector('World', 'Left')
        local _PlayerFov = _Player.new_sector('Player Fov', 'Right')
        local _PlayerESP = _ESP.new_sector('Player ESP', 'Left')

        _ESP.new_sector('Other ESP', 'Right')

        local _Config = _Settings.new_sector('Config', 'Left')

        _Aimbot2.element('Toggle', 'Aimbot', false, function(p63)
            u19.MasterAimbot = p63.Toggle
        end):add_keybind('None', function(p64)
            if p64.Active and u19.MasterAimbot then
                u19.AimbotEnabled = true
            else
                u19.AimbotEnabled = false
                u19.LastTarget = nil
            end
        end)
        _Aimbot2.element('Toggle', 'Target Players', false, function(p65)
            u19.AimbotPlayer = p65.Toggle
        end)
        _Aimbot2.element('Dropdown', 'Aimbot Mode', {
            options = {
                'Lock',
            },
        }, function(p66)
            local _ = p66.Dropdown
        end)
        _Aimbot2.element('Dropdown', 'Aimbot Aim Part', {
            options = {
                'Head',
                'UpperTorso',
                'LowerTorso',
            },
        }, function(p67)
            u19.AimPart = p67.Dropdown
        end)
        _Aimbot2.element('Slider', 'Aimbot Smoothnes', {
            default = {
                min = 1,
                max = 50,
                default = 1,
            },
        }, function(p68)
            u19.AimbotSmoothness = p68.Slider
        end)
        _Aimbot2.element('Toggle', 'Aimbot Fov', false, function(p69)
            u19.FovVisible = p69.Toggle
        end):add_color({
            Color = Color3.fromRGB(129, 210, 255),
        }, nil, function(p70)
            u19.FOVCircle.Color = p70.Color
        end)
        _Aimbot2.element('Slider', 'Fov Radius', {
            default = {
                min = 1,
                max = 720,
                default = 100,
            },
        }, function(p71)
            u19.AimbotFov = p71.Slider
            u19.FOVCircle.Radius = p71.Slider
        end)
        _Aimbot2.element('Slider', 'Fov Thickness', {
            default = {
                min = 1,
                max = 25,
                default = 3,
            },
        }, function(p72)
            u19.FOVCircle.Thickness = p72.Slider
        end)
        _Aimbot2.element('Slider', 'Fov Transparency', {
            default = {
                min = 0,
                max = 100,
                default = 50,
            },
        }, function(p73)
            u19.FOVCircle.Transparency = p73.Slider / 100
        end)
        _AimbotToggles.element('Toggle', 'Show Aimbot Target', false, function(p74)
            u19.ShowTarget = p74.Toggle
        end):add_color({
            Color = Color3.new(1, 0, 0),
        }, nil, function(p75)
            u23.TextColor3 = p75.Color
        end)
        _AimbotToggles.element('Toggle', 'Display Aimbot Target Visibility Status', false, function(p76)
            u19.ShowTargetVisibleState = p76.Toggle
        end)
        _AimbotToggles.element('Toggle', 'Aimbot Prediction', false, function(p77)
            u19.Prediction = p77.Toggle
        end)
        _AimbotToggles.element('Slider', 'Prediction Multiplier', {
            default = {
                min = 1,
                max = 2500,
                default = 500,
            },
        }, function(p78)
            u19.PredictionMultiplier = p78.Slider
        end)
        _AimbotToggles.element('Toggle', 'Auto Shoot', false, function(p79)
            u19.AutoShoot = p79.Toggle
        end)
        _AimbotToggles.element('Toggle', 'Wall Check', false, function(p80)
            u19.WallCheck = p80.Toggle
        end)
        _AimbotToggles.element('Toggle', 'Team Check', false, function(p81)
            u19.TeamCheck = p81.Toggle
        end)
        _AimbotToggles.element('Toggle', 'Sticky Aimbot Target', false, function(p82)
            u19.StickyAim = p82.Toggle
        end)
        _AimbotToggles.element('Toggle', 'TP Aura', false, function(p83)
            u19.TPAura = p83.Toggle
        end):add_keybind('None', function(p84)
            if p84.Active and u19.TPAura then
                u19.TPAuraActive = true
            else
                u19.TPAuraActive = false
            end
        end)
        _AimbotToggles.element('Slider', 'Aura TP Delay', {
            default = {
                min = 1,
                max = 50,
                default = 1,
            },
        }, function(p85)
            u19.TPDelay = p85.Slider / 100
        end)
        _AimbotToggles.element('Slider', 'Aura TP Target Range', {
            default = {
                min = 1,
                max = 1000,
                default = 5,
            },
        }, function(p86)
            u19.TPAuraTargetDistance = p86.Slider
        end)

        u21.BoxType = 'Corner Box Esp'

        _PlayerESP.element('Toggle', 'ESP MasterSwitch', false, function(p87)
            u21.Enabled = p87.Toggle
        end)
        _PlayerESP.element('Toggle', 'ESP Team Check', false, function(p88)
            u21.TeamCheck = p88.Toggle
        end)
        _PlayerESP.element('Toggle', 'NameTag ESP', false, function(p89)
            u21.ShowName = p89.Toggle
        end):add_color({
            Color = Color3.fromRGB(255, 255, 255),
        }, nil, function(p90)
            u21.NameColor = p90.Color
        end)
        _PlayerESP.element('Toggle', 'Health Bar ESP', false, function(p91)
            u21.ShowHealth = p91.Toggle
        end):add_color({
            Color = Color3.fromRGB(0, 255, 0),
        }, nil, function(p92)
            u21.HealthHighColor = p92.Color
        end)
        _PlayerESP.element('Toggle', 'Distance ESP', false, function(p93)
            u21.ShowDistance = p93.Toggle
        end):add_color({
            Color = Color3.fromRGB(255, 255, 255),
        }, nil, function(p94)
            u21.DistanceColor = p94.Color
        end)
        _PlayerESP.element('Toggle', 'Skeleton ESP', false, function(p95)
            u21.ShowSkeletons = p95.Toggle
        end):add_color({
            Color = Color3.fromRGB(255, 255, 255),
        }, nil, function(p96)
            u21.SkeletonsColor = p96.Color
        end)
        _PlayerESP.element('Toggle', 'Box ESP', false, function(p97)
            u21.ShowBox = p97.Toggle
        end):add_color({
            Color = Color3.fromRGB(255, 255, 255),
        }, nil, function(p98)
            u21.BoxColor = p98.Color
        end)
        _Player2.element('Toggle', 'Speed Hack', false, function(p99)
            u19.SpeedHackToggle = p99.Toggle
        end):add_keybind('Hold', function(p100)
            if p100.Active and u19.SpeedHackToggle then
                u19.SpeedHackActive = true
            else
                u19.SpeedHackActive = false
            end
        end)
        _Player2.element('Slider', 'Speed Hack Speed', {
            default = {
                min = 5,
                max = 150,
                default = 25,
            },
        }, function(p101)
            u19.SpeedHackSpeed = p101.Slider / 1.3
        end)

        local u102 = false

        _Player2.element('Toggle', 'Fly Hack', false, function(p103)
            u102 = p103.Toggle

            u38(p103.Toggle)
        end):add_keybind('None', function(p104)
            if p104.Active and u102 then
                u38(true)
            else
                u38(false)
            end
        end)
        _Player2.element('Slider', 'Fly Hack Speed', {
            default = {
                min = 55,
                max = 2500,
                default = 50,
            },
        }, function(p105)
            u26 = p105.Slider
        end)
        _Player2.element('Toggle', 'Infinity Jump', false, function(p106)
            u19.InfinityJump = p106.Toggle
        end)

        local u107 = 25

        _Player2.element('Slider', 'Infinity Jump Power', {
            default = {
                min = 20,
                max = 100,
                default = 25,
            },
        }, function(p108)
            u107 = p108.Slider
        end)
        _Player2.element('Toggle', 'Anti Aim', false, function(p109)
            u20.AntiAim = p109.Toggle
        end):add_keybind('None', function(p110)
            if p110.Active and u20.AntiAim then
                u20.AntiAimActive = true
            else
                u20.AntiAimActive = false
            end
        end)
        _Player2.element('Slider', 'Anti Aim Offset', {
            default = {
                min = 1,
                max = 10,
                default = 4,
            },
        }, function(p111)
            u20.Offset = p111.Slider
        end)

        local u112 = 75
        local u113 = 10
        local u114 = false
        local u115 = false
        local u116 = false

        _PlayerFov.element('Toggle', 'Fov Changer', false, function(p117)
            u116 = p117.Toggle
        end)
        _PlayerFov.element('Slider', 'Viewmodel Fov', {
            default = {
                min = 10,
                max = 120,
                default = 75,
            },
        }, function(p118)
            u112 = p118.Slider

            if not u114 and u115 then
                _CurrentCamera.FieldOfView = p118.Slider
            end
        end)

        local _Toggle = _PlayerFov.element('Toggle', 'Zoom', false, function(p119)
            u114 = p119.Toggle
        end)

        _PlayerFov.element('Slider', 'Zoom Fov', {
            default = {
                min = 10,
                max = 120,
                default = 10,
            },
        }, function(p121)
            u113 = p121.Slider

            if u114 and u115 then
                _CurrentCamera.FieldOfView = u113
            else
                _CurrentCamera.FieldOfView = u112
            end
        end)
        _Toggle:add_keybind('None', function(p122)
            u115 = p122.Active

            if u114 and u115 then
                _CurrentCamera.FieldOfView = u113
            else
                _CurrentCamera.FieldOfView = u112
            end
        end)
        _World2.element('Toggle', 'Xray', false, function(p123)
            u19.Xray = p123.Toggle
        end):add_keybind('None', function(p124)
            if u19.Xray then
                u46(p124.Active)
            end
        end)
        _World2.element('Toggle', 'Full Brightness', false, function(p125)
            FullBrightness(p125.Toggle)
        end)

        local u126 = 'Default'

        _Config.element('TextBox', 'Enter Config Name', false, function(p127)
            u126 = p127.Text
        end)
        _Config.element('Button', 'Save Config', false, function(_)
            _LirpUniversal3282025.save_cfg(u126)
        end)
        _Config.element('Button', 'Load Config', false, function(_)
            _LirpUniversal3282025.load_cfg(u126)
        end)

        local function u133(p128, p129)
            local _Character = _LocalPlayer.Character

            if _Character and _Character:FindFirstChild('HumanoidRootPart') then
                local _HumanoidRootPart2 = _Character:FindFirstChild('HumanoidRootPart')

                if p128 and (u19.SpeedHackToggle and u19.SpeedHackActive) then
                    local v132 = u19.SpeedHackSpeed / 25

                    if p129 == 'W' then
                        _HumanoidRootPart2.CFrame = _HumanoidRootPart2.CFrame + _CurrentCamera.CFrame.LookVector * v132
                    elseif p129 == 'S' then
                        _HumanoidRootPart2.CFrame = _HumanoidRootPart2.CFrame - _CurrentCamera.CFrame.LookVector * v132
                    elseif p129 == 'A' then
                        _HumanoidRootPart2.CFrame = _HumanoidRootPart2.CFrame - _CurrentCamera.CFrame.RightVector * v132
                    elseif p129 == 'D' then
                        _HumanoidRootPart2.CFrame = _HumanoidRootPart2.CFrame + _CurrentCamera.CFrame.RightVector * v132
                    end
                end
            end
        end

        local u134 = {}

        local function u140()
            _UserInputService.InputBegan:Connect(function(p135, p136)
                if not p136 then
                    local _KeyCode = p135.KeyCode

                    if (_KeyCode == Enum.KeyCode.W or (_KeyCode == Enum.KeyCode.A or (_KeyCode == Enum.KeyCode.S or _KeyCode == Enum.KeyCode.D))) and not u134[_KeyCode] then
                        u134[_KeyCode] = true

                        while u134[_KeyCode] do
                            u133(true, _KeyCode.Name)
                            task.wait()
                        end
                    end
                end
            end)
            _UserInputService.InputEnded:Connect(function(p138)
                local _KeyCode2 = p138.KeyCode

                if u134[_KeyCode2] then
                    u134[_KeyCode2] = false
                end
            end)
        end

        _Players.PlayerAdded:Connect(function(p141)
            _LocalPlayer.CharacterAdded:Connect(function(_)
                if _LocalPlayer.Character == p141.Character then
                    u140()
                end

                SetupJump()
            end)
        end)
        u140()

        local function u150(p142, p143)
            local v144 = u19.AimbotFov or 0
            local v145 = _CurrentCamera:WorldToViewportPoint(p142)
            local v146 = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
            local _Magnitude = (Vector2.new(v145.X, v145.Y) - v146).Magnitude
            local v148 = p143 == 'Infinity' and 1000 or v144
            local v149 = math.min(v148, math.max(_CurrentCamera.ViewportSize.X, _CurrentCamera.ViewportSize.Y))

            return v145.Z > 0 and _Magnitude < v149
        end
        local function u158(p151)
            local v152 = u19.Path ~= _Players
            local v153

            if v152 then
                v153 = _LocalPlayer.Character:WaitForChild('Head')
            else
                v153 = _LocalPlayer:WaitForChild('Head')
            end

            local v154 = v153.Position + Vector3.new(0, 1, 0)
            local v155 = nil

            if v155 or v152 ~= false then
                if not v155 and v152 == true then
                    v155 = p151.HumanoidRootPart.Position
                end
            else
                v155 = p151.Character.HumanoidRootPart.Position
            end

            local v156 = (v155 - v154).Unit * (v155 - v154).Magnitude
            local v157 = workspace:Raycast(v154, v156)

            return v157 and v157.Instance.Parent:FindFirstChildOfClass('Humanoid') and true or false
        end
        local function u164(p159)
            local v160 = u19.Path ~= _Players
            local v161 = p159:IsA('Model') and true or false

            if v161 == false and (v160 == false and p159:FindFirstChild('Head')) then
                return false
            end
            if v161 == false then
                local v162

                if v160 == false then
                    v162 = p159.Character:FindFirstChild('Humanoid')
                else
                    v162 = p159:FindFirstChild('Humanoid')
                end
                if v162 and v162.Health <= 0 then
                    return false
                end
            end
            if u19.TeamCheck and not v161 then
                local _LocalPlayer2 = _Players.LocalPlayer

                if _LocalPlayer2.Team and p159.Team == _LocalPlayer2.Team then
                    return false
                end
            end

            return not u19.WallCheck and true or (u158(p159) and true or false)
        end

        local u165 = LastTargetSwitchTime or 0
        local u166 = 0.05

        local function u181()
            local v167

            if u19.StickyAim and u19.LastTarget then
                if u19.LastTarget.Character then
                    local _Head = u19.LastTarget.Character:FindFirstChild('Head')

                    v167 = not (_Head and u150(_Head.Position, 'Empty'))
                else
                    v167 = not u19.LastTarget:FindFirstChild('Head') and true or not u150(u19.LastTarget.Head.Position, 'Empty')
                end
            else
                v167 = nil
            end
            if v167 ~= false then
                local v169 = nil
                local _huge = math.huge
                local v171 = tick()

                if u19.AimbotPlayer then
                    local v172, v173, v174 = ipairs(u19.Path:GetChildren())

                    while true do
                        local v175

                        v174, v175 = v172(v173, v174)

                        if v174 == nil then
                            break
                        end
                        if v175.Character and (v175 ~= _LocalPlayer and u164(v175)) then
                            local _ = u19.Path ~= _Players
                            local v176 = false
                            local v177

                            if v176 then
                                v177 = v175:FindFirstChild('Head')
                            else
                                v177 = v175.Character:FindFirstChild('Head')
                            end
                            if v177 and u150(v177.Position, 'Empty') then
                                local v178 = _CurrentCamera:WorldToViewportPoint(v177.Position)
                                local v179 = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
                                local _Magnitude2 = (Vector2.new(v178.X, v178.Y) - v179).Magnitude

                                if _Magnitude2 < _huge then
                                    _huge = _Magnitude2
                                    v169 = v175
                                end
                            end
                        end
                    end
                end
                if v169 and (u19.LastTarget ~= v169 or u166 <= v171 - u165) then
                    u19.LastTarget = v169
                    u165 = v171
                end
                if not v169 then
                    u19.LastTarget = nil
                end
            end
        end
        local function u190()
            if u19.AimbotEnabled and (u19.LastTarget and (u19.MasterAimbot and not u19.SilentAimbot)) then
                local v182

                if u19.LastTarget:IsA('Player') then
                    v182 = u19.LastTarget.Character:FindFirstChild(u19.AimPart)
                else
                    v182 = nil
                end
                if v182 then
                    local _Position = _CurrentCamera.CFrame.Position
                    local _Position2 = v182.Position
                    local _Magnitude3 = (Vector3.new(_Position2.X, 0, _Position2.Z) - Vector3.new(_Position.X, 0, _Position.Z)).Magnitude

                    if u19.Prediction then
                        local v186 = _Magnitude3 / u19.PredictionMultiplier * 1.315
                        local v187 = u19.LastTarget.Character:FindFirstChild('HumanoidRootPart') and u19.LastTarget.Character.HumanoidRootPart.Velocity or Vector3.new(0, 0, 0)
                        local v188 = _Position2.X + v187.X * v186
                        local v189 = _Position2.Z + v187.Z * v186

                        _Position2 = Vector3.new(v188, _Position2.Y, v189)
                    end
                    if _Position2 then
                        _CurrentCamera.CFrame = _CurrentCamera.CFrame:Lerp(CFrame.new(_Position, _Position2), 1 / u19.AimbotSmoothness)
                    end
                end
            end
        end
        local function u205()
            local _huge2 = math.huge
            local v192, v193, v194 = ipairs(u19.Path:GetChildren())
            local v195 = nil

            while true do
                local v196

                v194, v196 = v192(v193, v194)

                if v194 == nil then
                    break
                end
                if v196 ~= _LocalPlayer and u164(v196) then
                    local _Character2 = v196.Character

                    if _Character2 then
                        local v198 = (not u19.TeamCheck or (not _LocalPlayer.Team or v196.Team ~= _LocalPlayer.Team)) and true or false
                        local _HumanoidRootPart3 = _Character2:FindFirstChild('HumanoidRootPart')

                        if _HumanoidRootPart3 and v198 then
                            local _Magnitude4 = (_HumanoidRootPart3.Position - _LocalPlayer.Character.HumanoidRootPart.Position).Magnitude

                            if _Magnitude4 < _huge2 then
                                if _Magnitude4 <= u19.TPAuraTargetDistance then
                                    v195 = v196
                                    _huge2 = _Magnitude4
                                end
                            end
                        end
                    end
                end
            end

            if v195 then
                local _CFrame = v195.Character.HumanoidRootPart.CFrame
                local v202 = _CFrame.LookVector * -2 * 1

                _LocalPlayer.Character:FindFirstChild('HumanoidRootPart').CFrame = CFrame.new(_CFrame.Position + v202, _CFrame.Position)

                local _Position3 = _CurrentCamera.CFrame.Position
                local _Position4 = v195.Character.Head.Position

                _CurrentCamera.CFrame = _CurrentCamera.CFrame:Lerp(CFrame.new(_Position3, _Position4), 1)
            end
        end
        local function v210()
            _UserInputService.InputBegan:Connect(function(p206, p207)
                if not p207 then
                    if p206.KeyCode == Enum.KeyCode.Space and u19.InfinityJump then
                        local _Character3 = _LocalPlayer.Character
                        local v209 = _Character3 and _Character3:FindFirstChild('HumanoidRootPart')

                        if v209 then
                            v209.Velocity = Vector3.new(0, u107, 0)
                        end
                    end
                end
            end)
        end

        if _LocalPlayer.Character then
            v210()
        end

        _RunService.RenderStepped:Connect(function()
            if u116 and not u115 then
                _CurrentCamera.FieldOfView = u112 or 75
            elseif u115 then
                _CurrentCamera.FieldOfView = u113 or 10
            end
            if u19.MasterAimbot and u19.AimbotEnabled then
                u181()
                u190()
            end
            if u19.TPAura and u19.TPAuraActive then
                local v211 = tick()

                if u19.TPTime <= v211 then
                    u19.TPTime = v211 + u19.TPDelay

                    u205()
                end
            end
            if u19.LastTarget then
                if u23 and (u19.ShowTarget and not u19.ShowTargetVisibleState) then
                    u23.Visible = true
                    u23.Text = u19.LastTarget.Name
                elseif u23 and (u19.ShowTarget and u19.ShowTargetVisibleState) then
                    local v212 = u158(u19.LastTarget) and 'Visible' or 'Hidden'

                    u23.Visible = true
                    u23.Text = u19.LastTarget.Name .. ' | ' .. v212
                end
            elseif u23 then
                u23.Visible = false
            end
            if u19.FovVisible and (u19.AimbotFov >= 1 and u19.MasterAimbot) then
                u19.FOVCircle.Visible = true
            else
                u19.FOVCircle.Visible = false
            end
            if u19.AutoShoot and u19.AimbotEnabled then
                if ((not u19.TeamCheck or (not _LocalPlayer.Team or Target.Team ~= _LocalPlayer.Team)) and true or false) == true then
                    local _Target = u18.Target
                    local _Character4 = _LocalPlayer.Character

                    if not u19.SilentAimbot and (_Target and _Target.Parent) then
                        local v215 = game:GetService('Players'):GetPlayerFromCharacter(_Target.Parent)

                        if v215 and v215 ~= _Players.LocalPlayer and (_Target.Parent:FindFirstChildOfClass('Humanoid') and (_Character4.HumanoidRootPart.Position - _Target.Parent.HumanoidRootPart.Position).Magnitude < 500) then
                            task.wait(0.01)
                            mouse1press()
                            task.wait(0.01)
                            mouse1release()
                        end
                    end
                elseif u19.SilentAimbot and u19.LastTarget and (u19.LastTarget and (u19.AimbotPlayer and u158(u19.LastTarget))) then
                    task.wait(0.01)
                    mouse1press()
                    task.wait(0.01)
                    mouse1release()
                end
            end
        end)

        RunServiceConnection = _RunService.Heartbeat:Connect(function()
            if u20.AntiAim and (u20.AntiAimActive and _LocalPlayer.Character) and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                local _HumanoidRootPart4 = _LocalPlayer.Character.HumanoidRootPart

                _LocalPlayer.Character:FindFirstChildWhichIsA('Humanoid')

                local _CFrame2 = _HumanoidRootPart4.CFrame
                local _AssemblyLinearVelocity = _HumanoidRootPart4.AssemblyLinearVelocity

                _HumanoidRootPart4.CFrame = _CFrame2 * CFrame.new(0, -u20.Offset, 0) * CFrame.Angles(math.rad(90), 0, 0)

                _RunService.RenderStepped:Wait()

                _HumanoidRootPart4.CFrame = _CFrame2
                _HumanoidRootPart4.AssemblyLinearVelocity = _AssemblyLinearVelocity
            end
        end)

        print('-----------------------')
        print('Cheat Has Been Loaded Key')
        v4('Lirp Universal', 'Has Succesfuly Loaded.', 5)
    end
else
    warn("Key Doesn't Exist Please Try An Valid Key. Error: Key You Provided Is Not Valid")

    return
end
