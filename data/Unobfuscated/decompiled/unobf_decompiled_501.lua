
game.StarterGui:SetCore('SendNotification', {
    Title = 'Antares On Top',
    Text = 'Injetado! By Boris. ',
    Icon = '15152517555',
    Duration = 5,
})

local v1 = loadstring(game:HttpGet('https://pastebin.com/raw/WRUyYTdY'))()
local v2 = v1:MakeWindow({
    Name = 'Antares Hub V0.6.0',
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = 'AntaresHub',
    introText = 'made by bxris',
})

v1:MakeNotification({
    Name = 'made with love by Boris/ctrl.dev',
    Content = 'Pra poder colaborar com o hub, por favor entre no nosso discord: n\u{e3}o dispon\u{ed}vel',
    Image = 'rbxassetid://7733956134',
    Time = 15,
})
v1:MakeNotification({
    Name = 'Antares Sempre volta',
    Content = 'Assinado: Boris',
    Image = 'rbxassetid://7733956134',
    Time = 15,
})
v1:MakeNotification({
    Name = 'Atualiza\u{e7}\u{e3}o Revertida',
    Content = 'Era pra ser uma puta atualiza\u{e7}\u{e3}o com antares hub universal, mas deu erro. Se quiser usar o universal vai no github meu (BorisLua)',
    Image = 'rbxassetid://7733956134',
    Time = 15,
})
v1:MakeNotification({
    Name = 'Um beijo aos influenciadores\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
    Content = 'aqueles que gravaram um v\u{ed}deo usando o hub: Kaike, Error 129, Soy blackouts (usou mas n\u{e3}o gravou), p\u{e2}nico 067 (vai usar), laurag39, tigrinho_rlk',
    Image = 'rbxassetid://7733956134',
    Time = 20,
})
v1:MakeNotification({
    Name = 'ANTES DE USAR!',
    Content = 'Execute o mobile keyboard na aba importante para abrir o hub! obrigado. (ShiftDireita para abrir)',
    Image = 'rbxassetid://15152517555',
    Time = 10,
})
v1:MakeNotification({
    Name = 'Voltamos !',
    Content = 'O fluxus tinha sido descontinuado e era minha ferramenta de fazer scripts, mas agora Fluxus voltou!',
    Image = 'rbxassetid://15152517555',
    Time = 15,
})

local v3 = v2:MakeTab({
    Name = 'Fechar/Abrir Hub',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v3:AddLabel('USE PARA FECHAR O HUB NO MOBILE')
v3:AddButton({
    Name = 'teclado pra mobile',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/advxzivhsjjdhxhsidifvsh/mobkeyboard/main/main.txt', true))()
    end,
})

local v4 = v2:MakeTab({
    Name = 'Kit Brookhaven',
    Icon = 'rbxassetid://7734058599',
    PremiumOnly = false,
})

v4:AddSection({
    Name = 'Hubs',
})
v4:AddButton({
    Name = 'JulHub, antigo Ice Hub [Descontinuado]',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/JulHubz/JulHub/main/JulHub'))()
    end,
})
v4:AddButton({
    Name = 'Unfair Hub [Buga dms,N\u{e3}o Usado Por Mim]',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/rblxscriptsnet/unfair/main/rblxhub.lua', true))()
    end,
})
v4:AddButton({
    Name = 'Juanko Hub [N\u{e3}o usado por mim]',
    Callback = function()
        loadstring(game:HttpGet('https://pastefy.app/tIiioko4/raw'))()
    end,
})
v4:AddButton({
    Name = 'REDz Hub [\u{da}til]',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/REDzHUB/REDzHUB/main/REDzHUB'))()
    end,
})
v4:AddSection({
    Name = 'BrookScripts',
})
v4:AddButton({
    Name = 'ChatArt (pode bypassar palavras como s*xo)',
    Callback = function()
        local u5 = '.'
        local u6 = {
            a = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            b = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            c = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            d = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            e = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            f = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            g = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            h = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            i = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            j = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            k = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            l = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            m = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
                '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
                '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
                '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
                '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            n = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            o = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            p = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            q = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            r = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            s = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            t = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            u = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            v = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            w = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            x = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            y = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            z = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
            [' '] = {
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
                '\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}\u{2b1b}',
            },
        }
        local v7 = getrawmetatable(game)

        setreadonly(v7, false)

        local ___namecall = v7.__namecall

        game.StarterGui:SetCore('SendNotification', {
            Title = 'Prefix your message with ' .. u5,
            Text = 'Made by LabGuy94',
            Icon = '',
            Duration = 5,
        })

        v7.__namecall = newcclosure(function(p9, ...)
            local v10 = {...}

            if tostring(p9) == 'SayMessageRequest' and tostring(getnamecallmethod()) == 'FireServer' then
                local v11 = v10[1]

                if string.sub(v11, 1, string.len(u5)) == u5 then
                    local v12 = string.sub(v11, string.len(u5) + 1)
                    local v13 = {
                        '',
                        '',
                        '',
                        '',
                        '',
                        '',
                        '',
                    }

                    for v14 = 1, #v12 do
                        local v15 = v12:sub(v14, v14)
                        local v16, v17, v18 = pairs(u6[string.lower(v15)])

                        while true do
                            local v19

                            v18, v19 = v16(v17, v18)

                            if v18 == nil then
                                break
                            end

                            v13[v18] = v13[v18] .. v19
                        end
                    end

                    local v20, v21, v22 = pairs(v13)

                    while true do
                        local v23

                        v22, v23 = v20(v21, v22)

                        if v22 == nil then
                            break
                        end

                        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer(v23, 'All')
                    end

                    return wait(9000000000)
                end
            end

            return ___namecall(p9, ...)
        end)
    end,
})
v4:AddButton({
    Name = 'Mudar seu nome para Boris',
    Callback = function()
        game:GetService('ReplicatedStorage').RE['1RPNam1eTex1t']:FireServer('RolePlayName', 'Boris o Cachorro')
    end,
})
v4:AddButton({
    Name = 'Mudar seu nome para um Zaralhador',
    Callback = function()
        game:GetService('ReplicatedStorage').RE['1RPNam1eTex1t']:FireServer('RolePlayName', '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{a1}antares was here!\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}')

        while wait() do
            game:GetService('ReplicatedStorage').RE['1RPNam1eColo1r']:FireServer('PickingRPNameColor', Color3.new(1, 0, 0.822252))
            wait(1)
            game:GetService('ReplicatedStorage').RE['1RPNam1eColo1r']:FireServer('PickingRPNameColor', Color3.new(0, 0.597711, 1))
            wait(1)
            game:GetService('ReplicatedStorage').RE['1RPNam1eColo1r']:FireServer('PickingRPNameColor', Color3.new(0, 0.445511, 1))
        end
    end,
})
v4:AddButton({
    Name = 'Vestir Dominus Infernus',
    Callback = function()
        game:GetService('ReplicatedStorage').RE['1Updat1eAvata1r']:FireServer('wear', 31101391)
    end,
})
v4:AddSection({
    Name = 'Guis',
})
v4:AddButton({
    Name = 'Infinite Yield [\u{da}til]',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
    end,
})
v4:AddButton({
    Name = 'Fly Gui [\u{da}til]',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Pro69Yes/sussy-Script/main/SecuredFlyGuiv3.lua'))()
    end,
})
v4:AddSection({
    Name = '\u{da}til soq em se\u{e7}ao separada',
})
v4:AddButton({
    Name = 'ChatSpy (Pra ver PV dos outros)(patched)',
    Callback = function()
        enabled = true
        spyOnMyself = true
        public = false
        publicItalics = true
        privateProperties = {
            Color = Color3.fromRGB(0, 255, 255),
            Font = Enum.Font.SourceSansBold,
            TextSize = 18,
        }

        local _StarterGui = game:GetService('StarterGui')
        local _Players = game:GetService('Players')
        local u26 = _Players.LocalPlayer or (_Players:GetPropertyChangedSignal('LocalPlayer'):Wait() or _Players.LocalPlayer)
        local _SayMessageRequest = game:GetService('ReplicatedStorage'):WaitForChild('DefaultChatSystemChatEvents'):WaitForChild('SayMessageRequest')
        local _OnMessageDoneFiltering = game:GetService('ReplicatedStorage'):WaitForChild('DefaultChatSystemChatEvents'):WaitForChild('OnMessageDoneFiltering')
        local u29 = (_G.chatSpyInstance or 0) + 1

        _G.chatSpyInstance = u29

        local function u38(p30, p31)
            if _G.chatSpyInstance == u29 then
                if p30 ~= u26 or p31:lower():sub(1, 4) ~= '/spy' then
                    if enabled and (spyOnMyself == true or p30 ~= u26) then
                        local u32 = p31:gsub('[\n\r]', ''):gsub('\t', ' '):gsub('[ ]+', ' ')
                        local u33 = true
                        local v37 = _OnMessageDoneFiltering.OnClientEvent:Connect(function(p34, p35)
                            if p34.SpeakerUserId == p30.UserId then
                                local v36 = u32

                                if p34.Message == v36:sub(#u32 - #p34.Message + 1) and (p35 == 'All' or p35 == 'Team' and (public == false and _Players[p34.FromSpeaker].Team == u26.Team)) then
                                    u33 = false
                                end
                            end
                        end)

                        wait(1)
                        v37:Disconnect()

                        if u33 and enabled then
                            if public then
                                _SayMessageRequest:FireServer((publicItalics and '/me ' or '') .. '{SPY} [' .. p30.Name .. ']: ' .. u32, 'All')
                            else
                                privateProperties.Text = '{SPY} [' .. p30.Name .. ']: ' .. u32

                                _StarterGui:SetCore('ChatMakeSystemMessage', privateProperties)
                            end
                        end
                    end
                else
                    enabled = not enabled

                    wait(0.3)

                    privateProperties.Text = '{SPY ' .. (enabled and 'EN' or 'DIS') .. 'ABLED}'

                    _StarterGui:SetCore('ChatMakeSystemMessage', privateProperties)
                end
            end
        end

        local v39, v40, v41 = ipairs(_Players:GetPlayers())

        while true do
            local u42

            v41, u42 = v39(v40, v41)

            if v41 == nil then
                break
            end

            u42.Chatted:Connect(function(p43)
                u38(u42, p43)
            end)
        end

        _Players.PlayerAdded:Connect(function(p44)
            p44.Chatted:Connect(function(p45)
                u38(p44, p45)
            end)
        end)

        privateProperties.Text = '{SPY ' .. (enabled and 'EN' or 'DIS') .. 'ABLED}'

        _StarterGui:SetCore('ChatMakeSystemMessage', privateProperties)

        if not u26.PlayerGui:FindFirstChild('Chat') then
            wait(3)
        end

        local _Frame = u26.PlayerGui.Chat.Frame

        _Frame.ChatChannelParentFrame.Visible = true
        _Frame.ChatBarParentFrame.Position = _Frame.ChatChannelParentFrame.Position + UDim2.new(UDim.new(), _Frame.ChatChannelParentFrame.Size.Y)
    end,
})
v4:AddSection({
    Name = 'TPS',
})
v4:AddLabel('Esta se\u{e7}\u{e3}o n\u{e3}o est\u{e1} em fases de beta mais!')
v4:AddButton({
    Name = 'TP Para Esconderijo da Mans\u{e3}o',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-351, 45, -125)
    end,
})
v4:AddButton({
    Name = 'TP Para Ilha',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(248, 30, -2317)
    end,
})
v4:AddButton({
    Name = 'TP para Barc\u{e3}o de Luxo \u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-125, 12, 855)
    end,
})
v4:AddButton({
    Name = 'TP Para Bitcoins\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-142, -59, 233)
    end,
})
v4:AddButton({
    Name = 'TP Para Casa Abandonada',
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(1002, 3, 56)
    end,
})

local v47 = v2:MakeTab({
    Name = 'Misc',
    Icon = 'rbxassetid://7733964719',
    PremiumOnly = false,
})

v47:AddButton({
    Name = 'Chat Spam [Deletado]',
    Callback = function()
        print('deletadoh')
    end,
})
v47:AddButton({
    Name = 'Decal Bomb (Visual, so tu pode ver)',
    Callback = function()
        sound = Instance.new('Sound', workspace)
        sound.Name = 'Spooky scary skeletons - jontron'
        sound.SoundId = 'rbxassetid://138081566'

        sound:Play()

        sound.Looped = true

        local v48, v49, v50 = pairs(game.Workspace:GetChildren())
        local v51 = 15152517555
        local v52 = true
        local v53 = true

        while true do
            local v54

            v50, v54 = v48(v49, v50)

            if v50 == nil then
                break
            end
            if v54:IsA('Part') then
                local _Decal = Instance.new('Decal')
                local _Decal2 = Instance.new('Decal')
                local _Decal3 = Instance.new('Decal')
                local _Decal4 = Instance.new('Decal')
                local _Decal5 = Instance.new('Decal')
                local _Decal6 = Instance.new('Decal')

                _Decal.Texture = 'http://www.roblox.com/asset/?id=' .. v51
                _Decal2.Texture = 'http://www.roblox.com/asset/?id=' .. v51
                _Decal3.Texture = 'http://www.roblox.com/asset/?id=' .. v51
                _Decal4.Texture = 'http://www.roblox.com/asset/?id=' .. v51
                _Decal5.Texture = 'http://www.roblox.com/asset/?id=' .. v51
                _Decal6.Texture = 'http://www.roblox.com/asset/?id=' .. v51
                _Decal.Parent = v54
                _Decal2.Parent = v54
                _Decal3.Parent = v54
                _Decal4.Parent = v54
                _Decal5.Parent = v54
                _Decal6.Parent = v54
                _Decal.Face = 'Front'
                _Decal2.Face = 'Top'
                _Decal3.Face = 'Left'
                _Decal4.Face = 'Right'
                _Decal5.Face = 'Bottom'
                _Decal6.Face = 'Back'
            end
        end

        local v61, v62, v63 = pairs(game.Workspace:GetChildren())

        while true do
            local v64

            v63, v64 = v61(v62, v63)

            if v63 == nil then
                break
            end
            if v64:IsA('Model') then
                local v65, v66, v67 = pairs(v64:GetChildren())

                while true do
                    local v68

                    v67, v68 = v65(v66, v67)

                    if v67 == nil then
                        break
                    end
                    if v68:IsA('Part') then
                        local _Decal7 = Instance.new('Decal')
                        local _Decal8 = Instance.new('Decal')
                        local _Decal9 = Instance.new('Decal')
                        local _Decal10 = Instance.new('Decal')
                        local _Decal11 = Instance.new('Decal')
                        local _Decal12 = Instance.new('Decal')

                        _Decal7.Texture = 'http://www.roblox.com/asset/?id=15152517555'
                        _Decal8.Texture = 'http://www.roblox.com/asset/?id=15152517555'
                        _Decal9.Texture = 'http://www.roblox.com/asset/?id=15152517555'
                        _Decal10.Texture = 'http://www.roblox.com/asset/?id=15152517555'
                        _Decal11.Texture = 'http://www.roblox.com/asset/?id=15152517555'
                        _Decal12.Texture = 'http://www.roblox.com/asset/?id=15152517555'
                        _Decal7.Parent = v68
                        _Decal8.Parent = v68
                        _Decal9.Parent = v68
                        _Decal10.Parent = v68
                        _Decal11.Parent = v68
                        _Decal12.Parent = v68
                        _Decal7.Face = 'Front'
                        _Decal8.Face = 'Top'
                        _Decal9.Face = 'Left'
                        _Decal10.Face = 'Right'
                        _Decal11.Face = 'Bottom'
                        _Decal12.Face = 'Back'
                    end
                end
            end
        end

        if v52 == true then
            local _Sky = Instance.new('Sky')

            _Sky.Parent = game.Lighting
            _Sky.SkyboxBk = 'http://www.roblox.com/asset/?id=15152517555'
            _Sky.SkyboxDn = 'http://www.roblox.com/asset/?id=15152517555'
            _Sky.SkyboxFt = 'http://www.roblox.com/asset/?id=15152517555'
            _Sky.SkyboxLf = 'http://www.roblox.com/asset/?id=15152517555'
            _Sky.SkyboxRt = 'http://www.roblox.com/asset/?id=15152517555'
            _Sky.SkyboxUp = 'http://www.roblox.com/asset/?id=15152517555'
        end
        if v53 == true then
            local v76, v77, v78 = pairs(game.Workspace:GetChildren())

            while true do
                local v79

                v78, v79 = v76(v77, v78)

                if v78 == nil then
                    break
                end
                if v79:IsA('Part') then
                    local _ParticleEmitter = Instance.new('ParticleEmitter')

                    _ParticleEmitter.Texture = 'http://www.roblox.com/asset/?id=' .. v51
                    _ParticleEmitter.Parent = v79
                    _ParticleEmitter.Rate = 200

                    local v81, v82, v83 = pairs(game.Workspace:GetChildren())

                    while true do
                        local v84

                        v83, v84 = v81(v82, v83)

                        if v83 == nil then
                            break
                        end
                        if v84:IsA('Model') then
                            local v85, v86, v87 = pairs(v84:GetChildren())

                            while true do
                                local v88

                                v87, v88 = v85(v86, v87)

                                if v87 == nil then
                                    break
                                end
                                if v88:IsA('Part') then
                                    local _ParticleEmitter2 = Instance.new('ParticleEmitter')

                                    _ParticleEmitter2.Texture = 'http://www.roblox.com/asset/?id=12389061'
                                    _ParticleEmitter2.Parent = v88
                                    _ParticleEmitter2.Rate = 200
                                end
                            end
                        end
                    end
                end
            end
        end
    end,
})
v2:MakeTab({
    Name = 'Servidor Privado',
    Icon = 'rbxassetid://7733978098',
    PremiumOnly = false,
}):AddButton({
    Name = 'Convite pro servidor privado (checke console)',
    Callback = function()
        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer('fale /console', 'All')
        print('https://discord.com/invite/A3vhM9PA')
    end,
})

local v90 = v2:MakeTab({
    Name = 'Feito Por Boris',
    Icon = 'rbxassetid://7733956134',
    PremiumOnly = false,
})

v90:AddButton({
    Name = "c00lrussian's gui (skid ver.)",
    Callback = function()
        local _ScreenGui = Instance.new('ScreenGui')

        _ScreenGui.Parent = game.Players.LocalPlayer.PlayerGui

        local _Frame2 = Instance.new('Frame')

        _Frame2.Size = UDim2.new(0, 400, 0, 200)
        _Frame2.Position = UDim2.new(0.5, -200, 0.5, -100)
        _Frame2.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        _Frame2.BorderSizePixel = 5
        _Frame2.BorderColor3 = Color3.new(0, 0, 0)
        _Frame2.Parent = _ScreenGui

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Size = UDim2.new(1, 0, 0, 30)
        _TextLabel.Text = "c00lrussian's gui skid version V1"
        _TextLabel.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel.BackgroundColor3 = Color3.new(0, 0, 0)
        _TextLabel.Parent = _Frame2

        local _Decal13 = Instance.new('Decal')

        _Decal13.Texture = 'http://www.roblox.com/asset/?id=' .. 433517918
        _Decal13.Parent = _Frame2

        local _TextLabel2 = Instance.new('TextLabel')

        _TextLabel2.Size = UDim2.new(1, 0, 0, 30)
        _TextLabel2.Position = UDim2.new(0, 0, 1, -30)
        _TextLabel2.Text = '@c00lrussian on ytb!1!1!1 creator of troll group antares tho'
        _TextLabel2.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel2.BackgroundColor3 = Color3.new(0, 0, 0)
        _TextLabel2.Parent = _Frame2

        local u96 = false
        local u97 = nil

        _Frame2.InputBegan:Connect(function(p98)
            if p98.UserInputType == Enum.UserInputType.Touch or p98.UserInputType == Enum.UserInputType.MouseButton1 then
                u96 = true
                u97 = p98.Position
            end
        end)
        _Frame2.InputChanged:Connect(function(p99)
            if u96 and (p99.UserInputType == Enum.UserInputType.Touch or p99.UserInputType == Enum.UserInputType.MouseMovement) then
                local v100 = p99.Position - u97

                _Frame2.Position = UDim2.new(_Frame2.Position.X.Scale, _Frame2.Position.X.Offset + v100.X, _Frame2.Position.Y.Scale, _Frame2.Position.Y.Offset + v100.Y)
                u97 = p99.Position
            end
        end)
        _Frame2.InputEnded:Connect(function(p101)
            if p101.UserInputType == Enum.UserInputType.Touch or p101.UserInputType == Enum.UserInputType.MouseButton1 then
                u96 = false
            end
        end)

        local v102 = {
            {
                'Infinite Yield FE',
                'https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source',
            },
            {
                'Nameless Admin FE',
                'https://raw.githubusercontent.com/FilteringEnabled/NamelessAdmin/main/Source',
            },
            {
                'Copy Random Player Skins',
                copyRandomPlayerSkins,
            },
            {
                'Hint',
                showHint,
            },
        }

        local function v107(p103, p104, p105)
            local _TextButton = Instance.new('TextButton')

            _TextButton.Size = UDim2.new(0, 200, 0, 50)
            _TextButton.Position = UDim2.new(0.5, -100, 0.25 + 0.25 * (p103 - 1), -25)
            _TextButton.Text = p104
            _TextButton.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
            _TextButton.BorderColor3 = Color3.new(0, 0, 0)
            _TextButton.TextColor3 = Color3.new(0, 0, 0)
            _TextButton.Parent = _Frame2

            _TextButton.MouseButton1Click:Connect(function()
                if type(p105) ~= 'string' then
                    if type(p105) == 'function' then
                        p105()
                    end
                else
                    loadstring(game:HttpGet(p105))()
                end
            end)
        end

        local v108, v109, v110 = ipairs(v102)

        while true do
            local v111

            v110, v111 = v108(v109, v110)

            if v110 == nil then
                break
            end

            v107(v110, v111[1], v111[2])
        end
    end,
})
v90:AddButton({
    Name = 'c00lguis and misc (meu primeiro script do mundo inteiro)',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/IceMael7/NewIceHub/main/Brookhaven'))()

        local _ScreenGui2 = Instance.new('ScreenGui')
        local _Frame3 = Instance.new('Frame')
        local _TextLabel3 = Instance.new('TextLabel')
        local _TextButton2 = Instance.new('TextButton')
        local _TextButton3 = Instance.new('TextButton')
        local _TextButton4 = Instance.new('TextButton')
        local _Frame4 = Instance.new('Frame')

        Instance.new('TextButton')

        _ScreenGui2.Parent = game.CoreGui
        _Frame3.Name = 'main'
        _Frame3.Parent = _ScreenGui2
        _Frame3.BackgroundColor3 = Color3.new(0, 0, 0)
        _Frame3.Position = UDim2.new(0.0203577988, 0, 0.641277611, 0)
        _Frame3.Size = UDim2.new(0, 332, 0, 211)
        _Frame3.Visible = false
        _Frame3.Active = true
        _Frame3.Draggable = true
        _TextLabel3.Name = 'title'
        _TextLabel3.Parent = _Frame3
        _TextLabel3.BackgroundColor3 = Color3.new(1, 0, 1)
        _TextLabel3.Size = UDim2.new(0, 332, 0, 31)
        _TextLabel3.Font = Enum.Font.GothamBold
        _TextLabel3.Text = 'c00lguis & misc by c00lrussian'
        _TextLabel3.TextColor3 = Color3.new(0, 0, 0)
        _TextLabel3.TextSize = 14
        _TextButton2.Name = 'Text'
        _TextButton2.Parent = _Frame3
        _TextButton2.BackgroundColor3 = Color3.new(0.333333, 1, 0)
        _TextButton2.Position = UDim2.new(0.036144577, 0, 0.379146934, 0)
        _TextButton2.Size = UDim2.new(0, 110, 0, 50)
        _TextButton2.Font = Enum.Font.GothamBold
        _TextButton2.Text = 'Oficial c00lgui'
        _TextButton2.TextColor3 = Color3.new(0, 0, 0)
        _TextButton2.TextScaled = true
        _TextButton2.TextSize = 10
        _TextButton2.TextWrapped = true

        _TextButton2.MouseButton1Down:connect(function()
            loadstring(game:GetObjects('rbxassetid://8127297852')[1].Source)()
        end)

        _TextButton3.Name = 'Te'
        _TextButton3.Parent = _Frame3
        _TextButton3.BackgroundColor3 = Color3.new(0.333333, 1, 0)
        _TextButton3.Position = UDim2.new(0.614457846, 0, 0.379146934, 0)
        _TextButton3.Size = UDim2.new(0, 110, 0, 50)
        _TextButton3.Font = Enum.Font.GothamBold
        _TextButton3.Text = 'Infinite Yield FE'
        _TextButton3.TextColor3 = Color3.new(0, 0, 0)
        _TextButton3.TextScaled = true
        _TextButton3.TextSize = 14
        _TextButton3.TextWrapped = true

        _TextButton3.MouseButton1Down:connect(function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
        end)

        _TextButton4.Name = 'close'
        _TextButton4.Parent = _Frame3
        _TextButton4.BackgroundColor3 = Color3.new(1, 0, 0)
        _TextButton4.Position = UDim2.new(0.879518092, 0, 0, 0)
        _TextButton4.Size = UDim2.new(0, 40, 0, 31)
        _TextButton4.Font = Enum.Font.GothamBlack
        _TextButton4.Text = '-'
        _TextButton4.TextColor3 = Color3.new(0, 0, 0)
        _TextButton4.TextScaled = true
        _TextButton4.TextSize = 14
        _TextButton4.TextWrapped = true

        _TextButton4.MouseButton1Down:connect(function()
            _Frame3.Visible = false
            _Frame4.Visible = true
        end)
    end,
})
v90:AddLabel('obrigado indi0ta por avaliar com um 9 o AHub')
v90:AddLabel('Avalie se encontrar algu\u{e9}m chamado Boris no Roblox!')
v1:Init()
