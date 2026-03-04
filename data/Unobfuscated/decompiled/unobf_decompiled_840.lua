
local u1 = (function()
    return request or http_request or (httprequest or syn and syn.request) or (http and http.request or nil)
end)()

if u1 then
    local v2 = 'https://rehax-api.vercel.app/'
    local u3 = v2 .. 'api/auth'
    local u4 = v2 .. 'api/rehaxhub'
    local u5 = 3

    local function u9(p6)
        local v7, v8 = pcall(u1, p6)

        if v7 then
            return v8
        end

        warn('[ ReHax - Loader ] Request error: ' .. tostring(v8))

        return nil
    end
    local function u15(p10)
        local v11 = p10 or 1

        print('[ ReHax - Loader ] Getting key... (Attempt ' .. v11 .. '/' .. u5 .. ')')

        local u12 = u9({
            Url = u3,
            Method = 'GET',
        })

        if u12 and u12.StatusCode == 200 then
            local v13, v14 = pcall(function()
                return game:GetService('HttpService'):JSONDecode(u12.Body)
            end)

            if v13 and (v14.success and v14.key) then
                return v14.key
            elseif v11 >= u5 then
                error('[ ReHax - Loader ] Key not obtained after ' .. u5 .. ' attempts')

                return nil
            else
                wait(1)

                return u15(v11 + 1)
            end
        elseif v11 >= u5 then
            error('[ ReHax - Loader ] Authorization failed after ' .. u5 .. ' attempts')

            return nil
        else
            wait(1)

            return u15(v11 + 1)
        end
    end

    (function()
        local v16 = u15()

        if v16 then
            print('[ ReHax - Loader ] Key obtained! executing script...')

            local v17 = u9({
                Url = u4,
                Method = 'GET',
                Headers = {
                    ['x-dynamic-key'] = v16,
                },
            })

            if v17 and v17.StatusCode == 200 then
                print('[ ReHax - Loader ] Executing script...')

                local v18, v19 = pcall(loadstring(v17.Body))

                if not v18 then
                    error('[ ReHax - Loader ] Execution error: ' .. tostring(v19))
                end
            else
                error('[ ReHax ] Failed to download script. Code: ' .. (v17 and v17.StatusCode or 'N/A'))
            end
        else
            return
        end
    end)()
else
    error('[ ReHax ] Executor not supported')
end
