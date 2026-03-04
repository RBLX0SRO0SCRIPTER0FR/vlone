
local function u1()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/OhhMyGehlee/juts/main/32'))()
end

local u2 = 'NSHUB/SavedKey.txt'
local _NSHUB = (KeyLibrary or loadstring(game:HttpGet('https://raw.githubusercontent.com/MaGiXxScripter0/keysystemv2api/master/setup_obf.lua'))()).new('NSHUB')

AuthType = 'clientid'

local u4 = loadstring(game:HttpGet('https://raw.githubusercontent.com/hen56s2/qweqwe/main/123'))()
local v5 = u4
local v6 = {
    Main = u4.CreateWindow(v5, {
        Title = 'NS HUB | KEY SYSTEM',
        SubTitle = '',
        TabWidth = 30,
        Size = UDim2.fromOffset(255, 233),
        Acrylic = false,
        Theme = 'Darker',
        MinimizeKey = Enum.KeyCode.F15,
    }):AddTab({
        Title = '',
        Icon = 'rbxassetid://17542643869',
    }),
}

local function u8(p7)
    u4:Notify({
        Title = '',
        Content = p7,
        Duration = 5,
    })
end
local function u10(p9)
    if p9 then
        if _NSHUB:verifyKey(p9) then
            if writefile then
                writefile(u2, p9)
            end

            u8('Valid Key!')
            wait(1)
            u1()
            print('\u{fffd}\u{fffd} Valid Key')

            return true
        end

        u8('Invalid Key!')
        print('\u{fffd}\u{fffd} Invalid Key')
    end
end

if readfile and writefile then
    local _, v11 = pcall(function()
        if isfile(u2) == true then
            u8('Checking Saved Key...')

            if u10((readfile(u2))) then
                print('\u{fffd}\u{fffd} Save Key')
            else
                u8('Get New Key Or Buy Premium')
                print('\u{fffd}\u{fffd} Save Key')
                delfile(u2)
            end
        end
    end)

    if v11 then
        u8('Failed To Check Saved Key')
        warn(v11)
    end
end

v6.Main:AddInput('Input', {
    Title = '',
    Default = '',
    Placeholder = 'PUT YOUR KEY',
    Numeric = false,
    Finished = false,
    Callback = function(p12)
        keyTextbox = p12
    end,
})
v6.Main:AddButton({
    Title = 'CHECK KEY',
    Description = '',
    Callback = function()
        u10(keyTextbox)
    end,
})
v6.Main:AddButton({
    Title = 'GET KEY',
    Description = '',
    Callback = function()
        _NSHUB:copyGetKeyURL()
        u8(_NSHUB:getKeyURL())
    end,
})
