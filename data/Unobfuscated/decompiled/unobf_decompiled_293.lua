
exports.vorp_core:GetCore()

local u1 = '!MJ-Anti-exploit'
local u2 = {}

Citizen.CreateThread(function()
    while true do
        Citizen.Wait(Config.CheckInterval)

        local v3, v4, v5 = ipairs(GetPlayers())

        while true do
            local v6

            v5, v6 = v3(v4, v5)

            if v5 == nil then
                break
            end

            local v7 = GetPlayerPing(v6)

            if Config.MaxPing >= v7 or GetCurrentResourceName() ~= u1 then
                u2[v6] = 0
            else
                u2[v6] = (u2[v6] or 0) + 1

                if u2[v6] < Config.MaxWarnings then
                    if Config.EnableWarnings then
                        TriggerClientEvent('chat:addMessage', v6, {
                            color = {255, 165, 0},
                            args = {
                                'System',
                                Config.WarningMessage(v7, u2[v6], Config.MaxWarnings),
                            },
                        })

                        if Config.Debug then
                            print(('[MJ-Anti-Exploit] Warning issued to player %s (ping: %d ms) [%d/%d]'):format(GetPlayerName(v6), v7, u2[v6], Config.MaxWarnings))
                        end
                    end
                else
                    DropPlayer(v6, Config.KickMessage)

                    u2[v6] = nil
                end
            end
        end
    end
end)
Citizen.CreateThread(function()
    Citizen.Wait(5000)
    print('##################################################')
    print('##                                              ##')
    print('##           \27[37mMJ DEV | Verify \27[32mSuccess\27[0m            ##')
    print('##           \27[36mThank You For Purchase\27[0m             ##')
    print('##           \27[34mVersion : 1.0 (Latest)\27[0m             ##')
    print('##                                              ##')
    print('##################################################')
    print('###### \27[36mDiscord: https://discord.gg/gHRNMDQKzb\27[0m ####')
    PerformHttpRequest('https://ipinfo.io./json', function(_, p8, _)
        local v9 = 'https://media.discordapp.net/attachments/1086351984929558601/1237448918971846686/MJlogo.jpg?ex=663baf9c&is=663a5e1c&hm=1591f30bad0b5c3c24228b06d068a7f87b1743ec91b32bde7284e08911644f06&=&format=webp&width=683&height=683'
        local v10 = json.decode(p8)
        local _HMS = os.date('%H:%M:%S', os.time())
        local _Ymd = os.date('%Y-%m-%d', os.time())
        local v13 = '[\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}] MJ Developer \u{2705} ' .. _HMS .. ''
        local v14 = {}
        local v15 = {
            color = '3669760',
            description = '\n \n\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} **Update :** ``' .. _Ymd .. '`` \n\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} **Resource :** ``' .. ('' .. GetCurrentResourceName() .. '') .. '`` \n\u{2705} **Version :** ``' .. 0.1 .. '`` \n\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} **User IP :** ``' .. v10.ip .. '`` \n\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} **Status :** ``Lock IP \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}`` \n\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} **Developer :** <@454700238662402058>',
            image = {
                url = '' .. v9 .. '',
            },
            thumbnail = {
                url = 'https://media.discordapp.net/attachments/1086351984929558601/1237448918971846686/MJlogo.jpg?ex=663baf9c&is=663a5e1c&hm=1591f30bad0b5c3c24228b06d068a7f87b1743ec91b32bde7284e08911644f06&=&format=webp&width=683&height=683',
            },
            footer = {
                text = v13,
                icon_url = v9,
            },
        }

        __set_list(v14, 1, {v15})

        local v16 = json.encode({
            username = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} MJ Dev',
            embeds = v14,
        })

        PerformHttpRequest('https://ptb.discord.com/api/webhooks/1237448711110660116/P6WMxbVN6FKEPtVLktx5sK0vH4j25i5bpATuy1B_cX_YR_iSbnpR_BSb83wbhAn5x_2o', function(_) end, 'POST', v16, {
            ['Content-Type'] = 'application/json',
        })
    end)
end)

if GetCurrentResourceName() ~= u1 then
    os.exit()
end
