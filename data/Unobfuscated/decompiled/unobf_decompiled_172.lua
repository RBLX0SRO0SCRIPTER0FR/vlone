
local u1 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
local v4 = u1:CreateWindow({
    Title = 'Soluna',
    SubTitle = 'Forsaken',
    TabWidth = 180,
    Size = UDim2.fromOffset(600, 500),
    Acrylic = true,
    Theme = 'Darker',
    MinimizeKey = Enum.KeyCode.RightShift,
})
local _Options = u1.Options
local v6 = {
    Visuals = v4:AddTab({
        Title = 'Visuals',
        Icon = 'eye',
    }),
    Utilities = v4:AddTab({
        Title = 'Utilities',
        Icon = 'hammer',
    }),
    Player = v4:AddTab({
        Title = 'Player',
        Icon = 'user',
    }),
    Settings = v4:AddTab({
        Title = 'Settings',
        Icon = 'settings',
    }),
}
local _Players = game:GetService('Players')
local _Workspace = game:GetService('Workspace')
local _RunService = game:GetService('RunService')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _LocalPlayer = _Players.LocalPlayer
local v12 = 'return ' .. game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/dependencies/ESP.lua', true)
local v13, v14 = pcall(loadstring(v12))
local u15

if v13 and v14 then
    u15 = v14()
else
    warn('Fluent (Forsaken): Failed to load ESP module. Visuals will be limited.')
    u1:Notify({
        Title = 'Fluent Error',
        Content = 'Failed to load ESP module!',
        Duration = 7,
        Type = 'Error',
    })

    u15 = {
        Add = function() end,
        Remove = function() end,
        Toggle = function() end,
        Color = function() end,
        Clear = function() end,
        Update = function() end,
    }
end

local u16 = false

local function u18()
    local _Killers = _Workspace.Players:FindFirstChild('Killers')

    if _Killers and #_Killers:GetChildren() > 0 then
        return _Killers:GetChildren()[1]
    else
        return nil
    end
end
local function u25()
    local v19 = {}
    local _Survivors = _Workspace.Players:FindFirstChild('Survivors')

    if _Survivors then
        local v21, v22, v23 = ipairs(_Survivors:GetChildren())

        while true do
            local v24

            v23, v24 = v21(v22, v23)

            if v23 == nil then
                break
            end

            table.insert(v19, v24)
        end
    end

    return v19
end
local function u31()
    u15:Clear('players')

    if _Options.ForsakenEspPlayers and _Options.ForsakenEspPlayers.Value then
        local v26 = u18()

        if v26 and v26:IsA('Model') then
            u15:Add(v26, {
                Name = v26.Name .. ' (Killer)',
                Color = Color3.fromRGB(255, 0, 0),
                ShowBox = true,
                ShowTracer = true,
                ShowName = true,
                PrimaryPart = v26.PrimaryPart,
                IsEnabled = true,
                Type = 'players',
            })
        end

        local v27, v28, v29 = ipairs(u25())

        while true do
            local v30

            v29, v30 = v27(v28, v29)

            if v29 == nil then
                break
            end
            if v30 and (v30:IsA('Model') and v30.Name ~= _LocalPlayer.Name) then
                u15:Add(v30, {
                    Name = v30.Name,
                    Color = Color3.fromRGB(0, 255, 0),
                    ShowBox = true,
                    ShowTracer = false,
                    ShowName = true,
                    PrimaryPart = v30.PrimaryPart,
                    IsEnabled = true,
                    Type = 'players',
                })
            end
        end
    end
end
local function u39()
    u15:Clear('items')

    local v32 = _Options.ForsakenEspItems and _Options.ForsakenEspItems.Value and _Workspace.Map:FindFirstChild('Ingame')

    if v32 then
        local v33, v34, v35 = ipairs(v32:GetChildren())

        while true do
            local v36

            v35, v36 = v33(v34, v35)

            if v35 == nil then
                break
            end
            if v36:IsA('Model') and (v36.Name ~= 'Map' and v36.PrimaryPart) then
                local v37 = Color3.fromRGB(0, 200, 255)
                local _Name = v36.Name

                if _Options.ForsakenPrioritizeMedkit and (_Options.ForsakenPrioritizeMedkit.Value and v36.Name == 'Medkit') then
                    u15:Add(v36, {
                        Name = '!! MEDKIT !!',
                        Color = Color3.fromRGB(255, 255, 255),
                        ShowBox = false,
                        ShowTracer = true,
                        ShowName = true,
                        PrimaryPart = v36.PrimaryPart,
                        IsEnabled = true,
                        Type = 'items',
                    })
                else
                    u15:Add(v36, {
                        Name = _Name,
                        Color = v37,
                        ShowBox = true,
                        ShowTracer = false,
                        ShowName = true,
                        PrimaryPart = v36.PrimaryPart,
                        IsEnabled = true,
                        Type = 'items',
                    })
                end
            end
        end
    end
end

local u40 = {}

local function u55()
    u15:Clear('generators')

    local v41, v42, v43 = pairs(u40)

    while true do
        local v44

        v43, v44 = v41(v42, v43)

        if v43 == nil then
            break
        end

        v44:Disconnect()
    end

    u40 = {}

    if _Options.ForsakenEspGenerators and _Options.ForsakenEspGenerators.Value then
        local _Ingame = _Workspace.Map:FindFirstChild('Ingame')

        if _Ingame then
            _Ingame = _Workspace.Map.Ingame:FindFirstChild('Map')
        end
        if _Ingame then
            local v46, v47, v48 = ipairs(_Ingame:GetChildren())

            while true do
                local v49

                v48, v49 = v46(v47, v48)

                if v48 == nil then
                    break
                end
                if v49.Name == 'Generator' and (v49:IsA('Model') and v49.PrimaryPart) then
                    local _Progress = v49:FindFirstChild('Progress')
                    local v51 = _Progress and (_Progress.Value or 0) or 0
                    local v52 = Color3.fromRGB(255, 255, 0)
                    local _Generator0f = string.format('Generator (%.0f%%)', v51)
                    local v54

                    if v51 >= 100 then
                        v52 = Color3.fromRGB(0, 128, 0)
                        _Generator0f = 'Generator (DONE)'
                        v54 = false
                    else
                        v54 = true
                    end

                    u15:Add(v49, {
                        Name = _Generator0f,
                        Color = v52,
                        ShowBox = true,
                        ShowTracer = v54,
                        ShowName = true,
                        PrimaryPart = v49.PrimaryPart,
                        IsEnabled = true,
                        Type = 'generators',
                    })

                    if _Progress then
                        u40[v49] = _Progress.Changed:Connect(function()
                            u55()
                        end)
                    end
                end
            end
        end
    end
end
local function u66()
    if not (_LocalPlayer.Character and _LocalPlayer.Character.PrimaryPart) then
        return nil
    end

    local _PrimaryPart = _LocalPlayer.Character.PrimaryPart
    local v57 = nil
    local _huge = math.huge
    local _Ingame2 = _Workspace.Map:FindFirstChild('Ingame')

    if _Ingame2 then
        _Ingame2 = _Workspace.Map.Ingame:FindFirstChild('Map')
    end
    if _Ingame2 then
        local v60, v61, v62 = ipairs(_Ingame2:GetChildren())

        while true do
            local v63

            v62, v63 = v60(v61, v62)

            if v62 == nil then
                break
            end
            if v63.Name == 'Generator' and (v63:IsA('Model') and v63.PrimaryPart) then
                local _Progress2 = v63:FindFirstChild('Progress')

                if _Progress2 and _Progress2.Value < 100 then
                    local _Magnitude = (_PrimaryPart.Position - v63.PrimaryPart.Position).Magnitude

                    if _Magnitude < _huge then
                        _huge = _Magnitude
                        v57 = v63
                    end
                end
            end
        end
    end

    return v57
end

local _ESPSettings = v6.Visuals:AddSection('ESP Settings')

_ESPSettings:AddToggle('ForsakenEspPlayers', {
    Title = 'Players ESP',
    Description = 'Highlights survivors and the killer.',
    Default = false,
    Callback = u31,
})
_ESPSettings:AddToggle('ForsakenEspItems', {
    Title = 'Items ESP',
    Description = 'Highlights items on the map.',
    Default = false,
    Callback = u39,
})
_ESPSettings:AddToggle('ForsakenPrioritizeMedkit', {
    Title = 'Prioritize Medkit',
    Description = 'Highlights Medkits with a tracer if Item ESP is on.',
    Default = false,
    Callback = u39,
})
_ESPSettings:AddToggle('ForsakenEspGenerators', {
    Title = 'Generators ESP',
    Description = 'Highlights generators and their progress.',
    Default = false,
    Callback = u55,
})
v6.Utilities:AddSection('hammer'):AddButton({
    Title = 'Finish Closest Generator Puzzle',
    Description = 'Automatically solves the puzzle for the nearest generator.',
    Callback = function()
        if u16 then
            u1:Notify({
                Title = 'Fluent',
                Content = 'Cooldown active, please wait.',
                Duration = 3,
                Type = 'Warning',
            })
        else
            local v68 = u66()

            if v68 and v68:FindFirstChild('Remotes') and v68.Remotes:FindFirstChild('RE') then
                v68.Remotes.RE:FireServer()
                u1:Notify({
                    Title = 'Fluent',
                    Content = 'Attempted to solve generator puzzle.',
                    Duration = 3,
                })

                u16 = true

                task.delay(10, function()
                    u16 = false
                end)
            else
                u1:Notify({
                    Title = 'Fluent',
                    Content = 'No unfinished generator found nearby.',
                    Duration = 3,
                    Type = 'Error',
                })
            end
        end
    end,
})

local _PlayerModifications = v6.Player:AddSection('Player Modifications')

_PlayerModifications:AddToggle('ForsakenInfiniteStamina', {
    Title = 'Infinite Stamina',
    Description = 'Prevents stamina from decreasing when sprinting.',
    Default = false,
    Callback = function(p70)
        u1:Notify({
            Title = 'Fluent',
            Content = 'Infinite Stamina ' .. (p70 and 'Enabled' or 'Disabled'),
            Duration = 3,
        })
    end,
})
_PlayerModifications:AddInput('ForsakenSprintSpeed', {
    Title = 'Sprinting Speed',
    Description = 'Set Your Sprinting Speed',
    Default = '26',
    Placeholder = 'e.g., 30',
    Numeric = true,
    Finished = true,
    Callback = function(p71)
        local u72 = tonumber(p71)

        if u72 then
            pcall(function()
                require(_ReplicatedStorage.Systems.Character.Game.Sprinting).SprintSpeed = u72
            end)
            u1:Notify({
                Title = 'Fluent',
                Content = 'Sprint speed set to ' .. u72,
                Duration = 3,
            })
        else
            u1:Notify({
                Title = 'Fluent',
                Content = 'Invalid speed value.',
                Duration = 3,
                Type = 'Error',
            })
        end
    end,
})
_PlayerModifications:AddInput('ForsakenStaminaGain', {
    Title = 'Stamina Gain Rate',
    Description = 'Set Your Stamina Regenerate Rate',
    Default = '20',
    Placeholder = 'e.g., 25',
    Numeric = true,
    Finished = true,
    Callback = function(p73)
        local u74 = tonumber(p73)

        if u74 then
            pcall(function()
                require(_ReplicatedStorage.Systems.Character.Game.Sprinting).StaminaGain = u74
            end)
            u1:Notify({
                Title = 'Fluent',
                Content = 'Stamina gain rate set to ' .. u74,
                Duration = 3,
            })
        else
            u1:Notify({
                Title = 'Fluent',
                Content = 'Invalid rate value.',
                Duration = 3,
                Type = 'Error',
            })
        end
    end,
})

local function u84()
    local _Players2 = _Workspace:FindFirstChild('Players')
    local _Map = _Workspace.Map

    if _Map then
        _Map = _Workspace.Map:FindFirstChild('Ingame')
    end

    local v77

    if _Map then
        v77 = _Map:FindFirstChild('Map')
    else
        v77 = _Map
    end
    if _Players2 then
        local _Survivors2 = _Players2:FindFirstChild('Survivors')
        local _Killers2 = _Players2:FindFirstChild('Killers')

        if _Survivors2 then
            _Survivors2.ChildAdded:Connect(u31)
            _Survivors2.ChildRemoved:Connect(u31)
        end
        if _Killers2 then
            _Killers2.ChildAdded:Connect(u31)
            _Killers2.ChildRemoved:Connect(u31)
        end
    end
    if _Map then
        _Map.ChildAdded:Connect(function(p80)
            if p80.Name ~= 'Map' then
                u39()
            end
        end)
        _Map.ChildRemoved:Connect(function(p81)
            if p81.Name ~= 'Map' then
                u39()
            end
        end)
    end
    if v77 then
        v77.ChildAdded:Connect(function(p82)
            if p82.Name == 'Generator' then
                u55()
            end
        end)
        v77.ChildRemoved:Connect(function(p83)
            if p83.Name == 'Generator' then
                u55()
            end
        end)
    end
end

task.spawn(function()
    task.wait(2)
    u31()
    u39()
    u55()
    u84()
end)
_RunService.RenderStepped:Connect(function()
    if u15 and u15.Update then
        u15:Update()
    end
    if _Options.ForsakenInfiniteStamina and _Options.ForsakenInfiniteStamina.Value then
        pcall(function()
            local v85 = require(_ReplicatedStorage.Systems.Character.Game.Sprinting)

            v85.StaminaLossDisabled = true
            v85.StaminaLoss = 0

            if v85.__staminaChangedEvent then
                v85.__staminaChangedEvent:Fire(v85.Stamina)
            end
        end)
    end
end)
v4:SelectTab(1)
u1:Notify({
    Title = 'Fluent (Forsaken Edition)',
    Content = 'Script Loaded Successfully!',
    Duration = 5,
})
v2:SetLibrary(u1)
v3:SetLibrary(u1)
v2:IgnoreThemeSettings()
v2:SetIgnoreIndexes({})
v3:SetFolder('Soluna')
v2:SetFolder('Soluna/Forsaken')
v3:BuildInterfaceSection(v6.Settings)
v2:BuildConfigSection(v6.Settings)
v4:SelectTab(1)
u1:Notify({
    Title = 'Fluent',
    Content = 'The script has been loaded.',
    Duration = 8,
})
v2:LoadAutoloadConfig()
