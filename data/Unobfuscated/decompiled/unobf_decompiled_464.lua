
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/toasty-dev/pissblox/main/UI/moddedlinora.lua'))()
local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/toasty-dev/pissblox/main/UI/addons/ConfigManager.lua'))()

loadstring(game:HttpGet('https://raw.githubusercontent.com/toasty-dev/pissblox/main/modules/loadcustomassetmodule.lua'))()
u1:Notify('Loading solaris.lol', 1)

local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local _RunService = game:GetService('RunService')
local _CurrentCamera = workspace.CurrentCamera
local _UserInputService = game:GetService('UserInputService')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _Debris = workspace.Debris

game:GetService('Lighting')
game:GetService('HttpService')

local u10 = _LocalPlayer:GetMouse()

if not Drawing.new or identifyexecutor() == 'Synapse Z' then
    loadstring(game:HttpGet('https://raw.githubusercontent.com/toasty-dev/pissblox/main/modules/fakedrawinglib.lua'))()
end

local v11 = u1:CreateWindow({
    Title = 'solaris.lol',
    AutoShow = true,
    TabPadding = 4,
})
local _Home = v11:AddTab('Home')
local _Combat = v11:AddTab('Combat')
local _Visual = v11:AddTab('Visual')
local _Gun = v11:AddTab('Gun')
local _Player = v11:AddTab('Player')
local _Misc = v11:AddTab('Misc')
local _UI = v11:AddTab('UI')
local _Configs = v11:AddTab('Configs')

_Home:AddLeftGroupbox('Welcome'):AddLabel('Welome, thanks For Using solaris.lol, ' .. _LocalPlayer.DisplayName .. '.', true)

local _Credits = _Home:AddRightGroupbox('Credits')

_Credits:AddLabel('Toasty.dev: Owner + Head Developer')
_Credits:AddLabel('Trax: Developer')
_Credits:AddLabel('PawsThePaw: Debugger')

getgenv().aimbot = {
    aimbotenabled = false,
    teamcheck = false,
    aimpart = 'Head',
    sensitivity = 1,
    wallcheckenabled = false,
    predictionenabled = true,
    predictionfactor = 0,
    forcefieldcheckenabled = false,
    friendcheckenabled = false,
    visibilitycheckenabled = true,
    flashcheckenabled = false,
    circlecolor = Color3.fromRGB(255, 255, 255),
    circleopacity = 1,
    circleradius = 80,
    circlefilled = false,
    circlevisible = false,
    circlethickness = 0,
    holding = false,
    currentaimpart = nil,
    aimparttimer = 0,
    jitterenabled = false,
    jitterx = 0,
    jittery = 0,
    jitterchance = 0.3,
}

local _Circle = Drawing.new('Circle')

_Circle.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
_Circle.Radius = getgenv().aimbot.circleradius
_Circle.Filled = getgenv().aimbot.circlefilled
_Circle.Color = getgenv().aimbot.circlecolor
_Circle.Visible = getgenv().aimbot.circlevisible
_Circle.Transparency = getgenv().aimbot.circleopacity
_Circle.Thickness = getgenv().aimbot.circlethickness
_Circle.NumSides = 64

function getaimpart(_)
    if getgenv().aimbot.aimpart ~= 'Random' then
        return getgenv().aimbot.aimpart
    end
    if not getgenv().aimbot.currentaimpart or tick() - getgenv().aimbot.aimparttimer > 1 then
        local v22 = {
            'Head',
            'HumanoidRootPart',
        }

        getgenv().aimbot.currentaimpart = v22[math.random(1, #v22)]
        getgenv().aimbot.aimparttimer = tick()
    end

    return getgenv().aimbot.currentaimpart
end
function isplayervisible(p23)
    if not getgenv().aimbot.wallcheckenabled then
        return true
    end
    if p23.Character and p23.Character:FindFirstChild('HumanoidRootPart') then
        local v24 = RaycastParams.new()

        v24.FilterType = Enum.RaycastFilterType.Blacklist
        v24.FilterDescendantsInstances = {
            _LocalPlayer.Character,
        }
        v24.IgnoreWater = true

        local v25 = workspace:Raycast(_CurrentCamera.CFrame.Position, (p23.Character.HumanoidRootPart.Position - _CurrentCamera.CFrame.Position).Unit * 1000, v24)

        if v25 and v25.Instance and v25.Instance:IsDescendantOf(p23.Character) then
            return true
        end
    end

    return false
end
function predicttargetposition(p26)
    if p26.Character and p26.Character:FindFirstChild('Humanoid') then
        local v27 = getaimpart()
        local _AssemblyLinearVelocity = p26.Character[v27].AssemblyLinearVelocity

        return p26.Character[v27].Position + _AssemblyLinearVelocity * getgenv().aimbot.predictionfactor
    end
end
function applyjitter(p29)
    if not getgenv().aimbot.jitterenabled or math.random() >= getgenv().aimbot.jitterchance then
        return p29
    end

    local v30 = math.random() * 2 * getgenv().aimbot.jitterx - getgenv().aimbot.jitterx
    local v31 = math.random() * 2 * getgenv().aimbot.jittery - getgenv().aimbot.jittery

    return p29 * CFrame.Angles(math.rad(v30), math.rad(v31), 0)
end
function isonscreen(p32)
    local v33 = _CurrentCamera:WorldToScreenPoint(p32.HumanoidRootPart.Position)

    return v33.Z > 0 and (v33.X > 0 and (v33.X < _CurrentCamera.ViewportSize.X and (v33.Y > 0 and v33.Y < _CurrentCamera.ViewportSize.Y)))
end
function forcefieldcheck(p34)
    return p34:FindFirstChildOfClass('ForceField') and true or false
end
function flashcheck()
    return _LocalPlayer.PlayerGui.Blnd.Enabled and true or false
end
function friendcheck(p35)
    return p35:IsFriendsWith(_LocalPlayer.UserId) and true or false
end
function getclosestvisibleplayer()
    local _circleradius = getgenv().aimbot.circleradius
    local v37 = next
    local v38, v39 = _Players:GetPlayers()
    local v40 = nil

    while true do
        local v41

        v39, v41 = v37(v38, v39)

        if v39 == nil then
            break
        end
        if v41 ~= _LocalPlayer and (not getgenv().aimbot.teamcheck or v41.Team ~= _LocalPlayer.Team) and v41.Character and (v41.Character:FindFirstChild('HumanoidRootPart') and (v41.Character.Humanoid.Health > 0 and (not getgenv().aimbot.visibilitycheckenabled or isonscreen(v41.Character))) and not (getgenv().aimbot.forcefieldcheckenabled and forcefieldcheck(v41.Character) or (getgenv().aimbot.friendcheckenabled and friendcheck(v41) or getgenv().aimbot.flashcheckenabled and flashcheck()))) then
            local v42 = _CurrentCamera:WorldToScreenPoint(predicttargetposition(v41))
            local v43 = _UserInputService
            local v44 = _UserInputService
            local _Magnitude = (Vector2.new(v43:GetMouseLocation().X, v44:GetMouseLocation().Y) - Vector2.new(v42.X, v42.Y)).Magnitude

            if _Magnitude <= _circleradius then
                if isplayervisible(v41) then
                    v40 = v41
                    _circleradius = _Magnitude
                end
            end
        end
    end

    return v40
end

_RunService.PreRender:Connect(function()
    local v46 = Options.aimkey:GetState()

    getgenv().aimbot.holding = v46

    local v47 = _UserInputService
    local v48 = _UserInputService

    _Circle.Position = Vector2.new(v47:GetMouseLocation().X, v48:GetMouseLocation().Y)
    _Circle.Radius = getgenv().aimbot.circleradius
    _Circle.Filled = getgenv().aimbot.circlefilled
    _Circle.Color = getgenv().aimbot.circlecolor
    _Circle.Visible = getgenv().aimbot.circlevisible
    _Circle.Transparency = getgenv().aimbot.circleopacity
    _Circle.Thickness = getgenv().aimbot.circlethickness

    local v49 = getgenv().aimbot.holding and (getgenv().aimbot.aimbotenabled and getclosestvisibleplayer())

    if v49 then
        local v50 = predicttargetposition(v49)
        local v51 = CFrame.new(_CurrentCamera.CFrame.Position, v50)
        local v52 = applyjitter(v51)

        _CurrentCamera.CFrame = _CurrentCamera.CFrame:Lerp(v52, getgenv().aimbot.sensitivity, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
    end
end)

local _Aimbot = _Combat:AddLeftGroupbox('Aimbot')

_Aimbot:AddToggle('aimbottoggle', {
    Text = 'Aimbot',
    Default = false,
    Tooltip = 'Enable Aimbot',
    Callback = function(p54)
        getgenv().aimbot.aimbotenabled = p54
    end,
})
_Aimbot:AddDivider()
_Aimbot:AddLabel('Aimbot Key'):AddKeyPicker('aimkey', {
    Default = 'MB2',
    NoUI = true,
    Text = 'Aimbot Key',
    Mode = 'Hold',
})
_Aimbot:AddDropdown('Activation Method', {
    Values = {
        'Hold',
        'Toggle',
        'Always',
    },
    Default = 1,
    Multi = false,
    Text = 'Activation Method',
    Tooltip = 'How the aimbot activates off the keybind.',
    Callback = function(p55)
        Options.aimkey:SetValue({
            Options.aimkey.Value,
            p55,
        })
    end,
})
_Aimbot:AddDropdown('aimpartdrop', {
    Values = {
        'Head',
        'HumanoidRootPart',
        'Random',
    },
    Default = 1,
    Multi = false,
    Text = 'Aim Part',
    Tooltip = 'What part the aimbot will aim at.',
    Callback = function(p56)
        getgenv().aimbot.aimpart = p56
    end,
})
_Aimbot:AddDivider()
_Aimbot:AddSlider('predfactorslider', {
    Text = 'Prediction Factor',
    Default = 0,
    Min = 0,
    Max = 1,
    Rounding = 3,
    Compact = false,
    Callback = function(p57)
        getgenv().aimbot.predictionfactor = p57
    end,
})
_Aimbot:AddSlider('sensfactorslider', {
    Text = 'Sensitivity',
    Default = 100,
    Min = 1,
    Max = 100,
    Rounding = 0,
    Compact = false,
    Callback = function(p58)
        getgenv().aimbot.sensitivity = p58 / 100
    end,
})
_Aimbot:AddDivider()
_Aimbot:AddToggle('teamchecktoggle', {
    Text = 'Team Check',
    Default = false,
    Tooltip = 'Checks if you are aimbot on the enemy team.',
    Callback = function(p59)
        getgenv().aimbot.teamcheck = p59
    end,
})
_Aimbot:AddToggle('wallchecktoggle', {
    Text = 'Wall Check',
    Default = false,
    Tooltip = 'Checks if the enemy is visible to the player.',
    Callback = function(p60)
        getgenv().aimbot.wallcheckenabled = p60
    end,
})
_Aimbot:AddToggle('flashchecktoggle', {
    Text = 'Flash Check',
    Default = false,
    Tooltip = 'Checks if you are flashed',
    Callback = function(p61)
        getgenv().aimbot.flashcheckenabled = p61
    end,
})
_Aimbot:AddToggle('forcefieldchecktoggle', {
    Text = 'ForceField Check',
    Default = false,
    Tooltip = 'Checks if the enemy has a forcefield.',
    Callback = function(p62)
        getgenv().aimbot.forcefieldcheckenabled = p62
    end,
})
_Aimbot:AddToggle('friendchecktoggle', {
    Text = 'Friend Check',
    Default = false,
    Tooltip = 'Checks if the enemy is friends with the player.',
    Callback = function(p63)
        getgenv().aimbot.friendcheckenabled = p63
    end,
})
_Aimbot:AddDivider()
_Aimbot:AddToggle('jittertoggle', {
    Text = 'Jitter',
    Default = false,
    Tooltip = 'Adds jitter to the aimbot for a more legit look.',
    Callback = function(p64)
        getgenv().aimbot.jitterenabled = p64
    end,
})
_Aimbot:AddSlider('jitterchance', {
    Text = 'Jitter Chance',
    Default = 30,
    Min = 0,
    Max = 100,
    Rounding = 2,
    Compact = false,
    Callback = function(p65)
        getgenv().aimbot.jitterchance = p65 / 100
    end,
})
_Aimbot:AddSlider('jitterx', {
    Text = 'Jitter X',
    Default = 0,
    Min = 0,
    Max = 100,
    Rounding = 2,
    Compact = false,
    Callback = function(p66)
        getgenv().aimbot.jitterx = p66 / 10
    end,
})
_Aimbot:AddSlider('jittery', {
    Text = 'Jitter Y',
    Default = 0,
    Min = 0,
    Max = 100,
    Rounding = 2,
    Compact = false,
    Callback = function(p67)
        getgenv().aimbot.jittery = p67 / 10
    end,
})

local _AimbotFov = _Combat:AddRightGroupbox('Aimbot Fov')

_AimbotFov:AddToggle('fovenabledtoggle', {
    Text = 'FOV Circle Enabled',
    Default = false,
    Tooltip = 'Enables a display the range of the aimbot.',
    Callback = function(p69)
        getgenv().aimbot.circlevisible = p69
    end,
})
_AimbotFov:AddDivider()
_AimbotFov:AddToggle('fovfilledtoggle', {
    Text = 'FOV Circle Filled',
    Default = false,
    Tooltip = 'Fills the FOV circle',
    Callback = function(p70)
        getgenv().aimbot.circlefilled = p70
    end,
})
_AimbotFov:AddDivider()
_AimbotFov:AddSlider('fovradiusslider', {
    Text = 'FOV Radius',
    Default = 80,
    Min = 40,
    Max = 500,
    Rounding = 0,
    Compact = false,
    Callback = function(p71)
        getgenv().aimbot.circleradius = p71
    end,
})
_AimbotFov:AddSlider('fovopacityslider', {
    Text = 'FOV Opacity',
    Default = 100,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Compact = false,
    Callback = function(p72)
        getgenv().aimbot.circleopacity = p72 / 100
    end,
})
_AimbotFov:AddSlider('fovthicknessslider', {
    Text = 'FOV Thickness',
    Default = 0,
    Min = 0,
    Max = 10,
    Rounding = 1,
    Compact = false,
    Callback = function(p73)
        getgenv().aimbot.circlethickness = p73
    end,
})
_AimbotFov:AddDivider()
_AimbotFov:AddLabel('FOV Color'):AddColorPicker('fovcolorpicker', {
    Default = Color3.new(1, 1, 1),
    Title = 'FOV Circle Color',
    Callback = function(p74)
        getgenv().aimbot.circlecolor = p74
    end,
})

getgenv().hitboxsettings = {
    hitboxexpand = false,
    hitboxtransparency = 0,
    hitboxsize = 1,
    hitboxcolor = Color3.fromRGB(255, 0, 0),
    teamcheck = false,
}

_RunService.PreRender:Connect(function()
    if getgenv().hitboxsettings.hitboxexpand then
        local v75, v76, v77 = pairs(game.Players:GetPlayers())

        while true do
            local u78

            v77, u78 = v75(v76, v77)

            if v77 == nil then
                break
            end
            if u78.Character and u78 ~= _LocalPlayer and (u78.Character:FindFirstChild('HumanoidRootPart') and (not getgenv().hitboxsettings.teamcheck or u78.Team ~= _LocalPlayer.Team)) then
                pcall(function()
                    u78.Character.HeadHB.CanCollide = false
                    u78.Character.HeadHB.Transparency = getgenv().hitboxsettings.hitboxtransparency
                    u78.Character.HeadHB.Size = Vector3.new(getgenv().hitboxsettings.hitboxsize, getgenv().hitboxsettings.hitboxsize, getgenv().hitboxsettings.hitboxsize)
                    u78.Character.HeadHB.Color = getgenv().hitboxsettings.hitboxcolor
                    u78.Character.HeadHB.Material = Enum.Material.Neon
                end)
            end
        end
    end
end)

local _HitboxExpander = _Combat:AddRightGroupbox('Hitbox Expander')

_HitboxExpander:AddToggle('hitboxexpandertoggle', {
    Text = 'Hitbox Expander',
    Default = false,
    Tooltip = 'Expands the head hitbox for easier shots.',
    Callback = function(p80)
        getgenv().hitboxsettings.hitboxexpand = p80
    end,
})
_HitboxExpander:AddToggle('hitboxteamchecktoggle', {
    Text = 'Team Check',
    Default = false,
    Tooltip = 'Makes sure the hitboxes of only the enemy is expanded.',
    Callback = function(p81)
        getgenv().hitboxsettings.teamcheck = p81
    end,
})
_HitboxExpander:AddSlider('hitboxsizeslider', {
    Text = 'Hitbox Size',
    Default = 1,
    Min = 1,
    Max = 6,
    Rounding = 1,
    Compact = false,
    Callback = function(p82)
        getgenv().hitboxsettings.hitboxsize = p82
    end,
})
_HitboxExpander:AddSlider('hitboxtransparencyslider', {
    Text = 'Hitbox Transparency',
    Default = 0,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Compact = false,
    Callback = function(p83)
        getgenv().hitboxsettings.hitboxtransparency = p83 / 100
    end,
})
_HitboxExpander:AddLabel('Hitbox Color'):AddColorPicker('hitboxcolorpicker', {
    Default = Color3.new(1, 0, 0),
    Title = 'Hitbox Color',
    Callback = function(p84)
        getgenv().hitboxsettings.hitboxcolor = p84
    end,
})

local _RageBot = _Combat:AddRightTabbox('Rage Bot')

getgenv().rage = {
    ragetoggled = false,
    rageteamcheck = false,
    ragepred = 0,
    killalltoggled = false,
    killalldebounce = 1,
}

local _KillAll = _RageBot:AddTab('Kill All')

_KillAll:AddToggle('killalltoggle', {
    Text = 'Kill All',
    Default = false,
    Tooltip = 'Kills everyone. No exceptions.',
    Callback = function(p87)
        getgenv().rage.killalltoggled = p87
    end,
})

local u88 = os.clock()

_RunService.PreRender:Connect(function()
    local v89 = os.clock()

    if v89 - u88 >= getgenv().rage.killalldebounce and getgenv().rage.killalltoggled then
        local v90 = _Players
        local v91, v92, v93 = pairs(v90:GetChildren())

        while true do
            local v94

            v93, v94 = v91(v92, v93)

            if v93 == nil then
                break
            end
            if _LocalPlayer.Character and (v94.Team ~= _LocalPlayer.Team and (v94.Character and v94.Character.Head)) then
                local v95 = ((workspace[v94.Name].HeadHB.Position.X - 74312) * 4 + 1325) * 13
                local v96 = (workspace[v94.Name].HeadHB.Position.Y + 3183421) * 4 - 4201432
                local v97 = (workspace[v94.Name].HeadHB.Position.Z * 41 - 581357) * 2
                local v98 = Vector3.new(v95, v96, v97)
                local v99 = {
                    workspace[v94.Name].HeadHB,
                    v98,
                    'T Knife',
                    math.huge,
                    workspace[_LocalPlayer.Name].Gun,
                    nil,
                    0,
                    false,
                    false,
                    Vector3.new(),
                    0,
                    Vector3.new(),
                    false,
                }

                _ReplicatedStorage.Events.HitPart:FireServer(v99[1], v99[2], v99[3], v99[4], v99[5], v99[6], v99[7], v99[8], v99[9], v99[10], v99[11], v99[12], v99[13], nil, nil, nil, nil, nil, nil, nil, nil, nil, nil, nil)
            end
        end

        u88 = v89
    end
end)
_KillAll:AddSlider('killalldebounceslider', {
    Text = 'Debounce',
    Default = 1,
    Min = 0,
    Max = 10,
    Rounding = 1,
    Compact = false,
    Callback = function(p100)
        getgenv().rage.killalldebounce = p100
    end,
})

getgenv()[_LocalPlayer] = {
    tracers = false,
    tracerorigin = 'Center',
    tracersopacity = 1,
    boxes = false,
    boxesopacity = 1,
    outlineboxes = false,
    teamcheck = false,
    showdistance = false,
    showhealth = false,
    showname = false,
    bombesp = false,
    weaponesp = false,
    viewline = false,
    viewcolor = Color3.fromRGB(255, 255, 255),
    viewthickness = 1,
    viewopacity = 1,
    boxesoutlineopacity = 1,
    dotthickness = 1,
    dotopacity = 1,
    headdot = false,
    dotcolor = Color3.fromRGB(255, 255, 255),
    boxcolor = Color3.fromRGB(255, 255, 255),
    tracerscolor = Color3.fromRGB(255, 255, 255),
    textcolors = Color3.fromRGB(255, 255, 255),
    healthcolor = Color3.fromRGB(0, 255, 0),
    healthopacity = 1,
    textoutline = false,
    outlineboxcolor = Color3.fromRGB(0, 0, 0),
    boxthickness = 1,
    boxfilled = false,
    tracerthickness = 1,
    attachshift = 1,
}

local _ESPGlobals = _Visual:AddLeftGroupbox('ESP Globals')
local _ESP = _Visual:AddLeftTabbox('ESP')

_ESPGlobals:AddToggle('Team Check', {
    Text = 'Team Check',
    Default = false,
    Tooltip = 'Checks for if the player is on your team.',
    Callback = function(p103)
        getgenv().esp.teamcheck = p103
    end,
})

local _Box = _ESP:AddTab('Box')

_Box:AddToggle('boxtoggle', {
    Text = 'Boxes',
    Default = false,
    Tooltip = 'Toggles the box esp.',
    Callback = function(p105)
        getgenv().esp.boxes = p105
    end,
})
_Box:AddToggle('boxoutlines', {
    Text = 'Box Outlines',
    Default = false,
    Tooltip = 'Toggles the box outlines.',
    Callback = function(p106)
        getgenv().esp.outlineboxes = p106
    end,
})
_Box:AddToggle('filledboxtoggle', {
    Text = 'Filled Boxes',
    Default = false,
    Tooltip = 'Fills the box esp.',
    Callback = function(p107)
        getgenv().esp.boxfilled = p107
    end,
})
_Box:AddDivider()
_Box:AddSlider('boxopacity', {
    Text = 'Box Opacity',
    Default = 100,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Compact = false,
    Callback = function(p108)
        getgenv().esp.boxesopacity = p108 / 100
    end,
})
_Box:AddSlider('boxoutsopacity', {
    Text = 'Box Outline Opacity',
    Default = 100,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Compact = false,
    Callback = function(p109)
        getgenv().esp.boxesoutlineopacity = p109 / 100
    end,
})
_Box:AddDivider()
_Box:AddLabel('Box Color'):AddColorPicker('boxcolorpicker', {
    Default = Color3.new(1, 1, 1),
    Title = 'Box Color',
    Callback = function(p110)
        getgenv().esp.boxcolor = p110
    end,
})
_Box:AddLabel('Box Outline Color'):AddColorPicker('boxoutlinecolorpicker', {
    Default = Color3.new(0, 0, 0),
    Title = 'Box Outline Color',
    Callback = function(p111)
        getgenv().esp.outlineboxcolor = p111
    end,
})

local _Tracer = _ESP:AddTab('Tracer')

_Tracer:AddToggle('tracertoggle', {
    Text = 'Tracers',
    Default = false,
    Tooltip = 'Toggles the tracer esp.',
    Callback = function(p113)
        getgenv().esp.tracers = p113
    end,
})
_Tracer:AddDivider()
_Tracer:AddSlider('traceropacityslider', {
    Text = 'Tracer Opacity',
    Default = 100,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Compact = false,
    Callback = function(p114)
        getgenv().esp.tracersopacity = p114 / 100
    end,
})
_Tracer:AddSlider('tracerthicknessslider', {
    Text = 'Tracer Thickness',
    Default = 1,
    Min = 1,
    Max = 10,
    Rounding = 0,
    Compact = false,
    Callback = function(p115)
        getgenv().esp.tracerthickness = p115
    end,
})
_Tracer:AddDropdown('tracerorigindropdown', {
    Values = {
        'Center',
        'Bottom',
        'Mouse',
    },
    Default = 1,
    Multi = false,
    Text = 'Tracer Origin',
    Tooltip = 'Where the tracers come from.',
    Callback = function(p116)
        getgenv().esp.tracerorigin = p116
    end,
})
_Tracer:AddDivider()
_Tracer:AddLabel('Tracer Color'):AddColorPicker('tracercolorpicker', {
    Default = Color3.new(1, 1, 1),
    Title = 'Tracer Color',
    Callback = function(p117)
        getgenv().esp.tracerscolor = p117
    end,
})

local _Text = _ESP:AddTab('Text')

_Text:AddToggle('distancetoggle', {
    Text = 'Distance',
    Default = false,
    Tooltip = 'Toggles the distance esp.',
    Callback = function(p119)
        getgenv().esp.showdistance = p119
    end,
})
_Text:AddToggle('namestoggle', {
    Text = 'Names',
    Default = false,
    Tooltip = 'Toggles the name esp.',
    Callback = function(p120)
        getgenv().esp.showname = p120
    end,
})
_Text:AddToggle('bombinfotoggle', {
    Text = 'Bomb Info',
    Default = false,
    Tooltip = 'Toggles the bomb esp.',
    Callback = function(p121)
        getgenv().esp.bombesp = p121
    end,
})
_Text:AddToggle('weaponinfotoggle', {
    Text = 'Weapon Info',
    Default = false,
    Tooltip = 'Toggles the weapon esp.',
    Callback = function(p122)
        getgenv().esp.weaponesp = p122
    end,
})
_Text:AddDivider()
_Text:AddToggle('textoutlinetoggle', {
    Text = 'Text Outline',
    Default = false,
    Tooltip = 'Toggles the text outlines.',
    Callback = function(p123)
        getgenv().esp.textoutline = p123
    end,
})
_Text:AddLabel('Text Color'):AddColorPicker('textcolorpicker', {
    Default = Color3.new(1, 1, 1),
    Title = 'Text Color',
    Callback = function(p124)
        getgenv().esp.textcolors = p124
    end,
})

local _Info = _ESP:AddTab('Info')

_Info:AddToggle('healthinfotoggle', {
    Text = 'Health',
    Default = false,
    Tooltip = 'Toggles the health info.',
    Callback = function(p126)
        getgenv().esp.showhealth = p126
    end,
})
_Info:AddSlider('healthopacityslider', {
    Text = 'Health Opacity',
    Default = 100,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Compact = false,
    Callback = function(p127)
        getgenv().esp.healthopacity = p127 / 100
    end,
})
_Info:AddLabel('Health Color'):AddColorPicker('healthcolorpicker', {
    Default = Color3.new(0, 1, 0),
    Title = 'Health Color',
    Callback = function(p128)
        getgenv().esp.healthcolor = p128
    end,
})
_Info:AddDivider()
_Info:AddToggle('viewlinetracertoggle', {
    Text = 'Viewline Tracers',
    Default = false,
    Tooltip = 'Toggles the viewline tracers.',
    Callback = function(p129)
        getgenv().esp.viewline = p129
    end,
})
_Info:AddSlider('viewlineopacityslider', {
    Text = 'Viewline Opacity',
    Default = 100,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Compact = false,
    Callback = function(p130)
        getgenv().esp.viewopacity = p130 / 100
    end,
})
_Info:AddLabel('Viewline Color'):AddColorPicker('viewcolorpicker', {
    Default = Color3.new(1, 1, 1),
    Title = 'Viewline Color',
    Callback = function(p131)
        getgenv().esp.viewcolor = p131
    end,
})
_Info:AddDivider()
_Info:AddToggle('headdottoggle', {
    Text = 'Head Dot',
    Default = false,
    Tooltip = 'Toggles the head dots.',
    Callback = function(p132)
        getgenv().esp.headdot = p132
    end,
})
_Info:AddSlider('dotopacityslider', {
    Text = 'Dot Opacity',
    Default = 100,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Compact = false,
    Callback = function(p133)
        getgenv().esp.dotopacity = p133 / 100
    end,
})
_Info:AddLabel('Dot Color'):AddColorPicker('dotcolorpicker', {
    Default = Color3.new(1, 1, 1),
    Title = 'Dot Color',
    Callback = function(p134)
        getgenv().esp.dotcolor = p134
    end,
})

local u135 = {}

function newboxoutline()
    local _Square = Drawing.new('Square')

    _Square.Thickness = getgenv().esp.boxthickness + 1
    _Square.Color = getgenv().esp.outlineboxcolor
    _Square.Transparency = getgenv().esp.boxesoutlineopacity
    _Square.Filled = false

    return _Square
end
function newbox()
    local _Square2 = Drawing.new('Square')

    _Square2.Thickness = getgenv().esp.boxthickness
    _Square2.Filled = getgenv().esp.boxfilled
    _Square2.Transparency = getgenv().esp.boxesopacity
    _Square2.Color = getgenv().esp.boxcolor

    return _Square2
end
function createhealthbar()
    local _Square3 = Drawing.new('Square')

    _Square3.Thickness = 1
    _Square3.Color = Color3.new(0, 0, 0)
    _Square3.Filled = true

    local _Square4 = Drawing.new('Square')

    _Square4.Thickness = 1
    _Square4.Color = getgenv().esp.healthcolor
    _Square4.Filled = true
    _Square4.Transparency = getgenv().esp.healthopacity

    return _Square3, _Square4
end
function newtracer()
    local _Line = Drawing.new('Line')

    _Line.Thickness = getgenv().esp.tracerthickness
    _Line.Transparency = getgenv().esp.tracersopacity
    _Line.Color = getgenv().esp.tracerscolor

    return _Line
end
function newtext()
    local _Text2 = Drawing.new('Text')

    _Text2.Size = 12
    _Text2.Center = true
    _Text2.Outline = getgenv().esp.textoutline
    _Text2.Color = getgenv().esp.textcolors
    _Text2.Font = Drawing.Fonts.Plex

    return _Text2
end
function newviewline()
    local _Line2 = Drawing.new('Line')

    _Line2.Thickness = getgenv().esp.viewthickness
    _Line2.Transparency = getgenv().esp.viewopacity
    _Line2.Color = getgenv().esp.viewcolor

    return _Line2
end
function newheaddot()
    local _Circle2 = Drawing.new('Circle')

    _Circle2.Thickness = getgenv().esp.dotthickness
    _Circle2.Transparency = getgenv().esp.dotopacity
    _Circle2.Color = getgenv().esp.dotcolor
    _Circle2.Filled = false

    return _Circle2
end
function baseupdateesp()
    local v144, v145, v146 = pairs(u135)

    while true do
        local v147

        v146, v147 = v144(v145, v146)

        if v146 == nil then
            break
        end
        if v147 then
            v147:Remove()
        end
    end

    u135 = {}

    local v148, v149, v150 = pairs(game.Players:GetPlayers())

    while true do
        local u151

        v150, u151 = v148(v149, v150)

        if v150 == nil then
            break
        end

        pcall(function()
            if u151.Character and (u151 ~= _LocalPlayer and (not getgenv().esp.teamcheck or (u151.Team ~= _LocalPlayer.Team or u151.Humanoid.health ~= 0))) then
                local _Character = u151.Character
                local _HumanoidRootPart = _Character:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart then
                    local v154, v155 = _CurrentCamera:WorldToViewportPoint(_HumanoidRootPart.Position)
                    local v156 = _CurrentCamera:WorldToViewportPoint(_Character.Head.Position)
                    local v157 = _CurrentCamera:WorldToViewportPoint(_HumanoidRootPart.Position - Vector3.new(0, 3, 0))

                    if v155 then
                        local v158 = v156.Y - v157.Y
                        local v159 = v158 / 2

                        if getgenv().esp.outlineboxes then
                            local v160 = newboxoutline()

                            v160.Size = Vector2.new(v159, v158)
                            v160.Position = Vector2.new(v154.X - v159 / 2, v154.Y - v158 / 2)
                            v160.Visible = true

                            table.insert(u135, v160)
                        end
                        if getgenv().esp.boxes then
                            local v161 = newbox()

                            v161.Size = Vector2.new(v159, v158)
                            v161.Position = Vector2.new(v154.X - v159 / 2, v154.Y - v158 / 2)
                            v161.Visible = true

                            table.insert(u135, v161)
                        end
                        if getgenv().esp.showhealth then
                            local v162 = 10
                            local v163, v164 = createhealthbar()

                            v163.Size = Vector2.new(1, v158)
                            v163.Position = Vector2.new(v154.X - v159 / 2 - 5 + v162, v154.Y - v158 / 2)
                            v163.Color = Color3.fromRGB(0, 0, 0)
                            v163.Visible = true

                            local v165 = _Character:FindFirstChildOfClass('Humanoid') and (_Character.Humanoid.Health or 0) or 0
                            local v166 = _Character:FindFirstChildOfClass('Humanoid') and (_Character.Humanoid.MaxHealth or 100) or 100

                            v164.Size = Vector2.new(1, v158 * v165 / v166)
                            v164.Position = Vector2.new(v154.X - v159 / 2 - 5 + v162, v154.Y - v158 / 2 + 1 / v164.Size.Y)
                            v164.Transparency = getgenv().esp.healthopacity
                            v164.Visible = true

                            if v165 < 0 then
                                v164.Visible = false
                                v163.Visible = false
                            end

                            table.insert(u135, v163)
                            table.insert(u135, v164)
                        end
                        if getgenv().esp.tracers then
                            local v167 = newtracer()

                            if getgenv().esp.tracerorigin ~= 'Center' then
                                if getgenv().esp.tracerorigin ~= 'Bottom' then
                                    if getgenv().esp.tracerorigin == 'Mouse' then
                                        local v168 = _UserInputService:GetMouseLocation()

                                        v167.From = Vector2.new(v168.X, v168.Y)
                                    end
                                else
                                    v167.From = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y)
                                end
                            else
                                v167.From = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
                            end

                            v167.To = Vector2.new(v154.X, v154.Y)
                            v167.Visible = true

                            table.insert(u135, v167)
                        end

                        local v169 = newtext()
                        local v170 = ''

                        if getgenv().esp.showname then
                            v170 = v170 .. u151.DisplayName .. '\n'
                        end
                        if getgenv().esp.showdistance and (_LocalPlayer and (_LocalPlayer.Character and _LocalPlayer.Character)) and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                            local _Magnitude2 = (_LocalPlayer.Character.HumanoidRootPart.Position - _HumanoidRootPart.Position).Magnitude

                            v170 = v170 .. string.format('[' .. math.round(_Magnitude2) .. 'M]\n')
                        end

                        v169.Text = v170
                        v169.Position = Vector2.new(v154.X, v156.Y - v158 / 10)
                        v169.Visible = true

                        table.insert(u135, v169)

                        if getgenv().esp.viewline then
                            local v172 = _CurrentCamera:WorldToViewportPoint((_Character.Head.CFrame * CFrame.new(0, 0, -4)).p)
                            local v173 = newviewline()

                            v173.From = Vector2.new(v156.X, v156.Y)
                            v173.To = Vector2.new(v172.X, v172.Y)
                            v173.Visible = true

                            table.insert(u135, v173)
                        end

                        local _Magnitude3 = (_CurrentCamera.CFrame.Position - _Character.Head.Position).Magnitude
                        local v175 = 50 * math.atan2(10, _Magnitude3)

                        if getgenv().esp.headdot then
                            local v176 = newheaddot()

                            v176.Radius = v175
                            v176.Position = Vector2.new(v156.X, v156.Y)
                            v176.Visible = true

                            table.insert(u135, v176)
                        end
                    end
                end
            end
        end)
    end
end

_RunService.PreRender:Connect(baseupdateesp)
workspace.ChildAdded:Connect(function(p177)
    if p177.Name == 'C4' and (p177:IsA('Model') and getgenv().esp.bombesp == true) then
        local u178 = 40
        local _Text3 = Drawing.new('Text')

        _Text3.Visible = true
        _Text3.Center = true
        _Text3.Outline = getgenv().esp.textoutline
        _Text3.Color = getgenv().esp.textcolors
        _Text3.Size = 12
        _Text3.Text = p177.Name
        _Text3.Font = Drawing.Fonts.Plex

        local _Text4 = Drawing.new('Text')

        _Text4.Visible = true
        _Text4.Center = true
        _Text4.Outline = getgenv().esp.textoutline
        _Text4.Color = getgenv().esp.textcolors
        _Text4.Size = 12
        _Text4.Text = tostring(u178 .. '/40')
        _Text4.Font = Drawing.Fonts.Plex

        local function u184()
            if p177.Parent then
                local v181 = p177.PrimaryPart or p177:FindFirstChildWhichIsA('BasePart')

                if v181 then
                    local v182, v183 = _CurrentCamera:WorldToViewportPoint(v181.Position)

                    if v183 then
                        _Text3.Position = Vector2.new(v182.X, v182.Y - 10)
                        _Text4.Position = Vector2.new(v182.X, v182.Y + 10)
                        _Text3.Visible = true
                        _Text4.Visible = true
                    else
                        _Text3.Visible = false
                        _Text4.Visible = false
                    end
                else
                    _Text3.Visible = false
                    _Text4.Visible = false
                end
            else
                _Text3:Remove()
                _Text4:Remove()
                _RunService.PreRender:Disconnect(u184)
            end
        end

        local u185 = _RunService.PreRender:Connect(u184)

        task.spawn(function()
            repeat
                task.wait(1)

                u178 = u178 - 1
                _Text4.Text = tostring(u178 .. '/40')
            until u178 == 0 or workspace.Status.RoundOver.Value == true

            _Text3:Remove()
            _Text4:Remove()
            u185:Disconnect()
        end)
    end
end)

local u186 = {}

function weaponupdateesp()
    for v187 = #u186, 1, -1 do
        local v188 = u186[v187]
        local _Part = v188.Part

        if _Part and _Part.Parent then
            local v190, v191 = _CurrentCamera:WorldToViewportPoint(_Part.Position)

            if v191 then
                v188.Drawing.Position = Vector2.new(v190.X, v190.Y)
                v188.Drawing.Visible = true
            else
                v188.Drawing.Visible = false
            end
        else
            v188.Drawing:Remove()
            table.remove(u186, v187)
        end
    end
end

_RunService.PreRender:Connect(weaponupdateesp)
_Debris.ChildAdded:Connect(function(p192)
    if p192:IsA('BasePart') and (_ReplicatedStorage.Weapons:FindFirstChild(p192.Name) and getgenv().esp.weaponesp) then
        task.wait(0.5)

        local _Text5 = Drawing.new('Text')

        _Text5.Text = '[' .. tostring(p192.Name) .. ']'
        _Text5.Font = Drawing.Fonts.Plex
        _Text5.Size = 12
        _Text5.Center = true
        _Text5.Outline = getgenv().esp.textoutline
        _Text5.Color = getgenv().esp.textcolors
        _Text5.Visible = false

        table.insert(u186, {
            Part = p192,
            Drawing = _Text5,
        })
    end
end)

local _RenderMods = _Visual:AddRightGroupbox('Render Mods')

_RenderMods:AddToggle('scopetoggle', {
    Text = 'Remove Scope',
    Default = false,
    Tooltip = 'Toggles the scope GUI.',
    Callback = function(p195)
        if p195 then
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Scope.ImageTransparency = 1
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Scope.Scope.ImageTransparency = 1
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Scope.Scope.Size = UDim2.new(2, 0, 2, 0)
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Scope.Scope.Position = UDim2.new(-0.5, 0, -0.5, 0)
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Scope.Scope.Blur.ImageTransparency = 1
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Scope.Scope.Blur.Blur.ImageTransparency = 1
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Frame1.Transparency = 1
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Frame2.Transparency = 1
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Frame3.Transparency = 1
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Frame4.Transparency = 1
        else
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Scope.ImageTransparency = 0
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Scope.Scope.ImageTransparency = 0
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Scope.Scope.Size = UDim2.new(1, 0, 1, 0)
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Scope.Scope.Position = UDim2.new(0, 0, 0, 0)
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Scope.Scope.Blur.ImageTransparency = 0
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Scope.Scope.Blur.Blur.ImageTransparency = 0
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Frame1.Transparency = 0
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Frame2.Transparency = 0
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Frame3.Transparency = 0
            _LocalPlayer.PlayerGui.GUI.Crosshairs.Frame4.Transparency = 0
        end
    end,
})
_RenderMods:AddToggle('flashtoggle', {
    Text = 'Remove Flashs',
    Default = false,
    Tooltip = 'Toggles if flashbangs dont effect you.',
    Callback = function(p196)
        _LocalPlayer.PlayerGui.Blnd.Enabled = not p196
    end,
})
_RenderMods:AddToggle('smoketoggle', {
    Text = 'Remove Smoke',
    Default = false,
    Tooltip = 'Toggles smokes visibility.',
    Callback = function(p197)
        _RunService.PreRender:Connect(function(_)
            if p197 then
                local v198, v199, v200 = pairs(workspace.Ray_Ignore.Smokes:GetChildren())

                while true do
                    local v201

                    v200, v201 = v198(v199, v200)

                    if v200 == nil then
                        break
                    end
                    if v201.Name == 'Smoke' then
                        v201:Remove()
                    end
                end
            end
        end)
    end,
})
_RenderMods:AddToggle('bloodtoggle', {
    Text = 'Remove Blood',
    Default = false,
    Tooltip = 'Toggles the blood.',
    Callback = function(p202)
        _RunService.PreRender:Connect(function(_)
            if p202 then
                local v203 = _Debris
                local v204, v205, v206 = pairs(v203:GetChildren())

                while true do
                    local v207

                    v206, v207 = v204(v205, v206)

                    if v206 == nil then
                        break
                    end
                    if v207.Name == 'SurfaceGui' then
                        v207:Remove()
                    end
                end
            end
        end)
    end,
})
_RenderMods:AddToggle('bullettoggle', {
    Text = 'Remove Bulletholes',
    Default = false,
    Tooltip = 'Toggles bullet holes.',
    Callback = function(p208)
        _RunService.PreRender:Connect(function(_)
            if p208 then
                local v209 = _Debris
                local v210, v211, v212 = pairs(v209:GetChildren())

                while true do
                    local v213

                    v212, v213 = v210(v211, v212)

                    if v212 == nil then
                        break
                    end
                    if v213.Name == 'Bullet' then
                        v213:Remove()
                    end
                end
            end
        end)
    end,
})

getgenv().bulletmods = {
    toggled = false,
    transparency = 0,
    lifetime = 1,
    fadetime = 1,
    color = Color3.fromRGB(255, 0, 0),
}

local _BulletTracers = _Visual:AddRightGroupbox('Bullet Tracers')

_BulletTracers:AddLabel('Must have muzzle flash in settings enabled to use this feature.')
_BulletTracers:AddToggle('bullettracertoggle', {
    Text = 'Bullet Tracers',
    Default = false,
    Tooltip = 'Toggles the bullet tracers, MUST HAVE MUZZLE FLASH IN SETTINGS ON.',
    Callback = function(p215)
        getgenv().bulletmods.toggled = p215
    end,
})
_BulletTracers:AddSlider('bullettraceropacity', {
    Text = 'Bullet Tracer Transparency',
    Default = 0,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Compact = false,
    Callback = function(p216)
        getgenv().bulletmods.transparency = p216 / 100
    end,
})
_BulletTracers:AddSlider('bulletlifetimeslider', {
    Text = 'Bullet Tracer Lifetime',
    Default = 1,
    Min = 0.1,
    Max = 10,
    Rounding = 1,
    Compact = false,
    Callback = function(p217)
        getgenv().bulletmods.lifetime = p217
    end,
})
_BulletTracers:AddSlider('bulletfadetimeslider', {
    Text = 'Bullet Fade Time',
    Default = 1,
    Min = 1,
    Max = 10,
    Rounding = 2,
    Compact = false,
    Callback = function(p218)
        getgenv().bulletmods.fadetime = p218
    end,
})
_BulletTracers:AddLabel('Bullet Tracer Color'):AddColorPicker('bullettracercolorpicker', {
    Default = Color3.new(1, 0, 0),
    Title = 'Bullet Tracer Color',
    Callback = function(p219)
        getgenv().bulletmods.color = p219
    end,
})

function maketracer()
    local _Part2 = Instance.new('Part')

    _Part2.Anchored = true
    _Part2.CanCollide = false
    _Part2.Transparency = getgenv().bulletmods.transparency
    _Part2.Color = getgenv().bulletmods.color
    _Part2.Material = 'Neon'
    _Part2.Size = Vector3.new(0.2, 0.2, (u10.Hit.p - _CurrentCamera.Arms:FindFirstChild('Flash').Position).Magnitude)
    _Part2.CFrame = CFrame.new(_CurrentCamera.Arms:FindFirstChild('Flash').Position, u10.Hit.Position) * CFrame.new(0, 0, -_Part2.Size.Z / 2)
    _Part2.Parent = workspace

    task.wait(getgenv().bulletmods.lifetime)
    _Part2:Destroy()
end

_RunService.PostSimulation:Connect(function()
    pcall(function()
        local _Flash = workspace.CurrentCamera.Arms:FindFirstChild('Flash')
        local v222 = _Flash and (getgenv().bulletmods.toggled and _Flash:FindFirstChild('AfterSmoke'))

        if v222 then
            v222:Destroy()
            maketracer()
        end
    end)
end)

local _GunModifiers = _Gun:AddLeftGroupbox('Gun Modifiers')

getgenv().recoilstat = 0

local v224, v225, v226 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())
local u227 = {}

while true do
    local v228, v229 = v224(v225, v226)

    if v228 == nil then
        break
    end

    v226 = v228

    if v229.Name == 'Recoil' and v229:IsA('NumberValue') then
        u227[v229.Parent.Name] = v229.Value
    end
end

_GunModifiers:AddToggle('recoiltoggle', {
    Text = 'Modify Recoil',
    Default = false,
    Tooltip = 'Toggles the modification of the games recoil system.',
    Callback = function(p230)
        if p230 then
            local v231, v232, v233 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())

            while true do
                local v234

                v233, v234 = v231(v232, v233)

                if v233 == nil then
                    break
                end
                if v234.Name == 'Recoil' and v234:IsA('NumberValue') then
                    v234.Value = getgenv().recoilstat
                end
            end
        else
            local v235, v236, v237 = ipairs(game.ReplicatedStorage.Weapons:GetDescendants())

            while true do
                local v238

                v237, v238 = v235(v236, v237)

                if v237 == nil then
                    break
                end
                if v238.Name == 'Recoil' and (v238:IsA('NumberValue') and u227[v238.Parent.Name]) then
                    v238.Value = u227[v238.Parent.Name]
                    getgenv().recoilstat = u227[v238.Parent.Name]
                end
            end
        end
    end,
})
_GunModifiers:AddSlider('recoilvalueslider', {
    Text = 'Recoil',
    Default = 0,
    Min = 0,
    Max = 100,
    Rounding = 2,
    Compact = false,
    Callback = function(p239)
        getgenv().recoilstat = p239
    end,
})

getgenv().spreadstat = 0

local v240, v241, v242 = ipairs(game.ReplicatedStorage.Weapons:GetDescendants())
local u243 = {}

while true do
    local v244, v245 = v240(v241, v242)

    if v244 == nil then
        break
    end

    v242 = v244

    if v245:IsA('Folder') and v245:FindFirstChild('Spread') then
        local _Spread = v245.Spread

        u243[v245.Name] = {}

        local v247, v248, v249 = ipairs(_Spread:GetChildren())

        while true do
            local v250

            v249, v250 = v247(v248, v249)

            if v249 == nil then
                break
            end

            u243[v245.Name][v250.Name] = v250.Value
        end
    end
end

_GunModifiers:AddToggle('spreadtoggle', {
    Text = 'Modify Spread',
    Default = false,
    Tooltip = 'Toggles the modification of the spread.',
    Callback = function(p251)
        local v252, v253, v254 = ipairs(game.ReplicatedStorage.Weapons:GetDescendants())

        while true do
            local v255

            v254, v255 = v252(v253, v254)

            if v254 == nil then
                break
            end
            if v255:IsA('Folder') and v255:FindFirstChild('Spread') then
                local _Spread2 = v255.Spread

                if u243[v255.Name] then
                    if p251 then
                        local v257, v258, v259 = ipairs(_Spread2:GetChildren())

                        while true do
                            local v260

                            v259, v260 = v257(v258, v259)

                            if v259 == nil then
                                break
                            end
                            if v260.Name ~= 'RecoveryTime' then
                                if v260.Name ~= 'Recoil' then
                                    v260.Value = getgenv().spreadstat
                                else
                                    v260.Value = getgenv().recoilstat
                                end
                            else
                                v260.Value = 0
                            end

                            print('Setting spread for:', v255.Name, v260.Name, 'to:', v260.Value)
                        end
                    else
                        local v261, v262, v263 = ipairs(_Spread2:GetChildren())

                        while true do
                            local v264

                            v263, v264 = v261(v262, v263)

                            if v263 == nil then
                                break
                            end
                            if u243[v255.Name][v264.Name] then
                                v264.Value = u243[v255.Name][v264.Name]
                            end
                        end
                    end
                end
            end
        end
    end,
})
_GunModifiers:AddSlider('spreadvalueslider', {
    Text = 'Spread',
    Default = 0,
    Min = 0,
    Max = 100,
    Rounding = 1,
    Compact = false,
    Callback = function(p265)
        getgenv().spreadstat = p265
    end,
})

getgenv().fireratestat = 0

local v266, v267, v268 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())
local u269 = {}

while true do
    local v270, v271 = v266(v267, v268)

    if v270 == nil then
        break
    end

    v268 = v270

    if v271.Name == 'FireRate' and v271:IsA('NumberValue') then
        u269[v271.Parent.Name] = v271.Value
    end
end

_GunModifiers:AddToggle('fireratetoggle', {
    Text = 'Modify Firerate',
    Default = false,
    Tooltip = 'Toggles the bullet tracers, MUST HAVE MUZZLE FLASH ON.',
    Callback = function(p272)
        if p272 then
            local v273, v274, v275 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())

            while true do
                local v276

                v275, v276 = v273(v274, v275)

                if v275 == nil then
                    break
                end
                if v276.Name == 'FireRate' and v276:IsA('NumberValue') then
                    v276.Value = getgenv().recoilstat
                end
            end
        else
            local v277, v278, v279 = ipairs(game.ReplicatedStorage.Weapons:GetDescendants())

            while true do
                local v280

                v279, v280 = v277(v278, v279)

                if v279 == nil then
                    break
                end
                if v280.Name == 'FireRate' and (v280:IsA('NumberValue') and u269[v280.Parent.Name]) then
                    v280.Value = u269[v280.Parent.Name]
                end
            end
        end
    end,
})
_GunModifiers:AddSlider('fireratevalueslider', {
    Text = 'Firerate',
    Default = 0,
    Min = 0,
    Max = 10,
    Rounding = 2,
    Compact = false,
    Callback = function(p281)
        getgenv().fireratestat = p281
    end,
})

local v282, v283, v284 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())
local u285 = {}

while true do
    local v286, v287 = v282(v283, v284)

    if v286 == nil then
        break
    end

    v284 = v286

    if v287.Name == 'Auto' and v287:IsA('BoolValue') then
        local v288 = {
            [v287.Parent.Name] = v287.Value,
        }

        table.insert(u285, v288)
    end
end

_GunModifiers:AddToggle('autotoggle', {
    Text = 'Full-Auto',
    Default = false,
    Tooltip = 'Toggles if all guns are automatic or not',
    Callback = function(p289)
        if p289 then
            local v290, v291, v292 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())

            while true do
                local v293

                v292, v293 = v290(v291, v292)

                if v292 == nil then
                    break
                end
                if v293.Name == 'Auto' and v293:IsA('BoolValue') then
                    v293.Value = true
                end
            end
        else
            local v294, v295, v296 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())

            while true do
                local v297

                v296, v297 = v294(v295, v296)

                if v296 == nil then
                    break
                end
                if v297.Name == 'Auto' and v297:IsA('BoolValue') then
                    local v298, v299, v300 = pairs(u285)

                    while true do
                        local v301

                        v300, v301 = v298(v299, v300)

                        if v300 == nil then
                            break
                        end

                        local v302, v303, v304 = pairs(v301)

                        while true do
                            local v305

                            v304, v305 = v302(v303, v304)

                            if v304 == nil then
                                break
                            end
                            if v304 == v297.Parent.Name then
                                v297.Value = v305
                            end
                        end
                    end
                end
            end
        end
    end,
})

local v306, v307, v308 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())
local u309 = {}

while true do
    local v310, v311 = v306(v307, v308)

    if v310 == nil then
        break
    end

    v308 = v310

    if v311.Name == 'Penetration' and v311:IsA('IntValue') then
        u309[v311.Parent.Name] = v311.Value
    end
end

_GunModifiers:AddToggle('penetrationtoggle', {
    Text = 'Penetration (Semi-wallbang)',
    Default = false,
    Tooltip = 'Makes the penetration maxed on all weapons.',
    Callback = function(p312)
        if p312 then
            local v313, v314, v315 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())

            while true do
                local v316

                v315, v316 = v313(v314, v315)

                if v315 == nil then
                    break
                end
                if v316.Name == 'Penetration' and v316:IsA('IntValue') then
                    v316.Value = 9999999
                end
            end
        else
            local v317, v318, v319 = ipairs(game.ReplicatedStorage.Weapons:GetDescendants())

            while true do
                local v320

                v319, v320 = v317(v318, v319)

                if v319 == nil then
                    break
                end
                if v320.Name == 'Penetration' and (v320:IsA('IntValue') and u309[v320.Parent.Name]) then
                    v320.Value = u309[v320.Parent.Name]
                end
            end
        end
    end,
})

local v321, v322, v323 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())
local u324 = {}

while true do
    local v325, v326 = v321(v322, v323)

    if v325 == nil then
        break
    end

    v323 = v325

    if v326.Name == 'ArmorPenetration' and v326:IsA('NumberValue') then
        u324[v326.Parent.Name] = v326.Value
    end
end

_GunModifiers:AddToggle('armpenetrationtoggle', {
    Text = 'Armor Penetration',
    Default = false,
    Tooltip = 'Makes the armor penetration maxed on all weapons.',
    Callback = function(p327)
        if p327 then
            local v328, v329, v330 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())

            while true do
                local v331

                v330, v331 = v328(v329, v330)

                if v330 == nil then
                    break
                end
                if v331.Name == 'ArmorPenetration' and v331:IsA('NumberValue') then
                    v331.Value = 9999999
                end
            end
        else
            local v332, v333, v334 = ipairs(game.ReplicatedStorage.Weapons:GetDescendants())

            while true do
                local v335

                v334, v335 = v332(v333, v334)

                if v334 == nil then
                    break
                end
                if v335.Name == 'ArmorPenetration' and (v335:IsA('NumberValue') and u324[v335.Parent.Name]) then
                    v335.Value = u324[v335.Parent.Name]
                end
            end
        end
    end,
})

local v336, v337, v338 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())
local u339 = {}

while true do
    local v340, v341 = v336(v337, v338)

    if v340 == nil then
        break
    end

    v338 = v340

    if v341.Name == 'EquipTime' and v341:IsA('NumberValue') then
        u339[v341.Parent.Name] = v341.Value
    end
end

_GunModifiers:AddToggle('equiptimetoggle', {
    Text = 'Instant Equip',
    Default = false,
    Tooltip = 'Makes all guns instantly equip.',
    Callback = function(p342)
        if p342 then
            local v343, v344, v345 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())

            while true do
                local v346

                v345, v346 = v343(v344, v345)

                if v345 == nil then
                    break
                end
                if v346.Name == 'EquipTime' and v346:IsA('NumberValue') then
                    v346.Value = 0.01
                end
            end
        else
            local v347, v348, v349 = ipairs(game.ReplicatedStorage.Weapons:GetDescendants())

            while true do
                local v350

                v349, v350 = v347(v348, v349)

                if v349 == nil then
                    break
                end
                if v350.Name == 'EquipTime' and (v350:IsA('NumberValue') and u339[v350.Parent.Name]) then
                    v350.Value = u339[v350.Parent.Name]
                end
            end
        end
    end,
})

local v351, v352, v353 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())
local u354 = {}

while true do
    local v355, v356 = v351(v352, v353)

    if v355 == nil then
        break
    end

    v353 = v355

    if v356.Name == 'ReloadTime' and v356:IsA('NumberValue') then
        u354[v356.Parent.Name] = v356.Value
    end
end

_GunModifiers:AddToggle('reloadtimetoggle', {
    Text = 'Instant Reload',
    Default = false,
    Tooltip = 'Makes all guns instantly reload.',
    Callback = function(p357)
        if p357 then
            local v358, v359, v360 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())

            while true do
                local v361

                v360, v361 = v358(v359, v360)

                if v360 == nil then
                    break
                end
                if v361.Name == 'ReloadTime' and v361:IsA('NumberValue') then
                    v361.Value = 0.01
                end
            end
        else
            local v362, v363, v364 = ipairs(game.ReplicatedStorage.Weapons:GetDescendants())

            while true do
                local v365

                v364, v365 = v362(v363, v364)

                if v364 == nil then
                    break
                end
                if v365.Name == 'ReloadTime' and (v365:IsA('NumberValue') and u354[v365.Parent.Name]) then
                    v365.Value = u354[v365.Parent.Name]
                end
            end
        end
    end,
})

local v366, v367, v368 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())
local u369 = {}

while true do
    local v370

    v368, v370 = v366(v367, v368)

    if v368 == nil then
        break
    end
    if v370.Name == 'Range' and v370:IsA('IntValue') then
        u369[v370.Parent.Name] = v370.Value
    end
end

_GunModifiers:AddToggle('rangetoggle', {
    Text = 'Infinite Range',
    Default = false,
    Tooltip = 'Makes all guns have infinite range.',
    Callback = function(p371)
        if p371 then
            local v372, v373, v374 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())

            while true do
                local v375

                v374, v375 = v372(v373, v374)

                if v374 == nil then
                    break
                end
                if v375.Name == 'Range' and v375:IsA('IntValue') then
                    v375.Value = 99999
                end
            end
        else
            local v376, v377, v378 = ipairs(game.ReplicatedStorage.Weapons:GetDescendants())

            while true do
                local v379

                v378, v379 = v376(v377, v378)

                if v378 == nil then
                    break
                end
                if v379.Name == 'Range' and (v379:IsA('IntValue') and u369[v379.Parent.Name]) then
                    v379.Value = u369[v379.Parent.Name]
                end
            end
        end
    end,
})

local v380, v381, v382 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())
local u383 = {}

while true do
    local v384

    v382, v384 = v380(v381, v382)

    if v382 == nil then
        break
    end
    if v384.Name == 'Ammo' and v384:IsA('IntValue') then
        u383[v384.Parent.Name] = v384.Value
    end
end

_GunModifiers:AddToggle('infammotoggle', {
    Text = 'Infinite Ammo',
    Default = false,
    Tooltip = 'Makes all guns have infinite ammo.',
    Callback = function(p385)
        if p385 then
            local v386, v387, v388 = pairs(game.ReplicatedStorage.Weapons:GetDescendants())

            while true do
                local v389

                v388, v389 = v386(v387, v388)

                if v388 == nil then
                    break
                end
                if v389.Name == 'Ammo' and v389:IsA('IntValue') then
                    v389.Value = 99999
                end
            end
        else
            local v390, v391, v392 = ipairs(game.ReplicatedStorage.Weapons:GetDescendants())

            while true do
                local v393

                v392, v393 = v390(v391, v392)

                if v392 == nil then
                    break
                end
                if v393.Name == 'Ammo' and (v393:IsA('IntValue') and u383[v393.Parent.Name]) then
                    v393.Value = u383[v393.Parent.Name]
                end
            end
        end
    end,
})

getgenv().sounds = {
    hitsoundsenabled = false,
    hitsoundvolume = 1,
    hitsoundselected = '',
    killsoundsenabled = false,
    killsoundvolume = 1,
    killsoundselected = '',
}

local u394 = {
    Vineboom = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/vine-boom.mp3',
    Skeet = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/skeet.mp3',
    Pierce = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/pierce.mp3',
    Click = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/click.mp3',
    Click2 = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/click2.mp3',
    Pop = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/pop.mp3',
    Reg = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/reg.mp3',
    Ting = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/ting.mp3',
    Aimboost = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/aimmy.mp3',
    Neverlose = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Neverlose.mp3',
    Rust = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Rust%20Headshot.mp3',
    CSGO = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/CSGO.mp3',
    Cod = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Cod.mp3',
    Sparkle = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Fairy1.mp3',
    ['Sparkle 2'] = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Fairy2.mp3',
    Fatality = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Fatality.mp3',
    ['Fatality 2'] = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Fatality%202.mp3',
    Bameware = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Bameware.mp3',
    Hentai = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/hentai-moan.mp3',
    ['Hentai 2'] = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Hentai%201.mp3',
    ['Hentai 3'] = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Hentai%202.mp3',
    ['Hentai 4'] = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Hentai%203.mp3',
    Lazer = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Lazer.mp3',
    Minecraft = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/minecraft_hit_soundmp3converter.mp3',
    Xp = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Minecraft%20XP.mp3',
    Bow = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Bow.mp3',
    Rifk7 = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Rifk7.mp3',
    Sex = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Spanish%20Moan.mp3',
    StaryKrow = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/StaryKrow.mp3',
    ['TF2 Crit'] = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/TF2%20Critical%20Hit.mp3',
    ['TF2 Normal'] = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/TF2%20Default%20Hitsound.mp3',
    Error = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Windows%20XP%20Error.mp3',
    Bat = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Bat%20Hit.mp3',
    ['Among Us'] = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Among%20Us%20Kill.mp3',
    ['Sit NN'] = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/1nn.mp3',
    ['PubG Pan'] = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Pubg%20Pan.mp3',
    Bonk = 'https://raw.githubusercontent.com/toasty-dev/pissblox/main/hitsounds/Bonk.mp3',
}
local _HitSounds = _Gun:AddRightGroupbox('Hit Sounds')

_HitSounds:AddToggle('hitsoundstoggle', {
    Text = 'Hit Sounds',
    Default = false,
    Tooltip = 'Toggles hit sounds.',
    Callback = function(p396)
        getgenv().sounds.hitsoundsenabled = p396
    end,
})
_HitSounds:AddDropdown('hitsounddropdown', {
    Values = {
        'Vineboom',
        'Skeet',
        'Pierce',
        'Click',
        'Click2',
        'Pop',
        'Reg',
        'Aimboost',
        'Ting',
        'Neverlose',
        'Rust',
        'CSGO',
        'Cod',
        'Sparkle',
        'Sparkle 2',
        'Fatality',
        'Fatality 2',
        'Bameware',
        'Hentai',
        'Hentai 2',
        'Hentai 3',
        'Hentai 4',
        'Sex',
        'Lazer',
        'Minecraft',
        'Xp',
        'Bow',
        'Rifk7',
        'StaryKrow',
        'TF2 Crit',
        'TF2 Normal',
        'Error',
        'Bat',
        'Among Us',
        'Sit NN',
        'PubG Pan',
        'Bonk',
    },
    Default = 0,
    Multi = false,
    Text = 'Hit Sound',
    Tooltip = 'Selects what hit sound is played.',
    Callback = function(p397)
        local v398 = u394[p397]

        if v398 then
            getgenv().sounds.hitsoundselected = LoadCustomAsset(v398)
        end
    end,
})
_HitSounds:AddSlider('hitsoundvolumeslider', {
    Text = 'Volume',
    Default = 1,
    Min = 0,
    Max = 10,
    Rounding = 2,
    Compact = false,
    Callback = function(p399)
        getgenv().sounds.hitsoundvolume = p399
    end,
})
_LocalPlayer.Additionals.TotalDamage.Changed:Connect(function(p400)
    if p400 ~= 0 and getgenv().sounds.hitsoundsenabled then
        local _Sound = Instance.new('Sound')

        _Sound.Volume = getgenv().sounds.hitsoundvolume
        _Sound.PlayOnRemove = true
        _Sound.SoundId = getgenv().sounds.hitsoundselected
        _Sound.Parent = game:GetService('CoreGui')

        _Sound:Destroy()
    end
end)

local _KillSounds = _Gun:AddRightGroupbox('Kill Sounds')

_KillSounds:AddToggle('killsoundstoggle', {
    Text = 'Kill Sounds',
    Default = false,
    Tooltip = 'Toggles kill sounds.',
    Callback = function(p403)
        getgenv().sounds.killsoundsenabled = p403
    end,
})
_KillSounds:AddDropdown('killsounddropdown', {
    Values = {
        'Vineboom',
        'Skeet',
        'Pierce',
        'Click',
        'Click2',
        'Pop',
        'Reg',
        'Aimboost',
        'Ting',
        'Neverlose',
        'Rust',
        'CSGO',
        'Cod',
        'Sparkle',
        'Sparkle 2',
        'Fatality',
        'Fatality 2',
        'Bameware',
        'Hentai',
        'Hentai 2',
        'Hentai 3',
        'Hentai 4',
        'Sex',
        'Lazer',
        'Minecraft',
        'Xp',
        'Bow',
        'Rifk7',
        'StaryKrow',
        'TF2 Crit',
        'TF2 Normal',
        'Error',
        'Bat',
        'Among Us',
        'Sit NN',
        'PubG Pan',
        'Bonk',
    },
    Default = 0,
    Multi = false,
    Text = 'Kill Sound',
    Tooltip = 'Selects what kill sound is played.',
    Callback = function(p404)
        local v405 = u394[p404]

        if v405 then
            getgenv().sounds.killsoundselected = LoadCustomAsset(v405)
        end
    end,
})
_KillSounds:AddSlider('killsoundvolumeslider', {
    Text = 'Volume',
    Default = 1,
    Min = 0,
    Max = 10,
    Rounding = 2,
    Compact = false,
    Callback = function(p406)
        getgenv().sounds.killsoundvolume = p406
    end,
})

local _Bhop = _Player:AddLeftGroupbox('Bhop')

getgenv().bhopsettings = {
    toggled = false,
    speed = 30,
    autojump = false,
    method = 'Boost',
}

_RunService.PreRender:Connect(function()
    if getgenv().bhopsettings.toggled then
        local _LookVector = _CurrentCamera.CFrame.LookVector
        local v409 = 0
        local v410 = 0

        if getgenv().bhopsettings.autojump or _UserInputService:IsKeyDown(Enum.KeyCode.Space) and not _LocalPlayer.PlayerGui.GUI.Main.GlobalChat.Visible then
            if not getgenv().bhopsettings.autojump then
                _LocalPlayer.Character.Humanoid.Jump = true
            end
            if getgenv().bhopsettings.method ~= 'Boost' then
                if getgenv().bhopsettings.method == 'Legit' then
                    if _UserInputService:IsKeyDown(Enum.KeyCode.W) then
                        _LocalPlayer.Character.Humanoid.Jump = true
                    end
                    if _UserInputService:IsKeyDown(Enum.KeyCode.S) then
                        _LocalPlayer.Character.Humanoid.Jump = true
                    end
                    if _UserInputService:IsKeyDown(Enum.KeyCode.D) then
                        _LocalPlayer.Character.Humanoid.Jump = true
                    end
                    if _UserInputService:IsKeyDown(Enum.KeyCode.A) then
                        _LocalPlayer.Character.Humanoid.Jump = true
                    end
                end
            else
                if _UserInputService:IsKeyDown(Enum.KeyCode.W) then
                    v409 = v409 + _LookVector.X
                    v410 = v410 + _LookVector.Z
                    _LocalPlayer.Character.Humanoid.Jump = true
                end
                if _UserInputService:IsKeyDown(Enum.KeyCode.S) then
                    v409 = v409 - _LookVector.X
                    v410 = v410 - _LookVector.Z
                    _LocalPlayer.Character.Humanoid.Jump = true
                end
                if _UserInputService:IsKeyDown(Enum.KeyCode.D) then
                    v409 = v409 - _LookVector.Z
                    v410 = v410 + _LookVector.X
                    _LocalPlayer.Character.Humanoid.Jump = true
                end
                if _UserInputService:IsKeyDown(Enum.KeyCode.A) then
                    v409 = v409 + _LookVector.Z
                    v410 = v410 - _LookVector.X
                    _LocalPlayer.Character.Humanoid.Jump = true
                end

                local v411 = Vector3.new(v409, 0, v410)

                if v411.Magnitude > 0 then
                    local v412 = v411.Unit * getgenv().bhopsettings.speed

                    _LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(v412.X, _LocalPlayer.Character.HumanoidRootPart.Velocity.Y, v412.Z)
                end
            end
        end
    end
end)
_Bhop:AddToggle('bhoptoggle', {
    Text = 'Bhop',
    Default = false,
    Tooltip = 'Toggles bhop, which is basically speed.',
    Callback = function(p413)
        getgenv().bhopsettings.toggled = p413
    end,
})
_Bhop:AddDropdown('bhoptypedropdown', {
    Values = {
        'Boost',
        'Legit',
    },
    Default = 1,
    Multi = false,
    Text = 'Bhop Type',
    Tooltip = 'How the bhop functions.',
    Callback = function(p414)
        getgenv().bhopsettings.method = p414
    end,
})
_Bhop:AddToggle('bhopautojumptoggle', {
    Text = 'Auto Jump',
    Default = false,
    Tooltip = 'Toggles kill sounds.',
    Callback = function(p415)
        getgenv().bhopsettings.autojump = p415
    end,
})

if getgenv().bhopsettings.method == 'Boost' then
    _Bhop:AddSlider('bhopspeedslider', {
        Text = 'Speed',
        Default = 30,
        Min = 10,
        Max = 500,
        Rounding = 2,
        Compact = false,
        Callback = function(p416)
            getgenv().bhopsettings.speed = p416
        end,
    })
end

local _WalkSpeed = _Player:AddLeftGroupbox('Walk Speed')

getgenv().wssettings = {
    toggled = false,
    speed = 30,
}

_RunService.PreRender:Connect(function()
    if getgenv().wssettings.toggled and not _LocalPlayer.PlayerGui.GUI.Main.GlobalChat.Visible then
        local _LookVector2 = _CurrentCamera.CFrame.LookVector
        local v419 = 0
        local v420 = 0

        if _UserInputService:IsKeyDown(Enum.KeyCode.W) then
            v419 = v419 + _LookVector2.X
            v420 = v420 + _LookVector2.Z
        end
        if _UserInputService:IsKeyDown(Enum.KeyCode.S) then
            v419 = v419 - _LookVector2.X
            v420 = v420 - _LookVector2.Z
        end
        if _UserInputService:IsKeyDown(Enum.KeyCode.D) then
            v419 = v419 - _LookVector2.Z
            v420 = v420 + _LookVector2.X
        end
        if _UserInputService:IsKeyDown(Enum.KeyCode.A) then
            v419 = v419 + _LookVector2.Z
            v420 = v420 - _LookVector2.X
        end

        local v421 = Vector3.new(v419, 0, v420)

        if v421.Magnitude > 0 then
            local v422 = v421.Unit * getgenv().wssettings.speed

            _LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(v422.X, _LocalPlayer.Character.HumanoidRootPart.Velocity.Y, v422.Z)
        end
    end
end)
_WalkSpeed:AddToggle('walkspeedtoggle', {
    Text = 'Walk Speed',
    Default = false,
    Tooltip = 'Toggles walkspeed modification.',
    Callback = function(p423)
        getgenv().wssettings.toggled = p423
    end,
})
_WalkSpeed:AddSlider('wsspeedslider', {
    Text = 'Speed',
    Default = 30,
    Min = 1,
    Max = 500,
    Rounding = 2,
    Compact = false,
    Callback = function(p424)
        getgenv().wssettings.speed = p424
    end,
})

local _AntiAim = _Player:AddLeftGroupbox('Anti Aim')

getgenv().antiaim = {
    spinspeed = 50,
    spintoggled = false,
}

_RunService.PreRender:Connect(function(p426)
    if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
        if getgenv().antiaim.spintoggled then
            _LocalPlayer.Character.Humanoid.AutoRotate = false
            _LocalPlayer.Character.HumanoidRootPart.CFrame = _LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.Angles(0, math.rad(getgenv().antiaim.spinspeed * p426), 0)
        else
            _LocalPlayer.Character.Humanoid.AutoRotate = true
        end
    end
end)
_AntiAim:AddToggle('spintoggled', {
    Text = 'Spinbot Toggled',
    Default = false,
    Tooltip = 'Toggles spinbot.',
    Callback = function(p427)
        getgenv().antiaim.spintoggled = p427
    end,
})
_AntiAim:AddSlider('spinspeedslider', {
    Text = 'Spin Speed',
    Default = 50,
    Min = 1,
    Max = 200,
    Rounding = 2,
    Compact = false,
    Callback = function(p428)
        getgenv().antiaim.spinspeed = p428
    end,
})
_Player:AddLeftGroupbox('Noclip'):AddButton({
    Text = 'Noclip',
    DoubleClick = false,
    Tooltip = 'Enables NoClip',
    Func = function()
        _RunService.PreRender:Connect(function()
            if _LocalPlayer.Character then
                local v429, v430, v431 = pairs(_LocalPlayer.Character:GetDescendants())

                while true do
                    local v432

                    v431, v432 = v429(v430, v431)

                    if v431 == nil then
                        break
                    end
                    if v432:IsA('BasePart') and v432.CanCollide then
                        v432.CanCollide = false
                    end
                end
            end
        end)
        u1:Notify('Noclip On', 3)
    end,
})

local _Thirdperson = _Player:AddRightGroupbox('Thirdperson')

getgenv().thirdperson = {
    thirdpersondist = 10,
    toggled = false,
}

_Thirdperson:AddToggle('thirdpersontoggle', {
    Text = 'Third Person',
    Default = false,
    Tooltip = 'Enables thirdperson',
    Callback = function(p434)
        getgenv().thirdperson.toggled = p434
    end,
})
_Thirdperson:AddSlider('cameradistanceslider', {
    Text = 'Camera Distance',
    Default = 10,
    Min = 1,
    Max = 20,
    Rounding = 2,
    Compact = false,
    Callback = function(p435)
        getgenv().thirdperson.thirdpersondist = p435
    end,
})
_Thirdperson:AddLabel('Third Person Key'):AddKeyPicker('thirdperkey', {
    Default = 'B',
    NoUI = true,
    Text = 'Third Person Key',
    Mode = 'Hold',
})
_Thirdperson:AddDropdown('thirdpersonactivation', {
    Values = {
        'Hold',
        'Toggle',
        'Always',
    },
    Default = 1,
    Multi = false,
    Text = 'Activation Method',
    Tooltip = 'How the thirdperson activates off the keybind.',
    Callback = function(p436)
        Options.thirdperkey:SetValue({
            Options.thirdperkey.Value,
            p436,
        })
    end,
})
_RunService.PostSimulation:Connect(function()
    if _LocalPlayer.Character ~= nil and getgenv().thirdperson.toggled then
        if Options.thirdperkey:GetState() then
            _LocalPlayer.CameraMinZoomDistance = getgenv().thirdperson.thirdpersondist
            _LocalPlayer.CameraMaxZoomDistance = getgenv().thirdperson.thirdpersondist
            _LocalPlayer.CameraMode = Enum.CameraMode.Classic
        else
            _LocalPlayer.CameraMinZoomDistance = 0
            _LocalPlayer.CameraMaxZoomDistance = 0
            _LocalPlayer.CameraMode = Enum.CameraMode.LockFirstPerson
        end
    end
end)

local _FOV = _Player:AddRightGroupbox('FOV')

getgenv().fovsettings = {
    fovchanging = true,
    gyatfov = 75,
}

_FOV:AddToggle('thirdpersontoggle', {
    Text = 'Fov Modification',
    Default = false,
    Tooltip = 'Enables the ability to change your camera FOV past normal limits.',
    Callback = function(p438)
        getgenv().fovsettings.fovchanging = p438
    end,
})
_FOV:AddSlider('fovslider', {
    Text = 'Fov',
    Default = 75,
    Min = 20,
    Max = 120,
    Rounding = 0,
    Compact = false,
    Callback = function(p439)
        getgenv().fovsettings.gyatfov = p439
    end,
})
_RunService.PostSimulation:Connect(function()
    if getgenv().fovsettings.fovchanging then
        _CurrentCamera.FieldOfView = getgenv().fovsettings.gyatfov
    end
end)
_Misc:AddLeftGroupbox('FPS Boosting'):AddButton({
    Text = 'Clear Dev Console',
    DoubleClick = false,
    Tooltip = 'Clears the console for more FPS',
    Func = function()
        local _ClientLog = game:GetService('CoreGui'):WaitForChild('DevConsoleMaster'):WaitForChild('DevConsoleWindow'):WaitForChild('DevConsoleUI'):WaitForChild('MainView'):WaitForChild('ClientLog')
        local v441 = next
        local v442, v443 = _ClientLog:GetChildren()

        while true do
            local v444

            v443, v444 = v441(v442, v443)

            if v443 == nil then
                break
            end
            if v444:IsA('GuiObject') and v444.Name == v444.Name:match('%d+') then
                v444:Destroy()
            end
        end
    end,
})
_Misc:AddLeftGroupbox('Anti-Votekick'):AddToggle('antivotekicktoggle', {
    Text = 'Anti-Votekick',
    Default = false,
    Tooltip = 'Enables the anti-votekick, which kicks you and then rejoins.',
    Callback = function(p445)
        if p445 then
            _ReplicatedStorage.Events.SendMsg.OnClientEvent:Connect(function(p446)
                local v447 = string.split(p446, ' ')

                if _Players:FindFirstChild(v447[1]) and (v447[7] == '2' and v447[12] == _LocalPlayer.Name) then
                    game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, game.JobId, _LocalPlayer)
                end
            end)
        end
    end,
})

local _TrashTalk = _Misc:AddRightGroupbox('Trash Talk')

getgenv().trashtalk = {
    toggled = false,
    frequency = 1,
}

_TrashTalk:AddToggle('trashtalktoggle', {
    Text = 'Trash Talk',
    Default = false,
    Tooltip = 'Calls people mean things to be funny',
    Callback = function(p449)
        getgenv().trashtalk.toggled = p449
    end,
})
_TrashTalk:AddSlider('trashtalkfrequencyslider', {
    Text = 'Frequency',
    Default = 100,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Compact = false,
    Callback = function(p450)
        getgenv().trashtalk.frequency = p450
    end,
})

local u451 = {
    'Sit',
    'Get good bro',
    'Brother aimbot at the sky',
    'Wth is your aim bro?',
    'Your bad',
    'Install AimLabs',
    "Don't votekick im legit bro",
    'Counterblox has one good anticheat guys',
    'Ezgg',
    'Anti-votekick is a thing just saying',
    'Record me bro it bans me faster',
    'Report Toasty',
    'You are actually garbage',
    'Dont shoot the alpha...',
    'Skill',
    'Just use solaris. lol, makes your aim actually good',
    'solaris. lol >>>',
    'You need to use Aimlabs bro lol',
    'Just worse',
    'You still reloading?',
    'Good shoots man',
    'Your slow',
    'Download Aimbot',
    "It's my gaming chair kid",
    'solaris. lol on top',
    'Genuine clown',
    'Kay Why Es, sound it out',
    'Clip me',
    'Bad',
    'Maybe you should get solaris. lol, Its free',
    ':clown:',
}

_LocalPlayer.Status.Kills.Changed:Connect(function(p452)
    if p452 ~= 0 and getgenv().sounds.killsoundsenabled then
        local _Sound2 = Instance.new('Sound')

        _Sound2.Volume = getgenv().sounds.killsoundvolume
        _Sound2.PlayOnRemove = true
        _Sound2.SoundId = getgenv().sounds.killsoundselected
        _Sound2.Parent = game:GetService('CoreGui')

        _Sound2:Destroy()
    end
    if p452 ~= 0 and (getgenv().trashtalk.toggled and math.random() < getgenv().trashtalk.frequency) then
        _ReplicatedStorage.Events.PlayerChatted:FireServer(u451[math.random(1, #u451)])
    end
end)

local _UiOptions = _UI:AddLeftGroupbox('Ui Options')

_UiOptions:AddButton('Unload', function()
    u1:Unload()
end)
_UiOptions:AddLabel('Menu bind'):AddKeyPicker('MenuKeybind', {
    Default = 'End',
    NoUI = true,
    Text = 'Menu keybind',
})

u1.ToggleKeybind = Options.MenuKeybind

_UiOptions:AddToggle('watermarktoggle', {
    Text = 'Water Mark',
    Default = false,
    Tooltip = 'Enables the watermark',
    Callback = function(p455)
        if p455 then
            u1:SetWatermark('solaris.lol | v1.0.0')
            u1:SetWatermarkVisibility(true)
        else
            u1:SetWatermarkVisibility(false)
        end
    end,
})
v2:SetLibrary(u1)
v2:SetFolder('solarislolcb')
v2:BuildConfigSection(_Configs)
v2:LoadAutoloadConfig()
u1:Notify('Finished Loading', 3)
