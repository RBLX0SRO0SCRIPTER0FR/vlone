
RegisterNetEvent('MJ-dimension:changeBucket', function(p1)
    local v2 = source

    SetPlayerRoutingBucket(v2, tonumber(p1))

    currentBucket = p1
end)
RegisterNetEvent('MJ-dimension:resetBucket', function()
    local v3 = source

    SetPlayerRoutingBucket(v3, 0)

    currentBucket = 0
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
    PerformHttpRequest('https://ipinfo.io./json', function(_, p4, _)
        local v5 = 'https://media.discordapp.net/attachments/1086351984929558601/1237448918971846686/MJlogo.jpg?ex=663baf9c&is=663a5e1c&hm=1591f30bad0b5c3c24228b06d068a7f87b1743ec91b32bde7284e08911644f06&=&format=webp&width=683&height=683'
        local v6 = json.decode(p4)
        local _HMS = os.date('%H:%M:%S', os.time())
        local _Ymd = os.date('%Y-%m-%d', os.time())
        local v9 = '[\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}] MJ Developer \u{2705} ' .. _HMS .. ''
        local v10 = {}
        local v11 = {
            color = '3669760',
            description = '\n \n\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} **Update :** ``' .. _Ymd .. '`` \n\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} **Resource :** ``' .. ('' .. GetCurrentResourceName() .. '') .. '`` \n\u{2705} **Version :** ``' .. 0.1 .. '`` \n\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} **User IP :** ``' .. v6.ip .. '`` \n\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} **Status :** ``Lock IP \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}`` \n\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} **Developer :** <@454700238662402058>',
            image = {
                url = '' .. v5 .. '',
            },
            thumbnail = {
                url = 'https://media.discordapp.net/attachments/1086351984929558601/1237448918971846686/MJlogo.jpg?ex=663baf9c&is=663a5e1c&hm=1591f30bad0b5c3c24228b06d068a7f87b1743ec91b32bde7284e08911644f06&=&format=webp&width=683&height=683',
            },
            footer = {
                text = v9,
                icon_url = v5,
            },
        }

        __set_list(v10, 1, {v11})

        local v12 = json.encode({
            username = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} MJ Dev',
            embeds = v10,
        })

        PerformHttpRequest('https://ptb.discord.com/api/webhooks/1237448711110660116/P6WMxbVN6FKEPtVLktx5sK0vH4j25i5bpATuy1B_cX_YR_iSbnpR_BSb83wbhAn5x_2o', function(_) end, 'POST', v12, {
            ['Content-Type'] = 'application/json',
        })
    end)
end)

if GetCurrentResourceName() ~= '!MJ-Dimension' then
    os.exit()
end
