
local u1 = getgenv and getgenv() or (_G or shared)
local u2 = nil

pcall(function()
    u2 = identifyexecutor()
end)

if game:GetService('CoreGui'):FindFirstChild('InputPcToMobile') then
    pcall(function()
        game:GetService('CoreGui'):FindFirstChild('InputPcToMobile'):Destroy()
    end)
end
if not game:GetService('CoreGui'):FindFirstChild('Neu') then
    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Parent = game:GetService('CoreGui')
    _ScreenGui.IgnoreGuiInset = true
    u1.Neu = _ScreenGui
end

local u4 = {
    Main = {
        Main = {
            NoCDPrompt = false,
            NoFallDMG = false,
        },
        Players = {
            Noclip = false,
            Float = false,
            FlySpeed = 1,
            Fly = false,
            WalkSpeed = 20,
            WalkSpeedToggle = false,
            JumpPower = 50,
            JumpPowerToggle = false,
            MaxFPSCap = 60,
        },
    },
}
local _Workspace = game:GetService('Workspace')
local _Players = game:GetService('Players')

game:GetService('Lighting')
game:GetService('CoreGui')

local _RunService = game:GetService('RunService')

game:GetService('ReplicatedStorage')
game:GetService('VirtualUser')
game:GetService('TeleportService')
game:GetService('TweenService')

local _LocalPlayer = _Players.LocalPlayer

_LocalPlayer:WaitForChild('PlayerGui')

local _Backpack = _LocalPlayer.Backpack
local _Character = _LocalPlayer.Character
local _Camera = _Workspace:WaitForChild('Camera')

_Workspace:WaitForChild('GameAI', 3)

WC = nil
setc = setclipboard or toclipboard
tos = tostring
tablein = table.insert
tablecl = table.clear
print = print
tk = task
tspawn = tk.spawn
twait = tk.wait
tdelay = task.delay
wait = wait
FindFirstChild = game.FindFirstChild
Vec3 = Vector3.new
CF = CFrame.new
str = string
strgsub = str.gsub
strfind = str.find
pir = pairs
IsA = game.IsA
pcal = pcall
FindFirstChildOfClass = game.FindFirstChildOfClass
GetAttribute = game.GetAttribute
SetAttribute = game.SetAttribute
Instancen = Instance.new
tick = tick
delay = delay
SetPrimaryPartCFrame = _Workspace.SetPrimaryPartCFrame
GetPivot = _Workspace.GetPivot
GetDescendants = game.GetDescendants
GetChildren = game.GetChildren
FindFirstAncestorWhichIsA = game.FindFirstAncestorWhichIsA
FindFirstChildWhichIsA = game.FindFirstChildWhichIsA

local u12 = {
    F = 0,
    B = 0,
    L = 0,
    R = 0,
    Q = 0,
    E = 0,
}

FLYING = false
speedofthevfly = 1
speedofthefly = 1

local u13 = _LocalPlayer:GetMouse()
local _ScreenGui2 = Instancen('ScreenGui')

_ScreenGui2.Parent = game:GetService('CoreGui')
_ScreenGui2.Name = 'InputPcToMobile'

local u15 = UDim2.new(0.05, 0, 0.05, 0)

local function v20(p16, p17)
    local _TextButton = Instancen('TextButton')

    _TextButton.Parent = _ScreenGui2
    _TextButton.Name = p16
    _TextButton.Text = p16
    _TextButton.Size = u15
    _TextButton.Position = p17
    _TextButton.BackgroundColor3 = Color3.new(0.5, 0.5, 0.5)

    local u19 = false

    _TextButton.MouseButton1Down:Connect(function()
        u19 = true

        if p16 ~= 'W' then
            if p16 ~= 'S' then
                if p16 ~= 'A' then
                    if p16 == 'D' then
                        u12.R = u4.Main.Players.FlySpeed
                    end
                else
                    u12.L = -u4.Main.Players.FlySpeed
                end
            else
                u12.B = -u4.Main.Players.FlySpeed
            end
        else
            u12.F = u4.Main.Players.FlySpeed
        end
    end)
    _TextButton.MouseButton1Up:Connect(function()
        u19 = false

        if p16 ~= 'W' then
            if p16 ~= 'S' then
                if p16 ~= 'A' then
                    if p16 == 'D' then
                        u12.R = 0
                    end
                else
                    u12.L = 0
                end
            else
                u12.B = 0
            end
        else
            u12.F = 0
        end
    end)
end

v20('W', UDim2.new(0.05, 0, 0.1, 0))
v20('A', UDim2.new(0, 0, 0.2, 0))
v20('S', UDim2.new(0.05, 0, 0.3, 0))
v20('D', UDim2.new(0.1, 0, 0.2, 0))

TTJYMobileIn = game:GetService('CoreGui'):WaitForChild('InputPcToMobile')
PlaceId = game.PlaceId
GameId = game.GameId

function dist(p21)
    return _LocalPlayer:DistanceFromCharacter(p21)
end
function Tp2(p22, p23)
    if FindFirstChild(_Character, 'HumanoidRootPart') then
        _Character.HumanoidRootPart.CFrame = p22
    end

    twait(p23)
end
function Tp(p24, p25, p26, p27)
    if FindFirstChild(_Character, 'HumanoidRootPart') then
        _Character.HumanoidRootPart.CFrame = CF(p24, p25, p26)
    end

    twait(p27)
end

if u2 == 'Solara' then
    function FProximityPrompt()
        local u28 = {Prompts = {}}
        local _CurrentCamera = workspace.CurrentCamera
        local _Part = Instance.new('Part')

        _Part.Anchored = true
        _Part.CanTouch = false
        _Part.CanCollide = false
        _Part.CanQuery = false
        _Part.CastShadow = false
        _Part.Size = Vector3.new(0.01, 0.01, 0.01)
        _Part.Parent = workspace
        _Part.Name = 'Regisiter'
        _Part.Transparency = 1

        function u28.fireprompt(p31, ...)
            if not u28[p31] then
                u28[p31] = {
                    HoldDuration = p31.HoldDuration,
                    MaxActivationDistance = p31.MaxActivationDistance,
                    RequiresLineOfSight = p31.RequiresLineOfSight,
                    Parent = p31.Parent,
                }
            end

            local function v36()
                _Part.CFrame = _CurrentCamera.CFrame * CFrame.new(0, 0, -4)
                p31.HoldDuration = -5
                p31.MaxActivationDistance = 250
                p31.Enabled = true
                p31.RequiresLineOfSight = false
                p31.Parent = _Part

                local u32 = task.spawn(function()
                    while true do
                        twait(1.1111111111111111e-7)

                        _Part.CFrame = _CurrentCamera.CFrame * CFrame.new(0, 0, -4)

                        p31:InputHoldBegin()
                        game:GetService('RunService').RenderStepped:Wait()

                        _Part.CFrame = _CurrentCamera.CFrame * CFrame.new(0, 0, -4)

                        p31:InputHoldEnd()
                    end
                end)

                p31.Triggered:Wait()

                repeat
                    twait()

                    local v33, v34 = pcal(function()
                        task.cancel(u32)
                    end)

                    WDAJDUWAY2waWDW = v34
                    KAWKWDKDK = v33
                until KAWKWDKDK

                local v35 = u28[p31]

                p31.HoldDuration = v35.HoldDuration
                p31.MaxActivationDistance = v35.MaxActivationDistance
                p31.RequiresLineOfSight = v35.RequiresLineOfSight
                p31.Parent = v35.Parent
            end

            local v37 = {...}

            if typeof(v37[1]) == 'number' then
                for _ = 1, v37[1]do
                    v36()
                end
            end
        end

        return u28
    end

    u1.fireproximityprompt = FProximityPrompt().fireprompt
end
if u1.ESPT == nil then
    u1.ESPT = {}
end

function ESP(p38, p39, p40)
    local _BoxHandleAdornment = Instance.new('BoxHandleAdornment')

    _BoxHandleAdornment.Color3 = p39
    _BoxHandleAdornment.AlwaysOnTop = true
    _BoxHandleAdornment.Size = p40
    _BoxHandleAdornment.Transparency = 0.5
    _BoxHandleAdornment.Adornee = p38
    _BoxHandleAdornment.ZIndex = 1
    _BoxHandleAdornment.AdornCullingMode = Enum.AdornCullingMode.Never
    _BoxHandleAdornment.Parent = p38

    table.insert(u1.ESPT, p38)
end
function ClearESP()
    local v42, v43, v44 = pir(u1.ESPT)

    while true do
        local v45

        v44, v45 = v42(v43, v44)

        if v44 == nil then
            break
        end
        if FindFirstChild(v45, 'BoxHandleAdornment') then
            v45.BoxHandleAdornment:Destroy(true)
        end
    end
end

local _VirtualInputManager = game:GetService('VirtualInputManager')

function keyPress(p47, p48)
    _VirtualInputManager:SendKeyEvent(p48, p47, false, game)
end

local v49 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Yumiara/Python/refs/heads/main/Ui.lua'))()

v49.Notification()

local u50 = v49.new({
    Title = 'SCP 3008',
    Description = 'By Neuron X',
    Keybind = Enum.KeyCode.Y,
    Logo = 'http://www.roblox.com/asset/?id=80055499055359',
})
local v51 = u50
local v52 = u50.NewTab(v51, {
    Title = 'Main',
    Description = 'Main section',
    Icon = '',
})

v52:NewSection({
    Title = 'Features',
    Icon = 'rbxassetid://7743869054',
    Position = 'Right',
}):NewToggle({
    Title = 'Disable fall damage',
    Default = u4.Main.Main.NoFallDMG,
    Callback = function(p53)
        u4.Main.Main.NoFallDMG = p53

        if p53 then
            _LocalPlayer.Character.FallDamage.Enabled = false
        else
            _LocalPlayer.Character.FallDamage.Enabled = true
        end
    end,
})

local v54 = v52:NewSection({
    Title = 'ESP',
    Icon = 'rbxassetid://7743869054',
    Position = 'Right',
})

v54:NewButton({
    Title = 'Clear All ESP',
    Callback = function()
        ClearESP()
    end,
})
v54:NewButton({
    Title = 'ESP Items',
    Callback = function()
        local v55, v56, v57 = pir(GetChildren(_Workspace.GameObjects.Physical.Items))

        while true do
            local v58

            v57, v58 = v55(v56, v57)

            if v57 == nil then
                break
            end
            if v58 then
                ESP(v58, Color3.fromRGB(0, 255, 0), Vec3(2, 2, 2))
            end
        end
    end,
})
v54:NewButton({
    Title = 'ESP Items 2 (Lag)',
    Callback = function()
        local v59, v60, v61 = pir(GetDescendants(_Workspace.GameObjects.Physical.Map.Floor))

        while true do
            local v62

            v61, v62 = v59(v60, v61)

            if v61 == nil then
                break
            end
            if v62.Name == 'Root' and IsA(v62.Parent, 'Model') then
                ESP(v62.Parent, Color3.fromRGB(0, 255, 0), Vec3(2, 2, 2))
            end
        end
    end,
})
v54:NewButton({
    Title = 'ESP Employer',
    Callback = function()
        local v63, v64, v65 = pir(GetChildren(_Workspace.GameObjects.Physical.Employees))

        while true do
            local v66

            v65, v66 = v63(v64, v65)

            if v65 == nil then
                break
            end
            if v66 then
                ESP(v66, Color3.fromRGB(255, 0, 0), Vec3(5, 5, 5))
            end
        end
    end,
})
v52:NewSection({
    Title = 'Prompt',
    Icon = 'rbxassetid://7743869054',
    Position = 'Right',
}):NewToggle({
    Title = 'Instant press',
    Default = u4.Main.Main.NoCDPrompt,
    Callback = function(p67)
        u4.Main.Main.NoCDPrompt = p67
    end,
})

local v68 = v52:NewSection({
    Title = 'Waypoint',
    Icon = 'rbxassetid://7743869054',
    Position = 'Right',
})

CFTable = {}
CurrentName = 'Home'
SelectedWaypoint = nil

v68:NewTextbox({
    Title = 'Waypoint Name',
    Default = 'Home',
    FileType = '',
    Callback = function(p69)
        CurrentName = p69
    end,
})
v68:NewButton({
    Title = 'Add Waypoint',
    Callback = function()
        CFTable[CurrentName] = _LocalPlayer.Character.HumanoidRootPart.CFrame
    end,
})

SWW = v68:NewDropdown({
    Title = 'Select Waypoint',
    Data = {
        'nil',
    },
    Default = 'nil',
    Callback = function(p70)
        SelectedWaypoint = CFTable[p70]
    end,
})

v68:NewButton({
    Title = 'Refresh Waypoint',
    Callback = function()
        NewCFTable = {}

        local v71, v72, v73 = pir(CFTable)

        while true do
            local v74

            v73, v74 = v71(v72, v73)

            if v73 == nil then
                break
            end

            tablein(NewCFTable, v73)
            warn(v73)
            twait()
        end

        SWW.Set(NewCFTable)
    end,
})
v68:NewButton({
    Title = 'Teleport',
    Callback = function()
        _LocalPlayer.Character.HumanoidRootPart.CFrame = SelectedWaypoint
    end,
})

local v75 = v52:NewSection({
    Title = 'UI',
    Icon = 'rbxassetid://7743869054',
    Position = 'Right',
})

v75:NewKeybind({
    Title = 'Hide/Show Keybind',
    Default = Enum.KeyCode.Y,
    Callback = function(p76)
        u50.Keybind = p76
    end,
})
v75:NewToggle({
    Title = 'Mobile Fly Button (Show/Hide)',
    Default = false,
    Callback = function(p77)
        if p77 then
            TTJYMobileIn.W.Visible = true
            TTJYMobileIn.A.Visible = true
            TTJYMobileIn.S.Visible = true
            TTJYMobileIn.D.Visible = true
        else
            TTJYMobileIn.W.Visible = false
            TTJYMobileIn.A.Visible = false
            TTJYMobileIn.S.Visible = false
            TTJYMobileIn.D.Visible = false
        end
    end,
})

TTJYMobileIn.W.Visible = false
TTJYMobileIn.A.Visible = false
TTJYMobileIn.S.Visible = false
TTJYMobileIn.D.Visible = false

v75:NewToggle({
    Title = 'Mobile Fly Button (Up/Down)',
    Default = false,
    Callback = function(p78)
        if p78 then
            TTJYMobileIn.W.Position = UDim2.new(0.05, 0, 0.7, 0)
            TTJYMobileIn.A.Position = UDim2.new(0, 0, 0.8, 0)
            TTJYMobileIn.S.Position = UDim2.new(0.05, 0, 0.9, 0)
            TTJYMobileIn.D.Position = UDim2.new(0.1, 0, 0.8, 0)
        else
            TTJYMobileIn.W.Position = UDim2.new(0.05, 0, 0.1, 0)
            TTJYMobileIn.A.Position = UDim2.new(0, 0, 0.2, 0)
            TTJYMobileIn.S.Position = UDim2.new(0.05, 0, 0.3, 0)
            TTJYMobileIn.D.Position = UDim2.new(0.1, 0, 0.2, 0)
        end
    end,
})
v75:NewToggle({
    Title = 'Mobile Fly Button (Big/Small)',
    Default = false,
    Callback = function(p79)
        if p79 then
            TTJYMobileIn.W.Size = UDim2.new(0.05, 0, 0.05, 0)
            TTJYMobileIn.A.Size = UDim2.new(0.05, 0, 0.05, 0)
            TTJYMobileIn.S.Size = UDim2.new(0.05, 0, 0.05, 0)
            TTJYMobileIn.D.Size = UDim2.new(0.05, 0, 0.05, 0)
        else
            TTJYMobileIn.W.Size = UDim2.new(0.1, 0, 0.1, 0)
            TTJYMobileIn.A.Size = UDim2.new(0.1, 0, 0.1, 0)
            TTJYMobileIn.S.Size = UDim2.new(0.1, 0, 0.1, 0)
            TTJYMobileIn.D.Size = UDim2.new(0.1, 0, 0.1, 0)
        end
    end,
})

local v80 = v52:NewSection({
    Title = 'Player',
    Icon = 'rbxassetid://7743869054',
    Position = 'Left',
})

v80:NewToggle({
    Title = 'Noclip',
    Default = u4.Main.Players.Noclip,
    Callback = function(p81)
        u4.Main.Players.Noclip = p81
    end,
})
v80:NewButton({
    Title = 'Full Bright (Toggle)',
    Callback = function(_)
        if not u1.FullBrightExecuted then
            u1.FullBrightEnabled = false

            local v82 = u1
            local v83 = {
                Brightness = game:GetService('Lighting').Brightness,
                ClockTime = game:GetService('Lighting').ClockTime,
                FogEnd = game:GetService('Lighting').FogEnd,
                GlobalShadows = game:GetService('Lighting').GlobalShadows,
                Ambient = game:GetService('Lighting').Ambient,
            }

            v82.NormalLightingSettings = v83

            game:GetService('Lighting'):GetPropertyChangedSignal('Brightness'):Connect(function()
                if game:GetService('Lighting').Brightness ~= 1 and game:GetService('Lighting').Brightness ~= u1.NormalLightingSettings.Brightness then
                    u1.NormalLightingSettings.Brightness = game:GetService('Lighting').Brightness

                    if not u1.FullBrightEnabled then
                        repeat
                            wait()
                        until u1.FullBrightEnabled
                    end

                    game:GetService('Lighting').Brightness = 1
                end
            end)
            game:GetService('Lighting'):GetPropertyChangedSignal('ClockTime'):Connect(function()
                if game:GetService('Lighting').ClockTime ~= 12 and game:GetService('Lighting').ClockTime ~= u1.NormalLightingSettings.ClockTime then
                    u1.NormalLightingSettings.ClockTime = game:GetService('Lighting').ClockTime

                    if not u1.FullBrightEnabled then
                        repeat
                            wait()
                        until u1.FullBrightEnabled
                    end

                    game:GetService('Lighting').ClockTime = 12
                end
            end)
            game:GetService('Lighting'):GetPropertyChangedSignal('FogEnd'):Connect(function()
                if game:GetService('Lighting').FogEnd ~= 786543 and game:GetService('Lighting').FogEnd ~= u1.NormalLightingSettings.FogEnd then
                    u1.NormalLightingSettings.FogEnd = game:GetService('Lighting').FogEnd

                    if not u1.FullBrightEnabled then
                        repeat
                            wait()
                        until u1.FullBrightEnabled
                    end

                    game:GetService('Lighting').FogEnd = 786543
                end
            end)
            game:GetService('Lighting'):GetPropertyChangedSignal('GlobalShadows'):Connect(function()
                if game:GetService('Lighting').GlobalShadows ~= false and game:GetService('Lighting').GlobalShadows ~= u1.NormalLightingSettings.GlobalShadows then
                    u1.NormalLightingSettings.GlobalShadows = game:GetService('Lighting').GlobalShadows

                    if not u1.FullBrightEnabled then
                        repeat
                            wait()
                        until u1.FullBrightEnabled
                    end

                    game:GetService('Lighting').GlobalShadows = false
                end
            end)
            game:GetService('Lighting'):GetPropertyChangedSignal('Ambient'):Connect(function()
                if game:GetService('Lighting').Ambient ~= Color3.fromRGB(178, 178, 178) and game:GetService('Lighting').Ambient ~= u1.NormalLightingSettings.Ambient then
                    u1.NormalLightingSettings.Ambient = game:GetService('Lighting').Ambient

                    if not u1.FullBrightEnabled then
                        repeat
                            wait()
                        until u1.FullBrightEnabled
                    end

                    game:GetService('Lighting').Ambient = Color3.fromRGB(178, 178, 178)
                end
            end)

            game:GetService('Lighting').Brightness = 1
            game:GetService('Lighting').ClockTime = 12
            game:GetService('Lighting').FogEnd = 786543
            game:GetService('Lighting').GlobalShadows = false
            game:GetService('Lighting').Ambient = Color3.fromRGB(178, 178, 178)

            local u84 = true

            spawn(function()
                repeat
                    wait()
                until u1.FullBrightEnabled

                while wait() do
                    if u1.FullBrightEnabled ~= u84 then
                        if u1.FullBrightEnabled then
                            game:GetService('Lighting').Brightness = 1
                            game:GetService('Lighting').ClockTime = 12
                            game:GetService('Lighting').FogEnd = 786543
                            game:GetService('Lighting').GlobalShadows = false
                            game:GetService('Lighting').Ambient = Color3.fromRGB(178, 178, 178)
                        else
                            game:GetService('Lighting').Brightness = u1.NormalLightingSettings.Brightness
                            game:GetService('Lighting').ClockTime = u1.NormalLightingSettings.ClockTime
                            game:GetService('Lighting').FogEnd = u1.NormalLightingSettings.FogEnd
                            game:GetService('Lighting').GlobalShadows = u1.NormalLightingSettings.GlobalShadows
                            game:GetService('Lighting').Ambient = u1.NormalLightingSettings.Ambient
                        end

                        u84 = not u84
                    end
                end
            end)
        end

        u1.FullBrightExecuted = true
        u1.FullBrightEnabled = not u1.FullBrightEnabled
    end,
})
v80:NewToggle({
    Title = 'Float',
    Default = u4.Main.Players.Float,
    Callback = function(p85)
        u4.Main.Players.Float = p85
    end,
})
v80:NewSlider({
    Title = 'WalkSpeed',
    Min = 1,
    Max = 300,
    Default = u4.Main.Players.WalkSpeed,
    Callback = function(p86)
        u4.Main.Players.WalkSpeed = p86
    end,
})
v80:NewToggle({
    Title = 'Toggle WalkSpeed',
    Default = u4.Main.Players.WalkSpeedToggle,
    Callback = function(p87)
        u4.Main.Players.WalkSpeedToggle = p87

        if not p87 and WC ~= nil then
            WC:Disconnect()

            WC = nil
        end
    end,
})
v80:NewSlider({
    Title = 'JumpPower',
    Min = 1,
    Max = 300,
    Default = u4.Main.Players.JumpPower,
    Callback = function(p88)
        u4.Main.Players.JumpPower = p88
    end,
})
v80:NewToggle({
    Title = 'Toggle JumpPower',
    Default = u4.Main.Players.JumpPowerToggle,
    Callback = function(p89)
        u4.Main.Players.JumpPowerToggle = p89
    end,
})
v80:NewSlider({
    Title = 'Fly Speed',
    Min = 1,
    Max = 10,
    Default = u4.Main.Players.FlySpeed,
    Callback = function(p90)
        u4.Main.Players.FlySpeed = p90
    end,
})
v80:NewToggle({
    Title = 'Fly',
    Default = false,
    Callback = function(p91)
        u4.Main.Players.Fly = p91
        FLYING = p91

        local _, _ = pcall(function()
            local _HumanoidRootPart = _Character.HumanoidRootPart
            local u93 = 0

            function FLY()
                local _BodyGyro = Instancen('BodyGyro', _HumanoidRootPart)
                local _BodyVelocity = Instancen('BodyVelocity', _HumanoidRootPart)

                _BodyGyro.P = 90000
                _BodyGyro.maxTorque = Vec3(9000000000, 9000000000, 9000000000)
                _BodyGyro.cframe = _HumanoidRootPart.CFrame
                _BodyVelocity.velocity = Vec3(0, 0, 0)
                _BodyVelocity.maxForce = Vec3(9000000000, 9000000000, 9000000000)

                spawn(function()
                    while FLYING do
                        if u12.L + u12.R ~= 0 or (u12.F + u12.B ~= 0 or u12.Q + u12.E ~= 0) then
                            u93 = 50
                        elseif u12.L + u12.R == 0 and (u12.F + u12.B == 0 and (u12.Q + u12.E == 0 and u93 ~= 0)) then
                            u93 = 0
                        end
                        if u12.L + u12.R ~= 0 or (u12.F + u12.B ~= 0 or u12.Q + u12.E ~= 0) then
                            _BodyVelocity.velocity = (_Camera.CoordinateFrame.lookVector * (u12.F + u12.B) + _Camera.CoordinateFrame * CF(u12.L + u12.R, (u12.F + u12.B + u12.Q + u12.E) * 0.2, 0).p - _Camera.CoordinateFrame.p) * u93
                        else
                            _BodyVelocity.velocity = Vec3(0, 0, 0)
                        end

                        _BodyGyro.cframe = _Camera.CoordinateFrame

                        wait()
                    end

                    u12 = {
                        F = 0,
                        B = 0,
                        L = 0,
                        R = 0,
                        Q = 0,
                        E = 0,
                    }
                    u93 = 0

                    _BodyGyro:Destroy()
                    _BodyVelocity:Destroy()

                    _Character.Humanoid.PlatformStand = false
                end)
            end

            u13.KeyDown:connect(function(p96)
                if p96:lower() ~= 'w' then
                    if p96:lower() ~= 's' then
                        if p96:lower() ~= 'a' then
                            if p96:lower() ~= 'd' then
                                if p96:lower() ~= 'y' then
                                    if p96:lower() == 't' then
                                        if vfly then
                                            u12.E = -u4.Main.Players.FlySpeed * 2
                                        else
                                            u12.E = -u4.Main.Players.FlySpeed * 2
                                        end
                                    end
                                elseif vfly then
                                    u12.Q = u4.Main.Players.FlySpeed * 2
                                else
                                    u12.Q = u4.Main.Players.FlySpeed * 2
                                end
                            elseif vfly then
                                u12.R = u4.Main.Players.FlySpeed
                            else
                                u12.R = u4.Main.Players.FlySpeed
                            end
                        elseif vfly then
                            u12.L = -u4.Main.Players.FlySpeed
                        else
                            u12.L = -u4.Main.Players.FlySpeed
                        end
                    elseif vfly then
                        u12.B = -u4.Main.Players.FlySpeed
                    else
                        u12.B = -u4.Main.Players.FlySpeed
                    end
                elseif vfly then
                    u12.F = u4.Main.Players.FlySpeed
                else
                    u12.F = u4.Main.Players.FlySpeed
                end
            end)
            u13.KeyUp:connect(function(p97)
                if p97:lower() ~= 'w' then
                    if p97:lower() ~= 's' then
                        if p97:lower() ~= 'a' then
                            if p97:lower() ~= 'd' then
                                if p97:lower() ~= 'y' then
                                    if p97:lower() == 't' then
                                        u12.E = 0
                                    end
                                else
                                    u12.Q = 0
                                end
                            else
                                u12.R = 0
                            end
                        else
                            u12.L = 0
                        end
                    else
                        u12.B = 0
                    end
                else
                    u12.F = 0
                end
            end)
            FLY()
        end)
    end,
})
v80:NewSlider({
    Title = 'Max FPS Cap',
    Min = 1,
    Max = 360,
    Default = u4.Main.Players.MaxFPSCap,
    Callback = function(p98)
        u4.Main.Players.MaxFPSCap = p98

        setfpscap(p98)
    end,
})

if not u1.DisableSystem then
    SystemConnection1 = _RunService.Stepped:Connect(function()
        _LocalPlayer = _Players.LocalPlayer
        _Character = _LocalPlayer.Character
        _Backpack = _LocalPlayer.Backpack

        if u4.Main.Players.Noclip then
            local v99, v100, v101 = pir(GetDescendants(_Character))

            while true do
                local v102

                v101, v102 = v99(v100, v101)

                if v101 == nil then
                    break
                end
                if IsA(v102, 'BasePart') then
                    v102.CanCollide = false
                end
            end
        end
    end)

    if FindFirstChild(_Workspace, 'selcRootX') then
        FindFirstChild(_Workspace, 'selcRootX')
    else
        local _Part2 = Instancen('Part')

        _Part2.Size = Vec3(2, 0.2, 1.5)
        _Part2.Material = Enum.Material.Grass
        _Part2.Anchored = true
        _Part2.Transparency = 1
        _Part2.Parent = _Workspace
        _Part2.Name = 'selcRootX'
    end

    twait()

    SystemConnection2 = _RunService.RenderStepped:Connect(function()
        if not UFPart then
            UFPart = FindFirstChild(_Workspace, 'selcRootX')
        end

        local v104 = _Character

        if v104 then
            v104 = FindFirstChild(_Character, 'HumanoidRootPart')
        end
        if UFPart and (v104 and (u4.Main.Players.Float or ForceFloat)) and not NoFloat then
            UFPart.CFrame = v104.CFrame * CF(0, -3.1, 0)
        else
            UFPart.CFrame = CF(0, -10000, 0)
        end
        if u4.Main.Players.JumpPowerToggle and (_Character and FindFirstChild(_Character, 'Humanoid')) then
            _Character.Humanoid.JumpPower = u4.Main.Players.JumpPower
        end
        if u4.Main.Players.WalkSpeedToggle and (_Character and FindFirstChild(_Character, 'Humanoid')) then
            _Character.Humanoid.WalkSpeed = u4.Main.Players.WalkSpeed

            if WC == nil then
                WC = _Character.Humanoid:GetPropertyChangedSignal('WalkSpeed'):Connect(function()
                    _Character.Humanoid.WalkSpeed = u4.Main.Players.WalkSpeed
                end)
            end
        end
    end)

    tspawn(function()
        while wait() do
            if u1.NewNeu then
                SystemConnection1:Disconnect()

                SystemConnection1 = nil

                SystemConnection2:Disconnect()

                SystemConnection2 = nil

                if WC ~= nil then
                    WC:Disconnect()

                    WC = nil
                end

                warn('System Stack Destroy')

                break
            end
        end
    end)
    game:GetService('ProximityPromptService').PromptShown:Connect(function(p105)
        if u4.Main.Main.NoCDPrompt then
            p105.HoldDuration = 0
            p105.RequiresLineOfSight = false
        end
    end)
end
