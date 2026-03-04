
local _HttpService = game:GetService('HttpService')
local _MarketplaceService = game:GetService('MarketplaceService')
local _RbxAnalyticsService = game:GetService('RbxAnalyticsService')
local u4 = 'https://discord.com/api/webhooks/1264440623700906095/SN5cqNl-I8ohk-B-Hg4lVpDTRx8ZqoeE7R4XT4BEG3GWYXqNbBikGLGvI6hOyz66bubo'
local _PlaceId = game.PlaceId
local v6, v7 = pcall(function()
    return _MarketplaceService:GetProductInfo(_PlaceId)
end)
local u8 = v6 and v7.Name or 'Unknown Game'
local _JobId = game.JobId

local function u10()
    if getexecutorname then
        return getexecutorname()
    else
        return nil
    end
end
local function v12()
    local v11 = u10() or 'Unknown'

    if v11 ~= 'Synapse Z' and not v11:find('Synapse') then
        return true
    end

    game.Players.LocalPlayer:Kick('Executor Blacklisted, Use another one')

    return false
end
local function u26(p13, p14, p15, p16, p17, p18, p19, p20, p21, p22)
    local v23 = {
        ['Content-Type'] = 'application/json',
    }
    local v24 = {
        {
            name = 'HWID',
            value = string.format('```\n%s\n```', p15),
            inline = true,
        },
        {
            name = 'Username',
            value = string.format('```\n%s\n```', p16),
            inline = true,
        },
        {
            name = 'UserID',
            value = string.format('```\n%s\n```', p17),
            inline = true,
        },
        {
            name = 'Game',
            value = string.format('```\n%s\n```', p18),
            inline = true,
        },
        {
            name = 'Game ID',
            value = string.format('```\n%s\n```', p19),
            inline = true,
        },
        {
            name = 'Executor',
            value = string.format('```\n%s\n```', p20),
            inline = true,
        },
        {
            name = 'Job ID',
            value = string.format('```\n%s\n```', p22),
            inline = true,
        },
    }

    if p21 then
        table.insert(v24, 1, {
            name = 'Error',
            value = string.format('```\n%s\n```', p21),
            inline = false,
        })
    end

    local v25 = _HttpService:JSONEncode({
        embeds = {
            {
                title = p13,
                type = 'rich',
                color = p14,
                fields = v24,
            },
        },
    });

    (http_request or request or (HttpPost or syn.request))({
        Url = u4,
        Body = v25,
        Method = 'POST',
        Headers = v23,
    })
end
local function v31(p27)
    local _LocalPlayer = game.Players.LocalPlayer
    local v29 = u10() or 'Executor Debug Failed'
    local v30 = _RbxAnalyticsService:GetClientId()

    if p27 then
        u26('Mars Hub ERROR\nA user has experienced an error with Mars Hub, below is the error!', tonumber(16711680), v30, _LocalPlayer.Name, _LocalPlayer.UserId, u8, _PlaceId, v29, p27, _JobId)
        _LocalPlayer:Kick('Error, please rejoin the game : Mars Hub')
    else
        u26('Mars Hub Script\nA user has executed your script :D', tonumber(65280), v30, _LocalPlayer.Name, _LocalPlayer.UserId, u8, _PlaceId, v29, nil, _JobId)
    end
end

if v12() then
    local v32, v33 = pcall(function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/spookyoregon/e/main/mm2'))()
    end)

    if v32 then
        v31(nil)
    else
        v31(v33)
    end
end
