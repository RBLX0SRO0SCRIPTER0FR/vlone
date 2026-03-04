
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/UI-Interface/CustomFIeld/main/RayField.lua'))()
local u2 = loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/Upbolt/Hydroxide/revision/ohaux.lua'))()
local _ = game.Players.LocalPlayer.Character.Humanoid
local _ = game.Players.LocalPlayer.Backpack['M1 Garand']

for _ = 1, 20 do
    sethiddenproperty(game:GetService('Players').LocalPlayer, 'MaximumSimulationRadius', math.huge)
    sethiddenproperty(game:GetService('Players').LocalPlayer, 'SimulationRadius', math.huge)
end

local function u12(p3)
    local _CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame
    local _CFrame2 = game.Players[p3].Character.HumanoidRootPart.CFrame

    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = _CFrame2

    wait(0.5)

    local v6 = 'shootRifle'
    local v7 = ''
    local v8 = {
        workspace[p3].Torso,
    }
    local v9 = 'shootRifle'
    local v10 = 'hit'
    local v11 = {
        workspace[p3].Humanoid,
    }

    game:GetService('ReplicatedStorage').Event:FireServer(v6, v7, v8)
    game:GetService('ReplicatedStorage').Event:FireServer(v9, v10, v11)
    game:GetService('ReplicatedStorage').Event:FireServer(v6, v7, v8)
    game:GetService('ReplicatedStorage').Event:FireServer(v9, v10, v11)
    game:GetService('ReplicatedStorage').Event:FireServer(v6, v7, v8)
    game:GetService('ReplicatedStorage').Event:FireServer(v9, v10, v11)
    game:GetService('ReplicatedStorage').Event:FireServer(v6, v7, v8)
    game:GetService('ReplicatedStorage').Event:FireServer(v9, v10, v11)
    wait(0.5)

    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = _CFrame
end

local _Main = u1:CreateWindow({
    Name = 'Aentrix',
    LoadingTitle = 'Aentrix naval warfare script',
    LoadingSubtitle = 'by Kweeper',
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = 'Aentrix',
    },
    Discord = {
        Enabled = false,
        Invite = 'noinvitelink',
        RememberJoins = true,
    },
    KeySystem = false,
    KeySettings = {
        Title = 'Sirius Hub',
        Subtitle = 'Key System',
        Note = 'Join the discord (discord.gg/sirius)',
        FileName = 'SiriusKey',
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = 'Hello',
    },
}):CreateTab('Main', 4483362458)

_Main:CreateSection('Info', true)
_Main:CreateLabel('Username: ' .. game.Players.LocalPlayer.Name)

local u14 = _Main:CreateLabel('Team: ' .. tostring(game.Players.LocalPlayer.Team))
local u15 = _Main:CreateLabel('Coins: ' .. tostring(game.Players.LocalPlayer.leaderstats.Coin.Value))

_Main:CreateLabel("loadstring(game:HttpGet('https://raw.githubusercontent.com/KweeperDotJS/Aentrix/main/main.lua'))()")
_Main:CreateSection('Local player', true)
_Main:CreateSlider({
    Name = 'Walkspeed',
    Info = 'Changes your walkspeed',
    Range = {16, 116},
    Increment = 1,
    Suffix = 'Studs per second',
    CurrentValue = game.Players.LocalPlayer.Character.Humanoid.WalkSpeed,
    Flag = 'Slider1',
    Callback = function(p16)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p16
    end,
})
_Main:CreateSlider({
    Name = 'Jump power',
    Info = 'Changes your Jump power',
    Range = {50, 150},
    Increment = 1,
    Suffix = 'Studs per jump',
    CurrentValue = game.Players.LocalPlayer.Character.Humanoid.JumpPower,
    Flag = 'Slider2',
    Callback = function(p17)
        game.Players.LocalPlayer.Character.Humanoid.UseJumpPower = true
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = p17
    end,
})
_Main:CreateSection('Teleports', true)
_Main:CreateDropdown({
    Name = 'Places',
    Options = {
        'Harbor',
        'Island A',
        'Island B',
        'Island C',
    },
    CurrentOption = {
        'Please select',
    },
    MultipleOptions = false,
    Flag = 'PlaceTp',
    Callback = function(p18)
        local v19 = p18[1]

        if v19 == 'Harbor' then
            game:GetService('ReplicatedStorage'):WaitForChild('Event'):FireServer(unpack({
                'Teleport',
                {
                    'Harbour',
                    '',
                },
            }))
        elseif v19 == 'Island A' then
            local v20, v21, v22 = pairs(workspace:GetChildren())

            while true do
                local v23

                v22, v23 = v20(v21, v22)

                if v22 == nil then
                    break
                end
                if v23.Name == 'Island' and v23.IslandCode.Value == 'A' then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v23.Body.Airport.CFrame
                end
            end
        elseif v19 == 'Island B' then
            local v24, v25, v26 = pairs(workspace:GetChildren())

            while true do
                local v27

                v26, v27 = v24(v25, v26)

                if v26 == nil then
                    break
                end
                if v27.Name == 'Island' and v27.IslandCode.Value == 'B' then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v27.Body.Airport.CFrame
                end
            end
        elseif v19 == 'Island C' then
            local v28, v29, v30 = pairs(workspace:GetChildren())

            while true do
                local v31

                v30, v31 = v28(v29, v30)

                if v30 == nil then
                    break
                end
                if v31.Name == 'Island' and v31.IslandCode.Value == 'C' then
                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v31.Body.Airport.CFrame
                end
            end
        end
    end,
})
_Main:CreateInput({
    Name = 'Players',
    PlaceholderText = 'Player name',
    RemoveTextAfterFocusLost = false,
    Callback = function(p32)
        print(p32)

        local v33 = game.Players:GetPlayers()

        for v34 = 1, #v33 do
            local v35 = v33[v34]

            if string.lower(v35.Name):sub(1, #p32) == string.lower(p32) then
                local _Name = v35.Name

                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players[_Name].Character.HumanoidRootPart.CFrame

                break
            end
        end
    end,
})
_Main:CreateSection('Destruction', true)
_Main:CreateButton({
    Name = 'Inf ammo',
    Callback = function()
        local _TriggerScript = game.Players.LocalPlayer.Character['M1 Garand'].TriggerScript
        local v38 = 2
        local v39 = {
            'KeyCode',
            'Enum',
            'R',
            Enum.KeyCode.R,
        }
        local v40 = u2.searchClosure(_TriggerScript, 'Unnamed function', v38, v39)
        local _huge = math.huge

        debug.setupvalue(v40, v38, _huge)
    end,
})
_Main:CreateInput({
    Name = 'Kill a player',
    PlaceholderText = 'Player name',
    RemoveTextAfterFocusLost = false,
    Callback = function(p42)
        u1:Notify({
            Title = 'Aentrix kill player',
            Content = 'Make sure to equip your gun bro',
            Duration = 3,
            Image = 4483362458,
        })

        local v43 = game.Players:GetPlayers()

        for v44 = 1, #v43 do
            local v45 = v43[v44]

            if string.lower(v45.Name):sub(1, #p42) == string.lower(p42) then
                u12(v45.Name)

                break
            end
        end
    end,
})
_Main:CreateButton({
    Name = 'Kill all enemies',
    Callback = function()
        local v46, v47, v48 = pairs(game:GetService('Players'):GetPlayers())

        while true do
            local v49

            v48, v49 = v46(v47, v48)

            if v48 == nil then
                break
            end
            if v49.Team ~= game.Players.LocalPlayer.Team then
                u12(v49.Name)
                wait(1.2)
            end
        end
    end,
})
_Main:CreateSection('Auto win', true)
_Main:CreateButton({
    Name = 'Set up auto win (USA)',
    Callback = function()
        local v50 = {
            workspace.USDock.VehicleSP.Airport,
            'Bomber',
            2,
        }

        game:GetService('ReplicatedStorage').Event:FireServer('VSpawn', v50)
    end,
})
_Main:CreateButton({
    Name = 'Auto win (USA)',
    Callback = function()
        local v51, v52, v53 = pairs(workspace:GetChildren())

        while true do
            local v54

            v53, v54 = v51(v52, v53)

            if v53 == nil then
                break
            end
            if v54.Name == 'Bomber' and v54.Seat.BillboardGui.TextLabel.Text == game.Players.LocalPlayer.Name then
                for _ = 1, 28 do
                    print('vehicle found')
                    game.Players.LocalPlayer.Character:MoveTo(v54.Seat.Position)
                    wait(2)
                    v54:MoveTo(Vector3.new(-0.000428, 200, -8142))
                    wait(0.3)
                    game:GetService('ReplicatedStorage').Event:FireServer('bomb')
                    wait(0.2)
                    game:GetService('ReplicatedStorage').Event:FireServer('stopEngine')
                    v54:MoveTo(Vector3.new(0.000427, 50, 8142))
                end
            end
        end
    end,
})
_Main:CreateButton({
    Name = 'Set up auto win (JAPAN)',
    Callback = function()
        local v55 = {
            workspace.JapanDock.VehicleSP.Airport,
            'Bomber',
            2,
        }

        game:GetService('ReplicatedStorage').Event:FireServer('VSpawn', v55)
    end,
})
_Main:CreateButton({
    Name = 'Auto win (JAPAN)',
    Callback = function()
        local v56, v57, v58 = pairs(workspace:GetChildren())

        while true do
            local v59

            v58, v59 = v56(v57, v58)

            if v58 == nil then
                break
            end
            if v59.Name == 'Bomber' and v59.Seat.BillboardGui.TextLabel.Text == game.Players.LocalPlayer.Name then
                for _ = 1, 28 do
                    print('vehicle found')
                    game.Players.LocalPlayer.Character:MoveTo(v59.Seat.Position)
                    wait(2)
                    v59:MoveTo(Vector3.new(0.000427, 200, 8142))
                    wait(0.3)
                    game:GetService('ReplicatedStorage').Event:FireServer('bomb')
                    wait(0.2)
                    game:GetService('ReplicatedStorage').Event:FireServer('stopEngine')
                    v59:MoveTo(Vector3.new(-0.000428, 50, -8142))
                end
            end
        end
    end,
})
_Main:CreateSection('Misc', true)
_Main:CreateButton({
    Name = 'Quit',
    Callback = function()
        u1:Destroy()
    end,
})
game.Players.LocalPlayer:GetPropertyChangedSignal('Team'):Connect(function()
    wait(0.5)
    u14:Set('Team: ' .. tostring(game.Players.LocalPlayer.Team))
end)
game.Players.LocalPlayer.leaderstats.Coin:GetPropertyChangedSignal('Value'):Connect(function()
    wait(0.5)
    u15:Set('Coins: ' .. tostring(game.Players.LocalPlayer.leaderstats.Coin.Value))
end)
