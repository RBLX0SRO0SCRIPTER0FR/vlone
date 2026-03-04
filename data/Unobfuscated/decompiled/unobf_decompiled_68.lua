
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/ScriptBrv/LibraryOrion/refs/heads/main/LibraryOrion'))()
local v2 = u1:MakeWindow({
    Name = 'Darling Hub |Universal|',
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = 'SystemKeyUniversal',
    IntroEnabled = true,
    IntroText = 'Darling Hub |Universal|',
    IntroIcon = 'rbxassetid://71065081734857',
})

local function u4(p3)
    writefile('Key_Saved1.txt', p3)
end

u1:MakeNotification({
    Name = 'Logged In!',
    Content = 'You are logged in as a player',
    Image = 'rbxassetid://4483345998',
    Time = 5,
})

_G.Key = 'keynostyz'
_G.KeyInput = (function()
    if isfile('Key_Saved1.txt') then
        return readfile('Key_Saved1.txt')
    else
        return nil
    end
end)() or ''

local function u5()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/KojiArchives/DHU/refs/heads/main/DHU.md'))()
end
local function u6()
    u1:MakeNotification({
        Name = 'Correct Key',
        Content = 'You have entered the correct Key!',
        Image = 'rbxassetid://4483345998',
        Time = 5,
    })
end
local function u7()
    u1:MakeNotification({
        Name = 'Incorrect Key',
        Content = 'You have entered an incorrect Key!',
        Image = 'rbxassetid://4483345998',
        Time = 5,
    })
end

if _G.KeyInput ~= _G.Key then
    local v8 = v2:MakeTab({
        Name = 'Key',
        Icon = 'rbxassetid://71897903163299',
        PremiumOnly = false,
    })

    v8:AddTextbox({
        Name = 'Enter Key',
        Default = '',
        TextDisappear = true,
        Callback = function(p9)
            _G.KeyInput = p9
        end,
    })
    v8:AddButton({
        Name = 'Verify Key',
        Callback = function()
            if _G.KeyInput ~= _G.Key then
                u7()
            else
                u4(_G.KeyInput)
                u5()
                u6()
            end
        end,
    })

    local v10 = v2:MakeTab({
        Name = 'Get Key!',
        Icon = 'rbxassetid://71897903163299',
        PremiumOnly = false,
    })
    local u11 = 'https://link-center.net/1316895/key-11'
    local u12 = 'https://youtu.be/7XHT3mZGY8k'

    v10:AddButton({
        Name = 'Key (Link automatically copied)',
        Callback = function()
            setclipboard(u11)
            u1:MakeNotification({
                Name = 'Key Link Copied',
                Content = 'The link to get the Key has been copied to your clipboard!',
                Image = 'rbxassetid://4483345998',
                Time = 5,
            })
        end,
    })
    v10:AddButton({
        Name = 'Get Key',
        Callback = function()
            setclipboard(u11)
            u1:MakeNotification({
                Name = 'Key Link Copied',
                Content = 'The link to get the Key has been copied to your clipboard!',
                Image = 'rbxassetid://4483345998',
                Time = 5,
            })
        end,
    })
    v10:AddLabel('Key tutorial')
    v10:AddButton({
        Name = 'Key Tutorial',
        Callback = function()
            setclipboard(u12)
            u1:MakeNotification({
                Name = 'Tutorial Link Copied',
                Content = 'The tutorial link has been copied to your clipboard!',
                Image = 'rbxassetid://4483345998',
                Time = 5,
            })
        end,
    })
else
    u5()
    u6()
end

local v13 = v2:MakeTab({
    Name = 'Discord',
    Icon = 'rbxassetid://90685941326593',
    PremiumOnly = false,
})

v13:AddLabel('Join the Discord server')
v13:AddButton({
    Name = 'Discord Link',
    Callback = function()
        setclipboard('https://discord.gg/NyhbVzG8qz')
    end,
})
u1:Init()
