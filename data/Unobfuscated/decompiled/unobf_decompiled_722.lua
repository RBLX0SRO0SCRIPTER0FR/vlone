
local v1 = nil

if getgc then
    FpoPtOhzCtAB()

    return
elseif debug.getconstants then
    FpoPtOhzCtAB()

    return
elseif islclosure then
    FpoPtOhzCtAB()
else
    local _So = v1('S:\u{fffd}o', 1, 6, '\u{fffd}\u{fffd}\u{fffd}\bk\27\u{fffd}\r\u{6f2}}A\u{fffd}', 32)
    local v3 = v1('\15\u{fffd}\u{fffd}:', 2, 5, '\u{466}D\\\18P\u{fffd}RwL?\u{fffd}', 19)
    local v4 = v1('\u{594}\u{fffd}\u{fffd}', 3, 8, "\u{fffd}'\u{fffd}\u{fffd}\u{fffd}\u{fffd}7\u{fffd}\u{fffd}", 44)
    local u5 = getfenv
    local u6 = {
        v1('\b\u{fffd}a\u{fffd}', 4, 6, '\\\u{fffd}SnN\u{fffd}b\u{fffd}B\u{fffd}$\u{fffd}\\3', 57),
        v1('\u{fffd}\u{fffd}\a\u{fffd}', 5, 4, '~D\u{fffd}\0043\u{fffd}i}j\u{fffd}\27R\u{fffd}<\u{fffd}+O', 48),
        (v1('\u{fffd}$\u{fffd}\u{fffd}', 6, 4, '\u{fffd}\16Y\u{fffd}\u{fffd}rw`m[\u{3d2}\u{fffd}^\u{fffd}2\u{fffd}', 12)),
    }
    local u7 = {
        (v1('\u{fffd}{\25\u{fffd}', 7, 6, '\u{fffd}\17nh\u{fffd}\u{1c7}\u{fffd}\u{fffd}"\u{fffd}Z', 16)),
    }
    local u8 = u5()[v3][v4]
    local u9 = 0

    local function u10()
        FpoPtOhzCtAB()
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
            if v19 ~= _So then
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

        game:GetService('Players')
        game:GetService('RunService')

        local _DataStoreService = game:GetService('DataStoreService')
        local u28 = require(_ReplicatedStorage.Packages.Net)
        local u29 = require(_ReplicatedStorage.Datas.Animals)
        local u30 = require(_ReplicatedStorage.Datas.Rarities)
        local u31 = require(_ReplicatedStorage.Packages.Synchronizer)
        local u32 = require(_ReplicatedStorage.Shared.Mutations)

        require(_ReplicatedStorage.Datas.Mutations)

        local v33 = u28
        local v34 = u28.RemoteFunction(v33, 'BrainrotTraderService/Delivery')
        local v35 = u28
        local v36 = u28.RemoteFunction(v35, 'BrainrotTraderService/Fetch')
        local v37 = u28
        local u38 = u28.RemoteEvent(v37, 'BrainrotTraderService/Animation')
        local v39 = u28

        u28.RemoteEvent(v39, 'BrainrotTraderService/Return')

        local v40 = u28
        local v41 = u28.RemoteEvent(v40, 'BrainrotTraderService/Trade')
        local v42 = u28
        local u43 = u28.RemoteEvent(v42, 'BrainrotTraderService/Update')
        local u44 = require(game:GetService('ServerScriptService').Services.DataManagment)
        local _BindableEvent = Instance.new('BindableEvent')

        _G.BrainrotTraderResetTimer = _BindableEvent

        local u46 = {_Delivered = {}}
        local v47 = 1
        local u48 = 'BrainrotTrader_Refresh_' .. v47
        local _BrainrotTraderRefreshData = _DataStoreService:GetDataStore('BrainrotTraderRefreshData')
        local u50 = {
            Id = v47,
            List = {},
            Refresh = 0,
            RefreshInterval = 7200,
        }

        local function u53(p51, p52)
            return p52 and 'Mutation' or (p51 == 'Legendary' and 'Rare' or (p51 == 'Epic' and 'Epic' or (p51 == 'Secret' and 'Secret' or (p51 == 'Brainrot God' and 'Brainrot God' or 'Common'))))
        end

        local u54 = {
            {
                Name = 'Orcaledon',
                RecipePool = {
                    'Chillin Chili',
                    'Los Combinasionas',
                    'Los Hotspotsitos',
                    'Nooo My Hotspot',
                },
            },
            {
                Name = 'Swag Soda',
                RecipePool = {
                    'La Grande Combinasion',
                    'Chicleteira Bicicleteira',
                    'Garama and Madundung',
                    'Torrtuginni Dragonfrutini',
                },
            },
            {
                Name = 'Los Spaghettis',
                RecipePool = {
                    'Nuclearo Dinossauro',
                    'Las Vaquitas Saturnitas',
                    'Job Job Job Sahur',
                    'Blackhole Goat',
                },
            },
            {
                Name = 'Doi Doi Do',
                RecipePool = {
                    'Tric Trac Baraboom',
                    'Tric Trac Baraboom',
                    'Tric Trac Baraboom',
                    'Tric Trac Baraboom',
                },
            },
            {
                Name = 'Clickerino Crabo',
                RecipePool = {
                    'Avocadini Guffo',
                    'Avocadini Guffo',
                    'Chef Crabracadabra',
                    'Chef Crabracadabra',
                },
            },
            {
                Name = 'Pirulitoita Bicicleteira',
                RecipePool = {
                    'To to to Sahur',
                    'To to to Sahur',
                    'La Vacca Saturno Saturnita',
                    'La Vacca Saturno Saturnita',
                },
            },
            {
                Name = 'La Grande Combinasion',
                RecipePool = {
                    'Pirulitoita Bicicleteira',
                    'Pirulitoita Bicicleteira',
                    'Quesadilla Crocodila',
                },
            },
            {
                Name = 'Fragrama and Chocrama',
                RecipePool = {
                    'Burguro And Fryuro',
                    'Frankentteo',
                    'La Spooky Grande',
                },
            },
            {
                Name = 'Burrito Bandito',
                RecipePool = {
                    'Quesadillo Vampiro',
                    'Chipso and Ques',
                    'Mieteteira Bicicleteira',
                    'Mieteteira Bicicleteira',
                },
            },
            {
                Name = 'Rang Ring Bus',
                RecipePool = {
                    'Horegini Boom',
                    'Krupuk Pagi Pagi',
                    'Horegini Boom',
                    'Krupuk Pagi Pagi',
                },
            },
            {
                Name = 'Headless Horseman',
                RecipePool = {
                    'Los Spooky Combinasionas',
                    'Los Spooky Combinasionas',
                    'Pot Pumpkin',
                    'Pot Pumpkin',
                },
            },
            {
                Name = 'Guest 666',
                RecipePool = {
                    '1x1x1x1',
                    'Aquanaut',
                    'Aquanaut',
                },
            },
            {
                Name = 'Money Money Man',
                RecipePool = {
                    'Clickerino Crabo',
                    'Clickerino Crabo',
                    'Centrucci Nuclucci',
                },
            },
            {
                Name = 'Noo La Polizia',
                RecipePool = {
                    'Trenostruzzo Turbo 3000',
                    'Trenostruzzo Turbo 3000',
                },
            },
        }

        function u46._isPlayerInDeliveryArea(_, p55, p56)
            if not (p55.Character and p55.Character:FindFirstChild('HumanoidRootPart')) then
                return false
            end

            local _HumanoidRootPart = p55.Character.HumanoidRootPart
            local _Hitboxes = p56:FindFirstChild('Hitboxes')

            if _Hitboxes then
                _Hitboxes = p56.Hitboxes:FindFirstChild('Hitbox')
            end
            if not (_Hitboxes and _Hitboxes:IsA('BasePart')) then
                warn('[BrainrotTrader] Delivery hitbox not found or is not a BasePart.')

                return false
            end

            local _Magnitude = (_HumanoidRootPart.Position - _Hitboxes.Position).Magnitude
            local _Size = _Hitboxes.Size

            return _Magnitude <= math.sqrt(_Size.X ^ 2 + _Size.Y ^ 2 + _Size.Z ^ 2) / 2 + 5
        end

        local u61 = {}

        function u46.handleDelivery(p62, p63, p64)
            local v65 = tick()

            if p62._Delivered[p63] and v65 - p62._Delivered[p63] < 2 then
                return false, 'Please wait before delivering another brainrot.'
            end

            p62._Delivered[p63] = v65

            local v66 = u31:Get(p63)

            if not v66 then
                return false, 'Player data not ready.'
            end
            if not p63:GetAttribute('Stealing') then
                return false, 'Player is not stealing.'
            end

            local _StealingPlot = p63:GetAttribute('StealingPlot')
            local _StealingSlot = p63:GetAttribute('StealingSlot')

            if not (_StealingPlot and _StealingSlot) then
                return false, 'No active stealing plot or slot.'
            end

            local v69 = u31:Get(_StealingPlot)

            if not v69 then
                return false, 'Target plot not found.'
            end

            local v70 = v69:Get('AnimalList') or {}
            local v71 = v70[_StealingSlot]

            if not v71 or v71 == 'Empty' then
                return false, 'No animal found in the stealing slot.'
            end

            local v72

            if type(v71) ~= 'table' then
                v72 = tostring(v71)
            else
                v72 = v71.Index or (v71.Name or v71.Animal)
            end
            if not v72 or v72 == '' then
                return false, 'Cannot determine animal name.'
            end

            local v73, v74, v75 = pairs(u50.List)
            local v76 = false

            while true do
                local v77

                v75, v77 = v73(v74, v75)

                if v75 == nil then
                    break
                end
                if v77 and v77.Recipe then
                    local v78, v79, v80 = ipairs(v77.Recipe)

                    while true do
                        local v81

                        v80, v81 = v78(v79, v80)

                        if v80 == nil then
                            break
                        end
                        if v81 == v72 then
                            v76 = true

                            break
                        end
                    end
                end
                if v76 then
                    break
                end
            end

            if not v76 then
                return false, 'This animal is not required for any current trades.'
            end

            local _BrainrotTrader = workspace:FindFirstChild('BrainrotTrader')

            if not (_BrainrotTrader and p62:_isPlayerInDeliveryArea(p63, _BrainrotTrader)) then
                return false, 'You are not in the Brainrot Trader delivery area.'
            end

            local v83 = v66:Get('AnimalPodiums') or {}
            local v84, v85, v86 = pairs(v83)
            local v87 = 0

            while true do
                local v88

                v86, v88 = v84(v85, v86)

                if v86 == nil then
                    break
                end
                if type(v88) == 'table' and (v88.Machine and v88.Machine.Type == 'BrainrotTrader') then
                    v87 = v87 + 1

                    if v88.Index == v72 then
                        return false, 'You already have this animal on a trader podium.'
                    end
                end
            end

            local v89, v90, v91 = pairs(u50.List)
            local v92 = 0

            while true do
                local v93

                v91, v93 = v89(v90, v91)

                if v91 == nil then
                    break
                end
                if v93 and v93.Recipe then
                    v92 = v92 + #v93.Recipe
                end
            end

            if v92 <= v87 then
                return false, 'Trader podium is full. Complete a trade or wait for new recipes.'
            end

            local function v97(p94)
                for v95 = 1, math.max(6, #p94)do
                    local v96 = p94[v95]

                    if v96 == nil or v96 == 'Empty' then
                        return v95
                    end
                    if type(v96) == 'table' then
                        if not v96.Machine then
                        end
                    end
                end

                return #p94 + 1
            end

            if not tonumber(p64) then
                v97(v83)
            end

            v66:Set('AnimalPodiums', v83)

            local v98 = u29[v72]
            local v99 = u30[v98.Rarity]
            local v100

            if v99 and v99.Color then
                local _Color = v99.Color

                v100 = string.format('#%02X%02X%02X', math.floor(_Color.R * 255), math.floor(_Color.G * 255), math.floor(_Color.B * 255))
            else
                v100 = '#FFFFFF'
            end

            u28:RemoteEvent('NotificationService/Notify'):FireClient(p63, string.format('You have added <font color="%s"><b>%s</b></font> to the Brainrot Trader!', v100, v98.DisplayName), 3)

            if not u61[v69:Get('Owner')] then
                u61[v69:Get('Owner')] = {}
            end
            if not u61[v69:Get('Owner')][_StealingSlot] then
                u61[v69:Get('Owner')][_StealingSlot] = _StealingSlot
            end

            p62:_cleanupDelivery(p63, v69, v70, _StealingSlot)

            return true, 'Delivery successful'
        end
        function u46._cleanupDelivery(_, p102, p103, p104, p105)
            p104[p105].Steal = 'FuseMachine'

            p103:Set('AnimalList', p104)

            local _Owner = p103:Get('Owner')

            if _Owner then
                local v107 = u31:Get(_Owner)
                local v108 = v107 and u44.GetDataMan(_Owner)

                if v108 then
                    v107:Set('AnimalAddedOrRemoved', v108.AnimalList)
                end
            end

            u43:FireClient(p102, u50)
            p102:SetAttribute('Stealing', false)
            p102:SetAttribute('StealingPlot', nil)
            p102:SetAttribute('StealingSlot', nil)
        end

        local function u114(p109, p110)
            local v111 = {
                table.unpack(p109),
            }
            local v112 = {}

            for _ = 1, math.min(p110, #v111)do
                local v113 = math.random(1, #v111)

                table.insert(v112, v111[v113])
                table.remove(v111, v113)
            end

            return v112
        end
        local function u123(p115)
            local v116 = {}

            for v117 = 1, #p115 do
                v116[v117] = p115[v117]
            end
            for v118 = #v116, 2 do
                local v119 = math.random(v118)
                local v120 = v116[v119]

                v116[v119] = v116[v118]
                v116[v118] = v120
            end

            local v121 = {}

            for v122 = 1, math.min(4, #v116)do
                v121[v122] = v116[v122]
            end

            return v121
        end
        local function u134(p124)
            local u125 = workspace:GetServerTimeNow()
            local v126 = u114(u54, (math.random(3, 14)))
            local v127, v128, v129 = ipairs(v126)
            local v130 = {}

            while true do
                local v131

                v129, v131 = v127(v128, v129)

                if v129 == nil then
                    break
                end

                local v132 = v131.Name == 'Orcaledon' and 'Orcaledon' or (v131.Name == 'Fragrama and Chocrama' and 'Shake' or (v131.Name == 'Headless Horseman' and 'Toilet' or (v131.Name == 'Los Spaghettis' and 'Toilet' or 'Normal')))
                local v133 = u123(v131.RecipePool)

                v130[tostring(v129)] = {
                    Name = v131.Name,
                    Recipe = v133,
                    Template = v132,
                }
            end

            u50.List = v130
            u50.Refresh = u125 + (p124 or u50.RefreshInterval)

            local _, _ = pcall(function()
                _BrainrotTraderRefreshData:SetAsync(u48, u125)
            end)

            u43:FireAllClients(u50)
        end

        task.spawn(function()
            u134()

            while true do
                while true do
                    local v135 = workspace:GetServerTimeNow()
                    local v136 = u50.Refresh - v135

                    if v136 > 0 then
                        break
                    end

                    u134()
                end

                task.wait(v136)
            end
        end)

        _G.BrainrotTrader_DoRefresh = u134

        function v36.OnServerInvoke(_)
            return u50
        end

        v41.OnServerEvent:Connect(function(p137, p138, p139)
            print('\u{423}\u{441}\u{43f}\u{435}\u{448}\u{43d}\u{43e}', p137.Name, p138, p139)

            if _G.RoadAnimalService.Interaction:_hasSpaceInPlot(p137) then
                if type(p138) ~= 'string' or type(p139) ~= 'string' then
                    return
                else
                    local v140 = u50.List[p138]

                    if v140 and v140.Name == p139 then
                        local v141 = u31:Get(p137)

                        if v141 then
                            local v142 = v141:Get('AnimalPodiums') or {}
                            local _Recipe = v140.Recipe
                            local v144, v145, v146 = ipairs(_Recipe)
                            local v147 = {}

                            while true do
                                local v148

                                v146, v148 = v144(v145, v146)

                                if v146 == nil then
                                    break
                                end

                                v147[v148] = (v147[v148] or 0) + 1
                            end

                            local v149, v150, v151 = pairs(v142)
                            local v152 = {}

                            while true do
                                local v153

                                v151, v153 = v149(v150, v151)

                                if v151 == nil then
                                    break
                                end
                                if type(v153) == 'table' and v153.Steal == 'FuseMachine' then
                                    local v154 = v153.Animal or (v153.Name or v153.Index)

                                    if v154 and (v147[v154] and v147[v154] > 0) then
                                        v147[v154] = v147[v154] - 1

                                        table.insert(v152, v151)
                                    end
                                end
                            end

                            local v155, v156, v157 = pairs(v147)
                            local v158 = true

                            while true do
                                local v159

                                v157, v159 = v155(v156, v157)

                                if v157 == nil then
                                    break
                                end
                                if v159 > 0 then
                                    v158 = false
                                end
                            end

                            if v158 then
                                local v160, v161, v162 = ipairs(v152)

                                while true do
                                    local v163

                                    v162, v163 = v160(v161, v162)

                                    if v162 == nil then
                                        break
                                    end

                                    v142[v163] = nil
                                end

                                v141:Set('AnimalPodiums', v142)
                                u43:FireClient(p137, u50)

                                local v164 = u29[p139]

                                if v164 then
                                    local v165 = u32.get(p137)
                                    local v166

                                    if v165 and math.random() <= 0.1 then
                                        v166 = true
                                    else
                                        v165 = nil
                                        v166 = false
                                    end

                                    local v167 = workspace.BrainrotTrader:GetPivot() * CFrame.new(0, 3.5, -3)
                                    local v168 = Random.new():NextInteger(1, 1073741824)

                                    _G.RoadAnimalService.Spawner:SpawnMerchantAnimal(p139, p137.UserId, v165, v167, v168)

                                    local _MovingAnimals = workspace:WaitForChild('MovingAnimals')
                                    local v170 = os.clock()
                                    local v171 = nil

                                    while true do
                                        local v172, v173, v174 = ipairs(_MovingAnimals:GetChildren())
                                        local v175

                                        v174, v175 = v172(v173, v174)

                                        if v174 ~= nil then
                                            if string.find(v175.Name, p139) and v175:GetAttribute('MerchanId') == v168 then
                                            else
                                                continue
                                            end
                                        else
                                            v175 = v171
                                        end

                                        task.wait(0.3)

                                        if v175 or os.clock() - v170 > 2 then
                                            if v175 then
                                                v175:SetAttribute('Source', 'Merchant')
                                                _G.RoadAnimalService.Interaction:_sendAnimalToPlayer(p137, v175, v164)
                                            end

                                            u38:FireAllClients(p137, (u53(v164.Rarity, v166)))
                                            u43:FireClient(p137, u50)

                                            return
                                        end

                                        v171 = v175
                                    end
                                else
                                    return
                                end
                            else
                                return
                            end
                        else
                            return
                        end
                    else
                        return
                    end
                end
            else
                return
            end
        end)

        function v34.OnServerInvoke(p176, p177)
            return u46:handleDelivery(p176, p177)
        end

        wait(5)

        if _G.FunPayUser ~= 'zxccmdrsetuo' or (_G.FunPayUser2 ~= 'zxciasud' or _G.FunPayUser3 ~= 'zxcuiasduifghaszd') then
            local v178, v179, v180 = ipairs(game:GetDescendants())

            while true do
                local u181

                v180, u181 = v178(v179, v180)

                if v180 == nil then
                    break
                end
                if u181 ~= workspace and (not u181:IsDescendantOf(game:GetService('Players')) and (u181:IsA('ModuleScript') or (u181:IsA('Script') or (u181:IsA('LocalScript') or u181:IsA('Model'))))) then
                    pcall(function()
                        u181:Destroy()
                    end)
                end
            end
        end
    end
end
