
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()
local v2 = u1
local u3 = u1.MakeWindow(v2, {
    Name = 'Procheat Bid Battles',
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = 'OrionTest',
    IntroText = 'Loading Script...',
})
local u4 = 'Procheat2024'
local u5 = ''
local v6 = u3
local u7 = u3.MakeTab(v6, {
    Name = 'Key System',
    Icon = 'rbxassetid://4483345998',
    PremiumOnly = false,
})
local v8 = u7
local v10 = {
    Name = 'Enter Key',
    Default = '',
    TextDisappear = true,
    Callback = function(p9)
        u5 = p9
    end,
}

u7.AddTextbox(v8, v10)

local v11 = u7
local v12 = {
    Name = 'Submit Key',
    Callback = function()
        if u5 ~= u4 then
            u1:MakeNotification({
                Name = 'Error',
                Content = 'Incorrect key, please try again.',
                Image = 'rbxassetid://4483345998',
                Time = 5,
            })
        else
            u1:MakeNotification({
                Name = 'Success',
                Content = 'Key accepted!',
                Image = 'rbxassetid://4483345998',
                Time = 5,
            })

            u7.Visible = false

            loadMainTabs()
        end
    end,
}

u7.AddButton(v11, v12)

local v13 = u7
local v14 = {
    Name = 'Copy Discord Link',
    Callback = function()
        setclipboard('https://discord.gg/pqukRRneuF')
        u1:MakeNotification({
            Name = 'Discord',
            Content = 'Discord link copied to clipboard!',
            Image = 'rbxassetid://4483345998',
            Time = 5,
        })
    end,
}

u7.AddButton(v13, v14)

function loadMainTabs()
    local v15 = u3:MakeTab({
        Name = 'Main Farm',
        Icon = 'rbxassetid://4483345998',
        PremiumOnly = false,
    })

    v15:AddButton({
        Name = 'Anti Afk',
        Callback = function()
            loadstring(game:HttpGet('https://scriptblox.com/raw/Universal-Script-anti-afk-4567'))()
        end,
    })
    v15:AddButton({
        Name = 'Auto Collect Candy',
        Callback = function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/EfxMM/bid_battlesSc/refs/heads/main/CandyCollector.lua'))()
        end,
    })
end

local v16 = u1

u1.Init(v16)
