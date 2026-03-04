
warn('Beta')

local v1 = '\r\n-\r\n ________  ___  ___  ___       ___  ________  ___      ___ ________     \r\n|\\   __  \\|\\  \\|\\  \\|\\  \\     |\\  \\|\\   ____\\|\\  \\    /  /|\\_____  \\    \r\n\\ \\  \\|\\  \\ \\  \\\\\\  \\ \\  \\    \\ \\  \\ \\  \\___|\\ \\  \\  /  / ||____|\\ /_   \r\n \\ \\   _  _\\ \\  \\\\\\  \\ \\  \\    \\ \\  \\ \\  \\    \\ \\  \\/  / /      \\|\\  \\  \r\n  \\ \\  \\\\  \\\\ \\  \\\\\\  \\ \\  \\____\\ \\  \\ \\  \\____\\ \\    / /      __\\_\\  \\ \r\n   \\ \\__\\\\ _\\\\ \\_______\\ \\_______\\ \\__\\ \\_______\\ \\__/ /      |\\_______\\\r\n    \\|__|\\|__|\\|_______|\\|_______|\\|__|\\|_______|\\|__|/       \\|_______|\r\n                                                                        \r\n                                                                        \r\n                                                                        \r\n'

print(v1)

local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()
local v3 = v2:MakeWindow({
    Name = 'Rulic Key',
    HidePremium = false,
    SaveConfig = true,
    IntroText = 'if you sigma say Nice Script',
    IntroEnabled = true,
    ConfigFolder = 'Key Test',
}):MakeTab({
    Name = 'Key System',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v2:MakeNotification({
    Name = 'Loading Script',
    Content = 'Notification content... what will it say??',
    Image = 'rbxassetid://4483345998',
    Time = 5,
})
v3:AddButton({
    Name = 'Getkey',
    Callback = function()
        setclipboard('https://discord.gg/vfEB4gpv')
    end,
})
v2:MakeNotification({
    Name = 'Loaded Script',
    Content = 'Notification content... what will it say??',
    Image = 'rbxassetid://4483345998',
    Time = 5,
})
v3:AddTextbox({
    Name = 'Key',
    Default = '',
    TextDisappear = true,
    Callback = function(p4)
        print(p4)

        if p4 == 'AbC4dE7GhIjKL2mN8pQr' then
            warn('frr')

            local v5 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()
            local v6 = v5:MakeWindow({
                Name = 'Rulic Hub V3',
                HidePremium = false,
                IntroText = 'Rulic Hub',
                SaveConfig = true,
                ConfigFolder = 'OrionTest',
            })
            local v7 = v6:MakeTab({
                Name = 'Universal Script',
                Icon = 'rbxassetid://4483345998',
                PremiumOnly = false,
            })

            v5:MakeNotification({
                Name = 'Loading Script',
                Content = 'Notification content... what will it say??',
                Image = 'rbxassetid://4483345998',
                Time = 5,
            })
            v7:AddButton({
                Name = 'Universal Tool giver(WIP)',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/yofriendfromschool1/Sky-Hub-Backup/main/gametoolgiver.lua'))()
                end,
            })
            v7:AddButton({
                Name = 'Delete Mob Cheat Engine(Aimbot)',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Mick-gordon/Hyper-Escape/main/DeleteMobCheatEngine.lua'))()
                end,
            })
            v7:AddButton({
                Name = 'inf yield',
                Callback = function()
                    warn('loading')
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
                    warn('my name is tanako1234567')
                end,
            })
            v7:AddButton({
                Name = 'Dex V5',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/dyyll/Dex-V5-leak/refs/heads/main/Dex%20V5.lua'))()
                end,
            })

            local v8 = v6:MakeTab({
                Name = 'Others Script Hub',
                Icon = 'rbxassetid://4483345998',
                PremiumOnly = false,
            })

            v8:AddButton({
                Name = 'Script Hub V3',
                Callback = function()
                    warn('lmao')
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/scripthubekitten/SCRIPTHUBV3/main/SCRIPTHUBV3', true))()
                    warn('done')
                end,
            })
            v8:AddButton({
                Name = 'Solara Hub',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/samuraa1/Solara-Hub/refs/heads/main/Solara%20Hub.lua'))()
                end,
            })
            v8:AddButton({
                Name = 'Velocity Hub',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/GamingBears/Scripts/main/VelocityHub'))()
                end,
            })
            v7:AddButton({
                Name = 'Hitbox',
                Callback = function()
                    if not _G.LH then
                        local _ScreenGui = Instance.new('ScreenGui')
                        local _TextButton = Instance.new('TextButton')
                        local _ScreenGui2 = Instance.new('ScreenGui')
                        local _Frame = Instance.new('Frame')
                        local _TextLabel = Instance.new('TextLabel')
                        local _TextBox = Instance.new('TextBox')
                        local _TextBox2 = Instance.new('TextBox')
                        local _TextBox3 = Instance.new('TextBox')
                        local _TextBox4 = Instance.new('TextBox')
                        local _TextLabel2 = Instance.new('TextLabel')

                        _ScreenGui2.Name = 'FightingGui'
                        _ScreenGui2.Parent = game.CoreGui
                        _ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                        _ScreenGui.Name = 'Tools'
                        _ScreenGui.Parent = game.CoreGui
                        _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                        _TextButton.Name = 'Open'
                        _TextButton.Parent = _ScreenGui
                        _TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                        _TextButton.Position = UDim2.new(0, 0, 0.451871663, 0)
                        _TextButton.Size = UDim2.new(0, 78, 0, 50)
                        _TextButton.Font = Enum.Font.SourceSans
                        _TextButton.Text = 'Open'
                        _TextButton.TextColor3 = Color3.fromRGB(250, 0, 0)
                        _TextButton.TextScaled = true
                        _TextButton.TextSize = 14
                        _TextButton.TextWrapped = true

                        _TextButton.MouseButton1Down:Connect(function()
                            if _ScreenGui2.Enabled then
                                _ScreenGui2.Enabled = not _ScreenGui2.Enabled
                            else
                                _ScreenGui2.Enabled = true
                            end
                        end)

                        _Frame.Parent = _ScreenGui2
                        _Frame.Active = true
                        _Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                        _Frame.Position = UDim2.new(0.073011741, 0, 0.237333342, 0)
                        _Frame.Size = UDim2.new(0, 273, 0, 221)
                        _Frame.Draggable = true
                        _Frame.Active = true
                        _Frame.Selectable = true
                        _TextLabel.Name = 'Cre'
                        _TextLabel.Parent = _Frame
                        _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                        _TextLabel.Position = UDim2.new(0, 0, -0.226244345, 0)
                        _TextLabel.Size = UDim2.new(0, 273, 0, 50)
                        _TextLabel.Font = Enum.Font.SourceSans
                        _TextLabel.Text = 'Script Modded by isnone'
                        _TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
                        _TextLabel.TextScaled = true
                        _TextLabel.TextSize = 14
                        _TextLabel.TextWrapped = true
                        _TextBox.Name = 'HitBox'
                        _TextBox.Parent = _Frame
                        _TextBox.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                        _TextBox.Position = UDim2.new(0.0586080588, 0, 0.0995475128, 0)
                        _TextBox.Size = UDim2.new(0, 65, 0, 50)
                        _TextBox.Font = Enum.Font.SourceSans
                        _TextBox.PlaceholderColor3 = Color3.fromRGB(0, 0, 0)
                        _TextBox.PlaceholderText = 'Hitbox'
                        _TextBox.Text = '2'
                        _TextBox.TextColor3 = Color3.fromRGB(0, 0, 0)
                        _TextBox.TextScaled = true
                        _TextBox.TextSize = 14
                        _TextBox.TextWrapped = true
                        _TextBox2.Name = 'Red'
                        _TextBox2.Parent = _Frame
                        _TextBox2.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                        _TextBox2.Position = UDim2.new(0.485832304, 0, 0.0995475128, 0)
                        _TextBox2.Size = UDim2.new(0, 37, 0, 31)
                        _TextBox2.Font = Enum.Font.SourceSans
                        _TextBox2.PlaceholderColor3 = Color3.fromRGB(0, 0, 0)
                        _TextBox2.PlaceholderText = 'Red'
                        _TextBox2.Text = ''
                        _TextBox2.TextColor3 = Color3.fromRGB(0, 0, 0)
                        _TextBox2.TextSize = 14
                        _TextBox3.Name = 'Green'
                        _TextBox3.Parent = _Frame
                        _TextBox3.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
                        _TextBox3.Position = UDim2.new(0.665319502, 0, 0.0995475128, 0)
                        _TextBox3.Size = UDim2.new(0, 37, 0, 31)
                        _TextBox3.Font = Enum.Font.SourceSans
                        _TextBox3.PlaceholderColor3 = Color3.fromRGB(0, 0, 0)
                        _TextBox3.PlaceholderText = 'Green'
                        _TextBox3.Text = ''
                        _TextBox3.TextColor3 = Color3.fromRGB(0, 0, 0)
                        _TextBox3.TextSize = 14
                        _TextLabel2.Parent = _Frame
                        _TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                        _TextLabel2.Position = UDim2.new(0.47118023, 0, 0.325791866, 0)
                        _TextLabel2.Size = UDim2.new(0, 140, 0, 37)
                        _TextLabel2.Font = Enum.Font.SourceSans
                        _TextLabel2.Text = 'Colors'
                        _TextLabel2.TextColor3 = Color3.fromRGB(0, 0, 0)
                        _TextLabel2.TextScaled = true
                        _TextLabel2.TextSize = 14
                        _TextLabel2.TextWrapped = true
                        _TextBox4.Name = 'Blue'
                        _TextBox4.Parent = _Frame
                        _TextBox4.BackgroundColor3 = Color3.fromRGB(0, 0, 255)
                        _TextBox4.Position = UDim2.new(0.837480664, 0, 0.0995475128, 0)
                        _TextBox4.Size = UDim2.new(0, 37, 0, 31)
                        _TextBox4.Font = Enum.Font.SourceSans
                        _TextBox4.PlaceholderColor3 = Color3.fromRGB(0, 0, 0)
                        _TextBox4.PlaceholderText = 'Blue'
                        _TextBox4.Text = ''
                        _TextBox4.TextColor3 = Color3.fromRGB(0, 0, 0)
                        _TextBox4.TextSize = 14

                        game:GetService('RunService').RenderStepped:connect(function()
                            local v19 = next
                            local v20, v21 = game:GetService('Players'):GetPlayers()

                            while true do
                                local v22

                                v21, v22 = v19(v20, v21)

                                if v21 == nil then
                                    break
                                end
                                if v22.Name ~= game:GetService('Players').LocalPlayer.Name then
                                    v22.Character.HumanoidRootPart.Size = Vector3.new(_TextBox.Text, _TextBox.Text, _TextBox.Text)
                                    v22.Character.HumanoidRootPart.Transparency = 0.8
                                    v22.Character.HumanoidRootPart.Color = Color3.new(_TextBox2.Text, _TextBox3.Text, _TextBox4.Text)
                                    v22.Character.HumanoidRootPart.Material = 'Neon'
                                    v22.Character.HumanoidRootPart.CanCollide = false
                                end
                            end
                        end)

                        _G.LH = true
                    end
                end,
            })
            v6:MakeTab({
                Name = 'Elemental Powers Tycoon',
                Icon = 'rbxassetid://4483345998',
                PremiumOnly = false,
            }):AddButton({
                Name = 'Ouxi (All Executor)',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/iiprixe/Ouxi/main/Elemental%20Powers%20Tycoon%20%5Bv1%5D'))()
                end,
            })

            local v23 = v6:MakeTab({
                Name = 'Fling Things And People',
                Icon = 'rbxassetid://4483345998',
                PremiumOnly = false,
            })

            v23:AddButton({
                Name = 'Killa Hub V1.1(WIP)',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/BadnanaX/KillaHubV1.1/refs/heads/main/Script'))()
                end,
            })
            v23:AddButton({
                Name = 'SigmaHub',
                Callback = function()
                    loadstring(game:HttpGet('https://rawscripts.net/raw/Fling-Things-and-People-ppl-20407'))()
                end,
            })
            v23:AddButton({
                Name = 'Versel Hub(OP)',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/VerbalHubz/Verbal-Hub/main/Verbalhub.lua', true))()
                    Player:SetAttribute('MouseLockEnabled', true)
                end,
            })

            local v24 = v6:MakeTab({
                Name = 'The Strongest Battleground',
                Icon = 'rbxassetid://4483345998',
                PremiumOnly = false,
            })

            v24:AddButton({
                Name = 'KadeHub',
                Callback = function()
                    loadstring(game:HttpGet('https://rawscripts.net/raw/The-Strongest-Battlegrounds-KadeHub-16735'))()
                end,
            })
            v24:AddButton({
                Name = 'Volta(sonic) !Lag Warning!',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Reapvitalized/TSB/refs/heads/main/VOLTA.lua'))()
                end,
            })
            v24:AddButton({
                Name = 'Toji + 2',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Wi-sp/Limitless-legacy/refs/heads/main/GUI'))()
                end,
            })
            v24:AddButton({
                Name = 'Arcaura(Garou)',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Reapvitalized/TSB/refs/heads/main/ARCAURA.lua'))()
                end,
            })
            v24:AddButton({
                Name = 'Floating Girl(Atomic)',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Reapvitalized/TSB/refs/heads/main/FLOATING_GIRL.lua'))()
                end,
            })
            v6:MakeTab({
                Name = 'Arsenal',
                Icon = 'rbxassetid://4483345998',
                PremiumOnly = false,
            }):AddButton({
                Name = 'QuotasHub (OP)',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Insertl/QuotasHub/main/BETAv1.3'))()
                end,
            })
            v6:MakeTab({
                Name = 'Destruction Sim',
                Icon = 'rbxassetid://4483345998',
                PremiumOnly = false,
            }):AddButton({
                Name = 'inf money',
                Callback = function()
                    loadstring(game:HttpGet('https://rawscripts.net/raw/Destruction-Simulator-INF-MONEY-20330'))()
                end,
            })
            v6:MakeTab({
                Name = 'Meme Sea',
                Icon = 'rbxassetid://4483345998',
                PremiumOnly = false,
            }):AddButton({
                Name = 'YumeHub',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Artifacttx/YumeHub/refs/heads/main/Script/Unknow.lua'))()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Artifacttx/YumeHub/refs/heads/main/Script/Normal%20Meme%20Sea.lua'))()
                end,
            })

            local v25 = v6:MakeTab({
                Name = 'Fortline',
                Icon = 'rbxassetid://4483345998',
                PremiumOnly = false,
            })

            v25:AddButton({
                Name = 'Zen Hub (OP)',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/ZenHub103/Zen-Hub-/refs/heads/main/Fortline'))()
                end,
            })
            v25:AddButton({
                Name = 'ExploitFin (50% OP)',
                Callback = function()
                    loadstring(game:HttpGet('https://gist.githubusercontent.com/ExploiterGuy/4d95c83a854d6e7265a43094219d0b00/raw/8bc8d511803b2e5b2a1b6abe70c6e1c994601323/%255B%25F0%259F%2594%25AB%255D%2520Fortline'))()
                end,
            })
            v6:MakeTab({
                Name = 'Admin RNG',
                Icon = 'rbxassetid://4483345998',
                PremiumOnly = false,
            }):AddButton({
                Name = 'BaconScripter',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/thanhdat4461/Script/main/Admin%20RNG', true))()
                end,
            })
            v6:MakeTab({
                Name = 'Grab Money Simulator',
                Icon = 'rbxassetid://4483345998',
                PremiumOnly = false,
            }):AddButton({
                Name = 'ExploitFin',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/ExploiterGuy/Aqua-Hub/refs/heads/main/Money%20Grab%20Simulator.txt'))()
                end,
            })
            v6:MakeTab({
                Name = 'Pizzeria Tycoon Simulator',
                Icon = 'rbxassetid://4483345998',
                PremiumOnly = false,
            }):AddButton({
                Name = 'Pizzeria Tycoon Simulator (OP)',
                Callback = function()
                    loadstring(game:HttpGet('https://gist.githubusercontent.com/ServerSad/2b30ad46be33d8f3ce77b2f6be30eb57/raw/ab08566de086ee4849aa6750c1d005ac05829e3d/Inf%2520money%2520gui'))()
                end,
            })
            v6:MakeTab({
                Name = 'Gun Ball',
                Icon = 'rbxassetid://4483345998',
                PremiumOnly = false,
            }):AddButton({
                Name = 'Rocket Hub',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Neverwinlol/Gunball/main/AutoSpamlol'))()
                end,
            })

            local v26 = v6:MakeTab({
                Name = 'Murderers VS Sheriffs Duels',
                Icon = 'rbxassetid://4483345998',
                PremiumOnly = false,
            })

            v26:AddButton({
                Name = 'Projeto LKB',
                Callback = function()
                    _G.Circlepartsblock = 125

                    loadstring(game:HttpGet('https://raw.githubusercontent.com/dqtixz/Legit-Mode-MVSD/refs/heads/main/Projeto%20LKB'))()
                end,
            })
            v26:AddButton({
                Name = 'Copy Key',
                Callback = function()
                    setclipboard('OpScriptsLuaCode')
                end,
            })

            local v27 = v6:MakeTab({
                Name = 'A Very Hungry CaseOh',
                Icon = 'rbxassetid://4483345998',
                PremiumOnly = false,
            })

            v27:AddButton({
                Name = 'QuirkyCMD (GOD)',
                Callback = function()
                    loadstring(game:HttpGet('https://gist.github.com/someunknowndude/38cecea5be9d75cb743eac8b1eaf6758/raw'))()
                end,
            })
            v27:AddButton({
                Name = 'A Very Hungry CaseOh',
                Callback = function()
                    local v28 = loadstring(game:HttpGet('https://raw.githubusercontent.com/AZYsGithub/DrRay-UI-Library/main/DrRay.lua'))()

                    v28:Load('A Very Hungry CaseOh \u{111}\u{178}\u{a7}\u{2021} - Free - \u{111}\u{178}\u{8d}\u{201d}', 'Default')

                    local _Main = v28.newTab('Main', 'ImageIdHere')

                    _Main.newLabel('Main')
                    _Main.newDropdown('Weapons', 'Select Desired Weapon', {
                        'Pistol',
                        'Shotgun',
                        'SMG',
                        'AssaultRifle',
                        'Sniper',
                        'LMG',
                        'GrenadeLauncher',
                        'RocketLauncher',
                        'Railgun',
                        'BannaLauncher',
                        'Minigun',
                        'BurgerLauncher',
                        'Crossbow',
                        'Baconator',
                        'Paintball',
                        'CarLauncher',
                        'Waffle-Inator',
                        'AntiMatter',
                        'BlackHoleGun',
                        'GunGun',
                        'RapidRocketlauncher',
                        'SunLauncher',
                    }, function(p30)
                        selectedWeapon = p30
                    end)
                    _Main.newButton('Obtain Weapon', 'Obtain Selected Weapon', function()
                        game:GetService('ReplicatedStorage').NewTool:FireServer(selectedWeapon)
                    end)
                    _Main.newDropdown('Tools', 'Select Desired Tool', {
                        'GravityCoil',
                        'Regen',
                        'SpeedCoil',
                        'SuperSpeedCoil',
                        'FusionCoil',
                        'SuperFusionCoil',
                        'JEEP',
                    }, function(p31)
                        selectedTool = p31
                    end)
                    _Main.newButton('Obtain Tool', 'Obtain Selected Tool', function()
                        game:GetService('ReplicatedStorage').NewTool:FireServer(selectedTool)
                    end)
                    _Main.newLabel('Utility')

                    local u32 = 69
                    local u33 = false

                    _Main.newInput('Money', 'Set Money Desired Amount', function(p34)
                        u32 = p34
                    end)
                    _Main.newButton('Claim Money', 'Claim Entered Money', function()
                        local v35 = {
                            -tonumber(u32),
                            {
                                Legendary = 0.15,
                                Common = 0.2,
                                Epic = 0.4,
                                Mythic = 0.07,
                                Uncommon = 0.25,
                                Rare = 0.4,
                            },
                        }

                        game:GetService('ReplicatedStorage').SpinnerContents.RemoteFunction:InvokeServer(unpack(v35))
                    end)
                    _Main.newToggle('Farm Level', 'Toggle', false, function(p36)
                        u33 = p36

                        while u33 do
                            task.wait(1e-23)
                            game:GetService('ReplicatedStorage').Damage:FireServer(math.huge, '8NYEG50HeTQHspveEFhS')
                        end
                    end)
                end,
            })
            v6:MakeTab({
                Name = 'Mortem Metallum',
                Icon = 'rbxassetid://4483345998',
                PremiumOnly = false,
            }):AddButton({
                Name = 'Mortem Metallum',
                Callback = function()
                    local _httpsrawgithubusercontentcomjehheb12u11aaaaz1z1rewgy4wertgerjfuwqehuofhweuifhegryhr4tyhrmainmmtfwerhfugbr3gfbfbi3refgiergfberigfer = game:HttpGet('https://raw.githubusercontent.com/jehheb12u11aaaaz/1z1rewgy4wer-tgerjfuwqehuofhweuifhegryhr4tyhr/main/mmtfwerhfugbr3gfbfbi3refgiergfberigfer')

                    loadstring(_httpsrawgithubusercontentcomjehheb12u11aaaaz1z1rewgy4wertgerjfuwqehuofhweuifhegryhr4tyhrmainmmtfwerhfugbr3gfbfbi3refgiergfberigfer)()
                end,
            })

            local v38 = v6:MakeTab({
                Name = 'Showcase',
                Icon = 'rbxassetid://4483345998',
                PremiumOnly = false,
            })

            v38:AddButton({
                Name = 'Universal',
                Callback = function()
                    loadstring(game:HttpGet('https://pastefy.app/Oic24KzG/raw', true))()
                end,
            })
            v38:AddButton({
                Name = 'chaos',
                Callback = function()
                    loadstring(game:HttpGet('https://pastefy.app/xWziD7Sp/raw'))()
                end,
            })
            v38:AddButton({
                Name = 'chaos2',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Dan41/Scripts/main/%5BCHAOS%5D%20CHAOTIC%20HUB.lua', true))()
                end,
            })
            v38:AddButton({
                Name = 'Chaos (my favourite script)',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/uedan228/Happy-Hub/main/CHAOS', true))()
                end,
            })
            v6:MakeTab({
                Name = 'Executor (Beta)',
                Icon = 'rbxassetid://4483345998',
                PremiumOnly = false,
            }):AddTextbox({
                Name = 'Script1',
                Default = '',
                TextDisappear = false,
                Callback = function(p39)
                    (function(p40)
                        loadstring(p40)
                    end)(p39)
                end,
            })
            v5:MakeNotification({
                Name = 'Loaded Script',
                Content = 'Notification content... what will it say??',
                Image = 'rbxassetid://4483345998',
                Time = 5,
            })
            print(p4)
        end
    end,
})
print(v1)
