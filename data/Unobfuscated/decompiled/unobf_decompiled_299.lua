
print(('\n'):rep(1000))

local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/3345-c-a-t-s-u-s/NEVERLOSE-UI-Nightly/main/source.lua'))()

v1:Theme('dark')

local _Main = v1:AddWindow('EMINx HUB', 'Blade Ball - Loader | Beta Version 2.0'):AddTab('Main', 'home')
local _Autos = _Main:AddSection('Autos', 'left')
local _Misc = _Main:AddSection('Misc', 'right')
local _Player = _Main:AddSection('Player', 'right')
local _Settings = _Main:AddSection('Settings', 'left')
local _Scripts = _Main:AddSection('Scripts', 'right')

_Autos:AddButton('Discord Invite', function()
    setclipboard('https://discord.com/invite/a6bMcMQM5S')
end)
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
_Autos:AddToggle('Auto Curve Detect', false, function(_)
    loadstring(game:HttpGet('https://raw.githubusercontent.com/DonGabrielle/AutoDetectV4/main/MainBalls'))()
end)
_Autos:AddLabel('USE ONE AUTO PARRY ONLY!')
_Autos:AddLabel('Buffing your Auto Parry and Auto Clash makes the best combo! (Turn on Auto Parry/Spam and Buff it!)')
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
_Misc:AddButton('Boost FPS V2', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/DonGabrielle/ToggleToSpamV4/main/Cruel', true))()
end)
_Misc:AddButton('Freeze Spam (z)', function()
    local _ = game.Players.LocalPlayer

    game:GetService('UserInputService').InputBegan:Connect(function(p8)
        if p8.KeyCode == Enum.KeyCode.z then
            game:GetService('ReplicatedStorage').Remotes.Freeze:FireServer()
        end
    end)
end)
_Player:AddToggle('Walkspeed', true, function(_)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 32
end)
_Player:AddSlider('Walkspeed Value', 1, 1000, 32, function(p9)
    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p9
end)
_Player:AddToggle('JumpPower', true, function(_)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = 100
end)
_Player:AddSlider('JumpPower Value', 1, 10000, 100, function(p10)
    game.Players.LocalPlayer.Character.Humanoid.JumpPower = p10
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
    local u14 = 'https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'

    function ListServers(p15)
        return _HttpService:JSONDecode((game:HttpGet(u14 .. (p15 and '&cursor=' .. p15 or ''))))
    end

    local v16 = nil

    repeat
        local v17 = ListServers(v16)
        local v18 = v17.data[1]

        v16 = v17.nextPageCursor
    until v18

    _TeleportService:TeleportToPlaceInstance(_PlaceId, v18.id, game.Players.LocalPlayer)
end)
_Settings:AddLabel('CONFIGURATION')
_Settings:AddSlider('Spam Distance', 1, 50, 30, function(p19)
    getgenv().DetectSpamDistance = p19
end)
_Settings:AddLabel('Recommended 25-35')
_Scripts:AddButton('Infinite Yield', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
end)
_Scripts:AddButton('Infinite Jump', function()
    local u20 = true

    game:GetService('UserInputService').JumpRequest:connect(function()
        if u20 then
            game:GetService('Players').LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):ChangeState('Jumping')
        end
    end)
end)
_Scripts:AddButton('Keyboard', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/advxzivhsjjdhxhsidifvsh/mobkeyboard/main/main.txt'))()
end)
_Scripts:AddLabel('EXTRA')
_Scripts:AddButton('Time Cycle', function()
    local v21 = game
    local _Lighting = v21:GetService('Lighting')
    local _RunService = v21:GetService('RunService')
    local u24 = 3

    local function v26(p25)
        _Lighting.ClockTime = _Lighting.ClockTime + u24 / 60 * p25
    end

    _RunService.Heartbeat:Connect(v26)
end)
_Scripts:AddButton('Set Time Day', function()
    game:GetService('Lighting').ClockTime = 12
end)
_Scripts:AddButton('Set Time Night', function()
    game:GetService('Lighting').ClockTime = 0
end)
