
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))():MakeWindow({
    Name = 'Xtrey10x Hub - War Machines',
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = 'OrionTest',
}):MakeTab({
    Name = 'Main',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v1:AddSection({
    Name = 'Missions',
})
v1:AddToggle({
    Name = 'Kill Aura',
    Default = false,
    Callback = function(p2)
        print(p2)

        _G.killaura = p2

        while _G.killaura == true and wait() do
            game:GetService('Players').LocalPlayer.Character.Fists.ToolListnerEvent:FireServer(unpack({
                'Activate',
            }))
        end
    end,
})
v1:AddToggle({
    Name = 'AutoFarm Mobs',
    Default = false,
    Callback = function(p3)
        print(p3)

        _G.auto = p3

        while wait() and _G.auto ~= false do
            local v4, v5, v6 = pairs(game:GetService('Workspace').Missions:GetDescendants())

            while true do
                local v7

                v6, v7 = v4(v5, v6)

                if v6 == nil then
                    break
                end
                if v7.Name == 'AISpawner' then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v7.Bandit.HumanoidRootPart.CFrame * CFrame.new(0, 0, 5)
                end
            end
        end
    end,
})
v1:AddSlider({
    Name = 'Size',
    Min = 0,
    Max = 100,
    Default = 5,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = 'Hitbox',
    Callback = function(p8)
        print(p8)

        Size2 = p8
    end,
})
v1:AddToggle({
    Name = 'Mob Hitbox',
    Default = false,
    Callback = function(p9)
        print(p9)

        _G.auto = p9

        while wait() and _G.auto ~= false do
            local v10, v11, v12 = pairs(game:GetService('Workspace').Missions:GetDescendants())

            while true do
                local v13

                v12, v13 = v10(v11, v12)

                if v12 == nil then
                    break
                end
                if v13.Name == 'AISpawner' then
                    v13.Bandit.HumanoidRootPart.Size = Vector3.new(Size2, Size2, Size2)
                    v13.Bandit.HumanoidRootPart.CanCollide = false
                    v13.Bandit.HumanoidRootPart.Transparency = 0.8
                end
            end
        end
    end,
})
v1:AddSection({
    Name = 'Teleports',
})
v1:AddButton({
    Name = 'Teleport Random Mission',
    Callback = function()
        print('button pressed')

        local v14, v15, v16 = pairs(game:GetService('Workspace').Missions:GetDescendants())

        while true do
            local v17

            v16, v17 = v14(v15, v16)

            if v16 == nil then
                break
            end
            if v17.Name == 'SmokePart' then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v17.SmokePart.CFrame
            end
        end
    end,
})
v1:AddButton({
    Name = 'Teleport Safezone',
    Callback = function()
        print('button pressed')

        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game:GetService('Workspace').Safezones.Safezone.CFrame
    end,
})
v1:AddSection({
    Name = 'Player',
})
v1:AddSlider({
    Name = 'WalkSpeed',
    Min = 0,
    Max = 100,
    Default = 5,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = 'Speed',
    Callback = function(p18)
        print(p18)

        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p18
    end,
})
v1:AddSlider({
    Name = 'JumpPower',
    Min = 0,
    Max = 100,
    Default = 5,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = 'Power',
    Callback = function(p19)
        print(p19)

        game.Players.LocalPlayer.Character.Humanoid.JumpPower = p19
    end,
})
