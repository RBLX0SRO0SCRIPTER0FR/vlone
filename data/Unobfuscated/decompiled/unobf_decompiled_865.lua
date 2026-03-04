
local _HttpService = game:GetService('HttpService')
local _ = game:GetService('Players').LocalPlayer
local u2 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local u3 = loadstring(game:HttpGet('https://sdkapi-public.luarmor.net/library.lua'))()

u3.script_id = '8f1e23339a73beea82aef19b52034270'

local v4 = u2
local v5 = {
    Name = 'Aimblox Key System',
    LoadingTitle = 'Aimblox Key System',
    LoadingSubtitle = 'Loading script...',
    ConfigurationSaving = {
        Enabled = true,
        FolderName = 'AimbloxKeySystem',
        FileName = 'Config',
    },
}
local _Main = u2.CreateWindow(v4, v5):CreateTab('Main')
local u7 = ''

_Main:CreateInput({
    Name = 'Enter Key',
    PlaceholderText = 'Enter your key here',
    RemoveTextAfterFocusLost = false,
    Callback = function(p8)
        u7 = p8
    end,
})

local function u18(p9)
    local u10 = {
        Url = 'https://bstlar.com/keys/validate/' .. p9,
        Method = 'GET',
        Headers = {
            bstk = 'xsGMkZ9Y7b89329Qn3XkjR5fFJj0GJjxIV6V',
        },
    }
    local v11 = nil
    local v12 = false
    local u13

    if typeof(request) ~= 'function' then
        if typeof(http_request) ~= 'function' then
            u13 = v11
        else
            local v14

            v14, u13 = pcall(function()
                return http_request(u10)
            end)

            if v14 and u13 then
                v12 = true
            else
                u13 = v11
            end
        end
    else
        local v15

        v15, u13 = pcall(function()
            return request(u10)
        end)

        if v15 and u13 then
            v12 = true
        else
            u13 = v11
        end
    end
    if not v12 or (not u13 or u13.StatusCode ~= 200) then
        return false
    end

    local u16 = nil
    local v17, _ = pcall(function()
        u16 = _HttpService:JSONDecode(u13.Body)
    end)

    if v17 then
        if u16 then
            v17 = u16.valid == true
        else
            v17 = u16
        end
    end

    return v17
end

_Main:CreateButton({
    Name = 'Verify Key',
    Callback = function()
        if u7 ~= '' then
            u2:Notify({
                Title = 'Verifying...',
                Content = 'Checking your key...',
                Duration = 2,
            })

            if u3.check_key(u7).code ~= 'KEY_VALID' then
                if u18(u7) then
                    u2:Notify({
                        Title = 'Key Valid',
                        Content = 'Loading script...',
                        Duration = 2,
                    })
                    pcall(function()
                        local v19 = request
                        local v20 = {
                            Url = 'https://api.luarmor.net/v3/projects/c6eff7c25e5fb17227ea803acef26965/users/resethwid',
                            Method = 'POST',
                            Headers = {
                                ['Content-Type'] = 'application/json',
                                Authorization = 'd0b0390fa9a75e63b75758fd749118815a6a0914643b75404d80',
                            },
                            Body = _HttpService:JSONEncode({
                                user_key = 'tRtrGzKIVGBrtsFONaSbUmVnJdlNjFnz',
                                force = true,
                            }),
                        }

                        v19(v20)
                    end)

                    getgenv().script_key = 'tRtrGzKIVGBrtsFONaSbUmVnJdlNjFnz'

                    u2:Destroy()
                    u3.load_script()
                else
                    u2:Notify({
                        Title = 'Invalid Key',
                        Content = 'That key is not valid.',
                        Duration = 3,
                    })

                    u7 = ''
                end
            else
                u2:Notify({
                    Title = 'Key Valid',
                    Content = 'Loading script...',
                    Duration = 2,
                })

                getgenv().script_key = u7

                u2:Destroy()
                u3.load_script()
            end
        else
            u2:Notify({
                Title = 'No Key Entered',
                Content = 'Please enter a key before verifying.',
                Duration = 3,
            })

            return
        end
    end,
})
_Main:CreateButton({
    Name = 'Copy Key System',
    Callback = function()
        setclipboard('https://bstlar.com/3lN/aimblox')
        u2:Notify({
            Title = 'Copied',
            Content = 'Key system 2 URL copied to clipboard.',
            Duration = 3,
        })
    end,
})
