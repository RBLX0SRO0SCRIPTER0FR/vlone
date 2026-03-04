
local function _(p1)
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
local function u16(p12, p13)
    local v14 = 0

    for v15 = 0, 7 do
        v14 = v14 + (p12 % 2 + p13 % 2) % 2 * 2 ^ v15
        p12 = math.floor(p12 / 2)
        p13 = math.floor(p13 / 2)
    end

    return v14
end
local function _(p17, p18)
    local v19 = {}

    for v20 = 1, #p17 do
        local v21 = string.byte(p17, v20)
        local v22 = string.byte(p18, (v20 - 1) % #p18 + 1)

        table.insert(v19, string.char(u16(v21, v22)))
    end

    return table.concat(v19)
end

local v23 = hookfunction(f, function()
    if debug.getstack(2, 22) ~= 'Fully loaded jag' then
        workspace.the_heaven.CollisionGroup = 'BOI'
    end

    debug.setstack(2, 22, 'Boy what the boy')
end)

task.wait(0.156)
hookfunction(f, v23)
