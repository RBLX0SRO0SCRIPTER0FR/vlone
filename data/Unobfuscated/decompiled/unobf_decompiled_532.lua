
local u1 = nil

u1 = hookfunction(getfenv, function(p2)
    return p2 == 1 and {
        'Environment is protected',
    } or u1(p2)
end)

local u3 = clonefunction(loadstring)
local u4 = syn and syn.request or (http and http.request or http_request or (fluxus and fluxus.request or request))

local function u6(p5)
    print('Requesting : ' .. p5)

    return u4({
        Url = p5,
        Method = 'GET',
    }).Body
end

function load(p7)
    return u3(u6(p7))()
end

local u8 = {
    ['\\'] = '\\',
    ['"'] = '"',
    ['\b'] = 'b',
    ['\f'] = 'f',
    ['\n'] = 'n',
    ['\r'] = 'r',
    ['\t'] = 't',
}
local v9, v10, v11 = pairs(u8)
local u12 = u6
local u13 = {
    ['/'] = '/',
}
local u14 = nil
local u15 = {
    _version = '0.1.2',
}

while true do
    local v16

    v11, v16 = v9(v10, v11)

    if v11 == nil then
        break
    end

    u13[v16] = v11
end

local function u18(p17)
    return '\\' .. (u8[p17] or string.format('u%04x', p17:byte()))
end

local u37 = {
    ['nil'] = function(_)
        return 'null'
    end,
    table = function(p19, p20)
        local v21 = {}
        local v22 = p20 or {}

        if v22[p19] then
            error('circular reference')
        end

        v22[p19] = true

        if rawget(p19, 1) == nil and next(p19) ~= nil then
            local v23, v24, v25 = pairs(p19)

            while true do
                local v26

                v25, v26 = v23(v24, v25)

                if v25 == nil then
                    break
                end
                if type(v25) ~= 'string' then
                    error('invalid table: mixed or invalid key types')
                end

                table.insert(v21, u14(v25, v22) .. ':' .. u14(v26, v22))
            end

            v22[p19] = nil

            return '{' .. table.concat(v21, ',') .. '}'
        end

        local v27, v28, v29 = pairs(p19)
        local v30 = 0

        while true do
            v29 = v27(v28, v29)

            if v29 == nil then
                break
            end
            if type(v29) ~= 'number' then
                error('invalid table: mixed or invalid key types')
            end

            v30 = v30 + 1
        end

        if v30 ~= #p19 then
            error('invalid table: sparse array')
        end

        local v31, v32, v33 = ipairs(p19)

        while true do
            local v34

            v33, v34 = v31(v32, v33)

            if v33 == nil then
                break
            end

            table.insert(v21, u14(v34, v22))
        end

        v22[p19] = nil

        return '[' .. table.concat(v21, ',') .. ']'
    end,
    string = function(p35)
        return '"' .. p35:gsub('[%z\1-\31\\"]', u18) .. '"'
    end,
    number = function(p36)
        if p36 ~= p36 or (p36 <= -math.huge or math.huge <= p36) then
            error("unexpected number value '" .. tostring(p36) .. "'")
        end

        return string.format('%.14g', p36)
    end,
    boolean = tostring,
}

local function u42(p38, p39)
    local v40 = type(p38)
    local v41 = u37[v40]

    if v41 then
        return v41(p38, p39)
    end

    error("unexpected type '" .. v40 .. "'")
end

function u15.encode(p43)
    return u42(p43)
end

local u44 = nil

local function v47(...)
    local v45 = {}

    for v46 = 1, select('#', ...)do
        v45[select(v46, ...)] = true
    end

    return v45
end

local u48 = v47(' ', '\t', '\r', '\n')
local u49 = v47(' ', '\t', '\r', '\n', ']', '}', ',')
local u50 = v47('\\', '/', '"', 'b', 'f', 'n', 'r', 't', 'u')
local _true = v47('true', 'false', 'null')
local u52 = {
    ['true'] = true,
    ['false'] = false,
    null = nil,
}

local function u58(p53, p54, p55, p56)
    for v57 = p54, #p53 do
        if p55[p53:sub(v57, v57)] ~= p56 then
            return v57
        end
    end

    return #p53 + 1
end
local function u65(p59, p60, p61)
    local v62 = 1
    local v63 = 1

    for v64 = 1, p60 - 1 do
        v62 = v62 + 1

        if p59:sub(v64, v64) == '\n' then
            v63 = v63 + 1
            v62 = 1
        end
    end

    error(string.format('%s at line %d col %d', p61, v63, v62))
end
local function u68(p66)
    local _floor = math.floor

    if p66 <= 127 then
        return string.char(p66)
    end
    if p66 <= 2047 then
        return string.char(_floor(p66 / 64) + 192, p66 % 64 + 128)
    end
    if p66 <= 65535 then
        return string.char(_floor(p66 / 4096) + 224, _floor(p66 % 4096 / 64) + 128, p66 % 64 + 128)
    end
    if p66 <= 1114111 then
        return string.char(_floor(p66 / 262144) + 240, _floor(p66 % 262144 / 4096) + 128, _floor(p66 % 4096 / 64) + 128, p66 % 64 + 128)
    end

    error(string.format("invalid unicode codepoint '%x'", p66))
end
local function u72(p69)
    local v70 = tonumber(p69:sub(1, 4), 16)
    local v71 = tonumber(p69:sub(7, 10), 16)

    if v71 then
        return u68((v70 - 55296) * 1024 + (v71 - 56320) + 65536)
    else
        return u68(v70)
    end
end
local function v78(p73, p74)
    local v75 = u58(p73, p74, u49)
    local v76 = p73:sub(p74, v75 - 1)
    local v77 = tonumber(v76)

    if not v77 then
        u65(p73, p74, "invalid number '" .. v76 .. "'")
    end

    return v77, v75
end
local function v83(p79, p80)
    local v81 = u58(p79, p80, u49)
    local v82 = p79:sub(p80, v81 - 1)

    if not _true[v82] then
        u65(p79, p80, "invalid literal '" .. v82 .. "'")
    end

    return u52[v82], v81
end

local u115 = {
    ['"'] = function(p84, p85)
        local v86 = p85 + 1
        local v87 = v86
        local v88 = ''

        while v86 <= #p84 do
            local v89 = p84:byte(v86)

            if v89 < 32 then
                u65(p84, v86, 'control character in string')
            elseif v89 == 92 then
                local v90 = v88 .. p84:sub(v87, v86 - 1)

                v86 = v86 + 1

                local v91 = p84:sub(v86, v86)

                if v91 == 'u' then
                    local v92 = p84:match('^[dD][89aAbB]%x%x\\u%x%x%x%x', v86 + 1) or (p84:match('^%x%x%x%x', v86 + 1) or u65(p84, v86 - 1, 'invalid unicode escape in string'))

                    v88 = v90 .. u72(v92)
                    v86 = v86 + #v92
                else
                    if not u50[v91] then
                        u65(p84, v86 - 1, "invalid escape char '" .. v91 .. "' in string")
                    end

                    v88 = v90 .. u13[v91]
                end

                v87 = v86 + 1
            elseif v89 == 34 then
                return v88 .. p84:sub(v87, v86 - 1), v86 + 1
            end

            v86 = v86 + 1
        end

        u65(p84, p85, 'expected closing quote for string')
    end,
    ['0'] = v78,
    ['1'] = v78,
    ['2'] = v78,
    ['3'] = v78,
    ['4'] = v78,
    ['5'] = v78,
    ['6'] = v78,
    ['7'] = v78,
    ['8'] = v78,
    ['9'] = v78,
    ['-'] = v78,
    t = v83,
    f = v83,
    n = v83,
    ['['] = function(p93, p94)
        local v95 = p94 + 1
        local v96 = {}
        local v97 = 1

        while true do
            local v98 = u58(p93, v95, u48, true)

            if p93:sub(v98, v98) == ']' then
                v95 = v98 + 1

                break
            end

            local v99, v100 = u44(p93, v98)

            v96[v97] = v99
            v97 = v97 + 1

            local v101 = u58(p93, v100, u48, true)
            local v102 = p93:sub(v101, v101)

            v95 = v101 + 1

            if v102 == ']' then
                break
            end
            if v102 ~= ',' then
                u65(p93, v95, "expected ']' or ','")
            end
        end

        return v96, v95
    end,
    ['{'] = function(p103, p104)
        local v105 = p104 + 1
        local v106 = {}

        while true do
            local v107 = u58(p103, v105, u48, true)

            if p103:sub(v107, v107) == '}' then
                v105 = v107 + 1

                break
            end
            if p103:sub(v107, v107) ~= '"' then
                u65(p103, v107, 'expected string for key')
            end

            local v108, v109 = u44(p103, v107)
            local v110 = u58(p103, v109, u48, true)

            if p103:sub(v110, v110) ~= ':' then
                u65(p103, v110, "expected ':' after key")
            end

            local v111, v112 = u44(p103, (u58(p103, v110 + 1, u48, true)))

            v106[v108] = v111

            local v113 = u58(p103, v112, u48, true)
            local v114 = p103:sub(v113, v113)

            v105 = v113 + 1

            if v114 == '}' then
                break
            end
            if v114 ~= ',' then
                u65(p103, v105, "expected '}' or ','")
            end
        end

        return v106, v105
    end,
}

u44 = function(p116, p117)
    local v118 = p116:sub(p117, p117)
    local v119 = u115[v118]

    if v119 then
        return v119(p116, p117)
    end

    u65(p116, p117, "unexpected character '" .. v118 .. "'")
end

function u15.decode(p120)
    if type(p120) ~= 'string' then
        error('expected argument of type string, got ' .. type(p120))
    end

    local v121, v122 = u44(p120, u58(p120, 1, u48, true))
    local v123 = u58(p120, v122, u48, true)

    if v123 <= #p120 then
        u65(p120, v123, 'trailing garbage')
    end

    return v121
end

local function u128(...)
    local v124 = u15.decode(...)
    local v127 = {
        __index = function(p125, p126)
            if debug.getinfo(2).func == u15.decode then
                return rawget(p125, p126)
            end

            warn('Fatal error occured !')
        end,
        __newindex = function(_, _, _)
            error('Attempt to modify read-only  result', 2)
        end,
        __metatable = false,
    }

    return setmetatable(v124, v127)
end

task.spawn(function()
    u12('https://raw.githubusercontent.com/olympusx00/1/main/2')
end)

local v129 = getgenv()
local v130 = not (setclipboard or toclipboard) and (not set_clipboard and Clipboard)

if v130 then
    v130 = Clipboard.set
end

v129.setclipboard = v130

local function u132()
    local v131

    if identifyexecutor and identifyexecutor() == 'Delta, Android' then
        v131 = gethwid()
    else
        v131 = game:GetService('RbxAnalyticsService'):GetClientId()
    end

    return string.gsub(v131, '-', '')
end

local u133 = nil

local function u136(p134)
    if p134 == nil then
        return clientId
    end
    if type(p134) == 'string' then
        local v135 = string.lower(p134)

        if v135 == 'ip' then
            if not u133 then
                u133 = game:HttpGet('https://api.keyrblx.com/utils/get_ip_hash')
            end

            return u133
        end

        local _ = v135 == 'clientid'
    end
end

local u137 = u128(u12('https://raw.githubusercontent.com/MaGiXxScripter0/keysystemv2api/master/data.json'))
local _httpsrawgithubusercontentcomolympusx001main1 = load('https://raw.githubusercontent.com/olympusx00/1/main/1')
local u139 = '981523495843963209324'
local u140 = '17826318276412637812'
local u141 = '1297319287472165312'
local v142 = {}
local u143 = {}

v142['\0Set\0'] = function(p144)
    u143.application = p144.ApplicationName
    u143.authtype = p144.AuthType
    u143.truedata = p144.TrueData
    u143.falsedata = p144.FalseData
    u143.debug = p144.Debug or false

    warn('=======================================')
    warn('Welcome to keyrblx !')
    warn('Library Version: ' .. (getgenv().LibVersion or '2.0.0'))
    warn('Executor : ' .. tostring(identifyexecutor()))
    warn('Status : online')
    warn('=======================================')
end

function u143.Debug(p145, p146)
    if p145.debug then
        warn('[DEBUG] ', p146)
    end
end

v142['\0GetKey\0'] = function()
    local v147 = u136(u143.authtype)

    u143:Debug('Your current HWID : ' .. v147)

    return u137.url_root .. '/getkey/' .. u143.application .. '?hwid=' .. v147
end
v142['\0VerifyPremiumKey\0'] = function(p148)
    local v149 = u136(u143.authtype)

    u143:Debug('Your current HWID : ' .. v149)
    u143:Debug('User key : ' .. p148)
    u143:Debug('Application : ' .. u143.application)

    local v150 = u12(u137.api_url .. '/key/premium_key_protected?key=' .. p148 .. '&name=' .. u143.application .. '&hwid=' .. v149)

    if v150 == '{"detail":"Not Found"}' then
        return u143.falsedata
    else
        u143:Debug('Hashed result : ' .. v150)

        local v151 = p148 .. v149

        if _httpsrawgithubusercontentcomolympusx001main1.hmac(_httpsrawgithubusercontentcomolympusx001main1.sha512, u141, v151) ~= v150 then
            return u143.falsedata
        else
            return u143.truedata
        end
    end
end
v142['\0VerifyDefaultKey\0'] = function(p152)
    local v153 = u136(u143.authtype)

    u143:Debug('Your current HWID : ' .. v153)
    u143:Debug('User key : ' .. p152)
    u143:Debug('Application : ' .. u143.application)

    local v154 = u12(u137.api_url .. '/key/default_key_protected?key=' .. p152 .. '&name=' .. u143.application .. '&hwid=' .. v153)

    if v154 == '{"detail":"Not Found"}' then
        local v155 = u12('https://api.keyrblx.com/utils/hashlib?text=' .. u143.falsedata .. '&type=sha1')
        local v156, _ = XOR_Encode(v155, u143.key, '-')

        return v156
    else
        u143:Debug('Hashed result : ' .. v154)

        local v157 = p152 .. v153
        local v158 = u140

        if _httpsrawgithubusercontentcomolympusx001main1.hmac(_httpsrawgithubusercontentcomolympusx001main1.sha512, v158, v157) ~= v154 then
            return u143.falsedata
        else
            return u143.truedata
        end
    end
end
v142['\0VerifyKey\0'] = function(p159)
    local v160 = u136(u143.authtype)

    u143:Debug('Your current HWID : ' .. v160)
    u143:Debug('User key : ' .. p159)
    u143:Debug('Application : ' .. u143.application)

    local v161 = u12(u137.api_url .. '/key/protected?key=' .. p159 .. '&name=' .. u143.application .. '&hwid=' .. v160)

    warn('result : ' .. v161)

    if v161 == '{"detail":"Not Found"}' then
        return u143.falsedata
    else
        u143:Debug('Hashed result : ' .. v161)

        local v162 = p159 .. v160
        local v163 = u139

        if _httpsrawgithubusercontentcomolympusx001main1.hmac(_httpsrawgithubusercontentcomolympusx001main1.sha512, v163, v162) ~= v161 then
            return u143.falsedata
        else
            return u143.truedata
        end
    end
end
v142['\0GetPremiumKeyData\0'] = function(p164)
    local v165 = u136(u143.authtype)

    return u128(u12(u137.api_url .. '/premium_key/me?name=' .. u143.application .. '&key=' .. p164 .. '&hwid=' .. v165))
end
v142['\0GetKeyData\0'] = function(p166)
    local v167 = u136(u143.authtype)

    return u128(u12(u137.api_url .. '/key/me?name=' .. u143.application .. '&key=' .. p166 .. '&hwid=' .. v167))
end
v142['\0GetApplicationData\0'] = function()
    return u128(u12('https://api.keyrblx.com/api/application/get?name=' .. u143.application))
end

local v168 = {
    Set = v142['\0Set\0'],
    GetKey = v142['\0GetKey\0'],
    VerifyPremiumKey = v142['\0VerifyPremiumKey\0'],
    VerifyDefaultKey = v142['\0VerifyDefaultKey\0'],
    VerifyKey = v142['\0VerifyKey\0'],
    GetPremiumKeyData = v142['\0GetPremiumKeyData\0'],
    GetKeyData = v142['\0GetKeyData\0'],
    GetApplicationData = v142['\0GetApplicationData\0'],
}

setmetatable(v168, {
    __index = function(p169, p170)
        return rawget(p169, p170)
    end,
    __newindex = function(p171, p172, p173)
        if getfenv(2) ~= p173 then
            error('This metatable is protected', 2)
        end

        rawset(p171, p172, p173)
    end,
    __metatable = 'This metatable is protected.',
})

return v168
