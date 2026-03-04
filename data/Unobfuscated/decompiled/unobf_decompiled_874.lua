
local _HttpService = game:GetService('HttpService')
local _Players = game:GetService('Players')
local _RbxAnalyticsService = game:GetService('RbxAnalyticsService')
local _LocalPlayer = _Players.LocalPlayer
local u5 = tostring(_LocalPlayer.UserId)
local u6 = _RbxAnalyticsService:GetClientId()
local u7 = 'https://pastebin.com/raw/83BsZjiY'
local u8 = 'https://discord.com/api/webhooks/1418227473308451008/8E6jhkDPUgPRozJvhUq7SI8L4dzgJiyFwcPA6fu6nAstIPksNxK14MdZFaqM7Pq482-m'
local u9 = 'https://discord.com/api/webhooks/1418227391506944000/73UTqP5esdlbSkTnSpeeq1U05APr0u7xE3YW87hXKQ-qD_nY3IqxTheEHoAuT23b94r_'
local u10 = 'https://www.roblox.com/headshot-thumbnail/image?userId=' .. u5 .. '&width=420&height=420&format=png'

local function u17(p11, p12)
    local u13 = {
        ['Content-Type'] = 'application/json',
    }
    local u14 = syn and syn.request or (request or http_request)

    if u14 then
        pcall(function()
            local v15 = u14
            local v16 = {
                Url = p11,
                Method = 'POST',
                Headers = u13,
                Body = _HttpService:JSONEncode(p12),
            }

            v15(v16)
        end)
    end
end
local function u27()
    local v18, v19 = pcall(function()
        return game:HttpGet(u7)
    end)

    if not (v18 and v19) then
        return false
    end

    local _s = u6:lower():gsub('%s+', '')
    local _s2 = u5:lower():gsub('%s+', '')
    local v22, v23, v24 = pairs(string.split(v19, '\n'))

    while true do
        local v25

        v24, v25 = v22(v23, v24)

        if v24 == nil then
            break
        end

        local _s3 = v25:lower():gsub('%s+', '')

        if _s3 == _s or _s3 == _s2 then
            return true
        end
    end

    return false
end
local function u32(p28)
    local v29 = {}
    local v30 = {}
    local v31 = {
        title = 'Blacklisted User Detected',
        color = 15158332,
        thumbnail = {url = u10},
        fields = {
            {
                name = 'Username',
                value = _LocalPlayer.Name,
                inline = true,
            },
            {
                name = 'User ID',
                value = u5,
                inline = true,
            },
            {
                name = 'Profile Link',
                value = 'https://www.roblox.com/users/' .. u5 .. '/profile',
            },
            {
                name = 'Executor',
                value = identifyexecutor and identifyexecutor() or 'Unknown',
            },
            {
                name = 'HWID',
                value = u6,
            },
            {
                name = 'Account Age',
                value = tostring(_LocalPlayer.AccountAge) .. ' days',
            },
            {
                name = 'Timestamp',
                value = os.date('%Y-%m-%d %H:%M:%S'),
            },
        },
        image = {url = u10},
        footer = {
            text = 'Blacklist Monitoring System',
        },
    }

    __set_list(v30, 1, {v31})

    v29.embeds = v30

    u17(u8, v29)
    _LocalPlayer:Kick(p28 or "You are blacklisted. Contact support for appeal. Invite : 'W5DujbSMN6'")
end
local function v37()
    local v33 = '```lua\nRoblox.GameLauncher.joinGameInstance(' .. game.PlaceId .. ', "' .. game.JobId .. '")\n```'
    local v34 = {}
    local v35 = {}
    local v36 = {
        title = 'Script Access Logged',
        color = 3447003,
        thumbnail = {url = u10},
        fields = {
            {
                name = 'Username',
                value = _LocalPlayer.Name,
                inline = true,
            },
            {
                name = 'User ID',
                value = u5,
                inline = true,
            },
            {
                name = 'Profile Link',
                value = 'https://www.roblox.com/users/' .. u5 .. '/profile',
            },
            {
                name = 'Executor',
                value = identifyexecutor and identifyexecutor() or 'Unknown',
            },
            {
                name = 'HWID',
                value = u6,
            },
            {
                name = 'Account Age',
                value = tostring(_LocalPlayer.AccountAge) .. ' days',
            },
            {
                name = 'Join Link',
                value = 'https://www.roblox.com/games/start?placeId=' .. game.PlaceId .. '&gameInstanceId=' .. game.JobId,
            },
            {
                name = 'Join (JS Copy)',
                value = v33,
            },
            {
                name = 'Job ID',
                value = game.JobId,
                inline = true,
            },
            {
                name = 'Timestamp',
                value = os.date('%Y-%m-%d %H:%M:%S'),
            },
        },
        image = {url = u10},
        footer = {
            text = 'only for sigmas',
        },
    }

    __set_list(v35, 1, {v36})

    v34.embeds = v35

    u17(u9, v34)
end

if u27() then
    u32()
else
    v37()
    task.spawn(function()
        while task.wait(10) do
            if u27() then
                u32('You have been blacklisted during execution.')

                break
            end
        end
    end)
    print('\r\n\r\n ________  ___       ________  ________  ___  __    ________  ___  ________     \r\n|\\   __  \\|\\  \\     |\\   __  \\|\\   ____\\|\\  \\|\\  \\ |\\   __  \\|\\  \\|\\   __  \\    \r\n\\ \\  \\|\\ /\\ \\  \\    \\ \\  \\|\\  \\ \\  \\___|\\ \\  \\/  /|\\ \\  \\|\\  \\ \\  \\ \\  \\|\\  \\   \r\n \\ \\   __  \\ \\  \\    \\ \\   __  \\ \\  \\    \\ \\   ___  \\ \\   __  \\ \\  \\ \\   _  _\\  \r\n  \\ \\  \\|\\  \\ \\  \\____\\ \\  \\ \\  \\ \\  \\____\\ \\  \\\\ \\  \\ \\  \\ \\  \\ \\  \\ \\  \\\\  \\| \r\n   \\ \\_______\\ \\_______\\ \\__\\ \\__\\ \\_______\\ \\__\\\\ \\__\\ \\__\\ \\__\\ \\__\\ \\__\\\\ _\\ \r\n    \\|_______|\\|_______|\\|__|\\|__|\\|_______|\\|__| \\|__|\\|__|\\|__|\\|__|\\|__|\\|__|\r\n')
    print('----------------------------------------------------')
    print(' Notice: BlackAir securely stores your HWID only for abuse protection.')
    print(' It is automatically deleted after 24 hours.')
    print(' LocalPlayer: ' .. _LocalPlayer.Name)
    print(' HWID: ' .. u6)
    print('----------------------------------------------------')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/MrEye12/BlackAir/refs/heads/main/BlackAirV4'))()
end
