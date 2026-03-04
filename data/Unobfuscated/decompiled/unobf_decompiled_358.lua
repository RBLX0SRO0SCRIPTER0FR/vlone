
getgenv().SecureMode = true

local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Rayfield/main/source'))()
local v2 = u1
local v3 = u1.CreateWindow(v2, {
    Name = 'Kakah Menu Legit V2',
    LoadingTitle = 'Inicializador Kakah Menu',
    LoadingSubtitle = 'by KAKAZiT',
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = 'Big Hub',
    },
    KeySystem = true,
    KeySettings = {
        Title = 'Kakah Menu Legit',
        Subtitle = 'Sistema de Chaves',
        Note = 'Seja bem-vindo ao Kakah Menu Legit!',
        FileName = 'KakahMenuKey',
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = '932745952D10L',
    },
})
local _AimBot = v3:CreateTab('AimBot', 4483362458)

_AimBot:CreateSection('Essenciais')
_AimBot:CreateButton({
    Name = 'Ligar AimBot',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Exunys/Aimbot-V2/main/Resources/Scripts/Raw%20Main.lua'))()

        _G.AimbotEnabled = true
        _G.TeamCheck = false
        _G.AimPart = 'Head'
        _G.Sensitivity = 0
    end,
})
_AimBot:CreateToggle({
    Name = 'TeamCheck',
    CurrentValue = false,
    Flag = 'Toggle6',
    Callback = function(_)
        _G.AimbotEnabled = true
        _G.TeamCheck = false
        _G.AimPart = 'Head'
        _G.Sensitivity = 0
    end,
})
_AimBot:CreateButton({
    Name = 'Desligar AimBot',
    Callback = function()
        getgenv().Aimbot.Functions:Exit()
    end,
})
_AimBot:CreateButton({
    Name = 'Resetar AimBot',
    Callback = function()
        getgenv().Aimbot.Functions:Restart()
    end,
})
_AimBot:CreateButton({
    Name = 'Desligar Fov',
    Callback = function()
        getgenv().Aimbot.FOVSettings.Enabled = false
    end,
})
_AimBot:CreateColorPicker({
    Name = 'Cor do Fov',
    Color = Color3.fromRGB(255, 255, 255),
    Flag = 'ColorPicker1',
    Callback = function()
        getgenv().Aimbot.FOVSettings.Color = '50, 255, 70'
    end,
})

local v5 = u1
local v6 = {
    Title = 'Curiosidade',
    Content = 'Nosso Silent Aim foi feito pelo HemLish um especialista em Cheats de Jogos de FPS!',
    Duration = 6.5,
    Image = 4483362458,
    Actions = {
        Ignore = {
            Name = 'Okay!',
            Callback = function()
                print('The user tapped Okay!')
            end,
        },
    },
}

u1.Notify(v5, v6)

local _Visuals = v3:CreateTab('Visuals', 4483362458)

_Visuals:CreateSection('WallHack')
_Visuals:CreateToggle({
    Name = 'Ativar ESP',
    CurrentValue = false,
    Flag = 'Toggle5',
    Callback = function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Exunys/Wall-Hack/main/Resources/Scripts/Main.lua'))()
    end,
})
_Visuals:CreateButton({
    Name = 'Desativar ESP',
    Callback = function()
        getgenv().WallHack.Functions:Exit()
    end,
})
_Visuals:CreateButton({
    Name = 'Reiniciar ESP',
    Callback = function()
        getgenv().WallHack.Functions:Restart()
    end,
})
_Visuals:CreateToggle({
    Name = 'Crosshair',
    CurrentValue = false,
    Flag = 'Toggle2',
    Callback = function()
        Environment.Crosshair.CrosshairSettings.Enabled = true
    end,
})
v3:CreateTab('Krush PVP', 4483362458):CreateSection('Silient Aim')

local _Configuraes = v3:CreateTab('Configura\u{e7}\u{f5}es', 4483362458)

_Configuraes:CreateSection('Config')
_Configuraes:CreateButton({
    Name = 'Hard SilentAim',
    Callback = function()
        getgenv().Aimbot.Settings.Sensitivity = 0.5
        getgenv().Aimbot.FOVSettings.Amount = 300
        getgenv().Aimbot.FOVSettings.Sides = 18
        getgenv().Aimbot.FOVSettings.Transparency = 1
        getgenv().Aimbot.FOVSettings.Thickness = 2
        getgenv().Aimbot.FOVSettings.Color = '25, 70, 200'
    end,
})
_Configuraes:CreateKeybind({
    Name = 'Fechar a Gui',
    CurrentKeybind = 'Q',
    HoldToInteract = false,
    Flag = 'Keybind1',
    Callback = function()
        u1:Destroy()
    end,
})
rconsoleprint('Kakah Menu Legit Loaded')
rconsolename('Kakah menu')

local v9 = u1

u1.LoadConfiguration(v9)
