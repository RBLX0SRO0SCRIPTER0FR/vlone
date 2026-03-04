
if table.find({
    'NileRedStans',
    'Thinhgas96',
}, game.Players.LocalPlayer.Name) then
    game.Players:WaitForChild('LocalPlayer'):Kick("Blacklisted from Oof's Impossible Mode for inappropiate use.")
end

game.TextChatService.TextChannels.RBXSystem:DisplaySystemMessage('<font color="rgb(0, 255, 0)">[Oof\'s Impossible Mode]: Script succesfully executed.</font> ')
game.TextChatService.TextChannels.RBXSystem:DisplaySystemMessage('<font color="rgb(0, 255, 0)">Version: 1.8a</font> ')
print('EARLY MODE: OFF')
game.TextChatService.TextChannels.RBXSystem:DisplaySystemMessage('<font color="rgb(255, 255, 255)">Good Luck.</font> ')
require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption("Oof's impossible mode script succesfully loaded. V1.8a (REWORKED EDITION)", true)
coroutine.wrap(function()
    game:GetService('ReplicatedStorage').GameData.LatestRoom.Changed:Connect(function(p1)
        L = game:GetService('Workspace').CurrentRooms[p1].PathfindNodes:Clone()
        L.Parent = game:GetService('Workspace').CurrentRooms[p1]
        L.Name = 'Nodes'
    end)
end)()
game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
game.StarterGui:SetCore('ChatMakeSystemMessage', {
    Text = 'Script synced according to the room.',
    Color = Color3.fromRGB(255, 255, 255),
    Font = nothingactually,
    FontSize = Enum.FontSize.Size24,
})
require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption("Script sync'd according to the room.", true)
coroutine.wrap(function()
    wait(1e-8)

    local _JobId = game.JobId
    local v3 = string.gsub(_JobId, '%D+', '')
    local v4 = Random.new(v3 / 9)
    local u5 = {
        v4:NextInteger(1, 10),
        v4:NextInteger(10, 20),
        v4:NextInteger(20, 30),
        v4:NextInteger(30, 40),
        v4:NextInteger(40, 50),
        v4:NextInteger(50, 60),
        v4:NextInteger(60, 70),
        v4:NextInteger(70, 80),
        v4:NextInteger(80, 90),
        v4:NextInteger(90, 100),
    }

    game.ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
        if table.find(u5, game.ReplicatedStorage.GameData.LatestRoom.Value) then
            loadstring(game:HttpGet('https://github.com/TheendisnearDonotfear/FearmodeDoors/raw/main/eyesop'))()
        end
    end)
end)()
coroutine.wrap(function()
    while true do
        local v6 = math.random(30, 60)

        wait(v6)
        loadstring(game:HttpGet('https://github.com/PABMAXICHAC/doors-monsters-scripts/raw/main/spawnScreech'))()
    end
end)()
coroutine.wrap(function()
    loadstring(game:HttpGet('https://github.com/TheendisnearDonotfear/ImpossibleModeDoors/raw/main/ap'))()
end)()
coroutine.wrap(function()
    local _JobId2 = game.JobId
    local v8 = string.gsub(_JobId2, '%D+', '')
    local u9 = Random.new(v8 + 5123)

    if game:GetService('ReplicatedStorage').GameData.Floor.Value ~= 'Hotel' then
        if game:GetService('ReplicatedStorage').GameData.Floor.Value == 'Rooms' and (isfile("Oof's Impossible Mode Saves.oof") and readfile("Oof's Impossible Mode Saves.oof") == 'PQbLAzPNLxczvCXV') then
            while true do
                wait(75)
                game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()
                loadstring(game:HttpGet('https://github.com/PABMAXICHAC/doors-monsters-models/raw/main/a150'))()
            end
        end
    else
        game.ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
            local v10 = next
            local v11, v12 = game.Workspace.CurrentRooms[game.ReplicatedStorage.GameData.LatestRoom.Value].Assets:GetDescendants()

            while true do
                local v13

                v12, v13 = v10(v11, v12)

                if v12 == nil then
                    break
                end
                if v13.Name == 'Painting_Small' and u9:NextInteger(1, 10) == 1 then
                    local v14 = v13:Clone()

                    v14.Parent = v13.Parent
                    v14.Canvas.SurfaceGui.ImageLabel.Image = 'rbxassetid://12471460355'
                    v14.Canvas.SurfaceGui.ImageLabel.BackgroundTransparency = 1
                    v14.Canvas.SurfaceGui.ImageLabel.BackgroundColor3 = Color3.fromRGB(159, 159, 159)
                    v14.Canvas.SurfaceGui.ImageLabel.ImageTransparency = 0.5
                    v14.Name = 'Painting Easter Egg'

                    v14.InteractPrompt.Triggered:Connect(function()
                        require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption('This painting looks awkward...', true)
                        wait(3)
                        require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption('I think i might see this later in the future...', true)
                        writefile("Oof's Impossible Mode Saves.oof", 'PQbLAzPNLxczvCXV')
                    end)
                    v13:Destroy()
                end
            end
        end)
    end
end)()
coroutine.wrap(function()
    wait(1e-8)

    local _JobId3 = game.JobId
    local v16 = string.gsub(_JobId3, '%D+', '')
    local v17 = Random.new(v16 / 12)
    local u18 = {
        v17:NextInteger(1, 40),
        v17:NextInteger(41, 60),
        v17:NextInteger(61, 80),
        v17:NextInteger(81, 101),
    }

    game.ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
        if table.find(u18, game.ReplicatedStorage.GameData.LatestRoom.Value) then
            game.ReplicatedStorage.GameData.LatestRoom.Changed:Wait()

            if game:GetService('ReplicatedStorage').GameData.Floor.Value == 'Hotel' then
                firesignal(game.ReplicatedStorage.EntityInfo.UseEventModule.OnClientEvent, 'flicker', game.ReplicatedStorage.GameData.LatestRoom.Value, 10)
                wait(12)
            end
            if game:GetService('ReplicatedStorage').GameData.Floor.Value == 'Rooms' then
                local _ColorCorrectionEffect = Instance.new('ColorCorrectionEffect')

                _ColorCorrectionEffect.Name = 'Smiler Light Flicker'
                _ColorCorrectionEffect.Parent = game.Lighting
                _ColorCorrectionEffect.Brightness = 0.1
                _ColorCorrectionEffect.Contrast = 0.3
                _ColorCorrectionEffect.Enabled = false
                _ColorCorrectionEffect.Saturation = -0.4
                _ColorCorrectionEffect.TintColor = Color3.fromRGB(255, 255, 255)

                local _IntValue = Instance.new('IntValue')

                _IntValue.Name = 'SmilerVal1'
                _IntValue.Parent = game.Players.LocalPlayer
                _IntValue.Value = 0

                local _IntValue2 = Instance.new('IntValue')

                _IntValue2.Name = 'SmilerVal2'
                _IntValue2.Parent = game.Players.LocalPlayer
                _IntValue2.Value = 0

                game:GetService('ReplicatedStorage').Sounds.BulbCharge:Play()
                wait(0.772)

                while true do
                    if true then
                        wait(0.1)

                        if _IntValue.Value ~= 0 then
                            if _IntValue.Value == 1 then
                                _ColorCorrectionEffect.Enabled = false
                                _IntValue.Value = _IntValue.Value + 1

                                if _IntValue.Value == 2 then
                                    _IntValue.Value = 0
                                end

                                _IntValue2.Value = _IntValue2.Value + 1
                            end
                        else
                            _ColorCorrectionEffect.Enabled = true
                            game:GetService('ReplicatedStorage').Sounds.BulbZap.PlaybackSpeed = 0.9

                            game:GetService('ReplicatedStorage').Sounds.BulbZap:Play()

                            _IntValue.Value = _IntValue.Value + 1
                            _IntValue2.Value = _IntValue2.Value + 1
                        end
                    end
                    if _IntValue2.Value == 100 then
                        wait(0.1)

                        game:GetService('ReplicatedStorage').Sounds.BulbZap.PlaybackSpeed = 1

                        _ColorCorrectionEffect:Destroy()
                        _IntValue:Destroy()
                        _IntValue2:Destroy()
                    end
                end
            end

            loadstring(game:HttpGet('https://github.com/TheendisnearDonotfear/ImpossibleModeDoors/raw/main/smilur'))()
        end
    end)
end)()
coroutine.wrap(function()
    local _JobId4 = game.JobId
    local v23 = string.gsub(_JobId4, '%D+', '')
    local u24 = Random.new(v23 / 8)
    local u25 = {}
    local v26 = u24

    __set_list(u25, 1, {
        u24.NextInteger(v26, 1, 100),
    })
    game.ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
        if table.find(u25, game.ReplicatedStorage.GameData.LatestRoom.Value) then
            if u24:NextInteger(1, 100) ~= 1 then
                require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption('Secret entity did not spawn.', true)
            else
                loadstring(game:HttpGet('https://github.com/TheendisnearDonotfear/ImpossibleModeDoors/raw/main/smileyr'))()
            end
        end
    end)
end)
coroutine.wrap(function()
    wait(1e-8)

    local _JobId5 = game.JobId
    local v28 = string.gsub(_JobId5, '%D+', '')
    local v29 = Random.new(v28 + 42107)
    local u30 = {
        v29:NextInteger(1, 50),
        v29:NextInteger(51, 101),
    }

    game.ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
        if table.find(u30, game.ReplicatedStorage.GameData.LatestRoom.Value) then
            local _Value = game.ReplicatedStorage.GameData.LatestRoom.Value
            local _Sound = Instance.new('Sound', workspace)

            _Sound.SoundId = 'rbxassetid://933230732'
            _Sound.Volume = 1

            _Sound:Play()
            wait(1)

            if _Value ~= game.ReplicatedStorage.GameData.LatestRoom.Value then
                game.Players.LocalPlayer.Character.Humanoid.Health = 0

                local _LocalPlayer = game:GetService('Players').LocalPlayer

                game.ReplicatedStorage.GameStats['Player_' .. _LocalPlayer.Name].Total.DeathCause.Value = 'Hunger [Opened Door]'

                firesignal(game.ReplicatedStorage.Bricks.DeathHint.OnClientEvent, {
                    'Why did you open the door...',
                    "Try not to open the door during hunger's scream next time!",
                })
            end

            wait(1)

            if _Value ~= game.ReplicatedStorage.GameData.LatestRoom.Value then
                game.Players.LocalPlayer.Character.Humanoid.Health = 0

                local _LocalPlayer2 = game:GetService('Players').LocalPlayer

                game.ReplicatedStorage.GameStats['Player_' .. _LocalPlayer2.Name].Total.DeathCause.Value = 'Hunger [Opened Door]'

                firesignal(game.ReplicatedStorage.Bricks.DeathHint.OnClientEvent, {
                    'Why did you open the door...',
                    "Try not to open the door during hunger's scream next time!",
                })
            end

            wait(1)

            if _Value ~= game.ReplicatedStorage.GameData.LatestRoom.Value then
                game.Players.LocalPlayer.Character.Humanoid.Health = 0

                local _LocalPlayer3 = game:GetService('Players').LocalPlayer

                game.ReplicatedStorage.GameStats['Player_' .. _LocalPlayer3.Name].Total.DeathCause.Value = 'Hunger [Opened Door]'

                firesignal(game.ReplicatedStorage.Bricks.DeathHint.OnClientEvent, {
                    'Why did you open the door...',
                    "Try not to open the door during hunger's scream next time!",
                })
            end

            wait(1)

            if _Value ~= game.ReplicatedStorage.GameData.LatestRoom.Value then
                game.Players.LocalPlayer.Character.Humanoid.Health = 0

                local _LocalPlayer4 = game:GetService('Players').LocalPlayer

                game.ReplicatedStorage.GameStats['Player_' .. _LocalPlayer4.Name].Total.DeathCause.Value = 'Hunger [Opened Door]'

                firesignal(game.ReplicatedStorage.Bricks.DeathHint.OnClientEvent, {
                    'Why did you open the door...',
                    "Try not to open the door during hunger's scream next time!",
                })
            end

            wait(1)

            if _Value ~= game.ReplicatedStorage.GameData.LatestRoom.Value then
                game.Players.LocalPlayer.Character.Humanoid.Health = 0

                local _LocalPlayer5 = game:GetService('Players').LocalPlayer

                game.ReplicatedStorage.GameStats['Player_' .. _LocalPlayer5.Name].Total.DeathCause.Value = 'Hunger [Opened Door]'

                firesignal(game.ReplicatedStorage.Bricks.DeathHint.OnClientEvent, {
                    'Why did you open the door...',
                    "Try not to open the door during hunger's scream next time!",
                })
            end

            wait(1)

            if _Value ~= game.ReplicatedStorage.GameData.LatestRoom.Value then
                game.Players.LocalPlayer.Character.Humanoid.Health = 0

                local _LocalPlayer6 = game:GetService('Players').LocalPlayer

                game.ReplicatedStorage.GameStats['Player_' .. _LocalPlayer6.Name].Total.DeathCause.Value = 'Hunger [Opened Door]'

                firesignal(game.ReplicatedStorage.Bricks.DeathHint.OnClientEvent, {
                    'Why did you open the door...',
                    "Try not to open the door during hunger's scream next time!",
                })
            end

            wait(1)

            if _Value ~= game.ReplicatedStorage.GameData.LatestRoom.Value then
                game.Players.LocalPlayer.Character.Humanoid.Health = 0

                local _LocalPlayer7 = game:GetService('Players').LocalPlayer

                game.ReplicatedStorage.GameStats['Player_' .. _LocalPlayer7.Name].Total.DeathCause.Value = 'Hunger [Opened Door]'

                firesignal(game.ReplicatedStorage.Bricks.DeathHint.OnClientEvent, {
                    'Why did you open the door...',
                    "Try not to open the door during hunger's scream next time!",
                })
            end

            wait(1)

            if _Value ~= game.ReplicatedStorage.GameData.LatestRoom.Value then
                game.Players.LocalPlayer.Character.Humanoid.Health = 0

                local _LocalPlayer8 = game:GetService('Players').LocalPlayer

                game.ReplicatedStorage.GameStats['Player_' .. _LocalPlayer8.Name].Total.DeathCause.Value = 'Hunger [Opened Door]'

                firesignal(game.ReplicatedStorage.Bricks.DeathHint.OnClientEvent, {
                    'Why did you open the door...',
                    "Try not to open the door during hunger's scream next time!",
                })
            end

            wait(1)

            if _Value ~= game.ReplicatedStorage.GameData.LatestRoom.Value then
                game.Players.LocalPlayer.Character.Humanoid.Health = 0

                local _LocalPlayer9 = game:GetService('Players').LocalPlayer

                game.ReplicatedStorage.GameStats['Player_' .. _LocalPlayer9.Name].Total.DeathCause.Value = 'Hunger [Opened Door]'

                firesignal(game.ReplicatedStorage.Bricks.DeathHint.OnClientEvent, {
                    'Why did you open the door...',
                    "Try not to open the door during hunger's scream next time!",
                })
            end

            wait(1)

            if _Value ~= game.ReplicatedStorage.GameData.LatestRoom.Value then
                game.Players.LocalPlayer.Character.Humanoid.Health = 0

                local _LocalPlayer10 = game:GetService('Players').LocalPlayer

                game.ReplicatedStorage.GameStats['Player_' .. _LocalPlayer10.Name].Total.DeathCause.Value = 'Hunger [Opened Door]'

                firesignal(game.ReplicatedStorage.Bricks.DeathHint.OnClientEvent, {
                    'Why did you open the door...',
                    "Try not to open the door during hunger's scream next time!",
                })
            end

            wait(1)

            if _Value ~= game.ReplicatedStorage.GameData.LatestRoom.Value then
                game.Players.LocalPlayer.Character.Humanoid.Health = 0

                local _LocalPlayer11 = game:GetService('Players').LocalPlayer

                game.ReplicatedStorage.GameStats['Player_' .. _LocalPlayer11.Name].Total.DeathCause.Value = 'Hunger [Opened Door]'

                firesignal(game.ReplicatedStorage.Bricks.DeathHint.OnClientEvent, {
                    'Why did you open the door...',
                    "Try not to open the door during hunger's scream next time!",
                })
            end

            wait(1)

            if _Value ~= game.ReplicatedStorage.GameData.LatestRoom.Value then
                game.Players.LocalPlayer.Character.Humanoid.Health = 0

                local _LocalPlayer12 = game:GetService('Players').LocalPlayer

                game.ReplicatedStorage.GameStats['Player_' .. _LocalPlayer12.Name].Total.DeathCause.Value = 'Hunger [Opened Door]'

                firesignal(game.ReplicatedStorage.Bricks.DeathHint.OnClientEvent, {
                    'Why did you open the door...',
                    "Try not to open the door during hunger's scream next time!",
                })
            end

            wait(1)

            if _Value ~= game.ReplicatedStorage.GameData.LatestRoom.Value then
                game.Players.LocalPlayer.Character.Humanoid.Health = 0

                local _LocalPlayer13 = game:GetService('Players').LocalPlayer

                game.ReplicatedStorage.GameStats['Player_' .. _LocalPlayer13.Name].Total.DeathCause.Value = 'Hunger [Opened Door]'

                firesignal(game.ReplicatedStorage.Bricks.DeathHint.OnClientEvent, {
                    'Why did you open the door...',
                    "Try not to open the door during hunger's scream next time!",
                })
            end

            wait(1)

            if _Value ~= game.ReplicatedStorage.GameData.LatestRoom.Value then
                game.Players.LocalPlayer.Character.Humanoid.Health = 0

                local _LocalPlayer14 = game:GetService('Players').LocalPlayer

                game.ReplicatedStorage.GameStats['Player_' .. _LocalPlayer14.Name].Total.DeathCause.Value = 'Hunger [Opened Door]'

                firesignal(game.ReplicatedStorage.Bricks.DeathHint.OnClientEvent, {
                    'Why did you open the door...',
                    "Try not to open the door during hunger's scream next time!",
                })
            end

            wait(1)

            if _Value ~= game.ReplicatedStorage.GameData.LatestRoom.Value then
                game.Players.LocalPlayer.Character.Humanoid.Health = 0

                local _LocalPlayer15 = game:GetService('Players').LocalPlayer

                game.ReplicatedStorage.GameStats['Player_' .. _LocalPlayer15.Name].Total.DeathCause.Value = 'Hunger [Opened Door]'

                firesignal(game.ReplicatedStorage.Bricks.DeathHint.OnClientEvent, {
                    'Why did you open the door...',
                    "Try not to open the door during hunger's scream next time!",
                })
            end

            wait(1)

            if _Value ~= game.ReplicatedStorage.GameData.LatestRoom.Value then
                game.Players.LocalPlayer.Character.Humanoid.Health = 0

                local _LocalPlayer16 = game:GetService('Players').LocalPlayer

                game.ReplicatedStorage.GameStats['Player_' .. _LocalPlayer16.Name].Total.DeathCause.Value = 'Hunger [Opened Door]'

                firesignal(game.ReplicatedStorage.Bricks.DeathHint.OnClientEvent, {
                    'Why did you open the door...',
                    "Try not to open the door during hunger's scream next time!",
                })
            end

            wait(0.5)

            if _Value ~= game.ReplicatedStorage.GameData.LatestRoom.Value then
                game.Players.LocalPlayer.Character.Humanoid.Health = 0

                local _LocalPlayer17 = game:GetService('Players').LocalPlayer

                game.ReplicatedStorage.GameStats['Player_' .. _LocalPlayer17.Name].Total.DeathCause.Value = 'Hunger [Opened Door]'

                firesignal(game.ReplicatedStorage.Bricks.DeathHint.OnClientEvent, {
                    'Why did you open the door...',
                    "Try not to open the door during hunger's scream next time!",
                })
            end

            loadstring(game:HttpGet('https://github.com/PABMAXICHAC/doors-monsters-scripts/raw/main/HUNGERcrux'))()
        end
    end)
end)()
coroutine.wrap(function()
    local _JobId6 = game.JobId
    local v51 = string.gsub(_JobId6, '%D+', '')
    local v52 = Random.new(v51 / 13)
    local u53 = {
        v52:NextInteger(1, 25),
        v52:NextInteger(26, 50),
        v52:NextInteger(51, 75),
        v52:NextInteger(76, 101),
    }

    game.ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
        if table.find(u53, game.ReplicatedStorage.GameData.LatestRoom.Value) then
            loadstring(game:HttpGet('https://github.com/TheendisnearDonotfear/ImpossibleModeDoors/raw/main/wh1t3ur'))()
        end
    end)
end)()
coroutine.wrap(function()
    game.ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
        if game.ReplicatedStorage.GameData.LatestRoom.Value == 50 then
            loadstring(game:HttpGet('https://github.com/PABMAXICHAC/doors-monsters-models/raw/main/cs_fix'))()
        end
    end)
end)()
coroutine.wrap(function()
    wait(1e-8)

    local _JobId7 = game.JobId
    local v55 = string.gsub(_JobId7, '%D+', '')
    local v56 = Random.new(v55)
    local u57 = {
        v56:NextInteger(1, 20),
        v56:NextInteger(21, 45),
        v56:NextInteger(46, 70),
        v56:NextInteger(71, 101),
    }

    game.ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
        if table.find(u57, game.ReplicatedStorage.GameData.LatestRoom.Value) then
            loadstring(game:HttpGet('https://github.com/PABMAXICHAC/doors-monsters-scripts/raw/main/shhcrux'))()
        end
    end)
end)()
coroutine.wrap(function()
    wait(1e-8)

    local _JobId8 = game.JobId
    local v59 = string.gsub(_JobId8, '%D+', '')
    local v60 = Random.new(v59 / 14)
    local u61 = {
        v60:NextInteger(1, 30),
        v60:NextInteger(31, 60),
        v60:NextInteger(61, 90),
        v60:NextInteger(91, 101),
    }

    game.ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
        if table.find(u61, game.ReplicatedStorage.GameData.LatestRoom.Value) then
            loadstring(game:HttpGet('https://github.com/PABMAXICHAC/doors-monsters-scripts/raw/main/blinkcrux'))()
        end
    end)
end)()
coroutine.wrap(function()
    game.ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
        function spawncruxy(p62)
            local v63 = game:GetObjects('rbxassetid://11631916882')[1]
            local u64 = v63.Handle:Clone()

            v63:Destroy()

            u64.Parent = game.Workspace
            u64.Name = 'Cruxy'
            u64.Position = p62
            u64.Anchored = true

            local v65 = math.random(-90, 90)

            u64.CFrame = CFrame.lookAt(u64.Position, u64.Position - Vector3.new(v65, yy, zy))
            u64.Rotation = Vector3.new(0, v65, -90)

            local _PointLight = Instance.new('PointLight')

            _PointLight.Brightness = 10000
            _PointLight.Parent = u64
            _PointLight.Enabled = true
            _PointLight.Color = Color3.fromRGB(255, 0, 0)
            _PointLight.Range = 1

            local _PointLight2 = Instance.new('PointLight')

            _PointLight2.Brightness = 3
            _PointLight2.Parent = u64
            _PointLight2.Enabled = true
            _PointLight2.Color = Color3.fromRGB(0, 255, 255)
            _PointLight2.Range = 10

            local _ProximityPrompt = Instance.new('ProximityPrompt')

            _ProximityPrompt.Name = 'prompty'
            _ProximityPrompt.MaxActivationDistance = 5
            _ProximityPrompt.ObjectText = 'Custom'
            _ProximityPrompt.RequiresLineOfSight = true
            _ProximityPrompt.Parent = u64
            _ProximityPrompt.Style = 'Custom'

            _ProximityPrompt.Triggered:Connect(function()
                u64:Destroy()

                local u69 = game:GetObjects('rbxassetid://11631916882')[1]

                u69.Parent = game.Players.LocalPlayer.Backpack

                local _LocalPlayer18 = game:GetService('Players').LocalPlayer
                local v71 = _LocalPlayer18.Character or _LocalPlayer18.CharacterAdded:Wait()
                local _Humanoid = v71:WaitForChild('Humanoid')
                local _RightUpperArm = v71:WaitForChild('RightUpperArm')
                local _LeftUpperArm = v71:WaitForChild('LeftUpperArm')
                local _C1 = _RightUpperArm.RightShoulder.C1
                local _C12 = _LeftUpperArm.LeftShoulder.C1

                local function u81(_)
                    _RightUpperArm.Name = 'R_Arm'
                    _LeftUpperArm.Name = 'L_Arm'
                    _RightUpperArm.RightShoulder.C1 = _C1 * CFrame.Angles(math.rad(-90), math.rad(-15), 0)
                    _LeftUpperArm.LeftShoulder.C1 = _C12 * CFrame.new(-0.2, -0.3, -0.5) * CFrame.Angles(math.rad(-125), math.rad(25), math.rad(25))

                    local v77 = next
                    local v78, v79 = _Humanoid:GetPlayingAnimationTracks()

                    while true do
                        local v80

                        v79, v80 = v77(v78, v79)

                        if v79 == nil then
                            break
                        end

                        v80:Stop()
                    end
                end

                u69.Equipped:Connect(function()
                    u81(u69)
                    game.Players.LocalPlayer:SetAttribute('Hidden', true)
                end)
                u69.Unequipped:Connect(function()
                    game.Players.LocalPlayer:SetAttribute('Hidden', false)

                    _RightUpperArm.Name = 'RightUpperArm'
                    _LeftUpperArm.Name = 'LeftUpperArm'
                    _RightUpperArm.RightShoulder.C1 = _C1
                    _LeftUpperArm.LeftShoulder.C1 = _C12
                end)
                require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption('You grab the crucifix.', true)
                wait(3)
                require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption('It has a text on the back: "Made in China"', true)
                wait(3)
                require(game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game).caption('It only works with custom entities.', true)
            end)
        end

        local _Value2 = game:GetService('ReplicatedStorage').GameData.LatestRoom.Value
        local v83 = next
        local v84, v85 = game.Workspace.CurrentRooms[_Value2].Assets:GetDescendants()

        while true do
            local v86

            v85, v86 = v83(v84, v85)

            if v85 == nil then
                break
            end
            if v86.Name == 'Table' and math.random(1, 100) == 1 then
                local v87 = v86.Main.Position + Vector3.new(0, 1.8, 0)

                spawncruxy(v87)
            end
        end
    end)
end)()
coroutine.wrap(function()
    if game:GetService('ReplicatedStorage').GameData.Floor.Value == 'Rooms' then
        game:GetService('ReplicatedStorage').GameData.LatestRoom.Changed:Connect(function()
            local function v93(p88)
                local v89 = {
                    Functions = loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Functions.lua'))(),
                }
                local _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainBandage_Modelrbxmrawtrue = v89.Functions.LoadCustomInstance('https://github.com/PABMAXICHAC/doors-monsters-models/blob/main/Bandage_Model.rbxm?raw=true')

                if typeof(_httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainBandage_Modelrbxmrawtrue) == 'Instance' and _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainBandage_Modelrbxmrawtrue.ClassName == 'Model' then
                    _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainBandage_Modelrbxmrawtrue.PrimaryPart = _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainBandage_Modelrbxmrawtrue.PrimaryPart or _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainBandage_Modelrbxmrawtrue:FindFirstChildWhichIsA('BasePart')
                    _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainBandage_Modelrbxmrawtrue.PrimaryPart.Position = game.Workspace.CurrentRooms[p88].Parts.Floor.Position
                    _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainBandage_Modelrbxmrawtrue.PrimaryPart.Position = _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainBandage_Modelrbxmrawtrue.PrimaryPart.Position + Vector3.new(0, 0.75, 0)
                    _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainBandage_Modelrbxmrawtrue.PrimaryPart.Anchored = true
                    _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainBandage_Modelrbxmrawtrue.Parent = game.Workspace
                    _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainBandage_Modelrbxmrawtrue.Name = 'Bandage'

                    _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainBandage_Modelrbxmrawtrue.ModulePrompt.Triggered:Connect(function()
                        game.Players.LocalPlayer.Character.Humanoid.Health = game.Players.LocalPlayer.Character.Humanoid.Health + 5

                        local u91 = _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainBandage_Modelrbxmrawtrue.Main.PlaySound:Clone()

                        u91.Parent = game.Players.LocalPlayer

                        _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainBandage_Modelrbxmrawtrue:Destroy()

                        local v92 = u91

                        u91.Play(v92)

                        u91.Name = 'PickedBandage'

                        u91.Ended:Connect(function()
                            u91:Destroy()
                        end)
                    end)
                end
            end

            local v94 = math.random(1, 100)

            if 1 <= v94 and v94 <= 10 then
                v93(game.ReplicatedStorage.GameData.LatestRoom.Value)
            end
        end)
    end
end)()
coroutine.wrap(function()
    game.ReplicatedStorage.GameData.LatestRoom.Changed:Connect(function()
        wait(1)

        game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_Rush.ImageLabel.ImageColor3 = Color3.fromRGB(255, 0, 0)
        game.Players.LocalPlayer.PlayerGui.MainUI.Jumpscare.Jumpscare_Rush.ImageLabelBig.ImageColor3 = Color3.fromRGB(255, 0, 0)

        if game.Workspace:FindFirstChild('AmbushMoving') then
            game.Workspace.AmbushMoving.RushNew.Attachment.ParticleEmitter.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(1, 0.305882, 0.305882)),
                ColorSequenceKeypoint.new(0.305882, Color3.new(1, 0.305882, 0.305882)),
                ColorSequenceKeypoint.new(0.305882, Color3.new(1, 0.305882, 0.305882)),
                ColorSequenceKeypoint.new(1, Color3.new(1, 0.305882, 0.305882)),
            })
        end
        if game.Workspace:FindFirstChild('RushMoving') then
            game.Workspace.RushMoving.RushNew.Attachment.BlackTrail.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(0.407843, 0, 0)),
                ColorSequenceKeypoint.new(0, Color3.new(0.407843, 0, 0)),
                ColorSequenceKeypoint.new(0.407843, Color3.new(0.407843, 0, 0)),
                ColorSequenceKeypoint.new(0.407843, Color3.new(0.407843, 0, 0)),
                ColorSequenceKeypoint.new(1, Color3.new(0.407843, 0, 0)),
            })
            game.Workspace.RushMoving.RushNew.Attachment.ParticleEmitter.Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0)),
                ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0)),
                ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0)),
            })
            game.Workspace.RushMoving.RushNew.PlaySound.PlaybackSpeed = 0.05
            game.Workspace.RushMoving.RushNew.PlaySound.Footsteps = 0.05
        end
    end)
end)()
