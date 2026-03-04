
getgenv().config = {
    webhook = {
        loadscript = '',
    },
}

local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/jensonhirst/Orion/main/source'))()
local v2 = u1:MakeWindow({
    Name = 'DarkZ Webhook Spy',
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = 'Proxy',
})
local v3 = v2:MakeTab({
    Name = 'Webhook Spy',
    Icon = '',
    PremiumOnly = false,
})

v3:AddParagraph('Http Request & Webhook Spy', 'Paste the script and monitor ALL HTTP request & Webhooks with smart detections')
v3:AddParagraph('Note:', "This doesn't work on some scripts since they have protection on their webhook.")
v3:AddParagraph('Made By:', '@Auza On ScriptBlox.\n@botreal1 On Tiktok.')
v3:AddTextbox({
    Name = 'Paste Script Here',
    Default = '',
    TextDisappear = false,
    Callback = function(p4)
        getgenv().config.webhook.loadscript = p4
    end,
})

local u5 = not http_request and (not (request or syn and syn.request) and (not (fluxus and fluxus.request) and http))

if u5 then
    u5 = http.request
end

local u6 = u5
local u7 = nil
local u8 = false
local u9 = false
local u10 = {}
local u11 = {}
local u12 = 0
local u13 = 10
local u14 = {
    'discord%.com/api/webhooks',
    'discordapp%.com/api/webhooks',
    'webhook',
    'hooks%.discord%.com',
    'ptb%.discord%.com/api/webhooks',
    'canary%.discord%.com/api/webhooks',
}

local function u21(p15)
    if not p15 then
        return false
    end

    local v16 = string.lower(p15)
    local v17, v18, v19 = ipairs(u14)

    while true do
        local v20

        v19, v20 = v17(v18, v19)

        if v19 == nil then
            break
        end
        if string.match(v16, v20) then
            return true
        end
    end

    return false
end
local function u27(p22, p23, p24)
    local v25 = u21(p22)
    local v26 = {
        url = p22,
        method = p23 or 'GET',
        timestamp = os.date('%H:%M:%S'),
        isWebhook = v25,
    }

    if p24 then
        p24 = #tostring(p24) > 0
    end

    v26.hasData = p24

    return v26
end
local function u40()
    if not u8 then
        u10 = {}
        u11 = {}
        u9 = true
        u12 = tick()
        u7 = hookfunction(u5, function(p28, ...)
            if u9 and (p28 and p28.Url) then
                local v29 = u27(p28.Url, p28.Method, p28.Body)

                table.insert(u10, v29)

                if v29.isWebhook then
                    local v30, v31, v32 = ipairs(u11)
                    local v33 = false

                    while true do
                        local v34

                        v32, v34 = v30(v31, v32)

                        if v32 == nil then
                            break
                        end
                        if v34.url == v29.url then
                            v33 = true

                            break
                        end
                    end

                    if not v33 then
                        table.insert(u11, v29)

                        local v35, v36, v37 = ipairs(u11)
                        local v38 = ''

                        while true do
                            local v39

                            v37, v39 = v35(v36, v37)

                            if v37 == nil then
                                break
                            end

                            v38 = v38 .. v39.url .. '\n'
                        end

                        setclipboard(v38)
                        u1:MakeNotification({
                            Name = 'Webhooks Detected',
                            Content = 'Webhook Copied To Clipboard.',
                            Time = 5.4,
                        })
                    end
                end
            end

            return u6(p28, ...)
        end)
        u8 = true
    end
end
local function u41()
    if u8 then
        u9 = false
        u7 = hookfunction(u5, u6)
        u8 = false
    end
end
local function u42()
    while u9 do
        task.wait(0.1)

        if u13 <= tick() - u12 then
            u41()
            u1:MakeNotification({
                Name = 'Webhook Spy',
                Content = 'Scanning Complete..',
                Time = 5.7,
            })

            break
        end
    end
end
local function u44()
    u40()

    local u43 = tostring(getgenv().config.webhook.loadscript)

    pcall(function()
        loadstring(u43)()
    end)
    coroutine.wrap(u42)()
end

v3:AddButton({
    Name = '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fe0f} Execute Script And Start Scanning',
    Callback = function()
        if u9 then
            u1:MakeNotification({
                Name = 'Bruh',
                Content = 'Its already scanning',
                Time = 3,
            })
        else
            u1:MakeNotification({
                Name = 'Webhook Spy',
                Content = 'Scanning Started.',
                Time = 5,
            })
            u44()
        end
    end,
})
v3:AddParagraph('Status Info', '\u{2022} Scans ALL HTTP requests\n\u{2022} Webhooks highlighted automatically\n\u{2022} Duration: ' .. u13 .. 's\n\u{2022} Auto copies all detected webhook URLs to clipboard')

getgenv().config = getgenv().config or {}
getgenv().config.sendWebhook = getgenv().config.sendWebhook or {}

local v45 = v2:MakeTab({
    Name = 'Spam Webhook',
    Icon = '',
    PremiumOnly = false,
})

for v46 = 1, 5 do
    local u47 = v46

    getgenv().config.sendWebhook[u47] = getgenv().config.sendWebhook[u47] or {
        url = '',
        message = '',
        pingEveryone = false,
        spam = false,
    }

    v45:AddParagraph('Webhook ' .. u47, 'Configure Webhook ' .. u47)
    v45:AddTextbox({
        Name = 'Webhook URL:',
        Default = '',
        TextDisappear = false,
        Callback = function(p48)
            getgenv().config.sendWebhook[u47].url = p48 or ''
        end,
    })
    v45:AddTextbox({
        Name = 'Message:',
        Default = '',
        TextDisappear = false,
        Callback = function(p49)
            getgenv().config.sendWebhook[u47].message = p49 or ''
        end,
    })
    v45:AddToggle({
        Name = 'Ping @everyone?',
        Default = false,
        Callback = function(p50)
            getgenv().config.sendWebhook[u47].pingEveryone = p50
        end,
    })
    v45:AddToggle({
        Name = 'Start Sending',
        Default = false,
        Callback = function(p51)
            getgenv().config.sendWebhook[u47].spam = p51

            if p51 then
                coroutine.wrap(function()
                    while getgenv().config.sendWebhook[u47].spam do
                        local v52 = getgenv().config.sendWebhook[u47]
                        local _url = v52.url
                        local u54 = v52.message or ''

                        if v52.pingEveryone then
                            u54 = '@everyone ' .. u54
                        end
                        if _url and #_url > 5 then
                            local u55 = not http_request and (not request and syn)

                            if u55 then
                                u55 = syn.request
                            end
                            if u55 then
                                pcall(function()
                                    local v56 = u55
                                    local v57 = {
                                        Url = _url,
                                        Method = 'POST',
                                        Headers = {
                                            ['Content-Type'] = 'application/json',
                                        },
                                        Body = game:GetService('HttpService'):JSONEncode({content = u54}),
                                    }

                                    v56(v57)
                                end)
                            end
                        end

                        task.wait(0.02)
                    end
                end)()
            end
        end,
    })
end

u1:Init()
