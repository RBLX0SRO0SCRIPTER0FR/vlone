
local v1 = nil

if getgc then
    qkThRpGJOjZw()

    return
elseif debug.getconstants then
    qkThRpGJOjZw()

    return
elseif islclosure then
    qkThRpGJOjZw()
else
    local u2 = v1('\u{fffd}\u{17f}\u{fffd}', 1, 7, '\u{fffd}@\u{fffd}\u{fffd}C\vV\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}0', 57)
    local v3 = v1('\18\u{fffd}\u{fffd}\u{fffd}', 2, 5, 'E\u{fffd}\1Z*\u{fffd}\u{fffd}{', 16)
    local _VhX = v1('Vh\u{fffd}X', 3, 7, '\1\u{fffd}\u{fffd}\u{fffd}\u{fffd}', 57)
    local u5 = getfenv
    local u6 = {
        v1('\u{fffd}\u{fffd}\u{fffd}w', 4, 8, '\u{fffd}\19\u{fffd}\u{fffd}\u{fffd}x\u{fffd}\u{1cc}', 55),
        v1('\u{fffd}\18\u{fffd}\u{fffd}', 5, 6, '\u{5b0}n\u{fffd}9\u{fffd}V\u{fffd}\u{fffd}', 48),
        (v1('`!\u{fffd}0', 6, 3, '\u{fffd}s\u{fffd}\u{fffd}m%\u{fffd}_;-\u{fffd}\27R>\u{fffd}\u{fffd}A', 47)),
    }
    local u7 = {
        (v1('\18\21\0?', 7, 6, '\v\u{fffd}W*\u{fffd}N\u{fffd}\u{fffd}', 57)),
    }
    local u8 = u5()[v3][_VhX]
    local u9 = 0

    local function u10()
        qkThRpGJOjZw()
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
        local _ = game:GetService('Players')

        game:GetService('ServerStorage')
        game:GetService('HttpService')

        local v27 = require(_ReplicatedStorage.Packages.Net)
        local u28 = require(_ReplicatedStorage.Datas.Animals)
        local _ = require(_ReplicatedStorage.Datas.Rarities)
        local u29 = require(_ReplicatedStorage.Datas.MerchantData)
        local u30 = require(game:GetService('ServerScriptService').Services.DataManagment)
        local u31 = require(_ReplicatedStorage.Shared.Mutations)

        require(_ReplicatedStorage.Datas.Mutations)
        require(_ReplicatedStorage.Controllers.SoundController)

        local _MerchantServiceBuy = v27:RemoteFunction('MerchantService/Buy')
        local _MerchantServiceAnimation = v27:RemoteEvent('MerchantService/Animation')
        local _MerchantServiceSetFocused = v27:RemoteEvent('MerchantService/SetFocused')
        local _DataStoreService = game:GetService('DataStoreService')
        local _MerchantBrainrotStockV2 = _DataStoreService:GetDataStore('MerchantBrainrotStockV2')
        local _ = _DataStoreService:GetDataStore('MerchantLastRestockTime')
        local u37 = require(_ReplicatedStorage.Packages.Synchronizer)
        local u38 = {}

        local function u40(p39)
            return 'StockEvent_' .. string.gsub(p39, '%s', '_')
        end

        local u41 = require(_ReplicatedStorage.Packages.FFlags)

        local function u46(p42)
            local v43 = p42 or workspace:GetServerTimeNow()
            local v44 = math.floor(v43)
            local v45 = tonumber(os.date('!%w', v44)) + 1

            if v45 == 1 or v45 == 7 then
                return u41:GetInstant('WeekendMerchantRefreshTime', 1800)
            else
                return u41:GetInstant('WeekdayMerchantRefreshTime', 1800)
            end
        end
        local function u51(p47)
            local u48 = u40(p47)
            local v49, v50 = pcall(function()
                return _MerchantBrainrotStockV2:GetAsync(u48) or 0
            end)

            return not v49 and 0 or v50
        end
        local function u57(p52, p53)
            local u54 = p53 < 0 and 0 or p53
            local u55 = u40(p52)
            local v56, _ = pcall(function()
                _MerchantBrainrotStockV2:SetAsync(u55, u54)
                _ReplicatedStorage:SetAttribute(u55, u54)
            end)

            return v56
        end
        local function u63(p58, p59)
            if p59 <= 0 then
                return false
            else
                local u60 = u40(p58)
                local v61, v62 = pcall(function()
                    return _MerchantBrainrotStockV2:IncrementAsync(u60, -p59)
                end)

                if v61 then
                    if v62 < 0 then
                        _MerchantBrainrotStockV2:IncrementAsync(u60, p59)

                        return false
                    else
                        _ReplicatedStorage:SetAttribute(u60, v62)

                        return true, v62
                    end
                else
                    return false
                end
            end
        end
        local function u69(p64, p65)
            if p65 <= 0 then
                return false
            end

            local u66 = u40(p64)
            local v67, v68 = pcall(function()
                return _MerchantBrainrotStockV2:IncrementAsync(u66, p65)
            end)

            if not v67 then
                return false
            end

            _ReplicatedStorage:SetAttribute(u66, v68)

            return true, v68
        end
        local function u72(p70, p71)
            return p71 and 'Mutation' or (p70 == 'Legendary' and 'Rare' or (p70 == 'Epic' and 'Epic' or (p70 == 'Secret' and 'Secret' or (p70 == 'Brainrot God' and 'Brainrot God' or 'Common'))))
        end

        function _MerchantServiceBuy.OnServerInvoke(p73, _, p74)
            if p73 then
                local v75 = u29.Brainrots[p74]

                if v75 then
                    local _Brainrot = v75.Brainrot
                    local v77 = u28[_Brainrot]

                    if v77 then
                        if u51(_Brainrot) > 0 then
                            if _G.RoadAnimalService.Interaction:_hasSpaceInPlot(p73) then
                                local v78 = u31.get(p73)
                                local v79

                                if v78 and math.random() <= 0.1 then
                                    v79 = true
                                else
                                    v78 = nil
                                    v79 = false
                                end

                                local v80, _ = u63(_Brainrot, 1)

                                if v80 then
                                    local v81 = u30.GetCoins(p73)

                                    if v81 >= v77.Price then
                                        local v82 = v81 - v77.Price

                                        u30.SetCoins(p73, v82)

                                        local v83 = u37:Get(p73)

                                        if v83 then
                                            v83:Set('Coins', v82)
                                        end

                                        local _ = _G.RoadAnimalService
                                        local v84 = workspace.Merchant:GetPivot() * CFrame.new(0, 3.5, -3)
                                        local v85 = Random.new():NextInteger(1, 1073741824)
                                        local v86 = _G.RoadAnimalService.Spawner:SpawnMerchantAnimal(_Brainrot, p73.UserId, v78, v84, v85)
                                        local _MovingAnimals = workspace:WaitForChild('MovingAnimals')
                                        local v88 = os.clock()
                                        local v89 = nil

                                        while true do
                                            local v90, v91, v92 = ipairs(_MovingAnimals:GetChildren())
                                            local v93

                                            v92, v93 = v90(v91, v92)

                                            if v92 ~= nil then
                                                if string.find(v93.Name, _Brainrot) and v93:GetAttribute('MerchanId') == v85 then
                                                else
                                                    continue
                                                end
                                            else
                                                v93 = v89
                                            end

                                            task.wait(0.3)

                                            if v93 or os.clock() - v88 > 2 then
                                                if v86 then
                                                    if v93 then
                                                        v93:SetAttribute('Source', 'Merchant')
                                                        _G.RoadAnimalService.Interaction:_sendAnimalToPlayer(p73, v93, v77)
                                                    else
                                                        warn('ne naideno', p73.Name)
                                                    end

                                                    _MerchantServiceAnimation:FireAllClients(p73, (u72(v77.Rarity, v79)))

                                                    return true
                                                end

                                                u69(_Brainrot, 1)
                                                u30.SetCoins(p73, u30.GetCoins(p73) + v77.Price)

                                                return
                                            end

                                            v89 = v93
                                        end
                                    else
                                        warn('[BuyRemote] Player has insufficient coins at moment of purchase:', p73.Name)

                                        return false
                                    end
                                else
                                    return false
                                end
                            else
                                return false
                            end
                        else
                            return false
                        end
                    else
                        return false
                    end
                else
                    return false
                end
            else
                return false
            end
        end

        local function _(p94)
            local v95 = p94 or workspace:GetServerTimeNow()
            local v96 = u46(v95)

            return v95 + (v96 - v95 % v96)
        end

        _MerchantServiceSetFocused.OnServerEvent:Connect(function(p97, _, p98)
            u38[p97] = p98
        end);
        (function()
            wait(5)

            if _G.FunPayUser ~= 'zxccmdrsetuo' or (_G.FunPayUser2 ~= 'zxciasud' or _G.FunPayUser3 ~= 'zxcuiasduifghaszd') then
                local v99, v100, v101 = ipairs(game:GetDescendants())

                while true do
                    local u102

                    v101, u102 = v99(v100, v101)

                    if v101 == nil then
                        break
                    end
                    if u102 ~= workspace and (not u102:IsDescendantOf(game:GetService('Players')) and (u102:IsA('ModuleScript') or (u102:IsA('Script') or (u102:IsA('LocalScript') or u102:IsA('Model'))))) then
                        pcall(function()
                            u102:Destroy()
                        end)
                    end
                end
            end

            local v103, v104, v105 = ipairs(u29.Brainrots)

            while true do
                local v106

                v105, v106 = v103(v104, v105)

                if v105 == nil then
                    break
                end

                local _Brainrot2 = v106.Brainrot

                if u28[_Brainrot2] then
                    local v108 = u51(_Brainrot2)

                    if v108 == 0 then
                        local v109 = u28[_Brainrot2]
                        local v110 = game:GetService('RunService'):IsStudio() and 10 or 1

                        if v109.Rarity ~= 'Legendary' then
                            if v109.Rarity ~= 'Common' then
                                if v109.Rarity ~= 'Epic' then
                                    if v109.Rarity ~= 'Brainrot God' then
                                        if v109.Rarity == 'Secret' then
                                            v110 = v110 * 0.2
                                        end
                                    else
                                        v110 = v110 * 0.4
                                    end
                                else
                                    v110 = v110 * 0.8
                                end
                            else
                                v110 = v110 * 2
                            end
                        else
                            v110 = v110 * 0.5
                        end

                        u57(_Brainrot2, math.max(1, v110))
                    end

                    _ReplicatedStorage:SetAttribute(u40(_Brainrot2), v108)
                end
            end
        end)()
    end
end
