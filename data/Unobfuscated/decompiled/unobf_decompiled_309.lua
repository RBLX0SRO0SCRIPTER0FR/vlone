
print(('\n'):rep(1000))

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/3345-c-a-t-s-u-s/NEVERLOSE-UI-Nightly/main/source.lua'))()

v1:Theme('dark')

local _Main = v1:AddWindow('EMINx HUB', 'Blade Ball - Loader'):AddTab('Main', 'home')
local _Autos = _Main:AddSection('Autos', 'left')
local _Misc = _Main:AddSection('Misc', 'right')
local _Player = _Main:AddSection('Player', 'right')
local _Settings = _Main:AddSection('Settings', 'left')

_Autos:AddToggle('Auto Parry (Hosvile)', false, function(_)
    getgenv().config = getgenv().config or {
        hit_time = 0.5,
        mode = 'Always',
        deflect_type = 'Remote',
        notifications = true,
        keybind = Enum.KeyCode.V,
    }

    loadstring(game:HttpGet('https://raw.githubusercontent.com/Hosvile/Refinement/main/MC%3ABlade%20Ball%20Parry%20V4.0.0', true))()
end)
_Autos:AddToggle('Buff Auto Parry', false, function(_)
    game:GetService('StarterGui'):SetCore('ClearNotifications')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Mrpopcatfrombupge/Cpsneon/main/Cps%20parry'))()
end)
_Autos:AddToggle('Auto Parry (PC)', false, function(_)
    loadstring(game:HttpGet('https://scriptblox.com/raw/Blade-Ball-all-8380'))()
end)
_Autos:AddToggle('Auto Spam/Clash', false, function(_)
    loadstring(game:HttpGet('https://raw.githubusercontent.com/EminenceXLua/Blade-your-Balls/main/FlickBallsSpam.lua'))()
end)
_Autos:AddToggle('Buff Auto Spam/Clash', false, function(_)
    loadstring(game:HttpGet('https://raw.githubusercontent.com/EminenceXLua/Blade-your-Balls/main/FlickBallsSpamV2.lua'))()
end)
_Autos:AddLabel('USE ONE AUTO PARRY ONLY!')
_Misc:AddButton('Manual Spam', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/EminenceXLua/Blade-your-Balls/main/BallsSpammer.lua', true))()
end)
_Misc:AddButton('Hold Block to Spam', function()
    getgenv().SpamSpeed = 1

    loadstring(game:HttpGet('https://raw.githubusercontent.com/Hosvile/Refinement/main/MC%3ABlade%20Ball%20Spam', true))()
end)
_Misc:AddButton('Aim Mechanism', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Hosvile/Refinement/main/M%3ABlade%20Ball%20Mechanism', true))()
end)
_Misc:AddButton('Destroy Particles', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Hosvile/Refinement/main/Destroy%20Particle%20Emitters', true))()
end)
_Misc:AddButton('Boost FPS', function()
    loadstring(game:HttpGet('https://pastebin.com/raw/nHKkMHpN', true))()
end)
_Player:AddToggle('Walkspeed', true, function(_)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 32
end)
_Player:AddSlider('Walkspeed Value', 1, 1000, 32, function(p7)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p7
end)
_Player:AddToggle('JumpPower', true, function(_)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = 100
end)
_Player:AddSlider('JumpPower Value', 1, 10000, 100, function(p8)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = p8
end)
_Settings:AddButton('Show FPS Counter', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/1201for/littlegui/main/FPS-Counter'))()
end)
_Settings:AddButton('Rejoin', function()
    game:GetService('TeleportService'):Teleport(game.PlaceId, game.Players.LocalPlayer)
end)
_Settings:AddButton('Server Hop', function()
    local _HttpService = game:GetService('HttpService')
    local _TeleportService = game:GetService('TeleportService')
    local _PlaceId = game.PlaceId
    local u12 = 'https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'

    function ListServers(p13)
        return _HttpService:JSONDecode((game:HttpGet(u12 .. (p13 and '&cursor=' .. p13 or ''))))
    end

    local v14 = nil

    repeat
        local v15 = ListServers(v14)
        local v16 = v15.data[1]

        v14 = v15.nextPageCursor
    until v16

    _TeleportService:TeleportToPlaceInstance(_PlaceId, v16.id, game.Players.LocalPlayer)
end)
