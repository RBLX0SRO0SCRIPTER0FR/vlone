
game.StarterGui:SetCore('SendNotification', {
    Title = 'Hallow Hub',
    Text = ' Join our Discord:\nhttps://discord.gg/AESCuek87s',
    Icon = '',
    Duration = math.huge,
})

local function u14()
    if not (syn and syn.request or http and http.request or (httprequest or fluxus and fluxus.request or request)) then
        warn('HTTP request method not available.')

        return
    end

    local u1 = 'https://games.roblox.com/v1/games/' .. game.PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'

    local function v6(p2)
        local v3 = u1 .. (p2 and '&cursor=' .. p2 or '')
        local v4, v5 = pcall(game.HttpGet, game, v3)

        if v4 then
            return game:GetService('HttpService'):JSONDecode(v5)
        end

        warn('Failed to fetch servers:', v5)

        return nil
    end

    local v7 = nil
    local v8 = nil

    while true do
        local v9 = v6(v7)
        local v10

        if not v9 or (not v9.data or #v9.data <= 0) then
            v10 = v8
        end

        local v11, v12, v13 = pairs(v9.data)

        while true do
            v13, v10 = v11(v12, v13)

            if v13 == nil then
                v10 = v8

                break
            end
            if v10.playing < v10.maxPlayers and v10.id ~= game.JobId then
                break
            end
        end

        v7 = v9.nextPageCursor

        if v10 then
            break
        end

        v8 = v10
    end

    if v10 then
        game:GetService('TeleportService'):TeleportToPlaceInstance(game.PlaceId, v10.id, game.Players.LocalPlayer)
    else
        warn('No suitable server found.')
    end
end
local function v21()
    while true do
        local u15 = 0

        pcall(function()
            local v16, v17, v18 = pairs(workspace.Chest:GetChildren())

            while true do
                local v19

                v18, v19 = v16(v17, v18)

                if v18 == nil then
                    break
                end
                if v19 and v19:FindFirstChild('ProximityPrompt') then
                    local _Position = v19.WorldPivot.Position

                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(_Position)

                    wait(0.3)
                    fireproximityprompt(v19.ProximityPrompt)

                    u15 = u15 + 1

                    wait(0.5)
                end
            end
        end)

        if u15 == 0 then
            break
        end

        wait(0.5)
    end

    warn('All chests collected. Hopping to another server...')

    while true do
        u14()
        wait(1)
    end
end

task.spawn(v21)

while true do
    pcall(function()
        game:GetService('Players').LocalPlayer.Character:WaitForChild('Humanoid').JumpPower = 1

        game:GetService('Players').LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
    end)
    wait(1)
end
