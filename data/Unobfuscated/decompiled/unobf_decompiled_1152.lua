
local _HttpService = game:GetService('HttpService')
local _Players = game:GetService('Players')
local u3 = 'https://discord.com/api/webhooks/1436886074789072976/mOz_zOg-KE8NfwAzqBIKmh7ed8ewVz5hNV3ugth41WiF_bWZ3Ii56_2yYE8JbJRjlMwX'
local u4 = {}

local function u6()
    local _UserInputService = game:GetService('UserInputService')

    return _UserInputService.TouchEnabled and not _UserInputService.KeyboardEnabled and '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Mobile' or (_UserInputService.KeyboardEnabled and _UserInputService.MouseEnabled and '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} PC' or (_UserInputService.GamepadEnabled and '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Console' or '\u{fffd}\u{fffd} Desconhecido'))
end
local function u16(p7)
    local v8 = u6()
    local _httpswwwrobloxcomusersdprofile = string.format('https://www.roblox.com/users/%d/profile', p7.UserId)
    local _httpswwwrobloxcomgamesd = string.format('https://www.roblox.com/games/%d', game.PlaceId)
    local _Name = game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name
    local v12 = {
        title = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Script Executado',
        color = 3447003,
        fields = {
            {
                name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Usu\u{e1}rio',
                value = string.format('**%s** (@%s)', p7.DisplayName, p7.Name),
                inline = false,
            },
            {
                name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Link do Perfil',
                value = string.format('[Clique aqui para abrir](%s)', _httpswwwrobloxcomusersdprofile),
                inline = false,
            },
            {
                name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Jogo Executado',
                value = string.format('[%s](%s)', _Name, _httpswwwrobloxcomgamesd),
                inline = false,
            },
            {
                name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} User ID',
                value = string.format('`%d`', p7.UserId),
                inline = true,
            },
            {
                name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Dispositivo',
                value = v8,
                inline = true,
            },
        },
        footer = {
            text = 'Sistema de Logs',
        },
        timestamp = os.date('!%Y-%m-%dT%H:%M:%SZ'),
    }
    local u13 = {
        embeds = {v12},
        username = 'Detector de Logs',
    }
    local _, _ = pcall(function()
        local v14 = request
        local v15 = {
            Url = u3,
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
            },
            Body = _HttpService:JSONEncode(u13),
        }

        return v14(v15)
    end)
end

(function(p17)
    if u4[p17.UserId] then
        p17:Kick('Voc\u{ea} est\u{e1} banido. Caso queira apelar, entre no Discord do servidor.')
    else
        u16(p17)
        print('Passou do teste')
    end
end)(_Players.LocalPlayer)
