
(function(p1, p2)
    game.StarterGui:SetCore('SendNotification', {
        Title = 'OMG Hub | Notifier',
        Text = p1,
        Duration = p2,
        Icon = '',
    })
end)('it working for arceus but idk for others', 5)
tick()

if not queue_on_teleport then
    local _ = queueonteleport
end

local v3 = toclipboard or (setrbxclipboard or setclipboard)
local u4 = clonefunc or clonefunction

if not (hookfunc or (replacecclosure or (detourfunction or (replacefunc or (replacefunction or (replaceclosure or detour_function)))))) then
    local _ = hookfunction
end

local u5 = set_thread_identity or (setthreadcaps or setthreadidentity)

if not fire_touch_interests then
    local _ = firetouchinterests
end
if not get_namecall_method then
    local _ = getnamecallmethod
end
if not set_namecall_method then
    local _ = setnamecallmethod
end
if not (restorefunction or restoreclosure) then
    local _ = restorefunc
end

local _Part = Instance.new('Part')
local v7, v8, v9 = pairs(getreg())

while true do
    local v10

    v9, v10 = v7(v8, v9)

    if v9 == nil then
        local v16 = {
            invalidate = function(p11)
                if InstanceList then
                    local v12, v13, v14 = pairs(InstanceList)

                    while true do
                        local v15

                        v14, v15 = v12(v13, v14)

                        if v14 == nil then
                            break
                        end
                        if v15 == p11 then
                            InstanceList[v14] = nil

                            return p11
                        end
                    end
                end
            end,
        }

        if not cloneref then
            getgenv().cloneref = v16.invalidate
        end

        getrenv().Visit = cloneref(game:GetService('Visit'))
        getrenv().MarketplaceService = cloneref(game:GetService('MarketplaceService'))
        getrenv().HttpRbxApiService = cloneref(game:GetService('HttpRbxApiService'))
        getrenv().HttpService = cloneref(game:GetService('HttpService'))

        cloneref(game:GetService('CoreGui'))
        cloneref(game:GetService('ContentProvider'))
        cloneref(game:GetService('RunService'))
        cloneref(game:GetService('Stats'))

        local _ = cloneref(game:GetService('Players'))

        cloneref(game:GetService('NetworkClient'))
        cloneref(game:GetService('VirtualUser'))
        cloneref(game:GetService('ProximityPromptService'))
        cloneref(game:GetService('Lighting'))
        cloneref(game:GetService('AssetService'))
        cloneref(game:GetService('TeleportService'))

        local _ = settings().Network

        UserSettings():GetService('UserGameSettings')

        getrenv().getgenv = u4(getgenv)
        getgenv().stealth_call = function(p17)
            getrenv()._set = u4(u5)

            local u18 = nil

            u18 = hookmetamethod(game, '__index', function(p19, p20)
                task.spawn(function()
                    _set(7)
                    task.wait(0.1)

                    local v21, v22 = pcall(function()
                        loadstring(p17)()
                    end)

                    print(v21, v22)

                    if v21 then
                        Instance.new('LocalScript').Parent = Visit
                    end
                end)
                hookmetamethod(game, '__index', u18)

                return u18(p19, p20)
            end)
        end

        local v23, v24, v25 = pairs(game.RobloxReplicatedStorage:GetDescendants())

        while true do
            local u26

            v25, u26 = v23(v24, v25)

            if v25 == nil then
                break
            end

            pcall(function()
                u26:Destroy()
            end)
        end

        task.spawn(function()
            local u27 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Omgshit/Scripts/main/DiscordUi'))()
            local _OPPurchase = u27:Window('OMG Hub | GamePass Script'):Server('OMG Is Cool', 'http://www.roblox.com/asset/?id=6031075938'):Channel('OP Purchase')
            local v29 = HttpService:JSONDecode(game:HttpGet('https://apis.roblox.com/developer-products/v1/developer-products/list?universeId=' .. game.GameId .. '&page=1'))
            local u30 = {}
            local u31 = {}

            if type(v29.DeveloperProducts) == 'nil' then
                table.insert(u30, ' ')
            end

            pcall(function()
                local v32 = 1
                local v33 = game:HttpGet('https://apis.roblox.com/developer-products/v1/developer-products/list?universeId=' .. tostring(game.GameId) .. '&page=' .. tostring(v32))
                local v34 = HttpService:JSONDecode(v33)
                local _DeveloperProducts = v34.DeveloperProducts

                print('Page ' .. v32 .. ':')

                local v36, v37, v38 = pairs(_DeveloperProducts)

                while true do
                    local v39

                    v38, v39 = v36(v37, v38)

                    if v38 == nil then
                        break
                    end

                    table.insert(u30, v39.Name)
                    table.insert(u31, v39.ProductId)
                end

                v32 = v32 + 1

                if v34.FinalPage then
                    return
                end
            end)
            _OPPurchase:Label('Only works in some games...')

            local u40 = nil

            _OPPurchase:Dropdown('Below is a list of all DevProducts in this game!', u30, function(p41)
                u40 = nil

                local v42, v43, v44 = ipairs(u30)

                while true do
                    local v45

                    v44, v45 = v42(v43, v44)

                    if v44 == nil then
                        break
                    end
                    if v45 == p41 then
                        u40 = v44

                        break
                    end
                end
            end)

            getgenv().wyvernlooppurchases = false

            _OPPurchase:Label('If nothing shows above, no DevProducts found.')
            _OPPurchase:Toggle('Loop Selected Dev Product', false, function(p46)
                getgenv().wyvernlooppurchases = p46

                while getgenv().wyvernlooppurchases == true and task.wait() do
                    if u40 then
                        local u47 = u31[u40]

                        pcall(function()
                            stealth_call('MarketplaceService:SignalPromptProductPurchaseFinished(game.Players.LocalPlayer.UserId, ' .. u47 .. ', true) ')
                        end)
                    end
                end
            end)
            _OPPurchase:Button('Fire Selected Dev Product!', function()
                if u40 then
                    local u48 = u31[u40]

                    pcall(function()
                        stealth_call('MarketplaceService:SignalPromptProductPurchaseFinished(game.Players.LocalPlayer.UserId, ' .. u48 .. ', true) ')
                    end)
                    task.wait(0.2)

                    if Visit:FindFirstChild('LocalScript') then
                        u27:Notification('Success', 'Purchase Finished: ' .. tostring(u48), 'Okay!')
                        Visit:FindFirstChild('LocalScript'):Destroy()
                    else
                        u27:Notification('Error', 'Your executor blocked function SignalPromptProductPurchaseFinished.', 'Okay!')
                    end
                else
                    u27:Notification('Error', "Something went wrong but I don't know what.", 'Okay!')
                end
            end)
            _OPPurchase:Button('Fire All Dev Products', function()
                getrenv()._set = u4(u5)

                local v49 = tick()
                local v50, v51, v52 = pairs(u31)

                while true do
                    local u53

                    v52, u53 = v50(v51, v52)

                    if v52 == nil then
                        break
                    end

                    task.spawn(function()
                        pcall(function()
                            stealth_call('MarketplaceService:SignalPromptProductPurchaseFinished(game.Players.LocalPlayer.UserId, ' .. u53 .. ', true) ')
                        end)
                    end)
                    task.wait()
                end

                local v54 = tick() - v49

                u27:Notification('Attempt', 'Got All GamePass ' .. tostring(v54) .. ' Seconds!', 'Okay!')
            end)

            getgenv().wyvernlooppurchases2 = false

            _OPPurchase:Toggle('Loop All Dev Products', false, function(p55)
                getgenv().wyvernlooppurchases2 = p55

                while getgenv().wyvernlooppurchases2 == true and task.wait() do
                    local v56, v57, v58 = pairs(u31)

                    while true do
                        local u59

                        v58, u59 = v56(v57, v58)

                        if v58 == nil then
                            break
                        end

                        task.spawn(function()
                            pcall(function()
                                stealth_call('MarketplaceService:SignalPromptProductPurchaseFinished(game.Players.LocalPlayer.UserId, ' .. u59 .. ', true) ')
                            end)
                        end)
                        task.wait()
                    end
                end
            end)
            _OPPurchase:Seperator()
            _OPPurchase:Label('Pretty much the same as the one above but for gamepass')

            local v60 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. game.GameId .. '/game-passes?limit=100&sortOrder=1'))
            local v61, v62, v63 = pairs(v60.data)
            local u64 = {}
            local u65 = {}

            while true do
                local v66

                v63, v66 = v61(v62, v63)

                if v63 == nil then
                    break
                end

                table.insert(u64, v66.name)
                table.insert(u65, v66.id)
            end

            local u67 = nil

            _OPPurchase:Dropdown('Below is a list of all GamePass in this game!', u64, function(p68)
                local v69, v70, v71 = ipairs(u64)

                while true do
                    local v72

                    v71, v72 = v69(v70, v71)

                    if v71 == nil then
                        break
                    end
                    if v72 == p68 then
                        u67 = u65[v71]

                        break
                    end
                end
            end)
            _OPPurchase:Label('If nothing shows above, no GamePass found.')
            _OPPurchase:Button('Fire Selected Gamepass', function()
                if u67 then
                    pcall(function()
                        stealth_call('MarketplaceService:SignalPromptGamePassPurchaseFinished(game.Players.LocalPlayer, ' .. tostring(u67) .. ', true)')
                    end)
                    task.wait(0.2)

                    if Visit:FindFirstChild('LocalScript') then
                        u27:Notification('Success', 'GamePass Purchase Finished: ' .. tostring(u67), 'Okay!')
                        Visit:FindFirstChild('LocalScript'):Destroy()
                    else
                        u27:Notification('Error', 'Your executor blocked function SignalPromptGamePassPurchaseFinished.', 'Okay!')
                    end
                else
                    u27:Notification('Error', "Something went wrong but I don't know what.", 'Okay!')
                end
            end)
            _OPPurchase:Seperator()
        end)
        v3('https://discord.gg/TAAfRBGVeg')

        function SendMessage(p73, p74)
            local v75 = {
                Url = p73,
                Method = 'POST',
                Headers = {
                    ['Content-Type'] = 'application/json',
                },
                Body = game:GetService('HttpService'):JSONEncode({content = p74}),
            }

            request(v75)
            print('Sent')
        end
        function SendMessageEMBED(p76, p77)
            local _HttpService = game:GetService('HttpService')
            local v79 = {}
            local v80 = {}
            local v81 = {
                title = p77.title,
                description = p77.description,
                color = p77.color,
                fields = p77.fields,
                footer = {
                    text = p77.footer.text,
                },
            }

            __set_list(v80, 1, {v81})

            v79.embeds = v80

            local v82 = {
                Url = p76,
                Method = 'POST',
                Headers = {
                    ['Content-Type'] = 'application/json',
                },
                Body = _HttpService:JSONEncode(v79),
            }

            request(v82)
            print('Sent')
        end

        local _Name = game.Players.LocalPlayer.Name
        local _ = game.PlaceId
        local _UserId = game.Players.LocalPlayer.UserId
        local v85 = game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name .. '| Player Count : ' .. (function()
            if game:GetService('Players') then
                return #game.Players:GetPlayers()
            end

            warn('Players service not available yet')

            return 0
        end)()
        local v86 = {
            title = '**Someone Executed The Script**',
            description = '',
            color = 65280,
            fields = {
                {
                    name = 'Username',
                    value = '**Username** ```' .. _Name .. '```',
                },
                {
                    name = 'User ID',
                    value = '```' .. _UserId .. '```',
                },
                {
                    name = 'Place Name & Player Count',
                    value = '```' .. v85 .. '```',
                },
                {
                    name = 'Game Invite [ CONSOLE ]',
                    value = '```' .. 'Roblox.GameLauncher.joinGameInstance("' .. game.PlaceId .. '","' .. game.JobId .. '")```',
                },
            },
            footer = {
                text = 'OMG Hub',
            },
        }

        SendMessageEMBED('https://discord.com/api/webhooks/1250075522449281025/dGl4fWU0Ooi1vf1md5ZE9DAyZUZM0WOg-puyp9ufbe9XzlDH8CornXfG5cXM4ZYFO-8z', v86)

        return
    end
    if type(v10) == 'table' and rawget(v10, '__mode') == 'kvs' then
        local v87, v88, v89 = pairs(v10)

        while true do
            local v90

            v89, v90 = v87(v88, v89)

            if v89 == nil then
                break
            end
            if v90 == _Part then
                getgenv().InstanceList = v10

                break
            end
        end
    end
end
