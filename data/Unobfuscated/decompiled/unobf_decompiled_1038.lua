
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/thanhdat4461/OrionMoblie/main/source'))()
local _ = game.Players.LocalPlayer
local v2 = u1:MakeWindow({
    Name = 'Key System',
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = 'OrionKeySystem',
    IntroEnabled = true,
    IntroText = 'Key System',
})
local _LocalPlayer = game.Players.LocalPlayer
local v5 = (function(p4)
    return table.find({1393073629}, p4) and 'Owner' or (table.find({}, p4) and 'Admin' or (table.find({
        4332704603,
        520439517,
        1950897939,
        3092540086,
        2027731315,
        1316676007,
    }, p4) and 'Premium' or 'Member'))
end)(_LocalPlayer.UserId)
local v6 = 'Role:'
local v7

if v5 == 'Owner' then
    v7 = v6 .. 'Owner'
elseif v5 == 'Admin' then
    v7 = v6 .. 'Admin'
elseif v5 == 'Premium' then
    v7 = v6 .. 'Premium'

    loadstring(game:HttpGet('https://gist.githubusercontent.com/Dragon5819/24fa1211f46fa7bb5c8bcb1f95cbd00b/raw/0737200171d899c5bf29b44e91481054c4bc1b89/JustAScript'))()
else
    v7 = v6 .. 'Member'
end

u1:MakeNotification({
    Name = 'Logged in',
    Content = 'You are logged in as ' .. _LocalPlayer.Name,
    Image = 'rbxassetid://14445132214',
    Time = 10,
})
u1:MakeNotification({
    Name = 'Role Notification',
    Content = v7,
    Image = 'rbxassetid://14590929928',
    Time = 10,
})

function MakeScript()
    loadstring(game:HttpGet('https://gist.githubusercontent.com/Dragon5819/24fa1211f46fa7bb5c8bcb1f95cbd00b/raw/b25121349b96027bbc178ad289d6ac36dfde3fb6/JustAScript'))()
end

_G.Key = 'H1QIG8X3FP9vt9axHrWjy0EeN13Dhln4'
_G.KeyInput = 'string'

function CorrectKeyNotification()
    u1:MakeNotification({
        Name = 'Correct Key!',
        Content = 'You have entered the correct key!',
        Imagine = 'rbxassetid://14445221506',
        Time = 15,
    })
end
function IncorrectKeyNotification()
    u1:MakeNotification({
        Name = 'Incorrect Key!',
        Content = 'You have entered the incorrect key!',
        Imagine = 'rbxassetid://14445221506',
        Time = 10,
    })
end

local v8 = v2:MakeTab({
    Name = 'Key',
    Icon = 'rbxassetid://14445221506',
    PremiumOnly = false,
})

v8:AddTextbox({
    Name = 'Enter key',
    Default = '',
    TextDisappear = true,
    Callback = function(p9)
        _G.KeyInput = p9
    end,
})
v8:AddButton({
    Name = 'Check Key',
    Callback = function()
        if _G.KeyInput ~= _G.Key then
            IncorrectKeyNotification()
        else
            wait(1)
            CorrectKeyNotification()
            MakeScript()
        end
    end,
})
v8:AddButton({
    Name = 'Get Key',
    Callback = function()
        setclipboard('https://direct-link.net/989756/the-main-key')
        u1:MakeNotification({
            Name = 'Copied to clipboard',
            Content = 'Paste it on browser',
            Imagine = 'rbxassetid://14445221506',
            Time = 5,
        })
    end,
})

local v10 = v2:MakeTab({
    Name = 'Premium User',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v10:AddParagraph('List of the premium user:', ' ')
v10:AddParagraph('1.LeoMiracle', 'roblox user:maybenot205')
v10:AddParagraph('2.game_bit', 'roblox user:covenrial1432')
v10:AddParagraph('3.muscat', 'roblox user:Noobnot2oO1hadfk')
v10:AddParagraph('4.Death', 'roblox user:NJNNHHHGJC')
v10:AddParagraph('5.Stray cat', 'roblox user:5666cheater9995')
v10:AddParagraph('6.estvn_', 'roblox user:Esteban201x')

local v11 = v2:MakeTab({
    Name = 'Credits',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})

v11:AddParagraph('Credits to Dragon5819', 'Credits to Dragon5819 who made the key system')
v11:AddParagraph('Credits to Hosvile', 'Credits to Hosvile who made the auto parry script')
