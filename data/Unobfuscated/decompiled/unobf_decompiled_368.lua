
local u1 = loadstring(game:HttpGetAsync('https://raw.githubusercontent.com/vsqzz/hub/refs/heads/main/hub.lua'))()
local v2 = u1
local v4 = {
    Title = 'Vanity',
    Logo = 'rbxassetid://7734056411',
    KeySystem = true,
    KeySystemInfo = {
        Title = '- Key System - \n Click on get key and paste it in your browser',
        OnGetKey = function()
            return setclipboard('https://link-target.net/1196462/vanityxo-key')
        end,
        OnLogin = function(p3)
            if p3 == 'VANITYISBACK2' then
                wait(0.1)

                return true
            else
                wait()

                return false
            end
        end,
    },
}
local u5 = u1.CreateWindow(v2, v4)
local v6 = u5
local _Notify = u5.Notify
local v8 = {
    Title = 'Notification',
}
local v9 = u1

v8.Description = 'Vanity Loaded!\n' .. u1.HightlightSource(v9, 'Make sure to join our DISCORD!')
v8.Duration = 10

_Notify(v6, v8)

local v10 = u5
local v11 = u5.AddTab(v10, {
    Title = 'Main',
    Icon = 'home',
})

u1.Theme:Default()
v11:AddBlock('Home Page')
v11:AddParagraph({
    Title = 'Support?',
    Description = "If you've got any issues with the scripthub or scripts individually\nJoin the discord and let us know!\n[link]: https://discord.gg/qqsYkSDnG7",
})
v11:AddParagraph({
    Title = 'Credits',
    Description = 'Creator:\n Kai - 7soc_ (discord)',
})

local v12 = u5
local v13 = u5.AddTab(v12, {
    Title = 'Scripts',
    Icon = 'verified',
})

v13:AddButton({
    Title = 'PROJECT MONSTER',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ExploiterGuy/Aqua-Hub/refs/heads/main/Project%20Monster.txt'))()
    end,
})
v13:AddButton({
    Title = 'UPD 100 Player Slippery Stairs',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ExploiterGuy/Aqua-Hub/refs/heads/main/100%20Players%20Slippery%20Stair.txt'))()
    end,
})
v13:AddButton({
    Title = 'KJ Dropkick Battlegrounds',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ExploiterGuy/Aqua-Hub/refs/heads/main/KJ%20Dropkick%20Battlegrounds.txt'))()
    end,
})
v13:AddButton({
    Title = 'Ground War',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/CasperFlyModz/discord.gg-rips/refs/heads/main/GroundWar.lua'))()
    end,
})
v13:AddButton({
    Title = 'Build A Boat For Treasure',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/7CE00gFz'))()
    end,
})
v13:AddButton({
    Title = 'Fisch',
    Callback = function()
        loadstring(game:HttpGet('https://github.com/Synergy-Networks/products/raw/main/Pulse/loader.lua', true))()
    end,
})
v13:AddButton({
    Title = 'UPDATE No Scope Arcade',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ExploiterGuy/Aqua-Hub/refs/heads/main/No-Scope%20Arcade.txt'))()
    end,
})
v13:AddButton({
    Title = 'House Party Tycoon',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ExploiterGuy/Aqua-Hub/refs/heads/main/House%20Party%20Tycoon.txt'))()
    end,
})
v13:AddButton({
    Title = 'Brainrot IQ Test',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ExploiterGuy/Aqua-Hub/refs/heads/main/Brainrot%20IQ%20Test.txt'))()
    end,
})
v13:AddButton({
    Title = 'City RNG Tycoon UPDATE 4',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/alyssagithub/Scripts/refs/heads/main/FrostByte/Initiate.lua'))()
    end,
})
v13:AddButton({
    Title = 'Dandys World ALPHA',
    Callback = function()
        loadstring(game:HttpGet('https://pastebin.com/raw/H3u62n7D'))()
    end,
})
v13:AddButton({
    Title = 'Jujutsu Odyssey',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/OhhMyGehlee/Od/refs/heads/main/d'))()
    end,
})
v13:AddButton({
    Title = 'BETA Anime Advance',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/OhhMyGehlee/ad/refs/heads/main/vance'))()
    end,
})
v13:AddButton({
    Title = ' Verse Piece',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/OhhMyGehlee/pi/refs/heads/main/ie'))()
    end,
})
v13:AddButton({
    Title = 'EXILED WIZARD',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/CupPink/scripts/main/freemium.lua'))()
    end,
})
v13:AddButton({
    Title = 'fight in a school',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/notjohnnylol/Ayana/refs/heads/main/fightinaschool'))()
    end,
})
v13:AddButton({
    Title = 'Find The Squid Game',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Thebestofhack123/2.0/refs/heads/main/Find%20the%20SquidGame'))()
    end,
})
v13:AddButton({
    Title = 'UPD 27 Anime Strike Simulator',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/DellOptiplexFan/roblox-scripts/refs/heads/main/animestrike.lua'))()
    end,
})
v13:AddButton({
    Title = 'VOID Ability Wars',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Chavels123/Loader/refs/heads/main/loader.lua'))()
    end,
})
v13:AddButton({
    Title = 'PLAY OR DIE',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ExploiterGuy/Aqua-Hub/refs/heads/main/PLAY%20OR%20DIE.txt'))()
    end,
})
v13:AddButton({
    Title = 'DUELS Murderers VS Sheriffs',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ExploiterGuy/Aqua-Hub/refs/heads/main/%5BDUELS%5D%20Murderers%20VS%20Sherrifs.txt'))()
    end,
})

local v14 = u5
local v15 = u5.AddTab(v14, {
    Title = 'Scripts 2',
    Icon = 'verified',
})

v15:AddButton({
    Title = 'Sushi Shop Simulator',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ExploiterGuy/Aqua-Hub/refs/heads/main/Sushi%20Shop%20Simulator.txt'))()
    end,
})
v15:AddButton({
    Title = 'Squid Game with GUNS',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ExploiterGuy/Aqua-Hub/refs/heads/main/Squid%20Games%20With%20GUNS.txt'))()
    end,
})
v15:AddButton({
    Title = 'STEAL CANDY FROM BABIES TYCOON',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ExploiterGuy/Aqua-Hub/refs/heads/main/Squid%20Games%20With%20GUNS.txt'))()
    end,
})
v15:AddButton({
    Title = '1 block per click',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ExploiterGuy/Aqua-Hub/refs/heads/main/%2B1%20Block%20Per%20Click.txt'))()
    end,
})

local v16 = u5
local v17 = u5.AddTab(v16, {
    Title = 'Universal',
    Icon = 'triangle',
})

v17:AddButton({
    Title = 'Hug People Tool YOU HAVE TO BE R6',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/ExploitFin/Animations/refs/heads/main/Hug%20Tool'))()
    end,
})
v17:AddButton({
    Title = 'Universal Aimbot & ESP',
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/FacilityHUB/Facility-Key/refs/heads/main/Aimbot%20Universal%20Beta%20v1.0.0.0c'))()
    end,
})

local v18 = u5
local v19 = u5.AddTab(v18, {
    Title = 'Settings',
    Icon = 'settings',
})

v19:AddBlock('Settings Page')
v19:AddBlock('local')
v19:AddToggle({
    Title = 'Performance Mode',
    Default = false,
    Callback = function(p20)
        u1.PerformanceMode = p20
    end,
})
v19:AddButton({
    Title = 'Destroy UI',
    Callback = function()
        u5:Destroy()
    end,
})
v19:AddBlock('UI')
v19:AddDropdown({
    Title = 'Theme Selector',
    Values = {
        'Houston',
        'Matcha',
        'Discord',
        'Default',
        'Catppuccin',
        'Neverlose',
        'Dark',
        'Light',
    },
    Default = 'Default',
    Multi = false,
    Callback = function(p21)
        if p21 == 'Houston' then
            u1.Theme:Houston()
        elseif p21 == 'Matcha' then
            u1.Theme:Matcha()
        elseif p21 == 'Discord' then
            u1.Theme:Discord()
        elseif p21 == 'Default' then
            u1.Theme:Default()
        elseif p21 == 'Catppuccin' then
            u1.Theme:Catppuccin()
        elseif p21 == 'Neverlose' then
            u1.Theme:Neverlose()
        elseif p21 == 'Dark' then
            u1.Theme:Dark()
        elseif p21 == 'Light' then
            u1.Theme:Light()
        end
    end,
})
