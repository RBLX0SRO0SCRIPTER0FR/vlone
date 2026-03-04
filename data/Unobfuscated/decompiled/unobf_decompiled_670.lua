
local v1 = debug

getgenv().debug = nil
debug = {}

function debug.getinfo(p2)
    return p2 and {
        source = '=(mock function source)',
        short_src = 'mock_func.lua',
        linedefined = 2,
        lastlinedefined = 4,
        what = 'Lua',
        name = 'mock_function',
        currentline = 3,
    } or {
        source = '=(mock source)',
        short_src = 'mock.lua',
        linedefined = 1,
        lastlinedefined = 1,
        what = 'main',
        name = 'main',
        currentline = 10,
    }
end

local v3, v4, v5 = pairs(v1)

while true do
    local v6, v7 = v3(v4, v5)

    if v6 == nil then
        break
    end

    v5 = v6

    if v6 ~= 'getinfo' then
        debug[v6] = v7
    end
end

local u11 = (function(p8)
    local v9, v10 = pcall(function()
        return game:HttpGet(p8)
    end)

    if v9 then
        return loadstring(v10)()
    else
        return nil
    end
end)('https://raw.githubusercontent.com/notpoiu/Scripts/main/utils/console/main.lua') or (getgenv().console_utils or {
    custom_print = print,
    custom_console_progressbar = function(_)
        return {
            update_message = function() end,
            update_progress = function() end,
            cleanup = function() end,
        }
    end,
})
local u12 = toclipboard or setclipboard
local u13 = {
    Colors = {
        Red = '255,0,0',
        Green = '0,255,0',
        Blue = '0,122,255',
        Purple = '170,0,255',
        Cyan = '33,161,163',
        Orange = '255,165,0',
        Yellow = '255,255,0',
        White = '255,255,255',
        Gray = '128,128,128',
    },
}

local function u23(p14, p15, p16)
    local v17 = p16 or 14
    local v18 = u13.Colors[p14]

    if v18 then
        local _ddd, v20, v21 = v18:match('(%d+),(%d+),(%d+)')

        if _ddd and (v20 and v21) then
            local _fontcolorrgbssizedsfont = string.format('<font color="rgb(%s)" size="%d">%s</font>', v18, v17, tostring(p15))

            if u11 and u11.custom_print then
                u11.custom_print({
                    message = p15,
                    color = Color3.fromRGB(tonumber(_ddd), tonumber(v20), tonumber(v21)),
                })
            else
                print(_fontcolorrgbssizedsfont)
            end
        else
            warn('Invalid RGB format for color: ' .. tostring(p14))
        end
    else
        warn('Invalid color: ' .. tostring(p14))

        return
    end
end
local function u25()
    local v24 = getgenv()

    v24.islclosure = nil
    v24.isexecutorclosure = nil
    v24.isfunctionhooked = nil
    v24.isourclosure = nil
end

local u26 = {}
local u27 = 0

local function u39(p28, p29)
    if type(p28) ~= 'table' then
        return tostring(p28)
    end

    local v30 = p29 or 0
    local v31 = string.rep('  ', v30)
    local v32, v33, v34 = pairs(p28)
    local v35 = '{\n'

    while true do
        local v36

        v34, v36 = v32(v33, v34)

        if v34 == nil then
            break
        end

        local v37 = v35 .. v31 .. '  ' .. tostring(v34) .. ': '
        local v38

        if type(v36) ~= 'table' then
            v38 = v37 .. tostring(v36)
        else
            v38 = v37 .. u39(v36, v30 + 1)
        end

        v35 = v38 .. '\n'
    end

    return v35 .. v31 .. '}'
end
local function u77(p40, p41, p42, p43)
    local v44 = (os.clock() - p42) * 1000

    u27 = u27 + 1

    local __03d = string.format('%03d', u27)
    local v46 = u11.custom_console_progressbar({
        msg = string.format('%s Request: %s', p43 and 'HttpGet' or 'HTTP', p40.Url or 'N/A'),
        color = Color3.fromRGB(33, 161, 163),
    })

    v46.update_progress(25)

    local v47 = {
        timestamp = os.date('%Y-%m-%d %H:%M:%S'),
        requestId = __03d,
        duration = v44,
        request = {
            method = p40.Method or 'GET',
            url = p40.Url,
            headers = p40.Headers or {},
            body = p40.Body or p40.Data,
        },
        response = p41,
    }

    u26[__03d] = {
        formatted = game:GetService('HttpService'):JSONEncode(v47),
        timestamp = os.date('%H:%M:%S'),
    }

    v46.update_progress(50)
    u23('Blue', string.rep('\u{fffd}\u{fffd}', 65), 16)
    u23('Purple', '\u{fffd}\u{fffd} ' .. (p43 and 'HttpGet' or 'HTTP') .. ' Request #' .. __03d .. ' \u{26a1}  [' .. os.date('%H:%M:%S') .. ']', 16)
    u23('Blue', string.rep('\u{fffd}\u{fffd}', 65), 16)
    u23('Cyan', '\u{fffd}\u{fffd} Basic Info:', 15)
    u23('Orange', '  \u{2022} Method: ' .. (p40.Method or 'GET'))
    u23('Orange', '  \u{2022} URL: ' .. (p40.Url or 'N/A'))
    u23('Orange', string.format('  \u{2022} Duration: %.2f ms', v44))
    v46.update_progress(75)

    if p40.Headers then
        u23('Cyan', '\n\u{27a4} Request Headers:', 15)

        local v48, v49, v50 = pairs(p40.Headers)

        while true do
            local v51

            v50, v51 = v48(v49, v50)

            if v50 == nil then
                break
            end

            u23('Green', '  \u{2022} ' .. v50 .. ': ' .. tostring(v51))
        end
    end

    local v52 = p40.Body or p40.Data

    if v52 then
        u23('Cyan', '\n\u{27a4} Request Body:', 15)

        if type(v52) ~= 'table' then
            local v53 = tostring(v52)
            local v54 = 80

            for v55 = 1, #v53, v54 do
                u23('Green', '  ' .. v53:sub(v55, v55 + v54 - 1))
            end
        else
            local v56, v57, v58 = string.gmatch(u39(v52, 1), '[^\n]+')

            while true do
                v58 = v56(v57, v58)

                if v58 == nil then
                    break
                end

                u23('Green', '  ' .. v58)
            end
        end
    end
    if p41 then
        u23('Cyan', '\n\u{27a4} Response:', 15)

        local function u67(p59)
            if not p59 or type(p59) ~= 'string' then
                return nil
            end

            local v61, v62, v63 = ipairs({
                function()
                    return game:GetService('HttpService'):JSONDecode(p59)
                end,
                function()
                    p59 = p59:gsub('^%s+', ''):gsub('%s+$', '')

                    return game:GetService('HttpService'):JSONDecode(p59)
                end,
                function()
                    local v60 = p59:gsub('\\"', '"')

                    return game:GetService('HttpService'):JSONDecode(v60)
                end,
            })

            while true do
                local v64

                v63, v64 = v61(v62, v63)

                if v63 == nil then
                    break
                end

                local v65, v66 = pcall(v64)

                if v65 and type(v66) == 'table' then
                    return v66
                end
            end

            return nil
        end

        local v68, v69 = pcall(function()
            return u67(p41)
        end)

        if v68 and type(v69) == 'table' then
            u23('Yellow', '  [Decoded JSON Response]')

            local v70, v71, v72 = string.gmatch(u39(v69, 1), '[^\n]+')

            while true do
                v72 = v70(v71, v72)

                if v72 == nil then
                    break
                end

                u23('Green', '  ' .. v72)
            end
        else
            u23('Yellow', '  [Raw Response - JSON Decode Failed]')

            local v73 = tostring(p41)
            local v74 = #v73

            if v74 > 2000 then
                local v75 = v73:sub(1, 1000)
                local v76 = v73:sub(v74 - 999, v74)

                u23('Green', '  ' .. v75)
                u23('Gray', '  ... [truncated] ...')
                u23('Green', '  ' .. v76)
            else
                u23('Green', '  ' .. v73)
            end
        end
    end

    v46.update_progress(100)
    v46.cleanup()
    u23('Blue', string.rep('\u{fffd}\u{fffd}', 65), 16)
end
local function u93(p78)
    if type(p78) ~= 'string' then
        return 'Invalid JSON input'
    end

    local v79, v80 = pcall(function()
        return game:GetService('HttpService'):JSONDecode(p78)
    end)

    if not v79 then
        return 'Invalid JSON format: ' .. tostring(v80)
    end

    local function u92(p81, p82)
        local v83 = p82 or 0
        local v84 = string.rep('  ', v83)
        local v85, v86, v87 = pairs(p81)
        local v88 = '{\n'

        while true do
            local v89

            v87, v89 = v85(v86, v87)

            if v87 == nil then
                break
            end

            local v90 = type(v87) == 'string' and '"' .. v87 .. '"' or tostring(v87)
            local v91

            if type(v89) ~= 'table' then
                if type(v89) ~= 'string' then
                    if type(v89) ~= 'boolean' then
                        if type(v89) ~= 'number' then
                            v91 = '"' .. tostring(v89) .. '"'
                        else
                            v91 = tostring(v89)
                        end
                    else
                        v91 = tostring(v89)
                    end
                else
                    v91 = '"' .. v89:gsub('"', '\\"') .. '"'
                end
            else
                v91 = u92(v89, v83 + 1)
            end

            v88 = v88 .. v84 .. '  ' .. v90 .. ': ' .. v91 .. ',\n'
        end

        return v88:sub(1, -3) .. '\n' .. v84 .. '}'
    end

    return u92(v80)
end
local function v97(p94)
    local v95 = u26[p94]

    if v95 then
        local _http_spy_request_s_sjson = string.format('http_spy_request_%s_%s.json', p94, os.date('%Y%m%d_%H%M%S'))

        if writefile then
            writefile('HttpSpyVenox/' .. _http_spy_request_s_sjson, (u93(v95.formatted)))
            u23('Green', '\u{fffd}\u{fffd} Request ' .. p94 .. ' saved to ' .. _http_spy_request_s_sjson)
        else
            u23('Red', 'X writefile function not available!')
        end
    else
        u23('Red', 'X request not found!')
    end
end
local function v100(p98)
    local v99 = u26[p98]

    if v99 then
        if u12 then
            u12(u93(v99.formatted))
            u23('Green', '\u{fffd}\u{fffd} Request ' .. p98 .. ' copied to clipboard!')
        else
            u23('Red', 'X toclipboard function not available!')
        end
    else
        u23('Red', 'X request not found!')
    end
end
local function v125()
    u25()

    local _request = getgenv().request
    local u102 = {
        HttpGet = false,
        HttpGetAsync = false,
        HttpPost = false,
        HttpPostAsync = false,
    }

    pcall(function()
        if hookmetamethod then
            local u103 = nil

            u103 = hookmetamethod(game, '__namecall', function(p104, ...)
                local v105 = getnamecallmethod()
                local v106 = table.pack(...)
                local v107 = u103(p104, table.unpack(v106, 1, v106.n))

                if not u102[v105] and (v105 == 'HttpGet' or (v105 == 'HttpGetAsync' or (v105 == 'HttpPost' or v105 == 'HttpPostAsync'))) and v106[1] then
                    local v108 = os.clock()

                    u77({
                        Url = v106[1],
                    }, v107, v108, true)

                    u102[v105] = true

                    u23('Green', '\u{fffd}\u{fffd} ' .. v105 .. ' namecall logging enabled!')
                end

                return v107
            end)
        end
    end)
    pcall(function()
        if hookfunction then
            local function v115(p109)
                local u110 = not u102[p109] and game:GetService('HttpService')[p109]

                if u110 then
                    hookfunction(u110, function(p111, p112, ...)
                        local v113 = table.pack(...)
                        local v114 = u110(p111, p112, table.unpack(v113, 1, v113.n))

                        u77({Url = p112}, v114, os.clock(), true)

                        return v114
                    end)

                    u102[p109] = true

                    u23('Green', '\u{fffd}\u{fffd} ' .. p109 .. ' function logging enabled!')
                end
            end

            v115('HttpGet')
            v115('HttpGetAsync')
            v115('HttpPost')
            v115('HttpPostAsync')
        end
    end)

    getgenv().request = function(p116)
        print(p116.Url)

        local v117 = os.clock()
        local v118 = type(p116) ~= 'table' and {
            Url = tostring(p116),
            Method = 'GET',
        } or p116
        local v119 = _request(v118)

        u77(v118, v119, v117, false)

        return v119
    end
    getgenv().httprequest = getgenv().request
    getgenv().httpRequest = getgenv().request
    getgenv().http_request = getgenv().request

    local u121 = getgenv().HttpGet or function(p120)
        return p120
    end

    getgenv().HttpGet = function(p122)
        print('HttpGet(): ' .. p122)

        return u121(p122)
    end
    getgenv().HttpPost = getgenv().request
    getgenv().http = getgenv().http or {}
    getgenv().http.request = getgenv().http.request or function(p123)
        return p123
    end
    getgenv().http.request = getgenv().request
    getgenv().WebSocket = getgenv().WebSocket or {}
    getgenv().WebSocket.connect = function(p124)
        print('websocket.connect: ' .. p124)

        return true
    end

    if syn then
        getgenv().syn.request = getgenv().request
    end
    if fluxus then
        getgenv().fluxus.request = getgenv().request
    end
end

local u126 = game

game = nil

local v133 = {
    __index = function(_, p127)
        local u128 = u126[p127]

        return (p127 == 'HttpGet' or p127 == 'HttpGetAsync') and function(_, p129, ...)
            local v130 = os.clock()
            local v131 = {
                Url = tostring(p129),
                Method = 'GET',
            }
            local v132 = u126[p127](u126, p129, ...)

            u77(v131, v132, v130, true)

            return v132
        end or (type(u128) == 'function' and function(_, ...)
            return u128(u126, ...)
        end or u128)
    end,
}

game = setmetatable({}, v133)
getgenv().copyRequest = v100
getgenv().saveRequest = v97
getgenv().getRequestHistory = function()
    u23('Purple', 'Request History:', 16)

    local v134, v135, v136 = pairs(u26)

    while true do
        local v137

        v136, v137 = v134(v135, v136)

        if v136 == nil then
            break
        end

        u23('Green', string.format('[%s] Request #%s', v137.timestamp, v136))
    end
end

if u13.Enable then
    u13.Enable()
end

u23('Blue', string.rep('\u{fffd}\u{fffd}', 65), 16)
u23('Purple', '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} HTTP Spy Initialized', 16)
u23('Gray', 'made by venox - logging all HTTP traffic...', 14)
u23('Green', 'Commands available:', 14)
u23('Gray', '\u{fffd}\u{fffd} copyRequest("requestId") - Copy request to clipboard')
u23('Gray', '\u{fffd}\u{fffd} saveRequest("requestId") - Save request to file')
u23('Gray', '\u{fffd}\u{fffd} getRequestHistory() - Show all logged requests')
u23('Green', '\u{fffd}\u{fffd} HTTP Spy is now logging all requests~!', 14)
u23('Gray', 'Logging: Full request & response details, headers, body data')
u23('Blue', string.rep('\u{fffd}\u{fffd}', 65), 16)
v125()
