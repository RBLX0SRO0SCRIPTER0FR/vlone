
local _Players = game:GetService('Players')
local _TweenService = game:GetService('TweenService')
local u3 = {
    guiDuration = 3,
    mainText = 'MORTAL.CC',
    loadingText = ' ...Loading',
    loadedText = "shawty it's Loaded",
    creditsText = 'Credits to Bad Mortal n XOXOXO on discord.',
    countdownTextEnabled = true,
    countdownTextDuration = 3,
    mainTextDuration = 1,
    loadingTextDuration = 1,
    loadedTextDuration = 1,
    creditsTextDuration = 1,
    font = Enum.Font.Arcade,
}
local _PlayerGui = _Players.LocalPlayer:WaitForChild('PlayerGui')
local _ScreenGui = Instance.new('ScreenGui', _PlayerGui)

_ScreenGui.Name = 'BlurGui'

local _BlurEffect = Instance.new('BlurEffect', game:GetService('Lighting'))

_BlurEffect.Name = 'BlurEffect'
_BlurEffect.Size = 0

local _ImageLabel = Instance.new('ImageLabel', _ScreenGui)

_ImageLabel.Name = 'LeftImageLabel'
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Image = 'rbxassetid://102270231818621'
_ImageLabel.Size = UDim2.new(0, 200, 0, 200)
_ImageLabel.Position = UDim2.new(0.05, 0, 0.5, -100)
_ImageLabel.ScaleType = Enum.ScaleType.Fit
Instance.new('UICorner', _ImageLabel).CornerRadius = UDim.new(0.1, 0)

local function v16(p8, p9, p10, p11, p12, p13, p14)
    local _TextLabel = Instance.new('TextLabel', _ScreenGui)

    _TextLabel.Name = p8
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Position = p10
    _TextLabel.Size = p11
    _TextLabel.Font = u3.font
    _TextLabel.Text = p9
    _TextLabel.TextColor3 = p14 or Color3.fromRGB(0, 0, 0)
    _TextLabel.TextScaled = true
    _TextLabel.TextStrokeTransparency = 0.8
    _TextLabel.TextSize = p12
    _TextLabel.Visible = p13

    return _TextLabel
end

local _TextLabel2 = v16('TextLabel', u3.mainText, UDim2.new(0.5, -200, 0.5, -50), UDim2.new(0, 400, 0, 100), 40, true, Color3.fromRGB(255, 255, 0))

v16('CreditsLabel', u3.creditsText, UDim2.new(0.5, -200, 0.5, 60), UDim2.new(0, 400, 0, 50), 8, true, Color3.fromRGB(0, 0, 0))

local _CountdownLabel = v16('CountdownLabel', '', UDim2.new(0.5, -200, 0.5, -100), UDim2.new(0, 400, 0, 50), 20, false, Color3.fromRGB(255, 0, 0))

_TweenService:Create(_BlurEffect, TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {Size = 20}):Play()

local function v20()
    if u3.countdownTextEnabled then
        _CountdownLabel.Visible = true

        for v19 = u3.countdownTextDuration, 0, -1 do
            _CountdownLabel.Text = 'Please wait ' .. v19 .. ' seconds'

            wait(1)
        end

        _CountdownLabel.Text = 'Please wait 0 seconds'

        wait(1)

        _CountdownLabel.Visible = false
    end
end
local function v25(p21, p22, p23, p24)
    p21.Text = p22
    p21.TextColor3 = p24 or p21.TextColor3

    wait(p23)
end

v25(_TextLabel2, u3.mainText, u3.mainTextDuration, Color3.fromRGB(255, 255, 0))
v25(_TextLabel2, u3.loadingText, u3.loadingTextDuration)
v20()
v25(_TextLabel2, u3.loadedText, u3.loadedTextDuration)
wait(u3.creditsTextDuration)

local v26 = _ScreenGui

_ScreenGui.Destroy(v26)
_BlurEffect:Destroy()
game.StarterGui:SetCore('SendNotification', {
    Title = 'Our Discord Server\u{2b50}\u{fe0f}',
    Text = 'invite/7xyZTnEq9K',
    Duration = 5,
})

local u27 = u3

repeat
    task.wait(0.25)
until game:IsLoaded()

getgenv().Image = 'rbxassetid://102270231818621'
getgenv().ToggleUI = 'V'

task.spawn(function()
    if not getgenv().LoadedMobileUI then
        getgenv().LoadedMobileUI = true

        local _ScreenGui2 = Instance.new('ScreenGui')
        local _ImageButton = Instance.new('ImageButton')
        local _UICorner = Instance.new('UICorner')

        _ScreenGui2.Name = 'OpenUI'
        _ScreenGui2.Parent = game:GetService('CoreGui')
        _ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _ImageButton.Parent = _ScreenGui2
        _ImageButton.BackgroundColor3 = Color3.fromRGB(105, 105, 105)
        _ImageButton.BackgroundTransparency = 0.8
        _ImageButton.Position = UDim2.new(0.9, 0, 0.1, 0)
        _ImageButton.Size = UDim2.new(0, 55, 0, 56)
        _ImageButton.Image = getgenv().Image
        _ImageButton.ScaleType = Enum.ScaleType.Fit
        _ImageButton.Draggable = true
        _ImageButton.Transparency = 0
        _UICorner.CornerRadius = UDim.new(0, 200)
        _UICorner.Parent = _ImageButton

        _ImageButton.MouseButton1Click:Connect(function()
            game:GetService('VirtualInputManager'):SendKeyEvent(true, getgenv().ToggleUI, false, game)
        end)
    end
end)
loadstring(game:HttpGet('https://raw.githubusercontent.com/Pixeluted/adoniscries/main/Source.lua', true))()

Id = game.PlaceId

if placeId == 9825515356 then
    local v31 = next
    local v32, v33 = getconnections(workspace.CurrentCamera.Changed)

    while true do
        local v34

        v33, v34 = v31(v32, v33)

        if v33 == nil then
            break
        end

        task.wait()
        v34:Disable()
    end

    local v35 = next
    local v36, v37 = getconnections(workspace.CurrentCamera:GetPropertyChangedSignal('CFrame'))

    while true do
        local v38

        v37, v38 = v35(v36, v37)

        if v37 == nil then
            break
        end

        task.wait()
        v38:Disable()
    end
end

getgenv().Trustlua = {
    CameraLock = {Enabled = true},
    ['Camlock Settings'] = {
        Smoothness = 0.927,
        ['Lock Method'] = 'Mouse',
        AimPart = 'UpperTorso',
        ['Prediction Method'] = {
            Prediction = 0.273,
            ['Prediction X'] = 0.1,
            ['Prediction Y'] = 0.1,
            AutoPrediction = false,
            AntiGround = false,
        },
    },
    Silent = {Enabled = true},
    ['Silent Settings'] = {
        Prediction = 0.1355,
        Hitchance = 100,
        AirHitchance = 100,
        AutoPrediction = true,
        AntiGroundShots = true,
        AimPart = 'HumanoidRootPart',
    },
    ['Auto Air Gun'] = {
        Enabled = false,
        ['Gun Whitelist'] = {
            ['Double-Barrel SG'] = true,
            TacticalShotgun = true,
            Revolver = false,
        },
    },
    ['360'] = {RotationSpeed = 1000000},
    AutoAir = {
        AirType = Freefall,
        AimPart = 'LowerTorso',
        ['Air Prediction'] = 0.1,
        ['Air Smoothness'] = 0.1,
    },
}

local _MORTALLUABETAV021 = loadstring(game:HttpGet('https://raw.githubusercontent.com/glokdraco/Loaders/d2c4e27a5e159b8226b21f6d0287bb21220b0ef8/OFFMUD2GRETTOLIB'))():CreateWindow('MORTAL.LUA [BETA] V0.21', Vector2.new(300, 300), Enum.KeyCode.V)
local _Main = _MORTALLUABETAV021:CreateTab('Main')
local _Assist = _MORTALLUABETAV021:CreateTab('Assist')
local _MsicPlayer = _MORTALLUABETAV021:CreateTab('Msic / Player')
local _MAIN = _Main:CreateSector('MAIN', 'left')

_MAIN:AddButton('FLOWZ.lua', function()
    local _Players2 = game:GetService('Players')
    local _RunService = game:GetService('RunService')
    local _LocalPlayer = _Players2.LocalPlayer
    local v47 = _LocalPlayer
    local v48 = _LocalPlayer.GetMouse(v47)
    local u49 = true

    getgenv().Prediction = 0.19
    getgenv().HorizontalPrediction = 0.16
    getgenv().VerticalPrediction = 0.06
    getgenv().XPrediction = 0.176073
    getgenv().YPrediction = 0.167092
    getgenv().Smoothness = 0.0421
    getgenv().Key = 'q'

    function FindNearestEnemy()
        local _huge = math.huge
        local v51 = Vector2.new(game:GetService('GuiService'):GetScreenResolution().X / 2, game:GetService('GuiService'):GetScreenResolution().Y / 2)
        local v52 = _Players2
        local v53, v54, v55 = ipairs(v52:GetPlayers())
        local v56 = nil

        while true do
            local v57

            v55, v57 = v53(v54, v55)

            if v55 == nil then
                break
            end
            if v57 ~= _LocalPlayer then
                local _Character = v57.Character

                if _Character and (_Character:FindFirstChild('HumanoidRootPart') and _Character.Humanoid.Health > 0) then
                    local v59, v60 = workspace.CurrentCamera:WorldToViewportPoint(_Character.HumanoidRootPart.Position)

                    if v60 then
                        local _Magnitude = (v51 - Vector2.new(v59.X, v59.Y)).Magnitude

                        if _Magnitude < _huge then
                            v56 = _Character.HumanoidRootPart
                            _huge = _Magnitude
                        end
                    end
                end
            end
        end

        return v56
    end

    local u62 = nil

    _RunService.Heartbeat:Connect(function()
        if u49 and u62 then
            local _CurrentCamera = workspace.CurrentCamera
            local v64 = u62.Position + u62.Velocity * getgenv().Prediction
            local v65 = Vector3.new(v64.X + getgenv().XPrediction, v64.Y + getgenv().YPrediction, v64.Z)
            local v66 = _CurrentCamera.CFrame.Position:Lerp(v65, getgenv().Smoothness)

            _CurrentCamera.CFrame = CFrame.new(v66, v65)
        end
    end)
    v48.KeyDown:Connect(function(p67)
        if p67 == getgenv().Key then
            Locked = not Locked

            if Locked then
                u62 = FindNearestEnemy()
                u49 = true

                if u62 and u62.Parent and u62.Parent:FindFirstChild('Humanoid') then
                    local v68 = game.Players:GetPlayerFromCharacter(u62.Parent)
                    local v69 = v68 and v68.DisplayName or 'Unknown'

                    game.StarterGui:SetCore('SendNotification', {
                        Title = 'flowwwz',
                        Text = 'Locking To ' .. v69,
                    })
                end
            else
                u62 = nil
                u49 = false

                game.StarterGui:SetCore('SendNotification', {
                    Title = 'Rxempi',
                    Text = 'Unlocked',
                })
            end
        end
    end)

    local _ScreenGui3 = Instance.new('ScreenGui')
    local _ImageButton2 = Instance.new('ImageButton')
    local _UICorner2 = Instance.new('UICorner')

    _ScreenGui3.Name = 'ExtortGUI'
    _ScreenGui3.Parent = game.CoreGui
    _ScreenGui3.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _ScreenGui3.ResetOnSpawn = false
    _ImageButton2.Name = 'LockButton'
    _ImageButton2.Parent = _ScreenGui3
    _ImageButton2.Active = true
    _ImageButton2.Draggable = true
    _ImageButton2.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    _ImageButton2.BackgroundTransparency = 0.35
    _ImageButton2.Size = UDim2.new(0, 90, 0, 90)
    _ImageButton2.Image = 'rbxassetid://134820707156642'
    _ImageButton2.Position = UDim2.new(0.5, -25, 0.5, -25)
    _UICorner2.CornerRadius = UDim.new(0.2, 0)
    _UICorner2.Parent = _ImageButton2

    _ImageButton2.MouseButton1Click:Connect(function()
        Locked = not Locked

        if Locked then
            u62 = FindNearestEnemy()

            if u62 and u62.Parent and u62.Parent:FindFirstChild('Humanoid') then
                local v73 = game.Players:GetPlayerFromCharacter(u62.Parent)
                local v74 = v73 and v73.DisplayName or 'Unknown'

                game.StarterGui:SetCore('SendNotification', {
                    Title = 'flowwwz',
                    Text = 'Locking To ' .. v74,
                })
            end

            u49 = true
            _ImageButton2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            _ImageButton2.Image = 'rbxassetid://78342062013795'
        else
            u62 = nil
            u49 = false
            _ImageButton2.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
            _ImageButton2.Image = 'rbxassetid://134820707156642'

            game.StarterGui:SetCore('SendNotification', {
                Title = 'flowwwz',
                Text = 'Unlocked',
            })
        end
    end)
end)
_MAIN:AddButton('Load Target', function()
    loadstring(game:HttpGet('https://pastefy.app/yAhGIV54/raw'))()
end)

local _Settingss = _Main:CreateSector('Settingss', 'left')

_Settingss:AddTextbox('Prediction', 0.19, function(p76)
    getgenv().Prediction = tonumber(p76)
end)
_Settingss:AddTextbox('Horizontal Prediction', 0.16, function(p77)
    getgenv().HorizontalPrediction = tonumber(p77)
end)
_Settingss:AddTextbox('Vertical Prediction', 0.06, function(p78)
    getgenv().VerticalPrediction = tonumber(p78)
end)
_Settingss:AddTextbox('Smoothness', 0.0421, function(p79)
    getgenv().Smoothness = tonumber(p79)
end)
_Settingss:AddTextbox('X Prediction', 0.176073, function(p80)
    getgenv().XPrediction = tonumber(p80)
end)
_Settingss:AddTextbox('Y Prediction', 0.167092, function(p81)
    getgenv().YPrediction = tonumber(p81)
end)
_Main:CreateSector('Mortal.lua', 'left'):AddButton('MORTALlua', function()
    loadstring(game:HttpGet('https://pastefy.app/26sLmcfm/raw'))()
end)

local _Settings = _Main:CreateSector('Settings', 'left')

_Settings:AddTextbox('Prediction', 0.273, function(_) end)
_Settings:AddTextbox('Smoothness', 0.4, function(_) end)
_Settings:AddToggle('Auto Air', false, function(_) end)
_Settings:AddToggle('Auto Pred', false, function(p83)
    getgenv().AutoPred = p83
end)
_Settings:AddTextbox('X Prediction', 0.1, function(p84)
    getgenv().PredictionX = p84
end)
_Settings:AddTextbox('Y Prediction', 0.1, function(p85)
    getgenv().PredictionY = p85
end)
_Settings:AddToggle('AntiGround', false, function(p86)
    getgenv().AntiGround = p86
end)
_Main:CreateSector('Assist ', 'right'):AddButton('AutoAir Button', function()
    local _Players3 = game:GetService('Players')
    local _RunService2 = game:GetService('RunService')
    local _LocalPlayer2 = _Players3.LocalPlayer

    game.Players.LocalPlayer:GetMouse()

    local u90 = false
    local u91 = true
    local _ = Part
    local _ = Enum.HumanoidStateType.Freefall

    function FindNearestEnemy()
        local _huge2 = math.huge
        local v93 = Vector2.new(game:GetService('GuiService'):GetScreenResolution().X / 2, game:GetService('GuiService'):GetScreenResolution().Y / 2)
        local v94, v95, v96 = ipairs(game:GetService('Players'):GetPlayers())
        local v97 = nil

        while true do
            local v98

            v96, v98 = v94(v95, v96)

            if v96 == nil then
                break
            end
            if v98 ~= _LocalPlayer2 then
                local _Character2 = v98.Character

                if _Character2 and (_Character2:FindFirstChild('HumanoidRootPart') and _Character2.Humanoid.Health > 0) then
                    local v100, v101 = game:GetService('Workspace').CurrentCamera:WorldToViewportPoint(_Character2.HumanoidRootPart.Position)

                    if v101 then
                        local _Magnitude2 = (v93 - Vector2.new(v100.X, v100.Y)).Magnitude

                        if _Magnitude2 < _huge2 then
                            v97 = _Character2.HumanoidRootPart
                            _huge2 = _Magnitude2
                        end
                    end
                end
            end
        end

        return v97
    end

    local u103 = nil

    _RunService2.Heartbeat:Connect(function()
        if CamlockState == true and u103 then
            local _CurrentCamera2 = workspace.CurrentCamera
            local v105 = CFrame.new(_CurrentCamera2.CFrame.p, u103.Position + u103.Velocity * Prediction)

            if SmoothEnabled then
                _CurrentCamera2.CFrame = _CurrentCamera2.CFrame:Lerp(v105, Smoothness)
            else
                _CurrentCamera2.CFrame = v105
            end
        end
    end)

    local _ScreenGui4 = Instance.new('ScreenGui')

    _ScreenGui4.Name = 'Dukeshadow'
    _ScreenGui4.Parent = game.CoreGui

    local _TextButton = Instance.new('TextButton')

    _TextButton.Text = 'Auto Air'
    _TextButton.TextSize = 25
    _TextButton.TextColor3 = Color3.new(1, 1, 1)
    _TextButton.BackgroundColor3 = Color3.new(0, 0, 0)
    _TextButton.BorderColor3 = Color3.new(0, 0, 0)
    _TextButton.BorderSizePixel = 4
    _TextButton.BackgroundTransparency = 1
    _TextButton.Font = Enum.Font.Code
    _TextButton.Size = UDim2.new(0.2, 0, 0.2, 0)
    _TextButton.Position = UDim2.new(0, 0.9, 0.4, 1)

    local u108 = true

    _TextButton.MouseButton1Click:Connect(function()
        u108 = not u108

        if u108 then
            _TextButton.Text = 'Auto Air'
            _TextButton.TextColor3 = Color3.new(1, 1, 1)

            if u91 then
                AirMaterial(Material.Auto.Air)

                u90 = nil
                enemyair = nil
            end

            u103 = nil
        else
            _TextButton.Text = 'Auto Air'
            _TextButton.TextColor3 = Color3.new(0, 255, 255)

            if u91 then
                Air.Parent = true
                enabledairshot = true
                u91 = Freefall
                Plr = AirToPlayer()

                AirMaterial(Material.Auto.Air)

                u90 = true
                enemyair = true
            end
        end
    end)

    _TextButton.Parent = _ScreenGui4
    _TextButton.Draggable = true

    local _UICorner3 = Instance.new('UICorner')

    _UICorner3.CornerRadius = UDim.new(0, 10)
    _UICorner3.Parent = _TextButton
end)

local _Settings2 = _Main:CreateSector('Settings', 'right')

_Settings2:AddTextbox('Air Prediction', 0.1, function(_) end)
_Settings2:AddTextbox('Air Smoothness', 0.1, function(_) end)

local _Assist3 = _Main:CreateSector('Assist 3', 'right')

_Assist3:AddButton('Rotation 360 Button', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/cat'))()

    local _Players4 = game:GetService('Players')
    local _UserInputService = game:GetService('UserInputService')
    local _RunService3 = game:GetService('RunService')
    local _CurrentCamera3 = workspace.CurrentCamera
    local _PlayerGui2 = _Players4.LocalPlayer:WaitForChild('PlayerGui')
    local _ScreenGui5 = Instance.new('ScreenGui')

    _ScreenGui5.Name = 'CameraRotationGui'
    _ScreenGui5.ResetOnSpawn = false
    _ScreenGui5.Enabled = true
    _ScreenGui5.Parent = _PlayerGui2

    local v118 = 150
    local v119 = v118 / 2
    local _Frame = Instance.new('Frame')

    _Frame.Name = 'OuterFrame'
    _Frame.Size = UDim2.new(0, v118, 0, 60)
    _Frame.Position = UDim2.new(0.5, -v119, 0, 0)
    _Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _Frame.BorderSizePixel = 2
    _Frame.BackgroundTransparency = 1
    _Frame.BorderColor3 = Color3.fromRGB(255, 255, 255)
    _Frame.Parent = _ScreenGui5

    local _Frame2 = Instance.new('Frame')

    _Frame2.Name = 'ControlFrame'
    _Frame2.Size = UDim2.new(0, 102, 0, 66)
    _Frame2.Position = UDim2.new(0.6, -300, 0, 1)
    _Frame2.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    _Frame2.BorderSizePixel = 0
    _Frame2.BackgroundTransparency = 1
    _Frame2.Parent = _Frame

    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Name = '360'
    _TextButton2.Size = UDim2.new(1, 0, 1, 0)
    _TextButton2.Position = UDim2.new(0, 0, 0, 0)
    _TextButton2.TextSize = 18
    _TextButton2.Text = '360'
    _TextButton2.Parent = _Frame2
    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)

    local u123 = false
    local u124 = 10000
    local _R = Enum.KeyCode.R
    local u126 = 0
    local u127 = 2 * math.pi
    local u128 = 0
    local u129 = nil

    local function v130()
        u123 = not u123

        if u123 then
            u129 = _CurrentCamera3.CFrame
        else
            _CurrentCamera3.CFrame = u129
            u128 = 0
        end

        _TextButton2.Text = u123 and '360' or '360'
    end

    _TextButton2.MouseButton1Click:Connect(v130)

    local function v133(p131, p132)
        if p131.KeyCode == _R and not p132 then
            u123 = not u123

            if u123 then
                u129 = _CurrentCamera3.CFrame
            else
                _CurrentCamera3.CFrame = u129
                u128 = 0
            end

            _TextButton2.Text = u123 and '360' or '360'
        end
    end

    _UserInputService.InputBegan:Connect(v133)

    local function v137()
        if u123 then
            local v134 = tick()
            local v135 = math.min(v134 - u126, 0.01)

            u126 = v134

            local v136 = CFrame.fromAxisAngle(Vector3.new(0, 1, 0), math.rad(u124 * v135))

            _CurrentCamera3.CFrame = _CurrentCamera3.CFrame * v136
            u128 = u128 + math.rad(u124 * v135)

            if u127 <= u128 then
                u123 = false
                _CurrentCamera3.CFrame = u129
                u128 = 0
                _TextButton2.Text = '360'
            end
        end
    end

    _RunService3.RenderStepped:Connect(v137);
    (function(p138)
        local u139 = nil
        local u140 = nil
        local u141 = nil
        local u142 = nil

        local function u145(p143)
            local v144 = p143.Position - u142

            p138.Position = UDim2.new(u139.X.Scale, u139.X.Offset + v144.X, u139.Y.Scale, u139.Y.Offset + v144.Y)
        end

        p138.InputBegan:Connect(function(p146)
            if p146.UserInputType == Enum.UserInputType.MouseButton1 or p146.UserInputType == Enum.UserInputType.Touch then
                u140 = true
                u142 = p146.Position
                u139 = p138.Position

                p146.Changed:Connect(function()
                    if p146.UserInputState == Enum.UserInputState.End then
                        u140 = false
                    end
                end)
            end
        end)
        _UserInputService.InputChanged:Connect(function(p147)
            if u140 and (p147.UserInputType == Enum.UserInputType.MouseMovement or p147.UserInputType == Enum.UserInputType.Touch) then
                u141 = p147

                u145(u141)
            end
        end)
    end)(_Frame)
end)
_Assist3:AddButton('Trash talk Button', function()
    local _Sound = Instance.new('Sound')

    _Sound.SoundId = 'rbxassetid://5828817939'
    _Sound.Parent = game:GetService('SoundService')

    _Sound:Play()

    local u149 = {
        'LOL',
        'npc',
        'cry',
        'wsp? ',
        'cry more',
        'newgen',
        'such a good dog',
        'ur aim is buns',
        'local',
        'buns LO',
        'u sold',
        'u blow',
        'you clown',
        'ur horrid',
        'heh',
        'be quite son',
        'taste it',
        'new pet',
        'you suck ngl',
        'such a good girl',
        'play adopt me way better for you',
        'doggy',
        'ur not comp bb',
        'LOLOL sadly',
        'I ill start humble',
        'game over',
        'og bb',
        'crazy',
        'grow up',
        'log',
        'Id win',
        'cold',
        'adopted',
        'embarrassed',
        'cleaning',
        'I own ts bbg',
        'clapped',
        'ur bad',
        'ur not comp son',
        'skull',
        'I own ts bb',
        'I adopted this 9 yo',
        'salty',
        'nice one',
        'stay mad\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
        'seed',
        'sit',
        'fix ur aim bb',
        'sadly',
        'ez',
        'horrid',
        'how it feels son',
        'stop bein horrid',
        'tapped',
        'brokie',
        'fly high',
        'ur aim is horrid',
        'horrid ah aim',
        'get better',
        'nn',
        'trash',
        'LOLOL',
        'dmg me pls',
        'nice aim',
        'keep cryin',
        'nice one',
        'run 1 sec',
        'pooron',
        'poor ah',
        'son',
        'sonned',
        'ur poor ash',
        'dog',
        'calculated',
        'stop bein mad kiddo',
        'tryhard',
        'slammed',
        'slammin',
        'outplayed',
        'sweat',
        'tried',
        'get rekt',
        'ez clap',
        'try harder',
        'nice try',
    }
    local _ = game.Players.LocalPlayer
    local _SayMessageRequest = game.ReplicatedStorage.DefaultChatSystemChatEvents.SayMessageRequest
    local _ScreenGui6 = Instance.new('ScreenGui')

    Instance.new('Frame')
    Instance.new('UICorner')

    local _TextButton3 = Instance.new('TextButton')

    Instance.new('UICorner')

    _ScreenGui6.Name = 'pluh'
    _ScreenGui6.Parent = game.CoreGui
    _ScreenGui6.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    local _UICorner4 = Instance.new('UICorner')

    _UICorner4.CornerRadius = UDim.new(0, 10)
    _UICorner4.Parent = _TextButton3
    _TextButton3.Parent = _ScreenGui6
    _TextButton3.Name = 'negar'
    _TextButton3.BorderSizePixel = 0
    _TextButton3.Active = true
    _TextButton3.Draggable = true
    _TextButton3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton3.BackgroundTransparency = 0
    _TextButton3.BorderColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton3.Position = UDim2.new(0.133798108, 0, 0.20107238, 0)
    _TextButton3.Size = UDim2.new(0, 90, 0, 30)
    _TextButton3.Font = Enum.Font.SourceSansSemibold
    _TextButton3.Text = 'Talk'
    _TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton3.TextScaled = true
    _TextButton3.TextSize = 14
    _TextButton3.TextWrapped = true

    _TextButton3.MouseButton1Click:Connect(function()
        _SayMessageRequest:FireServer(u149[math.random(#u149)], 'All')
    end)
end)

getgenv().CFrameAmount = 2
getgenv().CFrameEnabled = false

local _ScreenGui7 = Instance.new('ScreenGui')

_ScreenGui7.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_ScreenGui7.ResetOnSpawn = false

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Text = 'CFrame: ' .. getgenv().CFrameAmount
_TextLabel3.Parent = _ScreenGui7
_TextLabel3.BackgroundTransparency = 0.5
_TextLabel3.BorderSizePixel = 0
_TextLabel3.Position = UDim2.new(1, -130, 0, 45)
_TextLabel3.Size = UDim2.new(0, 120, 0, 24)
_TextLabel3.BackgroundColor3 = Color3.fromRGB(128, 0, 128)
_TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel3.TextSize = 14
_TextLabel3.Font = Enum.Font.SourceSansBold
Instance.new('UICorner').Parent = _TextLabel3

local _TextBox = Instance.new('TextBox')

_TextBox.PlaceholderText = 'Enter CFrame'
_TextBox.Text = ''
_TextBox.Parent = _ScreenGui7
_TextBox.BackgroundTransparency = 0.5
_TextBox.BorderSizePixel = 0
_TextBox.Position = UDim2.new(1, -130, 0, 75)
_TextBox.Size = UDim2.new(0, 120, 0, 24)
_TextBox.BackgroundColor3 = Color3.fromRGB(128, 0, 128)
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.TextSize = 12
_TextBox.Font = Enum.Font.SourceSans
Instance.new('UICorner').Parent = _TextBox

local _TextButton4 = Instance.new('TextButton')

_TextButton4.Text = 'CFrame Off'
_TextButton4.Parent = _ScreenGui7
_TextButton4.BackgroundTransparency = 0.5
_TextButton4.BorderSizePixel = 0
_TextButton4.Position = UDim2.new(1, -130, 0, 105)
_TextButton4.Size = UDim2.new(0, 120, 0, 24)
_TextButton4.BackgroundColor3 = Color3.fromRGB(128, 0, 128)
_TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton4.TextSize = 14
_TextButton4.Font = Enum.Font.SourceSansBold
Instance.new('UICorner').Parent = _TextButton4

local function v158()
    getgenv().CFrameEnabled = not getgenv().CFrameEnabled
    _TextButton4.Text = getgenv().CFrameEnabled and 'CFrame On' or 'CFrame Off'

    updateVisibility()
end

_TextButton4.MouseButton1Click:Connect(v158)
_TextBox.FocusLost:Connect(function()
    local v159 = tonumber(_TextBox.Text)

    if v159 then
        getgenv().CFrameAmount = v159
        _TextLabel3.Text = 'CFrame: ' .. getgenv().CFrameAmount
    else
        _TextBox.Text = ''
    end
end)
game:GetService('RunService').Stepped:Connect(function()
    local _LocalPlayer3 = game.Players.LocalPlayer

    if getgenv().CFrameEnabled and _LocalPlayer3.Character and _LocalPlayer3.Character:FindFirstChild('HumanoidRootPart') then
        _LocalPlayer3.Character.HumanoidRootPart.CFrame = _LocalPlayer3.Character.HumanoidRootPart.CFrame + _LocalPlayer3.Character.Humanoid.MoveDirection * getgenv().CFrameAmount
    end
end)

local function u161()
    _ScreenGui7.Enabled = getgenv().CFrameEnabled
end

u161()
_Assist3:AddToggle('Cframe', false, function(p162)
    getgenv().CFrameEnabled = p162
    _TextButton4.Text = getgenv().CFrameEnabled and 'CFrame On' or 'CFrame Off'

    u161()
end)
_Main:CreateSector('Settings', 'right'):AddTextbox('Rotate Speed', 10000, function(_) end)

if getgenv().AutoPred == true then
    pingvalue = game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValueString()
    split = string.split(pingvalue, '(')
    ping = tonumber(split[1])

    if ping >= 225 then
        if ping >= 215 then
            if ping >= 205 then
                if ping >= 190 then
                    if ping >= 180 then
                        if ping >= 170 then
                            if ping >= 160 then
                                if ping >= 150 then
                                    if ping >= 140 then
                                        if ping >= 130 then
                                            if ping >= 120 then
                                                if ping >= 110 then
                                                    if ping >= 105 then
                                                        if ping >= 90 then
                                                            if ping >= 80 then
                                                                if ping >= 70 then
                                                                    if ping >= 60 then
                                                                        if ping >= 50 then
                                                                            if ping >= 40 then
                                                                                if ping >= 30 then
                                                                                    if ping < 20 then
                                                                                        getgenv().Prediction = 0.11
                                                                                    end
                                                                                else
                                                                                    getgenv().Prediction = 0.12
                                                                                end
                                                                            else
                                                                                getgenv().Prediction = 0.126
                                                                            end
                                                                        else
                                                                            getgenv().Prediction = 0.12846
                                                                        end
                                                                    else
                                                                        getgenv().Prediction = 0.1343
                                                                    end
                                                                else
                                                                    getgenv().Prediction = 0.136354
                                                                end
                                                            else
                                                                getgenv().Prediction = 0.14211
                                                            end
                                                        else
                                                            getgenv().Prediction = 0.146373
                                                        end
                                                    else
                                                        getgenv().Prediction = 0.149533
                                                    end
                                                else
                                                    getgenv().Prediction = 0.155
                                                end
                                            else
                                                getgenv().Prediction = 0.155
                                            end
                                        else
                                            getgenv().Prediction = 0.165
                                        end
                                    else
                                        getgenv().Prediction = 0.165
                                    end
                                else
                                    getgenv().Prediction = 0.165
                                end
                            else
                                getgenv().Prediction = 0.17
                            end
                        else
                            getgenv().Prediction = 0.174
                        end
                    else
                        getgenv().Prediction = 0.177
                    end
                else
                    getgenv().Prediction = 0.18474
                end
            else
                getgenv().Prediction = 0.209
            end
        else
            getgenv().Prediction = 0.24
        end
    else
        getgenv().Prediction = 1.4
    end
end
if getgenv().AntiGround == true then
    local _Velocity = player.Character.HumanoidRootPart.Velocity

    player.Character.HumanoidRootPart.Velocity = Vector3.new(_Velocity.X, _Velocity.Y / 0.5, _Velocity.Z)
end
if Trustlua.AutoAir.AirType == true then
    if Plr.Character.Humanoid.Jump ~= true or Plr.Character.Humanoid.FloorMaterial ~= Enum.Material.Air then
        Plr.Character:WaitForChild('Humanoid').StateChanged:Connect(function(_, p164)
            if p164 ~= Enum.HumanoidStateType.Freefall then
                Trustlua.AutoAir.AimPart = 'LowerTorso'
            else
                u27.main.Part = 'RightFoot'
            end
        end)
    else
        Trustlua.AutoAir.AimPart = 'RightFoot'
    end
end

local _Basic = _Main:CreateSector('Basic', 'right')

_Basic:AddButton('Camlock Mid Pings', function()
    local _Sound2 = Instance.new('Sound')

    _Sound2.SoundId = 'rbxassetid://5828817939'
    _Sound2.Parent = game:GetService('SoundService')

    _Sound2:Play()

    local _Players5 = game:GetService('Players')
    local _RunService4 = game:GetService('RunService')
    local _LocalPlayer4 = _Players5.LocalPlayer

    game.Players.LocalPlayer:GetMouse()

    local u170 = false
    local u171 = 0.2492
    local v172 = game:GetService('Players').LocalPlayer:GetMouse()
    local u173 = true

    getgenv().Key = 'c'

    function FindNearestEnemy()
        local _huge3 = math.huge
        local v175 = Vector2.new(game:GetService('GuiService'):GetScreenResolution().X / 2, game:GetService('GuiService'):GetScreenResolution().Y / 2)
        local v176, v177, v178 = ipairs(game:GetService('Players'):GetPlayers())
        local v179 = nil

        while true do
            local v180

            v178, v180 = v176(v177, v178)

            if v178 == nil then
                break
            end
            if v180 ~= _LocalPlayer4 then
                local _Character3 = v180.Character

                if _Character3 and (_Character3:FindFirstChild('HumanoidRootPart') and _Character3.Humanoid.Health > 0) then
                    local v182, v183 = game:GetService('Workspace').CurrentCamera:WorldToViewportPoint(_Character3.HumanoidRootPart.Position)

                    if v183 then
                        local _Magnitude3 = (v175 - Vector2.new(v182.X, v182.Y)).Magnitude

                        if _Magnitude3 < _huge3 then
                            v179 = _Character3.HumanoidRootPart
                            _huge3 = _Magnitude3
                        end
                    end
                end
            end
        end

        return v179
    end

    local u185 = nil

    _RunService4.Heartbeat:Connect(function()
        if u170 == true and u185 then
            local _CurrentCamera4 = workspace.CurrentCamera

            _CurrentCamera4.CFrame = CFrame.new(_CurrentCamera4.CFrame.p, u185.Position + u185.Velocity * u171)
        end
    end)
    v172.KeyDown:Connect(function(p187)
        if p187 == getgenv().Key then
            u173 = not u173

            if u173 then
                u185 = FindNearestEnemy()
                u170 = true
            elseif u185 ~= nil then
                u185 = nil
                u170 = false
            end
        end
    end)

    local _ScreenGui8 = Instance.new('ScreenGui')
    local _Frame3 = Instance.new('Frame')
    local _UICorner5 = Instance.new('UICorner')
    local _ImageLabel2 = Instance.new('ImageLabel')
    local _TextButton5 = Instance.new('TextButton')

    Instance.new('UICorner')

    _ScreenGui8.Name = 'Awaken'
    _ScreenGui8.Parent = game.CoreGui
    _ScreenGui8.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _Frame3.Parent = _ScreenGui8
    _Frame3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame3.BorderSizePixel = 0
    _Frame3.Position = UDim2.new(0.133798108, 0, 0.20107238, 0)
    _Frame3.Size = UDim2.new(0, 202, 0, 70)
    _Frame3.Active = true
    _Frame3.Draggable = true

    local function v193()
        _Frame3.Position = UDim2.new(0.5, -_Frame3.AbsoluteSize.X / 2, 0, -_Frame3.AbsoluteSize.Y / 2)
    end

    v193()

    local v194 = _Frame3

    _Frame3.GetPropertyChangedSignal(v194, 'AbsoluteSize'):Connect(v193)

    _UICorner5.Parent = _Frame3
    _ImageLabel2.Name = 'Logo'
    _ImageLabel2.Parent = _Frame3
    _ImageLabel2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _ImageLabel2.BackgroundTransparency = 3
    _ImageLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _ImageLabel2.BorderSizePixel = 0
    _ImageLabel2.Position = UDim2.new(0.326732665, 0, 0, 0)
    _ImageLabel2.Size = UDim2.new(0, 70, 0, 70)
    _ImageLabel2.Image = 'rbxassetid://12822388411'
    _ImageLabel2.ImageTransparency = 0.3
    _TextButton5.Parent = _Frame3
    _TextButton5.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton5.BorderColor3 = Color3.fromRGB(138, 43, 226)
    _TextButton5.BorderSizePixel = 0
    _TextButton5.Position = UDim2.new(0.0792079195, 0, 0.18571429, 0)
    _TextButton5.Size = UDim2.new(0, 170, 0, 44)
    _TextButton5.Font = Enum.Font.GothamBold
    _TextButton5.Text = 'Maxing'
    _TextButton5.TextColor3 = Color3.fromRGB(138, 44, 226)
    _TextButton5.TextStrokeTransparency = 0.1
    _TextButton5.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton5.TextScaled = true
    _TextButton5.TextSize = 18
    _TextButton5.TextWrapped = true
    _TextButton5.AutoButtonColor = false

    local u195 = true

    _TextButton5.MouseButton1Click:Connect(function()
        u195 = not u195

        if u195 then
            _TextButton5.Text = 'Maxin OFF'
            u170 = false
            u185 = nil
        else
            _TextButton5.Text = 'Maxin ON'
            u170 = true
            u185 = FindNearestEnemy()
        end
    end)
end)
_Basic:AddButton('Camlock High Pings', function()
    local _Sound3 = Instance.new('Sound')

    _Sound3.SoundId = 'rbxassetid://5828817939'
    _Sound3.Parent = game:GetService('SoundService')

    _Sound3:Play()

    local _Players6 = game:GetService('Players')
    local _RunService5 = game:GetService('RunService')
    local _LocalPlayer5 = _Players6.LocalPlayer
    local v200 = game.Players.LocalPlayer:GetMouse()
    local u201 = false
    local u202 = 0.2884379
    local u203 = true

    getgenv().Key = 'c'

    function FindNearestEnemy()
        local _huge4 = math.huge
        local v205 = Vector2.new(game:GetService('GuiService'):GetScreenResolution().X / 2, game:GetService('GuiService'):GetScreenResolution().Y / 2)
        local v206, v207, v208 = ipairs(game:GetService('Players'):GetPlayers())
        local v209 = nil

        while true do
            local v210

            v208, v210 = v206(v207, v208)

            if v208 == nil then
                break
            end
            if v210 ~= _LocalPlayer5 then
                local _Character4 = v210.Character

                if _Character4 and (_Character4:FindFirstChild('HumanoidRootPart') and _Character4.Humanoid.Health > 0) then
                    local v212, v213 = game:GetService('Workspace').CurrentCamera:WorldToViewportPoint(_Character4.HumanoidRootPart.Position)

                    if v213 then
                        local _Magnitude4 = (v205 - Vector2.new(v212.X, v212.Y)).Magnitude

                        if _Magnitude4 < _huge4 then
                            v209 = _Character4.HumanoidRootPart
                            _huge4 = _Magnitude4
                        end
                    end
                end
            end
        end

        return v209
    end

    local u215 = nil

    _RunService5.Heartbeat:Connect(function()
        if u201 == true and u215 then
            local _CurrentCamera5 = workspace.CurrentCamera

            _CurrentCamera5.CFrame = CFrame.new(_CurrentCamera5.CFrame.p, u215.Position + u215.Velocity * u202)
        end
    end)
    v200.KeyDown:Connect(function(p217)
        if p217 == getgenv().Key then
            u203 = not u203

            if u203 then
                u215 = FindNearestEnemy()
                u201 = true
            elseif u215 ~= nil then
                u215 = nil
                u201 = false
            end
        end
    end)

    local _ScreenGui9 = Instance.new('ScreenGui')
    local _Frame4 = Instance.new('Frame')
    local _UICorner6 = Instance.new('UICorner')
    local _ImageLabel3 = Instance.new('ImageLabel')
    local _TextButton6 = Instance.new('TextButton')

    Instance.new('UICorner')

    _ScreenGui9.Name = 'Hellbound'
    _ScreenGui9.Parent = game.CoreGui
    _ScreenGui9.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _Frame4.Parent = _ScreenGui9
    _Frame4.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _Frame4.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _Frame4.BorderSizePixel = 0
    _Frame4.Position = UDim2.new(0.133798108, 0, 0.20107238, 0)
    _Frame4.Size = UDim2.new(0, 202, 0, 70)
    _Frame4.Active = true
    _Frame4.Draggable = true
    _UICorner6.Parent = _Frame4
    _ImageLabel3.Name = 'Logo'
    _ImageLabel3.Parent = _Frame4
    _ImageLabel3.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
    _ImageLabel3.BackgroundTransparency = 1
    _ImageLabel3.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _ImageLabel3.Position = UDim2.new(0.326732665, 0, 0, 0)
    _ImageLabel3.Size = UDim2.new(0, 70, 0, 70)
    _ImageLabel3.Image = 'rbxassetid://830610397'
    _ImageLabel3.ImageTransparency = 0.3
    _TextButton6.Parent = _Frame4
    _TextButton6.BackgroundColor3 = Color3.fromRGB(75, 80, 255)
    _TextButton6.BackgroundTransparency = 1
    _TextButton6.BorderColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton6.Position = UDim2.new(0.0792079195, 0, 0.18571429, 0)
    _TextButton6.Size = UDim2.new(0, 170, 0, 44)
    _TextButton6.Font = Enum.Font.Arcade
    _TextButton6.Text = 'Toggle Mortal'
    _TextButton6.TextColor3 = Color3.fromRGB(180, 180, 255)
    _TextButton6.TextScaled = true
    _TextButton6.TextSize = 18
    _TextButton6.TextWrapped = true

    local u223 = true

    _TextButton6.MouseButton1Click:Connect(function()
        u223 = not u223

        if u223 then
            _TextButton6.Text = 'Mortal OFF'
            u201 = false
            u215 = nil
        else
            _TextButton6.Text = 'Mortal ON'
            u201 = true
            u215 = FindNearestEnemy()
        end
    end)
end)
_Basic:AddButton(' NEW Camlock', function()
    loadstring(game:HttpGet('https://pastefy.app/n6MNW56w/raw'))()
end)

local _Assist2 = _Assist:CreateSector('Assist', 'left')

_Assist2:AddButton('Camlock V1', function()
    loadstring(game:HttpGet('https://pastefy.app/B6GGT2Ah/raw'))()
end)
_Assist2:AddButton('Load Silent Lock', function()
    loadstring(game:HttpGet('https://pastefy.app/VrQVuzQE/raw'))()
end)

local _Settings3 = _Assist:CreateSector('Settings', 'left')

getgenv().Sky = false
getgenv().SkyAmount = 1600

function toggleSky(p226)
    getgenv().Sky = p226

    if p226 then
        game.StarterGui:SetCore('SendNotification', {
            Title = 'AntiLock',
            Text = 'AntiLock On',
            Duration = 4,
        })
    end
end

game:GetService('RunService').Heartbeat:Connect(function()
    if getgenv().Sky then
        local _Character5 = game.Players.LocalPlayer.Character

        if _Character5 and _Character5:FindFirstChild('HumanoidRootPart') then
            local _Velocity2 = _Character5.HumanoidRootPart.Velocity

            _Character5.HumanoidRootPart.Velocity = Vector3.new(0, getgenv().SkyAmount, 0)

            game:GetService('RunService').RenderStepped:Wait()

            _Character5.HumanoidRootPart.Velocity = _Velocity2
        end
    end
end)
_Settings3:AddToggle('AntiLock', false, function(p229)
    toggleSky(p229)

    if p229 then
        _TextButton4.Text = 'AntiLock ON'
    else
        _TextButton4.Text = 'AntiLock OFF'
    end
end)

local u230 = false
local u231 = nil
local u232 = false

local function u242()
    local v233 = _Players
    local v234, v235, v236 = pairs(v233:GetPlayers())

    while true do
        local v237

        v236, v237 = v234(v235, v236)

        if v236 == nil then
            break
        end
        if v237 ~= localPlayer and v237.Character then
            local v238, v239, v240 = pairs(v237.Character:GetDescendants())

            while true do
                local v241

                v240, v241 = v238(v239, v240)

                if v240 == nil then
                    break
                end
                if v241:IsA('BasePart') then
                    v241.Velocity = v237.Character.Humanoid.MoveDirection * 16
                    v241.AssemblyLinearVelocity = v237.Character.Humanoid.MoveDirection * 16
                end
            end
        end
    end
end
local function u244(p243)
    game.StarterGui:SetCore('SendNotification', {
        Title = 'Resolver',
        Text = p243,
        Duration = 4,
    })
end

_Settings3:AddToggle('Resolver', false, function(p245)
    if u232 then
        if p245 ~= u230 then
            u230 = p245

            if u230 then
                u231 = RunService.Heartbeat:Connect(u242)

                u244('Notify On')
            else
                if u231 then
                    u231:Disconnect()

                    u231 = nil
                end

                u244('Notify Off')
            end
        end
    else
        u232 = true
    end
end)

local _AimSettings = _Assist:CreateSector('Aim Settings', 'left')

_AimSettings:AddButton('Resolver Button', function()
    local _Sound4 = Instance.new('Sound')

    _Sound4.SoundId = 'rbxassetid://5828817939'
    _Sound4.Parent = game:GetService('SoundService')

    _Sound4:Play()

    local _Players7 = game:GetService('Players')
    local _RunService6 = game:GetService('RunService')
    local _LocalPlayer6 = _Players7.LocalPlayer
    local _ScreenGui10 = Instance.new('ScreenGui')
    local _TextButton7 = Instance.new('TextButton')
    local _Frame5 = Instance.new('Frame')
    local _Frame6 = Instance.new('Frame')
    local _TextLabel4 = Instance.new('TextLabel')
    local _TextLabel5 = Instance.new('TextLabel')

    _ScreenGui10.Name = 'ToggleScriptGUI'
    _ScreenGui10.ResetOnSpawn = false

    local v257 = _LocalPlayer6

    _ScreenGui10.Parent = _LocalPlayer6.WaitForChild(v257, 'PlayerGui')
    _Frame5.Name = 'MainFrame'
    _Frame5.Parent = _ScreenGui10
    _Frame5.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _Frame5.Position = UDim2.new(0, 50, 0, 50)
    _Frame5.Size = UDim2.new(0, 150, 0, 75)
    _Frame5.Active = true
    _Frame5.Draggable = true

    local _UICorner7 = Instance.new('UICorner')

    _UICorner7.CornerRadius = UDim.new(0, 16)
    _UICorner7.Parent = _Frame5
    _TextButton7.Name = 'ToggleButton'
    _TextButton7.Parent = _Frame5
    _TextButton7.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    _TextButton7.Position = UDim2.new(0.1, 0, 0.3, 0)
    _TextButton7.Size = UDim2.new(0.8, 0, 0.4, 0)
    _TextButton7.Text = 'Resolver: OFF'
    _TextButton7.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton7.Font = Enum.Font.SourceSansBold
    _TextButton7.TextSize = 14

    local _UICorner8 = Instance.new('UICorner')

    _UICorner8.CornerRadius = UDim.new(0, 16)
    _UICorner8.Parent = _TextButton7
    _Frame6.Name = 'NotificationFrame'
    _Frame6.Parent = _ScreenGui10
    _Frame6.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _Frame6.BackgroundTransparency = 0.5
    _Frame6.Position = UDim2.new(0.5, -100, 0.5, -50)
    _Frame6.Size = UDim2.new(0, 200, 0, 100)

    local _UICorner9 = Instance.new('UICorner')

    _UICorner9.CornerRadius = UDim.new(0, 16)
    _UICorner9.Parent = _Frame6
    _TextLabel5.Name = 'NotificationTitle'
    _TextLabel5.Parent = _Frame6
    _TextLabel5.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel5.BackgroundTransparency = 1
    _TextLabel5.Size = UDim2.new(1, 0, 0.4, 0)
    _TextLabel5.Font = Enum.Font.SourceSansBold
    _TextLabel5.Text = 'Loaded'
    _TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel5.TextSize = 24
    _TextLabel4.Name = 'NotificationText'
    _TextLabel4.Parent = _Frame6
    _TextLabel4.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _TextLabel4.BackgroundTransparency = 1
    _TextLabel4.Position = UDim2.new(0, 0, 0.4, 0)
    _TextLabel4.Size = UDim2.new(1, 0, 0.6, 0)
    _TextLabel4.Font = Enum.Font.SourceSans
    _TextLabel4.Text = 'Made By Bad Mortal'
    _TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel4.TextSize = 18

    wait(5)
    _Frame6:Destroy()

    local u261 = false
    local u262 = nil

    local function u272()
        local v263 = _Players7
        local v264, v265, v266 = pairs(v263:GetPlayers())

        while true do
            local v267

            v266, v267 = v264(v265, v266)

            if v266 == nil then
                break
            end
            if v267 ~= _LocalPlayer6 and v267.Character then
                local v268, v269, v270 = pairs(v267.Character:GetDescendants())

                while true do
                    local v271

                    v270, v271 = v268(v269, v270)

                    if v270 == nil then
                        break
                    end
                    if v271:IsA('BasePart') then
                        v271.Velocity = v267.Character.Humanoid.MoveDirection * 16
                        v271.AssemblyLinearVelocity = v267.Character.Humanoid.MoveDirection * 16
                    end
                end
            end
        end
    end

    _TextButton7.MouseButton1Click:Connect(function()
        u261 = not u261

        if u261 then
            _TextButton7.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
            _TextButton7.Text = 'Resolver: ON'
            u262 = _RunService6.Heartbeat:Connect(u272)
        else
            _TextButton7.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
            _TextButton7.Text = 'Resolver: OFF'

            if u262 then
                u262:Disconnect()

                u262 = nil
            end
        end
    end)
end)
_AimSettings:AddButton('AntiLock n AimView', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/wenny69420/KirbswareScripts/main/MobileV3'))()
end)
_AimSettings:AddButton('Vin Aim Viewer', function()
    local _Sound5 = Instance.new('Sound')

    _Sound5.SoundId = 'rbxassetid://5828817939'
    _Sound5.Parent = game:GetService('SoundService')

    _Sound5:Play()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Nosssa/NossLock/main/VinGUI'))()
    print('script executed')
end)

local _AimMsic = _Assist:CreateSector('Aim Msic', 'left')

_AimMsic:AddButton('Spectator Aim', function()
    local _Sound6 = Instance.new('Sound')

    _Sound6.SoundId = 'rbxassetid://5828817939'
    _Sound6.Parent = game:GetService('SoundService')

    _Sound6:Play()
    loadstring(game:HttpGet('https://pastefy.app/GwaeNghj/raw'))()
end)
_AimMsic:AddButton(' NoRecoil Aim', function()
    local _Sound7 = Instance.new('Sound')

    _Sound7.SoundId = 'rbxassetid://5828817939'
    _Sound7.Parent = game:GetService('SoundService')

    _Sound7:Play()
    wait(0.1)
    game.StarterGui:SetCore('SendNotification', {
        Title = 'lookmaxin',
        Text = 'Successfully loaded!',
        Duration = 5,
    })

    function isframework(p277)
        return tostring(p277) == 'Framework'
    end
    function checkArgs(p278, p279)
        return tostring(p278):lower():find('camera') and tostring(p279) == 'CFrame' and true or false
    end

    newindex = hookmetamethod(game, '__newindex', function(p280, p281, p282)
        local v283 = getcallingscript()

        if not (isframework(v283) and checkArgs(p280, p281)) then
            return newindex(p280, p281, p282)
        end
    end)
end)
_AimMsic:AddButton('Void Falls AimView', function()
    local _Sound8 = Instance.new('Sound')

    _Sound8.SoundId = 'rbxassetid://5828817939'
    _Sound8.Parent = game:GetService('SoundService')

    _Sound8:Play()

    local _StarterGui = game:GetService('StarterGui')

    local function u286()
        _StarterGui:SetCore('SendNotification', {
            Title = 'Aim Viewer GUI Activated',
            Text = 'Go to settings to configure the Aim Viewer.',
            Duration = 5,
            Button1 = 'OK',
        })
    end

    (function()
        u286()

        while true do
            game:GetService('Players').LocalPlayer.PlayerGui.gui.Settings.ScrollingFrame.aimviewer.Visible = true

            task.wait(3)
        end
    end)()
end)

local _SilentStreamable = _Assist:CreateSector('Silent / Streamable', 'right')

_SilentStreamable:AddButton(' Basic Silent Aim', function()
    local _Sound9 = Instance.new('Sound')

    _Sound9.SoundId = 'rbxassetid://5828817939'
    _Sound9.Parent = game:GetService('SoundService')

    _Sound9:Play()

    if not Game:IsLoaded() then
        Game.Loaded:Wait()
    end

    loadstring(game:HttpGet('https://raw.githubusercontent.com/Pixeluted/adoniscries/main/Source.lua', true))()

    local v289 = getgenv()
    local v290 = {}
    local v291 = {
        Toggled = true,
        AimPart = 'HumanoidRootPart',
        HitChance = 70,
        Prediction = {
            Enabled = true,
            Horizontal = 0.13745,
            Vertical = 0.13745,
        },
        Circle = {
            Visible = true,
            Color = Color3.fromRGB(255, 255, 255),
            Transparency = 1,
            Thickness = 1.5,
            NumSides = 1000,
            Radius = 100,
            Filled = false,
        },
    }

    v290.Settings = v291
    v289.Silent = v290

    loadstring(game:HttpGet('https://raw.githubusercontent.com/TheRealXORA/Roblox/Scripts/Basic%20Silent-Aim', true))()
end)
_SilentStreamable:AddButton(' Silent Aim v1', function()
    local _Sound10 = Instance.new('Sound')

    _Sound10.SoundId = 'rbxassetid://5828817939'
    _Sound10.Parent = game:GetService('SoundService')

    _Sound10:Play()

    local v293 = getgenv()
    local v294 = {}
    local v295 = {
        Enabled = true,
        AimPart = 'HumanoidRootPart',
        WallCheck = true,
        Visualize = true,
        Prediction = {
            Horizontal = 0.349,
            Vertical = 0.05,
        },
        AutoPrediction = {
            Enabled = true,
            Type = 'Normal',
            ping20_30 = 0.142,
            ping30_40 = 0.142,
            ping40_50 = 0.142,
            ping50_60 = 0.142,
            ping60_70 = 0.142,
            ping70_80 = 0.142,
            ping80_90 = 0.142,
            ping90_100 = 0.142,
            ping100_110 = 0.142,
            ping110_120 = 0.142,
            ping120_130 = 0.142,
            ping130_140 = 0.142,
            ping140_150 = 0.142,
            ping150_160 = 0.142,
            ping160_170 = 0.142,
            ping170_180 = 0.142,
            ping180_190 = 0.142,
            ping190_200 = 0.142,
        },
        Mode = 'Namecall',
    }

    v294.Silent = v295
    v294.FOV = {
        Enabled = true,
        Size = 30,
        Filled = false,
        Thickness = 0.66,
        Transparency = 0.1,
        Color = Color3.fromRGB(255, 255, 255),
    }

    local v296 = {
        Enabled = false,
        AimPart = 'HumanoidRootPart',
        Prediction = {
            Horizontal = 0.185,
            Vertical = 0.1,
        },
        Smoothness = 0.2,
        AutoPrediction = {
            Enabled = false,
            Type = 'Normal',
            ping20_30 = 0.12588,
            ping30_40 = 0.11911,
            ping40_50 = 0.12471,
            ping50_60 = 0.12766,
            ping60_70 = 0.12731,
            ping70_80 = 0.12951,
            ping80_90 = 0.13181,
            ping90_100 = 0.138,
            ping100_110 = 0.146,
            ping110_120 = 0.1367,
            ping120_130 = 0.1401,
            ping130_140 = 0.1437,
            ping140_150 = 0.153,
            ping150_160 = 0.1514,
            ping160_170 = 0.1663,
            ping170_180 = 0.1672,
            ping180_190 = 0.1848,
            ping190_200 = 0.1865,
        },
        Shake = {
            X = 10,
            Y = 0,
            Z = 0,
        },
    }

    v294.Camlock = v296

    local v297 = {
        NoDelay = true,
        AutoReload = false,
        AutoAir = {
            Enabled = false,
            Interval = 0.5,
        },
        CMDS = {
            Enabled = false,
            FOVPrefix = 'B',
            Prediction = 'A',
        },
    }

    v294.Misc = v297
    v294.Resolution = {Value = 1}
    v294.Resolvers = {
        Enabled = false,
        AutoDetect = false,
        Type = 'Recalculator',
    }

    local v298 = {
        Ambient = {
            Enabled = false,
            Color = Color3.fromRGB(4, 0, 255),
        },
        ['OutDoor Ambient'] = {
            Enabled = false,
            Color = Color3.fromRGB(4, 0, 255),
        },
        ['Fog Modifications'] = {
            Enabled = false,
            Color = Color3.fromRGB(4, 0, 255),
            Start = 15,
            End = 100,
        },
        ColorCorrection = {
            Enabled = false,
            Brightness = 0,
            Saturation = 5,
            Contrast = 2,
        },
    }

    v294.Visuals = v298
    v293.Settings = v294

    loadstring(game:HttpGet('https://raw.githubusercontent.com/bobbbb-b/B/main/77_SJQ0ZC.lua'))()
    game.StarterGui:SetCore('SendNotification', {
        Title = 'Mortalvv',
        Text = 'Silent Aim Loaded',
    })
end)

local _Assist32 = _Assist:CreateSector('Assist3', 'right')

_G.AutoReload = true

local u300 = false

local function u303()
    u300 = true

    while _G.AutoReload and game:GetService('RunService').Heartbeat:Wait() do
        local _Tool = game:GetService('Players').LocalPlayer.Character:FindFirstChildWhichIsA('Tool')

        if _Tool then
            local _Ammo = _Tool:FindFirstChild('Ammo')

            if _Ammo and _Ammo.Value <= 0 then
                game:GetService('ReplicatedStorage').MainEvent:FireServer('Reload', _Tool)
                wait(1)
            end
        end
    end

    u300 = false
end

_Assist32:AddToggle('AutoReload', false, function(p304)
    _G.AutoReload = p304

    if p304 then
        if not u300 then
            u303()
        end
    else
        _G.AutoReload = false

        if u300 then
            print('AutoReload has been disabled.')
        end
    end
end)
game:GetService('RunService').Heartbeat:Connect(function()
    if not _G.AutoReload and u300 then
        print('Stopping auto-reload process.')
    end
end)

local u305 = getrawmetatable(game)
local u306 = nil
local u307 = nil

local function u308()
    if not u306 then
        u306 = hookfunction(u305.__newindex, newcclosure(u307))

        print('NoDelay is ON')
    end
end
local function u309()
    if u306 then
        hookfunction(u305.__newindex, u306)

        u306 = nil

        print('NoDelay is OFF')
    end
end

u307 = function(p310, p311, p312)
    return u306(p310, p311, p311 == 'WalkSpeed' and p312 < 16 and 16 or p312)
end

_Assist32:AddToggle('NoDelay', false, function(p313)
    if p313 then
        u308()
    else
        u309()
    end
end)
_Assist32:AddToggle('NoJumpCooldown', false, function(_)
    local _IsA = game.IsA
    local u315 = nil

    u315 = hookmetamethod(game, '__newindex', function(p316, p317, p318)
        if checkcaller() or (not _IsA(p316, 'Humanoid') or p317 ~= 'JumpPower') then
            return u315(p316, p317, p318)
        end
    end)
end)

local _TriggerBot = _Assist:CreateSector('TriggerBot', 'right')

TriggerBot = {
    Enabled = false,
    Visualize = false,
    Range = 28,
    UseDelay = false,
    Delay = 0.2,
    FollowTargetFOV = false,
}

local _Players8 = game:GetService('Players')
local _RunService7 = game:GetService('RunService')
local _CurrentCamera6 = workspace.CurrentCamera
local _LocalPlayer7 = _Players8.LocalPlayer
local u324 = Color3.fromRGB(173, 216, 230)
local _Circle = Drawing.new('Circle')

_Circle.Transparency = 1
_Circle.Thickness = 1
_Circle.Radius = TriggerBot.Range
_Circle.Filled = false
_Circle.Color = u324
_Circle.Visible = TriggerBot.Visualize

local function u336()
    local v326 = Vector2.new(_CurrentCamera6.ViewportSize.X / 2, _CurrentCamera6.ViewportSize.Y / 2)
    local v327 = _Players8
    local v328, v329, v330 = ipairs(v327:GetPlayers())
    local v331 = {}

    while true do
        local v332

        v330, v332 = v328(v329, v330)

        if v330 == nil then
            break
        end
        if v332 ~= _LocalPlayer7 and v332.Character and v332.Character:FindFirstChild('Humanoid') then
            local _HumanoidRootPart = v332.Character:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart then
                local v334, v335 = _CurrentCamera6:WorldToViewportPoint(_HumanoidRootPart.Position)

                if v335 and (Vector2.new(v334.X, v334.Y) - v326).Magnitude <= TriggerBot.Range then
                    table.insert(v331, v332)
                end
            end
        end
    end

    return v331
end
local function u341(p337)
    if TriggerBot.FollowTargetFOV and p337 then
        local _HumanoidRootPart2 = p337.Character:FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart2 then
            local v339, v340 = _CurrentCamera6:WorldToViewportPoint(_HumanoidRootPart2.Position)

            if v340 then
                _Circle.Position = Vector2.new(v339.X, v339.Y)
                _Circle.Visible = TriggerBot.Visualize
            end
        end
    else
        _Circle.Position = Vector2.new(_CurrentCamera6.ViewportSize.X / 2, _CurrentCamera6.ViewportSize.Y / 2)
        _Circle.Visible = TriggerBot.Visualize
    end
end
local function u352()
    if TriggerBot.Enabled then
        local v342 = u336()
        local v343, v344, v345 = ipairs(v342)

        while true do
            local v346

            v345, v346 = v343(v344, v345)

            if v345 == nil then
                break
            end
            if v346 and v346.Character then
                local _HumanoidRootPart3 = v346.Character:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart3 and _LocalPlayer7.Character:FindFirstChildOfClass('Tool') then
                    local _Tool2 = _LocalPlayer7.Character:FindFirstChildOfClass('Tool')
                    local _Name = _Tool2.Name

                    if _Name ~= '[Knife]' and (_Name ~= 'Wallet' and _Name ~= 'Silent Aim Tool') then
                        local v350, v351 = _CurrentCamera6:WorldToViewportPoint(_HumanoidRootPart3.Position)

                        if v351 then
                            _Circle.Position = Vector2.new(v350.X, v350.Y)
                            _Circle.Visible = TriggerBot.Visualize

                            if (Vector2.new(_CurrentCamera6.ViewportSize.X / 2, _CurrentCamera6.ViewportSize.Y / 2) - _Circle.Position).Magnitude > TriggerBot.Range then
                                _Circle.Color = u324
                            else
                                _Tool2:Activate()

                                _Circle.Color = Color3.fromRGB(255, 0, 0)
                            end
                        else
                            _Circle.Visible = false
                        end
                    else
                        _Circle.Visible = false
                    end
                else
                    _Circle.Visible = false
                end
            end
        end
    end
end

local u353 = 0

_RunService7.Heartbeat:Connect(function()
    local v354 = tick()

    if v354 - u353 >= 0 then
        u353 = v354

        local v355 = u336()

        if #v355 <= 0 then
            u341(nil)
        else
            u341(v355[1])
        end

        u352()
    end
end)
_TriggerBot:AddToggle('TriggerBot', false, function(p356)
    TriggerBot.Enabled = p356
end)
_TriggerBot:AddToggle('Follow Target Fov', false, function(p357)
    TriggerBot.FollowTargetFOV = p357
end)
_TriggerBot:AddToggle('Visualize', false, function(p358)
    TriggerBot.Visualize = p358
end)
_TriggerBot:AddToggle('Use Delay', false, function(p359)
    TriggerBot.UseDelay = p359
end)
_TriggerBot:AddTextbox('Delay', 0.2, function(p360)
    TriggerBot.Delay = tonumber(p360)
end)
_TriggerBot:AddTextbox('Range', 28, function(p361)
    TriggerBot.Range = p361
end)

local _Macro = _Assist:CreateSector('Macro', 'right')

_Macro:AddButton('Macro Shiftlock', function()
    local _Sound11 = Instance.new('Sound')

    _Sound11.SoundId = 'rbxassetid://5828817939'
    _Sound11.Parent = game:GetService('SoundService')

    _Sound11:Play()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Unknownproootest/Permanent-Shift-Lock-Alt/alt/PermShiftlockAlt'))()
end)
_Macro:AddButton('Legit Macro #1', function()
    local _Sound12 = Instance.new('Sound')

    _Sound12.SoundId = 'rbxassetid://5828817939'
    _Sound12.Parent = game:GetService('SoundService')

    _Sound12:Play()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/DHBCommunity/DHBOfficialScript/main/macromobbyballigusapo'))()
end)
_Macro:AddButton('Fake Macro OG', function()
    local _Sound13 = Instance.new('Sound')

    _Sound13.SoundId = 'rbxassetid://5828817939'
    _Sound13.Parent = game:GetService('SoundService')

    _Sound13:Play()
    loadstring(game:HttpGet('https://pastefy.app/GTYfVCHr/raw'))()
end)
_Macro:AddButton('Fake Macro Toggle', function()
    local _Sound14 = Instance.new('Sound')

    _Sound14.SoundId = 'rbxassetid://5828817939'
    _Sound14.Parent = game:GetService('SoundService')

    _Sound14:Play()
    loadstring(game:HttpGet('https://pastefy.app/r8AJf6pM/raw'))()
end)

local _Animation = _Assist:CreateSector('Animation', 'left')

_Animation:AddButton('Animation Gui', function()
    local _Sound15 = Instance.new('Sound')

    _Sound15.SoundId = 'rbxassetid://5828817939'
    _Sound15.Parent = game:GetService('SoundService')

    _Sound15:Play()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Gazer-Ha/Animated/main/G'))()
end)
_Animation:AddButton('Zombie Animation', function()
    local _Sound16 = Instance.new('Sound')

    _Sound16.SoundId = 'rbxassetid://5828817939'
    _Sound16.Parent = game:GetService('SoundService')

    _Sound16:Play()

    local function v371()
        while true do
            local _LocalPlayer8 = game.Players.LocalPlayer

            if _LocalPlayer8 and _LocalPlayer8.Character then
                _LocalPlayer8.Character:WaitForChild('Animate').run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=616163682'
                _LocalPlayer8.Character.Humanoid.Jump = false
            end

            wait(1)
        end
    end

    game.Players.LocalPlayer.CharacterAdded:Connect(v371)

    if game.Players.LocalPlayer.Character then
        v371()
    end
end)

local _Msic = _MsicPlayer:CreateSector('Msic', 'right')

_Msic:AddButton('Right Click', function()
    local _Sound17 = Instance.new('Sound')

    _Sound17.SoundId = 'rbxassetid://5828817939'
    _Sound17.Parent = game:GetService('SoundService')

    _Sound17:Play()

    local _UserInputService2 = game:GetService('UserInputService')
    local _TweenService2 = game:GetService('TweenService')

    game:GetService('ContextActionService')

    local _RunService8 = game:GetService('RunService')
    local _LocalPlayer9 = game:GetService('Players').LocalPlayer
    local _CoreGui = game:GetService('CoreGui')

    local function v393(p379, p380)
        local u381 = false
        local u382 = nil
        local u383 = nil
        local u384 = nil

        local function u389(p385)
            local v386 = p385.Position - u383
            local v387 = _TweenService2
            local v388 = {
                Position = UDim2.new(u384.X.Scale, u384.X.Offset + v386.X, u384.Y.Scale, u384.Y.Offset + v386.Y),
            }

            v387:Create(p380, TweenInfo.new(0.15), v388):Play()
        end

        p379.InputBegan:Connect(function(p390)
            if p390.UserInputType == Enum.UserInputType.MouseButton1 or p390.UserInputType == Enum.UserInputType.Touch then
                u381 = true
                u383 = p390.Position
                u384 = p380.Position

                p390.Changed:Connect(function()
                    if p390.UserInputState == Enum.UserInputState.End then
                        u381 = false
                    end
                end)
            end
        end)
        p379.InputChanged:Connect(function(p391)
            if p391.UserInputType == Enum.UserInputType.MouseMovement or p391.UserInputType == Enum.UserInputType.Touch then
                u382 = p391
            end
        end)
        _UserInputService2.InputChanged:Connect(function(p392)
            if p392 == u382 and u381 then
                u389(p392)
            end
        end)
    end

    local _ScreenGui11 = Instance.new('ScreenGui')
    local _TextButton8 = Instance.new('TextButton')
    local u396 = {
        Off = 'Right Click Off',
        On = 'Right Click On',
    }
    local u397 = 900000
    local u398 = CFrame.new(1.7, 0, 0)
    local u399 = CFrame.new(-1.7, 0, 0)
    local u400 = nil

    _ScreenGui11.Name = 'RightClickToggleGui'
    _ScreenGui11.Parent = _CoreGui
    _ScreenGui11.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _ScreenGui11.ResetOnSpawn = false
    _TextButton8.Parent = _ScreenGui11
    _TextButton8.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton8.BackgroundTransparency = 0.5
    _TextButton8.Position = UDim2.new(0.7, 0, 0.75, 0)
    _TextButton8.Size = UDim2.new(0.2, 0, 0.1, 0)
    _TextButton8.Text = u396.Off
    _TextButton8.TextSize = 18
    _TextButton8.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton8.Font = Enum.Font.Gotham

    local function v401()
        _TweenService2:Create(_TextButton8, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(255, 0, 0),
            TextColor3 = Color3.fromRGB(255, 255, 255),
        }):Play()
    end
    local function v402()
        _TweenService2:Create(_TextButton8, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(0, 0, 0),
            TextColor3 = Color3.fromRGB(255, 255, 255),
        }):Play()
    end

    _TextButton8.MouseEnter:Connect(v401)
    _TextButton8.MouseLeave:Connect(v402)
    v393(_TextButton8, _TextButton8)
    _TextButton8.MouseButton1Click:Connect(function()
        if u400 then
            _LocalPlayer9.Character.Humanoid.AutoRotate = true
            _TextButton8.Text = u396.Off
            workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame * u399

            pcall(function()
                u400:Disconnect()

                u400 = nil
            end)
        else
            u400 = _RunService8.RenderStepped:Connect(function()
                _LocalPlayer9.Character.Humanoid.AutoRotate = false
                _TextButton8.Text = u396.On
                _LocalPlayer9.Character.HumanoidRootPart.CFrame = CFrame.new(_LocalPlayer9.Character.HumanoidRootPart.Position, Vector3.new(workspace.CurrentCamera.CFrame.LookVector.X * u397, _LocalPlayer9.Character.HumanoidRootPart.Position.Y, workspace.CurrentCamera.CFrame.LookVector.Z * u397))
                workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame * u398
                workspace.CurrentCamera.Focus = CFrame.fromMatrix(workspace.CurrentCamera.Focus.Position, workspace.CurrentCamera.CFrame.RightVector, workspace.CurrentCamera.CFrame.UpVector) * u398
            end)
        end
    end)

    return {}
end)
_Msic:AddButton('Tpwalk V', function()
    local _Sound18 = Instance.new('Sound')

    _Sound18.SoundId = 'rbxassetid://5828817939'
    _Sound18.Parent = game:GetService('SoundService')

    _Sound18:Play()
    loadstring(Game:HttpGet('https://raw.githubusercontent.com/TheRealXORA/Roblox/refs/heads/Main/Scripts%20/Universal%20/Tpwalk.lua', true))()
end)
_Msic:AddButton('Emotes', function()
    local _Sound19 = Instance.new('Sound')

    _Sound19.SoundId = 'rbxassetid://5828817939'
    _Sound19.Parent = game:GetService('SoundService')

    _Sound19:Play()
    loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-AFEM-14048'))()
end)
_Msic:AddButton('AnimationPack', function()
    local _Sound20 = Instance.new('Sound')

    _Sound20.SoundId = 'rbxassetid://5828817939'
    _Sound20.Parent = game:GetService('SoundService')

    _Sound20:Play()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Vcsk/RobloxScripts/main/DaHood/AnimationPack.lua'))()
end)
_Msic:AddToggle('Click Teleport', false, function(p406)
    if not p406 then
        tool:Destroy()
    end
    if p406 then
        mouse = game.Players.LocalPlayer:GetMouse()
        tool = Instance.new('Tool')
        tool.RequiresHandle = false
        tool.Name = 'TpTool(Equip To Use)'

        tool.Activated:connect(function()
            local v407 = mouse.Hit + Vector3.new(0, 2.5, 0)
            local v408 = CFrame.new(v407.X, v407.Y, v407.Z)

            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v408
        end)

        tool.Parent = game.Players.LocalPlayer.Backpack
    end
end)

local _Chat = _MsicPlayer:CreateSector('Chat', 'right')

_Chat:AddButton('Chat Bypass', function()
    local _Sound21 = Instance.new('Sound')

    _Sound21.SoundId = 'rbxassetid://5828817939'
    _Sound21.Parent = game:GetService('SoundService')

    _Sound21:Play()
    loadstring(game:HttpGet('https://pastefy.app/lTMVJp1L/raw', true))()
end)
_Chat:AddButton('Chat Spammer', function()
    local _Sound22 = Instance.new('Sound')

    _Sound22.SoundId = 'rbxassetid://5828817939'
    _Sound22.Parent = game:GetService('SoundService')

    _Sound22:Play()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/scripthubekitten/chatspammer/main/chatspammer', true))()
end)
_Chat:AddButton('Chat Viewer', function()
    local _Sound23 = Instance.new('Sound')

    _Sound23.SoundId = 'rbxassetid://5828817939'
    _Sound23.Parent = game:GetService('SoundService')

    _Sound23:Play()
    loadstring(game:HttpGet('https://pastebin.com/raw/1ci9fTCk'))()
end)

local _useful = _MsicPlayer:CreateSector('useful', 'right')

_useful:AddButton('Log Button ', function()
    local _Sound24 = Instance.new('Sound')

    _Sound24.SoundId = 'rbxassetid://5828817939'
    _Sound24.Parent = game:GetService('SoundService')

    _Sound24:Play()
    loadstring(Game:HttpGet('https://pastefy.app/hBQSqfj2/raw'))()
end)
_useful:AddButton('Rejoin ', function()
    local _Sound25 = Instance.new('Sound')

    _Sound25.SoundId = 'rbxassetid://5828817939'
    _Sound25.Parent = game:GetService('SoundService')

    _Sound25:Play()
    loadstring(game:HttpGet('https://pastebin.com/raw/MK5xrNM3'))()
end)
_useful:AddButton('ServerHop', function()
    local _Sound26 = Instance.new('Sound')

    _Sound26.SoundId = 'rbxassetid://5828817939'
    _Sound26.Parent = game:GetService('SoundService')

    _Sound26:Play()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/LeoKholYt/roblox/main/lk_serverhop.lua'))():Teleport(game.PlaceId)
end)
_useful:AddButton('RJ / Leave / reset', function()
    local _Sound27 = Instance.new('Sound')

    _Sound27.SoundId = 'rbxassetid://5828817939'
    _Sound27.Parent = game:GetService('SoundService')

    _Sound27:Play()
    loadstring(game:HttpGet('https://pastefy.app/TiSixfXV/raw'))()
end)

local _ESP = _MsicPlayer:CreateSector('ESP', 'left')
local _ = game.Players.LocalPlayer
local _CurrentCamera7 = game:GetService('Workspace').CurrentCamera
local _WorldToViewportPoint = _CurrentCamera7.WorldToViewportPoint

Vector3.new(0, 3, 0)

local u421 = false
local u422 = {}

local function u424(_)
    local _Line = Drawing.new('Line')

    _Line.Visible = false
    _Line.Color = Color3.new(0, 1, 0)
    _Line.Thickness = 2

    return _Line
end
local function u431(p425, p426)
    if u421 and p426.Character and (p426.Character:FindFirstChild('Humanoid') and (p426.Character:FindFirstChild('HumanoidRootPart') and p426.Character.Humanoid.Health > 0)) then
        local v427, v428 = _WorldToViewportPoint(_CurrentCamera7, p426.Character.HumanoidRootPart.Position)

        if v428 then
            local v429 = p426.Character.Humanoid.Health / p426.Character.Humanoid.MaxHealth
            local v430 = 100 * v429

            p425.From = Vector2.new(v427.X - 25, v427.Y - 50)
            p425.To = Vector2.new(v427.X - 25, v427.Y - 50 + v430)
            p425.Color = Color3.new(1 - v429, v429, 0)
            p425.Visible = true
        else
            p425.Visible = false
        end
    else
        p425.Visible = false
    end
end
local function v436()
    local v432, v433, v434 = pairs(u422)

    while true do
        local v435

        v434, v435 = v432(v433, v434)

        if v434 == nil then
            break
        end

        u431(v435, v434)
    end
end
local function u447(p437)
    u421 = p437

    if u421 then
        local v438, v439, v440 = pairs(game.Players:GetPlayers())

        while true do
            local v441

            v440, v441 = v438(v439, v440)

            if v440 == nil then
                break
            end
            if not u422[v441] then
                u422[v441] = u424(v441)
            end
        end

        game.Players.PlayerAdded:Connect(function(p442)
            u422[p442] = u424(p442)
        end)
    else
        local v443, v444, v445 = pairs(u422)

        while true do
            local v446

            v445, v446 = v443(v444, v445)

            if v445 == nil then
                break
            end

            v446:Remove()
        end

        u422 = {}
    end
end

game:GetService('RunService').RenderStepped:Connect(v436)
_ESP:AddToggle('HealthBar', false, function(p448)
    u447(p448)
end)

_G.NameTagEnabled = false
_G.FriendColor = Color3.fromRGB(192, 192, 192)
_G.EnemyColor = Color3.fromRGB(255, 0, 0)
_G.UseTeamColor = true

local _Folder = Instance.new('Folder', game.CoreGui)

_Folder.Name = 'NameTags'

local _BillboardGui = Instance.new('BillboardGui')

_BillboardGui.Name = 'nilNameTag'
_BillboardGui.Enabled = false
_BillboardGui.Size = UDim2.new(0, 200, 0, 50)
_BillboardGui.AlwaysOnTop = true
_BillboardGui.StudsOffset = Vector3.new(0, 1.8, 0)

local _TextLabel6 = Instance.new('TextLabel', _BillboardGui)

_TextLabel6.Name = 'Tag'
_TextLabel6.BackgroundTransparency = 1
_TextLabel6.Position = UDim2.new(0, -50, 0, 0)
_TextLabel6.Size = UDim2.new(0, 300, 0, 20)
_TextLabel6.TextSize = 15
_TextLabel6.TextStrokeTransparency = 0.4
_TextLabel6.Text = 'nil'
_TextLabel6.Font = Enum.Font.SourceSansBold

local function u456(p452)
    repeat
        wait()
    until p452.Character ~= nil

    p452.Character:WaitForChild('Humanoid')

    local v453 = _Folder:FindFirstChild(p452.Name)

    v453:ClearAllChildren()

    if _G.NameTagEnabled then
        local v454 = _BillboardGui:Clone()

        v454.Name = p452.Name .. 'NameTag'
        v454.Enabled = true
        v454.Parent = v453
        v454.Adornee = p452.Character:WaitForChild('Head', 5)

        if not v454.Adornee then
            return
        end

        v454.Tag.Text = p452.Name

        local v455 = _G.UseTeamColor and p452.TeamColor.Color or (game.Players.LocalPlayer.TeamColor == p452.TeamColor and _G.FriendColor or _G.EnemyColor)

        v454.Tag.TextColor3 = v455
    end
end
local function u459(p457)
    local v458 = _Folder:FindFirstChild(p457.Name)

    if v458 then
        v458:ClearAllChildren()
    end
end
local function u461(p460)
    Instance.new('Folder', _Folder).Name = p460.Name

    p460.CharacterAdded:Connect(function()
        pcall(u456, p460)
    end)
    p460.CharacterRemoving:Connect(function()
        pcall(u459, p460)
    end)
    u456(p460)
end
local function u464(p462)
    u459(p462)

    local v463 = _Folder:FindFirstChild(p462.Name)

    if v463 then
        v463:Destroy()
    end
end

local v465, v466, v467 = pairs(game.Players:GetPlayers())
local u468 = u459
local u469 = u456

while true do
    local v470

    v467, v470 = v465(v466, v467)

    if v467 == nil then
        break
    end

    pcall(u461, v470)
end

game.Players.PlayerAdded:Connect(function(p471)
    pcall(u461, p471)
end)
game.Players.PlayerRemoving:Connect(function(p472)
    pcall(u464, p472)
end)
_ESP:AddToggle('NameTags', false, function(p473)
    _G.NameTagEnabled = p473

    if p473 then
        local v474, v475, v476 = pairs(game.Players:GetPlayers())

        while true do
            local v477

            v476, v477 = v474(v475, v476)

            if v476 == nil then
                break
            end

            pcall(u469, v477)
        end
    else
        local v478, v479, v480 = pairs(game.Players:GetPlayers())

        while true do
            local v481

            v480, v481 = v478(v479, v480)

            if v480 == nil then
                break
            end

            pcall(u468, v481)
        end
    end
end)

local _LocalPlayer10 = game.Players.LocalPlayer
local _CurrentCamera8 = game.Workspace.CurrentCamera
local u484 = false

local function u512(p485)
    local _Line2 = Drawing.new('Line')
    local _Line3 = Drawing.new('Line')
    local _Line4 = Drawing.new('Line')
    local _Line5 = Drawing.new('Line')

    local function v510()
        if u484 and p485.Character and (p485.Character:FindFirstChild('HumanoidRootPart') and (p485.Name ~= _LocalPlayer10.Name and p485.Character.Humanoid.Health > 0)) then
            local _, v490 = _CurrentCamera8:WorldToViewportPoint(p485.Character.HumanoidRootPart.Position)

            if v490 then
                local v491 = p485.Character.Head.Size.Y / 2
                local v492 = Vector3.new(2, 3, 0) * (v491 * 2)
                local v493 = _CurrentCamera8:WorldToViewportPoint((p485.Character.HumanoidRootPart.CFrame * CFrame.new(v492.X, v492.Y, 0)).p)
                local v494 = _CurrentCamera8:WorldToViewportPoint((p485.Character.HumanoidRootPart.CFrame * CFrame.new(-v492.X, v492.Y, 0)).p)
                local v495 = _CurrentCamera8:WorldToViewportPoint((p485.Character.HumanoidRootPart.CFrame * CFrame.new(v492.X, -v492.Y, 0)).p)
                local v496 = _CurrentCamera8:WorldToViewportPoint((p485.Character.HumanoidRootPart.CFrame * CFrame.new(-v492.X, -v492.Y, 0)).p)

                _Line2.From = Vector2.new(v493.X, v493.Y)
                _Line2.To = Vector2.new(v494.X, v494.Y)
                _Line4.From = Vector2.new(v493.X, v493.Y)
                _Line4.To = Vector2.new(v495.X, v495.Y)
                _Line5.From = Vector2.new(v494.X, v494.Y)
                _Line5.To = Vector2.new(v496.X, v496.Y)
                _Line3.From = Vector2.new(v495.X, v495.Y)
                _Line3.To = Vector2.new(v496.X, v496.Y)

                local v497 = p485.TeamColor == _LocalPlayer10.TeamColor and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)
                local v498 = _Line2
                local v499 = _Line4
                local v500 = _Line5

                _Line3.Color = v497
                v500.Color = v497
                v499.Color = v497
                v498.Color = v497

                local v501 = _Line2
                local v502 = _Line4
                local v503 = _Line3

                _Line5.Visible = true
                v503.Visible = true
                v502.Visible = true
                v501.Visible = true
            else
                local v504 = _Line2
                local v505 = _Line4
                local v506 = _Line3

                _Line5.Visible = false
                v506.Visible = false
                v505.Visible = false
                v504.Visible = false
            end
        else
            local v507 = _Line2
            local v508 = _Line4
            local v509 = _Line3

            _Line5.Visible = false
            v509.Visible = false
            v508.Visible = false
            v507.Visible = false
        end
    end

    local u511 = game:GetService('RunService').RenderStepped:Connect(v510)

    p485.AncestryChanged:Connect(function()
        if not p485:IsDescendantOf(game.Players) then
            u511:Disconnect()
            _Line2:Remove()
            _Line3:Remove()
            _Line4:Remove()
            _Line5:Remove()
        end
    end)
end

local v513, v514, v515 = pairs(game.Players:GetPlayers())
local u516 = u484
local v517 = _LocalPlayer10

while true do
    local v518, v519 = v513(v514, v515)

    if v518 == nil then
        break
    end

    v515 = v518

    if v519 ~= v517 then
        u512(v519)
    end
end

game.Players.PlayerAdded:Connect(function(p520)
    u512(p520)
end)
_ESP:AddToggle('Box', false, function(p521)
    u516 = p521
end)

local _Cursor = _MsicPlayer:CreateSector('Cursor', 'left')

getgenv().crosshair = {
    enabled = false,
    sticky = false,
    refreshrate = 0,
    mode = 'Middle',
    firsttext = 'mortal',
    secondtext = '.lua',
    position = Vector2.new(0, 0),
    lines = 4,
    width = 1.8,
    length = 15,
    radius = 11,
    color = Color3.fromRGB(255, 209, 220),
    spin = false,
    spin_speed = 150,
    spin_max = 340,
    spin_style = Enum.EasingStyle.Circular,
    resize = false,
    resize_speed = 150,
    resize_min = 5,
    resize_max = 22,
}

local _RunService9 = game:GetService('RunService')
local _UserInputService3 = game:GetService('UserInputService')
local _TweenService3 = game:GetService('TweenService')
local _CurrentCamera9 = workspace.CurrentCamera
local u527 = 0
local u528 = {
    crosshair = {},
    text = {
        Text1 = Drawing.new('Text'),
        Text2 = Drawing.new('Text'),
    },
}

u528.text.Text1.Size = 13
u528.text.Text1.Font = 2
u528.text.Text1.Outline = true
u528.text.Text1.Text = crosshair.firsttext
u528.text.Text1.Color = Color3.new(1, 1, 1)
u528.text.Text2.Size = 13
u528.text.Text2.Font = 2
u528.text.Text2.Outline = true
u528.text.Text2.Text = crosshair.secondtext

local _lines = crosshair.lines
local _width = crosshair.width

local function u538()
    local v531, v532, v533 = pairs(u528.crosshair)

    while true do
        local v534

        v533, v534 = v531(v532, v533)

        if v533 == nil then
            break
        end

        v534[1]:Remove()
        v534[2]:Remove()
    end

    u528.crosshair = {}

    for v535 = 1, crosshair.lines do
        local _Line6 = Drawing.new('Line')

        _Line6.Color = Color3.new(0, 0, 0)
        _Line6.Thickness = crosshair.width + 2
        _Line6.ZIndex = 1

        local _Line7 = Drawing.new('Line')

        _Line7.Color = crosshair.color
        _Line7.Thickness = crosshair.width
        _Line7.ZIndex = 2
        u528.crosshair[v535] = {_Line6, _Line7}
    end
end

u538()

function solve(p539, p540)
    return Vector2.new(math.sin(math.rad(p539)) * p540, math.cos(math.rad(p539)) * p540)
end

_RunService9.PostSimulation:Connect(function()
    local v541 = tick()

    if v541 - u527 > crosshair.refreshrate then
        u527 = v541

        if _lines ~= crosshair.lines or _width ~= crosshair.width then
            _lines = crosshair.lines
            _width = crosshair.width

            u538()
        end

        local v542 = crosshair.mode == 'Middle' and _CurrentCamera9.ViewportSize / 2 or (crosshair.mode == 'Mouse' and _UserInputService3:GetMouseLocation() or crosshair.position)
        local _Text1 = u528.text.Text1
        local _Text2 = u528.text.Text2

        _Text1.Visible = crosshair.enabled
        _Text2.Visible = crosshair.enabled

        if crosshair.enabled then
            local v545 = _Text1.TextBounds.X + _Text2.TextBounds.X

            _Text1.Position = v542 + Vector2.new(-v545 / 2, crosshair.radius + (crosshair.resize and crosshair.resize_max or crosshair.length) + 15)
            _Text2.Position = _Text1.Position + Vector2.new(_Text1.TextBounds.X)
            _Text2.Color = crosshair.color

            for v546 = 1, crosshair.lines do
                local v547 = u528.crosshair[v546][1]
                local v548 = u528.crosshair[v546][2]
                local v549 = (v546 - 1) * (360 / crosshair.lines)
                local _length = crosshair.length

                if crosshair.spin then
                    v549 = v549 + _TweenService3:GetValue(-v541 * crosshair.spin_speed % crosshair.spin_max / 360, crosshair.spin_style, Enum.EasingDirection.InOut) * 360
                end
                if crosshair.resize then
                    local v551 = tick() * crosshair.resize_speed % 180

                    _length = crosshair.resize_min + math.sin(math.rad(v551)) * crosshair.resize_max
                end

                v548.Visible = true
                v548.Color = crosshair.color
                v548.From = v542 + solve(v549, crosshair.radius)
                v548.To = v542 + solve(v549, crosshair.radius + _length)
                v548.Thickness = crosshair.width
                v547.Visible = true
                v547.From = v542 + solve(v549, crosshair.radius - 1)
                v547.To = v542 + solve(v549, crosshair.radius + _length + 1)
                v547.Thickness = crosshair.width + 1.5
            end
        else
            for v552 = 1, crosshair.lines do
                u528.crosshair[v552][1].Visible = false
                u528.crosshair[v552][2].Visible = false
            end
        end
    end
end)
_Cursor:AddToggle('Cursor', false, function(p553)
    crosshair.enabled = p553

    return crosshair
end)
_Cursor:AddToggle('Spin', false, function(p554)
    crosshair.spin = p554
end)

local _Visual = _MsicPlayer:CreateSector('Visual', 'left')

utility = utility or {}

local u556 = {
    Visuals = {
        SelfESP = {
            Trail = {
                InsideColor = Color3.fromRGB(255, 209, 220),
                OutsideColor = Color3.fromRGB(255, 209, 220),
                LifeTime = 5,
                Width = 0.08,
            },
        },
    },
}

function utility.trail_character(p557)
    local _LocalPlayer11 = game.Players.LocalPlayer
    local _HumanoidRootPart4 = (_LocalPlayer11.Character or _LocalPlayer11.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')

    if p557 then
        local _Part = Instance.new('Part', workspace)

        _Part.Name = 'TrailPart'
        _Part.Size = Vector3.new(0.1, 0.1, 0.1)
        _Part.Transparency = 1
        _Part.Anchored = true
        _Part.CanCollide = false
        _Part.CFrame = _HumanoidRootPart4.CFrame

        local _Trail = Instance.new('Trail', _Part)

        _Trail.Name = 'BlaBla'

        local _Attachment = Instance.new('Attachment', _Part)

        _Attachment.Position = Vector3.new(0, 1, 0)

        local _Attachment2 = Instance.new('Attachment', _Part)

        _Attachment2.Position = Vector3.new(0, -1, 0)
        _Trail.Attachment0 = _Attachment
        _Trail.Attachment1 = _Attachment2
        _Trail.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, u556.Visuals.SelfESP.Trail.InsideColor),
            ColorSequenceKeypoint.new(1, u556.Visuals.SelfESP.Trail.OutsideColor),
        })
        _Trail.Lifetime = u556.Visuals.SelfESP.Trail.LifeTime
        _Trail.Transparency = NumberSequence.new(0, 0)
        _Trail.LightEmission = 10
        _Trail.Brightness = 450
        _Trail.LightInfluence = 10
        _Trail.WidthScale = NumberSequence.new(u556.Visuals.SelfESP.Trail.Width)

        game:GetService('RunService').RenderStepped:Connect(function()
            if _HumanoidRootPart4 then
                _Part.CFrame = _HumanoidRootPart4.CFrame
            end
        end)
        _LocalPlayer11.CharacterRemoving:Connect(function()
            _Part:Destroy()
        end)
    else
        local v564, v565, v566 = ipairs(workspace:GetChildren())

        while true do
            local v567

            v566, v567 = v564(v565, v566)

            if v566 == nil then
                break
            end
            if v567:IsA('Part') and v567.Name == 'TrailPart' then
                v567:Destroy()
            end
        end
    end
end

_Visual:AddToggle('Trail', false, function(p568)
    utility.trail_character(p568)
end)

local u569 = Color3.fromRGB(255, 0, 0)
local u570 = Color3.fromRGB(192, 192, 192)
local u571 = false

local function u576()
    while u571 do
        local v572, v573, v574 = pairs(game.Players.LocalPlayer.Character:GetChildren())

        while true do
            local v575

            v574, v575 = v572(v573, v574)

            if v574 == nil then
                break
            end
            if v575:IsA('MeshPart') or v575:IsA('Part') then
                v575.Material = Enum.Material.ForceField

                if v575.Color ~= u569 then
                    v575.Color = u569
                else
                    v575.Color = u570
                end
            end
        end

        wait(1)
    end
end

_Visual:AddToggle('Visual Character', false, function(p577)
    u571 = p577

    if u571 then
        spawn(u576)
    else
        local v578, v579, v580 = pairs(game.Players.LocalPlayer.Character:GetChildren())

        while true do
            local v581

            v580, v581 = v578(v579, v580)

            if v580 == nil then
                break
            end
            if v581:IsA('MeshPart') or v581:IsA('Part') then
                v581.Color = Color3.new(1, 1, 1)
                v581.Material = Enum.Material.Plastic
            end
        end
    end
end)
_Visual:AddButton('Shader', function()
    local _Sound28 = Instance.new('Sound')

    _Sound28.SoundId = 'rbxassetid://5828817939'
    _Sound28.Parent = game:GetService('SoundService')

    _Sound28:Play()

    local v583, v584, v585 = ipairs(game.Workspace:GetDescendants())

    local function v587(p586)
        return ({
            [Color3.new(1, 0, 0)] = Color3.new(1, 0, 0),
            [Color3.new(0, 1, 0)] = Color3.new(0, 1, 0),
            [Color3.new(0, 0, 1)] = Color3.new(0, 0, 1),
            [Color3.new(1, 0.5, 0)] = Color3.new(1, 0.5, 0),
            [Color3.new(1, 1, 0)] = Color3.new(1, 1, 0),
            [Color3.new(0.5, 0, 1)] = Color3.new(0.5, 0, 1),
            [Color3.new(1, 0.75, 0.8)] = Color3.new(1, 0.75, 0.8),
            [Color3.new(0, 1, 1)] = Color3.new(0, 1, 1),
            [Color3.new(1, 0.5, 0.5)] = Color3.new(1, 0.5, 0.5),
        })[p586] or Color3.new(1, 1, 1)
    end

    while true do
        local v588

        v585, v588 = v583(v584, v585)

        if v585 == nil then
            break
        end
        if v588:IsA('BasePart') then
            v588.Color = v587(v588.Color)
        end
    end
end)
_Visual:AddButton('RTX Shader', function()
    local _Sound29 = Instance.new('Sound')

    _Sound29.SoundId = 'rbxassetid://5828817939'
    _Sound29.Parent = game:GetService('SoundService')

    _Sound29:Play()
    loadstring(game:HttpGet('https://pastefy.app/xXkUxA0P/raw', true))()
end)

local _Resolution = _MsicPlayer:CreateSector('Resolution', 'left')

_Resolution:AddButton('Stretch res', function()
    local _Sound30 = Instance.new('Sound')

    _Sound30.SoundId = 'rbxassetid://5828817939'
    _Sound30.Parent = game:GetService('SoundService')

    _Sound30:Play()

    getgenv().Resolution = {
        ['.gg/scripters'] = 0.65,
    }

    local _CurrentCamera10 = workspace.CurrentCamera

    if getgenv().gg_scripters == nil then
        game:GetService('RunService').RenderStepped:Connect(function()
            _CurrentCamera10.CFrame = _CurrentCamera10.CFrame * CFrame.new(0, 0, 0, 1, 0, 0, 0, getgenv().Resolution['.gg/scripters'], 0, 0, 0, 1)
        end)
    end

    getgenv().gg_scripters = 'Aori0001'
end)
_Resolution:AddButton('Strech res #2', function()
    local _Sound31 = Instance.new('Sound')

    _Sound31.SoundId = 'rbxassetid://5828817939'
    _Sound31.Parent = game:GetService('SoundService')

    _Sound31:Play()

    local u594 = {
        enabled = true,
        horizontal_stretch = 100,
        vertical_stretch = 50,
    }
    local _CurrentCamera11 = game:GetService('Workspace').CurrentCamera

    game:GetService('RunService').RenderStepped:Connect(function()
        if u594.enabled then
            local _CFrame = _CurrentCamera11.CFrame

            if _CFrame ~= originalCameraCFrame then
                local v597, v598, v599, v600, v601, v602, v603, v604, v605, v606, v607, v608 = _CFrame:GetComponents()

                _CurrentCamera11.CFrame = CFrame.new(v597, v598, v599, v600 * u594.horizontal_stretch / 100, v601 * u594.vertical_stretch / 100, v602, v603, v604 * u594.vertical_stretch / 100, v605, v606 * u594.horizontal_stretch / 100, v607 * u594.vertical_stretch / 100, v608)
            end
        end
    end)
end)
