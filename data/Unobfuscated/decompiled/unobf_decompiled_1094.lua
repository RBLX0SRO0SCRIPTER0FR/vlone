
local v1 = 'https://raw.githubusercontent.com/khen791/library/main/'
local u2 = loadstring(game:HttpGet(v1 .. 'main.txt'))()

u2:Notify('Wait Loading...')
wait(1)

local v3 = loadstring(game:HttpGet(v1 .. 'nini/ThemeManager.lua'))()
local v4 = loadstring(game:HttpGet(v1 .. 'nini/SaveManager.lua'))()

game:GetService('RunService')

local _ = workspace.CurrentCamera
local _Players = game:GetService('Players')

game:GetService('ReplicatedStorage')

local _LocalPlayer = _Players.LocalPlayer
local v7 = u2:CreateWindow({
    Title = '8blag.cc [khen.cc]',
    Center = true,
    AutoShow = true,
    Size = UDim2.new(0, 425, 0, 360),
})
local v8 = {
    combat = v7:AddTab('Combat'),
    rage = v7:AddTab('Rage'),
    visuals = v7:AddTab('Visuals'),
    fun = v7:AddTab('Fun'),
    UI = v7:AddTab('UI'),
}

getgenv().camlock = {
    target_part = 'HumanoidRootPart',
    prediction = {
        enabled = true,
        amount = 0.1,
    },
    resolver = false,
    smoothing = 1,
    easing = {
        style = Enum.EasingStyle.Sine,
        direction = Enum.EasingDirection.InOut,
    },
    shake = {
        x = 0,
        y = 0,
        z = 0,
    },
    fov = {
        visible = true,
        radius = 30,
        transparency = 1,
        thickness = 0.7,
        color = Color3.fromRGB(255, 0, 0),
    },
}
getgenv().autoair = {
    enabled = false,
    delay = false,
    delay_amount = 0.2,
    state = 'Jump',
}
getgenv().hit = {
    detection = false,
    logs = false,
    notify_duration = 1,
    sound_enabled = false,
    sound_id = 'Skeet',
    sound_volume = 1,
}
getgenv().strafe = {
    enabled = false,
    speed = 2,
    height = 0,
    distance = 10,
}
getgenv().cframewalk = {
    enabled = false,
    speed = 1,
}
getgenv().velocity_desync = {
    enabled = false,
    velocity = 16384,
    flag_rate = 1000,
    render_wait = true,
}
getgenv().anti_aim = {
    enabled = false,
    x = 100,
    y = 100,
    z = 100,
    render_wait = true,
}
getgenv().prediction_break = {
    enabled = false,
    x = 0,
    y = 0,
    z = 0,
    render_wait = true,
    use_custom_velocity = false,
}
getgenv().gun_module = {
    enabled = false,
    max_ammo = 60000,
    current_ammo = 50000,
    auto_refill = true,
}
getgenv().crosshair = {
    enabled = false,
    refreshrate = 0,
    mode = 'center',
    position = Vector2.new(0, 0),
    width = 1.5,
    length = 10,
    radius = 11,
    color = Color3.fromRGB(143, 48, 167),
    spin = true,
    spin_speed = 150,
    spin_max = 340,
    spin_style = Enum.EasingStyle.Circular,
    resize = true,
    resize_speed = 150,
    resize_min = 5,
    resize_max = 22,
}

local u9 = nil

u9 = hookfunction(Drawing.new, function(p10, p11)
    local v12 = u9(p10)
    local v13 = next
    local v14 = p11 or {}
    local v15 = nil

    while true do
        local v16

        v15, v16 = v13(v14, v15)

        if v15 == nil then
            break
        end

        v12[v15] = v16
    end

    return v12
end)

local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _TweenService = game:GetService('TweenService')
local _CurrentCamera = workspace.CurrentCamera
local u21 = {
    crosshair = {},
    text = {
        Drawing.new('Text', {
            Size = 13,
            Font = 2,
            Outline = true,
            Text = '8blag',
            Color = Color3.new(103, 89, 179),
        }),
        Drawing.new('Text', {
            Size = 13,
            Font = 2,
            Outline = true,
            Text = '.cc',
        }),
    },
}
local u22 = 0

for v23 = 1, 4 do
    local v24 = v23

    u21.crosshair[v24] = Drawing.new('Line')
    u21.crosshair[v24 + 4] = Drawing.new('Line')
end

function solve(p25, p26)
    return Vector2.new(math.sin(math.rad(p25)) * p26, math.cos(math.rad(p25)) * p26)
end

_RunService.PostSimulation:Connect(function()
    local v27 = tick()

    if v27 - u22 > crosshair.refreshrate then
        u22 = v27

        local v28 = crosshair.mode == 'center' and _CurrentCamera.ViewportSize / 2 or (crosshair.mode == 'mouse' and _UserInputService:GetMouseLocation() or crosshair.position)
        local v29 = u21.text[1]
        local v30 = u21.text[2]

        v29.Visible = crosshair.enabled
        v30.Visible = crosshair.enabled

        if crosshair.enabled then
            local v31 = v29.TextBounds.X + v30.TextBounds.X

            v29.Position = v28 + Vector2.new(-v31 / 2, crosshair.radius + (crosshair.resize and crosshair.resize_max or crosshair.length) + 15)
            v30.Position = v29.Position + Vector2.new(v29.TextBounds.X)
            v30.Color = crosshair.color

            for v32 = 1, 4 do
                local v33 = u21.crosshair[v32]
                local v34 = u21.crosshair[v32 + 4]
                local v35 = (v32 - 1) * 90
                local _length = crosshair.length

                if crosshair.spin then
                    v35 = v35 + _TweenService:GetValue(-v27 * crosshair.spin_speed % crosshair.spin_max / 360, crosshair.spin_style, Enum.EasingDirection.InOut) * 360
                end
                if crosshair.resize then
                    local v37 = tick() * crosshair.resize_speed % 180

                    _length = crosshair.resize_min + math.sin(math.rad(v37)) * crosshair.resize_max
                end

                v34.Visible = true
                v34.Color = crosshair.color
                v34.From = v28 + solve(v35, crosshair.radius)
                v34.To = v28 + solve(v35, crosshair.radius + _length)
                v34.Thickness = crosshair.width
                v33.Visible = true
                v33.From = v28 + solve(v35, crosshair.radius - 1)
                v33.To = v28 + solve(v35, crosshair.radius + _length + 1)
                v33.Thickness = crosshair.width + 1.5
            end
        else
            for v38 = 1, 4 do
                u21.crosshair[v38].Visible = false
                u21.crosshair[v38 + 4].Visible = false
            end
        end
    end
end)

local u39 = {
    Bameware = 'rbxassetid://3124331820',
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
    Neverlose = 'rbxassetid://6534948092',
    Fatality = 'rbxassetid://6534947869',
    Bonk = 'rbxassetid://5766898159',
    Minecraft = 'rbxassetid://4018616850',
}
local _Circle = Drawing.new('Circle')

_Circle.Transparency = camlock.fov.transparency
_Circle.Thickness = camlock.fov.thickness
_Circle.Color = camlock.fov.color
_Circle.Filled = false

local _ScreenGui = Instance.new('ScreenGui')
local _ImageButton = Instance.new('ImageButton')
local _UICorner = Instance.new('UICorner')
local u44 = nil
local u45 = false

_ScreenGui.Name = 'ExtortGUI'
_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.ResetOnSpawn = false
_ImageButton.Name = 'LockButton'
_ImageButton.Parent = _ScreenGui
_ImageButton.Active = true
_ImageButton.Draggable = true
_ImageButton.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
_ImageButton.BackgroundTransparency = 0.35
_ImageButton.Size = UDim2.new(0, 90, 0, 90)
_ImageButton.Image = 'rbxassetid://134820707156642'
_ImageButton.Position = UDim2.new(0.5, -25, 0.5, -25)
_UICorner.CornerRadius = UDim.new(0.2, 0)
_UICorner.Parent = _ImageButton

local _MainSettings = v8.combat:AddLeftGroupbox('Main Settings')
local _ShakeSettings = v8.combat:AddRightGroupbox('Shake Settings')
local _FOVSettings = v8.combat:AddLeftGroupbox('FOV Settings')
local _AirSettings = v8.combat:AddRightGroupbox('Air Settings')
local _HitSettings = v8.combat:AddLeftGroupbox('Hit Settings')
local _TargetStrafe = v8.rage:AddLeftGroupbox('Target Strafe')
local _CFrameWalk = v8.rage:AddLeftGroupbox('CFrame Walk')
local _VelocityDesync = v8.rage:AddRightGroupbox('Velocity Desync')
local _AntiAim = v8.rage:AddRightGroupbox('Anti Aim')
local _PredictionBreak = v8.rage:AddRightGroupbox('Prediction Break')
local _GunModule = v8.fun:AddLeftGroupbox('Gun Module')

v8.visuals:AddLeftGroupbox('Crosshair'):AddToggle('enabled', {
    Text = 'Enabled',
    Default = getgenv().crosshair.enabled,
    Callback = function(p57)
        getgenv().crosshair.enabled = p57
    end,
})
v8.visuals:AddLeftGroupbox('Crosshair'):AddDropdown('crosshair_mode', {
    Values = {
        'Center',
        'Mouse',
        'Custom',
    },
    Default = 'Center',
    Text = 'Crosshair Mode',
    Callback = function(p58)
        if p58 == 'Center' then
            getgenv().crosshair.mode = 'center'
        elseif p58 == 'Mouse' then
            getgenv().crosshair.mode = 'mouse'
        elseif p58 == 'Custom' then
            getgenv().crosshair.mode = 'custom'
        end
    end,
})

local u59 = {
    Galaxy = {
        SkyboxBk = 'rbxassetid://155657655',
        SkyboxDn = 'rbxassetid://155674246',
        SkyboxFt = 'rbxassetid://155657609',
        SkyboxLf = 'rbxassetid://155657671',
        SkyboxRt = 'rbxassetid://155657619',
        SkyboxUp = 'rbxassetid://155674931',
    },
    Sunset = {
        SkyboxBk = 'rbxassetid://323493360',
        SkyboxDn = 'rbxassetid://323493329',
        SkyboxFt = 'rbxassetid://323493271',
        SkyboxLf = 'rbxassetid://323493295',
        SkyboxRt = 'rbxassetid://323493310',
        SkyboxUp = 'rbxassetid://323493345',
    },
}
local u60 = false
local u61 = 'Galaxy'

local function u63()
    local _Sky = game.Lighting:FindFirstChildOfClass('Sky')

    if _Sky then
        _Sky:Destroy()
    end
end
local function u67(p64)
    u63()

    local v65 = u59[p64]

    if v65 then
        local _Sky2 = Instance.new('Sky')

        _Sky2.Name = p64 .. 'Skybox'
        _Sky2.Parent = game.Lighting
        _Sky2.SkyboxBk = v65.SkyboxBk
        _Sky2.SkyboxDn = v65.SkyboxDn
        _Sky2.SkyboxFt = v65.SkyboxFt
        _Sky2.SkyboxLf = v65.SkyboxLf
        _Sky2.SkyboxRt = v65.SkyboxRt
        _Sky2.SkyboxUp = v65.SkyboxUp
    end
end

local _Skybox = v8.visuals:AddRightGroupbox('Skybox')

_Skybox:AddToggle('EnableSkybox', {
    Text = 'Enable Skybox',
    Default = u60,
    Callback = function(p69)
        u60 = p69

        if u60 then
            u67(u61)
        else
            u63()
        end
    end,
})
_Skybox:AddDropdown('SelectSkybox', {
    Text = 'Select Skybox',
    Values = {
        'Galaxy',
        'Sunset',
    },
    Default = u61,
    Callback = function(p70)
        u61 = p70

        if u60 then
            u67(u61)
        end
    end,
})
_MainSettings:AddDropdown('target_part', {
    Values = {
        'HumanoidRootPart',
        'UpperTorso',
        'LowerTorso',
        'Head',
    },
    Default = camlock.target_part,
    Text = 'Target Part',
    Callback = function(p71)
        camlock.target_part = p71
    end,
})
_MainSettings:AddToggle('prediction', {
    Text = 'Prediction',
    Default = camlock.prediction.enabled,
    Callback = function(p72)
        camlock.prediction.enabled = p72
    end,
})
_MainSettings:AddInput('prediction_amount', {
    Default = camlock.prediction.amount,
    Text = 'Prediction Amount',
    Callback = function(p73)
        camlock.prediction.amount = tonumber(p73) or 0.1
    end,
})
_MainSettings:AddInput('smoothing', {
    Default = camlock.smoothing,
    Text = 'Smoothing',
    Callback = function(p74)
        camlock.smoothing = tonumber(p74) or 1
    end,
})
_MainSettings:AddDropdown('easing_style', {
    Values = {
        'Linear',
        'Sine',
        'Back',
        'Quad',
        'Quart',
        'Quint',
        'Bounce',
        'Elastic',
    },
    Default = 'Sine',
    Text = 'Easing Style',
    Callback = function(p75)
        camlock.easing.style = Enum.EasingStyle[p75]
    end,
})
_MainSettings:AddDropdown('easing_direction', {
    Values = {
        'In',
        'Out',
        'InOut',
    },
    Default = 'InOut',
    Text = 'Easing Direction',
    Callback = function(p76)
        camlock.easing.direction = Enum.EasingDirection[p76]
    end,
})
_MainSettings:AddToggle('resolver', {
    Text = 'Resolver',
    Default = camlock.resolver,
    Callback = function(p77)
        camlock.resolver = p77
    end,
})
_ShakeSettings:AddInput('shake_x', {
    Default = camlock.shake.x,
    Text = 'Shake X',
    Callback = function(p78)
        camlock.shake.x = tonumber(p78) or 0
    end,
})
_ShakeSettings:AddInput('shake_y', {
    Default = camlock.shake.y,
    Text = 'Shake Y',
    Callback = function(p79)
        camlock.shake.y = tonumber(p79) or 0
    end,
})
_ShakeSettings:AddInput('shake_z', {
    Default = camlock.shake.z,
    Text = 'Shake Z',
    Callback = function(p80)
        camlock.shake.z = tonumber(p80) or 0
    end,
})
_FOVSettings:AddToggle('fov_visible', {
    Text = 'FOV Visible',
    Default = camlock.fov.visible,
    Callback = function(p81)
        camlock.fov.visible = p81
    end,
})
_FOVSettings:AddInput('fov_radius', {
    Default = camlock.fov.radius,
    Text = 'FOV Radius',
    Callback = function(p82)
        camlock.fov.radius = tonumber(p82) or 30
    end,
})
_FOVSettings:AddInput('fov_transparency', {
    Default = camlock.fov.transparency,
    Text = 'FOV Transparency',
    Callback = function(p83)
        camlock.fov.transparency = tonumber(p83) or 1
        _Circle.Transparency = camlock.fov.transparency
    end,
})
_FOVSettings:AddInput('fov_thickness', {
    Default = camlock.fov.thickness,
    Text = 'FOV Thickness',
    Callback = function(p84)
        camlock.fov.thickness = tonumber(p84) or 0.7
        _Circle.Thickness = camlock.fov.thickness
    end,
})
_AirSettings:AddToggle('enabled', {
    Text = 'Auto Air',
    Default = autoair.enabled,
    Callback = function(p85)
        autoair.enabled = p85
    end,
})
_AirSettings:AddInput('delay_amount', {
    Default = autoair.delay_amount,
    Text = 'Delay Amount',
    Callback = function(p86)
        autoair.delay_amount = tonumber(p86) or 0.2
    end,
})
_AirSettings:AddDropdown('state', {
    Values = {
        'Jump',
        'Freefall',
    },
    Default = autoair.state,
    Text = 'Auto Air State',
    Callback = function(p87)
        autoair.state = p87
    end,
})
_HitSettings:AddToggle('detection', {
    Text = 'Hit Detection',
    Default = hit.detection,
    Callback = function(p88)
        hit.detection = p88
    end,
})
_HitSettings:AddToggle('logs', {
    Text = 'Hit Logs',
    Default = hit.logs,
    Callback = function(p89)
        hit.logs = p89
    end,
})
_HitSettings:AddToggle('sound_enabled', {
    Text = 'Hit Sound',
    Default = hit.sound_enabled,
    Callback = function(p90)
        hit.sound_enabled = p90
    end,
})
_HitSettings:AddInput('notify_duration', {
    Default = hit.notify_duration,
    Text = 'Notify Duration',
    Callback = function(p91)
        hit.notify_duration = tonumber(p91) or 1
    end,
})
_HitSettings:AddDropdown('sounds', {
    Values = {
        'Bameware',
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
        'Neverlose',
        'Fatality',
        'Bonk',
        'Minecraft',
    },
    Default = hit.sound_id,
    Text = 'Target Part',
    Callback = function(p92)
        hit.sound_id = p92
    end,
})
_HitSettings:AddInput('sound_volume', {
    Default = hit.sound_volume,
    Text = 'Sound Volume',
    Callback = function(p93)
        hit.sound_volume = tonumber(p93) or 1
    end,
})
_TargetStrafe:AddToggle('enabled', {
    Text = 'Enabled',
    Default = strafe.enabled,
    Callback = function(p94)
        strafe.enabled = p94
    end,
})
_TargetStrafe:AddInput('speed', {
    Default = strafe.speed,
    Text = 'Speed',
    Callback = function(p95)
        strafe.speed = tonumber(p95) or 2
    end,
})
_TargetStrafe:AddInput('height', {
    Default = strafe.height,
    Text = 'Height',
    Callback = function(p96)
        strafe.height = tonumber(p96) or 0
    end,
})
_TargetStrafe:AddInput('distance', {
    Default = strafe.distance,
    Text = 'Distance',
    Callback = function(p97)
        strafe.distance = tonumber(p97) or 10
    end,
})
_CFrameWalk:AddToggle('enabled', {
    Text = 'Enabled',
    Default = cframewalk.enabled,
    Callback = function(p98)
        cframewalk.enabled = p98
    end,
})
_CFrameWalk:AddInput('speed', {
    Default = cframewalk.speed,
    Text = 'Speed',
    Callback = function(p99)
        cframewalk.speed = tonumber(p99) or 1
    end,
})
_VelocityDesync:AddToggle('enabled', {
    Text = 'Enabled',
    Default = velocity_desync.enabled,
    Callback = function(p100)
        velocity_desync.enabled = p100
    end,
})
_VelocityDesync:AddInput('velocity', {
    Default = velocity_desync.velocity,
    Text = 'Velocity',
    Callback = function(p101)
        velocity_desync.velocity = tonumber(p101) or 16384
    end,
})
_VelocityDesync:AddInput('flag_rate', {
    Default = velocity_desync.flag_rate,
    Text = 'Flag Rate',
    Callback = function(p102)
        velocity_desync.flag_rate = tonumber(p102) or 1000
    end,
})
_VelocityDesync:AddToggle('render_wait', {
    Text = 'Render Wait',
    Default = velocity_desync.render_wait,
    Callback = function(p103)
        velocity_desync.render_wait = p103
    end,
})
_AntiAim:AddToggle('enabled', {
    Text = 'Enabled',
    Default = anti_aim.enabled,
    Callback = function(p104)
        anti_aim.enabled = p104
    end,
})
_AntiAim:AddInput('x', {
    Default = anti_aim.x,
    Text = 'X',
    Callback = function(p105)
        anti_aim.x = tonumber(p105) or 100
    end,
})
_AntiAim:AddInput('y', {
    Default = anti_aim.y,
    Text = 'Y',
    Callback = function(p106)
        anti_aim.y = tonumber(p106) or 100
    end,
})
_AntiAim:AddInput('z', {
    Default = anti_aim.z,
    Text = 'Z',
    Callback = function(p107)
        anti_aim.z = tonumber(p107) or 100
    end,
})
_AntiAim:AddToggle('render_wait', {
    Text = 'Render Wait',
    Default = anti_aim.render_wait,
    Callback = function(p108)
        anti_aim.render_wait = p108
    end,
})
_PredictionBreak:AddToggle('enabled', {
    Text = 'Enabled',
    Default = prediction_break.enabled,
    Callback = function(p109)
        prediction_break.enabled = p109
    end,
})
_PredictionBreak:AddToggle('use_custom_velocity', {
    Text = 'Use Custom Velocity',
    Default = prediction_break.use_custom_velocity,
    Callback = function(p110)
        prediction_break.use_custom_velocity = p110
    end,
})
_PredictionBreak:AddInput('x', {
    Default = prediction_break.x,
    Text = 'X Velocity',
    Callback = function(p111)
        prediction_break.x = tonumber(p111) or 0
    end,
})
_PredictionBreak:AddInput('y', {
    Default = prediction_break.y,
    Text = 'Y Velocity',
    Callback = function(p112)
        prediction_break.y = tonumber(p112) or 0
    end,
})
_PredictionBreak:AddInput('z', {
    Default = prediction_break.z,
    Text = 'Z Velocity',
    Callback = function(p113)
        prediction_break.z = tonumber(p113) or 0
    end,
})
_PredictionBreak:AddToggle('render_wait', {
    Text = 'Render Wait',
    Default = prediction_break.render_wait,
    Callback = function(p114)
        prediction_break.render_wait = p114
    end,
})
_GunModule:AddToggle('enabled', {
    Text = 'Enabled',
    Default = gun_module.enabled,
    Callback = function(p115)
        gun_module.enabled = p115
    end,
})
_GunModule:AddInput('max_ammo', {
    Default = gun_module.max_ammo,
    Text = 'Max Ammo',
    Callback = function(p116)
        gun_module.max_ammo = tonumber(p116) or 60000
    end,
})
_GunModule:AddInput('current_ammo', {
    Default = gun_module.current_ammo,
    Text = 'Current Ammo',
    Callback = function(p117)
        gun_module.current_ammo = tonumber(p117) or 50000
    end,
})
_GunModule:AddToggle('auto_refill', {
    Text = 'Auto Refill',
    Default = gun_module.auto_refill,
    Callback = function(p118)
        gun_module.auto_refill = p118
    end,
})

local u119 = nil
local u120 = nil
local u121 = {}
local u122 = {}
local _Sound = Instance.new('Sound')

_Sound.Parent = game.CoreGui

local function u124()
    if _Circle then
        _Circle.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
        _Circle.Visible = camlock.fov.visible
        _Circle.Radius = camlock.fov.radius * 3.067
    end
end
local function u129(p125)
    if not camlock.resolver then
        return p125.Velocity
    end

    local _Position = p125.Position
    local _Position2 = p125.Position
    local v128 = tick()

    return (_Position2 - _Position) / v128
end
local function u141()
    local _huge = math.huge
    local v131 = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
    local v132 = _Players
    local v133, v134, v135 = pairs(v132:GetPlayers())
    local v136 = nil

    while true do
        local v137

        v135, v137 = v133(v134, v135)

        if v135 == nil then
            break
        end
        if v137 ~= _LocalPlayer and v137.Character and v137.Character:FindFirstChild('HumanoidRootPart') then
            local v138, v139 = _CurrentCamera:WorldToViewportPoint(v137.Character.HumanoidRootPart.Position)

            if v139 then
                local _Magnitude = (Vector2.new(v138.X, v138.Y) - v131).Magnitude

                if _Magnitude < _huge then
                    if _Magnitude <= camlock.fov.radius * 3.067 then
                        v136 = v137
                        _huge = _Magnitude
                    end
                end
            end
        end
    end

    return v136
end
local function u145()
    local v142 = u45 and (u44 and (u44.Character and (u119 and (u120 and u44.Character[camlock.target_part]))))

    if v142 then
        local _Position3 = v142.Position
        local v144 = {
            unpack(u121),
        }

        if camlock.prediction.enabled then
            _Position3 = _Position3 + u129(v142) * camlock.prediction.amount
        end
        if typeof(v144[u120]) ~= 'Vector3' then
            if typeof(v144[u120]) == 'CFrame' then
                v144[u120] = CFrame.new(_Position3)
            end
        else
            v144[u120] = _Position3
        end

        u119:FireServer(unpack(v144))
    end
end
local function u150(p146)
    if gun_module.enabled and p146:IsA('Tool') then
        local _Script = p146:WaitForChild('Script', 2)

        if _Script then
            local _MaxAmmo = _Script:FindFirstChild('MaxAmmo')
            local _Ammo = _Script:FindFirstChild('Ammo')

            if _MaxAmmo then
                _MaxAmmo.Value = gun_module.max_ammo
            end
            if _Ammo then
                _Ammo.Value = gun_module.current_ammo

                if gun_module.auto_refill then
                    _Ammo:GetPropertyChangedSignal('Value'):Connect(function()
                        _Ammo.Value = gun_module.current_ammo
                    end)
                end
            end
        end
    else
        return
    end
end
local function v152(p151)
    if gun_module.enabled then
        u150(p151)
    end
end
local function v155(p153)
    p153.ChildAdded:Connect(function(p154)
        if p154:IsA('Tool') then
            p154.Activated:Connect(u145)
        end
    end)
end

_ImageButton.MouseButton1Click:Connect(function()
    if u45 then
        _ImageButton.Image = 'rbxassetid://134820707156642'
        u45 = false
        u44 = nil

        library:Notify('Stopped Targeting', 2)
    else
        u44 = u141()

        if u44 then
            u45 = true
            _ImageButton.Image = 'rbxassetid://78342062013795'

            library:Notify('Targeting ' .. u44.DisplayName, 2)
        end
    end
end)
_RunService.Heartbeat:Connect(function()
    if strafe.enabled and (u44 and (u44.Character and _LocalPlayer.Character)) then
        local _HumanoidRootPart = _LocalPlayer.Character.HumanoidRootPart
        local v157 = tick()

        _HumanoidRootPart.CFrame = CFrame.new(u44.Character.HumanoidRootPart.Position) * CFrame.Angles(0, 2 * math.pi * v157 * strafe.speed % (2 * math.pi), 0) * CFrame.new(0, strafe.height, strafe.distance)
    end
    if cframewalk.enabled and _LocalPlayer.Character then
        local _HumanoidRootPart2 = _LocalPlayer.Character.HumanoidRootPart
        local _MoveDirection = _LocalPlayer.Character:FindFirstChild('Humanoid').MoveDirection

        _HumanoidRootPart2.CFrame = _HumanoidRootPart2.CFrame + _MoveDirection * cframewalk.speed
    end
    if velocity_desync.enabled and _LocalPlayer.Character then
        local _HumanoidRootPart3 = _LocalPlayer.Character.HumanoidRootPart
        local v161 = not set
        local _Velocity = _HumanoidRootPart3.Velocity

        sethiddenproperty(_HumanoidRootPart3, 'NetworkIsSleeping', v161)
        setfflag('S2PhysicsSenderRate', velocity_desync.flag_rate)

        _HumanoidRootPart3.Velocity = Vector3.new(0, 0, 0)

        if velocity_desync.render_wait then
            _RunService.RenderStepped:Wait()
        end

        _HumanoidRootPart3.Velocity = _Velocity

        _HumanoidRootPart3.Parent.Humanoid:ChangeState(Enum.HumanoidStateType.None)
        setfflag('S2PhysicsSenderRate', 2)
        sethiddenproperty(_HumanoidRootPart3, 'NetworkIsSleeping', not v161)

        _HumanoidRootPart3.Velocity = Vector3.new(-velocity_desync.velocity, -velocity_desync.velocity, -velocity_desync.velocity)

        if velocity_desync.render_wait then
            _RunService.RenderStepped:Wait()
        end

        _HumanoidRootPart3.Parent.Humanoid:ChangeState(Enum.HumanoidStateType.None)

        _HumanoidRootPart3.Velocity = _Velocity
    end
    if anti_aim.enabled and _LocalPlayer.Character then
        local _HumanoidRootPart4 = _LocalPlayer.Character.HumanoidRootPart
        local _Velocity2 = _HumanoidRootPart4.Velocity

        _HumanoidRootPart4.Velocity = Vector3.new(anti_aim.x, anti_aim.y, anti_aim.z)

        if anti_aim.render_wait then
            _RunService.RenderStepped:Wait()
        end

        _HumanoidRootPart4.Velocity = _Velocity2
    end
    if prediction_break.enabled and _LocalPlayer.Character then
        local _HumanoidRootPart5 = _LocalPlayer.Character.HumanoidRootPart
        local _Velocity3 = _HumanoidRootPart5.Velocity

        if prediction_break.use_custom_velocity then
            _HumanoidRootPart5.Velocity = Vector3.new(prediction_break.x, prediction_break.y, prediction_break.z)
        else
            _HumanoidRootPart5.Velocity = Vector3.new(0, 0, 0)
        end
        if prediction_break.render_wait then
            _RunService.RenderStepped:Wait()
        end

        _HumanoidRootPart5.Velocity = _Velocity3
    end
end)
task.spawn(function()
    while task.wait() do
        u124()
    end
end)
_RunService.PostSimulation:Connect(function()
    if u45 and (u44 and u44.Character) then
        local _Humanoid = u44.Character:FindFirstChild('Humanoid')

        if hit.detection and _Humanoid then
            local _Health = _Humanoid.Health

            if not u122[u44.UserId] then
                u122[u44.UserId] = _Health
            end
            if _Health < u122[u44.UserId] then
                if hit.sound_enabled then
                    _Sound.SoundId = u39[hit.sound_id]
                    _Sound.Volume = hit.sound_volume

                    _Sound:Play()
                end
                if hit.logs then
                    library:Notify('Hit ' .. u44.DisplayName, hit.notify_duration)
                end
            end

            u122[u44.UserId] = _Health
        end

        local v169 = u44.Character[camlock.target_part]

        if v169 then
            local _Position4 = v169.Position

            if camlock.prediction.enabled then
                _Position4 = _Position4 + u129(v169) * camlock.prediction.amount
            end

            local v171 = _Position4 + Vector3.new(camlock.shake.x, camlock.shake.y, camlock.shake.z)
            local v172 = CFrame.lookAt(_CurrentCamera.CFrame.Position, v171)

            _CurrentCamera.CFrame = _CurrentCamera.CFrame:Lerp(v172, camlock.smoothing, camlock.easing.style, camlock.easing.direction)
        end
    end
end)
_RunService.RenderStepped:Connect(function()
    local v173 = autoair.enabled and (u44 and u44.Character) and (u44.Character:FindFirstChild('HumanoidRootPart') and u44.Character:FindFirstChild('Humanoid'))

    if v173 then
        local v174 = v173:GetState()
        local _ = game.Players.LocalPlayer.Character
        local _Character = _LocalPlayer.Character

        if _Character then
            _Character = _LocalPlayer.Character:FindFirstChildOfClass('Tool')
        end
        if (v174 == Enum.HumanoidStateType.Jumping or v174 == Enum.HumanoidStateType.Freefall) and _Character then
            task.wait(autoair.delay_amount)
            _Character:Activate()
        end
    end
end)

local v176 = getrawmetatable(game)
local ___namecall = v176.__namecall

setreadonly(v176, false)

v176.__namecall = newcclosure(function(p178, ...)
    local v179 = {...}
    local v180 = getnamecallmethod()

    if u45 and (not checkcaller() and v180 == 'FireServer') then
        local v181, v182, v183 = pairs(v179)

        while true do
            local v184

            v183, v184 = v181(v182, v183)

            if v183 == nil then
                break
            end
            if typeof(v184) == 'Vector3' or typeof(v184) == 'CFrame' then
                u119 = p178
                u120 = v183
                u121 = v179
            end
        end
    end

    return ___namecall(p178, ...)
end)

setreadonly(v176, true)
_LocalPlayer.CharacterAdded:Connect(v155)

if _LocalPlayer.Character then
    v155(_LocalPlayer.Character)
end

_LocalPlayer.Backpack.ChildAdded:Connect(v152)
v3:SetLibrary(u2)
v4:SetLibrary(u2)
v3:SetFolder('Khen')
v4:SetFolder('Khen/Configs')
v4:BuildConfigSection(v8.UI)
v3:ApplyToTab(v8.UI)
v4:LoadAutoloadConfig()
game:GetService('UserInputService')
game:GetService('VirtualInputManager')

local _ = game:GetService('Players').LocalPlayer
local _CoreGui = game:GetService('CoreGui')
local u186 = nil
local u187 = nil
local u188 = nil
local u189 = nil

(function(p190)
    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0, 130, 0, 75)
    _TextButton.Position = UDim2.new(1, -100, 0, 80)
    _TextButton.Text = 'MENU'
    _TextButton.Font = Enum.Font.SourceSansBold
    _TextButton.TextSize = 18
    _TextButton.BackgroundColor3 = Color3.new(0, 0, 0)
    _TextButton.BackgroundTransparency = 1
    _TextButton.TextColor3 = Color3.new(1, 1, 1)
    _TextButton.BorderSizePixel = 0
    _TextButton.ClipsDescendants = true

    local _UICorner2 = Instance.new('UICorner')

    _UICorner2.CornerRadius = UDim.new(0, 5)
    _UICorner2.Parent = _TextButton
    _TextButton.Parent = p190

    _TextButton.InputBegan:Connect(function(p193)
        if p193.UserInputType == Enum.UserInputType.Touch or p193.UserInputType == Enum.UserInputType.MouseButton1 then
            u2:Toggle()

            u186 = true
            u188 = p193.Position
            u189 = _TextButton.Position

            p193.Changed:Connect(function()
                if p193.UserInputState == Enum.UserInputState.End then
                    u186 = false
                end
            end)
        end
    end)
    _TextButton.InputChanged:Connect(function(p194)
        if u186 and (p194.UserInputType == Enum.UserInputType.Touch or p194.UserInputType == Enum.UserInputType.MouseMovement) then
            u187 = p194

            local v195 = u187.Position - u188

            _TextButton.Position = UDim2.new(u189.X.Scale, u189.X.Offset + v195.X, u189.Y.Scale, u189.Y.Offset + v195.Y)
        end
    end)
end)(((function()
    local _MyScreenGui = _CoreGui:FindFirstChild('MyScreenGui')

    if _MyScreenGui then
        return _MyScreenGui
    end

    local _ScreenGui2 = Instance.new('ScreenGui')

    _ScreenGui2.Name = 'MyScreenGui'
    _ScreenGui2.Parent = _CoreGui

    return _ScreenGui2
end)()))
