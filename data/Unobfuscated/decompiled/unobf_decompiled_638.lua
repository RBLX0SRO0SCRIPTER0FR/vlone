
local v1 = getrawmetatable(game)

setreadonly(v1, false)

local ___namecall = v1.__namecall

v1.__namecall = newcclosure(function(p3, ...)
    local v4 = getnamecallmethod()
    local v5 = {...}

    if (v4 ~= 'FireServer' or (not string.find(p3.Name, 'xploit') or v5[1] == 'Heartbeat')) and ((v4 ~= 'FireServer' or not string.find(p3.Name, 'Ban')) and (not getfenv().remoteSpotted or (p3 ~= getfenv().remoteSpotted or v5[1] == 'Heartbeat'))) then
        if v4 == 'FireServer' and v5[1] == 'Heartbeat' then
            getfenv().remoteSpotted = p3

            print(p3)
        end

        return ___namecall(p3, ...)
    end

    print('remote ran', p3.Name, ...)
end)

local v6, v7, v8 = pairs(getconnections(game:GetService('LogService').MessageOut))

while true do
    local v9

    v8, v9 = v6(v7, v8)

    if v8 == nil then
        break
    end
    if v9.Function and not string.find(tostring(getupvalues(v9.Function)[1]), 'Console') then
        v9:Disable()
    end
end

local v10, v11, v12 = pairs(getconnections(game.ChildAdded))

while true do
    local v13

    v12, v13 = v10(v11, v12)

    if v12 == nil then
        break
    end
    if v13.Function and not string.find(tostring(getupvalues(v13.Function)[1]), 'Console') then
        v13:Disable()
    end
end

warn('Anti afk running')
game:GetService('Players').LocalPlayer.Idled:connect(function()
    warn('Anti afk ran')
    game:GetService('VirtualUser'):CaptureController()
    game:GetService('VirtualUser'):ClickButton2(Vector2.new())
end)

local v14 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Marco8642/science/main/ui%20libs2'))():CreateWindow({
    text = 'Drift 36',
})

v14:AddBox('Vehicle Velocity Speed', function(p15, p16)
    if p16 then
        getfenv().speed = tonumber(p15.Text)

        if getfenv().speed <= 650 then
            if getfenv().speed < 0 then
                getfenv().speed = 0
                p15.Text = 0
            end
        else
            getfenv().speed = 650
            p15.Text = 650
        end
    end
end)
v14:AddToggle('Auto farm', function(p17)
    getfenv().test = p17 and true or false

    local _Parent = game.Players.LocalPlayer.Character.Humanoid.SeatPart.Parent

    _Parent.PrimaryPart = _Parent.Body['#Weight']

    local _ = _Parent.PrimaryPart.CFrame

    while getfenv().test do
        task.wait()

        local _Character = game.Players.LocalPlayer.Character
        local _Parent2 = _Character.Humanoid.SeatPart.Parent

        if not getfenv().part then
            local _Part = Instance.new('Part', workspace)

            _Part.Anchored = true
            _Part.Size = Vector3.new(10000, 10, 10000)

            local _Position = _Character.HumanoidRootPart.Position

            _Part.Position = Vector3.new(_Position.X + 20000, _Position.Y, _Position.Z)
            getfenv().part = _Part
        end

        _Parent2:PivotTo(getfenv().part.CFrame * CFrame.new(0, 7, 1000))

        local v23 = getfenv().part.CFrame * CFrame.new(0, 7, -1000)

        repeat
            task.wait()

            local v24 = getfenv().speed or 300

            _Parent2:PivotTo(CFrame.new(_Parent2.PrimaryPart.Position, Vector3.new(v23.X, _Parent2.PrimaryPart.Position.Y, v23.Z)))

            _Parent2.PrimaryPart.AssemblyLinearVelocity = _Parent2.PrimaryPart.CFrame.LookVector * v24
        until game.Players.LocalPlayer:DistanceFromCharacter(Vector3.new(v23.X, v23.Y, v23.Z)) < 200 or getfenv().test == false

        local v25 = getfenv().part.CFrame * CFrame.new(0, 7, 1000)

        repeat
            task.wait()

            local v26 = getfenv().speed or 300

            _Parent2:PivotTo(CFrame.new(_Parent2.PrimaryPart.Position, Vector3.new(v25.X, _Parent2.PrimaryPart.Position.Y, v25.Z)))

            _Parent2.PrimaryPart.AssemblyLinearVelocity = _Parent2.PrimaryPart.CFrame.LookVector * v26
        until game.Players.LocalPlayer:DistanceFromCharacter(Vector3.new(v25.X, v25.Y, v25.Z)) < 200 or getfenv().test == false

        if not getfenv().test then
            local v27 = tick()

            repeat
                task.wait(0)

                _Parent2.PrimaryPart.AssemblyLinearVelocity = Vector3.zero
            until tick() - v27 > 2

            game.Players.LocalPlayer.Character:BreakJoints()
        end
    end
end)
