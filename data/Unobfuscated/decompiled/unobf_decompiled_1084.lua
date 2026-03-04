
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/BloodLetters/Ash-Libs/refs/heads/main/source.lua'))()
local v2 = u1
local _CreateMain = u1.CreateMain
local v4 = {
    Name = 'Ashlabs',
    title = 'Quietville[HORROR] discord-ntjustin',
    ToggleUI = 'K',
    WindowIcon = 'home',
    Theme = {
        Background = Color3.fromRGB(25, 25, 35),
        Secondary = Color3.fromRGB(35, 35, 45),
        Accent = Color3.fromRGB(138, 43, 226),
        Text = Color3.fromRGB(255, 255, 255),
        TextSecondary = Color3.fromRGB(180, 180, 180),
        Border = Color3.fromRGB(50, 50, 60),
        NavBackground = Color3.fromRGB(20, 20, 30),
    },
    Blur = {
        Enable = false,
        value = 0.2,
    },
    Config = {Enabled = false},
}

_CreateMain(v2, v4)

local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _RunService = game:GetService('RunService')
local _Players = game:GetService('Players')

game:GetService('UserInputService')

local _LocalPlayer = _Players.LocalPlayer
local v9 = u1
local v10 = u1.CreateTab(v9, 'Main', 'home')

local function u15(p11, p12)
    local v13 = tostring(p11 or '')
    local v14 = tostring(p12 or '')

    return v13:lower():find(v14:lower(), 1, true) ~= nil
end
local function u17(p16)
    while p16 and not (p16:IsA('BasePart') or p16:IsA('Model')) do
        p16 = p16.Parent
    end

    return p16
end
local function u23(p18, p19, p20, p21)
    if not (p18 and (p18:IsA('BasePart') or p18:IsA('Model'))) then
        p18 = u17(p18)
    end
    if not p18 then
        return nil
    end

    local v22 = p18:FindFirstChild(p19)

    if not v22 then
        v22 = Instance.new('Highlight')
        v22.Name = p19
        v22.FillColor = p20 or Color3.fromRGB(255, 70, 70)
        v22.OutlineColor = p21 or Color3.fromRGB(255, 255, 255)
        v22.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        v22.Adornee = p18
        v22.Parent = p18
    end

    return v22
end
local function u25()
    local _Character = _LocalPlayer.Character

    if _Character and _Character.Parent then
        return _Character
    else
        return _LocalPlayer.CharacterAdded:Wait()
    end
end
local function u27()
    local v26 = u25()

    if v26 then
        v26 = v26:FindFirstChild('HumanoidRootPart')
    end

    return v26
end

local u28 = true
local u29 = 999999
local u30 = 1000000000
local u31 = false
local u32 = {}
local u33 = setmetatable({}, {
    __mode = 'k',
})
local u34 = nil

local function u37(p35)
    local v36 = string.lower(p35 or '')

    return v36:find('ammo', 1, true) or (v36:find('clip', 1, true) or v36:find('mag', 1, true))
end
local function u40(p38)
    if u31 and (p38 and (p38:IsA('IntValue') or p38:IsA('NumberValue'))) then
        if u37(p38.Name) then
            local v39 = u33[p38]

            if v39 then
                v39:Disconnect()

                u33[p38] = nil
            end

            p38.Value = u29
            u33[p38] = p38:GetPropertyChangedSignal('Value'):Connect(function()
                if u31 and p38.Value < u29 then
                    p38.Value = u29
                end
            end)
        end
    else
        return
    end
end
local function u48(p41)
    local v42 = p41:GetAttributes()
    local v43, v44, v45 = pairs(v42)

    while true do
        local v46

        v45, v46 = v43(v44, v45)

        if v45 == nil then
            break
        end

        local v47 = string.lower(v45)

        if v47:find('reload', 1, true) or (v47:find('mag', 1, true) or v47:find('clip', 1, true)) or (v47:find('recoil', 1, true) or v47:find('kick', 1, true) or (v47:find('shake', 1, true) or v47:find('sway', 1, true)) or (v47:find('spread', 1, true) or v47:find('dispersion', 1, true))) then
            if type(v46) == 'number' then
                p41:SetAttribute(v45, 0)
            end
            if type(v46) == 'boolean' then
                p41:SetAttribute(v45, false)
            end
        end
    end
end
local function u60(p49)
    if u31 and (p49 and p49:IsA('ModuleScript')) then
        local v50, v51 = pcall(require, p49)

        if v50 and type(v51) == 'table' then
            if v51.MagSize ~= nil then
                v51.MagSize = u30
            end
            if v51.StoredAmmo ~= nil then
                v51.StoredAmmo = u30
            end
            if v51.MaxStoredAmmo ~= nil then
                v51.MaxStoredAmmo = u30
            end
            if v51.Ammo ~= nil then
                v51.Ammo = u30
            end
            if v51.AmmoInGun ~= nil then
                v51.AmmoInGun = u30
            end
            if v51.ReloadTime ~= nil then
                v51.ReloadTime = 0
            end
            if v51.IncludeChamberedBullet ~= nil then
                v51.IncludeChamberedBullet = true
            end

            local v52, v53, v54 = ipairs({
                'Recoil',
                'RecoilMin',
                'RecoilMax',
                'MaxRecoil',
                'MinRecoil',
                'GunRecoil',
                'VerticalRecoil',
                'HorizontalRecoil',
                'RecoilRise',
                'RecoilDecay',
                'Spread',
                'SpreadMin',
                'SpreadMax',
                'BulletSpread',
                'MaxSpread',
                'MinSpread',
                'HipfireSpread',
                'ADSSpread',
                'AimSpread',
                'Sway',
                'SwayFactor',
                'AimSway',
                'CameraShake',
                'CamShake',
                'CamShakeScale',
                'Kick',
                'KickUp',
                'KickHorizontal',
                'GunBob',
            })

            while true do
                local v55

                v54, v55 = v52(v53, v54)

                if v54 == nil then
                    break
                end
                if v51[v55] ~= nil then
                    v51[v55] = 0
                end
            end

            local v56, v57, v58 = ipairs({
                'NoRecoil',
                'NoSpread',
            })

            while true do
                local v59

                v58, v59 = v56(v57, v58)

                if v58 == nil then
                    break
                end
                if v51[v59] ~= nil then
                    v51[v59] = true
                end
            end
        end
    else
        return
    end
end
local function u63(p61)
    if u31 and p61 then
        local _Settings = p61:FindFirstChild('Settings')

        if _Settings then
            u60(_Settings)
        end
    end
end
local function u69(p64)
    if u31 and p64 then
        local v65, v66, v67 = ipairs(p64:GetDescendants())

        while true do
            local v68

            v67, v68 = v65(v66, v67)

            if v67 == nil then
                break
            end
            if v68:IsA('IntValue') or v68:IsA('NumberValue') then
                u40(v68)
            else
                u48(v68)
            end
            if v68:IsA('Tool') then
                u63(v68)
            end
        end
    end
end
local function u77(p70)
    if p70 then
        local v72 = p70.DescendantAdded:Connect(function(p71)
            if u31 then
                if p71:IsA('IntValue') or p71:IsA('NumberValue') then
                    u40(p71)
                else
                    u48(p71)
                end
                if p71:IsA('Tool') then
                    u63(p71)
                elseif p71:IsA('ModuleScript') and p71.Name == 'Settings' then
                    u60(p71)
                end
            end
        end)

        table.insert(u32, v72)

        if p70:IsA('Folder') or p70:IsA('Model') then
            local v73, v74, v75 = ipairs(p70:GetDescendants())

            while true do
                local v76

                v75, v76 = v73(v74, v75)

                if v75 == nil then
                    break
                end
                if v76:IsA('IntValue') or v76:IsA('NumberValue') then
                    u40(v76)
                else
                    u48(v76)
                end
                if v76:IsA('Tool') then
                    u63(v76)
                elseif v76:IsA('ModuleScript') and v76.Name == 'Settings' then
                    u60(v76)
                end
            end
        end
    end
end
local function u82()
    if u34 then
        u34:Disconnect()

        u34 = nil
    end

    u34 = _RunService.Heartbeat:Connect(function()
        if u31 then
            local v78, v79, v80 = pairs(u33)

            while true do
                local v81

                v80, v81 = v78(v79, v80)

                if v80 == nil then
                    break
                end
                if v80.Parent and v80.Value < u29 then
                    v80.Value = u29
                end
            end
        end
    end)
end
local function u91()
    local v83, v84, v85 = ipairs(u32)

    while true do
        local u86

        v85, u86 = v83(v84, v85)

        if v85 == nil then
            break
        end

        pcall(function()
            u86:Disconnect()
        end)
    end

    u32 = {}

    local v87, v88, v89 = pairs(u33)

    while true do
        local u90

        v89, u90 = v87(v88, v89)

        if v89 == nil then
            break
        end

        pcall(function()
            u90:Disconnect()
        end)

        u33[v89] = nil
    end

    if u34 then
        u34:Disconnect()

        u34 = nil
    end
end
local function u100()
    u31 = true

    local _ACS_Engine = _ReplicatedStorage:FindFirstChild('ACS_Engine')

    if _ACS_Engine then
        u77(_ACS_Engine)

        local _Tools = _ACS_Engine:FindFirstChild('Tools')
        local _GunModels = _ACS_Engine:FindFirstChild('GunModels')
        local _GunModelsBackup = _ACS_Engine:FindFirstChild('GunModelsBackup')

        if _Tools then
            u77(_Tools)
        end
        if _GunModels then
            u77(_GunModels)
        end
        if _GunModelsBackup then
            u77(_GunModelsBackup)
        end

        u69(_ACS_Engine)

        if _Tools then
            local v96, v97, v98 = ipairs(_Tools:GetChildren())

            while true do
                local v99

                v98, v99 = v96(v97, v98)

                if v98 == nil then
                    break
                end

                u63(v99)
            end
        end
    end

    u77(workspace)
    u69(workspace)
    u77(_ReplicatedStorage)
    u69(_ReplicatedStorage)
    u82()
end
local function u101()
    u31 = false

    u91()
end
local function u103(p102)
    if p102 then
        u100()
    else
        u101()
    end
end
local function v108()
    local _ToggleP250 = _ReplicatedStorage:FindFirstChild('ToggleP250')

    if _ToggleP250 and _ToggleP250:IsA('RemoteEvent') then
        _ToggleP250.OnServerEvent:Connect(function(_, p105)
            u103(p105 ~= false)
        end)

        return
    else
        local _ToggleAllGuns = _ReplicatedStorage:FindFirstChild('ToggleAllGuns')

        if _ToggleAllGuns and _ToggleAllGuns:IsA('RemoteEvent') then
            _ToggleAllGuns.OnServerEvent:Connect(function(_, p107)
                u103(p107 ~= false)
            end)
        elseif u28 then
            u103(true)
        end
    end
end

local v109 = u1

u1.CreateSection(v109, {
    parent = v10,
    text = 'ESP',
})

local u110 = false

local function u112()
    local _Interactables = workspace:FindFirstChild('Interactables')

    if _Interactables then
        return _Interactables:FindFirstChild('Crowbar')
    else
        return nil
    end
end
local function u117(p113)
    local v114 = u112()

    if v114 then
        local _ESP_Crowbar = v114:FindFirstChild('ESP_Crowbar')

        if p113 then
            local v116 = u23(v114, 'ESP_Crowbar', Color3.fromRGB(255, 70, 70), Color3.fromRGB(255, 255, 255))

            if v116 then
                v116.Enabled = true
            end
        elseif _ESP_Crowbar then
            _ESP_Crowbar.Enabled = false
        end
    end
end
local function u120(p118)
    if p118 then
        p118.ChildAdded:Connect(function(p119)
            if u110 and p119.Name == 'Crowbar' then
                u117(true)
            end
        end)
    end
end

u120(workspace:FindFirstChild('Interactables'))
workspace.ChildAdded:Connect(function(p121)
    if p121.Name == 'Interactables' then
        u120(p121)

        if u110 then
            u117(true)
        end
    end
end)

local v122 = u1
local v124 = {
    parent = v10,
    text = 'Crowbar ESP',
    default = false,
    callback = function(p123)
        u110 = p123

        u117(p123)

        if p123 and not u112() then
            u1:CreateNotify({
                title = 'Crowbar ESP',
                description = 'Crowbar not found yet. Will highlight when it spawns.',
            })
        end
    end,
}

u1.CreateToggle(v122, v124)

local u125 = false
local u126 = nil
local u127 = nil
local u128 = nil

local function u129()
    return workspace:FindFirstChild('Collectibles')
end
local function u145()
    local v130 = u129()

    if not v130 then
        return {}
    end

    local v131 = v130:GetChildren()
    local v132, v133, v134 = ipairs({
        6,
        5,
        2,
        4,
        3,
    })
    local v135 = {}

    while true do
        local v136

        v134, v136 = v132(v133, v134)

        if v134 == nil then
            break
        end

        local v137 = v131[v136]

        if v137 then
            table.insert(v135, v137)
        end
    end

    local _Pillow = v130:FindFirstChild('Pillow')

    if _Pillow then
        table.insert(v135, _Pillow)
    end

    local v139, v140, v141 = ipairs(v135)
    local v142 = {}
    local v143 = {}

    while true do
        local v144

        v141, v144 = v139(v140, v141)

        if v141 == nil then
            break
        end
        if v144 and not v142[v144] then
            v142[v144] = true

            table.insert(v143, v144)
        end
    end

    return v143
end
local function u153(p146)
    local v147, v148, v149 = ipairs(u145())

    while true do
        local v150

        v149, v150 = v147(v148, v149)

        if v149 == nil then
            break
        end

        local _ESP_Pillow = (u17(v150) or v150):FindFirstChild('ESP_Pillow')

        if p146 then
            local v152 = u23(v150, 'ESP_Pillow', Color3.fromRGB(120, 180, 255), Color3.fromRGB(255, 255, 255))

            if v152 then
                v152.Enabled = true
            end
        elseif _ESP_Pillow then
            _ESP_Pillow.Enabled = false
        end
    end
end
local function u156()
    local v154 = u129()

    if v154 then
        if u127 then
            u127:Disconnect()
        end
        if u128 then
            u128:Disconnect()
        end

        u127 = v154.ChildAdded:Connect(function()
            if u125 then
                u153(true)
            end
        end)
        u128 = v154.ChildRemoved:Connect(function()
            if u125 then
                u153(true)
            end
        end)
    end
    if u126 then
        u126:Disconnect()
    end

    u126 = workspace.ChildAdded:Connect(function(p155)
        if p155.Name == 'Collectibles' then
            if u125 then
                u153(true)
            end
            if u127 then
                u127:Disconnect()
            end
            if u128 then
                u128:Disconnect()
            end

            u127 = p155.ChildAdded:Connect(function()
                if u125 then
                    u153(true)
                end
            end)
            u128 = p155.ChildRemoved:Connect(function()
                if u125 then
                    u153(true)
                end
            end)
        end
    end)
end
local function u157()
    if u126 then
        u126:Disconnect()

        u126 = nil
    end
    if u127 then
        u127:Disconnect()

        u127 = nil
    end
    if u128 then
        u128:Disconnect()

        u128 = nil
    end
end

local v158 = u1
local v160 = {
    parent = v10,
    text = 'Pillow ESP',
    default = false,
    callback = function(p159)
        u125 = p159

        if p159 then
            u153(true)
            u156()

            if #u145() == 0 then
                u1:CreateNotify({
                    title = 'Pillow ESP',
                    description = 'Targets not found. Will highlight on spawn.',
                })
            end
        else
            u157()
            u153(false)
        end
    end,
}

u1.CreateToggle(v158, v160)

local v161 = u1

u1.CreateSection(v161, {
    parent = v10,
    text = 'Monsters',
})

local u162 = false
local u163 = nil
local u164 = nil

local function u165()
    return workspace:FindFirstChild('ActiveMonsters')
end
local function u194()
    local v166 = u165()

    if not v166 then
        return {}
    end

    local v167, v168, v169 = ipairs(v166:GetChildren())
    local v170 = {}

    while true do
        local v171

        v169, v171 = v167(v168, v169)

        if v169 == nil then
            break
        end
        if v171:IsA('Model') then
            table.insert(v170, v171)

            local v172, v173, v174 = ipairs(v171:GetDescendants())

            while true do
                local v175

                v174, v175 = v172(v173, v174)

                if v174 == nil then
                    break
                end
                if v175:IsA('BasePart') then
                    table.insert(v170, v175)
                end
            end
        end
    end

    local _Handcrab = v166:FindFirstChild('Handcrab')

    if _Handcrab and _Handcrab:IsA('Model') then
        local v177, v178, v179 = ipairs({
            'Torso',
            'Right Leg',
            'HumanoidRootPart',
            'Head',
        })

        while true do
            local v180

            v179, v180 = v177(v178, v179)

            if v179 == nil then
                break
            end

            local v181 = _Handcrab:FindFirstChild(v180)

            if v181 and v181:IsA('BasePart') then
                table.insert(v170, v181)
            end
        end
    end

    local v182 = v166:GetChildren()[2]

    if v182 and v182:IsA('Model') then
        local v183, v184, v185 = ipairs({
            'Torso',
            'Right Leg',
            'HumanoidRootPart',
            'Head',
        })

        while true do
            local v186

            v185, v186 = v183(v184, v185)

            if v185 == nil then
                break
            end

            local v187 = v182:FindFirstChild(v186)

            if v187 and v187:IsA('BasePart') then
                table.insert(v170, v187)
            end
        end
    end

    local v188, v189, v190 = ipairs(v170)
    local v191 = {}
    local v192 = {}

    while true do
        local v193

        v190, v193 = v188(v189, v190)

        if v190 == nil then
            break
        end
        if v193 and not v191[v193] then
            v191[v193] = true

            table.insert(v192, v193)
        end
    end

    return v192
end
local function u202(p195)
    local v196, v197, v198 = ipairs(u194())

    while true do
        local v199

        v198, v199 = v196(v197, v198)

        if v198 == nil then
            break
        end

        local _ESP_Monster = (u17(v199) or v199):FindFirstChild('ESP_Monster')

        if p195 then
            local v201 = u23(v199, 'ESP_Monster', Color3.fromRGB(0, 220, 120), Color3.fromRGB(255, 255, 255))

            if v201 then
                v201.Enabled = true
            end
        elseif _ESP_Monster then
            _ESP_Monster.Enabled = false
        end
    end
end
local function u205()
    local v203 = u165()

    if v203 then
        if u164 then
            u164:Disconnect()
        end

        u164 = v203.ChildAdded:Connect(function()
            if u162 then
                u202(true)
            end
        end)
    end
    if u163 then
        u163:Disconnect()
    end

    u163 = workspace.ChildAdded:Connect(function(p204)
        if p204.Name == 'ActiveMonsters' then
            if u164 then
                u164:Disconnect()
            end

            u164 = p204.ChildAdded:Connect(function()
                if u162 then
                    u202(true)
                end
            end)

            if u162 then
                u202(true)
            end
        end
    end)
end
local function u206()
    if u164 then
        u164:Disconnect()

        u164 = nil
    end
    if u163 then
        u163:Disconnect()

        u163 = nil
    end
end

local v207 = u1
local v209 = {
    parent = v10,
    text = 'Active Monsters ESP',
    default = false,
    callback = function(p208)
        u162 = p208

        if p208 then
            u202(true)
            u205()

            if #u194() == 0 then
                u1:CreateNotify({
                    title = 'Monsters ESP',
                    description = 'None found. Will highlight on spawn.',
                })
            end
        else
            u206()
            u202(false)
        end
    end,
}

u1.CreateToggle(v207, v209)

local u210 = false
local u211 = nil
local u212 = nil

local function u213()
    return workspace:FindFirstChild('ActiveMonsters2')
end
local function u242()
    local v214 = u213()

    if not v214 then
        return {}
    end

    local v215, v216, v217 = ipairs(v214:GetChildren())
    local v218 = {}

    while true do
        local v219

        v217, v219 = v215(v216, v217)

        if v217 == nil then
            break
        end
        if v219:IsA('Model') then
            table.insert(v218, v219)

            local v220, v221, v222 = ipairs(v219:GetDescendants())

            while true do
                local v223

                v222, v223 = v220(v221, v222)

                if v222 == nil then
                    break
                end
                if v223:IsA('BasePart') then
                    table.insert(v218, v223)
                end
            end
        end
    end

    local _DormantTwitcherOld = v214:FindFirstChild('DormantTwitcherOld')

    if _DormantTwitcherOld and _DormantTwitcherOld:IsA('Model') then
        local v225, v226, v227 = ipairs({
            'Roblox 2.0 torso',
            'Roblox 2.0 Right Arm',
            'Roblox 2.0 Right Leg',
            'Roblox 2.0 Left Leg',
            'Roblox 2.0 Left Arm',
        })

        while true do
            local v228

            v227, v228 = v225(v226, v227)

            if v227 == nil then
                break
            end

            local v229 = _DormantTwitcherOld:FindFirstChild(v228)

            if v229 and v229:IsA('BasePart') then
                table.insert(v218, v229)
            end
        end
    end

    local v230 = v214:GetChildren()[2]

    if v230 and v230:IsA('Model') then
        local v231, v232, v233 = ipairs({
            'Roblox 2.0 torso',
            'Roblox 2.0 Right Arm',
            'Roblox 2.0 Right Leg',
            'Roblox 2.0 Left Leg',
            'Roblox 2.0 Left Arm',
        })

        while true do
            local v234

            v233, v234 = v231(v232, v233)

            if v233 == nil then
                break
            end

            local v235 = v230:FindFirstChild(v234)

            if v235 and v235:IsA('BasePart') then
                table.insert(v218, v235)
            end
        end
    end

    local v236, v237, v238 = ipairs(v218)
    local v239 = {}
    local v240 = {}

    while true do
        local v241

        v238, v241 = v236(v237, v238)

        if v238 == nil then
            break
        end
        if v241 and not v239[v241] then
            v239[v241] = true

            table.insert(v240, v241)
        end
    end

    return v240
end
local function u250(p243)
    local v244, v245, v246 = ipairs(u242())

    while true do
        local v247

        v246, v247 = v244(v245, v246)

        if v246 == nil then
            break
        end

        local _ESP_Monster2 = (u17(v247) or v247):FindFirstChild('ESP_Monster2')

        if p243 then
            local v249 = u23(v247, 'ESP_Monster2', Color3.fromRGB(255, 170, 0), Color3.fromRGB(255, 255, 255))

            if v249 then
                v249.Enabled = true
            end
        elseif _ESP_Monster2 then
            _ESP_Monster2.Enabled = false
        end
    end
end
local function u253()
    local v251 = u213()

    if v251 then
        if u212 then
            u212:Disconnect()
        end

        u212 = v251.ChildAdded:Connect(function()
            if u210 then
                u250(true)
            end
        end)
    end
    if u211 then
        u211:Disconnect()
    end

    u211 = workspace.ChildAdded:Connect(function(p252)
        if p252.Name == 'ActiveMonsters2' then
            if u212 then
                u212:Disconnect()
            end

            u212 = p252.ChildAdded:Connect(function()
                if u210 then
                    u250(true)
                end
            end)

            if u210 then
                u250(true)
            end
        end
    end)
end
local function u254()
    if u212 then
        u212:Disconnect()

        u212 = nil
    end
    if u211 then
        u211:Disconnect()

        u211 = nil
    end
end

local v255 = u1
local v257 = {
    parent = v10,
    text = 'Active Monsters 2 ESP',
    default = false,
    callback = function(p256)
        u210 = p256

        if p256 then
            u250(true)
            u253()

            if #u242() == 0 then
                u1:CreateNotify({
                    title = 'Monsters 2 ESP',
                    description = 'None found. Will highlight on spawn.',
                })
            end
        else
            u254()
            u250(false)
        end
    end,
}

u1.CreateToggle(v255, v257)

local u258 = false
local u259 = nil
local u260 = nil
local u261 = nil

local function u264()
    local _Interactables2 = workspace:FindFirstChild('Interactables')

    if _Interactables2 then
        local _WashingMachines = _Interactables2:FindFirstChild('WashingMachines')

        if _WashingMachines then
            return _WashingMachines:FindFirstChild('WM19')
        else
            return nil
        end
    else
        return nil
    end
end
local function u286()
    local v265 = u264()

    if not v265 then
        return {}
    end

    local u266 = {}
    local u267 = {}

    local function v269(p268)
        if p268 and not u267[p268] then
            u267[p268] = true

            table.insert(u266, p268)
        end
    end

    v269(v265)

    local v270, v271, v272 = ipairs(v265:GetDescendants())
    local v273 = u266

    while true do
        local v274

        v272, v274 = v270(v271, v272)

        if v272 == nil then
            break
        end
        if v274:IsA('BasePart') then
            v269(v274)
        end
    end

    local v275, v276, v277 = ipairs({
        'Weld',
        'FNV - Kilroy Graffiti',
        'WallBreakGraffiti',
        'RightFence',
        'Lever',
        'Attachment',
        'Attachment2',
        'ProximityPrompt',
        'PickUp',
        'ParticleEmitter',
        'PointLight',
        'ParticleEmitter2',
        'LeftFence',
        'Texture',
        'Key pickup sound',
        'Key',
        'Barrel1',
        'GarageDoor',
        'GarageDoorGhost',
        'M870',
        'RearDoor',
        'SurfaceAppearance',
        'MetalImpact',
        'Door Handle',
        'Nodes',
        'M1911',
        'Bolt',
        'Mag',
        'Shell',
        'Slide',
        'AimPart',
        'Chamber',
        'Handle',
        'SmokePart',
        'FlashFX',
        'FlashFX[Flash]',
        'OverHeat',
        'Smoke',
        'AimDown',
        'AimUp',
        'MagIn',
        'Click',
        'MagOut',
        'SafetyClick',
        'Muzzle',
        'Lever2Lamp',
        'Lever2',
        'Cage',
        'LastDoor',
        'WallBreak2',
        'GlassBreak',
        'FallingFloor2',
        'FallingFloor',
        'FakeCrate4',
        'BrickWall',
        'WM1',
        'WM10',
        'WM11',
        'WM12',
        'WM13',
        'WM14',
        'WM15',
        'WM16',
        'WM17',
        'WM18',
        'WM19',
    })

    while true do
        local v278

        v277, v278 = v275(v276, v277)

        if v277 == nil then
            break
        end

        local v279 = v265:FindFirstChild(v278, true)

        if v279 then
            v269(v279)
        end
    end

    local v280 = v265:GetChildren()
    local v281, v282, v283 = ipairs({
        32,
        41,
        42,
        43,
        44,
        45,
        46,
        47,
        48,
        49,
        51,
        58,
        65,
        68,
        69,
        86,
        88,
        89,
        90,
        102,
        105,
        106,
        107,
        108,
        109,
        110,
        111,
        112,
        113,
        114,
        115,
        116,
        117,
        118,
        119,
        120,
        121,
        122,
        123,
        124,
        125,
        126,
        127,
        128,
        129,
    })

    while true do
        local v284

        v283, v284 = v281(v282, v283)

        if v283 == nil then
            break
        end

        local v285 = v280[v284]

        if v285 then
            v269(v285)
        end
    end

    return v273
end
local function u294(p287)
    local v288, v289, v290 = ipairs(u286())

    while true do
        local v291

        v290, v291 = v288(v289, v290)

        if v290 == nil then
            break
        end

        local _ESP_WM19 = (u17(v291) or v291):FindFirstChild('ESP_WM19')

        if p287 then
            local v293 = u23(v291, 'ESP_WM19', Color3.fromRGB(80, 160, 255), Color3.fromRGB(255, 255, 255))

            if v293 then
                v293.Enabled = true
            end
        elseif _ESP_WM19 then
            _ESP_WM19.Enabled = false
        end
    end
end
local function u297()
    local v295 = u264()

    if v295 then
        if u260 then
            u260:Disconnect()
        end
        if u261 then
            u261:Disconnect()
        end

        u260 = v295.ChildAdded:Connect(function()
            if u258 then
                u294(true)
            end
        end)
        u261 = v295.DescendantAdded:Connect(function()
            if u258 then
                u294(true)
            end
        end)
    end
    if u259 then
        u259:Disconnect()
    end

    u259 = workspace.ChildAdded:Connect(function(p296)
        if p296.Name == 'Interactables' and u258 then
            task.defer(u294, true)
        end
    end)
end
local function u298()
    if u260 then
        u260:Disconnect()

        u260 = nil
    end
    if u261 then
        u261:Disconnect()

        u261 = nil
    end
    if u259 then
        u259:Disconnect()

        u259 = nil
    end
end

local v299 = u1
local v301 = {
    parent = v10,
    text = 'WM19 ESP',
    default = false,
    callback = function(p300)
        u258 = p300

        if p300 then
            u294(true)
            u297()

            if not u264() then
                u1:CreateNotify({
                    title = 'WM19 ESP',
                    description = 'WM19 not found. Will highlight when it appears.',
                })
            end
        else
            u298()
            u294(false)
        end
    end,
}

u1.CreateToggle(v299, v301)

local v302 = u1

u1.CreateSection(v302, {
    parent = v10,
    text = 'Interaction',
})

local u303 = false
local u304 = nil
local u305 = nil

local function u307(p306)
    if p306:IsA('ProximityPrompt') then
        if p306:GetAttribute('Ash_OHold') == nil then
            p306:SetAttribute('Ash_OHold', p306.HoldDuration)
        end

        p306.HoldDuration = 0
    end
end
local function u310(p308)
    if p308:IsA('ProximityPrompt') then
        local _Ash_OHold = p308:GetAttribute('Ash_OHold')

        if _Ash_OHold ~= nil then
            p308.HoldDuration = _Ash_OHold

            p308:SetAttribute('Ash_OHold', nil)
        end
    end
end
local function u311()
    return workspace:FindFirstChild('Interactables')
end
local function u317()
    local v312 = u311()

    if v312 then
        local v313, v314, v315 = ipairs(v312:GetDescendants())

        while true do
            local v316

            v315, v316 = v313(v314, v315)

            if v315 == nil then
                break
            end
            if v316:IsA('ProximityPrompt') then
                u307(v316)
            end
        end
    end
end
local function u323()
    local v318 = u311()

    if v318 then
        local v319, v320, v321 = ipairs(v318:GetDescendants())

        while true do
            local v322

            v321, v322 = v319(v320, v321)

            if v321 == nil then
                break
            end
            if v322:IsA('ProximityPrompt') then
                u310(v322)
            end
        end
    end
end
local function u328()
    local v324 = u311()

    if v324 then
        if u305 then
            u305:Disconnect()
        end

        u305 = v324.DescendantAdded:Connect(function(p325)
            if u303 and p325:IsA('ProximityPrompt') then
                u307(p325)
            end
        end)
    end
    if u304 then
        u304:Disconnect()
    end

    u304 = workspace.ChildAdded:Connect(function(p326)
        if p326.Name == 'Interactables' then
            if u305 then
                u305:Disconnect()
            end

            u305 = p326.DescendantAdded:Connect(function(p327)
                if u303 and p327:IsA('ProximityPrompt') then
                    u307(p327)
                end
            end)

            if u303 then
                u317()
            end
        end
    end)
end
local function u329()
    if u305 then
        u305:Disconnect()

        u305 = nil
    end
    if u304 then
        u304:Disconnect()

        u304 = nil
    end
end

local v330 = u1
local v332 = {
    parent = v10,
    text = 'Instant Interact',
    default = false,
    callback = function(p331)
        u303 = p331

        if p331 then
            u317()
            u328()
        else
            u329()
            u323()
        end
    end,
}

u1.CreateToggle(v330, v332)

local v333 = u1

u1.CreateSection(v333, {
    parent = v10,
    text = 'Weapons',
})

local u334 = false
local u335 = {}

local function u340(p336)
    local function v339(p337)
        local v338 = string.lower(p337 or '')

        return u15(v338, 'cool') or u15(v338, 'cd') or (u15(v338, 'delay') or u15(v338, 'swing')) or (u15(v338, 'attack') or u15(v338, 'hit') or (u15(v338, 'recover') or u15(v338, 'windup')))
    end

    if p336:IsA('NumberValue') or p336:IsA('IntValue') then
        if v339(p336.Name) then
            if p336:GetAttribute('Ash_CD_Orig') == nil then
                p336:SetAttribute('Ash_CD_Orig', p336.Value)
            end

            p336.Value = 0
        end
    elseif p336:IsA('BoolValue') and (v339(p336.Name) or u15(p336.Name, 'debo')) then
        if p336:GetAttribute('Ash_CD_OrigB') == nil then
            p336:SetAttribute('Ash_CD_OrigB', p336.Value)
        end

        p336.Value = false
    end
end
local function u352(p341)
    local v342 = p341:GetAttributes()

    local function v345(p343)
        local v344 = string.lower(p343 or '')

        return u15(v344, 'cool') or u15(v344, 'cd') or (u15(v344, 'delay') or u15(v344, 'swing')) or (u15(v344, 'attack') or u15(v344, 'hit') or (u15(v344, 'recover') or u15(v344, 'windup')))
    end

    local v346, v347, v348 = pairs(v342)

    while true do
        local v349

        v348, v349 = v346(v347, v348)

        if v348 == nil then
            break
        end
        if type(v349) ~= 'number' or not v345(v348) then
            if type(v349) == 'boolean' and (v345(v348) or u15(v348, 'debo')) then
                local v350 = 'Ash_CD_Back_' .. v348

                if p341:GetAttribute(v350) == nil then
                    p341:SetAttribute(v350, v349)
                end

                p341:SetAttribute(v348, false)
            end
        else
            local v351 = 'Ash_CD_Back_' .. v348

            if p341:GetAttribute(v351) == nil then
                p341:SetAttribute(v351, v349)
            end

            p341:SetAttribute(v348, 0)
        end
    end
end
local function u361(p353)
    local v354 = p353:GetAttributes()
    local v355, v356, v357 = pairs(v354)

    while true do
        local v358

        v357, v358 = v355(v356, v357)

        if v357 == nil then
            break
        end
        if string.sub(v357, 1, 12) == 'Ash_CD_Back_' then
            local v359 = string.sub(v357, 13)
            local v360 = p353:GetAttribute(v357)

            if v360 ~= nil then
                p353:SetAttribute(v359, v360)
            end

            p353:SetAttribute(v357, nil)
        end
    end
end
local function u367(p362)
    if p362 then
        u352(p362)

        if p362:IsA('ValueBase') then
            u340(p362)
        end

        local v363, v364, v365 = ipairs(p362:GetDescendants())

        while true do
            local v366

            v365, v366 = v363(v364, v365)

            if v365 == nil then
                break
            end

            u352(v366)

            if v366:IsA('ValueBase') then
                u340(v366)
            end
        end
    end
end
local function u371(p368)
    if p368:IsA('NumberValue') or p368:IsA('IntValue') then
        local _Ash_CD_Orig = p368:GetAttribute('Ash_CD_Orig')

        if _Ash_CD_Orig ~= nil then
            p368.Value = _Ash_CD_Orig

            p368:SetAttribute('Ash_CD_Orig', nil)
        end
    elseif p368:IsA('BoolValue') then
        local _Ash_CD_OrigB = p368:GetAttribute('Ash_CD_OrigB')

        if _Ash_CD_OrigB ~= nil then
            p368.Value = _Ash_CD_OrigB

            p368:SetAttribute('Ash_CD_OrigB', nil)
        end
    end
end
local function u377(p372)
    if p372 then
        u361(p372)

        if p372:IsA('ValueBase') then
            u371(p372)
        end

        local v373, v374, v375 = ipairs(p372:GetDescendants())

        while true do
            local v376

            v375, v376 = v373(v374, v375)

            if v375 == nil then
                break
            end

            u361(v376)

            if v376:IsA('ValueBase') then
                u371(v376)
            end
        end
    end
end
local function u381(p378)
    if p378 then
        local v380 = p378.DescendantAdded:Connect(function(p379)
            if u334 then
                if p379:IsA('ValueBase') then
                    u340(p379)
                else
                    u352(p379)
                end
            end
        end)

        table.insert(u335, v380)
    end
end
local function u386()
    local v382, v383, v384 = ipairs(u335)

    while true do
        local u385

        v384, u385 = v382(v383, v384)

        if v384 == nil then
            break
        end

        pcall(function()
            u385:Disconnect()
        end)
    end

    u335 = {}
end
local function u409()
    local u387 = {}

    local function v389(p388)
        if p388 then
            table.insert(u387, p388)
        end
    end

    local _JHoliday20 = workspace:FindFirstChild('JHoliday20')

    if _JHoliday20 then
        local _SCrowbar = _JHoliday20:FindFirstChild('SCrowbar')

        if _SCrowbar then
            v389(_SCrowbar)
            v389(_SCrowbar:FindFirstChild('Handle'))
            v389(_SCrowbar:FindFirstChild('Crowbar'))

            local _Handle = _SCrowbar:FindFirstChild('Handle')

            if _Handle then
                v389(_Handle:FindFirstChild('Crowbar'))
            end
        end

        v389(_JHoliday20:FindFirstChild('Crowbar'))
    end

    local _Camera = workspace:FindFirstChild('Camera')
    local v394 = _Camera and _Camera:FindFirstChild('Viewmodel')

    if v394 then
        v389(v394)

        local _Crowbar = v394:FindFirstChild('Crowbar')

        if _Crowbar then
            v389(_Crowbar)

            local _Handle2 = _Crowbar:FindFirstChild('Handle')

            if _Handle2 then
                v389(_Handle2)
                v389(_Handle2:FindFirstChild('Crowbar'))
            end

            v389(_Crowbar:FindFirstChild('Crowbar'))
        end
    end

    local _ACS_Engine2 = _ReplicatedStorage:FindFirstChild('ACS_Engine')

    if _ACS_Engine2 then
        local _GunModels2 = _ACS_Engine2:FindFirstChild('GunModels')

        if _GunModels2 then
            v389(_GunModels2)

            local _Crowbar2 = _GunModels2:FindFirstChild('Crowbar')

            if _Crowbar2 then
                v389(_Crowbar2)
                v389(_Crowbar2:FindFirstChild('Crowbar'))
            end
        end

        local _GunModelsBackup2 = _ACS_Engine2:FindFirstChild('GunModelsBackup')

        if _GunModelsBackup2 then
            v389(_GunModelsBackup2)

            local _Crowbar3 = _GunModelsBackup2:FindFirstChild('Crowbar')

            if _Crowbar3 then
                v389(_Crowbar3)
                v389(_Crowbar3:FindFirstChild('Crowbar'))
            end
        end

        local _Tools2 = _ACS_Engine2:FindFirstChild('Tools')

        if _Tools2 then
            v389(_Tools2)
            v389(_Tools2:FindFirstChild('Crowbar'))
        end
    end

    local v403, v404, v405 = ipairs(u387)
    local v406 = {}
    local v407 = {}

    while true do
        local v408

        v405, v408 = v403(v404, v405)

        if v405 == nil then
            break
        end
        if v408 and not v406[v408] then
            v406[v408] = true

            table.insert(v407, v408)
        end
    end

    return v407
end
local function u414()
    local v410, v411, v412 = ipairs(u409())

    while true do
        local v413

        v412, v413 = v410(v411, v412)

        if v412 == nil then
            break
        end

        u367(v413)
        u381(v413)
    end
end
local function u419()
    u386()

    local v415, v416, v417 = ipairs(u409())

    while true do
        local v418

        v417, v418 = v415(v416, v417)

        if v417 == nil then
            break
        end

        u377(v418)
    end
end

local v420 = u1
local v422 = {
    parent = v10,
    text = 'No Crowbar Cooldown',
    default = false,
    callback = function(p421)
        u334 = p421

        if p421 then
            u414()
            u1:CreateNotify({
                title = 'No Crowbar Cooldown',
                description = 'Cooldown/delay set to 0 where found.',
            })
        else
            u419()
            u1:CreateNotify({
                title = 'No Crowbar Cooldown',
                description = 'Restored backed-up values.',
            })
        end
    end,
}

u1.CreateToggle(v420, v422)

local v423 = u1

u1.CreateSection(v423, {
    parent = v10,
    text = 'Jumpscares',
})

local function u431(p424)
    if p424 then
        local function v426(p425)
            if p425:IsA('Sound') then
                p425.Volume = 0

                pcall(function()
                    p425:Stop()
                end)
            end
            if p425:IsA('ParticleEmitter') then
                p425.Enabled = false
            end
            if p425:IsA('Beam') or p425:IsA('Trail') then
                p425.Enabled = false
            end
            if p425:IsA('Decal') or p425:IsA('Texture') then
                p425.Transparency = 1
            end
            if p425:IsA('BasePart') then
                p425.Transparency = 1
                p425.CanCollide = false
                p425.CanTouch = false
                p425.CanQuery = false
            end
            if p425:IsA('ProximityPrompt') then
                p425.Enabled = false
            end
            if p425:IsA('BillboardGui') or (p425:IsA('SurfaceGui') or p425.ClassName == 'ScreenGui') then
                pcall(function()
                    p425.Enabled = false
                end)
            end
            if p425:IsA('Script') or p425:IsA('LocalScript') then
                pcall(function()
                    p425.Disabled = true
                end)
            end
        end

        v426(p424)

        local v427, v428, v429 = ipairs(p424:GetDescendants())

        while true do
            local v430

            v429, v430 = v427(v428, v429)

            if v429 == nil then
                break
            end

            v426(v430)
        end
    end
end
local function u433(p432)
    if p432 then
        pcall(function()
            p432:Destroy()
        end)
    end
end
local function u435()
    local _DeveloperProducts = workspace:FindFirstChild('DeveloperProducts')

    if _DeveloperProducts then
        return _DeveloperProducts:FindFirstChild('Jumpscare')
    else
        return nil
    end
end
local function u447()
    local v436 = u435()

    if not v436 then
        return false
    end

    local v437 = {}
    local v438 = v436:GetChildren()

    table.insert(v437, v438[2])
    table.insert(v437, v438[3])
    table.insert(v437, v436:FindFirstChild('Jumpscare'))
    table.insert(v437, v436)

    local v439, v440, v441 = ipairs(v437)

    while true do
        local v442

        v441, v442 = v439(v440, v441)

        if v441 == nil then
            break
        end
        if v442 then
            u431(v442)
        end
    end

    local v443, v444, v445 = ipairs(v437)

    while true do
        local v446

        v445, v446 = v443(v444, v445)

        if v445 == nil then
            break
        end
        if v446 and v446 ~= v436 then
            u433(v446)
        end
    end

    u433(v436)

    return true
end

local v448 = u1
local v449 = {
    parent = v10,
    text = 'Remove Jumpscares',
    callback = function()
        if u447() then
            u1:CreateNotify({
                title = 'Jumpscares',
                description = 'Jumpscare objects disabled/destroyed.',
            })
        else
            u1:CreateNotify({
                title = 'Jumpscares',
                description = 'Jumpscare folder not found.',
            })
        end
    end,
}

u1.CreateButton(v448, v449)

local v450 = u1

u1.CreateSection(v450, {
    parent = v10,
    text = 'Ammo',
})

local v451 = u1
local v452 = {
    parent = v10,
    text = 'Inf Ammo + No Recoil (Enable)',
    callback = function()
        u103(true)
        u1:CreateNotify({
            title = 'Ammo',
            description = 'Universal Inf Ammo + No Recoil enabled.',
        })
    end,
}

u1.CreateButton(v451, v452)

local v453 = u1

u1.CreateSection(v453, {
    parent = v10,
    text = 'Guns',
})

local u454 = {
    '1873 Winchester',
    'AK-47',
    'AR-15',
    'AWP',
    'C8A3',
    'DesertEagle',
    'Crowbar',
    'G36C',
    'G3A3',
    'HK416',
    'KSG12',
    'Knife',
    'LongSword',
    'M1887',
    'M1903A3 Springfield',
    'M1911',
    'M249',
    'M4 Carbine',
    'M67',
    'M79',
    'M72RPK',
    'M870',
    'M9',
    'MCX',
    'MK18EO',
    'MP443WF',
    'MP7A1',
    'Minigun',
    'P250',
    'PP91',
    'QuickGrenade',
    'RPG-7',
    'SKS',
    'SawnOff',
    'Shotgun',
    'TEC9',
    'USP',
    'Vector',
}
local u455 = false
local u456 = nil

local function u466(p457)
    if not p457 then
        return nil
    end

    local v458, v459, v460 = ipairs(p457:GetDescendants())

    while true do
        local v461

        v460, v461 = v458(v459, v460)

        if v460 == nil then
            break
        end
        if v461:IsA('ProximityPrompt') then
            return v461
        end
    end

    local v462, v463, v464 = ipairs(p457:GetDescendants())

    while true do
        local v465

        v464, v465 = v462(v463, v464)

        if v464 == nil then
            break
        end
        if v465:IsA('ClickDetector') then
            return v465
        end
    end

    return nil
end
local function u472(p467)
    if not p467 then
        return nil
    end
    if p467:IsA('Model') and p467.PrimaryPart then
        return p467.PrimaryPart
    end

    local v468, v469, v470 = ipairs(p467:GetDescendants())

    while true do
        local v471

        v470, v471 = v468(v469, v470)

        if v470 == nil then
            break
        end
        if v471:IsA('BasePart') then
            return v471
        end
    end

    return nil
end
local function u475(p473)
    local v474 = u27()

    if v474 and p473 then
        v474.CFrame = p473
    end
end
local function u481(p476)
    if p476 then
        local u477 = false
        local u478 = rawget(getfenv() or {}, 'fireproximityprompt') or (_G.fireproximityprompt or fireproximityprompt)
        local u479 = rawget(getfenv() or {}, 'fireclickdetector') or (_G.fireclickdetector or fireclickdetector)

        if p476:IsA('ProximityPrompt') then
            local _HoldDuration = p476.HoldDuration

            p476.HoldDuration = 0

            if typeof(u478) == 'function' then
                pcall(function()
                    u478(p476)

                    u477 = true
                end)
            end
            if not u477 then
                pcall(function()
                    p476:InputHoldBegin()
                    task.wait(0.05)
                    p476:InputHoldEnd()

                    u477 = true
                end)
            end

            p476.HoldDuration = _HoldDuration
        elseif p476:IsA('ClickDetector') then
            if typeof(u479) == 'function' then
                pcall(function()
                    u479(p476)

                    u477 = true
                end)
            end
            if not u477 then
                pcall(function()
                    p476.Parent:PivotTo(p476.Parent:GetPivot())

                    u477 = true
                end)
            end
        end
    end
end
local function u485(p482)
    local _Interactables3 = workspace:FindFirstChild('Interactables')

    if _Interactables3 then
        local v484 = _Interactables3:FindFirstChild(p482, true)

        if v484 then
            return v484:IsA('Model') and v484 and v484 or v484:FindFirstAncestorOfClass('Model') or v484
        else
            return nil
        end
    else
        return nil
    end
end
local function u495()
    local v486 = u27()

    if v486 then
        local _CFrame = v486.CFrame
        local v488, v489, v490 = ipairs(u454)

        while true do
            local v491

            v490, v491 = v488(v489, v490)

            if v490 == nil then
                break
            end
            if not u455 then
                return
            end

            local v492 = u485(v491)

            if v492 then
                local v493 = u466(v492)
                local v494 = u472(v492)

                if v493 and v494 then
                    u475(v494.CFrame + v494.CFrame.LookVector * 2 + Vector3.new(0, 2, 0))
                    task.wait(0.15)
                    u481(v493)
                    task.wait(0.1)
                    u475(_CFrame)
                    task.wait(0.1)
                end
            end
        end
    end
end

local v496 = u1
local v498 = {
    parent = v10,
    text = 'Auto-Interact Listed Guns',
    default = false,
    callback = function(p497)
        u455 = p497

        if u455 then
            if u456 then
                u456:Disconnect()
            end

            u456 = _RunService.Heartbeat:Connect(function(_)
                if u455 then
                    u495()
                    task.wait(1)
                end
            end)

            u1:CreateNotify({
                title = 'Guns',
                description = 'Auto-Interact enabled. Scanning Interactables...',
            })
        else
            if u456 then
                u456:Disconnect()

                u456 = nil
            end

            u1:CreateNotify({
                title = 'Guns',
                description = 'Auto-Interact disabled.',
            })
        end
    end,
}

u1.CreateToggle(v496, v498)
v108()
