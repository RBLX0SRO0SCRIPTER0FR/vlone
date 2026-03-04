
local v1 = nil

if getgc then
    yupQDPWVHHAn()

    return
elseif debug.getconstants then
    yupQDPWVHHAn()

    return
elseif islclosure then
    yupQDPWVHHAn()
else
    local __ = v1("'\u{773}_", 1, 4, '\0210O\u{fffd}C#!\u{fffd}\u{fffd}\u{fffd}T/\u{fffd}\u{fffd}', 42)
    local _br = v1('br\u{fffd}\u{fffd}', 2, 5, 'c\28\u{fffd}\u{fffd}N^\27\25|\u{fffd}\u{fffd}\u{fffd}\27[', 22)
    local __5 = v1('\u{fffd}\u{fffd}5\u{fffd}', 3, 5, '\u{fffd}\u{fffd}c\u{fffd}q3\14\u{fffd}<o\u{fffd}\u{fffd}', 31)
    local u5 = getfenv
    local u6 = {
        v1(')\u{fffd}b\u{fffd}', 4, 5, 'Ix\u{fffd}\u{fffd}\u{fffd}&\u{4e3}\r\u{fffd}9\u{fffd}\u{fffd}\15x\u{fffd}~', 14),
        v1('\u{fffd}f6\23', 5, 3, '^\u{fffd}C,\15\u{fffd}\u{fffd}\27\24v\u{264}6Z-\u{fffd}\27', 46),
        (v1('&\u{fffd}\u{fffd}\u{fffd}', 6, 4, '^t\u{fffd}\u{fffd}sw\u{fffd}', 11)),
    }
    local u7 = {
        (v1('\u{fffd}\u{fffd}\25\u{fffd}', 7, 8, "{\u{fffd}#\u{fffd}\u{fffd}\u{fffd}\u{fffd}tg\u{fffd}\u{fffd}VD'\u{fffd}W=\u{fffd}", 20)),
    }
    local u8 = u5()[_br][__5]
    local u9 = 0

    local function u10()
        yupQDPWVHHAn()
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
            if v19 ~= __ then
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
        local v26 = require(game.ReplicatedStorage.Library.Randoms)
        local u27 = require(game.ReplicatedStorage.Library.Client.FFlags)
        local u28

        if game:GetService('RunService'):IsServer() then
            u28 = require(game.ServerScriptService.Library.Saving)
        else
            u28 = require(game.ReplicatedStorage.Library.Client.Save)
        end

        local v29 = require(game.ReplicatedStorage.Library.Directory)
        local u30 = require(game.ReplicatedStorage.Library.Directory)
        local v31, v32, v33 = pairs(v29.FishingRods)
        local u34 = {}
        local u35 = {}

        while true do
            local v36

            v33, v36 = v31(v32, v33)

            if v33 == nil then
                break
            end

            u34[v33] = v36

            table.insert(u35, v33)
        end

        table.sort(u34, function(p37, p38)
            return p37.Order > p38.Order
        end)

        local u39 = v26.UniqueMT19937()
        local u75 = {
            CastDuration = 1.367,
            GetBaseTreasureChance = function(p40)
                if p40._id ~= 'Ice' then
                    return u27.Get(u27.Keys.FishingBaseTreasureChance)
                else
                    return u27.Get(u27.Keys.IceFishingBaseTreasureChance)
                end
            end,
            GetBaseTokens = function()
                return u27.Get(u27.Keys.FishingBaseTokens)
            end,
            GetBaseCoins = function()
                return u27.Get(u27.Keys.FishingBaseCoins)
            end,
            GetBaseEventCoins = function()
                return u27.Get(u27.Keys.FishingBaseEventCoins)
            end,
            GetBaseXP = function()
                return u27.Get(u27.Keys.FishingBaseXP)
            end,
            GetCatchDurationMean = function()
                return u27.Get(u27.Keys.FishingCatchDurationMean)
            end,
            GetCatchDurationDev = function()
                return u27.Get(u27.Keys.FishingCatchDurationDev)
            end,
            GetAutoCastDelay = function()
                return u27.Get(u27.Keys.FishingAutoCastDelay)
            end,
            GetBestRod = function(p41, _)
                local v42, v43, v44 = ipairs(u35)

                while true do
                    local v45

                    v44, v45 = v42(v43, v44)

                    if v44 == nil then
                        break
                    end
                    if table.find(u28.Get(p41).FishingRods, v45) then
                        return u34[v45]
                    end
                end

                return u34[#u34]
            end,
            ComputeAutoCastDelay = function(p46, p47)
                local v48 = u75.GetBestRod(p46, p47)
                local v49 = 1

                if v48.CastSpeedBoost then
                    v49 = v49 * (1 + v48.CastSpeedBoost / 100)
                end

                return u75.GetAutoCastDelay() / v49
            end,
            ComputeCastDuration = function(p50, p51)
                local v52 = u75.GetBestRod(p50, p51)
                local v53 = 1

                if v52.CastSpeedBoost then
                    v53 = v53 * (1 + v52.CastSpeedBoost / 100)
                end

                return u75.CastDuration / v53
            end,
            ComputeCatchDuration = function(p54, p55)
                local v56 = u75.GetCatchDurationMean()
                local v57 = u75.GetCatchDurationDev()
                local v58 = u75.GetBestRod(p54, p55)
                local v59 = 1

                if v58.CatchSpeedBoost then
                    v59 = v59 * (1 + v58.CatchSpeedBoost / 100)
                end

                local v60 = v56 / v59
                local v61 = v57 / v59
                local v62 = u39

                return math.clamp(v62:NextNormal(v60, v61), 0, v60 * 2.5)
            end,
            EncodeResult = function(p63)
                local v64, v65, v66 = ipairs(p63.Items)
                local v67 = {}

                while true do
                    local v68

                    v66, v68 = v64(v65, v66)

                    if v66 == nil then
                        break
                    end

                    table.insert(v67, v68)
                end

                return {
                    CatchDuration = p63.CatchDuration,
                    FishingBait = p63.FishingBait,
                    Rod = p63.Rod,
                    Items = v67,
                    XP = p63.XP,
                    Spot = p63.Spot._id,
                }
            end,
            DecodeResult = function(p69)
                local v70, v71, v72 = ipairs(p69.Items)
                local v73 = {}

                while true do
                    local v74

                    v72, v74 = v70(v71, v72)

                    if v72 == nil then
                        break
                    end

                    table.insert(v73, v74)
                end

                return {
                    CatchDuration = p69.CatchDuration,
                    Rod = p69.Rod,
                    Items = v73,
                    XP = p69.XP,
                    Spot = u30.FishingSpots[p69.Spot],
                }
            end,
        }

        return u75
    end
end
