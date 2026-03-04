
getgenv().SecureMode = true

local u1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v2 = u1
local v3 = {
    Name = 'Inicializador Kakah Menu',
    LoadingTitle = 'Inicializando',
    LoadingSubtitle = 'by KakahMenuTeam',
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = 'Big Hub',
    },
    KeySystem = true,
    KeySettings = {
        Title = 'Kakah Menu',
        Subtitle = 'Acesso',
        Note = 'Colocar a Chave Fornecida na Compra!',
        FileName = 'Key',
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = {
            '4349349pd0VB',
        },
    },
}
local v4 = u1.CreateWindow(v2, v3)
local _Acesso = v4:CreateTab('Acesso', 4483362458)

_Acesso:CreateSection("Kakah Menu's")
_Acesso:CreateButton({
    Name = 'Kakah Menu V3',
    Info = 'Para Inicializar o Menu V3',
    Interact = 'Changable',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/KAKAZ1T/testvideo/main/deixa%20salvo.txt'))()
    end,
})
_Acesso:CreateButton({
    Name = 'Kakah Menu V2',
    Info = 'Para inicializar o Menu V2.',
    Interact = 'Changable',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/KAKAZ1T/testvideo/main/Kakah_Menu_V2_Blox.lua'))()
    end,
})

local v6 = u1
local _Notify = u1.Notify
local v8 = {
    Title = 'Importante',
    Content = 'Seu HWID foi registrado no nosso Banco de Dados, caso voc\u{ea} mude de Dispositivo avise-n\u{f3}s: kakazitscripts.com',
    Duration = 6.5,
    Image = 4483362458,
}
local v9 = {
    Ignore = {
        Name = 'Okay!',
        Callback = function()
            print('O user tocou em Okay!')
        end,
    },
}

v8.Actions = v9

_Notify(v6, v8)

local _Configuraes = v4:CreateTab('Configura\u{e7}\u{f5}es', 4483362458)

_Configuraes:CreateSection('Configura\u{e7}\u{f5}es')
_Configuraes:CreateKeybind({
    Name = 'Encerrar o Inicializador KakahMenu',
    CurrentKeybind = 'RightCtrl',
    HoldToInteract = false,
    Flag = 'Keybind1',
    Callback = function(_)
        u1:Destroy()
    end,
})
