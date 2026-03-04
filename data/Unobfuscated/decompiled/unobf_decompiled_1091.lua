
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))():MakeWindow({
    Name = 'Pop It Trading \u{2728}',
    HidePremium = false,
    IntroText = 'Welcome',
    SaveConfig = true,
    ConfigFolder = 'OrionTest',
})
local v2 = v1:MakeTab({
    Name = 'Buy Mario Itms',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v2:AddSection({
    Name = 'Buy Items',
})
v2:AddButton({
    Name = 'Buy Rainbow Star',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Rainbow Star',
        }))
    end,
})
v2:AddButton({
    Name = 'Buy Omb Bomb',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Omb Bomb',
        }))
    end,
})
v2:AddButton({
    Name = 'Buy Markio',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Markio',
        }))
    end,
})
v2:AddButton({
    Name = 'Buy Luisi',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Luisi',
        }))
    end,
})
v2:AddButton({
    Name = 'Buy Helloshi',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Helloshi',
        }))
    end,
})
v2:AddButton({
    Name = 'Buy Gold Coin',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Gold Coin',
        }))
    end,
})
v2:AddSection({
    Name = 'Auto Buy Items',
})
v2:AddToggle({
    Name = 'Auto Buy Rainbow Star',
    Default = false,
    Callback = function(p3)
        if p3 then
            _G.on = true

            while _G.on do
                wait()
                game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
                    'Rainbow Star',
                }))
            end
        else
            _G.on = false
        end
    end,
})
v2:AddToggle({
    Name = 'Auto Buy Omb Bomb',
    Default = false,
    Callback = function(p4)
        if p4 then
            _G.on = true

            while _G.on do
                wait()
                game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
                    'Omb Bomb',
                }))
            end
        else
            _G.on = false
        end
    end,
})
v2:AddToggle({
    Name = 'Auto Buy Markio',
    Default = false,
    Callback = function(p5)
        if p5 then
            _G.on = true

            while _G.on do
                wait()
                game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
                    'Markio',
                }))
            end
        else
            _G.on = false
        end
    end,
})
v2:AddToggle({
    Name = 'Auto Buy Luisi',
    Default = false,
    Callback = function(p6)
        if p6 then
            _G.on = true

            while _G.on do
                wait()
                game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
                    'Luisi',
                }))
            end
        else
            _G.on = false
        end
    end,
})
v2:AddToggle({
    Name = 'Auto Helloshi',
    Default = false,
    Callback = function(p7)
        if p7 then
            _G.on = true

            while _G.on do
                wait()
                game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
                    'Helloshi',
                }))
            end
        else
            _G.on = false
        end
    end,
})
v2:AddToggle({
    Name = 'Auto Buy Gold Coin',
    Default = false,
    Callback = function(p8)
        if p8 then
            _G.on = true

            while _G.on do
                wait()
                game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
                    'Gold Coin',
                }))
            end
        else
            _G.on = false
        end
    end,
})

local v9 = v1:MakeTab({
    Name = 'Buy Offsls/Rbx',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v9:AddSection({
    Name = 'Buy Hellokitty',
})
v9:AddButton({
    Name = 'Buy Hello Snow',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Hello Snow',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Hello Scary',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Hello Scary',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Hellow Catty',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Hellow Catty',
        }))
    end,
})
v9:AddSection({
    Name = 'Buy Valentine',
})
v9:AddButton({
    Name = 'Buy Heart Lightstick',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Heart Lightstick',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Heart Headphones',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Heart Headphones',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Coraz\u{f3}n Cake',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Coraz\u{f3}n Cake',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Heart Balloon',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Heart Balloon',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Heart Gift',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Heart Gift',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Heart Light',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Heart Light',
        }))
    end,
})
v9:AddSection({
    Name = 'Buy Hand',
})
v9:AddButton({
    Name = 'Buy Hand Rainbow',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Hand Rainbow',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Hand Black',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Hand Black',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Hand White',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Hand White',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Hand Red',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Hand Red',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Hand Orange',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Hand Orange',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Hand Pink',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Hand Pink',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Hand Purple',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Hand Purple',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Hand Blue',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Hand Blue',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Hand Cyan',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Hand Cyan',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Hand Green',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Hand Green',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Hand Yellow',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Hand Yellow',
        }))
    end,
})
v9:AddSection({
    Name = 'Buy Stranger Things item',
})
v9:AddButton({
    Name = 'Buy Dart',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Dart',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Demogorgan',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Demogorgan',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Demogorgan Kawaii',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Demogorgan Kawaii',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Retro Bike',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Retro Bike',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Walky Talky',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Walky Talky',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Green Ooze',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Green Ooze',
        }))
    end,
})
v9:AddSection({
    Name = 'Buy Letters',
})
v9:AddButton({
    Name = 'Buy F',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'F',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy E',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'E',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy D',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'D',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy C',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'C',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy B',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'B',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy A',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'A',
        }))
    end,
})
v9:AddSection({
    Name = 'Buy Box Toy',
})
v9:AddButton({
    Name = 'Buy Box Toy Harambe',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Box Toy Harambe',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Box Toy Lem',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Box Toy Lem',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Box Toy Sandman',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Box Toy SandMan',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Box Toy Sanic',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Box Toy Sanic',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Box Toy House',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Box Toy  House',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Box Toy Noob',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Box Toy Noob',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Box Toy Box Toy',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Box Toy Box Toy',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Box Toy Egg',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Box Toy Egg',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Box Toy Air',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Box Toy Air',
        }))
    end,
})
v9:AddSection({
    Name = 'Buy Code Item',
})
v9:AddButton({
    Name = 'Buy Tix Tox',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Tix Tox',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Tweet',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Tweet',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Inxta',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Inxta',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy XOX Controller',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'XOX Controller',
        }))
    end,
})
v9:AddButton({
    Name = 'Buy Silver Trophy',
    Callback = function()
        game:GetService('ReplicatedStorage').RemoteEvents.BuyItemCash:FireServer(unpack({
            'Silver',
        }))
    end,
})

local v10 = v1:MakeTab({
    Name = 'Dupe! (Patched)',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v10:AddSection({
    Name = 'You Need A Piano To Dupe',
})
v10:AddButton({
    Name = 'Dupe',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Okayy182/random/main/ohh'))()
    end,
})
v10:AddButton({
    Name = 'Better Dupe , By iShield',
    Callback = function()
        _G.credits = 'Credits to iShield. DISCORD SERVER INVITE LINK: https://discord.gg/x57Xk65xZs'

        loadstring(game:HttpGet('https://raw.githubusercontent.com/iShield2005/scripts/master/shieldhubloader'))()
    end,
})

local v11 = v1:MakeTab({
    Name = 'Scripts',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v11:AddSection({
    Name = 'Scam Script',
})
v11:AddButton({
    Name = 'Fake Drop',
    Callback = function()
        game.Players.LocalPlayer.Character.RightHand:Destroy()
    end,
})
v11:AddButton({
    Name = 'Better Fake Drop (Not Mine)',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/0h2eAbfi'))()
    end,
})
v11:AddButton({
    Name = 'Reset',
    Callback = function()
        game.Players.LocalPlayer.Character.Head:Destroy()
    end,
})
v11:AddSection({
    Name = 'Scripts',
})
v11:AddButton({
    Name = 'Free XRay',
    Callback = function()
        game.Players.localPlayer.XRay.Value = true
    end,
})
v11:AddButton({
    Name = 'Fly GUI',
    Callback = function()
        loadstring("loadstring(game:HttpGet(('https://gist.githubusercontent.com/meozoneYT/bf037dff9f0a70017304ddd67fdcd370/raw/e14e74f425b060df523343cf30b787074eb3c5d2/arceus%2520x%2520fly%25202%2520obflucator'),true))()\n\n")()
    end,
})

local v12 = v1:MakeTab({
    Name = 'Credits',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v12:AddSection({
    Name = 'Script Made By',
})
v12:AddButton({
    Name = 'Uhhh1230',
    Callback = function()
        print('Dont Forget To Subscribe')
    end,
})
