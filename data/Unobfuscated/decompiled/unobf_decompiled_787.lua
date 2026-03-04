
if SALVATOREADMIN_KEYSYSTEM ~= true then
    pcall(function()
        getgenv().SALVATOREADMIN_KEYSYSTEM = true
    end)

    if not game:IsLoaded() then
        game.Loaded:Wait()
    end

    local u1 = 4294967296
    local u2 = u1 - 1

    local function u7(p3, p4)
        local v5 = 1
        local v6 = 0

        while p3 ~= 0 or p4 ~= 0 do
            v6 = v6 + (p3 % 2 + p4 % 2) % 2 * v5
            p3 = math.floor(p3 / 2)
            p4 = math.floor(p4 / 2)
            v5 = v5 * 2
        end

        return v6 % u1
    end
    local function u12(p8, p9, p10, ...)
        if not p9 then
            return not p8 and 0 or p8 % u1
        end

        local v11 = u7(p8 % u1, p9 % u1)

        if p10 then
            v11 = u12(v11, p10, ...)
        end

        return v11
    end
    local function u19(p13, p14, p15, ...)
        if p14 then
            local v16 = p13 % u1
            local v17 = p14 % u1
            local v18 = (v16 + v17 - u7(v16, v17)) / 2

            if p15 then
                v18 = u19(v18, p15, ...)
            end

            return v18
        elseif p13 then
            return p13 % u1
        else
            return u2
        end
    end
    local function u21(p20)
        return u2 - p20
    end
    local function u24(p22, p23)
        if p23 < 0 then
            return lshift(p22, -p23)
        else
            return math.floor(p22 % 4294967296 / 2 ^ p23)
        end
    end
    local function u27(p25, p26)
        return (p26 > 31 or p26 < -31) and 0 or u24(p25 % u1, p26)
    end
    local function u30(p28, p29)
        if p29 < 0 then
            return u27(p28, -p29)
        else
            return p28 * 2 ^ p29 % 4294967296
        end
    end
    local function u36(p31, p32)
        local v33 = p31 % u1
        local v34 = p32 % 32
        local v35 = u19(v33, 2 ^ v34 - 1)

        return u27(v33, v34) + u30(v35, 32 - v34)
    end

    local u37 = {
        1116352408,
        1899447441,
        3049323471,
        3921009573,
        961987163,
        1508970993,
        2453635748,
        2870763221,
        3624381080,
        310598401,
        607225278,
        1426881987,
        1925078388,
        2162078206,
        2614888103,
        3248222580,
        3835390401,
        4022224774,
        264347078,
        604807628,
        770255983,
        1249150122,
        1555081692,
        1996064986,
        2554220882,
        2821834349,
        2952996808,
        3210313671,
        3336571891,
        3584528711,
        113926993,
        338241895,
        666307205,
        773529912,
        1294757372,
        1396182291,
        1695183700,
        1986661051,
        2177026350,
        2456956037,
        2730485921,
        2820302411,
        3259730800,
        3345764771,
        3516065817,
        3600352804,
        4094571909,
        275423344,
        430227734,
        506948616,
        659060556,
        883997877,
        958139571,
        1322822218,
        1537002063,
        1747873779,
        1955562222,
        2024104815,
        2227730452,
        2361852424,
        2428436474,
        2756734187,
        3204031479,
        3329325298,
    }

    local function u40(p38)
        return string.gsub(p38, '.', function(p39)
            return string.format('%02x', string.byte(p39))
        end)
    end
    local function u45(p41, p42)
        local v43 = ''

        for _ = 1, p42 do
            local v44 = p41 % 256

            v43 = string.char(v44) .. v43
            p41 = (p41 - v44) / 256
        end

        return v43
    end
    local function u50(p46, p47)
        local v48 = 0

        for v49 = p47, p47 + 3 do
            v48 = v48 * 256 + string.byte(p46, v49)
        end

        return v48
    end
    local function u56(p51, p52)
        local v53 = 64 - (p52 + 9) % 64
        local v54 = u45(8 * p52, 8)
        local v55 = p51 .. '\u{fffd}' .. string.rep('\0', v53) .. v54

        assert(#v55 % 64 == 0)

        return v55
    end
    local function u58(p57)
        p57[1] = 1779033703
        p57[2] = 3144134277
        p57[3] = 1013904242
        p57[4] = 2773480762
        p57[5] = 1359893119
        p57[6] = 2600822924
        p57[7] = 528734635
        p57[8] = 1541459225

        return p57
    end
    local function u83(p59, p60, p61)
        local v62 = {}

        for v63 = 1, 16 do
            v62[v63] = u50(p59, p60 + (v63 - 1) * 4)
        end
        for v64 = 17, 64 do
            local v65 = v62[v64 - 15]
            local v66 = u12(u36(v65, 7), u36(v65, 18), u27(v65, 3))
            local v67 = v62[v64 - 2]

            v62[v64] = (v62[v64 - 16] + v66 + v62[v64 - 7] + u12(u36(v67, 17), u36(v67, 19), u27(v67, 10))) % u1
        end

        local v68 = p61[1]
        local v69 = p61[2]
        local v70 = p61[3]
        local v71 = p61[4]
        local v72 = p61[5]
        local v73 = p61[6]
        local v74 = p61[7]
        local v75 = p61[8]

        for v76 = 1, 64 do
            local v77 = (u12(u36(v68, 2), u36(v68, 13), u36(v68, 22)) + u12(u19(v68, v69), u19(v68, v70), u19(v69, v70))) % u1
            local v78 = u12(u36(v72, 6), u36(v72, 11), u36(v72, 25))
            local v79 = u12(u19(v72, v73), u19(u21(v72), v74))
            local v80 = (v75 + v78 + v79 + u37[v76] + v62[v76]) % u1
            local v81 = (v71 + v80) % u1
            local v82 = (v80 + v77) % u1

            v71 = v70
            v70 = v69
            v69 = v68
            v68 = v82
            v75 = v74
            v74 = v73
            v73 = v72
            v72 = v81
        end

        p61[1] = (p61[1] + v68) % u1
        p61[2] = (p61[2] + v69) % u1
        p61[3] = (p61[3] + v70) % u1
        p61[4] = (p61[4] + v71) % u1
        p61[5] = (p61[5] + v72) % u1
        p61[6] = (p61[6] + v73) % u1
        p61[7] = (p61[7] + v74) % u1
        p61[8] = (p61[8] + v75) % u1
    end
    local function u88(p84)
        local v85 = u56(p84, #p84)
        local v86 = u58({})

        for v87 = 1, #v85, 64 do
            u83(v85, v87, v86)
        end

        return u40(u45(v86[1], 4) .. u45(v86[2], 4) .. u45(v86[3], 4) .. u45(v86[4], 4) .. u45(v86[5], 4) .. u45(v86[6], 4) .. u45(v86[7], 4) .. u45(v86[8], 4))
    end

    local u89 = {
        ['\\'] = '\\',
        ['"'] = '"',
        ['\b'] = 'b',
        ['\f'] = 'f',
        ['\n'] = 'n',
        ['\r'] = 'r',
        ['\t'] = 't',
    }
    local v90, v91, v92 = pairs(u89)
    local u93 = {
        ['/'] = '/',
    }
    local u94 = nil

    while true do
        local v95

        v92, v95 = v90(v91, v92)

        if v92 == nil then
            break
        end

        u93[v95] = v92
    end

    local function u97(p96)
        return '\\' .. (u89[p96] or string.format('u%04x', p96:byte()))
    end

    local u116 = {
        ['nil'] = function(_)
            return 'null'
        end,
        table = function(p98, p99)
            local v100 = {}
            local v101 = p99 or {}

            if v101[p98] then
                error('circular reference')
            end

            v101[p98] = true

            if rawget(p98, 1) == nil and next(p98) ~= nil then
                local v102, v103, v104 = pairs(p98)

                while true do
                    local v105

                    v104, v105 = v102(v103, v104)

                    if v104 == nil then
                        break
                    end
                    if type(v104) ~= 'string' then
                        error('invalid table: mixed or invalid key types')
                    end

                    table.insert(v100, u94(v104, v101) .. ':' .. u94(v105, v101))
                end

                v101[p98] = nil

                return '{' .. table.concat(v100, ',') .. '}'
            end

            local v106, v107, v108 = pairs(p98)
            local v109 = 0

            while true do
                v108 = v106(v107, v108)

                if v108 == nil then
                    break
                end
                if type(v108) ~= 'number' then
                    error('invalid table: mixed or invalid key types')
                end

                v109 = v109 + 1
            end

            if v109 ~= #p98 then
                error('invalid table: sparse array')
            end

            local v110, v111, v112 = ipairs(p98)

            while true do
                local v113

                v112, v113 = v110(v111, v112)

                if v112 == nil then
                    break
                end

                table.insert(v100, u94(v113, v101))
            end

            v101[p98] = nil

            return '[' .. table.concat(v100, ',') .. ']'
        end,
        string = function(p114)
            return '"' .. p114:gsub('[%z\1-\31\\"]', u97) .. '"'
        end,
        number = function(p115)
            if p115 ~= p115 or (p115 <= -math.huge or math.huge <= p115) then
                error("unexpected number value '" .. tostring(p115) .. "'")
            end

            return string.format('%.14g', p115)
        end,
        boolean = tostring,
    }

    local function u121(p117, p118)
        local v119 = type(p117)
        local v120 = u116[v119]

        if v120 then
            return v120(p117, p118)
        end

        error("unexpected type '" .. v119 .. "'")
    end
    local function u123(p122)
        return u121(p122)
    end

    local u124 = nil

    local function v127(...)
        local v125 = {}

        for v126 = 1, select('#', ...)do
            v125[select(v126, ...)] = true
        end

        return v125
    end

    local u128 = v127(' ', '\t', '\r', '\n')
    local u129 = v127(' ', '\t', '\r', '\n', ']', '}', ',')
    local u130 = v127('\\', '/', '"', 'b', 'f', 'n', 'r', 't', 'u')
    local _true = v127('true', 'false', 'null')
    local u132 = {
        ['true'] = true,
        ['false'] = false,
        null = nil,
    }

    local function u138(p133, p134, p135, p136)
        for v137 = p134, #p133 do
            if p135[p133:sub(v137, v137)] ~= p136 then
                return v137
            end
        end

        return #p133 + 1
    end
    local function u145(p139, p140, p141)
        local v142 = 1
        local v143 = 1

        for v144 = 1, p140 - 1 do
            v142 = v142 + 1

            if p139:sub(v144, v144) == '\n' then
                v143 = v143 + 1
                v142 = 1
            end
        end

        error(string.format('%s at line %d col %d', p141, v143, v142))
    end
    local function u148(p146)
        local _floor = math.floor

        if p146 <= 127 then
            return string.char(p146)
        end
        if p146 <= 2047 then
            return string.char(_floor(p146 / 64) + 192, p146 % 64 + 128)
        end
        if p146 <= 65535 then
            return string.char(_floor(p146 / 4096) + 224, _floor(p146 % 4096 / 64) + 128, p146 % 64 + 128)
        end
        if p146 <= 1114111 then
            return string.char(_floor(p146 / 262144) + 240, _floor(p146 % 262144 / 4096) + 128, _floor(p146 % 4096 / 64) + 128, p146 % 64 + 128)
        end

        error(string.format("invalid unicode codepoint '%x'", p146))
    end
    local function u152(p149)
        local v150 = tonumber(p149:sub(1, 4), 16)
        local v151 = tonumber(p149:sub(7, 10), 16)

        if v151 then
            return u148((v150 - 55296) * 1024 + v151 - 56320 + 65536)
        else
            return u148(v150)
        end
    end
    local function v158(p153, p154)
        local v155 = u138(p153, p154, u129)
        local v156 = p153:sub(p154, v155 - 1)
        local v157 = tonumber(v156)

        if not v157 then
            u145(p153, p154, "invalid number '" .. v156 .. "'")
        end

        return v157, v155
    end
    local function v163(p159, p160)
        local v161 = u138(p159, p160, u129)
        local v162 = p159:sub(p160, v161 - 1)

        if not _true[v162] then
            u145(p159, p160, "invalid literal '" .. v162 .. "'")
        end

        return u132[v162], v161
    end

    local u195 = {
        ['"'] = function(p164, p165)
            local v166 = p165 + 1
            local v167 = v166
            local v168 = ''

            while v166 <= #p164 do
                local v169 = p164:byte(v166)

                if v169 < 32 then
                    u145(p164, v166, 'control character in string')
                elseif v169 == 92 then
                    local v170 = v168 .. p164:sub(v167, v166 - 1)

                    v166 = v166 + 1

                    local v171 = p164:sub(v166, v166)

                    if v171 == 'u' then
                        local v172 = p164:match('^[dD][89aAbB]%x%x\\u%x%x%x%x', v166 + 1) or (p164:match('^%x%x%x%x', v166 + 1) or u145(p164, v166 - 1, 'invalid unicode escape in string'))

                        v168 = v170 .. u152(v172)
                        v166 = v166 + #v172
                    else
                        if not u130[v171] then
                            u145(p164, v166 - 1, "invalid escape char '" .. v171 .. "' in string")
                        end

                        v168 = v170 .. u93[v171]
                    end

                    v167 = v166 + 1
                elseif v169 == 34 then
                    return v168 .. p164:sub(v167, v166 - 1), v166 + 1
                end

                v166 = v166 + 1
            end

            u145(p164, p165, 'expected closing quote for string')
        end,
        ['0'] = v158,
        ['1'] = v158,
        ['2'] = v158,
        ['3'] = v158,
        ['4'] = v158,
        ['5'] = v158,
        ['6'] = v158,
        ['7'] = v158,
        ['8'] = v158,
        ['9'] = v158,
        ['-'] = v158,
        t = v163,
        f = v163,
        n = v163,
        ['['] = function(p173, p174)
            local v175 = p174 + 1
            local v176 = {}
            local v177 = 1

            while true do
                local v178 = u138(p173, v175, u128, true)

                if p173:sub(v178, v178) == ']' then
                    v175 = v178 + 1

                    break
                end

                local v179, v180 = u124(p173, v178)

                v176[v177] = v179
                v177 = v177 + 1

                local v181 = u138(p173, v180, u128, true)
                local v182 = p173:sub(v181, v181)

                v175 = v181 + 1

                if v182 == ']' then
                    break
                end
                if v182 ~= ',' then
                    u145(p173, v175, "expected ']' or ','")
                end
            end

            return v176, v175
        end,
        ['{'] = function(p183, p184)
            local v185 = p184 + 1
            local v186 = {}

            while true do
                local v187 = u138(p183, v185, u128, true)

                if p183:sub(v187, v187) == '}' then
                    v185 = v187 + 1

                    break
                end
                if p183:sub(v187, v187) ~= '"' then
                    u145(p183, v187, 'expected string for key')
                end

                local v188, v189 = u124(p183, v187)
                local v190 = u138(p183, v189, u128, true)

                if p183:sub(v190, v190) ~= ':' then
                    u145(p183, v190, "expected ':' after key")
                end

                local v191, v192 = u124(p183, (u138(p183, v190 + 1, u128, true)))

                v186[v188] = v191

                local v193 = u138(p183, v192, u128, true)
                local v194 = p183:sub(v193, v193)

                v185 = v193 + 1

                if v194 == '}' then
                    break
                end
                if v194 ~= ',' then
                    u145(p183, v185, "expected '}' or ','")
                end
            end

            return v186, v185
        end,
    }

    u124 = function(p196, p197)
        local v198 = p196:sub(p197, p197)
        local v199 = u195[v198]

        if v199 then
            return v199(p196, p197)
        end

        u145(p196, p197, "unexpected character '" .. v198 .. "'")
    end

    local function u204(p200)
        if type(p200) ~= 'string' then
            error('expected argument of type string, got ' .. type(p200))
        end

        local v201, v202 = u124(p200, u138(p200, 1, u128, true))
        local v203 = u138(p200, v202, u128, true)

        if v203 <= #p200 then
            u145(p200, v203, 'trailing garbage')
        end

        return v201
    end

    local u205 = true
    local u206 = '4aca96d5-a92a-4aaf-b248-3976c42004b1'
    local u207 = 133

    local function u208(_) end

    repeat
        task.wait(1)
    until game:IsLoaded()

    local u209 = false
    local u210 = setclipboard or toclipboard
    local u211 = request or (http_request or syn_request)
    local _char = string.char
    local u213 = tostring
    local _sub = string.sub
    local _time = os.time
    local _random = math.random
    local _floor2 = math.floor
    local u218 = gethwid or function()
        return game:GetService('Players').LocalPlayer.UserId
    end
    local u219 = ''
    local u220 = 0
    local v221 = 'https://api.platoboost.com'
    local v222 = u211({
        Url = v221 .. '/public/connectivity',
        Method = 'GET',
    })
    local u223 = (v222.StatusCode ~= 200 or v222.StatusCode ~= 429) and 'https://api.platoboost.net' or v221

    function cacheLink()
        if u220 + 600 >= _time() then
            return true, u219
        else
            local v224 = u211
            local v225 = {
                Url = u223 .. '/public/start',
                Method = 'POST',
                Body = u123({
                    service = u207,
                    identifier = u88(u218()),
                }),
                Headers = {
                    ['Content-Type'] = 'application/json',
                },
            }
            local v226 = v224(v225)

            if v226.StatusCode ~= 200 then
                if v226.StatusCode ~= 429 then
                    local v227 = 'Failed to cache link.'

                    u208(v227)

                    return false, v227
                else
                    local v228 = 'you are being rate limited, please wait 20 seconds and try again.'

                    u208(v228)

                    return false, v228
                end
            else
                local v229 = u204(v226.Body)

                if v229.success ~= true then
                    u208(v229.message)

                    return false, v229.message
                end

                u219 = v229.data.url
                u220 = _time()

                return true, u219
            end
        end
    end

    cacheLink()

    local u230 = u223

    local function u232()
        local v231 = ''

        for _ = 1, 16 do
            v231 = v231 .. _char(_floor2(_random() * 26) + 97)
        end

        return v231
    end

    for _ = 1, 5 do
        local v233 = u232()

        task.wait(0.2)

        if u232() == v233 then
            local v234 = 'platoboost nonce error.'

            u208(v234)
            error(v234)
        end
    end

    local function u237()
        local v235, v236 = cacheLink()

        if v235 then
            u210(v236)
        end
    end
    local function u246(p238)
        local v239 = u232()
        local v240 = u230 .. '/public/redeem/' .. u213(u207)
        local v241 = {
            identifier = u88(u218()),
            key = p238,
        }

        if u205 then
            v241.nonce = v239
        end

        local v242 = u211
        local v243 = {
            Url = v240,
            Method = 'POST',
            Body = u123(v241),
            Headers = {
                ['Content-Type'] = 'application/json',
            },
        }
        local v244 = v242(v243)

        if v244.StatusCode ~= 200 then
            if v244.StatusCode ~= 429 then
                u208('server returned an invalid status code, please try again later.')

                return false
            else
                u208('you are being rate limited, please wait 20 seconds and try again.')

                return false
            end
        else
            local v245 = u204(v244.Body)

            if v245.success ~= true then
                if _sub(v245.message, 1, 27) ~= 'unique constraint violation' then
                    u208(v245.message)

                    return false
                else
                    u208('you already have an active key, please wait for it to expire before redeeming it.')

                    return false
                end
            else
                if v245.data.valid ~= true then
                    u208('key is invalid.')

                    return false
                end
                if not u205 then
                    return true
                end
                if v245.data.hash == u88('true' .. '-' .. v239 .. '-' .. u206) then
                    return true
                end

                u208('failed to verify integrity.')

                return false
            end
        end
    end
    local function u252(p247)
        if u209 ~= true then
            u209 = true

            local v248 = u232()
            local v249 = u230 .. '/public/whitelist/' .. u213(u207) .. '?identifier=' .. u88(u218()) .. '&key=' .. p247

            if u205 then
                v249 = v249 .. '&nonce=' .. v248
            end

            local v250 = u211({
                Url = v249,
                Method = 'GET',
            })

            u209 = false

            if v250.StatusCode ~= 200 then
                if v250.StatusCode ~= 429 then
                    u208('server returned an invalid status code, please try again later.')

                    return false
                else
                    u208('you are being rate limited, please wait 20 seconds and try again.')

                    return false
                end
            else
                local v251 = u204(v250.Body)

                if v251.success ~= true then
                    u208(v251.message)

                    return false
                end
                if v251.data.valid ~= true then
                    if _sub(p247, 1, 4) == 'KEY_' then
                        return u246(p247)
                    end

                    u208('key is invalid.')

                    return false
                end
                if not u205 then
                    return true
                end
                if v251.data.hash == u88('true' .. '-' .. v248 .. '-' .. u206) then
                    return true
                end

                u208('failed to verify integrity.')

                return false
            end
        else
            u208('a request is already being sent, please slow down.')

            return false
        end
    end

    if http_request or request or (HttpPost or syn.request) then
        local u253 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
        local v254 = loadstring(game:HttpGet('https://raw.githubusercontent.com/RFR-R1CH4RD/SaveManager/main/Salvatore.lua'))()
        local v255 = loadstring(game:HttpGet('https://raw.githubusercontent.com/RFR-R1CH4RD/InterfaceManager/main/Salvatore.lua'))()
        local u256 = ''
        local u257 = 'SalvatoreAdmin/Key-System/SalvatoreAdmin-Key.txt'

        if isfile(u257) then
            u256 = readfile(u257)
        else
            writefile(u257, '')
        end

        local function u259(p258)
            return u252(p258)
        end

        Window = u253:CreateWindow({
            Title = 'Salvatore Admin - Key System',
            SubTitle = 'by RFR_R1CH4RD',
            TabWidth = 120,
            Size = UDim2.fromOffset(500, 330),
            Acrylic = false,
            Transparent = false,
            Theme = 'Darker',
            MinimizeKey = Enum.KeyCode.LeftAlt,
        })

        local v260 = {
            KeySystem = Window:AddTab({
                Title = 'Key System',
                Icon = 'rbxassetid://17248020609',
            }),
            Settings = Window:AddTab({
                Title = 'Settings',
                Icon = 'rbxassetid://16781811722',
            }),
        }

        Window:SelectTab(1)
        v254:SetLibrary(u253)
        v255:SetLibrary(u253)
        v254:IgnoreThemeSettings()
        v255:BuildInterfaceSection(v260.Settings)
        v255:SetFolder('SalvatoreAdmin')
        v254:SetFolder('SalvatoreAdmin/Key-System')

        local _ = u253.Options

        local function _(_) end

        v260.KeySystem:AddInput('', {
            Title = 'Key',
            Default = u256,
            Placeholder = 'Type here..',
            Numeric = false,
            Finished = true,
            Callback = function(p261)
                u256 = p261

                writefile(u257, u256)
            end,
        })
        v260.KeySystem:AddButton({
            Title = 'Check Key',
            Description = 'You will implement check key.',
            Callback = function()
                u253:Notify({
                    Title = 'Check Key',
                    Content = 'Validating your key...',
                    Duration = 5,
                })

                if u259(u256) then
                    u253:Notify({
                        Title = 'Check Key',
                        Content = 'The entered key is valid.',
                        Duration = 10,
                    })
                    wait(1)
                    u253:Destroy()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Richard-Salvatore/SalvatoreAdmin/refs/heads/main/Salvatore.lua', true))()
                else
                    u253:Notify({
                        Title = 'Check Key',
                        Content = 'The entered key is invalid.',
                        Duration = 10,
                    })
                end
            end,
        })
        v260.KeySystem:AddButton({
            Title = 'Get Key',
            Description = 'You will implement get key.',
            Callback = function()
                u237()
                u253:Notify({
                    Title = 'Get Key',
                    Content = 'The key receive link has been copied to your clipboard. Paste it in your browser to get your key.',
                    Duration = 10,
                })
            end,
        })
    else
        print('HTTP request function not available.')
    end
else
    print('Salvatore Admin Key System is already running.')

    return
end
