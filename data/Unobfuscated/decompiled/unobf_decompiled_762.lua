
getgenv().AutoKillGlobal = not getgenv().AutoKillGlobal

if getgenv().AutoKillGlobal then
    print('\u{2620}\u{fe0f} AutoKill Global ACTIVADO')

    local _Players = game:GetService('Players')
    local _LocalPlayer = _Players.LocalPlayer
    local v3, v4, v5 = pairs(_Players:GetPlayers())
    local u6 = {}

    while true do
        local v7

        v5, v7 = v3(v4, v5)

        if v5 == nil then
            break
        end
        if v7 ~= _LocalPlayer and v7:IsFriendsWith(_LocalPlayer.UserId) then
            u6[v7.Name] = true
        end
    end

    _Players.PlayerAdded:Connect(function(p8)
        if p8:IsFriendsWith(_LocalPlayer.UserId) then
            u6[p8.Name] = true

            print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Whitelisted friend:', p8.Name)
        end
    end)
    _Players.PlayerRemoving:Connect(function(p9)
        if u6[p9.Name] then
            u6[p9.Name] = nil

            print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Removed friend from whitelist:', p9.Name)
        end
    end)

    local function u11()
        local v10 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()

        return v10:FindFirstChild('RightHand') or v10:FindFirstChild('Right Arm')
    end

    local u12 = nil

    _LocalPlayer.CharacterAdded:Connect(function(_)
        task.wait(1)

        u12 = u11()
    end)

    u12 = u11()

    task.spawn(function()
        while getgenv().AutoKillGlobal do
            if not (u12 and u12:IsDescendantOf(workspace)) then
                u12 = u11()
            end
            if u12 and u12:IsDescendantOf(workspace) then
                local v13 = _Players
                local v14, v15, v16 = pairs(v13:GetPlayers())

                while true do
                    local v17

                    v16, v17 = v14(v15, v16)

                    if v16 == nil then
                        break
                    end
                    if v17 ~= _LocalPlayer and (v17.Character and not u6[v17.Name]) then
                        local _HumanoidRootPart = v17.Character:FindFirstChild('HumanoidRootPart')

                        if _HumanoidRootPart and _HumanoidRootPart:IsDescendantOf(workspace) then
                            pcall(function()
                                firetouchinterest(u12, _HumanoidRootPart, 0)
                                task.wait(0.05)
                                firetouchinterest(u12, _HumanoidRootPart, 1)
                            end)
                            task.wait(0.05)
                        end
                    end
                end
            else
                task.wait(0.5)
            end

            task.wait(0.1)
        end

        print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} AutoKill Global DESACTIVADO')
    end)
else
    print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} AutoKill Global DESACTIVADO')
end
