
local u1 = loadstring(game:HttpGet('https://github.com/Footagesus/WindUI/releases/latest/download/main.lua'))()
local u2 = 'https://raw.githubusercontent.com/Wic1k/Scripts/refs/heads/main/Modules/'

game:GetService('Players')

local _ReplicatedStorage = game:GetService('ReplicatedStorage')

game:GetService('Workspace')

local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _ = _Players.LocalPlayer
local _Animations = _ReplicatedStorage:WaitForChild('Animations')
local _Remotes = _ReplicatedStorage:WaitForChild('Remotes')
local _Modules = _ReplicatedStorage:WaitForChild('Modules')
local _Shoot = _Animations:WaitForChild('Shoot')
local _ShootGun = _Remotes:WaitForChild('ShootGun')
local u11 = require(_Modules:WaitForChild('BulletRenderer'))
local u12 = {
    GUN = 'Gun_Equip',
}
local u13 = 250

getgenv().aimConfig = {
    MAX_DISTANCE = 250,
    MAX_VELOCITY = 40,
    VISIBLE_PARTS = 4,
    CAMERA_CAST = true,
    FOV_CHECK = true,
    REACTION_TIME = 0.01,
    ACTION_TIME = 0.3,
    AUTO_EQUIP = false,
    EQUIP_LOOP = 0.3,
    NATIVE_UI = true,
    DEVIATION_ENABLED = true,
    BASE_DEVIATION = 2.05,
    DISTANCE_FACTOR = 0.6,
    VELOCITY_FACTOR = 0.9,
    ACCURACY_BUILDUP = 0.14,
    MIN_DEVIATION = 1,
    RAYCAST_DISTANCE = 1000,
}
getgenv().killButton = {
    gun = false,
    knife = false,
}
getgenv().killLoop = {
    gun = false,
    knife = false,
}

local v14 = u1

u1.AddTheme(v14, {
    Name = 'Solar',
    Accent = '#ff9d3a',
    Dialog = '#2a1b0f',
    Outline = '#ffd8a1',
    Text = '#fff5e0',
    Placeholder = '#7a6554',
    Background = '#1b120c',
    Button = '#ff7b00',
    Icon = '#ffcc33',
})

local v15 = u1
local u16 = u1.CreateWindow(v15, {
    Title = 'Wicik',
    Icon = 'sun',
    Author = 'MVSD',
    Folder = 'Wicik_MVSD',
    Size = UDim2.fromOffset(420, 420),
    Transparent = true,
    Theme = 'Solar',
    Resizable = true,
    SideBarWidth = 200,
    HideSearchBar = true,
    ScrollBarEnabled = false,
    CornerRadius = UDim.new(0, 14),
    DropShadow = true,
})

u16:EditOpenButton({
    Title = 'Wicik',
    Icon = 'sun',
    CornerRadius = UDim.new(0, 16),
    StrokeThickness = 2,
    Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromHex('#FF0F7B')),
        ColorSequenceKeypoint.new(1, Color3.fromHex('#F89B29')),
    }),
    OnlyMobile = true,
    Enabled = true,
    Draggable = true,
})

local u17 = {}

function loadModule(p18)
    if not u17[p18] then
        table.insert(u17, p18)

        local v19 = u17
        local v20, v21 = pcall(loadstring(game:HttpGet(u2 .. p18)))

        v19[p18] = v21
        _ = v20
    end
end

local u22 = nil
local u23 = nil

function lockToggle(p24)
    if p24 == 'knife' and (u22 and u22.Lock) then
        u22:Lock()

        return
    elseif p24 == 'gun' and (u23 and u23.Lock) then
        u23:Lock()
    else
        if u22 and u22.Unlock then
            u22:Unlock()
        end
        if u23 and u23.Unlock then
            u23:Unlock()
        end
    end
end

local u25 = {}
local u26 = {}
local u27 = {
    'Press to try and refresh',
}
local u28 = ''
local u29 = nil
local u30 = nil
local _LocalPlayer = _Players.LocalPlayer

local function v42()
    if _LocalPlayer.Character then
        u26 = {}
        u27 = {}

        local v32, v33, v34 = ipairs(game:GetDescendants())

        while true do
            local v35

            v34, v35 = v32(v33, v34)

            if v34 == nil then
                break
            end

            local _Name = v35.Name

            if v35:IsA('Animation') and not u26[_Name] then
                u26[_Name] = v35

                table.insert(u27, _Name)
            end
        end

        local v37, v38, v39 = ipairs(u25)

        while true do
            local v40

            v39, v40 = v37(v38, v39)

            if v39 == nil then
                break
            end
            if not u26[v40] then
                local _Animation = Instance.new('Animation')

                _Animation.AnimationId = v40
                u26[v40] = _Animation

                table.insert(u27, v40)
            end
        end

        table.sort(u27)
    end
end

local u43 = nil

local function u45(p44)
    if not u43 then
        u43 = 0

        u1:Notify({
            Title = 'Warning',
            Content = 'Some emotes require server replicated parts and thus cannot be triggered without server interactions.',
            Duration = 4,
            Icon = 'triangle-alert',
        })
    end
    if u30 then
        u30:Stop()
    end
    if u26[p44] then
        u30 = u29:LoadAnimation(u26[p44])

        u30:Play()
    end
end
local function v49()
    local _Humanoid = _LocalPlayer.Character:WaitForChild('Humanoid')
    local v47 = _Humanoid

    u29 = _Humanoid.WaitForChild(v47, 'Animator')

    local v48 = _Humanoid

    _Humanoid.GetPropertyChangedSignal(v48, 'MoveDirection'):Connect(function()
        if u30 and _Humanoid.MoveDirection.Magnitude > 0 then
            u30:Stop()

            u30 = nil
        end
    end)
end

local v50 = u16:Tab({
    Title = 'Information',
    Icon = 'info',
    Locked = false,
})

u16:Divider()
v50:Section({
    Title = 'Discord',
    Icon = 'github',
})
v50:Button({
    Title = 'Copy Discord Invite',
    Locked = true,
    Callback = function()
        WindUI:Notify({
            Title = 'Wicik',
            Content = 'Copy Success',
            Duration = 3,
        })
        setclipboard('hello')
    end,
})
v50:Section({
    Title = 'Credits',
    Icon = 'info',
})
v50:Paragraph({
    Title = 'Minidream Scripts',
    Desc = 'The Best Scripts here',
    Image = 'https://cdn.discordapp.com/attachments/1097184734062330097/1425555407086289118/IMG_20251008_214732_612.jpg?ex=68e8036e&is=68e6b1ee&hm=3f13c0f286d0b96d2178ded3d9bbd6592e8ecc2dc6dbac15ca7d5078b4b6dca1&',
    ImageSize = 43,
    Locked = false,
    Buttons = {
        {
            Title = 'Copy Link',
            Callback = function()
                setclipboard('https://t.me/minidreamscripts')
            end,
        },
    },
})
v50:Paragraph({
    Title = 'Wicik',
    Desc = 'em just used goose script to make my script',
})
v50:Paragraph({
    Title = 'Goose',
    Desc = 'The script developer, rewrote everything from scratch',
})

local v51 = u16:Tab({
    Title = 'Aimbot',
    Icon = 'crosshair',
    Locked = false,
})

v51:Section({
    Title = 'Aimbot',
    Icon = 'crosshair',
})

local v58 = v51:Toggle({
    Title = 'Aimbot',
    Callback = function(p52)
        local _aimbotlua = u17['aimbot.lua']

        if p52 or not _aimbotlua then
            loadModule('aimbot.lua')
        else
            local v54, v55, v56 = pairs(_aimbotlua)

            while true do
                local v57

                v56, v57 = v54(v55, v56)

                if v56 == nil then
                    break
                end

                v57:Disconnect()
            end

            u17['aimbot.lua'] = nil
        end
    end,
})

v51:Section({
    Title = 'Settings',
    Icon = 'settings',
})

local v60 = v51:Toggle({
    Title = 'Native Raycast Method',
    Value = true,
    Callback = function(p59)
        getgenv().aimConfig.CAMERA_CAST = p59
    end,
})
local v62 = v51:Toggle({
    Title = 'FOV Check',
    Value = true,
    Callback = function(p61)
        getgenv().aimConfig.FOV_CHECK = p61
    end,
})
local v64 = v51:Toggle({
    Title = 'Switch weapons',
    Value = false,
    Callback = function(p63)
        getgenv().aimConfig.AUTO_EQUIP = p63
    end,
})
local v66 = v51:Toggle({
    Title = 'Native User Interface',
    Value = true,
    Callback = function(p65)
        getgenv().aimConfig.NATIVE_UI = p65
    end,
})
local v68 = v51:Toggle({
    Title = 'Aim Deviation',
    Value = true,
    Callback = function(p67)
        getgenv().aimConfig.DEVIATION_ENABLED = p67
    end,
})
local v70 = v51:Slider({
    Title = 'Maximum distance',
    Value = {
        Min = 50,
        Max = 1000,
        Default = 250,
    },
    Callback = function(p69)
        getgenv().aimConfig.MAX_DISTANCE = tonumber(p69)
    end,
})
local v72 = v51:Slider({
    Title = 'Maximum velocity',
    Value = {
        Min = 20,
        Max = 200,
        Default = 40,
    },
    Callback = function(p71)
        getgenv().aimConfig.MAX_VELOCITY = tonumber(p71)
    end,
})
local v74 = v51:Slider({
    Title = 'Required Visible Parts',
    Value = {
        Min = 1,
        Max = 18,
        Default = 4,
    },
    Callback = function(p73)
        getgenv().aimConfig.VISIBLE_PARTS = tonumber(p73)
    end,
})
local v76 = v51:Slider({
    Title = 'Reaction Time',
    Step = 0.01,
    Value = {
        Min = 0.01,
        Max = 1,
        Default = 0.01,
    },
    Callback = function(p75)
        getgenv().aimConfig.REACTION_TIME = tonumber(p75)
    end,
})
local v78 = v51:Slider({
    Title = 'Action Time',
    Step = 0.01,
    Value = {
        Min = 0.2,
        Max = 4,
        Default = 0.32,
    },
    Callback = function(p77)
        getgenv().aimConfig.ACTION_TIME = tonumber(p77)
    end,
})
local v80 = v51:Slider({
    Title = 'Equip Time',
    Step = 0.1,
    Value = {
        Min = 0.1,
        Max = 4,
        Default = 0.3,
    },
    Callback = function(p79)
        getgenv().aimConfig.EQUIP_LOOP = tonumber(p79)
    end,
})
local v82 = v51:Slider({
    Title = 'Base Deviation',
    Step = 0.1,
    Value = {
        Min = 0.5,
        Max = 5,
        Default = 2.05,
    },
    Callback = function(p81)
        getgenv().aimConfig.BASE_DEVIATION = tonumber(p81)
    end,
})
local v84 = v51:Slider({
    Title = 'Distance Factor',
    Step = 0.1,
    Value = {
        Min = 0,
        Max = 2,
        Default = 0.6,
    },
    Callback = function(p83)
        getgenv().aimConfig.DISTANCE_FACTOR = tonumber(p83)
    end,
})
local v86 = v51:Slider({
    Title = 'Velocity Factor',
    Step = 0.1,
    Value = {
        Min = 0,
        Max = 2,
        Default = 0.9,
    },
    Callback = function(p85)
        getgenv().aimConfig.VELOCITY_FACTOR = tonumber(p85)
    end,
})
local v88 = v51:Slider({
    Title = 'Accuracy Buildup',
    Step = 0.01,
    Value = {
        Min = 0,
        Max = 0.5,
        Default = 0.13,
    },
    Callback = function(p87)
        getgenv().aimConfig.ACCURACY_BUILDUP = tonumber(p87)
    end,
})
local v90 = v51:Slider({
    Title = 'Min Deviation',
    Step = 0.1,
    Value = {
        Min = 0.1,
        Max = 3,
        Default = 1,
    },
    Callback = function(p89)
        getgenv().aimConfig.MIN_DEVIATION = tonumber(p89)
    end,
})
local _Players2 = game:GetService('Players')
local _RunService2 = game:GetService('RunService')
local _Workspace = game:GetService('Workspace')
local _LocalPlayer2 = _Players2.LocalPlayer
local _CurrentCamera = _Workspace.CurrentCamera
local u96 = Color3.fromRGB(30, 214, 134)
local u97 = Color3.fromRGB(15, 107, 67)
local u98 = Color3.fromRGB(255, 41, 121)
local u99 = Color3.fromRGB(127, 20, 60)

getgenv().espEnemies = true
getgenv().espTeamMates = false
getgenv().espTracers = true

local u100 = {}

local function u102()
    local _Line = Drawing.new('Line')

    _Line.Visible = false
    _Line.From = Vector2.new(0, 0)
    _Line.To = Vector2.new(0, 0)
    _Line.Thickness = 1.5
    _Line.Transparency = 0.8

    return _Line
end
local function u111(p103, p104, p105, p106)
    local _HumanoidRootPart = p103:FindFirstChild('HumanoidRootPart')

    if _HumanoidRootPart then
        local _Highlight = Instance.new('Highlight')

        _Highlight.Name = 'ESP_Highlight'
        _Highlight.OutlineColor = p105
        _Highlight.FillColor = p106
        _Highlight.FillTransparency = 0.7
        _Highlight.Parent = p103

        local _BillboardGui = Instance.new('BillboardGui')

        _BillboardGui.AlwaysOnTop = true
        _BillboardGui.Size = UDim2.new(0, 200, 0, 50)
        _BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
        _BillboardGui.Name = 'ESP_Label'
        _BillboardGui.Adornee = _HumanoidRootPart
        _BillboardGui.Parent = _HumanoidRootPart

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.BackgroundTransparency = 1
        _TextLabel.Text = p104.Name
        _TextLabel.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel.TextStrokeTransparency = 0
        _TextLabel.Font = Enum.Font.Ubuntu
        _TextLabel.TextSize = 14
        _TextLabel.Size = UDim2.new(1, 0, 1, 0)
        _TextLabel.Parent = _BillboardGui

        return _Highlight, _BillboardGui
    end
end
local function u114(p112)
    if u100[p112] then
        local u113 = u100[p112]

        if u113.tracer then
            pcall(function()
                u113.tracer:Remove()
            end)
        end
        if u113.highlight then
            u113.highlight:Destroy()
        end
        if u113.billboard then
            u113.billboard:Destroy()
        end

        u100[p112] = nil
    end
end
local function u120(p115)
    p115.CharacterAdded:Connect(function(p116)
        p116:WaitForChild('HumanoidRootPart')
        task.wait(0.2)

        local v117 = p115.Team == _LocalPlayer2.Team
        local v118, v119 = u111(p116, p115, v117 and u96 or u98, v117 and u97 or u99)

        u100[p115] = {
            tracer = u102(),
            highlight = v118,
            billboard = v119,
            character = p116,
        }
    end)
    p115.CharacterRemoving:Connect(function()
        u114(p115)
    end)
end

local v121, v122, v123 = pairs(_Players2:GetPlayers())
local u124 = u100
local v125 = u27
local u126 = u96
local u127 = u17
local u128 = u98
local v129 = u114
local u130 = _LocalPlayer
local u131 = _LocalPlayer2

while true do
    local v132

    v123, v132 = v121(v122, v123)

    if v123 == nil then
        break
    end
    if v132 ~= u131 then
        u120(v132)
    end
end

_Players2.PlayerAdded:Connect(function(p133)
    if p133 ~= u131 then
        u120(p133)
    end
end)
_Players2.PlayerRemoving:Connect(v129)
_RunService2.RenderStepped:Connect(function()
    local v134, v135, v136 = pairs(u124)

    while true do
        local v137

        v136, v137 = v134(v135, v136)

        if v136 == nil then
            break
        end

        local _character = v137.character

        if _character then
            _character = _character:FindFirstChild('HumanoidRootPart')
        end

        local _Character = u131.Character

        if _Character then
            _Character = u131.Character:FindFirstChild('HumanoidRootPart')
        end

        local v140 = v136.Team == u131.Team
        local v141

        if getgenv().espEnemies and not v140 then
            v141 = true
        else
            v141 = getgenv().espTeamMates

            if v141 then
                v141 = v140
            end
        end
        if v141 and (_character and _Character) then
            if v137.highlight then
                v137.highlight.Enabled = true
            end
            if v137.billboard then
                v137.billboard.Enabled = true
            end
            if getgenv().espTracers and _CurrentCamera then
                local _Magnitude = (_Character.Position - _character.Position).Magnitude
                local v143 = 0 < (getgenv().espTracerRange or 0) and _Magnitude <= getgenv().espTracerRange
                local v144, v145 = _CurrentCamera:WorldToViewportPoint(_character.Position)

                if v145 and v143 then
                    v137.tracer.Visible = true
                    v137.tracer.From = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y)
                    v137.tracer.To = Vector2.new(v144.X, v144.Y)
                    v137.tracer.Color = v140 and u126 or u128
                else
                    v137.tracer.Visible = false
                end
            else
                v137.tracer.Visible = false
            end
        else
            v137.tracer.Visible = false

            if v137.highlight then
                v137.highlight.Enabled = false
            end
            if v137.billboard then
                v137.billboard.Enabled = false
            end
        end
    end
end)

local v146 = u16:Tab({
    Title = 'ESP',
    Icon = 'eye',
    Locked = false,
})

v146:Section({
    Title = 'ESP',
    Icon = 'eye',
})

local v148 = v146:Toggle({
    Title = 'ESP',
    Value = true,
    Callback = function(p147)
        getgenv().espEnemies = p147
    end,
})

v146:Section({
    Title = 'Settings',
    Icon = 'settings',
})

local v150 = v146:Toggle({
    Title = 'Display Team',
    Value = false,
    Callback = function(p149)
        getgenv().espTeamMates = p149
    end,
})
local v152 = v146:Toggle({
    Title = 'Tracers',
    Value = true,
    Callback = function(p151)
        getgenv().espTracers = p151
        getgenv().espTracerRange = p151 and 300 or 0
    end,
})
local v153 = u16:Tab({
    Title = 'Rage',
    Icon = 'skull',
    Locked = false,
})
local v154 = u16:Tab({
    Title = 'Auto Farm',
    Icon = 'scroll',
    Locked = false,
})

v154:Section({
    Title = 'Auto Farm',
    Icon = 'biceps-flexed',
})

local _Players3 = game:GetService('Players')

game:GetService('RunService')

local _Workspace2 = game:GetService('Workspace')
local _ = _Players3.LocalPlayer

_Workspace2.Lobby:WaitForChild('DuelRingsGroup')

local _Players4 = game:GetService('Players')
local _RunService3 = game:GetService('RunService')
local _Workspace3 = game:GetService('Workspace')
local _LocalPlayer3 = _Players4.LocalPlayer
local _DuelRingsGroup = _Workspace3.Lobby:WaitForChild('DuelRingsGroup')

v154:Toggle({
    Title = 'Auto Farm Duels',
    Value = false,
    Callback = function(p162)
        getgenv().autoFarmDuels = p162

        if p162 then
            if not getgenv().killLoop then
                getgenv().killLoop = {}
            end
            if not getgenv().killLoop.knife then
                getgenv().killLoop.knife = true

                loadModule('killall.lua')
            end
        elseif getgenv().killLoop and getgenv().killLoop.knife then
            getgenv().killLoop.knife = false
        end
    end,
})

getgenv().autoFarmDuels = false

_RunService3.Heartbeat:Connect(function()
    if getgenv().autoFarmDuels then
        if _LocalPlayer3:GetAttribute('Match') then
            return
        end

        local v163 = _DuelRingsGroup
        local v164, v165, v166 = ipairs(v163:GetChildren())

        while true do
            local v167

            v166, v167 = v164(v165, v166)

            if v166 == nil then
                break
            end
            if v167.Name == 'DuelRing_1v1' then
                local _DuelPad = v167:FindFirstChild('DuelPad')

                if _DuelPad then
                    local v169, v170, v171 = ipairs(_DuelPad:GetChildren())

                    while true do
                        local v172

                        v171, v172 = v169(v170, v171)

                        if v171 == nil then
                            break
                        end

                        local _Pad = workspace.Lobby:GetChildren()[10].DuelRing_1v1:GetChildren()[3].Pad

                        if _Pad and _LocalPlayer3.Character and _LocalPlayer3.Character:FindFirstChild('HumanoidRootPart') then
                            _LocalPlayer3.Character.HumanoidRootPart.CFrame = _Pad.CFrame + Vector3.new(0, 3, 0)

                            return
                        end
                    end
                end
            end
        end
    end
end)
v153:Section({
    Title = 'Kill all',
    Icon = 'sword',
})
v153:Button({
    Title = '[Knife] Kill All',
    Callback = function()
        getgenv().killButton.knife = true

        loadModule('killall.lua')
    end,
})
v153:Button({
    Title = '[Gun] Kill All',
    Callback = function()
        getgenv().killButton.gun = true

        loadModule('killall.lua')
    end,
})
v153:Section({
    Title = 'Loop Kill all',
    Icon = 'swords',
})

u23 = v153:Toggle({
    Title = '[Knife] Loop Kill All',
    Callback = function(p174)
        if p174 then
            local _killalllua = u127['killall.lua']

            if not _killalllua then
                _killalllua:Disconnect()

                u127['killall.lua'] = nil

                return
            end

            lockToggle('knife')
        else
            lockToggle()
        end

        getgenv().killLoop.knife = p174

        loadModule('killall.lua')
    end,
})
u22 = v153:Toggle({
    Title = '[Gun] Loop Kill All',
    Callback = function(p176)
        if p176 then
            local _killalllua2 = u127['killall.lua']

            if not _killalllua2 then
                _killalllua2:Disconnect()

                u127['killall.lua'] = nil

                return
            end

            lockToggle('gun')
        else
            lockToggle()
        end

        getgenv().killLoop.gun = p176

        loadModule('killall.lua')
    end,
})

local u178 = RaycastParams.new()

u178.IgnoreWater = true
u178.FilterType = Enum.RaycastFilterType.Blacklist

local function u185(p179)
    local _Character2 = u130.Character

    if _Character2 then
        local v181, v182, v183 = ipairs(_Character2:GetChildren())

        while true do
            local v184

            v183, v184 = v181(v182, v183)

            if v183 == nil then
                break
            end
            if v184:IsA('Tool') and v184:GetAttribute('EquipAnimation') == p179 then
                return v184
            end
        end
    end
end
local function u191(p186, p187)
    local _Character3 = u130.Character

    if not _Character3 then
        return false
    end

    u178.FilterDescendantsInstances = {_Character3}

    local v189 = p186.Position - p187
    local v190 = _Workspace3:Raycast(p187, v189.Unit * v189.Magnitude, u178)

    return not v190 and true or v190.Instance:IsDescendantOf(p186.Parent)
end
local function u207(p192)
    local v193 = nil
    local v194 = nil
    local v195 = u13 + 1
    local v196 = u185(u12.GUN)

    if v196 then
        local _Muzzle = v196:FindFirstChild('Muzzle', true)

        if _Muzzle then
            local _ = _Muzzle.WorldPosition
            local v198 = _Players4
            local v199, v200, v201 = ipairs(v198:GetPlayers())

            while true do
                local v202

                v201, v202 = v199(v200, v201)

                if v201 == nil then
                    break
                end
                if v202 ~= u130 and (v202.Character and (v202.Character.Parent and (not v202.Team or (not u130.Team or v202.Team ~= u130.Team)))) then
                    local _Character4 = v202.Character
                    local _Humanoid2 = _Character4:FindFirstChild('Humanoid')
                    local _HumanoidRootPart2 = _Character4:FindFirstChild('HumanoidRootPart')

                    if _Humanoid2 and (_Humanoid2.Health > 0 and _HumanoidRootPart2) then
                        local _Magnitude2 = (_HumanoidRootPart2.Position - p192.Position).Magnitude

                        if _Magnitude2 < v195 then
                            if _Magnitude2 <= u13 then
                                v193 = _HumanoidRootPart2
                                v194 = v202
                                v195 = _Magnitude2
                            end
                        end
                    end
                end
            end

            return v194, v193
        end
    end
end
local function u215(p208, p209)
    local v210 = u185(u12.GUN)

    if v210 then
        local _Muzzle2 = v210:FindFirstChild('Muzzle', true)

        if _Muzzle2 then
            if p208 and p208:IsDescendantOf(_Workspace3) then
                local _WorldPosition = _Muzzle2.WorldPosition
                local v213 = p208.Position + Vector3.new(0, 2, 0)

                p209:LoadAnimation(_Shoot):Play()

                local _Fire = v210:FindFirstChild('Fire')

                if _Fire then
                    _Fire:Play()
                end

                u11(_WorldPosition, v213, 'Default')

                if u191(p208, _WorldPosition) then
                    _ShootGun:FireServer(_WorldPosition, v213, p208, v213)
                end
            end
        else
            return
        end
    else
        return
    end
end

v153:Section({
    Title = 'Misc',
    Icon = 'candy-cane',
})

local u216 = 0.1
local u217 = nil
local v227 = v153:Toggle({
    Title = 'Auto Shoot',
    Callback = function(p218)
        if p218 and not u217 then
            local u219 = 0

            u217 = _RunService.Heartbeat:Connect(function(p220)
                u219 = u219 + p220

                if u219 >= u216 then
                    u219 = 0

                    local _Character5 = u130.Character

                    if _Character5 then
                        local _HumanoidRootPart3 = _Character5:FindFirstChild('HumanoidRootPart')
                        local _Humanoid3 = _Character5:FindFirstChild('Humanoid')
                        local v224

                        if _Humanoid3 then
                            v224 = _Humanoid3:FindFirstChild('Animator')
                        else
                            v224 = _Humanoid3
                        end
                        if _HumanoidRootPart3 and (_Humanoid3 and v224) then
                            local v225, v226 = u207(_HumanoidRootPart3)

                            if v225 and v226 then
                                u215(v226, v224)
                            end
                        end
                    else
                        return
                    end
                else
                    return
                end
            end)
        elseif not p218 and u217 then
            u217:Disconnect()

            u217 = nil
        end
    end,
})
local v229 = v153:Slider({
    Title = 'Auto Shoot Delay',
    Step = 0.01,
    Value = {
        Min = 0.1,
        Max = 0.3,
        Default = u216,
    },
    Callback = function(p228)
        u216 = tonumber(p228)
    end,
})
local v230 = u16:Tab({
    Title = 'Hitboxes',
    Icon = 'swords',
    Locked = false,
})
local _Players5 = game:GetService('Players')

game:GetService('RunService')

local _LocalPlayer4 = _Players5.LocalPlayer
local u233 = {
    Enabled = false,
    ShowHitboxes = false,
    Size = 5,
    Color = Color3.fromRGB(255, 0, 0),
    Transparency = 0.5,
}
local u234 = {}

local function u249()
    while u233.Enabled do
        wait(0.1)

        local v235 = _Players5
        local v236, v237, v238 = pairs(v235:GetPlayers())

        while true do
            local v239

            v238, v239 = v236(v237, v238)

            if v238 == nil then
                break
            end
            if v239 ~= _LocalPlayer4 and v239.Team ~= _LocalPlayer4.Team then
                local _Character6 = v239.Character

                if _Character6 then
                    local _HumanoidRootPart4 = _Character6:FindFirstChild('HumanoidRootPart')

                    if _HumanoidRootPart4 then
                        if not u234[v239] then
                            u234[v239] = {
                                Size = _HumanoidRootPart4.Size,
                                Transparency = _HumanoidRootPart4.Transparency,
                                Color = _HumanoidRootPart4.Color,
                            }
                        end

                        _HumanoidRootPart4.Size = Vector3.new(u233.Size, u233.Size, u233.Size)
                        _HumanoidRootPart4.CanCollide = false
                        _HumanoidRootPart4.Transparency = u233.ShowHitboxes and u233.Transparency or 1
                        _HumanoidRootPart4.Color = u233.Color
                    end
                end
            end
        end
    end

    local v242 = _Players5
    local v243, v244, v245 = pairs(v242:GetPlayers())

    while true do
        local v246

        v245, v246 = v243(v244, v245)

        if v245 == nil then
            break
        end
        if v246 ~= _LocalPlayer4 and v246.Team ~= _LocalPlayer4.Team then
            local _Character7 = v246.Character

            if _Character7 then
                local _HumanoidRootPart5 = _Character7:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart5 and u234[v246] then
                    _HumanoidRootPart5.Size = u234[v246].Size
                    _HumanoidRootPart5.Transparency = u234[v246].Transparency
                    _HumanoidRootPart5.Color = u234[v246].Color
                    _HumanoidRootPart5.CanCollide = false
                end
            end
        end
    end

    u234 = {}
end
local function u253(p250)
    p250.CharacterAdded:Connect(function(p251)
        if u233.Enabled then
            local _HumanoidRootPart6 = p251:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart6 and (p250 ~= _LocalPlayer4 and p250.Team ~= _LocalPlayer4.Team) then
                u234[p250] = {
                    Size = _HumanoidRootPart6.Size,
                    Transparency = _HumanoidRootPart6.Transparency,
                    Color = _HumanoidRootPart6.Color,
                }
                _HumanoidRootPart6.Size = Vector3.new(u233.Size, u233.Size, u233.Size)
                _HumanoidRootPart6.CanCollide = false
                _HumanoidRootPart6.Transparency = u233.ShowHitboxes and u233.Transparency or 1
                _HumanoidRootPart6.Color = u233.Color
            end
        end
    end)
end

v230:Section({
    Title = 'Hitbox',
    Icon = 'gamepad-2',
})

HitboxToggle = v230:Toggle({
    Title = 'Enable Hitbox',
    Default = false,
    Callback = function(p254)
        u233.Enabled = p254

        if p254 then
            local v255 = _Players5
            local v256, v257, v258 = ipairs(v255:GetPlayers())

            while true do
                local v259

                v258, v259 = v256(v257, v258)

                if v258 == nil then
                    break
                end

                u253(v259)
            end

            _Players5.PlayerAdded:Connect(u253)
            spawn(u249)
        else
            u234 = {}
        end
    end,
})

v230:Section({
    Title = 'Settings',
    Icon = 'settings',
})

ShowToggle = v230:Toggle({
    Title = 'Show hitboxes',
    Default = false,
    Callback = function(p260)
        u233.ShowHitboxes = p260

        local v261 = _Players5
        local v262, v263, v264 = pairs(v261:GetPlayers())

        while true do
            local v265

            v264, v265 = v262(v263, v264)

            if v264 == nil then
                break
            end
            if v265 ~= _LocalPlayer4 and v265.Team ~= _LocalPlayer4.Team then
                local _Character8 = v265.Character

                if _Character8 then
                    local _HumanoidRootPart7 = _Character8:FindFirstChild('HumanoidRootPart')

                    if _HumanoidRootPart7 then
                        _HumanoidRootPart7.Transparency = p260 and u233.Transparency or 1
                    end
                end
            end
        end
    end,
})
SizeToggle = v230:Slider({
    Title = 'Hitbox Size',
    Value = {
        Min = 1,
        Max = 250,
        Default = 5,
        Step = 0.1,
    },
    Callback = function(p268)
        u233.Size = p268

        local v269 = _Players5
        local v270, v271, v272 = pairs(v269:GetPlayers())

        while true do
            local v273

            v272, v273 = v270(v271, v272)

            if v272 == nil then
                break
            end
            if v273 ~= _LocalPlayer4 and v273.Team ~= _LocalPlayer4.Team then
                local _Character9 = v273.Character

                if _Character9 then
                    local _HumanoidRootPart8 = _Character9:FindFirstChild('HumanoidRootPart')

                    if _HumanoidRootPart8 then
                        _HumanoidRootPart8.Size = Vector3.new(p268, p268, p268)
                    end
                end
            end
        end
    end,
})
ColorToggle = v230:Colorpicker({
    Title = 'Hitbox Color',
    Default = Color3.fromRGB(255, 0, 0),
    Transparency = 0.5,
    Callback = function(p276, p277)
        u233.Color = p276
        u233.Transparency = p277

        local v278 = _Players5
        local v279, v280, v281 = pairs(v278:GetPlayers())

        while true do
            local v282

            v281, v282 = v279(v280, v281)

            if v281 == nil then
                break
            end
            if v282 ~= _LocalPlayer4 and v282.Team ~= _LocalPlayer4.Team then
                local _Character10 = v282.Character

                if _Character10 then
                    local _HumanoidRootPart9 = _Character10:FindFirstChild('HumanoidRootPart')

                    if _HumanoidRootPart9 then
                        _HumanoidRootPart9.Color = p276
                        _HumanoidRootPart9.Transparency = u233.ShowHitboxes and p277 and p277 or 1
                    end
                end
            end
        end
    end,
})
Trans = v230:Slider({
    Title = 'Hitbox Transparency',
    Step = 0.1,
    Value = {
        Min = 0,
        Max = 1,
        Default = 0.5,
    },
    Callback = function(p285)
        u233.Transparency = p285

        local v286 = _Players5
        local v287, v288, v289 = pairs(v286:GetPlayers())

        while true do
            local v290

            v289, v290 = v287(v288, v289)

            if v289 == nil then
                break
            end
            if v290 ~= _LocalPlayer4 and v290.Team ~= _LocalPlayer4.Team then
                local _Character11 = v290.Character

                if _Character11 then
                    local _HumanoidRootPart10 = _Character11:FindFirstChild('HumanoidRootPart')

                    if _HumanoidRootPart10 then
                        _HumanoidRootPart10.Transparency = u233.ShowHitboxes and p285 and p285 or 1
                    end
                end
            end
        end
    end,
})

local v293 = u16:Tab({
    Title = 'Player',
    Icon = 'user',
    Locked = false,
})

v293:Section({
    Title = 'Cooldown',
    Icon = 'ban',
})

local v295 = v293:Toggle({
    Title = 'Set Cooldown',
    Value = false,
    Callback = function(p294)
        getgenv().cooldownEnabled = p294
    end,
})
local v297 = v293:Slider({
    Title = 'Cooldown Value',
    Step = 0.1,
    Value = {
        Min = 0,
        Max = 5,
        Default = 0,
    },
    Callback = function(p296)
        getgenv().cooldownValue = tonumber(p296)
    end,
})

getgenv().cooldownEnabled = false
getgenv().cooldownValue = 0

game:GetService('RunService').Heartbeat:Connect(function()
    if getgenv().cooldownEnabled then
        local _LocalPlayer5 = game.Players.LocalPlayer
        local _Backpack = _LocalPlayer5:FindFirstChild('Backpack')

        if _Backpack then
            local v300, v301, v302 = ipairs(_Backpack:GetChildren())

            while true do
                local v303

                v302, v303 = v300(v301, v302)

                if v302 == nil then
                    break
                end
                if v303:IsA('Tool') and v303:GetAttribute('Cooldown') then
                    v303:SetAttribute('Cooldown', getgenv().cooldownValue)
                end
            end
        end
        if _LocalPlayer5.Character then
            local v304, v305, v306 = ipairs(_LocalPlayer5.Character:GetChildren())

            while true do
                local v307

                v306, v307 = v304(v305, v306)

                if v306 == nil then
                    break
                end
                if v307:IsA('Tool') and v307:GetAttribute('Cooldown') then
                    v307:SetAttribute('Cooldown', getgenv().cooldownValue)
                end
            end
        end
    end
end)
v293:Section({
    Title = 'Spin',
    Icon = 'shield-user',
})

getgenv().spinEnabled = false
getgenv().spinSpeed = 100
getgenv().modsRequireMatch = true

local _LocalPlayer6 = game.Players.LocalPlayer
local v317 = v293:Toggle({
    Title = 'Spin',
    Value = false,
    Callback = function(p309)
        getgenv().spinEnabled = p309

        local _Character12 = _LocalPlayer6.Character

        if _Character12 then
            local _HumanoidRootPart11 = _Character12:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart11 then
                local v312, v313, v314 = ipairs(_HumanoidRootPart11:GetChildren())

                while true do
                    local v315

                    v314, v315 = v312(v313, v314)

                    if v314 == nil then
                        break
                    end
                    if v315.Name == 'Spinning' then
                        v315:Destroy()
                    end
                end

                if p309 and (not getgenv().modsRequireMatch or _LocalPlayer6:GetAttribute('Match')) then
                    local _BodyAngularVelocity = Instance.new('BodyAngularVelocity')

                    _BodyAngularVelocity.Name = 'Spinning'
                    _BodyAngularVelocity.Parent = _HumanoidRootPart11
                    _BodyAngularVelocity.MaxTorque = Vector3.new(0, math.huge, 0)
                    _BodyAngularVelocity.AngularVelocity = Vector3.new(0, getgenv().spinSpeed / 10, 0)
                end
            end
        else
            return
        end
    end,
})
local v322 = v293:Slider({
    Title = 'Spin Speed',
    Step = 5,
    Value = {
        Min = 10,
        Max = 500,
        Default = 100,
    },
    Callback = function(p318)
        getgenv().spinSpeed = tonumber(p318)

        local _Character13 = _LocalPlayer6.Character

        if _Character13 then
            local _HumanoidRootPart12 = _Character13:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart12 then
                local _Spinning = _HumanoidRootPart12:FindFirstChild('Spinning')

                if _Spinning then
                    _Spinning.AngularVelocity = Vector3.new(0, getgenv().spinSpeed / 10, 0)
                end
            end
        else
            return
        end
    end,
})

_LocalPlayer6.CharacterAdded:Connect(function(p323)
    p323:WaitForChild('HumanoidRootPart')
    task.wait(0.5)

    local _HumanoidRootPart13 = p323:FindFirstChild('HumanoidRootPart')

    if getgenv().spinEnabled and (not getgenv().modsRequireMatch or _LocalPlayer6:GetAttribute('Match')) and _HumanoidRootPart13 then
        local v325, v326, v327 = ipairs(_HumanoidRootPart13:GetChildren())

        while true do
            local v328

            v327, v328 = v325(v326, v327)

            if v327 == nil then
                break
            end
            if v328.Name == 'Spinning' then
                v328:Destroy()
            end
        end

        local _BodyAngularVelocity2 = Instance.new('BodyAngularVelocity')

        _BodyAngularVelocity2.Name = 'Spinning'
        _BodyAngularVelocity2.Parent = _HumanoidRootPart13
        _BodyAngularVelocity2.MaxTorque = Vector3.new(0, math.huge, 0)
        _BodyAngularVelocity2.AngularVelocity = Vector3.new(0, getgenv().spinSpeed / 10, 0)
    end
end)
v293:Section({
    Title = 'Local Player',
    Icon = 'user',
})

local v331 = v293:Toggle({
    Title = 'Set Speed',
    Value = false,
    Callback = function(p330)
        getgenv().speedEnabled = p330
    end,
})
local v333 = v293:Slider({
    Title = 'Speed Value',
    Step = 1,
    Value = {
        Min = 16,
        Max = 150,
        Default = 16,
    },
    Callback = function(p332)
        getgenv().walkSpeedValue = tonumber(p332)
    end,
})
local v335 = v293:Dropdown({
    Title = 'Speed Mode',
    Values = {
        'Normal',
        'Blatant',
    },
    Value = 'Normal',
    Callback = function(p334)
        getgenv().speedMode = p334
    end,
})

getgenv().speedEnabled = false
getgenv().walkSpeedValue = 16
getgenv().speedMode = 'Normal'

local _Players6 = game:GetService('Players')

game:GetService('RunService')

local _ = _Players6.LocalPlayer
local _RunService4 = game:GetService('RunService')
local _LocalPlayer7 = game.Players.LocalPlayer

_RunService4.RenderStepped:Connect(function()
    if not getgenv().modsRequireMatch or _LocalPlayer7:GetAttribute('Match') then
        if not getgenv().speedEnabled then
            return
        end

        local _Character14 = _LocalPlayer7.Character

        if not (_Character14 and (_Character14:FindFirstChild('Humanoid') and _Character14:FindFirstChild('HumanoidRootPart'))) then
            return
        end

        local _Humanoid4 = _Character14.Humanoid
        local _HumanoidRootPart14 = _Character14.HumanoidRootPart

        if getgenv().speedMode ~= 'Normal' then
            if getgenv().speedMode == 'Blatant' then
                local _MoveDirection = _Humanoid4.MoveDirection

                if _MoveDirection.Magnitude > 0 then
                    _HumanoidRootPart14.CFrame = _HumanoidRootPart14.CFrame + _MoveDirection * (getgenv().walkSpeedValue / 50)
                end
            end
        else
            _Humanoid4.WalkSpeed = getgenv().walkSpeedValue
        end
    end
end)

local v344 = v293:Toggle({
    Title = 'Set Jump Power',
    Value = false,
    Callback = function(p343)
        getgenv().jumpEnabled = p343
    end,
})
local v346 = v293:Slider({
    Title = 'Jump Power Value',
    Step = 1,
    Value = {
        Min = 50,
        Max = 200,
        Default = 50,
    },
    Callback = function(p345)
        getgenv().jumpPowerValue = tonumber(p345)
    end,
})

getgenv().jumpEnabled = false
getgenv().jumpPowerValue = 50

game:GetService('RunService').Heartbeat:Connect(function()
    if (not getgenv().modsRequireMatch or game.Players.LocalPlayer:GetAttribute('Match')) and getgenv().jumpEnabled then
        local _Character15 = game.Players.LocalPlayer.Character

        if _Character15 and _Character15:FindFirstChild('Humanoid') then
            _Character15.Humanoid.UseJumpPower = true
            _Character15.Humanoid.JumpPower = getgenv().jumpPowerValue
        end
    end
end)
v293:Section({
    Title = 'Emote',
    Icon = 'candy-cane',
})
v42()

local v349 = v293:Dropdown({
    Title = 'Emote Selector',
    Values = v125,
    Callback = function(p348)
        u28 = p348

        u45(p348)
    end,
})
local v350 = v293:Keybind({
    Title = 'Start Emote',
    Desc = 'Keybind to start playing the selected emote',
    Value = 'X',
    Callback = function(_)
        u45(u28)
    end,
})

v293:Section({
    Title = 'Misc',
    Icon = 'candy-cane',
})

local v352 = v293:Slider({
    Title = 'Fov',
    Step = 1,
    Value = {
        Min = 30,
        Max = 120,
        Default = 70,
    },
    Callback = function(p351)
        _Workspace3.CurrentCamera.FieldOfView = p351
    end,
})
local _Players7 = game:GetService('Players')
local _RunService5 = game:GetService('RunService')
local _LocalPlayer8 = _Players7.LocalPlayer

game:GetService('UserInputService')

local v357 = v293:Toggle({
    Title = 'Bunny Hop',
    Value = false,
    Callback = function(p356)
        getgenv().bunnyHopEnabled = p356
    end,
})

getgenv().bunnyHopEnabled = false

_RunService5.Heartbeat:Connect(function()
    if (not getgenv().modsRequireMatch or _LocalPlayer8:GetAttribute('Match')) and getgenv().bunnyHopEnabled then
        local _Character16 = _LocalPlayer8.Character

        if _Character16 then
            _Character16 = _Character16:FindFirstChild('Humanoid')
        end
        if _Character16 and (_Character16.MoveDirection.Magnitude > 0 and _Character16.FloorMaterial ~= Enum.Material.Air) then
            _Character16:ChangeState(Enum.HumanoidStateType.Jumping)
        end
    end
end)

local v360 = v293:Toggle({
    Title = 'Anti Stun',
    Value = false,
    Callback = function(p359)
        getgenv().antiStunEnabled = p359
    end,
})

getgenv().antiStunEnabled = false

game:GetService('RunService').Heartbeat:Connect(function()
    local v361 = ((not getgenv().modsRequireMatch or game.Players.LocalPlayer:GetAttribute('Match')) and true or false) and (getgenv().antiStunEnabled and game.Players.LocalPlayer.Character)

    if v361 then
        local v362, v363, v364 = ipairs(v361:GetChildren())

        while true do
            local v365

            v364, v365 = v362(v363, v364)

            if v364 == nil then
                break
            end
            if v365:IsA('BasePart') and v365.Anchored then
                v365.Anchored = false
            end
        end
    end
end)

local v366 = u16:Tab({
    Title = 'Config',
    Icon = 'paperclip',
    Locked = false,
})
local _ = u16.ConfigManager
local _dildo = u16.ConfigManager:CreateConfig('dildo')
local v368 = _dildo

_dildo.Register(v368, 'aimbotToggle', v58)

local v369 = _dildo

_dildo.Register(v369, 'cameraCastToggle', v60)

local v370 = _dildo

_dildo.Register(v370, 'fovCheckToggle', v62)

local v371 = _dildo

_dildo.Register(v371, 'autoEquipToggle', v64)

local v372 = _dildo

_dildo.Register(v372, 'nativeUIToggle', v66)

local v373 = _dildo

_dildo.Register(v373, 'aimDeviationToggle', v68)

local v374 = _dildo

_dildo.Register(v374, 'maxDistanceSlider', v70)

local v375 = _dildo

_dildo.Register(v375, 'maxVelocitySlider', v72)

local v376 = _dildo

_dildo.Register(v376, 'visiblePartsSlider', v74)

local v377 = _dildo

_dildo.Register(v377, 'reactionTimeSlider', v76)

local v378 = _dildo

_dildo.Register(v378, 'actionTimeSlider', v78)

local v379 = _dildo

_dildo.Register(v379, 'equipTimeSlider', v80)

local v380 = _dildo

_dildo.Register(v380, 'baseDeviationSlider', v82)

local v381 = _dildo

_dildo.Register(v381, 'distanceFactorSlider', v84)

local v382 = _dildo

_dildo.Register(v382, 'velocityFactorSlider', v86)

local v383 = _dildo

_dildo.Register(v383, 'accuracyBuildupSlider', v88)

local v384 = _dildo

_dildo.Register(v384, 'minDeviationSlider', v90)

local v385 = _dildo

_dildo.Register(v385, 'cooldownToggle', v295)

local v386 = _dildo

_dildo.Register(v386, 'cooldownValueSlider', v297)

local v387 = _dildo

_dildo.Register(v387, 'matchToggle', matchToggle)

local v388 = _dildo

_dildo.Register(v388, 'spinToggle', v317)

local v389 = _dildo

_dildo.Register(v389, 'spinSpeedSlider', v322)

local v390 = _dildo

_dildo.Register(v390, 'speedToggle', v331)

local v391 = _dildo

_dildo.Register(v391, 'speedSlider', v333)

local v392 = _dildo

_dildo.Register(v392, 'autoJumpToggle', v357)

local v393 = _dildo

_dildo.Register(v393, 'espToggle', v148)

local v394 = _dildo

_dildo.Register(v394, 'ShowToggle', ShowToggle)

local v395 = _dildo

_dildo.Register(v395, 'SizeToggle', SizeToggle)

local v396 = _dildo

_dildo.Register(v396, 'ColorToggle', ColorToggle)

local v397 = _dildo

_dildo.Register(v397, 'Trans', Trans)

local v398 = _dildo

_dildo.Register(v398, 'HitboxToggle', HitboxToggle)

local v399 = _dildo

_dildo.Register(v399, 'jumpToggle', v344)

local v400 = _dildo

_dildo.Register(v400, 'jumpSlider', v346)

local v401 = _dildo

_dildo.Register(v401, 'orbitSpeedSlider', orbitSpeedSlider)

local v402 = _dildo

_dildo.Register(v402, 'orbitDistanceSlider', orbitDistanceSlider)

local v403 = _dildo

_dildo.Register(v403, 'fovSlider', v352)

local v404 = _dildo

_dildo.Register(v404, 'antiStunToggle', v360)

local v405 = _dildo

_dildo.Register(v405, 'autospin', autospin)

local v406 = _dildo

_dildo.Register(v406, 'emoteselect', v349)

local v407 = _dildo

_dildo.Register(v407, 'emoteInput', emoteInput)

local v408 = _dildo

_dildo.Register(v408, 'startemote', v350)

local v409 = _dildo

_dildo.Register(v409, 'speedModeDropdown', v335)

local v410 = _dildo

_dildo.Register(v410, 'autoShootToggle', v227)

local v411 = _dildo

_dildo.Register(v411, 'autoShootSpeed', v229)

local v412 = _dildo

_dildo.Register(v412, 'tracersToggle', v152)

local v413 = _dildo

_dildo.Register(v413, 'teamToggle', v150)
v366:Section({
    Title = 'Config',
    Icon = 'paperclip',
})
v366:Button({
    Title = 'Save Config',
    Callback = function()
        _dildo:Save()
        print('penis!')
    end,
})
v366:Toggle({
    Title = 'Auto Load',
    Value = true,
    Callback = function(p414)
        print('Toggle Activated' .. tostring(p414))
    end,
})

local v415, v416, v417 = pairs(WindUI:GetThemes())
local v418 = _dildo
local v419 = _LocalPlayer7
local v420 = {}

while true do
    local v421

    v417, v421 = v415(v416, v417)

    if v417 == nil then
        break
    end

    table.insert(v420, v417)
end

local v422 = u16:Tab({
    Title = 'UI Settings',
    Icon = 'settings',
    Locked = false,
})

v422:Section({
    Title = 'UI Settings',
    Icon = 'settings',
})
v422:Dropdown({
    Title = 'Select Theme',
    Multi = false,
    AllowNone = false,
    Values = v420,
    Value = Solar,
    Callback = function(p423)
        WindUI:SetTheme(p423)
    end,
})

local _Toggle = v422.Toggle
local v426 = {
    Title = 'Toggle Window Transparency',
    Value = WindUI:GetTransparency(),
    Callback = function(p425)
        u16:ToggleTransparency(p425)
    end,
}

_Toggle(v422, v426)
v422:Keybind({
    Title = 'Toggle UI Keybind',
    Value = 'G',
    Callback = function(p427)
        u16:SetToggleKey(Enum.KeyCode[p427])
    end,
})
v419.CharacterAdded:Connect(v49)

if v419.Character then
    v49()
end

v418:Load()
u16:SelectTab(1)
