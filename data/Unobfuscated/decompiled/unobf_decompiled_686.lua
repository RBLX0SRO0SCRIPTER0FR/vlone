
local _RunService = game:GetService('RunService')
local u2 = 0

_RunService.RenderStepped:Connect(function(p3)
    u2 = math.floor(1 / p3)
end)

local _ = game.PlaceId
local _ = game.JobId
local _Name = game.Players.LocalPlayer.Name
local _YmdHMS = os.date('%Y-%m-%d %H:%M:%S')
local v6 = {}
local v7 = {}
local v8 = {
    title = ' <a:3160botdiscord:1259040301914259556> Someone Executed : [ Naoki Hub ]',
    description = '\u{226b} [ Status Game ] \u{226a}',
    color = tonumber(7498202),
}
local v9 = {}
local v10 = {
    name = '```Username```',
    value = '```' .. _Name .. '```',
    inline = true,
}
local v11 = {
    name = '```Game Name:```',
    value = game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name,
    inline = true,
}

__set_list(v9, 1, {
    v10,
    v11,
    {
        name = '```**Executor**```',
        value = '```' .. identifyexecutor() .. '```',
        inline = true,
    },
    {
        name = '```FPS```',
        value = tostring(u2),
        inline = true,
    },
    {
        name = '```Execution Time```',
        value = '```' .. _YmdHMS .. '```',
        inline = true,
    },
})

v8.fields = v9

__set_list(v7, 1, {v8})

v6.embeds = v7

local v12 = game:GetService('HttpService'):JSONEncode(v6);

(http_request or request or (HttpPost or syn.request))({
    Url = 'https://discordapp.com/api/webhooks/1335838807408513065/kSc8lOb0omyiI6uKqzwODVFxGZomgsveFGiLXIFR0yXN9CKZVQav2_170XxiWI2KOP9p',
    Body = v12,
    Method = 'POST',
    Headers = {
        ['Content-Type'] = 'application/json',
    },
})

local u13 = loadstring(game:HttpGet('https://cdn.keyguardian.org/library/v1.0.0.lua'))()
local u14 = '0af54117e3364e7ba5a1fcbcb1d107f6'

u13.Set({
    publicToken = '8e2b5c44fe784e2985d22e4b4cc7a2cc',
    privateToken = 'a125d45d836d4f70bf0d3c396bc91aa0',
    trueData = u14,
    falseData = '8b3047893d3944e595a74c4422eb5913',
})

local v15 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()

local function u24(p16, p17, p18)
    local _ScreenGui = Instance.new('ScreenGui')
    local _Frame = Instance.new('Frame')
    local _UICorner = Instance.new('UICorner')
    local _TextLabel = Instance.new('TextLabel')
    local _TextLabel2 = Instance.new('TextLabel')

    _ScreenGui.Parent = game.CoreGui
    _ScreenGui.Name = 'CustomNotification'
    _Frame.Parent = _ScreenGui
    _Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _Frame.Position = UDim2.new(1, -320, 1, -120)
    _Frame.Size = UDim2.new(0, 300, 0, 100)
    _Frame.AnchorPoint = Vector2.new(1, 1)
    _Frame.BackgroundTransparency = 0.1
    _UICorner.Parent = _Frame
    _UICorner.CornerRadius = UDim.new(0, 12)
    _TextLabel.Parent = _Frame
    _TextLabel.Size = UDim2.new(1, -20, 0, 30)
    _TextLabel.Position = UDim2.new(0, 10, 0, 5)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Text = p16
    _TextLabel.Font = Enum.Font.GothamBold
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.TextSize = 16
    _TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel2.Parent = _Frame
    _TextLabel2.Size = UDim2.new(1, -20, 0, 60)
    _TextLabel2.Position = UDim2.new(0, 10, 0, 40)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Text = p17
    _TextLabel2.Font = Enum.Font.Gotham
    _TextLabel2.TextColor3 = Color3.fromRGB(200, 200, 200)
    _TextLabel2.TextSize = 14
    _TextLabel2.TextWrapped = true
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel2.TextYAlignment = Enum.TextYAlignment.Top

    task.delay(p18 or 5, function()
        _ScreenGui:Destroy()
    end)
end

local u25 = 'Key_Naoki.txt'

local function u27(p26)
    writefile(u25, p26)
end

local u28 = (function()
    if isfile(u25) then
        return readfile(u25)
    else
        return nil
    end
end)()
local v29

if u28 then
    v29 = u13.validateDefaultKey(u28) == u14
else
    v29 = false
end
if v29 then
    print('Key Valid, Run Script...')
    loadstring(game:HttpGet('https://raw.githubusercontent.com/HieuNeMn/Script/refs/heads/main/Hub.Lua'))()
else
    local u30 = v15:CreateWindow({
        Title = 'Key System',
        SubTitle = 'Naoki Hub',
        TabWidth = 160,
        Size = UDim2.fromOffset(580, 340),
        Acrylic = false,
        Theme = 'Darker',
        MinimizeKey = Enum.KeyCode.RightAlt,
    })
    local v31 = {}
    local v32 = u30

    v31.KeySys = u30.AddTab(v32, {
        Title = 'Key System',
        Icon = 'key',
    })

    v31.KeySys:AddInput('Input', {
        Title = 'Enter Key',
        Description = 'Enter Key Here',
        Default = '',
        Placeholder = 'Enter key\u{2026}',
        Numeric = false,
        Finished = false,
        Callback = function(p33)
            u28 = p33
        end,
    })
    v31.KeySys:AddButton({
        Title = 'Check Key',
        Description = 'Enter Key before pressing this button',
        Callback = function()
            if u28 == '' or not u28 then
                u24('Key System', 'Please enter a key before checking!', 5)
            elseif u13.validateDefaultKey(u28) ~= u14 then
                u24('Key System', 'Invalid key! Please try again.', 5)
            else
                u24('Key System', 'Key is valid! Script is starting...', 5)
                u27(u28)
                u30:Minimize()
                wait(0.5)
                loadstring(game:HttpGet('https://raw.githubusercontent.com/HieuNeMn/Script/refs/heads/main/Hub.Lua'))()
            end
        end,
    })
    v31.KeySys:AddButton({
        Title = 'Get Key',
        Description = 'Get Key here',
        Callback = function()
            setclipboard(u13.getLink())
            u24('Key System', 'Key link copied to clipboard!', 5)
        end,
    })
    v31.KeySys:AddButton({
        Title = 'How To Get Key',
        Description = 'Instructions to get a key',
        Callback = function()
            setclipboard('https://streamable.com/ykcw5e')
            u24('How To Get Key', 'Link copied to clipboard!', 5)
        end,
    })

    local v34 = u30

    u30.SelectTab(v34, 1)
end
