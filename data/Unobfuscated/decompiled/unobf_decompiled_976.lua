
local _HttpService = game:GetService('HttpService')

local function v4(p2, p3)
    pcall(function()
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = p2,
            Text = p3,
            Duration = 3,
            Icon = 'rbxasset://textures/ui/GuiImagePlaceholder.png',
        })
    end)
    print('[SUCCESS] ' .. p2 .. ': ' .. p3)
end

local v5 = nil

local function v36(p6, p7, p8, p9)
    local v20, v21, v22 = ipairs({
        function()
            local v10 = syn

            if v10 then
                v10 = syn.request
            end

            return v10
        end,
        function()
            return http_request
        end,
        function()
            return request
        end,
        function()
            local v11 = fluxus

            if v11 then
                v11 = fluxus.request
            end

            return v11
        end,
        function()
            local v12 = SENTINEL

            if v12 then
                v12 = SENTINEL.request
            end

            return v12
        end,
        function()
            local v13 = KRNL_LOADED and (not krnl_request and krnl)

            if v13 then
                v13 = krnl.request
            end

            return v13
        end,
        function()
            local v14 = electron

            if v14 then
                v14 = electron.request
            end

            return v14
        end,
        function()
            local v15 = getexecutorname and getexecutorname():find('ScriptWare')

            if v15 then
                v15 = SW_REQUEST or request
            end

            return v15
        end,
        function()
            local v16 = comet

            if v16 then
                v16 = comet.request
            end

            return v16
        end,
        function()
            local v17 = oxygen

            if v17 then
                v17 = oxygen.request
            end

            return v17
        end,
        function()
            local v18 = jjsploit

            if v18 then
                v18 = jjsploit.request
            end

            return v18
        end,
        function()
            local v19 = is_protosmasher_closure

            if v19 then
                v19 = getgenv().request
            end

            return v19
        end,
        function()
            return rawget(_G, 'request')
        end,
        function()
            return rawget(_G, 'http_request')
        end,
    })
    local v23 = p7 or 'GET'
    local v24 = p8 or {}

    while true do
        local v25

        v22, v25 = v20(v21, v22)

        if v22 == nil then
            break
        end

        local v26 = v25()

        if type(v26) == 'function' then
            local v27, v28 = pcall(v26, {
                Url = p6,
                Method = v23,
                Headers = v24,
                Body = p9,
            })

            if v27 and v28 then
                if type(v28) ~= 'table' then
                    if type(v28) == 'string' then
                        return v28
                    end
                else
                    if v28.Body then
                        return v28.Body
                    end
                    if v28.body then
                        return v28.body
                    end
                    if v28.Content then
                        return v28.Content
                    end
                    if v28.content then
                        return v28.content
                    end
                    if v28.Response then
                        return v28.Response
                    end
                    if v28.response then
                        return v28.response
                    end
                    if v28.Data then
                        return v28.Data
                    end
                    if v28.data then
                        return v28.data
                    end
                    if v28.StatusCode == 200 and v28.Body then
                        return tostring(v28.Body)
                    end

                    local v29, v30, v31 = pairs(v28)

                    while true do
                        local v32

                        v31, v32 = v29(v30, v31)

                        if v31 == nil then
                            break
                        end
                        if type(v32) == 'string' and #v32 > 10 then
                            return v32
                        end
                    end
                end
            end
        end
    end

    local v33 = rawget(_G, 'http') or rawget(_G, 'HTTP')

    if v33 and type(v33.request) == 'function' then
        local v34, v35 = pcall(v33.request, {
            Url = p6,
            Method = v23,
            Headers = v24,
            Body = p9,
        })

        if v34 and v35 then
            if type(v35) == 'table' then
                return v35.Body or v35.body or (v35.Content or v35.content)
            end
            if type(v35) == 'string' then
                return v35
            end
        end
    end

    return nil, 'No valid HTTP request function found'
end

local v37 = 'https://pastebin.com/raw/KLMdyQQs'
local u38 = nil

local function v41(p39, p40)
    pcall(function()
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = p39,
            Text = p40,
            Duration = 5,
        })
    end)
    warn('[ERROR] ' .. p39 .. ': ' .. p40)
end

for v42 = 1, 2 do
    local v43

    v43, v5 = v36(v37)
    u38 = v43

    if u38 then
        break
    end
    if v42 < 2 then
        wait(1)
    end
end

if u38 then
    local v45, v46 = pcall(function()
        local v44 = _HttpService:JSONDecode(u38)

        if type(v44) ~= 'table' then
            error('Config is not a table')
        end

        return v44
    end)

    if v45 and type(v46) == 'table' then
        local v47 = tostring(game.PlaceId)
        local v48 = tostring(game.GameId)
        local v49 = v46[v47] or v46[v48]

        if v49 then
            local v50, v51 = v36(v49.url)

            if v50 then
                local v52, v53 = loadstring(v50)

                if v52 then
                    local v54, v55 = pcall(v52)

                    if v54 then
                        v4('Seraph Hub', 'Script loaded successfully!')
                    else
                        v41('Seraph Hub', 'Exec error: ' .. tostring(v55))
                    end
                else
                    v41('Seraph Hub', 'Load error: ' .. tostring(v53))

                    return
                end
            else
                v41('Seraph Hub', 'Failed to fetch script: ' .. tostring(v51))

                return
            end
        else
            local _httpspastebincomrawgzbvRqcW, v57 = v36('https://pastebin.com/raw/gzbvRqcW')

            if _httpspastebincomrawgzbvRqcW and #_httpspastebincomrawgzbvRqcW < 10 then
                v41('Seraph Hub', 'Fetched script too small')
            elseif _httpspastebincomrawgzbvRqcW then
                local v58, v59 = loadstring(_httpspastebincomrawgzbvRqcW)

                if v58 then
                    local v60, v61 = pcall(v58)

                    if not v60 then
                        v41('Seraph Hub', 'Universal exec error: ' .. tostring(v61))
                    end
                else
                    v41('Seraph Hub', 'Universal load error: ' .. tostring(v59))
                end
            else
                v41('Seraph Hub', 'Failed universal fetch: ' .. tostring(v57))
            end
        end
    else
        v41('Seraph Hub', 'Invalid config format - Raw: ' .. string.sub(tostring(u38), 1, 100))

        return
    end
else
    v41('Seraph Hub', 'Failed to fetch config: ' .. (v5 or 'Unknown'))

    return
end
