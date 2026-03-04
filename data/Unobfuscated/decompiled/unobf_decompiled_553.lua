
local v1, v2, v3 = pairs({
    debug = {
        'debug.getconstant',
        'debug.getconstants',
        'debug.getinfo',
        'debug.getproto',
        'debug.getprotos',
        'debug.getstack',
        'debug.getupvalue',
        'debug.getupvalues',
        'debug.setconstant',
        'debug.setstack',
        'debug.setupvalue',
    },
    crypt = {
        'crypt.base64encode',
        'crypt.base64decode',
        'crypt.encrypt',
        'crypt.decrypt',
        'crypt.generatebytes',
        'crypt.generatekey',
        'crypt.hash',
    },
    rconsole = {
        'rconsoleclear',
        'rconsolecreate',
        'rconsoledestroy',
        'rconsoleinput',
        'rconsoleprint',
        'rconsolesettitle',
    },
    cache = {
        'cache.invalidate',
        'cache.iscached',
        'cache.replace',
    },
    misc = {
        'getGlobal',
        'cloneref',
        'compareinstances',
        'checkcaller',
        'clonefunction',
        'getcallingscript',
        'getscriptclosure',
        'hookfunction',
        'iscclosure',
        'islclosure',
        'isexecutorclosure',
        'loadstring',
        'newcclosure',
        'getcallbackvalue',
        'getconnections',
        'getcustomasset',
        'gethiddenproperty',
        'sethiddenproperty',
        'gethui',
        'getinstances',
        'getnilinstances',
        'isscriptable',
        'setscriptable',
        'setrbxclipboard',
        'getrawmetatable',
        'hookmetamethod',
        'getnamecallmethod',
        'isreadonly',
        'setrawmetatable',
        'setreadonly',
        'identifyexecutor',
        'lz4compress',
        'lz4decompress',
        'messagebox',
        'queue_on_teleport',
        'request',
        'setclipboard',
        'setfpscap',
        'getgc',
        'getgenv',
        'getloadedmodules',
        'getrenv',
        'getrunningscripts',
        'getscriptbytecode',
        'getscripthash',
        'getscripts',
        'getsenv',
        'getthreadidentity',
        'setthreadidentity',
        'isrbxactive',
        'mouse1click',
        'mouse1press',
        'mouse1release',
        'mouse2click',
        'mouse2press',
        'mouse2release',
        'mousemoveabs',
        'mousemoverel',
        'mousescroll',
        'fireclickdetector',
        'readfile',
        'listfiles',
        'writefile',
        'makefolder',
        'appendfile',
        'isfile',
        'isfolder',
        'delfolder',
        'delfile',
        'loadfile',
        'dofile',
        'Drawing.new',
        'isrenderobj',
        'getrenderproperty',
        'setrenderproperty',
        'cleardrawcache',
        'WebSocket.connect',
    },
})
local v4 = {}
local v5 = 0
local v6 = 0
local v7 = {
    ['crypt.encrypt'] = true,
    ['crypt.decrypt'] = true,
    request = true,
    hookfunction = true,
    loadstring = true,
    queue_on_teleport = true,
    fireclickdetector = true,
    ['Drawing.new'] = true,
    ['WebSocket.connect'] = true,
    messagebox = true,
}
local v8 = {
    ['not implemented'] = true,
    stub = true,
    unsupported = true,
    null = true,
}
local v9 = 0
local v10 = 0

while true do
    local v11

    v3, v11 = v1(v2, v3)

    if v3 == nil then
        break
    end

    local v12, v13, v14 = ipairs(v11)

    while true do
        local v15

        v14, v15 = v12(v13, v14)

        if v14 == nil then
            break
        end

        local u16 = false

        local function v17()
            u16 = true
        end

        if not v4[v15] then
            v4[v15] = true

            local v18 = string.split(v15, '.')
            local u19 = getfenv()[v18[1] ] or _G[v18[1] ]

            for v20 = 2, #v18 do
                if type(u19) ~= 'table' then
                    v17()

                    u19 = nil
                else
                    u19 = rawget(u19, v18[v20])
                end
            end

            local v21, v22

            if type(u19) ~= 'function' or v7[v15] then
                if type(u19) ~= 'function' then
                    if type(u19) == 'table' or type(u19) == 'userdata' then
                        v21 = true
                        v22 = '(Table/Userdata)'
                    else
                        v21 = false
                        v22 = 'Not found or invalid type'
                    end
                else
                    v21 = true
                    v22 = '(Skipped execution)'
                end
            else
                v21, v22 = pcall(function()
                    return u19()
                end)
            end

            local v23 = false

            if v21 then
                local v24 = tostring(v22):lower()
                local v25, v26, v27 = pairs(v8)

                while true do
                    v27 = v25(v26, v27)

                    if v27 == nil then
                        break
                    end
                    if v24:find(v27) then
                        v17()

                        v23 = true
                    end
                end
            end
            if v23 then
                print('\u{fffd}\u{fffd}\u{fe0f} - ' .. v15 .. ' \u{2192} Fake Implementation')

                v6 = v6 + 1
                v10 = v10 + 1
            elseif v21 then
                print('\u{fffd}\u{fffd} - ' .. v15 .. ' \u{2192} ' .. tostring(v22))

                v10 = v10 + 1
            else
                print('\u{fffd}\u{fffd} - ' .. v15 .. ' \u{2192} Error: ' .. tostring(v22))

                v9 = v9 + 1
            end

            v5 = v5 + 1
        end
        if u16 then
            break
        end
    end
end

local v28 = math.floor((v10 - v6) / v5 * 100)

print('\n')
print('rUNC Results')
print(('\u{fffd}\u{fffd} Tested with %d%% UNC Precentage (%d out of %d)'):format(v28, v10, v5))
print(('\u{fffd}\u{fffd} %d Tests failed'):format(v9))
print(('\u{fffd}\u{fffd}\u{fe0f} %d Tests detected as Fake Implementation'):format(v6))
print('https://discord.gg/uDz4escqEv')
