
local u1 = loadstring(game:HttpGetAsync('https://github.com/ActualMasterOogway/Fluent-Renewed/releases/latest/download/Fluent.luau'))()
local v2 = loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/ActualMasterOogway/Fluent-Renewed/master/Addons/SaveManager.luau'))()

loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/ActualMasterOogway/Fluent-Renewed/master/Addons/InterfaceManager.luau'))()

local u3 = u1:CreateWindow({
    Title = 'ZenX Hub',
    SubTitle = 'By ZORO',
    TabWidth = 125,
    Size = UDim2.fromOffset(830, 525),
    Resize = true,
    MinSize = Vector2.new(470, 380),
    Acrylic = true,
    Theme = 'DuoTone Dark Sea',
    MinimizeKey = Enum.KeyCode.RightControl,
})
local u4 = {
    Main = u3:CreateTab({
        Title = 'Main',
        Icon = 'phosphor-house-bold',
    }),
    AutoBuy = u3:CreateTab({
        Title = 'Auto Buy',
        Icon = 'phosphor-shopping-cart-bold',
    }),
    AutoStuff = u3:CreateTab({
        Title = 'Auto Stuff',
        Icon = 'phosphor-robot-bold',
    }),
    AutoFarm = u3:CreateTab({
        Title = 'Auto Farm',
        Icon = 'phosphor-robot-bold',
    }),
    Rebirth = u3:CreateTab({
        Title = 'Rebirth',
        Icon = 'phosphor-arrows-clockwise-bold',
    }),
    Killer = u3:CreateTab({
        Title = 'Killer',
        Icon = 'phosphor-sword-bold',
    }),
    Crystals = u3:CreateTab({
        Title = 'Crystals',
        Icon = 'phosphor-diamond-bold',
    }),
    Teleport = u3:CreateTab({
        Title = 'Teleport',
        Icon = 'phosphor-dog-bold',
    }),
    Stats = u3:CreateTab({
        Title = 'Stats',
        Icon = 'phosphor-sparkle-bold',
    }),
    Misc = u3:CreateTab({
        Title = 'Misc',
        Icon = 'phosphor-map-pin-bold',
    }),
    Settings = u3:CreateTab({
        Title = 'Settings',
        Icon = 'phosphor-sliders-bold',
    }),
}
local _ = u1.Options
local _BasicControls = u4.Main:CreateSection('Basic Controls')
local u6 = '2'

_BasicControls:AddInput('SizeChanger', {
    Title = 'Size Changer',
    Description = 'Enter Size',
    Default = '2',
    Placeholder = 'Type here...',
    Numeric = true,
    Finished = true,
    Callback = function(p7)
        u6 = p7

        if _G.AutoSize then
            game:GetService('ReplicatedStorage').rEvents.changeSpeedSizeRemote:InvokeServer('changeSize', tonumber(u6))
        end
    end,
})
u4.Main:CreateToggle('AutoSize', {
    Title = 'Auto Set Size',
    Description = 'Auto Set ur Choosed Size',
    Default = false,
    Callback = function(p8)
        _G.AutoSize = p8

        while _G.AutoSize do
            game:GetService('ReplicatedStorage').rEvents.changeSpeedSizeRemote:InvokeServer('changeSize', tonumber(u6))
            task.wait(0.1)
        end
    end,
})

local u9 = '125'

u4.Main:CreateInput('SpeedChanger', {
    Title = 'Speed Changer',
    Description = 'Enter Speed',
    Default = '125',
    Placeholder = 'Enter Speed',
    Numeric = true,
    Finished = true,
    Callback = function(p10)
        u9 = p10

        if _G.AutoSpeed and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
            game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = tonumber(u9)
        end
    end,
})
u4.Main:CreateToggle('AutoSpeed', {
    Title = 'Auto Set Speed',
    Description = 'Auto Set ur Choosed Speed',
    Default = false,
    Callback = function(p11)
        _G.AutoSpeed = p11

        while _G.AutoSpeed do
            if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = tonumber(u9)
            end

            task.wait()
        end
    end,
})
u4.Main:CreateButton({
    Title = 'Free AutoLift Gamepass',
    Callback = function()
        local _gamepassIds = game:GetService('ReplicatedStorage').gamepassIds
        local _LocalPlayer = game:GetService('Players').LocalPlayer
        local v14, v15, v16 = pairs(_gamepassIds:GetChildren())

        while true do
            local v17

            v16, v17 = v14(v15, v16)

            if v16 == nil then
                break
            end

            local _IntValue = Instance.new('IntValue')

            _IntValue.Name = v17.Name
            _IntValue.Value = v17.Value
            _IntValue.Parent = _LocalPlayer.ownedGamepasses
        end
    end,
})
u4.Main:CreateToggle('WalkOnWater', {
    Title = 'Walk on Water',
    Description = '',
    Default = false,
    Callback = function(p19)
        if p19 then
            createParts()
        else
            makePartsWalkthrough()
        end
    end,
})
u4.AutoFarm:CreateToggle('Weight', {
    Title = 'Auto Weight',
    Description = 'Auto Lift Weight',
    Default = false,
    Callback = function(p20)
        _G.AutoWeight = p20

        if p20 then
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
u4.AutoFarm:CreateToggle('Pushups', {
    Title = 'Auto Pushups',
    Description = 'Auto Lift Pushups',
    Default = false,
    Callback = function(p23)
        _G.AutoPushups = p23

        if p23 then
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
u4.AutoFarm:CreateToggle('Handstands', {
    Title = 'Auto Handstands',
    Description = 'Auto Lift Handstands',
    Default = false,
    Callback = function(p26)
        _G.AutoHandstands = p26

        if p26 then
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
u4.AutoFarm:CreateToggle('Situps', {
    Title = 'Auto Situps',
    Description = 'Auto Lift Situps',
    Default = false,
    Callback = function(p29)
        _G.AutoSitups = p29

        if p29 then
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
u4.AutoFarm:CreateToggle('Punch', {
    Title = 'Auto Punch',
    Description = 'Auto Punch',
    Default = false,
    Callback = function(p32)
        _G.fastHitActive = p32

        if p32 then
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

                    wait(0)
                end
            end)()
            coroutine.wrap(function()
                while _G.fastHitActive do
                    local _LocalPlayer3 = game.Players.LocalPlayer

                    _LocalPlayer3.muscleEvent:FireServer('punch', 'rightHand')
                    _LocalPlayer3.muscleEvent:FireServer('punch', 'leftHand')

                    local _Character = _LocalPlayer3.Character
                    local v37 = _Character and _Character:FindFirstChild('Punch')

                    if v37 then
                        v37:Activate()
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
u4.AutoFarm:CreateToggle('ToolSpeed', {
    Title = 'Fast Tools',
    Description = "Fast Tools..., What u didn't get.",
    Default = false,
    Callback = function(p39)
        _G.FastTools = p39

        local _LocalPlayer4 = game.Players.LocalPlayer
        local _Backpack = _LocalPlayer4:WaitForChild('Backpack')
        local v42, v43, v44 = ipairs({
            {
                'Punch',
                'attackTime',
                p39 and 0 or 0.35,
            },
            {
                'Ground Slam',
                'attackTime',
                p39 and 0 or 6,
            },
            {
                'Stomp',
                'attackTime',
                p39 and 0 or 7,
            },
            {
                'Handstands',
                'repTime',
                p39 and 0 or 1,
            },
            {
                'Pushups',
                'repTime',
                p39 and 0 or 1,
            },
            {
                'Weight',
                'repTime',
                p39 and 0 or 1,
            },
            {
                'Situps',
                'repTime',
                p39 and 0 or 1,
            },
        })

        while true do
            local v45

            v44, v45 = v42(v43, v44)

            if v44 == nil then
                break
            end

            local v46 = _Backpack:FindFirstChild(v45[1])

            if v46 and v46:FindFirstChild(v45[2]) then
                v46[v45[2] ].Value = v45[3]
            end

            local _Character2 = _LocalPlayer4.Character

            if _Character2 then
                _Character2 = _LocalPlayer4.Character:FindFirstChild(v45[1])
            end
            if _Character2 and _Character2:FindFirstChild(v45[2]) then
                _Character2[v45[2] ].Value = v45[3]
            end
        end
    end,
})
u4.AutoFarm:CreateSection('Rock Farm')

local u48 = ''

u4.AutoFarm:CreateToggle('TinyIslandRock', {
    Title = 'Farm Tiny Island Rock',
    Description = 'Farm rocks at Tiny Island',
    Default = false,
    Callback = function(p49)
        u48 = 'Tiny Island Rock'
        getgenv().autoFarm = p49

        while getgenv().autoFarm do
            task.wait()

            if game:GetService('Players').LocalPlayer.Durability.Value >= 0 then
                local v50, v51, v52 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v53

                    v52, v53 = v50(v51, v52)

                    if v52 == nil then
                        break
                    end
                    if v53.Name == 'neededDurability' and v53.Value == 0 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v53.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v53.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v53.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v53.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u4.AutoFarm:CreateToggle('StarterIslandRock', {
    Title = 'Farm Starter Island Rock',
    Description = 'Farm rocks at Starter Island',
    Default = false,
    Callback = function(p54)
        u48 = 'Starter Island Rock'
        getgenv().autoFarm = p54

        while getgenv().autoFarm do
            task.wait()

            if game:GetService('Players').LocalPlayer.Durability.Value >= 100 then
                local v55, v56, v57 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v58

                    v57, v58 = v55(v56, v57)

                    if v57 == nil then
                        break
                    end
                    if v58.Name == 'neededDurability' and v58.Value == 100 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v58.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v58.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v58.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v58.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u4.AutoFarm:CreateToggle('LegendBeachRock', {
    Title = 'Farm Legend Beach Rock',
    Description = 'Farm rocks at Legend Beach',
    Default = false,
    Callback = function(p59)
        u48 = 'Legend Beach Rock'
        getgenv().autoFarm = p59

        while getgenv().autoFarm do
            task.wait()

            if game:GetService('Players').LocalPlayer.Durability.Value >= 5000 then
                local v60, v61, v62 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v63

                    v62, v63 = v60(v61, v62)

                    if v62 == nil then
                        break
                    end
                    if v63.Name == 'neededDurability' and v63.Value == 5000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v63.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v63.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v63.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v63.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})

function gettool()
    local v64, v65, v66 = pairs(game.Players.LocalPlayer.Backpack:GetChildren())

    while true do
        local v67

        v66, v67 = v64(v65, v66)

        if v66 == nil then
            break
        end
        if v67.Name == 'Punch' and game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') then
            game.Players.LocalPlayer.Character.Humanoid:EquipTool(v67)
        end
    end

    game:GetService('Players').LocalPlayer.muscleEvent:FireServer('punch', 'leftHand')
    game:GetService('Players').LocalPlayer.muscleEvent:FireServer('punch', 'rightHand')
end

u4.AutoFarm:CreateToggle('FrostGymRock', {
    Title = 'Farm Frost Gym Rock',
    Description = 'Farm rocks at Frost Gym',
    Default = false,
    Callback = function(p68)
        u48 = 'Frost Gym Rock'
        getgenv().autoFarm = p68

        while getgenv().autoFarm do
            task.wait(0.001)

            if game:GetService('Players').LocalPlayer.Durability.Value >= 150000 then
                local v69, v70, v71 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v72

                    v71, v72 = v69(v70, v71)

                    if v71 == nil then
                        break
                    end
                    if v72.Name == 'neededDurability' and v72.Value == 150000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v72.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v72.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v72.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v72.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u4.AutoFarm:CreateToggle('MythicalGymRock', {
    Title = 'Farm Mythical Gym Rock',
    Description = 'Farm rocks at Mythical Gym',
    Default = false,
    Callback = function(p73)
        u48 = 'Mythical Gym Rock'
        getgenv().autoFarm = p73

        while getgenv().autoFarm do
            task.wait(0.001)

            if game:GetService('Players').LocalPlayer.Durability.Value >= 400000 then
                local v74, v75, v76 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v77

                    v76, v77 = v74(v75, v76)

                    if v76 == nil then
                        break
                    end
                    if v77.Name == 'neededDurability' and v77.Value == 400000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v77.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v77.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v77.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v77.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u4.AutoFarm:CreateToggle('EternalGymRock', {
    Title = 'Farm Eternal Gym Rock',
    Description = 'Farm rocks at Eternal Gym',
    Default = false,
    Callback = function(p78)
        u48 = 'Eternal Gym Rock'
        getgenv().autoFarm = p78

        while getgenv().autoFarm do
            task.wait(0.001)

            if game:GetService('Players').LocalPlayer.Durability.Value >= 750000 then
                local v79, v80, v81 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v82

                    v81, v82 = v79(v80, v81)

                    if v81 == nil then
                        break
                    end
                    if v82.Name == 'neededDurability' and v82.Value == 750000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v82.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v82.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v82.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v82.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u4.AutoFarm:CreateToggle('LegendGymRock', {
    Title = 'Farm Legend Gym Rock',
    Description = 'Farm rocks at Legend Gym',
    Default = false,
    Callback = function(p83)
        u48 = 'Legend Gym Rock'
        getgenv().autoFarm = p83

        while getgenv().autoFarm do
            task.wait(0.001)

            if game:GetService('Players').LocalPlayer.Durability.Value >= 1000000 then
                local v84, v85, v86 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v87

                    v86, v87 = v84(v85, v86)

                    if v86 == nil then
                        break
                    end
                    if v87.Name == 'neededDurability' and v87.Value == 1000000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v87.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v87.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v87.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v87.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u4.AutoFarm:CreateToggle('MuscleKingGymRock', {
    Title = 'Farm Muscle King Gym Rock',
    Description = 'Farm rocks at Muscle King Gym',
    Default = false,
    Callback = function(p88)
        u48 = 'Muscle King Gym Rock'
        getgenv().autoFarm = p88

        while getgenv().autoFarm do
            task.wait(0.001)

            if game:GetService('Players').LocalPlayer.Durability.Value >= 5000000 then
                local v89, v90, v91 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v92

                    v91, v92 = v89(v90, v91)

                    if v91 == nil then
                        break
                    end
                    if v92.Name == 'neededDurability' and v92.Value == 5000000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v92.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v92.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v92.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v92.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u4.AutoFarm:CreateToggle('AncientJungleRock', {
    Title = 'Farm Ancient Jungle Rock',
    Description = 'Farm rocks at Ancient Jungle',
    Default = false,
    Callback = function(p93)
        u48 = 'Ancient Jungle Rock'
        getgenv().autoFarm = p93

        while getgenv().autoFarm do
            task.wait(0.001)

            if game:GetService('Players').LocalPlayer.Durability.Value >= 10000000 then
                local v94, v95, v96 = pairs(game:GetService('Workspace').machinesFolder:GetDescendants())

                while true do
                    local v97

                    v96, v97 = v94(v95, v96)

                    if v96 == nil then
                        break
                    end
                    if v97.Name == 'neededDurability' and v97.Value == 10000000 and (game.Players.LocalPlayer.Character:FindFirstChild('LeftHand') and game.Players.LocalPlayer.Character:FindFirstChild('RightHand')) then
                        firetouchinterest(v97.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 0)
                        firetouchinterest(v97.Parent.Rock, game:GetService('Players').LocalPlayer.Character.RightHand, 1)
                        firetouchinterest(v97.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 0)
                        firetouchinterest(v97.Parent.Rock, game:GetService('Players').LocalPlayer.Character.LeftHand, 1)
                        gettool()
                    end
                end
            end
        end
    end,
})
u4.Rebirth:CreateSection('AutoRebirth')

local u98 = 1
local _Value = game.Players.LocalPlayer.leaderstats.Rebirths.Value
local _RebirthStats = u4.Rebirth:CreateParagraph('RebirthStats', {
    Title = 'Rebirth Statistics',
    Content = 'Loading stats...',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})

local function u103()
    local _Value2 = game.Players.LocalPlayer.leaderstats.Rebirths.Value
    local v102 = _Value2 - _Value

    _RebirthStats:SetContent(string.format('Target Rebirth: %d\nCurrent Rebirths: %d\nRebirths Gained: %d', u98, _Value2, v102))
end

game.Players.LocalPlayer.leaderstats.Rebirths.Changed:Connect(u103)
u103()
u4.Rebirth:CreateInput('TargetRebirth', {
    Title = 'Target Rebirth Amount',
    Description = 'Enter your target rebirth goal',
    Default = '1',
    Placeholder = 'Enter amount...',
    Numeric = true,
    Finished = true,
    Callback = function(p104)
        u98 = tonumber(p104) or 1

        u103()
    end,
})

local u105 = nil

u4.Rebirth:CreateToggle('AutoRebirthTarget', {
    Title = 'Auto Rebirth (Target)',
    Description = 'Automatically rebirth until target is reached',
    Default = false,
    Callback = function(p106)
        if p106 then
            u105 = task.spawn(function()
                while task.wait(0.1) do
                    if u98 <= game.Players.LocalPlayer.leaderstats.Rebirths.Value then
                        targetToggle:SetValue(false)

                        break
                    end

                    game:GetService('ReplicatedStorage').rEvents.rebirthRemote:InvokeServer('rebirthRequest')
                end
            end)
        elseif u105 then
            task.cancel(u105)

            u105 = nil
        end
    end,
})

local u107 = nil

u4.Rebirth:CreateToggle('AutoRebirthInfinite', {
    Title = 'Auto Rebirth (Infinite)',
    Description = 'Continuously rebirth without stopping',
    Default = false,
    Callback = function(p108)
        if p108 then
            u107 = task.spawn(function()
                while task.wait(0.1) do
                    game:GetService('ReplicatedStorage').rEvents.rebirthRemote:InvokeServer('rebirthRequest')
                end
            end)
        elseif u107 then
            task.cancel(u107)

            u107 = nil
        end
    end,
})

local u109 = nil

u4.Rebirth:CreateToggle('AutoSize', {
    Title = 'Auto Size 1',
    Description = 'Sets character size to 1 continuously',
    Default = false,
    Callback = function(p110)
        if p110 then
            u109 = task.spawn(function()
                while task.wait(0) do
                    game:GetService('ReplicatedStorage').rEvents.changeSpeedSizeRemote:InvokeServer('changeSize', 1)
                end
            end)
        elseif u109 then
            task.cancel(u109)

            u109 = nil
        end
    end,
})

local u111 = nil

u4.Rebirth:CreateToggle('KingTeleport', {
    Title = 'Auto Teleport to King',
    Description = 'Continuously teleport to Muscle King',
    Default = false,
    Callback = function(p112)
        if p112 then
            u111 = task.spawn(function()
                while task.wait(0) do
                    if game.Players.LocalPlayer.Character then
                        game.Players.LocalPlayer.Character:MoveTo(Vector3.new(-8646, 17, -5738))
                    end
                end
            end)
        elseif u111 then
            task.cancel(u111)

            u111 = nil
        end
    end,
})
u4.Rebirth:CreateToggle('FrameToggle', {
    Title = 'Hide All Frames',
    Description = 'Toggle ON to hide all game frames',
    Default = false,
    Callback = function(p113)
        local _ReplicatedStorage = game:GetService('ReplicatedStorage')
        local v115, v116, v117 = pairs(_ReplicatedStorage:GetChildren())

        while true do
            local v118

            v117, v118 = v115(v116, v117)

            if v117 == nil then
                break
            end
            if v118.Name:match('Frame$') then
                v118.Visible = not p113
            end
        end
    end,
})
u4.Killer:CreateSection('Auto Kill')
game:GetService('Players')

local function u119()
    if not game.Players.LocalPlayer.Character then
        repeat
            task.wait()
        until game.Players.LocalPlayer.Character
    end

    return game.Players.LocalPlayer.Character
end
local function u122(p120)
    local v121 = u119()

    if v121 and p120.Character and (p120.Character:FindFirstChild('HumanoidRootPart') and v121:FindFirstChild('LeftHand')) then
        firetouchinterest(p120.Character.HumanoidRootPart, v121.LeftHand, 0)
        firetouchinterest(p120.Character.HumanoidRootPart, v121.LeftHand, 1)
        gettool()
    end
end

u4.Killer:AddToggle('Kill v2 Player', {
    Title = 'Start Killing',
    Default = false,
    Callback = function(p123)
        getgenv().killallv2 = p123

        task.spawn(function()
            while getgenv().killallv2 do
                local v124, v125, v126 = ipairs(game:GetService('Players'):GetPlayers())

                while true do
                    local v127

                    v126, v127 = v124(v125, v126)

                    if v126 == nil then
                        break
                    end
                    if v127 ~= game.Players.LocalPlayer and v127.Character and (v127.Character:FindFirstChild('Humanoid') and v127.Character.Humanoid.Health > 0) then
                        u122(v127)
                    end
                end

                task.wait()
            end
        end)
    end,
})

local _PlayerList = u4.Killer:CreateDropdown('PlayerList', {
    Title = 'Select Target',
    Description = 'Choose player to target',
    Values = {},
    Multi = false,
    Default = nil,
    Callback = function(p128)
        targetPlayer = string.match(p128, '(.+) |')

        print('Target set to:', targetPlayer)
    end,
})

local function u136()
    local v130, v131, v132 = pairs(game:GetService('Players'):GetPlayers())
    local v133 = {}

    while true do
        local v134

        v132, v134 = v130(v131, v132)

        if v132 == nil then
            break
        end
        if v134 ~= game.Players.LocalPlayer then
            local v135 = v134.Name .. ' | ' .. v134.DisplayName

            table.insert(v133, v135)
        end
    end

    _PlayerList:SetValues(v133)
end

task.spawn(function()
    while true do
        u136()
        task.wait(0)
    end
end)
game:GetService('Players').PlayerAdded:Connect(u136)
game:GetService('Players').PlayerRemoving:Connect(u136)
u136()
u4.Crystals:CreateDropdown('Crystals1', {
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
    Callback = function(p137)
        selectedCrystal1 = p137
    end,
})
u4.Crystals:CreateToggle('AutoOpen1', {
    Title = 'Auto Open Crystal',
    Description = 'Automatically opens selected crystal',
    Default = false,
    Callback = function(p138)
        _G.AutoOpen1 = p138

        while _G.AutoOpen1 do
            game:GetService('ReplicatedStorage').rEvents.openCrystalRemote:InvokeServer('openCrystal', selectedCrystal1)
            task.wait(1)
        end
    end,
})

local u139 = 'Legend Crystal'

u4.Crystals:CreateDropdown('Crystals2', {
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
    Callback = function(p140)
        u139 = p140
    end,
})
u4.Crystals:CreateToggle('AutoOpen2', {
    Title = 'Auto Open Crystal',
    Description = 'Automatically opens selected crystal',
    Default = false,
    Callback = function(p141)
        _G.AutoOpen2 = p141

        while _G.AutoOpen2 do
            game:GetService('ReplicatedStorage').rEvents.openCrystalRemote:InvokeServer('openCrystal', u139)
            task.wait(0.001)
        end
    end,
})
u4.Teleport:CreateButton({
    Title = 'Spawn',
    Description = 'Teleport to Spawn Area',
    Callback = function()
        local _LocalPlayer5 = game.Players.LocalPlayer;

        (_LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(2, 8, 115)
    end,
})
u4.Teleport:CreateButton({
    Title = 'Secret',
    Description = 'Teleport to Secret Area',
    Callback = function()
        local _LocalPlayer6 = game.Players.LocalPlayer;

        (_LocalPlayer6.Character or _LocalPlayer6.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(1947, 2, 6191)
    end,
})
u4.Teleport:CreateButton({
    Title = 'Tiny',
    Description = 'Teleport to Tiny Area',
    Callback = function()
        local _LocalPlayer7 = game.Players.LocalPlayer;

        (_LocalPlayer7.Character or _LocalPlayer7.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-34, 7, 1903)
    end,
})
u4.Teleport:CreateButton({
    Title = 'Frozen',
    Description = 'Teleport to Frozen',
    Callback = function()
        local _LocalPlayer8 = game.Players.LocalPlayer;

        (_LocalPlayer8.Character or _LocalPlayer8.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-2600.00244, 3.67686558, -403.884369, 0.0873617008, 1.0482899e-9, 0.99617666, 3.0720425299999996e-8, 1, -3.7464023e-9, -0.99617666, 3.0930262799999997e-8, 0.0873617008)
    end,
})
u4.Teleport:CreateButton({
    Title = 'Mythical',
    Description = 'Teleport to Mythical',
    Callback = function()
        local _LocalPlayer9 = game.Players.LocalPlayer;

        (_LocalPlayer9.Character or _LocalPlayer9.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(2255, 7, 1071)
    end,
})
u4.Teleport:CreateButton({
    Title = 'Inferno',
    Description = 'Teleport to Inferno',
    Callback = function()
        local _LocalPlayer10 = game.Players.LocalPlayer;

        (_LocalPlayer10.Character or _LocalPlayer10.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-6768, 7, -1287)
    end,
})
u4.Teleport:CreateButton({
    Title = 'Legend',
    Description = 'Teleport to Legend',
    Callback = function()
        local _LocalPlayer11 = game.Players.LocalPlayer;

        (_LocalPlayer11.Character or _LocalPlayer11.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(4604, 991, -3887)
    end,
})
u4.Teleport:CreateButton({
    Title = 'Muscle King',
    Description = 'Teleport to Muscle King',
    Callback = function()
        local _LocalPlayer12 = game.Players.LocalPlayer;

        (_LocalPlayer12.Character or _LocalPlayer12.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-8646, 17, -5738)
    end,
})
u4.Teleport:CreateButton({
    Title = 'Jungle',
    Description = 'Teleport to Jungle',
    Callback = function()
        local _LocalPlayer13 = game.Players.LocalPlayer;

        (_LocalPlayer13.Character or _LocalPlayer13.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-8659, 6, 2384)
    end,
})
u4.Teleport:CreateButton({
    Title = 'Lava Brawl',
    Description = 'Teleport to Lava Brawl',
    Callback = function()
        local _LocalPlayer14 = game.Players.LocalPlayer;

        (_LocalPlayer14.Character or _LocalPlayer14.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(4471, 119, -8836)
    end,
})
u4.Teleport:CreateButton({
    Title = 'Desert Brawl',
    Description = 'Teleport to Desert Brawl',
    Callback = function()
        local _LocalPlayer15 = game.Players.LocalPlayer;

        (_LocalPlayer15.Character or _LocalPlayer15.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(960, 17, -7398)
    end,
})
u4.Teleport:CreateButton({
    Title = 'Beach Brawl',
    Description = 'Teleport to Beach Brawl',
    Callback = function()
        local _LocalPlayer16 = game.Players.LocalPlayer;

        (_LocalPlayer16.Character or _LocalPlayer16.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart').CFrame = CFrame.new(-1849, 20, -6335)
    end,
})
u4.Stats:CreateSection('Player Stats')

local _RunService = game:GetService('RunService')
local _LocalPlayer17 = game.Players.LocalPlayer
local u156 = 0
local u157 = os.time()
local u158 = false
local u159 = 0
local u160 = nil
local u161 = 0
local u162 = nil
local u163 = 0
local u164 = nil
local u165 = 0
local u166 = nil
local u167 = 0
local u168 = nil
local u169 = 0
local u170 = nil
local u171 = 0
local u172 = nil
local u173 = 0
local u174 = nil
local u175 = 0
local u176 = nil
local _SessionTimer = u4.Stats:CreateParagraph('SessionTimer', {
    Title = '\u{c3}\u{192}\u{c2}\u{a2}\u{c3}\u{201a}\u{c2}\u{8f}\u{c3}\u{201a}\u{c2}\u{b1}\u{c3}\u{192}\u{c2}\u{af}\u{c3}\u{201a}\u{c2}\u{b8}\u{c3}\u{201a}\u{c2}\u{8f} Session Time',
    Content = '0d 0h 0m 0s',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})
local _CustomTimer = u4.Stats:CreateParagraph('CustomTimer', {
    Title = '\u{c3}\u{192}\u{c2}\u{a2}\u{c3}\u{201a}\u{c2}\u{8f}\u{c3}\u{201a}\u{c2}\u{b1}\u{c3}\u{192}\u{c2}\u{af}\u{c3}\u{201a}\u{c2}\u{b8}\u{c3}\u{201a}\u{c2}\u{8f} Custom Timer',
    Content = 'Timer not started',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})
local _LeaderStats = u4.Stats:CreateParagraph('LeaderStats', {
    Title = '\u{c3}\u{192}\u{c2}\u{b0}\u{c3}\u{2026}\u{c2}\u{b8}\u{c3}\u{a2}\u{e2}\u{201a}\u{ac}\u{c5}\u{201c}\u{c3}\u{2026}  Leaderboard Stats',
    Content = 'Loading stats...',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})
local _IntStats = u4.Stats:CreateParagraph('IntStats', {
    Title = '\u{c3}\u{192}\u{c2}\u{b0}\u{c3}\u{2026}\u{c2}\u{b8}\u{c3}\u{a2}\u{e2}\u{201a}\u{ac}\u{e2}\u{201e}\u{a2}\u{c3}\u{201a}\u{c2}\u{aa} Player Stats',
    Content = 'Loading stats...',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})

u4.Stats:CreateButton({
    Title = 'Start/Stop Timer',
    Description = 'Track your training sessions',
    Callback = function()
        if u158 then
            u158 = false

            _CustomTimer:SetContent('Timer stopped')
        else
            u156 = os.time()
            u158 = true

            _CustomTimer:SetContent('Timer running...')
        end
    end,
})

local u181 = u156
local u182 = u158
local u183 = _CustomTimer

local function v186(p184, p185)
    print(string.format('[DEBUG] %s: %s', p184, tostring(p185)))
end
local function u192(p187)
    local v188 = math.floor(p187 / 86400)
    local v189 = math.floor(p187 % 86400 / 3600)
    local v190 = math.floor(p187 % 3600 / 60)
    local v191 = p187 % 60

    return string.format('%dd %dh %dm %ds', v188, v189, v190, v191)
end
local function u196(p193)
    local v194 = tostring(math.floor(p193))

    repeat
        local v195

        v194, v195 = string.gsub(v194, '^(-?%d+)(%d%d%d)', '%1,%2')
    until v195 == 0

    return v194
end

repeat
    task.wait()
until game:IsLoaded()

v186('')

if not _LocalPlayer17.Character then
    _LocalPlayer17.CharacterAdded:Wait()
end

v186('Character Loaded', 'Success')

repeat
    task.wait()
until _LocalPlayer17:FindFirstChild('leaderstats') and _LocalPlayer17:FindFirstChild('goodKarma')

v186('')
_RunService.RenderStepped:Connect(function()
    _SessionTimer:SetContent(u192(os.time() - u157))

    if u182 then
        u183:SetContent(u192(os.time() - u181))
    end

    local _Value3 = _LocalPlayer17.leaderstats.Strength.Value
    local _Value4 = _LocalPlayer17.leaderstats.Rebirths.Value
    local _Value5 = _LocalPlayer17.leaderstats.Kills.Value
    local _Value6 = _LocalPlayer17.leaderstats.Brawls.Value
    local _Value7 = _LocalPlayer17.goodKarma.Value
    local _Value8 = _LocalPlayer17.evilKarma.Value
    local _Value9 = _LocalPlayer17.Durability.Value
    local _Value10 = _LocalPlayer17.Agility.Value
    local _Value11 = _LocalPlayer17.muscleKingTime.Value

    if u160 ~= nil then
        if u160 < _Value3 then
            u159 = u159 + (_Value3 - u160)
        end
    else
        u160 = _Value3
    end

    u160 = _Value3

    if u162 ~= nil then
        if u162 < _Value4 then
            u161 = u161 + (_Value4 - u162)
        end
    else
        u162 = _Value4
    end

    u162 = _Value4

    if u164 ~= nil then
        if u164 < _Value5 then
            u163 = u163 + (_Value5 - u164)
        end
    else
        u164 = _Value5
    end

    u164 = _Value5

    if u166 ~= nil then
        if u166 < _Value6 then
            u165 = u165 + (_Value6 - u166)
        end
    else
        u166 = _Value6
    end

    u166 = _Value6

    if u168 ~= nil then
        if u168 < _Value7 then
            u167 = u167 + (_Value7 - u168)
        end
    else
        u168 = _Value7
    end

    u168 = _Value7

    if u170 ~= nil then
        if u170 < _Value8 then
            u169 = u169 + (_Value8 - u170)
        end
    else
        u170 = _Value8
    end

    u170 = _Value8

    if u172 ~= nil then
        if u172 < _Value9 then
            u171 = u171 + (_Value9 - u172)
        end
    else
        u172 = _Value9
    end

    u172 = _Value9

    if u174 ~= nil then
        if u174 < _Value10 then
            u173 = u173 + (_Value10 - u174)
        end
    else
        u174 = _Value10
    end

    u174 = _Value10

    if u176 ~= nil then
        if u176 < _Value11 then
            u175 = u175 + (_Value11 - u176)
        end
    else
        u176 = _Value11
    end

    u176 = _Value11

    _LeaderStats:SetContent(string.format('Strength: %s     Strength Gained: %s\nRebirths: %s     Rebirths Gained: %s\nKills: %s     Kills Gained: %s\nBrawls: %s     Brawls Gained: %s', u196(_Value3), u196(u159), u196(_Value4), u196(u161), u196(_Value5), u196(u163), u196(_Value6), u196(u165)))
    _IntStats:SetContent(string.format('Good Karma: %s     Gained: %s\nEvil Karma: %s     Gained: %s\nDurability: %s     Gained: %s\nAgility: %s     Gained: %s\nMuscle King Time: %s     Gained: %s', u196(_Value7), u196(u167), u196(_Value8), u196(u169), u196(_Value9), u196(u171), u196(_Value10), u196(u173), u196(_Value11), u196(u175)))
end)
u4.Misc:CreateToggle('Rejoin', {
    Title = 'Auto Rejoin',
    Description = "Auto's Rejoin for u",
    Default = false,
    Callback = function(p206)
        _G.AutoRejoin = p206

        while _G.AutoRejoin do
            if game:GetService('CoreGui').RobloxPromptGui.promptOverlay:FindFirstChild('ErrorPrompt') then
                game:GetService('TeleportService'):Teleport(game.PlaceId, game:GetService('Players').LocalPlayer)
            end

            task.wait(1)
        end
    end,
})
u4.Misc:CreateButton({
    Title = 'Less Lag',
    Description = 'Optimize game performance',
    Callback = function()
        local v207, v208, v209 = pairs(game:GetDescendants())

        while true do
            local v210

            v209, v210 = v207(v208, v209)

            if v209 == nil then
                break
            end
            if v210:IsA('ParticleEmitter') or (v210:IsA('Trail') or (v210:IsA('Smoke') or (v210:IsA('Fire') or v210:IsA('Sparkles')))) then
                v210.Enabled = false
            end
        end

        local _Lighting = game:GetService('Lighting')

        _Lighting.GlobalShadows = false
        _Lighting.FogEnd = 9000000000

        local v212, v213, v214 = pairs(workspace:GetDescendants())

        while true do
            local v215

            v214, v215 = v212(v213, v214)

            if v214 == nil then
                break
            end
            if v215:IsA('BasePart') and not v215.Parent:FindFirstChild('Humanoid') then
                v215.Material = Enum.Material.SmoothPlastic

                if v215:IsA('Texture') then
                    v215:Destroy()
                end
            end
        end

        settings().Rendering.QualityLevel = 1
    end,
})
u4.Misc:CreateButton({
    Title = 'Rejoin',
    Description = 'Instantly rejoin the same server',
    Callback = function()
        game:GetService('TeleportService'):Teleport(game.PlaceId, game:GetService('Players').LocalPlayer)
    end,
})
u4.Misc:CreateButton({
    Title = 'ServerHop',
    Description = 'Join a different server',
    Callback = function()
        local _PlaceId = game.PlaceId
        local u217 = {}
        local u218 = ''
        local _hour = os.date('!*t').hour;

        (function()
            local v220

            if u218 ~= '' then
                v220 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100&cursor=' .. u218))
            else
                v220 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'))
            end
            if v220.nextPageCursor and (v220.nextPageCursor ~= 'null' and v220.nextPageCursor ~= nil) then
                u218 = v220.nextPageCursor
            end

            local v221, v222, v223 = pairs(v220.data)
            local v224 = 0

            while true do
                local v225

                v223, v225 = v221(v222, v223)

                if v223 == nil then
                    break
                end

                local v226 = true
                local u227 = tostring(v225.id)

                if tonumber(v225.maxPlayers) > tonumber(v225.playing) then
                    local v228, v229, v230 = pairs(u217)

                    while true do
                        local v231

                        v230, v231 = v228(v229, v230)

                        if v230 == nil then
                            break
                        end
                        if v224 == 0 then
                            if tonumber(_hour) ~= tonumber(v231) then
                                pcall(function()
                                    u217 = {}

                                    table.insert(u217, _hour)
                                end)
                            end
                        elseif u227 == tostring(v231) then
                            v226 = false
                        end

                        v224 = v224 + 1
                    end

                    if v226 == true then
                        table.insert(u217, u227)
                        task.wait()
                        pcall(function()
                            game:GetService('TeleportService'):TeleportToPlaceInstance(_PlaceId, u227, game.Players.LocalPlayer)
                        end)
                        task.wait(4)
                    end
                end
            end
        end)()
    end,
})
u4.Misc:CreateButton({
    Title = 'Join Small Server',
    Description = 'Find lowest player count server',
    Callback = function()
        local _PlaceId2 = game.PlaceId;

        (function()
            local v233 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId2 .. '/servers/Public?sortOrder=Asc&limit=100'))
            local _huge = math.huge
            local v235, v236, v237 = pairs(v233.data)
            local v238 = nil

            while true do
                local v239

                v237, v239 = v235(v236, v237)

                if v237 == nil then
                    break
                end
                if v239.playing < _huge and v239.playing > 0 then
                    _huge = v239.playing
                    v238 = v239.id
                end
            end

            if v238 then
                game:GetService('TeleportService'):TeleportToPlaceInstance(_PlaceId2, v238, game.Players.LocalPlayer)
            end
        end)()
    end,
})
u3:SelectTab(1)
u1:Notify({
    Title = 'Muscle Legends Script',
    Content = 'Ui!',
    Duration = 0.01,
})
v2:LoadAutoloadConfig()

local _TrackingStats = u4.Stats:CreateParagraph('TrackingStats', {
    Title = 'Player Tracking Stats',
    Content = 'No player selected',
    TitleAlignment = 'Left',
    ContentAlignment = Enum.TextXAlignment.Left,
})

u4.Stats:CreateInput('PlayerTracker', {
    Title = 'Track Player Stats',
    Description = 'Enter username or display name',
    Default = '',
    Placeholder = 'Enter player name...',
    Numeric = false,
    Finished = true,
    Callback = function(p241)
        targetPlayer = p241
    end,
})
u4.Stats:CreateButton({
    Title = 'Track Player',
    Description = "Start tracking selected player's stats",
    Callback = function()
        local v242, v243, v244 = pairs(game.Players:GetPlayers())
        local v245 = nil

        while true do
            local v246

            v244, v246 = v242(v243, v244)

            if v244 == nil then
                v246 = v245

                break
            end

            local v247 = v246.Name:lower()
            local v248 = v246.DisplayName:lower()
            local v249 = targetPlayer:lower()

            if v247:find(v249) or v248:find(v249) then
                break
            end
        end

        if v246 then
            _TrackingStats:SetContent((string.format([[Strength: %s
Rebirths: %s
Kills: %s
Brawls: %s
Good Karma: %s
Evil Karma: %s
Durability: %s
Agility: %s]], u196(v246.leaderstats.Strength.Value), u196(v246.leaderstats.Rebirths.Value), u196(v246.leaderstats.Kills.Value), u196(v246.leaderstats.Brawls.Value), u196(v246.goodKarma.Value), u196(v246.evilKarma.Value), u196(v246.Durability.Value), u196(v246.Agility.Value))))
            _TrackingStats:SetTitle('\u{c3}\u{192}\u{c2}\u{b0}\u{c3}\u{2026}\u{c2}\u{b8}\u{c3}\u{a2}\u{e2}\u{201a}\u{ac}\u{c5}\u{201c}\u{c3}\u{2026}  Tracking: ' .. v246.Name)
        end
    end,
})
u4.Settings:CreateToggle('ToggleName', {
    Title = 'Lock Pos',
    Description = 'This Freezes u',
    Default = false,
    Callback = function(p250)
        if p250 then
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
u4.Settings:CreateToggle('NoClip', {
    Title = 'NoClip',
    Description = 'Be able to walk through anything',
    Default = false,
    Callback = function(p252)
        local _RunService2 = game:GetService('RunService')
        local _LocalPlayer18 = game:GetService('Players').LocalPlayer

        if p252 then
            getgenv().noclipConnection = _RunService2.Stepped:Connect(function()
                local v255, v256, v257 = pairs(_LocalPlayer18.Character:GetDescendants())

                while true do
                    local v258

                    v257, v258 = v255(v256, v257)

                    if v257 == nil then
                        break
                    end
                    if v258:IsA('BasePart') then
                        v258.CanCollide = false
                    end
                end
            end)
        elseif getgenv().noclipConnection then
            getgenv().noclipConnection:Disconnect()
        end
    end,
})
u4.Settings:CreateToggle('InfiniteJump', {
    Title = 'Infinite Jump',
    Description = 'Jump Infinite',
    Default = false,
    Callback = function(p259)
        _G.InfiniteJump = p259

        local _LocalPlayer19 = game:GetService('Players').LocalPlayer

        game:GetService('UserInputService').JumpRequest:Connect(function()
            if _G.InfiniteJump then
                _LocalPlayer19.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
            end
        end)
    end,
})
u4.Settings:CreateToggle('AntiPortal', {
    Title = 'Remove Portals',
    Description = 'Removes all portal',
    Default = false,
    Callback = function(p261)
        if p261 then
            local v262, v263, v264 = pairs(game:GetDescendants())

            while true do
                local v265

                v264, v265 = v262(v263, v264)

                if v264 == nil then
                    break
                end
                if v265.Name == 'RobloxForwardPortals' then
                    v265:Destroy()
                end
            end

            game.DescendantAdded:Connect(function(p266)
                if p266.Name == 'RobloxForwardPortals' then
                    p266:Destroy()
                end
            end)
        end
    end,
})
u4.Settings:CreateToggle('BackgroundMusic', {
    Title = 'Music',
    Description = 'Toggle background music',
    Default = false,
    Callback = function(p267)
        if p267 then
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
u4.Settings:CreateDropdown('TimeControl', {
    Title = 'Time Changer',
    Description = 'Change time of day',
    Values = {
        'Morning',
        'Day',
        'Night',
    },
    Multi = false,
    Default = 'Day',
    Callback = function(p269)
        game:GetService('Lighting').ClockTime = ({
            Morning = 7,
            Day = 14,
            Night = 0,
        })[p269]
    end,
})
u4.Killer:CreateInput('SpectatePlayer', {
    Title = 'Spectate Player',
    Description = '',
    Default = '',
    Placeholder = 'Player name...',
    Numeric = false,
    Finished = true,
    Callback = function(p270)
        local _Players = game:GetService('Players')
        local v272 = _Players:FindFirstChild(p270)
        local v273

        if v272 then
            v273 = v272
        else
            local v274, v275, v276 = pairs(_Players:GetPlayers())

            while true do
                v276, v273 = v274(v275, v276)

                if v276 == nil then
                    v273 = v272

                    break
                end
                if v273.DisplayName:lower() == p270:lower() then
                    break
                end
            end
        end
        if v273 and v273.Character then
            workspace.CurrentCamera.CameraSubject = v273.Character.Humanoid

            print('Now spectating: ' .. v273.DisplayName .. ' (@' .. v273.Name .. ')')
        else
            print('')
        end
    end,
})
u4.Killer:CreateButton({
    Title = 'Stop Spying',
    Description = 'Switch camera back to your character',
    Callback = function()
        local _Players2 = game:GetService('Players')

        workspace.CurrentCamera.CameraSubject = _Players2.LocalPlayer.Character.Humanoid

        print('')
    end,
})

local function _()
    local _petsFolder = game:GetService('Players').LocalPlayer.petsFolder
    local v279, v280, v281 = pairs(_petsFolder:GetChildren())

    while true do
        local v282

        v281, v282 = v279(v280, v281)

        if v281 == nil then
            break
        end
        if v282:IsA('Folder') then
            local v283, v284, v285 = pairs(v282:GetChildren())

            while true do
                local v286

                v285, v286 = v283(v284, v285)

                if v285 == nil then
                    break
                end

                game:GetService('ReplicatedStorage').rEvents.equipPetEvent:fireServer('unequipPet', v286)
            end
        end
    end
end
local function u293(p287)
    local v288 = workspace.machinesFolder:FindFirstChild(p287)

    if not v288 then
        local v289, v290, v291 = pairs(workspace:GetChildren())

        while true do
            local v292

            v291, v292 = v289(v290, v291)

            if v291 == nil then
                break
            end
            if v292:IsA('Folder') and v292.Name:find('machines') then
                v288 = v292:FindFirstChild(p287)

                if v288 then
                    break
                end
            end
        end
    end

    return v288
end
local function u295()
    local _VirtualInputManager = game:GetService('VirtualInputManager')

    _VirtualInputManager:SendKeyEvent(true, 'E', false, game)
    task.wait(0.1)
    _VirtualInputManager:SendKeyEvent(false, 'E', false, game)
end
local function _()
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

local u298 = false
local _huge2 = math.huge

local function u304(p300)
    local _Attachment = Instance.new('Attachment', p300)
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

    local _Beam = Instance.new('Beam', p300)

    _Beam.Texture = 'rbxassetid://446111271'
    _Beam.TextureSpeed = 3
    _Beam.Color = ColorSequence.new(Color3.fromRGB(0, 255, 0))

    return {_ParticleEmitter, _Beam}
end

u4.Rebirth:CreateInput('RebirthInput', {
    Title = 'Target Rebirth',
    Description = 'Farm will stop at this rebirth count',
    Default = '50000',
    Placeholder = 'Enter target rebirth...',
    Numeric = true,
    Finished = true,
    Callback = function(p305)
        _huge2 = tonumber(p305) or math.huge
    end,
})
u4.Rebirth:CreateToggle('UltimateFarm', {
    Title = 'Fast Rebirths',
    Default = false,
    Callback = function(p306)
        u298 = p306
        getgenv().lift = p306

        if p306 then
            task.spawn(function()
                while u298 do
                    local _LocalPlayer20 = game.Players.LocalPlayer
                    local v308 = 10000 + 5000 * _LocalPlayer20.leaderstats.Rebirths.Value

                    if _LocalPlayer20.ultimatesFolder:FindFirstChild('Golden Rebirth') then
                        local _Value12 = _LocalPlayer20.ultimatesFolder['Golden Rebirth'].Value

                        v308 = math.floor(v308 * (1 - _Value12 * 0.1))
                    end

                    local _JungleBarLift = u293('Jungle Bar Lift')

                    if _JungleBarLift and _JungleBarLift:FindFirstChild('interactSeat') then
                        local _Character3 = _LocalPlayer20.Character

                        if _Character3 and _Character3:FindFirstChild('HumanoidRootPart') then
                            _Character3.HumanoidRootPart.CFrame = _JungleBarLift.interactSeat.CFrame * CFrame.new(0, 3, 0)

                            task.wait(0.3)
                            u295()
                        end
                    end

                    while u298 and _LocalPlayer20.leaderstats.Strength.Value < v308 do
                        game:GetService('Players').LocalPlayer.muscleEvent:FireServer('rep')
                        task.wait(0.03)
                    end

                    if v308 <= _LocalPlayer20.leaderstats.Strength.Value then
                        task.wait(0.2)
                        game:GetService('ReplicatedStorage').rEvents.rebirthRemote:InvokeServer('rebirthRequest')
                    end
                    if not u298 then
                        break
                    end

                    task.wait(0.05)
                end
            end)
        end
    end,
})

local u312 = false

u4.Rebirth:CreateToggle('SpeedGrind', {
    Title = 'Speed Grind (No Rebirth)',
    Default = false,
    Callback = function(p313)
        u312 = p313

        if p313 then
            for _ = 1, 12 do
                task.spawn(function()
                    while u312 do
                        game:GetService('Players').LocalPlayer.muscleEvent:FireServer('rep')
                        task.wait(0.083)
                    end
                end)
            end
        end
    end,
})

local u314 = 75

u4.Killer:CreateInput('RadiusInput', {
    Title = 'Kill Aura Radius',
    Description = 'Set the kill aura radius (1-150)',
    Default = '75',
    Placeholder = 'Enter radius...',
    Callback = function(p315)
        u314 = math.clamp(tonumber(p315) or 75, 1, 150)

        u1:Notify({
            Title = 'Radius Updated',
            Content = 'Kill aura radius set to: ' .. u314,
            Duration = 2,
        })
    end,
})
u4.Killer:AddToggle('Kill Nearby', {
    Title = 'Matrix Kill Aura',
    Default = false,
    Callback = function(p316)
        getgenv().killNearby = p316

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
                    local v319

                    if _Character4 then
                        v319 = _Character4:FindFirstChild('HumanoidRootPart')
                    else
                        v319 = _Character4
                    end
                    if v319 then
                        _Part.Parent = workspace
                        _Part.Size = Vector3.new(u314 * 2, 0.1, u314 * 2)
                        _Part.CFrame = v319.CFrame * CFrame.new(0, -2, 0)

                        local v320 = u304(v319)
                        local v321, v322, v323 = pairs(game:GetService('Players'):GetPlayers())

                        while true do
                            local v324

                            v323, v324 = v321(v322, v323)

                            if v323 == nil then
                                break
                            end
                            if v324 ~= game.Players.LocalPlayer and not whitelist[v324.Name] then
                                local _Character5 = v324.Character

                                if _Character5 then
                                    _Character5 = _Character5:FindFirstChild('HumanoidRootPart')
                                end
                                if _Character5 and (v319 and (_Character4:FindFirstChild('LeftHand') and (_Character5.Position - v319.Position).Magnitude <= u314)) then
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

                        local v327, v328, v329 = ipairs(v320)

                        while true do
                            local v330

                            v329, v330 = v327(v328, v329)

                            if v329 == nil then
                                break
                            end

                            v330:Destroy()
                        end
                    end
                end)
                task.wait(0.1)
            end

            _Part:Destroy()
        end)
    end,
})
u4.Killer:CreateInput('TargetInput', {
    Title = 'Target Player',
    Description = 'Enter Username or Display Name',
    Default = '',
    Placeholder = 'Enter name here...',
    Numeric = false,
    Finished = true,
    Callback = function(p331)
        targetPlayer = p331
    end,
})
u4.Killer:CreateToggle('TeleportAnimate', {
    Title = 'Start Banging',
    Description = 'LMAO, Start it now',
    Default = false,
    Callback = function(p332)
        getgenv().doAnimation = p332

        if targetPlayer then
            local _Character6 = game.Players.LocalPlayer.Character
            local v334 = _Character6
            local v335 = _Character6.WaitForChild(v334, 'Humanoid')
            local _Character7 = game.Players[targetPlayer].Character
            local _Animation = Instance.new('Animation')

            _Animation.AnimationId = 'rbxassetid://148840371'

            local v338 = v335:LoadAnimation(_Animation)

            spawn(function()
                while getgenv().doAnimation do
                    if _Character7 and _Character7:FindFirstChild('HumanoidRootPart') then
                        _Character6.HumanoidRootPart.CFrame = _Character7.HumanoidRootPart.CFrame * CFrame.new(0, 0, 2)
                    end

                    task.wait()
                end
            end)
            v338:Play()
            v338:AdjustSpeed(0.3)

            local v339 = _Character6

            while getgenv().doAnimation do
                v339.HumanoidRootPart.CFrame = v339.HumanoidRootPart.CFrame * CFrame.new(0, 0, 1)

                wait(0.2)

                v339.HumanoidRootPart.CFrame = v339.HumanoidRootPart.CFrame * CFrame.new(0, 0, -1)

                wait(0.2)
            end

            if not getgenv().doAnimation then
                v338:Stop()
            end
        end
    end,
})

local v340, v341, u342 = pairs({
    ['Swift Samurai'] = 'Equip All Swift Samurai',
    ['Tribal Overlord'] = 'Equip All Tribal Overlord',
    ['Mighty Monster'] = 'Equip All Mighty Monster',
    ['Wild Wizard'] = 'Equip All Wild Wizard',
})

local function u352()
    local _petsFolder2 = game:GetService('Players').LocalPlayer.petsFolder
    local v344, v345, v346 = pairs(_petsFolder2:GetChildren())

    while true do
        local v347

        v346, v347 = v344(v345, v346)

        if v346 == nil then
            break
        end
        if v347:IsA('Folder') then
            local v348, v349, v350 = pairs(v347:GetChildren())

            while true do
                local v351

                v350, v351 = v348(v349, v350)

                if v350 == nil then
                    break
                end

                game:GetService('ReplicatedStorage').rEvents.equipPetEvent:fireServer('unequipPet', v351)
            end
        end
    end

    task.wait(0.1)
end

while true do
    local v353

    u342, v353 = v340(v341, u342)

    if u342 == nil then
        break
    end

    u4.Crystals:CreateButton({
        Title = v353,
        Callback = function()
            u352()

            local v354, v355, v356 = pairs(game:GetService('Players').LocalPlayer.petsFolder.Unique:GetChildren())

            while true do
                local v357

                v356, v357 = v354(v355, v356)

                if v356 == nil then
                    break
                end
                if v357.Name == u342 then
                    game:GetService('ReplicatedStorage').rEvents.equipPetEvent:fireServer('equipPet', v357)
                end
            end
        end,
    })
end

u4.AutoStuff:AddToggle('Auto Join Brawl Toggle', {
    Title = 'Auto Join Brawl',
    Default = false,
    Callback = function(p358)
        getgenv().joinbrawl = p358

        while getgenv().joinbrawl do
            wait()
            game:GetService('ReplicatedStorage').rEvents.brawlEvent:FireServer('joinBrawl')
        end
    end,
})
u4.Misc:AddButton({
    Title = 'Anti Rebirth',
    Callback = function()
        local u359 = nil
        local _ = hookmetamethod(game, '__namecall', function(p360, ...)
            local v361 = {...}

            if p360.Name ~= 'rebirthRemote' or v361[1] ~= 'rebirthRequest' then
                return u359(p360, unpack(v361))
            end
        end)
    end,
})
u4.Misc:AddButton({
    Title = 'Anti Accept Trade',
    Callback = function()
        local u362 = nil
        local _ = hookmetamethod(game, '__namecall', function(p363, ...)
            local v364 = {...}

            if p363.Name ~= 'tradingEvent' or v364[1] ~= 'acceptTrade' then
                return u362(p363, unpack(v364))
            end
        end)
    end,
})

local v365, v366, v367 = ipairs({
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

local function v375(p368, p369, p370)
    return u4.AutoBuy:AddToggle(p368, {
        Title = p369,
        Default = false,
        Callback = function(p371)
            if p371 then
                local v372 = u3
                local _Dialog = v372.Dialog
                local v374 = {
                    Title = 'Confirm ' .. p369,
                    Content = 'Are you sure you want to activate ' .. p370 .. '?',
                    Buttons = {
                        {
                            Title = 'Confirm',
                            Callback = function()
                                game:GetService('ReplicatedStorage').rEvents.ultimatesRemote:InvokeServer('upgradeUltimate', p368)
                            end,
                        },
                        {
                            Title = 'Cancel',
                            Callback = function()
                                u4.AutoBuy:SetValue(p368, false)
                            end,
                        },
                    },
                }

                _Dialog(v372, v374)
            end
        end,
    })
end

while true do
    local v376

    v367, v376 = v365(v366, v367)

    if v367 == nil then
        break
    end

    v375(v376.name, v376.title, v376.description)
end

u4.AutoBuy:AddToggle('AutoWheel', {
    Title = 'Auto Spin Wheel',
    Default = false,
    Callback = function(p377)
        while p377 do
            game:GetService('ReplicatedStorage').rEvents.openFortuneWheelRemote:InvokeServer('openFortuneWheel', game:GetService('ReplicatedStorage').fortuneWheelChances['Fortune Wheel'])
            task.wait(1)
        end
    end,
})
u4.AutoBuy:AddToggle('AutoGifts', {
    Title = 'Auto Claim Gifts',
    Default = false,
    Callback = function(p378)
        while p378 do
            for v379 = 1, 8 do
                game:GetService('ReplicatedStorage').rEvents.freeGiftClaimRemote:InvokeServer('claimGift', v379)
            end

            task.wait(1)
        end
    end,
})

local function u381()
    local _VirtualInputManager3 = game:GetService('VirtualInputManager')

    _VirtualInputManager3:SendKeyEvent(true, 'E', false, game)
    task.wait(0.1)
    _VirtualInputManager3:SendKeyEvent(false, 'E', false, game)
end
local function u382()
    while getgenv().working and task.wait() do
        game:GetService('Players').LocalPlayer.muscleEvent:FireServer('rep')
    end
end
local function u384(_, p383)
    if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = p383

        task.wait(0.5)
        u381()
        u382()
    end
end

local u385 = {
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
local v386, v387, v388 = ipairs({
    'Bench Press',
    'Squat',
    'Deadlift',
    'Pull Up',
    'Boulder',
})
local v389 = {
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
    local u390

    v388, u390 = v386(v387, v388)

    if v388 == nil then
        break
    end

    u4.AutoStuff:CreateDropdown(u390 .. ' dropdown', {
        Title = 'Select ' .. u390,
        Description = 'Choose Your Training Location',
        Values = v389,
        Multi = false,
        Default = 1,
        Callback = function(p391)
            _G['select' .. string.lower(string.gsub(u390, ' ', ''))] = p391
        end,
    })
    u4.AutoStuff:CreateToggle(u390 .. ' Toggle', {
        Title = 'Farm ' .. u390,
        Description = 'Auto Trains ' .. u390,
        Default = false,
        Callback = function(p392)
            getgenv().working = p392

            if p392 then
                local v393 = _G['select' .. string.lower(string.gsub(u390, ' ', ''))]

                if u385[u390][v393] then
                    u384(u390, u385[u390][v393])
                end
            end
        end,
    })
end

u4.AutoStuff:CreateDropdown('Tread Dropdown', {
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
    Callback = function(p394)
        selecttreadmill = p394
    end,
}):SetValue('Tiny Island')

local u395 = {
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

u4.AutoStuff:CreateToggle('Tread Toggle', {
    Title = 'Farm TreadMill',
    Default = false,
    Callback = function(p396)
        getgenv().tread = p396

        game:GetService('RunService').RenderStepped:Connect(function()
            if getgenv().tread and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                local v397 = game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') and u395[selecttreadmill]

                if v397 and game:GetService('Players').LocalPlayer.Agility.Value > v397.req then
                    game.Players.LocalPlayer.Character.Humanoid:Move(Vector3.new(0, 0, 100))

                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v397.pos
                    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16
                end
            end
        end)
    end,
})
