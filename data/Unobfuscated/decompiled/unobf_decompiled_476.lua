
VERSION = 'Ox01BABA'

local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Guerric9018/OrionLibFixed/main/OrionLib.lua'))()

_G.CHATBOTHUB_BLACKLISTED = {}
_G.CHATBOTHUB_DISPLAYTOFULLNAME = {}
_G.CHATBOTHUB_BLACKLISTEDCONTENT = {}

local _Players = game:GetService('Players')
local _HttpService = game:GetService('HttpService')
local _LocalPlayer = _Players.LocalPlayer
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Parent = game.CoreGui
_ScreenGui.IgnoreGuiInset = true
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local v6

if _G.CHATBOTHUB_RAN ~= nil then
    v6 = true
else
    _G.CHATBOTHUB_TTA = false
    _G.CHATBOTHUB_AI_MODEL = 'Llama-8B ( default | 5 points )'
    _G.CHATBOTHUB_ON = false
    _G.CHATBOTHUB_CREDITS = 0
    _G.CHATBOTHUB_CUSTOMPROMPT = false
    _G.CHATBOTHUB_CUSTOMPROMPTTEXT = 'Just be a normal AI.'
    _G.CHATBOTHUB_WHITELIST = false
    _G.CHATBOTHUB_BOTFORMAT = false
    _G.CHATBOTHUB_TTA_RUNNING = true
    _G.CHATBOTHUB_CHAT_BYPASS = false
    _G.CHATBOTHUB_KEY = 'default'
    _G.CHATBOTHUB_LOADED = false
    _G.CHATBOTHUB_DELAYED_CHAT = false
    _G.CHATBOTHUB_REMINDING_STATE = false
    _G.CHATBOTHUB_MaxDistance = 20
    _G.CHATBOTHUB_Character = 'Normal (Roblox aware)'
    _G.CHATBOTHUB_BUFFER = false
    _G.CHATBOTHUB_LANGUAGE = 'en'
    _G.CHATBOTHUB_AUTOMOVING = false
    _G.CHATBOTHUB_AUTOMOVINGMAXDISTANCE = 30
    _G.CHATBOTHUB_MAX_MESSAGE_LENGTH = 190
    _G.CHATBOTHUB_CUSTOMAIS = {}
    v6 = false
end

CHATBOTHUB_LOGIN = false
CHATBOTHUB_PREMIUM = false

local u7 = 0
local u8 = {}

_G.CHATBOTHUB_RAN = true

local v9, _ = pcall(function()
    return game:GetService('TextChatService').TextChannels
end)
local v10 = 0
local u11

if v9 then
    print('New chat system detected')

    v10 = 1
    u11 = function(p12)
        game:GetService('TextChatService').TextChannels.RBXGeneral:SendAsync(p12)
    end
else
    print('Old chat system detected')

    u11 = function(p13)
        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer(p13, 'All')
    end
end

function getKeys(p14)
    local v15, v16, v17 = pairs(p14)
    local v18 = {}

    while true do
        local v19

        v17, v19 = v15(v16, v17)

        if v17 == nil then
            break
        end

        table.insert(v18, v17)
    end

    return v18
end
function writeFileAvailable()
    if writefile then
        return true
    end
end

local u20 = {
    ['Llama-8B ( default | 5 points )'] = 5,
    ['Llama2-7B ( if default one fails | 5 points )'] = 5,
    ['Llama-70B ( 50 points )'] = 50,
}

local function u21() end
local function u22() end
local function u34(p23)
    local v24, v25, v26 = pairs(game.Players:GetChildren())

    while true do
        local v27

        v26, v27 = v24(v25, v26)

        if v26 == nil then
            break
        end

        local v28 = #p23

        if v27.Name:sub(1, v28) == p23 then
            return v27.Name, v27.DisplayName
        end
    end

    local v29, v30, v31 = pairs(game.Players:GetChildren())

    while true do
        local v32

        v31, v32 = v29(v30, v31)

        if v31 == nil then
            break
        end

        local v33 = #p23

        if v32.DisplayName:sub(1, v33) == p23 then
            return v32.Name, v32.DisplayName
        end
    end

    return nil, nil
end
local function u48(p35)
    local v36, v37, v38 = pairs(game.Players:GetChildren())

    while true do
        local v39

        v38, v39 = v36(v37, v38)

        if v38 == nil then
            break
        end

        local v40 = #p35
        local v41 = v39.Name:sub(1, v40)

        if string.lower(v41) == p35 then
            return v39
        end
    end

    local v42, v43, v44 = pairs(game.Players:GetChildren())

    while true do
        local v45

        v44, v45 = v42(v43, v44)

        if v44 == nil then
            break
        end

        local v46 = #p35
        local v47 = v45.DisplayName:sub(1, v46)

        if string.lower(v47) == p35 then
            return v45
        end
    end

    return nil, nil
end
local function u49()
    print(stopping)

    _G.CHATBOTHUB_TTA_RUNNING = false

    wait(1)

    _G.CHATBOTHUB_TTA_RUNNING = true
end
local function u50()
    _LocalPlayer.Character:FindFirstChildWhichIsA('Humanoid'):ChangeState(Enum.HumanoidStateType.Jumping)
end
local function u52()
    if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
        local _HumanoidRootPart = _LocalPlayer.Character.HumanoidRootPart

        while _G.CHATBOTHUB_TTA_RUNNING do
            _HumanoidRootPart.CFrame = _HumanoidRootPart.CFrame * CFrame.Angles(0, math.rad(15), 0)

            wait(0.1)
        end
    end
end
local function u55(p53)
    local v54 = u48(p53)

    print('following ' .. v54.DisplayName)

    _G.CHATBOTHUB_TARGET_PLAYER = v54

    while _G.CHATBOTHUB_TTA_RUNNING and v54 == _G.CHATBOTHUB_TARGET_PLAYER do
        _LocalPlayer.Character:FindFirstChildOfClass('Humanoid'):MoveTo(v54.Character.HumanoidRootPart.Position)
        wait(0.05)
    end
end
local function u59(p56)
    local v57 = string.lower(p56)

    if v57 == 'stop' then
        u49()

        return
    elseif v57 == 'jump' then
        u50()

        return
    elseif v57 == 'spin' then
        u52()

        return
    elseif v57 ~= 'null' then
        local v58 = string.match(v57, '^follow%s+(.+)')

        if v58 then
            u55(v58)
        end
    end
end
local function u62(p60)
    keyURL = _HttpService:UrlEncode(p60)

    local v61 = game:HttpGet('https://guerric.pythonanywhere.com/login?uid=' .. tostring(_LocalPlayer.UserId) .. '&key=' .. keyURL)

    if v61 == 'REFUSED' then
        u1:MakeNotification({
            Name = 'Error',
            Content = 'Wrong key given',
            Image = 'rbxassetid://16661795528',
            Time = 3,
        })

        return false
    end
    if v61 == 'ACCEPTED' then
        _G.CHATBOTHUB_KEY = p60

        if writeFileAvailable() then
            print('New key saved')
            writefile('chatbothub_key.cb', p60)
        end

        _G.CHATBOTHUB_CREDITS = tonumber(game:HttpGet('https://guerric.pythonanywhere.com/credits?uid=' .. _LocalPlayer.UserId))

        if tonumber(game:HttpGet('https://guerric.pythonanywhere.com/premium?uid=' .. _LocalPlayer.UserId .. '&key=' .. _G.CHATBOTHUB_KEY)) ~= 1 then
            CHATBOTHUB_PREMIUM = false
        else
            CHATBOTHUB_PREMIUM = true
        end

        u21()
        u22()
        u1:MakeNotification({
            Name = 'Logged in',
            Content = 'You successfully logged in!\nYou have ' .. _G.CHATBOTHUB_CREDITS .. ' points.',
            Image = 'rbxassetid://7115671043',
            Time = 3,
        })

        CHATBOTHUB_LOGIN = true

        return true
    end
end
local function u69(p63)
    local v64, v65, v66 = string.gmatch(p63, '([^,]+)')

    while true do
        v66 = v64(v65, v66)

        if v66 == nil then
            break
        end

        local v67, v68 = string.match(v66, '([^:]+):([^:]+)')

        if v67 and v68 then
            _G.CHATBOTHUB_CUSTOMAIS[v67] = v68
        end
    end
end

function encodeAIs()
    local v70, v71, v72 = pairs(_G.CHATBOTHUB_CUSTOMAIS)
    local v73 = {}

    while true do
        local v74

        v72, v74 = v70(v71, v72)

        if v72 == nil then
            break
        end

        table.insert(v73, v72 .. ':' .. v74)
    end

    return table.concat(v73, ',')
end

local function v77()
    if writeFileAvailable() then
        local v75, v76 = pcall(function()
            return readfile('chatbothub_ais.cb')
        end)

        if v75 and v76 ~= nil then
            u69(readfile('chatbothub_ais.cb'))
        else
            writefile('chatbothub_ais.cb', '')
        end
    end
end
local function u78()
    if writeFileAvailable() then
        writefile('chatbothub_ais.cb', encodeAIs())
    end
end
local function u81(p79, p80)
    _G.CHATBOTHUB_CUSTOMAIS[p79] = p80

    u78()
end
local function u83(p82)
    if not _G.CHATBOTHUB_REMINDING_STATE and p82 then
        _G.CHATBOTHUB_REMINDING_STATE = true

        while _G.CHATBOTHUB_REMINDING_STATE do
            u11('Hello, I am an AI! Please chat with me!')
            wait(20)
        end
    end
    if not p82 then
        _G.CHATBOTHUB_REMINDING_STATE = false
    end
end

local u84 = {}

local function u86(p85)
    table.insert(u84, p85)

    if #u84 > 5 then
        table.remove(u84, 1)
    end
end
local function u89(p87)
    if not _G.CHATBOTHUB_DELAYED_CHAT and p87 then
        _G.CHATBOTHUB_DELAYED_CHAT = true

        while _G.CHATBOTHUB_DELAYED_CHAT do
            if #u84 > 0 then
                local v88 = u84[1]

                table.remove(u84, 1)
                u11(v88)
            end

            wait(2)
        end
    end
    if not p87 then
        _G.CHATBOTHUB_DELAYED_CHAT = false
    end
end

local v90 = u1:MakeWindow({
    Name = 'ChatBot Hub',
    HidePremium = false,
    SaveConfig = false,
    IntroText = 'ChatBot Hub',
    IntroEnabled = true,
    IntroIcon = 'rbxassetid://13188306657',
})
local v91 = v90:MakeTab({
    Name = 'Main',
    Icon = 'rbxassetid://6034798461',
})
local v92 = v90:MakeTab({
    Name = 'AI',
    Icon = 'rbxassetid://13680871118',
})
local v93 = v90:MakeTab({
    Name = 'Premium',
    Icon = 'rbxassetid://11835491319',
})
local v94 = v90:MakeTab({
    Name = 'Chat',
    Icon = 'rbxassetid://14376097365',
})
local v95 = v90:MakeTab({
    Name = 'More',
    Icon = 'rbxassetid://5107175347',
})
local v96 = v90:MakeTab({
    Name = 'Help',
    Icon = 'rbxassetid://15668939723',
})

local function u97() end

local u98 = true
local u100 = v91:AddToggle({
    Name = 'Running',
    Default = _G.CHATBOTHUB_ON,
    Callback = function(p99)
        if not CHATBOTHUB_LOGIN and u98 then
            u1:MakeNotification({
                Name = 'Error',
                Content = "You first need to login, go check the 'more' tab",
                Image = 'rbxassetid://6723839910',
                Time = 3,
            })
            u97()
        end

        _G.CHATBOTHUB_ON = p99
    end,
})

u97 = function()
    u98 = false

    u100:Set(false)
    wait(0.3)

    u98 = true
end

local u101 = v91:AddLabel('Points balance: ' .. _G.CHATBOTHUB_CREDITS)

u21 = function()
    u101:Set(_G.CHATBOTHUB_CREDITS)
end

local function u102() end
local function u103() end

local u105 = v91:AddTextbox({
    Name = 'Blacklist player',
    Default = '',
    TextDisappear = true,
    Callback = function(p104)
        u102(p104)
    end,
})
local u107 = v91:AddDropdown({
    Name = 'Blacklisted players',
    Description = 'Select player to whitelist...',
    Default = '',
    Options = _G.CHATBOTHUB_BLACKLISTED,
    Callback = function(p106)
        u103(p106)
    end,
})

u102 = function(p108)
    local v109, v110 = u34(p108)

    if v109 ~= nil then
        _G.CHATBOTHUB_BLACKLISTED[v109] = true
        _G.CHATBOTHUB_DISPLAYTOFULLNAME[v109 .. ' (' .. v110 .. ')'] = v109

        table.insert(_G.CHATBOTHUB_BLACKLISTEDCONTENT, v109 .. ' (' .. v110 .. ')')
        u107:Refresh(_G.CHATBOTHUB_BLACKLISTEDCONTENT, true)
    end
end
u103 = function(p111)
    local v112 = _G.CHATBOTHUB_DISPLAYTOFULLNAME[p111]

    if v112 ~= nil then
        _G.CHATBOTHUB_BLACKLISTED[v112] = false

        local v113, v114, v115 = ipairs(_G.CHATBOTHUB_BLACKLISTEDCONTENT)

        while true do
            local v116

            v115, v116 = v113(v114, v115)

            if v115 == nil then
                break
            end
            if v116 == p111 then
                table.remove(_G.CHATBOTHUB_BLACKLISTEDCONTENT, v115)
            end
        end

        u107:Refresh(_G.CHATBOTHUB_BLACKLISTEDCONTENT, true)
        u107:Set('')
    end
end

v91:AddButton({
    Name = 'Reset blacklist',
    Callback = function()
        table.clear(_G.CHATBOTHUB_BLACKLISTED)
        table.clear(_G.CHATBOTHUB_DISPLAYTOFULLNAME)
        table.clear(_G.CHATBOTHUB_BLACKLISTEDCONTENT)
        u107:Refresh(_G.CHATBOTHUB_BLACKLISTEDCONTENT, true)
    end,
})
v91:AddToggle({
    Name = 'Whitelist mode',
    Default = _G.CHATBOTHUB_WHITELIST,
    Callback = function(p117)
        if p117 == false then
            u107:Title('Blacklisted players')
            u105:Title('Blacklist player')

            _G.CHATBOTHUB_WHITELIST = p117
        else
            u107:Title('Whitelisted players')
            u105:Title('Whitelist player')

            _G.CHATBOTHUB_WHITELIST = p117
        end
    end,
})
v91:AddTextbox({
    Name = 'Listening range',
    Default = '20',
    TextDisappear = false,
    Callback = function(p118)
        _G.CHATBOTHUB_MaxDistance = tonumber(p118)
    end,
})
v91:AddTextbox({
    Name = 'Max message length',
    Default = 190,
    TextDisappear = false,
    Callback = function(p119)
        _G.CHATBOTHUB_MAX_MESSAGE_LENGTH = tonumber(p119)
    end,
})
v91:AddToggle({
    Name = 'Anti spam',
    Default = _G.CHATBOTHUB_DELAYED_CHAT,
    Callback = function(p120)
        u89(p120)
    end,
})
v91:AddToggle({
    Name = 'Buffer (adds a 3 seconds delay)',
    Default = _G.CHATBOTHUB_BUFFER,
    Callback = function(p121)
        local v122 = _Players
        local v123, v124, v125 = ipairs(v122:GetPlayers())

        while true do
            local v126

            v125, v126 = v123(v124, v125)

            if v125 == nil then
                break
            end

            u8[v126] = {
                buffer = {},
                timerStarted = false,
            }
        end

        _G.CHATBOTHUB_BUFFER = p121
    end,
})

local function u127() end

v91:AddButton({
    Name = 'Reset AI memory',
    Callback = function()
        u127()
        u1:MakeNotification({
            Name = 'Success',
            Content = 'Memory was successfully reset!',
            Image = 'rbxassetid://7115671043',
            Time = 3,
        })
    end,
})
v91:AddToggle({
    Name = 'Chatbot message formatting ([Chatbot] ...)',
    Default = _G.CHATBOTHUB_BOTFORMAT,
    Callback = function(p128)
        _G.CHATBOTHUB_BOTFORMAT = p128
    end,
})
v91:AddToggle({
    Name = "Auto remind you're a chatbot",
    Default = _G.CHATBOTHUB_REMINDING_STATE,
    Callback = function(p129)
        u83(p129)
    end,
})

local function u130() end

v92:AddDropdown({
    Name = 'Select the character of your AI',
    Default = _G.CHATBOTHUB_Character,
    Description = 'List is subject to change in future updates! Give ideas in the Discord server!',
    Options = {
        'Normal (Roblox aware)',
        'Normal',
        'Furry',
        'Roast',
        'Waifu',
        'Nerd',
        'Christian',
        'Robot',
        'Brainrot',
    },
    Callback = function(p131)
        _G.CHATBOTHUB_Character = p131

        u130()
    end,
})
v92:AddDropdown({
    Name = 'Select the AI model',
    Default = _G.CHATBOTHUB_AI_MODEL,
    Description = 'Some AIs are smarter but cost more points!',
    Options = {
        'Llama-8B ( default | 5 points )',
        'Llama2-7B ( if default one fails | 5 points )',
        'Llama-70B ( 50 points )',
    },
    Callback = function(p132)
        _G.CHATBOTHUB_AI_MODEL = p132
    end,
})
v92:AddDropdown({
    Name = 'Language',
    Default = _G.CHATBOTHUB_LANGUAGE,
    Description = 'New languages can be added if there is enough demand',
    Options = {
        'en',
        'fr',
        'ru',
        'es',
        'br',
        'ar',
    },
    Callback = function(p133)
        _G.CHATBOTHUB_LANGUAGE = p133
    end,
})

local _PremiumisNOTactivated = v93:AddLabel('Premium is NOT activated')

u22 = function()
    _PremiumisNOTactivated:Set(CHATBOTHUB_PREMIUM and 'Premium activated!' or 'Premium is NOT activated')
end

u22()

local u135 = true

local function u136() end

local u137 = true

local function u138() end

local u139 = true
local u141 = v93:AddToggle({
    Name = 'Text to action mode ( 1.5x points )',
    Default = _G.CHATBOTHUB_TTA,
    Callback = function(p140)
        if _G.CHATBOTHUB_LOADED then
            if not CHATBOTHUB_PREMIUM and u137 then
                u1:MakeNotification({
                    Name = 'Error',
                    Content = 'You need to have premium to use this feature!',
                    Image = 'rbxassetid://6723839910',
                    Time = 3,
                })
                u136()
            end

            _G.CHATBOTHUB_TTA = p140
        end
    end,
})
local u143 = v93:AddToggle({
    Name = 'Auto moving (under development)',
    Default = _G.CHATBOTHUB_AUTOMOVING,
    Callback = function(p142)
        if _G.CHATBOTHUB_LOADED then
            if not CHATBOTHUB_PREMIUM and u139 then
                u1:MakeNotification({
                    Name = 'Error',
                    Content = 'You need to have premium to use this feature!',
                    Image = 'rbxassetid://6723839910',
                    Time = 3,
                })
                u138()
            end

            _G.CHATBOTHUB_AUTOMOVING = p142
        end
    end,
})

u136 = function()
    u137 = false

    u141:Set(false)
    wait(0.3)

    u137 = true
end
u136 = function()
    u139 = false

    u143:Set(false)
    wait(0.3)

    u139 = true
end

local u145 = v93:AddToggle({
    Name = 'Enable custom prompt',
    Default = _G.CHATBOTHUB_CUSTOMPROMPT,
    Callback = function(p144)
        if _G.CHATBOTHUB_LOADED then
            if not CHATBOTHUB_PREMIUM and u135 then
                u1:MakeNotification({
                    Name = 'Error',
                    Content = 'You need to have premium to use this feature!',
                    Image = 'rbxassetid://6723839910',
                    Time = 3,
                })
                u130()
            end

            _G.CHATBOTHUB_CUSTOMPROMPT = p144
        end
    end,
})

u130 = function()
    u135 = false

    u145:Set(false)
    wait(0.3)

    u135 = true
end

local function u146() end

v93:AddTextbox({
    Name = 'Enter custom prompt here: ',
    Default = '',
    TextDisappear = true,
    Callback = function(p147)
        if _G.CHATBOTHUB_LOADED then
            if CHATBOTHUB_PREMIUM then
                _G.CHATBOTHUB_CUSTOMPROMPTTEXT = p147

                u146()
            else
                u1:MakeNotification({
                    Name = 'Error',
                    Content = 'You need to have premium to use this feature!',
                    Image = 'rbxassetid://6723839910',
                    Time = 3,
                })
            end
        end
    end,
})

local _CustomPrompt = v93:AddParagraph('Custom Prompt', _G.CHATBOTHUB_CUSTOMPROMPTTEXT)

u146 = function()
    _CustomPrompt:Set(_G.CHATBOTHUB_CUSTOMPROMPTTEXT)
end

local function u149(_) end

v94:AddButton({
    Name = 'Clear chat',
    Callback = function()
        u149('')
    end,
})

local u151 = v93:AddDropdown({
    Name = 'Custom AIs',
    Description = 'Your saved custom AIs',
    Default = '',
    Options = getKeys(_G.CHATBOTHUB_CUSTOMAIS),
    Callback = function(p150)
        _G.CHATBOTHUB_CUSTOMPROMPTTEXT = _G.CHATBOTHUB_CUSTOMAIS[p150]

        u146()
    end,
})

v93:AddTextbox({
    Name = 'Save custom prompt with name: ',
    Default = '',
    TextDisappear = true,
    Callback = function(p152)
        if p152 ~= '' and _G.CHATBOTHUB_CUSTOMPROMPTTEXT ~= '' then
            u81(p152:gsub(':', ' '):gsub(',', ' '), _G.CHATBOTHUB_CUSTOMPROMPTTEXT:gsub(':', ' '):gsub(',', ' '))
            u151:Refresh(getKeys(_G.CHATBOTHUB_CUSTOMAIS), true)
        end
    end,
})

local u153 = ''
local _AIsanswer = v94:AddParagraph("AI's answer", '')

v94:AddButton({
    Name = 'Copy the answer',
    Description = 'Click to copy the full answer',
    Callback = function()
        u1:MakeNotification({
            Name = 'ChatBot response',
            Content = 'ChatBot response copied to clipboard',
            Time = 3,
            Image = 'rbxassetid://10337369764',
        })
        setclipboard(u153)
    end,
})

u149 = function(p155)
    u153 = p155

    _AIsanswer:Set(p155)
end

local function u156(_)
    return ''
end
local function u157(_) end

v94:AddTextbox({
    Name = 'Message',
    Default = '',
    TextDisappear = true,
    Callback = function(p158)
        local v159 = _HttpService:UrlEncode(p158)
        local v160 = _HttpService:UrlEncode(u156(_LocalPlayer))
        local v161 = _HttpService:UrlEncode(_LocalPlayer.DisplayName)
        local v162 = _HttpService:UrlEncode(_G.CHATBOTHUB_Character)
        local v163 = _HttpService:UrlEncode(_G.CHATBOTHUB_AI_MODEL)
        local v164

        if CHATBOTHUB_PREMIUM and _G.CHATBOTHUB_CUSTOMPROMPT then
            v162 = _HttpService:UrlEncode(_G.CHATBOTHUB_CUSTOMPROMPTTEXT)
            v164 = 'yes'
        else
            v164 = 'no'
        end

        local v165 = game:HttpGet('https://guerric.pythonanywhere.com/chat?msg=' .. v159 .. '&user=' .. v161 .. '&key=' .. _G.CHATBOTHUB_KEY .. '&history=' .. v160 .. '&ai=' .. v162 .. '&uid=' .. _LocalPlayer.UserId .. '&custom=' .. v164 .. '&model=' .. v163 .. '&lang=' .. _G.CHATBOTHUB_LANGUAGE .. '&long=yes&tta=no&version=' .. VERSION)

        if responseText ~= '' then
            u157(_LocalPlayer, p158, v165)

            _G.CHATBOTHUB_CREDITS = _G.CHATBOTHUB_CREDITS - u20[_G.CHATBOTHUB_AI_MODEL]

            u1:MakeNotification({
                Name = tostring(u20[_G.CHATBOTHUB_AI_MODEL]) .. ' points used',
                Content = tostring(_G.CHATBOTHUB_CREDITS) .. ' points left',
                Time = 1,
            })
            u101:Set(_G.CHATBOTHUB_CREDITS)
            u149(v165)
        end
    end,
})
v95:AddTextbox({
    Name = 'Key',
    Default = '',
    TextDisappear = true,
    Callback = function(p166)
        if _G.CHATBOTHUB_LOADED then
            u62(p166)
        end
    end,
})
v95:AddButton({
    Name = 'Official Discord server',
    Description = 'Click to copy the link',
    Callback = function()
        u1:MakeNotification({
            Name = 'Discord',
            Content = 'Discord link copied to clipboard',
            Time = 3,
            Image = 'rbxassetid://10337369764',
        })
        setclipboard('https://discord.gg/MJagjEv9VX')
    end,
})
v95:AddButton({
    Name = 'Chat bypass by Guerric',
    Description = 'Click to execute the script',
    Callback = function()
        u1:MakeNotification({
            Name = 'Chat bypass by Guerric',
            Content = 'Chat bypass script launched',
            Time = 3,
            Image = 'rbxassetid://7115671043',
        })
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Guerric9018/chat_bypass/main/main.lua'))()
    end,
})
v95:AddButton({
    Name = 'Anti chat logger',
    Description = 'Click to execute the script',
    Callback = function()
        if string.sub(identifyexecutor(), 1, 6):lower() == 'celery' then
            print('Celery detected, no anti-chat logger. Use with caution!')
            u1:MakeNotification({
                Name = 'Error',
                Content = 'You are using Celery, which does not support the anti chat logger.',
                Image = 'rbxassetid://16661795528',
                Time = 3,
            })
        else
            loadstring(game:HttpGet('https://raw.githubusercontent.com/AnthonyIsntHere/anthonysrepository/main/scripts/AntiChatLogger.lua', true))()
            u1:MakeNotification({
                Name = 'Success',
                Content = 'Anti chat logger launched!',
                Image = 'rbxassetid://7115671043',
                Time = 3,
            })
        end
    end,
})
v95:AddButton({
    Name = 'Delete saved AIs',
    Description = 'This will instantly delete all of your saved custom AIs',
    Callback = function()
        if writeFileAvailable() then
            writefile('chatbothub_ais.cb', '')

            _G.CHATBOTHUB_CUSTOMAIS = {}

            u151:Refresh(getKeys(_G.CHATBOTHUB_CUSTOMAIS), true)
        end

        u1:MakeNotification({
            Name = 'Success',
            Content = 'AIs were successfully deleted!',
            Image = 'rbxassetid://7115671043',
            Time = 3,
        })
    end,
})
v96:AddParagraph('Help', '<b>\nIf you encounter issues. Please check the following:</b>\n\n<font color="rgb(255, 0, 0)"><b>\u{2022} Have you logged in?</b></font> Have you put your key in the \'more\' tab? If not, go get your key on Discord then come back.\n<font color="rgb(255, 0, 0)"><b>\u{2022} Have you set \'Running\' on in the main tab?</b></font>\n<font color="rgb(255, 0, 0)"><b>\u{2022} Do you have enough points to generate responses?</b></font>\n\n<b>If nothing works please ask your question in the Discord server.</b>')
u1:Init()

local function u190(p167, p168, p169, p170, p171)
    if _G.CHATBOTHUB_AUTOMOVING then
        u7 = 20
    end

    local v172 = _HttpService:UrlEncode(p167)

    userDisplayURI = _HttpService:UrlEncode(p168:gsub('%d+', ''))

    local v173 = _HttpService:UrlEncode(p170)
    local v174 = _HttpService:UrlEncode(_G.CHATBOTHUB_Character)
    local v175 = _HttpService:UrlEncode(_G.CHATBOTHUB_AI_MODEL)
    local v176

    if CHATBOTHUB_PREMIUM and _G.CHATBOTHUB_CUSTOMPROMPT then
        v174 = _HttpService:UrlEncode(_G.CHATBOTHUB_CUSTOMPROMPTTEXT)
        v176 = 'yes'
    else
        v176 = 'no'
    end

    local v177 = game:HttpGet('https://guerric.pythonanywhere.com/chat?msg=' .. v172 .. '&user=' .. userDisplayURI .. '&key=' .. _G.CHATBOTHUB_KEY .. '&history=' .. v173 .. '&ai=' .. v174 .. '&uid=' .. p169 .. '&custom=' .. v176 .. '&model=' .. v175 .. '&lang=' .. _G.CHATBOTHUB_LANGUAGE .. '&long=no&tta=no&version=' .. VERSION)

    if _G.CHATBOTHUB_CHAT_BYPASS then
        v177 = translate(v177)
    end
    if _G.CHATBOTHUB_TTA then
        ttaResponse = game:HttpGet('https://guerric.pythonanywhere.com/chat?msg=' .. v172 .. '&user=' .. userDisplayURI .. '&key=' .. _G.CHATBOTHUB_KEY .. '&history=' .. v173 .. '&ai=' .. v174 .. '&uid=' .. p169 .. '&custom=' .. v176 .. '&model=' .. v175 .. '&lang=' .. _G.CHATBOTHUB_LANGUAGE .. '&long=no&tta=yes&version=' .. VERSION)

        u59(ttaResponse)
    end

    local _IdontknowwhatyouresayingPleaseteachme = v177:gsub('i love you', 'ily'):gsub('wtf', 'wt$'):gsub('zex', 'zesty'):gsub('\n', ' '):gsub('I love you', 'ily'):gsub("I don't know what you're saying. Please teach me.", 'I do not understand, try saying it without emojis and/or special characters.')

    if _G.CHATBOTHUB_KEY == '6gfjlCulKBRmJVYb' then
        _IdontknowwhatyouresayingPleaseteachme = _IdontknowwhatyouresayingPleaseteachme:gsub('[%.,%?:;!"\']', '')
    end
    if _IdontknowwhatyouresayingPleaseteachme ~= '' then
        u157(p171, p167, _IdontknowwhatyouresayingPleaseteachme)
        wait()

        local v179 = not _G.CHATBOTHUB_BOTFORMAT and 0 or 12 + #p168
        local v180 = _G.CHATBOTHUB_MAX_MESSAGE_LENGTH - v179
        local v181 = math.ceil(#_IdontknowwhatyouresayingPleaseteachme / v180)
        local v182 = _G.CHATBOTHUB_TTA and 1.5 or 1

        _G.CHATBOTHUB_CREDITS = _G.CHATBOTHUB_CREDITS - u20[_G.CHATBOTHUB_AI_MODEL] * v182

        u1:MakeNotification({
            Name = tostring(math.floor(u20[_G.CHATBOTHUB_AI_MODEL] * v182)) .. ' points used',
            Content = tostring(_G.CHATBOTHUB_CREDITS) .. ' points left',
            Time = 1,
        })
        u101:Set(_G.CHATBOTHUB_CREDITS)

        for v183 = 1, v181 do
            local v184 = (v183 - 1) * v180 + 1
            local v185 = math.min(v183 * v180, #_IdontknowwhatyouresayingPleaseteachme)
            local v186 = string.sub(_IdontknowwhatyouresayingPleaseteachme, v184, v185)
            local _ = _G.CHATBOTHUB_BOTFORMAT
            local v187 = ' ' .. v183 .. '/' .. v181
            local v188 = v181 == 1 and '' or v187
            local v189 = (not _G.CHATBOTHUB_BOTFORMAT or v183 ~= 1) and '' or '[ChatBot]: ' .. p168 .. ', '

            u86(v189 .. v186 .. v188)

            if not _G.CHATBOTHUB_DELAYED_CHAT then
                u11(v189 .. v186 .. v188)
            end

            wait(0.1)
        end
    end
end

local _Players2 = game:GetService('Players')

local function u193(p192)
    print(u8)
    print(table.concat(u8[p192].buffer, ' '))
    wait(3)

    if _G.CHATBOTHUB_KEY == '6gfjlCulKBRmJVYb' then
        wait(7)
    end
    if u8[p192] then
        u190(table.concat(u8[p192].buffer, ' '), p192.DisplayName, _LocalPlayer.UserId, u156(p192), p192)

        u8[p192].buffer = {}
        u8[p192].timerStarted = false
    end
end

local u194 = {}
local u195 = 7
local u196 = 10

local function u200(p197)
    local v198 = u194[p197]
    local v199 = tick()

    while#v198 > 0 and u196 < v199 - v198[1] do
        table.remove(v198, 1)
    end

    return u195 <= #v198
end
local function u202(p201)
    if not u194[p201] then
        u194[p201] = {}
    end

    table.insert(u194[p201], tick())

    if u200(p201) then
        print(p201.Name .. ' (' .. p201.DisplayName .. ') is spamming and has been blacklisted!')
        u102(p201.Name)
    end
end

local u203 = {}
local u204 = 4

u157 = function(p205, p206, p207)
    if not u203[p205] then
        u203[p205] = {}
    end

    local v208 = u203[p205]
    local v209 = string.sub(p206, 1, 100)
    local v210 = string.sub(p207, 1, 100)

    table.insert(v208, 'Previous user message: ' .. v209)
    table.insert(v208, 'Previous AI assistant message: ' .. v210)

    if u204 < #v208 then
        table.remove(v208, 1)
    end
    if u204 < #v208 then
        table.remove(v208, 1)
    end
end
u127 = function()
    local v211 = _Players2
    local v212, v213, v214 = ipairs(v211:GetPlayers())

    while true do
        local v215

        v214, v215 = v212(v213, v214)

        if v214 == nil then
            break
        end

        u203[v215] = {}
    end
end
u156 = function(p216)
    if not u203[p216] then
        u203[p216] = {}
    end

    return table.concat(u203[p216], ' --> ')
end

local function u218(p217)
    u8[p217] = {
        buffer = {},
        timerStarted = false,
    }
    u194[p217] = {}
    u203[p217] = {}
end

local v219 = _Players2
local v220, v221, v222 = ipairs(_Players2.GetPlayers(v219))
local u223 = u139
local v224 = u62
local v225 = u151
local u226 = u101
local u227 = u130
local u228 = u156
local u229 = u190
local u230 = u203
local u231 = u194
local u232 = _Players2

while true do
    local v233

    v222, v233 = v220(v221, v222)

    if v222 == nil then
        break
    end

    u218(v233)
end

u232.PlayerAdded:Connect(function(p234)
    u218(p234)
end)
u232.PlayerRemoving:Connect(function(p235)
    u8[p235] = nil
    u231[p235] = nil
    u230[p235] = nil
end)

if not v6 then
    if v10 == 0 then
        u232.PlayerChatted:Connect(function(_, p236, p237)
            if _G.CHATBOTHUB_CUSTOMPROMPT and not CHATBOTHUB_PREMIUM then
                u227()
            end
            if CHATBOTHUB_LOGIN then
                if _G.CHATBOTHUB_BLACKLISTED[p236.Name] and not _G.CHATBOTHUB_WHITELIST or _G.CHATBOTHUB_WHITELIST and not _G.CHATBOTHUB_BLACKLISTED[p236.Name] then
                    return
                elseif _G.CHATBOTHUB_CREDITS ~= 0 then
                    if #p237 > 1 then
                        if _G.CHATBOTHUB_ON and ((_LocalPlayer.Character.HumanoidRootPart.Position - p236.Character.HumanoidRootPart.Position).magnitude <= _G.CHATBOTHUB_MaxDistance and (p236.Name ~= _LocalPlayer.Name and string.sub(p237, 1, 1) ~= '#')) then
                            u202(p236)

                            if _G.CHATBOTHUB_BUFFER then
                                table.insert(u8[p236].buffer, p237)

                                if not u8[p236].timerStarted then
                                    u8[p236].timerStarted = true

                                    coroutine.wrap(function()
                                        u193(p236)
                                    end)()
                                end

                                return
                            end

                            u229(p237, p236.DisplayName, _LocalPlayer.UserId, u228(p236), p236)
                        end
                    end
                else
                    if _G.CHATBOTHUB_ON then
                        u226:Set(0)
                        u1:MakeNotification({
                            Name = 'Alert',
                            Content = 'No points left on your account! If you think this is an error, please login again.',
                            Time = 3,
                            Image = 'rbxassetid://14895395597',
                        })
                    end

                    return
                end
            else
                return
            end
        end)
    else
        game:GetService('TextChatService').OnIncomingMessage = function(p238)
            if p238.TextSource then
                local u239 = u232:GetPlayerByUserId(p238.TextSource.UserId)

                if u239 then
                    if p238.Status == Enum.TextChatMessageStatus.Success then
                        local _Text = p238.Text

                        if _G.CHATBOTHUB_CUSTOMPROMPT and not CHATBOTHUB_PREMIUM then
                            u227()
                        end
                        if CHATBOTHUB_LOGIN then
                            if _G.CHATBOTHUB_BLACKLISTED[u239.Name] and not _G.CHATBOTHUB_WHITELIST or _G.CHATBOTHUB_WHITELIST and not _G.CHATBOTHUB_BLACKLISTED[u239.Name] then
                                return
                            elseif _G.CHATBOTHUB_CREDITS ~= 0 then
                                if #_Text > 1 then
                                    if _G.CHATBOTHUB_ON and ((_LocalPlayer.Character.HumanoidRootPart.Position - u239.Character.HumanoidRootPart.Position).Magnitude <= _G.CHATBOTHUB_MaxDistance and (u239.Name ~= _LocalPlayer.Name and string.sub(_Text, 1, 1) ~= '#')) then
                                        u202(u239)

                                        if _G.CHATBOTHUB_BUFFER then
                                            table.insert(u8[u239].buffer, _Text)

                                            if not u8[u239].timerStarted then
                                                u8[u239].timerStarted = true

                                                coroutine.wrap(function()
                                                    u193(u239)
                                                end)()
                                            end

                                            return
                                        end

                                        u229(_Text, u239.DisplayName, _LocalPlayer.UserId, u228(u239), u239)
                                    end

                                    return nil
                                end
                            elseif _G.CHATBOTHUB_ON then
                                u226:Set(0)
                                u1:MakeNotification({
                                    Name = 'Alert',
                                    Content = 'No points left on your account! If you think this is an error, please login again.',
                                    Time = 3,
                                    Image = 'rbxassetid://14895395597',
                                })
                            end
                        else
                            return
                        end
                    else
                        return
                    end
                else
                    return
                end
            else
                return
            end
        end
    end
end

local u241 = _LocalPlayer
local _PathfindingService = game:GetService('PathfindingService')

local function u259(p243)
    local _Humanoid = _LocalPlayer.Character.Humanoid
    local _HumanoidRootPart2 = _LocalPlayer.Character.HumanoidRootPart
    local _Position = p243.Character.HumanoidRootPart.Position
    local u247 = _PathfindingService:CreatePath()

    local function u248()
        u247 = _PathfindingService:CreatePath()

        u247:ComputeAsync(_HumanoidRootPart2.Position, _Position)

        return u247:GetWaypoints()
    end

    local u249 = u248()
    local v250, v251, v252 = pairs(u249)
    local u253 = _Position
    local u254 = 3

    while true do
        local u255, v256 = v250(v251, v252)

        if u255 == nil then
            break
        end

        v252 = u255

        _Humanoid:MoveTo(v256.Position)

        if v256.Action == Enum.PathWaypointAction.Jump then
            _Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end

        local u257 = nil

        u257 = _Humanoid.MoveToFinished:Connect(function(p258)
            if p258 then
                if u254 < (newDestination - u253).magnitude then
                    print('Target player moved, recalculating path...')

                    u253 = newDestination
                    u249 = u248()
                    u255 = 1
                end

                u257:Disconnect()
            else
                warn('Movement interrupted!')
                u257:Disconnect()
            end
        end)
    end
end

spawn(function()
    while true do
        local v263, v264 = pcall(function()
            if _G.CHATBOTHUB_AUTOMOVING then
                if CHATBOTHUB_PREMIUM == 0 then
                    u223()

                    return
                end
                if u7 > 0 then
                    u7 = u7 - 1
                else
                    local v260 = game:GetService('Players'):GetPlayers()

                    if #v260 > 0 then
                        local v261 = v260[math.random(1, #v260)]

                        while v261 == u241 or (v261 == _LocalPlayer or (v261.Character == nil or (_LocalPlayer.Character.HumanoidRootPart.Position - v261.Character.HumanoidRootPart.Position).magnitude >= _G.CHATBOTHUB_AUTOMOVINGMAXDISTANCE)) do
                            print(v261)

                            local v262 = game:GetService('Players'):GetPlayers()

                            if #v262 > 0 then
                                v261 = v262[math.random(1, #v262)]
                            end

                            wait(0.1)

                            _G.CHATBOTHUB_AUTOMOVINGMAXDISTANCE = _G.CHATBOTHUB_AUTOMOVINGMAXDISTANCE + 1
                        end

                        print('moving to ' .. v261.Name)
                        u259(v261)
                        u229('hi', v261.DisplayName, _LocalPlayer.UserId, u228(v261), v261)

                        u241 = v261
                        _G.CHATBOTHUB_AUTOMOVINGMAXDISTANCE = 30
                        u7 = 20
                    end
                end
            end
        end)

        if not v263 then
            warn('An error occurred: ' .. tostring(v264))
        end

        wait(1)
    end
end)

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 70, 0, 40)
_TextButton.Position = UDim2.new(0, 10, 1, -160)
_TextButton.BackgroundColor3 = Color3.new(0.2, 0.2, 0.2)
_TextButton.TextColor3 = Color3.new(1, 1, 1)
_TextButton.Text = 'Toggle ChatbotHub'
_TextButton.Parent = _ScreenGui
_TextButton.TextWrapped = true
_TextButton.Font = Enum.Font.Code

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0.2, 0)
_UICorner.Parent = _TextButton

_TextButton.MouseButton1Click:Connect(function()
    u1:Switch()
end)

_G.CHATBOTHUB_LOADED = true

if writeFileAvailable() then
    local v267, v268 = pcall(function()
        return readfile('chatbothub_key.cb')
    end)

    if v267 and v268 ~= nil then
        v224(readfile('chatbothub_key.cb'))
    end
end

v77()
v225:Refresh(getKeys(_G.CHATBOTHUB_CUSTOMAIS), true)
