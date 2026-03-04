
local v1 = {}
local u2 = false
local v3 = 'JW key'

if not isfolder(v3) then
    makefolder(v3)
end

local u4 = v3 .. '/saved_key.txt'

local function u6(p5)
    writefile(u4, p5)
end
local function u7()
    if isfile(u4) then
        return readfile(u4)
    else
        return nil
    end
end
local function u8()
    if isfile(u4) then
        delfile(u4)
    end
end

local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextButton = Instance.new('TextButton')
local _TextLabel = Instance.new('TextLabel')
local _TextBox = Instance.new('TextBox')
local _TextButton2 = Instance.new('TextButton')
local _TextButton3 = Instance.new('TextButton')
local _TextButton4 = Instance.new('TextButton')
local _TextLabel2 = Instance.new('TextLabel')

_ScreenGui.Name = 'KeySystem'
_ScreenGui.Parent = game:GetService('CoreGui')
_Frame.Name = 'MainFrame'
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_Frame.Position = UDim2.new(0.5, -150, 0.5, -100)
_Frame.Size = UDim2.new(0, 300, 0, 200)
_Frame.BorderSizePixel = 0

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 10)
_UICorner.Parent = _Frame
_TextButton.Name = 'MinimizeButton'
_TextButton.Parent = _Frame
_TextButton.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
_TextButton.Position = UDim2.new(1, -55, 0, 10)
_TextButton.Size = UDim2.new(0, 20, 0, 20)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.Text = '-'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextSize = 14
_TextButton.BorderSizePixel = 0

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 4)
_UICorner2.Parent = _TextButton
_TextButton4.Name = 'CloseButton'
_TextButton4.Parent = _Frame
_TextButton4.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
_TextButton4.Position = UDim2.new(1, -30, 0, 10)
_TextButton4.Size = UDim2.new(0, 20, 0, 20)
_TextButton4.Font = Enum.Font.GothamBold
_TextButton4.Text = 'X'
_TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton4.TextSize = 14
_TextButton4.BorderSizePixel = 0

local _UICorner3 = Instance.new('UICorner')

_UICorner3.CornerRadius = UDim.new(0, 4)
_UICorner3.Parent = _TextButton4
_TextLabel.Name = 'Title'
_TextLabel.Parent = _Frame
_TextLabel.BackgroundTransparency = 1
_TextLabel.Position = UDim2.new(0, 0, 0.1, 0)
_TextLabel.Size = UDim2.new(1, 0, 0, 30)
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.Text = 'JW Key System'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 22
_TextBox.Name = 'KeyInput'
_TextBox.Parent = _Frame
_TextBox.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
_TextBox.Position = UDim2.new(0.1, 0, 0.4, 0)
_TextBox.Size = UDim2.new(0.8, 0, 0, 30)
_TextBox.Font = Enum.Font.Gotham
_TextBox.PlaceholderText = 'Enter Key...'
_TextBox.Text = ''
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.TextSize = 14
_TextBox.BorderSizePixel = 0

local _UICorner4 = Instance.new('UICorner')

_UICorner4.CornerRadius = UDim.new(0, 6)
_UICorner4.Parent = _TextBox
_TextButton3.Name = 'GetKeyButton'
_TextButton3.Parent = _Frame
_TextButton3.BackgroundColor3 = Color3.fromRGB(255, 215, 0)
_TextButton3.Position = UDim2.new(0.1, 0, 0.65, 0)
_TextButton3.Size = UDim2.new(0.35, 0, 0, 30)
_TextButton3.Font = Enum.Font.GothamBold
_TextButton3.Text = 'Get Key'
_TextButton3.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextButton3.TextSize = 14
_TextButton3.BorderSizePixel = 0

local _UICorner5 = Instance.new('UICorner')

_UICorner5.CornerRadius = UDim.new(0, 6)
_UICorner5.Parent = _TextButton3
_TextButton2.Name = 'CheckButton'
_TextButton2.Parent = _Frame
_TextButton2.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
_TextButton2.Position = UDim2.new(0.55, 0, 0.65, 0)
_TextButton2.Size = UDim2.new(0.35, 0, 0, 30)
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.Text = 'Check Key'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.TextSize = 14
_TextButton2.BorderSizePixel = 0

local _UICorner6 = Instance.new('UICorner')

_UICorner6.CornerRadius = UDim.new(0, 6)
_UICorner6.Parent = _TextButton2
_TextLabel2.Name = 'StatusLabel'
_TextLabel2.Parent = _ScreenGui
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Position = UDim2.new(0.5, -100, 0.5, 110)
_TextLabel2.Size = UDim2.new(0, 200, 0, 30)
_TextLabel2.Font = Enum.Font.Gotham
_TextLabel2.Text = ''
_TextLabel2.TextColor3 = Color3.fromRGB(255, 0, 0)
_TextLabel2.TextSize = 14

local function u40()
    local u24 = 'https://pastebin.com/raw/J0bum5TD'
    local v26, v27 = pcall(function()
        local v25 = {
            Url = u24,
            Method = 'GET',
        }

        return http_request(v25)
    end)

    if v26 and (v27 and v27.Body) then
        local _ss = v27.Body:match('^%s*(.-)%s*$')
        local _ss2 = _TextBox.Text:match('^%s*(.-)%s*$')

        if _ss2 == _ss then
            u6(_ss2)

            _TextLabel2.Text = 'Correct Key!'
            _TextLabel2.TextColor3 = Color3.fromRGB(0, 255, 0)

            wait(1)
            _ScreenGui:Destroy()

            local v30 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
            local v31 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
            local v32 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
            local v33 = v30:CreateWindow({
                Title = 'Johnnie Walker Hub',
                SubTitle = '',
                TabWidth = 160,
                Size = UDim2.fromOffset(580, 460),
                Acrylic = true,
                Theme = 'Ocean',
                MinimizeKey = Enum.KeyCode.LeftControl,
            })
            local v34 = {
                Universal = v33:AddTab({
                    Title = 'Universal',
                    Icon = '',
                }),
                Nights = v33:AddTab({
                    Title = '99 Nights in the Forest',
                    Icon = '',
                }),
                ArcaneLineage = v33:AddTab({
                    Title = 'Arcane Lineage',
                    Icon = '',
                }),
                Beaks = v33:AddTab({
                    Title = 'Beaks',
                    Icon = '',
                }),
                BladeBall = v33:AddTab({
                    Title = 'Blade Ball',
                    Icon = '',
                }),
                BladesBuffoonery = v33:AddTab({
                    Title = 'Blades Buffoonery',
                    Icon = '',
                }),
                BloxFruits = v33:AddTab({
                    Title = 'Blox Fruits',
                    Icon = '',
                }),
                BloxyBingo = v33:AddTab({
                    Title = 'Bloxy Bingo',
                    Icon = '',
                }),
                BubbleGumSimulatorInfinity = v33:AddTab({
                    Title = 'Bubble Gum Simulator INFINITY',
                    Icon = '',
                }),
                BuildABoatForTreasure = v33:AddTab({
                    Title = 'Build a Boat For Treasure',
                    Icon = '',
                }),
                DandysWorld = v33:AddTab({
                    Title = "Dandy's World",
                    Icon = '',
                }),
                DeadRails = v33:AddTab({
                    Title = 'Dead Rails',
                    Icon = '',
                }),
                DeathBall = v33:AddTab({
                    Title = 'Death Ball',
                    Icon = '',
                }),
                Dig = v33:AddTab({
                    Title = 'DIG',
                    Icon = '',
                }),
                DigIt = v33:AddTab({
                    Title = 'Dig It',
                    Icon = '',
                }),
                Doors = v33:AddTab({
                    Title = 'Doors',
                    Icon = '',
                }),
                DressToImpress = v33:AddTab({
                    Title = 'Dress To Impress',
                    Icon = '',
                }),
                FindTheBrainrot = v33:AddTab({
                    Title = 'Find the Brainrot',
                    Icon = '',
                }),
                Fisch = v33:AddTab({
                    Title = 'Fisch',
                    Icon = '',
                }),
                FishIt = v33:AddTab({
                    Title = 'Fish It',
                    Icon = '',
                }),
                Forsaken = v33:AddTab({
                    Title = 'Forsaken',
                    Icon = '',
                }),
                GhoulRe = v33:AddTab({
                    Title = 'GHOUL://RE',
                    Icon = '',
                }),
                GrowAGarden = v33:AddTab({
                    Title = 'Grow a Garden',
                    Icon = '',
                }),
                HaikyuuLegends = v33:AddTab({
                    Title = 'Haikyuu Legends',
                    Icon = '',
                }),
                HeistTycoon = v33:AddTab({
                    Title = 'Heist Tycoon',
                    Icon = '',
                }),
                HordeSlayer = v33:AddTab({
                    Title = 'Horde Slayer: Conan [BETA]',
                    Icon = '',
                }),
                LegendsOfSpeed = v33:AddTab({
                    Title = 'Legends Of Speed',
                    Icon = '',
                }),
                LevelBelow = v33:AddTab({
                    Title = 'Level Below',
                    Icon = '',
                }),
                MidnightChasers = v33:AddTab({
                    Title = 'Midnight Chasers',
                    Icon = '',
                }),
                PassOrDie = v33:AddTab({
                    Title = 'Pass Or Die',
                    Icon = '',
                }),
                RestaurantTycoon3 = v33:AddTab({
                    Title = 'Restaurant Tycoon 3',
                    Icon = '',
                }),
                Rivals = v33:AddTab({
                    Title = 'Rivals',
                    Icon = '',
                }),
                RoadRageSimulator = v33:AddTab({
                    Title = 'Road Rage Simulator',
                    Icon = '',
                }),
                ScaryShawarmaKiosk = v33:AddTab({
                    Title = 'Scary Shawarma Kiosk',
                    Icon = '',
                }),
                StealABrainrot = v33:AddTab({
                    Title = 'Steal A Brainrot',
                    Icon = '',
                }),
                StealABrainrotModded = v33:AddTab({
                    Title = 'Steal A Brainrot MODDED',
                    Icon = '',
                }),
                SuperPowerLeague = v33:AddTab({
                    Title = 'Super Power League',
                    Icon = '',
                }),
                TheForge = v33:AddTab({
                    Title = 'The Forge',
                    Icon = '',
                }),
                TheStrongestBattlegrounds = v33:AddTab({
                    Title = 'The Strongest Battlegrounds',
                    Icon = '',
                }),
                UntitledDrillGame = v33:AddTab({
                    Title = 'Untitled Drill Game',
                    Icon = '',
                }),
                Vesteria = v33:AddTab({
                    Title = 'Vesteria',
                    Icon = '',
                }),
                VisionarySquad = v33:AddTab({
                    Title = 'Visionary Squad',
                    Icon = '',
                }),
                VolleyballX = v33:AddTab({
                    Title = 'Volleyball X',
                    Icon = '',
                }),
                WarTycoon = v33:AddTab({
                    Title = 'War Tycoon',
                    Icon = '',
                }),
                Settings = v33:AddTab({
                    Title = 'Settings',
                    Icon = 'settings',
                }),
            }

            v34.Universal:AddButton({
                Title = 'Animation GUI',
                Description = '',
                Callback = function()
                    local u35 = {
                        Notification = Instance.new('ScreenGui'),
                        Frame = Instance.new('Frame'),
                        UICorner = Instance.new('UICorner'),
                        UIStroke = Instance.new('UIStroke'),
                        TextLabel = Instance.new('TextLabel'),
                        ['Frame 2'] = Instance.new('Frame'),
                        UIListLayout = Instance.new('UIListLayout'),
                        TextButton = Instance.new('TextButton'),
                        ['UICorner 2'] = Instance.new('UICorner'),
                        ['UIStroke 2'] = Instance.new('UIStroke'),
                    }

                    u35.Notification.Name = 'Notification'
                    u35.Notification.Parent = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')
                    u35.Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
                    u35.Frame.Size = UDim2.new(0, 0, 0, 0)
                    u35.Frame.AnchorPoint = Vector2.new(0.5, 0.5)
                    u35.Frame.BackgroundColor3 = Color3.fromRGB(10, 140, 175)
                    u35.Frame.BorderSizePixel = 0
                    u35.Frame.Name = 'Frame'
                    u35.Frame.Parent = u35.Notification
                    u35.UICorner.Name = 'UICorner'
                    u35.UICorner.Parent = u35.Frame
                    u35.UIStroke.Color = Color3.fromRGB(0, 220, 255)
                    u35.UIStroke.Thickness = 4
                    u35.UIStroke.Name = 'UIStroke'
                    u35.UIStroke.Parent = u35.Frame
                    u35.TextLabel.Position = UDim2.new(0, 10, 0, 7)
                    u35.TextLabel.Size = UDim2.new(1, -20, 0, 80)
                    u35.TextLabel.BackgroundTransparency = 1
                    u35.TextLabel.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
                    u35.TextLabel.Text = 'Aqua Hub Is A Skid Join my discord instead. Link Copied!'
                    u35.TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                    u35.TextLabel.TextSize = 20
                    u35.TextLabel.TextWrapped = true
                    u35.TextLabel.Name = 'TextLabel'
                    u35.TextLabel.Parent = u35.Frame
                    u35['Frame 2'].Position = UDim2.new(0, 10, 1, -50)
                    u35['Frame 2'].Size = UDim2.new(1, -20, 0, 40)
                    u35['Frame 2'].BackgroundTransparency = 1
                    u35['Frame 2'].Name = 'Frame'
                    u35['Frame 2'].Parent = u35.Frame
                    u35.UIListLayout.Padding = UDim.new(0, 10)
                    u35.UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
                    u35.UIListLayout.FillDirection = Enum.FillDirection.Horizontal
                    u35.UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
                    u35.UIListLayout.Name = 'UIListLayout'
                    u35.UIListLayout.Parent = u35['Frame 2']
                    u35.TextButton.Size = UDim2.new(0.4, 0, 0, 30)
                    u35.TextButton.BackgroundColor3 = Color3.fromRGB(0, 220, 255)
                    u35.TextButton.FontFace = Font.new('rbxasset://fonts/families/GothamSSm.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal)
                    u35.TextButton.Text = 'Okay,'
                    u35.TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
                    u35.TextButton.TextSize = 16
                    u35.TextButton.TextWrapped = true
                    u35.TextButton.Name = 'TextButton'
                    u35.TextButton.Parent = u35['Frame 2']
                    u35['UICorner 2'].CornerRadius = UDim.new(0, 6)
                    u35['UICorner 2'].Name = 'UICorner'
                    u35['UICorner 2'].Parent = u35.TextButton
                    u35['UIStroke 2'].Color = Color3.fromRGB(255, 255, 255)
                    u35['UIStroke 2'].Name = 'UIStroke'
                    u35['UIStroke 2'].Parent = u35.TextButton

                    local _TweenService = game:GetService('TweenService')
                    local v37 = _TweenService:Create(u35.Frame, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                        Size = UDim2.new(0, 300, 0, 120),
                    })
                    local u38 = _TweenService:Create(u35.Frame, TweenInfo.new(0.5, Enum.EasingStyle.Quad, Enum.EasingDirection.In), {
                        Size = UDim2.new(0, 0, 0, 0),
                    })

                    v37:Play()
                    u35.TextButton.MouseButton1Click:Connect(function()
                        u38:Play()
                        u38.Completed:Connect(function()
                            setclipboard('https://discord.gg/EhDUagAhCE')
                            u35.Notification:Destroy()
                            loadstring(game:HttpGet('https://raw.githubusercontent.com/ocfi/aquamatrix-source-open/refs/heads/main/source%20open'))()
                        end)
                    end)
                end,
            })
            v34.Universal:AddButton({
                Title = 'Aimbot GUI v1',
                Description = 'Aimbot GUI v1 Script',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Mick-gordon/Hyper-Escape/refs/heads/main/DeleteMobCheatEngine.lua'))()
                end,
            })
            v34.Universal:AddButton({
                Title = 'Aimbot GUI v2',
                Description = 'Aimbot GUI v2 Script',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Mick-gordon/Hyper-Escape/refs/heads/main/DeleteMobV2.lua'))()
                end,
            })
            v34.Universal:AddButton({
                Title = 'Infinite Yield',
                Description = 'Infinite Yield Admin Commands',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/edgeiy/infiniteyield/master/source'))()
                end,
            })
            v34.Nights:AddButton({
                Title = 'Script 1',
                Description = '99 Nights in the Forest',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Kenniel123/99-Nights-in-the-Forest/refs/heads/main/99%20Nights%20in%20the%20Forest'))()
                end,
            })
            v34.Nights:AddButton({
                Title = 'Script 2',
                Description = '99 Nights in the Forest',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/NotTheHeroHere/99-nights/refs/heads/main/99%20nights.lua'))()
                end,
            })
            v34.Nights:AddButton({
                Title = 'Mirage Hub',
                Description = 'Free Trial Key',
                Callback = function()
                    getgenv().MirageKey = 'FreeTrialKeyForAll'

                    loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/9d967d566489d49288e505b75bc15807.lua'))()
                end,
            })
            v34.ArcaneLineage:AddButton({
                Title = 'Script',
                Description = 'Arcane Lineage',
                Callback = function()
                    loadstring(game:HttpGet('https://rawscripts.net/raw/Dark-and-Light-Arcane-Lineage-cracked-script-31726'))()
                end,
            })
            v34.Beaks:AddButton({
                Title = 'Script',
                Description = 'xuee',
                Callback = function()
                    loadstring(game:HttpGet('https://pastebin.com/raw/t682XH8F'))()
                end,
            })
            v34.BladeBall:AddButton({
                Title = 'Script',
                Description = 'Blade Ball',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/SoyAdriYT/PitbullHubX/refs/heads/main/PitbullHubX.lua', true))()
                end,
            })
            v34.BladesBuffoonery:AddButton({
                Title = 'Script',
                Description = 'Blades & Buffoonery',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/luwriy/blade/refs/heads/main/boxfarm'))()
                end,
            })
            v34.BloxFruits:AddButton({
                Title = 'Script',
                Description = 'Blox Fruits',
                Callback = function()
                    loadstring(game:HttpGet('https://you.whimper.xyz/sources/pihub/bf.lua'))()
                end,
            })
            v34.BloxFruits:AddButton({
                Title = 'Trongdepzai Script',
                Description = 'OpenSource',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Trongdepzai-dev/OpenSource/refs/heads/main/bloxfruit.lua', true))()
                end,
            })
            v34.BloxyBingo:AddButton({
                Title = 'Script',
                Description = 'coressed',
                Callback = function()
                    loadstring(game:HttpGet('https://pastebin.com/raw/2nHUaqT9'))()
                end,
            })
            v34.BubbleGumSimulatorInfinity:AddButton({
                Title = 'Script',
                Description = 'One Click Autofarm',
                Callback = function()
                    local v39 = {
                        minRiftLuck = 2,
                        riftEgg = {
                            ['Rainbow Egg'] = 8,
                            ['Nightmare Egg'] = 9,
                            ['Aura Egg'] = 999,
                            ['Void Egg'] = 7,
                            ['Event 1'] = 101,
                            ['Event 2'] = 100,
                        },
                        webhook = {
                            userId = '',
                            webhookUrl = '',
                            rarityToSend = {
                                'Common',
                                'Unique',
                                'Rare',
                                'Epic',
                                'Legendary',
                                'Mythic',
                                'Secret',
                            },
                        },
                        enableOptimization = false,
                    }

                    _G.CONFIGURATION = v39

                    loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/3c4ab478c7ace15ad975e2f7f0db853f.lua'))()
                end,
            })
            v34.BuildABoatForTreasure:AddButton({
                Title = 'Script',
                Description = 'Autofarm',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/TheRealAsu/BABFT/refs/heads/main/Jan25_Source.lua'))()
                end,
            })
            v34.DandysWorld:AddButton({
                Title = 'Script 1',
                Description = "Dandy's World - First Script",
                Callback = function()
                    loadstring(game:HttpGet('https://pastebin.com/raw/CdzMwcZ2'))()
                end,
            })
            v34.DandysWorld:AddButton({
                Title = 'Noxious Script',
                Description = "Dandy's World - Noxious Hub",
                Callback = function()
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/Team-Noxious/Noxious-Hub/refs/heads/main/Dandy's%20World/Noxious%20Hub"))()
                end,
            })
            v34.DeadRails:AddButton({
                Title = 'Main',
                Description = 'Dead Rails',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/gumanba/Scripts/refs/heads/main/DeadRails', true))()
                end,
            })
            v34.DeadRails:AddButton({
                Title = 'Only Auto Win / Auto Bond (buggy)',
                Description = 'Tora',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/gumanba/Scripts/refs/heads/main/DeadRailsAuto', true))()
                end,
            })
            v34.DeadRails:AddButton({
                Title = 'Best Auto Bond',
                Description = 'cyberseall',
                Callback = function()
                    loadstring(game:HttpGet('https://pastebin.com/raw/h3Ac0yze'))()
                end,
            })
            v34.DeadRails:AddButton({
                Title = 'Legit Aimbot / Esp',
                Description = 'jw gui',
                Callback = function()
                    loadstring(game:HttpGet('https://pastebin.com/raw/WyCdwEVH'))()
                end,
            })
            v34.DeathBall:AddButton({
                Title = 'Script',
                Description = 'rojshehheehhehi',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/GoGo707/Death-ball-script/refs/heads/main/Auto%20Parry', true))()
                end,
            })
            v34.Dig:AddButton({
                Title = 'Script',
                Description = 'DIG',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/kaisenlmao/scripts/refs/heads/main/chiyo_dig.lua'))()
                end,
            })
            v34.DigIt:AddButton({
                Title = 'Script',
                Description = 'Dig It [UPD]',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/luwriy/digit/refs/heads/main/digit'))()
                end,
            })
            v34.Doors:AddButton({
                Title = 'Script',
                Description = 'Doors',
                Callback = function()
                    _G.KeybindRemove = true
                    _G.TopBarRemove = false

                    loadstring(game:HttpGet('https://raw.githubusercontent.com/KINGHUB01/BlackKing/main/BlackKing'))()
                end,
            })
            v34.DressToImpress:AddButton({
                Title = 'Script',
                Description = 'Dress To Impress',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/hellohellohell012321/DTI-GUI-V2/main/dti_gui_v2.lua', true))()
                end,
            })
            v34.FindTheBrainrot:AddButton({
                Title = 'RuneX',
                Description = 'Find the Brainrot',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/xxdaysheus01/RuneX/refs/heads/main/Find%20the%20Brainrot.lua'))()
                end,
            })
            v34.Fisch:AddButton({
                Title = 'Script',
                Description = 'Fisch',
                Callback = function()
                    loadstring(game:HttpGet('https://you.whimper.xyz/sources/CupPink/fisch.lua'))()
                end,
            })
            v34.FishIt:AddButton({
                Title = 'Rifton',
                Description = 'Fish It',
                Callback = function()
                    loadstring(game:HttpGet('https://rifton.top/loader.lua'))()
                end,
            })
            v34.Forsaken:AddButton({
                Title = 'Script',
                Description = 'Forsaken',
                Callback = function()
                    loadstring(game:HttpGet('https://pastebin.com/raw/j2ca0gKF'))()
                end,
            })
            v34.GhoulRe:AddButton({
                Title = 'Auto Parry',
                Description = 'GHOUL://RE',
                Callback = function()
                    loadstring(game:HttpGet('https://pastebin.com/raw/7aruGd8q'))()
                end,
            })
            v34.GrowAGarden:AddButton({
                Title = 'Script',
                Description = 'ameicaa',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Skibidiking123/Fisch1/refs/heads/main/FischMain'))()
                end,
            })
            v34.GrowAGarden:AddButton({
                Title = 'No GUI Autofarm',
                Description = 'chiyo',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/kaisenlmao/scripts/refs/heads/main/chiyo_oneclick_v2_obf.lua'))()
                end,
            })
            v34.HaikyuuLegends:AddButton({
                Title = 'Script',
                Description = 'Haikyuu Legends',
                Callback = function()
                    loadstring(game:HttpGet('https://pastebin.com/raw/qi9yUCQ2'))()
                end,
            })
            v34.HeistTycoon:AddButton({
                Title = 'Script',
                Description = 'Heist Tycoon',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/luwriy/heist/refs/heads/main/heist'))()
                end,
            })
            v34.HordeSlayer:AddButton({
                Title = 'Script',
                Description = 'Horde Slayer: Conan [BETA]',
                Callback = function()
                    loadstring(game:HttpGet('https://pastebin.com/raw/U2utRM6C'))()
                end,
            })
            v34.LegendsOfSpeed:AddButton({
                Title = 'Script',
                Description = 'Legends of Speed',
                Callback = function()
                    loadstring(game:HttpGet('https://pastebin.com/raw/y6MABJVt'))()
                end,
            })
            v34.LevelBelow:AddButton({
                Title = 'Script',
                Description = 'Level Below',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/Aprogos-afk/Level-Below/refs/heads/main/Level%20Below'))()
                end,
            })
            v34.MidnightChasers:AddButton({
                Title = 'Script',
                Description = 'Midnight Chasers',
                Callback = function()
                    loadstring(game:HttpGet('https://pastebin.com/raw/mPjK71xL'))()
                end,
            })
            v34.PassOrDie:AddButton({
                Title = 'Script',
                Description = 'Pass or Die',
                Callback = function()
                    loadstring(game:HttpGet('https://pastebin.com/raw/hwgf0fDL'))()
                end,
            })
            v34.RestaurantTycoon3:AddButton({
                Title = 'Script',
                Description = 'Restaurant Tycoon 3',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/pubmain/sniper-bin/main/Loader.luau'))()
                end,
            })
            v34.Rivals:AddButton({
                Title = 'Script',
                Description = 'Rivals',
                Callback = function()
                    loadstring(game:HttpGet('https://get-8bit.freewebhostmost.com/scripts/?script=rivalsv3.lua'))()
                end,
            })
            v34.RoadRageSimulator:AddButton({
                Title = 'Script',
                Description = 'Rndm',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/rndmq/Serverlist/refs/heads/main/Loader'))()
                end,
            })
            v34.ScaryShawarmaKiosk:AddButton({
                Title = 'Script',
                Description = 'AlrecT',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/AlrecTofficial67/ItsAlrecT67/refs/heads/main/Map_ShawarmaKioskAnomaly', true))()
                end,
            })
            v34.StealABrainrot:AddButton({
                Title = 'Script',
                Description = 'gumanba',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/gumanba/Scripts/refs/heads/main/StealaBrainrot'))()
                end,
            })
            v34.StealABrainrot:AddButton({
                Title = 'Rifton',
                Description = 'Steal a Brainrot',
                Callback = function()
                    loadstring(game:HttpGet('https://rifton.top/loader.lua'))()
                end,
            })
            v34.StealABrainrotModded:AddButton({
                Title = 'Script',
                Description = 'gumanba',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/gumanba/Scripts/refs/heads/main/StealaBrainrotMOD'))()
                end,
            })
            v34.SuperPowerLeague:AddButton({
                Title = 'Script',
                Description = 'Super Power League',
                Callback = function()
                    loadstring(game:HttpGet('https://pastebin.com/raw/h8VYwsJm'))()
                end,
            })
            v34.TheForge:AddButton({
                Title = 'The Forge',
                Description = 'The Forge',
                Callback = function()
                    loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/2075c39b9a5a2e4414c59c93fe8a5f06.lua'))()
                end,
            })
            v34.TheForge:AddButton({
                Title = 'PepeHook',
                Description = 'The Forge',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/GiftStein1/pepehook-loader/refs/heads/main/loader.lua'))()
                end,
            })
            v34.TheStrongestBattlegrounds:AddButton({
                Title = 'Kill Farm',
                Description = 'The Strongest Battlegrounds',
                Callback = function()
                    loadstring(game:HttpGet('https://pastebin.com/raw/vg7b5gjE'))()
                end,
            })
            v34.UntitledDrillGame:AddButton({
                Title = "reav's scripts",
                Description = 'Untitled Drill Game',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/reavscripts/hub/refs/heads/main/reavscripts.lua'))()
                end,
            })
            v34.Vesteria:AddButton({
                Title = 'Script 1',
                Description = 'Vesteria',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/ywxoofc/specifier/refs/heads/main/FreeLoader.lua'))()
                end,
            })
            v34.VisionarySquad:AddButton({
                Title = 'Script',
                Description = 'Visionary Squad',
                Callback = function()
                    loadstring(game:HttpGet('https://pastebin.com/raw/ybz94q4S'))()
                end,
            })
            v34.VolleyballX:AddButton({
                Title = 'Script',
                Description = 'Volleyball X',
                Callback = function()
                    loadstring(game:HttpGet('https://pastebin.com/raw/GZzJuPxZ'))()
                end,
            })
            v34.WarTycoon:AddButton({
                Title = 'Script',
                Description = 'key = mdma',
                Callback = function()
                    loadstring(game:HttpGet('https://raw.githubusercontent.com/ScarletLAB/scarlet/main/wtyc/main.lua'))()
                end,
            })
            v34.WarTycoon:AddButton({
                Title = 'Auto War Tycoon v4.5',
                Description = 'Hidden42 & others',
                Callback = function()
                    getgenv().AWTOptions = {
                        Theme = 'Default',
                        Keybind = 'K',
                        AntiAFK = true,
                    }

                    loadstring(game:HttpGet('https://pastebin.com/raw/gf22x6st'))()
                end,
            })
            v31:SetLibrary(v30)
            v32:SetLibrary(v30)
            v31:IgnoreThemeSettings()
            v32:SetFolder('FluentScriptHub')
            v31:SetFolder('FluentScriptHub/specific-game')
            v32:BuildInterfaceSection(v34.Settings)
            v31:BuildConfigSection(v34.Settings)
            v33:SelectTab(1)
            v30:Notify({
                Title = 'Fluent',
                Content = 'The script has been loaded.',
                Duration = 8,
            })
            v31:LoadAutoloadConfig()
        else
            u8()

            _TextLabel2.Text = 'Invalid Key'
            _TextBox.Text = ''
            _TextLabel2.TextColor3 = Color3.fromRGB(255, 0, 0)
        end
    else
        _TextLabel2.Text = 'Failed to fetch key'
        _TextLabel2.TextColor3 = Color3.fromRGB(255, 0, 0)
    end
end
local function v41()
    setclipboard('https://link-target.net/1281417/roblox-script-jw-hub')

    _TextLabel2.Text = 'URL Copied!'
    _TextLabel2.TextColor3 = Color3.fromRGB(0, 255, 0)

    wait(2)

    _TextLabel2.Text = ''
    _TextLabel2.TextColor3 = Color3.fromRGB(255, 0, 0)
end
local function v42()
    _ScreenGui:Destroy()
end
local function v43()
    u2 = not u2

    if u2 then
        _Frame.Size = UDim2.new(0, 300, 0, 40)
        _TextButton.Text = '+'
        _TextBox.Visible = false
        _TextButton3.Visible = false
        _TextButton2.Visible = false
    else
        _Frame.Size = UDim2.new(0, 300, 0, 200)
        _TextButton.Text = '-'
        _TextBox.Visible = true
        _TextButton3.visible = true
        _TextButton2.visible = true
    end
end
local function v53()
    local u44 = false
    local u45 = nil
    local u46 = nil
    local u47 = nil

    _Frame.InputBegan:Connect(function(p48)
        if p48.UserInputType == Enum.UserInputType.MouseButton1 then
            u44 = true
            u46 = p48.Position
            u47 = _Frame.Position
        end
    end)
    _Frame.InputChanged:Connect(function(p49)
        if p49.UserInputType == Enum.UserInputType.MouseMovement then
            u45 = p49
        end
    end)
    game:GetService('UserInputService').InputChanged:Connect(function(p50)
        if p50 == u45 and u44 then
            local v51 = p50.Position - u46

            _Frame.Position = UDim2.new(u47.X.Scale, u47.X.Offset + v51.X, u47.Y.Scale, u47.Y.Offset + v51.Y)
        end
    end)
    _Frame.InputEnded:Connect(function(p52)
        if p52.UserInputType == Enum.UserInputType.MouseButton1 then
            u44 = false
        end
    end)
end

(function()
    local v54 = u7()

    if v54 then
        _TextBox.Text = v54

        u40()
    end
end)()
_TextButton2.MouseButton1Click:Connect(u40)
_TextButton3.MouseButton1Click:Connect(v41)
_TextButton4.MouseButton1Click:Connect(v42)
_TextButton.MouseButton1Click:Connect(v43)
_TextBox.FocusLost:Connect(function(p55)
    if p55 then
        u40()
    end
end)
v53()

return v1
