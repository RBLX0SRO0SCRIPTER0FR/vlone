
loadstring(game:HttpGet('https://raw.githubusercontent.com/REDzHUB/LibraryV2/main/redzLib'))()

local v1 = MakeWindow
local v2 = {
    Hub = {
        Title = 'VR7 Hub | MurderMystery',
        Animation = 'by v_r7',
    },
}
local v3 = {
    KeySystem = false,
    Title = '\u{fffd}\u{644}\u{645}\u{641}\u{62a}\u{627}\u{62d}',
    Description = '',
    KeyLink = '',
    Keys = {
        '1234',
    },
    Notifi = {
        Notifications = true,
        CorrectKey = '\u{fffd}\u{645} \u{641}\u{62a}\u{62d} \u{633}\u{643}\u{631}\u{628}\u{62a}...',
        Incorrectkey = '\u{fffd}\u{644}\u{645}\u{641}\u{62a}\u{627}\u{62d} \u{63a}\u{644}\u{637}',
        CopyKeyLink = 'Copied to Clipboard',
    },
}

v2.Key = v3

v1(v2)

Main = MakeTab({
    Name = '\u{fffd}\u{644}\u{628}\u{62f}\u{627}\u{64a}\u{647} | Script',
})

AddSection(Main, {
    '\u{fffd}\u{646} \u{635}\u{646}\u{639} VR7',
})
AddButton(Main, {
    Name = '\u{fffd}\u{633}\u{62e} \u{631}\u{627}\u{628}\u{637} \u{633}\u{64a}\u{631}\u{641}\u{631} \u{627}\u{644}\u{62f}\u{64a}\u{633}\u{643}\u{648}\u{631}\u{62f}',
    Callback = function()
        setclipboard('https://discord.gg/vr7')
    end,
})

Main = MakeTab({
    Name = '\u{fffd}\u{644}\u{62a}\u{62e}\u{631}\u{64a}\u{628} | Misc',
})

AddButton(Main, {
    Name = '\u{fffd}\u{64a}\u{631}\u{627}\u{646} \u{627}\u{644}\u{643}\u{644}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Majeedl12/M7/63cb1b5be00892302652e0e25a8b11c8617423ee/Fling.allMajed.Lua'))()
    end,
})
AddButton(Main, {
    Name = '\u{fffd}\u{643}\u{631}\u{628}\u{62a} \u{627}\u{62e}\u{62a}\u{641}\u{627}\u{621}',
    Callback = function()
        loadstring(game:HttpGet('https://gist.githubusercontent.com/skid123skidlol/cd0d2dce51b3f20ad1aac941da06a1a1/raw/f58b98cce7d51e53ade94e7bb460e4f24fb7e0ff/%257BFE%257D%2520Invisible%2520Tool%2520(can%2520hold%2520tools)', true))()
    end,
})
AddButton(Main, {
    Name = '\u{fffd}\u{643}\u{631}\u{628}\u{62a} \u{64a}\u{639}\u{637}\u{64a}\u{643} \u{631}\u{627}\u{62f}\u{64a}\u{648}',
    Callback = function()
        _G.boomboxb = game:GetObjects('rbxassetid://740618400')[1]
        _G.boomboxb.Parent = game:GetService('Players').LocalPlayer.Backpack

        loadstring(_G.boomboxb.Client.Source)()
        loadstring(_G.boomboxb.Server.Source)()
    end,
})

Main = MakeTab({
    Name = ' \u{627}\u{644}\u{643}\u{634}\u{641} | Esp',
})

AddButton(Main, {
    Name = '\u{fffd}\u{634}\u{641} \u{627}\u{644}\u{642}\u{627}\u{62a}\u{644}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/SH7SwQvy'))()
    end,
})
AddButton(Main, {
    Name = '\u{fffd}\u{634}\u{641} \u{627}\u{644}\u{634}\u{631}\u{637}\u{64a}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/SH7SwQvy'))()
    end,
})
AddButton(Main, {
    Name = '\u{fffd}\u{634}\u{641} \u{627}\u{644}\u{643}\u{644}',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/SH7SwQvy'))()
    end,
})

Main = MakeTab({
    Name = '\u{fffd}\u{644}\u{62a}\u{646}\u{642}\u{644} | Teleport',
})

AddSection(Main, {
    'by VR7',
})
AddButton(Main, {
    Name = '\u{fffd}\u{646}\u{642}\u{644} \u{627}\u{644}\u{649} \u{627}\u{644}\u{642}\u{627}\u{62a}\u{644}',
    Callback = function()
        local _Players = game:GetService('Players')
        local v5, v6, v7 = pairs(_Players:GetPlayers())

        while true do
            local v8

            v7, v8 = v5(v6, v7)

            if v7 == nil then
                break
            end

            local v9 = v8.Backpack:GetChildren()
            local v10, v11, v12 = pairs(v9)

            while true do
                local v13

                v12, v13 = v10(v11, v12)

                if v12 == nil then
                    break
                end
                if v13.Name == 'Knife' then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players[v13.Parent.Parent.Name].Character.HumanoidRootPart.CFrame
                end
            end
        end
    end,
})
AddButton(Main, {
    Name = '\u{fffd}\u{646}\u{642}\u{644} \u{627}\u{644}\u{649} \u{627}\u{644}\u{634}\u{631}\u{637}\u{64a}',
    Callback = function()
        local _Players2 = game:GetService('Players')
        local v15, v16, v17 = pairs(_Players2:GetPlayers())

        while true do
            local v18

            v17, v18 = v15(v16, v17)

            if v17 == nil then
                break
            end

            local v19 = v18.Backpack:GetChildren()
            local v20, v21, v22 = pairs(v19)

            while true do
                local v23

                v22, v23 = v20(v21, v22)

                if v22 == nil then
                    break
                end
                if v23.Name == 'Gun' then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players[v23.Parent.Parent.Name].Character.HumanoidRootPart.CFrame
                end
            end
        end
    end,
})
AddButton(Main, {
    Name = '\u{fffd}\u{62e}\u{630} \u{627}\u{644}\u{645}\u{633}\u{62f}\u{633} \u{627}\u{630}\u{627} \u{643}\u{627}\u{646} \u{637}\u{627}\u{64a}\u{62d}',
    Callback = function()
        local _X = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.X
        local _Y = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.Y
        local _Z = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.Z

        if workspace:FindFirstChild('GunDrop') == nil then
            game.StarterGui:SetCore('SendNotification', {
                Title = '\u{fffd}\u{648}\u{628}\u{648}\u{62a} VR7',
                Text = '\u{fffd}\u{627}\u{62d}\u{645}\u{627}\u{631} \u{627}\u{630}\u{627} \u{627}\u{644}\u{634}\u{631}\u{637}\u{64a} \u{645}\u{627}\u{62a} \u{627}\u{636}\u{63a}\u{637} \u{627}\u{644}\u{632}\u{631} ',
                Icon = '',
                Duration = '2',
            })
        else
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace:FindFirstChild('GunDrop').CFrame

            wait(0.25)

            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(_X, _Y, _Z)
        end
    end,
})
AddButton(Main, {
    Name = '\u{fffd}\u{627}\u{631}\u{645} \u{643}\u{648}\u{64a}\u{646}\u{632}',
    Callback = function()
        local v27 = workspace:GetChildren()
        local _X2 = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.X
        local _Y2 = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.Y
        local _Z2 = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.Z
        local v31, v32, v33 = pairs(v27)

        while true do
            local v34

            v33, v34 = v31(v32, v33)

            if v33 == nil then
                break
            end

            local v35 = v34:GetChildren()
            local v36, v37, v38 = pairs(v35)

            while true do
                local v39

                v38, v39 = v36(v37, v38)

                if v38 == nil then
                    break
                end
                if v39.Name == 'CoinContainer' then
                    if v39.Coin_Server:FindFirstChild('Coin') == nil then
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(_X2, _Y2, _Z2)
                        script.Parent.BackgroundColor3 = Color3.fromRGB(255, 51, 51)
                        toggle = false
                    else
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v39.Coin_Server.Coin.CFrame
                    end
                end
            end
        end
    end,
})

local v40 = MakeTab({
    Name = '\u{fffd}\u{644}\u{644}\u{627}\u{639}\u{628} | Player',
})

AddSlider(v40, {
    Name = '\u{fffd}\u{644}\u{633}\u{631}\u{639}\u{647}',
    MinValue = 25,
    MaxValue = 300,
    Default = 0,
    Increase = 1,
    Callback = function(p41)
        getgenv().Walkspeed = p41

        pcall(function()
            game:GetService('Players').LocalPlayer.Character.Humanoid.WalkSpeed = p41
        end)
    end,
})
AddToggle(v40, {
    Name = 'Loop \u{627}\u{644}\u{633}\u{631}\u{639}\u{647}',
    Callback = function(p42)
        getgenv().loopW = p42

        game:GetService('RunService').Heartbeat:Connect(function()
            if loopW == true then
                pcall(function()
                    game:GetService('Players').LocalPlayer.Character.Humanoid.WalkSpeed = Walkspeed
                end)
            end
        end)
    end,
})
AddSlider(v40, {
    Name = '\u{fffd}\u{637}',
    MinValue = 25,
    MaxValue = 300,
    Default = 0,
    Increase = 1,
    Callback = function(p43)
        getgenv().Jumppower = p43

        pcall(function()
            game:GetService('Players').LocalPlayer.Character.Humanoid.JumpPower = p43
        end)
    end,
})
AddToggle(v40, {
    Name = 'Loop \u{627}\u{644}\u{646}\u{637}',
    Callback = function(p44)
        getgenv().loopJ = p44

        game:GetService('RunService').Heartbeat:Connect(function()
            if loopJ == true then
                pcall(function()
                    game:GetService('Players').LocalPlayer.Character.Humanoid.JumpPower = Jumppower
                end)
            end
        end)
    end,
})
