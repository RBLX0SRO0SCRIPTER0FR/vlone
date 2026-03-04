
getgenv().SilentKeyy = 'q'
getgenv().PredictionAmmount = 0.137

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/imagoodpersond/puppyware/main/lib'))()
local _Notify = loadstring(game:HttpGet('https://raw.githubusercontent.com/imagoodpersond/puppyware/main/notify'))().Notify
local v4 = setmetatable({}, {
    __index = function(_, p3)
        return game:GetService(p3)
    end,
})
local _ = v4.RunService
local _LocalPlayer = v4.Players.LocalPlayer
local v6 = _LocalPlayer

_LocalPlayer.GetMouse(v6)

local _CurrentCamera = workspace.CurrentCamera
local _ = v4.UserInputService
local _ = table.unpack
local u8 = v4.GuiService:GetGuiInset()
local _ = table.insert
local _ = v4.NetworkClient
local _ = v4.StarterGui
local _ = v4.TweenService
local _ = v4.ReplicatedStorage
local _ = v4.HttpService
local _ = v4.Lighting

makefolder('puppywarereborn')

local u9 = {
    SilentAim = {
        Enabled = false,
        UseFOV = false,
        ShowFOV = false,
        FOVColor = Color3.new(0.603921, 0.011764, 1),
        DOTColor = Color3.fromRGB(0, 71, 212),
        WallCheck = false,
        KnockedCheck = false,
        PingPred1 = false,
        PingPred2 = false,
        GrabbedCheck = false,
        ShowHitbox = false,
        NotificationMode = false,
        AirShotMode = false,
        UseNearestDistance = false,
        RandomHitbox = false,
        Hitboxes = 'HumanoidRootPart',
        Selected = nil,
    },
    SilentAimSettings = {
        MovementPrediction = false,
        MovementPredictionAmount = getgenv().PredictionAmmount,
        HitChance = false,
        HitChanceAmount = {
            HitPercent = 100,
            NotHitPercent = 0,
        },
    },
    Aimbot = {
        Enabled = false,
        Prediction = false,
        Hitboxes = 'HumanoidRootPart',
    },
    AimbotSettings = {
        Mode = 'Camera',
        Smoothness = false,
        SmoothnessAmmount = 0.0334,
        PredictionVelocity = 10,
    },
    AntiAim = {
        Enabled = false,
        Desync = false,
        Legit = false,
        FPSUnlocked = false,
        LegitAAKey = Enum.KeyCode.Z,
        DesyncValues = {
            Velocity = -100,
            CFrame = -100,
        },
    },
    BackTracking = {Enabled = false},
    AutoPeak = {
        Enabled = false,
        APKey = Enum.KeyCode.N,
    },
    AutoClicker = {
        Enabled = false,
        Keybind = Enum.KeyCode.B,
    },
    Misc = {
        CFrameSpeed = {
            Enabled = false,
            Bhop = false,
            Keybind = Enum.KeyCode.V,
            Speed = 1,
        },
        Strafe = false,
        Antislow = false,
    },
    FOV = {
        FOVFilled = false,
        Transparency = 9,
        SilentAimSize = 100,
        Thickness = 2,
    },
    Esp = {
        Enabled = false,
        Bones = false,
    },
    TriggerBot = {
        Enabled = false,
        DelayAmount = 0,
    },
    TargetGui = {Enabled = false},
    Whitelist = {
        Players = {},
        Friends = {},
        Holder = '',
        Enabled = false,
        CrewEnabled = false,
        FriendsWhitelist = false,
    },
}
local u10 = {
    GetStrafeAngle = 0,
    BHoping = false,
    Side = 'Right',
    StoredRange = 10,
    HeldSpace = false,
    GetPrediction = 0.165,
    Instance = {},
    Equipable = false,
    FPSBeat = 0,
    GetTime = 0,
    Macro = false,
}

({}).Instance = {}

local v11 = v1:new({
    name = 'PuppyWare Reborn (LEAKED)',
    accent = Color3.fromRGB(244, 95, 115),
    textsize = 13,
})
local v12 = v11:page({
    name = 'Legit',
})
local v13 = v11:page({
    name = 'Rage',
})
local v14 = v11:page({
    name = 'Visauls',
})
local v15 = v11:page({
    name = 'Misc',
})
local v16 = v12:section({
    name = 'Silent Aim',
    side = 'left',
    size = 320,
})
local v17 = v13:section({
    name = 'Main',
    side = 'left',
    size = 200,
})
local v18 = v13:section({
    name = 'Settings',
    side = 'right',
    size = 200,
})
local v19 = v14:section({
    name = 'Main',
    side = 'left',
    size = 200,
})
local v20 = v15:section({
    name = 'Movement Cheats',
    side = 'left',
    size = 200,
})
local v21 = v15:section({
    name = 'Tool Cheats',
    side = 'left',
    size = 50,
})
local v22 = v15:section({
    name = 'Character Cheats',
    side = 'left',
    size = 50,
})
local v23 = v15:section({
    name = 'Normal Cheats',
    side = 'left',
    size = 100,
})

v15:section({
    name = 'Config',
    side = 'right',
    size = 250,
}):configloader({
    folder = 'puppywarereborn',
})
v16:toggle({
    name = 'Silent Aim Enabled',
    def = false,
    callback = function(p24)
        u9.SilentAim.Enabled = p24
    end,
})
v16:toggle({
    name = 'Use FOV',
    def = false,
    callback = function(p25)
        u9.SilentAim.UseFOV = p25
    end,
})
v16:toggle({
    name = 'Show FOV',
    def = false,
    callback = function(p26)
        u9.SilentAim.ShowFOV = p26
    end,
})
v16:colorpicker({
    name = 'Dot Color',
    cpname = '',
    def = Color3.new(0.603921, 0.011764, 1),
    callback = function(p27)
        u9.SilentAim.DOTColor = p27
    end,
})
v16:toggle({
    name = 'Wall Check',
    def = false,
    callback = function(p28)
        u9.SilentAim.WallCheck = p28
    end,
})
v16:toggle({
    name = 'Knocked Check',
    def = false,
    callback = function(p29)
        u9.SilentAim.KnockedCheck = p29
    end,
})
v16:toggle({
    name = 'Grabbed Check',
    def = false,
    callback = function(p30)
        u9.SilentAim.GrabbedCheck = p30
    end,
})
v16:toggle({
    name = 'Blatant Mode',
    def = false,
    callback = function(p31)
        u9.SilentAim.ShowHitbox = p31
    end,
})
v16:toggle({
    name = 'Notification Mode',
    def = false,
    callback = function(p32)
        u9.SilentAim.NotificationMode = p32
    end,
})
v16:toggle({
    name = 'Hit Airshots',
    def = false,
    callback = function(p33)
        u9.SilentAim.AirShotMode = p33
    end,
})
v16:toggle({
    name = 'Use Nearest Distance',
    def = false,
    callback = function(p34)
        u9.SilentAim.UseNearestDistance = p34
    end,
})
v16:dropdown({
    name = 'Hitbox',
    def = 'HumanoidRootPart',
    max = 4,
    options = {
        'Head',
        'UpperTorso',
        'HumanoidRootPart',
    },
    callback = function(p35)
        u9.SilentAim.Hitboxes = p35
    end,
})
v16:toggle({
    name = 'Random Hitbox',
    def = false,
    callback = function(p36)
        u9.SilentAim.RandomHitbox = p36
    end,
})

local v37 = v12:section({
    name = 'AimBot',
    side = 'right',
    size = 113,
})

v37:toggle({
    name = 'Aimbot Enabled',
    def = false,
    callback = function(p38)
        u9.Aimbot.Enabled = p38
    end,
})
v37:toggle({
    name = 'Prediction',
    def = false,
    callback = function(p39)
        u9.Aimbot.Prediction = p39
    end,
})
v37:dropdown({
    name = 'Aim Hitbox',
    def = 'HumanoidRootPart',
    max = 4,
    options = {
        'Head',
        'UpperTorso',
        'HumanoidRootPart',
    },
    callback = function(p40)
        u9.Aimbot.Hitboxes = p40
    end,
})

local v41 = v12:section({
    name = 'FOV',
    side = 'right',
    size = 150,
})

v41:toggle({
    name = 'FOV Filled',
    def = false,
    callback = function(p42)
        u9.FOV.FOVFilled = p42
    end,
})
v41:slider({
    name = 'Silent FOV Size',
    def = 100,
    max = 500,
    min = 10,
    rounding = true,
    callback = function(p43)
        u9.FOV.SilentAimSize = p43
    end,
})
v41:slider({
    name = 'Silent FOV Transparency',
    def = 9,
    max = 9,
    min = 1,
    rounding = true,
    callback = function(p44)
        u9.FOV.Transparency = tonumber('0.' .. p44)
    end,
})
v41:slider({
    name = 'FOV Thickness',
    def = 2,
    max = 10,
    min = 1,
    rounding = true,
    callback = function(p45)
        u9.FOV.Thickness = p45
    end,
})
v41:colorpicker({
    name = 'FOV Color',
    cpname = '',
    def = Color3.new(0.603921, 0.011764, 1),
    callback = function(p46)
        u9.SilentAim.FOVColor = p46
    end,
})

local v47 = v12:section({
    name = 'Aimbot Settings',
    side = 'right',
    size = 150,
})

v47:dropdown({
    name = 'Aim Assist Type',
    def = 'Camera',
    max = 4,
    options = {
        'Camera',
        'Mouse',
    },
    callback = function(p48)
        u9.AimbotSettings.Mode = p48
    end,
})
v47:toggle({
    name = 'Smoothness',
    def = false,
    callback = function(p49)
        u9.AimbotSettings.Smoothness = p49
    end,
})
v47:slider({
    name = 'Smoothness Ammount',
    def = 2,
    max = 10,
    min = 1,
    rounding = true,
    callback = function(p50)
        u9.AimbotSettings.SmoothnessAmmount = p50
    end,
})
v47:slider({
    name = 'Prediction Velocity',
    def = 10,
    max = 60,
    min = 10,
    rounding = true,
    callback = function(p51)
        u9.AimbotSettings.PredictionVelocity = p51
    end,
})

local v52 = v12:section({
    name = 'Silent Aim Settings',
    side = 'left',
    size = 130,
})

v52:toggle({
    name = 'Hit Chance',
    def = false,
    callback = function(p53)
        u9.SilentAimSettings.HitChance = p53
    end,
})
v52:toggle({
    name = 'Ping Prediction (1)',
    def = false,
    callback = function(p54)
        u9.SilentAimSettings.PingPred1 = p54
    end,
})
v52:toggle({
    name = 'Ping Prediction (2)',
    def = false,
    callback = function(p55)
        u9.SilentAimSettings.PingPred2 = p55
    end,
})
v52:slider({
    name = 'Hit Chnace Amm',
    def = 100,
    max = 100,
    min = 0,
    rounding = true,
    callback = function(p56)
        u9.SilentAimSettings.HitChanceAmount.HitPercent = tonumber(p56)
        u9.SilentAimSettings.HitChanceAmount.NotHitPercent = tonumber(100 - u9.SilentAimSettings.HitChanceAmount.HitPercent)
    end,
})

local v57 = v12:section({
    name = 'Trigger Bot',
    side = 'right',
    size = 80,
})

v57:toggle({
    name = 'Trigger Bot Enabled',
    def = false,
    callback = function(p58)
        u9.TriggerBot.Enabled = p58
    end,
})
v57:slider({
    name = 'Delay (Ammount)',
    def = 0,
    max = 60,
    min = 0,
    rounding = true,
    callback = function(p59)
        u9.TriggerBot.DelayAmount = p59
    end,
})
v17:toggle({
    name = 'Anti Aim Enabled',
    def = false,
    callback = function(p60)
        u9.AntiAim.Enabled = p60
    end,
})
v17:toggle({
    name = 'Desync AA Enabled',
    def = false,
    callback = function(p61)
        u9.AntiAim.Desync = p61
    end,
})
v17:toggle({
    name = 'Legit AA Enabled',
    def = false,
    callback = function(p62)
        u9.AntiAim.Legit = p62
    end,
})
v17:button({
    name = 'Hitbox Destroyer',
    callback = function()
        game.Players.LocalPlayer.Character.Head:BreakJoints()

        game.Players.LocalPlayer.Character.Head.Position = Vector3.new(0, 999999999999, 0)
        game.Players.LocalPlayer.Character.Parent = nil

        game.Players.LocalPlayer.Character.HumanoidRootPart:Destroy()

        game.Players.LocalPlayer.Character.Parent = game.workspace

        local v63 = getrawmetatable(game)
        local ___index = v63.__index

        setreadonly(v63, false)

        v63.__index = newcclosure(function(p65, p66)
            if p65 ~= game:GetService('Players').LocalPlayer.Character or p66 ~= 'HumanoidRootPart' then
                return ___index(p65, p66)
            else
                return game:GetService('Players').LocalPlayer.Character.UpperTorso
            end
        end)

        game.Players.LocalPlayer.Character.RightUpperLeg:Destroy()
        game.Players.LocalPlayer.Character.LeftUpperLeg:Destroy()
    end,
})
v17:toggle({
    name = 'BackTracking',
    def = false,
    callback = function(p67)
        u9.BackTracking.Enabled = p67
    end,
})
v17:toggle({
    name = 'Auto Peak',
    def = false,
    callback = function(p68)
        u9.AutoPeak.Enabled = p68
    end,
})
v18:slider({
    name = 'Desync Velocity',
    def = 500,
    max = 1000,
    min = 0,
    rounding = true,
    callback = function(p69)
        u9.AntiAim.DesyncValues.Velocity = tonumber(p69)
    end,
})
v18:slider({
    name = 'Desync CFrame',
    def = 500,
    max = 1000,
    min = 0,
    rounding = true,
    callback = function(p70)
        u9.AntiAim.DesyncValues.CFrame = tonumber(p70)
    end,
})
v18:keybind({
    name = 'Legit AA Keybind',
    def = Enum.KeyCode.Z,
    callback = function(p71)
        u9.AntiAim.LegitAAKey = p71
    end,
})
v18:keybind({
    name = 'Auto Peak Keybind',
    def = Enum.KeyCode.N,
    callback = function(p72)
        u9.AutoPeak.APKey = p72
    end,
})
v17:toggle({
    name = '+60 FPS',
    def = false,
    callback = function(p73)
        u9.AntiAim.FPSUnlocked = p73
    end,
})
v19:toggle({
    name = 'ESP Enabled',
    def = false,
    callback = function(p74)
        u9.Esp.Enabled = p74
    end,
})
v19:toggle({
    name = 'Show Bones',
    def = false,
    callback = function(p75)
        u9.Esp.Bones = p75
    end,
})

local u76 = nil

u76 = hookfunction(wait, function(p77)
    if p77 == 1.5 and (u9.Misc.CFrameSpeed.Bhop and u9.Misc.CFrameSpeed.Enabled) or u9.Misc.Strafe then
        return u76()
    else
        return u76(p77)
    end
end)

v20:toggle({
    name = 'CFrame Speed',
    def = false,
    callback = function(p78)
        u9.Misc.CFrameSpeed.Enabled = p78
    end,
})
v20:toggle({
    name = 'Bhop',
    def = false,
    callback = function(p79)
        u9.Misc.CFrameSpeed.Bhop = p79
    end,
})
v20:keybind({
    name = 'CFrame Keybind',
    def = Enum.KeyCode.V,
    callback = function(p80)
        u9.Misc.CFrameSpeed.Keybind = p80
    end,
})
v20:slider({
    name = 'CFrame Value',
    def = 100,
    max = 1000,
    min = 0,
    rounding = true,
    callback = function(p81)
        u9.Misc.CFrameSpeed.Speed = tonumber(p81) / 100
    end,
})
v20:toggle({
    name = 'Strafe Jump',
    def = false,
    callback = function(p82)
        u9.Misc.Strafe = p82
    end,
})
v20:button({
    name = 'Fly (X)',
    callback = function()
        local v83 = game.Players.LocalPlayer:GetMouse()

        localplayer = game.Players.LocalPlayer

        if workspace:FindFirstChild('Core') then
            workspace.Core:Destroy()
        end

        local _Part = Instance.new('Part')

        _Part.Name = 'Core'
        _Part.Size = Vector3.new(0.05, 0.05, 0.05)

        spawn(function()
            _Part.Parent = workspace

            local _Weld = Instance.new('Weld', _Part)

            _Weld.Part0 = _Part
            _Weld.Part1 = localplayer.Character.LowerTorso
            _Weld.C0 = CFrame.new(0, 0, 0)
        end)
        workspace:WaitForChild('Core')

        local _Core = workspace.Core

        flying = true

        local u87 = 10
        local u88 = {
            a = false,
            d = false,
            w = false,
            s = false,
        }
        local u89 = nil
        local u90 = nil

        local function u94()
            local _BodyPosition = Instance.new('BodyPosition', _Core)
            local _BodyGyro = Instance.new('BodyGyro', _Core)

            _BodyPosition.Name = 'EPIXPOS'
            _BodyPosition.maxForce = Vector3.new(math.huge, math.huge, math.huge)
            _BodyPosition.position = _Core.Position
            _BodyGyro.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
            _BodyGyro.cframe = _Core.CFrame

            while true do
                wait()

                localplayer.Character.Humanoid.PlatformStand = true

                local v93 = _BodyGyro.cframe - _BodyGyro.cframe.p + _BodyPosition.position

                if not (u88.w or (u88.s or (u88.a or u88.d))) then
                    u87 = 5
                end
                if u88.w then
                    v93 = v93 + workspace.CurrentCamera.CoordinateFrame.lookVector * u87
                    u87 = u87 + 0
                end
                if u88.s then
                    v93 = v93 - workspace.CurrentCamera.CoordinateFrame.lookVector * u87
                    u87 = u87 + 0
                end
                if u88.d then
                    v93 = v93 * CFrame.new(u87, 0, 0)
                    u87 = u87 + 0
                end
                if u88.a then
                    v93 = v93 * CFrame.new(-u87, 0, 0)
                    u87 = u87 + 0
                end
                if u87 > 10 then
                    u87 = 5
                end

                _BodyPosition.position = v93.p

                if u88.w then
                    _BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame * CFrame.Angles(-math.rad(u87 * 0), 0, 0)
                elseif u88.s then
                    _BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame * CFrame.Angles(math.rad(u87 * 0), 0, 0)
                else
                    _BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame
                end
                if flying == false then
                    if _BodyGyro then
                        _BodyGyro:Destroy()
                    end
                    if _BodyPosition then
                        _BodyPosition:Destroy()
                    end

                    flying = false
                    localplayer.Character.Humanoid.PlatformStand = false
                    u87 = 10

                    return
                end
            end
        end

        u89 = v83.KeyDown:connect(function(p95)
            if _Core and _Core.Parent then
                if p95 == 'w' then
                    u88.w = true
                elseif p95 == 's' then
                    u88.s = true
                elseif p95 == 'a' then
                    u88.a = true
                elseif p95 == 'd' then
                    u88.d = true
                elseif p95 == 'x' then
                    if flying ~= true then
                        flying = true

                        u94()
                    else
                        flying = false
                    end
                end
            else
                flying = false

                u89:disconnect()
                u90:disconnect()
            end
        end)
        u90 = v83.KeyUp:connect(function(p96)
            if p96 == 'w' then
                u88.w = false
            elseif p96 == 's' then
                u88.s = false
            elseif p96 == 'a' then
                u88.a = false
            elseif p96 == 'd' then
                u88.d = false
            end
        end)

        u94()
    end,
})
v20:toggle({
    name = 'Antislow',
    def = false,
    callback = function(p97)
        u9.Misc.Antislow = p97
    end,
})
v21:button({
    name = 'ForceField Gun (hold gun)',
    callback = function()
        Game.GetService(game, 'Players').LocalPlayer.Character:FindFirstChildOfClass('Tool').Default.Material = Enum.Material.ForceField
    end,
})
v22:button({
    name = 'Nil Char',
    callback = function()
        NilBody()
    end,
})
v23:toggle({
    name = 'AutoClicker',
    def = false,
    callback = function(p98)
        u9.AutoClicker.Enabled = p98
    end,
})
v23:keybind({
    name = 'AutoClicker Keybind',
    def = Enum.KeyCode.B,
    callback = function(p99)
        u9.AutoClicker.Keybind = p99
    end,
})
v12:openpage()

getgenv().AimlockKey = 'q'
getgenv().AimRadius = 30
getgenv().ThirdPerson = true
getgenv().FirstPerson = true
getgenv().PredictionVelocity = 11

local _Players = game:GetService('Players')
local _UserInputService = game:GetService('UserInputService')
local _RunService = game:GetService('RunService')

game:GetService('StarterGui')

local _LocalPlayer2 = _Players.LocalPlayer
local u104 = _Players.LocalPlayer:GetMouse()
local _CurrentCamera2 = workspace.CurrentCamera
local _new = CFrame.new
local _ = Ray.new
local _ = Vector3.new
local _ = Vector2.new
local u107 = false
local u108 = false
local u109 = nil

getgenv().GetNearestTarget = function()
    local v110 = _Players
    local v111, v112, v113 = pairs(v110:GetPlayers())
    local v114 = {}
    local v115 = {}
    local v116 = {}

    while true do
        local v117

        v113, v117 = v111(v112, v113)

        if v113 == nil then
            break
        end
        if v117 ~= _LocalPlayer2 then
            table.insert(v114, v117)
        end
    end

    local v118, v119, v120 = pairs(v114)

    while true do
        local v121

        v120, v121 = v118(v119, v120)

        if v120 == nil then
            break
        end
        if v121.Character ~= nil then
            local _Head = v121.Character:FindFirstChild('Head')
            local _magnitude = (v121.Character:FindFirstChild('Head').Position - game.Workspace.CurrentCamera.CFrame.p).magnitude
            local v124 = Ray.new(game.Workspace.CurrentCamera.CFrame.p, (u104.Hit.p - game.Workspace.CurrentCamera.CFrame.p).unit * _magnitude)
            local _, v125 = game.Workspace:FindPartOnRay(v124, game.Workspace)
            local v126 = math.floor((v125 - _Head.Position).magnitude)

            v115[v121.Name .. v120] = {}
            v115[v121.Name .. v120].dist = _magnitude
            v115[v121.Name .. v120].plr = v121
            v115[v121.Name .. v120].diff = v126

            table.insert(v116, v126)
        end
    end

    if unpack(v116) == nil then
        return nil
    end

    local v127 = math.floor(math.min(unpack(v116)))

    if getgenv().AimRadius < v127 then
        return nil
    end

    local v128, v129, v130 = pairs(v115)

    while true do
        local v131

        v130, v131 = v128(v129, v130)

        if v130 == nil then
            break
        end
        if v131.diff == v127 then
            return v131.plr
        end
    end

    return nil
end

u104.KeyDown:Connect(function(p132)
    if not _UserInputService:GetFocusedTextBox() then
        if p132 ~= AimlockKey or u109 ~= nil then
            if p132 == AimlockKey and u109 ~= nil then
                if u109 ~= nil then
                    u109 = nil
                end
                if u107 ~= false then
                    u107 = false
                end
            end
        else
            pcall(function()
                if u107 ~= true then
                    u107 = true
                end

                local v133 = GetNearestTarget()

                if v133 ~= nil then
                    u109 = v133
                end
            end)
        end
    end
end)
_RunService.RenderStepped:Connect(function()
    if u9.Aimbot.Enabled then
        if getgenv().ThirdPerson ~= true or getgenv().FirstPerson ~= true then
            if getgenv().ThirdPerson ~= true or getgenv().FirstPerson ~= false then
                if getgenv().ThirdPerson == false and getgenv().FirstPerson == true then
                    if (_CurrentCamera2.Focus.p - _CurrentCamera2.CoordinateFrame.p).Magnitude > 1 then
                        u108 = false
                    else
                        u108 = true
                    end
                end
            elseif (_CurrentCamera2.Focus.p - _CurrentCamera2.CoordinateFrame.p).Magnitude <= 1 then
                u108 = false
            else
                u108 = true
            end
        elseif (_CurrentCamera2.Focus.p - _CurrentCamera2.CoordinateFrame.p).Magnitude > 1 or (_CurrentCamera2.Focus.p - _CurrentCamera2.CoordinateFrame.p).Magnitude <= 1 then
            u108 = true
        else
            u108 = false
        end
        if u9.Aimbot.Enabled == true and (u107 == true and (u109 and u109.Character)) and (u109.Character:FindFirstChild(u9.Aimbot.Hitboxes) and (getgenv().FirstPerson == true and u108 == true)) then
            if u9.Aimbot.Prediction ~= true then
                if u9.Aimbot.Prediction == false then
                    if u9.AimbotSettings.Smoothness ~= true then
                        _CurrentCamera2.CFrame = _new(_CurrentCamera2.CFrame.p, u109.Character[u9.Aimbot.Hitboxes].Position)
                    else
                        local v134 = _new(_CurrentCamera2.CFrame.p, u109.Character[u9.Aimbot.Hitboxes].Position)

                        _CurrentCamera2.CFrame = _CurrentCamera2.CFrame:Lerp(v134, u9.AimbotSettings.SmoothnessAmmount, Enum.EasingStyle.Elastic, Enum.EasingDirection.InOut)
                    end
                end
            elseif u9.AimbotSettings.Smoothness ~= true then
                _CurrentCamera2.CFrame = _new(_CurrentCamera2.CFrame.p, u109.Character[u9.Aimbot.Hitboxes].Position + u109.Character[u9.Aimbot.Hitboxes].Velocity / u9.AimbotSettings.PredictionVelocity)
            else
                local v135 = _new(_CurrentCamera2.CFrame.p, u109.Character[u9.Aimbot.Hitboxes].Position + u109.Character[u9.Aimbot.Hitboxes].Velocity / u9.AimbotSettings.PredictionVelocity)

                _CurrentCamera2.CFrame = _CurrentCamera2.CFrame:Lerp(v135, u9.AimbotSettings.SmoothnessAmmount, Enum.EasingStyle.Elastic, Enum.EasingDirection.InOut)
            end
        end
    end
end)

function NoSpace(p136)
    return p136:gsub('%s+', '') or p136
end

local _Folder = Instance.new('Folder')

_Folder.Parent = game.Workspace
_Folder.Name = 'APEF'
getgenv().oldc = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
getgenv().APE = false

game:service('UserInputService').InputBegan:connect(function(p138, p139)
    if not p139 then
        if p138.KeyCode == u9.AutoPeak.APKey and u9.AutoPeak.Enabled == true then
            if getgenv().APE ~= false then
                if getgenv().APE == true then
                    getgenv().APE = false
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = getgenv().oldc

                    game.Workspace.APEF.backTP:Destroy()
                end
            else
                getgenv().APE = true

                local _Part2 = Instance.new('Part')

                _Part2.Parent = _Folder
                _Part2.Name = 'backTP'
                _Part2.Anchored = true
                _Part2.CanCollide = false
                _Part2.Position = game.Players.LocalPlayer.Character.HumanoidRootPart.Position
                _Part2.Orientation = game.Players.LocalPlayer.Character.HumanoidRootPart.Orientation
                _Part2.Size = Vector3.new(1, 1, 1)
                _Part2.Transparency = 0.7
                _Part2.BrickColor = BrickColor.new('Institutional white')
                _Part2.Material = 'SmoothPlastic'
                getgenv().oldc = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
            end
        end
    end
end)

local _Folder2 = Instance.new('Folder')

_Folder2.Parent = game.Workspace
_Folder2.Name = 'BTF'

local _Circle = Drawing.new('Circle')

_Circle.Thickness = 2
getgenv().Clicking = false

game:service('UserInputService').InputBegan:connect(function(p143, p144)
    if not p144 then
        if p143.KeyCode == u9.AutoClicker.Keybind and u9.AutoClicker.Enabled == true then
            getgenv().Clicking = not getgenv().Clicking
        end
    end
end)

getgenv().LegitAA = false
getgenv().CFSpeed = false

game:service('UserInputService').InputBegan:connect(function(p145, p146)
    if not p146 then
        if p145.KeyCode == u9.AntiAim.LegitAAKey and (u9.AntiAim.Legit == true and u9.AntiAim.Enabled == true) then
            getgenv().LegitAA = not getgenv().LegitAA
        end
    end
end)
game:service('UserInputService').InputBegan:connect(function(p147, p148)
    if not p148 then
        if p147.KeyCode == u9.Misc.CFrameSpeed.Keybind and u9.Misc.CFrameSpeed.Enabled == true then
            getgenv().CFSpeed = not getgenv().CFSpeed
        end
    end
end)

function Find(p149)
    getgenv().Target = nil

    local v150 = next
    local v151, v152 = _Players:GetPlayers()

    while true do
        local v153

        v152, v153 = v150(v151, v152)

        if v152 == nil then
            break
        end
        if v153.Name ~= _LocalPlayer.Name and v153.Name:lower():match('^' .. NoSpace(p149):lower()) then
            getgenv().Target = v153.Name
        end
    end

    return getgenv().Target
end
function IsNetwork(p154)
    local v155

    if p154 and p154.Character and (p154.Character:FindFirstChild('HumanoidRootPart') ~= nil and p154.Character:FindFirstChild('Humanoid') ~= nil) then
        v155 = p154.Character:FindFirstChild('Head') ~= nil and true or false
    else
        v155 = false
    end

    return v155
end
function Knocked(p156)
    if IsNetwork(p156) then
        return p156.Character.BodyEffects['K.O'].Value and true or false
    else
        return false
    end
end
function Grabbing(p157)
    if IsNetwork(p157) then
        return p157.Character:FindFirstChild('GRABBING_CONSTRAINT') and true or false
    else
        return false
    end
end
function Alive(p158)
    return p158 and p158.Character and (p158.Character:FindFirstChild('HumanoidRootPart') ~= nil and (p158.Character:FindFirstChild('Humanoid') ~= nil and p158.Character:FindFirstChild('Head') ~= nil)) and true or false
end
function CameraCheck(p159, p160)
    if IsNetwork(_LocalPlayer) then
        return #_CurrentCamera:GetPartsObscuringTarget({
            _LocalPlayer.Character.Head.Position,
            p159,
        }, p160) == 0 and true or false
    end
end
function WallCheck(p161, p162)
    if not IsNetwork(_LocalPlayer) then
        return true
    end

    local v163 = {
        _CurrentCamera,
        _LocalPlayer.Character,
        p161.Parent,
    }
    local v164 = _CurrentCamera:GetPartsObscuringTarget({
        p161.Position,
        p162.Position,
    }, v163)
    local v165, v166, v167 = pairs(v164)

    while true do
        local v168

        v167, v168 = v165(v166, v167)

        if v167 == nil then
            break
        end
        if v168.Transparency >= 0.3 then
            u10.Instance[#u10.Instance + 1] = v168
        end
        if v168.Material == Enum.Material.Glass then
            u10.Instance[#u10.Instance + 1] = v168
        end
    end

    return #v164 == 0
end
function NilBody()
    if Alive(_LocalPlayer) then
        local v169, v170, v171 = pairs(_LocalPlayer.Character:GetChildren())

        while true do
            local v172

            v171, v172 = v169(v170, v171)

            if v171 == nil then
                break
            end
            if (v172:IsA('BasePart') or (v172:IsA('Part') or v172:IsA('MeshPart'))) and v172.Name ~= 'HumanoidRootPart' then
                v172:Destroy()
            end
        end
    end
end
function NearestDistance()
    local _huge = math.huge
    local v174 = next
    local v175, v176 = _Players:GetPlayers()
    local v177 = nil

    while true do
        local v178

        v176, v178 = v174(v175, v176)

        if v176 == nil then
            break
        end
        if v178 ~= _LocalPlayer and (Alive(_LocalPlayer) and Alive(v178)) then
            local _Magnitude = (v178.Character.HumanoidRootPart.Position - _LocalPlayer.Character.HumanoidRootPart.Position).Magnitude

            if _Magnitude < _huge and not (u9.Whitelist.FriendsWhitelist and table.find(u9.Whitelist.Friends, v178.Name)) and (not u9.Whitelist.CrewEnabled or v178:FindFirstChild('DataFolder') and (v178.DataFolder.Information:FindFirstChild('Crew') and not tonumber(v178.DataFolder.Information.Crew.Value) == tonumber(_LocalPlayer.DataFolder.Information.Crew.Value))) and not (u9.Whitelist.Enabled and table.find(u9.Whitelist.Players, v178.Name)) then
                if not u9.SilentAim.WallCheck or WallCheck(v178.Character.HumanoidRootPart, _LocalPlayer.Character.HumanoidRootPart) then
                    v177 = v178
                    _huge = _Magnitude
                end
            end
        end
    end

    return v177, _huge
end
function NearestMouse()
    local _huge2 = math.huge
    local v181 = next
    local v182, v183 = _Players:GetPlayers()
    local v184 = nil

    while true do
        local v185

        v183, v185 = v181(v182, v183)

        if v183 == nil then
            break
        end
        if v185 ~= _LocalPlayer and (Alive(_LocalPlayer) and Alive(v185)) then
            local v186, v187 = _CurrentCamera:WorldToViewportPoint(v185.Character.HumanoidRootPart.Position)
            local _Magnitude2 = (Vector2.new(v186.X, v186.Y) - Vector2.new(u104.X, u104.Y)).Magnitude

            if v187 and (_Magnitude2 < _huge2 and not (u9.Whitelist.FriendsWhitelist and table.find(u9.Whitelist.Friends, v185.Name))) and (not u9.Whitelist.CrewEnabled or v185:FindFirstChild('DataFolder') and (v185.DataFolder.Information:FindFirstChild('Crew') and not tonumber(v185.DataFolder.Information.Crew.Value) == tonumber(_LocalPlayer.DataFolder.Information.Crew.Value))) and not (u9.Whitelist.Enabled and table.find(u9.Whitelist.Players, v185.Name)) then
                if not u9.SilentAim.WallCheck or WallCheck(v185.Character.HumanoidRootPart, _LocalPlayer.Character.HumanoidRootPart) then
                    v184 = v185
                    _huge2 = _Magnitude2
                end
            end
        end
    end

    return v184, _huge2
end
function NearestType(p189)
    if p189 == 'Distance' then
        return NearestDistance()
    end
    if p189 == 'Mouse' then
        local _ = NearestMouse
    end
end
function ChanceTable(p190)
    local v191, v192, v193 = pairs(p190)
    local v194 = 0

    while true do
        local v195

        v193, v195 = v191(v192, v193)

        if v193 == nil then
            break
        end

        v194 = v194 + v195
    end

    local v196 = math.random(0, v194)
    local v197, v198, v199 = pairs(p190)

    while true do
        local v200

        v199, v200 = v197(v198, v199)

        if v199 == nil then
            break
        end

        v196 = v196 - v200

        if v196 <= 0 then
            return v199
        end
    end
end
function RandomTable(p201)
    local v202, v203, v204 = pairs(p201)
    local v205 = 0

    while true do
        local v206

        v204, v206 = v202(v203, v204)

        if v204 == nil then
            break
        end

        v205 = v204
    end

    return p201[math.random(1, v205)]
end

local u207 = nil
local u208 = nil
local u209 = false
local _Part3 = Instance.new('Part', game.Workspace)

function makemarker(p211, p212, p213, p214, p215)
    local _BillboardGui = Instance.new('BillboardGui', p211)

    _BillboardGui.Name = 'PP'
    _BillboardGui.Adornee = p212
    _BillboardGui.Size = UDim2.new(p214, p215, p214, p215)
    _BillboardGui.AlwaysOnTop = true

    local _Frame = Instance.new('Frame', _BillboardGui)

    _Frame.Size = UDim2.new(1, 0, 1, 0)
    _Frame.Transparency = 0
    _Frame.BackgroundTransparency = 0
    _Frame.BackgroundColor3 = p213
    Instance.new('UICorner', _Frame).CornerRadius = UDim.new(50, 50)

    return _BillboardGui
end

spawn(function()
    _Part3.Anchored = true
    _Part3.CanCollide = false
    _Part3.Size = Vector3.new(8, 8, 8)
    _Part3.Transparency = 0.79

    makemarker(_Part3, _Part3, u9.SilentAim.DOTColor, 0.4, 0)
end)

getgenv().islocked = false

u104.KeyDown:connect(function(p218)
    if p218:lower() == getgenv().SilentKeyy then
        if getgenv().islocked ~= false or (not u9.SilentAim.Enabled or u9.SilentAim.UseFOV ~= false) then
            if getgenv().islocked == true and u9.SilentAim.Enabled then
                getgenv().islocked = false
                u209 = false
                u207 = game.Players.LocalPlayer

                if u9.SilentAim.NotificationMode then
                    _Notify({
                        Title = 'Puppyware',
                        Description = 'Unlocked',
                        Duration = 3,
                    })
                end
            end
        else
            if u209 ~= true then
                u209 = true
            end

            getgenv().islocked = true

            if u9.SilentAim.UseNearestDistance then
                local v219, v220 = NearestDistance()

                if v219 and (not u9.SilentAim.UseFOV or v220 < u9.FOV.SilentAimSize) and (not (u9.SilentAim.KnockedCheck and Knocked(v219)) and (not (u9.SilentAim.grabbedCheck and Grabbed(v219)) and (not u9.SilentAim.WallCheck or WallCheck(v219.Character.HumanoidRootPart, _LocalPlayer.Character.HumanoidRootPart)))) then
                    u207 = NearestDistance()
                    u208 = v220
                end
            else
                local v221, v222 = NearestMouse()

                if v221 and (not u9.SilentAim.UseFOV or v222 < u9.FOV.SilentAimSize) and (not (u9.SilentAim.KnockedCheck and Knocked(v221)) and (not (u9.SilentAim.grabbedCheck and Grabbed(v221)) and (not u9.SilentAim.WallCheck or WallCheck(v221.Character.HumanoidRootPart, _LocalPlayer.Character.HumanoidRootPart)))) then
                    u207 = NearestMouse()
                    u208 = v222
                end
            end
            if u9.SilentAim.NotificationMode and u207 ~= game.Players.LocalPlayer then
                _Notify({
                    Title = 'Puppyware',
                    Description = 'Locked Onto: ' .. u207.DisplayName,
                    Duration = 3,
                })
            end
        end
    end
end)

local u223 = {
    'Head',
    'UpperTorso',
    'LowerTorso',
}

game:GetService('RunService').Heartbeat:Connect(function()
    if u9.AntiAim.Enabled == true and u9.AntiAim.Desync == true then
        game.Players.LocalPlayer.Character.HumanoidRootPart.Velocity = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.lookVector * u9.AntiAim.DesyncValues.Velocity
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.Angles(0, math.rad(u9.AntiAim.DesyncValues.CFrame), 0)
    end
    if u9.Misc.Antislow then
        getgenv().DeletePart = game.Players.LocalPlayer.Character.BodyEffects.Movement:FindFirstChild('NoJumping') or (player.Character.BodyEffects.Movement:FindFirstChild('ReduceWalk') or player.Character.BodyEffects.Movement:FindFirstChild('NoWalkSpeed'))

        if getgenv().DeletePart then
            getgenv().DeletePart:Destroy()
        end
        if game.Players.LocalPlayer.Character.BodyEffects.Reload.Value == true then
            game.Players.LocalPlayer.Character.BodyEffects.Reload.Value = false
        end
    end
    if u9.Misc.CFrameSpeed.Bhop and _LocalPlayer.Character.Humanoid:GetState() ~= Enum.HumanoidStateType.Freefall then
        _LocalPlayer.Character.Humanoid:ChangeState('Jumping')
    end
    if u9.Misc.Strafe and _LocalPlayer.Character.Humanoid.MoveDirection.Magnitude > 0 and _LocalPlayer.Character.Humanoid:GetState() == Enum.HumanoidStateType.Freefall then
        _LocalPlayer.Character:TranslateBy(_LocalPlayer.Character.Humanoid.MoveDirection / 3.1)
    end
    if u9.SilentAimSettings.PingPred1 and u9.SilentAim.Enabled then
        getgenv().ping = game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValueString()
        getgenv().Value = tostring(getgenv().ping)
        getgenv().pingValue = getgenv().Value:split(' ')

        local v224 = getgenv().pingValue[1]

        getgenv().PredictionAmmount = v224 / 1000 + getgenv().Prediction

        print(getgenv().PredictionAmmount)
    end
    if u9.SilentAimSettings.PingPred2 and (not u9.SilentAimSettings.PingPred1 and u9.SilentAim.Enabled) then
        pingvalue = game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValueString()
        split = string.split(pingvalue, '(')
        ping = tonumber(split[1])

        if ping >= 130 then
            if ping >= 125 then
                if ping >= 110 then
                    if ping >= 105 then
                        if ping >= 90 then
                            if ping >= 80 then
                                if ping >= 70 then
                                    if ping >= 60 then
                                        if ping >= 50 then
                                            if ping < 40 then
                                                PredictionValue = 0.1256
                                            end
                                        else
                                            PredictionValue = 0.1225
                                        end
                                    else
                                        PredictionValue = 0.1229
                                    end
                                else
                                    PredictionValue = 0.131
                                end
                            else
                                PredictionValue = 0.134
                            end
                        else
                            PredictionValue = 0.136
                        end
                    else
                        PredictionValue = 0.138
                    end
                else
                    PredictionValue = 0.146
                end
            else
                PredictionValue = 0.149
            end
        else
            PredictionValue = 0.151
        end
    end
    if u9.SilentAim.ShowFOV then
        _Circle.Visible = true
        _Circle.Radius = u9.FOV.SilentAimSize
        _Circle.Filled = u9.FOV.FOVFilled
        _Circle.Transparency = u9.FOV.Transparency
        _Circle.NumSides = 100
        _Circle.Thickness = u9.FOV.Thickness
        _Circle.Color = u9.SilentAim.FOVColor
        _Circle.Position = Vector2.new(u104.X, u104.Y + u8.Y)
    else
        _Circle.Visible = false
    end
    if u9.TriggerBot.Enabled then
        local v225 = next
        local v226, v227 = _Players:GetPlayers()

        while true do
            local v228

            v227, v228 = v225(v226, v227)

            if v227 == nil then
                break
            end
            if Alive(v228) and (u104.Target:IsDescendantOf(v228.Character) and u9.TriggerBot.Enabled == true) then
                mouse1press()
                wait()
                mouse1release()
                wait(u9.TriggerBot.DelayAmount)
            end
        end
    end
    if u9.SilentAim.UseFOV == true and u9.SilentAim.Enabled then
        wait()

        u209 = true

        if u9.SilentAim.UseNearestDistance then
            local v229, v230 = NearestDistance()

            if v229 and (not u9.SilentAim.UseFOV or v230 < u9.FOV.SilentAimSize) and (not (u9.SilentAim.KnockedCheck and Knocked(v229)) and (not (u9.SilentAim.grabbedCheck and Grabbed(v229)) and (not u9.SilentAim.WallCheck or WallCheck(v229.Character.HumanoidRootPart, _LocalPlayer.Character.HumanoidRootPart)))) then
                u207 = NearestDistance()
                u208 = v230
            end
        else
            local v231, v232 = NearestMouse()

            if v231 and (not u9.SilentAim.UseFOV or v232 < u9.FOV.SilentAimSize) and (not (u9.SilentAim.KnockedCheck and Knocked(v231)) and (not (u9.SilentAim.grabbedCheck and Grabbed(v231)) and (not u9.SilentAim.WallCheck or WallCheck(v231.Character.HumanoidRootPart, _LocalPlayer.Character.HumanoidRootPart)))) then
                u207 = NearestMouse()
                u208 = v232
            end
        end
    end
    if u9.SilentAim.Enabled and (u209 and u207.Character) and (u207.Character:FindFirstChild('HumanoidRootPart') and (u207 ~= game.Players.LocalPlayer and u9.SilentAim.ShowHitbox)) then
        if u9.SilentAim.RandomHitbox then
            _Part3.CFrame = CFrame.new(u207.Character[RandomTable(u223)].Position + u207.Character[RandomTable(u223)].Velocity * u9.SilentAimSettings.MovementPredictionAmount)
        else
            _Part3.CFrame = CFrame.new(u207.Character[u9.SilentAim.Hitboxes].Position + u207.Character[u9.SilentAim.Hitboxes].Velocity * u9.SilentAimSettings.MovementPredictionAmount)
        end
    else
        _Part3.CFrame = CFrame.new(0, 9999, 0)
    end
    if getgenv().LegitAA then
        if u9.AntiAim.FPSUnlocked ~= true then
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame + game.Players.LocalPlayer.Character.Humanoid.MoveDirection * -0.5
        else
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame + game.Players.LocalPlayer.Character.Humanoid.MoveDirection * -0.3
        end
    end
    if getgenv().CFSpeed then
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame + game.Players.LocalPlayer.Character.Humanoid.MoveDirection * u9.Misc.CFrameSpeed.Speed
    end
    if getgenv().Clicking then
        mouse1click()
        wait(0.001)
    end
end)

if game.PlaceId ~= 5602055394 then
    local v233 = getrawmetatable(game)
    local ___namecall = v233.__namecall

    setreadonly(v233, false)

    v233.__namecall = newcclosure(function(...)
        local v235 = {...}

        if not u9.SilentAim.Enabled or (ChanceTable(u9.SilentAimSettings.HitChanceAmount) ~= 'HitPercent' or (not u209 or (u207 == game.Players.LocalPlayer or u9.SilentAim.UseFOV and u208 >= u9.FOV.SilentAimSize))) or (getnamecallmethod() ~= 'FireServer' or v235[2] ~= 'UpdateMousePos') then
            return ___namecall(...)
        end
        if u9.SilentAim.RandomHitbox then
            v235[3] = u207.Character[RandomTable(u223)].Position + u207.Character[RandomTable(u223)].Velocity * u9.SilentAimSettings.MovementPredictionAmount
        else
            v235[3] = u207.Character[u9.SilentAim.Hitboxes].Position + u207.Character[u9.SilentAim.Hitboxes].Velocity * u9.SilentAimSettings.MovementPredictionAmount
        end

        return ___namecall(unpack(v235))
    end)
else
    local v236 = getrawmetatable(game)
    local ___namecall2 = v236.__namecall

    setreadonly(v236, false)

    v236.__namecall = newcclosure(function(...)
        local v238 = {...}

        if not u9.SilentAim.Enabled or (ChanceTable(u9.SilentAimSettings.HitChanceAmount) ~= 'HitPercent' or (not u209 or (u207 == game.Players.LocalPlayer or u9.SilentAim.UseFOV and u208 >= u9.FOV.SilentAimSize))) or (getnamecallmethod() ~= 'FireServer' or v238[2] ~= 'MousePos') then
            return ___namecall2(...)
        end
        if u9.SilentAim.RandomHitbox then
            v238[3] = u207.Character[RandomTable(u223)].Position + u207.Character[RandomTable(u223)].Velocity * u9.SilentAimSettings.MovementPredictionAmount
        else
            v238[3] = u207.Character[u9.SilentAim.Hitboxes].Position + u207.Character[u9.SilentAim.Hitboxes].Velocity * u9.SilentAimSettings.MovementPredictionAmount
        end

        return ___namecall2(unpack(v238))
    end)
end

game.Players.LocalPlayer.Character:WaitForChild('FULLY_LOADED_CHAR')

local v239 = getrawmetatable(game)

setreadonly(v239, false)

local ___namecall3 = v239.__namecall

v239.__namecall = newcclosure(function(p241, ...)
    local v242 = {...}

    if checkcaller() or (getnamecallmethod() ~= 'FireServer' or (tostring(p241) ~= 'MainEvent' or tostring(getcallingscript()) == 'Framework')) then
        if checkcaller() or getnamecallmethod() ~= 'Kick' then
            return ___namecall3(p241, unpack(v242))
        end
    end
end)
