
local function v4(p1, p2, p3)
    game:GetService('StarterGui'):SetCore('SendNotification', {
        Title = p1,
        Text = p2,
        Duration = p3,
    })
end

local u5 = {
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

print('-------------------------------------------')
print('Cheat Is Being Loaded')
v4('Lirp', 'Lirp Is Loading...', 1.5)

local v6 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Kompotas/ActualLirp/refs/heads/main/Random'))()

local function v13(p7)
    local v8 = nil
    local v9 = ''

    for v10 = 1, #p7 do
        local v11 = u5[p7:sub(v10, v10)]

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
end

if getgenv().Key then
    if v13(getgenv().Key) == v6 then
        getgenv().Key = nil

        if _G.Injected then
            warn('Cheat Injected Twice Returning.')
        else
            print('-------------------------------------------')
            print('Loaded Succesfuly')

            _G.Injected = true

            local _CoreGui = game:GetService('CoreGui')
            local _Workspace = game:GetService('Workspace')
            local _RunService = game:GetService('RunService')
            local _UserInputService = game:GetService('UserInputService')
            local _Players = game:GetService('Players')
            local _ReplicatedStorage = game:GetService('ReplicatedStorage')
            local _LocalPlayer = _Players.LocalPlayer
            local _Camera = _Workspace.Camera
            local u22 = _LocalPlayer:GetMouse()
            local u23 = {
                MasterAimbot = false,
                AimbotEnabled = false,
                AimbotPlayer = false,
                AimbotSmoothness = 1,
                SilentHitChance = 100,
                Prediction = false,
                SilentAimbot = false,
                AutoShoot = false,
                WallCheck = false,
                ShowTarget = false,
                ShowTargetVisibleState = false,
                AimPart = 'Head',
                FOVCircle = Drawing.new('Circle'),
                AimbotFov = 100,
                FovVisible = false,
                FovColor = Color3.fromRGB(129, 210, 255),
                LastTarget = nil,
                InfinityJump = false,
                WeaponESP = false,
                WeaponColor = Color3.fromRGB(0, 210, 255),
                Xray = false,
            }
            local u24 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Kompotas/ActualLirp/refs/heads/main/ESP'))()

            u23.FOVCircle.Position = Vector2.new(_Camera.ViewportSize.X / 2, _Camera.ViewportSize.Y / 2)
            u23.FOVCircle.Visible = u23.FovVisible
            u23.FOVCircle.NumSides = 64
            u23.FOVCircle.Radius = u23.AimbotFov
            u23.FOVCircle.Thickness = 3
            u23.FOVCircle.Transparency = 0.5
            u23.FOVCircle.Color = Color3.fromRGB(129, 210, 255)

            local _ScreenGui = _Players.LocalPlayer.PlayerGui:FindFirstChildOfClass('ScreenGui')
            local u26 = nil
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
                u26 = Instance.new('TextLabel', _ScreenGui)
                u26.Size = UDim2.new(0, 100, 0, 15)
                u26.Position = UDim2.new(0.5, 0, 0.535, 0)
                u26.AnchorPoint = Vector2.new(0.5, 0.5)
                u26.BackgroundTransparency = 1
                u26.TextColor3 = Color3.new(1, 0, 0)
                u26.Visible = false
                u26.TextScaled = true
            else
                warn('No ScreenGui Found')
            end

            local u29 = 25
            local u30 = false
            local u31 = nil
            local u32 = nil
            local u33 = nil

            local function u41(p34)
                local v35 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
                local _HumanoidRootPart = v35:WaitForChild('HumanoidRootPart')
                local _Humanoid = v35:FindFirstChild('Humanoid')

                if p34 and not u30 then
                    u30 = true
                    u31 = Instance.new('BodyGyro')
                    u31.P = 90000
                    u31.MaxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
                    u31.Parent = _HumanoidRootPart
                    u32 = Instance.new('BodyVelocity')
                    u32.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)
                    u32.Parent = _HumanoidRootPart

                    if _Humanoid then
                        _Humanoid.PlatformStand = true
                    end

                    u33 = _RunService.RenderStepped:Connect(function()
                        if u30 then
                            local _CurrentCamera = workspace.CurrentCamera

                            u31.CFrame = CFrame.new(_HumanoidRootPart.Position, _HumanoidRootPart.Position + _CurrentCamera.CFrame.LookVector)

                            local v39 = Vector3.new(0, 0, 0)

                            if _UserInputService:IsKeyDown(Enum.KeyCode.W) then
                                v39 = v39 + _CurrentCamera.CFrame.LookVector
                            end
                            if _UserInputService:IsKeyDown(Enum.KeyCode.S) then
                                v39 = v39 - _CurrentCamera.CFrame.LookVector
                            end
                            if _UserInputService:IsKeyDown(Enum.KeyCode.A) then
                                v39 = v39 - _CurrentCamera.CFrame.RightVector
                            end
                            if _UserInputService:IsKeyDown(Enum.KeyCode.D) then
                                v39 = v39 + _CurrentCamera.CFrame.RightVector
                            end

                            local v40 = 0

                            if _UserInputService:IsKeyDown(Enum.KeyCode.E) then
                                v40 = u29
                            elseif _UserInputService:IsKeyDown(Enum.KeyCode.Q) then
                                v40 = -u29
                            end

                            u32.Velocity = v39 * u29 + Vector3.new(0, v40, 0)
                        end
                    end)
                elseif not p34 and u30 then
                    u30 = false

                    if u33 then
                        u33:Disconnect()
                    end
                    if u31 then
                        u31:Destroy()
                    end
                    if u32 then
                        u32:Destroy()
                    end
                    if _Humanoid then
                        _Humanoid.PlatformStand = false
                    end
                end
            end
            local function u54(p42)
                if p42 == true then
                    local v43, v44, v45 = pairs(workspace.Debris:GetChildren())

                    while true do
                        local v46

                        v45, v46 = v43(v44, v45)

                        if v45 == nil then
                            break
                        end
                        if v46:IsA('Part') and not v46:FindFirstChild('BillboardGui') then
                            local v47 = _BillboardGui:Clone()
                            local v48 = _TextLabel:Clone()

                            v48.Text = v46.Name .. ' | Weapon'
                            v48.TextColor3 = u23.WeaponColor
                            v48.Parent = v47
                            v47.Parent = v46
                        end
                    end
                else
                    local v49, v50, v51 = pairs(workspace.Debris:GetChildren())

                    while true do
                        local v52

                        v51, v52 = v49(v50, v51)

                        if v51 == nil then
                            break
                        end
                        if v52:FindFirstChild('BillboardGui') then
                            local _BillboardGui2 = v52:FindFirstChild('BillboardGui')

                            if _BillboardGui2 then
                                _BillboardGui2:Destroy()
                            end
                        end
                    end
                end
            end

            _Workspace.Debris.ChildAdded:Connect(function(p55)
                if p55:IsA('Part') then
                    if not p55:FindFirstChild('BillboardGui') and u23.WeaponESP then
                        task.wait(0.35)

                        local v56 = _BillboardGui:Clone()
                        local v57 = _TextLabel:Clone()

                        v57.Text = p55.Name .. ' | Weapon'
                        v57.TextColor3 = u23.WeaponColor
                        v57.Parent = v56
                        v56.Parent = p55
                    end
                end
            end)

            local _Lighting = game:GetService('Lighting')

            function FullBrightness(p59)
                if p59 then
                    _Lighting.Brightness = 10
                    _Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
                    _Lighting.Ambient = Color3.fromRGB(255, 255, 255)
                else
                    _Lighting.Brightness = 2
                    _Lighting.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
                    _Lighting.Ambient = Color3.fromRGB(128, 128, 128)
                end
            end

            local function u65(p60)
                local v61, v62, v63 = pairs(workspace:GetDescendants())

                while true do
                    local v64

                    v63, v64 = v61(v62, v63)

                    if v63 == nil then
                        break
                    end
                    if v64:IsA('BasePart') and (not v64:FindFirstChild('Humanoid') or v64.Parent:FindFirstChild('Humanoid')) then
                        if p60 then
                            if v64.Transparency == 0 then
                                v64.Transparency = 0.5
                            end
                        elseif v64.Transparency == 0.5 then
                            v64.Transparency = 0
                        end
                    end
                end
            end

            local u66 = {
                NoRecoil = false,
                NoSpread = false,
                InstantEquip = false,
                InstantReload = false,
                InfiniteAmmo = false,
                AutomaticGuns = false,
                InstantShoot = false,
            }
            local u67 = {
                Recoil = {},
                Spread = {},
                Equip = {},
                Reload = {},
                Ammo = {},
                Automatic = {},
                FireSpeed = {},
            }
            local _Weapons = _ReplicatedStorage:FindFirstChild('Weapons')

            local function u79()
                local v69 = _Weapons
                local v70, v71, v72 = ipairs(v69:GetChildren())

                while true do
                    local v73

                    v72, v73 = v70(v71, v72)

                    if v72 == nil then
                        break
                    end

                    local _Spread = v73:FindFirstChild('Spread')

                    if _Spread and _Spread:FindFirstChild('Recoil') then
                        if not u67.Recoil[v73.Name] then
                            u67.Recoil[v73.Name] = _Spread.Recoil.Value
                        end
                        if u66.NoRecoil then
                            _Spread.Recoil.Value = 0
                        else
                            _Spread.Recoil.Value = u67.Recoil[v73.Name]
                        end
                        if not u67.Equip[v73.Name] then
                            u67.Equip[v73.Name] = v73.EquipTime.Value
                        end
                        if u66.InstantEquip then
                            v73.EquipTime.Value = 0
                        else
                            v73.EquipTime.Value = u67.Equip[v73.Name]
                        end
                        if not u67.Recoil[v73.Name .. 'ReloadTime'] then
                            u67.Recoil[v73.Name .. 'ReloadTime'] = v73.ReloadTime.Value

                            if v73:FindFirstChild('ClipRefill') then
                                u67.Recoil[v73.Name .. 'ClipRefill'] = v73.ClipRefill.Value
                            else
                                u67.Recoil[v73.Name .. 'ClipRefill'] = 0
                            end
                        end
                        if u66.InstantReload then
                            v73.ReloadTime.Value = 0

                            if v73:FindFirstChild('ClipRefill') then
                                v73.ClipRefill.Value = 0
                            else
                                v73.ReloadTime.Value = 0.01
                            end
                        else
                            v73.ReloadTime.Value = u67.Recoil[v73.Name .. 'ReloadTime']

                            if v73:FindFirstChild('ClipRefill') then
                                v73.ClipRefill.Value = u67.Recoil[v73.Name .. 'ClipRefill']
                            end
                        end
                        if not u67.Ammo[v73.Name] then
                            u67.Ammo[v73.Name] = v73.StoredAmmo.Value
                        end
                        if u66.InfiniteAmmo then
                            v73.StoredAmmo.Value = 99999
                        else
                            v73.StoredAmmo.Value = u67.Ammo[v73.Name]
                        end
                        if not u67.Automatic[v73.Name] then
                            u67.Automatic[v73.Name] = v73.Auto.Value
                        end
                        if u66.AutomaticGuns then
                            v73.Auto.Value = true
                        else
                            v73.Auto.Value = u67.Automatic[v73.Name]
                        end
                        if not u67.FireSpeed[v73.Name] then
                            u67.FireSpeed[v73.Name] = v73.FireRate.Value
                        end
                        if u66.InstantShoot then
                            v73.FireRate.Value = 0.001
                        else
                            v73.FireRate.Value = u67.FireSpeed[v73.Name]
                        end

                        local v75, v76, v77 = ipairs(_Spread:GetChildren())

                        while true do
                            local v78

                            v77, v78 = v75(v76, v77)

                            if v77 == nil then
                                break
                            end
                            if v78.Name ~= 'Recoil' then
                                if not u67.Spread[v78.Name] then
                                    u67.Spread[v78.Name] = v78.Value
                                end
                                if u66.NoSpread then
                                    v78.Value = 0
                                else
                                    v78.Value = u67.Spread[v78.Name]
                                end
                            end
                        end
                    end
                end
            end

            print('-------------------------------------------')
            print('Loading UI Almost Done.')
            v4('Lirp', 'Loading UI Almost Done.', 5)

            local _LirpCounterBlox20251124discordgg8RrWuEabnc = loadstring(game:HttpGet('https://raw.githubusercontent.com/Kompotas/ActualLirp/refs/heads/main/Libary'))().new('Lirp | Counter Blox | 2025/11/24 | discord.gg/8RrWuEabnc', 'CounterBlox')
            local _rbxassetid4483345998 = _LirpCounterBlox20251124discordgg8RrWuEabnc.new_tab('rbxassetid://4483345998')
            local _rbxassetid44833459982 = _LirpCounterBlox20251124discordgg8RrWuEabnc.new_tab('rbxassetid://4483345998')
            local _rbxassetid44833459983 = _LirpCounterBlox20251124discordgg8RrWuEabnc.new_tab('rbxassetid://4483345998')
            local _Aimbot = _rbxassetid4483345998.new_section('Aimbot')
            local _ESP = _rbxassetid4483345998.new_section('ESP')
            local _Player = _rbxassetid44833459982.new_section('Player')
            local _World = _rbxassetid44833459982.new_section('World')
            local _Settings = _rbxassetid44833459983.new_section('Settings')
            local _Aimbot2 = _Aimbot.new_sector('Aimbot', 'Left')
            local _AimbotToggles = _Aimbot.new_sector('Aimbot Toggles', 'Right')
            local _GunMods = _Aimbot.new_sector('Gun Mods', 'Right')
            local _Player2 = _Player.new_sector('Player', 'Left')
            local _World2 = _World.new_sector('World', 'Left')
            local _PlayerFov = _Player.new_sector('Player Fov', 'Right')
            local _PlayerESP = _ESP.new_sector('Player ESP', 'Left')
            local _OtherESP = _ESP.new_sector('Other ESP', 'Right')
            local _Config = _Settings.new_sector('Config', 'Left')

            _Aimbot2.element('Toggle', 'Aimbot', false, function(p98)
                u23.MasterAimbot = p98.Toggle
            end):add_keybind('None', function(p99)
                if p99.Active and u23.MasterAimbot then
                    u23.AimbotEnabled = true
                else
                    u23.AimbotEnabled = false
                    u23.LastTarget = nil
                end
            end)
            _Aimbot2.element('Toggle', 'Target Players', false, function(p100)
                u23.AimbotPlayer = p100.Toggle
            end)
            _Aimbot2.element('Dropdown', 'Aimbot Mode', {
                options = {
                    'Lock',
                },
            }, function(p101)
                local _ = p101.Dropdown
            end)
            _Aimbot2.element('Dropdown', 'Aimbot Aim Part', {
                options = {
                    'Head',
                    'UpperTorso',
                    'LowerTorso',
                },
            }, function(p102)
                u23.AimPart = p102.Dropdown
            end)
            _Aimbot2.element('Slider', 'Aimbot Smoothnes', {
                default = {
                    min = 1,
                    max = 50,
                    default = 1,
                },
            }, function(p103)
                u23.AimbotSmoothness = p103.Slider
            end)
            _Aimbot2.element('Toggle', 'Aimbot Fov', false, function(p104)
                u23.FovVisible = p104.Toggle
            end):add_color({
                Color = Color3.fromRGB(129, 210, 255),
            }, nil, function(p105)
                u23.FOVCircle.Color = p105.Color
            end)
            _GunMods.element('Toggle', 'No Spread', false, function(p106)
                u66.NoSpread = p106.Toggle
            end)
            _GunMods.element('Toggle', 'No Recoil', false, function(p107)
                u66.NoRecoil = p107.Toggle

                u79()
            end)
            _GunMods.element('Toggle', 'Fast Shoot', false, function(p108)
                u66.InstantShoot = p108.Toggle

                u79()
            end)
            _GunMods.element('Toggle', 'All Guns Automatic', false, function(p109)
                u66.AutomaticGuns = p109.Toggle

                u79()
            end)
            _GunMods.element('Toggle', 'Infinite Ammo', false, function(p110)
                u66.InfiniteAmmo = p110.Toggle

                u79()
            end)
            _GunMods.element('Toggle', 'Instant Equip', false, function(p111)
                u66.InstantEquip = p111.Toggle

                u79()
            end)
            _GunMods.element('Toggle', 'Instant Reload', false, function(p112)
                u66.InstantReload = p112.Toggle

                u79()
            end)
            _Aimbot2.element('Slider', 'Fov Radius', {
                default = {
                    min = 1,
                    max = 720,
                    default = 100,
                },
            }, function(p113)
                u23.AimbotFov = p113.Slider
                u23.FOVCircle.Radius = p113.Slider
            end)
            _Aimbot2.element('Slider', 'Fov Thickness', {
                default = {
                    min = 1,
                    max = 25,
                    default = 3,
                },
            }, function(p114)
                u23.FOVCircle.Thickness = p114.Slider
            end)
            _Aimbot2.element('Slider', 'Fov Transparency', {
                default = {
                    min = 0,
                    max = 100,
                    default = 50,
                },
            }, function(p115)
                u23.FOVCircle.Transparency = p115.Slider / 100
            end)
            _AimbotToggles.element('Toggle', 'Show Aimbot Target', false, function(p116)
                u23.ShowTarget = p116.Toggle
            end):add_color({
                Color = Color3.new(1, 0, 0),
            }, nil, function(p117)
                u26.TextColor3 = p117.Color
            end)
            _AimbotToggles.element('Toggle', 'Display Aimbot Target Visibility Status', false, function(p118)
                u23.ShowTargetVisibleState = p118.Toggle
            end)
            _AimbotToggles.element('Toggle', 'Aimbot Prediction', false, function(p119)
                u23.Prediction = p119.Toggle
            end)
            _AimbotToggles.element('Toggle', 'Auto Shoot', false, function(p120)
                u23.AutoShoot = p120.Toggle
            end)
            _AimbotToggles.element('Toggle', 'Wall Check', false, function(p121)
                u23.WallCheck = p121.Toggle
            end)
            _AimbotToggles.element('Toggle', 'Team Check', false, function(p122)
                u23.TeamCheck = p122.Toggle
            end)
            _PlayerESP.element('Toggle', 'ESP MasterSwitch', false, function(p123)
                u24.Enabled = p123.Toggle
            end)
            _PlayerESP.element('Toggle', 'ESP Team Check', false, function(p124)
                u24.TeamCheck = p124.Toggle
            end)
            _PlayerESP.element('Toggle', 'NameTag ESP', false, function(p125)
                u24.ShowName = p125.Toggle
            end):add_color({
                Color = Color3.fromRGB(255, 255, 255),
            }, nil, function(p126)
                u24.NameColor = p126.Color
            end)
            _PlayerESP.element('Toggle', 'Health Bar ESP', false, function(p127)
                u24.ShowHealth = p127.Toggle
            end):add_color({
                Color = Color3.fromRGB(0, 255, 0),
            }, nil, function(p128)
                u24.HealthHighColor = p128.Color
            end)
            _PlayerESP.element('Toggle', 'Distance ESP', false, function(p129)
                u24.ShowDistance = p129.Toggle
            end):add_color({
                Color = Color3.fromRGB(255, 255, 255),
            }, nil, function(p130)
                u24.DistanceColor = p130.Color
            end)
            _PlayerESP.element('Toggle', 'Skeleton ESP', false, function(p131)
                u24.ShowSkeletons = p131.Toggle
            end):add_color({
                Color = Color3.fromRGB(255, 255, 255),
            }, nil, function(p132)
                u24.SkeletonsColor = p132.Color
            end)
            _PlayerESP.element('Toggle', 'Box ESP', false, function(p133)
                u24.ShowBox = p133.Toggle
            end):add_color({
                Color = Color3.fromRGB(255, 255, 255),
            }, nil, function(p134)
                u24.BoxColor = p134.Color
            end)
            _OtherESP.element('Toggle', 'Dropped Weapon ESP', false, function(p135)
                u23.WeaponESP = p135.Toggle

                u54(p135.Toggle)
            end):add_color({
                Color = Color3.fromRGB(u23.WeaponColor),
            }, nil, function(p136)
                u23.WeaponColor = p136.Color

                if u23.WeaponESP then
                    u54(false)
                    u54(true)
                end
            end)
            _Player2.element('Toggle', 'Speed Hack', false, function(p137)
                u23.SpeedHackToggle = p137.Toggle
            end):add_keybind('Hold', function(p138)
                if p138.Active and u23.SpeedHackToggle then
                    u23.SpeedHackActive = true
                else
                    u23.SpeedHackActive = false
                end
            end)
            _Player2.element('Slider', 'Speed Hack Speed', {
                default = {
                    min = 5,
                    max = 150,
                    default = 25,
                },
            }, function(p139)
                u23.SpeedHackSpeed = p139.Slider / 1.3
            end)

            local u140 = false

            _Player2.element('Toggle', 'Fly Hack', false, function(p141)
                u140 = p141.Toggle

                u41(p141.Toggle)
            end):add_keybind('None', function(p142)
                if p142.Active and u140 then
                    u41(true)
                else
                    u41(false)
                end
            end)
            _Player2.element('Slider', 'Fly Hack Speed', {
                default = {
                    min = 5,
                    max = 150,
                    default = 25,
                },
            }, function(p143)
                u29 = p143.Slider
            end)
            _Player2.element('Toggle', 'Infinity Jump', false, function(p144)
                u23.InfinityJump = p144.Toggle
            end)

            local u145 = 25

            _Player2.element('Slider', 'Infinity Jump Power', {
                default = {
                    min = 20,
                    max = 100,
                    default = 25,
                },
            }, function(p146)
                u145 = p146.Slider
            end)

            local u147 = false

            _PlayerFov.element('Toggle', 'ViewModel Changer', false, function(p148)
                u147 = p148.Toggle
            end)

            local u149 = 75
            local u150 = 10
            local u151 = false
            local u152 = false
            local u153 = false

            _PlayerFov.element('Toggle', 'Fov Changer', false, function(p154)
                u153 = p154.Toggle
            end)
            _PlayerFov.element('Slider', 'Viewmodel Fov', {
                default = {
                    min = 10,
                    max = 120,
                    default = 75,
                },
            }, function(p155)
                u149 = p155.Slider

                if not u151 and u152 then
                    _Camera.FieldOfView = p155.Slider
                end
            end)

            local _Toggle = _PlayerFov.element('Toggle', 'Zoom', false, function(p156)
                u151 = p156.Toggle
            end)

            _PlayerFov.element('Slider', 'Zoom Fov', {
                default = {
                    min = 10,
                    max = 120,
                    default = 10,
                },
            }, function(p158)
                u150 = p158.Slider

                if u151 and u152 then
                    _Camera.FieldOfView = u150
                else
                    _Camera.FieldOfView = u149
                end
            end)
            _Toggle:add_keybind('None', function(p159)
                u152 = p159.Active

                if u151 and u152 then
                    _Camera.FieldOfView = u150
                else
                    _Camera.FieldOfView = u149
                end
            end)
            _World2.element('Toggle', 'Xray', false, function(p160)
                u23.Xray = p160.Toggle
            end):add_keybind('None', function(p161)
                if u23.Xray then
                    u65(p161.Active)
                end
            end)
            _World2.element('Toggle', 'Full Brightness', false, function(p162)
                FullBrightness(p162.Toggle)
            end)

            local u163 = 'Default'

            _Config.element('TextBox', 'Enter Config Name', false, function(p164)
                u163 = p164.Text
            end)
            _Config.element('Button', 'Save Config', false, function(_)
                _LirpCounterBlox20251124discordgg8RrWuEabnc.save_cfg(u163)
            end)
            _Config.element('Button', 'Load Config', false, function(_)
                _LirpCounterBlox20251124discordgg8RrWuEabnc.load_cfg(u163)
            end)

            local function u170(p165, p166)
                local _Character = _LocalPlayer.Character

                if _Character and _Character:FindFirstChild('HumanoidRootPart') then
                    local _HumanoidRootPart2 = _Character:FindFirstChild('HumanoidRootPart')

                    if p165 and (u23.SpeedHackToggle and u23.SpeedHackActive) then
                        local v169 = u23.SpeedHackSpeed / 25

                        if p166 == 'W' then
                            _HumanoidRootPart2.CFrame = _HumanoidRootPart2.CFrame + _HumanoidRootPart2.CFrame.LookVector * v169
                        elseif p166 == 'S' then
                            _HumanoidRootPart2.CFrame = _HumanoidRootPart2.CFrame - _HumanoidRootPart2.CFrame.LookVector * v169
                        elseif p166 == 'A' then
                            _HumanoidRootPart2.CFrame = _HumanoidRootPart2.CFrame - _HumanoidRootPart2.CFrame.RightVector * v169
                        elseif p166 == 'D' then
                            _HumanoidRootPart2.CFrame = _HumanoidRootPart2.CFrame + _HumanoidRootPart2.CFrame.RightVector * v169
                        end
                    end
                end
            end

            local u171 = {}

            local function u177()
                _UserInputService.InputBegan:Connect(function(p172, p173)
                    if not p173 then
                        local _KeyCode = p172.KeyCode

                        if (_KeyCode == Enum.KeyCode.W or (_KeyCode == Enum.KeyCode.A or (_KeyCode == Enum.KeyCode.S or _KeyCode == Enum.KeyCode.D))) and not u171[_KeyCode] then
                            u171[_KeyCode] = true

                            while u171[_KeyCode] do
                                u170(true, _KeyCode.Name)
                                task.wait()
                            end
                        end
                    end
                end)
                _UserInputService.InputEnded:Connect(function(p175)
                    local _KeyCode2 = p175.KeyCode

                    if u171[_KeyCode2] then
                        u171[_KeyCode2] = false
                    end
                end)
            end

            _Players.PlayerAdded:Connect(function(p178)
                _LocalPlayer.CharacterAdded:Connect(function(_)
                    if _LocalPlayer.Character == p178.Character then
                        u177()
                    end
                end)
            end)
            u177()

            local function u187(p179, p180)
                local v181 = u23.AimbotFov or 0
                local v182 = _Camera:WorldToViewportPoint(p179)
                local v183 = Vector2.new(_Camera.ViewportSize.X / 2, _Camera.ViewportSize.Y / 2)
                local _Magnitude = (Vector2.new(v182.X, v182.Y) - v183).Magnitude
                local v185 = p180 == 'Infinity' and 1000 or v181
                local v186 = math.min(v185, math.max(_Camera.ViewportSize.X, _Camera.ViewportSize.Y))

                return v182.Z > 0 and _Magnitude < v186
            end
            local function u193(p188)
                local v189 = _LocalPlayer.Character:WaitForChild('Head').Position + Vector3.new(0, 1, 0)
                local v190 = nil or p188.Character.HumanoidRootPart.Position
                local v191 = (v190 - v189).Unit * (v190 - v189).Magnitude
                local v192 = workspace:Raycast(v189, v191)

                return v192 and v192.Instance.Parent:FindFirstChildOfClass('Humanoid') and true or false
            end
            local function u198(p194)
                local v195 = p194:IsA('Model') and true or false

                if v195 == false and not p194.Character then
                    return false
                end
                if v195 == false and not p194.Character:FindFirstChild('Head') then
                    return false
                end
                if v195 == false then
                    local _Humanoid2 = p194.Character:FindFirstChild('Humanoid')

                    if _Humanoid2 and _Humanoid2.Health <= 0 then
                        return false
                    end
                end
                if u23.TeamCheck and not v195 then
                    local _LocalPlayer2 = _Players.LocalPlayer

                    if _LocalPlayer2.Team and p194.Team == _LocalPlayer2.Team then
                        return false
                    end
                end

                return not u23.WallCheck and true or (u193(p194) and true or false)
            end

            local u199 = LastTargetSwitchTime or 0
            local u200 = 0.05

            local function u213()
                local v201 = nil
                local _huge = math.huge
                local v203 = tick()

                if u23.AimbotPlayer then
                    local v204 = _Players
                    local v205, v206, v207 = ipairs(v204:GetPlayers())

                    while true do
                        local v208

                        v207, v208 = v205(v206, v207)

                        if v207 == nil then
                            break
                        end
                        if v208 ~= _Players.LocalPlayer and u198(v208) then
                            local _Head = v208.Character:FindFirstChild('Head')

                            if _Head and u187(_Head.Position, 'Empty') then
                                local v210 = _Camera:WorldToViewportPoint(_Head.Position)
                                local v211 = Vector2.new(_Camera.ViewportSize.X / 2, _Camera.ViewportSize.Y / 2)
                                local _Magnitude2 = (Vector2.new(v210.X, v210.Y) - v211).Magnitude

                                if _Magnitude2 < _huge then
                                    _huge = _Magnitude2
                                    v201 = v208
                                end
                            end
                        end
                    end
                end
                if v201 and (u23.LastTarget ~= v201 or u200 <= v203 - u199) then
                    u23.LastTarget = v201
                    u199 = v203
                end
                if not v201 then
                    u23.LastTarget = nil
                end
            end
            local function u232()
                if u23.AimbotEnabled and u23.LastTarget then
                    if u23.MasterAimbot and not u23.SilentAimbot then
                        local v214

                        if u23.LastTarget:IsA('Player') then
                            v214 = u23.LastTarget.Character:FindFirstChild(u23.AimPart)
                        else
                            v214 = nil
                        end
                        if v214 then
                            local _Position = _Camera.CFrame.Position
                            local _Position2 = v214.Position
                            local v217 = 20
                            local _Magnitude3 = (Vector3.new(_Position2.X, 0, _Position2.Z) - Vector3.new(_Position.X, 0, _Position.Z)).Magnitude

                            if u23.Prediction and 20 < v217 then
                                local v219 = _Magnitude3 / v217 * 1.315
                                local v220 = u23.LastTarget.Character:FindFirstChild('HumanoidRootPart') and u23.LastTarget.Character.HumanoidRootPart.Velocity or Vector3.new(0, 0, 0)
                                local v221 = _Position2.X + v220.X * v219
                                local v222 = _Position2.Z + v220.Z * v219

                                _Position2 = Vector3.new(v221, _Position2.Y, v222)
                            end
                            if _Position2 then
                                _Camera.CFrame = _Camera.CFrame:Lerp(CFrame.new(_Position, _Position2), 1 / u23.AimbotSmoothness)
                            end
                        end
                    elseif u23.MasterAimbot and u23.SilentAimbot then
                        if math.random() * 100 > u23.SilentHitChance then
                            return
                        end
                        if _LocalPlayer.Character:FindFirstChild('Gun') then
                            local _Gun = _LocalPlayer.Character:FindFirstChild('Gun')
                            local v224

                            if u23.LastTarget:IsA('Player') then
                                v224 = u23.LastTarget.Character:FindFirstChild(u23.AimPart)
                            else
                                v224 = nil
                            end

                            local v225 = 20
                            local v226 = v224.Position - Vector3.new(0, 1.15, 0)
                            local v227 = (v226 - _Camera.CFrame.Position).Magnitude / v225 * 1.8
                            local v228 = Vector3.new(0, 0, 0)

                            if u23.Prediction and 25 < v225 then
                                if u23.LastTarget:IsA('Player') then
                                    local _HumanoidRootPart3 = u23.LastTarget.Character:FindFirstChild('HumanoidRootPart')

                                    if _HumanoidRootPart3 then
                                        v228 = _HumanoidRootPart3.AssemblyLinearVelocity
                                    end
                                end

                                local v230 = v224.Position.X + v228.X * v227
                                local v231 = v224.Position.Z + v228.Z * v227

                                v226 = Vector3.new(v230, v226.Y, v231)
                            end

                            _Gun.CFrame = CFrame.new(_Gun.Position, v226)
                        end
                    end
                end
            end

            _UserInputService.InputBegan:Connect(function(p233, p234)
                if not p234 then
                    if p233.KeyCode == Enum.KeyCode.Space and u23.InfinityJump then
                        local _Character2 = _LocalPlayer.Character
                        local v236 = _Character2 and _Character2:FindFirstChild('HumanoidRootPart')

                        if v236 then
                            v236.Velocity = Vector3.new(0, u145, 0)
                        end
                    end
                end
            end)
            _RunService.RenderStepped:Connect(function()
                if unknown then
                    if main then
                        if not main:FindFirstChild('Title') or main.Title.Text ~= 'Lirp | Counter Blox | 2025/11/24 | discord.gg/8RrWuEabnc' then
                            C = true

                            Alert('[Script] Crashing Game: GUI Name Changed (' .. main.Title.Text .. ')', true)
                            Save('92, 33, 33, 33, 23', 'InfYield')

                            while true do
                                local _ = math.random() * 100 / 300 * 5e44
                            end
                        end
                    else
                        main = unknown:FindFirstChild('Main')
                    end
                else
                    unknown = _CoreGui:FindFirstChild('unknown')
                end

                _Workspace = game:GetService('Workspace')
                _RunService = game:GetService('RunService')
                _UserInputService = game:GetService('UserInputService')
                _Players = game:GetService('Players')
                _ReplicatedStorage = game:GetService('ReplicatedStorage')
                _LocalPlayer = _Players.LocalPlayer

                if u153 and not u152 then
                    _Camera.FieldOfView = u149 or 75
                elseif u152 then
                    _Camera.FieldOfView = u150 or 10
                end
                if u23.AimbotEnabled then
                    u213()
                    u232()
                end
                if u23.LastTarget then
                    if u26 and (u23.ShowTarget and not u23.ShowTargetVisibleState) then
                        u26.Visible = true
                        u26.Text = u23.LastTarget.Name
                    elseif u26 and (u23.ShowTarget and u23.ShowTargetVisibleState) then
                        local v237 = u193(u23.LastTarget) and 'Visible' or 'Hidden'

                        u26.Visible = true
                        u26.Text = u23.LastTarget.Name .. ' | ' .. v237
                    end
                elseif u26 then
                    u26.Visible = false
                end
                if u23.FovVisible and (u23.AimbotFov >= 1 and u23.MasterAimbot) then
                    u23.FOVCircle.Visible = true
                else
                    u23.FOVCircle.Visible = false
                end
                if u23.AutoShoot and u23.AimbotEnabled then
                    if ((not u23.TeamCheck or (not _LocalPlayer.Team or Target.Team ~= _LocalPlayer.Team)) and true or false) == true then
                        local _Target = u22.Target
                        local _Character3 = _Players.LocalPlayer.Character

                        if not u23.SilentAimbot and (_Target and _Target.Parent) then
                            local v240 = game:GetService('Players'):GetPlayerFromCharacter(_Target.Parent)

                            if v240 and v240 ~= _Players.LocalPlayer and (_Target.Parent:FindFirstChildOfClass('Humanoid') and (_Character3.HumanoidRootPart.Position - _Target.Parent.HumanoidRootPart.Position).Magnitude < 500) then
                                task.wait(0.01)
                                mouse1press()
                                task.wait(0.01)
                                mouse1release()
                            end
                        end
                    elseif u23.SilentAimbot and u23.LastTarget and (u23.LastTarget and (u23.AimbotPlayer and u193(u23.LastTarget))) then
                        task.wait(0.01)
                        mouse1press()
                        task.wait(0.01)
                        mouse1release()
                    end
                end
            end)
            print('-----------------------')
            print('Cheat Has Been Loaded Have Fun.')
            print('-----------------------')
            v4('Lirp', 'Cheat Has Been Loaded Succesfuly.', 2.5)
        end
    else
        warn("Key Doesn't Exist Please Try An Valid Key. Error: Key You Provided Is Not Valid")

        return
    end
else
    warn('Wrong key provided Pal.')

    return
end
