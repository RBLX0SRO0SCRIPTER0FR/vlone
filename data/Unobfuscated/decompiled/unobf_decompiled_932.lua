
if wLqrxwFzYmXAasV then
    local v1 = ({...})[1]
    local u2 = 0

    wLqrxwFzYmXAasV(function(p3)
        u2 = p3
    end)

    local u4 = type
    local _sub = string.sub
    local _foreach = table.foreach
    local _char = string.char
    local _ = string.byte
    local u8 = u2
    local u9 = {}

    for v10 = 0, 255 do
        local v11 = v10
        local v12 = _char(v11)

        u9[v11] = v12
        u9[v12] = v11
    end

    local function u18(p13)
        if u4(p13) ~= 'table' then
            if u4(p13) == 'string' and (#p13 > 1 and _sub(p13, 1, 1) == '\u{fffd}') then
                local v14 = ''

                for v15 = 2, #p13 do
                    v14 = v14 .. u9[(u9[_sub(p13, v15, v15)] + u8) % 256]
                end

                return v14
            end
        else
            _foreach(p13, function(p16, p17)
                p13[p16] = u18(p17)
            end)
        end

        return p13
    end

    return u18(v1)
end

tostring = VsaAXmYzFwxrqLw[1]
print = VsaAXmYzFwxrqLw[2]
MoonSec_StringsHiddenAttr = true

local u19 = kwOWGbEapGakHHSwZoUkgpcERBsdlTMd
local u20 = {}
local v21 = 'Wj9N26(PO.+fM7;X'
local u22 = {}
local u23 = {}

for v24 = 0, 255 do
    local v25 = v24

    u20[v25] = string.char(v25)
    u20[u20[v25] ] = v25
end
for v26 = 1, 16 do
    local v27 = v26

    u22[v27 - 1] = v21:sub(v27, v27)
    u22[v21:sub(v27, v27)] = v27 - 1
end

local function v42(p28, p29, p30, p31, p32)
    if u23[p28] then
        return u23[p28]
    end

    local v33 = u19[p29]
    local v34 = #v33 - p32
    local v35 = 0
    local v36 = ''
    local v37 = -1
    local v38 = 0
    local v39 = 1

    while true do
        local v40 = v35 % p30

        if v40 == 0 then
            v38 = u22[v33:sub(v39, v39)] * 16
        end
        if v40 == 1 then
            v38 = v38 + u22[v33:sub(v39, v39)]
        end
        if v40 == 2 then
            v37 = v37 + 1

            local v41 = v37 % #p31 + 1

            v36 = v36 .. u20[(v38 + u20[p31:sub(v41, v41)]) % 256]
        end
        if v39 == v34 then
            u23[p28] = v36

            return v36
        end

        v35 = v35 + 1
        v39 = v39 + 1
    end
end

local u43 = getfenv and getfenv() or owszZiDSqyXeYeRq
local v44 = v42('\28\u{4a1}\u{fffd}', 1, 6, '\u{fffd}J\u{fffd}\u{fffd}~\u{fffd}\u{fffd}x\u{fffd}w7\u{fffd}\20', 47)
local v45 = v42('\14\u{fffd}\u{297}', 2, 6, '\u{fffd}\23\u{fffd}\u{fffd}\u{fffd}h\27\u{fffd}\u{fffd}\u{fffd} \u{5c2}\5C\0222\u{fffd}\u{fffd}', 35)
local _V = v42('\u{fffd}\u{fffd}V&', 3, 6, 'b\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\18\u{fffd}\u{2cd}a\u{fffd}IU$\u{fffd}', 42)
local u47 = v42('\a\u{fffd}]\23', 4, 7, '\28\f\u{21b}K/\u{fffd}\u{fffd}\2', 50)
local u48 = {
    v42('\a\u{fffd}\u{fffd}2', 5, 4, 'P\u{fffd}\30\u{fffd}\u{fffd}j9\18\u{fffd}\u{fffd}\16pOJv', 22),
    (v42('\u{fffd}\u{fffd}\u{fffd}5', 6, 7, '\u{fffd}/\v\n"\u{fffd}ci\u{fffd}', 33)),
}
local u49 = '\r\n\r\n\tA picture taken from your webcam:\r\n       ,            _..._            ,\r\n      {\'.         .\'     \'.         .\'}\r\n     { ~ \'.      _|=    __|_      .\'  ~}\r\n    { ~  ~ \'-._ (___________) _.-\'~  ~  }\r\n   {~  ~  ~   ~.\'           \'. ~    ~    }\r\n  {  ~   ~  ~ /   /\\     /\\   \\   ~    ~  }\r\n  {   ~   ~  /    __     __    \\ ~   ~    }\r\n   {   ~  /\\/  -<( o)   ( o)>-  \\/\\ ~   ~}\r\n    { ~   ;(      \\/ .-. \\/      );   ~ }\r\n     { ~ ~\\_  ()  ^ (   ) ^  ()  _/ ~  }\r\n      \'-._~ \\   (`-._\'-\'_.-\')   / ~_.-\'\r\n          \'--\\   `\'._\'"\'_.\'`   /--\'\r\n              \\     \\`-\'/     /\r\n               `\\    \'-\'    /\'\r\n                `\\         /\'\r\n                  \'\'-...-\'\'\r\n                Hands Up Skid\r\n\r\n'
local u50 = u43[v42('\u{fffd}\u{192}\u{fffd}', 7, 3, '\u{fffd}%^\u{fffd}8', 36)]
local u51 = 0

if u43[v44] then
    for v52 = 1, #u48 do
        local v53 = v52

        if u43[u48[v53] ] then
            if #u43[v44][v45](u43[u48[v53] ])[_V] == 3 then
                u50(u49)
                nadYsdRMnPeI()

                return
            end
        end
    end

    u51 = u51 + 1
end

local _E = v42('\u{fffd}"E\u{fffd}', 8, 3, '\u{2a7}4\u{fffd}>X\u{fffd}\u{fffd}9%\u{fffd}\f\u{fffd}\u{fffd}X\u{fffd}m/\u{fffd}', 57)
local _h7 = v42('\u{fffd}h7\u{fffd}', 9, 4, '\u{152}\u{fffd}\2\n1I\u{fffd}\u{fffd}@\2Q"', 54)
local u56 = u43[_E] or u43[v44][_E]
local u57 = u43[_h7] or u43[v42('\u{fffd}fBR', 10, 3, '\25\u{fffd}|\u{fffd}\u{fffd}', 24)]

for v58 = 1, #u48 do
    local u59 = v58

    pcall(function()
        if u57(u48[u59]) or ({
            pcall(function()
                return u56(u48[u59])
            end),
        })[1] then
            u51 = 0

            u50(u49)
            nadYsdRMnPeI()
        end
    end)
end

if u51 ~= 0 then
    local _ = u43[u48[2] ]

    for v60 = 1, #u48 do
        if u43[u48[v60] ] == u50 then
            u50(u49)
            nadYsdRMnPeI()

            return
        end
    end

    local v61 = {
        'print',
        v42('\u{fffd}\6\u{fffd}I', 11, 3, '\u{fffd}R\u{fffd}\0189FW\u{fffd}c\u{fffd})[\u{fffd}\v\u{fffd}', 41),
        (v42('`\u{fffd}\19\u{fffd}', 12, 7, '/\u{fffd}\18\u{fffd}aS\u{fffd}\19n\u{fffd}\u{fffd}a\u{fffd}%\u{fffd}\u{fffd}m', 28)),
    }

    local function v72(p62, p63)
        if pcall(u43[u47], u43[p62], {}) then
            return true
        end
        if type(p63) == 'string' then
            if not u43[p63] then
                return false
            end

            local v64 = u43[p63]
            local u65 = false

            u43[p63] = function(_)
                u65 = true
            end

            local v66 = {
                __tostring = function()
                    u65 = true
                end,
            }
            local v67 = setmetatable({}, v66)

            pcall(u43[p62], v67)

            u43[p63] = v64

            return u65
        end
        if type(p63) == 'table' then
            local v68 = u43[p63[1] ][p63[2] ]
            local u69 = false

            u43[p63[1] ][p63[2] ] = function(_)
                u69 = true
            end

            local v70 = {
                __tostring = function()
                    u69 = true
                end,
            }
            local v71 = setmetatable({}, v70)

            pcall(u43[p62], v71)

            u43[p63[1] ][p63[2] ] = v68

            return u69
        end
    end

    for v73 = 1, #v61 do
        local _ = v73

        for v74 = 1, #u48 do
            if v72(u48[v74], v61[v73]) then
                u50(u49)
                nadYsdRMnPeI()

                return
            end
        end
    end

    local v75 = loadstring or load

    return v75(v75((v42('\u{fffd},\23<', 13, 8, ';V\u{fffd}\u{fffd}\22l\u{fffd}kx\u{fffd}', 17)))()(45, FrijkVHUzlHQnHOfR))(function(p76)
        return p76 ~= '' and 'Federal was here' or nbKaLlclYlBlpHF
    end)
end

u50('Your platform is unable to execute this script.')
nadYsdRMnPeI()
