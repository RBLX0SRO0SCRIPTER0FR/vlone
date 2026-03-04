
local v1 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
local v4 = v1:CreateWindow({
    Title = 'KGuestCheatsJ Hub ' .. identifyexecutor(),
    SubTitle = 'Trench War+',
    TabWidth = 150,
    Size = UDim2.fromOffset(435, 340),
    Acrylic = false,
    Theme = 'Amethyst',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local v5 = {
    Get = v4:AddTab({
        Title = 'Main',
        Icon = 'delete',
    }),
    Main = v4:AddTab({
        Title = 'Cheats',
        Icon = 'database',
    }),
    Main3 = v4:AddTab({
        Title = 'Gun Mods',
        Icon = 'diamond',
    }),
    Main2 = v4:AddTab({
        Title = 'Get Guns',
        Icon = 'sword',
    }),
    Anti = v4:AddTab({
        Title = 'Antis',
        Icon = 'shield',
    }),
    Player = v4:AddTab({
        Title = 'Player Settings',
        Icon = 'cat',
    }),
    Settings = v4:AddTab({
        Title = 'GUI Settings',
        Icon = 'settings',
    }),
}

v5.Main3:AddButton({
    Title = 'Bullet Tracker',
    Description = '',
    Callback = function()
        _G.HeadSize = 20
        _G.Disabled = true

        game:GetService('RunService').RenderStepped:connect(function()
            if _G.Disabled then
                local v6 = next
                local v7, v8 = game:GetService('Players'):GetPlayers()

                while true do
                    local u9

                    v8, u9 = v6(v7, v8)

                    if v8 == nil then
                        break
                    end
                    if u9.Name ~= game:GetService('Players').LocalPlayer.Name then
                        pcall(function()
                            u9.Character.HumanoidRootPart.Size = Vector3.new(_G.HeadSize, _G.HeadSize, _G.HeadSize)
                            u9.Character.HumanoidRootPart.Transparency = 70
                            u9.Character.HumanoidRootPart.BrickColor = BrickColor.new('Really blue')
                            u9.Character.HumanoidRootPart.Material = 'Neon'
                            u9.Character.HumanoidRootPart.CanCollide = false
                        end)
                    end
                end
            end
        end)
    end,
})
v5.Main3:AddButton({
    Title = 'Bullet Tracker STRONGER',
    Description = '',
    Callback = function()
        _G.HeadSize = 30
        _G.Disabled = true

        game:GetService('RunService').RenderStepped:connect(function()
            if _G.Disabled then
                local v10 = next
                local v11, v12 = game:GetService('Players'):GetPlayers()

                while true do
                    local u13

                    v12, u13 = v10(v11, v12)

                    if v12 == nil then
                        break
                    end
                    if u13.Name ~= game:GetService('Players').LocalPlayer.Name then
                        pcall(function()
                            u13.Character.HumanoidRootPart.Size = Vector3.new(_G.HeadSize, _G.HeadSize, _G.HeadSize)
                            u13.Character.HumanoidRootPart.Transparency = 70
                            u13.Character.HumanoidRootPart.BrickColor = BrickColor.new('Really blue')
                            u13.Character.HumanoidRootPart.Material = 'Neon'
                            u13.Character.HumanoidRootPart.CanCollide = false
                        end)
                    end
                end
            end
        end)
    end,
})
v5.Main3:AddButton({
    Title = 'Warning!',
    Description = 'Solara-Xeno Not Works INF Ammo',
    Callback = function()
        function getplrsname()
            local v14, v15, v16 = pairs(game:GetChildren())

            while true do
                local v17

                v16, v17 = v14(v15, v16)

                if v16 == nil then
                    break
                end
                if v17.ClassName == 'Players' then
                    return v17.Name
                end
            end
        end

        local u18 = getplrsname()
        local _LocalPlayer = game[u18].LocalPlayer

        coroutine.resume(coroutine.create(function()
            while wait(1) do
                coroutine.resume(coroutine.create(function()
                    local v20, v21, v22 = pairs(game[u18]:GetPlayers())

                    while true do
                        local v23

                        v22, v23 = v20(v21, v22)

                        if v22 == nil then
                            break
                        end
                        if v23.Name ~= _LocalPlayer.Name and v23.Character then
                            v23.Character.RightUpperLeg.CanCollide = false
                            v23.Character.RightUpperLeg.Transparency = 75
                            v23.Character.RightUpperLeg.Size = Vector3.new(26, 26, 26)
                            v23.Character.LeftUpperLeg.CanCollide = false
                            v23.Character.LeftUpperLeg.Transparency = 75
                            v23.Character.LeftUpperLeg.Size = Vector3.new(26, 26, 26)
                            v23.Character.HeadHB.CanCollide = false
                            v23.Character.HeadHB.Transparency = 75
                            v23.Character.HeadHB.Size = Vector3.new(26, 26, 26)
                            v23.Character.HumanoidRootPart.CanCollide = false
                            v23.Character.HumanoidRootPart.Transparency = 75
                            v23.Character.HumanoidRootPart.Size = Vector3.new(26, 26, 26)
                        end
                    end
                end))
            end
        end))
    end,
})
v5.Main3:AddButton({
    Title = 'INF AMMO MORTAR',
    Description = 'Click This When Ur Ammo 1 i maked but Carrot Helped Me',
    Callback = function()
        local _ = game:GetService('Players').LocalPlayer
        local v24 = next
        local v25, v26 = getgc(true)

        while true do
            local v27

            v26, v27 = v24(v25, v26)

            if v26 == nil then
                break
            end
            if typeof(v27) == 'function' and debug.getinfo(v27).name == 'NonMobileActivate' then
                local v28 = debug.getupvalues(v27)
                local v29, v30, v31 = pairs(v28)

                while true do
                    local v32

                    v31, v32 = v29(v30, v31)

                    if v31 == nil then
                        break
                    end
                    if v32 == 1 then
                        debug.setupvalue(v27, v31, math.huge)
                    end
                end
            end
        end
    end,
})
v5.Main3:AddButton({
    Title = 'INF AMMO OTHER GUNS',
    Description = 'Click This When Ur Ammo 1 Made By Carrot',
    Callback = function()
        local _ = game:GetService('Players').LocalPlayer
        local v33 = next
        local v34, v35 = getgc(true)

        while true do
            local v36

            v35, v36 = v33(v34, v35)

            if v35 == nil then
                break
            end
            if typeof(v36) == 'function' and debug.getinfo(v36).name == 'Activate' then
                local v37 = debug.getupvalues(v36)
                local v38, v39, v40 = pairs(v37)

                while true do
                    local v41

                    v40, v41 = v38(v39, v40)

                    if v40 == nil then
                        break
                    end
                    if v41 == 1 then
                        debug.setupvalue(v36, v40, math.huge)
                    end
                end
            end
        end
    end,
})
v5.Main:AddButton({
    Title = 'Equip All Guns',
    Description = '',
    Callback = function()
        game.Players.LocalPlayer.Backpack:FindFirstChildOfClass('Tool').Parent = game.Players.LocalPlayer.Character
        game.Players.LocalPlayer.Backpack:FindFirstChildOfClass('Tool').Parent = game.Players.LocalPlayer.Character
        game.Players.LocalPlayer.Backpack:FindFirstChildOfClass('Tool').Parent = game.Players.LocalPlayer.Character
        game.Players.LocalPlayer.Backpack:FindFirstChildOfClass('Tool').Parent = game.Players.LocalPlayer.Character
        game.Players.LocalPlayer.Backpack:FindFirstChildOfClass('Tool').Parent = game.Players.LocalPlayer.Character
    end,
})
v5.Main2:AddButton({
    Title = 'Get Thompson',
    Description = '',
    Callback = function()
        local _LocalPlayer2 = game.Players.LocalPlayer
        local v43

        if _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart') then
            v43 = _LocalPlayer2.Character.HumanoidRootPart.Position
        else
            v43 = nil
        end

        while not game.Players.LocalPlayer.Backpack:FindFirstChild('Thompson') do
            local v44 = {
                'Spawn',
                {
                    [2] = Vector3.new(-34, 90, 250),
                },
            }

            game:GetService('ReplicatedStorage').Event:FireServer(unpack(v44))
            wait(0.2)
        end

        if v43 then
            wait(0.5)

            if _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart') then
                _LocalPlayer2.Character.HumanoidRootPart.CFrame = CFrame.new(v43)
            end
        end
    end,
})
v5.Main2:AddButton({
    Title = 'Get M1 Garand',
    Description = '',
    Callback = function()
        local _LocalPlayer3 = game.Players.LocalPlayer
        local v46

        if _LocalPlayer3.Character and _LocalPlayer3.Character:FindFirstChild('HumanoidRootPart') then
            v46 = _LocalPlayer3.Character.HumanoidRootPart.Position
        else
            v46 = nil
        end

        while not game.Players.LocalPlayer.Backpack:FindFirstChild('M1Garand') do
            local v47 = {
                'Spawn',
                {
                    [2] = Vector3.new(-34, 90, 250),
                },
            }

            game:GetService('ReplicatedStorage').Event:FireServer(unpack(v47))
            wait(0.2)
        end

        if v46 then
            wait(0.5)

            if _LocalPlayer3.Character and _LocalPlayer3.Character:FindFirstChild('HumanoidRootPart') then
                _LocalPlayer3.Character.HumanoidRootPart.CFrame = CFrame.new(v46)
            end
        end
    end,
})
v5.Main2:AddButton({
    Title = 'Get Machine Gun',
    Description = 'Sometimes Not Works',
    Callback = function()
        local _LocalPlayer4 = game.Players.LocalPlayer
        local v49

        if _LocalPlayer4.Character and _LocalPlayer4.Character:FindFirstChild('HumanoidRootPart') then
            v49 = _LocalPlayer4.Character.HumanoidRootPart.Position
        else
            v49 = nil
        end

        while not game.Players.LocalPlayer.Backpack:FindFirstChild('Pistol') do
            local v50 = {
                'Spawn',
                {
                    [2] = Vector3.new(-34, 90, 250),
                },
            }

            game:GetService('ReplicatedStorage').Event:FireServer(unpack(v50))
            wait(0.2)
        end

        if v49 then
            wait(0.5)

            if _LocalPlayer4.Character and _LocalPlayer4.Character:FindFirstChild('HumanoidRootPart') then
                _LocalPlayer4.Character.HumanoidRootPart.CFrame = CFrame.new(v49)
            end
        end
    end,
})
v5.Main2:AddButton({
    Title = 'Get Mortar',
    Description = '',
    Callback = function()
        local _LocalPlayer5 = game.Players.LocalPlayer
        local v52

        if _LocalPlayer5.Character and _LocalPlayer5.Character:FindFirstChild('HumanoidRootPart') then
            v52 = _LocalPlayer5.Character.HumanoidRootPart.Position
        else
            v52 = nil
        end

        while not game.Players.LocalPlayer.Backpack:FindFirstChild('Mortar') do
            local v53 = {
                'Spawn',
                {
                    [2] = Vector3.new(-34, 90, 250),
                },
            }

            game:GetService('ReplicatedStorage').Event:FireServer(unpack(v53))
            wait(0.2)
        end

        if v52 then
            wait(0.5)

            if _LocalPlayer5.Character and _LocalPlayer5.Character:FindFirstChild('HumanoidRootPart') then
                _LocalPlayer5.Character.HumanoidRootPart.CFrame = CFrame.new(v52)
            end
        end
    end,
})
v5.Main2:AddButton({
    Title = 'Get Sniper',
    Description = 'One hit',
    Callback = function()
        local _LocalPlayer6 = game.Players.LocalPlayer
        local v55

        if _LocalPlayer6.Character and _LocalPlayer6.Character:FindFirstChild('HumanoidRootPart') then
            v55 = _LocalPlayer6.Character.HumanoidRootPart.Position
        else
            v55 = nil
        end

        while not game.Players.LocalPlayer.Backpack:FindFirstChild('Sniper') do
            local v56 = {
                'Spawn',
                {
                    [2] = Vector3.new(-34, 90, 250),
                },
            }

            game:GetService('ReplicatedStorage').Event:FireServer(unpack(v56))
            wait(0.2)
        end

        if v55 then
            wait(0.5)

            if _LocalPlayer6.Character and _LocalPlayer6.Character:FindFirstChild('HumanoidRootPart') then
                _LocalPlayer6.Character.HumanoidRootPart.CFrame = CFrame.new(v55)
            end
        end
    end,
})
v5.Get:AddButton({
    Title = 'Instant Intract E Button',
    Description = '',
    Callback = function()
        local v57, v58, v59 = ipairs(game:GetService('Workspace'):GetDescendants())

        while true do
            local v60

            v59, v60 = v57(v58, v59)

            if v59 == nil then
                break
            end
            if v60.ClassName == 'ProximityPrompt' then
                v60.HoldDuration = 0
            end
        end
    end,
})
v5.Main:AddButton({
    Title = 'Super Hitbox',
    Description = 'Working!',
    Callback = function()
        _G.HeadSize = 20
        _G.Disabled = true

        game:GetService('RunService').RenderStepped:connect(function()
            if _G.Disabled then
                local v61 = next
                local v62, v63 = game:GetService('Players'):GetPlayers()

                while true do
                    local u64

                    v63, u64 = v61(v62, v63)

                    if v63 == nil then
                        break
                    end
                    if u64.Name ~= game:GetService('Players').LocalPlayer.Name then
                        pcall(function()
                            u64.Character.HumanoidRootPart.Size = Vector3.new(_G.HeadSize, _G.HeadSize, _G.HeadSize)
                            u64.Character.HumanoidRootPart.Transparency = 0.9
                            u64.Character.HumanoidRootPart.BrickColor = BrickColor.new('Really blue')
                            u64.Character.HumanoidRootPart.Material = 'Neon'
                            u64.Character.HumanoidRootPart.CanCollide = false
                        end)
                    end
                end
            end
        end)
    end,
})
v5.Main:AddButton({
    Title = 'Mega Hitbox',
    Description = 'Working!',
    Callback = function()
        _G.HeadSize = 30
        _G.Disabled = true

        game:GetService('RunService').RenderStepped:connect(function()
            if _G.Disabled then
                local v65 = next
                local v66, v67 = game:GetService('Players'):GetPlayers()

                while true do
                    local u68

                    v67, u68 = v65(v66, v67)

                    if v67 == nil then
                        break
                    end
                    if u68.Name ~= game:GetService('Players').LocalPlayer.Name then
                        pcall(function()
                            u68.Character.HumanoidRootPart.Size = Vector3.new(_G.HeadSize, _G.HeadSize, _G.HeadSize)
                            u68.Character.HumanoidRootPart.Transparency = 0.9
                            u68.Character.HumanoidRootPart.BrickColor = BrickColor.new('Really blue')
                            u68.Character.HumanoidRootPart.Material = 'Neon'
                            u68.Character.HumanoidRootPart.CanCollide = false
                        end)
                    end
                end
            end
        end)
    end,
})
v5.Main:AddButton({
    Title = 'Disable Hitbox',
    Description = '',
    Callback = function()
        _G.HeadSize = 7
        _G.Disabled = true

        game:GetService('RunService').RenderStepped:connect(function()
            if _G.Disabled then
                local v69 = next
                local v70, v71 = game:GetService('Players'):GetPlayers()

                while true do
                    local u72

                    v71, u72 = v69(v70, v71)

                    if v71 == nil then
                        break
                    end
                    if u72.Name ~= game:GetService('Players').LocalPlayer.Name then
                        pcall(function()
                            u72.Character.HumanoidRootPart.Size = Vector3.new(_G.HeadSize, _G.HeadSize, _G.HeadSize)
                            u72.Character.HumanoidRootPart.Transparency = 1
                            u72.Character.HumanoidRootPart.BrickColor = BrickColor.new('Really blue')
                            u72.Character.HumanoidRootPart.Material = 'Neon'
                            u72.Character.HumanoidRootPart.CanCollide = false
                        end)
                    end
                end
            end
        end)
    end,
})
v5.Anti:AddButton({
    Title = 'Anti-Ban',
    Description = 'Removes Ban Button',
    Callback = function()
        game.StarterGui.StaticScreenGui.BanHacker:Destroy()
        game.Players.LocalPlayer.PlayerGui.StaticScreenGui.BanHacker:Destroy()
    end,
})
v5.Anti:AddButton({
    Title = 'Anti-Fall',
    Description = 'When You Fall You Teleport Back Everywere',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/zephyr10101/AntiFall/main/Script'))()
    end,
})
v5.Anti:AddButton({
    Title = 'Anti-Void',
    Description = 'You Dont Die \u{130}n The Void',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Anti-Void-Script-18124'))()
    end,
})
v5.Anti:AddButton({
    Title = 'Anti-AFK',
    Description = 'You Dont Get Kicked For 20 Munites',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/evxncodes/mainroblox/main/anti-afk', true))()
    end,
})
v5.Player:AddButton({
    Title = 'Super Speed',
    Description = 'Die To Reset',
    Callback = function()
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 450
    end,
})
v5.Player:AddButton({
    Title = 'Super Jump',
    Description = 'Die To Reset',
    Callback = function()
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = 300
    end,
})
v2:SetLibrary(v1)
v3:SetLibrary(v1)
v2:IgnoreThemeSettings()
v2:SetIgnoreIndexes({})
v3:SetFolder('FluentScriptHub')
v2:SetFolder('FluentScriptHub/specific-game')
v3:BuildInterfaceSection(v5.Settings)
v2:BuildConfigSection(v5.Settings)
v4:SelectTab(5)
v1:Notify({
    Title = 'KGuestCheatsJ',
    Content = 'The script has been Succesfully Loaded.',
    Duration = 10,
})
v2:LoadAutoloadConfig()
wait(5.5)
setclipboard('https://discord.gg/PWtzj67Vtv')
v1:Notify({
    Title = 'Discord Server',
    Content = 'Discord Server Link Copyied To Your Clipboard',
    Duration = 6,
})
