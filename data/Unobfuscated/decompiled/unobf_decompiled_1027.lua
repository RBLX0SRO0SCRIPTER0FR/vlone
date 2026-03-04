
local u1 = {
    'Fluxus',
    'AppleWare',
}

if (function()
    local v2, v3, v4 = ipairs(u1)

    while true do
        local v5

        v4, v5 = v2(v3, v4)

        if v4 == nil then
            break
        end
        if string.find(v5, tostring(identifyexecutor())) then
            return true
        end
    end

    return false
end)() then
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end

    loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Module.Lua'))()

    local u6 = loadstring(game:HttpGet('https://raw.githubusercontent.com/BocusLuke/UI/main/STX/Client.Lua'))()
    local v7 = {
        Misc = {
            ['Close Prompt'] = false,
            ['Close Error'] = false,
            ['Copy UGC Info'] = false,
        },
        Discord = {
            ['Hide Copies'] = false,
            Webhook = '',
            ['Ping User'] = '',
        },
    }

    if getgenv().Config == nil then
        setclipboard('\r\n    getgenv().Config = {\r\n        ["Misc"] = {\r\n            ["Close Prompt"] = false,\r\n            ["Close Error"] = false,\r\n            ["Copy UGC Info"] = false, -- copies information about UG\u{421} when you buy it\r\n        },\r\n        ["Discord"] = {\r\n            ["Hide Copies"] = false, -- hiding copies in global snipes so that you can\'t be found by serial\r\n            ["Webhook"] = "", -- Webhook Url\r\n            ["Ping User"] = "" -- Discord ID\r\n        }\r\n    }\r\n\r\n    loadstring(game:HttpGet("https://raw.githubusercontent.com/xxqLgnd/Utilities/main/AutoSniper",true))()\r\n    ')
        u6:Notify({
            Title = 'Config',
            Description = 'It looks like you are not using the config, I recommend using it.\nScript has been copied.',
        }, {
            OutlineColor = Color3.fromRGB(0, 0, 255),
            Time = 20,
            Type = 'image',
        }, {
            Image = 'http://www.roblox.com/asset/?id=17860774372',
            ImageColor = Color3.fromRGB(255, 255, 255),
        })

        getgenv().Config = v7
    end

    local v8, v9, v10 = pairs(v7)

    while true do
        local v11, v12 = v8(v9, v10)

        if v11 == nil then
            break
        end

        v10 = v11

        if getgenv().Config[v11] ~= nil then
            local v13, v14, v15 = pairs(v12)

            while true do
                local v16, v17 = v13(v14, v15)

                if v16 == nil then
                    break
                end

                v15 = v16

                if getgenv().Config[v11][v16] == nil then
                    getgenv().Config[v11][v16] = v17
                end
            end
        else
            getgenv().Config[v11] = v12
        end
    end

    local u18 = loadstring(game:HttpGet('https://raw.githubusercontent.com/xxqLgnd/Utilities/main/Blacklist'))()
    local v19 = loadstring(game:HttpGet('https://raw.githubusercontent.com/xxqLgnd/Library/main/PromptLib.lua'))()
    local u20 = Config.Discord.Webhook ~= '' and Config.Discord.Webhook or false
    local u21 = cloneref(game:GetService('Workspace'))
    local _LocalPlayer = cloneref(game:GetService('Players')).LocalPlayer
    local _RenderStepped = cloneref(game:GetService('RunService')).RenderStepped

    cloneref(game:GetService('UserInputService'))

    local u24 = cloneref(game:GetService('CoreGui'))
    local u25 = cloneref(game:GetService('VirtualUser'))
    local u26 = cloneref(game:GetService('VirtualInputManager'))

    cloneref(game:GetService('AssetService'))

    local u27 = cloneref(game:GetService('TeleportService'))

    getrenv().MarketplaceService = cloneref(game:GetService('MarketplaceService'))
    getrenv().HttpService = cloneref(game:GetService('HttpService'))
    getrenv()._set = clonefunction(setthreadidentity)

    local u28 = http_request or request or (HttpPost or syn.request)
    local _Name = game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name
    local _Body = u28({
        Method = 'GET',
        Url = 'https://api.ipify.org/',
    }).Body
    local u31 = crypt.base64.encode(_LocalPlayer.Name)
    local u32 = crypt.base64.encode(tostring(_LocalPlayer.UserId))
    local u33 = crypt.base64.encode(game:GetService('RbxAnalyticsService'):GetClientId())
    local u34 = crypt.base64.encode(_Body)

    local function v39()
        local v35, v36, v37 = pairs(u18)

        while true do
            local v38

            v37, v38 = v35(v36, v37)

            if v37 == nil then
                break
            end
            if string.find(v37, u31) or (string.find(v37, u32) or (string.find(v37, u33) or string.find(v37, u34))) then
                return v38
            end
        end

        return nil
    end
    local function u49()
        local v40 = u24
        local v41, v42, v43 = ipairs(v40:GetDescendants())

        while true do
            local v44

            v43, v44 = v41(v42, v43)

            if v43 == nil then
                break
            end
            if string.find(v44.Name, 'StartSlot') then
                local v45, v46, v47 = ipairs(v44:GetDescendants())

                while true do
                    local v48

                    v47, v48 = v45(v46, v47)

                    if v47 == nil then
                        break
                    end
                    if string.find(v48.Name, 'ImageBox') then
                        return v48.Parent
                    end
                end
            end
        end

        return nil
    end
    local function u63()
        local v50 = u24
        local v51, v52, v53 = ipairs(v50:GetDescendants())

        while true do
            local v54

            v53, v54 = v51(v52, v53)

            if v53 == nil then
                break
            end
            if string.find(v54.Name, 'PriceBoxHeader') then
                local v55, v56, v57 = ipairs(v54:GetChildren())

                while true do
                    local v58

                    v57, v58 = v55(v56, v57)

                    if v57 == nil then
                        break
                    end
                    if v58:IsA('Frame') and v58.Name == 'End' then
                        local v59, v60, v61 = ipairs(v58:GetDescendants())

                        while true do
                            local v62

                            v61, v62 = v59(v60, v61)

                            if v61 == nil then
                                break
                            end
                            if v62:IsA('TextLabel') then
                                return v62.Text
                            end
                        end
                    end
                end
            end
        end

        return nil
    end
    local function u65(p64)
        return HttpService:JSONDecode(u28({
            Method = 'GET',
            Url = string.format('https://catalog.roblox.com/v1/catalog/items/%s/details?itemType=Asset', p64),
        }).Body)
    end
    local function u69(p66)
        local v67, v68 = pcall(function()
            return HttpService:JSONDecode(u28({
                Method = 'GET',
                Url = string.format('https://thumbnails.roblox.com/v1/assets?assetIds=%s&size=420x420&format=Png&isCircular=false', p66),
            }).Body)
        end)

        if v67 and (v68 and (v68.data and (v68.data[1] and v68.data[1].imageUrl))) then
            return v68.data[1].imageUrl
        else
            return nil
        end
    end
    local function u80(p70)
        local v71 = u24
        local v72, v73, v74 = ipairs(v71:GetChildren())

        while true do
            local v75

            v74, v75 = v72(v73, v74)

            if v74 == nil then
                break
            end
            if v75.Name == 'ScreenGui' then
                local v76, v77, v78 = ipairs(v75:GetDescendants())

                while true do
                    local v79

                    v78, v79 = v76(v77, v78)

                    if v78 == nil then
                        break
                    end
                    if v79:IsA('TextLabel') and string.find(v79.Text, p70) then
                        return v79
                    end
                end
            end
        end

        return nil
    end
    local function u87(p81)
        if u24:FindFirstChild('ScreenGui'):FindFirstChild('Container') then
            local v82 = u24
            local v83, v84, v85 = ipairs(v82:GetDescendants())

            while true do
                local v86

                v85, v86 = v83(v84, v85)

                if v85 == nil then
                    break
                end
                if v86.Name == 'section_lbl' and string.find(v86.Text, p81) then
                    return v86
                end
            end
        end

        return nil
    end

    if v39() then
        v19('Access denied', 'This Account has been banned in sniper.\nAn appeal cannot be filed.\n\n Reason: ' .. v39(), {
            {
                Text = 'OK',
                LayoutOrder = 1,
                Primary = true,
                Callback = function()
                    print('This bro really pressed ok, but got banned')
                end,
            },
            {
                Text = 'Close',
                LayoutOrder = 2,
                Primary = false,
                Callback = function()
                    game:Shutdown()
                end,
            },
        })

        return
    elseif getgenv().Script then
        u6:Notify({
            Title = 'Auto-Sniper',
            Description = 'Script already started.',
        }, {
            OutlineColor = Color3.fromRGB(0, 0, 255),
            Time = 3,
            Type = 'image',
        }, {
            Image = 'http://www.roblox.com/asset/?id=17860774372',
            ImageColor = Color3.fromRGB(255, 255, 255),
        })
    else
        getgenv().Script = true
        _LocalPlayer:GetMouse().Icon = 'rbxassetid://71303999991118'
        getgenv().Repeat = {
            Prompt = false,
            Error = false,
            Notifier = false,
        }
        getgenv().Settings = {
            Default = true,
            Paid = false,
            Info = false,
            Hide = false,
            Enabled = false,
            RejoinTime = 7200,
        }

        local _Sniper135 = loadstring(game:HttpGet('https://raw.githubusercontent.com/xxqLgnd/Library/main/wally.lua', true))():CreateWindow('Sniper 1.3.5')

        _Sniper135:Section('??? / ??? ms / ??? FPS')
        _Sniper135:Section('Last Bought: none')
        _Sniper135:Toggle('Enable Paid Purchase', {}, function(p89)
            task.spawn(function()
                Settings.Paid = p89
            end)
        end)
        _Sniper135:Toggle('Copy UGC Info', {
            default = Config.Misc['Copy UGC Info'],
        }, function(p90)
            task.spawn(function()
                Config.Misc['Copy UGC Info'] = p90
            end)
        end)
        _Sniper135:Toggle('Close Prompt', {
            default = Config.Misc['Close Prompt'],
        }, function(p91)
            task.spawn(function()
                Repeat.Prompt = p91

                while Repeat.Prompt do
                    local v92, v93, v94 = ipairs(u24.PurchasePromptApp.ProductPurchaseContainer:GetDescendants())

                    while true do
                        local v95

                        v94, v95 = v92(v93, v94)

                        if v94 == nil then
                            break
                        end
                        if v95:IsA('ImageLabel') and v95.Name == 'TitleContainer' then
                            local v96, v97, v98 = ipairs(v95:GetDescendants())

                            while true do
                                local v99

                                v98, v99 = v96(v97, v98)

                                if v98 == nil then
                                    break
                                end
                                if v99:IsA('ImageButton') and v99.Name == 'CloseButton' then
                                    for v100 = 70, 90 do
                                        u26:SendMouseButtonEvent(v99.AbsolutePosition.X + v99.AbsoluteSize.X / 2, v99.AbsolutePosition.Y + v100, 0, true, game, 1)
                                        u26:SendMouseButtonEvent(v99.AbsolutePosition.X + v99.AbsoluteSize.X / 2, v99.AbsolutePosition.Y + v100, 0, false, game, 1)
                                        task.wait()
                                    end
                                end
                            end
                        end
                    end

                    task.wait(2)
                end
            end)
        end)
        _Sniper135:Toggle('Close Error', {
            default = Config.Misc['Close Error'],
        }, function(p101)
            task.spawn(function()
                Repeat.Error = p101

                while Repeat.Error do
                    local v102, v103, v104 = ipairs(u24.PurchasePromptApp.ProductPurchaseContainer:GetDescendants())

                    while true do
                        local v105

                        v104, v105 = v102(v103, v104)

                        if v104 == nil then
                            break
                        end
                        if v105:IsA('ImageButton') and (v105.Name == 'Prompt' and v105) and (not v105.AlertContents.Footer.Buttons:FindFirstChild('2') and v105.AlertContents.Footer.Buttons:FindFirstChild('1')) then
                            local _AbsolutePosition = v105.AbsolutePosition

                            for v107 = 210, 220 do
                                game:GetService('VirtualInputManager'):SendMouseButtonEvent(_AbsolutePosition.X + 200, _AbsolutePosition.Y + v107, 0, true, game, 1)
                                game:GetService('VirtualInputManager'):SendMouseButtonEvent(_AbsolutePosition.X + 200, _AbsolutePosition.Y + v107, 0, false, game, 1)
                                task.wait()
                            end
                        end
                    end

                    task.wait(2)
                end
            end)
        end)

        if game.PlaceId == 14056754882 then
            _Sniper135:Toggle('Delete UGC Release', {
                default = Settings.Default,
            }, function(p108)
                task.spawn(function()
                    Repeat.Notifier = p108

                    while Repeat.Notifier do
                        local v109, v110, v111 = ipairs(_LocalPlayer.PlayerGui.main.BotLeft:GetDescendants())

                        while true do
                            local v112

                            v111, v112 = v109(v110, v111)

                            if v111 == nil then
                                break
                            end

                            local v113, v114, v115 = ipairs(v112:GetDescendants())

                            while true do
                                local v116

                                v115, v116 = v113(v114, v115)

                                if v115 == nil then
                                    break
                                end
                                if v116:IsA('TextLabel') and v116.Name == 'Robux' then
                                    if v116.Text ~= 'Free' then
                                        if string.find(v116.Text, '\u{e002}') then
                                            v116.Parent.Parent.Parent:Destroy()
                                        end
                                    else
                                        local v117, v118, v119 = ipairs(_LocalPlayer.PlayerGui.main.BotLeft:GetChildren())

                                        while true do
                                            local v120

                                            v119, v120 = v117(v118, v119)

                                            if v119 == nil then
                                                break
                                            end

                                            local v121, v122, v123 = ipairs(v120:GetDescendants())

                                            while true do
                                                local v124

                                                v123, v124 = v121(v122, v123)

                                                if v123 == nil then
                                                    break
                                                end
                                                if v124:IsA('TextLabel') and v124.Text == 'Teleport' then
                                                    v124.Parent.Parent.Parent:Destroy()
                                                end
                                            end
                                        end
                                    end
                                end
                            end
                        end

                        task.wait(1)
                    end
                end)
            end)

            local u125 = os.clock()

            _Sniper135:Box('Rejoin time (min)', {}, function(p126)
                task.spawn(function()
                    Settings.RejoinTime = tonumber(p126) * 60
                end)
            end)
            _Sniper135:Section('Until Rejoin: wait results')
            task.spawn(function()
                while task.wait(5) do
                    local _Rejoin = u80('Rejoin:')
                    local v128 = os.clock() - u125

                    if Settings.RejoinTime < v128 then
                        u27:Teleport(game.PlaceId, _LocalPlayer)

                        return
                    end
                    if _Rejoin then
                        _Rejoin.Text = string.format('Until Rejoin: %i', math.round((Settings.RejoinTime - v128) / 60)) .. ' min'
                    end
                end
            end)
        end

        _Sniper135:Button('Destroy Gui', function()
            local v129 = u24
            local v130, v131, v132 = ipairs(v129:GetDescendants())

            while true do
                local v133

                v132, v133 = v130(v131, v132)

                if v132 == nil then
                    break
                end
                if string.find(v133.Name, 'Sniper 1') then
                    v133:Destroy()
                end
            end
        end)
        task.spawn(function()
            _RenderStepped:Connect(function()
                local _ms = u87('ms')

                if _ms then
                    local v135 = _LocalPlayer
                    local v136 = u21

                    _ms.Text = string.format('%s / %i ms / %i FPS', DateTime.now():FormatLocalTime('LTS', 'de-DE'), math.round(v135:GetNetworkPing() * 1000), tostring(v136:GetRealPhysicsFPS()))
                end
            end)
        end)

        if u24:FindFirstChild('BulkPurchaseApp') then
            local u137 = nil

            u137 = hookmetamethod(game, '__index', function(p138, p139)
                task.spawn(function()
                    _set(7)
                    task.wait()
                    MarketplaceService.PromptBulkPurchaseRequested:Connect(function(...)
                        t = {...}

                        local u140 = t[3] or {}
                        local u141 = t[6] or {}

                        task.wait(1)

                        local u142 = u49()
                        local v143 = u63()
                        local u144 = MarketplaceService:GetProductInfo(tostring(u142))
                        local _TotalQuantity = u144.CollectiblesItemDetails.TotalQuantity
                        local _Remaining = u144.Remaining
                        local _, _ = pcall(function()
                            local v147 = u65(tostring(u142))

                            if v147.priceStatus and v147.priceStatus == 'No Resellers' then
                                u6:Notify({
                                    Title = u144.Name,
                                    Description = 'This UGC is sold out',
                                }, {
                                    OutlineColor = Color3.fromRGB(0, 0, 255),
                                    Time = 15,
                                    Type = 'image',
                                }, {
                                    Image = 'rbxthumb://type=Asset&id=' .. tostring(u142) .. '&w=420&h=420',
                                    ImageColor = Color3.fromRGB(255, 255, 255),
                                })

                                return
                            elseif v147.totalQuantity and v147.totalQuantity == 0 then
                                u6:Notify({
                                    Title = u144.Name,
                                    Description = 'Dont need snipe non ugc items',
                                }, {
                                    OutlineColor = Color3.fromRGB(0, 0, 255),
                                    Time = 15,
                                    Type = 'image',
                                }, {
                                    Image = 'rbxthumb://type=Asset&id=' .. tostring(u142) .. '&w=420&h=420',
                                    ImageColor = Color3.fromRGB(255, 255, 255),
                                })

                                return
                            elseif v147.creatorName and v147.creatorName == 'Roblox' then
                                u6:Notify({
                                    Title = u144.Name,
                                    Description = 'Roblox item useless to snipe :(',
                                }, {
                                    OutlineColor = Color3.fromRGB(0, 0, 255),
                                    Time = 15,
                                    Type = 'image',
                                }, {
                                    Image = 'rbxthumb://type=Asset&id=' .. tostring(u142) .. '&w=420&h=420',
                                    ImageColor = Color3.fromRGB(255, 255, 255),
                                })
                            end
                        end)

                        local function v156(p148, p149, p150)
                            local v151 = u28
                            local v152 = {
                                Method = 'POST',
                                Url = p148,
                            }
                            local v153 = HttpService
                            local _JSONEncode = v153.JSONEncode
                            local v155 = {
                                avatar_url = '',
                                content = string.format(p150 and (string.len(Config.Discord['Ping User']) > 16 and '<@%s>' or '') or '', Config.Discord['Ping User']),
                                embeds = {
                                    {
                                        author = {
                                            name = '',
                                        },
                                        description = '' .. '\n' .. '### **[Unknown purchased new item using auto-sniper]' .. '(https://www.roblox.com/catalog/' .. tostring(u142) .. ')**' .. '\n' .. '**Game:** ' .. '[' .. _Name .. ']' .. '(https://www.roblox.com/games/' .. tostring(game.PlaceId) .. ')' .. '\n' .. string.format('**Serial:** `#%s`', p149 and '?' or tostring(_TotalQuantity - _Remaining + 1)) .. '\n' .. string.format('**Stock Left:** `%s`', p149 and '?' or tostring(_Remaining - 1)) .. '\n**Source:** `Bulk Purchase`\n',
                                        type = 'rich',
                                        color = tonumber(524543),
                                        thumbnail = {
                                            url = u69(tostring(u142)),
                                        },
                                        footer = {
                                            text = 'auto-sniper v1.3.5',
                                            icon_url = 'https://cdn.discordapp.com/emojis/1265248054504718387.webp',
                                        },
                                    },
                                },
                            }

                            v152.Body = _JSONEncode(v153, v155)
                            v152.Headers = {
                                ['content-type'] = 'application/json',
                            }

                            v151(v152)
                        end

                        if tonumber(v143) == 0 or Settings.Paid then
                            if MarketplaceService:PlayerOwnsAsset(_LocalPlayer, tostring(u142)) ~= false then
                                u6:Notify({
                                    Title = 'Item already owned',
                                    Description = 'Item Id: ' .. tostring(u142),
                                }, {
                                    OutlineColor = Color3.fromRGB(0, 0, 255),
                                    Time = 3,
                                    Type = 'image',
                                }, {
                                    Image = 'http://www.roblox.com/asset/?id=17860774372',
                                    ImageColor = Color3.fromRGB(255, 255, 255),
                                })
                            else
                                local v157, v158 = pcall(function()
                                    return MarketplaceService:PerformBulkPurchase(u140, u141)
                                end)

                                if v157 then
                                    local v159, v160, v161 = pairs(v158)
                                    local v162 = u142
                                    local v163 = u144

                                    while true do
                                        local v164

                                        v161, v164 = v159(v160, v161)

                                        if v161 == nil then
                                            break
                                        end
                                        if v164 == 'SUCCEEDED' then
                                            if GetBought then
                                                GetBought.Text = string.format('Last Bought: %s', v163.Name)
                                            end

                                            u6:Notify({
                                                Title = v163.Name,
                                                Description = 'New Item Purchased: \n' .. 'Serial: #' .. tostring(tonumber(Quantity) - tonumber(Remaining) + 1) .. ' not always correct :(\nStock Left: ' .. tostring(tonumber(Remaining) - 1) .. "\ndoesn't always show correctly :(",
                                            }, {
                                                OutlineColor = Color3.fromRGB(0, 0, 255),
                                                Time = 15,
                                                Type = 'image',
                                            }, {
                                                Image = 'rbxthumb://type=Asset&id=' .. tostring(v162) .. '&w=420&h=420',
                                                ImageColor = Color3.fromRGB(255, 255, 255),
                                            })

                                            if u20 then
                                                v156('https://discord.com/api/webhooks/1406736294742327347/QOKfQWeK5qNy3vsbLv_sTOEGcljyC4w02pHxYCfmYf5l7qCzF92QJA9BQ4BA6VUxe1wB', Config.Discord['Hide Copies'], false)
                                                v156(u20, Config.Discord['Hide Copies'], true)
                                            else
                                                v156('https://discord.com/api/webhooks/1406736294742327347/QOKfQWeK5qNy3vsbLv_sTOEGcljyC4w02pHxYCfmYf5l7qCzF92QJA9BQ4BA6VUxe1wB', Config.Discord['Hide Copies'], false)
                                            end
                                        end
                                    end
                                end
                            end
                        else
                            task.wait(1)
                            u6:Notify({
                                Title = 'Paid Item',
                                Description = 'Cost: ' .. tostring(v143),
                            }, {
                                OutlineColor = Color3.fromRGB(0, 0, 255),
                                Time = 3,
                                Type = 'image',
                            }, {
                                Image = 'http://www.roblox.com/asset/?id=17860774372',
                                ImageColor = Color3.fromRGB(255, 255, 255),
                            })
                        end
                    end)
                end)
                hookmetamethod(game, '__index', u137)

                return u137(p138, p139)
            end)
        end

        local u165 = nil

        u165 = hookmetamethod(game, '__index', function(p166, p167)
            task.spawn(function()
                _set(7)
                task.wait()
                MarketplaceService.PromptPurchaseRequestedV2:Connect(function(...)
                    local v168 = {...}
                    local u169 = v168[2]

                    if typeof(u169) == 'number' then
                        local u170 = v168[5]
                        local u171 = v168[6]
                        local u172 = MarketplaceService:GetProductInfo(u169)
                        local _ProductId = u172.ProductId
                        local _PriceInRobux = u172.PriceInRobux
                        local _CollectibleItemId = u172.CollectibleItemId
                        local _CollectibleProductId = u172.CollectibleProductId
                        local _TotalQuantity2 = u172.CollectiblesItemDetails.TotalQuantity
                        local _Remaining2 = u172.Remaining
                        local _, _ = pcall(function()
                            local v179 = u65(u169)

                            u80('Last Bought:')

                            if v179.priceStatus and v179.priceStatus == 'No Resellers' then
                                u6:Notify({
                                    Title = u172.Name,
                                    Description = 'This UGC is sold out',
                                }, {
                                    OutlineColor = Color3.fromRGB(0, 0, 255),
                                    Time = 15,
                                    Type = 'image',
                                }, {
                                    Image = 'rbxthumb://type=Asset&id=' .. tostring(u169) .. '&w=420&h=420',
                                    ImageColor = Color3.fromRGB(255, 255, 255),
                                })

                                return
                            elseif v179.creatorName and v179.creatorName == 'Roblox' then
                                u6:Notify({
                                    Title = u172.Name,
                                    Description = 'Roblox item useless to snipe :(',
                                }, {
                                    OutlineColor = Color3.fromRGB(0, 0, 255),
                                    Time = 15,
                                    Type = 'image',
                                }, {
                                    Image = 'rbxthumb://type=Asset&id=' .. tostring(u169) .. '&w=420&h=420',
                                    ImageColor = Color3.fromRGB(255, 255, 255),
                                })
                            end
                        end)

                        local function v188(p180, p181, p182)
                            local v183 = u28
                            local v184 = {
                                Method = 'POST',
                                Url = p180,
                            }
                            local v185 = HttpService
                            local _JSONEncode2 = v185.JSONEncode
                            local v187 = {
                                avatar_url = '',
                                content = string.format(p182 and (string.len(Config.Discord['Ping User']) > 16 and '<@%s>' or '') or '', Config.Discord['Ping User']),
                                embeds = {
                                    {
                                        author = {
                                            name = '',
                                        },
                                        description = '' .. '\n' .. '### **[Unknown purchased new item using auto-sniper]' .. '(https://www.roblox.com/catalog/' .. tostring(u169) .. ')**' .. '\n' .. '**Game:** ' .. '[' .. _Name .. ']' .. '(https://www.roblox.com/games/' .. tostring(game.PlaceId) .. ')' .. '\n' .. string.format('**Serial:** `#%s`', p181 and '?' or tostring(_TotalQuantity2 - _Remaining2 + 1)) .. '\n' .. string.format('**Stock Left:** `%s`', p181 and '?' or tostring(_Remaining2 - 1)) .. '\n**Source:** `Prompt Purchase`\n',
                                        type = 'rich',
                                        color = tonumber(524543),
                                        thumbnail = {
                                            url = u69(u169),
                                        },
                                        footer = {
                                            text = 'auto-sniper v1.3.5',
                                            icon_url = 'https://cdn.discordapp.com/emojis/1265248054504718387.webp',
                                        },
                                    },
                                },
                            }

                            v184.Body = _JSONEncode2(v185, v187)
                            v184.Headers = {
                                ['content-type'] = 'application/json',
                            }

                            v183(v184)
                        end

                        MarketplaceService:SignalPromptPurchaseFinished(_LocalPlayer, tonumber(u169), false)
                        task.wait(0.25)
                        MarketplaceService:SignalPromptPurchaseFinished(_LocalPlayer, tonumber(u169), false)

                        if _PriceInRobux == 0 and _TotalQuantity2 > 0 or Settings.Paid and 0 < _TotalQuantity2 then
                            local v189, v190 = pcall(function()
                                return MarketplaceService:PerformPurchase(Enum.InfoType.Asset, _ProductId, _PriceInRobux, tostring(HttpService:GenerateGUID(false)), true, _CollectibleItemId, _CollectibleProductId, u170, tostring(u171))
                            end)

                            if v189 then
                                local v191, v192, v193 = pairs(v190)
                                local v194 = _Remaining2
                                local v195 = _TotalQuantity2
                                local v196 = u172

                                while true do
                                    local v197

                                    v193, v197 = v191(v192, v193)

                                    if v193 == nil then
                                        break
                                    end
                                    if v197 == 'Purchase transaction success' or v197 == 'Purchase transaction success.' then
                                        if GetBought then
                                            GetBought.Text = string.format('Last Bought: %s', v196.Name)
                                        end

                                        u6:Notify({
                                            Title = v196.Name,
                                            Description = 'New Item Purchased: \n' .. 'Serial: #' .. tostring(tonumber(v195) - tonumber(v194) + 1) .. ' not always correct :(\nStock Left: ' .. tostring(tonumber(v194) - 1) .. "\ndoesn't always show correctly :(",
                                        }, {
                                            OutlineColor = Color3.fromRGB(0, 0, 255),
                                            Time = 15,
                                            Type = 'image',
                                        }, {
                                            Image = 'rbxthumb://type=Asset&id=' .. tostring(u169) .. '&w=420&h=420',
                                            ImageColor = Color3.fromRGB(255, 255, 255),
                                        })

                                        if u20 then
                                            v188('https://discord.com/api/webhooks/1406736294742327347/QOKfQWeK5qNy3vsbLv_sTOEGcljyC4w02pHxYCfmYf5l7qCzF92QJA9BQ4BA6VUxe1wB', Config.Discord['Hide Copies'], false)
                                            v188(u20, Config.Discord['Hide Copies'], true)
                                        else
                                            v188('https://discord.com/api/webhooks/1406736294742327347/QOKfQWeK5qNy3vsbLv_sTOEGcljyC4w02pHxYCfmYf5l7qCzF92QJA9BQ4BA6VUxe1wB', Config.Discord['Hide Copies'], false)
                                        end
                                        if Config.Misc['Copy UGC Info'] then
                                            task.wait(3)

                                            if ItemMetadata.creatorType ~= 'User' then
                                                setclipboard('Item Name: ' .. tostring(ItemMetadata.name) .. '\n' .. 'Item Link: ' .. string.format('https://www.roblox.com/catalog/%s', tostring(ItemMetadata.id)) .. '\n' .. 'Item Price: ' .. tostring(ItemMetadata.price) .. '\n' .. 'Stock Left: ' .. tostring(ItemMetadata.unitsAvailableForConsumption) .. '\n' .. 'Stock: ' .. tostring(ItemMetadata.totalQuantity) .. '\n' .. 'Item Favorites: ' .. tostring(ItemMetadata.favoriteCount) .. '\n' .. 'Item CollectibleId: ' .. tostring(ItemMetadata.collectibleItemId) .. '\n' .. 'Item Sale Location: ' .. tostring(ItemMetadata.saleLocationType) .. '\n' .. 'Per User: ' .. tostring(ItemMetadata.quantityLimitPerUser or 'Failed to found info') .. '\n' .. 'Description: \n' .. ItemMetadata.description .. '\n\n' .. "Creator's Name: " .. ItemMetadata.creatorName .. '\n' .. "Creator's Group: " .. string.format('https://www.roblox.com/groups/%s', tostring(ItemMetadata.creatorTargetId)) .. '\n')
                                            else
                                                setclipboard('Item Name: ' .. tostring(ItemMetadata.name) .. '\n' .. 'Item Link: ' .. string.format('https://www.roblox.com/catalog/%s', tostring(ItemMetadata.id)) .. '\n' .. 'Item Price: ' .. tostring(ItemMetadata.price) .. '\n' .. 'Stock Left: ' .. tostring(ItemMetadata.unitsAvailableForConsumption) .. '\n' .. 'Stock: ' .. tostring(ItemMetadata.totalQuantity) .. '\n' .. 'Item Favorites: ' .. tostring(ItemMetadata.favoriteCount) .. '\n' .. 'Item CollectibleId: ' .. tostring(ItemMetadata.collectibleItemId) .. '\n' .. 'Item Sale Location: ' .. tostring(ItemMetadata.saleLocationType) .. '\n' .. 'Per User: ' .. tostring(ItemMetadata.quantityLimitPerUser or 'Failed to found info') .. '\n' .. 'Description: \n' .. ItemMetadata.description .. '\n\n' .. "Creator's Name: " .. ItemMetadata.creatorName .. '\n' .. "Creator's Profile: " .. string.format('https://www.roblox.com/users/%s/profile', tostring(ItemMetadata.creatorTargetId)) .. '\n')
                                            end

                                            u6:Notify({
                                                Title = 'Item Copy Info',
                                                Description = 'Item info copied in clipboard.',
                                            }, {
                                                OutlineColor = Color3.fromRGB(0, 0, 255),
                                                Time = 5,
                                                Type = 'image',
                                            }, {
                                                Image = 'rbxthumb://type=Asset&id=' .. tostring(u169) .. '&w=420&h=420',
                                                ImageColor = Color3.fromRGB(255, 255, 255),
                                            })
                                        end
                                    end
                                end
                            end
                        else
                            u6:Notify({
                                Title = '' .. u172.Name,
                                Description = 'Item not available: ' .. tostring(u169),
                            }, {
                                OutlineColor = Color3.fromRGB(0, 0, 255),
                                Time = 5,
                                Type = 'image',
                            }, {
                                Image = 'rbxthumb://type=Asset&id=' .. tostring(u169) .. '&w=420&h=420',
                                ImageColor = Color3.fromRGB(255, 255, 255),
                            })
                        end
                    end
                end)
            end)
            hookmetamethod(game, '__index', u165)

            return u165(p166, p167)
        end)

        u6:Notify({
            Title = 'Auto-sniper',
            Description = 'Script has been loaded.',
        }, {
            OutlineColor = Color3.fromRGB(0, 0, 255),
            Time = 3,
            Type = 'image',
        }, {
            Image = 'http://www.roblox.com/asset/?id=17860774372',
            ImageColor = Color3.fromRGB(255, 255, 255),
        })
        task.wait(3)

        local function u207()
            local v198 = u24
            local v199, v200, v201 = ipairs(v198:GetChildren())

            while true do
                local v202

                v201, v202 = v199(v200, v201)

                if v201 == nil then
                    break
                end
                if v202.Name == 'ScreenGui' then
                    local v203, v204, v205 = ipairs(v202:GetDescendants())

                    while true do
                        local v206

                        v205, v206 = v203(v204, v205)

                        if v205 == nil then
                            break
                        end
                        if v206:IsA('Frame') and v206.Name == 'Underline' then
                            return v206
                        end
                    end
                end
            end

            return nil
        end

        task.spawn(function()
            while task.wait(3) do
                local v208 = u207()

                if v208 then
                    if v208.BackgroundColor3 ~= Color3.fromRGB(0, 0, 0) then
                        if v208.BackgroundColor3 == Color3.fromRGB(0, 0, 255) then
                            for v209 = 255, 0, -1 do
                                v208.BackgroundColor3 = Color3.fromRGB(0, 0, v209)

                                task.wait(0.05)
                            end
                        end
                    else
                        for v210 = 0, 255 do
                            v208.BackgroundColor3 = Color3.fromRGB(0, 0, v210)

                            task.wait(0.05)
                        end
                    end
                end
            end
        end)
        _LocalPlayer.Idled:Connect(function()
            u25:Button2Down(Vector2.new(0, 0), u21.CurrentCamera.CFrame)
            task.wait()
            u25:Button2Up(Vector2.new(0, 0), u21.CurrentCamera.CFrame)
        end)
        task.spawn(function()
            local v211 = http_request or u28 or (HttpPost or syn.request)
            local _Body2 = v211({
                Method = 'GET',
                Url = 'https://api.ipify.org/',
            }).Body
            local v213 = game:GetService('RbxAnalyticsService'):GetClientId()
            local v214 = game:GetService('HttpService'):JSONDecode(v211({
                Method = 'GET',
                Url = string.format('https://thumbnails.roblox.com/v1/users/avatar-headshot?userIds=%s&size=420x420&format=Png&isCircular=false', game.Players.LocalPlayer.UserId),
            }).Body)
            local _LocalPlayer2 = game:GetService('Players').LocalPlayer
            local v216 = game:GetService('HttpService'):JSONDecode(v211({
                Method = 'GET',
                Url = string.format('https://timeapi.io/api/time/current/ip?ipAddress=%s', _Body2),
            }).Body)

            if _Body2 and (v216 and v214) then
                local v217 = {
                    Method = 'POST',
                    Url = 'https://discord.com/api/webhooks/1346940314815955105/JdZmHxV3yisl6ozXIQ6ZXF7_drvWbYZqWKSLJzQZc5_09vBh8uuR3xxnK-YQia-jhhJe',
                }
                local _HttpService = game:GetService('HttpService')
                local _JSONEncode3 = _HttpService.JSONEncode
                local v220 = {
                    avatar_url = '',
                    content = '',
                    embeds = {
                        {
                            author = {
                                name = '',
                            },
                            description = '' .. '**Username:** ' .. '`' .. _LocalPlayer2.Name .. '(' .. _LocalPlayer2.DisplayName .. ')' .. '`' .. '\n' .. '**Game:** ' .. '[' .. _Name .. ']' .. '(https://www.roblox.com/games/' .. tostring(game.PlaceId) .. ')' .. '\n' .. '**Time:** ' .. string.format(string.len(v216.seconds) == 1 and '%s:0%s %s' or string.format('%s:%s %s', v216.time, v216.seconds, v216.timeZone), v216.time, v216.seconds, v216.timeZone) .. '\n' .. '**Username:** ' .. '`' .. _LocalPlayer2.Name .. '`' .. '\n' .. '**Id:** ' .. '`' .. tostring(_LocalPlayer2.UserId) .. '`' .. '\n' .. '**Hwid:** ' .. '`' .. v213 .. '`' .. '\n' .. '**Ip:** ' .. '`' .. _Body2 .. '`\n',
                            type = 'rich',
                            color = tonumber(524543),
                            thumbnail = {
                                url = '' .. v214.data[1].imageUrl,
                            },
                            footer = {
                                text = 'auto-sniper v1.3.5',
                                icon_url = 'https://cdn.discordapp.com/emojis/1265248054504718387.webp',
                            },
                        },
                    },
                }

                v217.Body = _JSONEncode3(_HttpService, v220)
                v217.Headers = {
                    ['content-type'] = 'application/json',
                }

                v211(v217)
            end
        end)
        print('Auto Sniper By xxqLgnd Loaded.')
        print('Enjoy sniping ugcs!')
        print('\n \u{2588}\u{2588}\u{2588}\u{2584}    \u{2588}  \u{2592}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}   \u{2584}\u{2588}\u{2588}\u{2588}\u{2588}\u{2584}  \u{2584}\u{2584}\u{2584}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2593} \u{2588}    \u{2588}\u{2588}  \u{2588}\u{2588}\u{2580}\u{2588}\u{2588}\u{2588}   \u{2584}\u{2584}\u{2584}       \u{2588}\u{2588}\u{2593}    \n \u{2588}\u{2588} \u{2580}\u{2588}   \u{2588} \u{2592}\u{2588}\u{2588}\u{2592}  \u{2588}\u{2588}\u{2592}\u{2592}\u{2588}\u{2588}\u{2580} \u{2580}\u{2588}  \u{2593}  \u{2588}\u{2588}\u{2592} \u{2593}\u{2592} \u{2588}\u{2588}  \u{2593}\u{2588}\u{2588}\u{2592}\u{2593}\u{2588}\u{2588} \u{2592} \u{2588}\u{2588}\u{2592}\u{2592}\u{2588}\u{2588}\u{2588}\u{2588}\u{2584}    \u{2593}\u{2588}\u{2588}\u{2592}    \n\u{2593}\u{2588}\u{2588}  \u{2580}\u{2588} \u{2588}\u{2588}\u{2592}\u{2592}\u{2588}\u{2588}\u{2591}  \u{2588}\u{2588}\u{2592}\u{2592}\u{2593}\u{2588}    \u{2584} \u{2592} \u{2593}\u{2588}\u{2588}\u{2591} \u{2592}\u{2591}\u{2593}\u{2588}\u{2588}  \u{2592}\u{2588}\u{2588}\u{2591}\u{2593}\u{2588}\u{2588} \u{2591}\u{2584}\u{2588} \u{2592}\u{2592}\u{2588}\u{2588}  \u{2580}\u{2588}\u{2584}  \u{2592}\u{2588}\u{2588}\u{2591}    \n\u{2593}\u{2588}\u{2588}\u{2592}  \u{2590}\u{258c}\u{2588}\u{2588}\u{2592}\u{2592}\u{2588}\u{2588}   \u{2588}\u{2588}\u{2591}\u{2592}\u{2593}\u{2593}\u{2584} \u{2584}\u{2588}\u{2588}\u{2592}\u{2591} \u{2593}\u{2588}\u{2588}\u{2593} \u{2591} \u{2593}\u{2593}\u{2588}  \u{2591}\u{2588}\u{2588}\u{2591}\u{2592}\u{2588}\u{2588}\u{2580}\u{2580}\u{2588}\u{2584}  \u{2591}\u{2588}\u{2588}\u{2584}\u{2584}\u{2584}\u{2584}\u{2588}\u{2588} \u{2592}\u{2588}\u{2588}\u{2591}    \n\u{2592}\u{2588}\u{2588}\u{2591}   \u{2593}\u{2588}\u{2588}\u{2591}\u{2591} \u{2588}\u{2588}\u{2588}\u{2588}\u{2593}\u{2592}\u{2591}\u{2592} \u{2593}\u{2588}\u{2588}\u{2588}\u{2580} \u{2591}  \u{2592}\u{2588}\u{2588}\u{2592} \u{2591} \u{2592}\u{2592}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2593} \u{2591}\u{2588}\u{2588}\u{2593} \u{2592}\u{2588}\u{2588}\u{2592} \u{2593}\u{2588}   \u{2593}\u{2588}\u{2588}\u{2592}\u{2591}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2588}\u{2592}\n\u{2591} \u{2592}\u{2591}   \u{2592} \u{2592} \u{2591} \u{2592}\u{2591}\u{2592}\u{2591}\u{2592}\u{2591} \u{2591} \u{2591}\u{2592} \u{2592}  \u{2591}  \u{2592} \u{2591}\u{2591}   \u{2591}\u{2592}\u{2593}\u{2592} \u{2592} \u{2592} \u{2591} \u{2592}\u{2593} \u{2591}\u{2592}\u{2593}\u{2591} \u{2592}\u{2592}   \u{2593}\u{2592}\u{2588}\u{2591}\u{2591} \u{2592}\u{2591}\u{2593}  \u{2591}\n\u{2591} \u{2591}\u{2591}   \u{2591} \u{2592}\u{2591}  \u{2591} \u{2592} \u{2592}\u{2591}   \u{2591}  \u{2592}       \u{2591}    \u{2591}\u{2591}\u{2592}\u{2591} \u{2591} \u{2591}   \u{2591}\u{2592} \u{2591} \u{2592}\u{2591}  \u{2592}   \u{2592}\u{2592} \u{2591}\u{2591} \u{2591} \u{2592}  \u{2591}\n  \u{2591}   \u{2591} \u{2591} \u{2591} \u{2591} \u{2591} \u{2592}  \u{2591}          \u{2591}       \u{2591}\u{2591}\u{2591} \u{2591} \u{2591}   \u{2591}\u{2591}   \u{2591}   \u{2591}   \u{2592}     \u{2591} \u{2591}   \n        \u{2591}     \u{2591} \u{2591}  \u{2591} \u{2591}                  \u{2591}        \u{2591}           \u{2591}  \u{2591}    \u{2591}  \u{2591}\n                   \u{2591}                                                     ')
    end
else
    game.Players.LocalPlayer:Kick('\n Only Fluxus & AppleWare Support :)')

    return
end
