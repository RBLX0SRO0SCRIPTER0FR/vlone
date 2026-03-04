
local _TeleportService = game:GetService('TeleportService')
local _HttpService = game:GetService('HttpService')
local _Players = game:GetService('Players')
local _PlaceId = game.PlaceId
local _LocalPlayer = _Players.LocalPlayer
local u6 = {
    DelayBetweenHops = 2,
    MaxAttempts = 10,
    AvoidCurrentServer = true,
    HopDelaySeconds = 10,
}

local function u18()
    local v7 = 0
    local u8 = ''
    local v9 = {}

    while true do
        v7 = v7 + 1

        local v11, v12 = pcall(function()
            local _httpsgamesrobloxcomv1gamessserversPublicsortOrderAsclimit100cursors = string.format('https://games.roblox.com/v1/games/%s/servers/Public?sortOrder=Asc&limit=100&cursor=%s', _PlaceId, u8)

            return _HttpService:JSONDecode(game:HttpGet(_httpsgamesrobloxcomv1gamessserversPublicsortOrderAsclimit100cursors))
        end)

        if v11 and v12 then
            break
        end

        warn('[ServerHop] Kh\u{f4}ng th\u{1ec3} l\u{1ea5}y danh s\u{e1}ch servers. Th\u{1eed} l\u{1ea1}i...')
        task.wait(2)

        if u8 == '' or u6.MaxAttempts <= v7 then
            return v9
        end
    end

    local v13, v14, v15 = pairs(v12.data)

    while true do
        local v16

        v15, v16 = v13(v14, v15)

        if v15 == nil then
            break
        end
        if (v16.playing or 0) < (v16.maxPlayers or 0) and ((not u6.AvoidCurrentServer or v16.id ~= game.JobId) and true or false) then
            table.insert(v9, v16.id)
        end
    end

    local _nextPageCursor = v12.nextPageCursor

    if _nextPageCursor then
        u8 = _nextPageCursor
    else
        u8 = ''
    end
end
local function u23()
    print('[ServerHop] \u{110}ang t\u{ec}m server m\u{1edb}i...')

    local v19 = u18()

    if #v19 == 0 then
        warn('[ServerHop] Kh\u{f4}ng t\u{ec}m th\u{1ea5}y server kh\u{1ea3} d\u{1ee5}ng!')

        return false
    end

    local u20 = v19[math.random(1, #v19)]

    print(string.format('[ServerHop] \u{110}ang chuy\u{1ec3}n \u{111}\u{1ebf}n server m\u{1edb}i... (%d servers kh\u{1ea3} d\u{1ee5}ng)', #v19))

    local v21, v22 = pcall(function()
        _TeleportService:TeleportToPlaceInstance(_PlaceId, u20, _LocalPlayer)
    end)

    if v21 then
        return true
    end

    warn('[ServerHop] L\u{1ed7}i khi chuy\u{1ec3}n server: ' .. tostring(v22))

    return false
end
local function u26(p24)
    local v25 = 0

    while true do
        v25 = v25 + 1

        if p24 then
            p24(string.format('\u{110}ang hop... (th\u{1eed} %d)', v25))
        end
        if u23() then
            if p24 then
                p24('\u{110}\u{e3} g\u{1eed}i y\u{ea}u c\u{1ea7}u teleport...')
            end

            return true
        end
        if p24 then
            p24(string.format('Th\u{1ea5}t b\u{1ea1}i, th\u{1eed} l\u{1ea1}i sau %ds...', u6.DelayBetweenHops))
        end

        task.wait(u6.DelayBetweenHops)
    end
end

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'HopTimerGui'
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.ResetOnSpawn = false
_ScreenGui.Parent = game:GetService('CoreGui')

local _Frame = Instance.new('Frame')

_Frame.Name = 'TimerContainer'
_Frame.Parent = _ScreenGui
_Frame.AnchorPoint = Vector2.new(1, 0)
_Frame.Position = UDim2.new(1, -12, 0, 12)
_Frame.Size = UDim2.new(0, 220, 0, 48)
_Frame.BackgroundColor3 = Color3.fromRGB(246, 247, 250)
_Frame.BorderSizePixel = 0

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 10)
_UICorner.Parent = _Frame

local _UIStroke = Instance.new('UIStroke')

_UIStroke.Thickness = 1
_UIStroke.Color = Color3.fromRGB(210, 214, 220)
_UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
_UIStroke.Parent = _Frame

local _Frame2 = Instance.new('Frame')

_Frame2.Name = 'Shadow'
_Frame2.Parent = _Frame
_Frame2.ZIndex = _Frame.ZIndex - 1
_Frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame2.BorderSizePixel = 0
_Frame2.Position = UDim2.new(0, 2, 0, 2)
_Frame2.Size = UDim2.new(1, 6, 1, 6)
_Frame2.BackgroundTransparency = 0.9

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 12)
_UICorner2.Parent = _Frame2

local _UIPadding = Instance.new('UIPadding')

_UIPadding.PaddingLeft = UDim.new(0, 14)
_UIPadding.PaddingRight = UDim.new(0, 14)
_UIPadding.Parent = _Frame

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Name = 'HopTimerLabel'
_TextLabel.Parent = _Frame
_TextLabel.BackgroundTransparency = 1
_TextLabel.Size = UDim2.new(1, 0, 1, 0)
_TextLabel.Font = Enum.Font.GothamSemibold
_TextLabel.TextScaled = false
_TextLabel.TextSize = 22
_TextLabel.TextColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.TextXAlignment = Enum.TextXAlignment.Center
_TextLabel.TextYAlignment = Enum.TextYAlignment.Center
_TextLabel.Text = '00:00 / 00:10'

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Parent = _Frame
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Size = UDim2.new(0, 28, 1, 0)
_TextLabel2.Position = UDim2.new(0, -4, 0, 0)
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.Text = '\u{23f3}'
_TextLabel2.TextSize = 20
_TextLabel2.TextColor3 = Color3.fromRGB(0, 0, 0)

local function u40(p36)
    local v37 = math.max(0, math.floor(p36))
    local v38 = math.floor(v37 / 60)
    local v39 = v37 % 60

    return string.format('%02d:%02d', v38, v39)
end
local function u42(p41)
    _TextLabel.Text = p41
end

task.spawn(function()
    local _HopDelaySeconds = u6.HopDelaySeconds
    local v44 = 0

    while v44 < _HopDelaySeconds do
        _TextLabel.Text = string.format('%s / %s', u40(v44), u40(_HopDelaySeconds))

        task.wait(1)

        v44 = v44 + 1
    end

    u42('\u{110}\u{1ee7} 10 gi\u{e2}y \u{2022} chu\u{1ea9}n b\u{1ecb} hop\u{2026}')
    task.wait(0.5)
    u26(function(p45)
        u42(p45)
    end)
end)
