
local _request = (syn or http).request
local u2 = {
    HttpGet = not syn,
    HttpGetAsync = not syn,
    GetObjects = true,
    HttpPost = not syn,
    HttpPostAsync = not syn,
}
local u3 = 'HttpSpyDetected: https://awakenhub.sellhub.cx | https://discord.gg/yqycfgH46C | https://e-z.bio/awaken'
local u4 = false

task.spawn(function()
    while task.wait(1) do
        local function u7(p5, p6)
            if p6 < 19991 then
                return u7(p5, p6 + 1)
            end

            p5('Hello')
        end

        local _, v8 = pcall(u7, http.request, -4)
        local v9 = {
            rconsoleprint,
            print,
            setclipboard,
            rconsoleclear,
            rconsolewarn,
            warn,
            error,
        }
        local v10 = next
        local v11 = v9
        local v12 = nil

        while true do
            local v13, v14 = v10(v9, v12)

            if v13 == nil then
                break
            end

            v12 = v13

            local u15 = nil

            u15 = hookfunction(v14, newcclosure(function(...)
                local v16 = next
                local v17 = {...}
                local v18 = nil

                while true do
                    local v19

                    v18, v19 = v16(v17, v18)

                    if v18 == nil then
                        break
                    end
                    if tostring(v18):find('https') or tostring(v19):find('https') then
                        rconsolewarn(u3)
                        error(u3)
                        warn(u3)
                        print(u3)

                        return rconsolewarn(u3)
                    end
                end

                return u15(...)
            end))
        end

        local v20, v21, v22 = pairs(v11)

        while true do
            local v23

            v22, v23 = v20(v21, v22)

            if v22 == nil then
                break
            end

            restorefunction(v23)
        end

        if v8:find('stack') then
            u4 = true

            hookfunction(http and http.request or function() end, newcclosure(function(p24)
                if checkcaller() then
                    return oldHttpRequest(p24)
                end

                p24.Url = u3

                return rconsolewarn(u3)
            end))
            hookfunction(game.HttpGet, newcclosure(function(p25, p26, ...)
                if checkcaller() then
                    return oldHttpGet(p25, p26, ...)
                else
                    return u3
                end
            end))

            local u27 = nil

            u27 = hookmetamethod(game, '__namecall', newcclosure(function(p28, ...)
                if not u2[getnamecallmethod()] then
                    return u27(p28, ...)
                end

                rconsolewarn(u3)

                return u3
            end))

            local u29 = nil

            u29 = hookfunction(_request, newcclosure(function(p30)
                if typeof(p30) ~= 'table' then
                    return u29(p30)
                end

                rconsolewarn(u3)

                p30.Url = u3

                return u29(p30.Url)
            end))

            hookfunction(rconsolewarn, newcclosure(function()
                return u3
            end))
            hookfunction(rconsoleprint, newcclosure(function()
                return u3
            end))
        end
        if u4 then
            task.spawn(function()
                while true do
                    rconsoleinfo(u3)
                    task.wait()
                end
            end)
        end
    end
end)

local v31 = listfiles and listfiles('') or {}
local v32, v33, v34 = ipairs(v31)
local v35 = u3

while true do
    local v36

    v34, v36 = v32(v33, v34)

    if v34 == nil then
        break
    end
    if string.find(v36:lower(), 'log') then
        return rconsoleprint(v35 .. 'Sillywily ong')
    end
end
