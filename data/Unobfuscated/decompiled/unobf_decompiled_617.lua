
local _LocalPlayer = game.Players.LocalPlayer
local _ = _LocalPlayer.Character.HumanoidRootPart

Players = game.Players
recentlySpawn = 0

local _PlaceId = game.PlaceId

if _PlaceId == 2753915549 then
    FirstSea = true
elseif _PlaceId == 4442272183 then
    SecondSea = true
elseif _PlaceId == 7449423635 then
    ThirdSea = true
end

SeaIndex = ThirdSea and 3 or SecondSea and 2 or (FirstSea and 1 or _LocalPlayer:Kick("Didn't update this Sea"))
CanTeleport = {
    {
        Sky3 = Vector3.new(-7894, 5547, -380),
        Sky3Exit = Vector3.new(-4607, 874, -1667),
        UnderWater = Vector3.new(61163, 11, 1819),
        UnderwaterExit = Vector3.new(4050, -1, -1814),
    },
    {
        ['Swan Mansion'] = Vector3.new(-390, 332, 673),
        ['Swan Room'] = Vector3.new(2285, 15, 905),
        ['Cursed Ship'] = Vector3.new(923, 126, 32852),
    },
    {
        ['Floating Turtle'] = Vector3.new(-12462, 375, -7552),
        ['Hydra Island'] = Vector3.new(5745, 610, -267),
        Mansion = Vector3.new(-12462, 375, -7552),
        Castle = Vector3.new(-5036, 315, -3179),
    },
}

function dist(p3, p4, p5)
    local v6, v7 = pcall(function()
        if not p4 and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
            p4 = _LocalPlayer.Character.HumanoidRootPart.Position
        end
    end)

    if not v6 then
        warn(v7)
    end

    local _new = Vector3.new
    local _X = p3.X
    local v10

    if p5 then
        v10 = false
    else
        v10 = p3.Y
    end

    local v11 = _new(_X, v10, p3.Z)
    local _new2 = Vector3.new
    local _X2 = p4.X
    local v14

    if p5 then
        v14 = false
    else
        v14 = p4.Y
    end

    return (v11 - _new2(_X2, v14, p4.Z)).magnitude
end
function InArea(p15, p16)
    local v17 = nil
    local v18 = 0

    if p16 and dist(p15, p16.Position, true) <= p16.Mesh.Scale.X / 2 + 500 then
        return p16
    end

    local v19, v20, v21 = pairs(workspace._WorldOrigin.Locations:GetChildren())

    while true do
        local v22

        v21, v22 = v19(v20, v21)

        if v21 == nil then
            break
        end
        if dist(p15, v22.Position, true) <= v22.Mesh.Scale.X / 2 + 500 and v18 < v22.Mesh.Scale.X then
            v18 = v22.Mesh.Scale.X
            v17 = v22
        end
    end

    return v17
end

local u23 = loadstring(game:HttpGet('https://raw.githubusercontent.com/hajibeza/File/main/Network.lua'))()

CollectionService = game:GetService('CollectionService')

function Use_Remote(...)
    local _CommF_ = u23:Send('CommF_', ...)

    if ({...})[1] == 'requestEntrance' then
        CollectionService:AddTag(_LocalPlayer, 'Teleporting')
        task.delay(3, function()
            CollectionService:RemoveTag(_LocalPlayer, 'Teleporting')
        end)
        wait(0.25)
    end

    return _CommF_
end
function TP(p25)
    if _LocalPlayer.Character.HumanoidRootPart then
        if not tweenPause then
            local u26 = nil
            local _, _ = pcall(function()
                local v27 = dist(p25, nil, true)
                local v28 = 1 / 0
                local v29 = nil

                if _LocalPlayer.Character and (_LocalPlayer.Character.HumanoidRootPart and (3000 <= v27 and tick() - recentlySpawn > 5)) then
                    local v30, v31, v32 = pairs(CanTeleport[SeaIndex])

                    while true do
                        local v33

                        v32, v33 = v30(v31, v32)

                        if v32 == nil then
                            break
                        end

                        local v34 = dist(v33, p25, true)

                        if v34 < dist(p25, nil, true) then
                            if v34 < v28 then
                                v29 = v33
                                v28 = v34
                            end
                        end
                    end

                    if getgenv().Config['Instant TP'] and (v29 and InArea(_LocalPlayer.Character.HumanoidRootPart.Position) ~= InArea(v29)) then
                        Use_Remote('requestEntrance', v29)
                    end
                    if getgenv().Config['Skip Island'] and _LocalPlayer.Character.HumanoidRootPart then
                        InArea(p25.p)
                        InArea(_LocalPlayer.Character.HumanoidRootPart.Position)

                        local v35 = workspace._WorldOrigin.PlayerSpawns[_LocalPlayer.Team.Name]:GetChildren()
                        local v36, v37, v38 = pairs(v35)
                        local v39 = 2000
                        local v40 = nil
                        local v41 = nil

                        while true do
                            local v42

                            v38, v42 = v36(v37, v38)

                            if v38 == nil then
                                break
                            end

                            local _p = v42:GetPivot().p
                            local v44 = dist(p25.p, _p, true)

                            if v44 <= v39 then
                                v41 = dist(_p, nil, true)
                                v40 = v42
                                v39 = v44
                            end
                        end

                        if v40 and v41 <= 9800 then
                            if not _LocalPlayer.Character:FindFirstChild('Humanoid') then
                                return
                            end
                            if not _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                                return
                            end
                            if _LocalPlayer.Character.HumanoidRootPart:FindFirstChild('Died') then
                                _LocalPlayer.Character.HumanoidRootPart.Died:Destroy()
                            end

                            repeat
                                task.wait()
                                pcall(task.spawn, Use_Remote, 'SetLastSpawnPoint', v40.Name)
                            until _LocalPlayer.Data.LastSpawnPoint.Value == v40.Name

                            pcall(function()
                                _LocalPlayer.Character.Humanoid:ChangeState(15)
                            end)

                            repeat
                                task.wait()
                                pcall(task.spawn, Use_Remote, 'SetLastSpawnPoint', v40.Name)
                            until _LocalPlayer.Character.HumanoidRootPart.Parent
                        end
                    end
                end
                if not tweenActive or (not lastTweenTarget or dist(p25, lastTweenTarget) >= 10 and dist(lastTweenTarget) < 10) then
                    tweenid = (tweenid or 0) + 1
                    lastTweenTarget = p25
                    u26 = tweenid
                    Util = require(game:GetService('ReplicatedStorage').Util)

                    if Util.FPSTracker.FPS > 60 then
                        setfpscap(60)
                    end

                    task.spawn(pcall, function()
                        lastPos = {
                            tick(),
                            p25,
                        }

                        local u45 = dist(_LocalPlayer.Character.HumanoidRootPart.Position, p25, true)

                        _LocalPlayer.Character.Humanoid:SetStateEnabled(13, false)

                        local u46 = u45

                        while _LocalPlayer.Character.HumanoidRootPart and (75 < u45 and (u26 == tweenid and _LocalPlayer.Character.Humanoid.Health > 0)) do
                            local v47 = 58 / math.clamp(Util.FPSTracker.FPS, 0, 60)
                            local v48 = 6 * v47
                            local _Position = _LocalPlayer.Character.HumanoidRootPart.Position
                            local v50 = Vector3.new(p25.X, 0, p25.Z) - Vector3.new(_Position.X, 0, _Position.Z)
                            local v51 = (v50.X < 0 and -1 or 1) * v48
                            local v52 = (v50.Z < 0 and -1 or 1) * v48

                            if math.abs(v50.X) < v51 then
                                v51 = v50.X or v51
                            end
                            if math.abs(v50.Z) < v52 then
                                v52 = v50.Z or v52
                            end

                            task.spawn(function()
                                u45 = dist(_LocalPlayer.Character.HumanoidRootPart.Position, p25, true)

                                if u45 > u46 + 10 then
                                    tweenid = -1
                                    tweenPause = true
                                    _LocalPlayer.Character.HumanoidRootPart.Anchored = true

                                    wait(1)

                                    tweenPause = false
                                    _LocalPlayer.Character.HumanoidRootPart.Anchored = false
                                end

                                u46 = u45
                            end)

                            local _HumanoidRootPart = _LocalPlayer.Character.HumanoidRootPart
                            local _CFrame = _LocalPlayer.Character.HumanoidRootPart.CFrame
                            local _new3 = Vector3.new
                            local v56

                            if math.abs(v52) >= 5 * v47 or not v51 then
                                v56 = v51 / 1.5
                            else
                                v56 = v51
                            end

                            local v57 = 0

                            if math.abs(v51) >= 5 * v47 or not v52 then
                                v52 = v52 / 1.5
                            end

                            _HumanoidRootPart.CFrame = _CFrame + _new3(v56, v57, v52)
                            _LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(_LocalPlayer.Character.HumanoidRootPart.CFrame.X, p25.Y, _LocalPlayer.Character.HumanoidRootPart.CFrame.Z)
                            tweenActive = true

                            task.wait(0.001)
                        end

                        _LocalPlayer.Character.Humanoid:SetStateEnabled(13, true)

                        tweenActive = false

                        if u45 <= 200 and u26 == tweenid then
                            _LocalPlayer.Character.HumanoidRootPart.CFrame = p25
                        end
                    end)
                end
            end)

            return u26
        end
    end
end
