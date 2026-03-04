
local v1 = loadstring(game:HttpGet('https://github.com/biggaboy212/Maclib/releases/latest/download/maclib.txt'))()
local _Players = game:GetService('Players')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _LocalPlayer = _Players.LocalPlayer
local _Collection = _ReplicatedStorage:WaitForChild('Player_Data'):WaitForChild(_LocalPlayer.Name):WaitForChild('Collection')
local _RerollTrait = _ReplicatedStorage:WaitForChild('Remote'):WaitForChild('Server'):WaitForChild('Gambling'):WaitForChild('RerollTrait')
local _ApplyCurse = _ReplicatedStorage:WaitForChild('Remote'):WaitForChild('Server'):WaitForChild('Gambling'):WaitForChild('ApplyCurse')
local u8 = false
local u9 = nil
local u10 = {}
local u11 = 0.5
local u12 = false
local u13 = nil
local u14 = {}
local u15 = 0.5
local u16 = false
local u17 = nil
local u18 = {}
local u19 = 0.5
local u20 = false
local u21 = nil
local u22 = {}
local u23 = 0.5
local u24 = false
local u25 = nil
local u26 = {}
local u27 = 5
local u28 = 0.5
local u29 = 'Keep Higher or Equal'
local u30 = {}
local v31 = {
    'Sovereign',
    'Duplicator',
    'Capitalist',
    'Seraph',
    'Blitz',
    'Violent',
    'Juggernaut',
    'Millionaire',
}
local v32 = {
    'Dark Ranger',
    'The Beyonder',
}
local u33 = {
    AttackCooldown = true,
    AbilityCooldown = true,
}
local v34 = v1:Window({
    Title = 'HAIL HITLER',
    Subtitle = 'by CrazyXHitler',
    Size = UDim2.fromOffset(900, 700),
    DragStyle = 2,
    Keybind = Enum.KeyCode.RightControl,
    AcrylicBlur = true,
}):TabGroup()
local v35 = {
    Main = v34:Tab({
        Name = 'Trait Spinner',
        Image = 'rbxassetid://18836447453',
    }),
    Curses = v34:Tab({
        Name = 'Auto Curse',
        Image = 'rbxassetid://6031393354',
    }),
    Divine = v34:Tab({
        Name = 'Divine Spinner',
        Image = 'rbxassetid://18416541375',
    }),
}
local v36 = {
    SecondaryTraitSpinner = v35.Main:Section({
        Side = 'Left',
    }),
    PrimaryTraitSpinner = v35.Main:Section({
        Side = 'Right',
    }),
    CurseSpinner = v35.Curses:Section({
        Side = 'Left',
    }),
    PrimaryDivineSpinner = v35.Divine:Section({
        Side = 'Left',
    }),
    SecondaryDivineSpinner = v35.Divine:Section({
        Side = 'Right',
    }),
}

local function v48()
    table.clear(u30)

    local v37 = {}
    local v38 = {}

    if _Collection then
        local v39 = _Collection:GetChildren()

        table.sort(v39, function(p40, p41)
            return p40.Name < p41.Name
        end)

        local v42, v43, v44 = ipairs(v39)

        while true do
            local v45

            v44, v45 = v42(v43, v44)

            if v44 == nil then
                break
            end
            if v45:IsA('Folder') then
                local _Name = v45.Name

                v38[_Name] = (v38[_Name] or 0) + 1

                local v47 = _Name .. ' (' .. v38[_Name] .. ')'

                table.insert(v37, v47)

                u30[v47] = v45
            end
        end
    end

    return v37
end
local function u51()
    if u9 and next(u10) then
        local u49 = u30[u9]

        if u49 then
            task.spawn(function()
                while u8 do
                    local _SecondaryTrait = u49:FindFirstChild('SecondaryTrait')

                    if not _SecondaryTrait then
                        u8 = false

                        break
                    end
                    if u10[_SecondaryTrait.Value] then
                        u8 = false

                        break
                    end

                    _RerollTrait:FireServer(u49, 'Reroll', 'Sub', 'Shards')
                    task.wait(u11)
                end
            end)
        else
            u8 = false
        end
    else
        u8 = false

        return
    end
end
local function u54()
    if u13 and next(u14) then
        local u52 = u30[u13]

        if u52 then
            task.spawn(function()
                while u12 do
                    local _PrimaryTrait = u52:FindFirstChild('PrimaryTrait')

                    if not _PrimaryTrait then
                        u12 = false

                        break
                    end
                    if u14[_PrimaryTrait.Value] then
                        u12 = false

                        break
                    end

                    _RerollTrait:FireServer(u52, 'Reroll', 'Main', 'Shards')
                    task.wait(u15)
                end
            end)
        else
            u12 = false
        end
    else
        u12 = false

        return
    end
end
local function u57()
    if u17 and next(u18) then
        local u55 = u30[u17]

        if u55 then
            task.spawn(function()
                while u16 do
                    local _PrimaryTrait2 = u55:FindFirstChild('PrimaryTrait')

                    if not _PrimaryTrait2 then
                        u16 = false

                        break
                    end
                    if u18[_PrimaryTrait2.Value] then
                        u16 = false

                        break
                    end

                    _RerollTrait:FireServer(u55, 'Reroll', 'Main', 'Divine')
                    task.wait(u19)
                end
            end)
        else
            u16 = false
        end
    else
        u16 = false

        return
    end
end
local function u60()
    if u21 and next(u22) then
        local u58 = u30[u21]

        if u58 then
            task.spawn(function()
                while u20 do
                    local _SecondaryTrait2 = u58:FindFirstChild('SecondaryTrait')

                    if not _SecondaryTrait2 then
                        u20 = false

                        break
                    end
                    if u22[_SecondaryTrait2.Value] then
                        u20 = false

                        break
                    end

                    _RerollTrait:FireServer(u58, 'Reroll', 'Sub', 'Divine')
                    task.wait(u23)
                end
            end)
        else
            u20 = false
        end
    else
        u20 = false

        return
    end
end
local function u75()
    if u25 and next(u26) then
        local u61 = u30[u25]

        if u61 then
            task.spawn(function()
                while u24 do
                    local v62 = {
                        [u61.CurseStatsOne.Value] = u61.CurseStatsOne_Value.Value,
                        [u61.CurseStatsTwo.Value] = u61.CurseStatsTwo_Value.Value,
                    }
                    local v63, v64, v65 = pairs(u26)
                    local v66 = 0
                    local v67 = true

                    while true do
                        local v68

                        v65, v68 = v63(v64, v65)

                        if v65 == nil then
                            break
                        end

                        v66 = v66 + 1

                        if not v62[v65] then
                            v67 = false

                            break
                        end

                        local v69 = v62[v65]
                        local v70 = u33[v65]
                        local v71 = false
                        local v72

                        if u29 ~= 'Keep Higher or Equal' then
                            local v73 = v70 and -math.abs(u27) or u27

                            v72 = v70 and v73 <= v69 and true or (not v70 and v69 <= v73 and true or v71)
                        else
                            local v74 = v70 and -math.abs(u27) or u27

                            v72 = (v70 and v69 <= v74 or not v70 and v74 <= v69) and true or v71
                        end
                        if not v72 then
                            v67 = false

                            break
                        end
                    end

                    if v67 and 0 < v66 then
                        u24 = false
                    end

                    _ApplyCurse:FireServer('ApplyCurse - Normal', u61)
                    task.wait(u28)
                end
            end)
        else
            u24 = false
        end
    else
        u24 = false

        return
    end
end

local v76 = v48()

v36.SecondaryTraitSpinner:Header({
    Name = 'Auto Secondary Trait',
})
v36.SecondaryTraitSpinner:Dropdown({
    Name = 'Select Unit',
    Multi = false,
    Required = true,
    Options = v76,
    Search = true,
    Callback = function(p77)
        u9 = p77
    end,
})
v36.SecondaryTraitSpinner:Dropdown({
    Name = 'Select Desired Traits',
    Multi = true,
    Required = true,
    Options = v31,
    Search = true,
    Callback = function(p78)
        u10 = p78
    end,
})
v36.SecondaryTraitSpinner:Slider({
    Name = 'Spin Delay (seconds)',
    Default = u11,
    Minimum = 0.1,
    Maximum = 5,
    DisplayMethod = 'Default',
    Precision = 1,
    Callback = function(p79)
        u11 = p79
    end,
})
v36.SecondaryTraitSpinner:Toggle({
    Name = 'Auto Spin',
    Default = false,
    Callback = function(p80)
        u8 = p80

        if p80 then
            u51()
        end
    end,
})
v36.PrimaryTraitSpinner:Header({
    Name = 'Auto Primary Trait',
})
v36.PrimaryTraitSpinner:Dropdown({
    Name = 'Select Unit',
    Multi = false,
    Required = true,
    Options = v76,
    Search = true,
    Callback = function(p81)
        u13 = p81
    end,
})
v36.PrimaryTraitSpinner:Dropdown({
    Name = 'Select Desired Traits',
    Multi = true,
    Required = true,
    Options = v31,
    Search = true,
    Callback = function(p82)
        u14 = p82
    end,
})
v36.PrimaryTraitSpinner:Slider({
    Name = 'Spin Delay (seconds)',
    Default = u15,
    Minimum = 0.1,
    Maximum = 5,
    DisplayMethod = 'Default',
    Precision = 1,
    Callback = function(p83)
        u15 = p83
    end,
})
v36.PrimaryTraitSpinner:Toggle({
    Name = 'Auto Spin',
    Default = false,
    Callback = function(p84)
        u12 = p84

        if p84 then
            u54()
        end
    end,
})
v36.PrimaryDivineSpinner:Header({
    Name = 'Auto Primary Divine Trait',
})
v36.PrimaryDivineSpinner:Dropdown({
    Name = 'Select Unit',
    Multi = false,
    Required = true,
    Options = v76,
    Search = true,
    Callback = function(p85)
        u17 = p85
    end,
})
v36.PrimaryDivineSpinner:Dropdown({
    Name = 'Select Desired Divine Traits',
    Multi = true,
    Required = true,
    Options = v32,
    Search = true,
    Callback = function(p86)
        u18 = p86
    end,
})
v36.PrimaryDivineSpinner:Slider({
    Name = 'Spin Delay (seconds)',
    Default = u19,
    Minimum = 0.1,
    Maximum = 5,
    DisplayMethod = 'Default',
    Precision = 1,
    Callback = function(p87)
        u19 = p87
    end,
})
v36.PrimaryDivineSpinner:Toggle({
    Name = 'Auto Spin (Divine)',
    Default = false,
    Callback = function(p88)
        u16 = p88

        if p88 then
            u57()
        end
    end,
})
v36.SecondaryDivineSpinner:Header({
    Name = 'Auto Secondary Divine Trait',
})
v36.SecondaryDivineSpinner:Dropdown({
    Name = 'Select Unit',
    Multi = false,
    Required = true,
    Options = v76,
    Search = true,
    Callback = function(p89)
        u21 = p89
    end,
})
v36.SecondaryDivineSpinner:Dropdown({
    Name = 'Select Desired Divine Traits',
    Multi = true,
    Required = true,
    Options = v32,
    Search = true,
    Callback = function(p90)
        u22 = p90
    end,
})
v36.SecondaryDivineSpinner:Slider({
    Name = 'Spin Delay (seconds)',
    Default = u23,
    Minimum = 0.1,
    Maximum = 5,
    DisplayMethod = 'Default',
    Precision = 1,
    Callback = function(p91)
        u23 = p91
    end,
})
v36.SecondaryDivineSpinner:Toggle({
    Name = 'Auto Spin (Divine)',
    Default = false,
    Callback = function(p92)
        u20 = p92

        if p92 then
            u60()
        end
    end,
})
v36.CurseSpinner:Header({
    Name = 'Auto Curse Roller',
})
v36.CurseSpinner:Dropdown({
    Name = 'Select Unit to Curse',
    Multi = false,
    Required = true,
    Options = v76,
    Search = true,
    Callback = function(p93)
        u25 = p93
    end,
})
v36.CurseSpinner:Dropdown({
    Name = 'Select Desired Curses to Stop On',
    Multi = true,
    Required = true,
    Options = {
        'Health',
        'Damage',
        'AbilityCooldown',
        'AbilityDamage',
        'Speed',
        'Range',
        'AttackCooldown',
    },
    Search = true,
    Callback = function(p94)
        u26 = p94
    end,
})
v36.CurseSpinner:Dropdown({
    Name = 'Value Condition',
    Multi = false,
    Required = true,
    Options = {
        'Keep Higher or Equal',
        'Keep Lower or Equal',
    },
    Default = u29,
    Callback = function(p95)
        u29 = p95
    end,
})
v36.CurseSpinner:Slider({
    Name = 'Target Curse Value (%)',
    Default = u27,
    Minimum = -15,
    Maximum = 15,
    DisplayMethod = 'Default',
    Precision = 0,
    Callback = function(p96)
        u27 = p96
    end,
})
v36.CurseSpinner:Slider({
    Name = 'Spin Delay (seconds)',
    Default = u28,
    Minimum = 0.1,
    Maximum = 5,
    DisplayMethod = 'Default',
    Precision = 1,
    Callback = function(p97)
        u28 = p97
    end,
})
v36.CurseSpinner:Toggle({
    Name = 'Auto Roll for Curse',
    Default = false,
    Callback = function(p98)
        u24 = p98

        if p98 then
            u75()
        end
    end,
})
v36.CurseSpinner:Label({
    Text = 'Stops when ALL selected curses meet the value condition (cooldown logic is inverted).',
})
v35.Main:Select()
