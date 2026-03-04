
local _Players = game:GetService('Players')
local _TeleportService = game:GetService('TeleportService')
local _LocalPlayer = _Players.LocalPlayer

_TeleportService:Teleport(game.PlaceId, _LocalPlayer)
