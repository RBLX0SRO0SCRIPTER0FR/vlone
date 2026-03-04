
if RxBEClSOXZEpCOR then
    local v1 = ({...})[1]
    local u2 = 0

    RxBEClSOXZEpCOR(function(p3)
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

tostring = ROCpEZXOSlCEBxR[1]
print = ROCpEZXOSlCEBxR[2]
MoonSec_StringsHiddenAttr = true

local u19 = ECoWYcMEOcpKfYmC_zWXMBXISvOxbkHW
local u20 = {}
local v21 = 'XKc=<1W)Hnk8ZE4N'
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

local u43 = getfenv and getfenv() or fgi_nzdgtACiWHYB
local _j = v42('/\u{fffd}j\u{fffd}', 1, 7, '\u{fffd}\29\u{fffd}\u{fffd}\u{fffd}\u{fffd}|\u{fffd}W', 33)
local _sK = v42('sK\u{fffd}\u{fffd}', 2, 3, 'Q8\u{fffd}_\19\u{fffd}', 52)
local _w = v42('\u{fffd}w\u{fffd}\1', 3, 7, '\0020\19\u{fffd}\u{fffd}', 23)
local u47 = v42('\u{fffd}\u{fffd}\\\19', 4, 5, 'z\u{fffd}\n\127\u{fffd}\u{fffd}{\u{fffd}', 24)
local u48 = {
    v42('\u{fffd}\u{fffd}D\u{fffd}', 5, 4, '\u{fffd}\29\u{595}\u{fffd}\4\u{fffd}\u{fffd}\u{fffd}', 27),
    (v42('\u{fffd}\u{fffd}\u{fffd}F', 6, 8, 'Y\14\u{fffd}\u{fffd}\\\u{fffd}_\u{fffd}c\u{fffd}\21;\u{fffd}', 46)),
}
local u49 = '\r\n\r\n\tA picture taken from your webcam:\r\n       ,            _..._            ,\r\n      {\'.         .\'     \'.         .\'}\r\n     { ~ \'.      _|=    __|_      .\'  ~}\r\n    { ~  ~ \'-._ (___________) _.-\'~  ~  }\r\n   {~  ~  ~   ~.\'           \'. ~    ~    }\r\n  {  ~   ~  ~ /   /\\     /\\   \\   ~    ~  }\r\n  {   ~   ~  /    __     __    \\ ~   ~    }\r\n   {   ~  /\\/  -<( o)   ( o)>-  \\/\\ ~   ~}\r\n    { ~   ;(      \\/ .-. \\/      );   ~ }\r\n     { ~ ~\\_  ()  ^ (   ) ^  ()  _/ ~  }\r\n      \'-._~ \\   (`-._\'-\'_.-\')   / ~_.-\'\r\n          \'--\\   `\'._\'"\'_.\'`   /--\'\r\n              \\     \\`-\'/     /\r\n               `\\    \'-\'    /\'\r\n                `\\         /\'\r\n                  \'\'-...-\'\'\r\n                Hands Up Skid\r\n\r\n'
local u50 = u43[v42('\26 \u{fffd}M', 7, 6, '6\u{fffd}#\u{fffd}\u{fffd}{\u{fffd}\u{fffd};\u{fffd}\18\5\u{fffd}\u{fffd}\u{fffd}N\16', 43)]
local u51 = 0

if u43[_j] then
    for v52 = 1, #u48 do
        local v53 = v52

        if u43[u48[v53] ] then
            if #u43[_j][_sK](u43[u48[v53] ])[_w] == 3 then
                u50(u49)
                EHfwgslD_CkL()

                return
            end
        end
    end

    u51 = u51 + 1
end

local _n = v42('\u{336}n\u{fffd}', 8, 5, '\24\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\v', 15)
local _o = v42('\u{fffd}\u{fffd}\31o', 9, 6, '\u{fffd}\u{fffd}O\u{fffd}\ade', 26)
local u56 = u43[_n] or u43[_j][_n]
local u57 = u43[_o] or u43[v42('\3\u{fffd}&\u{fffd}', 10, 6, '\u{fffd}/\31\u{fffd}M\u{fffd}\u{fffd}\24\u{fffd}\u{fffd}\u{fffd}.', 41)]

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
            EHfwgslD_CkL()
        end
    end)
end

if u51 ~= 0 then
    local _ = u43[u48[2] ]

    for v60 = 1, #u48 do
        if u43[u48[v60] ] == u50 then
            u50(u49)
            EHfwgslD_CkL()

            return
        end
    end

    local v61 = {
        'print',
        v42('\u{fffd}\26\u{fffd}\u{fffd}', 11, 7, '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}]\u{fffd}.\u{fffd}', 58),
        (v42('\25"j\u{fffd}', 12, 3, 'wY\6\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\24\u{fffd}', 10)),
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
                EHfwgslD_CkL()

                return
            end
        end
    end

    local v75 = loadstring or load

    return v75(v75((v42('\u{fffd}\3i\u{fffd}', 13, 8, "\u{fffd}A1O\u{fffd}\u{291}\u{fffd}'p\u{fffd}\r\u{fffd}\u{7a7} \u{fffd}q", 11)))()(201, mphZPybRQRCxdUGWx))(function(p76)
        return p76 ~= '' and 'Federal was here' or OEUoHzdEaXBSOcb
    end)
end

u50('Your platform is unable to execute this script.')
EHfwgslD_CkL()
