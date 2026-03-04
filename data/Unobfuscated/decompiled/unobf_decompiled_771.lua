
local v1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))():CreateWindow({
    Name = 'MEGHUB',
    Icon = 0,
    LoadingTitle = 'MEGHUB',
    LoadingSubtitle = 'Made by Semyon',
    Theme = 'Default',
    DisableRayfieldPrompts = true,
    DisableBuildWarnings = true,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = 'Big Hub',
    },
    Discord = {
        Enabled = false,
        Invite = 'noinvitelink',
        RememberJoins = true,
    },
    KeySystem = false,
    KeySettings = {
        Title = 'MEGHUB KEYSYSTEM',
        Subtitle = '1 minute of your time will help me fr',
        Note = 'GET KEY FROM: https://link-hub.net/1333977/keysys',
        FileName = 'Key',
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = {
            'HXV9OQNXB',
        },
    },
})
local _Suits = v1:CreateTab('Suits', 'shirt')

_Suits:CreateButton({
    Name = 'Black Suit',
    Callback = function()
        local _LocalPlayer = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Suits'):WaitForChild('BlackSuitEvent'):FireServer(_LocalPlayer)
    end,
})
_Suits:CreateButton({
    Name = 'Blue Suit',
    Callback = function()
        local _LocalPlayer2 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Suits'):WaitForChild('BlueSuitEvent'):FireServer(_LocalPlayer2)
    end,
})
_Suits:CreateButton({
    Name = 'Diamond Suit',
    Callback = function()
        local _LocalPlayer3 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Suits'):WaitForChild('DiamondSuitEvent'):FireServer(_LocalPlayer3)
    end,
})
_Suits:CreateButton({
    Name = 'Gojo Suit',
    Callback = function()
        local _LocalPlayer4 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Suits'):WaitForChild('GojoSuitEvent'):FireServer(_LocalPlayer4)
    end,
})
_Suits:CreateButton({
    Name = 'Orange Suit',
    Callback = function()
        local _LocalPlayer5 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Suits'):WaitForChild('OrangeSuitEvent'):FireServer(_LocalPlayer5)
    end,
})
_Suits:CreateButton({
    Name = 'Pink Suit',
    Callback = function()
        local _LocalPlayer6 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Suits'):WaitForChild('PinkSuitEvent'):FireServer(_LocalPlayer6)
    end,
})
_Suits:CreateButton({
    Name = 'Red Suit',
    Callback = function()
        local _LocalPlayer7 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Suits'):WaitForChild('RedSuitEvent'):FireServer(_LocalPlayer7)
    end,
})
_Suits:CreateButton({
    Name = 'Silver Suit',
    Callback = function()
        local _LocalPlayer8 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Suits'):WaitForChild('SilverSuitEvent'):FireServer(_LocalPlayer8)
    end,
})
_Suits:CreateButton({
    Name = 'Yellow Suit',
    Callback = function()
        local _LocalPlayer9 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Suits'):WaitForChild('YellowSuitEvent'):FireServer(_LocalPlayer9)
    end,
})
_Suits:CreateButton({
    Name = 'Camera Suit',
    Callback = function()
        local _LocalPlayer10 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Suits'):WaitForChild('CameraSuitEvent'):FireServer(_LocalPlayer10)
    end,
})
_Suits:CreateButton({
    Name = 'Invincible Suit',
    Callback = function()
        local _LocalPlayer11 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Suits'):WaitForChild('InvincibleSuitEvent'):FireServer(_LocalPlayer11)
    end,
})
_Suits:CreateButton({
    Name = 'Green Suit',
    Callback = function()
        local _LocalPlayer12 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Suits'):WaitForChild('GreenSuitEvent'):FireServer(_LocalPlayer12)
    end,
})
_Suits:CreateLabel('NEW!', 'sparkles')
_Suits:CreateButton({
    Name = 'Prisoner Suit',
    Callback = function()
        local _LocalPlayer13 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Suits'):WaitForChild('PrisonerSuitEvent'):FireServer(_LocalPlayer13)
    end,
})
_Suits:CreateButton({
    Name = 'SCP Suit',
    Callback = function()
        local _LocalPlayer14 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Suits'):WaitForChild('SCPSuitEvent'):FireServer(_LocalPlayer14)
    end,
})
_Suits:CreateButton({
    Name = 'Speaker Suit',
    Callback = function()
        local _LocalPlayer15 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Suits'):WaitForChild('SpeakerSuitEvent'):FireServer(_LocalPlayer15)
    end,
})
_Suits:CreateButton({
    Name = 'Pilot Suit',
    Callback = function()
        local _LocalPlayer16 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Suits'):WaitForChild('PilotSuitEvent'):FireServer(_LocalPlayer16)
    end,
})
_Suits:CreateButton({
    Name = 'Police Suit',
    Callback = function()
        local _LocalPlayer17 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Suits'):WaitForChild('PoliceSuitEvent'):FireServer(_LocalPlayer17)
    end,
})

local _Items = v1:CreateTab('Items', 'backpack')

_Items:CreateButton({
    Name = 'Medkit',
    Callback = function()
        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('MedkitEvent'):FireServer()
    end,
})
_Items:CreateButton({
    Name = 'BearTrap',
    Callback = function()
        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('BearTrapEvent'):FireServer()
    end,
})
_Items:CreateButton({
    Name = 'Compass',
    Callback = function()
        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('CompassEvent'):FireServer()
    end,
})
_Items:CreateButton({
    Name = 'Radio',
    Callback = function()
        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('RadioEvent'):FireServer()
    end,
})
_Items:CreateButton({
    Name = 'SpeedCoil',
    Callback = function()
        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('SpeedCoilEvent'):FireServer()
    end,
})
_Items:CreateButton({
    Name = 'NightVision',
    Callback = function()
        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('NightVisionEvent'):FireServer()
    end,
})
_Items:CreateButton({
    Name = 'Camera',
    Callback = function()
        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('CameraItemEvent'):FireServer()
    end,
})
_Items:CreateButton({
    Name = 'Ping',
    Callback = function()
        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('pingEvent'):FireServer()
    end,
})
_Items:CreateButton({
    Name = 'Watch',
    Callback = function()
        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('WatchEvent'):FireServer()
    end,
})
v1:CreateTab('INF MONEY', 'dollar-sign'):CreateButton({
    Name = 'Get',
    Callback = function()
        while true do
            repeat
                task.wait(0.2)

                local _LocalPlayer18 = game:GetService('Players').LocalPlayer
            until _LocalPlayer18 and (_LocalPlayer18.leaderstats and _LocalPlayer18.leaderstats.Money)

            _LocalPlayer18.leaderstats.Money.Value = 999999999999999
        end
    end,
})

local _GamepassUnlocker = v1:CreateTab('Gamepass Unlocker', 'lock-open')

_GamepassUnlocker:CreateButton({
    Name = 'UNLOCK EMOTE PAGE 3',
    Callback = function()
        if game.CreatorType == Enum.CreatorType.User then
            game.Players.LocalPlayer.UserId = game.CreatorId
        end
        if game.CreatorType == Enum.CreatorType.Group then
            game.Players.LocalPlayer.UserId = game:GetService('GroupService'):GetGroupInfoAsync(game.CreatorId).Owner.Id
        end
    end,
})
_GamepassUnlocker:CreateLabel('ENJOY!', 'heart')

local _Hats = v1:CreateTab('Hats', 'chef-hat')

_Hats:CreateButton({
    Name = 'GoldFedora',
    Callback = function()
        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('GoldFedoraEvent'):FireServer()
    end,
})
_Hats:CreateButton({
    Name = 'RedFedora',
    Callback = function()
        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('RedFedoraEvent'):FireServer()
    end,
})
_Hats:CreateButton({
    Name = 'Cone',
    Callback = function()
        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('ConeEvent'):FireServer()
    end,
})
_Hats:CreateLabel('NEW!', 'sparkles')
_Hats:CreateButton({
    Name = 'Backwords Hat',
    Callback = function()
        local _LocalPlayer19 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Hats'):WaitForChild('BackwardsHatEvent'):FireServer(_LocalPlayer19)
    end,
})
_Hats:CreateButton({
    Name = 'Partygoer Hat',
    Callback = function()
        local _LocalPlayer20 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Hats'):WaitForChild('PartygoerMaskEvent'):FireServer(_LocalPlayer20)
    end,
})
_Hats:CreateButton({
    Name = 'Burger Hat',
    Callback = function()
        local _LocalPlayer21 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Hats'):WaitForChild('BurgerHatEvent'):FireServer(_LocalPlayer21)
    end,
})
_Hats:CreateButton({
    Name = 'TinPot Hat',
    Callback = function()
        local _LocalPlayer22 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Hats'):WaitForChild('TinPotHatEvent'):FireServer(_LocalPlayer22)
    end,
})
_Hats:CreateButton({
    Name = 'PartyPooper Mask',
    Callback = function()
        local _LocalPlayer23 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Hats'):WaitForChild('PartyPooperMaskEvent'):FireServer(_LocalPlayer23)
    end,
})
_Hats:CreateButton({
    Name = 'LargeTop Hat',
    Callback = function()
        local _LocalPlayer24 = game:GetService('Players').LocalPlayer

        game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('Hats'):WaitForChild('LargeTopHatEvent'):FireServer(_LocalPlayer24)
    end,
})

local _GODRANK = v1:CreateTab('GOD & RANK', 'heart-pulse')

_GODRANK:CreateButton({
    Name = 'GOD & RANK UP! ( WARKING OF LAG )',
    Callback = function()
        while true do
            task.wait()
            game:GetService('ReplicatedStorage'):WaitForChild('Events'):WaitForChild('VestEvent'):FireServer()
        end
    end,
})
_GODRANK:CreateLabel("REPORT IF IT'S PATCHED", 'info')

local _Credits = v1:CreateTab('Credits', 'square-code')

_Credits:CreateLabel('Semyon', 'user-round-cog')
_Credits:CreateLabel('Rayfield UI', 'paint-roller')
