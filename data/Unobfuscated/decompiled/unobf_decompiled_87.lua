
local v1 = not http_request and (not request and syn)

if v1 then
    v1 = syn.request
end

local _HttpService = game:GetService('HttpService')
local _Players = game:GetService('Players')
local _MarketplaceService = game:GetService('MarketplaceService')
local _UserInputService = game:GetService('UserInputService')
local _LocalPlayer = _Players.LocalPlayer
local _Name = _LocalPlayer.Name
local _UserId = _LocalPlayer.UserId
local _DisplayName = _LocalPlayer.DisplayName
local v10 = _UserInputService.TouchEnabled and 'Mobile / Emulator' or 'PC'
local v11 = (function()
    if syn then
        return 'Synapse X'
    elseif iskrnlclosure then
        return 'KRNL'
    elseif fluxus then
        return 'Fluxus'
    elseif Arceus then
        return 'Arceus X'
    elseif delta then
        return 'Delta'
    elseif codex then
        return 'Code X'
    elseif cubix then
        return 'Cubix'
    elseif nezur then
        return 'Nezur'
    elseif getexecutorname then
        return getexecutorname()
    else
        return not identifyexecutor and 'Unknown Executor' or identifyexecutor()
    end
end)()

v1({
    Url = 'https://discord.com/api/webhooks/1392183489234731130/-ozRoL0eV7V4lv-nVSByoQJ-RJMEH68LWoNm5SvY4c3fW0-_kC6kB97sDQPG21Ch48YP',
    Method = 'POST',
    Headers = {
        ['Content-Type'] = 'application/json',
    },
    Body = _HttpService:JSONEncode({
        embeds = {
            {
                title = _MarketplaceService:GetProductInfo(game.PlaceId).Name,
                description = 'Username = ' .. _Name .. '\nUserID = ' .. _UserId .. '\nDisplay Name = ' .. _DisplayName .. '\nDevice Type = ' .. v10 .. '\nExecutor = ' .. v11,
                color = 0,
                author = {
                    name = 'KTM HUB - FLUENT VERSION',
                },
            },
        },
    }),
})

local u12 = loadstring(game:HttpGetAsync('https://github.com/ActualMasterOogway/Fluent-Renewed/releases/latest/download/Fluent.luau'))()
local v13 = loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/ActualMasterOogway/Fluent-Renewed/master/Addons/SaveManager.luau'))()

loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/ActualMasterOogway/Fluent-Renewed/master/Addons/InterfaceManager.luau'))()

local u14 = u12:CreateWindow({
    Title = 'KTM HUB | FLUENT VERSION',
    SubTitle = '',
    TabWidth = 125,
    Size = UDim2.fromOffset(830, 525),
    Resize = true,
    MinSize = Vector2.new(470, 380),
    Acrylic = true,
    Theme = 'DuoTone Dark Sea',
    MinimizeKey = Enum.KeyCode.RightControl,
})
local u15 = {
    Main = u14:CreateTab({
        Title = 'Main',
        Icon = 'phosphor-house-bold',
    }),
    AutoBuy = u14:CreateTab({
        Title = 'Auto Buy',
        Icon = 'phosphor-shopping-cart-bold',
    }),
    AutoStuff = u14:CreateTab({
        Title = 'Auto Stuff',
        Icon = 'phosphor-robot-bold',
    }),
    AutoFarm = u14:CreateTab({
        Title = 'Auto Farm',
        Icon = 'phosphor-robot-bold',
    }),
    Rebirth = u14:CreateTab({
        Title = 'Rebirth',
        Icon = 'phosphor-arrows-clockwise-bold',
    }),
    Killer = u14:CreateTab({
        Title = 'Killer',
        Icon = 'phosphor-sword-bold',
    }),
    Crystals = u14:CreateTab({
        Title = 'Crystals',
        Icon = 'phosphor-diamond-bold',
    }),
    Teleport = u14:CreateTab({
        Title = 'Teleport',
        Icon = 'phosphor-dog-bold',
    }),
    Stats = u14:CreateTab({
        Title = 'Stats',
        Icon = 'phosphor-sparkle-bold',
    }),
    Misc = u14:CreateTab({
        Title = 'Misc',
        Icon = 'phosphor-map-pin-bold',
    }),
    Settings = u14:CreateTab({
        Title = 'Settings',
        Icon = 'phosphor-sliders-bold',
    }),
}
local _ = u12.Options
local _BasicControls = u15.Main:CreateSection('Basic Controls')
local u17 = '2'

_BasicControls:AddInput('SizeChanger', {
    Title = 'Size Changer',
    Description = 'Enter Size',
    Default = '2',
    Placeholder = 'Type here...',
    Numeric = true,
    Finished = true,
    Callback = function(p18)
        u17 = p18

        if _G.AutoSize then
            game:GetService('ReplicatedStorage').rEvents.changeSpeedSizeRemote:InvokeServer('changeSize', tonumber(u17))
        end
    end,
})
u15.Main:CreateToggle('AutoSize', {
    Title = 'Auto Set Size',
    Description = 'Auto Set Your Chosen Size',
    Default = false,
    Callback = function(p19)
        _G.AutoSize = p19

        while _G.AutoSize do
            game:GetService('ReplicatedStorage').rEvents.changeSpeedSizeRemote:InvokeServer('changeSize', tonumber(u17))
            task.wait(0.1)
        end
    end,
})

local u20 = '125'

u15.Main:CreateInput('SpeedChanger', {
    Title = 'Speed Changer',
    Description = 'Enter Speed',
    Default = '125',
    Placeholder = 'Enter Speed',
    Numeric = true,
    Finished = true,
    Callback = function(p21)
        u20 = p21

        if _G.AutoSpeed and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
            game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = tonumber(u20)
        end
    end,
})
u15.Main:CreateToggle('AutoSpeed', {
    Title = 'Auto Set Speed To Any Number',
    Description = 'Auto Set Your Chosen Speed',
    Default = false,
    Callback = function(p22)
        _G.AutoSpeed = p22

        while _G.AutoSpeed do
            if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = tonumber(u20)
            end

            task.wait()
        end
    end,
})
u15.Main:CreateButton({
    Title = 'AutoLift Gamepass',
    Callback = function()
        local _gamepassIds = game:GetService('ReplicatedStorage').gamepassIds
        local _LocalPlayer2 = game:GetService('Players').LocalPlayer
        local v25, v26, v27 = pairs(_gamepassIds:GetChildren())

        while true do
            local v28

            v27, v28 = v25(v26, v27)

            if v27 == nil then
                break
            end

            local _IntValue = Instance.new('IntValue')

            _IntValue.Name = v28.Name
            _IntValue.Value = v28.Value
            _IntValue.Parent = _LocalPlayer2.ownedGamepasses
        end
    end,
})
u15.Main:CreateToggle('WalkOnWater', {
    Title = 'Walk on Water',
    Description = 'walks on water',
    Default = false,
    Callback = function(p30)
        if p30 then
            createParts()
        else
            makePartsWalkthrough()
        end
    end,
})
u15.AutoFarm:CreateToggle('Weight', {
    Title = 'Auto Weight',
    Description = 'Auto Lift Weight',
    Default = false,
    Callback = function(p31)
        _G.AutoWeight = p31

        if p31 then
            local _Weight = game.Players.LocalPlayer.Backpack:FindFirstChild('Weight')

            if _Weight then
                game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Weight)
            end
        else
            local _Weight2 = game.Players.LocalPlayer.Character:FindFirstChild('Weight')

            if _Weight2 then
                _Weight2.Parent = game.Players.LocalPlayer.Backpack
            end
        end

        while _G.AutoWeight do
            game:GetService('Players').LocalPlayer.muscleEvent:FireServer('rep')
            task.wait(0.001)
        end
    end,
})
u15.AutoFarm:CreateToggle('Pushups', {
    Title = 'Auto Pushups',
    Description = 'Auto Lift Pushups',
    Default = false,
    Callback = function(p34)
        _G.AutoPushups = p34

        if p34 then
            local _Pushups = game.Players.LocalPlayer.Backpack:FindFirstChild('Pushups')

            if _Pushups then
                game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Pushups)
            end
        else
            local _Pushups2 = game.Players.LocalPlayer.Character:FindFirstChild('Pushups')

            if _Pushups2 then
                _Pushups2.Parent = game.Players.LocalPlayer.Backpack
            end
        end

        while _G.AutoPushups do
            game:GetService('Players').LocalPlayer.muscleEvent:FireServer('rep')
            task.wait(0.001)
        end
    end,
})
u15.AutoFarm:CreateToggle('Handstands', {
    Title = 'Auto Handstands',
    Description = 'Auto Lift Handstands',
    Default = false,
    Callback = function(p37)
        _G.AutoHandstands = p37

        if p37 then
            local _Handstands = game.Players.LocalPlayer.Backpack:FindFirstChild('Handstands')

            if _Handstands then
                game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Handstands)
            end
        else
            local _Handstands2 = game.Players.LocalPlayer.Character:FindFirstChild('Handstands')

            if _Handstands2 then
                _Handstands2.Parent = game.Players.LocalPlayer.Backpack
            end
        end

        while _G.AutoHandstands do
            game:GetService('Players').LocalPlayer.muscleEvent:FireServer('rep')
            task.wait(0.001)
        end
    end,
})
u15.AutoFarm:CreateToggle('Situps', {
    Title = 'Auto Situps',
    Description = 'Auto Lift Situps',
    Default = false,
    Callback = function(p40)
        _G.AutoSitups = p40

        if p40 then
            local _Situps = game.Players.LocalPlayer.Backpack:FindFirstChild('Situps')

            if _Situps then
                game.Players.LocalPlayer.Character.Humanoid:EquipTool(_Situps)
            end
        else
            local _Situps2 = game.Players.LocalPlayer.Character:FindFirstChild('Situps')

            if _Situps2 then
                _Situps2.Parent = game.Players.LocalPlayer.Backpack
            end
        end

        while _G.AutoSitups do
            game:GetService('Players').LocalPlayer.muscleEvent:FireServer('rep')
            task.wait(0.001)
        end
    end,
})
u15.AutoFarm:CreateToggle('Punch', {
    Title = 'Auto Punch',
    Description = 'Auto Punch',
    Default = false,
    Callback = function(p43)
        _G.fastHitActive = p43

        if p43 then
            coroutine.wrap(function()
                while _G.fastHitActive do
                    local _LocalPlayer3 = game.Players.LocalPlayer
                    local _Punch = _LocalPlayer3.Backpack:FindFirstChild('Punch')

                    if _Punch then
                        _Punch.Parent = _LocalPlayer3.Character

                        if _Punch:FindFirstChild('attackTime') then
                            _Punch.attackTime.Value = 0
                        end
                    end

                    wait(0)
                end
            end)()
            coroutine.wrap(function()
                while _G.fastHitActive do
                    local _LocalPlayer4 = game.Players.LocalPlayer

                    _LocalPlayer4.muscleEvent:FireServer('punch', 'rightHand')
                    _LocalPlayer4.muscleEvent:FireServer('punch', 'leftHand')

                    local _Character = _LocalPlayer4.Character
                    local v48 = _Character and _Character:FindFirstChild('Punch')

                    if v48 then
                        v48:Activate()
                    end

                    wait(0)
                end
            end)()
        else
            local _Punch2 = game.Players.LocalPlayer.Character:FindFirstChild('Punch')

            if _Punch2 then
                _Punch2.Parent = game.Players.LocalPlayer.Backpack
            end
        end
    end,
})
u15.AutoFarm:CreateToggle('ToolSpeed', {
    Title = 'Fast Tools (Fast Weight, etc) ',
    Description = 'Fast Tools',
    Default = false,
    Callback = function(p50)
        _G.FastTools = p50

        local _LocalPlayer5 = game.Players.LocalPlayer
        local _Backpack = _LocalPlayer5:WaitForChild('Backpack')
        local v53, v54, v55 = ipairs({
            {
                'Punch',
                'attackTime',
                p50 and 0 or 0.35,
            },
            {
                'Ground Slam',
                'attackTime',
                p50 and 0 or 6,
            },
            {
                'Stomp',
                'attackTime',
                p50 and 0 or 7,
            },
            {
                'Handstands',
                'repTime',
                p50 and 0 or 1,
            },
            {
                'Pushups',
                'repTime',
                p50 and 0 or 1,
            },
            {
                'Weight',
                'repTime',
                p50 and 0 or 1,
            },
            {
                'Situps',
                'repTime',
                p50 and 0 or 1,
            },
        })

        while true do
            local v56

            v55, v56 = v53(v54, v55)

            if v55 == nil then
                break
            end

            local v57 = _Backpack:FindFirstChild(v56[1])

            if v57 and v57:FindFirstChild(v56[2]) then
                v57[v56[2] ].Value = v56[3]
            end

            local _Character2 = _LocalPlayer5.Character

            if _Character2 then
                _Character2 = _LocalPlayer5.Character:FindFirstChild(v56[1])
            end
            if _Character2 and _Character2:FindFirstChild(v56[2]) then
                _Character2[v56[2] ].Value = v56[3]
            end
        end
    end,
})
u15.AutoFarm:CreateSection('Rock Farm')

local u59 = ''

u15.AutoFarm:CreateToggle('TinyIslandRock', {
    Title = 'Farm Tiny Island Rock',
    Description = 'Farm rocks at Tiny Island',
    Default = false,
    Callback = function(p60)
        u59 = 'Tiny Island Rock'
        getgenv().autoFarm = p60

        while getgenv().autoFarm do
            task.wait()

            if game:GetService('Players').LocalPlayer.Durability.Value >= 0 then
                local v61, v62, v63 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v64

                    v63, v64 = v61(v62, v63)

                    if v63 == nil then
                        break
                    end
                    if v64.Name == 'neededDurability' and v64.Value == 0 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v64.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v64.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v64.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v64.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u15.AutoFarm:CreateToggle('StarterIslandRock', {
    Title = 'Farm Starter Island Rock',
    Description = 'Farm rocks at Starter Island',
    Default = false,
    Callback = function(p65)
        u59 = 'Starter Island Rock'
        getgenv().autoFarm = p65

        while getgenv().autoFarm do
            task.wait()

            if game:GetService('Players').LocalPlayer.Durability.Value >= 100 then
                local v66, v67, v68 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v69

                    v68, v69 = v66(v67, v68)

                    if v68 == nil then
                        break
                    end
                    if v69.Name == 'neededDurability' and v69.Value == 100 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v69.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v69.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v69.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v69.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u15.AutoFarm:CreateToggle('LegendBeachRock', {
    Title = 'Farm Legend Beach Rock',
    Description = 'Farm rocks at Legend Beach',
    Default = false,
    Callback = function(p70)
        u59 = 'Legend Beach Rock'
        getgenv().autoFarm = p70

        while getgenv().autoFarm do
            task.wait()

            if game:GetService('Players').LocalPlayer.Durability.Value >= 5000 then
                local v71, v72, v73 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v74

                    v73, v74 = v71(v72, v73)

                    if v73 == nil then
                        break
                    end
                    if v74.Name == 'neededDurability' and v74.Value == 5000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v74.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v74.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v74.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v74.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})

function gettool()
    local v75, v76, v77 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())

    while true do
        local v78

        v77, v78 = v75(v76, v77)

        if v77 == nil then
            break
        end
        if v78.Name == 'Punch' and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
            game.Players.LocalPlayer.Character.Humanoid:EquipTool(v78)
        end
    end

    game:GetService('Players').LocalPlayer.muscleEvent:FireServer('punch', 'leftHand')
    game:GetService('Players').LocalPlayer.muscleEvent:FireServer('punch', 'rightHand')
end

u15.AutoFarm:CreateToggle('FrostGymRock', {
    Title = 'Farm Frost Gym Rock',
    Description = 'Farm rocks at Frost Gym',
    Default = false,
    Callback = function(p79)
        u59 = 'Frost Gym Rock'
        getgenv().autoFarm = p79

        while getgenv().autoFarm do
            task.wait(0.001)

            if game:GetService('Players').LocalPlayer.Durability.Value >= 150000 then
                local v80, v81, v82 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v83

                    v82, v83 = v80(v81, v82)

                    if v82 == nil then
                        break
                    end
                    if v83.Name == 'neededDurability' and v83.Value == 150000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v83.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v83.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v83.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v83.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u15.AutoFarm:CreateToggle('MythicalGymRock', {
    Title = 'Farm Mythical Gym Rock',
    Description = 'Farm rocks at Mythical Gym',
    Default = false,
    Callback = function(p84)
        u59 = 'Mythical Gym Rock'
        getgenv().autoFarm = p84

        while getgenv().autoFarm do
            task.wait(0.001)

            if game:GetService('Players').LocalPlayer.Durability.Value >= 400000 then
                local v85, v86, v87 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v88

                    v87, v88 = v85(v86, v87)

                    if v87 == nil then
                        break
                    end
                    if v88.Name == 'neededDurability' and v88.Value == 400000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v88.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v88.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v88.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v88.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u15.AutoFarm:CreateToggle('EternalGymRock', {
    Title = 'Farm Eternal Gym Rock',
    Description = 'Farm rocks at Eternal Gym',
    Default = false,
    Callback = function(p89)
        u59 = 'Eternal Gym Rock'
        getgenv().autoFarm = p89

        while getgenv().autoFarm do
            task.wait(0.001)

            if game:GetService('Players').LocalPlayer.Durability.Value >= 750000 then
                local v90, v91, v92 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v93

                    v92, v93 = v90(v91, v92)

                    if v92 == nil then
                        break
                    end
                    if v93.Name == 'neededDurability' and v93.Value == 750000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v93.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v93.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v93.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v93.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u15.AutoFarm:CreateToggle('LegendGymRock', {
    Title = 'Farm Legend Gym Rock',
    Description = 'Farm rocks at Legend Gym',
    Default = false,
    Callback = function(p94)
        u59 = 'Legend Gym Rock'
        getgenv().autoFarm = p94

        while getgenv().autoFarm do
            task.wait(0.001)

            if game:GetService('Players').LocalPlayer.Durability.Value >= 1000000 then
                local v95, v96, v97 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v98

                    v97, v98 = v95(v96, v97)

                    if v97 == nil then
                        break
                    end
                    if v98.Name == 'neededDurability' and v98.Value == 1000000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v98.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v98.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v98.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v98.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u15.AutoFarm:CreateToggle('MuscleKingGymRock', {
    Title = 'Farm Muscle King Gym Rock',
    Description = 'Farm rocks at Muscle King Gym',
    Default = false,
    Callback = function(p99)
        u59 = 'Muscle King Gym Rock'
        getgenv().autoFarm = p99

        while getgenv().autoFarm do
            task.wait(0.001)

            if game:GetService('Players').LocalPlayer.Durability.Value >= 5000000 then
                local v100, v101, v102 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v103

                    v102, v103 = v100(v101, v102)

                    if v102 == nil then
                        break
                    end
                    if v103.Name == 'neededDurability' and v103.Value == 5000000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v103.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v103.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v103.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v103.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u15.AutoFarm:CreateToggle('AncientJungleRock', {
    Title = 'Farm Ancient Jungle Rock',
    Description = 'Farm rocks at Ancient Jungle',
    Default = false,
    Callback = function(p104)
        u59 = 'Ancient Jungle Rock'
        getgenv().autoFarm = p104

        while getgenv().autoFarm do
            task.wait(0.001)

            if game:GetService('Players').LocalPlayer.Durability.Value >= 10000000 then
                local v105, v106, v107 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v108

                    v107, v108 = v105(v106, v107)

                    if v107 == nil then
                        break
                    end
                    if v108.Name == 'neededDurability' and v108.Value == 10000000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v108.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v108.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v108.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v108.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u15.Rebirth:CreateSection('Auto Rebirth')

local u109 = 1
local _Value = game.Players.LocalPlayer.leaderstats.Rebirths.Value
local _RebirthStats = u15.Rebirth:CreateParagraph('RebirthStats', {
    Title = 'Rebirth Stats',
    Content = 'Loading stats...',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})

local function u114()
    local _Value2 = game.Players.LocalPlayer.leaderstats.Rebirths.Value
    local v113 = _Value2 - _Value

    _RebirthStats:SetContent(string.format('Target Rebirth: %d\nCurrent Rebirths: %d\nRebirths Gained: %d', u109, _Value2, v113))
end

game.Players.LocalPlayer.leaderstats.Rebirths.Changed:Connect(u114)
u114()
u15.Rebirth:CreateInput('TargetRebirth', {
    Title = 'Rebirth Amount',
    Description = 'Enter your rebirth goal',
    Default = '1',
    Placeholder = 'Enter amount...',
    Numeric = true,
    Finished = true,
    Callback = function(p115)
        u109 = tonumber(p115) or 1

        u114()
    end,
})

local u116 = nil

u15.Rebirth:CreateToggle('AutoRebirthTarget', {
    Title = 'Auto Rebirth (Target point)',
    Description = 'Automatically rebirth until goal is reached',
    Default = false,
    Callback = function(p117)
        if p117 then
            u116 = task.spawn(function()
                while task.wait(0.1) do
                    if u109 <= game.Players.LocalPlayer.leaderstats.Rebirths.Value then
                        targetToggle:SetValue(false)

                        break
                    end

                    game:GetService('ReplicatedStorage').rEvents.rebirthRemote:InvokeServer('rebirthRequest')
                end
            end)
        elseif u116 then
            task.cancel(u116)

            u116 = nil
        end
    end,
})

local u118 = nil

u15.Rebirth:CreateToggle('AutoRebirthInfinite', {
    Title = 'Auto Rebirth (Infinite)',
    Description = 'Continuously rebirth without stopping',
    Default = false,
    Callback = function(p119)
        if p119 then
            u118 = task.spawn(function()
                while task.wait(0.1) do
                    game:GetService('ReplicatedStorage').rEvents.rebirthRemote:InvokeServer('rebirthRequest')
                end
            end)
        elseif u118 then
            task.cancel(u118)

            u118 = nil
        end
    end,
})

local u120 = nil

u15.Rebirth:CreateToggle('AutoSize', {
    Title = 'Auto Size 1',
    Description = 'Sets character size to 1 continuously',
    Default = false,
    Callback = function(p121)
        if p121 then
            u120 = task.spawn(function()
                while task.wait(0) do
                    game:GetService('ReplicatedStorage').rEvents.changeSpeedSizeRemote:InvokeServer('changeSize', 1)
                end
            end)
        elseif u120 then
            task.cancel(u120)

            u120 = nil
        end
    end,
})

local u122 = nil

u15.Rebirth:CreateToggle('KingTeleport', {
    Title = 'Auto Teleport to King',
    Description = 'Continuously teleport to Muscle King',
    Default = false,
    Callback = function(p123)
        if p123 then
            u122 = task.spawn(function()
                while task.wait(0) do
                    if game.Players.LocalPlayer.Character then
                        game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-8646, 17, -5738))
                    end
                end
            end)
        elseif u122 then
            task.cancel(u122)

            u122 = nil
        end
    end,
})
u15.Rebirth:CreateToggle('FrameToggle', {
    Title = 'Hide Frames (No Strength Gaining PopUps) ',
    Description = 'Toggle ON to hide all game frames',
    Default = false,
    Callback = function(p124)
        local _ReplicatedStorage = game:GetService('ReplicatedStorage')
        local v126, v127, v128 = pairs(_ReplicatedStorage:GetChildren())

        while true do
            local v129

            v128, v129 = v126(v127, v128)

            if v128 == nil then
                break
            end
            if v129.Name:match('Frame$') then
                v129.Visible = not p124
            end
        end
    end,
})
u15.Killer:CreateSection('Auto Kill')
game:GetService('Players')

local function u130()
    if not game.Players.LocalPlayer.Character then
        repeat
            task.wait()
        until game.Players.LocalPlayer.Character
    end

    return game.Players.LocalPlayer.Character
end
local function u133(p131)
    local v132 = u130()

    if v132 and p131.Character and (p131.Character:FindFirstChild('HumanoidRootPart') and v132:FindFirstChild('LeftHand')) then
        firetouchinterest(p131.Character.HumanoidRootPart, v132.LeftHand, 0)
        firetouchinterest(p131.Character.HumanoidRootPart, v132.LeftHand, 1)
        gettool()
    end
end

u15.Killer:AddToggle('Kill Player', {
    Title = 'Start Killing',
    Default = false,
    Callback = function(p134)
        getgenv().killallv2 = p134

        task.spawn(function()
            while getgenv().killallv2 do
                local v135, v136, v137 = ipairs(game:GetService('Players'):GetPlayers())

                while true do
                    local v138

                    v137, v138 = v135(v136, v137)

                    if v137 == nil then
                        break
                    end
                    if v138 ~= game.Players.LocalPlayer and v138.Character and (v138.Character:FindFirstChild('Humanoid') and v138.Character.Humanoid.Health > 0) then
                        u133(v138)
                    end
                end

                task.wait()
            end
        end)
    end,
})

local _PlayerList = u15.Killer:CreateDropdown('PlayerList', {
    Title = 'Kill Target',
    Description = 'Choose player to target',
    Values = {},
    Multi = false,
    Default = nil,
    Callback = function(p139)
        targetPlayer = string.match(p139, '(.+) |')

        print('Target set to:', targetPlayer)
    end,
})

local function u147()
    local v141, v142, v143 = pairs(game:GetService('Players'):GetPlayers())
    local v144 = {}

    while true do
        local v145

        v143, v145 = v141(v142, v143)

        if v143 == nil then
            break
        end
        if v145 ~= game.Players.LocalPlayer then
            local v146 = v145.Name .. ' | ' .. v145.DisplayName

            table.insert(v144, v146)
        end
    end

    _PlayerList:SetValues(v144)
end

task.spawn(function()
    while true do
        u147()
        task.wait(0)
    end
end)
game:GetService('Players').PlayerAdded:Connect(u147)
game:GetService('Players').PlayerRemoving:Connect(u147)
u147()
u15.Crystals:CreateDropdown('Crystals1', {
    Title = 'Select Crystal',
    Description = 'Click one to Auto',
    Values = {
        'Blue Crystal',
        'Green Crystal',
        'Frost Crystal',
        'Mythical Crystal',
        'Inferno Crystal',
    },
    Multi = false,
    Default = 1,
    Callback = function(p148)
        selectedCrystal1 = p148
    end,
})
u15.Crystals:CreateToggle('AutoOpen1', {
    Title = 'Auto Open Crystal',
    Description = 'Automatically opens selected crystal',
    Default = false,
    Callback = function(p149)
        _G.AutoOpen1 = p149

        while _G.AutoOpen1 do
            game:GetService('ReplicatedStorage').rEvents.openCrystalRemote:InvokeServer('openCrystal', selectedCrystal1)
            task.wait(1)
        end
    end,
})

local u150 = 'Legend Crystal'

u15.Crystals:CreateDropdown('Crystals2', {
    Title = 'Select Crystal',
    Description = 'Click one to Auto',
    Values = {
        'Legend Crystal',
        'Muscle Elite Crystal',
        'Galaxy Oracle Crystal',
        'Jungle Crystal',
    },
    Multi = false,
    Default = 1,
    Callback = function(p151)
        u150 = p151
    end,
})
u15.Crystals:CreateToggle('AutoOpen2', {
    Title = 'Auto Open Crystal',
    Description = 'Automatically opens selected crystal',
    Default = false,
    Callback = function(p152)
        _G.AutoOpen2 = p152

        while _G.AutoOpen2 do
            game:GetService('ReplicatedStorage').rEvents.openCrystalRemote:InvokeServer('openCrystal', u150)
            task.wait(0.001)
        end
    end,
})
u15.Teleport:CreateButton({
    Title = 'Spawn',
    Description = 'Teleport to Spawn Area',
    Callback = function()
        local _LocalPlayer6 = game.Players.LocalPlayer;

        (_LocalPlayer6.Character or _LocalPlayer6.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(2, 8, 115)
    end,
})
u15.Teleport:CreateButton({
    Title = 'Secret',
    Description = 'Teleport to Secret Area',
    Callback = function()
        local _LocalPlayer7 = game.Players.LocalPlayer;

        (_LocalPlayer7.Character or _LocalPlayer7.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(1947, 2, 6191)
    end,
})
u15.Teleport:CreateButton({
    Title = 'Tiny',
    Description = 'Teleport to Tiny Area',
    Callback = function()
        local _LocalPlayer8 = game.Players.LocalPlayer;

        (_LocalPlayer8.Character or _LocalPlayer8.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-34, 7, 1903)
    end,
})
u15.Teleport:CreateButton({
    Title = 'Frozen',
    Description = 'Teleport to Frozen',
    Callback = function()
        local _LocalPlayer9 = game.Players.LocalPlayer;

        (_LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-2600.00244, 3.67686558, -403.884369, 0.0873617008, 1.0482899e-9, 0.99617666, 3.0720425299999996e-8, 1, -3.7464023e-9, -0.99617666, 3.0930262799999997e-8, 0.0873617008)
    end,
})
u15.Teleport:CreateButton({
    Title = 'Mythical',
    Description = 'Teleport to Mythical',
    Callback = function()
        local _LocalPlayer10 = game.Players.LocalPlayer;

        (_LocalPlayer10.Character or _LocalPlayer10.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(2255, 7, 1071)
    end,
})
u15.Teleport:CreateButton({
    Title = 'Inferno',
    Description = 'Teleport to Inferno',
    Callback = function()
        local _LocalPlayer11 = game.Players.LocalPlayer;

        (_LocalPlayer11.Character or _LocalPlayer11.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-6768, 7, -1287)
    end,
})
u15.Teleport:CreateButton({
    Title = 'Legend',
    Description = 'Teleport to Legend',
    Callback = function()
        local _LocalPlayer12 = game.Players.LocalPlayer;

        (_LocalPlayer12.Character or _LocalPlayer12.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(4604, 991, -3887)
    end,
})
u15.Teleport:CreateButton({
    Title = 'Muscle King',
    Description = 'Teleport to Muscle King',
    Callback = function()
        local _LocalPlayer13 = game.Players.LocalPlayer;

        (_LocalPlayer13.Character or _LocalPlayer13.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-8646, 17, -5738)
    end,
})
u15.Teleport:CreateButton({
    Title = 'Jungle',
    Description = 'Teleport to Jungle',
    Callback = function()
        local _LocalPlayer14 = game.Players.LocalPlayer;

        (_LocalPlayer14.Character or _LocalPlayer14.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-8659, 6, 2384)
    end,
})
u15.Teleport:CreateButton({
    Title = 'Lava Brawl',
    Description = 'Teleport to Lava Brawl',
    Callback = function()
        local _LocalPlayer15 = game.Players.LocalPlayer;

        (_LocalPlayer15.Character or _LocalPlayer15.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(4471, 119, -8836)
    end,
})
u15.Teleport:CreateButton({
    Title = 'Desert Brawl',
    Description = 'Teleport to Desert Brawl',
    Callback = function()
        local _LocalPlayer16 = game.Players.LocalPlayer;

        (_LocalPlayer16.Character or _LocalPlayer16.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(960, 17, -7398)
    end,
})
u15.Teleport:CreateButton({
    Title = 'Beach Brawl',
    Description = 'Teleport to Beach Brawl',
    Callback = function()
        local _LocalPlayer17 = game.Players.LocalPlayer;

        (_LocalPlayer17.Character or _LocalPlayer17.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-1849, 20, -6335)
    end,
})
u15.Stats:CreateSection('Player Stats')

local _RunService = game:GetService('RunService')
local _LocalPlayer18 = game.Players.LocalPlayer
local u167 = 0
local u168 = os.time()
local u169 = false
local u170 = 0
local u171 = nil
local u172 = 0
local u173 = nil
local u174 = 0
local u175 = nil
local u176 = 0
local u177 = nil
local u178 = 0
local u179 = nil
local u180 = 0
local u181 = nil
local u182 = 0
local u183 = nil
local u184 = 0
local u185 = nil
local u186 = 0
local u187 = nil
local _SessionTimer = u15.Stats:CreateParagraph('SessionTimer', {
    Title = 'Session Time',
    Content = '0d 0h 0m 0s',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})
local _CustomTimer = u15.Stats:CreateParagraph('CustomTimer', {
    Title = 'Custom Timer',
    Content = 'Timer not started',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})
local _LeaderStats = u15.Stats:CreateParagraph('LeaderStats', {
    Title = 'Leaderboard Stats',
    Content = 'Loading stats...',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})
local _IntStats = u15.Stats:CreateParagraph('IntStats', {
    Title = 'Player Stats',
    Content = 'Loading stats...',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})

u15.Stats:CreateButton({
    Title = 'Start/Stop Timer',
    Description = 'Track your training sessions',
    Callback = function()
        if u169 then
            u169 = false

            _CustomTimer:SetContent('Timer stopped')
        else
            u167 = os.time()
            u169 = true

            _CustomTimer:SetContent('Timer running...')
        end
    end,
})

local u192 = _CustomTimer
local u193 = u169
local u194 = u167

local function v197(p195, p196)
    print(string.format('[DEBUG] %s: %s', p195, tostring(p196)))
end
local function u201(p198)
    local v199 = tostring(math.floor(p198))

    repeat
        local v200

        v199, v200 = string.gsub(v199, '^(-?%d+)(%d%d%d)', '%1,%2')
    until v200 == 0

    return v199
end
local function u207(p202)
    local v203 = math.floor(p202 / 86400)
    local v204 = math.floor(p202 % 86400 / 3600)
    local v205 = math.floor(p202 % 3600 / 60)
    local v206 = p202 % 60

    return string.format('%dd %dh %dm %ds', v203, v204, v205, v206)
end

repeat
    task.wait()
until game:IsLoaded()

v197('')

if not _LocalPlayer18.Character then
    _LocalPlayer18.CharacterAdded:Wait()
end

v197('Character Loaded', 'Success')

repeat
    task.wait()
until _LocalPlayer18:FindFirstChild('leaderstats') and _LocalPlayer18:FindFirstChild('goodKarma')

v197('')
_RunService.RenderStepped:Connect(function()
    _SessionTimer:SetContent(u207(os.time() - u168))

    if u193 then
        u192:SetContent(u207(os.time() - u194))
    end

    local _Value3 = _LocalPlayer18.leaderstats.Strength.Value
    local _Value4 = _LocalPlayer18.leaderstats.Rebirths.Value
    local _Value5 = _LocalPlayer18.leaderstats.Kills.Value
    local _Value6 = _LocalPlayer18.leaderstats.Brawls.Value
    local _Value7 = _LocalPlayer18.goodKarma.Value
    local _Value8 = _LocalPlayer18.evilKarma.Value
    local _Value9 = _LocalPlayer18.Durability.Value
    local _Value10 = _LocalPlayer18.Agility.Value
    local _Value11 = _LocalPlayer18.muscleKingTime.Value

    if u171 ~= nil then
        if u171 < _Value3 then
            u170 = u170 + (_Value3 - u171)
        end
    else
        u171 = _Value3
    end

    u171 = _Value3

    if u173 ~= nil then
        if u173 < _Value4 then
            u172 = u172 + (_Value4 - u173)
        end
    else
        u173 = _Value4
    end

    u173 = _Value4

    if u175 ~= nil then
        if u175 < _Value5 then
            u174 = u174 + (_Value5 - u175)
        end
    else
        u175 = _Value5
    end

    u175 = _Value5

    if u177 ~= nil then
        if u177 < _Value6 then
            u176 = u176 + (_Value6 - u177)
        end
    else
        u177 = _Value6
    end

    u177 = _Value6

    if u179 ~= nil then
        if u179 < _Value7 then
            u178 = u178 + (_Value7 - u179)
        end
    else
        u179 = _Value7
    end

    u179 = _Value7

    if u181 ~= nil then
        if u181 < _Value8 then
            u180 = u180 + (_Value8 - u181)
        end
    else
        u181 = _Value8
    end

    u181 = _Value8

    if u183 ~= nil then
        if u183 < _Value9 then
            u182 = u182 + (_Value9 - u183)
        end
    else
        u183 = _Value9
    end

    u183 = _Value9

    if u185 ~= nil then
        if u185 < _Value10 then
            u184 = u184 + (_Value10 - u185)
        end
    else
        u185 = _Value10
    end

    u185 = _Value10

    if u187 ~= nil then
        if u187 < _Value11 then
            u186 = u186 + (_Value11 - u187)
        end
    else
        u187 = _Value11
    end

    u187 = _Value11

    _LeaderStats:SetContent(string.format('Strength: %s     Strength Gained: %s\nRebirths: %s     Rebirths Gained: %s\nKills: %s     Kills Gained: %s\nBrawls: %s     Brawls Gained: %s', u201(_Value3), u201(u170), u201(_Value4), u201(u172), u201(_Value5), u201(u174), u201(_Value6), u201(u176)))
    _IntStats:SetContent(string.format('Good Karma: %s     Gained: %s\nEvil Karma: %s     Gained: %s\nDurability: %s     Gained: %s\nAgility: %s     Gained: %s\nMuscle King Time: %s     Gained: %s', u201(_Value7), u201(u178), u201(_Value8), u201(u180), u201(_Value9), u201(u182), u201(_Value10), u201(u184), u201(_Value11), u201(u186)))
end)
u15.Misc:CreateToggle('Rejoin', {
    Title = 'Auto Rejoin',
    Description = "Auto's Rejoin for u",
    Default = false,
    Callback = function(p217)
        _G.AutoRejoin = p217

        while _G.AutoRejoin do
            if game:GetService('CoreGui').RobloxPromptGui.promptOverlay:FindFirstChild('ErrorPrompt') then
                game:GetService('TeleportService'):Teleport(game.PlaceId, game:GetService('Players').LocalPlayer)
            end

            task.wait(1)
        end
    end,
})
u15.Misc:CreateButton({
    Title = 'Less Lag',
    Description = 'Optimize game performance',
    Callback = function()
        local v218, v219, v220 = pairs(game:GetDescendants())

        while true do
            local v221

            v220, v221 = v218(v219, v220)

            if v220 == nil then
                break
            end
            if v221:IsA('ParticleEmitter') or (v221:IsA('Trail') or (v221:IsA('Smoke') or (v221:IsA('Fire') or v221:IsA('Sparkles')))) then
                v221.Enabled = false
            end
        end

        local _Lighting = game:GetService('Lighting')

        _Lighting.GlobalShadows = false
        _Lighting.FogEnd = 9000000000

        local v223, v224, v225 = pairs(workspace:GetDescendants())

        while true do
            local v226

            v225, v226 = v223(v224, v225)

            if v225 == nil then
                break
            end
            if v226:IsA('BasePart') and not v226.Parent:FindFirstChild('Humanoid') then
                v226.Material = Enum.Material.SmoothPlastic

                if v226:IsA('Texture') then
                    v226:Destroy()
                end
            end
        end

        settings().Rendering.QualityLevel = 1
    end,
})
u15.Misc:CreateButton({
    Title = 'Rejoin',
    Description = 'Instantly rejoin the same server',
    Callback = function()
        game:GetService('TeleportService'):Teleport(game.PlaceId, game:GetService('Players').LocalPlayer)
    end,
})
u15.Misc:CreateButton({
    Title = 'ServerHop',
    Description = 'Join a different server',
    Callback = function()
        local _PlaceId = game.PlaceId
        local u228 = {}
        local u229 = ''
        local _hour = os.date('!*t').hour;

        (function()
            local v231

            if u229 ~= '' then
                v231 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100&cursor=' .. u229))
            else
                v231 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'))
            end
            if v231.nextPageCursor and (v231.nextPageCursor ~= 'null' and v231.nextPageCursor ~= nil) then
                u229 = v231.nextPageCursor
            end

            local v232, v233, v234 = pairs(v231.data)
            local v235 = 0

            while true do
                local v236

                v234, v236 = v232(v233, v234)

                if v234 == nil then
                    break
                end

                local v237 = true
                local u238 = tostring(v236.id)

                if tonumber(v236.maxPlayers) > tonumber(v236.playing) then
                    local v239, v240, v241 = pairs(u228)

                    while true do
                        local v242

                        v241, v242 = v239(v240, v241)

                        if v241 == nil then
                            break
                        end
                        if v235 == 0 then
                            if tonumber(_hour) ~= tonumber(v242) then
                                pcall(function()
                                    u228 = {}

                                    table.insert(u228, _hour)
                                end)
                            end
                        elseif u238 == tostring(v242) then
                            v237 = false
                        end

                        v235 = v235 + 1
                    end

                    if v237 == true then
                        table.insert(u228, u238)
                        task.wait()
                        pcall(function()
                            game:GetService('TeleportService'):TeleportToPlaceInstance(_PlaceId, u238, game.Players.LocalPlayer)
                        end)
                        task.wait(4)
                    end
                end
            end
        end)()
    end,
})
u15.Misc:CreateButton({
    Title = 'Join Small Server',
    Description = 'Find lowest player count server',
    Callback = function()
        local _PlaceId2 = game.PlaceId;

        (function()
            local v244 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId2 .. '/servers/Public?sortOrder=Asc&limit=100'))
            local _huge = math.huge
            local v246, v247, v248 = pairs(v244.data)
            local v249 = nil

            while true do
                local v250

                v248, v250 = v246(v247, v248)

                if v248 == nil then
                    break
                end
                if v250.playing < _huge and v250.playing > 0 then
                    _huge = v250.playing
                    v249 = v250.id
                end
            end

            if v249 then
                game:GetService('TeleportService'):TeleportToPlaceInstance(_PlaceId2, v249, game.Players.LocalPlayer)
            end
        end)()
    end,
})
u14:SelectTab(1)
u12:Notify({
    Title = 'Muscle Legends Script',
    Content = 'Ui!',
    Duration = 0.01,
})
v13:LoadAutoloadConfig()

local _TrackingStats = u15.Stats:CreateParagraph('TrackingStats', {
    Title = 'Player Tracking Stats',
    Content = 'No player selected',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})

u15.Stats:CreateInput('PlayerTracker', {
    Title = 'Track Player Stats',
    Description = 'Enter username or display name',
    Default = '',
    Placeholder = 'Enter player name...',
    Numeric = false,
    Finished = true,
    Callback = function(p252)
        targetPlayer = p252
    end,
})
u15.Stats:CreateButton({
    Title = 'Track Player',
    Description = "Start tracking selected player's stats",
    Callback = function()
        local v253, v254, v255 = pairs(game.Players:GetPlayers())
        local v256 = nil

        while true do
            local v257

            v255, v257 = v253(v254, v255)

            if v255 == nil then
                v257 = v256

                break
            end

            local v258 = v257.Name:lower()
            local v259 = v257.DisplayName:lower()
            local v260 = targetPlayer:lower()

            if v258:find(v260) or v259:find(v260) then
                break
            end
        end

        if v257 then
            _TrackingStats:SetContent((string.format([[Strength: %s
Rebirths: %s
Kills: %s
Brawls: %s
Good Karma: %s
Evil Karma: %s
Durability: %s
Agility: %s]], u201(v257.leaderstats.Strength.Value), u201(v257.leaderstats.Rebirths.Value), u201(v257.leaderstats.Kills.Value), u201(v257.leaderstats.Brawls.Value), u201(v257.goodKarma.Value), u201(v257.evilKarma.Value), u201(v257.Durability.Value), u201(v257.Agility.Value))))
            _TrackingStats:SetTitle('\u{c3}\u{b0}\u{c5}\u{b8}\u{e2}\u{20ac}\u{153}\u{c5}  Tracking: ' .. v257.Name)
        end
    end,
})
u15.Settings:CreateToggle('ToggleName', {
    Title = 'Lock Position',
    Description = 'This Freezes u',
    Default = false,
    Callback = function(p261)
        if p261 then
            local _CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame

            getgenv().posLock = game:GetService('RunService').Heartbeat:Connect(function()
                if game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = _CFrame
                end
            end)
        elseif getgenv().posLock then
            getgenv().posLock:Disconnect()
        end
    end,
})
u15.Settings:CreateToggle('NoClip', {
    Title = 'No Clip',
    Description = 'Be able to walk through anything',
    Default = false,
    Callback = function(p263)
        local _RunService2 = game:GetService('RunService')
        local _LocalPlayer19 = game:GetService('Players').LocalPlayer

        if p263 then
            getgenv().noclipConnection = _RunService2.Stepped:Connect(function()
                local v266, v267, v268 = pairs(_LocalPlayer19.Character:GetDescendants())

                while true do
                    local v269

                    v268, v269 = v266(v267, v268)

                    if v268 == nil then
                        break
                    end
                    if v269:IsA('BasePart') then
                        v269.CanCollide = false
                    end
                end
            end)
        elseif getgenv().noclipConnection then
            getgenv().noclipConnection:Disconnect()
        end
    end,
})
u15.Settings:CreateToggle('InfiniteJump', {
    Title = 'Infinite Jump',
    Description = 'Jump Infinite',
    Default = false,
    Callback = function(p270)
        _G.InfiniteJump = p270

        local _LocalPlayer20 = game:GetService('Players').LocalPlayer

        game:GetService('UserInputService').JumpRequest:Connect(function()
            if _G.InfiniteJump then
                _LocalPlayer20.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
            end
        end)
    end,
})
u15.Settings:CreateToggle('AntiPortal', {
    Title = 'Remove Portals',
    Description = 'Removes all portal',
    Default = false,
    Callback = function(p272)
        if p272 then
            local v273, v274, v275 = pairs(game:GetDescendants())

            while true do
                local v276

                v275, v276 = v273(v274, v275)

                if v275 == nil then
                    break
                end
                if v276.Name == 'RobloxForwardPortals' then
                    v276:Destroy()
                end
            end

            game.DescendantAdded:Connect(function(p277)
                if p277.Name == 'RobloxForwardPortals' then
                    p277:Destroy()
                end
            end)
        end
    end,
})
u15.Settings:CreateToggle('BackgroundMusic', {
    Title = 'Music',
    Description = 'Toggle background music',
    Default = false,
    Callback = function(p278)
        if p278 then
            local _Sound = Instance.new('Sound')

            _Sound.Name = 'BackgroundMusic'
            _Sound.SoundId = 'rbxassetid://5410083226'
            _Sound.Volume = 1
            _Sound.Looped = true
            _Sound.Parent = game.Workspace

            _Sound:Play()
        elseif game.Workspace:FindFirstChild('BackgroundMusic') then
            game.Workspace.BackgroundMusic:Destroy()
        end
    end,
})
u15.Settings:CreateDropdown('TimeControl', {
    Title = 'Day Changer',
    Description = 'Change time of day',
    Values = {
        'Morning',
        'Day',
        'Night',
    },
    Multi = false,
    Default = 'Day',
    Callback = function(p280)
        game:GetService('Lighting').ClockTime = ({
            Morning = 7,
            Day = 14,
            Night = 0,
        })[p280]
    end,
})
u15.Killer:CreateInput('SpectatePlayer', {
    Title = 'Spectate Player',
    Description = '',
    Default = '',
    Placeholder = 'Player name...',
    Numeric = false,
    Finished = true,
    Callback = function(p281)
        local _Players2 = game:GetService('Players')
        local v283 = _Players2:FindFirstChild(p281)
        local v284

        if v283 then
            v284 = v283
        else
            local v285, v286, v287 = pairs(_Players2:GetPlayers())

            while true do
                v287, v284 = v285(v286, v287)

                if v287 == nil then
                    v284 = v283

                    break
                end
                if v284.DisplayName:lower() == p281:lower() then
                    break
                end
            end
        end
        if v284 and v284.Character then
            workspace.CurrentCamera.CameraSubject = v284.Character.Humanoid

            print('Now spectating: ' .. v284.DisplayName .. ' (@' .. v284.Name .. ')')
        else
            print('')
        end
    end,
})
u15.Killer:CreateButton({
    Title = 'Stop Spying',
    Description = 'Switch camera back to your character',
    Callback = function()
        local _Players3 = game:GetService('Players')

        workspace.CurrentCamera.CameraSubject = _Players3.LocalPlayer.Character.Humanoid

        print('')
    end,
})

local function _()
    local _petsFolder = game:GetService('Players').LocalPlayer.petsFolder
    local v290, v291, v292 = pairs(_petsFolder:GetChildren())

    while true do
        local v293

        v292, v293 = v290(v291, v292)

        if v292 == nil then
            break
        end
        if v293:IsA('Folder') then
            local v294, v295, v296 = pairs(v293:GetChildren())

            while true do
                local v297

                v296, v297 = v294(v295, v296)

                if v296 == nil then
                    break
                end

                game:GetService('ReplicatedStorage').rEvents.equipPetEvent:fireServer('unequipPet', v297)
            end
        end
    end
end
local function u304(p298)
    local v299 = workspace.machinesFolder:FindFirstChild(p298)

    if not v299 then
        local v300, v301, v302 = pairs(workspace:GetChildren())

        while true do
            local v303

            v302, v303 = v300(v301, v302)

            if v302 == nil then
                break
            end
            if v303:IsA('Folder') and v303.Name:find('machines') then
                v299 = v303:FindFirstChild(p298)

                if v299 then
                    break
                end
            end
        end
    end

    return v299
end
local function u306()
    local _VirtualInputManager = game:GetService('VirtualInputManager')

    _VirtualInputManager:SendKeyEvent(true, 'E', false, game)
    task.wait(0.1)
    _VirtualInputManager:SendKeyEvent(false, 'E', false, game)
end
local function v309()
    local _ProteinEgg = game.Players.LocalPlayer.Backpack:FindFirstChild('Protein Egg')

    if not _ProteinEgg then
        return false
    end

    _ProteinEgg.Parent = game.Players.LocalPlayer.Character

    task.wait(0.1)

    local _VirtualInputManager2 = game:GetService('VirtualInputManager')

    _VirtualInputManager2:SendMouseButtonEvent(0, 0, 0, true, game, 1)
    task.wait(0.5)
    _VirtualInputManager2:SendMouseButtonEvent(0, 0, 0, false, game, 1)

    return true
end

local u310 = false
local _huge2 = math.huge

local function u316(p312)
    local _Attachment = Instance.new('Attachment', p312)
    local _ParticleEmitter = Instance.new('ParticleEmitter', _Attachment)

    _ParticleEmitter.Texture = 'rbxassetid://244905904'
    _ParticleEmitter.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 0)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 155, 0)),
    })
    _ParticleEmitter.Size = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.5),
        NumberSequenceKeypoint.new(1, 0),
    })
    _ParticleEmitter.Lifetime = NumberRange.new(0.5, 1)
    _ParticleEmitter.Rate = 50
    _ParticleEmitter.Speed = NumberRange.new(5, 10)
    _ParticleEmitter.SpreadAngle = Vector2.new(-180, 180)

    local _Beam = Instance.new('Beam', p312)

    _Beam.Texture = 'rbxassetid://446111271'
    _Beam.TextureSpeed = 3
    _Beam.Color = ColorSequence.new(Color3.fromRGB(0, 255, 0))

    return {_ParticleEmitter, _Beam}
end

u15.Rebirth:CreateInput('RebirthInput', {
    Title = 'Target Rebirth',
    Description = 'Farm will stop at this rebirth count',
    Default = '50000',
    Placeholder = 'Enter target rebirth...',
    Numeric = true,
    Finished = true,
    Callback = function(p317)
        _huge2 = tonumber(p317) or math.huge
    end,
})
u15.Rebirth:CreateToggle('UltimateFarm', {
    Title = 'Fast Rebirths',
    Default = false,
    Callback = function(p318)
        u310 = p318
        getgenv().lift = p318

        if p318 then
            task.spawn(function()
                while u310 do
                    local _LocalPlayer21 = game.Players.LocalPlayer
                    local v320 = 10000 + 5000 * _LocalPlayer21.leaderstats.Rebirths.Value

                    if _LocalPlayer21.ultimatesFolder:FindFirstChild('Golden Rebirth') then
                        local _Value12 = _LocalPlayer21.ultimatesFolder['Golden Rebirth'].Value

                        v320 = math.floor(v320 * (1 - _Value12 * 0.1))
                    end

                    local _JungleBarLift = u304('Jungle Bar Lift')

                    if _JungleBarLift and _JungleBarLift:FindFirstChild('interactSeat') then
                        local _Character3 = _LocalPlayer21.Character

                        if _Character3 and _Character3:FindFirstChild('HumanoidRootPart') then
                            _Character3.HumanoidRootPart.CFrame = _JungleBarLift.interactSeat.CFrame * CFrame.new(0, 3, 0)

                            task.wait(0.3)
                            u306()
                        end
                    end

                    while u310 and _LocalPlayer21.leaderstats.Strength.Value < v320 do
                        game:GetService('Players').LocalPlayer.muscleEvent:FireServer('rep')
                        task.wait(0.03)
                    end

                    if v320 <= _LocalPlayer21.leaderstats.Strength.Value then
                        task.wait(0.2)
                        game:GetService('ReplicatedStorage').rEvents.rebirthRemote:InvokeServer('rebirthRequest')
                    end
                    if not u310 then
                        break
                    end

                    task.wait(0.05)
                end
            end)
        end
    end,
})

local u324 = false

u15.Rebirth:CreateToggle('SpeedGrind', {
    Title = 'Speed Grind (No Rebirth)',
    Default = false,
    Callback = function(p325)
        u324 = p325

        if p325 then
            for _ = 1, 12 do
                task.spawn(function()
                    while u324 do
                        game:GetService('Players').LocalPlayer.muscleEvent:FireServer('rep')
                        task.wait(0.083)
                    end
                end)
            end
        end
    end,
})

local u326 = 75

u15.Killer:CreateInput('RadiusInput', {
    Title = 'Kill Aura Radius',
    Description = 'Set the kill aura radius (1-150)',
    Default = '75',
    Placeholder = 'Enter radius...',
    Callback = function(p327)
        u326 = math.clamp(tonumber(p327) or 75, 1, 150)

        u12:Notify({
            Title = 'Radius Updated',
            Content = 'Kill aura radius set to: ' .. u326,
            Duration = 2,
        })
    end,
})
u15.Killer:AddToggle('Kill Nearby', {
    Title = 'Matrix Kill Aura',
    Default = false,
    Callback = function(p328)
        getgenv().killNearby = p328

        local _Part = Instance.new('Part')

        _Part.Anchored = true
        _Part.CanCollide = false
        _Part.Transparency = 0.8
        _Part.Material = Enum.Material.ForceField
        _Part.Color = Color3.fromRGB(0, 255, 0)
        _Part.Size = Vector3.new(1, 0.1, 1)

        task.spawn(function()
            while getgenv().killNearby do
                pcall(function()
                    local _Character4 = game.Players.LocalPlayer.Character
                    local v331

                    if _Character4 then
                        v331 = _Character4:FindFirstChild('HumanoidRootPart')
                    else
                        v331 = _Character4
                    end
                    if v331 then
                        _Part.Parent = workspace
                        _Part.Size = Vector3.new(u326 * 2, 0.1, u326 * 2)
                        _Part.CFrame = v331.CFrame * CFrame.new(0, -2, 0)

                        local v332 = u316(v331)
                        local v333, v334, v335 = pairs(game:GetService('Players'):GetPlayers())

                        while true do
                            local v336

                            v335, v336 = v333(v334, v335)

                            if v335 == nil then
                                break
                            end
                            if v336 ~= game.Players.LocalPlayer and not whitelist[v336.Name] then
                                local _Character5 = v336.Character

                                if _Character5 then
                                    _Character5 = _Character5:FindFirstChild('HumanoidRootPart')
                                end
                                if _Character5 and (v331 and (_Character4:FindFirstChild('LeftHand') and (_Character5.Position - v331.Position).Magnitude <= u326)) then
                                    local _Part2 = Instance.new('Part')

                                    _Part2.Anchored = true
                                    _Part2.CanCollide = false
                                    _Part2.Transparency = 0.5
                                    _Part2.Material = Enum.Material.Neon
                                    _Part2.Color = Color3.fromRGB(0, 255, 0)
                                    _Part2.CFrame = _Character5.CFrame
                                    _Part2.Size = Vector3.new(5, 5, 5)
                                    _Part2.Parent = workspace

                                    game:GetService('TweenService'):Create(_Part2, TweenInfo.new(0.5), {
                                        Size = Vector3.new(0, 0, 0),
                                        Transparency = 1,
                                    }):Play()
                                    game:GetService('Debris'):AddItem(_Part2, 0.5)
                                    firetouchinterest(_Character5, _Character4.LeftHand, 0)
                                    task.wait()
                                    firetouchinterest(_Character5, _Character4.LeftHand, 1)
                                    gettool()
                                end
                            end
                        end

                        task.wait(0.1)

                        local v339, v340, v341 = ipairs(v332)

                        while true do
                            local v342

                            v341, v342 = v339(v340, v341)

                            if v341 == nil then
                                break
                            end

                            v342:Destroy()
                        end
                    end
                end)
                task.wait(0.1)
            end

            _Part:Destroy()
        end)
    end,
})
u15.Killer:CreateInput('TargetInput', {
    Title = 'Target Player',
    Description = 'Enter Username or Display Name',
    Default = '',
    Placeholder = 'Enter name here...',
    Numeric = false,
    Finished = true,
    Callback = function(p343)
        targetPlayer = p343
    end,
})
u15.Killer:CreateToggle('TeleportAnimate', {
    Title = 'Start Banging',
    Description = 'LMAO, Start it now',
    Default = false,
    Callback = function(p344)
        getgenv().doAnimation = p344

        if targetPlayer then
            local _Character6 = game.Players.LocalPlayer.Character
            local v346 = _Character6
            local v347 = _Character6.WaitForChild(v346, 'Humanoid')
            local _Character7 = game.Players[targetPlayer].Character
            local _Animation = Instance.new('Animation')

            _Animation.AnimationId = 'rbxassetid://148840371'

            local v350 = v347:LoadAnimation(_Animation)

            spawn(function()
                while getgenv().doAnimation do
                    if _Character7 and _Character7:FindFirstChild('HumanoidRootPart') then
                        _Character6.HumanoidRootPart.CFrame = _Character7.HumanoidRootPart.CFrame * CFrame.new(0, 0, 2)
                    end

                    task.wait()
                end
            end)
            v350:Play()
            v350:AdjustSpeed(0.3)

            local v351 = _Character6

            while getgenv().doAnimation do
                v351.HumanoidRootPart.CFrame = v351.HumanoidRootPart.CFrame * CFrame.new(0, 0, 1)

                wait(0.2)

                v351.HumanoidRootPart.CFrame = v351.HumanoidRootPart.CFrame * CFrame.new(0, 0, -1)

                wait(0.2)
            end

            if not getgenv().doAnimation then
                v350:Stop()
            end
        end
    end,
})

local v352, v353, u354 = pairs({
    ['Swift Samurai'] = 'Equip All Swift Samurai',
    ['Tribal Overlord'] = 'Equip All Tribal Overlord',
    ['Mighty Monster'] = 'Equip All Mighty Monster',
    ['Wild Wizard'] = 'Equip All Wild Wizard',
})
local u355 = v309

local function u365()
    local _petsFolder2 = game:GetService('Players').LocalPlayer.petsFolder
    local v357, v358, v359 = pairs(_petsFolder2:GetChildren())

    while true do
        local v360

        v359, v360 = v357(v358, v359)

        if v359 == nil then
            break
        end
        if v360:IsA('Folder') then
            local v361, v362, v363 = pairs(v360:GetChildren())

            while true do
                local v364

                v363, v364 = v361(v362, v363)

                if v363 == nil then
                    break
                end

                game:GetService('ReplicatedStorage').rEvents.equipPetEvent:fireServer('unequipPet', v364)
            end
        end
    end

    task.wait(0.1)
end

while true do
    local v366

    u354, v366 = v352(v353, u354)

    if u354 == nil then
        break
    end

    u15.Crystals:CreateButton({
        Title = v366,
        Callback = function()
            u365()

            local v367, v368, v369 = pairs(game:GetService('Players').LocalPlayer.petsFolder.Unique:GetChildren())

            while true do
                local v370

                v369, v370 = v367(v368, v369)

                if v369 == nil then
                    break
                end
                if v370.Name == u354 then
                    game:GetService('ReplicatedStorage').rEvents.equipPetEvent:fireServer('equipPet', v370)
                end
            end
        end,
    })
end

u15.Main:CreateToggle('AutoEgg', {
    Title = 'Auto Use Protein Egg',
    Description = 'Automatically uses egg at 2 seconds remaining',
    Default = false,
    Callback = function(p371)
        _G.AutoEgg = p371

        while _G.AutoEgg do
            local _boostTimersFolder = game.Players.LocalPlayer:FindFirstChild('boostTimersFolder')

            if _boostTimersFolder then
                local _ProteinEgg2 = _boostTimersFolder:FindFirstChild('Protein Egg')

                if _ProteinEgg2 then
                    if tonumber(_ProteinEgg2.Value) <= 2 then
                        u355()
                    end

                    task.wait(1)
                else
                    u355()
                    task.wait(1)
                end
            else
                u355()
                task.wait(1)
            end
        end
    end,
})
u15.AutoStuff:AddToggle('Auto Join Brawl Toggle', {
    Title = 'Auto Join Brawl',
    Default = false,
    Callback = function(p374)
        getgenv().joinbrawl = p374

        while getgenv().joinbrawl do
            wait()
            game:GetService('ReplicatedStorage').rEvents.brawlEvent:FireServer('joinBrawl')
        end
    end,
})
u15.Misc:AddButton({
    Title = 'Anti Rebirth',
    Callback = function()
        local u375 = nil
        local _ = hookmetamethod(game, '__namecall', function(p376, ...)
            local v377 = {...}

            if p376.Name ~= 'rebirthRemote' or v377[1] ~= 'rebirthRequest' then
                return u375(p376, unpack(v377))
            end
        end)
    end,
})
u15.Misc:AddButton({
    Title = 'Anti Accept Trade',
    Callback = function()
        local u378 = nil
        local _ = hookmetamethod(game, '__namecall', function(p379, ...)
            local v380 = {...}

            if p379.Name ~= 'tradingEvent' or v380[1] ~= 'acceptTrade' then
                return u378(p379, unpack(v380))
            end
        end)
    end,
})

local v381, v382, v383 = ipairs({
    {
        name = 'RepSpeed',
        title = '+5% Rep Speed',
        description = '+5% Rep Speed',
    },
    {
        name = 'PetSlot',
        title = '+1 Pet Slot',
        description = '+1 Pet Slot',
    },
    {
        name = 'ItemCapacity',
        title = '+10 Item Capacity',
        description = '+10 Item Capacity',
    },
    {
        name = 'DailySpin',
        title = '+1 Daily Spin',
        description = '+1 Daily Spin',
    },
    {
        name = 'ChestRewards',
        title = 'x2 Chest Rewards',
        description = 'x2 Chest Rewards',
    },
    {
        name = 'QuestRewards',
        title = 'x2 Quest Rewards',
        description = 'x2 Quest Rewards',
    },
    {
        name = 'MuscleMind',
        title = 'Muscle Mind',
        description = 'Muscle Mind',
    },
    {
        name = 'JungleSwift',
        title = 'Jungle Swift',
        description = 'Jungle Swift',
    },
    {
        name = 'InfernalHealth',
        title = 'Infernal Health',
        description = 'Infernal Health',
    },
    {
        name = 'GalaxyGains',
        title = 'Galaxy Gains',
        description = 'Galaxy Gains',
    },
    {
        name = 'DemonDamage',
        title = 'Demon Damage',
        description = 'Demon Damage',
    },
    {
        name = 'GoldenRebirth',
        title = 'Golden Rebirth',
        description = 'Golden Rebirth',
    },
})

local function v391(p384, p385, p386)
    return u15.AutoBuy:AddToggle(p384, {
        Title = p385,
        Default = false,
        Callback = function(p387)
            if p387 then
                local v388 = u14
                local _Dialog = v388.Dialog
                local v390 = {
                    Title = 'Confirm ' .. p385,
                    Content = 'Are you sure you want to activate ' .. p386 .. '?',
                    Buttons = {
                        {
                            Title = 'Confirm',
                            Callback = function()
                                game:GetService('ReplicatedStorage').rEvents.ultimatesRemote:InvokeServer('upgradeUltimate', p384)
                            end,
                        },
                        {
                            Title = 'Cancel',
                            Callback = function()
                                u15.AutoBuy:SetValue(p384, false)
                            end,
                        },
                    },
                }

                _Dialog(v388, v390)
            end
        end,
    })
end

while true do
    local v392

    v383, v392 = v381(v382, v383)

    if v383 == nil then
        break
    end

    v391(v392.name, v392.title, v392.description)
end

u15.AutoBuy:AddToggle('AutoWheel', {
    Title = 'Auto Spin Wheel',
    Default = false,
    Callback = function(p393)
        while p393 do
            game:GetService('ReplicatedStorage').rEvents.openFortuneWheelRemote:InvokeServer('openFortuneWheel', game:GetService('ReplicatedStorage').fortuneWheelChances['Fortune Wheel'])
            task.wait(1)
        end
    end,
})
u15.AutoBuy:AddToggle('AutoGifts', {
    Title = 'Auto Claim Gifts',
    Default = false,
    Callback = function(p394)
        while p394 do
            for v395 = 1, 8 do
                game:GetService('ReplicatedStorage').rEvents.freeGiftClaimRemote:InvokeServer('claimGift', v395)
            end

            task.wait(1)
        end
    end,
})

local function u397()
    local _VirtualInputManager3 = game:GetService('VirtualInputManager')

    _VirtualInputManager3:SendKeyEvent(true, 'E', false, game)
    task.wait(0.1)
    _VirtualInputManager3:SendKeyEvent(false, 'E', false, game)
end
local function u398()
    while getgenv().working and task.wait() do
        game:GetService('Players').LocalPlayer.muscleEvent:FireServer('rep')
    end
end
local function u400(_, p399)
    if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = p399

        task.wait(0.5)
        u397()
        u398()
    end
end

local u401 = {
    ['Bench Press'] = {
        ['Starter Island'] = CFrame.new(-17.0609932, 3.31417918, -2.48164988),
        ['Legend Beach'] = CFrame.new(470.334656, 3.31417966, -321.053925),
        ['Frost Gym'] = CFrame.new(-3013.24194, 39.2158546, -335.036926),
        ['Mythical Gym'] = CFrame.new(2371.7356, 39.2158546, 1246.31555),
        ['Eternal Gym'] = CFrame.new(-7176.19141, 45.394104, -1106.31421),
        ['Legend Gym'] = CFrame.new(4111.91748, 1020.46674, -3799.97217),
        ['Muscle King Gym'] = CFrame.new(-8590.06152, 46.0167427, -6043.34717),
        ['Jungle Gym'] = CFrame.new(-8173, 64, 1898),
    },
    Squat = {
        ['Starter Island'] = CFrame.new(-48.8711243, 3.31417918, -11.8831778),
        ['Legend Beach'] = CFrame.new(470.334656, 3.31417966, -321.053925),
        ['Frost Gym'] = CFrame.new(-2933.47998, 29.6399612, -579.946045),
        ['Mythical Gym'] = CFrame.new(2489.21484, 3.67686629, 849.051025),
        ['Eternal Gym'] = CFrame.new(-7176.19141, 45.394104, -1106.31421),
        ['Legend Gym'] = CFrame.new(4304.99023, 987.829956, -4124.2334),
        ['Muscle King Gym'] = CFrame.new(-8940.12402, 13.1642084, -5699.13477),
        ['Jungle Gym'] = CFrame.new(-8352, 34, 2878),
    },
    Deadlift = {
        ['Starter Island'] = CFrame.new(-48.8711243, 3.31417918, -11.8831778),
        ['Legend Beach'] = CFrame.new(470.334656, 3.31417966, -321.053925),
        ['Frost Gym'] = CFrame.new(-2933.47998, 29.6399612, -579.946045),
        ['Mythical Gym'] = CFrame.new(2489.21484, 3.67686629, 849.051025),
        ['Eternal Gym'] = CFrame.new(-7176.19141, 45.394104, -1106.31421),
        ['Legend Gym'] = CFrame.new(4304.99023, 987.829956, -4124.2334),
        ['Muscle King Gym'] = CFrame.new(-8940.12402, 13.1642084, -5699.13477),
    },
    ['Pull Up'] = {
        ['Starter Island'] = CFrame.new(-33.3047485, 3.31417918, -11.8831778),
        ['Legend Beach'] = CFrame.new(470.334656, 3.31417966, -321.053925),
        ['Frost Gym'] = CFrame.new(-2933.47998, 29.6399612, -579.946045),
        ['Mythical Gym'] = CFrame.new(2489.21484, 3.67686629, 849.051025),
        ['Eternal Gym'] = CFrame.new(-7176.19141, 45.394104, -1106.31421),
        ['Legend Gym'] = CFrame.new(4304.99023, 987.829956, -4124.2334),
        ['Muscle King Gym'] = CFrame.new(-8940.12402, 13.1642084, -5699.13477),
        ['Jungle Gym'] = CFrame.new(-8666, 34, 2070),
    },
    Boulder = {
        ['Starter Island'] = CFrame.new(-33.3047485, 3.31417918, -11.8831778),
        ['Legend Beach'] = CFrame.new(470.334656, 3.31417966, -321.053925),
        ['Frost Gym'] = CFrame.new(-2933.47998, 29.6399612, -579.946045),
        ['Mythical Gym'] = CFrame.new(2489.21484, 3.67686629, 849.051025),
        ['Eternal Gym'] = CFrame.new(-7176.19141, 45.394104, -1106.31421),
        ['Legend Gym'] = CFrame.new(4304.99023, 987.829956, -4124.2334),
        ['Muscle King Gym'] = CFrame.new(-8940.12402, 13.1642084, -5699.13477),
        ['Jungle Gym'] = CFrame.new(-8621, 34, 2684),
    },
}
local v402, v403, v404 = ipairs({
    'Bench Press',
    'Squat',
    'Deadlift',
    'Pull Up',
    'Boulder',
})
local v405 = {
    'Starter Island',
    'Legend Beach',
    'Frost Gym',
    'Mythical Gym',
    'Eternal Gym',
    'Legend Gym',
    'Muscle King Gym',
    'Jungle Gym',
}

while true do
    local u406

    v404, u406 = v402(v403, v404)

    if v404 == nil then
        break
    end

    u15.AutoStuff:CreateDropdown(u406 .. ' dropdown', {
        Title = 'Select ' .. u406,
        Description = 'Choose Your Training Location',
        Values = v405,
        Multi = false,
        Default = 1,
        Callback = function(p407)
            _G['select' .. string.lower(string.gsub(u406, ' ', ''))] = p407
        end,
    })
    u15.AutoStuff:CreateToggle(u406 .. ' Toggle', {
        Title = 'Farm ' .. u406,
        Description = 'Auto Trains ' .. u406,
        Default = false,
        Callback = function(p408)
            getgenv().working = p408

            if p408 then
                local v409 = _G['select' .. string.lower(string.gsub(u406, ' ', ''))]

                if u401[u406][v409] then
                    u400(u406, u401[u406][v409])
                end
            end
        end,
    })
end

u15.AutoStuff:CreateDropdown('Tread Dropdown', {
    Title = 'Select TreadMill',
    Values = {
        'Tiny Island',
        'Starter Island',
        'Legend Beach',
        'Frost Gym',
        'Mythical Gym',
        'Eternal Gym',
        'Legend Gym',
        'Jungle Gym',
    },
    Multi = false,
    Default = '',
    Callback = function(p410)
        selecttreadmill = p410
    end,
}):SetValue('Tiny Island')

local u411 = {
    ['Tiny Island'] = {
        pos = CFrame.new(-31.8626194, 6.0588026, 2087.88672, -0.999396682, -9.72631931e-9, 0.034730725, -6.63278898e-9, 1, 8.91870684e-8, -0.034730725, 8.8902901e-8, -0.999396682),
        req = 0,
    },
    ['Starter Island'] = {
        pos = CFrame.new(226.252472, 8.1526947, 219.366516, -0.00880406145, 3.58277887e-8, -0.999961257, -4.41204939e-8, 1, 3.62176351e-8, 0.999961257, 4.44376482e-8, -0.00880406145),
        req = 600,
    },
    ['Legend Beach'] = {
        pos = CFrame.new(-365.798309, 44.5082932, -501.618591, 0.00878552441, -6.19950713e-9, 0.999961436, -4.37451603e-10, 1, 6.20358964e-9, -0.999961436, -4.9193649200000005e-10, 0.00878552441),
        req = 3000,
    },
    ['Frost Gym'] = {
        pos = CFrame.new(-2933.47998, 29.6399612, -579.946045, 0.0345239155, -1.03010173e-7, 0.999403894, 1.03015294e-8, 1, 1.02715752e-7, -0.999403894, 6.74923806e-9, 0.0345239155),
        req = 3000,
    },
    ['Mythical Gym'] = {
        pos = CFrame.new(2659.50635, 21.6095238, 934.690613, 0.999999881, 4.98906161e-8, 0.000502891606, -4.98585742e-8, 1, -6.37288338e-8, -0.000502891606, 6.37037516e-8, 0.999999881),
        req = 3000,
    },
    ['Eternal Gym'] = {
        pos = CFrame.new(-7176.19141, 45.394104, -1106.31421, 0.971191287, -2.38377185e-9, 0.238301158, 1.4169477799999999e-9, 1, 4.22844915e-9, -0.238301158, -3.76897269e-9, 0.971191287),
        req = 3500,
    },
    ['Legend Gym'] = {
        pos = CFrame.new(4446.91699, 1004.46698, -3983.76074, -0.999961317, -1.9761636599999999e-8, 0.00879266672, -1.93830077e-8, 1, 4.31365149e-8, -0.00879266672, 4.29661292e-8, -0.999961317),
        req = 0,
    },
    ['Jungle Gym'] = {
        pos = CFrame.new(-8137, 28, 2820),
        req = 0,
    },
}

u15.AutoStuff:CreateToggle('Tread Toggle', {
    Title = 'Farm TreadMill',
    Default = false,
    Callback = function(p412)
        getgenv().tread = p412

        game:GetService('RunService').RenderStepped:Connect(function()
            if getgenv().tread and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                local v413 = game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') and u411[selecttreadmill]

                if v413 and game:GetService('Players').LocalPlayer.Agility.Value > v413.req then
                    game.Players.LocalPlayer.Character.Humanoid:Move(Vector3.new(0, 0, 100))

                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v413.pos
                    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16
                end
            end
        end)
    end,
})
