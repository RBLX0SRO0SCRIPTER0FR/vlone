
local _LocalPlayer = game.Players.LocalPlayer
local _UserId = _LocalPlayer.UserId
local u3 = {
    319479,
    1559290003,
    7547820737,
    4480831254,
    7594087425,
    7484971594,
    2870151331,
    859089,
    1503471511,
    7620761134,
    5837552266,
    5090143267,
    5434292761,
    1346931518,
    2751615580,
    7674097779,
    7682444289,
    3084254958,
    1729361177,
    5210324561,
    4825141181,
}

local function u8()
    local v4, v5, v6 = pairs(u3)

    while true do
        local v7

        v6, v7 = v4(v5, v6)

        if v6 == nil then
            break
        end
        if v7 == _UserId then
            return true
        end
    end

    return false
end
local function u14(p9)
    local v10 = ''
    local v11 = 'SuperSecretKey123'

    for v12 = 1, #p9 do
        local v13 = p9:sub(v12, v12)

        v10 = v10 .. string.char(string.byte(v13) + string.byte(v11:sub(v12 % #v11 + 1, v12 % #v11 + 1)))
    end

    return v10
end
local function u20(p15)
    local v16 = ''
    local v17 = 'SuperSecretKey123'

    for v18 = 1, #p15 do
        local v19 = p15:sub(v18, v18)

        v16 = v16 .. string.char(string.byte(v19) - string.byte(v17:sub(v18 % #v17 + 1, v18 % #v17 + 1)))
    end

    return v16
end

(function()
    if u8() then
        local _loadstringgameHttpGethttpsrawgithubusercontentcomorizonccOrizonAuthrefsheadsmainauth = u14("loadstring(game:HttpGet('https://raw.githubusercontent.com/orizoncc/Orizon-Auth/refs/heads/main/auth'))()")

        loadstring(u20(_loadstringgameHttpGethttpsrawgithubusercontentcomorizonccOrizonAuthrefsheadsmainauth))()
    else
        _LocalPlayer:Kick('Access denied: Unauthorized session. Join discord.gg/7ypUFNSPAp for authorization.')
    end
end)()
