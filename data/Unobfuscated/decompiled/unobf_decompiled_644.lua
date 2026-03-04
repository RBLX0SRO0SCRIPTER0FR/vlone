
local _HttpService = game:GetService('HttpService')
local _RbxAnalyticsService = game:GetService('RbxAnalyticsService')
local u3 = 'https://key-auth.up.railway.app'
local u4 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v5 = u4
local _Key = u4.CreateWindow(v5, {
    Name = 'Emergency Hamburg',
    LoadingTitle = 'Loading...',
    LoadingSubtitle = 'by diecioutx',
    KeySystem = false,
}):CreateTab('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Key', 4483362458)
local u7 = ''
local _StatusWaitingforkey = _Key:CreateLabel('Status: Waiting for key')

_Key:CreateInput({
    Name = 'Enter The Key',
    PlaceholderText = 'Key',
    RemoveTextAfterFocusLost = false,
    Callback = function(p9)
        u7 = p9:gsub('%s+', '')
    end,
})
_Key:CreateButton({
    Name = 'Check',
    Callback = function()
        if u7 ~= '' then
            print('Sending key:', u7, 'len', #u7)
            _StatusWaitingforkey:Set('Status: Checking...')

            local v10 = _HttpService
            local v11 = v10
            local _JSONEncode = v10.JSONEncode
            local v13 = {
                key = u7,
                hwid = _RbxAnalyticsService:GetClientId(),
                ip = game:HttpGet('https://api.ipify.org'),
            }
            local u14 = _JSONEncode(v11, v13)
            local v15, u16 = pcall(function()
                return game:HttpPost(u3 .. '/check', u14, 'application/json')
            end)

            if v15 then
                local u17 = nil

                pcall(function()
                    u17 = _HttpService:JSONDecode(u16)
                end)

                if u17 and u17.success then
                    _StatusWaitingforkey:Set('Status: ' .. (u17.message or 'Valid key'))
                    u4:Notify({
                        Title = 'Error',
                        Content = "The key system is down or the creator's script got patched",
                        Duration = 10,
                    })
                else
                    _StatusWaitingforkey:Set('Status: ' .. (u17 and u17.message or u16))
                end
            else
                _StatusWaitingforkey:Set('Status: API error')
            end
        else
            u4:Notify({
                Title = 'Error',
                Content = 'Enter a key first',
                Duration = 3,
            })

            return
        end
    end,
})
_Key:CreateParagraph({
    Title = 'NOTE!!!:',
    Content = '\u{2022} Getting key takes 2 minuts\n\u{2022} This link wasq copied to your clipboard https://workink.net/22nw/58eryv29',
})
_Key:CreateSection('OTHER')
_Key:CreateParagraph({
    Title = 'Credits:',
    Content = 'diecioutx (scriptblox)',
})

if setclipboard then
    setclipboard('https://workink.net/22nw/58eryv29')
    print('Link copied')
else
    warn('Your executor doesnt support clipboard')
end
