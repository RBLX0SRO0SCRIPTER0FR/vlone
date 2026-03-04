
local v1 = game:GetService('MarketplaceService'):GetProductInfo(14911088043)

print(v1.Updated)

if tostring(v1.Updated):split('T')[1] ~= '2024-11-01' then
    local _StarterGui = game:GetService('StarterGui')

    _StarterGui:SetCore('SendNotification', {
        Title = 'Warning',
        Text = 'The ride seem to have updated test script on a alt first to check if the script is safe to use or  notify me on youtube note i am not responsible for any type of account bans',
        Duration = 20,
    })
    _StarterGui:SetCore('SendNotification', {
        Title = 'Warning',
        Text = 'for any type of account bans',
        Duration = 20,
    })
end

warn('Anti afk running')
game:GetService('Players').LocalPlayer.Idled:connect(function()
    warn('Anti afk ran')
    game:GetService('VirtualUser'):CaptureController()
    game:GetService('VirtualUser'):ClickButton2(Vector2.new())
end)

local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Marco8642/science/main/ui%20libs2'))()
local v4 = v3:CreateWindow({
    text = 'THE RIDE',
})

v4:AddBox('Enter Auto Farm Speed', function(p5, p6)
    if p6 then
        getfenv().speed = tonumber(p5.Text)
    end
end)
v4:AddToggle('Auto Farm', function(p7)
    getfenv().test = p7 and true or false

    spawn(function()
        while getfenv().test do
            pcall(function()
                local v8 = getfenv().speed or 400

                task.wait()

                if game.Players.LocalPlayer.Character.Humanoid.SeatPart ~= nil then
                    game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.PrimaryPart = game.Players.LocalPlayer.Character.Humanoid.SeatPart

                    local v9 = game.Players.LocalPlayer.Character.Head.CFrame.LookVector * v8

                    game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.PrimaryPart.Velocity = Vector3.new(v9.X, 0, v9.Z)
                end
            end)
        end
    end)

    while getfenv().test do
        task.wait()
        pcall(function()
            if game.Players.LocalPlayer.Character.Humanoid.Sit == true then
                local _Humanoid = game.Players.LocalPlayer.Character.Humanoid

                _Humanoid.SeatPart.Throttle = 1

                if getfenv().part == nil then
                    local _Part = Instance.new('Part', workspace)

                    _Part.Size = Vector3.new(10000, 10, 10000)
                    _Part.Anchored = true
                    _Part.Position = game.Players.LocalPlayer.Character.HumanoidRootPart.Position + Vector3.new(0, 10000000000, 0)
                    getfenv().part = _Part
                end

                _Humanoid.SeatPart.Parent:PivotTo(getfenv().part.CFrame + Vector3.new(0, 10, 0))
                task.wait(0.1)
                _Humanoid.SeatPart.Parent:PivotTo(getfenv().part.CFrame + Vector3.new(0, 10, 0))
            end
        end)
    end
end)
v4:AddButton('Skip Loading Screen', function(_)
    local _Camera = workspace.Camera

    _Camera.CameraSubject = game.Players.LocalPlayer.Character.Humanoid
    _Camera.CameraType = Enum.CameraType.Custom
    game.Players.LocalPlayer.CameraMaxZoomDistance = 128

    game:GetService('Players').LocalPlayer.PlayerGui.Loadingscreen:Destroy()
end)

local v13 = v3:CreateWindow({
    text = 'Race',
})

v13:AddLabel('                Race Selector', function() end)
v13:AddDropdown((function()
    local v14, v15, v16 = pairs(workspace:GetChildren())
    local v17 = {}

    while true do
        local v18

        v16, v18 = v14(v15, v16)

        if v16 == nil then
            break
        end
        if string.find(v18.Name, 'Race') and (v18.ClassName == 'Model' and v18:GetAttribute('numberOfLaps') ~= nil) then
            table.insert(v17, v18.Name)
        end
    end

    return v17
end)(), function(p19)
    print(p19)

    getfenv().race = p19
end)
v13:AddLabel('Race Time To Complete', function() end)
v13:AddBox('Enter Race Complete Time', function(p20, p21)
    if p21 then
        getfenv().racetime = tonumber(p20.Text)
    end
end)
v13:AddToggle('Auto Race', function(p22)
    getfenv().test9 = p22 and true or false

    while getfenv().test9 do
        wait()
        pcall(function()
            if game.Players.LocalPlayer:DistanceFromCharacter(workspace[getfenv().race].StartingArea.Position) <= 20 or game:GetService('Players').LocalPlayer.PlayerGui.RaceGui.RaceInfoFrame.Visible ~= false then
                if game:GetService('Players').LocalPlayer.PlayerGui.RaceGui.RaceInfoFrame.Visible == true then
                    local v23, v24, v25 = pairs(workspace[getfenv().race].Checkpoints:GetDescendants())
                    local v26 = 0

                    while true do
                        local v27

                        v25, v27 = v23(v24, v25)

                        if v25 == nil then
                            break
                        end
                        if v27.Name == 'TouchInterest' then
                            v26 = v26 + 1
                        end
                    end

                    for v28 = 1, v26 do
                        local _checkpoint = game.Players.LocalPlayer:GetAttribute('checkpoint')

                        print(game.Players.LocalPlayer.Character.HumanoidRootPart, workspace[getfenv().race].Checkpoints['Checkpoint' .. tostring(1)])
                        task.wait(getfenv().racetime / v26)

                        local _ = v28

                        repeat
                            task.wait()
                            firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, workspace[getfenv().race].Checkpoints['Checkpoint' .. tostring(v28)], 0)
                            firetouchinterest(game.Players.LocalPlayer.Character.HumanoidRootPart, workspace[getfenv().race].Checkpoints['Checkpoint' .. tostring(v28)], 1)
                        until tonumber(_checkpoint) ~= tonumber(game.Players.LocalPlayer:GetAttribute('checkpoint')) or getfenv().test9 == false or game:GetService('Players').LocalPlayer.PlayerGui.RaceGui.RaceInfoFrame.Visible == false

                        print(getfenv().racetime / v26)
                    end
                end
            else
                local _Parent = game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent

                print(_Parent)
                _Parent:PivotTo(workspace[getfenv().race].StartingArea.CFrame)
                wait(1)
            end
        end)
    end
end)
v13:AddToggle('Auto Farm[with auto race]', function(p31)
    getfenv().test10 = p31 and true or false

    spawn(function()
        while getfenv().test10 do
            pcall(function()
                task.wait()

                local v32 = getfenv().speed or 400

                if game.Players.LocalPlayer.Character.Humanoid.SeatPart == nil then
                    if game.Players.LocalPlayer.Character.Humanoid.SeatPart == nil then
                        game:GetService('ReplicatedStorage').GAMEMANAGER.Dealership.Vehicle:FireServer(getfenv().bike, 'Spawn')
                        wait(5)
                        workspace.Vehicles[game.Players.LocalPlayer.Name]:FindFirstChildOfClass('Model'):FindFirstChild('DriveSeat'):Sit(game.Players.LocalPlayer.Character.Humanoid)
                    end
                else
                    game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.PrimaryPart = game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.Body.Weight
                    game.Players.LocalPlayer.Character.Humanoid.SeatPart.Velocity = game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.PrimaryPart.CFrame.LookVector * v32
                end
            end)
        end
    end)

    local _Character = game.Players.LocalPlayer.Character
    local _ = _Character.Humanoid.SeatPart.Parent

    _Character.Humanoid.SeatPart.Anchored = false

    wait(0.5)

    local u34 = false

    while getfenv().test10 do
        task.wait()

        local _, _ = pcall(function()
            if game:GetService('Players').LocalPlayer.PlayerGui.RaceGui.RaceInfoFrame.Visible ~= false or tonumber(game:GetService('Players').LocalPlayer:GetAttribute('InRace')) == 1 then
                if game:GetService('Players').LocalPlayer.PlayerGui.RaceGui.RaceInfoFrame.Visible == true then
                    _Character.Humanoid.SeatPart.Anchored = false

                    if u34 == true then
                        wait(6)
                    end

                    repeat
                        task.wait()
                        pcall(function()
                            local _Character2 = game.Players.LocalPlayer.Character
                            local _ = _Character2.Humanoid.SeatPart.Parent

                            if game.Players.LocalPlayer.Character.Humanoid.SeatPart == nil then
                                local v36 = 0

                                repeat
                                    wait()

                                    v36 = v36 + 1

                                    game:GetService('ReplicatedStorage').GAMEMANAGER.Dealership.Vehicle:FireServer(getfenv().bike, 'Spawn')
                                    wait(5)
                                until workspace.Vehicles[game.Players.LocalPlayer.Name]:FindFirstChildOfClass('Model') or (getfenv().test10 == false or 10 < v36)
                                repeat
                                    wait(1)
                                    workspace.Vehicles[game.Players.LocalPlayer.Name]:FindFirstChildOfClass('Model'):FindFirstChild('DriveSeat'):Sit(game.Players.LocalPlayer.Character.Humanoid)
                                until game.Players.LocalPlayer.Character.Humanoid.SeatPart ~= nil or getfenv().test10 == false
                            end

                            _Character2.Humanoid.SeatPart.Anchored = false

                            local _Humanoid2 = game.Players.LocalPlayer.Character.Humanoid

                            _Humanoid2.SeatPart.Throttle = 1

                            _Humanoid2.SeatPart.Parent:PivotTo(workspace[getfenv().race].StartingArea.CFrame - Vector3.new(0, 8, 0))
                            task.wait()
                        end)
                    until game:GetService('Players').LocalPlayer.PlayerGui.RaceGui.RaceInfoFrame.Visible == false
                end
            else
                u34 = true

                if game.Players.LocalPlayer.Character.Humanoid.SeatPart ~= nil then
                    if getfenv().bike == nil then
                        getfenv().bike = workspace.Vehicles[game.Players.LocalPlayer.Name]:FindFirstChildOfClass('Model').Name
                    end

                    local _Parent2 = game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent

                    print(_Parent2)

                    while true do
                        wait()

                        local _Character3 = game.Players.LocalPlayer.Character
                        local _Parent3 = _Character3.Humanoid.SeatPart.Parent
                        local v41, v42, v43 = pairs(_Parent3:GetDescendants())

                        while true do
                            local v44

                            v43, v44 = v41(v42, v43)

                            if v43 == nil then
                                break
                            end
                            if v44.ClassName == 'Part' and v44.Anchored == true or v44.ClassName == 'MeshPart' and v44.Anchored == true then
                                v44.Anchored = false
                            end
                        end

                        _Character3.Humanoid.SeatPart.Anchored = false

                        _Parent3:PivotTo(workspace[getfenv().race].StartingArea.CFrame - Vector3.new(0, 8, 0))

                        if tonumber(game:GetService('Players').LocalPlayer:GetAttribute('InRace')) == 1 or getfenv().test10 == false then
                            repeat
                                task.wait()
                                _Parent2:PivotTo(workspace[getfenv().race].StartingArea.CFrame - Vector3.new(0, 8, 0))
                            until game:GetService('Players').LocalPlayer.PlayerGui.RaceGui.RaceInfoFrame.Visible == true or (tonumber(game:GetService('Players').LocalPlayer:GetAttribute('InRace')) ~= 1 or getfenv().test10 == false)
                        end
                    end
                end
                if game.Players.LocalPlayer.Character.Humanoid.SeatPart == nil and getfenv().bike ~= nil then
                    local v45 = 0

                    repeat
                        wait()

                        v45 = v45 + 1

                        game:GetService('ReplicatedStorage').GAMEMANAGER.Dealership.Vehicle:FireServer(getfenv().bike, 'Spawn')
                        wait(5)
                    until workspace.Vehicles[game.Players.LocalPlayer.Name]:FindFirstChildOfClass('Model') or (getfenv().test10 == false or 10 < v45)

                    local v46 = 0

                    repeat
                        wait(1)

                        v46 = v46 + 1

                        workspace.Vehicles[game.Players.LocalPlayer.Name]:FindFirstChildOfClass('Model'):FindFirstChild('DriveSeat'):Sit(game.Players.LocalPlayer.Character.Humanoid)
                    until game.Players.LocalPlayer.Character.Humanoid.SeatPart ~= nil or (getfenv().test10 == false or 10 < v46)
                end
            end
        end)
    end
end)

local v47 = v3:CreateWindow({
    text = 'Spectate',
})

v47:AddLabel('Players To Spectate', function() end)
v47:AddBox('Enter Player Name', function(p48, p49)
    if p49 then
        local v50, v51, v52 = pairs(game.Players:GetPlayers())

        while true do
            local v53

            v52, v53 = v50(v51, v52)

            if v52 == nil then
                break
            end
            if string.find(v53.Name, tostring(p48.Text)) then
                local _Camera2 = workspace.Camera

                _Camera2.CameraSubject = v53.Character.Humanoid
                _Camera2.CameraType = Enum.CameraType.Custom
                game.Players.LocalPlayer.CameraMaxZoomDistance = 20

                warn('----------------------------------Spectated Player----------------------------------')
                print('DisplayName: ' .. v53.DisplayName)
                print('UserName: ' .. v53.Name)

                game:GetService('Players').LocalPlayer.NameDisplayDistance = math.huge
                game:GetService('Players').LocalPlayer.HealthDisplayDistance = math.huge
            elseif string.find(v53.DisplayName, tostring(p48.Text)) then
                local _Camera3 = workspace.Camera

                _Camera3.CameraSubject = v53.Character.Humanoid
                _Camera3.CameraType = Enum.CameraType.Custom
                game.Players.LocalPlayer.CameraMaxZoomDistance = 20

                warn('----------------------------------Spectated Player----------------------------------')
                print('DisplayName: ' .. v53.DisplayName)
                print('UserName: ' .. v53.Name)

                game:GetService('Players').LocalPlayer.NameDisplayDistance = math.huge
                game:GetService('Players').LocalPlayer.HealthDisplayDistance = math.huge
            end
        end
    end
end)
v47:AddButton('Stop Spectating', function(_)
    local _Camera4 = workspace.Camera

    _Camera4.CameraSubject = game.Players.LocalPlayer.Character.Humanoid
    _Camera4.CameraType = Enum.CameraType.Custom
    game.Players.LocalPlayer.CameraMaxZoomDistance = 20
    game:GetService('Players').LocalPlayer.NameDisplayDistance = 100
    game:GetService('Players').LocalPlayer.HealthDisplayDistance = 100
end)
v3:CreateWindow({
    text = 'Protection',
}):AddToggle('Mod Protection', function(p57)
    getfenv().modpro = p57 and true or false

    if getfenv().firsttime ~= true then
        getfenv().firsttime = true

        local _StarterGui2 = game:GetService('StarterGui')

        _StarterGui2:SetCore('SendNotification', {
            Title = 'What is Mod Protection?',
            Text = 'Mod Protection will kick you from the game if game mods joins you to',
            Duration = 20,
        })
        _StarterGui2:SetCore('SendNotification', {
            Title = 'What is Mod Protection?',
            Text = 'prevent a possible ban from them since they can teleport towards you',
            Duration = 20,
        })
        _StarterGui2:SetCore('SendNotification', {
            Title = 'What is Mod Protection?',
            Text = 'and if they see you at a place you do not belong they ban',
            Duration = 20,
        })
    end
    if getfenv().modpro ~= true then
        if getfenv().modpro == false then
            getfenv().func:Disconnect()
            print(getfenv().func)
        end
    else
        local _Players = game:GetService('Players')

        getfenv().func = _Players.PlayerAdded:Connect(function(p60)
            if p60:GetRankInGroup(33138186) <= 249 then
                warn(p60.Name, 'just joined the game')
            else
                game.Players.LocalPlayer:Kick('Auto Kicked Due to Staff Member ' .. p60.Name .. ' joined your game')
            end
        end)
    end
end)

local v66, v67, v68 = pairs((function()
    local v61, v62, v63 = pairs(workspace:GetChildren())
    local v64 = {}

    while true do
        local v65

        v63, v65 = v61(v62, v63)

        if v63 == nil then
            break
        end
        if string.find(v65.Name, 'Race') and (v65.ClassName == 'Model' and v65:GetAttribute('numberOfLaps') ~= nil) then
            table.insert(v64, v65.Name)
        end
    end

    return v64
end)())

while true do
    local v69

    v68, v69 = v66(v67, v68)

    if v68 == nil then
        break
    end

    print(v68, v69)
end

v47:AddToggle('Auto Farm[with auto race]', function(p70)
    getfenv().test10 = p70 and true or false

    spawn(function()
        while getfenv().test10 do
            pcall(function()
                task.wait()

                if game.Players.LocalPlayer.Character.Humanoid.SeatPart == nil then
                    if game.Players.LocalPlayer.Character.Humanoid.SeatPart == nil then
                        game:GetService('ReplicatedStorage').GAMEMANAGER.Dealership.Vehicle:FireServer(getfenv().bike, 'Spawn')
                        wait(5)
                        workspace.Vehicles[game.Players.LocalPlayer.Name]:FindFirstChildOfClass('Model'):FindFirstChild('DriveSeat'):Sit(game.Players.LocalPlayer.Character.Humanoid)
                    end
                else
                    game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.PrimaryPart = game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.Body.Weight
                    game.Players.LocalPlayer.Character.Humanoid.SeatPart.Velocity = game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent.PrimaryPart.CFrame.LookVector * 400
                end
            end)
        end
    end)

    local _Character4 = game.Players.LocalPlayer.Character
    local _ = _Character4.Humanoid.SeatPart.Parent

    _Character4.Humanoid.SeatPart.Anchored = false

    wait(0.5)

    local u72 = false

    while getfenv().test10 do
        task.wait()

        local _, _ = pcall(function()
            if game:GetService('Players').LocalPlayer.PlayerGui.RaceGui.RaceInfoFrame.Visible ~= false or tonumber(game:GetService('Players').LocalPlayer:GetAttribute('InRace')) == 1 then
                if game:GetService('Players').LocalPlayer.PlayerGui.RaceGui.RaceInfoFrame.Visible == true then
                    _Character4.Humanoid.SeatPart.Anchored = false

                    if u72 == true then
                        wait(6)
                    end

                    repeat
                        task.wait()
                        pcall(function()
                            local _Character5 = game.Players.LocalPlayer.Character
                            local _ = _Character5.Humanoid.SeatPart.Parent

                            if game.Players.LocalPlayer.Character.Humanoid.SeatPart == nil then
                                local v74 = 0

                                repeat
                                    wait()

                                    v74 = v74 + 1

                                    game:GetService('ReplicatedStorage').GAMEMANAGER.Dealership.Vehicle:FireServer(getfenv().bike, 'Spawn')
                                    wait(5)
                                until workspace.Vehicles[game.Players.LocalPlayer.Name]:FindFirstChildOfClass('Model') or (getfenv().test10 == false or 10 < v74)
                                repeat
                                    wait(1)
                                    workspace.Vehicles[game.Players.LocalPlayer.Name]:FindFirstChildOfClass('Model'):FindFirstChild('DriveSeat'):Sit(game.Players.LocalPlayer.Character.Humanoid)
                                until game.Players.LocalPlayer.Character.Humanoid.SeatPart ~= nil or getfenv().test10 == false
                            end

                            _Character5.Humanoid.SeatPart.Anchored = false

                            local _Humanoid3 = game.Players.LocalPlayer.Character.Humanoid

                            _Humanoid3.SeatPart.Throttle = 1

                            _Humanoid3.SeatPart.Parent:PivotTo(workspace[getfenv().race].StartingArea.CFrame - Vector3.new(0, 8, 0))
                            task.wait()
                        end)
                    until game:GetService('Players').LocalPlayer.PlayerGui.RaceGui.RaceInfoFrame.Visible == false
                end
            else
                u72 = true

                if game.Players.LocalPlayer.Character.Humanoid.SeatPart ~= nil then
                    if getfenv().bike == nil then
                        getfenv().bike = workspace.Vehicles[game.Players.LocalPlayer.Name]:FindFirstChildOfClass('Model').Name
                    end

                    local _Parent4 = game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent

                    print(_Parent4)

                    while true do
                        wait()

                        local _Character6 = game.Players.LocalPlayer.Character
                        local _Parent5 = _Character6.Humanoid.SeatPart.Parent
                        local v79, v80, v81 = pairs(_Parent5:GetDescendants())

                        while true do
                            local v82

                            v81, v82 = v79(v80, v81)

                            if v81 == nil then
                                break
                            end
                            if v82.ClassName == 'Part' and v82.Anchored == true or v82.ClassName == 'MeshPart' and v82.Anchored == true then
                                v82.Anchored = false
                            end
                        end

                        _Character6.Humanoid.SeatPart.Anchored = false

                        _Parent5:PivotTo(workspace[getfenv().race].StartingArea.CFrame - Vector3.new(0, 8, 0))

                        if tonumber(game:GetService('Players').LocalPlayer:GetAttribute('InRace')) == 1 or getfenv().test10 == false then
                            task.wait()
                            _Parent4:PivotTo(workspace[getfenv().race].StartingArea.CFrame - Vector3.new(0, 8, 0))

                            if game:GetService('Players').LocalPlayer.PlayerGui.RaceGui.RaceInfoFrame.Visible == true or (tonumber(game:GetService('Players').LocalPlayer:GetAttribute('InRace')) ~= 1 or getfenv().test10 == false) then
                            end
                        end
                    end
                end
                if game.Players.LocalPlayer.Character.Humanoid.SeatPart ~= nil or getfenv().bike == nil then
                end

                local v83 = 0

                repeat
                    wait()

                    v83 = v83 + 1

                    game:GetService('ReplicatedStorage').GAMEMANAGER.Dealership.Vehicle:FireServer(getfenv().bike, 'Spawn')
                    wait(5)
                until workspace.Vehicles[game.Players.LocalPlayer.Name]:FindFirstChildOfClass('Model') or (getfenv().test10 == false or 10 < v83)

                wait(1)

                local v84 = 0 + 1

                workspace.Vehicles[game.Players.LocalPlayer.Name]:FindFirstChildOfClass('Model'):FindFirstChild('DriveSeat'):Sit(game.Players.LocalPlayer.Character.Humanoid)

                if game.Players.LocalPlayer.Character.Humanoid.SeatPart == nil and (getfenv().test10 ~= false and v84 <= 10) then
                end
            end
        end)
    end
end)
