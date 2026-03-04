
local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/deividcomsono/Obsidian/refs/heads/main/Library.lua'))()
local v2 = u1
local v3 = u1.CreateWindow(v2, {
    Title = 'SkidHub Key System',
    Footer = 'v1.0.0',
    ToggleKeybind = Enum.KeyCode.RightControl,
    Center = true,
    AutoShow = true,
    Resizable = false,
    Size = UDim2.fromOffset(700, 500),
})
local _HttpService = game:GetService('HttpService')
local u5 = 'https://pastebin.com/raw/BPX5sk5P'
local u6 = 'https://discord.gg/TDhHDR24eC'
local u7 = 'https://workink.net/23f6/9z8jhpsg'
local u8 = 'key.md'
local u9 = 'https://work.ink/_api/v2/token/isValid/'

local function u14(p10)
    local u11 = syn and syn.request or request or (http and http.request or http_request)

    if u11 then
        local v12, v13 = pcall(function()
            return u11({
                Url = p10,
                Method = 'GET',
            })
        end)

        if v12 and v13 then
            if type(v13) ~= 'table' then
                if type(v13) ~= 'string' then
                    return false
                else
                    return true, v13
                end
            else
                return true, v13.Body or (v13.body or v13.Response)
            end
        else
            return false
        end
    else
        return false
    end
end
local function u17(p15, p16)
    if writefile then
        pcall(function()
            writefile(p15, p16)
        end)
    end
end
local function u23(p18)
    if p18 and p18 ~= '' then
        local v19, u20 = u14(u9 .. tostring(p18))

        if v19 then
            local v21, v22 = pcall(function()
                return _HttpService:JSONDecode(u20)
            end)

            if v21 and v22 then
                return v22.valid == true or v22.valid == 'true'
            else
                return false
            end
        else
            return false
        end
    else
        return false
    end
end

local _KeySystem = v3:AddKeyTab('Key System')
local _Info = v3:AddTab('Info', 'info')
local _UI = v3:AddTab('UI', 'settings')

_KeySystem:AddLabel({
    Text = 'Enter your Key below.',
    DoesWrap = true,
    Size = 32,
})

local function v30(_, p27)
    if p27 and p27 ~= '' then
        u1:Notify('Checking key...', 1)
        task.spawn(function()
            if u23(p27) then
                u17(u8, p27)
                u1:Notify('Valid Key Fetching Loader...', 3)
                task.wait(0.3)

                local v28, u29 = u14(u5)

                if v28 and u29 then
                    pcall(function()
                        loadstring(u29)()
                    end)
                end
            else
                u1:Notify('Invalid Key', 5)
            end
        end)
    else
        u1:Notify('Please enter a key.', 5)
    end
end

_KeySystem:AddKeyBox((function(p31)
    if readfile then
        local v32, v33 = pcall(function()
            return readfile(p31)
        end)

        if v32 then
            return v33
        end
    end
end)(u8) or 'EnterKeyHere', v30)
_KeySystem:AddLabel({
    Text = "\nDon't have the key? Go to the <font color='rgb(0, 195, 255)'>Info</font> Tab!",
    DoesWrap = true,
    Size = 16,
})

local _HowToGetKey = _Info:AddLeftGroupbox('How To Get Key', 'key')

_HowToGetKey:AddLabel({
    Text = [[You need a valid key from <font color='rgb(0,255,0)'>work.ink</font> to use this script.

Steps:
1. Click the button below.
2. Complete the work.ink tasks.
3. Copy your key.
4. Paste it into the Key Tab.
5. Done!]],
    DoesWrap = true,
})
_HowToGetKey:AddButton({
    Text = "<font color='rgb(0, 255, 0)'>Get Key (work.ink)</font>",
    Func = function()
        if setclipboard then
            pcall(function()
                setclipboard(u7)
            end)
        end

        u1:Notify('Key link copied to clipboard!', 5)
    end,
})

local _Help = _Info:AddRightGroupbox('Help', 'info')

_Help:AddLabel({
    Text = 'If you need help or your key is not working, join our Discord.',
    DoesWrap = true,
})
_Help:AddButton({
    Text = 'Copy Discord Link',
    Func = function()
        if setclipboard then
            pcall(function()
                setclipboard(u6)
            end)
        end

        u1:Notify('Discord link copied!', 5)
    end,
})

local _Menu = _UI:AddLeftGroupbox('Menu', 'settings')

_Menu:AddLabel('Menu Bind'):AddKeyPicker('MyKeybind', {
    Default = 'MB2',
    Text = 'Menu Bind',
    Mode = 'Toggle',
    SyncToggleState = false,
    Callback = function()
        u1:Unload()
    end,
})
_Menu:AddButton({
    Text = 'Unload Ui',
    Func = function()
        u1:Unload()
    end,
})
