
local u1 = loadstring(game:HttpGet('https://cdn.keyguardian.org/library/v1.0.0.lua'))()
local u2 = 'fa3c868a247244af89f533740ffbd9bd'
local v3 = {
    publicToken = '8f8326522d644d0bb0c3e238ea47485f',
    privateToken = '460cad2a917e4d92b62daad6ab81b3e1',
    trueData = u2,
    falseData = 'a603430242fa42158529276b295f3ce3',
}

u1.Set(v3)

function CheckKey()
    local v4 = u1.validateDefaultKey(_G['4levy'])
    local v5 = u1.validatePremiumKey(_G['4levy'])

    if v4 == u2 or v5 == u2 then
        pcall(function()
            local v6, v7, v8 = pairs(game:GetService('CoreGui'):GetChildren())

            while true do
                local v9

                v8, v9 = v6(v7, v8)

                if v8 == nil then
                    break
                end
                if v9.Name == 'Elixir' then
                    v9:Destroy()
                end
            end
        end)

        _G.IsPremium = v5 == u2

        local u10 = loadstring(game:HttpGet('https://raw.githubusercontent.com/9menta/Orion-Library/refs/heads/main/OrionLib2.lua'))()

        if _G.IsPremium then
            u10:MakeNotification({
                Name = 'Suspect Hub',
                Content = 'Key validada com sucesso!',
                Image = 'rbxassetid://72671288986713',
                Time = 5,
            })
        else
            u10:MakeNotification({
                Name = 'Suspect Hub',
                Content = 'Key validada com sucesso!',
                Image = 'rbxassetid://72671288986713',
                Time = 5,
            })
        end

        game:GetService('Players')

        local _HttpService = game:GetService('HttpService');

        (syn and syn.request or (http and http.request or http_request or (fluxus and fluxus.request or request)))({
            Url = 'http://127.0.0.1:6463/rpc?v=1',
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
            },
            Body = _HttpService:JSONEncode({
                cmd = 'INVITE_BROWSER',
                args = {
                    code = 'h3RzC6BFSq',
                },
                nonce = _HttpService:GenerateGUID(false),
            }),
        })

        local v12 = u10:MakeWindow({
            Name = _G.IsPremium and 'Suspect Hub' or 'Suspect Hub',
            HidePremium = not _G.IsPremium,
            SaveConfig = true,
            ConfigFolder = 'SuspectConfig',
            IntroText = _G.IsPremium and 'Suspect Hub' or 'Suspect Hub',
            SearchBar = {
                Default = 'Pesquisar',
                ClearTextOnFocus = true,
            },
        })

        v12:MakeTab({
            Name = 'Pet Incremental',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = 'Pet Incremental',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'Pet Incremental',
                    Content = 'Pet Incremental script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game:HttpGet('https://raw.githubusercontent.com/5gm/scripts/refs/heads/main/Pet%20Incrementalui2.lua'))()
            end,
        })
        v12:MakeTab({
            Name = 'Anime Galaxy',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = 'Anime Galaxy',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'Anime Galaxy',
                    Content = 'Anime Galaxy script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game:HttpGet('https://raw.githubusercontent.com/ByNami/dkhub/main/Script', true))()
            end,
        })
        v12:MakeTab({
            Name = 'Anime Smash',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = 'Anime Smash',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'Anime Smash',
                    Content = 'Anime Smash script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game:HttpGet('https://raw.githubusercontent.com/ByNami/dkhub/main/Script', true))()
            end,
        })
        v12:MakeTab({
            Name = 'Anime Geek',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = 'Anime Geek',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'Anime Geek',
                    Content = 'Anime Geek script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game:HttpGet('https://raw.githubusercontent.com/Kazeruy/LyzerHub/main/ScriptMain'))()
            end,
        })
        v12:MakeTab({
            Name = 'Dead Rails',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = 'Dead Rails',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'Dead Rails',
                    Content = 'Dead Rails script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game:HttpGet('https://raw.githubusercontent.com/AhmadV99/Speed-Hub-X/main/Speed%20Hub%20X.lua', true))()
            end,
        })
        v12:MakeTab({
            Name = 'Evade',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = 'Evade',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'Evade',
                    Content = 'Evade script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game:HttpGet('https://raw.githubusercontent.com/tbao143/thaibao/main/TbaoHubEvade'))()
            end,
        })
        v12:MakeTab({
            Name = 'Tower Of Hell',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = 'Tower Of Hell',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'Tower Of Hell',
                    Content = 'Tower Of Hell script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game:HttpGet('https://rawscripts.net/raw/Tower-of-Hell-Starry-OP-BEST-Script-Hub-SO-MANY-FEATURES-26753'))()
            end,
        })
        v12:MakeTab({
            Name = 'Blue Lock: Rivals',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = 'Blue Lock: Rivals',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'Blue Lock: Rivals',
                    Content = 'Blue Lock: Rivals script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game:HttpGet('https://raw.githubusercontent.com/selciawashere/screepts/refs/heads/main/BLRTBDKEYSYS', true))()
            end,
        })
        v12:MakeTab({
            Name = 'GHUB V15',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = 'GHUB V15',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'GHUB V15',
                    Content = 'GHUB V15 script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game:HttpGet('https://raw.githubusercontent.com/gclich/GHUBV15_X_ZENXOS-MAINLOADER/refs/heads/main/GHUB-X-ZENXOS-V15.txt'))()
            end,
        })
        v12:MakeTab({
            Name = 'Criminality',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = 'Criminality',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'Criminality',
                    Content = 'Criminality script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                writefile('Rayfield/Key System/Key123.rfld', 'NoHomo')
                loadstring(game:HttpGet('https://raw.githubusercontent.com/LisSploit/FemboysHubBoosr/2784d6c4ede4340ad9af4865828d915ffc26c7bb/Criminality'))()
            end,
        })
        v12:MakeTab({
            Name = 'Blade Ball',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = 'Blade Ball (BASIC)',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'Blade Ball (BASIC)',
                    Content = 'Blade Ball (BASIC) script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game:HttpGet('https://raw.githubusercontent.com/sirapobsriumang/Blade-ball/main/Blade-ball-free.lua'))()
            end,
        })
        v12:MakeTab({
            Name = 'BasketBall Legends',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = 'BasketBall Legends',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'BasketBall Legends',
                    Content = 'BasketBall Legends script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game:HttpGet('https://rawscripts.net/raw/XMASBasketball-Legends-Absence-Scirpt-Basketball-26338'))()
            end,
        })
        v12:MakeTab({
            Name = 'Unnamed Shooter',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = 'Unnamed Shooter (OP)',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'Unnamed Shooter (OP)',
                    Content = 'Unnamed Shooter (OP) script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game:HttpGet('https://raw.githubusercontent.com/ttwizz/Open-Aimbot/master/source.lua', true))()
            end,
        })
        v12:MakeTab({
            Name = 'Counter Blox',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = 'Counter Blox (OP)',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'Counter Blox (OP)',
                    Content = 'Counter Blox (OP) script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game:HttpGet('https://raw.githubusercontent.com/toasty-dev/pissblox/main/solaris_bootstrapper.lua'))()
            end,
        })
        v12:MakeTab({
            Name = "Dandy's World",
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = "Dandy's World",
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = "Dandy's World",
                    Content = "Dandys's World script executed successfully!",
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                pcall(function()
                    loadstring(game:HttpGet("https://raw.githubusercontent.com/Bac0nHck/Scripts/main/Dandy's%20World"))('t.me/arceusxscripts')
                end)
            end,
        })
        v12:MakeTab({
            Name = 'Project Slayer',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = 'Project Slayer',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'Project Slayer',
                    Content = 'Project Slayer script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game:HttpGet('https://raw.githubusercontent.com/FrostLua/Scripts/main/Loader.lua'))()
            end,
        })
        v12:MakeTab({
            Name = 'Haikyuu Legends',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = 'Haikyuu Legends (BEST)',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'Haikyuu Legends (BEST)',
                    Content = 'Haikyuu Legends (BEST) script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game:HttpGet('https://raw.githubusercontent.com/Zayn31214/name/refs/heads/main/SterlingNew'))()
            end,
        })

        local v13 = v12:MakeTab({
            Name = 'Fisch',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        })

        v13:AddButton({
            Name = 'Fisch (OLD)',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'Fisch (OLD)',
                    Content = 'Fisch (OLD) script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game:HttpGet('https://raw.githubusercontent.com/Efe0626/RaitoHub/refs/heads/main/Script'))()
            end,
        })
        v13:AddButton({
            Name = 'Fisch (NEW)',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'Fisch (NEW)',
                    Content = 'Fisch (NEW) script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game:HttpGet('https://raw.githubusercontent.com/MateoDev2024/MoonX/refs/heads/main/Loader.lua'))()
            end,
        })
        v12:MakeTab({
            Name = 'Blox Fruits',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = 'Blox Fruits (OP)',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'Blox Fruits (OP)',
                    Content = 'Blox Fruits (OP) script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game.HttpGet(game, 'https://raw.githubusercontent.com/Yumiara/Python/refs/heads/main/BloxFruit-XYZ.lua'))()
            end,
        })
        v12:MakeTab({
            Name = 'Pet Sim 99',
            Icon = 'rbxassetid://7733964126',
            PremiumOnly = false,
        }):AddButton({
            Name = 'Pet Sim99',
            Icon = 'rbxassetid://7733715400',
            Callback = function()
                u10:MakeNotification({
                    Name = 'Pet sim 99',
                    Content = 'Pet sim 99 script executed successfully!',
                    Image = 'rbxassetid://72671288986713',
                    Time = 5,
                })
                loadstring(game:HttpGet('https://reaperscripts.com/loader.lua'))()
            end,
        })

        local v14 = v12:MakeTab({
            Name = 'Tools',
            Icon = 'rbxassetid://7734053426',
            PremiumOnly = false,
        })

        v14:AddButton({
            Name = 'Aimbot & ESP Universal (Click For Execute)',
            Icon = 'rbxassetid://773402130',
            Callback = function()
                loadstring(game.HttpGet(game, 'https://raw.githubusercontent.com/fatesc/fates-esp/main/main.lua'))()
            end,
        })
        v14:AddButton({
            Name = 'Fly GUI (Click For Execute)',
            Icon = 'rbxassetid://773402130',
            Callback = function()
                loadstring(game:HttpGet('https://raw.githubusercontent.com/zanesirusen/Flying-GUI/main/zaneru.lua'))()
            end,
        })
        v14:AddButton({
            Name = 'Infinite Yield (Click For Execute)',
            Icon = 'rbxassetid://773402130',
            Callback = function()
                loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
            end,
        })
        v14:AddToggle({
            Name = 'Infinite Jump',
            Default = false,
            Callback = function(p15)
                local _LocalPlayer = game:GetService('Players').LocalPlayer
                local _UserInputService = game:GetService('UserInputService')

                _G.InfiniteJumpEnabled = p15
                _G.JumpHeight = 50

                if p15 then
                    _UserInputService.InputBegan:Connect(function(p18)
                        if _G.InfiniteJumpEnabled and (p18.UserInputType == Enum.UserInputType.Keyboard and (p18.KeyCode == Enum.KeyCode.Space and _LocalPlayer.Character)) and _LocalPlayer.Character:FindFirstChild('Humanoid') then
                            local _Humanoid = _LocalPlayer.Character.Humanoid

                            if (_Humanoid:GetState() == Enum.HumanoidStateType.Jumping or _Humanoid:GetState() == Enum.HumanoidStateType.Freefall) and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                                _LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(0, _G.JumpHeight, 0)
                            end
                        end
                    end)
                end
            end,
        })
        v14:AddSlider({
            Name = 'WalkSpeed',
            Min = 0,
            Max = 1000,
            Default = 16,
            Color = Color3.fromRGB(255, 255, 255),
            Increment = 1,
            ValueName = 'WalkSpeed',
            Callback = function(p20)
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p20
            end,
        })
        v14:AddSlider({
            Name = 'JumpPower',
            Min = 0,
            Max = 550,
            Default = 50,
            Color = Color3.fromRGB(255, 255, 255),
            Increment = 1,
            ValueName = 'JumpPower',
            Callback = function(p21)
                game.Players.LocalPlayer.Character.Humanoid.JumpPower = p21
            end,
        })
        v14:AddButton({
            Name = 'Reset Character',
            Callback = function()
                game.Players.LocalPlayer.Character.Head:Destroy()
            end,
        })

        local v22 = v12:MakeTab({
            Name = 'Credits',
            Icon = 'rbxassetid://72671288986713',
            PremiumOnly = false,
        }):AddSection({
            Name = 'Credits to creators',
        })

        v22:AddLabel('Script Developed by: Suspect Hub')
        v22:AddDropdown({
            Name = 'Developers',
            Default = '',
            Options = {
                'Flow',
                'Mentalist',
                'SrMagnata',
            },
            Callback = function(p23)
                print(p23 .. ' created ' .. ({
                    Flow = 'Owner',
                    Mentalist = 'Owner',
                    SrMagnata = 'Head Developer',
                })[p23])
            end,
        })
        v22:AddLabel('Report Non-Functional Bugs Scripts on Discord')
        v22:AddButton({
            Name = 'Copy Discord Link',
            Callback = function()
                setclipboard('https://discord.gg/exclient')
            end,
        })
        u10:Init()
    else
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Key System',
            Text = 'Key inv\u{e1}lida!',
            Duration = 5,
        })
    end
end

local v24 = loadstring(game:HttpGet('https://raw.githubusercontent.com/9menta/Orion-Library/refs/heads/main/OrionLib.lua'))()
local v25 = v24:MakeWindow({
    Name = 'Suspect Key System',
    HidePremium = true,
    SaveConfig = true,
    ConfigFolder = 'KeySystem',
})
local v26 = v25:MakeTab({
    Name = 'Key',
    Icon = 'rbxassetid://130690595114735',
    PremiumOnly = false,
})

local function u28(p27)
    writefile('SuspectHub.txt', p27)
end

v26:AddTextbox({
    Name = 'Enter Key',
    Default = (function()
        return not isfile('SuspectHub.txt') and '' or readfile('SuspectHub.txt')
    end)(),
    TextDisappear = true,
    Callback = function(p29)
        _G['4levy'] = p29

        u28(p29)
    end,
})
v26:AddButton({
    Name = 'Check Key',
    Callback = function()
        CheckKey()
    end,
})
v26:AddButton({
    Name = 'Get Free Key',
    Callback = function()
        local v30 = u1.getLink()

        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Key System',
            Text = 'Link copied to clipboard!',
            Duration = 5,
        })
        setclipboard(v30)
    end,
})
v25:MakeTab({
    Name = 'Discord',
    Icon = 'rbxassetid://118092618687213',
    PremiumOnly = false,
}):AddButton({
    Name = 'Discord Invite',
    Callback = function()
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Discord Invite',
            Text = 'Link copied to clipboard!',
            Duration = 5,
        })
        setclipboard('https://discord.gg/exclient')
    end,
})
v24:Init()
