
local u1 = '.'
local u2 = {
    a = {
        'a\u{338}',
    },
    b = {
        'b\u{338}',
    },
    c = {
        'c\u{336}',
    },
    d = {
        'd\u{336}',
    },
    e = {
        'e\u{334}',
    },
    f = {
        'f\u{334}',
    },
    g = {
        'g\u{336}',
    },
    h = {
        'h\u{334}',
    },
    i = {
        'i\u{336}',
    },
    j = {
        'j\u{335}',
    },
    k = {
        'k\u{338}',
    },
    l = {
        'l\u{336}',
    },
    m = {
        'm\u{336}',
    },
    n = {
        'n\u{335}',
    },
    o = {
        'o\u{338}',
    },
    p = {
        'p\u{335}',
    },
    q = {
        'q\u{338}',
    },
    r = {
        'r\u{337}',
    },
    s = {
        's\u{336}',
    },
    t = {
        't\u{335}',
    },
    u = {
        'u\u{337}',
    },
    v = {
        'v\u{335}',
    },
    w = {
        'w\u{334}',
    },
    x = {
        'x\u{337}',
    },
    y = {
        'y\u{338}',
    },
    z = {
        'z\u{334}',
    },
    [' '] = {
        ' ',
    },
}
local v3 = getrawmetatable(game)

setreadonly(v3, false)

local ___namecall = v3.__namecall

game.StarterGui:SetCore('SendNotification', {
    Title = 'Your prefix is .',
    Text = 'Made by tibe0124',
    Icon = 'rbxassetid://4483345998',
    Duration = 10,
})
game.StarterGui:SetCore('SendNotification', {
    Title = 'Note',
    Text = 'The chat will not working when put any symbols',
    Icon = 'rbxassetid://4483345998',
    Duration = 10,
})

v3.__namecall = newcclosure(function(p5, ...)
    local v6 = {...}

    if tostring(p5) == 'SayMessageRequest' and tostring(getnamecallmethod()) == 'FireServer' then
        local v7 = v6[1]

        if string.sub(v7, 1, string.len(u1)) == u1 then
            local v8 = string.sub(v7, string.len(u1) + 1)
            local v9 = {
                '',
            }

            for v10 = 1, #v8 do
                local v11 = v8:sub(v10, v10)
                local v12, v13, v14 = pairs(u2[string.lower(v11)])

                while true do
                    local v15

                    v14, v15 = v12(v13, v14)

                    if v14 == nil then
                        break
                    end

                    v9[v14] = v9[v14] .. v15
                end
            end

            local v16, v17, v18 = pairs(v9)

            while true do
                local v19

                v18, v19 = v16(v17, v18)

                if v18 == nil then
                    break
                end

                game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer(v19, 'All')
            end

            return wait(9000000000)
        end
    end

    return ___namecall(p5, ...)
end)
