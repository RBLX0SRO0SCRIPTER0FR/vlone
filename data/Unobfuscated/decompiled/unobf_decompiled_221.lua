
local _Lighting = game:GetService('Lighting')
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _Workspace = game:GetService('Workspace')
local u5 = {}

local function v11()
    local v6 = _Workspace:FindFirstChild('Braintos') or (_Workspace:FindFirstChild('Brains') or _Workspace)

    if v6 then
        local v7, v8, v9 = pairs(v6:GetDescendants())

        while true do
            local v10

            v9, v10 = v7(v8, v9)

            if v9 == nil then
                break
            end
            if v10:IsA('ParticleEmitter') or (v10:IsA('Trail') or (v10:IsA('Smoke') or v10:IsA('Fire'))) then
                v10.Enabled = false
            elseif v10:IsA('PointLight') or (v10:IsA('SpotLight') or v10:IsA('SurfaceLight')) then
                v10.Enabled = false
            elseif v10:IsA('Texture') or v10:IsA('Decal') then
                v10.Transparency = 1
            elseif v10:IsA('BasePart') then
                v10.Material = Enum.Material.Plastic
                v10.Reflectance = 0
            end
        end
    end
end
local function u30()
    local v12 = _Players
    local v13, v14, v15 = pairs(v12:GetPlayers())

    while true do
        local v16

        v15, v16 = v13(v14, v15)

        if v15 == nil then
            break
        end
        if v16 ~= _Players.LocalPlayer then
            local _Character = v16.Character

            if _Character and not u5[_Character] then
                u5[_Character] = true

                local v18, v19, v20 = pairs(_Character:GetChildren())

                while true do
                    local v21

                    v20, v21 = v18(v19, v20)

                    if v20 == nil then
                        break
                    end
                    if v21:IsA('BasePart') then
                        local v22, v23, v24 = pairs(v21:GetChildren())

                        while true do
                            local v25

                            v24, v25 = v22(v23, v24)

                            if v24 == nil then
                                break
                            end
                            if v25:IsA('Decal') or v25:IsA('Texture') then
                                v25.Transparency = 1
                            end
                        end

                        v21.Material = Enum.Material.Plastic
                        v21.Reflectance = 0
                    end
                end

                local v26, v27, v28 = pairs(_Character:GetChildren())

                while true do
                    local v29

                    v28, v29 = v26(v27, v28)

                    if v28 == nil then
                        break
                    end
                    if v29:IsA('Accessory') then
                        v29:Destroy()
                    end
                end
            end
        end
    end
end
local function v36()
    _Lighting.GlobalShadows = false
    _Lighting.Brightness = 1
    _Lighting.FogStart = 1000000
    _Lighting.FogEnd = 1000000
    _Lighting.Ambient = Color3.new(0.5, 0.5, 0.5)
    _Lighting.OutdoorAmbient = Color3.new(0.5, 0.5, 0.5)

    local v31 = _Lighting
    local v32, v33, v34 = ipairs(v31:GetChildren())

    while true do
        local v35

        v34, v35 = v32(v33, v34)

        if v34 == nil then
            break
        end
        if v35:IsA('BloomEffect') or (v35:IsA('BlurEffect') or (v35:IsA('ColorCorrectionEffect') or (v35:IsA('SunRaysEffect') or v35:IsA('DepthOfFieldEffect')))) then
            v35.Enabled = false
        end
    end
end
local function u43()
    local v37 = _Lighting
    local v38, v39, v40 = ipairs(v37:GetChildren())

    while true do
        local v41

        v40, v41 = v38(v39, v40)

        if v40 == nil then
            break
        end
        if v41:IsA('Sky') then
            v41:Destroy()
        end
    end

    local _Sky = Instance.new('Sky')

    _Sky.Name = 'BlackSky'
    _Sky.SkyboxBk = ''
    _Sky.SkyboxDn = ''
    _Sky.SkyboxFt = ''
    _Sky.SkyboxLf = ''
    _Sky.SkyboxRt = ''
    _Sky.SkyboxUp = ''
    _Sky.CelestialBodiesShown = false
    _Sky.StarCount = 0
    _Sky.SunAngularSize = 0
    _Sky.MoonAngularSize = 0
    _Sky.Parent = _Lighting
end
local function u54()
    local v44 = _Workspace
    local v45, v46, v47 = ipairs(v44:GetDescendants())

    while true do
        local v48

        v47, v48 = v45(v46, v47)

        if v47 == nil then
            break
        end
        if v48:IsA('BasePart') and v48.Anchored then
            local _UpVector = v48.CFrame.UpVector

            if math.abs(_UpVector.Y) > 0.95 then
                v48.Material = Enum.Material.Plastic
                v48.Color = Color3.new(0, 0, 0)
                v48.Reflectance = 0

                local v50, v51, v52 = ipairs(v48:GetChildren())

                while true do
                    local v53

                    v52, v53 = v50(v51, v52)

                    if v52 == nil then
                        break
                    end
                    if v53:IsA('Decal') or v53:IsA('Texture') then
                        v53:Destroy()
                    end
                end
            end
        end
    end
end

_Players.PlayerAdded:Connect(function(p55)
    p55.CharacterAdded:Connect(function()
        wait(1)
        u30()
    end)
end)
v36()
v11()
u30()

local u56 = 0

_RunService.Heartbeat:Connect(function(p57)
    u56 = u56 + p57

    if u56 > 5 then
        u30()

        u56 = 0
    end
end)
task.spawn(function()
    while true do
        pcall(u43)
        pcall(u54)
        task.wait(1)
    end
end)
loadstring(game:HttpGet('https://raw.githubusercontent.com/34t34t33/mostexpensive.github.io/refs/heads/main/rare.lua'))()

local u58 = loadstring(game:HttpGet('https://github.com/Footagesus/WindUI/releases/latest/download/main.lua'))()
local _Players2 = game:GetService('Players')

game:GetService('ReplicatedStorage')
game:GetService('RunService')

local _ = _Players2.LocalPlayer
local v60 = u58
local v61 = u58.CreateWindow(v60, {
    Folder = 'UCT Scripts',
    Title = 'UCT',
    Icon = 'star',
    Author = 'discord.gg/uct',
    Theme = 'Light',
    Size = UDim2.fromOffset(500, 350),
    Transparent = false,
    HasOutline = true,
})

v61:EditOpenButton({
    Title = 'Open RINGTA SCRIPTS',
    Icon = 'pointer',
    CornerRadius = UDim.new(0, 6),
    StrokeThickness = 2,
    Color = ColorSequence.new(Color3.fromRGB(200, 0, 255), Color3.fromRGB(0, 200, 255)),
    Draggable = true,
})

local v62 = {
    Main = v61:Tab({
        Title = 'Main',
        Icon = 'star',
    }),
    Hide = v61:Tab({
        Title = 'Visual',
        Icon = 'eye-off',
    }),
    Jump = v61:Tab({
        Title = 'Shop',
        Icon = 'shopping-basket',
    }),
    Random = v61:Tab({
        Title = 'Random Features',
        Icon = 'dices',
    }),
    Brainrot = v61:Tab({
        Title = 'Brainrot Finder',
        Icon = 'brain',
    }),
    Credit = v61:Tab({
        Title = 'Credit',
        Icon = 'medal',
    }),
}

v62.Main:Button({
    Title = 'UCT STEAL (OP)',
    Desc = 'Grapple bypass to base',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ily123950/Vulkan/refs/heads/main/Trx'))()
    end,
})

local u63 = false
local u64 = nil

v62.Main:Toggle({
    Title = 'Anti Trap',
    Desc = 'Removes trap hitboxes',
    Value = false,
    Callback = function(p65)
        u63 = p65

        if p65 then
            if not u64 then
                local u66 = 250
                local u67 = false

                local function u71(p68)
                    if not p68:IsA('TouchTransmitter') or p68.Name ~= 'TouchInterest' then
                        return false
                    end

                    local _Parent = p68.Parent

                    if not _Parent or (not _Parent:IsA('MeshPart') or _Parent.Name ~= 'Open') then
                        return false
                    end

                    local _Model = _Parent:FindFirstAncestorOfClass('Model')

                    return _Model and _Model.Name == 'Trap' and true or false
                end
                local function u73(p72)
                    if p72.Parent then
                        p72:Destroy()
                    end
                end

                task.defer(function()
                    local v74 = (u67 and game or workspace):GetDescendants()

                    for v75 = 1, #v74 do
                        local v76 = v74[v75]

                        if v76:IsA('TouchTransmitter') and u71(v76) then
                            u73(v76)
                        end
                        if v75 % u66 == 0 then
                            task.wait()
                        end
                    end
                end)
                workspace.DescendantAdded:Connect(function(p77)
                    if p77:IsA('TouchTransmitter') and u71(p77) then
                        u73(p77)
                    end
                end)

                u64 = true
            end
        else
            u64 = nil
        end
    end,
})
v62.Main:Section({
    Title = 'Speed boost',
})
v62.Main:Button({
    Title = 'Speed (OP)',
    Desc = 'Speed boost. Use UCT steal when steal brainrot',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/zGK8RHAa/raw'))()
    end,
})
v62.Main:Section({
    Title = 'AntiSteal',
})
v62.Main:Button({
    Title = 'Antisteal (OP)',
    Desc = 'Leaves Game When Someone Enters Base',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/34wefwef/antisteal.github.io/refs/heads/main/ere.lua'))()
    end,
})

local _UserInputService = game:GetService('UserInputService')
local _Players3 = game:GetService('Players')
local _RunService2 = game:GetService('RunService')
local _LocalPlayer = _Players3.LocalPlayer
local u82 = false
local u83 = 0
local u84 = 0.5
local u85 = 50
local u86 = 0.2

local function u93()
    if u82 then
        local v87 = os.clock()

        if v87 - u83 >= u84 then
            local _Character2 = _LocalPlayer.Character

            if _Character2 then
                local _Humanoid = _Character2:FindFirstChildOfClass('Humanoid')
                local _HumanoidRootPart = _Character2:FindFirstChild('HumanoidRootPart')

                if _Humanoid and _HumanoidRootPart then
                    u83 = v87

                    if _HumanoidRootPart:CanSetNetworkOwnership() then
                        _HumanoidRootPart:SetNetworkOwner(_LocalPlayer)
                    end

                    local _BodyVelocity = Instance.new('BodyVelocity')

                    _BodyVelocity.MaxForce = Vector3.new(0, math.huge, 0)
                    _BodyVelocity.Velocity = Vector3.new(0, u85, 0)
                    _BodyVelocity.Parent = _HumanoidRootPart

                    local u92 = nil

                    u92 = _RunService2.Heartbeat:Connect(function()
                        if u86 <= os.clock() - u83 then
                            _BodyVelocity:Destroy()

                            if _HumanoidRootPart:CanSetNetworkOwnership() then
                                _HumanoidRootPart:SetNetworkOwner(nil)
                            end

                            u92:Disconnect()
                        end
                    end)
                end
            else
                return
            end
        else
            return
        end
    else
        return
    end
end

v62.Hide:Toggle({
    Title = 'Infinite Jump (KINDA BUGGY)',
    Value = false,
    Callback = function(p94)
        u82 = p94

        if p94 then
            _UserInputService.JumpRequest:Connect(u93)
        end
    end,
})
v62.Hide:Section({
    Title = 'ESP',
})

local _Players4 = game:GetService('Players')
local _LocalPlayer2 = _Players4.LocalPlayer
local u97 = false
local u98 = nil

local function u101(p99)
    if p99 and (p99 ~= _LocalPlayer2.Character and not p99:FindFirstChild('HighlightESP')) then
        local _Highlight = Instance.new('Highlight')

        _Highlight.Name = 'HighlightESP'
        _Highlight.FillTransparency = 0.75
        _Highlight.OutlineTransparency = 0.5
        _Highlight.FillColor = Color3.new(0, 0, 0)
        _Highlight.OutlineColor = Color3.new(1, 1, 1)
        _Highlight.Adornee = p99
        _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        _Highlight.Parent = p99
    end
end
local function u103(p102)
    if p102 then
        p102 = p102:FindFirstChild('HighlightESP')
    end
    if p102 then
        p102:Destroy()
    end
end
local function u109()
    if not u97 then
        u97 = true
        u98 = game:GetService('RunService').Heartbeat:Connect(function()
            if u97 then
                if not _G._lastESPUpdate or tick() - _G._lastESPUpdate >= 0.1 then
                    local v104 = _Players4
                    local v105, v106, v107 = ipairs(v104:GetPlayers())

                    while true do
                        local v108

                        v107, v108 = v105(v106, v107)

                        if v107 == nil then
                            break
                        end
                        if v108 ~= _LocalPlayer2 and v108.Character then
                            u101(v108.Character)
                        end
                    end

                    _G._lastESPUpdate = tick()
                end
            end
        end)
    end
end
local function u115()
    if u97 then
        u97 = false

        if u98 then
            u98:Disconnect()

            u98 = nil
        end

        local v110 = _Players4
        local v111, v112, v113 = ipairs(v110:GetPlayers())

        while true do
            local v114

            v113, v114 = v111(v112, v113)

            if v113 == nil then
                break
            end
            if v114 ~= _LocalPlayer2 and v114.Character then
                u103(v114.Character)
            end
        end
    end
end

v62.Hide:Toggle({
    Title = 'Player ESP',
    Value = false,
    Callback = function(p116)
        if p116 then
            u109()
        else
            u115()
        end
    end,
})

local u117 = false
local u118 = nil
local u119 = {}

local function u125()
    u117 = false

    if u118 then
        u118:Disconnect()

        u118 = nil
    end

    local v120, v121, u122 = pairs(u119)

    while true do
        local u123

        u122, u123 = v120(v121, u122)

        if u122 == nil then
            break
        end

        pcall(function()
            if u122 and u122.Parent then
                local _BillboardGui = u122:FindFirstAncestorWhichIsA('BillboardGui')

                if _BillboardGui and _BillboardGui.Parent then
                    _BillboardGui.Enabled = u123.bb_enabled
                    _BillboardGui.AlwaysOnTop = u123.bb_alwaysOnTop
                    _BillboardGui.Size = u123.bb_size
                    _BillboardGui.MaxDistance = u123.bb_maxDistance
                    u122.TextScaled = u123.label_textScaled
                    u122.TextWrapped = u123.label_textWrapped
                    u122.AutomaticSize = u123.label_automaticSize
                    u122.Size = u123.label_size
                    u122.TextSize = u123.label_textSize
                end
            end
        end)
    end

    table.clear(u119)
end
local function u143()
    u125()

    u117 = true

    local _CurrentCamera = workspace.CurrentCamera
    local u127 = 45
    local u128 = 100
    local u129 = 300
    local u130 = 30
    local u131 = 36
    local u132 = 0

    u118 = _RunService2.RenderStepped:Connect(function()
        if u117 then
            if tick() - u132 >= 0.1 then
                u132 = tick()

                local v133, v134, v135 = ipairs(workspace.Plots:GetDescendants())

                while true do
                    local v136

                    v135, v136 = v133(v134, v135)

                    if v135 == nil then
                        break
                    end
                    if v136:IsA('TextLabel') and v136.Name == 'RemainingTime' then
                        local _BillboardGui2 = v136:FindFirstAncestorWhichIsA('BillboardGui')

                        if _BillboardGui2 then
                            local _Model2 = _BillboardGui2:FindFirstAncestorWhichIsA('Model')

                            if _Model2 then
                                local _BasePart = _Model2:FindFirstChildWhichIsA('BasePart', true)

                                if _BasePart then
                                    if not u119[v136] then
                                        u119[v136] = {
                                            bb_enabled = _BillboardGui2.Enabled,
                                            bb_alwaysOnTop = _BillboardGui2.AlwaysOnTop,
                                            bb_size = _BillboardGui2.Size,
                                            bb_maxDistance = _BillboardGui2.MaxDistance,
                                            label_textScaled = v136.TextScaled,
                                            label_textWrapped = v136.TextWrapped,
                                            label_automaticSize = v136.AutomaticSize,
                                            label_size = v136.Size,
                                            label_textSize = v136.TextSize,
                                        }
                                    end

                                    _BillboardGui2.MaxDistance = 10000
                                    _BillboardGui2.AlwaysOnTop = true
                                    _BillboardGui2.ClipsDescendants = false
                                    _BillboardGui2.Size = UDim2.new(0, 300, 0, 150)
                                    v136.TextScaled = false
                                    v136.TextWrapped = true
                                    v136.ClipsDescendants = false
                                    v136.Size = UDim2.new(1, 0, 0, 32)
                                    v136.AutomaticSize = Enum.AutomaticSize.Y

                                    local _Magnitude = (_CurrentCamera.CFrame.Position - _BasePart.Position).Magnitude

                                    if u127 >= _Magnitude or _BasePart.Position.Y < 0 then
                                        _BillboardGui2.Enabled = true

                                        local v141 = math.clamp((_Magnitude - u128) / u129, 0, 1)
                                        local v142 = math.clamp(u130 + (u131 - u130) * v141, u130, u131)

                                        v136.TextSize = v142
                                        v136.Size = UDim2.new(1, 0, 0, v142 + 6)
                                    else
                                        _BillboardGui2.Enabled = false
                                    end
                                end
                            end
                        end
                    end
                end
            end
        else
            return
        end
    end)
end

v62.Hide:Toggle({
    Title = 'View Base Lock Timers',
    Value = false,
    Callback = function(p144)
        if p144 then
            u143()
        else
            u125()
        end
    end,
})
v62.Jump:Section({
    Title = 'Buy Items',
})

local u145 = {}

v62.Jump:Dropdown({
    Title = 'Select Which Items To Auto Buy',
    Values = {
        'Slap',
        'Speed Coil',
        'Trap',
        'Iron Slap',
        'Gravity Coil',
        'Bee Launcher',
        'Gold Slap',
        'Coil Combo',
        'Rage Table',
        'Diamond Slap',
        'Grapple Hook',
        'Taser Gun',
        'Emerald Slap',
        'Invisibility Cloak',
        'Boogie Bomb',
        'Ruby Slap',
        "Medusa's Head",
        'Dark Matter Slap',
        'Web Slinger',
        'Flame Slap',
        'Quantum Cloner',
        'All Seeing Sentry',
        'Nuclear Slap',
        'Rainbowrath Sword',
        'Body Swap Potion',
        'Splatter Slap',
        'Paintball Gun',
    },
    Value = {},
    Multi = true,
    AllowNone = true,
    Callback = function(p146)
        u145 = p146
    end,
})
v62.Jump:Button({
    Title = 'Auto Buy Selected Items',
    Callback = function()
        local v147, v148, v149 = ipairs(u145)

        while true do
            local v150

            v149, v150 = v147(v148, v149)

            if v149 == nil then
                break
            end

            game:GetService('ReplicatedStorage'):WaitForChild('Packages'):WaitForChild('Net'):WaitForChild('RF/CoinsShopService/RequestBuy'):InvokeServer(unpack({v150}))
            wait(0.3)
        end
    end,
})
v62.Random:Section({
    Title = 'Server',
})
v62.Random:Paragraph({
    Title = 'Copy id',
    Desc = game.JobId,
    Buttons = {
        {
            Title = 'Copy',
            Callback = function()
                setclipboard(game.JobId)
            end,
        },
    },
})
v62.Random:Input({
    Title = 'Enter Job Id',
    Callback = function(p151)
        _G.JobId = p151
    end,
})
v62.Random:Button({
    Title = 'Join Job Id',
    Callback = function()
        game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, _G.JobId)
    end,
})
v62.Brainrot:Section({
    Title = 'SECRET BRAINROT ONLY',
})
v62.Brainrot:Button({
    Title = 'Pet Finder Secret Only',
    Desc = 'Opens Up A New Gui To Join secret Brainrots',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/eere34/secretonly.github.io/refs/heads/main/secret.lua'))()
    end,
})
v62.Credit:Button({
    Title = 'JOIN DISCORD SERVER UCT',
    Description = 'Click To Copy The Discord Server Link ',
    Callback = function()
        setclipboard('https://discord.gg/uct')
        u58:Notify({
            Title = 'Copied!',
            Content = 'Discord invite copied to clipboard.',
            Duration = 3,
        })
    end,
})
v62.Credit:Divider()
v62.Credit:Paragraph({
    Title = 'PLEASE JOIN DISCORD SERVER',
    Desc = '',
    Color = 'Green',
    Locked = false,
})
task.spawn(function()
    task.wait(1)
    pcall(function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/wedfwef3/ere.github.io/refs/heads/main/infyield.lua'))()
    end)
end)
loadstring(game:HttpGet('https://gist.githubusercontent.com/UCT-hub/e2cc5514ebf4f97e8e3bf3ac08b8d862/raw/3c5d4203f927c3ea16215e2c9479eba5fe19fdbc/gistfile1.txt', true))()
