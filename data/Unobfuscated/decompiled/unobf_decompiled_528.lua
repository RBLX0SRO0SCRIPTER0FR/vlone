
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/BadScripters/Private/main/get_api.lua'))()
local u2 = 9.914783023845738e18
local u3 = 9763
local u4 = nil

function encode(p5)
    if not u4 then
        u4 = {}

        for v6 = 0, 127 do
            local _ = v6
            local v7 = -1

            repeat
                v7 = v7 + 2
            until v7 * (2 * v6 + 1) % 256 == 1

            u4[v6] = v7
        end
    end

    local u8 = u2
    local u9 = 16384 + u3

    return p5:gsub('.', function(p10)
        local v11 = u8 % 274877906944
        local v12 = (u8 - v11) / 274877906944
        local v13 = v12 % 128
        local v14 = p10:byte()
        local v15 = (v14 * u4[v13] - (v12 - v13) / 128) % 256

        u8 = v11 * u9 + v12 + v15 + v14

        return ('%02x'):format(v15)
    end)
end
function decode(p16)
    local u17 = u2
    local u18 = 16384 + u3

    return p16:gsub('%x%x', function(p19)
        local v20 = u17 % 274877906944
        local v21 = (u17 - v20) / 274877906944
        local v22 = v21 % 128
        local v23 = tonumber(p19, 16)
        local v24 = (v23 + (v21 - v22) / 128) * (2 * v22 + 1) % 256

        u17 = v20 * u18 + v21 + v23 + v24

        return string.char(v24)
    end)
end

if u1.readfile('Cloud Hub', 'Key.txt') ~= u1.getkey() then
    local u25 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()
    local v26 = u25:MakeWindow({
        Name = 'Cloud Hub  | Key System',
        HidePremium = true,
        SaveConfig = false,
        ConfigFolder = 'Cloud Hub',
        IntroText = 'Key system',
    }):MakeTab({
        Name = 'Key',
        Icon = '',
        PremiumOnly = false,
    })

    v26:AddSection({
        Name = 'Enter Key',
    })
    u25:MakeNotification({
        Name = 'Logged in!',
        Content = 'Logged by ' .. game.Players.LocalPlayer.name,
        Image = 'http://www.roblox.com/Thumbs/Avatar.ashx?x=100&y=100&Format=Png&username=' .. game.Players.LocalPlayer.name,
        Time = 5,
    })
    v26:AddTextbox({
        Name = 'Enter key',
        Default = u1.readfile('Cloud Hub', 'Key.txt') or 'Key here',
        TextDisappear = true,
        Callback = function(p27)
            if p27 ~= u1.getkey() then
                u25:MakeNotification({
                    Name = 'Incorrect!',
                    Content = 'you can get key in our discord',
                    Image = 'http://www.roblox.com/Thumbs/Avatar.ashx?x=100&y=100&Format=Png&username=' .. game.Players.LocalPlayer.name,
                    Time = 10,
                })
            else
                encdata = game.Players.LocalPlayer.AccountAge .. game:GetService('RbxAnalyticsService'):GetClientId() .. game.Players.LocalPlayer.name .. game.Players.LocalPlayer.userId .. '3.1415926535897932384626433832795028841971693993751058209749445923078164062862'
                getgenv().keyvalue = encode(encdata)

                print('Cloud Hub: checking key...')
                print(getgenv().keyvalue, encode(encdata))

                getgenv().YEBOYSOKINDOFCHICK489e14 = true

                u1.writefile('Cloud Hub', 'Key.txt', p27)
                u1.LoadScript()
            end
        end,
    })
    v26:AddButton({
        Name = 'Get key',
        Callback = function()
            u1.DSinvite()
        end,
    })
else
    getgenv().YEBOYSOKINDOFCHICK489e14 = true
    encdata = game.Players.LocalPlayer.AccountAge .. game:GetService('RbxAnalyticsService'):GetClientId() .. game.Players.LocalPlayer.name .. game.Players.LocalPlayer.userId .. '3.1415926535897932384626433832795028841971693993751058209749445923078164062862'
    getgenv().keyvalue = encode(encdata)

    print('Cloud Hub: checking key...')
    u1.LoadScript()
end
