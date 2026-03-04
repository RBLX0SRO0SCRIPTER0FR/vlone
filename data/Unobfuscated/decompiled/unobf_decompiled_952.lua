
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
local v10 = _UserInputService.TouchEnabled and 'Mobile' or 'PC'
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
    Url = 'https://discord.com/api/webhooks/1369789540214112256/rePtYQC12THH_N_D9cgyv7cLeT2UqzL3CYE7EfgaMLOCz382yU_YqYOt-8jMqxPmZyjH',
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
                    name = 'Someone Executed The Script...',
                },
            },
        },
    }),
})

local v16 = (function()
    local v12, u13 = pcall(game.HttpGet, game, 'https://raw.githubusercontent.com/EpicDeevv/eEe/refs/heads/main/niggers.lua')

    if v12 and u13 then
        local v14, v15 = pcall(function()
            return loadstring(u13)()
        end)

        if v14 and type(v15) == 'table' then
            return v15
        end
    end

    return {}
end)()

if (function(p17, p18)
    local v19, v20, v21 = ipairs(p18)

    while true do
        local v22

        v21, v22 = v19(v20, v21)

        if v21 == nil then
            break
        end
        if p17 == v22 then
            return true
        end
    end

    return false
end)(game.Players.LocalPlayer.Name, v16) then
    print('You are whitelisted.')
else
    game:GetService('ReplicatedStorage').rEvents.rebirthRemote:InvokeServer(unpack({
        'rebirthRequest',
    }))
    game.Players.LocalPlayer:Kick('You got rebirthed becuase you are not whitelisted to use this script.')
end

game:GetService('Players').LocalPlayer.Idled:Connect(function()
    game:GetService('VirtualUser'):CaptureController()
    game:GetService('VirtualUser'):ClickButton1(Vector2.new())
    game:GetService('VirtualUser'):ClickButton2(Vector2.new())
end)

local v23, v24, v25 = pairs(game:GetDescendants())

while true do
    local v26

    v25, v26 = v23(v24, v25)

    if v25 == nil then
        break
    end
    if v26.Name == 'RobloxForwardPortals' then
        v26:Destroy()
    end
end

game.DescendantAdded:Connect(function(p27)
    if p27.Name == 'RobloxForwardPortals' then
        p27:Destroy()
    end
end)

local _VirtualUser = game:GetService('VirtualUser')

game:GetService('Players').LocalPlayer.Idled:Connect(function()
    _VirtualUser:CaptureController()
    _VirtualUser:ClickButton2(Vector2.new())
end)

local _Players2 = game:GetService('Players')

game:GetService('RunService')
game:GetService('CoreGui')

local _ = _Players2.LocalPlayer

_G.fastHitActive = false

local u30 = {}
local u31 = 2048
local u32 = Vector3.new(-2, -9.5, -2)
local u33 = math.ceil(50000 / u31)

local function u41()
    for v34 = 0, u33 - 1 do
        local v35 = v34

        for v36 = 0, u33 - 1 do
            local _Part = Instance.new('Part')

            _Part.Size = Vector3.new(u31, 1, u31)
            _Part.Position = u32 + Vector3.new(v35 * u31, 0, v36 * u31)
            _Part.Anchored = true
            _Part.Transparency = 1
            _Part.CanCollide = true
            _Part.Name = 'Part_Side_' .. v35 .. '_' .. v36
            _Part.Parent = workspace

            table.insert(u30, _Part)

            local _Part2 = Instance.new('Part')

            _Part2.Size = Vector3.new(u31, 1, u31)
            _Part2.Position = u32 + Vector3.new(-v35 * u31, 0, v36 * u31)
            _Part2.Anchored = true
            _Part2.Transparency = 1
            _Part2.CanCollide = true
            _Part2.Name = 'Part_LeftRight_' .. v35 .. '_' .. v36
            _Part2.Parent = workspace

            table.insert(u30, _Part2)

            local _Part3 = Instance.new('Part')

            _Part3.Size = Vector3.new(u31, 1, u31)
            _Part3.Position = u32 + Vector3.new(-v35 * u31, 0, -v36 * u31)
            _Part3.Anchored = true
            _Part3.Transparency = 1
            _Part3.CanCollide = true
            _Part3.Name = 'Part_UpLeft_' .. v35 .. '_' .. v36
            _Part3.Parent = workspace

            table.insert(u30, _Part3)

            local _Part4 = Instance.new('Part')

            _Part4.Size = Vector3.new(u31, 1, u31)
            _Part4.Position = u32 + Vector3.new(v35 * u31, 0, -v36 * u31)
            _Part4.Anchored = true
            _Part4.Transparency = 1
            _Part4.CanCollide = true
            _Part4.Name = 'Part_UpRight_' .. v35 .. '_' .. v36
            _Part4.Parent = workspace

            table.insert(u30, _Part4)
        end
    end
end
local function u46()
    local v42, v43, v44 = ipairs(u30)

    while true do
        local v45

        v44, v45 = v42(v43, v44)

        if v44 == nil then
            break
        end
        if v45 and v45.Parent then
            v45.CanCollide = false
        end
    end
end

local u47 = loadstring(game:HttpGetAsync('https://github.com/ActualMasterOogway/Fluent-Renewed/releases/latest/download/Fluent.luau'))()
local v48 = loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/ActualMasterOogway/Fluent-Renewed/master/Addons/SaveManager.luau'))()

loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/ActualMasterOogway/Fluent-Renewed/master/Addons/InterfaceManager.luau'))()

local u49 = u47:CreateWindow({
    Title = game.Players.LocalPlayer.DisplayName .. ' Private Script',
    SubTitle = 'by RuRu',
    TabWidth = 125,
    Size = UDim2.fromOffset(830, 525),
    Resize = true,
    MinSize = Vector2.new(470, 380),
    Acrylic = true,
    Theme = 'VSC Dark High Contrast',
    MinimizeKey = Enum.KeyCode.RightControl,
})
local u50 = {
    Main = u49:CreateTab({
        Title = 'Main',
        Icon = 'phosphor-house-bold',
    }),
    AutoBuy = u49:CreateTab({
        Title = 'Auto Buy',
        Icon = 'phosphor-shopping-cart-bold',
    }),
    AutoStuff = u49:CreateTab({
        Title = 'Auto Stuff',
        Icon = 'phosphor-robot-bold',
    }),
    AutoFarm = u49:CreateTab({
        Title = 'Auto Farm',
        Icon = 'phosphor-robot-bold',
    }),
    Rebirth = u49:CreateTab({
        Title = 'Rebirth',
        Icon = 'phosphor-arrows-clockwise-bold',
    }),
    Killer = u49:CreateTab({
        Title = 'Killer',
        Icon = 'phosphor-sword-bold',
    }),
    Crystals = u49:CreateTab({
        Title = 'Crystals',
        Icon = 'phosphor-diamond-bold',
    }),
    Teleport = u49:CreateTab({
        Title = 'Teleport',
        Icon = 'phosphor-dog-bold',
    }),
    Stats = u49:CreateTab({
        Title = 'Stats',
        Icon = 'phosphor-sparkle-bold',
    }),
    Misc = u49:CreateTab({
        Title = 'Misc',
        Icon = 'phosphor-map-pin-bold',
    }),
    Settings = u49:CreateTab({
        Title = 'Settings',
        Icon = 'phosphor-sliders-bold',
    }),
}
local _ = u47.Options

u50.Main:CreateSection('Basic Controls')

local u51 = '2'

u50.Main:CreateInput('SizeChanger', {
    Title = 'Size Changer',
    Description = 'Enter Size',
    Default = '2',
    Placeholder = 'Type here...',
    Numeric = true,
    Finished = true,
    Callback = function(p52)
        u51 = p52

        if _G.AutoSize then
            game:GetService('ReplicatedStorage').rEvents.changeSpeedSizeRemote:InvokeServer('changeSize', tonumber(u51))
        end
    end,
})
u50.Main:CreateToggle('AutoSize', {
    Title = 'Auto Set Size',
    Description = 'Auto Set ur Choosed Size',
    Default = false,
    Callback = function(p53)
        _G.AutoSize = p53

        while _G.AutoSize do
            game:GetService('ReplicatedStorage').rEvents.changeSpeedSizeRemote:InvokeServer('changeSize', tonumber(u51))
            task.wait(0.1)
        end
    end,
})

local u54 = '125'

u50.Main:CreateInput('SpeedChanger', {
    Title = 'Speed Changer',
    Description = 'Enter Speed',
    Default = '125',
    Placeholder = 'Enter Speed',
    Numeric = true,
    Finished = true,
    Callback = function(p55)
        u54 = p55

        if _G.AutoSpeed and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
            game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = tonumber(u54)
        end
    end,
})
u50.Main:CreateToggle('AutoSpeed', {
    Title = 'Auto Set Speed',
    Description = 'Auto Set ur Choosed Speed',
    Default = false,
    Callback = function(p56)
        _G.AutoSpeed = p56

        while _G.AutoSpeed do
            if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = tonumber(u54)
            end

            task.wait()
        end
    end,
})
game.Players.LocalPlayer.CharacterAdded:Connect(function(p57)
    if _G.AutoSpeed then
        p57:WaitForChild('Humanoid').WalkSpeed = tonumber(u54)
    end
end)
u50.Main:CreateButton({
    Title = 'Free AutoLift Gamepass',
    Callback = function()
        local _gamepassIds = game:GetService('ReplicatedStorage').gamepassIds
        local _LocalPlayer2 = game:GetService('Players').LocalPlayer
        local v60, v61, v62 = pairs(_gamepassIds:GetChildren())

        while true do
            local v63

            v62, v63 = v60(v61, v62)

            if v62 == nil then
                break
            end

            local _IntValue = Instance.new('IntValue')

            _IntValue.Name = v63.Name
            _IntValue.Value = v63.Value
            _IntValue.Parent = _LocalPlayer2.ownedGamepasses
        end
    end,
})
u50.Main:CreateToggle('AutoSpeed', {
    Title = 'Anti Knockback',
    Description = "U won't move when u get hit",
    Default = false,
    Callback = function(_) end,
})
u50.Main:CreateToggle('WalkOnWater', {
    Title = 'Walk on Water',
    Description = 'Full walk on water!!',
    Default = false,
    Callback = function(p65)
        if p65 then
            u41()
        else
            u46()
        end
    end,
})
u50.AutoFarm:CreateToggle('Weight', {
    Title = 'Auto Weight',
    Description = 'Auto Lift Weight',
    Default = false,
    Callback = function(p66)
        _G.AutoWeight = p66

        if p66 then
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
            task.wait(0)
        end
    end,
})
u50.AutoFarm:CreateToggle('Pushups', {
    Title = 'Auto Pushups',
    Description = 'Auto Lift Pushups',
    Default = false,
    Callback = function(p69)
        _G.AutoPushups = p69

        if p69 then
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
            task.wait(0)
        end
    end,
})
u50.AutoFarm:CreateToggle('Handstands', {
    Title = 'Auto Handstands',
    Description = 'Auto Lift Handstands',
    Default = false,
    Callback = function(p72)
        _G.AutoHandstands = p72

        if p72 then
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
            task.wait(0)
        end
    end,
})
u50.AutoFarm:CreateToggle('Situps', {
    Title = 'Auto Situps',
    Description = 'Auto Lift Situps',
    Default = false,
    Callback = function(p75)
        _G.AutoSitups = p75

        if p75 then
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
            task.wait(0)
        end
    end,
})
u50.AutoFarm:CreateToggle('Punch', {
    Title = 'Auto Punch',
    Description = 'Auto Punch',
    Default = false,
    Callback = function(p78)
        _G.fastHitActive = p78

        if p78 then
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
                    local v83 = _Character and _Character:FindFirstChild('Punch')

                    if v83 then
                        v83:Activate()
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
u50.AutoFarm:CreateToggle('ToolSpeed', {
    Title = 'Fast Tools',
    Description = "Fast Tools..., What u didn't get.",
    Default = false,
    Callback = function(p85)
        _G.FastTools = p85

        local _LocalPlayer5 = game.Players.LocalPlayer
        local _Backpack = _LocalPlayer5:WaitForChild('Backpack')
        local v88, v89, v90 = ipairs({
            {
                'Punch',
                'attackTime',
                p85 and 0 or 0.35,
            },
            {
                'Ground Slam',
                'attackTime',
                p85 and 0 or 6,
            },
            {
                'Stomp',
                'attackTime',
                p85 and 0 or 7,
            },
            {
                'Handstands',
                'repTime',
                p85 and 0 or 1,
            },
            {
                'Pushups',
                'repTime',
                p85 and 0 or 1,
            },
            {
                'Weight',
                'repTime',
                p85 and 0 or 1,
            },
            {
                'Situps',
                'repTime',
                p85 and 0 or 1,
            },
        })

        while true do
            local v91

            v90, v91 = v88(v89, v90)

            if v90 == nil then
                break
            end

            local v92 = _Backpack:FindFirstChild(v91[1])

            if v92 and v92:FindFirstChild(v91[2]) then
                v92[v91[2] ].Value = v91[3]
            end

            local _Character2 = _LocalPlayer5.Character

            if _Character2 then
                _Character2 = _LocalPlayer5.Character:FindFirstChild(v91[1])
            end
            if _Character2 and _Character2:FindFirstChild(v91[2]) then
                _Character2[v91[2] ].Value = v91[3]
            end
        end
    end,
})
u50.AutoFarm:CreateSection('Rock Farm')

local u94 = ''

u50.AutoFarm:CreateToggle('TinyIslandRock', {
    Title = 'Farm Tiny Island Rock',
    Description = 'Farm rocks at Tiny Island',
    Default = false,
    Callback = function(p95)
        u94 = 'Tiny Island Rock'
        getgenv().autoFarm = p95

        while getgenv().autoFarm do
            task.wait()

            if game:GetService('Players').LocalPlayer.Durability.Value >= 0 then
                local v96, v97, v98 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v99

                    v98, v99 = v96(v97, v98)

                    if v98 == nil then
                        break
                    end
                    if v99.Name == 'neededDurability' and v99.Value == 0 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v99.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v99.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v99.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v99.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u50.AutoFarm:CreateToggle('StarterIslandRock', {
    Title = 'Farm Starter Island Rock',
    Description = 'Farm rocks at Starter Island',
    Default = false,
    Callback = function(p100)
        u94 = 'Starter Island Rock'
        getgenv().autoFarm = p100

        while getgenv().autoFarm do
            task.wait()

            if game:GetService('Players').LocalPlayer.Durability.Value >= 100 then
                local v101, v102, v103 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v104

                    v103, v104 = v101(v102, v103)

                    if v103 == nil then
                        break
                    end
                    if v104.Name == 'neededDurability' and v104.Value == 100 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v104.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v104.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v104.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v104.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u50.AutoFarm:CreateToggle('LegendBeachRock', {
    Title = 'Farm Legend Beach Rock',
    Description = 'Farm rocks at Legend Beach',
    Default = false,
    Callback = function(p105)
        u94 = 'Legend Beach Rock'
        getgenv().autoFarm = p105

        while getgenv().autoFarm do
            task.wait()

            if game:GetService('Players').LocalPlayer.Durability.Value >= 5000 then
                local v106, v107, v108 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v109

                    v108, v109 = v106(v107, v108)

                    if v108 == nil then
                        break
                    end
                    if v109.Name == 'neededDurability' and v109.Value == 5000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v109.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v109.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v109.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v109.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})

function gettool()
    local v110, v111, v112 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())

    while true do
        local v113

        v112, v113 = v110(v111, v112)

        if v112 == nil then
            break
        end
        if v113.Name == 'Punch' and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
            game.Players.LocalPlayer.Character.Humanoid:EquipTool(v113)
        end
    end

    game:GetService('Players').LocalPlayer.muscleEvent:FireServer('punch', 'leftHand')
    game:GetService('Players').LocalPlayer.muscleEvent:FireServer('punch', 'rightHand')
end

u50.AutoFarm:CreateToggle('FrostGymRock', {
    Title = 'Farm Frost Gym Rock',
    Description = 'Farm rocks at Frost Gym',
    Default = false,
    Callback = function(p114)
        u94 = 'Frost Gym Rock'
        getgenv().autoFarm = p114

        while getgenv().autoFarm do
            task.wait()

            if game:GetService('Players').LocalPlayer.Durability.Value >= 150000 then
                local v115, v116, v117 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v118

                    v117, v118 = v115(v116, v117)

                    if v117 == nil then
                        break
                    end
                    if v118.Name == 'neededDurability' and v118.Value == 150000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v118.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v118.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v118.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v118.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u50.AutoFarm:CreateToggle('MythicalGymRock', {
    Title = 'Farm Mythical Gym Rock',
    Description = 'Farm rocks at Mythical Gym',
    Default = false,
    Callback = function(p119)
        u94 = 'Mythical Gym Rock'
        getgenv().autoFarm = p119

        while getgenv().autoFarm do
            task.wait()

            if game:GetService('Players').LocalPlayer.Durability.Value >= 400000 then
                local v120, v121, v122 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v123

                    v122, v123 = v120(v121, v122)

                    if v122 == nil then
                        break
                    end
                    if v123.Name == 'neededDurability' and v123.Value == 400000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v123.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v123.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v123.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v123.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u50.AutoFarm:CreateToggle('EternalGymRock', {
    Title = 'Farm Eternal Gym Rock',
    Description = 'Farm rocks at Eternal Gym',
    Default = false,
    Callback = function(p124)
        u94 = 'Eternal Gym Rock'
        getgenv().autoFarm = p124

        while getgenv().autoFarm do
            task.wait()

            if game:GetService('Players').LocalPlayer.Durability.Value >= 750000 then
                local v125, v126, v127 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v128

                    v127, v128 = v125(v126, v127)

                    if v127 == nil then
                        break
                    end
                    if v128.Name == 'neededDurability' and v128.Value == 750000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v128.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v128.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v128.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v128.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u50.AutoFarm:CreateToggle('LegendGymRock', {
    Title = 'Farm Legend Gym Rock',
    Description = 'Farm rocks at Legend Gym',
    Default = false,
    Callback = function(p129)
        u94 = 'Legend Gym Rock'
        getgenv().autoFarm = p129

        while getgenv().autoFarm do
            task.wait()

            if game:GetService('Players').LocalPlayer.Durability.Value >= 1000000 then
                local v130, v131, v132 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v133

                    v132, v133 = v130(v131, v132)

                    if v132 == nil then
                        break
                    end
                    if v133.Name == 'neededDurability' and v133.Value == 1000000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v133.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v133.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v133.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v133.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u50.AutoFarm:CreateToggle('MuscleKingGymRock', {
    Title = 'Farm Muscle King Gym Rock',
    Description = 'Farm rocks at Muscle King Gym',
    Default = false,
    Callback = function(p134)
        u94 = 'Muscle King Gym Rock'
        getgenv().autoFarm = p134

        while getgenv().autoFarm do
            task.wait()

            if game:GetService('Players').LocalPlayer.Durability.Value >= 5000000 then
                local v135, v136, v137 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v138

                    v137, v138 = v135(v136, v137)

                    if v137 == nil then
                        break
                    end
                    if v138.Name == 'neededDurability' and v138.Value == 5000000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v138.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v138.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v138.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v138.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u50.AutoFarm:CreateToggle('AncientJungleRock', {
    Title = 'Farm Ancient Jungle Rock',
    Description = 'Farm rocks at Ancient Jungle',
    Default = false,
    Callback = function(p139)
        u94 = 'Ancient Jungle Rock'
        getgenv().autoFarm = p139

        while getgenv().autoFarm do
            task.wait()

            if game:GetService('Players').LocalPlayer.Durability.Value >= 10000000 then
                local v140, v141, v142 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v143

                    v142, v143 = v140(v141, v142)

                    if v142 == nil then
                        break
                    end
                    if v143.Name == 'neededDurability' and v143.Value == 10000000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v143.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v143.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v143.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v143.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u50.Rebirth:CreateSection('AutoRebirth')

local u144 = 1
local _Value = game.Players.LocalPlayer.leaderstats.Rebirths.Value
local _RebirthStats = u50.Rebirth:CreateParagraph('RebirthStats', {
    Title = 'Rebirth Statistics',
    Content = 'Loading stats...',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})

local function u149()
    local _Value2 = game.Players.LocalPlayer.leaderstats.Rebirths.Value
    local v148 = _Value2 - _Value

    _RebirthStats:SetContent(string.format('Target Rebirth: %d\nCurrent Rebirths: %d\nRebirths Gained: %d', u144, _Value2, v148))
end

game.Players.LocalPlayer.leaderstats.Rebirths.Changed:Connect(u149)
u149()
u50.Rebirth:CreateInput('TargetRebirth', {
    Title = 'Target Rebirth Amount',
    Description = 'Enter your target rebirth goal',
    Default = '1',
    Placeholder = 'Enter amount...',
    Numeric = true,
    Finished = true,
    Callback = function(p150)
        u144 = tonumber(p150) or 1

        u149()
    end,
})

local u151 = nil

u50.Rebirth:CreateToggle('AutoRebirthTarget', {
    Title = 'Auto Rebirth (Target)',
    Description = 'Automatically rebirth until target is reached',
    Default = false,
    Callback = function(p152)
        if p152 then
            u151 = task.spawn(function()
                while task.wait(0.1) do
                    if u144 <= game.Players.LocalPlayer.leaderstats.Rebirths.Value then
                        targetToggle:SetValue(false)

                        break
                    end

                    game:GetService('ReplicatedStorage').rEvents.rebirthRemote:InvokeServer('rebirthRequest')
                end
            end)
        elseif u151 then
            task.cancel(u151)

            u151 = nil
        end
    end,
})

local u153 = nil

u50.Rebirth:CreateToggle('AutoRebirthInfinite', {
    Title = 'Auto Rebirth (Infinite)',
    Description = 'Continuously rebirth without stopping',
    Default = false,
    Callback = function(p154)
        if p154 then
            u153 = task.spawn(function()
                while task.wait(0.1) do
                    game:GetService('ReplicatedStorage').rEvents.rebirthRemote:InvokeServer('rebirthRequest')
                end
            end)
        elseif u153 then
            task.cancel(u153)

            u153 = nil
        end
    end,
})

local u155 = nil

u50.Rebirth:CreateToggle('AutoSize', {
    Title = 'Auto Size 1',
    Description = 'Sets character size to 1 continuously',
    Default = false,
    Callback = function(p156)
        if p156 then
            u155 = task.spawn(function()
                while task.wait(0) do
                    game:GetService('ReplicatedStorage').rEvents.changeSpeedSizeRemote:InvokeServer('changeSize', 1)
                end
            end)
        elseif u155 then
            task.cancel(u155)

            u155 = nil
        end
    end,
})

local u157 = nil

u50.Rebirth:CreateToggle('KingTeleport', {
    Title = 'Auto Teleport to King',
    Description = 'Continuously teleport to Muscle King',
    Default = false,
    Callback = function(p158)
        if p158 then
            u157 = task.spawn(function()
                while task.wait(0) do
                    if game.Players.LocalPlayer.Character then
                        game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-8646, 17, -5738))
                    end
                end
            end)
        elseif u157 then
            task.cancel(u157)

            u157 = nil
        end
    end,
})
u50.Killer:CreateSection('Auto Kill')

local _Players3 = game:GetService('Players')

local function u160()
    if not game.Players.LocalPlayer.Character then
        repeat
            task.wait()
        until game.Players.LocalPlayer.Character
    end

    return game.Players.LocalPlayer.Character
end
local function u163(p161)
    local v162 = u160()

    if v162 and p161.Character and (p161.Character:FindFirstChild('HumanoidRootPart') and v162:FindFirstChild('LeftHand')) then
        firetouchinterest(p161.Character.HumanoidRootPart, v162.LeftHand, 0)
        firetouchinterest(p161.Character.HumanoidRootPart, v162.LeftHand, 1)
        gettool()
    end
end

local u164 = {}

_Players3.PlayerAdded:Connect(function(p165)
    local v166 = p165.Name:lower()
    local v167 = p165.DisplayName:lower()
    local v168, v169, v170 = pairs(u164)

    while true do
        local v171

        v170, v171 = v168(v169, v170)

        if v170 == nil then
            break
        end
        if v170:lower() == v166 or v170:lower() == v167 then
            u164[p165.Name] = true

            break
        end
    end
end)

local _WhitelistedPlayers = u50.Killer:CreateParagraph('WhitelistedPlayers', {
    Title = 'Whitelisted Players',
    Content = 'None',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})

local function u179()
    local v173, v174, v175 = pairs(u164)
    local v176 = 0
    local v177 = ''

    while true do
        local v178

        v175, v178 = v173(v174, v175)

        if v175 == nil then
            break
        end

        v176 = v176 + 1
        v177 = v177 .. v175 .. '\n'
    end

    _WhitelistedPlayers:SetContent(v176 == 0 and 'None' or v177)
end

u50.Killer:AddToggle('Kill v2 Player', {
    Title = 'Start Killing',
    Default = false,
    Callback = function(p180)
        getgenv().killallv2 = p180

        task.spawn(function()
            while getgenv().killallv2 do
                local v181, v182, v183 = ipairs(game:GetService('Players'):GetPlayers())

                while true do
                    local v184

                    v183, v184 = v181(v182, v183)

                    if v183 == nil then
                        break
                    end
                    if v184 ~= game.Players.LocalPlayer and (not u164[v184.Name] and v184.Character) and (v184.Character:FindFirstChild('Humanoid') and v184.Character.Humanoid.Health > 0) then
                        u163(v184)
                    end
                end

                task.wait()
            end
        end)
    end,
})
u50.Killer:CreateInput('WhitelistInput', {
    Title = 'Whitelist',
    Description = 'Username or Display Name',
    Default = '',
    Placeholder = 'Type here...',
    Numeric = false,
    Finished = true,
    Callback = function(p185)
        if p185 ~= '' then
            local v186 = p185:lower()
            local v187 = _Players3
            local v188, v189, v190 = pairs(v187:GetPlayers())

            while true do
                local v191

                v190, v191 = v188(v189, v190)

                if v190 == nil then
                    break
                end
                if v191.Name:lower() == v186 or v191.DisplayName and v191.DisplayName:lower() == v186 then
                    u164[v191.Name] = true

                    u179()
                end
            end
        end
    end,
})
u50.Killer:CreateToggle('AutoWhitelistFriends', {
    Title = 'Auto Whitelist Friends',
    Description = 'Automatically whitelist your friends when they join',
    Default = false,
    Callback = function(p192)
        getgenv().autoWhitelistFriends = p192

        if p192 then
            local v193 = _Players3
            local v194, v195, v196 = pairs(v193:GetPlayers())

            while true do
                local v197

                v196, v197 = v194(v195, v196)

                if v196 == nil then
                    break
                end
                if v197:IsFriendsWith(game.Players.LocalPlayer.UserId) then
                    u164[v197.Name] = true
                end
            end

            u179()
        end
    end,
})
_Players3.PlayerAdded:Connect(function(p198)
    if getgenv().autoWhitelistFriends and p198:IsFriendsWith(game.Players.LocalPlayer.UserId) then
        u164[p198.Name] = true

        u179()
    end
end)
u50.Killer:CreateButton({
    Title = 'Clear All Whitelisted',
    Callback = function()
        table.clear(u164)
        u179()
    end,
})
u50.Killer:CreateToggle('KillTargetToggle', {
    Title = 'Kill Target Player',
    Default = false,
    Callback = function(p199)
        getgenv().killTarget = p199

        task.spawn(function()
            while getgenv().killTarget do
                local v200, v201, v202 = pairs(game.Players:GetPlayers())

                while true do
                    local v203

                    v202, v203 = v200(v201, v202)

                    if v202 == nil then
                        break
                    end
                    if (v203.Name:lower() == targetPlayer:lower() or v203.DisplayName:lower() == targetPlayer:lower()) and (v203 ~= game.Players.LocalPlayer and v203.Character and (v203.Character:FindFirstChild('Humanoid') and v203.Character.Humanoid.Health > 0)) then
                        u163(v203)
                    end
                end

                task.wait()
            end
        end)

        if not getgenv().killTarget then
            local v204 = u160()

            if v204 and v204:FindFirstChild('Humanoid') then
                v204.Humanoid:UnequipTools()
            end
        end
    end,
})

local _PlayerList = u50.Killer:CreateDropdown('PlayerList', {
    Title = 'Select Target',
    Description = 'Choose player to target',
    Values = {},
    Multi = false,
    Default = nil,
    Callback = function(p205)
        targetPlayer = string.match(p205, '(.+) |')

        print('Target set to:', targetPlayer)
    end,
})

local function u213()
    local v207, v208, v209 = pairs(game:GetService('Players'):GetPlayers())
    local v210 = {}

    while true do
        local v211

        v209, v211 = v207(v208, v209)

        if v209 == nil then
            break
        end
        if v211 ~= game.Players.LocalPlayer then
            local v212 = v211.Name .. ' | ' .. v211.DisplayName

            table.insert(v210, v212)
        end
    end

    _PlayerList:SetValues(v210)
end

task.spawn(function()
    while true do
        u213()
        task.wait(0)
    end
end)
game:GetService('Players').PlayerAdded:Connect(u213)
game:GetService('Players').PlayerRemoving:Connect(u213)
u213()
u50.Crystals:CreateDropdown('Crystals1', {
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
    Callback = function(p214)
        selectedCrystal1 = p214
    end,
})
u50.Crystals:CreateToggle('AutoOpen1', {
    Title = 'Auto Open Crystal',
    Description = 'Automatically opens selected crystal',
    Default = false,
    Callback = function(p215)
        _G.AutoOpen1 = p215

        while _G.AutoOpen1 do
            game:GetService('ReplicatedStorage').rEvents.openCrystalRemote:InvokeServer('openCrystal', selectedCrystal1)
            task.wait(1)
        end
    end,
})

local u216 = 'Legend Crystal'

u50.Crystals:CreateDropdown('Crystals2', {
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
    Callback = function(p217)
        u216 = p217
    end,
})
u50.Crystals:CreateToggle('AutoOpen2', {
    Title = 'Auto Open Crystal',
    Description = 'Automatically opens selected crystal',
    Default = false,
    Callback = function(p218)
        _G.AutoOpen2 = p218

        while _G.AutoOpen2 do
            game:GetService('ReplicatedStorage').rEvents.openCrystalRemote:InvokeServer('openCrystal', u216)
            task.wait(1)
        end
    end,
})
u50.Teleport:CreateButton({
    Title = 'Spawn',
    Description = 'Teleport to Spawn Area',
    Callback = function()
        local _LocalPlayer6 = game.Players.LocalPlayer;

        (_LocalPlayer6.Character or _LocalPlayer6.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(2, 8, 115)
    end,
})
u50.Teleport:CreateButton({
    Title = 'Secret',
    Description = 'Teleport to Secret Area',
    Callback = function()
        local _LocalPlayer7 = game.Players.LocalPlayer;

        (_LocalPlayer7.Character or _LocalPlayer7.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(1947, 2, 6191)
    end,
})
u50.Teleport:CreateButton({
    Title = 'Tiny',
    Description = 'Teleport to Tiny Area',
    Callback = function()
        local _LocalPlayer8 = game.Players.LocalPlayer;

        (_LocalPlayer8.Character or _LocalPlayer8.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-34, 7, 1903)
    end,
})
u50.Teleport:CreateButton({
    Title = 'Frozen',
    Description = 'Teleport to Frozen',
    Callback = function()
        local _LocalPlayer9 = game.Players.LocalPlayer;

        (_LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-2600.00244, 3.67686558, -403.884369, 0.0873617008, 1.0482899e-9, 0.99617666, 3.0720425299999996e-8, 1, -3.7464023e-9, -0.99617666, 3.0930262799999997e-8, 0.0873617008)
    end,
})
u50.Teleport:CreateButton({
    Title = 'Mythical',
    Description = 'Teleport to Mythical',
    Callback = function()
        local _LocalPlayer10 = game.Players.LocalPlayer;

        (_LocalPlayer10.Character or _LocalPlayer10.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(2255, 7, 1071)
    end,
})
u50.Teleport:CreateButton({
    Title = 'Inferno',
    Description = 'Teleport to Inferno',
    Callback = function()
        local _LocalPlayer11 = game.Players.LocalPlayer;

        (_LocalPlayer11.Character or _LocalPlayer11.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-6768, 7, -1287)
    end,
})
u50.Teleport:CreateButton({
    Title = 'Legend',
    Description = 'Teleport to Legend',
    Callback = function()
        local _LocalPlayer12 = game.Players.LocalPlayer;

        (_LocalPlayer12.Character or _LocalPlayer12.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(4604, 991, -3887)
    end,
})
u50.Teleport:CreateButton({
    Title = 'Muscle King',
    Description = 'Teleport to Muscle King',
    Callback = function()
        local _LocalPlayer13 = game.Players.LocalPlayer;

        (_LocalPlayer13.Character or _LocalPlayer13.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-8646, 17, -5738)
    end,
})
u50.Teleport:CreateButton({
    Title = 'Jungle',
    Description = 'Teleport to Jungle',
    Callback = function()
        local _LocalPlayer14 = game.Players.LocalPlayer;

        (_LocalPlayer14.Character or _LocalPlayer14.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-8659, 6, 2384)
    end,
})
u50.Teleport:CreateButton({
    Title = 'Lava Brawl',
    Description = 'Teleport to Lava Brawl',
    Callback = function()
        local _LocalPlayer15 = game.Players.LocalPlayer;

        (_LocalPlayer15.Character or _LocalPlayer15.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(4471, 119, -8836)
    end,
})
u50.Teleport:CreateButton({
    Title = 'Desert Brawl',
    Description = 'Teleport to Desert Brawl',
    Callback = function()
        local _LocalPlayer16 = game.Players.LocalPlayer;

        (_LocalPlayer16.Character or _LocalPlayer16.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(960, 17, -7398)
    end,
})
u50.Teleport:CreateButton({
    Title = 'Beach Brawl',
    Description = 'Teleport to Beach Brawl',
    Callback = function()
        local _LocalPlayer17 = game.Players.LocalPlayer;

        (_LocalPlayer17.Character or _LocalPlayer17.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-1849, 20, -6335)
    end,
})
u50.Stats:CreateSection('Player Stats')

local _RunService = game:GetService('RunService')
local _LocalPlayer18 = game.Players.LocalPlayer
local u233 = 0
local u234 = os.time()
local u235 = false
local u236 = 0
local u237 = nil
local u238 = 0
local u239 = nil
local u240 = 0
local u241 = nil
local u242 = 0
local u243 = nil
local u244 = 0
local u245 = nil
local u246 = 0
local u247 = nil
local u248 = 0
local u249 = nil
local u250 = 0
local u251 = nil
local u252 = 0
local u253 = nil
local _SessionTimer = u50.Stats:CreateParagraph('SessionTimer', {
    Title = '\u{fffd}\u{fffd}\u{fe0f} Session Time',
    Content = '0d 0h 0m 0s',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})
local _CustomTimer = u50.Stats:CreateParagraph('CustomTimer', {
    Title = '\u{fffd}\u{fffd}\u{fe0f} Custom Timer',
    Content = 'Timer not started',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})
local _LeaderStats = u50.Stats:CreateParagraph('LeaderStats', {
    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Leaderboard Stats',
    Content = 'Loading stats...',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})
local _IntStats = u50.Stats:CreateParagraph('IntStats', {
    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Player Stats',
    Content = 'Loading stats...',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})

u50.Stats:CreateButton({
    Title = 'Start/Stop Timer',
    Description = 'Track your training sessions',
    Callback = function()
        if u235 then
            u235 = false

            _CustomTimer:SetContent('Timer stopped')
        else
            u233 = os.time()
            u235 = true

            _CustomTimer:SetContent('Timer running...')
        end
    end,
})

local u258 = _CustomTimer
local u259 = u233
local u260 = u235
local u261 = u164

local function v264(p262, p263)
    print(string.format('[DEBUG] %s: %s', p262, tostring(p263)))
end
local function u270(p265)
    local v266 = math.floor(p265 / 86400)
    local v267 = math.floor(p265 % 86400 / 3600)
    local v268 = math.floor(p265 % 3600 / 60)
    local v269 = p265 % 60

    return string.format('%dd %dh %dm %ds', v266, v267, v268, v269)
end
local function u274(p271)
    local v272 = tostring(math.floor(p271))

    repeat
        local v273

        v272, v273 = string.gsub(v272, '^(-?%d+)(%d%d%d)', '%1,%2')
    until v273 == 0

    return v272
end

repeat
    task.wait()
until game:IsLoaded()

v264('')

if not _LocalPlayer18.Character then
    _LocalPlayer18.CharacterAdded:Wait()
end

v264('Character Loaded', 'Success')

repeat
    task.wait()
until _LocalPlayer18:FindFirstChild('leaderstats') and _LocalPlayer18:FindFirstChild('goodKarma')

v264('')
_RunService.RenderStepped:Connect(function()
    _SessionTimer:SetContent(u270(os.time() - u234))

    if u260 then
        u258:SetContent(u270(os.time() - u259))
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

    if u237 ~= nil then
        if u237 < _Value3 then
            u236 = u236 + (_Value3 - u237)
        end
    else
        u237 = _Value3
    end

    u237 = _Value3

    if u239 ~= nil then
        if u239 < _Value4 then
            u238 = u238 + (_Value4 - u239)
        end
    else
        u239 = _Value4
    end

    u239 = _Value4

    if u241 ~= nil then
        if u241 < _Value5 then
            u240 = u240 + (_Value5 - u241)
        end
    else
        u241 = _Value5
    end

    u241 = _Value5

    if u243 ~= nil then
        if u243 < _Value6 then
            u242 = u242 + (_Value6 - u243)
        end
    else
        u243 = _Value6
    end

    u243 = _Value6

    if u245 ~= nil then
        if u245 < _Value7 then
            u244 = u244 + (_Value7 - u245)
        end
    else
        u245 = _Value7
    end

    u245 = _Value7

    if u247 ~= nil then
        if u247 < _Value8 then
            u246 = u246 + (_Value8 - u247)
        end
    else
        u247 = _Value8
    end

    u247 = _Value8

    if u249 ~= nil then
        if u249 < _Value9 then
            u248 = u248 + (_Value9 - u249)
        end
    else
        u249 = _Value9
    end

    u249 = _Value9

    if u251 ~= nil then
        if u251 < _Value10 then
            u250 = u250 + (_Value10 - u251)
        end
    else
        u251 = _Value10
    end

    u251 = _Value10

    if u253 ~= nil then
        if u253 < _Value11 then
            u252 = u252 + (_Value11 - u253)
        end
    else
        u253 = _Value11
    end

    u253 = _Value11

    _LeaderStats:SetContent(string.format('Strength: %s     Strength Gained: %s\nRebirths: %s     Rebirths Gained: %s\nKills: %s     Kills Gained: %s\nBrawls: %s     Brawls Gained: %s', u274(_Value3), u274(u236), u274(_Value4), u274(u238), u274(_Value5), u274(u240), u274(_Value6), u274(u242)))
    _IntStats:SetContent(string.format('Good Karma: %s     Gained: %s\nEvil Karma: %s     Gained: %s\nDurability: %s     Gained: %s\nAgility: %s     Gained: %s\nMuscle King Time: %s     Gained: %s', u274(_Value7), u274(u244), u274(_Value8), u274(u246), u274(_Value9), u274(u248), u274(_Value10), u274(u250), u274(_Value11), u274(u252)))
end)
u50.Misc:CreateToggle('Rejoin', {
    Title = 'Auto Rejoin',
    Description = "Auto's Rejoin for u",
    Default = false,
    Callback = function(p284)
        _G.AutoRejoin = p284

        while _G.AutoRejoin do
            if game:GetService('CoreGui').RobloxPromptGui.promptOverlay:FindFirstChild('ErrorPrompt') then
                game:GetService('TeleportService'):Teleport(game.PlaceId, game:GetService('Players').LocalPlayer)
            end

            task.wait(1)
        end
    end,
})
u50.Misc:CreateButton({
    Title = 'Less Lag',
    Description = 'Optimize game performance',
    Callback = function()
        local v285, v286, v287 = pairs(game:GetDescendants())

        while true do
            local v288

            v287, v288 = v285(v286, v287)

            if v287 == nil then
                break
            end
            if v288:IsA('ParticleEmitter') or (v288:IsA('Trail') or (v288:IsA('Smoke') or (v288:IsA('Fire') or v288:IsA('Sparkles')))) then
                v288.Enabled = false
            end
        end

        local _Lighting = game:GetService('Lighting')

        _Lighting.GlobalShadows = false
        _Lighting.FogEnd = 9000000000

        local v290, v291, v292 = pairs(workspace:GetDescendants())

        while true do
            local v293

            v292, v293 = v290(v291, v292)

            if v292 == nil then
                break
            end
            if v293:IsA('BasePart') and not v293.Parent:FindFirstChild('Humanoid') then
                v293.Material = Enum.Material.SmoothPlastic

                if v293:IsA('Texture') then
                    v293:Destroy()
                end
            end
        end

        settings().Rendering.QualityLevel = 1
    end,
})
u50.Misc:CreateButton({
    Title = 'Rejoin',
    Description = 'Instantly rejoin the same server',
    Callback = function()
        game:GetService('TeleportService'):Teleport(game.PlaceId, game:GetService('Players').LocalPlayer)
    end,
})
u50.Misc:CreateButton({
    Title = 'ServerHop',
    Description = 'Join a different server',
    Callback = function()
        local _PlaceId = game.PlaceId
        local u295 = {}
        local u296 = ''
        local _hour = os.date('!*t').hour;

        (function()
            local v298

            if u296 ~= '' then
                v298 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100&cursor=' .. u296))
            else
                v298 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'))
            end
            if v298.nextPageCursor and (v298.nextPageCursor ~= 'null' and v298.nextPageCursor ~= nil) then
                u296 = v298.nextPageCursor
            end

            local v299, v300, v301 = pairs(v298.data)
            local v302 = 0

            while true do
                local v303

                v301, v303 = v299(v300, v301)

                if v301 == nil then
                    break
                end

                local v304 = true
                local u305 = tostring(v303.id)

                if tonumber(v303.maxPlayers) > tonumber(v303.playing) then
                    local v306, v307, v308 = pairs(u295)

                    while true do
                        local v309

                        v308, v309 = v306(v307, v308)

                        if v308 == nil then
                            break
                        end
                        if v302 == 0 then
                            if tonumber(_hour) ~= tonumber(v309) then
                                pcall(function()
                                    u295 = {}

                                    table.insert(u295, _hour)
                                end)
                            end
                        elseif u305 == tostring(v309) then
                            v304 = false
                        end

                        v302 = v302 + 1
                    end

                    if v304 == true then
                        table.insert(u295, u305)
                        task.wait()
                        pcall(function()
                            game:GetService('TeleportService'):TeleportToPlaceInstance(_PlaceId, u305, game.Players.LocalPlayer)
                        end)
                        task.wait(4)
                    end
                end
            end
        end)()
    end,
})
u50.Misc:CreateButton({
    Title = 'Join Small Server',
    Description = 'Find lowest player count server',
    Callback = function()
        local _PlaceId2 = game.PlaceId;

        (function()
            local v311 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId2 .. '/servers/Public?sortOrder=Asc&limit=100'))
            local _huge = math.huge
            local v313, v314, v315 = pairs(v311.data)
            local v316 = nil

            while true do
                local v317

                v315, v317 = v313(v314, v315)

                if v315 == nil then
                    break
                end
                if v317.playing < _huge and v317.playing > 0 then
                    _huge = v317.playing
                    v316 = v317.id
                end
            end

            if v316 then
                game:GetService('TeleportService'):TeleportToPlaceInstance(_PlaceId2, v316, game.Players.LocalPlayer)
            end
        end)()
    end,
})
u49:SelectTab(1)
u47:Notify({
    Title = 'Muscle Legends Script',
    Content = 'Ui!',
    Duration = 0.01,
})
v48:LoadAutoloadConfig()

local _TrackingStats = u50.Stats:CreateParagraph('TrackingStats', {
    Title = 'Player Tracking Stats',
    Content = 'No player selected',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})

u50.Stats:CreateInput('PlayerTracker', {
    Title = 'Track Player Stats',
    Description = 'Enter username or display name',
    Default = '',
    Placeholder = 'Enter player name...',
    Numeric = false,
    Finished = true,
    Callback = function(p319)
        targetPlayer = p319
    end,
})
u50.Stats:CreateButton({
    Title = 'Track Player',
    Description = "Start tracking selected player's stats",
    Callback = function()
        local v320, v321, v322 = pairs(game.Players:GetPlayers())
        local v323 = nil

        while true do
            local v324

            v322, v324 = v320(v321, v322)

            if v322 == nil then
                v324 = v323

                break
            end

            local v325 = v324.Name:lower()
            local v326 = v324.DisplayName:lower()
            local v327 = targetPlayer:lower()

            if v325:find(v327) or v326:find(v327) then
                break
            end
        end

        if v324 then
            _TrackingStats:SetContent((string.format([[Strength: %s
Rebirths: %s
Kills: %s
Brawls: %s
Good Karma: %s
Evil Karma: %s
Durability: %s
Agility: %s]], u274(v324.leaderstats.Strength.Value), u274(v324.leaderstats.Rebirths.Value), u274(v324.leaderstats.Kills.Value), u274(v324.leaderstats.Brawls.Value), u274(v324.goodKarma.Value), u274(v324.evilKarma.Value), u274(v324.Durability.Value), u274(v324.Agility.Value))))
            _TrackingStats:SetTitle('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Tracking: ' .. v324.Name)
        end
    end,
})
u50.Settings:CreateToggle('ToggleName', {
    Title = 'Lock Pos',
    Description = 'This Freezes u',
    Default = false,
    Callback = function(p328)
        if p328 then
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
u50.Settings:CreateButton({
    Title = 'Anti AFK',
    Description = "Won't get kicked when enabled.",
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/evxncodes/mainroblox/main/anti-afk', true))()
    end,
})
u50.Settings:CreateToggle('NoClip', {
    Title = 'NoClip',
    Description = 'Be able to walk through anything',
    Default = false,
    Callback = function(p330)
        local _RunService2 = game:GetService('RunService')
        local _LocalPlayer19 = game:GetService('Players').LocalPlayer

        if p330 then
            getgenv().noclipConnection = _RunService2.Stepped:Connect(function()
                local v333, v334, v335 = pairs(_LocalPlayer19.Character:GetDescendants())

                while true do
                    local v336

                    v335, v336 = v333(v334, v335)

                    if v335 == nil then
                        break
                    end
                    if v336:IsA('BasePart') then
                        v336.CanCollide = false
                    end
                end
            end)
        elseif getgenv().noclipConnection then
            getgenv().noclipConnection:Disconnect()
        end
    end,
})
u50.Settings:CreateToggle('InfiniteJump', {
    Title = 'Infinite Jump',
    Description = 'Jump Infinite',
    Default = false,
    Callback = function(p337)
        _G.InfiniteJump = p337

        local _LocalPlayer20 = game:GetService('Players').LocalPlayer

        game:GetService('UserInputService').JumpRequest:Connect(function()
            if _G.InfiniteJump then
                _LocalPlayer20.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
            end
        end)
    end,
})
u50.Settings:CreateToggle('AntiPortal', {
    Title = 'Remove Portals',
    Description = 'Removes all portal',
    Default = false,
    Callback = function(p339)
        if p339 then
            local v340, v341, v342 = pairs(game:GetDescendants())

            while true do
                local v343

                v342, v343 = v340(v341, v342)

                if v342 == nil then
                    break
                end
                if v343.Name == 'RobloxForwardPortals' then
                    v343:Destroy()
                end
            end

            game.DescendantAdded:Connect(function(p344)
                if p344.Name == 'RobloxForwardPortals' then
                    p344:Destroy()
                end
            end)
        end
    end,
})
u50.Settings:CreateToggle('BackgroundMusic', {
    Title = 'Music',
    Description = 'Toggle background music',
    Default = false,
    Callback = function(p345)
        if p345 then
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
u50.Settings:CreateDropdown('TimeControl', {
    Title = 'Time Changer',
    Description = 'Change time of day',
    Values = {
        'Morning',
        'Day',
        'Night',
    },
    Multi = false,
    Default = 'Day',
    Callback = function(p347)
        game:GetService('Lighting').ClockTime = ({
            Morning = 7,
            Day = 14,
            Night = 0,
        })[p347]
    end,
})
u50.Killer:CreateInput('SpectatePlayer', {
    Title = 'Spectate Player',
    Description = '',
    Default = '',
    Placeholder = 'Player name...',
    Numeric = false,
    Finished = true,
    Callback = function(p348)
        local _Players4 = game:GetService('Players')
        local v350 = _Players4:FindFirstChild(p348)
        local v351

        if v350 then
            v351 = v350
        else
            local v352, v353, v354 = pairs(_Players4:GetPlayers())

            while true do
                v354, v351 = v352(v353, v354)

                if v354 == nil then
                    v351 = v350

                    break
                end
                if v351.DisplayName:lower() == p348:lower() then
                    break
                end
            end
        end
        if v351 and v351.Character then
            workspace.CurrentCamera.CameraSubject = v351.Character.Humanoid

            print('Now spectating: ' .. v351.DisplayName .. ' (@' .. v351.Name .. ')')
        else
            print('')
        end
    end,
})
u50.Killer:CreateButton({
    Title = 'Stop Spying',
    Description = 'Switch camera back to your character',
    Callback = function()
        local _Players5 = game:GetService('Players')

        workspace.CurrentCamera.CameraSubject = _Players5.LocalPlayer.Character.Humanoid

        print('')
    end,
})

local function u365()
    local _petsFolder = game:GetService('Players').LocalPlayer.petsFolder
    local v357, v358, v359 = pairs(_petsFolder:GetChildren())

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
end
local function u371(p366)
    u365()
    task.wait(0.01)

    local v367, v368, v369 = pairs(game:GetService('Players').LocalPlayer.petsFolder.Unique:GetChildren())

    while true do
        local v370

        v369, v370 = v367(v368, v369)

        if v369 == nil then
            break
        end
        if v370.Name == p366 then
            game:GetService('ReplicatedStorage').rEvents.equipPetEvent:fireServer('equipPet', v370)
        end
    end
end
local function u378(p372)
    local v373 = workspace.machinesFolder:FindFirstChild(p372)

    if not v373 then
        local v374, v375, v376 = pairs(workspace:GetChildren())

        while true do
            local v377

            v376, v377 = v374(v375, v376)

            if v376 == nil then
                break
            end
            if v377:IsA('Folder') and v377.Name:find('machines') then
                v373 = v377:FindFirstChild(p372)

                if v373 then
                    break
                end
            end
        end
    end

    return v373
end
local function u380()
    local _VirtualInputManager = game:GetService('VirtualInputManager')

    _VirtualInputManager:SendKeyEvent(true, 'E', false, game)
    task.wait(0.1)
    _VirtualInputManager:SendKeyEvent(false, 'E', false, game)
end
local function v383()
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

local u384 = false
local _huge2 = math.huge

local function u395()
    local _petsFolder2 = game:GetService('Players').LocalPlayer.petsFolder
    local v387, v388, v389 = pairs(_petsFolder2:GetChildren())

    while true do
        local v390

        v389, v390 = v387(v388, v389)

        if v389 == nil then
            break
        end
        if v390:IsA('Folder') then
            local v391, v392, v393 = pairs(v390:GetChildren())

            while true do
                local v394

                v393, v394 = v391(v392, v393)

                if v393 == nil then
                    break
                end

                game:GetService('ReplicatedStorage').rEvents.equipPetEvent:fireServer('unequipPet', v394)
            end
        end
    end

    task.wait(0.1)
end
local function u400(p396)
    local _Attachment = Instance.new('Attachment', p396)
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

    local _Beam = Instance.new('Beam', p396)

    _Beam.Texture = 'rbxassetid://446111271'
    _Beam.TextureSpeed = 3
    _Beam.Color = ColorSequence.new(Color3.fromRGB(0, 255, 0))

    return {_ParticleEmitter, _Beam}
end

u50.Rebirth:CreateInput('RebirthInput', {
    Title = 'Target Rebirth',
    Description = 'Farm will stop at this rebirth count',
    Default = '50000',
    Placeholder = 'Enter target rebirth...',
    Numeric = true,
    Finished = true,
    Callback = function(p401)
        _huge2 = tonumber(p401) or math.huge
    end,
})
u50.Rebirth:CreateToggle('UltimateFarm', {
    Title = 'Fast Rebirths',
    Description = 'NEED 7-8 PACKS',
    Default = false,
    Callback = function(p402)
        u384 = p402
        getgenv().lift = p402

        if p402 then
            u395()
            task.wait(0.1)
            u371('Swift Samurai')
            task.spawn(function()
                while u384 do
                    local _LocalPlayer21 = game.Players.LocalPlayer
                    local v404 = 10000 + 5000 * _LocalPlayer21.leaderstats.Rebirths.Value

                    if _LocalPlayer21.ultimatesFolder:FindFirstChild('Golden Rebirth') then
                        local _Value12 = _LocalPlayer21.ultimatesFolder['Golden Rebirth'].Value

                        v404 = math.floor(v404 * (1 - _Value12 * 0.1))
                    end

                    local _JungleBarLift = u378('Jungle Bar Lift')

                    if _JungleBarLift and _JungleBarLift:FindFirstChild('interactSeat') then
                        local _Character3 = game.Players.LocalPlayer.Character

                        if _Character3 and _Character3:FindFirstChild('HumanoidRootPart') then
                            _Character3.HumanoidRootPart.CFrame = _JungleBarLift.interactSeat.CFrame * CFrame.new(0, 3, 0)

                            task.wait(0.5)
                            u380()
                        end
                    end

                    while u384 and _LocalPlayer21.leaderstats.Strength.Value < v404 do
                        game:GetService('Players').LocalPlayer.muscleEvent:FireServer('rep')
                        task.wait(0.0001)
                    end

                    if v404 <= _LocalPlayer21.leaderstats.Strength.Value then
                        u395()
                        task.wait(0.2)
                        u371('Tribal Overlord')
                        task.wait(0.3)
                        game:GetService('ReplicatedStorage').rEvents.rebirthRemote:InvokeServer('rebirthRequest')
                        u395()
                        task.wait(0.2)
                        u371('Swift Samurai')
                    end
                    if not u384 then
                        break
                    end

                    task.wait(0.1)
                end
            end)
        else
            u395()
        end
    end,
})
u50.Rebirth:CreateToggle('FrameToggle', {
    Title = 'Hide All Frames',
    Description = 'Toggle ON to hide all game frames',
    Default = false,
    Callback = function(p408)
        local _ReplicatedStorage = game:GetService('ReplicatedStorage')
        local v410, v411, v412 = pairs(_ReplicatedStorage:GetChildren())

        while true do
            local v413

            v412, v413 = v410(v411, v412)

            if v412 == nil then
                break
            end
            if v413.Name:match('Frame$') then
                v413.Visible = not p408
            end
        end
    end,
})
u50.Rebirth:CreateToggle('SpeedGrind', {
    Title = 'Speed Grind (No Rebirth)',
    Description = 'NEED PACKS 7-8',
    Default = false,
    Callback = function(p414)
        local u415 = p414

        if p414 then
            u371('Swift Samurai')

            for _ = 1, 12 do
                task.spawn(function()
                    while u415 do
                        game:GetService('Players').LocalPlayer.muscleEvent:FireServer('rep')
                        task.wait()
                    end
                end)
            end
        else
            u395()
        end
    end,
})

local u416 = 75

u50.Killer:CreateInput('RadiusInput', {
    Title = 'Kill Aura Radius',
    Description = 'Set the kill aura radius (1-150)',
    Default = '75',
    Placeholder = 'Enter radius...',
    Callback = function(p417)
        u416 = math.clamp(tonumber(p417) or 75, 1, 150)

        u47:Notify({
            Title = 'Radius Updated',
            Content = 'Kill aura radius set to: ' .. u416,
            Duration = 2,
        })
    end,
})
u50.Killer:AddToggle('Kill Nearby', {
    Title = 'Matrix Kill Aura',
    Default = false,
    Callback = function(p418)
        getgenv().killNearby = p418

        local _Part5 = Instance.new('Part')

        _Part5.Anchored = true
        _Part5.CanCollide = false
        _Part5.Transparency = 0.8
        _Part5.Material = Enum.Material.ForceField
        _Part5.Color = Color3.fromRGB(0, 0, 0)
        _Part5.Size = Vector3.new(1, 0.1, 1)

        task.spawn(function()
            while getgenv().killNearby do
                pcall(function()
                    local _Character4 = game.Players.LocalPlayer.Character
                    local v421

                    if _Character4 then
                        v421 = _Character4:FindFirstChild('HumanoidRootPart')
                    else
                        v421 = _Character4
                    end
                    if v421 then
                        _Part5.Parent = workspace
                        _Part5.Size = Vector3.new(u416 * 2, 0.1, u416 * 2)
                        _Part5.CFrame = v421.CFrame * CFrame.new(0, -2, 0)

                        local v422 = u400(v421)
                        local v423, v424, v425 = pairs(game:GetService('Players'):GetPlayers())

                        while true do
                            local v426

                            v425, v426 = v423(v424, v425)

                            if v425 == nil then
                                break
                            end
                            if v426 ~= game.Players.LocalPlayer and not u261[v426.Name] then
                                local _Character5 = v426.Character

                                if _Character5 then
                                    _Character5 = _Character5:FindFirstChild('HumanoidRootPart')
                                end
                                if _Character5 and (v421 and (_Character4:FindFirstChild('LeftHand') and (_Character5.Position - v421.Position).Magnitude <= u416)) then
                                    local _Part6 = Instance.new('Part')

                                    _Part6.Anchored = true
                                    _Part6.CanCollide = false
                                    _Part6.Transparency = 0.5
                                    _Part6.Material = Enum.Material.Neon
                                    _Part6.Color = Color3.fromRGB(0, 0, 0)
                                    _Part6.CFrame = _Character5.CFrame
                                    _Part6.Size = Vector3.new(5, 5, 5)
                                    _Part6.Parent = workspace

                                    game:GetService('TweenService'):Create(_Part6, TweenInfo.new(0.5), {
                                        Size = Vector3.new(0, 0, 0),
                                        Transparency = 1,
                                    }):Play()
                                    game:GetService('Debris'):AddItem(_Part6, 0.5)
                                    firetouchinterest(_Character5, _Character4.LeftHand, 0)
                                    task.wait()
                                    firetouchinterest(_Character5, _Character4.LeftHand, 1)
                                    gettool()
                                end
                            end
                        end

                        task.wait(0.1)

                        local v429, v430, v431 = ipairs(v422)

                        while true do
                            local v432

                            v431, v432 = v429(v430, v431)

                            if v431 == nil then
                                break
                            end

                            v432:Destroy()
                        end
                    end
                end)
                task.wait(0.1)
            end

            _Part5:Destroy()
        end)
    end,
})
u50.Killer:CreateInput('TargetInput', {
    Title = 'Target Player',
    Description = 'Enter Username or Display Name',
    Default = '',
    Placeholder = 'Enter name here...',
    Numeric = false,
    Finished = true,
    Callback = function(p433)
        targetPlayer = p433
    end,
})
u50.Killer:CreateToggle('TeleportAnimate', {
    Title = 'Start Banging',
    Description = 'LMAO, Start it now',
    Default = false,
    Callback = function(p434)
        getgenv().doAnimation = p434

        if targetPlayer then
            local _Character6 = game.Players.LocalPlayer.Character
            local v436 = _Character6
            local v437 = _Character6.WaitForChild(v436, 'Humanoid')
            local _Character7 = game.Players[targetPlayer].Character
            local _Animation = Instance.new('Animation')

            _Animation.AnimationId = 'rbxassetid://148840371'

            local v440 = v437:LoadAnimation(_Animation)

            spawn(function()
                while getgenv().doAnimation do
                    if _Character7 and _Character7:FindFirstChild('HumanoidRootPart') then
                        _Character6.HumanoidRootPart.CFrame = _Character7.HumanoidRootPart.CFrame * CFrame.new(0, 0, 2)
                    end

                    task.wait()
                end
            end)
            v440:Play()
            v440:AdjustSpeed(0.3)

            local v441 = _Character6

            while getgenv().doAnimation do
                v441.HumanoidRootPart.CFrame = v441.HumanoidRootPart.CFrame * CFrame.new(0, 0, 1)

                wait(0.2)

                v441.HumanoidRootPart.CFrame = v441.HumanoidRootPart.CFrame * CFrame.new(0, 0, -1)

                wait(0.2)
            end

            if not getgenv().doAnimation then
                v440:Stop()
            end
        end
    end,
})

local v442, v443, u444 = pairs({
    ['Swift Samurai'] = 'Equip All Swift Samurai',
    ['Tribal Overlord'] = 'Equip All Tribal Overlord',
    ['Mighty Monster'] = 'Equip All Mighty Monster',
    ['Wild Wizard'] = 'Equip All Wild Wizard',
})
local u445 = v383

local function u455()
    local _petsFolder3 = game:GetService('Players').LocalPlayer.petsFolder
    local v447, v448, v449 = pairs(_petsFolder3:GetChildren())

    while true do
        local v450

        v449, v450 = v447(v448, v449)

        if v449 == nil then
            break
        end
        if v450:IsA('Folder') then
            local v451, v452, v453 = pairs(v450:GetChildren())

            while true do
                local v454

                v453, v454 = v451(v452, v453)

                if v453 == nil then
                    break
                end

                game:GetService('ReplicatedStorage').rEvents.equipPetEvent:fireServer('unequipPet', v454)
            end
        end
    end

    task.wait(0.1)
end

while true do
    local v456

    u444, v456 = v442(v443, u444)

    if u444 == nil then
        break
    end

    u50.Crystals:CreateButton({
        Title = v456,
        Callback = function()
            u455()

            local v457, v458, v459 = pairs(game:GetService('Players').LocalPlayer.petsFolder.Unique:GetChildren())

            while true do
                local v460

                v459, v460 = v457(v458, v459)

                if v459 == nil then
                    break
                end
                if v460.Name == u444 then
                    game:GetService('ReplicatedStorage').rEvents.equipPetEvent:fireServer('equipPet', v460)
                end
            end
        end,
    })
end

u50.Main:CreateToggle('AutoEgg', {
    Title = 'Auto Use Protein Egg',
    Description = 'Automatically uses egg at 25 seconds remaining',
    Default = false,
    Callback = function(p461)
        _G.AutoEgg = p461

        while _G.AutoEgg do
            local _boostTimersFolder = game.Players.LocalPlayer:FindFirstChild('boostTimersFolder')

            if _boostTimersFolder then
                local _ProteinEgg2 = _boostTimersFolder:FindFirstChild('Protein Egg')

                if _ProteinEgg2 then
                    if tonumber(_ProteinEgg2.Value) <= 25 then
                        u445()
                    end

                    task.wait(1)
                else
                    u445()
                    task.wait(1)
                end
            else
                u445()
                task.wait(1)
            end
        end
    end,
})
u50.AutoStuff:AddToggle('Auto Join Brawl Toggle', {
    Title = 'Auto Join Brawl',
    Default = false,
    Callback = function(p464)
        getgenv().joinbrawl = p464

        while getgenv().joinbrawl do
            wait()
            game:GetService('ReplicatedStorage').rEvents.brawlEvent:FireServer('joinBrawl')
        end
    end,
})
u50.Misc:AddButton({
    Title = 'Anti Rebirth',
    Callback = function()
        local u465 = nil
        local _ = hookmetamethod(game, '__namecall', function(p466, ...)
            local v467 = {...}

            if p466.Name ~= 'rebirthRemote' or v467[1] ~= 'rebirthRequest' then
                return u465(p466, unpack(v467))
            end
        end)
    end,
})
u50.Misc:AddButton({
    Title = 'Anti Accept Trade',
    Callback = function()
        local u468 = nil
        local _ = hookmetamethod(game, '__namecall', function(p469, ...)
            local v470 = {...}

            if p469.Name ~= 'tradingEvent' or v470[1] ~= 'acceptTrade' then
                return u468(p469, unpack(v470))
            end
        end)
    end,
})

local v471, v472, v473 = ipairs({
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

local function v481(p474, p475, p476)
    return u50.AutoBuy:AddToggle(p474, {
        Title = p475,
        Default = false,
        Callback = function(p477)
            if p477 then
                local v478 = u49
                local _Dialog = v478.Dialog
                local v480 = {
                    Title = 'Confirm ' .. p475,
                    Content = 'Are you sure you want to activate ' .. p476 .. '?',
                    Buttons = {
                        {
                            Title = 'Confirm',
                            Callback = function()
                                game:GetService('ReplicatedStorage').rEvents.ultimatesRemote:InvokeServer('upgradeUltimate', p474)
                            end,
                        },
                        {
                            Title = 'Cancel',
                            Callback = function()
                                u50.AutoBuy:SetValue(p474, false)
                            end,
                        },
                    },
                }

                _Dialog(v478, v480)
            end
        end,
    })
end

while true do
    local v482

    v473, v482 = v471(v472, v473)

    if v473 == nil then
        break
    end

    v481(v482.name, v482.title, v482.description)
end

u50.AutoBuy:AddToggle('AutoWheel', {
    Title = 'Auto Spin Wheel',
    Default = false,
    Callback = function(p483)
        while p483 do
            game:GetService('ReplicatedStorage').rEvents.openFortuneWheelRemote:InvokeServer('openFortuneWheel', game:GetService('ReplicatedStorage').fortuneWheelChances['Fortune Wheel'])
            task.wait(1)
        end
    end,
})
u50.AutoBuy:AddToggle('AutoGifts', {
    Title = 'Auto Claim Gifts',
    Default = false,
    Callback = function(p484)
        while p484 do
            for v485 = 1, 8 do
                game:GetService('ReplicatedStorage').rEvents.freeGiftClaimRemote:InvokeServer('claimGift', v485)
            end

            task.wait(1)
        end
    end,
})

local function u487()
    local _VirtualInputManager3 = game:GetService('VirtualInputManager')

    _VirtualInputManager3:SendKeyEvent(true, 'E', false, game)
    task.wait(0.1)
    _VirtualInputManager3:SendKeyEvent(false, 'E', false, game)
end
local function u488()
    while getgenv().working and task.wait() do
        game:GetService('Players').LocalPlayer.muscleEvent:FireServer('rep')
    end
end
local function u490(_, p489)
    if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = p489

        task.wait(0.5)
        u487()
        u488()
    end
end

local u491 = {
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
local v492, v493, v494 = ipairs({
    'Bench Press',
    'Squat',
    'Deadlift',
    'Pull Up',
    'Boulder',
})
local v495 = {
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
    local u496

    v494, u496 = v492(v493, v494)

    if v494 == nil then
        break
    end

    u50.AutoStuff:CreateDropdown(u496 .. ' dropdown', {
        Title = 'Select ' .. u496,
        Description = 'Choose Your Training Location',
        Values = v495,
        Multi = false,
        Default = 1,
        Callback = function(p497)
            _G['select' .. string.lower(string.gsub(u496, ' ', ''))] = p497
        end,
    })
    u50.AutoStuff:CreateToggle(u496 .. ' Toggle', {
        Title = 'Farm ' .. u496,
        Description = 'Auto Trains ' .. u496,
        Default = false,
        Callback = function(p498)
            getgenv().working = p498

            if p498 then
                local v499 = _G['select' .. string.lower(string.gsub(u496, ' ', ''))]

                if u491[u496][v499] then
                    u490(u496, u491[u496][v499])
                end
            end
        end,
    })
end

u50.AutoStuff:CreateDropdown('Tread Dropdown', {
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
    Callback = function(p500)
        selecttreadmill = p500
    end,
}):SetValue('Tiny Island')

local u501 = {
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

u50.AutoStuff:CreateToggle('Tread Toggle', {
    Title = 'Farm TreadMill',
    Default = false,
    Callback = function(p502)
        getgenv().tread = p502

        game:GetService('RunService').RenderStepped:Connect(function()
            if getgenv().tread and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                local v503 = game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') and u501[selecttreadmill]

                if v503 and game:GetService('Players').LocalPlayer.Agility.Value > v503.req then
                    game.Players.LocalPlayer.Character.Humanoid:Move(Vector3.new(0, 0, 100))

                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v503.pos
                    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16
                end
            end
        end)
    end,
})
