
local _CollectionService = game:GetService('CollectionService')
local _RESpearFishingMinigame = game:GetService('ReplicatedStorage').packages.Net['RE/SpearFishing/Minigame']

game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-2585, 144, -1942)

while task.wait() do
    local v3 = next
    local _SpearfishingZone, v5 = _CollectionService:GetTagged('SpearfishingZone')

    while true do
        local v6

        v5, v6 = v3(_SpearfishingZone, v5)

        if v5 == nil then
            break
        end

        local _ZoneFish = v6.ZoneFish
        local v8 = next
        local v9, v10 = _ZoneFish:GetChildren()

        while true do
            local u11

            v10, u11 = v8(v9, v10)

            if v10 == nil then
                break
            end

            task.spawn(function()
                _RESpearFishingMinigame:FireServer(u11:GetAttribute('UID'))
                task.wait()
                _RESpearFishingMinigame:FireServer(u11:GetAttribute('UID'), true)
            end)
            task.wait()
        end
    end
end
