
local _Remotes = game:GetService('ReplicatedStorage'):WaitForChild('Remotes')
local _TeleportService = game:GetService('TeleportService')
local _LocalPlayer = game.Players.LocalPlayer
local _PlaceId = game.PlaceId
local _HairColor = _Remotes:WaitForChild('HairColor')
local _Customization = _Remotes:WaitForChild('Customization')
local u7 = {
    'SkinColor',
    'e4b789\u{fffd}',
}
local u8 = {
    'Eyes',
    '\u{fffd}',
}

for v9 = 1, 125 do
    local u10 = v9

    spawn(function()
        print(u10)
        _HairColor:FireServer(unpack(u7))
        _Customization:InvokeServer(unpack(u8))
    end)
end

_TeleportService:Teleport(_PlaceId, _LocalPlayer)
