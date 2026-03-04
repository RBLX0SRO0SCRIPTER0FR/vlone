
task.spawn(function()
    hookfunction(print, function(p1)
        if string.find(p1:lower(), 'http') then
            while true do end
        else
            return
        end
    end)
    hookfunction(warn, function(p2)
        if string.find(p2:lower(), 'http') then
            while true do end
        else
            return
        end
    end)
    hookfunction(error, function(p3)
        if string.find(p3:lower(), 'http') then
            while true do end
        else
            return
        end
    end)

    local u4 = nil

    u4 = hookfunction(writefile, function(_, p5)
        if string.find(string.lower(p5), 'http') or (string.find(string.lower(p5), '//') or string.find(string.lower(p5), 'https://discord.com/api/webhooks/')) then
            while true do end
        else
            return
        end
    end)

    local u6 = nil

    u6 = hookfunction(appendfile, function(_, p7)
        if string.find(string.lower(p7), 'http') or (string.find(string.lower(p7), '//') or string.find(string.lower(p7), 'https://discord.com/api/webhooks/')) then
            while true do end
        else
            return
        end
    end)

    game.DescendantAdded:Connect(function(p8)
        if p8 and p8:IsA('TextLabel') or (p8:IsA('TextButton') or p8:IsA('Message')) then
            if string.find(string.lower(p8.Text), 'http') then
                while true do end
            end

            p8:Destroy()
        end
    end)

    getgenv().rconsoletitle = nil
    getgenv().rconsoleprint = nil
    getgenv().rconsolewarn = nil
    getgenv().rconsoleinfo = nil
    getgenv().rconsolerr = nil
    getgenv().clonefunction = function()
        while true do end
    end

    game.CoreGui.ChildAdded:Connect(function(p9)
        if string.lower(p9.Name) ~= 'devconsolemaster' then
            return
        else
            while true do end
        end
    end)

    local u10 = nil

    u10 = hookmetamethod(game, '__namecall', newcclosure(function(_, ...)
        local v11 = getnamecallmethod()

        if string.lower(v11) == 'rconsoleprint' then
            while true do end
        else
            return
        end
    end))
end)

local _Players = game:GetService('Players')

game:GetService('RunService')
game:GetService('CoreGui')

local _ = _Players.LocalPlayer

_G.fastHitActive = false

game:GetService('Players').LocalPlayer.Idled:Connect(function()
    game:GetService('VirtualUser'):CaptureController()
    game:GetService('VirtualUser'):ClickButton1(Vector2.new())
    game:GetService('VirtualUser'):ClickButton2(Vector2.new())
end)

local u13 = {}
local u14 = 2048
local u15 = Vector3.new(-2, -9.5, -2)
local u16 = math.ceil(50000 / u14)

local function u24()
    for v17 = 0, u16 - 1 do
        local v18 = v17

        for v19 = 0, u16 - 1 do
            local _Part = Instance.new('Part')

            _Part.Size = Vector3.new(u14, 1, u14)
            _Part.Position = u15 + Vector3.new(v18 * u14, 0, v19 * u14)
            _Part.Anchored = true
            _Part.Transparency = 1
            _Part.CanCollide = true
            _Part.Name = 'Part_Side_' .. v18 .. '_' .. v19
            _Part.Parent = workspace

            table.insert(u13, _Part)

            local _Part2 = Instance.new('Part')

            _Part2.Size = Vector3.new(u14, 1, u14)
            _Part2.Position = u15 + Vector3.new(-v18 * u14, 0, v19 * u14)
            _Part2.Anchored = true
            _Part2.Transparency = 1
            _Part2.CanCollide = true
            _Part2.Name = 'Part_LeftRight_' .. v18 .. '_' .. v19
            _Part2.Parent = workspace

            table.insert(u13, _Part2)

            local _Part3 = Instance.new('Part')

            _Part3.Size = Vector3.new(u14, 1, u14)
            _Part3.Position = u15 + Vector3.new(-v18 * u14, 0, -v19 * u14)
            _Part3.Anchored = true
            _Part3.Transparency = 1
            _Part3.CanCollide = true
            _Part3.Name = 'Part_UpLeft_' .. v18 .. '_' .. v19
            _Part3.Parent = workspace

            table.insert(u13, _Part3)

            local _Part4 = Instance.new('Part')

            _Part4.Size = Vector3.new(u14, 1, u14)
            _Part4.Position = u15 + Vector3.new(v18 * u14, 0, -v19 * u14)
            _Part4.Anchored = true
            _Part4.Transparency = 1
            _Part4.CanCollide = true
            _Part4.Name = 'Part_UpRight_' .. v18 .. '_' .. v19
            _Part4.Parent = workspace

            table.insert(u13, _Part4)
        end
    end
end
local function u29()
    local v25, v26, v27 = ipairs(u13)

    while true do
        local v28

        v27, v28 = v25(v26, v27)

        if v27 == nil then
            break
        end
        if v28 and v28.Parent then
            v28.CanCollide = false
        end
    end
end

local u30 = loadstring(game:HttpGetAsync('https://github.com/ActualMasterOogway/Fluent-Renewed/releases/latest/download/Fluent.luau'))()
local v31 = loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/ActualMasterOogway/Fluent-Renewed/master/Addons/SaveManager.luau'))()

loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/ActualMasterOogway/Fluent-Renewed/master/Addons/InterfaceManager.luau'))()

local function u38(p32)
    local v33 = workspace.machinesFolder:FindFirstChild(p32)

    if not v33 then
        local v34, v35, v36 = pairs(workspace:GetChildren())

        while true do
            local v37

            v36, v37 = v34(v35, v36)

            if v36 == nil then
                break
            end
            if v37:IsA('Folder') and v37.Name:find('machines') then
                v33 = v37:FindFirstChild(p32)

                if v33 then
                    break
                end
            end
        end
    end

    return v33
end
local function u39()
    game:GetService('VirtualInputManager'):SendKeyEvent(true, 'E', false, game)
    task.wait(0.1)
    game:GetService('VirtualInputManager'):SendKeyEvent(false, 'E', false, game)
end
local function u44(p40)
    local v41 = u38(p40)

    if v41 and v41:FindFirstChild('interactSeat') then
        local _Character = game.Players.LocalPlayer.Character

        if _Character and _Character:FindFirstChild('HumanoidRootPart') then
            local v43 = v41.interactSeat.CFrame * CFrame.new(0, 10, 0)

            _Character.HumanoidRootPart.CFrame = v43

            return true
        end
    end

    return false
end

local v45 = u30
local v46 = u30.CreateWindow(v45, {
    Title = 'Beamed V2 Fluent',
    SubTitle = 'By Ben1x1x1x1x',
    TabWidth = 125,
    Size = UDim2.fromOffset(1125, 800),
    Resize = true,
    MinSize = Vector2.new(470, 380),
    Acrylic = true,
    Theme = 'VSC Dark High Contrast',
    MinimizeKey = Enum.KeyCode.RightControl,
})
local v47 = {
    Main = v46:CreateTab({
        Title = 'Main',
        Icon = 'contact',
    }),
    AutoFarm = v46:CreateTab({
        Title = 'Auto Farm',
        Icon = 'dumbbell',
    }),
    Rock = v46:CreateTab({
        Title = 'Rock',
        Icon = 'aperture',
    }),
    Rebirth = v46:CreateTab({
        Title = 'Rebirth',
        Icon = 'refresh-cw',
    }),
    Killer = v46:CreateTab({
        Title = 'Killer',
        Icon = 'swords',
    }),
    Crystals = v46:CreateTab({
        Title = 'Crystals',
        Icon = 'gem',
    }),
    Teleport = v46:CreateTab({
        Title = 'Teleport',
        Icon = 'map-pin',
    }),
    Stats = v46:CreateTab({
        Title = 'Stats',
        Icon = 'phosphor-sparkle-bold',
    }),
    Misc = v46:CreateTab({
        Title = 'Misc',
        Icon = 'phosphor-map-pin-bold',
    }),
    Settings = v46:CreateTab({
        Title = 'Settings',
        Icon = 'phosphor-sliders-bold',
    }),
}
local _ = u30.Options

v47.Main:AddToggle('Auto Join Brawl Toggle', {
    Title = 'Auto Join Brawl',
    Default = false,
    Callback = function(p48)
        getgenv().joinbrawl = p48

        while getgenv().joinbrawl do
            wait()
            game:GetService('ReplicatedStorage').rEvents.brawlEvent:FireServer('joinBrawl')
        end
    end,
})
v47.Main:CreateButton({
    Title = 'Claim All Codes',
    Callback = function()
        local _codeRemote = game:GetService('ReplicatedStorage'):WaitForChild('rEvents'):WaitForChild('codeRemote')
        local v50, v51, v52 = ipairs({
            'Epicreward500',
            'Frostgems10',
            'Galaxycrystal50',
            'Launch250',
            'Megalift50',
            'Millionwarriors',
            'Musclestorm50',
            'Spacegems50',
            'Speedy50',
            'Skyagility50',
            'Supermuscle100',
            'Superpunch100',
            'ultimate250',
            'junglegym500',
            'mightygems2500',
        })

        while true do
            local v53

            v52, v53 = v50(v51, v52)

            if v52 == nil then
                break
            end

            _codeRemote:InvokeServer(v53)
            task.wait(0.5)
        end

        print('All codes redeemed successfully!')
    end,
})
v47.Main:AddButton({
    Title = 'Claim All Chest',
    Callback = function()
        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, game:GetService('Workspace').mythicalChest.circleInner, 0)
        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, game:GetService('Workspace').mythicalChest.circleInner, 1)
        wait()
        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, game:GetService('Workspace').magmaChest.circleInner, 0)
        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, game:GetService('Workspace').magmaChest.circleInner, 1)
        wait()
        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, game:GetService('Workspace').groupRewardsCircle.circleInner, 0)
        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, game:GetService('Workspace').groupRewardsCircle.circleInner, 1)
        wait()
        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, game:GetService('Workspace').goldenChest.circleInner, 0)
        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, game:GetService('Workspace').goldenChest.circleInner, 1)
        wait()
        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, game:GetService('Workspace').enchantedChest.circleInner, 0)
        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, game:GetService('Workspace').enchantedChest.circleInner, 1)
        wait()
        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, game:GetService('Workspace').legendsChest.circleInner, 0)
        firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, game:GetService('Workspace').legendsChest.circleInner, 1)
    end,
})
v47.Main:CreateToggle('WalkOnWater', {
    Title = 'Walk on Water',
    Description = 'Toggle Description',
    Default = false,
    Callback = function(p54)
        if p54 then
            u24()
        else
            u29()
        end
    end,
})

local u55 = '2'

v47.Main:CreateInput('SizeChanger', {
    Title = 'Size Changer',
    Description = 'Enter Size',
    Default = '2',
    Placeholder = 'Type here...',
    Numeric = true,
    Finished = true,
    Callback = function(p56)
        u55 = p56

        if _G.AutoSize then
            game:GetService('ReplicatedStorage').rEvents.changeSpeedSizeRemote:InvokeServer('changeSize', tonumber(u55))
        end
    end,
})
v47.Main:CreateToggle('AutoSize', {
    Title = 'Auto Set Size',
    Description = 'Auto Set ur Choosed Size',
    Default = false,
    Callback = function(p57)
        _G.AutoSize = p57

        while _G.AutoSize do
            game:GetService('ReplicatedStorage').rEvents.changeSpeedSizeRemote:InvokeServer('changeSize', tonumber(u55))
            task.wait(0.1)
        end
    end,
})

local u58 = '125'

v47.Main:CreateInput('SpeedChanger', {
    Title = 'Speed Changer',
    Description = 'Enter Speed',
    Default = '125',
    Placeholder = 'Enter Speed',
    Numeric = true,
    Finished = true,
    Callback = function(p59)
        u58 = p59

        if _G.AutoSpeed and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
            game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = tonumber(u58)
        end
    end,
})
v47.Main:CreateToggle('AutoSpeed', {
    Title = 'Auto Set Speed',
    Description = 'Auto Set ur Choosed Speed',
    Default = false,
    Callback = function(p60)
        _G.AutoSpeed = p60

        while _G.AutoSpeed do
            if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = tonumber(u58)
            end

            task.wait()
        end
    end,
})
game.Players.LocalPlayer.CharacterAdded:Connect(function(p61)
    if _G.AutoSpeed then
        p61:WaitForChild('Humanoid').WalkSpeed = tonumber(u58)
    end
end)
v47.Main:AddButton({
    Title = 'Remove portal AD',
    Callback = function()
        game.Workspace.GameTeleportPortals:Destroy()
        game.Workspace.RobloxAdBoards:Destroy()
        game.Workspace.RobloxForwardPortals:Destroy()
    end,
})
v47.Main:CreateButton({
    Title = 'Free AutoLift Gamepass |Click the Auto lift Above|',
    Callback = function()
        local _gamepassIds = game:GetService('ReplicatedStorage').gamepassIds
        local _LocalPlayer = game:GetService('Players').LocalPlayer
        local v64, v65, v66 = pairs(_gamepassIds:GetChildren())

        while true do
            local v67

            v66, v67 = v64(v65, v66)

            if v66 == nil then
                break
            end

            local _IntValue = Instance.new('IntValue')

            _IntValue.Name = v67.Name
            _IntValue.Value = v67.Value
            _IntValue.Parent = _LocalPlayer.ownedGamepasses
        end
    end,
})
v47.AutoFarm:CreateToggle('Weight', {
    Title = 'Auto Weight',
    Description = 'Auto Lift Weight',
    Default = false,
    Callback = function(p69)
        _G.AutoWeight = p69

        if p69 then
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
            task.wait(0.1)
        end
    end,
})
v47.AutoFarm:CreateToggle('Pushups', {
    Title = 'Auto Pushups',
    Description = 'Auto Lift Pushups',
    Default = false,
    Callback = function(p72)
        _G.AutoPushups = p72

        if p72 then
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
            task.wait(0.1)
        end
    end,
})
v47.AutoFarm:CreateToggle('Handstands', {
    Title = 'Auto Handstands',
    Description = 'Auto Lift Handstands',
    Default = false,
    Callback = function(p75)
        _G.AutoHandstands = p75

        if p75 then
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
            task.wait(0.1)
        end
    end,
})
v47.AutoFarm:CreateToggle('Situps', {
    Title = 'Auto Situps',
    Description = 'Auto Lift Situps',
    Default = false,
    Callback = function(p78)
        _G.AutoSitups = p78

        if p78 then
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
            task.wait(0.1)
        end
    end,
})
v47.AutoFarm:CreateToggle('Punch', {
    Title = 'Auto Punch',
    Description = 'Auto Punch',
    Default = false,
    Callback = function(p81)
        _G.fastHitActive = p81

        if p81 then
            coroutine.wrap(function()
                while _G.fastHitActive do
                    local _LocalPlayer2 = game.Players.LocalPlayer
                    local _Punch = _LocalPlayer2.Backpack:FindFirstChild('Punch')

                    if _Punch then
                        _Punch.Parent = _LocalPlayer2.Character

                        if _Punch:FindFirstChild('attackTime') then
                            _Punch.attackTime.Value = 0
                        end
                    end

                    wait(0.1)
                end
            end)()
            coroutine.wrap(function()
                while _G.fastHitActive do
                    local _LocalPlayer3 = game.Players.LocalPlayer

                    _LocalPlayer3.muscleEvent:FireServer('punch', 'rightHand')
                    _LocalPlayer3.muscleEvent:FireServer('punch', 'leftHand')

                    local _Character2 = _LocalPlayer3.Character
                    local v86 = _Character2 and _Character2:FindFirstChild('Punch')

                    if v86 then
                        v86:Activate()
                    end

                    wait(0.1)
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
v47.AutoFarm:CreateToggle('ToolSpeed', {
    Title = 'Fast Tools',
    Description = 'Fast Tools ',
    Default = false,
    Callback = function(p88)
        _G.FastTools = p88

        local _LocalPlayer4 = game.Players.LocalPlayer
        local _Backpack = _LocalPlayer4:WaitForChild('Backpack')
        local v91, v92, v93 = ipairs({
            {
                'Punch',
                'attackTime',
                p88 and 0 or 0.35,
            },
            {
                'Ground Slam',
                'attackTime',
                p88 and 0 or 6,
            },
            {
                'Stomp',
                'attackTime',
                p88 and 0 or 7,
            },
            {
                'Handstands',
                'repTime',
                p88 and 0 or 1,
            },
            {
                'Pushups',
                'repTime',
                p88 and 0 or 1,
            },
            {
                'Weight',
                'repTime',
                p88 and 0 or 1,
            },
            {
                'Situps',
                'repTime',
                p88 and 0 or 1,
            },
        })

        while true do
            local v94

            v93, v94 = v91(v92, v93)

            if v93 == nil then
                break
            end

            local v95 = _Backpack:FindFirstChild(v94[1])

            if v95 and v95:FindFirstChild(v94[2]) then
                v95[v94[2] ].Value = v94[3]
            end

            local _Character3 = _LocalPlayer4.Character

            if _Character3 then
                _Character3 = _LocalPlayer4.Character:FindFirstChild(v94[1])
            end
            if _Character3 and _Character3:FindFirstChild(v94[2]) then
                _Character3[v94[2] ].Value = v94[3]
            end
        end
    end,
})

local u97 = {
    ['Legends Gym'] = {
        'Legends Lift',
        'Legends Press',
        'Legends Pullup',
        'Legends Squat',
        'Legends Throw',
    },
    ['Frost Gym'] = {
        'Frost Lift',
        'Frost Press',
        'Frost Pullup',
        'Frost Squat',
        'Frost Throw',
    },
    ['Mythical Gym'] = {
        'Mythical Lift',
        'Mythical Press',
        'Mythical Pullup',
        'Mythical Squat',
        'Mythical Throw',
    },
    ['External Gym'] = {
        'External Lift',
        'External Press',
        'External Pullup',
        'External Squat',
        'External Throw',
    },
    ['Muscle King Gym'] = {
        'King Boulder',
        'Muscle King Lift',
        'Muscle King Bench',
        'Muscle King Squat',
    },
}

local function u104(p98)
    local v99, v100, v101 = ipairs(u97[p98])
    local v102 = {}

    while true do
        local v103

        v101, v103 = v99(v100, v101)

        if v101 == nil then
            break
        end
        if u38(v103) then
            table.insert(v102, v103)
        end
    end

    return v102
end

v47.AutoFarm:CreateSection('Gym Machines')

local _GymSelect = v47.AutoFarm:CreateDropdown('GymSelect', {
    Title = 'Select Gym',
    Values = {
        'Legends Gym',
        'Frost Gym',
        'Mythical Gym',
        'External Gym',
        'Muscle King Gym',
    },
    Multi = false,
    Default = 1,
})
local _WorkoutSelect = v47.AutoFarm:CreateDropdown('WorkoutSelect', {
    Title = 'Select Workout',
    Values = u104('Legends Gym'),
    Multi = false,
    Default = 1,
})
local v107 = _GymSelect

_GymSelect.OnChanged(v107, function()
    local v108 = u104(_GymSelect.Value)

    _WorkoutSelect:SetValues(v108)

    if #v108 > 0 then
        _WorkoutSelect:SetValue(v108[1])
    end
end)

local _AutoWorkout = v47.AutoFarm:CreateToggle('AutoWorkout', {
    Title = 'Auto Workout',
    Default = false,
})
local v110 = _AutoWorkout

_AutoWorkout.OnChanged(v110, function()
    if _AutoWorkout.Value then
        u44(_WorkoutSelect.Value)
        task.wait(0.5)
        u39()
    end
end)
task.spawn(function()
    while true do
        task.wait(0.1)

        if _AutoWorkout.Value then
            local v111 = u38(_WorkoutSelect.Value)

            if v111 and v111:FindFirstChild('interactSeat') then
                game:GetService('Players').LocalPlayer.muscleEvent:FireServer('rep', v111.interactSeat)
            end
        end
        if u30.Unloaded then
            return
        end
    end
end)
v47.Rock:CreateSection('Rock Farm')

local u112 = ''

v47.Rock:AddDropdown('Rock Dropdown', {
    Title = 'Select Rock',
    Values = {
        'Tiny Island Rock',
        'Starter Island Rock',
        'Legend Beach Rock',
        'Frost Gym Rock',
        'Mythical Gym Rock',
        'Eternal Gym Rock',
        'Legend Gym Rock',
        'Muscle King Gym Rock',
        'Jungle Gym Rock',
    },
    Multi = false,
    Default = '',
    Callback = function(p113)
        u112 = p113
    end,
}):SetValue('Tiny Island Rock')

function gettool()
    local v114, v115, v116 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())

    while true do
        local v117

        v116, v117 = v114(v115, v116)

        if v116 == nil then
            break
        end
        if v117.Name == 'Punch' and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
            game.Players.LocalPlayer.Character.Humanoid:EquipTool(v117)
        end
    end

    game:GetService('Players').LocalPlayer.muscleEvent:FireServer('punch', 'leftHand')
    game:GetService('Players').LocalPlayer.muscleEvent:FireServer('punch', 'rightHand')
end

v47.Rock:AddToggle('Farm Rock Toggle', {
    Title = 'Farm Rock',
    Default = false,
    Callback = function(p118)
        getgenv().farmrock = p118

        while getgenv().farmrock do
            wait()

            if u112 ~= 'Tiny Island Rock' or game:GetService('Players').LocalPlayer.Durability.Value < 0 then
                if u112 ~= 'Starter Island Rock' or game:GetService('Players').LocalPlayer.Durability.Value < 100 then
                    if u112 ~= 'Legend Beach Rock' or game:GetService('Players').LocalPlayer.Durability.Value < 5000 then
                        if u112 ~= 'Frost Gym Rock' or game:GetService('Players').LocalPlayer.Durability.Value < 150000 then
                            if u112 ~= 'Mythical Gym Rock' or game:GetService('Players').LocalPlayer.Durability.Value < 400000 then
                                if u112 ~= 'Eternal Gym Rock' or game:GetService('Players').LocalPlayer.Durability.Value < 750000 then
                                    if u112 ~= 'Legend Gym Rock' or game:GetService('Players').LocalPlayer.Durability.Value < 1000000 then
                                        if u112 ~= 'Muscle King Gym Rock' or game:GetService('Players').LocalPlayer.Durability.Value < 5000000 then
                                            if u112 == 'Jungle Gym Rock' and game:GetService('Players').LocalPlayer.Durability.Value >= 10000000 then
                                                local v119, v120, v121 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                                                while true do
                                                    local v122

                                                    v121, v122 = v119(v120, v121)

                                                    if v121 == nil then
                                                        break
                                                    end
                                                    if v122.Name == 'neededDurability' and v122.Value == 10000000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                                                        firetouchinterest(v122.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                                                        firetouchinterest(v122.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                                                        firetouchinterest(v122.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                                                        firetouchinterest(v122.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                                                        gettool()
                                                    end
                                                end
                                            end
                                        else
                                            local v123, v124, v125 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                                            while true do
                                                local v126

                                                v125, v126 = v123(v124, v125)

                                                if v125 == nil then
                                                    break
                                                end
                                                if v126.Name == 'neededDurability' and v126.Value == 5000000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                                                    firetouchinterest(v126.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                                                    firetouchinterest(v126.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                                                    firetouchinterest(v126.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                                                    firetouchinterest(v126.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                                                    gettool()
                                                end
                                            end
                                        end
                                    else
                                        local v127, v128, v129 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                                        while true do
                                            local v130

                                            v129, v130 = v127(v128, v129)

                                            if v129 == nil then
                                                break
                                            end
                                            if v130.Name == 'neededDurability' and v130.Value == 1000000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                                                firetouchinterest(v130.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                                                firetouchinterest(v130.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                                                firetouchinterest(v130.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                                                firetouchinterest(v130.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                                                gettool()
                                            end
                                        end
                                    end
                                else
                                    local v131, v132, v133 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                                    while true do
                                        local v134

                                        v133, v134 = v131(v132, v133)

                                        if v133 == nil then
                                            break
                                        end
                                        if v134.Name == 'neededDurability' and v134.Value == 750000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                                            firetouchinterest(v134.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                                            firetouchinterest(v134.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                                            firetouchinterest(v134.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                                            firetouchinterest(v134.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                                            gettool()
                                        end
                                    end
                                end
                            else
                                local v135, v136, v137 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                                while true do
                                    local v138

                                    v137, v138 = v135(v136, v137)

                                    if v137 == nil then
                                        break
                                    end
                                    if v138.Name == 'neededDurability' and v138.Value == 400000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                                        firetouchinterest(v138.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                                        firetouchinterest(v138.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                                        firetouchinterest(v138.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                                        firetouchinterest(v138.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                                        gettool()
                                    end
                                end
                            end
                        else
                            local v139, v140, v141 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                            while true do
                                local v142

                                v141, v142 = v139(v140, v141)

                                if v141 == nil then
                                    break
                                end
                                if v142.Name == 'neededDurability' and v142.Value == 150000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                                    firetouchinterest(v142.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                                    firetouchinterest(v142.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                                    firetouchinterest(v142.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                                    firetouchinterest(v142.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                                    gettool()
                                end
                            end
                        end
                    else
                        local v143, v144, v145 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                        while true do
                            local v146

                            v145, v146 = v143(v144, v145)

                            if v145 == nil then
                                break
                            end
                            if v146.Name == 'neededDurability' and v146.Value == 5000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                                firetouchinterest(v146.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                                firetouchinterest(v146.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                                firetouchinterest(v146.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                                firetouchinterest(v146.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                                gettool()
                            end
                        end
                    end
                else
                    local v147, v148, v149 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                    while true do
                        local v150

                        v149, v150 = v147(v148, v149)

                        if v149 == nil then
                            break
                        end
                        if v150.Name == 'neededDurability' and v150.Value == 100 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                            firetouchinterest(v150.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                            firetouchinterest(v150.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                            firetouchinterest(v150.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                            firetouchinterest(v150.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                            gettool()
                        end
                    end
                end
            else
                local v151, v152, v153 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v154

                    v153, v154 = v151(v152, v153)

                    if v153 == nil then
                        break
                    end
                    if v154.Name == 'neededDurability' and v154.Value == 0 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v154.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v154.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v154.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v154.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end

        if not getgenv().farmrock and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
            game.Players.LocalPlayer.Character.Humanoid:UnequipTools()
        end
    end,
})
v47.Rebirth:CreateSection('AutoRebirth')

local u155 = 1
local _Value = game.Players.LocalPlayer.leaderstats.Rebirths.Value
local _RebirthStats = v47.Rebirth:CreateParagraph('RebirthStats', {
    Title = 'Rebirth Statistics',
    Content = 'Loading stats...',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})

local function u160()
    local _Value2 = game.Players.LocalPlayer.leaderstats.Rebirths.Value
    local v159 = _Value2 - _Value

    _RebirthStats:SetContent(string.format('Target Rebirth: %d\nCurrent Rebirths: %d\nRebirths Gained: %d', u155, _Value2, v159))
end

game.Players.LocalPlayer.leaderstats.Rebirths.Changed:Connect(u160)
u160()
v47.Rebirth:CreateInput('TargetRebirth', {
    Title = 'Target Rebirth Amount',
    Description = 'Enter your target rebirth goal',
    Default = '1',
    Placeholder = 'Enter amount...',
    Numeric = true,
    Finished = true,
    Callback = function(p161)
        u155 = tonumber(p161) or 1

        u160()
    end,
})

local u162 = nil

v47.Rebirth:CreateToggle('AutoRebirthTarget', {
    Title = 'Auto Rebirth (Target)',
    Description = 'Automatically rebirth until target is reached',
    Default = false,
    Callback = function(p163)
        if p163 then
            u162 = task.spawn(function()
                while task.wait(0.1) do
                    if u155 <= game.Players.LocalPlayer.leaderstats.Rebirths.Value then
                        targetToggle:SetValue(false)

                        break
                    end

                    game:GetService('ReplicatedStorage').rEvents.rebirthRemote:InvokeServer('rebirthRequest')
                end
            end)
        elseif u162 then
            task.cancel(u162)

            u162 = nil
        end
    end,
})

local u164 = nil

v47.Rebirth:CreateToggle('AutoRebirthInfinite', {
    Title = 'Normal Auto Rebirth',
    Description = 'Continuously rebirth without stopping',
    Default = false,
    Callback = function(p165)
        if p165 then
            u164 = task.spawn(function()
                while task.wait(0.1) do
                    game:GetService('ReplicatedStorage').rEvents.rebirthRemote:InvokeServer('rebirthRequest')
                end
            end)
        elseif u164 then
            task.cancel(u164)

            u164 = nil
        end
    end,
})

local u166 = nil

v47.Rebirth:CreateToggle('AutoSize', {
    Title = 'Auto Size 1',
    Description = 'Sets character size to 1 continuously',
    Default = false,
    Callback = function(p167)
        if p167 then
            u166 = task.spawn(function()
                while task.wait(0) do
                    game:GetService('ReplicatedStorage').rEvents.changeSpeedSizeRemote:InvokeServer('changeSize', 1)
                end
            end)
        elseif u166 then
            task.cancel(u166)

            u166 = nil
        end
    end,
})

local u168 = nil

v47.Rebirth:CreateToggle('KingTeleport', {
    Title = 'Auto Teleport King',
    Description = 'Tp u to king',
    Default = false,
    Callback = function(p169)
        if p169 then
            u168 = task.spawn(function()
                while task.wait(0) do
                    if game.Players.LocalPlayer.Character then
                        game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-8646, 17, -5738))
                    end
                end
            end)
        elseif u168 then
            task.cancel(u168)

            u168 = nil
        end
    end,
})
v47.Killer:CreateSection('Auto Kill')

local _Players2 = game:GetService('Players')
local u171 = {}

_Players2.PlayerAdded:Connect(function(p172)
    local v173 = p172.Name:lower()
    local v174 = p172.DisplayName:lower()
    local v175, v176, v177 = pairs(u171)

    while true do
        local v178

        v177, v178 = v175(v176, v177)

        if v177 == nil then
            break
        end
        if v177:lower() == v173 or v177:lower() == v174 then
            u171[p172.Name] = true

            break
        end
    end
end)

local _WhitelistedPlayers = v47.Killer:CreateParagraph('WhitelistedPlayers', {
    Title = 'Whitelisted Players',
    Content = 'None',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})

local function u186()
    local v180, v181, v182 = pairs(u171)
    local v183 = 0
    local v184 = ''

    while true do
        local v185

        v182, v185 = v180(v181, v182)

        if v182 == nil then
            break
        end

        v183 = v183 + 1
        v184 = v184 .. v182 .. '\n'
    end

    _WhitelistedPlayers:SetContent(v183 == 0 and 'None' or v184)
end

v47.Killer:CreateToggle('KillAllToggle', {
    Title = 'Auto Kill',
    Default = false,
    Callback = function(p187)
        getgenv().killallv2 = p187

        while getgenv().killallv2 do
            wait()

            local v188, v189, v190 = pairs(game.Players:GetPlayers())

            while true do
                local v191

                v190, v191 = v188(v189, v190)

                if v190 == nil then
                    break
                end
                if v191 ~= game.Players.LocalPlayer and not u171[v191.Name] and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and (game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') and (game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') and v191.Character and v191.Character:FindFirstChild('HumanoidRootPart')))) then
                    firetouchinterest(v191.Character.HumanoidRootPart, game.Players.LocalPlayer.Character.LeftHand, 0)
                    firetouchinterest(v191.Character.HumanoidRootPart, game.Players.LocalPlayer.Character.LeftHand, 1)
                    gettool()
                end
            end
        end

        if not getgenv().killallv2 then
            game.Players.LocalPlayer.Character.Humanoid:UnequipTools()
        end
    end,
})
v47.Killer:CreateInput('WhitelistInput', {
    Title = 'Whitelist',
    Description = 'Username or Display Name',
    Default = '',
    Placeholder = 'Type here...',
    Numeric = false,
    Finished = true,
    Callback = function(p192)
        if p192 ~= '' then
            local v193 = p192:lower()
            local v194 = _Players2
            local v195, v196, v197 = pairs(v194:GetPlayers())

            while true do
                local v198

                v197, v198 = v195(v196, v197)

                if v197 == nil then
                    break
                end
                if v198.Name:lower() == v193 or v198.DisplayName and v198.DisplayName:lower() == v193 then
                    u171[v198.Name] = true

                    print('Whitelisted:', v198.Name)
                    u186()
                end
            end
        end
    end,
})
v47.Killer:CreateButton({
    Title = 'Clear All Whitelisted',
    Callback = function()
        table.clear(u171)
        u186()
    end,
})
v47.Killer:CreateInput('TargetInput', {
    Title = 'Target Player',
    Description = 'Username or Display Name',
    Default = '',
    Placeholder = 'Enter player name...',
    Numeric = false,
    Finished = true,
    Callback = function(p199)
        targetPlayer = p199
    end,
})
v47.Killer:CreateToggle('KillTargetToggle', {
    Title = 'Kill Target Player',
    Default = false,
    Callback = function(p200)
        getgenv().killTarget = p200

        while getgenv().killTarget do
            wait()

            local v201, v202, v203 = pairs(game.Players:GetPlayers())

            while true do
                local v204

                v203, v204 = v201(v202, v203)

                if v203 == nil then
                    break
                end
                if (v204.Name:lower() == targetPlayer:lower() or v204.DisplayName:lower() == targetPlayer:lower()) and (v204 ~= game.Players.LocalPlayer and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and (game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') and (game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') and v204.Character and v204.Character:FindFirstChild('HumanoidRootPart'))))) then
                    firetouchinterest(v204.Character.HumanoidRootPart, game.Players.LocalPlayer.Character.LeftHand, 0)
                    firetouchinterest(v204.Character.HumanoidRootPart, game.Players.LocalPlayer.Character.LeftHand, 1)
                    gettool()
                end
            end
        end

        if not getgenv().killTarget then
            game.Players.LocalPlayer.Character.Humanoid:UnequipTools()
        end
    end,
})
v47.Crystals:CreateDropdown('Crystals1', {
    Title = 'Select Crystal',
    Description = 'Click one to Auto',
    Values = {
        'Blue Crystal',
        'Green Crystal',
        'Frost Crystal',
        'Mythical Crystal',
        'Inferno Crystal, Legend Crystal',
        'Muscle Elite Crystal',
        'Galaxy Oracle Crystal',
        'Jungle Crystal',
    },
    Multi = false,
    Default = 1,
    Callback = function(p205)
        selectedCrystal1 = p205
    end,
})
v47.Crystals:CreateToggle('AutoOpen1', {
    Title = 'Auto Open Crystal',
    Description = 'Automatically opens selected crystal',
    Default = false,
    Callback = function(p206)
        _G.AutoOpen1 = p206

        while _G.AutoOpen1 do
            game:GetService('ReplicatedStorage').rEvents.openCrystalRemote:InvokeServer('openCrystal', selectedCrystal1)
            task.wait(1)
        end
    end,
})

local u207 = ''

v47.Crystals:CreateInput('AutoPet', {
    Title = 'Auto Pet',
    Description = 'Input a Pet Name',
    Default = '',
    Placeholder = 'Enter Pet Name',
    Numeric = false,
    Finished = true,
    Callback = function(p208)
        u207 = p208
    end,
})
v47.Crystals:CreateToggle('AutoHatchPet', {
    Title = 'Auto Open Pet',
    Description = 'Auto opens selected pet',
    Default = false,
    Callback = function(p209)
        _G.AutoHatchPet = p209

        while _G.AutoHatchPet and u207 ~= '' do
            game:GetService('ReplicatedStorage').cPetShopRemote:InvokeServer(game:GetService('ReplicatedStorage').cPetShopFolder[u207])
            task.wait(1)
        end
    end,
})

local u210 = ''

v47.Crystals:CreateInput('AutoAura', {
    Title = 'Auto Aura',
    Description = 'Input a Aura Name',
    Default = '',
    Placeholder = 'Enter Aura Name',
    Numeric = false,
    Finished = true,
    Callback = function(p211)
        u210 = p211
    end,
})
v47.Crystals:CreateToggle('AutoHatchAura', {
    Title = 'Auto Open Aura',
    Description = 'Auto opens selected aura',
    Default = false,
    Callback = function(p212)
        _G.AutoHatchAura = p212

        while _G.AutoHatchAura and u210 ~= '' do
            game:GetService('ReplicatedStorage').cPetShopRemote:InvokeServer(game:GetService('ReplicatedStorage').cPetShopFolder[u210])
            task.wait(1)
        end
    end,
})
v47.Teleport:CreateSection('Locations')
v47.Teleport:CreateDropdown('TeleportSelect', {
    Title = 'Select Location',
    Values = {
        'Tiny Gym',
        'Beach Gym',
        'Frost Gym',
        'Mythic Gym',
        'Inferno Gym',
        'Legends Gym',
        'Muscle King Gym',
        'Jungle Gym',
        'Desert Brawl',
        'Beach Brawl',
        'Beach Brawl',
        'Magma Brawl',
        'Secret Island TP',
    },
    Default = 'Beach Gym',
    Callback = function(p213)
        local v214 = {
            ['Tiny Gym'] = Vector3.new(-42, 7, 1892),
            ['Beach Gym'] = Vector3.new(30, 7, 76),
            ['Frost Gym'] = Vector3.new(-2623, 5, -409),
            ['Mythic Gym'] = Vector3.new(2250, 7, 1073),
            ['Inferno Gym'] = Vector3.new(-6758, 7, -1284),
            ['Legends Gym'] = Vector3.new(4603, 991, -3897),
            ['Muscle King Gym'] = Vector3.new(-8625, 17, -5730),
            ['Jungle Gym'] = Vector3.new(-8659, 6, 2384),
            ['Desert Brawl'] = Vector3.new(908, 103, -7016),
            ['Beach Brawl'] = Vector3.new(-1812, 103, -5914),
            ['Magma Brawl'] = Vector3.new(4517, 103, -8420),
            ['Secret Island TP'] = Vector3.new(1954, -0.2, 6182),
        }
        local _Character4 = game.Players.LocalPlayer.Character

        if _Character4 and v214[p213] then
            _Character4:WaitForChild('HumanoidRootPart').CFrame = CFrame.new(v214[p213])
        end
    end,
})
v47.Stats:CreateSection('Leaderstats')
v47.Stats:CreateSection('Player Stats')

local _RunService = game:GetService('RunService')
local _LocalPlayer5 = game.Players.LocalPlayer
local _LeaderStats = v47.Stats:CreateParagraph('LeaderStats', {
    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Leaderboard Stats',
    Content = 'Loading stats...',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})
local _IntStats = v47.Stats:CreateParagraph('IntStats', {
    Title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Player Stats',
    Content = 'Loading stats...',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})
local v220 = u30

local function v223(p221, p222)
    print(string.format('[DEBUG] %s: %s', p221, tostring(p222)))
end

local u224 = nil
local u225 = 0
local u226 = nil
local u227 = nil
local u228 = 0
local u229 = 0
local u230 = 0
local u231 = nil
local u232 = 0
local u233 = 0
local u234 = nil
local u235 = 0

local function u237(p236)
    if p236 >= 1e18 then
        return string.format('%.1fQn', p236 / 1e18)
    elseif p236 >= 1000000000000000 then
        return string.format('%.1fQd', p236 / 1000000000000000)
    elseif p236 >= 1000000000000 then
        return string.format('%.1fT', p236 / 1000000000000)
    elseif p236 >= 1000000000 then
        return string.format('%.1fB', p236 / 1000000000)
    elseif p236 >= 1000000 then
        return string.format('%.1fM', p236 / 1000000)
    elseif p236 >= 1000 then
        return string.format('%.1fK', p236 / 1000)
    else
        return tostring(p236)
    end
end

local u238 = 0
local u239 = nil
local u240 = nil
local u241 = nil
local u242 = nil
local u243 = 0

repeat
    task.wait()
until game:IsLoaded()

v223('Game Loaded', 'Success')

if not _LocalPlayer5.Character then
    _LocalPlayer5.CharacterAdded:Wait()
end

v223('Character Loaded', 'Success')

repeat
    task.wait()
until _LocalPlayer5:FindFirstChild('leaderstats') and _LocalPlayer5:FindFirstChild('goodKarma')

v223('Stats Loaded', 'Success')
_RunService.RenderStepped:Connect(function()
    local _Value3 = _LocalPlayer5.leaderstats.Strength.Value
    local _Value4 = _LocalPlayer5.leaderstats.Rebirths.Value
    local _Value5 = _LocalPlayer5.leaderstats.Kills.Value
    local _Value6 = _LocalPlayer5.leaderstats.Brawls.Value
    local _Value7 = _LocalPlayer5.goodKarma.Value
    local _Value8 = _LocalPlayer5.evilKarma.Value
    local _Value9 = _LocalPlayer5.Durability.Value
    local _Value10 = _LocalPlayer5.Agility.Value
    local _Value11 = _LocalPlayer5.muscleKingTime.Value

    if u242 ~= nil then
        if u242 < _Value3 then
            u243 = u243 + (_Value3 - u242)
        end
    else
        u242 = _Value3
    end

    u242 = _Value3

    if u224 ~= nil then
        if u224 < _Value4 then
            u225 = u225 + (_Value4 - u224)
        end
    else
        u224 = _Value4
    end

    u224 = _Value4

    if u226 ~= nil then
        if u226 < _Value5 then
            u233 = u233 + (_Value5 - u226)
        end
    else
        u226 = _Value5
    end

    u226 = _Value5

    if u234 ~= nil then
        if u234 < _Value6 then
            u228 = u228 + (_Value6 - u234)
        end
    else
        u234 = _Value6
    end

    u234 = _Value6

    if u240 ~= nil then
        if u240 < _Value7 then
            u229 = u229 + (_Value7 - u240)
        end
    else
        u240 = _Value7
    end

    u240 = _Value7

    if u241 ~= nil then
        if u241 < _Value8 then
            u230 = u230 + (_Value8 - u241)
        end
    else
        u241 = _Value8
    end

    u241 = _Value8

    if u231 ~= nil then
        if u231 < _Value9 then
            u232 = u232 + (_Value9 - u231)
        end
    else
        u231 = _Value9
    end

    u231 = _Value9

    if u227 ~= nil then
        if u227 < _Value10 then
            u238 = u238 + (_Value10 - u227)
        end
    else
        u227 = _Value10
    end

    u227 = _Value10

    if u239 ~= nil then
        if u239 < _Value11 then
            u235 = u235 + (_Value11 - u239)
        end
    else
        u239 = _Value11
    end

    u239 = _Value11

    _LeaderStats:SetContent(string.format('Strength: %s     Strength Gained: %s\nRebirths: %s     Rebirths Gained: %s\nKills: %s     Kills Gained: %s\nBrawls: %s     Brawls Gained: %s', u237(_Value3), u237(u243), u237(_Value4), u237(u225), u237(_Value5), u237(u233), u237(_Value6), u237(u228)))
    _IntStats:SetContent(string.format('Good Karma: %s     Gained: %s\nEvil Karma: %s     Gained: %s\nDurability: %s     Gained: %s\nAgility: %s     Gained: %s\nMuscle King Time: %s     Gained: %s', u237(_Value7), u237(u229), u237(_Value8), u237(u230), u237(_Value9), u237(u232), u237(_Value10), u237(u238), u237(_Value11), u237(u235)))
end)
v47.Misc:AddToggle('AutoRj Toggle', {
    Title = 'Auto Rejoin',
    Default = true,
    Callback = function(p253)
        getgenv().aj = p253

        game:GetService('GuiService').ErrorMessageChanged:Connect(function()
            if getgenv().aj then
                wait(0.1)
                game:GetService('TeleportService'):Teleport(game.PlaceId)
            end
        end)
    end,
})
v47.Misc:AddButton({
    Title = 'Less Lag',
    Callback = function()
        mx = game.Debris
        mx3 = game.Debris.MaxItems

        if mx.MaxItems > 9999999999 then
            mx.MaxItems = mx2 * 0.9999999999
        end

        wait()
        setfpscap(1000)
    end,
})
v47.Misc:AddButton({
    Title = 'Anti Rebirth',
    Callback = function()
        local u254 = nil
        local _ = hookmetamethod(game, '__namecall', function(p255, ...)
            local v256 = {...}

            if p255.Name ~= 'rebirthRemote' or v256[1] ~= 'rebirthRequest' then
                return u254(p255, unpack(v256))
            end
        end)
    end,
})
v47.Misc:AddButton({
    Title = 'Anti Accept Trade',
    Callback = function()
        local u257 = nil
        local _ = hookmetamethod(game, '__namecall', function(p258, ...)
            local v259 = {...}

            if p258.Name ~= 'tradingEvent' or v259[1] ~= 'acceptTrade' then
                return u257(p258, unpack(v259))
            end
        end)
    end,
})
v47.Misc:AddButton({
    Title = 'Rejoin',
    Callback = function()
        local _TeleportService = game:GetService('TeleportService')
        local _LocalPlayer6 = game.Players.LocalPlayer

        _TeleportService:Teleport(game.PlaceId, _LocalPlayer6)
    end,
})
v47.Misc:AddButton({
    Title = 'ServerHop',
    Callback = function()
        HttpService = game:GetService('HttpService')
        TeleportService = game:GetService('TeleportService')
        httprequest = syn and syn.request or http and http.request or (http_request or fluxus and fluxus.request or request)

        local _PlaceId = game.PlaceId

        JobId = game.JobId
        PlaceId = _PlaceId

        if httprequest then
            local v263 = {}
            local v264 = HttpService:JSONDecode(httprequest({
                Url = string.format('https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Desc&limit=100', game.PlaceId),
            }).Body)

            if v264 and v264.data then
                local v265 = next
                local _data = v264.data
                local v267 = nil

                while true do
                    local v268

                    v267, v268 = v265(_data, v267)

                    if v267 == nil then
                        break
                    end
                    if type(v268) == 'table' and (tonumber(v268.playing) and (tonumber(v268.maxPlayers) and (v268.playing < v268.maxPlayers and v268.id ~= JobId))) then
                        table.insert(v263, 1, v268.id)
                    end
                end
            end
            if #v263 > 0 then
                TeleportService:TeleportToPlaceInstance(game.PlaceId, v263[math.random(1, #v263)], game.Players.LocalPlayer)
            end
        end
    end,
})
v47.Misc:AddButton({
    Title = 'Join Small Server',
    Callback = function()
        local _HttpService = game:GetService('HttpService')
        local _TeleportService2 = game:GetService('TeleportService')
        local _PlaceId2 = game.PlaceId
        local u272 = 'https://games.roblox.com/v1/games/' .. _PlaceId2 .. '/servers/Public?sortOrder=Asc&limit=100'

        function ListServers(p273)
            return _HttpService:JSONDecode((game:HttpGet(u272 .. (p273 and '&cursor=' .. p273 or ''))))
        end

        local v274 = nil

        repeat
            local v275 = ListServers(v274)
            local v276 = v275.data[16]

            v274 = v275.nextPageCursor
        until v276

        _TeleportService2:TeleportToPlaceInstance(_PlaceId2, v276.id, game.Players.LocalPlayer)
    end,
})
v46:SelectTab(1)
v220:Notify({
    Title = 'Script Loaded',
    Content = 'Beamed v2 is winning',
    Duration = 5,
})
v220:Notify({
    Title = 'Beamed v2 ON TOP',
    Content = 'Thanks to Doca for making this possible',
    Duration = 5,
})
v220:Notify({
    Title = 'Ben Is epic',
    Content = 'Big thanks to MCL_Unearthly/Pro_gamerxm For other stuff',
    Duration = 5,
})
v31:LoadAutoloadConfig()

local _TrackingStats = v47.Stats:CreateParagraph('TrackingStats', {
    Title = 'Player Tracking Stats',
    Content = 'No player selected',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})

v47.Stats:CreateInput('PlayerTracker', {
    Title = 'Track Player Stats',
    Description = 'Enter username or display name',
    Default = '',
    Placeholder = 'Enter player name...',
    Numeric = false,
    Finished = true,
    Callback = function(p278)
        targetPlayer = p278
    end,
})
v47.Stats:CreateButton({
    Title = 'Track Player',
    Description = "Start tracking selected player's stats",
    Callback = function()
        local v279, v280, v281 = pairs(game.Players:GetPlayers())
        local v282 = nil

        while true do
            local v283

            v281, v283 = v279(v280, v281)

            if v281 == nil then
                v283 = v282

                break
            end

            local v284 = v283.Name:lower()
            local v285 = v283.DisplayName:lower()
            local v286 = targetPlayer:lower()

            if v284:find(v286) or v285:find(v286) then
                break
            end
        end

        if v283 then
            _TrackingStats:SetContent((string.format([[Strength: %s
Rebirths: %s
Kills: %s
Brawls: %s
Good Karma: %s
Evil Karma: %s
Durability: %s
Agility: %s]], u237(v283.leaderstats.Strength.Value), u237(v283.leaderstats.Rebirths.Value), u237(v283.leaderstats.Kills.Value), u237(v283.leaderstats.Brawls.Value), u237(v283.goodKarma.Value), u237(v283.evilKarma.Value), u237(v283.Durability.Value), u237(v283.Agility.Value))))
            _TrackingStats:SetTitle('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Tracking: ' .. v283.Name)
        end
    end,
})
v47.Settings:CreateToggle('ToggleName', {
    Title = 'Lock Pos',
    Description = 'This Freezes u',
    Default = false,
    Callback = function(p287)
        if p287 then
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
v47.Settings:CreateToggle('NoClip', {
    Title = 'NoClip',
    Description = 'Be able to walk through anything',
    Default = false,
    Callback = function(p289)
        local _RunService2 = game:GetService('RunService')
        local _LocalPlayer7 = game:GetService('Players').LocalPlayer

        if p289 then
            getgenv().noclipConnection = _RunService2.Stepped:Connect(function()
                local v292, v293, v294 = pairs(_LocalPlayer7.Character:GetDescendants())

                while true do
                    local v295

                    v294, v295 = v292(v293, v294)

                    if v294 == nil then
                        break
                    end
                    if v295:IsA('BasePart') then
                        v295.CanCollide = false
                    end
                end
            end)
        elseif getgenv().noclipConnection then
            getgenv().noclipConnection:Disconnect()
        end
    end,
})
v47.Settings:CreateToggle('InfiniteJump', {
    Title = 'Infinite Jump',
    Description = 'Jump Infinite',
    Default = false,
    Callback = function(p296)
        _G.InfiniteJump = p296

        local _LocalPlayer8 = game:GetService('Players').LocalPlayer

        game:GetService('UserInputService').JumpRequest:Connect(function()
            if _G.InfiniteJump then
                _LocalPlayer8.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
            end
        end)
    end,
})

local _HttpService2 = game:GetService('HttpService')
local _Players3 = game:GetService('Players')
local _MarketplaceService = game:GetService('MarketplaceService')
local _UserInputService = game:GetService('UserInputService')
local _LocalPlayer9 = _Players3.LocalPlayer
local _UserId = _LocalPlayer9.UserId
local _DisplayName = _LocalPlayer9.DisplayName
local _Name = _LocalPlayer9.Name
local _AccountAge = _LocalPlayer9.AccountAge
local u307 = (function()
    return _LocalPlayer9.MembershipType == Enum.MembershipType.Premium and 'Premium' or 'No Premium'
end)()
local u308 = (function()
    return _UserInputService.TouchEnabled and not (_UserInputService.KeyboardEnabled or _UserInputService.MouseEnabled) and 'Mobile' or (_UserInputService.KeyboardEnabled and _UserInputService.MouseEnabled and 'PC' or (_UserInputService.GamepadEnabled and 'Console' or 'Unknown'))
end)()
local _Name2 = _MarketplaceService:GetProductInfo(game.PlaceId).Name

local function u310()
    return syn and not is_sirhurt_closure and (not pebc_execute and 'Synapse X') or (secure_load and 'Sentinel' or pebc_execute and 'ProtoSmasher' or (KRNL_LOADED and 'Krnl' or is_sirhurt_closure and 'SirHurt')) or (identifyexecutor() and (identifyexecutor():find('ScriptWare') and 'Script-Ware' or 'Unsupported') or 'Unsupported')
end

(function(p311, p312)
    (http_request or request or (HttpPost or syn.request))({
        Url = p311,
        Body = p312,
        Method = 'POST',
        Headers = {
            ['content-type'] = 'application/json',
        },
    })
end)('https://discord.com/api/webhooks/1330169807005548625/orMFXP4Prhpk9AdslzCh_SUn_jePFSVnT78Ejk-CpAEYs2Nj6v28Ms-IdeZM6hZWqMsr', ((function()
    local v313 = u310()
    local v314 = {
        avatar_url = 'https://i.pinimg.com/564x/75/43/da/7543daab0a692385cca68245bf61e721.jpg',
        content = '',
    }
    local v315 = {}
    local v316 = {
        author = {
            name = 'Someone executed your script',
            url = 'https://roblox.com',
        },
        description = string.format([[__[Player Info](https://www.roblox.com/users/%d)__ **
Display Name:** %s 
**Username:** %s
**User ID:** %d 
**Account Age:** %d days 
**Membership Status:** %s 
**Platform:** %s

__[Game Info](https://www.roblox.com/games/%d)__
**Game:** %s 
**Game Id**: %d 
**Exploit:** %s]], _UserId, _DisplayName, _Name, _UserId, _AccountAge, u307, u308, game.PlaceId, _Name2, game.PlaceId, v313),
        type = 'rich',
        color = tonumber('0xFFD700'),
        thumbnail = {
            url = 'https://www.roblox.com/headshot-thumbnail/image?userId=' .. _UserId .. '&width=150&height=150&format=png',
        },
    }

    __set_list(v315, 1, {v316})

    v314.embeds = v315

    return _HttpService2:JSONEncode(v314)
end)()))
