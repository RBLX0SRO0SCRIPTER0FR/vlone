
local v1 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
local v3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()
local u4 = v1:CreateWindow({
    Title = 'Kitty Cats Doors ' .. v1.Version,
    SubTitle = 'UI by Jake Brocks',
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 460),
    Acrylic = true,
    Theme = 'Dark',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local v5 = {}
local v6 = u4

v5.Main = u4.AddTab(v6, {
    Title = 'Main',
    Icon = '',
})

local v7 = u4

v5.Settings = u4.AddTab(v7, {
    Title = 'Settings',
    Icon = 'settings',
})

local v8 = {}
local v9 = u4

v8.Main = u4.AddTab(v9, {
    Title = 'Hub',
    Icon = '',
})

local v10 = {}
local v11 = u4

v10.Main = u4.AddTab(v11, {
    Title = 'Credits',
    Icon = '',
})

local _ = v1.Options

v1:Notify({
    Title = 'Notification',
    Content = 'Some Hubs/Script may not work',
    SubContent = 'so yea have fun',
    Duration = 5,
})
v5.Main:AddParagraph({
    Title = 'Items',
    Content = 'Some Cool Items',
})
v5.Main:AddButton({
    Title = 'Speed Barrel',
    Description = 'Makes you very fast',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/CatEnddroid/CatFine-Hub/refs/heads/main/Speed%20Barrel.lua'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Shears',
    Description = 'Deletes Anything',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/MrNeRD0/Doors-Hack/main/shears_done.lua'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Speed Barrel',
    Description = 'Makes you very fast',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/CatEnddroid/CatFine-Hub/refs/heads/main/Speed%20Barrel.lua'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Mischevious Shakelight',
    Description = 'An angry shakelight',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')

                        _G.Model = Mischievous

                        loadstring(game:HttpGet('https://raw.githubusercontent.com/Matthew201322/Doors-Scriptee/refs/heads/main/Shakelight.lua', true))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Curious Shakelight',
    Description = 'curious',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')

                        _G.Model = Guiding

                        loadstring(game:HttpGet('https://raw.githubusercontent.com/Matthew201322/Doors-Scriptee/refs/heads/main/Shakelight.lua', true))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Guiding Scanner|Grassful',
    Description = 'Just a Scanner',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://pastebin.com/raw/iBBqfYzn'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Grass Scanner|Grassful',
    Description = 'Just a Scanner',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/Matthew201322/Doors-Scriptee/refs/heads/main/grass%20tablet.lua'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Golden Scanner|Grassful',
    Description = 'Just a Scanner',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://pastebin.com/raw/umRteEPy'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Scanner',
    Description = 'Normal Scanner',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')

                        _G.scanner_fps = 30
                        _G.disable_static = false

                        loadstring(game:HttpGet('https://raw.githubusercontent.com/notpoiu/Scripts/main/Scanner.lua'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Holy Hand Grenade',
    Description = 'Explodes Everything',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/CatEnddroid/HolyhandGrenade/refs/heads/main/HolyHandGrenadescript.lua'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Moon Bottle|Indexell',
    Description = 'Guiding Moon?',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://gist.githubusercontent.com/IdkMyNameLoll/04d7dd5e02688624b958b8c2604b924c/raw/9e86b34249f44ed2dd433176e67daaf3db30cde8/MoonBottle'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Spiral Bottle|Indexell',
    Description = 'Red Sqaure?',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://gist.githubusercontent.com/IdkMyNameLoll/8b05c837bea9effac2554340465b4be1/raw/3f3be0ee72e7f153db39a16a40fa63dce6cde72d/SpiralBottle'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Resize Stick|Indexell',
    Description = 'Resize things Biggef Tiny',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://gist.githubusercontent.com/IdkMyNameLoll/f0178af2301ca90c09895f10f3e7bd4b/raw/46899ccc3626f3485d85f990012f7ef37ae52e5e/resizerDoorsRemake'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Star Jug',
    Description = 'A-1000 Suprise',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/notpoiu/Scripts/refs/heads/main/StarJug.lua'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Seek Gun',
    Description = 'Infects Anything',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/notpoiu/Scripts/main/seekgun.lua'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Seek Plushie',
    Description = 'Squish',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/CatEnddroid/Seek-Plushie/refs/heads/main/SeekPlushie.lua'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Supspace Tripmine',
    Description = 'KABOOOM',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/CatEnddroid/Subs-Space-Tripmine/refs/heads/main/SubspacesTripmine.lua'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Rocket Launcher',
    Description = 'Rocket do boom',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/notpoiu/Scripts/main/rocketLauncher.lua'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Crucfix On Anything',
    Description = 'Doesnt Work',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')

                        _G.Uses = 414141414141
                        _G.Range = 30
                        _G.OnAnything = true
                        _G.Fail = false
                        _G.Variant = 'Electric'

                        loadstring(game:HttpGet('https://raw.githubusercontent.com/PenguinManiack/Crucifix/main/Crucifix.lua'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'For and Knife',
    Description = 'Eat Anything',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/JohnyGamingLUA/EatEverythingDOORS/main/obfuscated.lua'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Gravitiy Gun',
    Description = 'Drag Anything',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/Fuydutdtu/FEGravityGun/refs/heads/main/Gravity.lua'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Banana Gun',
    Description = 'Only working in Super Hard Mode',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://pastebin.com/raw/CBxBM55t', true))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v5.Main:AddButton({
    Title = 'Glitch Scanner',
    Description = 'Glitch?',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Get Item',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/Agadigas/Doors/refs/heads/main/Glitched%20Scanner%20by%20Custom%20Doors'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v8.Main:AddButton({
    Title = 'mspaint|upio',
    Description = 'mspaint',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Open Hub',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/notpoiu/mspaint/main/main.lua'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v8.Main:AddButton({
    Title = 'FFJ1 Hub',
    Description = 'good settings',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Open Hub',
                    Callback = function()
                        print('Confirmed the dialog.')

                        _G.IY = true
                        _G.Bypass = true

                        loadstring(game:HttpGet('https://raw.githubusercontent.com/FFJ1/Roblox-Exploits/main/scripts/Loader.lua'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v8.Main:AddButton({
    Title = 'Black King',
    Description = 'very good',
    Callback = function()
        u4:Dialog({
            Title = 'Confirm?',
            Content = 'Are you sure?',
            Buttons = {
                {
                    Title = 'Open Hub',
                    Callback = function()
                        print('Confirmed the dialog.')
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/KINGHUB01/BlackKing-obf/main/Doors%20Blackking%20And%20BobHub'))()
                    end,
                },
                {
                    Title = 'Something else',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v10.Main:AddButton({
    Title = 'Custom Doors',
    Description = 'Discord if you click',
    Callback = function()
        u4:Dialog({
            Title = 'Custom Doors Discord',
            Content = 'https://discord.gg/wpt7zaREtg',
            Buttons = {
                {
                    Title = 'Yes',
                    Callback = function()
                        print('Confirmed the dialog.')
                    end,
                },
                {
                    Title = 'No (please join)',
                    Callback = function()
                        print('Cancelled the dialog.')
                    end,
                },
            },
        })
    end,
})
v2:SetLibrary(v1)
v3:SetLibrary(v1)
v2:IgnoreThemeSettings()
v2:SetIgnoreIndexes({})
v3:SetFolder('FluentScriptHub')
v2:SetFolder('FluentScriptHub/specific-game')
v3:BuildInterfaceSection(v5.Settings)
v2:BuildConfigSection(v5.Settings)

local v12 = u4

u4.SelectTab(v12, 1)
v1:Notify({
    Title = 'Fluent',
    Content = 'The script has been loaded.',
    Duration = 8,
})
v2:LoadAutoloadConfig()
