
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()

Instance.new('ScreenGui')

local _Circle = Drawing.new('Circle')

_Circle.Position = Vector2.new(workspace.CurrentCamera.ViewportSize.X / 2, workspace.CurrentCamera.ViewportSize.Y / 2)
_Circle.Radius = 50
_Circle.Filled = false
_Circle.Color = Color3.fromRGB(255, 255, 255)
_Circle.Visible = false
_Circle.Radius = 80
_Circle.Transparency = 0.5
_Circle.NumSides = 64
_Circle.Thickness = 0

local v3 = u1
local v4 = u1.MakeWindow(v3, {
    Name = 'MySploit',
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = 'MySploit',
})
local v5 = u1

u1.MakeNotification(v5, {
    Name = 'MySploit Loaded...',
    Content = 'MySploit Is Especially Made For Solara Users',
    Image = 'rbxassetid://4483345998',
    Time = 5,
})

local v6 = v4:MakeTab({
    Name = 'Main',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v6:AddSection({
    Name = 'Welcome To MySploit',
})
v6:AddLabel('Status: Undetected')
v6:AddButton({
    Name = 'Discord',
    Callback = function()
        setclipboard('https://discord.gg/6aTPcbvwT5')
        u1:MakeNotification({
            Name = 'Discord',
            Content = 'Discord Invite Copied To Clipboard',
            Image = 'rbxassetid://4483345998',
            Time = 5,
        })
    end,
})

local v7 = v4:MakeTab({
    Name = 'Combat',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v7:AddSection({
    Name = 'Aim (Way more being added soon)',
})
v7:AddButton({
    Name = 'Better Aim',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/KpQhjvRQ', true))()
    end,
})
v7:AddSection({
    Name = 'Gun Mods',
})
v7:AddButton({
    Name = 'Inf Ammo',
    Callback = function()
        while wait() do
            game:GetService('Players').LocalPlayer.PlayerGui.GUI.Client.Variables.ammocount.Value = 999
            game:GetService('Players').LocalPlayer.PlayerGui.GUI.Client.Variables.ammocount2.Value = 999
        end
    end,
})
v7:AddButton({
    Name = 'Gun Mods',
    Callback = function()
        local _ReplicatedStorage = game.ReplicatedStorage
        local v9, v10, v11 = pairs(_ReplicatedStorage.Weapons:GetDescendants())

        while true do
            local v12

            v11, v12 = v9(v10, v11)

            if v11 == nil then
                break
            end
            if v12.Name == 'Auto' then
                v12.Value = true
            end
            if v12.Name == 'RecoilControl' then
                v12.Value = 0
            end
            if v12.Name == 'MaxSpread' then
                v12.Value = 0
            end
            if v12.Name == 'ReloadTime' then
                v12.Value = 1
            end
            if v12.Name == 'FireRate' then
                v12.Value = 0.05
            end
            if v12.Name == 'Crit' then
                v12.Value = 20
            end
        end
    end,
})

local v13 = v4:MakeTab({
    Name = 'Visuals',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v13:AddSection({
    Name = 'ESP',
})

local u14 = loadstring(game:HttpGet('https://raw.githubusercontent.com/GamingScripter/V.G-Hub/main/Karrot-Esp'))()

v13:AddToggle({
    Name = 'Enable ESP',
    Default = false,
    Callback = function(p15)
        u14:Toggle(p15)

        u14.Players = p15
    end,
})
v13:AddToggle({
    Name = 'Boxes ESP',
    Default = false,
    Callback = function(p16)
        u14.Boxes = p16
    end,
})
v13:AddToggle({
    Name = 'Tracers ESP',
    Default = false,
    Callback = function(p17)
        u14.Tracers = p17
    end,
})
v13:AddToggle({
    Name = 'Name ESP',
    Default = false,
    Callback = function(p18)
        u14.Names = p18
    end,
})
v13:AddColorpicker({
    Name = 'ESP Color',
    Default = Color3.fromRGB(255, 0, 0),
    Callback = function(p19)
        u14.Color = p19
    end,
})
v13:AddSection({
    Name = 'FOV',
})
v13:AddToggle({
    Name = 'Draw FOV',
    Default = false,
    Callback = function(p20)
        _Circle.Visible = p20
    end,
})
v13:AddToggle({
    Name = 'Filled FOV',
    Default = false,
    Callback = function(p21)
        _Circle.Filled = p21
    end,
})
v13:AddSlider({
    Name = 'FOV Radius/Size',
    Min = 0,
    Max = 200,
    Default = 50,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 1,
    ValueName = 'Radius',
    Callback = function(p22)
        _Circle.Radius = p22
    end,
})
v13:AddSlider({
    Name = 'FOV Radius/Size',
    Min = 0,
    Max = 1,
    Default = 0.5,
    Color = Color3.fromRGB(255, 255, 255),
    Increment = 0.1,
    ValueName = 'Radius',
    Callback = function(p23)
        _Circle.Transparency = p23
    end,
})
v13:AddColorpicker({
    Name = 'FOV Color',
    Default = Color3.fromRGB(255, 0, 0),
    Callback = function(p24)
        _Circle.Color = p24
    end,
})

local v25 = v4:MakeTab({
    Name = 'Config',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v25:AddLabel('Made By spamcd')
v25:AddButton({
    Name = 'Destroy UI',
    Callback = function()
        u1:Destroy()
    end,
})

local v26 = u1

u1.Init(v26)
