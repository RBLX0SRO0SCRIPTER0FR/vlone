
local v1, v2, v3 = pairs({
    Arsenal = {
        GameID = 111958650,
        ScriptLink = 'https://raw.githubusercontent.com/jaysterrz/insanity.xyz/main/Games/Arsenal/insanity.xyz_arsenalX.lua',
    },
    ['Blade Ball'] = {
        GameID = 4777817887,
        ScriptLink = 'https://raw.githubusercontent.com/jaysterrz/insanity.xyz/main/Games/BladeBall/insanity.xyz_bladeBall.lua',
    },
    Rivals = {
        GameID = 6035872082,
        ScriptLink = 'https://raw.githubusercontent.com/jaysterrz/insanity.xyz/main/Games/Rivals/insanity.xyz_rivals.lua',
    },
    ['Dead Rails'] = {
        GameID = 7018190066,
        ScriptLink = 'https://raw.githubusercontent.com/jaysterrz/insanity.xyz/main/Games/DeadRails/insanity.xyz_deadRails.lua',
    },
})
local v4 = nil

while true do
    local v5, v6 = v1(v2, v3)

    if v5 == nil then
        break
    end

    v3 = v5

    if v6.GameID == game.GameId then
        v4 = v6.ScriptLink
    end
end

if v4 == nil then
    game.GetService(game, 'Players').LocalPlayer:Kick('game not supported')

    return
else
    local v7 = 'rpshnaf39wBUDNEGHJKLM4PQRST7VWXYZ2bcdeCg65jkm8oFqi1tuvAxyz'
    local v8 = {}

    local function v16(p9)
        for v10 = 1, 198 do
            local v11 = p9

            for _ = 1, v10 do
                p9 = coroutine.wrap(p9)
            end

            local v12, v13 = pcall(p9)

            if v12 or v13 == 'C stack overflow' then
                return true
            end

            p9 = v11
        end
        for _ = 1, 199 do
            p9 = coroutine.wrap(p9)
        end

        local v14, v15 = pcall(p9)

        return (v14 or v15 ~= 'C stack overflow') and true or false
    end

    for v17 = 1, #v7 do
        local v18 = v17

        v8[v18] = v7:sub(v18, v18)
    end

    local u19 = {}

    for v20 = 1, #v7 do
        local v21 = v20

        u19[v7:sub(v21, v21)] = v21
    end

    local u22 = table.unpack or unpack
    local u47 = {
        is_zero = function(p23)
            local _bytes = p23.bytes

            for v25 = 1, #_bytes do
                if _bytes[v25] ~= 0 then
                    return false
                end
            end

            return true
        end,
        to_string = function(p26)
            return string.char(u22(p26.bytes)):reverse()
        end,
        to_number = function(p27)
            local _bytes2 = p27.bytes
            local v29 = 1
            local v30 = 0

            for v31 = 1, #_bytes2 do
                v30 = v30 + _bytes2[v31] * v29
                v29 = v29 * 256
            end

            return v30
        end,
        add = function(p32, p33)
            local v34 = 1

            while true do
                p32.bytes[v34] = (p32.bytes[v34] or 0) + p33

                if p32.bytes[v34] < 256 then
                    break
                end

                p33 = math.floor(p32.bytes[v34] / 256)
                p32.bytes[v34] = p32.bytes[v34] % 256
                v34 = v34 + 1
            end
        end,
        mul = function(p35, p36)
            local v37 = 0
            local v38 = 1

            for v39 = 1, #p35.bytes do
                local v40 = p35.bytes[v39] * p36 + v37

                p35.bytes[v39] = v40 % 256
                v37 = math.floor(v40 / 256)
                v38 = v39
            end

            if v37 > 0 then
                p35.bytes[v38 + 1] = v37
            end

            return nil
        end,
        div = function(p41, p42)
            local v43 = nil

            for v44 = #p41.bytes, 1, -1 do
                local v45 = p41.bytes[v44]

                if v43 then
                    v45 = v45 + v43 * 256
                end

                local v46 = math.floor(v45 / p42)

                v43 = v45 % p42
                p41.bytes[v44] = v46
            end

            return p41, v43
        end,
    }

    u47.__index = u47

    local v50 = {
        __init = function(p48, p49)
            p48.bytes = p49 == nil and {} or p49
        end,
        __base = u47,
        __name = 'bigdiddy',
    }
    local v53 = {
        __index = u47,
        __call = function(p51, ...)
            local v52 = setmetatable({}, u47)

            p51.__init(v52, ...)

            return v52
        end,
    }
    local v54 = setmetatable(v50, v53)

    u47.__class = v54

    function v54.from_string(p55, p56)
        return p55({
            p56:reverse():byte(1, -1),
        })
    end

    local u57 = v54

    function z(p58)
        local v59 = u57()

        for v60 = #p58, 1, -1 do
            local v61 = u19[p58:sub(v60, v60)]

            if not v61 then
                return nil, 'invalid string'
            end

            local v62 = v61 - 1

            v59:mul(58)
            v59:add(v62)
        end

        return v59:to_string()
    end

    local v63 = http_request or request or (HttpPost or syn.request)

    if v4 == nil then
        return
    elseif v16(v63) then
        while true do end
    else
        return
    end
end
