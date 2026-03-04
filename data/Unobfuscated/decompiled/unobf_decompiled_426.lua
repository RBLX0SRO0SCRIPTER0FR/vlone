
repeat
    task.wait()
until game:IsLoaded()

local v1 = 'Bunni \u{2744}\u{fe0f}'
local v2 = '7416205265171f0c2036ae801b987f7c'
local u3 = 'https://discord.gg/Y3dx8GQSTh'
local v4 = true
local u5 = 'https://ads.luarmor.net/get_key?for=bunnikey-pOBSpysmJOaR'
local v6 = false
local u7 = ''
local v8 = {
    [134558434771720] = '7416205265171f0c2036ae801b987f7c',
}

makefolder(v1)

local u9 = v1 .. '/Key.txt'
local v10 = script_key

if not v10 then
    if isfile(u9) then
        v10 = readfile(u9) or nil
    else
        v10 = nil
    end
end

script_key = v10

local u11 = loadstring(game:HttpGet('https://raw.githubusercontent.com/i77lhm/Libraries/refs/heads/main/Thugsense/Library.lua'))()
local u12 = loadstring(game:HttpGet('https://sdkAPI-public.luarmor.net/library.lua'))()
local v14 = cloneref or function(p13)
    return p13
end
local u15 = v14(game:GetService('Players'))
local u16 = v14(game:GetService('HttpService'))
local v17 = v14(game:GetService('AssetService'))
local u18 = http_request or request or (syn and syn.request or nil)
local v19 = v17:GetGamePlacesAsync()
local v20 = false

while true do
    local v21 = v19:GetCurrentPage()
    local v22, v23, v24 = ipairs(v21)

    while true do
        local v25

        v24, v25 = v22(v23, v24)

        if v24 == nil then
            break
        end

        local v26 = v8[v25.PlaceId]

        if v26 then
            u12.script_id = v26
            v20 = true

            break
        end
    end

    if v20 or v19.IsFinished then
        break
    end

    v19:AdvanceToNextPageAsync()

    if false then
        break
    end
end

if not v20 then
    u12.script_id = v2
end

local function u30(p27, p28, p29)
    u11:Notification(p27, p28 or 8, p29 or u11.Theme.Accent, {
        'rbxassetid://135757045959142',
        Color3.fromRGB(149, 255, 139),
    })
end
local function u35(p31)
    local v32 = u12.check_key(p31 or script_key)

    if v32 and v32.code == 'KEY_VALID' then
        script_key = p31 or script_key

        writefile(u9, script_key)
        u30('\u{fffd}\u{fffd} Key Valid \u{2014} Loading script...', 5, Color3.fromRGB(149, 255, 139))
        task.wait(0.35)
        pcall(function()
            u11:Unload()
        end)
        u12.load_script()
    elseif v32 and v32.code and v32.code:find('KEY_') then
        u30('\u{fffd}\u{fffd} Key Check Failed: ' .. (({
            KEY_HWID_LOCKED = 'Key linked to a different HWID. Reset using the bot / get a new one.',
            KEY_INCORRECT = 'Key is incorrect.',
            KEY_INVALID = 'Key is invalid.',
            KEY_EXPIRED = 'Key has expired.',
        })[v32.code] or 'Unknown (' .. tostring(v32.code) .. ')'), 8, Color3.fromRGB(255, 120, 120))
    else
        local v33 = v32 and (v32.message or 'Unknown') or 'Unknown'
        local v34 = v32 and v32.code or 'UNKNOWN'

        u15.LocalPlayer:Kick(('Key check failed: %s | Code: %s'):format(v33, v34))
    end
end

if script_key then
    pcall(u35)
end

local v36 = u11:Window({
    Name = v1 .. ' \u{2022} Loader',
    Size = UDim2.new(0, 420, 0, 220),
    FadeSpeed = 0.25,
}):Page({
    Name = 'Key',
    Columns = 1,
    Subtabs = false,
}):Section({
    Name = 'Key System Main',
    Side = 1,
})
local u37 = script_key or ''

v36:Textbox({
    Name = 'Key Entry',
    Placeholder = 'Example: agKhRikQP..',
    Flag = 'KeyEntry',
    Callback = function(p38)
        u37 = tostring(p38 or '')
    end,
})
v36:Button({
    Name = 'Check Key',
    Callback = function()
        if (u37 or '') == '' then
            u30('\u{fffd}\u{fffd}\u{fe0f} Please enter a key first.', 6, Color3.fromRGB(255, 200, 120))
        else
            u35(u37)
        end
    end,
})

if v4 then
    v36:Button({
        Name = 'Get Key',
        Callback = function()
            if setclipboard then
                setclipboard(u5)
                u30('Checkpoint link copied to clipboard.', 10, Color3.fromRGB(149, 200, 255))
            else
                u30('Clipboard not supported by your executor.', 8, Color3.fromRGB(255, 180, 120))
            end
        end,
    })
end
if v6 and u7 ~= '' then
    v36:Button({
        Name = 'Get Key (LootLabs)',
        Callback = function()
            if setclipboard then
                setclipboard(u7)
                u30('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} LootLabs link copied to clipboard.', 10, Color3.fromRGB(149, 200, 255))
            else
                u30('Clipboard not supported by your executor.', 8, Color3.fromRGB(255, 180, 120))
            end
        end,
    })
end

v36:Button({
    Name = 'Join Discord',
    Callback = function()
        if setclipboard then
            setclipboard(u3)
            u30('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Discord invite copied to clipboard.', 10, Color3.fromRGB(149, 200, 255))
        else
            u30('Clipboard not supported by your executor.', 8, Color3.fromRGB(255, 180, 120))
        end
        if u18 then
            pcall(function()
                local v39 = u18
                local v40 = {
                    Url = 'http://127.0.0.1:6463/rpc?v=1',
                    Method = 'POST',
                    Headers = {
                        ['Content-Type'] = 'application/json',
                        origin = 'https://discord.com',
                    },
                    Body = u16:JSONEncode({
                        args = {code = u3},
                        cmd = 'INVITE_BROWSER',
                        nonce = '.',
                    }),
                }

                v39(v40)
            end)
        end
    end,
})
u11:Notification('Bunni Key System Loaded', 5, u11.Theme.Accent, {
    'rbxassetid://135757045959142',
    Color3.fromRGB(149, 255, 139),
})
