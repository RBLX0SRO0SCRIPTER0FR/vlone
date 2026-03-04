
local _TweenService = game:GetService('TweenService')
local _Lighting = game:GetService('Lighting')
local _LocalPlayer = game:GetService('Players').LocalPlayer
local _ = workspace.CurrentCamera
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'LoadingScreen'
_ScreenGui.IgnoreGuiInset = true
_ScreenGui.Parent = _LocalPlayer:WaitForChild('PlayerGui')

local v6 = getsynasset or (getcustomasset or function(p5)
    return 'rbxasset://' .. p5
end)
local _Body = (http and http.request or (http_request or fluxus and fluxus.request or (request or function() end)))({
    Url = 'https://raw.githubusercontent.com/r1FH/sprites/refs/heads/main/Zonder%20titel359.png',
    Method = 'GET',
}).Body

writefile('artemis.png', _Body)

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Size = UDim2.new(0.2, 0, 0.2, 0)
_ImageLabel.Position = UDim2.new(0.5, 0, 0.45, 0)
_ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel.Image = v6('artemis.png')
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.ImageTransparency = 1
_ImageLabel.ScaleType = Enum.ScaleType.Fit
_ImageLabel.Parent = _ScreenGui

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Size = UDim2.new(0.3, 0, 0.05, 0)
_TextLabel.Position = UDim2.new(0.5, 0, 0.6, 0)
_TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
_TextLabel.BackgroundTransparency = 1
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.TextScaled = true
_TextLabel.Font = Enum.Font.Code
_TextLabel.TextTransparency = 1
_TextLabel.Parent = _ScreenGui

local _BlurEffect = Instance.new('BlurEffect', _Lighting)

_BlurEffect.Size = 0

local _ColorCorrectionEffect = Instance.new('ColorCorrectionEffect', _Lighting)

_ColorCorrectionEffect.Brightness = 0
_ColorCorrectionEffect.TintColor = Color3.fromRGB(255, 255, 255)

local function u15(p12, p13, p14)
    return _TweenService:Create(p12, TweenInfo.new(p14, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), p13)
end
local function u19(p16, p17)
    local _Sound = Instance.new('Sound', p17)

    _Sound.SoundId = p16
    _Sound.PlayOnRemove = true

    _Sound:Destroy()
end
local function u27(p20)
    local v21 = #p20
    local v22 = {
        '#',
        '%',
        '!',
        '$',
        '_',
        '@',
        '+',
        '?',
        '&',
        '*',
        '<',
        '>',
        '^',
        '~',
    }

    for _ = 1, 20 do
        local v23 = ''

        for _ = 1, v21 do
            v23 = v23 .. v22[math.random(1, #v22)]
        end

        _TextLabel.Text = v23

        u19('rbxassetid://10066921516', game.Workspace)
        task.wait(0.05)
    end
    for v24 = 1, v21 do
        local _ = v24
        local v25 = ''

        for v26 = 1, v21 do
            if v26 <= v24 then
                v25 = v25 .. p20:sub(v26, v26)
            else
                v25 = v25 .. v22[math.random(1, #v22)]
            end
        end

        _TextLabel.Text = v25

        u19('rbxassetid://10066921516', game.Workspace)
        task.wait(0.2)
    end
end
local function v28()
    u15(_BlurEffect, {Size = 0}, 1):Play()
    u15(_ColorCorrectionEffect, {
        Brightness = 0,
        TintColor = Color3.fromRGB(255, 255, 255),
    }, 1):Play()
    u15(_ImageLabel, {ImageTransparency = 1}, 1):Play()
    u15(_TextLabel, {TextTransparency = 1}, 1):Play()
end

(function()
    u15(_BlurEffect, {Size = 24}, 1):Play()
    u15(_ColorCorrectionEffect, {
        Brightness = -0.2,
        TintColor = Color3.fromRGB(94, 145, 255),
    }, 1):Play()
    u15(_ImageLabel, {ImageTransparency = 0}, 1):Play()
    u15(_TextLabel, {TextTransparency = 0}, 1):Play()
    u27('artemis.lua')
end)()
task.wait(6)
v28()
task.wait(2.5)

local v29 = _BlurEffect

_BlurEffect.Destroy(v29)

local v30 = _ColorCorrectionEffect

_ColorCorrectionEffect.Destroy(v30)

local v31 = _ImageLabel

_ImageLabel.Destroy(v31)
_ScreenGui:Destroy()

local v32 = _TextLabel

_TextLabel.Destroy(v32)

local u33 = loadstring(game:HttpGet('https://tree-hub.vercel.app/api/UI/WindUI'))()

u33:AddTheme({
    Name = 'Artemis',
    Accent = '#011E27',
    Outline = '#5E91FF',
    Text = '#EAEAEA',
    PlaceholderText = '#AAAAAA',
})
u33:SetTheme('Artemis')

local u34 = u33:CreateWindow({
    Title = 'Artemis',
    Icon = 'https://raw.githubusercontent.com/r1FH/sprites/refs/heads/main/Zonder%20titel266_20241129221229.png',
    Author = '@cognise / pwnage',
    Folder = 'Artemis',
    Size = UDim2.fromOffset(580, 460),
    Transparent = true,
    Theme = 'Artemis',
    SideBarWidth = 200,
    HasOutline = true,
})

u34:EditOpenButton({
    Title = 'Open UI Button',
    Icon = 'eye',
    CornerRadius = UDim.new(0, 10),
    StrokeThickness = 3,
    Color = ColorSequence.new(Color3.fromHex('011E27'), Color3.fromHex('5E91FF')),
})

local u35 = {
    main = {
        enabled = false,
        aimlock_key = 'q',
        prediction = 0.188,
        aim_part = 'Head',
        notifications = true,
        smoothing_factor = 0.55,
        camlock_enabled = true,
        camlock_smoothing = 0.1,
        camlock_method = 'INSTANT',
        shake_enabled = false,
        shake_intensity = 0.1,
        shake_smoothness = 0.1,
        shake_type = 'XY',
        remote_index = 3,
        remote_identifier = 2,
    },
}
local u36 = {
    box2 = {
        show_box = true,
        default_size = Vector3.new(0.5, 0.5, 0.5),
        marker_size = UDim2.new(1, 0, 1, 0),
        marker_color = Color3.fromRGB(255, 255, 255),
        dynamic_sizing = true,
        velocity_divisor = 100,
        sway_range = 0.2,
        rotation_range = 0.1,
    },
}
local u37 = {
    main = Color3.fromRGB(94, 145, 255),
}
local u38 = {
    'Head',
    'UpperTorso',
    'HumanoidRootPart',
    'LowerTorso',
    'LeftHand',
    'RightHand',
    'LeftLowerArm',
    'RightLowerArm',
    'LeftUpperArm',
    'RightUpperArm',
    'LeftFoot',
    'LeftLowerLeg',
    'LeftUpperLeg',
    'RightLowerLeg',
    'RightFoot',
    'RightUpperLeg',
}
local _Stats = game:GetService('Stats')

game:GetService('HttpService')
loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Module.Lua'))()

local u40 = loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Client.Lua'))()
local v41 = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2)
local _Circle = Drawing.new('Circle')

_Circle.Position = v41
_Circle.Radius = 150
_Circle.Color = u37.main
_Circle.Thickness = 0.5
_Circle.Filled = false
_Circle.Visible = true

function neutralize_input(p43)
    local v44 = string.lower(p43)
    local v45, v46, v47 = ipairs(u38)

    while true do
        local v48

        v47, v48 = v45(v46, v47)

        if v47 == nil then
            break
        end
        if string.lower(v48) == v44 then
            return v48
        end
    end

    return nil
end

u35.main.aim_part = neutralize_input(u35.main.aim_part)

function darken_color(p49, p50)
    local v51 = math.clamp(p50, 0, 1)

    return Color3.new(p49.R * v51, p49.G * v51, p49.B * v51)
end
function play_sound(p52, p53)
    local _Sound2 = Instance.new('Sound')

    _Sound2.SoundId = p52
    _Sound2.Parent = p53
    _Sound2.PlayOnRemove = true

    _Sound2:Destroy()
end
function notify(p55, p56)
    play_sound('rbxassetid://6083413636', game.Workspace)
    u40:Notify({
        Title = p55,
        Description = p56,
    }, {
        OutlineColor = u37.main,
        Time = 1.5,
        Type = 'default',
    })
end

local u57 = nil
local _MeshPart = Instance.new('MeshPart', game.Workspace)

_MeshPart.MeshId = 'rbxassetid://6416975534'
_MeshPart.TextureID = 'rbxthumb://type=Asset&id=2898709761&w=420&h=420'
_MeshPart.Material = Enum.Material.ForceField
_MeshPart.Color = Color3.new(1, 1, 1)
_MeshPart.Transparency = 0

local _Highlight = Instance.new('Highlight')

_Highlight.FillColor = u37.main
_Highlight.Parent = game.CoreGui
_Highlight.OutlineTransparency = 0
_Highlight.OutlineColor = Color3.new(1, 1, 1)
_Highlight.FillTransparency = 0

sethiddenproperty(_Highlight, 'LineThickness', 1)

local v60 = 'Aimlock'
local v61 = Enum.KeyCode[string.upper(u35.main.aimlock_key)]
local v62 = game.Players.LocalPlayer:GetMouse()
local _ContextActionService = game:GetService('ContextActionService')

function make_marker(p64, p65, p66, p67, p68)
    local _BillboardGui = Instance.new('BillboardGui', p64)

    _BillboardGui.Name = 'box_of_artemis'
    _BillboardGui.Adornee = p65
    _BillboardGui.Size = UDim2.new(p67, p68, p67, p68)
    _BillboardGui.AlwaysOnTop = true

    local _Frame = Instance.new('Frame', _BillboardGui)

    _Frame.Size = u36.box2.marker_size
    _Frame.BackgroundColor3 = p66
    Instance.new('UICorner', _Frame).CornerRadius = UDim.new(50, 25)

    return _BillboardGui
end

local u71 = nil

v62.KeyDown:Connect(function(p72)
    if p72 == u35.main.aimlock_key then
        if u35.main.enabled then
            u35.main.enabled = false

            if u35.main.notifications then
                u71 = find_closest_player()

                notify('Artemis', 'Unlocked.')
            end
        else
            u71 = find_closest_player()
            u35.main.enabled = true

            if u35.main.notifications then
                notify('Artemis', 'Currently locked on: ' .. tostring(u71.Character.Humanoid.DisplayName))
            end
        end
    end
end)
_ContextActionService:BindAction(v60, function(_, p73, _)
    if p73 == Enum.UserInputState.Begin then
        if u35.main.enabled then
            u35.main.enabled = false

            if u35.main.notifications then
                u71 = find_closest_player_from_center()

                notify('Artemis', 'Unlocked.')
            end
        else
            u71 = find_closest_player_from_center()
            u35.main.enabled = true

            if u35.main.notifications then
                notify('Artemis', 'Currently locked on: ' .. tostring(u71.Character.Humanoid.DisplayName))
            end
        end
    end
end, true, v61)
_ContextActionService:SetImage(v60, v6('artemis.png'))
_ContextActionService:SetTitle(v60, '')
_ContextActionService:SetDescription(v60, 'Lock onto a target')
_ContextActionService:SetPosition(v60, UDim2.new(0, 0, 0, 0))
game.Players:GetPlayers()
spawn(function()
    _MeshPart.Anchored = true
    _MeshPart.CanCollide = false
    _MeshPart.Size = u36.box2.default_size
    _MeshPart.Color = u36.box2.marker_color
    _MeshPart.Transparency = u36.box2.show_box and 0 or 1

    make_marker(_MeshPart, _MeshPart, u36.box2.marker_color, 0.4, 1)
end)

function adjust_box_size(p74)
    local _default_size = u36.box2.default_size

    if not u36.box2.dynamic_sizing then
        return _default_size
    end

    local _magnitude = p74.Character.HumanoidRootPart.Velocity.magnitude
    local v77 = math.clamp(_magnitude / u36.box2.velocity_divisor, 0, 1)

    return _default_size + Vector3.new(v77, v77, v77)
end
function find_closest_player()
    local v78, v79, v80 = pairs(game.Players:GetPlayers())
    local v81 = 300
    local v82 = nil

    while true do
        local v83

        v80, v83 = v78(v79, v80)

        if v80 == nil then
            break
        end
        if v83 ~= game.Players.LocalPlayer and v83.Character and (v83.Character:FindFirstChild('Humanoid') and v83.Character.Humanoid.Health ~= 0 and v83.Character:FindFirstChild('HumanoidRootPart')) then
            local v84 = game:GetService('Workspace').CurrentCamera:WorldToViewportPoint(v83.Character.PrimaryPart.Position)
            local _magnitude2 = (Vector2.new(v84.X, v84.Y) - Vector2.new(game.Players.LocalPlayer:GetMouse().X, game.Players.LocalPlayer:GetMouse().Y)).magnitude

            if _magnitude2 < v81 then
                v82 = v83
                v81 = _magnitude2
            end
        end
    end

    return v82
end
function find_closest_player_from_center()
    local _Radius = _Circle.Radius
    local _Position = _Circle.Position
    local v88, v89, v90 = pairs(game.Players:GetPlayers())
    local v91 = nil

    while true do
        local v92

        v90, v92 = v88(v89, v90)

        if v90 == nil then
            break
        end
        if v92 ~= game.Players.LocalPlayer and v92.Character and (v92.Character:FindFirstChild('Humanoid') and v92.Character.Humanoid.Health ~= 0 and v92.Character:FindFirstChild('HumanoidRootPart')) then
            local v93 = workspace.CurrentCamera:WorldToViewportPoint(v92.Character.HumanoidRootPart.Position)
            local _magnitude3 = (Vector2.new(v93.X, v93.Y) - _Position).magnitude

            if _magnitude3 <= _Circle.Radius then
                if _magnitude3 < _Radius then
                    v91 = v92
                    _Radius = _magnitude3
                end
            end
        end
    end

    return v91
end

game:GetService('RunService').Stepped:Connect(function()
    if u35.main.enabled and (u71 and u71.Character) and u71.Character:FindFirstChild('HumanoidRootPart') then
        local v95 = u71.Character:FindFirstChild(u35.main.aim_part)

        if v95 then
            local v96 = v95.Position + v95.Velocity * u35.main.prediction

            if u57 then
                v96 = u57:Lerp(v96, u35.main.smoothing_factor)
            else
                u57 = v96
            end

            local _CurrentCamera = workspace.CurrentCamera

            if u35.main.camlock_enabled then
                local v98 = Vector3.new()

                if u35.main.shake_enabled then
                    local v99 = u35.main.shake_intensity or 1
                    local v100 = u35.main.shake_smoothness or 0.5
                    local v101 = u35.main.shake_type or 'XY'
                    local v102 = v101 ~= 'X' and v101 ~= 'XY' and 0 or (math.random() * 2 - 1) * v99
                    local v103 = v101 ~= 'Y' and v101 ~= 'XY' and 0 or (math.random() * 2 - 1) * v99

                    v98 = Vector3.new(v102, v103, 0) * v100
                end

                local v104 = v96 + v98

                if u35.main.camlock_method ~= 'LERP' then
                    if u35.main.camlock_method == 'INSTANT' then
                        _CurrentCamera.CFrame = CFrame.lookAt(_CurrentCamera.CFrame.Position, v104)
                    end
                else
                    _CurrentCamera.CFrame = _CurrentCamera.CFrame:Lerp(CFrame.lookAt(_CurrentCamera.CFrame.Position, v104), u35.main.camlock_smoothing)
                end
            end

            u57 = v96

            local v105 = Vector3.new(math.random(-u36.box2.sway_range, u36.box2.sway_range), math.random(-u36.box2.sway_range, u36.box2.sway_range), math.random(-u36.box2.sway_range, u36.box2.sway_range))
            local v106 = CFrame.Angles(math.rad(math.random(-u36.box2.rotation_range, u36.box2.rotation_range)), math.rad(math.random(-u36.box2.rotation_range, u36.box2.rotation_range)), math.rad(math.random(-u36.box2.rotation_range, u36.box2.rotation_range)))

            _MeshPart.CFrame = CFrame.new(v96 + v105) * v106
            _MeshPart.Size = adjust_box_size(u71)

            local v107 = math.sin(workspace.DistributedGameTime * math.pi * 2) * 0.5 + 0.5

            _Highlight.Adornee = u71.Character
            _Highlight.FillTransparency = v107
        end
    else
        _Highlight.Adornee = game.CoreGui
        _MeshPart.CFrame = CFrame.new(9000000000, 9000000000, 9000000000)
    end
end)

local u108 = 'UpdateMousePos'
local v109 = getrawmetatable(game)
local ___namecall = v109.__namecall

setreadonly(v109, false)

v109.__namecall = newcclosure(function(...)
    local v111 = {...}

    if not u35.main.enabled or (getnamecallmethod() ~= 'FireServer' or v111[u35.main.remote_identifier] ~= u108) then
        return ___namecall(...)
    end

    v111[u35.main.remote_index] = _MeshPart.Position

    return ___namecall(unpack(v111))
end)

local v112 = u34:Tab({
    Title = 'Main',
    Icon = 'crosshair',
})

v112:Section({
    Title = 'Aimlock',
    TextXAlignment = 'Center',
    TextSize = 12,
})
v112:Input({
    Title = 'Prediction',
    Desc = 'Your desired prediction for Artemis.',
    Value = '0.188',
    PlaceholderText = 'Type in your prediction...',
    ClearTextOnFocus = false,
    Callback = function(p113)
        u35.main.prediction = tostring(p113)
    end,
})
v112:Input({
    Title = 'Aimlock Keybind',
    Desc = 'Your desired keybind for Artemis.',
    Value = 'q',
    PlaceholderText = 'Type in your keybind...',
    ClearTextOnFocus = false,
    Callback = function(p114)
        u35.main.aimlock_key = tostring(string.lower(p114))
    end,
})
v112:Dropdown({
    Title = 'Aim Part',
    Desc = 'Select your desired aim part.',
    Value = u38[1],
    Multi = false,
    AllowNone = true,
    Values = u38,
    Callback = function(p115)
        u35.main.aim_part = p115
    end,
})
v112:Section({
    Title = 'Camlock',
    TextXAlignment = 'Center',
    TextSize = 12,
})
v112:Toggle({
    Title = 'Camlock',
    Desc = 'Enable / disable camlock.',
    Value = false,
    Callback = function(p116)
        u35.main.camlock_enabled = p116
    end,
})
v112:Dropdown({
    Title = 'Camlock Method',
    Desc = 'Select a camlock method.',
    Value = 'Instant',
    Multi = false,
    AllowNone = true,
    Values = {
        'Lerp',
        'Instant',
    },
    Callback = function(p117)
        if p117 == 'Lerp' then
            u35.main.camlock_method = 'LERP'
        end
        if p117 == 'Instant' then
            u35.main.camlock_method = 'INSTANT'
        end
    end,
})
v112:Slider({
    Title = 'Camlock Smoothing (slow to fast)',
    Step = 0.01,
    Value = {
        Min = 0,
        Max = 1,
        Default = 0.99,
    },
    Callback = function(p118)
        u35.main.camlock_smoothing = p118
    end,
})
v112:Toggle({
    Title = 'Cam Shake',
    Desc = 'Enable / disable camera shake.',
    Value = false,
    Callback = function(p119)
        u35.main.shake_enabled = p119
    end,
})
v112:Dropdown({
    Title = 'Shake Type',
    Desc = 'Select a shake type.',
    Value = 'XY',
    Multi = false,
    AllowNone = true,
    Values = {
        'X (Side to side)',
        'Y (Up and down)',
        'XY (Everywhere)',
    },
    Callback = function(p120)
        if p120 == 'X (Side to side)' then
            u35.main.shake_type = 'X'
        end
        if p120 == 'Y (Up and down)' then
            u35.main.shake_type = 'Y'
        end
        if p120 == 'XY (Everywhere)' then
            u35.main.shake_type = 'XY'
        end
    end,
})
v112:Slider({
    Title = 'Shake Intensity (slow to fast)',
    Step = 0.01,
    Value = {
        Min = 0,
        Max = 10,
        Default = 0.1,
    },
    Callback = function(p121)
        u35.main.shake_intensity = p121
    end,
})
v112:Slider({
    Title = 'Shake Smoothness (slow to fast)',
    Step = 0.01,
    Value = {
        Min = 0,
        Max = 10,
        Default = 0.99,
    },
    Callback = function(p122)
        u35.main.shake_smoothness = p122
    end,
})
v112:Section({
    Title = 'Box',
    TextXAlignment = 'Center',
    TextSize = 12,
})
v112:Toggle({
    Title = 'Box',
    Desc = 'Enable / disable box.',
    Value = true,
    Callback = function(p123)
        if p123 == true then
            _MeshPart.Parent = game.Workspace
        else
            _MeshPart.Parent = game.CoreGui
        end
    end,
})
v112:Slider({
    Title = 'Box Size',
    Step = 0.5,
    Value = {
        Min = 0,
        Max = 50,
        Default = 0.5,
    },
    Callback = function(p124)
        u36.box2.default_size = Vector3.new(p124, p124, p124)
    end,
})
v112:Colorpicker({
    Title = 'Box Customization',
    Desc = "Customize the box's color and transparency.",
    Transparency = 0,
    Default = Color3.fromRGB(255, 255, 255),
    Callback = function(p125, p126)
        _MeshPart.Color = p125
        _MeshPart.Transparency = p126
    end,
})
v112:Toggle({
    Title = 'Dynamic Sizing',
    Desc = 'Enable / disable dynamic sizing.',
    Value = true,
    Callback = function(p127)
        u36.box2.dynamic_sizing = p127
    end,
})
v112:Slider({
    Title = 'Box Swaying Range',
    Step = 0.25,
    Value = {
        Min = 0,
        Max = 1,
        Default = 0.5,
    },
    Callback = function(p128)
        u36.box2.sway_range = p128
    end,
})
v112:Slider({
    Title = 'Box Rotation Range',
    Step = 0.25,
    Value = {
        Min = 0,
        Max = 10,
        Default = 0.5,
    },
    Callback = function(p129)
        u36.box2.rotation_range = p129
    end,
})
u34:SelectTab(1)
u34:Divider()

local v130 = u34:Tab({
    Title = 'AI',
    Icon = 'brain-circuit',
})

v130:Section({
    Title = '(THIS IS STILL IN BETA!)',
    TextXAlignment = 'Center',
    TextSize = 20,
})

local u131 = v130:Section({
    Title = 'Ping: ??? ms',
    TextXAlignment = 'Left',
    TextSize = 17,
})

v130:Section({
    Title = 'AI Learning rate: 0.1',
    TextXAlignment = 'Left',
    TextSize = 17,
})

local u132 = v130:Section({
    Title = 'Last generated prediction: ???',
    TextXAlignment = 'Left',
    TextSize = 17,
})
local u133 = nil
local u134 = {}

u134.__index = u134

function u134.new(p135, p136, p137)
    local v138 = setmetatable({}, u134)

    v138.input_size = p135
    v138.hidden_size = p136
    v138.output_size = p137
    v138.weights_input_hidden = {}
    v138.bias_hidden = {}

    for v139 = 1, p136 do
        v138.weights_input_hidden[v139] = {}

        local _ = v139

        for v140 = 1, p135 do
            v138.weights_input_hidden[v139][v140] = math.random() * 2 - 1
        end

        v138.bias_hidden[v139] = math.random() * 2 - 1
    end

    v138.weights_hidden_output = {}
    v138.bias_output = {}

    for v141 = 1, p137 do
        v138.weights_hidden_output[v141] = {}

        local _ = v141

        for v142 = 1, p136 do
            v138.weights_hidden_output[v141][v142] = math.random() * 2 - 1
        end

        v138.bias_output[v141] = math.random() * 2 - 1
    end

    return v138
end

local function u144(p143)
    return 1 / (1 + math.exp(-p143))
end
local function u146(p145)
    return p145 * (1 - p145)
end

function u134.forward(p147, p148)
    p147.hidden_outputs = {}

    for v149 = 1, p147.hidden_size do
        local v150 = p147.bias_hidden[v149]
        local _ = v149

        for v151 = 1, p147.input_size do
            v150 = v150 + p147.weights_input_hidden[v149][v151] * p148[v151]
        end

        p147.hidden_outputs[v149] = u144(v150)
    end

    p147.outputs = {}

    for v152 = 1, p147.output_size do
        local v153 = p147.bias_output[v152]
        local _ = v152

        for v154 = 1, p147.hidden_size do
            v153 = v153 + p147.weights_hidden_output[v152][v154] * p147.hidden_outputs[v154]
        end

        p147.outputs[v152] = u144(v153)
    end

    return p147.outputs
end
function u134.train(p155, p156, p157, p158)
    local v159 = p155:forward(p156)
    local v160 = {}
    local v161 = {}

    for v162 = 1, p155.output_size do
        v160[v162] = p157[v162] - v159[v162]
        v161[v162] = v160[v162] * u146(v159[v162])
    end

    local v163 = {}
    local v164 = {}

    for v165 = 1, p155.hidden_size do
        v163[v165] = 0

        local _ = v165

        for v166 = 1, p155.output_size do
            v163[v165] = v163[v165] + p155.weights_hidden_output[v166][v165] * v161[v166]
        end

        v164[v165] = v163[v165] * u146(p155.hidden_outputs[v165])
    end
    for v167 = 1, p155.output_size do
        local _ = v167

        for v168 = 1, p155.hidden_size do
            p155.weights_hidden_output[v167][v168] = p155.weights_hidden_output[v167][v168] + p158 * v161[v167] * p155.hidden_outputs[v168]
        end

        p155.bias_output[v167] = p155.bias_output[v167] + p158 * v161[v167]
    end
    for v169 = 1, p155.hidden_size do
        local _ = v169

        for v170 = 1, p155.input_size do
            p155.weights_input_hidden[v169][v170] = p155.weights_input_hidden[v169][v170] + p158 * v164[v169] * p156[v170]
        end

        p155.bias_hidden[v169] = p155.bias_hidden[v169] + p158 * v164[v169]
    end
end

local u171 = u134.new(1, 6, 1)
local u172 = _Circle
local u173 = u108
local u174 = u71
local u175 = u35
local v176 = u37
local v177 = {
    {
        inputs = {140},
        targets = {0.153},
    },
    {
        inputs = {130},
        targets = {0.151},
    },
    {
        inputs = {120},
        targets = {0.149},
    },
    {
        inputs = {110},
        targets = {0.146},
    },
    {
        inputs = {105},
        targets = {0.1389},
    },
    {
        inputs = {90},
        targets = {0.1368},
    },
    {
        inputs = {80},
        targets = {0.1344},
    },
    {
        inputs = {70},
        targets = {0.1314},
    },
    {
        inputs = {60},
        targets = {0.122923},
    },
    {
        inputs = {50},
        targets = {0.122591},
    },
    {
        inputs = {40},
        targets = {0.12566},
    },
    {
        inputs = {30},
        targets = {0.112},
    },
}
local v178 = 0.1

for _ = 1, 2000 do
    local v179, v180, v181 = ipairs(v177)

    while true do
        local v182

        v181, v182 = v179(v180, v181)

        if v181 == nil then
            break
        end

        u171:train(v182.inputs, v182.targets, v178)
    end
end

v130:Button({
    Title = 'AI Generate a prediction',
    Desc = 'AI Generate a prediction based off your current ping.',
    Callback = function()
        local u183 = u171:forward({u133})

        u132:SetTitle('Last generated prediction: ' .. u183[1])

        local v184 = u34
        local _Dialog = v184.Dialog
        local v186 = {
            Title = 'Artemis',
            Content = 'Prediction: ' .. u183[1] .. '\nWould you like to copy your prediction?',
            Buttons = {
                {
                    Title = 'Confirm',
                    Callback = function()
                        setclipboard(tostring(u183[1]))
                    end,
                },
                {
                    Title = 'Cancel',
                    Callback = function()
                        print('cancelled')
                    end,
                },
            },
        }

        _Dialog(v184, v186):Open()
    end,
})

local u187 = nil

task.spawn(function()
    while true do
        local v188 = math.floor(_Stats.Network.ServerStatsItem['Data Ping']:GetValue())

        if v188 ~= u187 then
            u187 = v188
            u133 = v188

            u131:SetTitle('Ping: ' .. u133 .. ' ms')
        end

        task.wait(1.2)
    end
end)
u34:Divider()

local v189 = u34:Tab({
    Title = 'Visuals',
    Icon = 'eye',
})

u34:Divider()
v189:Section({
    Title = 'Fov',
    TextXAlignment = 'Center',
    TextSize = 17,
})
v189:Toggle({
    Title = 'Show FOV',
    Desc = 'Enable / disable to show the FOV.',
    Value = false,
    Callback = function(p190)
        u172.Visible = p190
    end,
})
v189:Toggle({
    Title = 'Filled FOV',
    Desc = 'Enable / disable to make the FOV filled.',
    Value = false,
    Callback = function(p191)
        u172.Filled = p191
    end,
})
v189:Slider({
    Title = 'FOV Size',
    Step = 1,
    Value = {
        Min = 20,
        Max = 500,
        Default = 150,
    },
    Callback = function(p192)
        u172.Radius = p192
    end,
})
v189:Slider({
    Title = 'FOV Thickness',
    Step = 0.1,
    Value = {
        Min = 0.1,
        Max = 10,
        Default = 0.1,
    },
    Callback = function(p193)
        u172.Thickness = p193
    end,
})
v189:Colorpicker({
    Title = 'FOV Customization',
    Desc = "Customize the FOV's color and transparency",
    Transparency = 1,
    Default = v176.main,
    Callback = function(p194, p195)
        u172.Color = p194

        if u172.Filled ~= true then
            u33:Notify({
                Title = 'Error',
                Content = 'You can set the transparency only if it is filled.',
                Duration = 5,
            })
        else
            u172.Transparency = 1 - p195
        end
    end,
})
v189:Section({
    Title = 'Camera',
    TextXAlignment = 'Center',
    TextSize = 17,
})
v189:Slider({
    Title = 'Camera Field of View',
    Step = 1,
    Value = {
        Min = 20,
        Max = 120,
        Default = 70,
    },
    Callback = function(p196)
        game.Workspace.Camera.FieldOfView = p196
    end,
})

local v197 = u34:Tab({
    Title = 'Ambience',
    Icon = 'cloud-fog',
})

v197:Section({
    Title = 'Color Correction',
    TextXAlignment = 'Center',
    TextSize = 17,
})

local _ColorCorrectionEffect2 = Instance.new('ColorCorrectionEffect')

_ColorCorrectionEffect2.Parent = game:GetService('Lighting')

v197:Toggle({
    Title = 'Enable/Disable Effect',
    Value = true,
    Callback = function(p199)
        _ColorCorrectionEffect2.Enabled = p199
    end,
})
v197:Slider({
    Title = 'Brightness',
    Step = 0.1,
    Value = {
        Min = -1,
        Max = 1,
        Default = 0,
    },
    Callback = function(p200)
        _ColorCorrectionEffect2.Brightness = p200
    end,
})
v197:Slider({
    Title = 'Contrast',
    Step = 0.1,
    Value = {
        Min = -1,
        Max = 1,
        Default = 0,
    },
    Callback = function(p201)
        _ColorCorrectionEffect2.Contrast = p201
    end,
})
v197:Dropdown({
    Title = 'Tint Color Preset',
    Desc = 'Choose a Tint Color Preset',
    Value = 'Default',
    Multi = false,
    AllowNone = true,
    Values = {
        'Default',
        'Warm',
        'Cool',
        'Red',
        'Green',
        'Blue',
        'Artemis',
    },
    Callback = function(p202)
        _ColorCorrectionEffect2.TintColor = ({
            Default = Color3.fromRGB(255, 255, 255),
            Warm = Color3.fromRGB(255, 223, 186),
            Cool = Color3.fromRGB(186, 223, 255),
            Red = Color3.fromRGB(255, 100, 100),
            Green = Color3.fromRGB(100, 255, 100),
            Blue = Color3.fromRGB(100, 100, 255),
            Artemis = Color3.fromRGB(94, 145, 255),
        })[p202] or Color3.fromRGB(255, 255, 255)
    end,
})
v197:Colorpicker({
    Title = 'Tint Color',
    Transparency = 0,
    Default = Color3.fromRGB(255, 255, 255),
    Callback = function(p203)
        _ColorCorrectionEffect2.TintColor = p203
    end,
})
v197:Section({
    Title = 'Lighting',
    TextXAlignment = 'Center',
    TextSize = 17,
})
v197:Colorpicker({
    Title = 'Ambient Color',
    Transparency = 0,
    Default = Color3.fromRGB(127, 127, 127),
    Callback = function(p204)
        game:GetService('Lighting').Ambient = p204
    end,
})
v197:Colorpicker({
    Title = 'Outdoor Ambient Color',
    Transparency = 0,
    Default = Color3.fromRGB(127, 127, 127),
    Callback = function(p205)
        game:GetService('Lighting').OutdoorAmbient = p205
    end,
})
v197:Slider({
    Title = 'Lighting Brightness',
    Step = 0.1,
    Value = {
        Min = 0,
        Max = 10,
        Default = 2,
    },
    Callback = function(p206)
        game:GetService('Lighting').Brightness = p206
    end,
})
v197:Slider({
    Title = 'Time of Day',
    Step = 1,
    Value = {
        Min = 0,
        Max = 24,
        Default = 12,
    },
    Callback = function(p207)
        game:GetService('Lighting').ClockTime = p207
    end,
})
v197:Section({
    Title = 'Effects',
    TextXAlignment = 'Center',
    TextSize = 17,
})

local _BlurEffect2 = Instance.new('BlurEffect')

_BlurEffect2.Parent = game:GetService('Lighting')
_BlurEffect2.Size = 0

v197:Slider({
    Title = 'Blur Intensity',
    Step = 1,
    Value = {
        Min = 0,
        Max = 20,
        Default = 0,
    },
    Callback = function(p209)
        _BlurEffect2.Size = p209
    end,
})

local _BloomEffect = Instance.new('BloomEffect')

_BloomEffect.Parent = game:GetService('Lighting')
_BloomEffect.Size = 5
_BloomEffect.Threshold = 0.5

v197:Slider({
    Title = 'Bloom Size',
    Step = 1,
    Value = {
        Min = 0,
        Max = 20,
        Default = 5,
    },
    Callback = function(p211)
        _BloomEffect.Size = p211
    end,
})
v197:Slider({
    Title = 'Bloom Threshold',
    Step = 0.1,
    Value = {
        Min = 0,
        Max = 1,
        Default = 0.5,
    },
    Callback = function(p212)
        _BloomEffect.Threshold = p212
    end,
})

local _SunRaysEffect = Instance.new('SunRaysEffect')

_SunRaysEffect.Parent = game:GetService('Lighting')
_SunRaysEffect.Intensity = 0.2

v197:Slider({
    Title = 'Sun Rays Intensity',
    Step = 0.1,
    Value = {
        Min = 0,
        Max = 1,
        Default = 0.2,
    },
    Callback = function(p214)
        _SunRaysEffect.Intensity = p214
    end,
})
u34:Divider()

local v215 = u34:Tab({
    Title = 'Target',
    Icon = 'user',
})

v215:Section({
    Title = '(THERE ARENT MANY FEATURES DUE TO DAHOODS ANTICHEAT!)',
    TextXAlignment = 'Center',
    TextSize = 11,
})
v215:Section({
    Title = 'Teleport',
    TextXAlignment = 'Center',
    TextSize = 17,
})
v215:Button({
    Title = 'Teleport to Target',
    Desc = 'Teleport to the target your locked on.',
    Callback = function()
        if u175.main.enabled and (u174 and u174.Character) and u174.Character:FindFirstChild('HumanoidRootPart') then
            local v216 = u174.Character:FindFirstChild(u175.main.aim_part)

            if v216 then
                game.Players.LocalPlayer.Character:SetPrimaryPartCFrame(v216.CFrame)
            else
                u33:Notify({
                    Title = 'Error',
                    Content = 'No aimpart found.',
                    Duration = 5,
                })
            end
        else
            u33:Notify({
                Title = 'Error',
                Content = 'No target found.',
                Duration = 5,
            })
        end
    end,
})
u34:Divider()

local v217 = u34:Tab({
    Title = 'Developer Mode',
    Icon = 'binary',
})

v217:Section({
    Title = '(DO NOT PROCEED IF CLUELESS)',
    TextXAlignment = 'Center',
    TextSize = 20,
})

local _ReplicatedStorage = game:GetService('ReplicatedStorage')

local function u225()
    local v219 = _ReplicatedStorage
    local v220, v221, v222 = pairs(v219:GetDescendants())
    local v223 = {}

    while true do
        local v224

        v222, v224 = v220(v221, v222)

        if v222 == nil then
            break
        end
        if v224:IsA('RemoteEvent') or v224:IsA('RemoteFunction') then
            table.insert(v223, v224.Name)
        end
    end

    return v223
end
local function u236(p226, p227, p228)
    local v229, v230, v231 = pairs(p226)
    local v232 = {}

    while true do
        local v233

        v231, v233 = v229(v230, v231)

        if v231 == nil then
            break
        end
        if p227 then
            if v233:match('Update') or (v233:match('Pos') or (v233:match('Aim') or v233:match('Mouse'))) then
                table.insert(v232, v233)
            end
        else
            table.insert(v232, v233)
        end
        if p228 then
            local u234 = _ReplicatedStorage:FindFirstChild(v233)

            if u234 and u234:IsA('RemoteEvent') then
                local v235, _ = pcall(function()
                    u234:FireServer(Vector3.new(0, 0, 0))
                end)

                if v235 then
                    table.insert(v232, v233)
                end
            end
        end
    end

    return v232
end

local u237 = false
local u238 = false

v217:Section({
    Title = 'Remotes',
    TextXAlignment = 'Center',
    TextSize = 17,
})

local u240 = v217:Dropdown({
    Title = 'Aim remote (for making artemis work.)',
    Desc = 'Select a remote',
    Value = 'UpdateMousePos',
    Multi = false,
    AllowNone = true,
    Values = u225(),
    Callback = function(p239)
        u173 = tostring(p239)
    end,
})

v217:Dropdown({
    Title = 'Remote Argument',
    Desc = 'Select a remote argument.',
    Value = 'arg[3]',
    Multi = false,
    AllowNone = true,
    Values = {
        'arg[1]',
        'arg[2]',
        'arg[3]',
    },
    Callback = function(p241)
        if p241 == 'arg[1]' then
            u175.main.remote_index = 1
        end
        if p241 == 'arg[2]' then
            u175.main.remote_index = 2
        end
        if p241 == 'arg[3]' then
            u175.main.remote_index = 3
        end
    end,
})
v217:Dropdown({
    Title = 'Remote Identifier',
    Desc = 'Select a identifier argument.',
    Value = 'arg[2]',
    Multi = false,
    AllowNone = true,
    Values = {
        'arg[1]',
        'arg[2]',
        'arg[3]',
    },
    Callback = function(p242)
        if p242 == 'arg[1]' then
            u175.main.remote_identifier = 1
        end
        if p242 == 'arg[2]' then
            u175.main.remote_identifier = 2
        end
        if p242 == 'arg[3]' then
            u175.main.remote_identifier = 3
        end
    end,
})
v217:Toggle({
    Title = 'Filter Remotes (Update, Aim, Pos, Mouse)',
    Value = u237,
    Callback = function(p243)
        u237 = p243

        u240:Refresh((u236(u225(), u237, u238)))
    end,
})
v217:Toggle({
    Title = 'Only Show Remotes with Vector3 Arguments',
    Value = u238,
    Callback = function(p244)
        u238 = p244

        u240:Refresh((u236(u225(), u237, u238)))
    end,
})

local v245 = u240

u240.Refresh(v245, u225())
