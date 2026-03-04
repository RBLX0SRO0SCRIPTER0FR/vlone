
local u1 = game:GetService('HttpService'):JSONDecode(request({
    Url = 'https://x-hwid-x.ksta.ovh/api',
    Method = 'GET',
}).Body)
local u2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Cityrage/goldfarm_boogabooga/refs/heads/main/rayfield'))()
local u3 = game:GetService('RbxAnalyticsService'):GetClientId()
local v4 = u2
local _Whitelist = u2.CreateWindow(v4, {
    Name = 'Whitelist',
    Icon = 'baseline',
    LoadingTitle = 'AmethystHub',
    LoadingSubtitle = 'Loading...',
    Theme = 'Amethyst',
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
}):CreateTab('Whitelist', 'cable')

_Whitelist:CreateButton({
    Name = 'Get HWID',
    Callback = function()
        u2:Notify({
            Title = 'Your HWID is',
            Content = '' .. u3 .. '',
            Duration = 6.5,
            Image = 'bookmark-check',
        })
        wait(0.3)
        u2:Notify({
            Title = 'Hwid',
            Content = 'Copied to clipboard',
            Duration = 3,
            Image = 'bookmark-check',
        })
        setclipboard(u3)
    end,
})
_Whitelist:CreateButton({
    Name = 'Load script',
    Callback = function()
        local v6 = u1
        local v7 = nil
        local v8 = nil

        while true do
            local v9

            v8, v9 = v6(v7, v8)

            if v8 == nil then
                break
            end

            local _hwids = v9.hwids
            local v11 = nil
            local v12 = nil

            while true do
                local v13

                v12, v13 = _hwids(v11, v12)

                if v12 == nil then
                    break
                end

                print(v13)

                if v13 ~= u3 then
                    u2:Notify({
                        Title = 'Error',
                        Content = 'You are not whitelisted',
                        Image = 'badge-alert',
                        Duration = 6.5,
                    })
                else
                    u2:Destroy()
                    loadstring(game:HttpGet('https://pastefy.app/gtgm5zTl/raw'))()
                    print('script loaded succesfull')
                end
            end
        end
    end,
})
