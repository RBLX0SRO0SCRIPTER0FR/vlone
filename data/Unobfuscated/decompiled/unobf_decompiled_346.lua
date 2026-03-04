
local u1 = '5651'
local u2 = '74a5a246-3571-42ac-8a44-fc392279aa50'
local u3 = true
local u14 = (function()
    if syn and syn.request then
        return function(p4)
            return syn.request({
                Url = p4,
                Method = 'GET',
            }).Body
        end
    end
    if http and http.request then
        return function(p5)
            return http.request({
                Url = p5,
                Method = 'GET',
            }).Body
        end
    end
    if request then
        return function(p6)
            return request({
                Url = p6,
                Method = 'GET',
            }).Body
        end
    end
    if http_request then
        return function(p7)
            return http_request({
                Url = p7,
                Method = 'GET',
            }).Body
        end
    end

    local u8 = getrawmetatable(game)

    if not u8 then
        return function(p9)
            return game:HttpGet(p9)
        end
    end

    local ___namecall = u8.__namecall

    return function(p11)
        local u12 = nil

        u8.__namecall = newcclosure(function(p13, ...)
            if getnamecallmethod() ~= 'HttpGet' then
                return ___namecall(p13, ...)
            end

            u12 = ___namecall(p13, p11)

            return u12
        end)

        game:HttpGet(p11)

        u8.__namecall = ___namecall

        return u12
    end
end)()
local _HttpService = game:GetService('HttpService')
local _LocalPlayer = game:GetService('Players').LocalPlayer
local u17 = false
local u18 = setclipboard or toclipboard
local u19 = request or http_request
local _char = string.char
local u21 = tostring
local _sub = string.sub
local _time = os.time
local _random = math.random
local _floor = math.floor
local u26 = gethwid or function()
    return _LocalPlayer.UserId
end

local function u28(p27)
    game:GetService('StarterGui'):SetCore('ChatMakeSystemMessage', {Text = p27})
end
local function u30(p29)
    return _HttpService:JSONEncode(p29)
end
local function u32(p31)
    return _HttpService:JSONDecode(p31)
end

local v33 = 'https://api.platoboost.app'
local v34 = u19({
    Url = v33 .. '/public/connectivity',
    Method = 'GET',
})
local u35 = v34.StatusCode ~= 200 and v34.StatusCode ~= 429 and 'https://api.platoboost.net' or v33
local u36 = ''
local u37 = 0

local function u42()
    if u37 + 600 >= _time() then
        return true, u36
    end

    local v38 = u19
    local v39 = {
        Url = u35 .. '/public/start',
        Method = 'POST',
        Body = u30({
            service = u1,
            identifier = u26(),
        }),
        Headers = {
            ['Content-Type'] = 'application/json',
        },
    }
    local v40 = v38(v39)

    if v40.StatusCode ~= 200 then
        if v40.StatusCode ~= 429 then
            u28('Failed to cache link.')
        else
            u28('Rate limited, wait 20 seconds.')
        end
    else
        local v41 = u32(v40.Body)

        if v41.success then
            u36 = v41.data.url
            u37 = _time()

            return true, u36
        end

        u28(v41.message)
    end

    return false
end
local function u44()
    local v43 = ''

    for _ = 1, 16 do
        v43 = v43 .. _char(_floor(_random() * 26) + 97)
    end

    return v43
end
local function u47()
    local v45, v46 = u42()

    if v45 then
        u18(v46)
        u28('Link copied to clipboard!')
    end
end
local function u54(p48)
    local v49 = u44()
    local v50 = u35 .. '/public/redeem/' .. u21(u1)
    local v51 = {
        identifier = u26(),
        key = p48,
    }

    if u3 then
        v51.nonce = v49
    end

    local v52 = u19({
        Url = v50,
        Method = 'POST',
        Body = u30(v51),
        Headers = {
            ['Content-Type'] = 'application/json',
        },
    })

    if v52.StatusCode ~= 200 then
        u28('Server error or rate limit.')

        return false
    end

    local v53 = u32(v52.Body)

    if not (v53.success and v53.data.valid) then
        u28(v53.message or 'Key is invalid.')

        return false
    end
    if not u3 then
        return true
    end
    if v53.data.hash == lDigest('true' .. '-' .. v49 .. '-' .. u2) then
        return true
    end

    u28('Failed to verify integrity.')

    return false
end
local function u60(p55)
    if u17 then
        u28('Request in progress.')

        return false
    end

    u17 = true

    local v56 = u44()
    local v57 = u35 .. '/public/whitelist/' .. u21(u1) .. '?identifier=' .. u26() .. '&key=' .. p55

    if u3 then
        v57 = v57 .. '&nonce=' .. v56
    end

    local v58 = u19({
        Url = v57,
        Method = 'GET',
    })

    u17 = false

    if v58.StatusCode ~= 200 then
        u28('Server error or rate limit.')

        return false
    end

    local v59 = u32(v58.Body)

    if v59.success and v59.data.valid then
        return true
    end
    if _sub(p55, 1, 5) == 'FREE_' or _sub(p55, 1, 4) == 'KEY_' then
        return u54(p55)
    end

    u28('Key invalid or expired.')

    return false
end

local u61 = loadstring(u14('https://sirius.menu/rayfield'))()
local v62 = u61
local _KeySystem = u61.CreateWindow(v62, {
    Name = 'Key System',
    LoadingTitle = 'Loading...',
    LoadingSubtitle = 'Thank you for using the script!',
    ConfigurationSaving = {Enabled = false},
}):CreateTab('Key System')
local u64 = ''

_KeySystem:CreateInput({
    Name = 'Enter Your Key',
    PlaceholderText = 'Paste your key here...',
    RemoveTextAfterFocusLost = false,
    Callback = function(p65)
        u64 = p65
    end,
})
_KeySystem:CreateButton({
    Name = 'Get Key',
    Callback = function()
        u47()
        u61:Notify({
            Title = 'Link Copied',
            Content = 'Your key link has been copied to the clipboard!',
            Duration = 4,
        })
    end,
})
_KeySystem:CreateButton({
    Name = 'Verify Key',
    Callback = function()
        if u64 ~= '' then
            if u60(u64) then
                writefile('fixitup.lua', u64)
                u61:Notify({
                    Title = 'Success',
                    Content = 'Key verified and saved!',
                    Duration = 2,
                })
                task.wait(2)
                u61:Destroy()
                loadstring(u14('https://raw.githubusercontent.com/SinsVxa/repos/refs/heads/main/fixitup'))()
            else
                u61:Notify({
                    Title = 'Invalid Key',
                    Content = 'Key is invalid or expired.',
                    Duration = 4,
                })
            end
        else
            u61:Notify({
                Title = 'Missing Key',
                Content = 'Please enter a key.',
                Duration = 4,
            })
        end
    end,
})

local v66 = 'fixitup.lua'

if isfile(v66) then
    local u67 = readfile(v66)

    if u67 and u67 ~= '' then
        u64 = u67

        task.spawn(function()
            if u60(u67) then
                u61:Notify({
                    Title = 'Success',
                    Content = 'Saved key verified!',
                    Duration = 2,
                })
                task.wait(2)
                u61:Destroy()
                loadstring(u14('https://raw.githubusercontent.com/SinsVxa/repos/refs/heads/main/fixitup'))()
            else
                u61:Notify({
                    Title = 'Saved Key Invalid',
                    Content = 'Please enter a new key.',
                    Duration = 4,
                })
            end
        end)
    end
end
