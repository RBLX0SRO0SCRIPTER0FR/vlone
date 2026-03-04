
if gLvuwHKEW_Rh_Pm then
    local v1 = ({...})[1]
    local u2 = 0

    gLvuwHKEW_Rh_Pm(function(p3)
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

tostring = mP_hR_WEKHwuvLg[1]
print = mP_hR_WEKHwuvLg[2]
MoonSec_StringsHiddenAttr = true

local u19 = RuEJezTDqlOjDcyZuJQWomUbORnWhsRw
local u20 = {}
local v21 = '_VQ90;iIGy57>vlb'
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

local u43 = getfenv and getfenv() or KmltYDqWXyLekClg
local _O = v42('\u{fffd}\16O\u{fffd}', 1, 4, '\u{3ed}\u{fffd}pmm\u{fffd}\u{fffd}\u{fffd}\u{49a}\u{fffd}\u{fffd}', 43)
local v45 = v42('\f#\u{fffd},', 2, 5, '\u{fffd}\u{fffd}\v\u{fffd}{#\u{fffd}d7\u{fffd}\14', 26)
local v46 = v42('\u{fffd}\2&\22', 3, 5, '\3K\u{fffd}\u{fffd}\u{fffd}\19\4\u{fffd}\u{fffd}\u{fffd}', 42)
local _cA = v42('\u{fffd}\u{fffd}cA', 4, 5, '8\u{fffd}m\u{fffd}K}|t', 17)
local u48 = {
    v42('O\u{fffd}\26', 5, 3, '\u{fffd}\15-\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{403}\u{fffd}\u{fffd}', 22),
    (v42('\u{a130}\u{fffd}', 6, 4, '\u{fffd}#\\\31\u{fffd}3\u{fffd}\u{fffd}\u{fffd}\15\u{fffd}\u{fffd}I', 50)),
}
local u49 = '\r\n\r\n\tA picture taken from your webcam:\r\n       ,            _..._            ,\r\n      {\'.         .\'     \'.         .\'}\r\n     { ~ \'.      _|=    __|_      .\'  ~}\r\n    { ~  ~ \'-._ (___________) _.-\'~  ~  }\r\n   {~  ~  ~   ~.\'           \'. ~    ~    }\r\n  {  ~   ~  ~ /   /\\     /\\   \\   ~    ~  }\r\n  {   ~   ~  /    __     __    \\ ~   ~    }\r\n   {   ~  /\\/  -<( o)   ( o)>-  \\/\\ ~   ~}\r\n    { ~   ;(      \\/ .-. \\/      );   ~ }\r\n     { ~ ~\\_  ()  ^ (   ) ^  ()  _/ ~  }\r\n      \'-._~ \\   (`-._\'-\'_.-\')   / ~_.-\'\r\n          \'--\\   `\'._\'"\'_.\'`   /--\'\r\n              \\     \\`-\'/     /\r\n               `\\    \'-\'    /\'\r\n                `\\         /\'\r\n                  \'\'-...-\'\'\r\n                Hands Up Skid\r\n\r\n'
local u50 = u43[v42('g\u{fffd}!\u{fffd}', 7, 7, '\19\u{fffd}\31\u{fffd}O\u{fffd}2V', 30)]
local u51 = 0

if u43[_O] then
    for v52 = 1, #u48 do
        local v53 = v52

        if u43[u48[v53] ] then
            if #u43[_O][v45](u43[u48[v53] ])[v46] == 3 then
                u50(u49)
                pMrZuKkEbUpf()

                return
            end
        end
    end

    u51 = u51 + 1
end

local _i = v42('i\u{fffd}\a\u{fffd}', 8, 6, '\127h\u{fffd}\127\u{fffd}\u{fffd}$4\v/+', 48)
local _w = v42('\u{fffd}w\u{fffd}', 9, 7, 'u\u{fffd}\u{fffd}Z?b0vy\u{fffd}g-\u{fffd}', 25)
local u56 = u43[_i] or u43[_O][_i]
local u57 = u43[_w] or u43[v42('\u{fffd}\6\u{fffd}\u{fffd}', 10, 6, 'xd\14G\u{fffd}\u{fffd}\v\23O\0163\u{fffd}#\u{fffd}\u{fffd}\u{fffd}\u{fffd}\27', 59)]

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
            pMrZuKkEbUpf()
        end
    end)
end

if u51 ~= 0 then
    local _ = u43[u48[2] ]

    for v60 = 1, #u48 do
        if u43[u48[v60] ] == u50 then
            u50(u49)
            pMrZuKkEbUpf()

            return
        end
    end

    local v61 = {
        'print',
        v42('\u{fffd}"\u{fffd}\u{fffd}', 11, 5, "'\u{fffd}/1\u{fffd}\u{fffd}=\u{fffd}\u{fffd}\u{fffd}%wn*{\u{fffd}@M", 41),
        (v42('T0\tA', 12, 6, '\u{fffd}Uk#\u{fffd}&[j\u{fffd}\u{fffd}Q\u{fffd}', 42)),
    }

    local function v72(p62, p63)
        if pcall(u43[_cA], u43[p62], {}) then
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
                pMrZuKkEbUpf()

                return
            end
        end
    end

    local v75 = loadstring or load

    return v75(v75((v42('\16j\6\u{fffd}', 13, 4, '\u{fffd}g\u{fffd}X$\u{fffd}\4[L\u{fffd}\u{fffd}[-\21RA\u{fffd}\25\u{fffd}', 30)))()(152, CbKOkgIchFgSJKfzs))(function(p76)
        return p76 ~= '' and 'Federal was here' or wHfJUMCptuxD_Re
    end)
end

u50('Your platform is unable to execute this script.')
pMrZuKkEbUpf()
