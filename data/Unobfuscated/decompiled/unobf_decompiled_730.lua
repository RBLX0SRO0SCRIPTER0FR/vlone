
loadstring(game:HttpGet('https://raw.githubusercontent.com/daucobonhi/Ui-Redz-V2/refs/heads/main/UiREDzV2.lua'))()

local v1 = MakeWindow
local v2 = {
    Hub = {
        Title = '\u{110}GB ROBLOX',
        Animation = '\u{110}GB SCRIPT V2',
    },
}
local v3 = {
    KeySystem = false,
    Title = 'Key System',
    Description = '',
    KeyLink = '',
    Keys = {
        '1234',
    },
    Notifi = {
        Notifications = true,
        CorrectKey = 'Running the Script...',
        Incorrectkey = 'The key is incorrect',
        CopyKeyLink = 'Copied to Clipboard',
    },
}

v2.Key = v3

v1(v2)
MinimizeButton({
    Image = 'http://www.roblox.com/asset/?id=130947856929902',
    Size = {60, 60},
    Color = Color3.fromRGB(10, 10, 10),
    Corner = true,
    Stroke = false,
    StrokeColor = Color3.fromRGB(255, 0, 0),
})

local v4 = MakeTab({
    Name = 'Script vip',
})
local v5 = MakeTab({
    Name = 'Script menu redz',
})
local v6 = MakeTab({
    Name = 'Script hop',
})
local v7 = MakeTab({
    Name = 'Script kaitun',
})
local v8 = MakeTab({
    Name = 'Script aimbot',
})
local v9 = MakeTab({
    Name = 'Script auto buonty',
})
local v10 = MakeTab({
    Name = 'th\u{f4}ng tin',
})

AddButton(v4, {
    Name = 'script xeter vip 1',
    Callback = function()
        getgenv().Version = 'V1'
        getgenv().Team = 'Marines'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/TlDinhKhoi/Xeter/refs/heads/main/Main.lua'))()
    end,
})
AddButton(v4, {
    Name = 'script quantum hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/flazhy/QuantumOnyx/refs/heads/main/QuantumOnyx.lua'))()
    end,
})
AddButton(v4, {
    Name = 'script blue hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Dev-BlueX/BlueX-Hub/refs/heads/main/Main.lua'))()
    end,
})
AddButton(v4, {
    Name = 'script tdt hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ThinhNek343/tdthub/refs/heads/main/maintdt.lua'))()
    end,
})
AddButton(v4, {
    Name = 'script night mystic v2',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/B6YlbRFj/raw'))()
    end,
})
AddButton(v4, {
    Name = 'script teddy hub',
    Callback = function()
        repeat
            wait()
        until game:IsLoaded() and game.Players.LocalPlayer

        loadstring(game:HttpGet('https://raw.githubusercontent.com/Teddyseetink/Haidepzai/refs/heads/main/TeddyHub.lua'))()
    end,
})
AddButton(v4, {
    Name = 'script omg hub',
    Callback = function()
        getgenv().Setting = {
            JoinTeam = 'Pirates',
        }

        loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/ed4ceb1ed1328604023ed2017a8aa73e.lua'))()
    end,
})
AddButton(v4, {
    Name = 'script w azure kh\u{f4}ng h\u{1ed7} tr\u{1ee3} m\u{1ed9}t s\u{1ed1} client',
    Callback = function()
        loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/85e904ae1ff30824c1aa007fc7324f8f.lua'))()
    end,
})
AddButton(v5, {
    Name = 'script redz v2 fake',
    Callback = function()
        loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/20f318386e3fbf069ee3fa797cfc9f34.lua'))()
    end,
})
AddButton(v5, {
    Name = 'script tuananh ios',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/AnhTuanDzai-Hub/TuanAnhIOS/refs/heads/main/TuanAnhIOS-Main.Lua'))()
    end,
})
AddButton(v5, {
    Name = 'script rubu hub v5',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Bubu2k/Rubutv/refs/heads/main/rubuhubv5.lua'))()
    end,
})
AddButton(v5, {
    Name = 'script god hub',
    Callback = function()
        repeat
            wait()
        until game:IsLoaded() and game.Players.LocalPlayer

        loadstring(game:HttpGet('https://raw.githubusercontent.com/shinichi-dz/phucshinsayhi/refs/heads/main/Loader.lua'))()
    end,
})
AddButton(v5, {
    Name = 'script datthg hub v4',
    Callback = function()
        getgenv().Team = 'Marines'

        loadstring(game:HttpGet('https://github.com/LuaCrack/DatThg/raw/refs/heads/main/DatThgEngV4'))()
    end,
})
AddButton(v5, {
    Name = 'script gravity hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Dev-GravityHub/BloxFruit/refs/heads/main/Main.lua'))()
    end,
})
AddButton(v5, {
    Name = 'lemon hub key: lemon-hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/trieu1082/Lemon-hub/refs/heads/main/Lemon-hub-cute.lua'))()
    end,
})
AddButton(v5, {
    Name = 'dum hub key:Dum-Hub-Dz',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/huy384/DumHubdz./refs/heads/main/DumHub.lua'))()
    end,
})
AddButton(v6, {
    Name = 'script hop',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/noguchihyuga/script/refs/heads/main/hopserver.lua'))()
    end,
})
AddButton(v6, {
    Name = 'script teddy hop-c\u{1ea7}n key',
    Callback = function()
        repeat
            task.wait()
        until game:IsLoaded() and (game:GetService('Players') and game.Players.LocalPlayer and game.Players.LocalPlayer:FindFirstChild('PlayerGui'))

        loadstring(game:HttpGet('https://raw.githubusercontent.com/Teddyseetink/Haidepzai/refs/heads/main/TEDDYHUB-FREEMIUM'))()
    end,
})
AddButton(v6, {
    Name = 'script vexeze hop',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Dex-Bear/Vxezehub/refs/heads/main/HopFree.lua'))()
    end,
})
AddButton(v4, {
    Name = 'script hinishi hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Dev-Hinishi/Hinishi-Hub/refs/heads/main/BetaVersion.lua'))()
    end,
})
AddButton(v5, {
    Name = 'Falo hub',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/trungdao2k4/buffalo/refs/heads/main/buffalomain.lua'))()
    end,
})
AddButton(v5, {
    Name = 'script redz vip1 fake',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/huy384/redzHub/refs/heads/main/redzHub.lua'))()
    end,
})
AddButton(v7, {
    Name = 'script teddy kaitun',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/fadV8ldd/raw'))()
    end,
})
AddButton(v7, {
    Name = 'script dragon kaitun',
    Callback = function()
        local v11 = {
            Team = 'Pirates',
            ['Tween Speed'] = 300,
            ['Skip Level'] = true,
            ['Rainbow Haki'] = false,
            ['Pull Level'] = true,
            ['Same Y'] = true,
            Haki = {
                Buso = true,
                Skyjump = true,
                ['Flash Step'] = true,
            },
            Melee = {
                ['Auto Fully Fighting Style'] = true,
            },
            Sword = {
                Saber = true,
                ['Cursed Dual Katana'] = true,
            },
            Gun = {
                Kabucha = false,
                ['Skull Guitar'] = true,
            },
            Webhook = {
                Enabled = false,
                WebhookUrl = '',
            },
        }

        getgenv().Config_DragonHub = v11

        loadstring(game:HttpGet('https://raw.githubusercontent.com/Flontium2/Dragon-Hub/refs/heads/main/Kaitun.lua'))()
    end,
})
AddButton(v8, {
    Name = 'script tsuol aimbot',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Tsuo7/TsuoHub/main/Tsuoscripts'))()
    end,
})
AddButton(v8, {
    Name = 'script fly gui v4 - script \u{111}\u{1ec3} bay',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.txt'))()
    end,
})
AddButton(v8, {
    Name = 'script fix lag - d\u{f9}ng \u{111}\u{1ec3} gi\u{1ea3}m lag',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/TurboLite/Script/main/FixLag.lua'))()
    end,
})
AddButton(v9, {
    Name = 'script teddy buonty',
    Callback = function()
        local v12 = getgenv()
        local v13 = {
            Team = 'Pirates',
            Chat = {},
            ['Skip Race V4'] = true,
            Misc = {
                ['Enable Lock Bounty'] = false,
                ['Lock Bounty'] = {0, 300000000},
                ['Lock Camera'] = true,
                ['Enable Cam Farm'] = false,
                ['White Screen'] = false,
                ['FPS Boost'] = false,
                ['Random & Store Fruit'] = true,
            },
        }
        local v14 = {}
        local v15 = {
            Enable = true,
            Z = {
                Enable = true,
                ['Hold Time'] = 1,
            },
            X = {
                Enable = true,
                ['Hold Time'] = 0,
            },
            C = {
                Enable = true,
                ['Hold Time'] = 0,
            },
        }

        v14.Melee = v15

        local v16 = {
            Enable = false,
            Z = {
                Enable = true,
                ['Hold Time'] = 1.5,
            },
            X = {
                Enable = true,
                ['Hold Time'] = 0,
            },
            C = {
                Enable = true,
                ['Hold Time'] = 0,
            },
            V = {
                Enable = true,
                ['Hold Time'] = 0,
            },
            F = {
                Enable = true,
                ['Hold Time'] = 0,
            },
        }

        v14['Blox Fruit'] = v16

        local v17 = {
            Enable = true,
            Z = {
                Enable = true,
                ['Hold Time'] = 0.3,
            },
            X = {
                Enable = true,
                ['Hold Time'] = 0.2,
            },
        }

        v14.Sword = v17

        local v18 = {
            Enable = false,
            Z = {
                Enable = true,
                ['Hold Time'] = 0.5,
            },
            X = {
                Enable = true,
                ['Hold Time'] = 0.3,
            },
        }

        v14.Gun = v18
        v13.Item = v14
        v12.Setting = v13

        loadstring(game:HttpGet('https://raw.githubusercontent.com/Teddyseetink/Haidepzai/refs/heads/main/TEDDYHUB-AUTOBOUNTY'))()
    end,
})
AddButton(v9, {
    Name = 'hoho buonty - c\u{1ea7}n get key',
    Callback = function()
        local v19 = _G
        local v20 = {
            Avatar = '',
            ['Farm Method'] = 'Normal',
            ['Select Team'] = 'Pirate',
            ['Discord Webhook'] = '',
            ['Bypass Teleport'] = false,
            ['Max Level Distance'] = 612,
            ["Don't attack friends"] = true,
            ["Don't attack player have cup"] = false,
            ['Distance Attack Y'] = 6,
            ['Chat After Kill'] = {
                Active = false,
                ['List Chat'] = {
                    'i have a good gaming chair',
                    'No skill? Use Hoho hub',
                    'How to play this game',
                    'im new',
                    'your bad',
                },
            },
            Yourself = {
                ['Invisible From Ken'] = false,
                ['No Stun'] = true,
            },
            SafeZone = {
                Enabled = true,
                ['Health Left (%)'] = 40,
                ['Wait Until Heal (%)'] = 80,
            },
            ['Time Control'] = {
                ['Max Time Target Player'] = 120,
            },
        }
        local v21 = {
            ['Auto Click'] = true,
        }
        local v22 = {
            Z = {
                Enabled = true,
                Hold = 0.05,
                WaitNextSkill = 0.6,
            },
            X = {
                Enabled = true,
                Hold = 0.05,
                WaitNextSkill = 0.6,
            },
            C = {
                Enabled = true,
                Hold = 0.05,
                WaitNextSkill = 0.6,
            },
        }

        v21.Melee = v22

        local v23 = {
            Z = {
                Enabled = true,
                Hold = 0.05,
                WaitNextSkill = 0.6,
            },
            X = {
                Enabled = true,
                Hold = 0.05,
                WaitNextSkill = 0.6,
            },
        }

        v21.Sword = v23

        local v24 = {
            Z = {
                Enabled = true,
                Hold = 0.05,
                WaitNextSkill = 0.6,
            },
            X = {
                Enabled = true,
                Hold = 0.05,
                WaitNextSkill = 0.6,
            },
        }

        v21.Gun = v24

        local v25 = {
            Z = {
                Enabled = true,
                Hold = 0.05,
                WaitNextSkill = 0.6,
            },
            X = {
                Enabled = true,
                Hold = 0.05,
                WaitNextSkill = 0.6,
            },
            C = {
                Enabled = true,
                Hold = 0.05,
                WaitNextSkill = 0.6,
            },
            V = {
                Enabled = false,
                Hold = 0.05,
                WaitNextSkill = 0.6,
            },
            F = {
                Enabled = true,
                Hold = 0.05,
                WaitNextSkill = 0.6,
            },
        }

        v21.Fruit = v25
        v20.Abilities = v21
        v20['Supper Fix Lag'] = true
        v20['Auto Gacha & Store Fruit'] = true
        v20['Use Portal Teleport'] = true
        v20.Esp = true
        v20['Fast Attack'] = false
        v20['No Skill CD'] = false
        v19['HoHo Hub Auto Bounty V36'] = v20
        _G.loadCustomId = 'e5f02409dae922162aaf94a7ea76b6e2'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/acsu123/HOHO_H/main/Loading_UI'))()
    end,
})
AddButton(v9, {
    Name = 'script hiru buonty',
    Callback = function()
        repeat
            wait()
        until game:IsLoaded() and game.Players.LocalPlayer

        local v26 = {
            Team = 'Pirates',
            ['Skip Race V4'] = true,
            Melee = {
                Enable = true,
                Z = {
                    Enable = true,
                    HoldTime = 0.1,
                },
                X = {
                    Enable = true,
                    HoldTime = 0.1,
                },
                C = {
                    Enable = true,
                    HoldTime = 0.1,
                },
                Delay = 1,
            },
            Sword = {
                Enable = true,
                Z = {
                    Enable = true,
                    HoldTime = 0.1,
                },
                X = {
                    Enable = true,
                    HoldTime = 0.1,
                },
                Delay = 1,
            },
            Gun = {
                Enable = false,
                Z = {
                    Enable = true,
                    HoldTime = 0.1,
                },
                X = {
                    Enable = true,
                    HoldTime = 0.1,
                },
                Delay = 1,
                GunMode = false,
            },
            Fruit = {
                Enable = false,
                Z = {
                    Enable = true,
                    HoldTime = 0.1,
                },
                X = {
                    Enable = true,
                    HoldTime = 0.1,
                },
                C = {
                    Enable = true,
                    HoldTime = 0.1,
                },
                V = {
                    Enable = false,
                    HoldTime = 0.1,
                },
                F = {
                    Enable = true,
                    HoldTime = 0.1,
                },
                Delay = 1,
            },
            Hunt = {
                Min = 0,
                Max = 30000000,
            },
            Skip = {
                Fruit = false,
                FruitList = {
                    'Buddha',
                    'Tiger',
                    'T-Rex',
                },
                SafeZone = true,
            },
            SafeHealth = {Health = 4500},
            Another = {
                V3 = true,
                V4 = true,
                CustomHealth = true,
                Health = 4500,
                FPSBoots = false,
            },
        }

        getgenv().Setting = v26

        loadstring(game:HttpGet('https://raw.githubusercontent.com/KiddoHiru/BloxFruits/main/AutoBounty.lua'))()
    end,
})
AddButton(v10, {
    name = 'youtube',
    Description = 'Click(Copy)',
    Callback = function()
        setclipboard('tiktok.com/@dgbvonguota')
    end,
})
AddButton(v10, {
    name = ' youtube ',
    Description = 'Click(Copy)',
    Callback = function()
        setclipboard('https://youtube.com/@dgb-scripter?si=q6AhMnP9ccgDixpx')
    end,
})
AddButton(v10, {
    name = 'discord',
    Description = 'Click(Copy)',
    Callback = function()
        setclipboard('https://discord.gg/MjGt2bTWBS')
    end,
})
