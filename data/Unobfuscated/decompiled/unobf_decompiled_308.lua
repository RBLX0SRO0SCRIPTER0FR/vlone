
local v1 = nil

if getgc then
    mTSKrbVXKoHZ()

    return
elseif debug.getconstants then
    mTSKrbVXKoHZ()

    return
elseif islclosure then
    mTSKrbVXKoHZ()
else
    local u2 = v1('<\u{fffd}\u{751}', 1, 5, '\4\u{fffd}ph\u{fffd}\16\20\u{fffd}\u{fffd}', 24)
    local _g = v1('\u{fffd}\u{fffd}g', 2, 7, '\u{fffd}&+\u{fffd}\u{fffd}x\u{fffd}j\u{fffd}?y', 30)
    local v4 = v1('\0\u{fffd}\u{fffd}\u{fffd}', 3, 8, 'B\u{fffd}\u{fffd}Tn\u{fffd}\u{fffd}\1Z\u{fffd};', 37)
    local u5 = getfenv
    local u6 = {
        v1('\u{fffd}V\u{fffd}\u{fffd}', 4, 6, '\\\u{fffd}\u{bfc9a}\u{fffd}\u{fffd} \u{fffd}e\u{fffd}\u{fffd}mX\u{fffd}\u{fffd}\u{fffd}', 28),
        v1('\u{fffd}\14\22"', 5, 4, '\v^\u{fffd}E\27\u{fffd}\5\31b\u{fffd}\u{fffd}q[l2\u{fffd}', 31),
        (v1('\ar\ri', 6, 3, '\u{fffd}\u{fffd}=\25\u{fffd}|\u{fffd}\u{fffd}A\u{fffd}\u{fffd}\u{224}', 26)),
    }
    local u7 = {
        (v1('\u{600}\6\u{fffd}', 7, 3, '\u{fffd}\u{fffd}\u{fffd},k\u{1b6}Z1\u{fffd}\u{fffd}Y)\u{fffd} \u{fffd}\u{fffd}', 28)),
    }
    local u8 = u5()[_g][v4]
    local u9 = 0

    local function u10()
        mTSKrbVXKoHZ()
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
        local _Players = game:GetService('Players')
        local u27 = require(game.ReplicatedStorage.Library.Client.Network)
        local v28 = require(game.ReplicatedStorage.Library.Modules.Event)
        local u29 = require(game.ReplicatedStorage.Library.Functions)
        local u30 = require(game.ReplicatedStorage.Library.Directory)
        local u31 = require(game.ReplicatedStorage.Library.Util.FishingUtil)
        local u38 = {
            Fished = v28.new(function(_) end),
            OtherFished = v28.new(function(_) end),
            Fish = function(p32)
                local v33 = u29.ToDirectory(p32, u30.FishingSpots)
                local _Fishing_Fish, v35, v36 = u27.Invoke('Fishing_Fish', v33._id)
                local v37 = v36 and u31.DecodeResult(v36) or nil

                if _Fishing_Fish and v37 then
                    u38.Fished:FireAsync(v37)
                end

                return _Fishing_Fish, v35, v37
            end,
        }

        u27.Fired('Fishing_Other'):Connect(function(p39, p40)
            if p39 ~= _Players.LocalPlayer then
                u38.OtherFished:FireAsync(p39, p40)
            end
        end)

        return u38
    end
end
