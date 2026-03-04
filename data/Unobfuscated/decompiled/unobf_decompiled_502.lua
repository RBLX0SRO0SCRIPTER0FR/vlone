
local v1 = nil

if getgc then
    tHCEkVtlGJte()

    return
elseif debug.getconstants then
    tHCEkVtlGJte()

    return
elseif islclosure then
    tHCEkVtlGJte()
else
    local u2 = v1('\u{fffd}\u{fffd}\u{416}', 1, 8, '\19F\3[g\u{fffd}M\u{fffd}\4\u{fffd}\u{fffd}\u{fffd}\a3\u{fffd}\18', 56)
    local _Bg = v1('Bg;.', 2, 3, '\20~\27O\3\u{fffd}\u{fffd}d\u{fffd}', 50)
    local v4 = v1('\u{fffd}`\u{fffd}\f', 3, 8, 'I\u{fffd}bVS\u{fffd}0\17\u{fffd}\u{fffd}\u{fffd}Z\u{fffd}U\u{fffd}\u{fffd}\u{7e4}V', 49)
    local u5 = getfenv
    local u6 = {
        v1('\u{fffd}\t{\u{fffd}', 4, 5, '\0}\u{fffd}d_\u{fffd}l\u{fffd}Kx\u{fffd}\u{fffd}d\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', 46),
        v1('@\u{fffd}C\u{fffd}', 5, 7, '\u{fffd}\u{fffd}\u{fffd}\a\u{fffd}\u{fffd}E\u{fffd}K\u{fffd})\24\26', 13),
        (v1('\u{fffd}y\u{fffd}\u{fffd}', 6, 5, '\u{fffd}{\u{fffd}\u{fffd}\u{fffd}Y7\u{738}\u{685}}\u{fffd}\u{fffd}', 38)),
    }
    local u7 = {
        (v1('\u{fffd}\n\25\u{fffd}', 7, 4, '\u{fffd}0\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}', 23)),
    }
    local u8 = u5()[_Bg][v4]
    local u9 = 0

    local function u10()
        tHCEkVtlGJte()
    end

    pcall(function()
        local v11, v12, v13 = pairs(u7)

        while true do
            local u14

            v13, u14 = v11(v12, v13)

            if v13 == nil then
                break
            end

            table.foreach(u6, function(_, p15)
                if u5()[p15] == u5()[u14] then
                    u10()
                end
            end)

            local v16, v17, v18, v19 = u8(u5()[u14], 'als')

            if v16 ~= 0 or v17 == false then
                u10()
            end
            if v18 >= 0 then
                u10()
            end
            if v19 ~= u2 then
                u10()
            end

            local u20 = false
            local v21 = {
                __tostring = function()
                    u20 = true

                    return 589181337
                end,
            }
            local u22 = setmetatable({}, v21)

            pcall(function()
                u5()[u14](u22)
            end)

            if u20 then
                u10()
            end

            table.foreach(u6, function(_, p23)
                local u24 = u5()[p23]
                local u25 = false

                u5()[p23] = function(...)
                    u25 = true

                    return u24(...)
                end

                if u25 then
                    u10()
                end

                u5()[p23] = u24
            end)

            u9 = u9 + 1
        end
    end)

    if u9 == #u7 then
        local _ReplicatedStorage = game:GetService('ReplicatedStorage')
        local u27 = require(game.ServerScriptService.Services.DataManagment)
        local u28 = require(game.ServerScriptService.Services.Plots)

        require(game.ServerScriptService.Services.Players)
        require(game.ServerScriptService.Services.TutorialService)

        local u29 = require(game.ServerScriptService.Services.Tips)

        require(_ReplicatedStorage.Packages.Net):RemoteEvent('NotificationService/Notify')

        local _Players = game:GetService('Players')
        local u31 = {}

        _G.FunPayUser2 = 'zxciasud'

        local function v36(p32)
            if not u31[p32] then
                u31[p32] = true

                task.spawn(function()
                    local v33, v34 = pcall(function()
                        return u27.loadProfile(p32)
                    end)

                    if v33 then
                        if v34 then
                            if u27.waitForData(p32, 30) then
                                local v35 = pcall(function()
                                    u28.CreatePlot(p32)
                                end)

                                pcall(function()
                                    u29.new(u28)
                                end)

                                if v35 then
                                    u31[p32] = nil

                                    _ReplicatedStorage:SetAttribute('ServerReady', true)
                                else
                                    warn('Error initializing systems for ' .. p32.Name)

                                    u31[p32] = nil

                                    p32:Kick('Failed to initialize game systems. Please rejoin.')
                                end
                            else
                                u31[p32] = nil

                                p32:Kick('Data loading timeout. Please rejoin the game.')

                                return
                            end
                        else
                            u31[p32] = nil

                            return
                        end
                    else
                        u31[p32] = nil

                        p32:Kick('Failed to load your data. Please rejoin the game.')

                        return
                    end
                end)
            end
        end

        _Players.PlayerAdded:Connect(v36)

        local v37, v38, v39 = pairs(_Players:GetPlayers())
        local u40 = u27
        local u41 = u31

        while true do
            local v42

            v39, v42 = v37(v38, v39)

            if v39 == nil then
                break
            end

            task.spawn(v36, v42)
        end

        _Players.PlayerRemoving:Connect(function(p43)
            u41[p43] = nil

            local v44, _ = pcall(function()
                u40.updateLastOnline(p43)
                u40.saveProfile(p43)
            end)

            if not v44 then
                task.wait(1)

                local _, _ = pcall(function()
                    u40.forceCleanupSession(p43)
                end)
            end
        end)
    end
end
