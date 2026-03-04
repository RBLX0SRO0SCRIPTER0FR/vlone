
local u1 = cloneref(game:GetService('HttpService'))
local u2 = loadstring(game:HttpGet('https://sdkapi-public.luarmor.net/library.lua'))()
local v3 = {
    [131716211654599] = '2f39c003f341051c442e32c6cdc0e2df',
    [16732694052] = '2f39c003f341051c442e32c6cdc0e2df',
    [76558904092080] = '3308da3a318482deddba01eda310a412',
    [129009554587176] = '3308da3a318482deddba01eda310a412',
}

if not isfolder('Blackhub') then
    makefolder('Blackhub')
end
if not isfolder('Blackhub/Key') then
    makefolder('Blackhub/Key')
end
if not isfile('Blackhub/Key/SavedKey.json') then
    writefile('Blackhub/Key/SavedKey.json', u1:JSONEncode({
        Key = '',
    }))
end

local v4 = v3[game.PlaceId]

if v4 then
    u2.script_id = v4
end

local function u6(p5)
    return u2.check_key(p5)
end

local v7, v8 = pcall(function()
    return u1:JSONDecode(readfile('Blackhub/Key/SavedKey.json'))
end)

if v7 and (v8 and (v8.Key and v8.Key ~= '')) then
    local _Key = v8.Key

    if u6(_Key).code == 'KEY_VALID' then
        script_key = _Key

        return u2.load_script()
    end
end

local u10 = loadstring(game:HttpGet('https://raw.githubusercontent.com/deividcomsono/Obsidian/main/Library.lua'))()
local _ = u10.Options
local _ = u10.Toggles

u10.ForceCheckbox = false
u10.ShowToggleFrameInKeybinds = true

local v11 = u10
local _Information = ({
    Main = u10.CreateWindow(v11, {
        Title = 'Blackhub',
        Icon = 72943447238713,
        NotifySide = 'Right',
        ShowCustomCursor = false,
    }):AddTab('Main'),
}).Main:AddLeftGroupbox('Information')

_Information:AddLabel('Key System:')
_Information:AddLabel('You can choose any of the links below to get the key\nAlternatively, you can join my discord server to buy a permanent key \ndiscord.gg/blackhub', true)
_Information:AddButton({
    Text = 'Copy Discord Invite \ndiscord.gg/blackhub',
    Func = function()
        setclipboard('https://discord.gg/blackhub')
    end,
    DoubleClick = false,
    Tooltip = 'Please join',
    Disabled = false,
    Visible = true,
    Risky = false,
})
_Information:AddButton({
    Text = 'Copy Key Link (Lootlabs 24h)  \nRecommended',
    Func = function()
        setclipboard('https://ads.luarmor.net/get_key?for=Blackhub-BXnxVNzSsIpq')
    end,
    DoubleClick = false,
    Tooltip = 'Please join',
    Disabled = false,
    Visible = true,
    Risky = false,
})
_Information:AddButton({
    Text = 'Copy Key Link (Linkvertise 12h)',
    Func = function()
        setclipboard('https://ads.luarmor.net/get_key?for=Linkvertise_-vgxOIRsxKrjP')
    end,
    DoubleClick = false,
    Tooltip = 'Please join',
    Disabled = false,
    Visible = true,
    Risky = false,
})
_Information:AddInput('KeyInput', {
    Default = nil,
    Numeric = false,
    Finished = false,
    ClearTextOnFocus = true,
    Text = 'Input your key',
    Tooltip = 'Input your key here',
    Placeholder = 'nil',
    Callback = function(p13)
        if p13 == '' then
            u10:Notify('Invalid Input', 4)
        elseif u6(p13).code ~= 'KEY_VALID' then
            u10:Notify('Invalid Key', 4)
        else
            u10:Notify('Valid Key', 4)

            script_key = p13

            local v14 = u1

            writefile('Blackhub/Key/SavedKey.json', v14:JSONEncode({Key = p13}))
            u10:Unload()
            u2.load_script()
        end
    end,
})
