
local v1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local _CreateWindow = v1.CreateWindow
local v3 = {
    Name = 'Ultimate Trolling Gui V5',
    LoadingTitle = 'Ultimate Trolling Gui',
    LoadingSubtitle = 'By FancyKid',
    Theme = {
        TextColor = Color3.fromRGB(255, 255, 255),
        Background = Color3.fromRGB(0, 0, 0),
        Topbar = Color3.fromRGB(30, 30, 30),
        Shadow = Color3.fromRGB(20, 20, 20),
        NotificationBackground = Color3.fromRGB(25, 25, 25),
        NotificationActionsBackground = Color3.fromRGB(200, 200, 200),
        TabBackground = Color3.fromRGB(40, 40, 40),
        TabStroke = Color3.fromRGB(60, 60, 60),
        TabBackgroundSelected = Color3.fromRGB(255, 255, 255),
        TabTextColor = Color3.fromRGB(255, 255, 255),
        SelectedTabTextColor = Color3.fromRGB(0, 0, 0),
        ElementBackground = Color3.fromRGB(35, 35, 35),
        ElementBackgroundHover = Color3.fromRGB(50, 50, 50),
        SecondaryElementBackground = Color3.fromRGB(25, 25, 25),
        ElementStroke = Color3.fromRGB(70, 70, 70),
        SecondaryElementStroke = Color3.fromRGB(50, 50, 50),
        SliderBackground = Color3.fromRGB(100, 100, 100),
        SliderProgress = Color3.fromRGB(255, 255, 255),
        SliderStroke = Color3.fromRGB(150, 150, 150),
        ToggleBackground = Color3.fromRGB(40, 40, 40),
        ToggleEnabled = Color3.fromRGB(255, 255, 255),
        ToggleDisabled = Color3.fromRGB(80, 80, 80),
        ToggleEnabledStroke = Color3.fromRGB(200, 200, 200),
        ToggleDisabledStroke = Color3.fromRGB(120, 120, 120),
        ToggleEnabledOuterStroke = Color3.fromRGB(80, 80, 80),
        ToggleDisabledOuterStroke = Color3.fromRGB(60, 60, 60),
        DropdownSelected = Color3.fromRGB(50, 50, 50),
        DropdownUnselected = Color3.fromRGB(40, 40, 40),
        InputBackground = Color3.fromRGB(50, 50, 50),
        InputStroke = Color3.fromRGB(80, 80, 80),
        PlaceholderColor = Color3.fromRGB(200, 200, 200),
    },
    ConfigurationSaving = {Enabled = false},
    KeySystem = false,
    KeySettings = {
        Title = '16visi\u{c3}\u{b8}nX',
        Subtitle = 'Enter Key to Continue',
        Note = 'Get the key from the Discord server! [https://discord.gg/the invite]',
        FileName = 'V - Key',
        SaveKey = true,
        Key = 'VisionZX',
    },
}
local v4 = _CreateWindow(v1, v3)
local _Main = v4:CreateTab('Main', 'Home')

_Main:CreateLabel('Made By Fancykid')
_Main:CreateLabel('Some Scripts By St1gma dud/Nicolasbarbosa323/EXPTR')
_Main:CreateLabel('Template By 16VisionZX')

local _Morphs = v4:CreateTab('Morphs', 'settings')

_Morphs:CreateSection('Morphs')
_Morphs:CreateButton({
    Name = 'Krystal Dance',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/nicolasbarbosa323/crytasl/refs/heads/main/Krystal%20Dance%20V2.lua.txt'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Neko',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/GooberDoesStuff/RandomClientRep/refs/heads/main/Neko.lua'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Bomb Vest V1',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Bomb-Vest-v1-35089'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Good cop bad cop',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/nicolasbarbosa323/good-cop-bad-coop/refs/heads/main/KwuminKa.txt'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Ban Hammer',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/nicolasbarbosa323/ban-hammer/refs/heads/main/ban'))()
    end,
})
_Morphs:CreateButton({
    Name = 'MLG Gun',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Client-Replication-the-ss-loadstring-script-27393'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Nebula Star Glitcher',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/j09BnGB3'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Spectrum Star Glitcher',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/nicolasbarbosa323/SCPECTRUMGLITCHER/refs/heads/main/SpectrumG%20(1).txt'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Grab Knife V4',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Client-Replication-Grab-Knife-V4-27394'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Grab Knife V3',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Prison-Life-Grab-V3-18932'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Ranenger Claws',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-ravenger-claws-9234'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Dual Pink Guns',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-dual-pink-guns-9235'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Ronald McDonald',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/HappyCow91/RobloxScripts/refs/heads/main/ClientSided/clown.lua'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Pipe Bomb Launcher',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/gitezgitgit/rare-scripts/refs/heads/main/PipeBomb%20Launcher.txt'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Plasma Cutters',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Prison-Life-Plasma-Cutters-18936'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Kitchen Gun',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/nicolasbarbosa323/rare/refs/heads/main/kitcher%20gun.lua'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Bomb Vest V2',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Bomb-Vest-V666-Xymatekidd-37476'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Galaxy Titan',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/gitezgitgit/rare-scripts/refs/heads/main/Galaxy%20Titan.txt', true))()
    end,
})
_Morphs:CreateButton({
    Name = 'Steve',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Minecraft-Steve-38043'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Master Hand',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/gitezgitgit/rare-scripts/refs/heads/main/MasterHand.txt', true))()
    end,
})
_Morphs:CreateButton({
    Name = 'Xester',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Prison-Life-Xester-18937'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Vereus',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Roblox-VEREUS-monster-script-3746'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Goner',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/nicolasbarbosa323/crytasl/refs/heads/main/goner.lua.txt'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Server Admin',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/nicolasbarbosa323/crytasl/refs/heads/main/serveradmin.lua'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Thomas The Dank Engine',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Prison-Life-Thomas-The-Dank-Engine-18940'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Robot',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/guKOtwvU/raw'))()
    end,
})
_Morphs:CreateButton({
    Name = 'FPS Shotgun',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/1RhJtgDi/raw'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Big Smoke',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/RobloxScriptsBackups/Big-Smoke/refs/heads/main/meH2UqM2.txt', true))()
    end,
})
_Morphs:CreateButton({
    Name = 'Atlas',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/tEvSVCAm/raw'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Dark Titan',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/Tf8zhZ4w'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Explosive Robot',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/ebiRyCkx/raw'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Sin Unleashed',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/gitezgitgit/Sin-Unleashed/refs/heads/main/Sin%20Unleashed.lua.txt', true))()
    end,
})
_Morphs:CreateButton({
    Name = 'Noob Bat',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/Dnifbxu1/raw'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Bird Wings',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/3UegMw1j/raw'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Sin Dragon',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/gitezgitgit/Sin-Dragon/refs/heads/main/Sin%20Dragon.lua.txt', true))()
    end,
})
_Morphs:CreateButton({
    Name = 'John Doe (Remake)',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/swanhtetm/Fe/refs/heads/main/Johndoe%20Main.txt'))()
    end,
})
_Morphs:CreateButton({
    Name = 'John Doe',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Client-Replication-John-doe-up-by-gojohdkaisenkt-34198'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Project 2044033514 (Kinda Broken)',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/gitezgitgit/Project-2044033514/refs/heads/main/Project%2044033514.lua.txt', true))()
    end,
})
_Morphs:CreateButton({
    Name = '9/11 Plane',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/5saVhNKb'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Guitar',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/exsw45VT/raw'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Time Blast',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/ULKMFpKj/raw'))()
    end,
})
_Morphs:CreateButton({
    Name = 'TF2 Spy',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/hhIgut1H/raw'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Lightsaber (With Vest)',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Lightsaber-9374'))()
    end,
})
_Morphs:CreateButton({
    Name = 'Book Of Wisdom',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/ozN3eBE6/raw'))()
    end,
})

local _GUI = v4:CreateTab('GUI', 'settings')

_GUI:CreateSection('Guis')
_GUI:CreateButton({
    Name = 'C00lgui',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-c00lgui-38055'))()
    end,
})
_GUI:CreateButton({
    Name = 'T0PK3K V3',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Natural-Disaster-Survival-idk-script-t0pk3k-29594'))()
    end,
})
_GUI:CreateButton({
    Name = 'T0PK3K V4',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-t0pk3k-remake-37536'))()
    end,
})
_GUI:CreateButton({
    Name = 'Jumpscare GUI',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Client-Replication-Jumpscare-gui-38259'))()
    end,
})
_GUI:CreateButton({
    Name = 'Sheldoni',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Sheldoni-gui-29377'))()
    end,
})
_GUI:CreateButton({
    Name = 'Dick GUI',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Avtor1zaTion/NO-FE-SNAKE/refs/heads/main/NO-FE-Snake.txt'))()
    end,
})
_GUI:CreateButton({
    Name = 'Forcefield GUI',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Client-Replication-ForceField-script-fe-in-made-by-w000mkidd-29643'))()
    end,
})

local _Tools = v4:CreateTab('Tools', 'settings')

_Tools:CreateSection('Tools')
_Tools:CreateButton({
    Name = 'Suicide Gun',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Suicide-GUN-Script-Xymatekidd-37872'))()
    end,
})
_Tools:CreateButton({
    Name = 'Meme Tools V1',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Meme-tools-29117'))()
    end,
})
_Tools:CreateButton({
    Name = 'Meme Tools V2',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Meme-Tools-V2-29149'))()
    end,
})
_Tools:CreateButton({
    Name = 'Meme Tools V3',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Meme-Tools-V3-38009'))()
    end,
})
_Tools:CreateButton({
    Name = 'Gamepasses Tool',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Gamepass-Tools-30734'))()
    end,
})
_Tools:CreateButton({
    Name = 'F3X',
    Interact = 'Click',
    Callback = function()
        loadstring(game:GetObjects('rbxassetid://6695644299')[1].Source)()
    end,
})
_Tools:CreateButton({
    Name = 'Scp 096 Tools',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-SCP-096-Tools-29230'))()
    end,
})
_Tools:CreateButton({
    Name = 'Portal Gun',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Portal-Gun-6904'))()
    end,
})

local _Misc = v4:CreateTab('Misc', 'settings')

_Misc:CreateSection('Misc')
_Misc:CreateButton({
    Name = 'Pee',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/gitezgitgit/Pee/refs/heads/main/PeeScript.lua'))()
    end,
})
_Misc:CreateButton({
    Name = 'R15 To R6',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-R15-to-r6-script-working-all-game-26416'))()
    end,
})
_Misc:CreateButton({
    Name = 'RC7 Cloud',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Rc7-Cloud-29172'))()
    end,
})
_Misc:CreateButton({
    Name = 'MLG Particles',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-MLG-Particles-No-Fe-27588'))()
    end,
})
_Misc:CreateButton({
    Name = 'Keyboard',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Mobile-keyboard-6975'))()
    end,
})

local _Vehicles = v4:CreateTab('Vehicles', 'settings')

_Vehicles:CreateSection('Vehicles')
_Vehicles:CreateButton({
    Name = 'Tank',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/gitezgitgit/rare-scripts/refs/heads/main/Green%20Tank.txt', true))()
    end,
})

local _Weapons = v4:CreateTab('Weapons', 'settings')

_Weapons:CreateSection('Weapons')
_Weapons:CreateButton({
    Name = 'AK-74',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-AK74-5621'))()
    end,
})
_Weapons:CreateButton({
    Name = 'Abyssal Sword',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/QpPEFDpH/raw'))()
    end,
})
_Weapons:CreateButton({
    Name = 'M4A1-S',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Idk-script-6-30278'))()
    end,
})
_Weapons:CreateButton({
    Name = 'Revolver (Press Q to use & R to Reload)',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/Yfevlpx1/raw'))()
    end,
})
_Weapons:CreateButton({
    Name = 'Homing Missile',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/7PpBgCPt/raw'))()
    end,
})
_Weapons:CreateButton({
    Name = 'AWP',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/PNyjBOUG/raw'))()
    end,
})
_Weapons:CreateButton({
    Name = 'Lightsaber (Press Q to use)',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/bpIeO2df/raw'))()
    end,
})
_Weapons:CreateButton({
    Name = 'Laser Gun',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/DxCuMin9'))()
    end,
})
_Weapons:CreateButton({
    Name = 'Dick Gun',
    Interact = 'Click',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Client-Replication-Fe-bypass-gun-38354'))()
    end,
})

local _Notify = v1.Notify
local v13 = {
    Title = 'Loaded',
    Content = 'Ultimate Trolling Gui loaded successfully!',
    Duration = 3,
    Image = 4483362458,
}
local v14 = {
    Ignore = {
        Name = 'OK',
        Callback = function()
            print('User closed notification')
        end,
    },
}

v13.Actions = v14

_Notify(v1, v13)

local _Notify2 = v1.Notify
local v16 = {
    Title = 'Loaded',
    Content = 'Follow me on tiktok (Not_Fancykid)',
    Duration = 4,
    Image = 4483362458,
}
local v17 = {
    Ignore = {
        Name = 'OK',
        Callback = function()
            print('User closed notification')
        end,
    },
}

v16.Actions = v17

_Notify2(v1, v16)
