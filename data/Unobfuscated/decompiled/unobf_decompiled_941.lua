
game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')

local v1 = loadstring(game:HttpGet('https://github.com/Footagesus/WindUI/releases/latest/download/main.lua'))():CreateWindow({
    Title = '? Zenx Hub ?',
    Icon = 'door-open',
    Author = 'By Zoro',
    Folder = 'Zenx Script',
    Size = UDim2.fromOffset(480, 380),
    Transparent = true,
    Theme = 'Dark',
    Resizable = true,
    SideBarWidth = 180,
    BackgroundImageTransparency = 0.5,
    HideSearchBar = true,
    ScrollBarEnabled = false,
})

if setfpscap then
    setfpscap(60)
end

local v2 = v1:Tab({
    Title = 'Shop',
    Icon = 'crown',
    Locked = false,
})
local u3 = 1
local u4 = 'Red Bunny'

v2:Input({
    Title = 'Set Amount',
    Desc = 'How many pets to buy',
    Value = '1',
    InputIcon = 'bird',
    Type = 'Input',
    Placeholder = 'Enter number...',
    Callback = function(p5)
        local v6 = tonumber(p5)

        if v6 then
            u3 = v6
        end
    end,
})
v2:Dropdown({
    Title = 'Select Pet',
    Desc = 'Choose pet',
    Values = {
        'Red Bunny',
        'Evolved Red Bunny',
        'Red Kitty',
        'Evolved Red Kitty',
        'Green Vampy',
        'Evolved Green Vampy',
        'Blue Bunny',
        'Evolved Blue Bunny',
        'Dark Golem',
        'Evolved Dark Golem',
        'Silver Dog',
        'Evolved Silver Dog',
        'Pink Butterfly',
        'Evolved Pink Butterfly',
        'Purple Pegasus',
        'Evolved Purple Pegasus',
        'Yellow Squeak',
        'Evolved Yellow Squeak',
        'Yellow Butterfly',
        'Evolved Yellow Butterfly',
        'Green Golem',
        'Evolved Green Golem',
        'Golden Angel',
        'Evolved Golden Angel',
        'Orange Pegasus',
        'Evolved Orange Pegasus',
        'Golden Pheonix',
        'Evolved Golden Pheonix',
        'Orange Falcon',
        'Evolved Orange Falcon',
        'Green Firecaster',
        'Evolved Green Firecaster',
        'Blue Firecaster',
        'Evolved Blue Firecaster',
        'White Pheonix',
        'Evolved White Pheonix',
        'Red Pheonix',
        'Evolved Red Pheonix',
        'Red Firecaster',
        'Evolved Red Firecaster',
        'Flaming Hedgehog',
        'Evolved Flaming Hedgehog',
        'Soul Fusion Dog',
        'Evolved Soul Fusion Dog',
        'Hypersonic Pegasus',
        'Evolved Hypersonic Pegasus',
        'Dark Soul Birdie',
        'Evolved Dark Soul Birdie',
        'Eternal Nebula Dragon',
        'Evolved Eternal Nebula Dragon',
        'Shadows Edge Kitty',
        'Evolved Shadows Edge Kitty',
        'Ultimate Overdrive Bunny',
        'Evolved Ultimate Overdrive Bunny',
        'Blue Pheonix',
        'Evolved Blue Pheonix',
        'Magical Pegasus',
        'Evolved Magical Pegasus',
        'Voltaic Falcon',
        'Evolved Voltaic Falcon',
        'Electro Golem',
    },
    Multi = false,
    Default = 'Red Bunny',
    Callback = function(p7)
        u4 = p7
    end,
})
v2:Button({
    Title = 'Buy Pet',
    Desc = 'Buy selected pet',
    ButtonIcon = 'zap',
    Callback = function()
        for _ = 1, u3 do
            game:GetService('ReplicatedStorage').cPetShopRemote:InvokeServer(game:GetService('ReplicatedStorage').cPetShopFolder[u4])
            task.wait(0.05)
        end
    end,
})

local v8 = v1:Tab({
    Title = 'Orb Farm',
    Icon = 'star',
    Locked = false,
})
local u9 = 1
local u10 = 'Red Orb'
local u11 = {}
local u12 = {}
local u13 = {}

local function u19(p14)
    local v15, v16, v17 = pairs(p14)

    while true do
        local v18

        v17, v18 = v15(v16, v17)

        if v17 == nil then
            break
        end
        if v18 then
            task.cancel(v18)
        end
    end

    table.clear(p14)
end

v8:Button({
    Title = 'Super Fast Auto Orb',
    Desc = 'Collect Red Orb with 20 threads',
    ButtonIcon = 'zap',
    Callback = function()
        u19(u11)
        u19(u12)
        u19(u13)

        for v20 = 1, 20 do
            u11[v20] = task.spawn(function()
                while true do
                    game:GetService('ReplicatedStorage').rEvents.orbEvent:FireServer('collectOrb', 'Red Orb', 'City')
                    task.wait()
                end
            end)
        end

        print('Super Fast Auto Orb started (20 threads)')
    end,
})
v8:Button({
    Title = 'Normal Auto Orb',
    Desc = 'Collect Red Orb with 10 threads',
    ButtonIcon = 'zap',
    Callback = function()
        u19(u11)
        u19(u12)
        u19(u13)

        for v21 = 1, 10 do
            u12[v21] = task.spawn(function()
                while true do
                    game:GetService('ReplicatedStorage').rEvents.orbEvent:FireServer('collectOrb', 'Red Orb', 'City')
                    task.wait(0.05)
                end
            end)
        end

        print('Normal Auto Orb started (10 threads)')
    end,
})
v8:Button({
    Title = 'Slow Auto Orb',
    Desc = 'Collect Red Orb with 5 threads',
    ButtonIcon = 'zap',
    Callback = function()
        u19(u11)
        u19(u12)
        u19(u13)

        for v22 = 1, 5 do
            u13[v22] = task.spawn(function()
                while true do
                    game:GetService('ReplicatedStorage').rEvents.orbEvent:FireServer('collectOrb', 'Red Orb', 'City')
                    task.wait(0.1)
                end
            end)
        end

        print('Slow Auto Orb started (5 threads)')
    end,
})
v8:Input({
    Title = 'Set Amount',
    Desc = 'How many orbs to collect',
    Value = '1',
    InputIcon = 'bird',
    Type = 'Input',
    Placeholder = 'Enter number...',
    Callback = function(p23)
        local v24 = tonumber(p23)

        if v24 then
            u9 = v24
        end
    end,
})
v8:Dropdown({
    Title = 'Select Orb',
    Desc = 'Choose orb',
    Values = {
        'Red Orb',
        'Blue Orb',
        'Yellow Orb',
        'Orange Orb',
        'Purple Orb',
    },
    Multi = false,
    Default = 'Red Orb',
    Callback = function(p25)
        u10 = p25
    end,
})
v8:Button({
    Title = 'Collect Orb',
    Desc = 'Collect selected orb once',
    ButtonIcon = 'zap',
    Callback = function()
        for _ = 1, u9 do
            game:GetService('ReplicatedStorage').rEvents.orbEvent:FireServer('collectOrb', u10, 'City')
        end
    end,
})
v8:Button({
    Title = 'Stop All Auto Orb',
    Desc = 'Stop all auto orb farming',
    ButtonIcon = 'x-circle',
    Callback = function()
        u19(u11)
        u19(u12)
        u19(u13)
        print('All Auto Orb farming stopped')
    end,
})

local v26 = v1:Tab({
    Title = 'Auto Bug',
    Icon = 'bug',
    Locked = false,
})
local u27 = {}
local u28 = {}
local u29 = {}

local function u35(p30)
    local v31, v32, v33 = pairs(p30)

    while true do
        local v34

        v33, v34 = v31(v32, v33)

        if v33 == nil then
            break
        end
        if v34 then
            task.cancel(v34)
        end
    end

    table.clear(p30)
end

v26:Toggle({
    Title = 'Super Fast Auto Bug',
    Desc = 'Collect Red Orb with 20 threads',
    Default = false,
    Callback = function(p36)
        u35(u27)

        if p36 then
            for v37 = 1, 20 do
                u27[v37] = task.spawn(function()
                    while true do
                        game:GetService('ReplicatedStorage').rEvents.orbEvent:FireServer('collectOrb', 'Red Orb', 'City')
                        task.wait()
                    end
                end)
            end
        end
    end,
})
v26:Toggle({
    Title = 'Normal Auto Bug',
    Desc = 'Collect Red Orb with 10 threads',
    Default = false,
    Callback = function(p38)
        u35(u28)

        if p38 then
            for v39 = 1, 10 do
                u28[v39] = task.spawn(function()
                    while true do
                        game:GetService('ReplicatedStorage').rEvents.orbEvent:FireServer('collectOrb', 'Red Orb', 'City')
                        task.wait(0.05)
                    end
                end)
            end
        end
    end,
})
v26:Toggle({
    Title = 'Slow Auto Bug',
    Desc = 'Collect Red Orb with 5 threads',
    Default = false,
    Callback = function(p40)
        u35(u29)

        if p40 then
            for v41 = 1, 5 do
                u29[v41] = task.spawn(function()
                    while true do
                        game:GetService('ReplicatedStorage').rEvents.orbEvent:FireServer('collectOrb', 'Red Orb', 'City')
                        task.wait(0.1)
                    end
                end)
            end
        end
    end,
})

local v42 = v1:Tab({
    Title = 'Auto Crystal',
    Icon = 'diamond',
    Locked = false,
})
local u43 = 1
local u44 = 'Purple Crystal'

v42:Input({
    Title = 'Set Amount',
    Desc = 'How many crystals to open',
    Value = '1',
    InputIcon = 'gem',
    Type = 'Input',
    Placeholder = 'Enter number...',
    Callback = function(p45)
        local v46 = tonumber(p45)

        if v46 then
            u43 = v46
        end
    end,
})
v42:Dropdown({
    Title = 'Select Crystal',
    Desc = 'Choose crystal',
    Values = {
        'Purple Crystal',
        'Red Crystal',
        'Opt Blue Crystal',
        'Lightning Crystal',
        'Snow Crystal',
        'Inferno Crystal',
        'Lava Crystal',
        'Yellow Crystal',
        'Electro Legends Crystal',
        'Jungle Crystal',
    },
    Multi = false,
    Default = 'Purple Crystal',
    Callback = function(p47)
        u44 = p47
    end,
})
v42:Button({
    Title = 'Open Crystal',
    Desc = 'Open selected crystal',
    ButtonIcon = 'diamond',
    Callback = function()
        for _ = 1, u43 do
            game:GetService('ReplicatedStorage').rEvents.openCrystalRemote:InvokeServer('openCrystal', u44)
        end
    end,
})

local v48 = v1:Tab({
    Title = 'Gem Farm',
    Icon = 'gem',
    Locked = false,
})
local u49 = 1
local u50 = 'Gem'

v48:Input({
    Title = 'Set Amount',
    Desc = 'How many gems to collect',
    Value = '1',
    InputIcon = 'gem',
    Type = 'Input',
    Placeholder = 'Enter number...',
    Callback = function(p51)
        local v52 = tonumber(p51)

        if v52 then
            u49 = v52
        end
    end,
})
v48:Dropdown({
    Title = 'Select Gem',
    Desc = 'Choose gem',
    Values = {
        'Gem',
    },
    Multi = false,
    Default = 'Gem',
    Callback = function(p53)
        u50 = p53
    end,
})
v48:Button({
    Title = 'Collect Gem',
    Desc = 'Collect selected gem',
    ButtonIcon = 'gem',
    Callback = function()
        for _ = 1, u49 do
            game:GetService('ReplicatedStorage').rEvents.orbEvent:FireServer('collectOrb', u50, 'City')
        end
    end,
})

local v54 = v1:Tab({
    Title = 'Auto Rebirth',
    Icon = 'refresh-cw',
    Locked = false,
})
local u55 = false
local u56 = nil

v54:Toggle({
    Title = 'Auto Rebirth',
    Desc = 'Automatically spam rebirth',
    Default = false,
    Callback = function(p57)
        u55 = p57

        if p57 then
            u56 = task.spawn(function()
                while u55 do
                    game:GetService('ReplicatedStorage').rEvents.rebirthEvent:FireServer('rebirthRequest')
                    task.wait(0.1)
                end
            end)
        elseif u56 then
            task.cancel(u56)
        end
    end,
})
v54:Button({
    Title = 'Stop Auto Rebirth',
    Desc = 'Stop auto rebirth immediately',
    ButtonIcon = 'x-circle',
    Callback = function()
        u55 = false

        if u56 then
            task.cancel(u56)
        end

        print('Stopped auto rebirth')
    end,
})
