
MoonSec_StringsHiddenAttr = true

if _wJgeiaeQEMMR == 'This file was protected with MoonSec Private by Federal#9999' then
    local v1 = loadstring(game:HttpGet('https://api.irisapp.ca/Scripts/IrisBetterNotifications.lua'))()

    getgenv().IrisAd = true

    v1.Notify('Uh oh!', 'This gui is out of date.', 'rbxassetid://1146660451', {
        Duration = 5,
        Main = {Rounding = true},
    })
    wait(2)
    v1.Notify('Uh oh!', 'We will open up the discord with the new script for you.', 'rbxassetid://1146660451', {
        Duration = 5,
        Main = {Rounding = true},
    })

    local v2 = syn and syn.request or (http and http.request or http_request)

    if v2 then
        local v3 = {
            Url = 'http://127.0.0.1:6463/rpc?v=1',
            Method = 'POST',
            Headers = {
                ['Content-Type'] = 'application/json',
                Origin = 'https://discord.com',
            },
        }
        local _HttpService = game:GetService('HttpService')
        local _JSONEncode = _HttpService.JSONEncode
        local v6 = {
            cmd = 'INVITE_BROWSER',
            nonce = game:GetService('HttpService'):GenerateGUID(false),
            args = {
                code = 'C4TyANVdMN',
            },
        }

        v3.Body = _JSONEncode(_HttpService, v6)

        v2(v3)
    end
end
