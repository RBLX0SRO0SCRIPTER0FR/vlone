
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/discord'))()
local v2 = u1
local v3 = u1.Window(v2, 'CloudHub Script (DO NOT CLICK X to minimize, click on the image)')
local _GAMESCRIPTS = v3:Server('GAME SCRIPTS', 'rbxassetid://121147616550665')
local _Home = _GAMESCRIPTS:Channel('Home')

_Home:Label('Welcome to Cloudhub Script', true)
_Home:Label('BUG FOUND: To minimize this GUI, press the christmas image', true)
_Home:Label('Made By Cloud', true)
_Home:Label('NOTE: Some scripts may not work', true)
_Home:Label('Created - March 4, 2025', true)
_Home:Label('Last Updated - March 6', true)
_Home:Button('Discord Server (Click to copy)', function()
    setclipboard('https://discord.gg/HWwfWeEVnW')
    u1:Notification('Notification', 'Text copied to clipboard!', 'Okay!')
end)
_GAMESCRIPTS:Channel('Script Hubs'):Button('ScriptHub', function()
    u1:Notification('Notification', 'ScriptHub Script executed!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/scripthubekitten/SCRIPTHUBV3/main/SCRIPTHUBV3', true))()
end)
_GAMESCRIPTS:Channel('99 Nights At The Forest'):Button('H4xScripts (BEST)', function()
    u1:Notification('Notification', 'Script Executed!!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/H4xScripts/Loader/refs/heads/main/loader.lua', true))()
end)

local _BloxFruits = _GAMESCRIPTS:Channel('Blox Fruits')

_BloxFruits:Button('W-Azure', function()
    u1:Notification('Notification', 'W-Azure executed!', 'Okay!')

    getgenv().Team = 'Pirates'
    getgenv().FixCrash = false
    getgenv().FixCrash2 = false

    loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/3b2169cf53bc6104dabe8e19562e5cc2.lua'))()
end)
_BloxFruits:Button('Redz Hub', function()
    u1:Notification('Notification', 'Executed!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/realredz/BloxFruits/refs/heads/main/Source.lua'))()
end)
_BloxFruits:Button('HoHo Hub (Key)', function()
    u1:Notification('Notification', 'Executed!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/acsu123/HOHO_H/main/Loading_UI'))()
end)

local _Fisch = _GAMESCRIPTS:Channel('Fisch')

_Fisch:Button('Zenith Hub', function()
    u1:Notification('Notification', 'Executed!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Efe0626/ZenithHub/refs/heads/main/Loader'))()
end)
_Fisch:Button('Native Script', function()
    u1:Notification('Notification', 'Executed!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Native-lab/Native/main/loader.lua'))()
end)
_Fisch:Button('Ronix Hub', function()
    u1:Notification('Notification', 'Executed!', 'Okay!')
    loadstring(game:HttpGet('https://api.luarmor.net/files/v3/loaders/1255807d4f3b118b6636cfd3d386d8b8.lua'))()
end)

local _BlueLockRivals = _GAMESCRIPTS:Channel('Blue Lock Rivals')

_BlueLockRivals:Button('Tbao Hub', function()
    u1:Notification('Notification', 'Executed!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/tbao143/game/refs/heads/main/TbaoHubBlueLockRivals'))()
end)
_BlueLockRivals:Button('Infinite Stamina', function()
    u1:Notification('Notification', 'Executed!', 'Okay!')

    local v9 = {
        0 / 0,
    }

    game:GetService('ReplicatedStorage'):WaitForChild('Packages'):WaitForChild('Knit'):WaitForChild('Services'):WaitForChild('StaminaService'):WaitForChild('RE'):WaitForChild('DecreaseStamina'):FireServer(unpack(v9))
end)
_BlueLockRivals:Button('Auto farm script', function()
    u1:Notification('Notification', 'Executed!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/OhhMyGehlee/fo/refs/heads/main/ot'))()
end)

local _DoomspireBrickbattle = _GAMESCRIPTS:Channel('Doomspire Brickbattle')

_DoomspireBrickbattle:Button('Auto Kill On', function()
    u1:Notification('Notification', 'Executed!', 'Okay!')

    getgenv().BatusMadeThisShit = true

    loadstring(game:HttpGet('https://raw.githubusercontent.com/juywvm/-Roblox-Projects-/main/Doomspire%20Brickbattle/autofarm_kills.lua'))()
end)
_DoomspireBrickbattle:Seperator()
_DoomspireBrickbattle:Button('Auto Kill Off', function()
    u1:Notification('Notification', 'Executed!', 'Okay!')

    getgenv().BatusMadeThisShit = false
end)

local _MurderMystery2 = _GAMESCRIPTS:Channel('Murder Mystery 2')

_MurderMystery2:Label('Theres only one MM2 script because of the steal scripts', true)
_MurderMystery2:Button('Yarmh Hub (BEST)', function()
    u1:Notification('Notification', 'Script Executed!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Joystickplays/psychic-octo-invention/main/yarhm.lua', false))()
end)

local _DeadRails = _GAMESCRIPTS:Channel('Dead Rails')

_DeadRails:Button('Speed Hub X', function()
    u1:Notification('Notification', 'Executed!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/AhmadV99/Speed-Hub-X/main/Speed%20Hub%20X.lua', true))()
end)
_DeadRails:Button('Spider X Hub', function()
    u1:Notification('Notification', 'Executed!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/SpiderScriptRB/Dead-Rails-SpiderXHub-Script/refs/heads/main/SpiderXHub%202.0.txt'))()
end)
_DeadRails:Button('Auto Farm Bond', function()
    u1:Notification('Notification', 'Executed!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Emplic/deathrails/refs/heads/main/bond'))()
end)
_GAMESCRIPTS:Channel('Driving Empire'):Button('Driving Empire Script', function()
    u1:Notification('Notification', 'Script Executed!', 'Okay!')
    loadstring(request({
        Url = 'https://seere.vip/cracks/midnightracinghub.lua',
    }).Body)()
end)
_GAMESCRIPTS:Channel('Anime Adventures'):Button('Imp Hub', function()
    u1:Notification('Notification', 'Script Executed!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/alan11ago/Hub/refs/heads/main/ImpHub.lua'))()
end)
_GAMESCRIPTS:Channel('Prison Life'):Button('Tbao Hub', function()
    u1:Notification('Notification', 'Script Executed!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/tbao143/thaibao/main/TbaohubPrisonLife'))()
end)
_GAMESCRIPTS:Channel('Murderers Vs Sheriffs Duels'):Button('OP MVSD SCRIPT (Recommended)', function()
    u1:Notification('Notification', 'Script Executed!', 'Okay!')
    loadstring(game:HttpGet('https://pastebin.com/raw/4MvbLUwi'))()
end)
_GAMESCRIPTS:Channel('Zombie Attack'):Button('Zombie Attack', function()
    u1:Notification('Notification', 'Script Executed!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/dqtixz/Zombie-Attack-Remake/main/Projeto%20LKA'))()
end)

local _MISC = v3:Server('MISC', 'rbxassetid://137710625866363')

_MISC:Channel('Player'):Textbox('Walkspeed', 'Type here!', false, function(p14)
    local v15 = tonumber(p14)

    if v15 and 0 < v15 then
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = v15

        u1:Notification('Success', 'Walkspeed set to: ' .. v15, 'Okay!')
    else
        u1:Notification('Error', 'Invalid input. Please enter a positive number.', 'Okay!')
    end
end)
_MISC:Channel('Admin'):Button('Ghost Hub', function()
    u1:Notification('Notification', 'Script Loaded!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/GhostPlayer352/Test4/main/GhostHub'))()
end)

local _Universal = _MISC:Channel('Universal')

_Universal:Button('Mobile Keyboard', function()
    u1:Notification('Notification', 'Script Executed!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/advxzivhsjjdhxhsidifvsh/mobkeyboard/main/main.txt', true))()
end)
_Universal:Button('FLY GUI', function()
    u1:Notification('Notification', 'Executed!', 'Okay!')
    loadstring(game:HttpGet('https://pastebin.com/raw/ZxLiHtYN'))()
end)
_Universal:Button('Hitbox Expander', function()
    u1:Notification('Notification', 'Executed!', 'Okay!')
    loadstring(game:HttpGet('https://pastebin.com/raw/R6ttafTG'))()
end)
_Universal:Button('Noclip Script', function()
    u1:Notification('Notification', 'Script Loaded!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/MaksBloxX/NoClipScript/refs/heads/main/NoClip%20Roblox'))()
end)
_Universal:Button('Walkspeed Script', function()
    u1:Notification('Notification', 'Script Loaded!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/Prexry/Fenx-X/main/speed.lua'))()
end)

local _Trolling = _MISC:Channel('Trolling')

_Trolling:Label('The game must have collision on for the flings to work', true)
_Trolling:Button('Hug People Script (Annoying)', function()
    u1:Notification('Notification', 'Executed!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/JSFKGBASDJKHIOAFHDGHIUODSGBJKLFGDKSB/fe/refs/heads/main/FEHUGG'))()
end)
_Trolling:Button('(OP) Punch Fling Script', function()
    u1:Notification('Notification', 'Script Loaded!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/fedoratums/Base-Script/Base-Script/fedoratum punch fling', true))()
end)
_Trolling:Button('Touch Fling Script', function()
    u1:Notification('Notification', 'Executed!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/0Ben1/fe./main/Fling%20GUI'))()
end)
_Trolling:Button('Infinite Yield', function()
    u1:Notification('Notification', 'Executed!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
end)
_Trolling:Button('(OP) Fling All (Need Collision)', function()
    u1:Notification('Notification', 'Script Loaded!', 'Okay!')
    loadstring(game:HttpGet('https://pastebin.com/raw/zqyDSUWX'))()
end)
_Trolling:Button('Chat Bypass', function()
    u1:Notification('Notification', 'Script Loaded!', 'Okay!')
    loadstring(game:HttpGet('https://pastes.io/raw/lstrrfipqq'))()
end)
_Trolling:Button('FE trolling GUI', function()
    u1:Notification('Notification', 'Script Loaded!', 'Okay!')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/yofriendfromschool1/Sky-Hub/main/FE%20Trolling%20GUI.luau'))()
end)
