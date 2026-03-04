
wait('0.2')

local v1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))():CreateWindow({
    Name = '\u{fffd}\u{fffd}\u{ac8c}\u{c774} \u{d5c8}\u{be0c}\u{267f}',
    Icon = 0,
    LoadingTitle = '\u{fffd}\u{fffd}\u{b529}\u{c911}...',
    LoadingSubtitle = 'by \u{d5cb}',
    Theme = 'Default',
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = false,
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
        Title = 'Untitled',
        Subtitle = 'Key System',
        Note = 'No method of obtaining the key is provided',
        FileName = 'Key',
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = {
            'Hello',
        },
    },
})
local v2 = v1:CreateTab('\u{fffd}\u{fffd}\u{c5b4}\u{b4dc}\u{bbfc}\u{2660}', nil)

v2:CreateSection('\u{fffd}\u{fffd}\u{c778}')
v2:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{d53c}\u{b2c8}\u{d2f0} \u{c57c}\u{b4dc}\u{269c}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source', true))()
    end,
})
v2:CreateButton({
    Name = 'QuirkyCMD(\u{d2b9}\u{c815}\u{ac8c}\u{c784}\u{c5d0}\u{b9cc} \u{c801}\u{c6a9}\u{2705})',
    Callback = function()
        loadstring(game:HttpGet('https://gist.github.com/someunknowndude/38cecea5be9d75cb743eac8b1eaf6758/raw'))()
    end,
})

local _Universal = v1:CreateTab('\u{fffd}\u{fffd}Universal\u{2705}', nil)

_Universal:CreateSection('\u{fffd}\u{fffd}\u{c778}')
_Universal:CreateButton({
    Name = 'Control npc\u{265f}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/randomstring0/Qwerty/refs/heads/main/qwerty38.lua'))()
    end,
})
_Universal:CreateButton({
    Name = 'Animation Pack(R15)\u{267b}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/BeemTZy/Motiona/refs/heads/main/source.lua'))()
    end,
})
_Universal:CreateButton({
    Name = 'Fly Gui',
    Callback = function()
        loadstring("loadstring(game:HttpGet(('https://gist.githubusercontent.com/meozoneYT/bf037dff9f0a70017304ddd67fdcd370/raw/e14e74f425b060df523343cf30b787074eb3c5d2/arceus%2520x%2520fly%25202%2520obflucator'),true))()\n\n")()
    end,
})
_Universal:CreateButton({
    Name = 'Touch Fling',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe/main/obf_rf6iQURzu1fqrytcnLBAvW34C9N55kS9g9G3CKz086rC47M6632sEd4ZZYB0AYgV.lua.txt', true))()
    end,
})

local _TROLL = v1:CreateTab('TROLL', nil)

_TROLL:CreateSection('\u{fffd}\u{fffd}\u{c778}')
_TROLL:CreateSlider({
    Name = '\u{fffd}\u{fffd}\u{c73c}\u{c73c}\u{c73c}\u{c73c}\u{d53c}\u{b4dc}',
    Range = {0, 500},
    Increment = 10,
    Suffix = 'speed',
    CurrentValue = 10,
    Flag = 'Slider1',
    Callback = function(p5)
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p5
    end,
})
_TROLL:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{ce58}\u{ae30} \u{c2a4}\u{d06c}\u{b9bd}\u{d2b8}\u{2764}',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/wa3v2Vgm/raw'))()
    end,
})
_TROLL:CreateButton({
    Name = 'Hug \u{c2a4}\u{d06c}\u{b9bd}\u{d2b8}[R6]',
    Callback = function()
        loadstring(game:HttpGet('https://rawscripts.net/raw/Universal-Script-Hug-Gui-R6-17818'))()
    end,
})

local v6 = v1:CreateTab('\u{fffd}\u{fffd}\u{ac00}\u{ac15}\u{c804}\u{2694}', nil)

v6:CreateSection('\u{fffd}\u{fffd}\u{c778}')
v6:CreateButton({
    Name = 'Custom Moveset hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/JakeScripterz/Arsenic/refs/heads/main/Arsenic%20Hub%20Reborn.txt'))()
    end,
})
v6:CreateButton({
    Name = 'Auto Block(\u{c790}\u{b3d9} \u{bc29}\u{c5b4})',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Cyborg883/TSB/refs/heads/main/CombatGui'))()
    end,
})
v6:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{c774}\u{b4dc} \u{d0ac} \u{c2a4}\u{d06c}\u{b9bd}\u{d2b8}',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/Lpvb1WSW/raw'))()
    end,
})

local _SlapBattle = v1:CreateTab('Slap Battle', nil)

_SlapBattle:CreateSection('\u{fffd}\u{fffd}\u{c778}')
_SlapBattle:CreateButton({
    Name = 'Badges Hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/IncognitoScripts/SlapBattles/refs/heads/main/BadgesHub'))()
    end,
})
_SlapBattle:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{c2a4}\u{d130}\u{b9ac} \u{d31c}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/DonjoScripts/Public-Scripts/refs/heads/Slap-Battles/MasteryHelper.NewestVersion'))()
    end,
})
_SlapBattle:CreateButton({
    Name = 'Edgelord(\u{cee4}\u{c2a4}\u{d140} \u{ae00}\u{b7ec}\u{be0c})',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/CludeHub/GameScript/refs/heads/main/Edgelord'))()
    end,
})

local v8 = v1:CreateTab('\u{fffd}\u{fffd}\u{c26c}', nil)

v8:CreateSection('\u{fffd}\u{fffd}\u{c778}')
v8:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{d53c}\u{b4dc} \u{d5c8}\u{be0c}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/AhmadV99/Speed-Hub-X/main/Speed%20Hub%20X.lua', true))()
    end,
})

local v9 = v1:CreateTab('\u{fffd}\u{fffd}\u{c774}\u{bc8c}', nil)

v9:CreateSection('\u{fffd}\u{fffd}\u{c778}')
v9:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{c784},ESP \u{c2a4}\u{d06c}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/tbao143/thaibao/main/TbaoHubRivals'))()
    end,
})

local v10 = v1:CreateTab('\u{fffd}\u{fffd}\u{c77c} \u{be0c}\u{b808}\u{c774}\u{d06c}', nil)

v10:CreateSection('\u{fffd}\u{fffd}\u{c778}')
v10:CreateButton({
    Name = '\u{fffd}\u{fffd}\u{d1a0} \u{d31c} \u{c2a4}\u{d06c}\u{b9bd}\u{d2b8}',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/BlitzIsKing/UniversalFarm/main/Loader/Regular'))()
    end,
})
v10:CreateButton({
    Name = 'God Hub(\u{d0a4} \u{c788}\u{c74c})',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/kiciahook/kiciahook/refs/heads/main/loader.lua'))()
    end,
})

local v11 = v1:CreateTab('\u{fffd}\u{fffd}\u{b8e8} \u{b85d}:\u{b77c}\u{c774}\u{bc8c}', nil)

v11:CreateSection('\u{fffd}\u{fffd}\u{c778}')
v11:CreateButton({
    Name = 'NS Hub(\u{d0a4} \u{c788}\u{c74c})',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/OhhMyGehlee/fo/refs/heads/main/ot'))()
    end,
})
