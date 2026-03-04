
setfpscap(1000)
print('hello zenith usersz')
task.wait(0.7)

local _TweenService = game:GetService('TweenService')
local _Lighting = game:GetService('Lighting')
local _CoreGui = game:GetService('CoreGui')
local _SoundService = game:GetService('SoundService')
local _BlurEffect = Instance.new('BlurEffect')

_BlurEffect.Size = 0
_BlurEffect.Parent = _Lighting

local v6 = _TweenService

_TweenService.Create(v6, _BlurEffect, TweenInfo.new(1), {Size = 24}):Play()

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'ZnLoader'
_ScreenGui.IgnoreGuiInset = true
_ScreenGui.ResetOnSpawn = false
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.Parent = _CoreGui

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(1, 0, 1, 0)
_Frame.BackgroundTransparency = 1
_Frame.Parent = _ScreenGui

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Image = 'rbxassetid://106197615207947'
_ImageLabel.Size = UDim2.new(0, 200, 0, 200)
_ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.ImageTransparency = 0
_ImageLabel.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Text = ''
_TextLabel.Font = Enum.Font.Code
_TextLabel.TextSize = 22
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Size = UDim2.new(0, 200, 0, 50)
_TextLabel.Position = UDim2.new(0.5, -100, 0.5, 30)
_TextLabel.TextTransparency = 0
_TextLabel.Parent = _Frame

local _Sound = Instance.new('Sound')

_Sound.SoundId = 'rbxassetid://6580172940'
_Sound.Volume = 1
_Sound.Looped = false
_Sound.Parent = _SoundService

local v12 = _Sound

_Sound.Play(v12)
task.delay(3.5, function()
    _TweenService:Create(_BlurEffect, TweenInfo.new(1), {Size = 0}):Play()
    _TweenService:Create(_ImageLabel, TweenInfo.new(1), {ImageTransparency = 1}):Play()
    _TweenService:Create(_TextLabel, TweenInfo.new(1), {TextTransparency = 1}):Play()
    task.wait(1.2)
    _Sound:Destroy()
    _BlurEffect:Destroy()
    _ScreenGui:Destroy()
end)
game.StarterGui:SetCore('SendNotification', {
    Title = 'Loading...',
    Text = 'Initializing Zenith.lol',
    Duration = 2,
})
task.wait(4)
pcall(function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/shakar60/RickWare.CC/main/Misc/Bypasses', true))()
end)
loadstring(game:HttpGet('https://raw.githubusercontent.com/Pixeluted/adoniscries/main/Source.lua', true))()

if game.PlaceId ~= 7213786345 and (game.PlaceId ~= 16033173781 and game.PlaceId ~= 2788229376) then
    setclipboard('https://discord.gg/kBypSeSgFb')

    local _RunService = game:GetService('RunService')
    local _CurrentCamera = workspace.CurrentCamera
    local _Players = game:GetService('Players')

    game:GetService('ReplicatedStorage')

    local _LocalPlayer = _Players.LocalPlayer
    local _UserInputService = game:GetService('UserInputService')
    local u18 = _LocalPlayer:GetMouse()

    game:GetService('SoundService')
    game:GetService('Stats')

    local _ = game:GetService('Players').LocalPlayer
    local v19 = 'https://raw.githubusercontent.com/VardySc/Pornhub/main/'
    local u20 = loadstring(game:HttpGet('https://raw.githubusercontent.com/VardySc/Pornhub/main/Library.lua'))()
    local v21 = loadstring(game:HttpGet(v19 .. 'addons/ThemeManager.lua'))()
    local v22 = loadstring(game:HttpGet(v19 .. 'addons/SaveManager.lua'))()

    Library:SetWatermarkVisibility(true)

    local u23 = tick()
    local u24 = 0
    local u25 = 60

    game:GetService('RunService').RenderStepped:Connect(function()
        u24 = u24 + 1

        if tick() - u23 >= 1 then
            u25 = u24
            u23 = tick()
            u24 = 0
        end

        local _HMS = os.date('%H:%M:%S')

        Library:SetWatermark(('Zenith | %s fps | %s ms | Time: %s'):format(math.floor(u25), math.floor(game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValue()), _HMS))
    end)

    local _ScreenGui2 = Instance.new('ScreenGui')

    _ScreenGui2.Name = 'UIToggle'
    _ScreenGui2.ResetOnSpawn = false
    _ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _ScreenGui2.Parent = game.CoreGui

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0, 70, 0, 50)
    _TextButton.Position = UDim2.new(1, -110, 0, 10)
    _TextButton.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
    _TextButton.BackgroundTransparency = 0.2
    _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton.Text = 'Hide UI'
    _TextButton.Font = Enum.Font.Code
    _TextButton.TextSize = 14
    _TextButton.Parent = _ScreenGui2

    local _UIStroke = Instance.new('UIStroke')

    _UIStroke.Color = Color3.fromRGB(255, 255, 255)
    _UIStroke.Thickness = 1
    _UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    _UIStroke.Parent = _TextButton
    Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 10)

    local u30 = true

    _TextButton.MouseButton1Click:Connect(function()
        if u20 and u20.Toggle then
            u20:Toggle()

            u30 = not u30
            _TextButton.Text = u30 and 'Hide UI' or 'Show UI'
        end
    end)

    local _Name = game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name
    local u32 = {}

    getgenv().Zenith = {
        Settings = {Smoothness = 0.1},
        Camlock = {
            enabled = true,
            resolver = false,
            Prediction = 0.1,
            HitPart = 'HumanoidRootPart',
            target = nil,
        },
        Targetaim = {
            enabled = true,
            target = nil,
            predictionEnabled = true,
            Prediction = 0.1,
            HitPart = 'HumanoidRootPart',
            Method = 'Namecall',
        },
        AutoAir = {
            enabled = true,
            jumpOffset = 0.8,
            delay = 0.1,
            AirPart = 'RightFoot',
        },
    }
    getgenv().crosshair = {
        enabled = false,
        refreshrate = 0,
        mode = 'center',
        position = Vector2.new(0, 0),
        width = 1.5,
        length = 10,
        radius = 11,
        color = Color3.fromRGB(255, 255, 255),
        spin = true,
        spin_speed = 120,
        spin_max = 200,
        spin_style = Enum.EasingStyle.Circular,
        resize = true,
        resize_speed = 150,
        resize_min = 5,
        resize_max = 22,
    }

    local v33 = u20
    local v34 = u20.CreateWindow(v33, {
        Title = 'ZENITH.LOL | V.2.5 | .gg/zenith | ' .. _Name,
        Center = true,
        AutoShow = true,
    })
    local v35 = {
        combat = v34:AddTab('Legit'),
        raging = v34:AddTab('Blatant'),
        visuals = v34:AddTab('Misc'),
        credit = v34:AddTab('Credits'),
        config = v34:AddTab('Config'),
    }
    local _Zenith = getgenv().Zenith

    game:GetService('TweenService')
    game:GetService('CoreGui')
    game:GetService('Lighting')
    game:GetService('SoundService')

    local _RunService2 = game:GetService('RunService')
    local _Players2 = game:GetService('Players')
    local _LocalPlayer2 = _Players2.LocalPlayer
    local v40 = _LocalPlayer2

    _LocalPlayer2.WaitForChild(v40, 'PlayerGui')

    local _CurrentCamera2 = workspace.CurrentCamera

    local function u52()
        local _huge = math.huge
        local v43 = _Players2
        local v44, v45, v46 = ipairs(v43:GetPlayers())
        local v47 = nil

        while true do
            local v48

            v46, v48 = v44(v45, v46)

            if v46 == nil then
                break
            end
            if v48 ~= _LocalPlayer2 and v48.Character and v48.Character:FindFirstChild('HumanoidRootPart') then
                local v49, v50 = _CurrentCamera2:WorldToViewportPoint(v48.Character.HumanoidRootPart.Position)

                if v50 then
                    local _Magnitude = (Vector2.new(v49.X, v49.Y) - _CurrentCamera2.ViewportSize / 2).Magnitude

                    if _Magnitude < _huge then
                        v47 = v48
                        _huge = _Magnitude
                    end
                end
            end
        end

        return v47
    end

    local _ScreenGui3 = Instance.new('ScreenGui')
    local _Frame2 = Instance.new('Frame')
    local _ImageButton = Instance.new('ImageButton')
    local _UICorner = Instance.new('UICorner')

    _ScreenGui3.Parent = game:GetService('CoreGui')
    _ScreenGui3.ResetOnSpawn = false
    _ScreenGui3.Enabled = true
    _Frame2.Parent = _ScreenGui3
    _Frame2.BackgroundTransparency = 1
    _Frame2.Position = UDim2.new(0.5, 0, 0.5, 0)
    _Frame2.Size = UDim2.new(0, 90, 0, 90)
    _Frame2.Active = true
    _ImageButton.Parent = _Frame2
    _ImageButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _ImageButton.BackgroundTransparency = 0.5
    _ImageButton.Size = UDim2.new(0, 75, 0, 75)
    _ImageButton.AnchorPoint = Vector2.new(0.5, 0.5)
    _ImageButton.Position = UDim2.new(0.5, 0, 0.5, 0)
    _ImageButton.Image = 'rbxassetid://129225087302154'
    _ImageButton.Active = true

    local _UIStroke2 = Instance.new('UIStroke')

    _UIStroke2.Color = Color3.fromRGB(255, 255, 255)
    _UIStroke2.Thickness = 1
    _UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    _UIStroke2.Parent = _ImageButton

    _ImageButton.InputBegan:Connect(function(p58)
        if p58.UserInputType == Enum.UserInputType.MouseButton1 or p58.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = p58.Position
            startPos = _ImageButton.Position

            p58.Changed:Connect(function()
                if p58.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    _ImageButton.InputChanged:Connect(function(p59)
        if dragging and (p59.UserInputType == Enum.UserInputType.MouseMovement or p59.UserInputType == Enum.UserInputType.Touch) then
            local v60 = p59.Position - dragStart

            _ImageButton.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + v60.X, startPos.Y.Scale, startPos.Y.Offset + v60.Y)
        end
    end)

    _UICorner.Parent = _ImageButton
    _UICorner.CornerRadius = UDim.new(0, 12)

    _ImageButton.MouseButton1Click:Connect(function()
        getgenv().Zenith.Camlock.enabled = not getgenv().Zenith.Camlock.enabled

        if getgenv().Zenith.Camlock.enabled then
            local v61 = u52()

            if v61 then
                getgenv().Zenith.Camlock.target = v61
                getgenv().Zenith.Targetaim.target = v61
                _ImageButton.Image = 'rbxassetid://138552945575395'

                u20:Notify('ZN: Enabled, Target: ' .. v61.DisplayName, 2)
            else
                getgenv().Zenith.Camlock.enabled = false
                getgenv().Zenith.Targetaim.enabled = false
                _ImageButton.Image = 'rbxassetid://129225087302154'

                u20:Notify('No Target Found', 2)
            end
        else
            getgenv().Zenith.Camlock.target = nil
            getgenv().Zenith.Targetaim.target = nil
            _ImageButton.Image = 'rbxassetid://129225087302154'

            u20:Notify('ZN: Spared Target', 2)
        end
    end)
    _RunService2.Heartbeat:Connect(function()
        if _Zenith.Camlock.enabled then
            local _target = _Zenith.Camlock.target
            local v63 = _target and _target.Character and _target.Character:FindFirstChild(_Zenith.Camlock.HitPart)

            if v63 then
                local v64 = v63.Position + v63.Velocity * _Zenith.Camlock.Prediction
                local v65 = CFrame.new(_CurrentCamera2.CFrame.Position, v64)

                _CurrentCamera2.CFrame = _CurrentCamera2.CFrame:Lerp(v65, _Zenith.Settings.Smoothness)
            end
        end
        if _Zenith.AutoAir.enabled then
            local _target2 = _Zenith.Targetaim.target

            if _target2 and _target2.Character then
                local v67 = _target2.Character:FindFirstChild(_Zenith.AutoAir.AirPart)

                if v67 and v67.Velocity.Y > 25 then
                    local _Character = _LocalPlayer2.Character
                    local v69 = _Character and _Character:FindFirstChildOfClass('Tool')

                    if v69 then
                        task.wait(_Zenith.AutoAir.delay)
                        v69:Activate()
                    end
                end
            end
        end
    end)

    if _Zenith.Camlock.enabled or not _Zenith.AutoAir.enabled then
        if _Zenith.Targetaim.Method == 'Namecall' then
            local u70 = nil

            u70 = hookmetamethod(game, '__namecall', newcclosure(function(p71, ...)
                local v72 = {...}
                local v73 = tostring(getnamecallmethod())

                if not checkcaller() and v73 == 'FireServer' then
                    local v74, v75, v76 = pairs(v72)

                    while true do
                        local v77

                        v76, v77 = v74(v75, v76)

                        if v76 == nil then
                            break
                        end
                        if typeof(v77) == 'Vector3' and _Zenith.Targetaim.enabled then
                            local _target3 = _Zenith.Targetaim.target

                            if _target3 and (_target3.Character and (_Zenith.Targetaim.HitPart and _target3.Character[_Zenith.Targetaim.HitPart])) then
                                local v79 = _target3.Character[_Zenith.Targetaim.HitPart]
                                local _ = _Zenith.AutoAir and _Zenith.AutoAir.jumpOffset

                                v72[v76] = v79.Position + v79.Velocity * _Zenith.Targetaim.Prediction + Vector3.new(0, _Zenith.AutoAir.jumpOffset, 0)
                            end

                            return u70(p71, unpack(v72))
                        end
                    end
                end

                return u70(p71, ...)
            end))
        end

        local function v86()
            local function u82()
                if not (target and target.Character) then
                    return nil
                end

                local v80 = target.Character[_Zenith.Targetaim.HitPart]

                if not v80 then
                    return nil
                end

                local _Position = v80.Position

                if _Zenith.Targetaim.predictionEnabled then
                    _Position = _Position + v80.Velocity * _Zenith.Targetaim.Prediction + Vector3.new(0, _Zenith.AutoAir.jumpOffset or 0, 0)
                end

                return _Position
            end

            u32[1] = hookmetamethod(u18, '__index', newcclosure(function(p83, p84)
                local v85 = p84 == 'Hit' and (locking and (_Zenith.Targetaim.Method == 'Index' and (target and target.Character))) and (target.Character:FindFirstChild(_Zenith.Targetaim.HitPart) and u82())

                if v85 then
                    return CFrame.new(v85)
                else
                    return u32[1](p83, p84)
                end
            end))
        end

        if _Zenith.Targetaim.enabled then
            _RunService2.Heartbeat:Connect(function()
                if getgenv().Zenith.Camlock.resolver then
                    local v87 = _Players2
                    local v88, v89, v90 = pairs(v87:GetPlayers())

                    while true do
                        local v91

                        v90, v91 = v88(v89, v90)

                        if v90 == nil then
                            break
                        end
                        if v91 ~= _LocalPlayer2 and v91.Character then
                            local _Character2 = v91.Character
                            local _Humanoid = _Character2:FindFirstChildOfClass('Humanoid')

                            if _Humanoid and _Humanoid.MoveDirection.Magnitude > 0 then
                                local v94 = _Humanoid.MoveDirection * 16
                                local v95, v96, v97 = ipairs({
                                    'HumanoidRootPart',
                                    'UpperTorso',
                                    'LowerTorso',
                                    'LeftUpperLeg',
                                    'LeftLowerLeg',
                                    'RightUpperLeg',
                                    'RightLowerLeg',
                                    'Head',
                                    'LeftHand',
                                    'RightHand',
                                })

                                while true do
                                    local v98

                                    v97, v98 = v95(v96, v97)

                                    if v97 == nil then
                                        break
                                    end

                                    local v99 = _Character2:FindFirstChild(v98)

                                    if v99 then
                                        v99.Velocity = v94
                                        v99.AssemblyLinearVelocity = v94
                                    end
                                end
                            end
                        end
                    end
                end
            end)

            getgenv().cframe = getgenv().cframe or {}

            local _cframe = getgenv().cframe

            _cframe.settings = {
                enabled = true,
                showbutton = true,
                speed = 1,
            }

            game:GetService('TweenService')
            game:GetService('CoreGui')

            local _LocalPlayer3 = game:GetService('Players').LocalPlayer

            _LocalPlayer3:WaitForChild('PlayerGui')

            local _RunService3 = game:GetService('RunService')
            local _CurrentCamera3 = workspace.CurrentCamera

            game:GetService('UserInputService')

            if _cframe.settings.showbutton then
                local _ScreenGui4 = Instance.new('ScreenGui')

                _ScreenGui4.Name = 'SpeedCFrameGUI'
                _ScreenGui4.ResetOnSpawn = false
                _ScreenGui4.Parent = game.CoreGui

                local _TextButton2 = Instance.new('TextButton')

                _TextButton2.Name = 'SpeedCFrameButton'
                _TextButton2.Size = UDim2.new(0, 80, 0, 60)
                _TextButton2.Position = UDim2.new(0.5, -95, 0.5, -35)
                _TextButton2.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
                _TextButton2.BackgroundTransparency = 0.1
                _TextButton2.Text = _cframe.settings.enabled and 'CF: ON' or 'CF: OFF'
                _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton2.Font = Enum.Font.Code
                _TextButton2.TextSize = 18
                _TextButton2.Parent = _ScreenGui4

                local _UIStroke3 = Instance.new('UIStroke')

                _UIStroke3.Color = Color3.fromRGB(250, 250, 250)
                _UIStroke3.Thickness = 1
                _UIStroke3.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                _UIStroke3.Parent = _TextButton2

                local _UICorner2 = Instance.new('UICorner')

                _UICorner2.CornerRadius = UDim.new(0, 10)
                _UICorner2.Parent = _TextButton2

                _TextButton2.MouseButton1Click:Connect(function()
                    _cframe.settings.enabled = not _cframe.settings.enabled
                    _TextButton2.Text = _cframe.settings.enabled and 'CF: ON' or 'CF: OFF'
                end)

                local u108 = false
                local u109 = nil
                local u110 = nil

                _TextButton2.InputBegan:Connect(function(p111)
                    if p111.UserInputType == Enum.UserInputType.MouseButton1 or p111.UserInputType == Enum.UserInputType.Touch then
                        u108 = true
                        u109 = _TextButton2.Position
                        u110 = p111.Position

                        p111.Changed:Connect(function()
                            if p111.UserInputState == Enum.UserInputState.End then
                                u108 = false
                            end
                        end)
                    end
                end)
                _TextButton2.InputChanged:Connect(function(p112)
                    if u108 and (p112.UserInputType == Enum.UserInputType.MouseMovement or p112.UserInputType == Enum.UserInputType.Touch) then
                        local v113 = p112.Position - u110

                        _TextButton2.Position = UDim2.new(u109.X.Scale, u109.X.Offset + v113.X, u109.Y.Scale, u109.Y.Offset + v113.Y)
                    end
                end)
            end
            if getgenv().cframe.settings.showbutton then
                _RunService3.Heartbeat:Connect(function()
                    if _cframe.settings.enabled and _LocalPlayer3.Character then
                        local _HumanoidRootPart = _LocalPlayer3.Character:FindFirstChild('HumanoidRootPart')
                        local _Humanoid2 = _LocalPlayer3.Character:FindFirstChild('Humanoid')

                        if _HumanoidRootPart and _Humanoid2 then
                            local _MoveDirection = _Humanoid2.MoveDirection

                            _HumanoidRootPart.CFrame = _HumanoidRootPart.CFrame + _MoveDirection * _cframe.settings.speed
                        end
                    end
                end)

                local function u119()
                    if not autoPredictionRunning then
                        autoPredictionRunning = true

                        task.spawn(function()
                            while autoPredictionRunning do
                                local v117 = getPing()
                                local v118 = v117 <= 60 and 0.1133182551 or (v117 <= 70 and 0.1363547424 or (v117 <= 80 and 0.136908550418922 or (v117 <= 100 and 0.1353554 or (v117 <= 120 and 0.1516646 or (v117 <= 150 and 0.1680549 or (v117 <= 180 and 0.1680549 or (v117 <= 200 and 0.2017917 or (v117 <= 250 and 0.1985261 or (v117 <= 280 and 0.1985261 or (v117 <= 300 and 0.2014461 or 0.1339287))))))))))

                                getgenv().Zenith.Targetaim.Prediction = v118

                                task.wait(1)
                            end
                        end)
                    end
                end
                local function u120()
                    autoPredictionRunning = false
                end

                getgenv().exlareCircle = getgenv().exlareCircle or {
                    enabled = false,
                    color = Color3.fromRGB(255, 255, 255),
                    radius = 100,
                    circle = nil,
                }

                if not getgenv().exlareCircle.circle then
                    getgenv().exlareCircle.circle = Drawing.new('Circle')
                    getgenv().exlareCircle.circle.Filled = false
                    getgenv().exlareCircle.circle.Thickness = 1
                end

                function updateexlareCircle()
                    if getgenv().exlareCircle.circle then
                        getgenv().exlareCircle.circle.Visible = getgenv().exlareCircle.enabled
                        getgenv().exlareCircle.circle.Color = getgenv().exlareCircle.color
                        getgenv().exlareCircle.circle.Radius = getgenv().exlareCircle.radius
                        getgenv().exlareCircle.circle.Position = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2)
                    end
                end

                game:GetService('RunService').RenderStepped:Connect(function()
                    if getgenv().exlareCircle.enabled and getgenv().exlareCircle.circle then
                        getgenv().exlareCircle.circle.Position = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2)
                    end
                end)

                local u121 = nil

                u121 = hookfunction(Drawing.new, function(p122, p123)
                    local v124 = u121(p122)
                    local v125 = next
                    local v126 = p123 or {}
                    local v127 = nil

                    while true do
                        local v128

                        v127, v128 = v125(v126, v127)

                        if v127 == nil then
                            break
                        end

                        v124[v127] = v128
                    end

                    return v124
                end)

                local u129 = {
                    crosshair = {},
                    text = {
                        Drawing.new('Text', {
                            Size = 13,
                            Font = 2,
                            Outline = true,
                            Text = 'Zenith',
                            Color = Color3.new(1, 1, 1),
                        }),
                        Drawing.new('Text', {
                            Size = 13,
                            Font = 2,
                            Outline = true,
                            Text = ' .lol',
                            Color = Color3.new(0.5, 0.5, 0.5),
                        }),
                    },
                }
                local u130 = _Zenith
                local u131 = u20
                local u132 = u52
                local u133 = _TweenService

                local function u136(p134, p135)
                    return Vector2.new(math.sin(math.rad(p134)) * p135, math.cos(math.rad(p134)) * p135)
                end

                local u137 = 0

                for v138 = 1, 4 do
                    local v139 = v138

                    u129.crosshair[v139] = Drawing.new('Line')
                    u129.crosshair[v139 + 4] = Drawing.new('Line')
                end

                local _Square = Drawing.new('Square')

                _Square.Visible = false
                _Square.Color = Color3.new(1, 1, 1)
                _Square.Thickness = 1
                _Square.Filled = false

                local _Line = Drawing.new('Line')

                _Line.Visible = false
                _Line.Color = Color3.new(1, 1, 1)
                _Line.Thickness = 1
                getgenv().exlare = getgenv().exlare or {}
                getgenv().exlare.esp = {
                    box = false,
                    tracer = false,
                }

                _RunService3.RenderStepped:Connect(function()
                    local v142 = getgenv().Zenith and getgenv().Zenith.Targetaim

                    if v142 then
                        v142 = getgenv().Zenith.Targetaim.target
                    end
                    if v142 and v142.Character and (v142.Character:FindFirstChild('HumanoidRootPart') and v142.Character:FindFirstChild('Head')) then
                        local _HumanoidRootPart2 = v142.Character.HumanoidRootPart
                        local _Head = v142.Character.Head
                        local v145, v146 = _CurrentCamera3:WorldToViewportPoint(_HumanoidRootPart2.Position)
                        local v147, _ = _CurrentCamera3:WorldToViewportPoint(_Head.Position)
                        local v148 = math.abs(v145.Y - v147.Y) * 2
                        local v149 = Vector2.new(v148 / 1.5, v148)

                        if getgenv().exlare.esp.box and v146 then
                            _Square.Size = v149
                            _Square.Position = Vector2.new(v145.X - v149.X / 2, v145.Y - v149.Y / 2)
                            _Square.Visible = true
                        else
                            _Square.Visible = false
                        end
                        if getgenv().exlare.esp.tracer and v146 then
                            _Line.From = Vector2.new(_CurrentCamera3.ViewportSize.X / 2, _CurrentCamera3.ViewportSize.Y)
                            _Line.To = Vector2.new(v145.X, v145.Y)
                            _Line.Visible = true
                        else
                            _Line.Visible = false
                        end
                    else
                        _Square.Visible = false
                        _Line.Visible = false
                    end
                end)

                getgenv().hit = {
                    detection = true,
                    logs = true,
                    notify_duration = 1,
                    sound_enabled = true,
                    sound_id = 'Neverlose',
                    sound_volume = 1,
                }

                local u150 = {
                    Bameware = 'rbxassetid://3124331820',
                    Neverlose = 'rbxassetid://6534948092',
                    Bell = 'rbxassetid://6534947240',
                    Bubble = 'rbxassetid://6534947588',
                    Pick = 'rbxassetid://1347140027',
                    Pop = 'rbxassetid://198598793',
                    Rust = 'rbxassetid://1255040462',
                    Sans = 'rbxassetid://3188795283',
                    Fart = 'rbxassetid://130833677',
                    Big = 'rbxassetid://5332005053',
                    Vine = 'rbxassetid://5332680810',
                    Bruh = 'rbxassetid://4578740568',
                    Skeet = 'rbxassetid://5633695679',
                    Fatality = 'rbxassetid://6534947869',
                    Bonk = 'rbxassetid://5766898159',
                    Minecraft = 'rbxassetid://4018616850',
                }
                local v151 = {
                    'Bameware',
                    'Neverlose',
                    'Bubble',
                    'Pick',
                    'Pop',
                    'Rust',
                    'Sans',
                    'Fart',
                    'Big',
                    'Vine',
                    'Bruh',
                    'Skeet',
                    'Fatality',
                    'Bonk',
                    'Minecraft',
                }
                local u152 = {}

                _RunService3.PostSimulation:Connect(function()
                    local _Zenith2 = getgenv().Zenith

                    if _Zenith2 then
                        local _Targetaim = _Zenith2.Targetaim

                        if _Targetaim then
                            _Targetaim = _Zenith2.Targetaim.target
                        end

                        local _Camlock = _Zenith2.Camlock

                        if _Camlock then
                            _Camlock = _Zenith2.Camlock.enabled
                        end

                        local v156 = _Targetaim and _Targetaim.Character

                        if v156 then
                            v156 = _Targetaim.Character:FindFirstChild('Humanoid')
                        end
                        if _Camlock and (_Targetaim and (v156 and hit.detection)) then
                            local _Health = v156.Health

                            if not u152[_Targetaim.UserId] then
                                u152[_Targetaim.UserId] = _Health
                            end
                            if _Health < u152[_Targetaim.UserId] then
                                if hit.sound_enabled and u150[hit.sound_id] then
                                    local _Sound2 = Instance.new('Sound')

                                    _Sound2.SoundId = u150[hit.sound_id]
                                    _Sound2.Volume = hit.sound_volume
                                    _Sound2.Parent = workspace

                                    _Sound2:Play()
                                    game:GetService('Debris'):AddItem(_Sound2, 2)
                                end
                                if hit.logs and u131 then
                                    u131:Notify('Hit: ' .. _Targetaim.DisplayName, hit.notify_duration)
                                end
                            end

                            u152[_Targetaim.UserId] = _Health
                        end
                    end
                end)

                getgenv().orbit = {
                    enabled = false,
                    distance = 10,
                    height = 5,
                    speed = 400,
                    angle = 0,
                }

                game:GetService('RunService').Heartbeat:Connect(function(p159)
                    if getgenv().orbit.enabled then
                        local _LocalPlayer4 = game.Players.LocalPlayer

                        if _LocalPlayer4.Character and _LocalPlayer4.Character:FindFirstChild('HumanoidRootPart') then
                            local v161 = getgenv().Zenith and getgenv().Zenith.Camlock

                            if v161 then
                                v161 = getgenv().Zenith.Camlock.target
                            end
                            if v161 and v161.Character and v161.Character:FindFirstChild('HumanoidRootPart') then
                                local _HumanoidRootPart3 = _LocalPlayer4.Character.HumanoidRootPart
                                local _HumanoidRootPart4 = v161.Character.HumanoidRootPart

                                getgenv().orbit.angle = getgenv().orbit.angle + p159 * getgenv().orbit.speed

                                local v164 = math.rad(getgenv().orbit.angle)
                                local v165 = Vector3.new(math.cos(v164) * getgenv().orbit.distance, getgenv().orbit.height, math.sin(v164) * getgenv().orbit.distance)
                                local v166 = _HumanoidRootPart4.Position + v165

                                _HumanoidRootPart3.CFrame = CFrame.new(v166, _HumanoidRootPart4.Position)
                            end
                        else
                            return
                        end
                    else
                        return
                    end
                end)

                getgenv().Zenith.Visualize = getgenv().Zenith.Visualize or {enabled = false}

                local _RunService4 = game:GetService('RunService')
                local _ = game:GetService('Players').LocalPlayer
                local _Highlight = Instance.new('Highlight')

                _Highlight.FillColor = Color3.fromRGB(10, 10, 10)
                _Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                _Highlight.FillTransparency = 0.4
                _Highlight.OutlineTransparency = 0
                _Highlight.Enabled = false
                _Highlight.Parent = game:GetService('CoreGui')

                local _Circle = Drawing.new('Circle')

                _Circle.Color = Color3.fromRGB(250, 250, 250)
                _Circle.Thickness = 2
                _Circle.Filled = true
                _Circle.Radius = 4
                _Circle.Visible = false

                _RunService4.RenderStepped:Connect(function()
                    if getgenv().Zenith.Visualize.enabled then
                        local _Targetaim2 = getgenv().Zenith.Targetaim

                        if _Targetaim2 then
                            _Targetaim2 = getgenv().Zenith.Targetaim.target
                        end
                        if _Targetaim2 and _Targetaim2.Character then
                            local _HumanoidRootPart5 = _Targetaim2.Character:FindFirstChild('HumanoidRootPart')

                            _Highlight.Adornee = _Targetaim2.Character
                            _Highlight.Enabled = true

                            if _HumanoidRootPart5 then
                                local v172, v173 = workspace.CurrentCamera:WorldToViewportPoint(_HumanoidRootPart5.Position)

                                _Circle.Visible = v173

                                if v173 then
                                    _Circle.Position = Vector2.new(v172.X, v172.Y)
                                end
                            end
                        else
                            _Highlight.Enabled = false
                            _Circle.Visible = false
                        end
                    else
                        _Highlight.Enabled = false
                        _Circle.Visible = false
                    end
                end)

                getgenv().AntiAimViewer = {enabled = false}

                local v175 = setmetatable({}, {
                    __index = function(_, p174)
                        return game:GetService(p174)
                    end,
                })
                local _Players3 = v175.Players
                local _ReplicatedStorage = v175.ReplicatedStorage
                local _LocalPlayer5 = _Players3.LocalPlayer
                local u179 = _LocalPlayer5:GetMouse()
                local _MainEvent = _ReplicatedStorage:FindFirstChild('MainEvent')

                local function u183(p181)
                    p181.ChildAdded:Connect(function(p182)
                        if p182:IsA('Tool') then
                            p182.Activated:Connect(function()
                                if _MainEvent then
                                    _MainEvent:FireServer('UpdateMousePos', u179.Hit.Position)
                                end
                            end)
                        end
                    end)
                end

                _LocalPlayer5.CharacterAdded:Connect(function(p184)
                    u183(p184)
                end)

                if getgenv().AntiAimViewer and (function(p185)
                    local v186 = p185 and p185.Character and p185.Character:FindFirstChild('Humanoid')

                    if v186 then
                        v186 = p185.Character:FindFirstChild('Head')
                    end

                    return v186
                end)(_LocalPlayer5) then
                    _LocalPlayer5.Character.Humanoid:UnequipTools()
                    u183(_LocalPlayer5.Character)
                end

                local u187 = nil

                u187 = hookmetamethod(game, '__namecall', function(p188, ...)
                    local v189 = {...}
                    local v190 = getnamecallmethod()

                    if checkcaller() or (v190 ~= 'FireServer' or (p188.Name ~= 'MainEvent' or v189[1] ~= 'UpdateMousePos')) then
                        return u187(p188, ...)
                    end
                    if getgenv().AntiAimViewer then
                        v189[2] = u179.Hit.Position
                    end

                    return p188:FireServer(unpack(v189))
                end)
                getgenv().EnemyStats = {Enabled = false}

                local _Players4 = game:GetService('Players')
                local _RunService5 = game:GetService('RunService')
                local u193 = nil
                local u194 = nil
                local u195 = nil
                local u196 = nil
                local u197 = nil

                local function u199()
                    if not u193 then
                        u193 = Instance.new('ScreenGui')
                        u193.Parent = game.CoreGui
                        u194 = Instance.new('Frame')
                        u194.Size = UDim2.new(0, 250, 0, 100)
                        u194.AnchorPoint = Vector2.new(0.5, 0.5)
                        u194.Position = UDim2.new(0.5, 0, 0.85, 0)
                        u194.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
                        u194.BorderSizePixel = 2
                        u194.BorderColor3 = Color3.fromRGB(255, 255, 255)
                        u194.Parent = u193
                        u195 = Instance.new('ImageLabel')
                        u195.Size = UDim2.new(0, 80, 0, 80)
                        u195.Position = UDim2.new(0, 10, 0, 10)
                        u195.BackgroundTransparency = 1
                        u195.Parent = u194
                        u196 = Instance.new('TextLabel')
                        u196.Size = UDim2.new(0, 140, 0, 30)
                        u196.Position = UDim2.new(0, 100, 0, 10)
                        u196.BackgroundTransparency = 1
                        u196.TextColor3 = Color3.fromRGB(255, 255, 255)
                        u196.TextScaled = true
                        u196.Font = Enum.Font.GothamBold
                        u196.Text = ''
                        u196.Parent = u194

                        local _Frame3 = Instance.new('Frame')

                        _Frame3.Size = UDim2.new(0, 140, 0, 15)
                        _Frame3.Position = UDim2.new(0, 100, 0, 50)
                        _Frame3.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
                        _Frame3.BorderSizePixel = 1
                        _Frame3.BorderColor3 = Color3.fromRGB(255, 255, 255)
                        _Frame3.Parent = u194
                        u197 = Instance.new('Frame')
                        u197.Size = UDim2.new(1, 0, 1, 0)
                        u197.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
                        u197.BorderSizePixel = 0
                        u197.Parent = _Frame3
                    end
                end
                local function u200()
                    if u193 then
                        u193:Destroy()

                        u193 = nil
                        u197 = nil
                        u196 = nil
                        u195 = nil
                        u194 = nil
                    end
                end

                _RunService5.RenderStepped:Connect(function()
                    local _enabled = getgenv().Zenith.Camlock.enabled
                    local _target4 = getgenv().Zenith.Targetaim.target

                    if getgenv().EnemyStats.Enabled and (_enabled and _target4) then
                        if not u193 then
                            u199()
                        end
                        if _target4 and _target4.UserId then
                            local v203, v204 = _Players4:GetUserThumbnailAsync(_target4.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size420x420)

                            if v204 then
                                u195.Image = v203
                            end

                            u196.Text = _target4.DisplayName or _target4.Name
                        end

                        local _Character3 = _target4.Character

                        if _Character3 then
                            _Character3 = _Character3:FindFirstChildOfClass('Humanoid')
                        end
                        if _Character3 and _Character3.MaxHealth > 0 then
                            local v206 = _Character3.Health / _Character3.MaxHealth

                            u197.Size = UDim2.new(math.clamp(v206, 0, 1), 0, 1, 0)
                            u197.BackgroundColor3 = Color3.fromRGB(255 - v206 * 255, v206 * 255, 0)
                        end
                    else
                        u200()
                    end
                end)

                getgenv().GroundShotDetection = {
                    Enabled = false,
                    GroundShotThreshold = 0.5,
                    DetectionRange = 20,
                }

                local _LocalPlayer6 = game:GetService('Players').LocalPlayer
                local u208 = _LocalPlayer6.Character or _LocalPlayer6.CharacterAdded:Wait()
                local v209 = u208
                local u210 = u208.WaitForChild(v209, 'Humanoid')

                local function u213(p211)
                    local _HumanoidRootPart6 = u208:FindFirstChild('HumanoidRootPart')

                    if _HumanoidRootPart6 then
                        return (p211 - (_HumanoidRootPart6.Position - Vector3.new(0, u210.HipHeight, 0))).Magnitude <= getgenv().GroundShotDetection.GroundShotThreshold
                    else
                        return false
                    end
                end
                local function v215(p214)
                    u208 = p214
                    u210 = u208:WaitForChild('Humanoid')
                end

                _LocalPlayer6.CharacterAdded:Connect(v215)
                workspace:GetPropertyChangedSignal('CurrentCamera'):Connect(function()
                    workspace.CurrentCamera.ChildAdded:Connect(function(p216)
                        if getgenv().GroundShotDetection.Enabled and (p216:IsA('BasePart') and p216.Name == 'Bullet') then
                            local _HumanoidRootPart7 = u208:FindFirstChild('HumanoidRootPart')

                            if _HumanoidRootPart7 and (p216.Position - _HumanoidRootPart7.Position).Magnitude <= getgenv().GroundShotDetection.DetectionRange then
                                u213(p216.Position)
                            end
                        end
                    end)
                end)

                getgenv().charactermod = {
                    enabled = true,
                    speed = 27,
                    jump = 50,
                    fov = 70,
                    _dev = {},
                }

                local function u220()
                    local _Character4 = game.Players.LocalPlayer.Character

                    if _Character4 and _Character4:FindFirstChildOfClass('Humanoid') then
                        local _Humanoid3 = _Character4:FindFirstChildOfClass('Humanoid')

                        getgenv().charactermod._dev.WalkSpeed = _Humanoid3.WalkSpeed
                        getgenv().charactermod._dev.JumpPower = _Humanoid3.JumpPower
                    end
                end

                game.Players.LocalPlayer.CharacterAdded:Connect(function()
                    task.wait(0.5)
                    u220()
                end)
                _RunService5.Heartbeat:Connect(function()
                    local _Character5 = game.Players.LocalPlayer.Character

                    if _Character5 and _Character5:FindFirstChildOfClass('Humanoid') then
                        local _Humanoid4 = _Character5:FindFirstChildOfClass('Humanoid')

                        if getgenv().charactermod.enabled then
                            _Humanoid4.WalkSpeed = getgenv().charactermod.speed
                            _Humanoid4.JumpPower = getgenv().charactermod.jump
                        elseif getgenv().charactermod._dev.WalkSpeed then
                            _Humanoid4.WalkSpeed = getgenv().charactermod._dev.WalkSpeed
                            _Humanoid4.JumpPower = getgenv().charactermod._dev.JumpPower
                        end
                    end
                end)

                local _MainSettings = v35.combat:AddLeftGroupbox('Main Settings')
                local _AirSettings = v35.combat:AddRightGroupbox('Air Settings')
                local _Antigroundshots = v35.combat:AddRightGroupbox('Anti ground shots')
                local _CFrame = v35.combat:AddRightGroupbox('CFrame')
                local _HitSounds = v35.visuals:AddLeftGroupbox('Hit Sounds')
                local _Visuals = v35.visuals:AddLeftGroupbox('Visuals')
                local _TeleportItem = v35.visuals:AddRightGroupbox('Teleport Item')
                local _HVHOrbit = v35.raging:AddLeftGroupbox('HVH Orbit')
                local _Antilocks = v35.visuals:AddRightGroupbox('Antilocks')
                local _CharacterSettings = v35.visuals:AddRightGroupbox('Character Settings')
                local _Credits = v35.credit:AddLeftGroupbox('Credits')
                local _Changelogs = v35.credit:AddRightGroupbox('Changelogs')
                local _Autos = v35.raging:AddRightGroupbox('Autos')

                getgenv().AutoReloadEnabled = false

                local function u240()
                    while getgenv().AutoReloadEnabled do
                        task.wait(0.1)

                        local _Character6 = game.Players.LocalPlayer.Character
                        local v237 = _Character6 and _Character6:FindFirstChildWhichIsA('Tool')

                        if v237 then
                            local _AMMO = v237:FindFirstChild('AMMO')
                            local _RemoteEvent = v237:FindFirstChildWhichIsA('RemoteEvent')

                            if _AMMO and (_RemoteEvent and _AMMO.Value == 0) then
                                _RemoteEvent:FireServer()
                                task.wait(1)
                            end
                        end
                    end
                end

                _Autos:AddToggle('autoReloadToggle', {
                    Text = 'Enable auto reload',
                    Default = false,
                    Callback = function(p241)
                        getgenv().AutoReloadEnabled = p241

                        if p241 then
                            task.spawn(u240)
                        end
                    end,
                })
                _Autos:AddButton('Auto Shoot', function()
                    local _ScreenGui5 = Instance.new('ScreenGui')

                    _ScreenGui5.Parent = game.CoreGui

                    local _TextButton3 = Instance.new('TextButton')

                    _TextButton3.Size = UDim2.new(0, 80, 0, 60)
                    _TextButton3.Position = UDim2.new(0.5, -100, 0.5, -25)
                    _TextButton3.Text = 'Auto Shoot'
                    _TextButton3.BackgroundColor3 = Color3.new(0, 0, 0)
                    _TextButton3.BackgroundTransparency = 0.3
                    _TextButton3.TextColor3 = Color3.new(1, 1, 1)
                    _TextButton3.Font = Enum.Font.Code
                    _TextButton3.TextWrapped = true
                    _TextButton3.TextScaled = true
                    _TextButton3.Parent = _ScreenGui5
                    _TextButton3.Draggable = true
                    _TextButton3.Active = true
                    _TextButton3.Selectable = true

                    local _UIStroke4 = Instance.new('UIStroke')

                    _UIStroke4.Color = Color3.fromRGB(250, 250, 250)
                    _UIStroke4.Thickness = 1
                    _UIStroke4.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
                    _UIStroke4.Parent = _TextButton3
                    Instance.new('UICorner').Parent = _TextButton3

                    local u245 = false

                    local function u248()
                        while u245 do
                            local _Character7 = game.Players.LocalPlayer.Character

                            if _Character7 then
                                local _Tool = _Character7:FindFirstChildOfClass('Tool')

                                if _Tool and _Tool:FindFirstChild('Handle') then
                                    _Tool:Activate()
                                end
                            end

                            task.wait()
                        end
                    end

                    _TextButton3.MouseButton1Click:Connect(function()
                        u245 = not u245
                        _TextButton3.Text = u245 and 'Auto On' or 'Auto Off'

                        if u245 then
                            task.spawn(u248)
                        end
                    end)
                end)

                getgenv().antilock = {
                    enabled = false,
                    mode = 'Sky',
                }

                local _Players5 = game:GetService('Players')
                local _RunService6 = game:GetService('RunService')

                _RunService6.Heartbeat:Connect(function()
                    local _Character8 = _Players5.LocalPlayer.Character

                    if _Character8 and _Character8:FindFirstChild('HumanoidRootPart') then
                        local _HumanoidRootPart8 = _Character8.HumanoidRootPart
                        local _Velocity = _HumanoidRootPart8.Velocity

                        if getgenv().antilock.enabled then
                            if getgenv().antilock.mode ~= 'Predbreaker' then
                                if getgenv().antilock.mode == 'Sky' then
                                    _HumanoidRootPart8.Velocity = Vector3.new(0, 100, 0)
                                end
                            else
                                _HumanoidRootPart8.Velocity = Vector3.new(0, 0, 0)
                            end
                        end

                        _RunService6.RenderStepped:Wait()

                        _HumanoidRootPart8.Velocity = _Velocity
                    end
                end)
                _Antilocks:AddToggle('Toggle antilock', {
                    Text = 'Enable Anti Lock',
                    Default = false,
                    Tooltip = 'Toggle Anti Lock system',
                    Callback = function(p254)
                        getgenv().antilock.enabled = p254
                    end,
                })
                _Antilocks:AddDropdown('Antilockmode', {
                    Values = {
                        'Sky',
                        'Predbreaker',
                    },
                    Default = getgenv().antilock.mode,
                    Multi = false,
                    Text = 'Anti Lock Mode',
                    Tooltip = 'Select Anti Lock mode',
                    Callback = function(p255)
                        getgenv().antilock.mode = p255
                    end,
                })
                _CharacterSettings:AddToggle('mod_toggle', {
                    Text = 'Enable Mods',
                    Default = getgenv().charactermod.enabled,
                    Callback = function(p256)
                        local _Character9 = game.Players.LocalPlayer.Character

                        if _Character9 then
                            _Character9 = _Character9:FindFirstChildOfClass('Humanoid')
                        end
                        if _Character9 then
                            if p256 then
                                getgenv().charactermod._dev.WalkSpeed = _Character9.WalkSpeed
                                getgenv().charactermod._dev.JumpPower = _Character9.JumpPower
                            else
                                _Character9.WalkSpeed = getgenv().charactermod._dev.WalkSpeed or _Character9.WalkSpeed
                                _Character9.JumpPower = getgenv().charactermod._dev.JumpPower or _Character9.JumpPower
                            end
                        end

                        getgenv().charactermod.enabled = p256
                    end,
                })
                _CharacterSettings:AddSlider('mod_speed', {
                    Text = 'Walk Speed',
                    Default = getgenv().charactermod.speed,
                    Min = 27,
                    Max = 200,
                    Rounding = 0,
                    Callback = function(p258)
                        getgenv().charactermod.speed = p258
                    end,
                })
                _CharacterSettings:AddSlider('mod_jump', {
                    Text = 'Jump Power',
                    Default = getgenv().charactermod.jump,
                    Min = 50,
                    Max = 200,
                    Rounding = 0,
                    Callback = function(p259)
                        getgenv().charactermod.jump = p259
                    end,
                })
                _CharacterSettings:AddSlider('mod_fov', {
                    Text = 'Field of View',
                    Default = workspace.CurrentCamera.FieldOfView,
                    Min = 70,
                    Max = 120,
                    Rounding = 0,
                    Callback = function(p260)
                        workspace.CurrentCamera.FieldOfView = p260
                    end,
                })
                _HVHOrbit:AddToggle('orbit', {
                    Text = 'Enable Orbit',
                    Default = getgenv().orbit.enabled,
                    Callback = function(p261)
                        getgenv().orbit.enabled = p261
                    end,
                })
                _HVHOrbit:AddInput('ortbitz', {
                    Text = 'Orbit Speed',
                    Default = getgenv().orbit.speed,
                    Callback = function(p262)
                        getgenv().orbit.speed = tonumber(p262) or 400
                    end,
                })
                _HVHOrbit:AddInput('orbitz', {
                    Text = 'Orbit Height',
                    Default = getgenv().orbit.height,
                    Callback = function(p263)
                        getgenv().orbit.height = tonumber(p263) or 5
                    end,
                })
                _HVHOrbit:AddInput('oree', {
                    Text = 'Orbit Distance',
                    Default = getgenv().orbit.distance,
                    Callback = function(p264)
                        getgenv().orbit.distance = tonumber(p264) or 10
                    end,
                })
                _MainSettings:AddToggle('enable', {
                    Text = 'Enable TargetAim',
                    Default = getgenv().Zenith.Targetaim.enabled,
                    Callback = function(p265)
                        getgenv().Zenith.Targetaim.enabled = p265

                        local v266 = p265 and (not getgenv().Zenith.Targetaim.target and u132())

                        if v266 then
                            getgenv().Zenith.Targetaim.target = v266
                        end
                    end,
                })
                _MainSettings:AddToggle('enable_cam', {
                    Text = 'Enable Camlock',
                    Default = getgenv().Zenith.Camlock.enabled,
                    Callback = function(p267)
                        getgenv().Zenith.Camlock.enabled = p267

                        local v268 = p267 and (not getgenv().Zenith.Camlock.target and u132())

                        if v268 then
                            getgenv().Zenith.Camlock.target = v268
                        end
                    end,
                })
                _MainSettings:AddToggle('visualize_enemy', {
                    Text = 'Visualize Enemy',
                    Default = getgenv().Zenith.Visualize.enabled,
                    Callback = function(p269)
                        getgenv().Zenith.Visualize.enabled = p269
                    end,
                })
                _MainSettings:AddToggle('stats_enemy', {
                    Text = 'Enemy Stats',
                    Default = getgenv().EnemyStats.Enabled,
                    Callback = function(p270)
                        getgenv().EnemyStats.Enabled = p270
                    end,
                })
                _MainSettings:AddToggle('enable_aav', {
                    Text = 'Enable Anti AimViewer',
                    Default = false,
                    Callback = function(p271)
                        getgenv().AntiAimViewer = p271
                    end,
                })
                _MainSettings:AddToggle('AutoPrediction', {
                    Text = 'Auto Prediction',
                    Default = false,
                    Callback = function(p272)
                        if p272 then
                            u119()
                        else
                            u120()
                        end
                    end,
                })
                _MainSettings:AddToggle('resolver', {
                    Text = 'Resolver V1',
                    Default = u130.Camlock.resolver,
                    Callback = function(p273)
                        u130.Camlock.resolver = p273
                    end,
                })
                _MainSettings:AddDropdown('method', {
                    Text = 'Hook Method',
                    Values = {
                        'Namecall',
                        'Index',
                    },
                    Default = getgenv().Zenith.Targetaim.Method,
                    Callback = function(p274)
                        getgenv().Zenith.Targetaim.Method = p274:lower()
                    end,
                })
                _MainSettings:AddDropdown('hitpart', {
                    Text = 'Hit Part',
                    Values = {
                        'HumanoidRootPart',
                        'UpperTorso',
                        'LowerTorso',
                        'Head',
                    },
                    Default = getgenv().Zenith.Targetaim.HitPart,
                    Callback = function(p275)
                        getgenv().Zenith.Targetaim.HitPart = p275
                        getgenv().Zenith.Camlock.HitPart = p275
                    end,
                })
                _MainSettings:AddInput('Prediction', {
                    Text = 'Prediction',
                    Default = getgenv().Zenith.Targetaim.Prediction,
                    Callback = function(p276)
                        local v277 = tonumber(p276) or 0.1

                        getgenv().Zenith.Targetaim.Prediction = v277
                        getgenv().Zenith.Camlock.Prediction = v277
                    end,
                })
                _MainSettings:AddInput('smoothness', {
                    Text = 'Smoothness',
                    Default = getgenv().Zenith.Settings.Smoothness,
                    Callback = function(p278)
                        getgenv().Zenith.Settings.Smoothness = tonumber(p278) or 0.1
                    end,
                })
                _Visuals:AddToggle('circle_enabled', {
                    Text = 'Enable FOV',
                    Default = getgenv().exlareCircle.enabled,
                    Callback = function(p279)
                        getgenv().exlareCircle.enabled = p279

                        updateexlareCircle()
                    end,
                })
                _Visuals:AddInput('circle_radius', {
                    Text = 'FOV Radius',
                    Default = tostring(getgenv().exlareCircle.radius),
                    Numeric = true,
                    Finished = true,
                    Callback = function(p280)
                        local v281 = tonumber(p280)

                        if v281 then
                            getgenv().exlareCircle.radius = v281

                            updateexlareCircle()
                        end
                    end,
                })
                _Visuals:AddToggle('crosshair_enabled', {
                    Text = 'Enable Crosshair',
                    Default = getgenv().crosshair.enabled,
                    Callback = function(p282)
                        getgenv().crosshair.enabled = p282
                    end,
                })
                _Visuals:AddDropdown('Crosshair_Type', {
                    Values = {
                        'Center',
                        'Mouse',
                    },
                    Default = 'Center',
                    Text = 'Crosshair Mode',
                    Callback = function(p283)
                        getgenv().crosshair.mode = p283:lower()
                    end,
                })
                _Visuals:AddInput('crosshair_radius', {
                    Text = 'Crosshair Radius',
                    Default = tostring(getgenv().crosshair.radius),
                    Numeric = true,
                    Finished = true,
                    Callback = function(p284)
                        local v285 = tonumber(p284)

                        if v285 then
                            getgenv().crosshair.radius = v285
                        end
                    end,
                })
                _Visuals:AddToggle('esp_box', {
                    Text = 'Target Box',
                    Default = getgenv().exlare.esp.box,
                    Callback = function(p286)
                        getgenv().exlare.esp.box = p286
                    end,
                })
                _Visuals:AddToggle('esp_tracer', {
                    Text = 'Target Tracer',
                    Default = getgenv().exlare.esp.tracer,
                    Callback = function(p287)
                        getgenv().exlare.esp.tracer = p287
                    end,
                })
                _HitSounds:AddToggle('detection', {
                    Text = 'Hit Detection',
                    Default = hit.detection,
                    Callback = function(p288)
                        hit.detection = p288
                    end,
                })
                _HitSounds:AddToggle('logs', {
                    Text = 'Hit Logs',
                    Default = hit.logs,
                    Callback = function(p289)
                        hit.logs = p289
                    end,
                })
                _HitSounds:AddToggle('sound_enabled', {
                    Text = 'Hit Sound',
                    Default = hit.sound_enabled,
                    Callback = function(p290)
                        hit.sound_enabled = p290
                    end,
                })
                _HitSounds:AddInput('notify_duration', {
                    Default = hit.notify_duration,
                    Text = 'Notify Duration',
                    Numeric = true,
                    Finished = true,
                    Callback = function(p291)
                        hit.notify_duration = tonumber(p291) or 1
                    end,
                })
                _HitSounds:AddDropdown('sounds', {
                    Values = v151,
                    Default = hit.sound_id,
                    Text = 'Hit Sound',
                    Callback = function(p292)
                        hit.sound_id = p292
                    end,
                })
                _HitSounds:AddInput('sound_volume', {
                    Default = hit.sound_volume,
                    Text = 'Sound Volume',
                    Numeric = true,
                    Finished = true,
                    Callback = function(p293)
                        hit.sound_volume = tonumber(p293) or 1
                    end,
                })
                _TeleportItem:AddButton('High-Medium Armor', function()
                    local _LocalPlayer7 = game:GetService('Players').LocalPlayer
                    local _HumanoidRootPart9 = (_LocalPlayer7.Character or _LocalPlayer7.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
                    local _HighMediumArmor = (function(p296)
                        local v297, v298, v299 = pairs(workspace:GetDescendants())

                        while true do
                            local v300

                            v299, v300 = v297(v298, v299)

                            if v299 == nil then
                                break
                            end
                            if v300:IsA('Model') and v300.Name:lower():find(p296:lower(), 1, true) then
                                return v300
                            end
                        end
                    end)('[High-Medium Armor]')
                    local v302 = _HighMediumArmor and (_HighMediumArmor:FindFirstChildWhichIsA('BasePart') or _HighMediumArmor.PrimaryPart)

                    if v302 then
                        _HumanoidRootPart9.CFrame = v302.CFrame + Vector3.new(0, 3, 0)
                    end
                end)
                _TeleportItem:AddButton('LMG', function()
                    local _LocalPlayer8 = game:GetService('Players').LocalPlayer
                    local _HumanoidRootPart10 = (_LocalPlayer8.Character or _LocalPlayer8.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
                    local _LMG = (function(p305)
                        local v306, v307, v308 = pairs(workspace:GetDescendants())

                        while true do
                            local v309

                            v308, v309 = v306(v307, v308)

                            if v308 == nil then
                                break
                            end
                            if v309:IsA('Model') and v309.Name:lower():find(p305:lower(), 1, true) then
                                return v309
                            end
                        end
                    end)('[LMG]')
                    local v311 = _LMG and (_LMG:FindFirstChildWhichIsA('BasePart') or _LMG.PrimaryPart)

                    if v311 then
                        _HumanoidRootPart10.CFrame = v311.CFrame + Vector3.new(0, 3, 0)
                    end
                end)
                _TeleportItem:AddButton('Double-Barrel', function()
                    local _LocalPlayer9 = game:GetService('Players').LocalPlayer
                    local _HumanoidRootPart11 = (_LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
                    local _DoubleBarrelSG = (function(p314)
                        local v315, v316, v317 = pairs(workspace:GetDescendants())

                        while true do
                            local v318

                            v317, v318 = v315(v316, v317)

                            if v317 == nil then
                                break
                            end
                            if v318:IsA('Model') and v318.Name:lower():find(p314:lower(), 1, true) then
                                return v318
                            end
                        end
                    end)('[Double-Barrel SG]')
                    local v320 = _DoubleBarrelSG and (_DoubleBarrelSG:FindFirstChildWhichIsA('BasePart') or _DoubleBarrelSG.PrimaryPart)

                    if v320 then
                        _HumanoidRootPart11.CFrame = v320.CFrame + Vector3.new(0, 3, 0)
                    end
                end)
                _TeleportItem:AddButton('Tactical Shotgun', function()
                    local _LocalPlayer10 = game:GetService('Players').LocalPlayer
                    local _HumanoidRootPart12 = (_LocalPlayer10.Character or _LocalPlayer10.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
                    local _TacticalShotgun = (function(p323)
                        local v324, v325, v326 = pairs(workspace:GetDescendants())

                        while true do
                            local v327

                            v326, v327 = v324(v325, v326)

                            if v326 == nil then
                                break
                            end
                            if v327:IsA('Model') and v327.Name:lower():find(p323:lower(), 1, true) then
                                return v327
                            end
                        end
                    end)('[TacticalShotgun]')
                    local v329 = _TacticalShotgun and (_TacticalShotgun:FindFirstChildWhichIsA('BasePart') or _TacticalShotgun.PrimaryPart)

                    if v329 then
                        _HumanoidRootPart12.CFrame = v329.CFrame + Vector3.new(0, 3, 0)
                    end
                end)
                _TeleportItem:AddButton('Revolver', function()
                    local _LocalPlayer11 = game:GetService('Players').LocalPlayer
                    local _HumanoidRootPart13 = (_LocalPlayer11.Character or _LocalPlayer11.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
                    local _Revolver = (function(p332)
                        local v333, v334, v335 = pairs(workspace:GetDescendants())

                        while true do
                            local v336

                            v335, v336 = v333(v334, v335)

                            if v335 == nil then
                                break
                            end
                            if v336:IsA('Model') and v336.Name:lower():find(p332:lower(), 1, true) then
                                return v336
                            end
                        end
                    end)('[Revolver]')
                    local v338 = _Revolver and (_Revolver:FindFirstChildWhichIsA('BasePart') or _Revolver.PrimaryPart)

                    if v338 then
                        _HumanoidRootPart13.CFrame = v338.CFrame + Vector3.new(0, 3, 0)
                    end
                end)
                _TeleportItem:AddButton('RPG', function()
                    local _LocalPlayer12 = game:GetService('Players').LocalPlayer
                    local _HumanoidRootPart14 = (_LocalPlayer12.Character or _LocalPlayer12.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
                    local _RPG = (function(p341)
                        local v342, v343, v344 = pairs(workspace:GetDescendants())

                        while true do
                            local v345

                            v344, v345 = v342(v343, v344)

                            if v344 == nil then
                                break
                            end
                            if v345:IsA('Model') and v345.Name:lower():find(p341:lower(), 1, true) then
                                return v345
                            end
                        end
                    end)('[RPG]')
                    local v347 = _RPG and (_RPG:FindFirstChildWhichIsA('BasePart') or _RPG.PrimaryPart)

                    if v347 then
                        _HumanoidRootPart14.CFrame = v347.CFrame + Vector3.new(0, 3, 0)
                    end
                end)
                _TeleportItem:AddButton('Pizza', function()
                    local _LocalPlayer13 = game:GetService('Players').LocalPlayer
                    local _HumanoidRootPart15 = (_LocalPlayer13.Character or _LocalPlayer13.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
                    local _Pizza = (function(p350)
                        local v351, v352, v353 = pairs(workspace:GetDescendants())

                        while true do
                            local v354

                            v353, v354 = v351(v352, v353)

                            if v353 == nil then
                                break
                            end
                            if v354:IsA('Model') and v354.Name:lower():find(p350:lower(), 1, true) then
                                return v354
                            end
                        end
                    end)('[Pizza]')
                    local v356 = _Pizza and (_Pizza:FindFirstChildWhichIsA('BasePart') or _Pizza.PrimaryPart)

                    if v356 then
                        _HumanoidRootPart15.CFrame = v356.CFrame + Vector3.new(0, 3, 0)
                    end
                end)
                _TeleportItem:AddButton('Mask', function()
                    local _LocalPlayer14 = game:GetService('Players').LocalPlayer
                    local _HumanoidRootPart16 = (_LocalPlayer14.Character or _LocalPlayer14.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')
                    local _SurgeonMask = (function(p359)
                        local v360, v361, v362 = pairs(workspace:GetDescendants())

                        while true do
                            local v363

                            v362, v363 = v360(v361, v362)

                            if v362 == nil then
                                break
                            end
                            if v363:IsA('Model') and v363.Name:lower():find(p359:lower(), 1, true) then
                                return v363
                            end
                        end
                    end)('[Surgeon Mask]')
                    local v365 = _SurgeonMask and (_SurgeonMask:FindFirstChildWhichIsA('BasePart') or _SurgeonMask.PrimaryPart)

                    if v365 then
                        _HumanoidRootPart16.CFrame = v365.CFrame + Vector3.new(0, 3, 0)
                    end
                end)

                local _DisplayName = game:GetService('Players').LocalPlayer.DisplayName

                local function u368()
                    local _hour = os.date('*t').hour

                    return _hour < 12 and 'Good Morning' or (_hour < 18 and 'Good Afternoon' or 'Good Evening')
                end

                (function(p369)
                    task.spawn(function()
                        while true do
                            p369:SetText(u368() .. ', ' .. _DisplayName .. '!')
                            task.wait(30)
                        end
                    end)
                end)((_MainSettings:AddLabel('...')))
                _AirSettings:AddToggle('enabled', {
                    Text = 'Auto Air',
                    Default = u130.AutoAir.enabled,
                    Callback = function(p370)
                        u130.AutoAir.enabled = p370
                    end,
                })
                _AirSettings:AddInput('Offset', {
                    Default = u130.AutoAir.jumpOffset,
                    Text = 'jump offset',
                    Callback = function(p371)
                        u130.AutoAir.jumpOffset = tonumber(p371) or 0.8
                    end,
                })
                _AirSettings:AddInput('dly', {
                    Default = u130.AutoAir.delay,
                    Text = 'Delay',
                    Callback = function(p372)
                        u130.AutoAir.delay = tonumber(p372) or 0.1
                    end,
                })
                _AirSettings:AddDropdown('airpary', {
                    Values = {
                        'RightFoot',
                        'LowerTorso',
                        'HumanoidRootPart',
                        'Head',
                        'UpperTorso',
                    },
                    Default = u130.AutoAir.AirPart,
                    Text = 'Auto Air Part',
                    Callback = function(p373)
                        u130.AutoAir.AirPart = p373
                    end,
                })
                _Antigroundshots:AddToggle('gsEnabled', {
                    Text = 'enable',
                    Default = getgenv().GroundShotDetection.Enabled,
                    Callback = function(p374)
                        getgenv().GroundShotDetection.Enabled = p374
                    end,
                })
                _Antigroundshots:AddInput('gsThreshold', {
                    Default = '0.5',
                    Numeric = true,
                    Finished = true,
                    Text = 'threshold',
                    Callback = function(p375)
                        getgenv().GroundShotDetection.GroundShotThreshold = tonumber(p375) or 5
                    end,
                })
                _Antigroundshots:AddInput('gsRange', {
                    Default = '20',
                    Numeric = true,
                    Finished = true,
                    Text = 'range',
                    Callback = function(p376)
                        getgenv().GroundShotDetection.DetectionRange = tonumber(p376) or 20
                    end,
                })
                _CFrame:AddToggle('enablecf', {
                    Text = 'Enable CFrame',
                    Default = getgenv().cframe.settings.enabled,
                    Callback = function(p377)
                        getgenv().cframe.settings.enabled = p377
                    end,
                })
                _CFrame:AddToggle('enableshow', {
                    Text = 'Enable Showbutton',
                    Default = getgenv().cframe.settings.showbutton,
                    Callback = function(p378)
                        getgenv().cframe.settings.showbutton = p378
                    end,
                })
                _CFrame:AddSlider('cframe_speed', {
                    Text = 'CFrame Speed',
                    Default = getgenv().cframe.settings.speed or 1,
                    Min = 1,
                    Max = 10,
                    Rounding = 1,
                    Compact = false,
                    Callback = function(p379)
                        getgenv().cframe.settings.speed = p379
                    end,
                })
                _RunService.RenderStepped:Connect(function()
                    local v380 = tick()

                    if v380 - u137 > crosshair.refreshrate then
                        u137 = v380

                        local v381 = crosshair.mode == 'center' and _CurrentCamera.ViewportSize / 2 or (crosshair.mode == 'mouse' and _UserInputService:GetMouseLocation() or crosshair.position)
                        local v382 = u129.text[1]
                        local v383 = u129.text[2]

                        v382.Visible = crosshair.enabled
                        v383.Visible = crosshair.enabled

                        if crosshair.enabled then
                            local v384 = v382.TextBounds.X + v383.TextBounds.X

                            v382.Position = v381 + Vector2.new(-v384 / 2, crosshair.radius + (crosshair.resize and crosshair.resize_max or crosshair.length) + 15)
                            v383.Position = v382.Position + Vector2.new(v382.TextBounds.X)
                            v383.Color = crosshair.color

                            for v385 = 1, 4 do
                                local v386 = u129.crosshair[v385]
                                local v387 = u129.crosshair[v385 + 4]
                                local v388 = (v385 - 1) * 90
                                local _length = crosshair.length

                                if crosshair.spin then
                                    v388 = v388 + u133:GetValue(-v380 * crosshair.spin_speed % crosshair.spin_max / 360, crosshair.spin_style, Enum.EasingDirection.InOut) * 360
                                end
                                if crosshair.resize then
                                    local v390 = tick() * crosshair.resize_speed % 180

                                    _length = crosshair.resize_min + math.sin(math.rad(v390)) * crosshair.resize_max
                                end

                                v387.Visible = true
                                v387.Color = crosshair.color
                                v387.From = v381 + u136(v388, crosshair.radius)
                                v387.To = v381 + u136(v388, crosshair.radius + _length)
                                v387.Thickness = crosshair.width
                                v386.Visible = true
                                v386.From = v381 + u136(v388, crosshair.radius - 1)
                                v386.To = v381 + u136(v388, crosshair.radius + _length + 1)
                                v386.Thickness = crosshair.width + 1.5
                            end
                        else
                            for v391 = 1, 4 do
                                u129.crosshair[v391].Visible = false
                                u129.crosshair[v391 + 4].Visible = false
                            end
                        end
                    end
                end)
                _Credits:AddLabel('+ Yipz: Code')
                _Credits:AddLabel('+ Forza: Code')
                _Credits:AddLabel('+ 7md: Head Manager')
                _Changelogs:AddLabel('+ image button')
                _Changelogs:AddLabel('+ Added EnemyStats')
                _Changelogs:AddLabel('+ Added Antigroundshots')
                _Changelogs:AddLabel('i hate typin')
                u131:Notify('Join Diddy club Rn!!!', 4)
                v86()
                v22:SetLibrary(u131)
                v21:SetLibrary(u131)
                v21:SetFolder('zn7')
                v22:SetFolder('Zenith7md')
                v21:ApplyToTab(v35.config)
                v22:BuildConfigSection(v35.config)
                u131:Notify('Zenith loaded successfully', 5)
                game.StarterGui:SetCore('SendNotification', {
                    Title = 'Zenith',
                    Text = 'Zenith.lol successfully loaded',
                    Duration = 3,
                })
            end
        else
            return
        end
    else
        return
    end
end

local u392 = {
    'BANREMOTE',
    'PERMAIDBAN',
    'KICKREMOTE',
    'BR_KICKPC',
    'BR_KICKMOBILE',
    'OneMoreTime',
    'CHECKER_1',
    'TeleportDetect',
    'CHECKER',
    'GUI_CHECK',
    'checkingSPEED',
    'CHECKER_1',
    'TeleportDetect',
    'OneMoreTime',
    'PERMA-BAN',
    'PERMABAN',
    'BreathingHAMON',
    'JJARC',
    'TakePoisonDamage',
    'FORCEFIELD',
    'Christmas_Sock',
    'VirusCough',
    'Symbiote',
    'Symbioted',
    'RequestAFKDisplay',
}
local u393 = nil
local u394 = nil

u394 = hookmetamethod(game, '__namecall', function(...)
    local v395 = {...}
    local v396 = v395[1]
    local v397 = getnamecallmethod()

    getcallingscript()

    if v397 ~= 'FireServer' or (v396 ~= u393 or not table.find(u392, v395[2])) then
        return u394(...)
    end
end)

local v398, v399, v400 = pairs(game.ReplicatedStorage:GetDescendants())
local v401 = {
    'MainEvent',
    'Bullets',
    'Remote',
    'MAINEVENT',
}

while true do
    local v402

    v400, v402 = v398(v399, v400)

    if v400 == nil then
        break
    end
    if table.find(v401, v402.Name) and v402:IsA('RemoteEvent') then
        u393 = v402

        break
    end
end

return u393
