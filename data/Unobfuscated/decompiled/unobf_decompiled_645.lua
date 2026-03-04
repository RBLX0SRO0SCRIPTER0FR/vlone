
local u1 = loadstring(game:HttpGet('https://cdn.keyguardian.org/library/v1.0.0.lua'))()
local u2 = '820999fd5953480fbba04e14b33f2943'
local v3 = {
    publicToken = 'aa7d7345648d49759a0d00888772ba23',
    privateToken = 'a15d45bfa1e743d9a76172a943c875a1',
    trueData = u2,
    falseData = 'db0a3325ad144436b16eebc308e105e9',
}

u1.Set(v3)

local v4 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()
local u5 = ''
local v6 = v4:CreateWindow({
    Title = 'Key System',
    SubTitle = 'godorhub',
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
        if u1.validateDefaultKey(u5) ~= u2 then
            print('Key is invalid')
        else
            print('Key is valid')
            loadstring(game:HttpGet('https://raw.githubusercontent.com/alan11ago/Hub/refs/heads/main/ImpHub.lua'))()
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
v6:SelectTab(1)
