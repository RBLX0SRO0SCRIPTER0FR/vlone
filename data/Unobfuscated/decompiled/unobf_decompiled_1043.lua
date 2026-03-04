
local v1 = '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'
local _GameId = game.GameId
local v3 = ({
    [1190648473] = {
        'hybdpfined',
        'dbu',
        '.DBU',
        'main',
    },
    [4658598196] = {
        'hybdpfined',
        'dbu',
        '.AOT',
        'main',
    },
})[_GameId]

if v3 then
    local v4, v5, v6, v7 = unpack(v3)
    local v8 = 'https://raw.githubusercontent.com/' .. v4 .. '/' .. v5 .. '/' .. v7 .. '/' .. v6
    local v9 = syn and syn.request or http and http.request or (http_request or request)

    assert(v9, 'Executor no soportado.')

    local v10 = v9({
        Url = v8,
        Method = 'GET',
        Headers = {
            Authorization = 'token ' .. v1,
            ['User-Agent'] = 'Roblox-Executor',
        },
    })

    if v10.StatusCode ~= 200 then
        local v11 = v10.Body and (v10.Body:sub(1, 300) or '') or ''

        warn(('HTTP %d Error:\n%s'):format(v10.StatusCode, v11))
    else
        local _Body = v10.Body
        local v13, v14 = pcall(function()
            loadstring(_Body)()
        end)

        if not v13 then
            warn('Error loading script: ' .. tostring(v14))
        end
    end
else
    warn('No config found for game ID: ' .. tostring(_GameId))
end
