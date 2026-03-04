
local function u12(p1)
    local v2 = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/'
    local v3 = {}
    local v4 = 0

    for v7 = 1, #p1 do
        if p1:sub(v7, v7) ~= '=' then
            local v6 = v7
            local v7 = v6

            for v8 = 1, #v2 do
                if p1:sub(v7, v7) == v2:sub(v8, v8) then
                    table.insert(v3, v8 - 1)

                    break
                end

                v6 = v7
                v7 = v6
            end
        else
            v4 = v4 + 1
        end
    end

    local v9 = {}

    for v10 = 1, #v3, 4 do
        local v11 = v3[v10] * 262144 + (v3[v10 + 1] or 0) * 4096 + (v3[v10 + 2] or 0) * 64 + (v3[v10 + 3] or 0)

        table.insert(v9, string.char(v11 / 65536))
        table.insert(v9, string.char(v11 % 65536 / 256))
        table.insert(v9, string.char(v11 % 256))
    end
    for _ = 1, v4 do
        table.remove(v9)
    end

    return table.concat(v9)
end
local function u17(p13, p14)
    local v15 = 0

    for v16 = 0, 7 do
        v15 = v15 + (p13 % 2 + p14 % 2) % 2 * 2 ^ v16
        p13 = math.floor(p13 / 2)
        p14 = math.floor(p14 / 2)
    end

    return v15
end
local function u24(p18, p19)
    local v20 = {}

    for v21 = 1, #p18 do
        local v22 = string.byte(p18, v21)
        local v23 = string.byte(p19, (v21 - 1) % #p19 + 1)

        table.insert(v20, string.char(u17(v22, v23)))
    end

    return table.concat(v20)
end
local function v27(p25, p26)
    return u24(u12(p25), (u12(p26)))
end

f = ''

local v28, v29, v30 = pairs(getgc())

while true do
    local v31

    v30, v31 = v28(v29, v30)

    if v30 == nil then
        break
    end
    if type(v31) == 'function' and debug.info(v31, 'n') == 'beeeb' then
        f = v31
    end
end

local v32 = game[v27('To1gJcwqqySd', 'OeISTr9aykf4')][v27('Yr4QuqSwlGJg', 'JMx128/J1g0Y')][v27('Rg==', 'Jw==')][v27('5SVE9mt/SC+16KbiEzyP+xOiJRUZSzs9LSHBX3ddMNWRyVvIEt89M6KWcmwV', 'plAwk0s9JE7Wg4ahek7sl3aCYnl4OEhYXgHpGR4pQ/XarDanfLAde8f3Fh88')][v27('1ONUKwRb', 'nII6T2g+')]
local u33 = nil

u33 = hookfunction(f, function()
    if not pcall(function()
        debug.setstack(4, 22, 'Fully loaded jag')
    end) then
        if getgenv().sUNCDebug.printcheckpoints then
            print('[SETSTACK] Failed to set to 4, 22')
        end

        print('Attempting to unhook')
        hookfunction(f, u33)
    end
end)
cunter = 77

local v34 = u33

repeat
    task.wait(0.07)

    cunter = cunter - 1
until v32.CollisionGroup == utf8.char(5) .. 'BOY_DONT_PLAY_WITH_ME' or cunter <= 0

hookfunction(f, v34)
