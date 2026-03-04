
local function u9(p1, p2, p3, p4)
    local u5 = '\r\n        Welcome to \r\n        ____   ____                             _________            .__        __          \r\n        \\   \\ /   /____   ____   _______  ___  /   _____/ ___________|__|______/  |_  ______\r\n         \\   Y   // __ \\ /    \\ /  _ \\  \\/  /  \\_____  \\_/ ___\\_  __ \\  \\____ \\   __\\/  ___/\r\n          \\     /\\  ___/|   |  (  <_> >    <   /        \\  \\___|  | \\/  |  |_> >  |  \\___ \\ \r\n           \\___/  \\___  >___|  /\\____/__/\\_ \\ /_______  /\\___  >__|  |__|   __/|__| /____  >\r\n                      \\/     \\/            \\/         \\/     \\/         |__|             \\/ \r\n                         \r\n        '

    coroutine.wrap(function()
        print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} | Authenticating...')
        wait(3)
        print('   | Successfully authenticated!')
        print('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} | Loading Venox Webhook Spam...')
        wait(4)

        local v6 = p2 - p1

        if p3 then
            local _VenoxWebhookSpamloadedin2fs = string.format('\u{fffd}\u{fffd} | Venox Webhook Spam loaded in %.2fs\n\n', v6)

            print(_VenoxWebhookSpamloadedin2fs .. u5)
        else
            local _VenoxWebhookSpamfailedtoloadErrors = string.format('\u{fffd}\u{fffd} | Venox Webhook Spam failed to load. Error: %s\n', p4)

            print(_VenoxWebhookSpamfailedtoloadErrors)
        end
    end)()
end

local u10 = nil
local u11 = nil
local u12 = nil
local u13 = nil

(function()
    u10 = os.clock()

    local v36, v37 = pcall(function()
        local u14 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()
        local u15 = 0

        getgenv().web = false

        local u16 = nil
        local u17 = nil
        local u18 = false

        function webhookspam()
            while getgenv().web do
                wait()

                local _request = syn.request
                local v20 = {
                    Url = getgenv().webhookurl,
                    Method = 'POST',
                    Headers = {
                        ['Content-Type'] = 'application/json',
                    },
                    Body = game:GetService('HttpService'):JSONEncode({
                        content = getgenv().message,
                    }),
                }

                _request(v20)

                u15 = u15 + 1

                u16:Set('Webhooks sent: ' .. u15 .. '\nMesage: ' .. getgenv().message, '')
            end
        end

        local v21 = u14
        local v22 = u14.MakeWindow(v21, {
            Name = 'Venox Webhook Spam',
            IntroText = 'Venox Webhook Spam Loading...',
            HidePremium = false,
            SaveConfig = true,
            ConfigFolder = 'webhookspamCfg',
        })
        local u23 = v22:MakeTab({
            Name = 'Webhook Spam',
            Icon = 'rbxassetid://3605022185',
            PremiumOnly = false,
        })
        local v24 = u23
        local v26 = {
            Name = 'Webhook Url',
            Default = '',
            TextDisappear = true,
            Callback = function(p25)
                getgenv().webhookurl = p25

                u14:MakeNotification({
                    Name = 'Venox Spam!',
                    Content = 'Webhook Url selected!',
                    Image = 'rbxassetid://4483345998',
                    Time = 5,
                })

                u15 = 0
            end,
        }

        u23.AddTextbox(v24, v26)

        local v27 = u23
        local v29 = {
            Name = 'Message',
            Default = '',
            TextDisappear = false,
            Callback = function(p28)
                getgenv().message = p28
                u15 = 0

                if u18 then
                    u17:Set('' .. getgenv().message)
                else
                    u17 = u23:AddParagraph('Message Preview', getgenv().message)
                    u18 = true
                end
            end,
        }

        u23.AddTextbox(v27, v29)

        local v30 = u23
        local v32 = {
            Name = 'Start/Stop Webhook Spam',
            Default = false,
            Callback = function(p31)
                getgenv().web = p31

                if p31 then
                    webhookspam()
                    u14:MakeNotification({
                        Name = 'Activated!',
                        Content = 'Webhook Spam Activated!',
                        Image = 'rbxassetid://4483345998',
                        Time = 5,
                    })
                else
                    u14:MakeNotification({
                        Name = 'Deactivated!',
                        Content = 'Webhook Spam Deactivated!',
                        Image = 'rbxassetid://4483345998',
                        Time = 5,
                    })
                end
            end,
        }

        u23.AddToggle(v30, v32)

        local v33 = u23

        u16 = u23.AddParagraph(v33, 'How To Use', '1. Copy Paste the Webhook url into the input \n2. Type a Message you wanna send per Webhook\n3. For Example: Join my Discord discord.gg/...\nReport any Issues to venox.w#0000!')

        local v34 = v22:MakeTab({
            Name = 'another script',
            Icon = 'rbxassetid://3605022185',
            PremiumOnly = false,
        })

        v34:AddButton({
            Name = 'Venox Webhook Tools (Check Webhook,Delete Webhook, Embed Builder, Spam, etc',
            Callback = function()
                loadstring(game:HttpGet('https://raw.githubusercontent.com/venoxhh/robloxuniversal/main/webhook_tools'))()
            end,
        })
        v34:AddButton({
            Name = 'Join discord for script suggest or bug report',
            Callback = function()
                setclipboard('discord.gg/X4Rhrzemyq')
                u14:MakeNotification({
                    Name = 'Discord!',
                    Content = 'Copied Invite Link!',
                    Image = 'rbxassetid://4483345998',
                    Time = 5,
                })
            end,
        })

        local v35 = u14

        u14.Init(v35)
    end)

    u13 = v37
    u12 = v36
    u11 = os.clock()

    u9(u10, u11, u12, u13)
end)()
