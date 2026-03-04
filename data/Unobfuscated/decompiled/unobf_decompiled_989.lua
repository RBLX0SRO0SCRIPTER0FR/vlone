
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/AZYsGithub/DrRay-UI-Library/main/DrRay.lua'))()

v1:Load('nhe v1.4.2 - meow version', 'Default')

local _main = v1.newTab('main', 'Default')
local _tool = v1.newTab('tool', 'Default')
local _misc = v1.newTab('misc', 'Default')
local _teleport = v1.newTab('teleport', 'Default')
local _funny = v1.newTab('funny', 'Default')
local _config = v1.newTab('config', 'Default')

_funny.newLabel('hi!')

local u8 = Vector3.new(20, 20, 20)
local u9 = 0.5
local u10 = false
local u11 = false
local u12 = 250
local u13 = false
local u14 = false
local u15 = 1
local u16 = Vector3.new(5, 5, 5)
local u17 = 0.5
local u18 = false
local u19 = false
local u20 = 20
local u21 = 5
local u22 = 0.2
local u23 = false
local u24 = false
local _Part = Instance.new('Part')

_Part.Name = 'TeleportRadiusIndicator'
_Part.Shape = Enum.PartType.Ball
_Part.Size = Vector3.new(1, 1, 1)
_Part.Anchored = true
_Part.CanCollide = false
_Part.Material = Enum.Material.Neon
_Part.Color = Color3.new(0, 1, 0)
_Part.Transparency = 1
_Part.Parent = workspace

local u26 = false
local u27 = false
local u28 = 16
local u29 = 50

local function u31()
    local v30 = {
        hitboxSize = {
            u8.X,
            u8.Y,
            u8.Z,
        },
        hitboxTransparency = u9,
        radius = u12,
        teamCheckEnabled = u13,
        espEnabled = u10,
        applyToHead = u11,
        autoApplyEnabled = u14,
        autoApplyInterval = u15,
        toolHitboxSize = {
            u16.X,
            u16.Y,
            u16.Z,
        },
        toolHitboxTransparency = u17,
        godModeEnabled = u26,
        wallyWestEnabled = u27,
        customWalkSpeed = u29,
    }

    writefile('npc_hitbox_config.json', game:GetService('HttpService'):JSONEncode(v30))
    print('Configuration saved!')
end
local function u33()
    if isfile('npc_hitbox_config.json') then
        local v32 = game:GetService('HttpService'):JSONDecode(readfile('npc_hitbox_config.json'))

        u8 = Vector3.new(unpack(v32.hitboxSize))
        u9 = v32.hitboxTransparency
        u12 = v32.radius
        u13 = v32.teamCheckEnabled
        u10 = v32.espEnabled
        u11 = v32.applyToHead
        u14 = v32.autoApplyEnabled
        u15 = v32.autoApplyInterval
        u16 = Vector3.new(unpack(v32.toolHitboxSize))
        u17 = v32.toolHitboxTransparency
        u26 = v32.godModeEnabled
        u27 = v32.wallyWestEnabled
        u29 = v32.customWalkSpeed

        print('Configuration loaded!')
    else
        print('No configuration file found!')
    end
end

local u34 = false
local u35 = false

local function u37(p36)
    if p36 then
        _Part.Transparency = 0

        print('Teleportation enabled!')
    else
        _Part.Transparency = 0.6

        print('Teleportation disabled!')
    end
end
local function u48()
    if not u19 then
        return
    end

    local _LocalPlayer = game.Players.LocalPlayer

    if not (_LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')) then
        return
    end

    local _Position = _LocalPlayer.Character.HumanoidRootPart.Position
    local v40 = Region3.new(_Position - Vector3.new(u20, u20, u20) / 2, _Position + Vector3.new(u20, u20, u20) / 2)
    local v41 = workspace:FindPartsInRegion3(v40, nil, math.huge)
    local v42, v43, v44 = ipairs(v41)

    while true do
        local v45

        v44, v45 = v42(v43, v44)

        if v44 == nil then
            break
        end

        local _Model = v45:FindFirstAncestorWhichIsA('Model')

        if _Model and (_Model ~= _LocalPlayer.Character and (_Model:FindFirstChild('HumanoidRootPart') and (_Model:FindFirstChild('Humanoid') and (_Model:FindFirstChild('Humanoid').Health > 0 and (not u13 or isOppositeTeam(_Model)))))) then
            local v47 = _Model.HumanoidRootPart.Position - _Model.HumanoidRootPart.CFrame.LookVector * u21

            _LocalPlayer.Character:SetPrimaryPartCFrame(CFrame.new(v47))

            break
        end
    end
end
local function u49()
    u24 = false
end
local function u50()
    if not u24 then
        u24 = true

        task.spawn(function()
            while u24 do
                u48()
                task.wait(u22)
            end
        end)
    end
end

_teleport.newToggle('Enable Teleportation', 'Toggle teleportation feature', false, function(p51)
    u19 = p51

    u37(p51)

    if p51 then
        u50()
    else
        u49()
    end
end)
_teleport.newInput('Teleport Radius', 'Enter teleport radius (number only)', function(p52)
    local v53 = tonumber(p52)

    if v53 then
        u20 = v53
        _Part.Size = Vector3.new(v53 * 2, v53 * 2, v53 * 2)
    else
        print('Invalid radius entered!')
    end
end)
_teleport.newInput('Teleport Distance', 'Enter teleport distance behind NPC (number only)', function(p54)
    local v55 = tonumber(p54)

    if v55 then
        u21 = v55
    else
        print('Invalid distance entered!')
    end
end)
_teleport.newInput('Teleport Auto Interval', 'Enter interval in seconds for auto-teleport', function(p56)
    local v57 = tonumber(p56)

    if v57 and 0 < v57 then
        u22 = v57

        if u19 then
            u49()
            u50()
        end
    else
        print('Invalid interval entered!')
    end
end)
game:GetService('RunService').RenderStepped:Connect(function()
    if u19 and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
        _Part.Position = game.Players.LocalPlayer.Character.HumanoidRootPart.Position
    end
end)
_main.newToggle('Enable NPC Hitbox Expander', 'Toggle hitbox expander for NPCs', false, function(p58)
    u34 = p58
end)
_tool.newToggle('Enable Tool Hitbox Expander', 'Toggle hitbox expander for tools', false, function(p59)
    u35 = p59
end)

local function u71()
    local _LocalPlayer2 = game.Players.LocalPlayer

    if _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart') then
        local _Position2 = _LocalPlayer2.Character.HumanoidRootPart.Position
        local v62 = Region3.new(_Position2 - u12 * Vector3.one / 2, _Position2 + u12 * Vector3.one / 2)
        local v63 = workspace:FindPartsInRegion3(v62, nil, math.huge)
        local v64, v65, v66 = ipairs(v63)

        while true do
            local v67

            v66, v67 = v64(v65, v66)

            if v66 == nil then
                break
            end

            local _Model2 = v67:FindFirstAncestorWhichIsA('Model')

            if _Model2 and (_Model2 ~= _LocalPlayer2.Character and (_Model2:FindFirstChild('HumanoidRootPart') and (_Model2:FindFirstChild('Humanoid') and (not u13 or isOppositeTeam(_Model2))))) then
                local _HumanoidRootPart = _Model2.HumanoidRootPart
                local _BodyVelocity = Instance.new('BodyVelocity')

                _BodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                _BodyVelocity.Velocity = Vector3.new(math.random(-100, 100), math.random(50, 150), math.random(-100, 100))
                _BodyVelocity.Parent = _HumanoidRootPart

                game:GetService('Debris'):AddItem(_BodyVelocity, 0.2)
            end
        end

        print('Flinging NPCs!')
    end
end
local function u75(p72)
    u26 = p72

    local _LocalPlayer3 = game.Players.LocalPlayer

    if _LocalPlayer3.Character and _LocalPlayer3.Character:FindFirstChild('Humanoid') then
        local _Humanoid = _LocalPlayer3.Character.Humanoid

        if p72 then
            _Humanoid.MaxHealth = math.huge
            _Humanoid.Health = math.huge
        else
            _Humanoid.MaxHealth = 100
            _Humanoid.Health = 100
        end
    end
end
local function u79(p76)
    u27 = p76

    local _LocalPlayer4 = game.Players.LocalPlayer

    if _LocalPlayer4.Character and _LocalPlayer4.Character:FindFirstChild('Humanoid') then
        local _Humanoid2 = _LocalPlayer4.Character.Humanoid

        if p76 then
            _Humanoid2.WalkSpeed = u29
        else
            _Humanoid2.WalkSpeed = u28
        end
    end
end
local function u83(p80)
    local _LocalPlayer5 = game.Players.LocalPlayer
    local v82 = game.Players:GetPlayerFromCharacter(p80)

    return not (v82 and (_LocalPlayer5.Team and v82.Team)) and true or _LocalPlayer5.Team ~= v82.Team
end
local function u93()
    local _LocalPlayer6 = game.Players.LocalPlayer

    if _LocalPlayer6.Character and _LocalPlayer6.Character:FindFirstChild('HumanoidRootPart') then
        local _Position3 = _LocalPlayer6.Character.HumanoidRootPart.Position
        local v86 = Region3.new(_Position3 - u12 * Vector3.one / 2, _Position3 + u12 * Vector3.one / 2)
        local v87 = workspace:FindPartsInRegion3(v86, nil, math.huge)
        local v88, v89, v90 = ipairs(v87)

        while true do
            local v91

            v90, v91 = v88(v89, v90)

            if v90 == nil then
                break
            end

            local _Model3 = v91:FindFirstAncestorWhichIsA('Model')

            if _Model3 and (_Model3 ~= _LocalPlayer6.Character and (_Model3:FindFirstChild('Humanoid') and (not u13 or u83(_Model3)))) then
                _Model3:FindFirstChild('Humanoid').Health = 0
            end
        end

        print('Killed all NPCs in the radius.')
    end
end
local function u96(p94)
    local _Highlight = p94:FindFirstChildOfClass('Highlight')

    if not _Highlight then
        _Highlight = Instance.new('Highlight')
        _Highlight.Parent = p94
        _Highlight.FillColor = Color3.fromRGB(175, 25, 255)
        _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
        _Highlight.FillTransparency = 0.5
        _Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
        _Highlight.OutlineTransparency = 0
    end

    _Highlight.Enabled = u10
end
local function u99(p97)
    local _Highlight2 = p97:FindFirstChildOfClass('Highlight')

    if _Highlight2 then
        _Highlight2:Destroy()
    end
end
local function u101(p100)
    if p100:IsA('BasePart') then
        p100.Shape = Enum.PartType.Ball
    end
end
local function u103(p102)
    if p102:IsA('BasePart') then
        p102.Shape = Enum.PartType.Block
    end
end
local function u108()
    local v104, v105, v106 = ipairs(workspace:GetDescendants())

    while true do
        local v107

        v106, v107 = v104(v105, v106)

        if v106 == nil then
            break
        end
        if v107:IsA('BasePart') then
            if u18 then
                u101(v107)
            else
                u103(v107)
            end
        end
    end
end
local function u112(p109)
    local v110 = u11 and p109:FindFirstChild('Head') or p109:FindFirstChild('HumanoidRootPart')

    if v110 then
        if v110:GetAttribute('OriginalSize') then
            v110.Size = v110:GetAttribute('OriginalSize')
        end
        if v110:GetAttribute('OriginalTransparency') then
            v110.Transparency = v110:GetAttribute('OriginalTransparency')
        end

        local _VirtualHitbox = v110:FindFirstChild('VirtualHitbox')

        if _VirtualHitbox then
            _VirtualHitbox:Destroy()
        end
    end
end
local function u118(p113)
    local v114, v115, v116 = ipairs(p113:GetDescendants())

    while true do
        local v117

        v116, v117 = v114(v115, v116)

        if v116 == nil then
            break
        end
        if v117:IsA('BasePart') then
            v117.Size = u16
            v117.Transparency = u17
            v117.CanCollide = false
        end
    end
end
local function u124(p119)
    local v120, v121, v122 = ipairs(p119:GetDescendants())

    while true do
        local v123

        v122, v123 = v120(v121, v122)

        if v122 == nil then
            break
        end
        if v123:IsA('BasePart') then
            v123.Size = Vector3.new(1, 1, 1)
            v123.Transparency = 0
            v123.CanCollide = true
        end
    end
end
local function u129(p125, p126, p127)
    if p125 then
        local v128 = p125:FindFirstChild(u11 and 'Head' or 'HumanoidRootPart')

        if v128 and v128:IsA('BasePart') then
            v128.Size = p126
            v128.Transparency = p127
        end
    end
end
local function u141()
    if u34 then
        local _LocalPlayer7 = game.Players.LocalPlayer

        if _LocalPlayer7.Character and _LocalPlayer7.Character:FindFirstChild('HumanoidRootPart') then
            local _Position4 = _LocalPlayer7.Character.HumanoidRootPart.Position
            local v132 = Region3.new(_Position4 - u12 * Vector3.one / 2, _Position4 + u12 * Vector3.one / 2)
            local v133 = workspace:FindPartsInRegion3(v132, nil, math.huge)
            local v134, v135, v136 = ipairs(v133)
            local v137 = {}

            while true do
                local v138

                v136, v138 = v134(v135, v136)

                if v136 == nil then
                    break
                end

                local _Model4 = v138:FindFirstAncestorWhichIsA('Model')

                if _Model4 and (_Model4 ~= _LocalPlayer7.Character and (_Model4:FindFirstChild('HumanoidRootPart') or _Model4:FindFirstChild('Head'))) and not v137[_Model4] then
                    v137[_Model4] = true

                    if not u13 or u83(_Model4) then
                        if u10 then
                            u96(_Model4)
                        end

                        u129(_Model4, u8, u9)
                    end
                end
            end

            local _Tool = _LocalPlayer7.Character:FindFirstChildOfClass('Tool')

            if _Tool and u35 then
                u118(_Tool)
            end
        end
    else
        return
    end
end
local function u142()
    u23 = false
end
local function u143()
    if not u23 then
        u23 = true

        task.spawn(function()
            while u23 do
                u141()
                task.wait(u15)
            end
        end)
    end
end

_misc.newButton('Kill All NPCs', 'Kills all NPCs within the detection radius.', function()
    u93()
end)
_misc.newButton('Fling NPCs', 'Flings all NPCs in the detection radius.', function()
    u71()
end)
_misc.newToggle('God Mode', 'Makes you invincible.', false, function(p144)
    u75(p144)
end)
_misc.newToggle('Wally West', 'Enables super speed.', false, function(p145)
    u79(p145)
end)
_misc.newInput('Custom Speed', 'Set your custom speed for Wally West.', function(p146)
    local v147 = tonumber(p146)

    if v147 then
        u29 = v147

        if u27 then
            u79(true)
        end
    else
        print('Invalid speed entered!')
    end
end)
_misc.newToggle('Enable ESP', 'Toggle ESP on NPCs', false, function(p148)
    u10 = p148

    if not p148 then
        local v149, v150, v151 = ipairs(workspace:GetDescendants())

        while true do
            local v152

            v151, v152 = v149(v150, v151)

            if v151 == nil then
                break
            end
            if v152:IsA('Model') and v152:FindFirstChild('HumanoidRootPart') then
                u99(v152)
            end
        end
    end
end)
_misc.newToggle('Apply to Head', 'Expand hitbox to Head instead of RootPart', false, function(p153)
    u11 = p153
end)
_misc.newToggle('Enable Team Check', 'Only apply to NPCs on opposite teams', false, function(p154)
    u13 = p154
end)
_misc.newToggle('Enable Ball Hitbox', 'Toggle between ball and block shapes for parts', false, function(p155)
    u18 = p155

    u108()
end)
_main.newInput('Hitbox Size', 'Enter hitbox size (number only)', function(p156)
    local v157 = tonumber(p156)

    if v157 then
        u8 = Vector3.new(v157, v157, v157)
    else
        print('Invalid size entered!')
    end
end)
_main.newInput('Hitbox Transparency', 'Enter hitbox transparency (0 to 1)', function(p158)
    local v159 = tonumber(p158)

    if v159 and (0 <= v159 and v159 <= 1) then
        u9 = v159
    else
        print('Invalid transparency entered!')
    end
end)
_main.newInput('Detection Radius', 'Enter detection radius (number only)', function(p160)
    local v161 = tonumber(p160)

    if v161 then
        u12 = v161
    else
        print('Invalid radius entered!')
    end
end)
_main.newInput('Auto Apply Interval', 'Enter interval in seconds for auto-apply', function(p162)
    local v163 = tonumber(p162)

    if v163 and 0 < v163 then
        u15 = v163

        if u14 then
            u142()
            u143()
        end
    else
        print('Invalid interval entered!')
    end
end)
_main.newToggle('Enable Auto Apply', 'Automatically apply hitbox changes', false, function(p164)
    u14 = p164

    if p164 then
        u143()
    else
        u142()
    end
end)
_main.newButton('Apply Changes', 'Apply hitbox and ESP changes to NPCs and tools', function()
    u141()
    print('Applied changes to NPCs and tools.')
end)
_main.newButton('Reset Hitboxes', 'Reset all NPC and tool hitboxes to default', function()
    u14 = false

    u142()

    local v165, v166, v167 = ipairs(workspace:GetDescendants())

    while true do
        local v168

        v167, v168 = v165(v166, v167)

        if v167 == nil then
            break
        end
        if v168:IsA('Model') and v168:FindFirstChild('HumanoidRootPart') then
            u112(v168)
            u99(v168)
        end
    end

    local _LocalPlayer8 = game.Players.LocalPlayer
    local v170, v171, v172 = ipairs(_LocalPlayer8.Backpack:GetChildren())

    while true do
        local v173

        v172, v173 = v170(v171, v172)

        if v172 == nil then
            break
        end
        if v173:IsA('Tool') then
            u124(v173)
        end
    end

    if _LocalPlayer8.Character and _LocalPlayer8.Character:FindFirstChildOfClass('Tool') then
        u124(_LocalPlayer8.Character:FindFirstChildOfClass('Tool'))
    end

    print('Reset all hitboxes.')
end)
_tool.newInput('Tool Hitbox Size', 'Enter tool hitbox size (number only)', function(p174)
    local v175 = tonumber(p174)

    if v175 then
        u16 = Vector3.new(v175, v175, v175)
    else
        print('Invalid size entered!')
    end
end)
_tool.newInput('Tool Transparency', 'Enter tool transparency (0 to 1)', function(p176)
    local v177 = tonumber(p176)

    if v177 and (0 <= v177 and v177 <= 1) then
        u17 = v177
    else
        print('Invalid transparency entered!')
    end
end)
_config.newButton('Save Config', 'Save the current settings to a file', function()
    u31()
end)
_config.newButton('Load Config', 'Load settings from the saved configuration file', function()
    u33()

    if u14 then
        u143()
    else
        u142()
    end

    u75(u26)
    u79(u27)
    print('Settings have been applied from the configuration file.')
end)
