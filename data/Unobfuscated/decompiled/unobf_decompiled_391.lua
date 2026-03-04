
local _ScreenGui = Instance.new('ScreenGui')
local _ImageButton = Instance.new('ImageButton')
local _UICorner = Instance.new('UICorner')

_ScreenGui.Parent = game.CoreGui
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ImageButton.Parent = _ScreenGui
_ImageButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_ImageButton.BorderSizePixel = 0
_ImageButton.Position = UDim2.new(0.10615778, 0, 0.16217947, 0)
_ImageButton.Size = UDim2.new(0, 40, 0, 40)
_ImageButton.Draggable = true
_ImageButton.Image = 'http://www.roblox.com/asset/?id=106822790075931'
_UICorner.CornerRadius = UDim.new(1, 10)
_UICorner.Parent = _ImageButton

_ImageButton.MouseButton1Down:Connect(function()
    game:GetService('VirtualInputManager'):SendKeyEvent(true, Enum.KeyCode.End, false, game)
end)

local v4 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()

repeat
    wait()
until game:IsLoaded()

local v5 = v4:CreateWindow({
    Title = 'To\u{1ea3}n Android',
    SubTitle = 'Blox Fruit',
    TabWidth = 157,
    Size = UDim2.fromOffset(550, 300),
    Acrylic = true,
    Theme = 'blue',
    MinimizeKey = Enum.KeyCode.End,
})
local v6 = {
    Main0 = v5:AddTab({
        Title = 'Th\u{f4}ng Tin',
    }),
    Main1 = v5:AddTab({
        Title = 'Script Farm',
    }),
    Main2 = v5:AddTab({
        Title = 'Katun vip',
    }),
    Main3 = v5:AddTab({
        Title = 'Auto bounty',
    }),
    Main4 = v5:AddTab({
        Title = 'SUPPORT PVP',
    }),
    Main5 = v5:AddTab({
        Title = 'Auto l\u{1ee5}m r\u{1b0}\u{1a1}ng',
    }),
    Main6 = v5:AddTab({
        Title = 'Fix lag',
    }),
}

v6.Main0:AddButton({
    Title = 'Discord',
    Description = 'TBoyRoblox Community',
    Callback = function()
        setclipboard('https://discord.gg/M7PGUNnN-community-1253927333920899153')
    end,
})
v6.Main0:AddButton({
    Title = 'Youtuber',
    Description = 'To\u{1ea3}n Android',
    Callback = function()
        setclipboard('https://www.youtube.com/@TBoyRoblox08')
    end,
})
v6.Main0:AddButton({
    Title = 'Youtuber',
    Description = 'To\u{1ea3}nAndroid',
    Callback = function()
        setclipboard('https://www.youtube.com/@gagaming-u2x')
    end,
})
v6.Main1:AddButton({
    Title = 'NgocBong',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ngocbonggaming/script/refs/heads/main/NgocBongVn.lua'))()
    end,
})
v6.Main1:AddButton({
    Title = 'min gaming',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/LuaCrack/Min/refs/heads/main/MinUp27Vn'))()
    end,
})
v6.Main1:AddButton({
    Title = 'ak gaming',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Teddyseetink/AkGamingEz/refs/heads/main/AkGaming-V3'))()
    end,
})
v6.Main1:AddButton({
    Title = '\u{110}\u{1ea1}t THG',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/LuaCrack/DatThg/refs/heads/main/DatThgV3Eng'))()
    end,
})
v6.Main1:AddButton({
    Title = 'TeddyHub',
    Description = '',
    Callback = function()
        repeat
            wait()
        until game:IsLoaded() and game.Players.LocalPlayer

        loadstring(game:HttpGet('https://raw.githubusercontent.com/Teddyseetink/Haidepzai/refs/heads/main/TeddyHub.lua'))()
    end,
})
v6.Main1:AddButton({
    Title = 'tdt hub',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://pandadevelopment.net/virtual/file/2a2ea2a6d621379a'))()
    end,
})
v6.Main1:AddButton({
    Title = 'TDT Hub Kaitun',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/TRANDUYTHINH/scriptdt/refs/heads/main/7bc2bab10110ef77%20(1).lua'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Teddy hop',
    Description = '',
    Callback = function()
        repeat
            task.wait()
        until game:IsLoaded() and (game:GetService('Players') and game.Players.LocalPlayer and game.Players.LocalPlayer:FindFirstChild('PlayerGui'))

        loadstring(game:HttpGet('https://raw.githubusercontent.com/Teddyseetink/Haidepzai/refs/heads/main/TEDDYHUB-FREEMIUM'))()
    end,
})
v6.Main1:AddButton({
    Title = 'TDT Hub Kaitun',
    Description = '',
    Callback = function()
        getgenv().AutoExecute = true

        local v7 = getgenv()
        local v8 = {}
        local v9 = {
            Enabled = false,
            ['Delay Reset'] = 3,
        }
        local v10 = {}
        local v11 = {
            Enabled = true,
            ['All Fruit'] = true,
            ['Select Fruit'] = {
                Enabled = false,
                Fruit = {},
            },
        }

        v10.Fruit = v11
        v9['Item Dont Reset'] = v10
        v8['Reset Teleport'] = v9
        v8['White Screen'] = false
        v8['Lock Fps'] = {
            Enabled = true,
            FPS = 360,
        }
        v8['Get Items'] = {
            Saber = true,
            Godhuman = true,
            ['Skull Guitar'] = true,
            ['Mirror Fractal'] = true,
            ['Cursed Dual Katana'] = true,
            ['Upgrade Race V2-V3'] = true,
            ['Auto Pull Lever'] = true,
            ['Shark Anchor'] = true,
        }
        v8['Get Rare Items'] = {
            Rengoku = false,
            ['Dragon Trident'] = false,
            ['Pole (1st Form)'] = false,
            ['Gravity Blade'] = false,
        }
        v8['Farm Fragments'] = {
            Enabled = false,
            Fragment = 50000,
        }
        v8.Chat = {
            Enabled = true,
            Text = '',
            Delay = '150',
        }
        v8['Auto Summon Rip Indra'] = true
        v8['Select Hop'] = {
            ['Hop Server If Have Player Near'] = false,
            ['Hop Find Rip Indra Get Valkyrie Helm or Get Tushita'] = true,
            ['Hop Find Dough King Get Mirror Fractal'] = false,
            ['Hop Find Raids Castle [CDK]'] = true,
            ['Hop Find Cake Queen [CDK]'] = true,
            ['Hop Find Soul Reaper [CDK]'] = true,
            ['Hop Find Darkbeard [SG]'] = true,
            ['Hop Find Mirage [ Pull Lever ]'] = false,
        }
        v8['Farm Mastery'] = {
            Melee = false,
            Sword = false,
        }
        v8['Buy Haki'] = {
            Enhancement = false,
            Skyjump = true,
            ['Flash Step'] = true,
            Observation = true,
        }
        v7.SettingFarm = v8

        loadstring(game:HttpGet('https://raw.githubusercontent.com/LongHip12/LonelyHub/refs/heads/main/LonelyHub-KaitunBF.lua'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Masterhub',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/obfmoonsec/Masterhub/refs/heads/main/obf'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Hiru Hub',
    Description = '',
    Callback = function()
        getgenv().Settings = {
            JoinTeam = true,
            Team = 'Marines',
        }

        loadstring(game:HttpGet('https://raw.githubusercontent.com/kiddohiru/Source/main/BloxFruits.lua'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Zero X Hub Auto Bounty',
    Description = '',
    Callback = function()
        repeat
            task.wait()
        until game:IsLoaded() and game.Players.LocalPlayer

        getgenv().Team = 'Pirates'
        getgenv().Mode = 'Auto Bounty'

        local v12 = getgenv()
        local v13 = {
            ['Safe Health'] = {50, 70},
            ['Custom Y Run'] = {
                Enabled = true,
                ['Y Run'] = 5000,
            },
            ['Hunt Method'] = {
                ['Use Move Predict'] = false,
                ['Hit and Run'] = false,
                Aimbot = true,
                ['ESP Player'] = true,
                ['Skip Player'] = {
                    'nhinemtheothangkhac2',
                },
                ['Max Attack Time'] = 60,
                ['Lock Bounty'] = {
                    Enabled = false,
                    Bounty = {0, 30000000},
                },
            },
            Stats = {
                Enable = false,
                ['Reset Stats'] = false,
                Point = {
                    ['Points per lift'] = nil,
                    Melee = nil,
                    Defence = nil,
                    Sword = nil,
                    Gun = nil,
                    ['Devil Fruit'] = nil,
                },
            },
            Shop = {
                ['Random Fruit'] = false,
                ['Store Fruit'] = true,
                ['Zoro Sword'] = false,
            },
            Theme = {
                Name = 'Basic',
                UIUrl = '',
                Custom = {
                    Enable = false,
                    title_color = Color3.fromRGB(255, 221, 252),
                    titleback_color = Color3.fromRGB(169, 20, 255),
                    list_color = Color3.fromRGB(255, 221, 252),
                    liststroke_color = Color3.fromRGB(151, 123, 207),
                    button_color = Color3.fromRGB(255, 221, 252),
                    title_font = Enum.Font.FredokaOne,
                    text_font = Enum.Font.Gotham,
                    title_size = 40,
                    text_size = 24,
                },
            },
            Setting = {
                World = 3,
                ['Remove Saved File'] = false,
                ['White Screen'] = false,
                ['Fast Delay'] = 0.5,
                ['Tween Speed'] = 350,
                ['Bypass TP'] = true,
                ['FPS BOOSTER'] = false,
                Url = '',
                ['Select Region'] = {
                    Enabled = true,
                    Region = {
                        'Singapore',
                    },
                },
            },
            Skip = {
                ['Avoid V4'] = false,
                Fruit = {
                    Enabled = true,
                    ['Avoid Fruit'] = {
                        'Portal-Portal',
                        'Kitsune-Kitsune',
                    },
                },
            },
            ['Spam All Skill On V4'] = {
                Enabled = true,
                Weapons = {
                    'Melee',
                    'Sword',
                    'Gun',
                    'Blox Fruit',
                },
            },
        }
        local v14 = {}
        local v15 = {
            Enable = true,
            Delay = 0.4,
            Skills = {
                Z = {
                    Enable = true,
                    HoldTime = 0.3,
                },
                X = {
                    Enable = true,
                    HoldTime = 0.2,
                },
                C = {
                    Enable = true,
                    HoldTime = 0.5,
                },
            },
        }

        v14.Melee = v15

        local v16 = {
            Enable = true,
            Delay = 0.5,
            Skills = {
                Z = {
                    Enable = true,
                    HoldTime = 1,
                },
                X = {
                    Enable = true,
                    HoldTime = 0,
                },
            },
        }

        v14.Sword = v16

        local v17 = {
            Enable = true,
            Delay = 0.3,
            Skills = {
                Z = {
                    Enable = true,
                    HoldTime = 0.1,
                },
                X = {
                    Enable = true,
                    HoldTime = 0.1,
                },
            },
        }

        v14.Gun = v17

        local v18 = {
            Enable = true,
            Delay = 0.4,
            Skills = {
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
                    HoldTime = 0.15,
                },
                V = {
                    Enable = true,
                    HoldTime = 0.2,
                },
                F = {
                    Enable = true,
                    HoldTime = 0.1,
                },
            },
        }

        v14['Blox Fruit'] = v18
        v13.Items = v14
        v12.Config = v13

        loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/ca16cb42816b395e079fa7a114352ba9.lua'))()
    end,
})
v6.Main1:AddButton({
    Title = 'l\u{1ee5}m r\u{1b0}\u{1a1}ng',
    Description = '',
    Callback = function()
        repeat
            wait()
        until game:IsLoaded() and game.Players.LocalPlayer

        getgenv().Team = 'Marines'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/trongdeptraihucscript/Main/refs/heads/main/TN-Tp-Chest.lua'))()
    end,
})
v6.Main1:AddButton({
    Title = 'NgocBong',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/flazhy/QuantumOnyx/refs/heads/main/QuantumOnyx.lua'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Gravity hud',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Dev-GravityHub/BloxFruit/refs/heads/main/Main.lua'))()
    end,
})
v6.Main1:AddButton({
    Title = 'NM hud(redz Hud fake)',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/B6YlbRFj/raw'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Min V5',
    Description = '',
    Callback = function()
        getgenv().Team = 'Marines'

        loadstring(game:HttpGet('https://github.com/LuaCrack/Min/raw/refs/heads/main/MinVnV5'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Min V5',
    Description = '',
    Callback = function()
        getgenv().Team = 'Marines'

        loadstring(game:HttpGet('https://github.com/LuaCrack/Min/raw/refs/heads/main/MinVnV5'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Tsuo Hub',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Tsuo7/TsuoHub/main/Tsuoscripts'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Teddy hud',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://pandadevelopment.net/virtual/file/ea696e8e7439ba51'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Speed Hud X',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/AhmadV99/Speed-Hub-X/main/Speed%20Hub%20X.lua', true))()
    end,
})
v6.Main1:AddButton({
    Title = 'Vxeze Hub:',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Dex-Bear/Vxezehub/refs/heads/main/VxezeHubMain'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Zinner Hub',
    Description = '',
    Callback = function()
        getgenv().Team = 'Pirates'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/HoangNguyenk8/Roblox/refs/heads/main/BF-Main.luau'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Volcano Hub',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/wpisstestfprg/Volcano/refs/heads/main/VolcanoNewUpdated.luau'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Than Hub',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/thantzy/thanhub/refs/heads/main/thanv1'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Relz Hub',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/farghii/relzhub/refs/heads/main/v2.bloxfruits.lua'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Ganteng Hud',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/516a5669fc39b4945cd0609a08264505.lua'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Monster Hub',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/giahuy2511-coder/MonsterHub/refs/heads/main/MonsterHub'))()
    end,
})
v6.Main1:AddButton({
    Title = 'BapRed Hub',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/LuaCrack/BapRed/main/BapRedHub'))()
    end,
})
v6.Main1:AddButton({
    Title = 'MatsuneHub',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/RealMatsune/Rolls-Rocye/refs/heads/main/Loading.lua'))()
    end,
})
v6.Main1:AddButton({
    Title = 'DersiX Hud',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Dev-DersiX/Dersi-X-Hub/refs/heads/main/Main.lua'))()
    end,
})
v6.Main1:AddButton({
    Title = 'Sunny Hud',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/xNaos/Sunny-Hub/refs/heads/main/Loader'))()
    end,
})
v6.Main3:AddButton({
    Title = 'VisionX',
    Description = '',
    Callback = function()
        local v19 = _G
        local v20 = {
            team = 'Pirates',
            servertohop = 'Singapore',
            timetoskip = 80,
            timetohop = 600,
            autouselowgraphic = true,
            autoQ = false,
            random = true,
            autoken = true,
            enablev4 = true,
            enablev3 = true,
            blackscreen = false,
            ignorefruits = {
                'Portal-Portal',
            },
            safezone = {
                HighestHealth = 65,
                LowestHealth = 35,
            },
            methodclicks = {
                LowerHealthToM1 = 4000,
                Delay = 0.25,
                Melee = true,
                Sword = false,
                Gun = false,
            },
        }
        local v21 = {}
        local v22 = {Enable = true}
        local v23 = {
            Z = {
                Enable = true,
                Number = 3,
                HoldTime = 0.15151515,
            },
            X = {
                Enable = true,
                Number = 5,
                HoldTime = 0.15151515,
            },
            C = {
                Enable = true,
                Number = 4,
                HoldTime = 0.15151515,
            },
        }

        v22.Skills = v23
        v21.Melee = v22

        local v24 = {Enable = true}
        local v25 = {
            Z = {
                Enable = true,
                Number = 1,
                HoldTime = 0.15151515,
            },
            X = {
                Enable = true,
                Number = 2,
                HoldTime = 0.15151515,
            },
        }

        v24.Skills = v25
        v21.Sword = v24

        local v26 = {Enable = false}
        local v27 = {
            Z = {
                Enable = true,
                Number = 4,
                0.15151515,
            },
            X = {
                Enable = true,
                Number = 1,
                HoldTime = 0.15151515,
            },
            C = {
                Enable = true,
                Number = 4.5,
                HoldTime = 0.15151515,
            },
            V = {
                Enable = true,
                Number = 7,
                HoldTime = 0.15151515,
            },
            F = {
                Enable = true,
                Number = 8,
                HoldTime = 0.15151515,
            },
        }

        v26.Skills = v27
        v21['Blox Fruit'] = v26

        local v28 = {Enable = true}
        local v29 = {
            Z = {
                Enable = true,
                Number = 5,
                HoldTime = 0.15151515,
            },
            X = {
                Enable = true,
                Number = 1,
                HoldTime = 0.15151515,
            },
        }

        v28.Skills = v29
        v21.Gun = v28
        v20.custom = v21
        v20.webhook = {
            Enabled = true,
            Url = '',
        }
        v19.config = v20

        loadstring(game:HttpGet('https://raw.githubusercontent.com/RedGamer12/VisionX/refs/heads/main/bounty-obfuscated.lua'))()
    end,
})
v6.Main3:AddButton({
    Title = 'Hiru Hud',
    Description = '',
    Callback = function()
        repeat
            wait()
        until game:IsLoaded() and game.Players.LocalPlayer

        local v30 = {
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
                GunMode = false,
            },
            Fruit = {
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

        getgenv().Setting = v30

        loadstring(game:HttpGet('https://raw.githubusercontent.com/KiddoHiru/BloxFruits/main/AutoBounty.lua'))()
    end,
})
v6.Main4:AddButton({
    Title = 'CentuDox Hub:',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ParadozCode/CentuDox-Hub-Paradoz-Hub/refs/heads/main/CentudoxLoader.xyz', true))()
    end,
})
v6.Main4:AddButton({
    Title = 'KrovynHub:',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Krovyn/KrovynHub/refs/heads/main/TOP_PVP'))()
    end,
})
v6.Main4:AddButton({
    Title = 'Tr\u{1ea9}u Roblox',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/traurobloxdeptrai/traukhoaito/refs/heads/main/pvptest.lua'))()
    end,
})
v6.Main5:AddButton({
    Title = 'Hiru hud',
    Description = '',
    Callback = function()
        repeat
            wait()
        until game:IsLoaded() and game.Players.LocalPlayer

        getgenv().Settings = {
            JoinTeam = true,
            Team = 'Marines',
        }
        getgenv().StopItemChest = true
        getgenv().WhiteScreen = false
        getgenv().EspChest = true
        getgenv().BoostFps = false

        loadstring(game:HttpGet('https://raw.githubusercontent.com/KiddoHiru/BloxFruits/main/AutoChest.lua'))()
    end,
})
v6.Main5:AddButton({
    Title = 'Tr\u{1ecd}ng Nguy\u{1ec5}n',
    Description = '',
    Callback = function()
        repeat
            wait()
        until game:IsLoaded() and game.Players.LocalPlayer

        getgenv().Team = 'Marines'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/trongdeptraihucscript/Main/refs/heads/main/TN-Tp-Chest.lua'))()
    end,
})
v6.Main6:AddButton({
    Title = 'Turbo Lite',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/TurboLite/Script/main/FixLag.lua'))()
    end,
})
v6.Main6:AddButton({
    Title = 'Bloxtrap',
    Description = '',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/qwertyui-is-back/Bloxstrap/main/Initiate.lua'), 'lol')()
    end,
})
