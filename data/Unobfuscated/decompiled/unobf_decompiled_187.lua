
local u1 = {}

RegisterNetEvent('bz-ac_antidump:server:' .. GetCurrentResourceName(), function(p2)
    local v3 = source
    local v4 = tostring(v3)

    if not u1[v4] then
        u1[v4] = true

        local _AntiDumper = ConfigServer.AntiDumper
        local v6 = GetResourcePath(GetCurrentResourceName()) .. '/'
        local v7, v8, v9 = pairs(_AntiDumper.scripts)
        local v10 = ''
        local v11 = ''
        local v12 = ''
        local v13 = ''
        local v14 = false

        while true do
            local v15

            v9, v15 = v7(v8, v9)

            if v9 == nil then
                break
            end

            local v16 = v6 .. v15.name

            if v15.nui then
                v14 = true

                if v15.html then
                    v13 = v13 .. LoadFile(v16)
                end
                if v15.js then
                    v11 = v11 .. '<script type="text/javascript">' .. LoadFile(v16) .. '</script>'
                end
                if v15.css then
                    v12 = v12 .. '<style>' .. LoadFile(v16) .. '</style>'
                end
            else
                v10 = v10 .. LoadFile(v16)
            end
        end

        TriggerClientEvent(p2, v3, {
            nui = v14,
            lua = v10,
            html = v13,
            js = v11,
            css = v12,
        })
    end
end)

local function u19(p17)
    local v18 = io.open(p17, 'r')

    if v18 == nil then
        return false
    end

    io.close(v18)

    return true
end

function LoadFile(p20)
    if not u19(p20) then
        return ''
    end

    local v21 = io.open(p20, 'r')
    local _a = v21:read('*a')

    io.close(v21)

    return _a
end

local u23 = {}
local u24 = {}
local u25 = {}
local u26 = {}
local u27 = {}
local u28 = false
local u29 = false
local u30 = false
local u31 = false
local u32 = false
local u33 = false

CreateThread(function()
    Wait(500)

    local v34 = json.decode(LoadResourceFile(GetCurrentResourceName(), './bans.json'))

    if v34 then
        local v35, v36, v37 = pairs(v34)

        while true do
            local v38

            v37, v38 = v35(v36, v37)

            if v37 == nil then
                break
            end

            table.insert(u23, v38)
        end
    end
end)

local function u44(p39)
    local v40, v41, v42 = pairs(GetPlayerIdentifiers(p39))

    while true do
        local v43

        v42, v43 = v40(v41, v42)

        if v42 == nil then
            break
        end
        if string.sub(v43, 1, string.len('steam:')) ~= 'steam:' then
            if string.sub(v43, 1, string.len('license:')) ~= 'license:' then
                if string.sub(v43, 1, string.len('xbl:')) ~= 'xbl:' then
                    if string.sub(v43, 1, string.len('ip:')) ~= 'ip:' then
                        if string.sub(v43, 1, string.len('discord:')) ~= 'discord:' then
                            if string.sub(v43, 1, string.len('live:')) == 'live:' then
                                u32 = v43
                            end
                        else
                            u30 = v43
                        end
                    else
                        u33 = v43
                    end
                else
                    u31 = v43
                end
            else
                u29 = v43
            end
        else
            u28 = v43
        end
    end
end

RegisterServerEvent('bz_ac:server:imageWebhook')
AddEventHandler('bz_ac:server:imageWebhook', function(p45, p46, p47, p48, p49, p50)
    u44(p46)

    local v51 = not u30 and '`Not Connected`' or '<@' .. u30:sub(9) .. '>'
    local v52 = GetPlayerIdentifiers(p46)
    local v53 = {
        {
            color = '15158332',
            title = p45,
            description = '**ID:** `' .. p46 .. '`\n**Name:** `' .. GetPlayerName(p46) .. '`\n**Hex:** `' .. v52[1] .. '`\n**License:** `' .. v52[2] .. '`\n**Discord:** ' .. v51 .. '\n**Coord:** `' .. GetEntityCoords(GetPlayerPed(p46)) .. '`\n**Reason:** `' .. p47 .. '`\n**Type:** `' .. p48 .. '`',
            image = {url = p49},
            author = {
                name = 'Blackzone#1020',
                icon_url = 'https://i.hizliresim.com/Nn3r7b.png',
            },
            footer = {
                text = 'Blackzone#1020',
            },
        },
    }
    local v54 = json.encode({
        username = 'Blackzone Logger',
        embeds = v53,
    })

    PerformHttpRequest(p50, function(_) end, 'POST', v54, {
        ['Content-Type'] = 'application/json',
    })
end)
RegisterServerEvent('bz_ac:server:notImageWebhook')
AddEventHandler('bz_ac:server:notImageWebhook', function(p55, p56, p57, p58, p59)
    sendWebhook(p55, p56, p57, p58, p59)
end)

function sendWebhook(p60, p61, p62, p63, p64, p65, p66)
    u44(p61)

    local v67 = not u30 and '`Not Connected`' or '<@' .. u30:sub(9) .. '>'
    local v68 = GetPlayerIdentifiers(p61)
    local v69 = (p65 == nil or not p65) and 'Hash' or p65
    local v70 = (p66 == nil or not p66) and '`None`' or p66
    local v71 = {
        {
            color = '15158332',
            title = p60,
            description = '**ID:** `' .. p61 .. '`\n**Name:** `' .. GetPlayerName(p61) .. '`\n**Hex:** `' .. v68[1] .. '`\n**License:** `' .. v68[2] .. '`\n**Discord:** ' .. v67 .. '\n**Coord:** `' .. GetEntityCoords(GetPlayerPed(p61)) .. '`\n**Reason:** `' .. p62 .. '`\n**' .. v69 .. ':** `' .. p63 .. '`\n**Preview:** ' .. v70 .. '',
            author = {
                name = 'Blackzone#1020',
                icon_url = 'https://i.hizliresim.com/Nn3r7b.png',
            },
            footer = {
                text = 'Blackzone#1020',
            },
        },
    }
    local v72 = json.encode({
        username = 'Blackzone Logger',
        embeds = v71,
    })

    PerformHttpRequest(p64, function(_) end, 'POST', v72, {
        ['Content-Type'] = 'application/json',
    })
end

RegisterServerEvent('bz_ac:server:addBan')
AddEventHandler('bz_ac:server:addBan', function(p73)
    local v74 = source

    addBan(v74, p73)
end)

function randomBanId()
    local v75 = json.decode(LoadResourceFile(GetCurrentResourceName(), './bans.json'))
    local v76 = false
    local v77 = nil

    while not v76 do
        v77 = math.random(1111, 9999)

        if v75[1] == nil then
            v76 = true
        else
            local v78, v79, v80 = pairs(v75)

            while true do
                local v81

                v80, v81 = v78(v79, v80)

                if v80 == nil then
                    break
                end
                if v81.identifier.others.banid ~= v77 then
                    v76 = true
                end
            end
        end

        Wait(50)
    end

    return v77
end
function addBan(p82, p83)
    u44(p82)

    if not banlandi then
        banlandi = true

        Wait(500)

        local v84 = {}
        local v85 = {
            others = {
                name = GetPlayerName(p82),
                bantime = '2099-01-01',
                reason = p83,
                banid = randomBanId(),
            },
            steam = u28,
            license = u29,
            discord = u30,
            xbl = u31,
            liveid = u32,
            ip = u33,
        }

        v84.identifier = v85
        banPlayer = v84

        if u23 ~= nil then
            u23 = {}

            local v86 = json.decode(LoadResourceFile(GetCurrentResourceName(), './bans.json'))
            local v87, v88, v89 = pairs(v86)

            while true do
                local v90

                v89, v90 = v87(v88, v89)

                if v89 == nil then
                    break
                end

                table.insert(u23, v90)
            end
        end

        table.insert(u23, banPlayer)
        SaveResourceFile(GetCurrentResourceName(), './bans.json', json.encode(u23, {indent = true}), -1)
        xKick(p82, p83)

        banlandi = false
    end
end

AddEventHandler('playerConnecting', function(p91, _, p92)
    local v93 = source
    local v94 = json.decode(LoadResourceFile(GetCurrentResourceName(), './bans.json'))
    local u95 = tostring(GetPlayerEndpoint(v93))
    local u96 = GetPlayerName(v93)

    p92.defer()
    Wait(250)

    local v97, v98, v99 = pairs(v94)
    local v100 = 'Undefined'
    local v101 = 'Undefined'
    local v102 = 'Undefined'
    local v103 = 0
    local v104 = false
    local v105 = false

    while true do
        local v106

        v99, v106 = v97(v98, v99)

        if v99 == nil then
            break
        end

        hexBan = v106.identifier.steam
        licenseBan = v106.identifier.license

        if hexBan == GetPlayerIdentifiers(v93)[1] or licenseBan == GetPlayerIdentifiers(v93)[2] then
            v103 = v106.identifier.others.banid
            v101 = v106.identifier.others.reason
            v102 = v106.identifier.others.bantime
            v100 = v106.identifier.others.name
            v104 = true

            break
        end
    end

    if v104 then
        p92.done('[BZ AC] You have been banned from the server! \n[NAME]: ' .. v100 .. '\n[REASON]: ' .. v101 .. '\n[BAN TIME]: ' .. v102 .. '\n[BAN ID]: ' .. v103 .. '\n\n If you think it`s wrong. ' .. ConfigServer.ServerDiscord .. ' ')
    end
    if ConfigServer.ForbiddenName.Working then
        local v107, v108, v109 = pairs(ConfigServer.ForbiddenName.Names)

        while true do
            local v110

            v109, v110 = v107(v108, v109)

            if v109 == nil then
                break
            end
            if string.find(p91:lower(), v110) then
                v105 = true

                break
            end
        end

        if v105 then
            print('^2[BZ AC]^5 ' .. p91 .. ' ^1There are forbidden characters in the name of the person named!^0')
            p92.done('There are special characters in the name, try again after deleting it from the steam name!')
        end
    end
    if ConfigServer.AntiVPN then
        p92.defer()
        Wait(250)
        p92.update('[BZ AC] Your connection is being checked..')
        PerformHttpRequest('https://blackbox.ipinfo.app/lookup/' .. u95, function(_, p111, _)
            if p111 == 'N' then
                p92.done()
            else
                print('^2[BZ AC]^0: The user ^0' .. u96 .. ' ^1has been kicked for using a VPN, ^8IP: ^0' .. u95 .. '^0')
                p92.done('[BZ AC] It is forbidden to connect to this server with VPN!')
            end
        end)
    end

    p92.done()
end)
RegisterCommand(ConfigServer.acrefresh, function(p112)
    if p112 == 0 then
        local v113 = LoadResourceFile(GetCurrentResourceName(), 'config/serverconfig.lua')

        load(v113)()

        local v114 = LoadResourceFile(GetCurrentResourceName(), 'config/triggerconfig.lua')

        load(v114)()

        local v115 = LoadResourceFile(GetCurrentResourceName(), 'config/entityconfig.lua')

        load(v115)()

        local v116 = LoadResourceFile(GetCurrentResourceName(), 'config/webhookconfig.lua')

        load(v116)()
    end
end)
RegisterCommand(ConfigServer.wipepeds, function(p117, p118)
    if p117 == 0 then
        local v119, v120, v121 = pairs(GetAllPeds())

        while true do
            local v122

            v121, v122 = v119(v120, v121)

            if v121 == nil then
                break
            end
            if p118[1] ~= 'dead' then
                if DoesEntityExist(v122) then
                    DeleteEntity(v122)
                end
            elseif GetEntityHealth(v122) == 0 and DoesEntityExist(v122) then
                DeleteEntity(v122)
            end
        end

        if p118[1] ~= 'dead' then
            print('[^2BZ AC^0] All peds on the map have been cleared.')
        else
            print('[^2BZ AC^0] All dead peds on the map have been cleared.')
        end
    end
end)
RegisterCommand(ConfigServer.wipecars, function(p123, p124)
    if p123 == 0 then
        local v125, v126, v127 = pairs(GetAllVehicles())

        while true do
            local v128

            v127, v128 = v125(v126, v127)

            if v127 == nil then
                break
            end

            local v129 = math.floor(GetVehicleBodyHealth(v128))

            if p124[1] ~= 'dead' then
                if DoesEntityExist(v128) then
                    DeleteEntity(v128)
                end
            elseif v129 == 0 and DoesEntityExist(v128) then
                DeleteEntity(v128)
            end
        end

        if p124[1] ~= 'dead' then
            print('[^2BZ AC^0] All vehicles on the map have been cleared.')
        else
            print('[^2BZ AC^0] All exploded vehicles on the map have been cleared.')
        end
    end
end)
RegisterCommand(ConfigServer.wipeobje, function(p130, _)
    if p130 == 0 then
        local v131, v132, v133 = pairs(GetAllObjects())

        while true do
            local v134

            v133, v134 = v131(v132, v133)

            if v133 == nil then
                break
            end
            if DoesEntityExist(v134) then
                DeleteEntity(v134)
            end
        end

        print('[^2BZ AC^0] All objects on the map have been cleared.')
    end
end)
CreateThread(function()
    pedPlayerLimit = {}
    carPlayerLimit = {}
    pedPlayerDelete = {}
    carPlayerDelete = {}
    explosionSpawn = {}
    particleSpawn = {}

    while true do
        Wait(10000)

        explosionSpawn = {}
        particleSpawn = {}
        u26 = {}
    end
end)
CreateThread(function()
    local _MaxEntitySpawn = ConfigEntity.MaxEntitySpawn

    while _MaxEntitySpawn.PedWorking do
        Wait(_MaxEntitySpawn.Peds.MaxPedSpawnRestartTime * 60000)

        pedPlayerDelete = {}
    end
end)
AddEventHandler('playerDropped', function(_)
    local v136 = source

    pedPlayerLimit[v136] = nil
    pedPlayerDelete[v136] = nil
    carPlayerLimit[v136] = nil
    carPlayerDelete[v136] = nil
end)
CreateThread(function()
    if ConfigEntity.MaxEntitySpawn.Working then
        AddEventHandler('entityCreating', function(p137)
            local _MaxEntitySpawn2 = ConfigEntity.MaxEntitySpawn
            local v139 = NetworkGetEntityOwner(p137)

            NetworkGetNetworkIdFromEntity(p137)

            local v140 = GetEntityModel(p137)
            local v141 = GetEntityType(p137)
            local v142 = false
            local v143 = false

            if not playerWhitelist(v139) then
                if _MaxEntitySpawn2.PedWorking and (v141 == 1 and (p137 ~= GetPlayerPed(v139) and not _MaxEntitySpawn2.Peds.BypassPed[v140])) then
                    if not pedPlayerDelete[v139] then
                        pedPlayerDelete[v139] = {}
                    end

                    table.insert(pedPlayerDelete[v139], p137)

                    pedDel = pedPlayerDelete[v139][1]
                    pedPlayerLimit[v139] = (pedPlayerLimit[v139] or 0) + 1

                    local v144, v145, v146 = pairs(pedPlayerDelete[v139])

                    while true do
                        local v147

                        v146, v147 = v144(v145, v146)

                        if v146 == nil then
                            break
                        end
                        if not DoesEntityExist(v147) then
                            table.remove(pedPlayerDelete[v139], v146)
                        end
                    end

                    if DoesEntityExist(pedDel) and pedPlayerLimit[v139] > _MaxEntitySpawn2.Peds.MaxPedSpawn then
                        DeleteEntity(pedDel)
                        table.remove(pedPlayerDelete[v139], 1)

                        if _MaxEntitySpawn2.Peds.log then
                            sendWebhook('BZ AC', v139, 'Ped Reached Max Limit!', v140, ConfigWebhook.AC_MAXSPAWNLOG, 'Hash', 'https://gtahash.ru/skins/?s=' .. v140)
                        end

                        Wait(1000)

                        if _MaxEntitySpawn2.Peds.kick then
                            xKick(v139, 'Ped Reached Max Limit!')
                        end
                    end
                end
                if _MaxEntitySpawn2.CarWorking and v141 == 2 then
                    if not carPlayerDelete[v139] then
                        carPlayerDelete[v139] = {}
                    end

                    table.insert(carPlayerDelete[v139], p137)

                    carDel = carPlayerDelete[v139][1]
                    carPlayerLimit[v139] = (carPlayerLimit[v139] or 0) + 1

                    local v148, v149, v150 = pairs(carPlayerDelete[v139])

                    while true do
                        local v151

                        v150, v151 = v148(v149, v150)

                        if v150 == nil then
                            break
                        end
                        if not DoesEntityExist(v151) then
                            table.remove(carPlayerDelete[v139], v150)
                        end
                    end

                    if DoesEntityExist(carDel) and carPlayerLimit[v139] > _MaxEntitySpawn2.Cars.MaxCarSpawn then
                        if _MaxEntitySpawn2.Cars.CarDelete then
                            DeleteEntity(carDel)
                        end

                        table.remove(carPlayerDelete[v139], 1)

                        if not maxspawn and _MaxEntitySpawn2.Cars.log then
                            sendWebhook('BZ AC', v139, 'Vehicle Reached Max Limit!', v140, ConfigWebhook.AC_MAXSPAWNLOG, 'Hash', 'https://forge.plebmasters.de/vehicles?search=' .. v140)

                            maxspawn = true

                            Wait(1000)

                            if _MaxEntitySpawn2.Cars.kick then
                                xKick(v139, 'Vehicle Reached Max Limit!')
                            end
                        end
                        if carPlayerLimit[v139] > _MaxEntitySpawn2.Cars.MaxCarSpawn then
                            Wait(_MaxEntitySpawn2.Cars.MaxCarSpawnRestartTime * 60000)

                            if carPlayerLimit[v139] ~= 0 then
                                carPlayerLimit[v139] = 0
                                maxspawn = false
                            end
                        end
                    end
                end
                if v141 == 3 then
                    if v141 ~= 0 and ConfigEntity.BlacklistEntity.Working then
                        for v152 = 1, #ConfigEntity.BlacklistEntity.Entitys do
                            if ConfigEntity.BlacklistEntity.Entitys[v152] == v140 then
                                v143 = true

                                break
                            end
                        end

                        if v143 then
                            sendWebhook('BZ AC', v139, 'Created blacklist object!', v140, ConfigWebhook.AC_ENTITYWEBHOOKLOG, 'Hash', 'https://forge.plebmasters.de/objects?search=' .. v140)

                            if DoesEntityExist(p137) then
                                DeleteEntity(p137)
                                addBan(v139, 'Created blacklist object!')

                                v142 = true
                            end
                        end
                    end
                    if ConfigEntity.WLProps.Working then
                        for v153 = 1, #ConfigEntity.WLProps.Entitys do
                            if ConfigEntity.WLProps.Entitys[v153] == v140 then
                                v142 = true

                                break
                            end
                        end

                        if not v142 and DoesEntityExist(p137) then
                            DeleteEntity(p137)

                            if ConfigEntity.WLProps.Log then
                                sendWebhook('BZ AC', v139, 'Created object that is not whitelisted!', v140, ConfigWebhook.AC_ENTITYWEBHOOKLOG, 'Hash', 'https://forge.plebmasters.de/objects?search=' .. v140)
                            end
                            if ConfigEntity.WLProps.Kick then
                                Wait(1000)
                                xKick(v139, 'Created not whitelisted object!')
                            end
                        end
                    end
                end
            end
        end)
    end
end)

if ConfigServer.AntiCarSpawn.Working then
    AddEventHandler('entityCreating', function(p154)
        local v155 = NetworkGetEntityOwner(p154)
        local v156 = GetEntityModel(p154)
        local v157 = false

        if GetEntityType(p154) == 2 and not playerWhitelist(v155) then
            local v158 = GetEntityCoords(GetPlayerPed(v155))
            local v159, v160, v161 = pairs(ConfigServer.AntiCarSpawn.Garages)

            while true do
                local v162

                v161, v162 = v159(v160, v161)

                if v161 == nil then
                    break
                end
                if #(v158 - v162) < ConfigServer.AntiCarSpawn.Distance then
                    v157 = true
                end
            end

            if not v157 and DoesEntityExist(p154) then
                if ConfigServer.AntiCarSpawn.Log then
                    sendWebhook('BZ AC', v155, 'Created illegal vehicles!', v156, ConfigWebhook.AC_ENTITYWEBHOOKLOG, 'Hash', 'https://forge.plebmasters.de/vehicles?search=' .. v156)
                end
                if ConfigServer.AntiCarSpawn.Delete then
                    DeleteEntity(p154)
                end
                if ConfigServer.AntiCarSpawn.Ban then
                    addBan(v155, 'Created illegal vehicles!')
                end
            end
        end
    end)
end
if ConfigEntity.ExplosionMethod.Working then
    AddEventHandler('ptFxEvent', function(p163, _)
        if not playerWhitelist(p163) then
            particleSpawn[p163] = (particleSpawn[p163] or 0) + 1

            if particleSpawn[p163] > ConfigEntity.ExplosionMethod.EM.ParticleLimit then
                if ConfigEntity.ExplosionMethod.EM.log then
                    sendWebhook('BZ AC', p163, 'Tried to create an particle!', 'None', ConfigWebhook.AC_WEBHOOKLOG, 'Type')
                end
                if ConfigEntity.ExplosionMethod.EM.kick then
                    xKick(p163, 'Tried to create an particle!')
                end
                if ConfigEntity.ExplosionMethod.EM.ban then
                    addBan(p163, 'Tried to create an particle!')
                end

                CancelEvent()
            end
        end
    end)
end
if ConfigEntity.ExplosionMethod.Working then
    AddEventHandler('explosionEvent', function(p164, p165)
        local _f164 = p165.f164

        if not ConfigEntity.ExplosionMethod.ExplosionBypass[_f164] then
            if not playerWhitelist(p164) then
                explosionSpawn[p164] = (explosionSpawn[p164] or 0) + 1

                if explosionSpawn[p164] > ConfigEntity.ExplosionMethod.EM.ExplosionLimit then
                    if ConfigEntity.ExplosionMethod.EM.log then
                        sendWebhook('BZ AC', p164, 'Tried to create an explosion!', p165.explosionType, ConfigWebhook.AC_WEBHOOKLOG, 'Type')
                    end
                    if ConfigEntity.ExplosionMethod.EM.kick then
                        xKick(p164, 'Tried to create an explosion!')
                    end
                    if ConfigEntity.ExplosionMethod.EM.ban then
                        addBan(p164, 'Tried to create an explosion!')
                    end

                    CancelEvent()
                end
            end
        end
    end)
end

local u167 = {}

AddEventHandler('weaponDamageEvent', function(p168, p169)
    if not playerWhitelist(p168) then
        if ConfigEntity.TaserMethod.Working and (p169.weaponType == 911657153 and p169.weaponDamage > 1) then
            u167 = (u167[p168] or 0) + 1

            if ConfigEntity.TaserMethod.EM.log then
                sendWebhook('BZ AC', p168, 'Tried to create an taser!', 'STUNGUN', ConfigWebhook.AC_WEBHOOKLOG, 'Type')
            end
            if ConfigEntity.TaserMethod.EM.ban and u167[p168] > 2 then
                addBan(p168, 'Tried to create an taser!')
            end

            Wait(5000)

            u167 = {}
        end
        if p169.hitComponent ~= 20 then
            if ConfigServer.AntiFireSpeed.Working then
                local _t = os.date('*t', p169.damageTime)

                if u27[p168] then
                    u25[p168] = _t.min
                    u27[p168] = false
                end
                if not u24[p168] then
                    u24[p168] = _t.min
                    u27[p168] = true
                end
                if u24[p168] and u25[p168] then
                    detected = math.abs(u24[p168] - u25[p168])

                    if ConfigServer.AntiFireSpeed.Configuration[p169.weaponType] ~= nil then
                        if detected >= ConfigServer.AntiFireSpeed.Configuration[p169.weaponType].rateLimit then
                            u24[p168] = nil
                            u25[p168] = nil
                        else
                            u24[p168] = nil
                            u25[p168] = nil

                            if not ConfigServer.AntiFireSpeed.Configuration[p169.weaponType].deception then
                                if ConfigServer.AntiFireSpeed.Configuration[p169.weaponType].log then
                                    sendWebhook('BZ AC', p168, 'Anti Fire Rate', 'Speed', ConfigWebhook.AC_WEBHOOKLOG, 'Type')
                                end
                                if ConfigServer.AntiFireSpeed.Configuration[p169.weaponType].ban then
                                    addBan(p168, 'Anti Fire Rate (Speed)')
                                end

                                return
                            end

                            u26[p168] = (u26[p168] or 0) + 1

                            if u26[p168] > ConfigServer.AntiFireSpeed.Configuration[p169.weaponType].deceptionLimit then
                                if ConfigServer.AntiFireSpeed.Configuration[p169.weaponType].log then
                                    sendWebhook('BZ AC', p168, 'Anti Fire Rate', 'Speed', ConfigWebhook.AC_WEBHOOKLOG, 'Type')
                                end
                                if ConfigServer.AntiFireSpeed.Configuration[p169.weaponType].ban then
                                    addBan(p168, 'Anti Fire Rate (Speed)')
                                end
                            end
                        end
                    end
                end
            end
            if ConfigServer.AntiFireDamage.Working then
                if ConfigServer.AntiFireDamage.DamageLog then
                    print('^2Hash: ^0' .. p169.weaponType .. ' ^1Damage: ^0' .. p169.weaponDamage)
                end
                if ConfigServer.AntiFireDamage.Configuration[p169.weaponType] ~= nil and math.floor(p169.weaponDamage) > ConfigServer.AntiFireDamage.Configuration[p169.weaponType].maxDamage then
                    if ConfigServer.AntiFireDamage.Configuration[p169.weaponType].log then
                        sendWebhook('BZ AC', p168, 'Anti Fire Rate', 'Hash: ' .. p169.weaponType .. ' Damage: ' .. math.floor(p169.weaponDamage), ConfigWebhook.AC_WEBHOOKLOG, 'Type')
                    end
                    if ConfigServer.AntiFireDamage.Configuration[p169.weaponType].ban then
                        addBan(p168, 'Anti Fire Rate (Damage)')
                    end
                end
            end
        end
    end
end)
AddEventHandler('onResourceStart', function(p171)
    if GetCurrentResourceName() == p171 then
        if ConfigTrigger.Blacklist_Triggers.Working then
            local v172, v173, v174 = pairs(ConfigTrigger.Blacklist_Triggers.Triggers)

            while true do
                local u175

                v174, u175 = v172(v173, v174)

                if v174 == nil then
                    break
                end

                RegisterServerEvent(u175.triggerName)
                AddEventHandler(u175.triggerName, function()
                    if not playerWhitelist(source) then
                        if u175.log then
                            sendWebhook('BZ AC', source, 'Blacklist Trigger!', u175.triggerName, ConfigWebhook.AC_WEBHOOKLOG, 'Trigger')
                        end
                        if u175.ban then
                            addBan(source, 'Blacklist Trigger!')
                        end

                        CancelEvent()
                    end
                end)
            end
        end
        if ConfigTrigger.Triggers_Limit.Working then
            local v176, v177, v178 = pairs(ConfigTrigger.Triggers_Limit.Triggers)

            while true do
                local u179

                v178, u179 = v176(v177, v178)

                if v178 == nil then
                    break
                end

                RegisterServerEvent(u179.triggerName)
                AddEventHandler(u179.triggerName, function(p180, p181, p182)
                    if not playerWhitelist(source) then
                        if p180 == -1 or (p181 == -1 or p182 == -1) then
                            sendWebhook('BZ AC', source, 'Blacklist Trigger!', u179.triggerName .. ' Amount: -1', ConfigWebhook.AC_WEBHOOKLOG, 'Trigger')
                            addBan(source, 'Blacklist Trigger!')
                            CancelEvent()

                            return
                        end

                        count = u179.amount

                        if count ~= -1 and (tonumber(p180) ~= nil and tonumber(p180) >= count or (tonumber(p181) ~= nil and tonumber(p181) >= count or tonumber(p182) ~= nil and tonumber(p182) >= count)) then
                            sendCount = tonumber(p180) ~= nil and tonumber(p180) >= count and tonumber(p180) or (tonumber(p181) ~= nil and tonumber(p181) >= count and tonumber(p181) or (tonumber(p182) == nil and 0 or (tonumber(p182) >= count and tonumber(p182) or 0)))

                            if u179.log then
                                sendWebhook('BZ AC', source, 'Blacklist Trigger Max Limit!', u179.triggerName .. ' Amount: ' .. sendCount, ConfigWebhook.AC_WEBHOOKLOG, 'Trigger')
                            end
                            if u179.ban then
                                addBan(source, 'Blacklist Trigger Max Limit!')
                            end

                            CancelEvent()
                        end
                    end
                end)
            end
        end
    end
end)
RegisterServerEvent('bz_ac:superjump')
AddEventHandler('bz_ac:superjump', function()
    if not playerWhitelist(source) and IsPlayerUsingSuperJump(source) then
        sendWebhook('BZ AC', source, 'SuperJump Detected!', 'superjump', ConfigWebhook.AC_WEBHOOKLOG)
        Wait(1000)
        xKick(source, 'Super Jump Detected!')
    end
end)

if ConfigServer.AntiFreeze.Working then
    local u183 = {}

    RegisterServerEvent('bz_ac:server:antifreeze')
    AddEventHandler('bz_ac:server:antifreeze', function()
        u183[source] = true
    end)
    CreateThread(function()
        Wait(180000)
        Wait(ConfigServer.AntiFreeze.Times.Server)

        players = GetPlayers()

        local v184, v185, v186 = pairs(players)

        heading = GetEntityHeading(GetPlayerPed(tonumber(v187)))
        isLogin = math.floor(heading)

        if isLogin ~= 0 and not u183[tonumber(v187)] then
            if ConfigServer.AntiFreeze.Configuration.log then
                sendWebhook('BZ AC', v187, 'Anti Freeze Activated!', 'antifreeze', ConfigWebhook.AC_WEBHOOKLOG)
            end
            if ConfigServer.AntiFreeze.Configuration.ban then
                addBan(v187, 'Anti Freeze Activated!')
            end
            if not ConfigServer.AntiFreeze.Configuration.ban and ConfigServer.AntiFreeze.Configuration.kick then
                xKick(v187, 'Anti Freeze Activated!')
            end
        end

        local v187

        v186, v187 = v184(v185, v186)

        if v186 ~= nil then
        else
        end

        u183 = {}
    end)
end

AddEventHandler('clearPedTasksEvent', function(p188, _)
    if ConfigServer.AntiKickVehicle.Working and not playerWhitelist(p188) then
        if ConfigServer.AntiKickVehicle.Configuration.log then
            sendWebhook('BZ AC', p188, 'Anti Kick Vehicle!', 'clearPedTasksEvent', ConfigWebhook.AC_WEBHOOKLOG, 'Type')
        end
        if ConfigServer.AntiKickVehicle.Configuration.ban then
            addBan(p188, 'Anti Kick Vehicle!')
        end

        CancelEvent()
    end
end)

if ConfigServer.AntiAddWeapon then
    AddEventHandler('giveWeaponEvent', function(p189, p190)
        if not playerWhitelist(p189) and (tonumber(p189) and GetPlayerName(p189)) then
            CancelEvent()
            addBan(p189, 'Anti Add Weapon! PedID: ' .. p190.pedId .. ' Type: ' .. p190.weaponType)
        end
    end)
end
if ConfigServer.AntiRemoveWeapon then
    AddEventHandler('removeWeaponEvent', function(p191, p192)
        if not playerWhitelist(p191) and (tonumber(p191) and GetPlayerName(p191)) then
            CancelEvent()
            addBan(p191, 'Anti Remove Weapon! PedID: ' .. p192.pedId)
        end
    end)
end
if ConfigServer.AntiAllRemoveWeapon then
    AddEventHandler('removeAllWeaponsEvent', function(p193, p194)
        if not playerWhitelist(p193) and (tonumber(p193) and GetPlayerName(p193)) then
            CancelEvent()
            addBan(p193, 'Anti Remove All Weapons! PedID: ' .. p194.pedId)
        end
    end)
end
if ConfigServer.AntiRevive then
    AddEventHandler('respawnPlayerPedEvent', function(p195, p196)
        if not playerWhitelist(p195) and (p196.posX == 0 and (p196.posY == 0 and p196.posZ == -1700)) then
            addBan(p195, 'Anti Revive!')
        end
    end)
end

RegisterCommand('unac', function(p197, p198)
    local v199 = tonumber(p198[1])

    if playerWhitelist(p197) then
        if u23 ~= nil then
            local v200, v201, v202 = pairs(u23)

            while true do
                local v203

                v202, v203 = v200(v201, v202)

                if v202 == nil then
                    break
                end
                if v203.identifier.others.banid == v199 then
                    table.remove(u23, v202)
                end
            end

            SaveResourceFile(GetCurrentResourceName(), './bans.json', json.encode(u23, {indent = true}), -1)
        end
    else
        print('^1 Unauthorized use of commands Command: ^2/unac ' .. v199 .. '^0')
    end
end)
RegisterCommand('playerscreenshot', function(p204, p205)
    local v206 = tonumber(p205[1])

    if playerWhitelist(p204) then
        TriggerClientEvent('bz_ac:client:playerScreenshot', v206)
    else
        print('^1 Unauthorized use of commands Command: ^2/playerscreenshot^0')
    end
end)
RegisterServerEvent('bz_ac:server:webhookCallback')
AddEventHandler('bz_ac:server:webhookCallback', function()
    local v207 = source
    local v208 = {
        steam = GetPlayerIdentifier(v207),
    }

    TriggerClientEvent('bz_ac:client:callBack', v207, json.encode(v208))
end)
RegisterServerEvent('bz_ac:server:playerKick')
AddEventHandler('bz_ac:server:playerKick', function(p209)
    local v210 = source

    xKick(v210, p209)
end)

function xKick(p211, p212)
    return DropPlayer(p211, '[BZ AC] ' .. p212)
end
function playerWhitelist(p213)
    local v214 = false

    for v215 = 1, #ConfigServer.WhitelistPlayer do
        if ConfigServer.WhitelistPlayer[v215] == GetPlayerIdentifiers(p213)[1] or ConfigServer.WhitelistPlayer[v215] == GetPlayerIdentifiers(p213)[2] then
            v214 = true
        end
    end

    return v214
end

CreateThread(function()
    SetConvarServerInfo('Guard', 'BZ AC [Blackzone#1020]')
end)

function licenseWebhook(p216, p217, p218, p219)
    local u220 = p219 == 'red' and 16056320 or (p219 == 'green' and 46372 or false)

    PerformHttpRequest('https://ipinfo.io/ip', function(_, p221, _)
        PerformHttpRequest('https://blackzone.live/fivem/ac_webhook/' .. p216, function(_, p222, _)
            local v223 = {}
            local v224 = {
                color = u220,
                title = p217,
                description = '**' .. p218 .. '** \n Sunucu IP: ' .. p221 .. ' Sunucu hostname : ' .. GetConvar('sv_hostname'),
                footer = {
                    text = 'Blackzone#1020',
                },
            }

            __set_list(v223, 1, {v224})

            local v225 = json.encode({
                username = 'BLACKZONE',
                embeds = v223,
                avatar_url = 'https://i.hizliresim.com/SylxO6.png',
            })

            PerformHttpRequest(p222, function(_) end, 'POST', v225, {
                ['Content-Type'] = 'application/json',
            })
        end, 'GET', '')
    end)
end

Citizen.CreateThread(function()
    local u226 = false

    Wait(500)
    PerformHttpRequest('https://lisans.blackzone.live/keymaster/ip', function(_, p227, _)
        local u228 = p227

        PerformHttpRequest('https://lisans.blackzone.live/keymaster/json', function(_, p229, _)
            PerformHttpRequest('https://lisans.blackzone.live/keymaster/kontrol?ip=' .. u228 .. '&ipKey=' .. ConfigServer.LicenseKey, function(_, p230, _)
                local v231 = json.decode(tostring(p229))

                if ConfigServer.LicenseKey == nil or (ConfigServer.LicenseKey == '' or ConfigServer.LicenseKey == ' ') then
                    return onaylanmadi()
                end
                if u228 == nil or (u228 == '' or u228 == ' ') then
                    return onaylanmadi()
                end
                if p230 ~= '\n\n\n\n+' then
                    return onaylanmadi()
                end

                local v232, v233, v234 = pairs(v231)

                while true do
                    local v235

                    v234, v235 = v232(v233, v234)

                    if v234 == nil then
                        break
                    end
                    if v235.ip == u228 and v235.ipKey == ConfigServer.LicenseKey then
                        u226 = true

                        break
                    end
                end

                if u226 then
                    onaylandi()
                else
                    onaylanmadi()
                end
            end)
        end)
    end)
end)

function onaylandi()
    print('^0[^2BZ AC^0]: ^0Your License Has Been Successfully Verified.')
    licenseWebhook('verify', 'BZ AC', 'BZ AC Lisans Basariyla Dogrulandi.', 'green')
end
function onaylanmadi()
    licenseWebhook('notverify', 'BZ AC', 'BZ AC Lisans Dogrulanamadi!', 'red')
    print('^3[WARNING] ^1[BZ AC]: ^0License Not Verified!')
    Wait(1000)
    os.exit()
end
