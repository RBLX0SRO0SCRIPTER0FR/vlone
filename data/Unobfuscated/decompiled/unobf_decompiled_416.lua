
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

local u28 = workspace[v27('IyrFGrBLhGCz', 'ZVige9syxg/L')][v27('QkAyxA==', 'MSVctw==')][v27('o506MyMrLsAqvcu4tXqzRjRe', '8/FbXUYFHvAe/Kjb0AnAKUYn')]
local v29, v30, v31 = pairs(getgc())
local u32 = nil

while true do
    local v33, v34 = v29(v30, v31)

    if v33 == nil then
        break
    end

    v31 = v33

    if type(v34) == 'function' and debug.info(v34, 'n') == 'boyyywhattheflop' then
        u32 = v34
    end
end

local u35 = nil
local u36 = nil
local u37 = nil

u37 = hookfunction(u32, function()
    local v38, v39 = pcall(function()
        return debug.getstack(4)[22]
    end)

    u36 = v39
    u35 = v38

    if u35 then
        if debug.getstack(2)[22] == nil then
            if getgenv().sUNCDebug.printcheckpoints then
                print('[GETSTACK] Index not in stack[2]')
            end

            print('Failed. Attempting to unhook')
            hookfunction(u32, u37)
        elseif debug.getstack(2)[22] ~= 'floops the flip out on floopy doopy' then
            if getgenv().sUNCDebug.printcheckpoints then
                print('[GETSTACK] Index not in stack[2]')
            end

            print('Failed. Attempting to unhook')
            hookfunction(u32, u37)
        else
            u28.Archivable = false
        end
    else
        if getgenv().sUNCDebug.printcheckpoints then
            print('[GETSTACK] Index errored:', u36)
        end

        print('Attempting to unhook')
        hookfunction(u32, u37)
    end
end)

task.delay(5, function()
    hookfunction(u32, u37)
end)
