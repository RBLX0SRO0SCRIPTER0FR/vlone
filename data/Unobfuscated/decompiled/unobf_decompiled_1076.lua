
if game.PlaceId == 16389395869 then
    local _adustytripNotinGame = loadstring(Game:HttpGet('https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/wizard'))():NewWindow('a dusty trip Not in Game')
    local _Troll = _adustytripNotinGame:NewSection('Troll')
    local _Credits = _adustytripNotinGame:NewSection('Credits')
    local u4 = {
        ['Make join game only one player'] = 1,
        ['Make Join game 10 player'] = 10,
    }

    _Troll:CreateDropdown('Set Troll', {
        'Make Join game 10 player',
        'Make join game only one player',
    }, 1, function(p5)
        _G.Troll1 = u4[p5]
    end)
    _Troll:CreateButton('Troll On', function()
        _G.autoTroll = true

        while _G.autoTroll == true do
            local v6 = {
                'teleporterData',
                1,
                _G.Troll1,
            }

            game:GetService('ReplicatedStorage').NetworkEvents.RemoteEvent:FireServer(unpack(v6))

            local v7 = {
                'teleporterData',
                2,
                _G.Troll1,
            }

            game:GetService('ReplicatedStorage').NetworkEvents.RemoteEvent:FireServer(unpack(v7))

            local v8 = {
                'teleporterData',
                3,
                _G.Troll1,
            }

            game:GetService('ReplicatedStorage').NetworkEvents.RemoteEvent:FireServer(unpack(v8))

            local v9 = {
                'teleporterData',
                4,
                _G.Troll1,
            }

            game:GetService('ReplicatedStorage').NetworkEvents.RemoteEvent:FireServer(unpack(v9))

            local v10 = {
                'teleporterData',
                5,
                _G.Troll1,
            }

            game:GetService('ReplicatedStorage').NetworkEvents.RemoteEvent:FireServer(unpack(v10))
            wait(0.1)
        end
    end)
    _Troll:CreateButton('off/false Troll', function()
        _G.autoTroll = false

        while _G.autoTroll == true do
            wait(0.1)
        end
    end)
    _Credits:CreateButton('Owner: Mrbaconbutimpoor', function() end)
end
if game.PlaceId == 16389398622 then
    local _adustytrip = loadstring(Game:HttpGet('https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/wizard'))():NewWindow('a dusty trip')
    local _Main = _adustytrip:NewSection('Main')
    local _playerbot = _adustytrip:NewSection('player/bot')
    local _Car = _adustytrip:NewSection('Car')
    local _Credits2 = _adustytrip:NewSection('Credits')

    _Main:CreateButton('Fullbright', function()
        game:GetService('RunService').Stepped:Connect(function()
            game:GetService('Lighting').Brightness = 2
            game:GetService('Lighting').ClockTime = 12
            game:GetService('Lighting').FogEnd = 99999
        end)
    end)
    _Main:CreateToggle('remove Part can hitcar', function(p16)
        Autoanti = p16

        while Autoanti do
            local v17, v18, v19 = ipairs(game:GetService('Workspace'):GetDescendants())

            while true do
                local v20

                v19, v20 = v17(v18, v19)

                if v19 == nil then
                    break
                end
                if v20.Name == 'pillar' then
                    v20:Destroy()
                end
            end

            local v21, v22, v23 = ipairs(game:GetService('Workspace'):GetDescendants())

            while true do
                local v24

                v23, v24 = v21(v22, v23)

                if v23 == nil then
                    break
                end
                if v24.Name == 'Spawnrock' then
                    v24:Destroy()
                end
            end

            local v25, v26, v27 = ipairs(game:GetService('Workspace'):GetDescendants())

            while true do
                local v28

                v27, v28 = v25(v26, v27)

                if v27 == nil then
                    break
                end
                if v28.Name == 'Spawnrock2' then
                    v28:Destroy()
                end
            end

            local v29, v30, v31 = ipairs(game:GetService('Workspace'):GetDescendants())

            while true do
                local v32

                v31, v32 = v29(v30, v31)

                if v31 == nil then
                    break
                end
                if v32.Name == 'Spawnrock3' then
                    v32:Destroy()
                end
            end

            local v33, v34, v35 = ipairs(game:GetService('Workspace'):GetDescendants())

            while true do
                local v36

                v35, v36 = v33(v34, v35)

                if v35 == nil then
                    break
                end
                if v36.Name == 'Spawnrock4' then
                    v36:Destroy()
                end
            end

            local v37, v38, v39 = ipairs(game:GetService('Workspace'):GetDescendants())

            while true do
                local v40

                v39, v40 = v37(v38, v39)

                if v39 == nil then
                    break
                end
                if v40.Name == 'Cactus' then
                    v40:Destroy()
                end
            end

            local v41, v42, v43 = ipairs(game:GetService('Workspace'):GetDescendants())

            while true do
                local v44

                v43, v44 = v41(v42, v43)

                if v43 == nil then
                    break
                end
                if v44.Name == 'Cactus1' then
                    v44:Destroy()
                end
            end

            local v45, v46, v47 = ipairs(game:GetService('Workspace'):GetDescendants())

            while true do
                local v48

                v47, v48 = v45(v46, v47)

                if v47 == nil then
                    break
                end
                if v48.Name == 'Cactus2' then
                    v48:Destroy()
                end
            end

            local v49, v50, v51 = ipairs(game:GetService('Workspace'):GetDescendants())

            while true do
                local v52

                v51, v52 = v49(v50, v51)

                if v51 == nil then
                    break
                end
                if v52.Name == 'Cactus3' then
                    v52:Destroy()
                end
            end

            local v53, v54, v55 = ipairs(game:GetService('Workspace'):GetDescendants())

            while true do
                local v56

                v55, v56 = v53(v54, v55)

                if v55 == nil then
                    break
                end
                if v56.Name == 'Cactus4' then
                    v56:Destroy()
                end
            end

            local v57, v58, v59 = ipairs(game:GetService('Workspace'):GetDescendants())

            while true do
                local v60

                v59, v60 = v57(v58, v59)

                if v59 == nil then
                    break
                end
                if v60.Name == 'Cactus5' then
                    v60:Destroy()
                end
            end

            local v61, v62, v63 = ipairs(game:GetService('Workspace'):GetDescendants())

            while true do
                local v64

                v63, v64 = v61(v62, v63)

                if v63 == nil then
                    break
                end
                if v64.Name == 'Cactus6' then
                    v64:Destroy()
                end
            end

            local v65, v66, v67 = ipairs(game:GetService('Workspace'):GetDescendants())

            while true do
                local v68

                v67, v68 = v65(v66, v67)

                if v67 == nil then
                    break
                end
                if v68.Name == 'Cactus7' then
                    v68:Destroy()
                end
            end

            wait(2)
        end
    end)
    _Main:CreateButton('Car Fly Gui', function()
        loadstring(game:HttpGet('https://pastebin.com/raw/GRp9rP98'))()
    end)
    _Main:CreateToggle('Start Engine Car', function(p69)
        if p69 then
            game:GetService('Workspace').Van.values.ison.Value = true
            game:GetService('Workspace').Sedan.values.ison.Value = true
        else
            game:GetService('Workspace').Van.values.ison.Value = false
            game:GetService('Workspace').Sedan.values.ison.Value = false
        end
    end)
    _playerbot:CreateTextbox('Set Speed', function(p70)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p70
        Walkspeed = p70
    end)
    _playerbot:CreateToggle('keep Walk Speed', function(p71)
        KeepWalkspeed = p71

        while KeepWalkspeed do
            if game.Players.LocalPlayer.Character:FindFirstChild('Humanoid') ~= nil and game.Players.LocalPlayer.Character.Humanoid.WalkSpeed ~= Walkspeed then
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Walkspeed
            end

            task.wait()
        end
    end)
    _playerbot:CreateButton('Kill all Bot', function()
        for _ = 1, 69 do
            game.Workspace.mutant.Humanoid.Health = 0
            game.Workspace.mutant.Name = 'Bro'
            game.Workspace.Bro.Humanoid.Health = 0
        end
    end)

    local u72 = {
        Car = workspace.Sedan.DriveSeat,
        Van = workspace.Van.DriveSeat,
    }

    _Car:CreateDropdown('Set tp to ', {
        'Car',
        'Van',
    }, 1, function(p73)
        Settpcar = u72[p73]
    end)
    _Car:CreateButton('Sit on Car/tp to car', function()
        game.Workspace.Van.DriveSeat.CanTouch = true
        game.Workspace.Sedan.DriveSeat.CanTouch = true
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = Settpcar.CFrame

        wait(0.7)

        game.Workspace.Van.DriveSeat.CanTouch = false
        game.Workspace.Sedan.DriveSeat.CanTouch = false
    end)

    local u74 = {
        Car = game.Workspace.Sedan,
        Van = game.Workspace.Van,
    }

    _Car:CreateDropdown('Set Car To tp ', {
        'Car',
        'Van',
    }, 1, function(p75)
        _G.cartpto = u74[p75]
    end)
    _Car:CreateButton('Teleport Car', function()
        _G.cartpto:SetPrimaryPartCFrame(CFrame.new(-2209, -475, 7319))
    end)
    _Car:CreateDropdown('Set Car tp back', {
        'Car',
        'Van',
    }, 1, function(p76)
        if p76 == 'Car' then
            game.Workspace.Sedan:SetPrimaryPartCFrame(CFrame.new(141, 8, 7856))
        end
        if p76 == 'Van' then
            game.Workspace.Van:SetPrimaryPartCFrame(CFrame.new(226, 8, 7828))
        end
    end)
    _Car:CreateDropdown('Teleport Car to me/bring', {
        'Car',
        'Van',
    }, 1, function(p77)
        if p77 == 'Car' then
            local _CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame

            game.Workspace.Sedan.DriveSeat.CanTouch = true

            wait(0.4)

            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.Sedan.DriveSeat.CFrame

            wait(0.4)
            game.Workspace.Sedan:SetPrimaryPartCFrame(_CFrame)

            game.Workspace.Sedan.DriveSeat.CanTouch = false
        end
        if p77 == 'Van' then
            local _CFrame2 = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame

            game.Workspace.Van.DriveSeat.CanTouch = true

            wait(0.4)

            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.Van.DriveSeat.CFrame

            wait(0.4)
            game.Workspace.Van:SetPrimaryPartCFrame(_CFrame2)
            wait(0.5)

            game.Workspace.Van.DriveSeat.CanTouch = false
        end
    end)
    _Credits2:CreateButton('Owner: Mrbaconbutimpoor', function() end)

    _G.autogethost = true

    while _G.autogethost == true do
        game:GetService('ReplicatedStorage').host:FireServer()
        wait(0.5)
    end
end
