
local u1 = loadstring(game:HttpGet('https://cdn.keyguardian.org/library/v1.0.0.lua'))()
local u2 = '75d651844e884248825a2e9c9d2caa5d'
local v3 = {
    publicToken = '518857c9af5e4b9898ca0efda928cb53',
    privateToken = '8708aad94d8a4daf85108156ca708b3c',
    trueData = u2,
    falseData = '0bf550ac3ed44868999aa9013d5db714',
}

u1.Set(v3)

local v4 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local u5 = ''
local v6 = v4:CreateWindow({
    Title = 'Key System',
    SubTitle = 'Exonus',
    TabWidth = 160,
    Size = UDim2.fromOffset(580, 340),
    Acrylic = false,
    Theme = 'Dark',
    MinimizeKey = Enum.KeyCode.LeftControl,
})
local v7 = {
    KeySys = v6:AddTab({
        Title = 'Key System',
        Icon = 'key',
    }),
}

v7.KeySys:AddInput('Input', {
    Title = 'Enter Key',
    Description = 'Enter Key Here',
    Default = '',
    Placeholder = 'Enter key\u{2026}',
    Numeric = false,
    Finished = false,
    Callback = function(p8)
        u5 = p8
    end,
})
v7.KeySys:AddButton({
    Title = 'Check Key',
    Description = 'Enter Key before pressing this button',
    Callback = function()
        local v9 = u1.validateDefaultKey(u5)
        local v10 = u1.validatePremiumKey(u5)

        if v9 ~= u2 then
            if v10 ~= u2 then
                print('Key is invalid')
            else
                print('Premium Key is valid')
                loadstring(game:HttpGet('https://gist.githubusercontent.com/MoonDevRed/3644e31d760347547cacb1eae56dfe8a/raw/b4c7a24b7aa62e062cf807d73925f89ac23ed0c3/loader'))()
            end
        else
            print('Default Key is valid')
            loadstring(game:HttpGet('https://gist.githubusercontent.com/MoonDevRed/3644e31d760347547cacb1eae56dfe8a/raw/b4c7a24b7aa62e062cf807d73925f89ac23ed0c3/loader'))()
        end
    end,
})
v7.KeySys:AddButton({
    Title = 'Get Key',
    Description = 'Get Key here',
    Callback = function()
        setclipboard(u1.getLink())
    end,
})
v7.KeySys:AddButton({
    Title = 'Copy HWID',
    Description = 'Copy your HWID to clipboard',
    Callback = function()
        local v11 = tostring(game:GetService('RbxAnalyticsService'):GetClientId()):gsub('%-', '')

        setclipboard(v11)
        print('HWID copied to clipboard: ' .. v11)
    end,
})
v6:SelectTab(1)
