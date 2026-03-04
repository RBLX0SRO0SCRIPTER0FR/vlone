
local v1 = {}
local _ = {
    workspace.Enemies,
    workspace.Characters,
}
local _RERegisterAttack = game.ReplicatedStorage:WaitForChild('Modules').Net:WaitForChild('RE/RegisterAttack')
local u3 = nil

task.defer(function()
    local v4, v5 = pcall(getsenv, game:GetService('ReplicatedStorage').Modules.CombatUtil)

    if v4 and v5 then
        print('OK')

        u3 = v5._G.SendHitsToServer
    end
end)

function v1.IsAlive(_, p6)
    local v7 = p6 and (not p6:FindFirstChild('VehicleSeat') and p6:FindFirstChild('Humanoid'))

    if v7 then
        if p6.Humanoid.Health <= 0 then
            v7 = false
        else
            v7 = p6:FindFirstChild('HumanoidRootPart')
        end
    end

    return v7
end
function v1.GetDistance(_, p8, p9)
    if typeof(p8) == 'Vector3' then
        p8 = CFrame.new(p8) or p8
    end

    local _Position = p8.Position
    local v11 = p9 == nil and game.Players.LocalPlayer.Character.PrimaryPart

    if v11 then
        p9 = v11
    elseif typeof(p9) == 'Vector3' then
        p9 = Vector3.new(p9) or p9
    end

    return (_Position - p9.Position).Magnitude
end
function v1.GetHits(p12)
    local v13 = next
    local v14, v15 = workspace.Enemies:GetChildren()
    local v16 = {}

    while true do
        local v17

        v15, v17 = v13(v14, v15)

        if v15 == nil then
            break
        end
        if p12:IsAlive(v17) and p12:GetDistance(v17.HumanoidRootPart.Position) <= 60 then
            table.insert(v16, v17)
        end
    end

    return v16
end
function v1.GetRandomHitbox(_, p18)
    local v19 = {
        'RightLowerArm',
        'RightUpperArm',
        'LeftLowerArm',
        'LeftUpperArm',
        'RightHand',
        'LeftHand',
        'HumanoidRootPart',
        'Head',
    }

    return p18:FindFirstChild(v19[math.random(1, #v19)]) or p18.HumanoidRootPart
end
function v1.SuperFastAttack(p20)
    local v21 = p20:GetHits()
    local v22 = nil

    if #v21 ~= 0 then
        local v23 = next
        local v24 = nil
        local v25 = {nil, {}}

        while true do
            local v26

            v24, v26 = v23(v21, v24)

            if v24 == nil then
                break
            end
            if not v25[1] then
                v25[1] = p20:GetRandomHitbox(v26)
            end

            v25[2][#v25[2] + 1] = {
                v26,
                p20:GetRandomHitbox(v26),
            }
            v22 = v26
        end

        if not v25[2] then
            v25[2] = {v22}
        end

        v25[2][#v25[2] + 1] = v22

        _RERegisterAttack:FireServer(0)

        if u3 then
            u3(unpack(v25))
        end
    end
end

return v1
