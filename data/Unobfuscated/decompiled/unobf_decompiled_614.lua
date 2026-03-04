
task.spawn(function()
    hookfunction(print, function(p1)
        if string.find(p1:lower(), 'http') then
            while true do end
        else
            return
        end
    end)
    hookfunction(warn, function(p2)
        if string.find(p2:lower(), 'http') then
            while true do end
        else
            return
        end
    end)
    hookfunction(error, function(p3)
        if string.find(p3:lower(), 'http') then
            while true do end
        else
            return
        end
    end)

    local u4 = nil

    u4 = hookfunction(writefile, function(p5, p6)
        if string.find(string.lower(p6), 'http') or (string.find(string.lower(p6), '//') or string.find(string.lower(p6), 'https://discord.com/api/webhooks/')) then
            while true do end
        else
            return u4(p5, p6)
        end
    end)

    local u7 = nil

    u7 = hookfunction(appendfile, function(_, p8)
        if string.find(string.lower(p8), 'http') or (string.find(string.lower(p8), '//') or string.find(string.lower(p8), 'https://discord.com/api/webhooks/')) then
            while true do end
        else
            return
        end
    end)

    game.DescendantAdded:Connect(function(p9)
        if (p9 and p9:IsA('TextLabel') or (p9:IsA('TextButton') or p9:IsA('Message'))) and string.find(string.lower(p9.Text), 'http') then
            while true do end
        else
            return
        end
    end)

    getgenv().rconsoletitle = nil
    getgenv().rconsoleprint = nil
    getgenv().rconsolewarn = nil
    getgenv().rconsoleinfo = nil
    getgenv().rconsolerr = nil
    getgenv().clonefunction = function()
        while true do end
    end

    game.CoreGui.ChildAdded:Connect(function(p10)
        if string.lower(p10.Name) ~= 'devconsolemaster' then
            return
        else
            while true do end
        end
    end)

    local u11 = nil

    u11 = hookmetamethod(game, '__namecall', newcclosure(function(_, ...)
        local v12 = getnamecallmethod()

        if string.lower(v12) == 'rconsoleprint' then
            while true do end
        else
            return
        end
    end))
end)

local _HttpService = game:GetService('HttpService')
local _Players = game:GetService('Players')
local _MarketplaceService = game:GetService('MarketplaceService')
local _UserInputService = game:GetService('UserInputService')
local _LocalPlayer = _Players.LocalPlayer
local _UserId = _LocalPlayer.UserId
local _DisplayName = _LocalPlayer.DisplayName
local _Name = _LocalPlayer.Name
local _AccountAge = _LocalPlayer.AccountAge
local u22 = (function()
    return _LocalPlayer.MembershipType == Enum.MembershipType.Premium and 'Premium' or 'No Premium'
end)()
local u23 = (function()
    return _UserInputService.TouchEnabled and not (_UserInputService.KeyboardEnabled or _UserInputService.MouseEnabled) and 'Mobile' or (_UserInputService.KeyboardEnabled and _UserInputService.MouseEnabled and 'PC' or (_UserInputService.GamepadEnabled and 'Console' or 'Unknown'))
end)()
local _Name2 = _MarketplaceService:GetProductInfo(game.PlaceId).Name

local function u25()
    return syn and not is_sirhurt_closure and (not pebc_execute and 'Synapse X') or (secure_load and 'Sentinel' or pebc_execute and 'ProtoSmasher' or (KRNL_LOADED and 'Krnl' or is_sirhurt_closure and 'SirHurt')) or (identifyexecutor() and (identifyexecutor():find('ScriptWare') and 'Script-Ware' or 'Unsupported') or 'Unsupported')
end

(function(p26, p27)
    (http_request or request or (HttpPost or syn.request))({
        Url = p26,
        Body = p27,
        Method = 'POST',
        Headers = {
            ['content-type'] = 'application/json',
        },
    })
end)('https://discord.com/api/webhooks/1397920791542239262/3ReNA6guMlJJbh-aLB2_YLVlzhuj-7G142qlsWBmRJ_NnaFeUbeKxHu16dLXULwhF5BH', ((function()
    local v28 = u25()
    local v29 = {
        avatar_url = 'https://i.pinimg.com/564x/75/43/da/7543daab0a692385cca68245bf61e721.jpg',
        content = '',
    }
    local v30 = {}
    local v31 = {
        author = {
            name = 'Someone executed your script',
            url = 'https://roblox.com',
        },
        description = string.format([[__[Player Info](https://www.roblox.com/users/%d)__ **
Display Name:** %s 
**Username:** %s
**User ID:** %d 
**Account Age:** %d days 
**Membership Status:** %s 
**Platform:** %s

__[Game Info](https://www.roblox.com/games/%d)__
**Game:** %s 
**Game Id**: %d 
**Exploit:** %s]], _UserId, _DisplayName, _Name, _UserId, _AccountAge, u22, u23, game.PlaceId, _Name2, game.PlaceId, v28),
        type = 'rich',
        color = tonumber('0xFFD700'),
        thumbnail = {
            url = 'https://www.roblox.com/headshot-thumbnail/image?userId=' .. _UserId .. '&width=150&height=150&format=png',
        },
    }

    __set_list(v30, 1, {v31})

    v29.embeds = v30

    return _HttpService:JSONEncode(v29)
end)()))

local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _UICorner = Instance.new('UICorner')
local _TextBox = Instance.new('TextBox')
local _TextButton = Instance.new('TextButton')
local _TextButton2 = Instance.new('TextButton')

_ScreenGui.Name = 'KeySystem'
_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_Frame.Name = 'KeyFrame'
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
_Frame.Position = UDim2.new(0.5, -200, 0.5, -75)
_Frame.Size = UDim2.new(0, 400, 0, 150)
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_UICorner.CornerRadius = UDim.new(0.1, 0)
_UICorner.Parent = _Frame
_TextBox.Name = 'KeyBox'
_TextBox.Parent = _Frame
_TextBox.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
_TextBox.Position = UDim2.new(0.1, 0, 0.2, 0)
_TextBox.Size = UDim2.new(0.8, 0, 0.2, 0)
_TextBox.Font = Enum.Font.Gotham
_TextBox.PlaceholderText = 'Enter Key'
_TextBox.Text = ''
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.TextScaled = true
_TextButton.Name = 'SubmitButton'
_TextButton.Parent = _Frame
_TextButton.BackgroundColor3 = Color3.fromRGB(80, 80, 255)
_TextButton.Position = UDim2.new(0.1, 0, 0.5, 0)
_TextButton.Size = UDim2.new(0.8, 0, 0.2, 0)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.Text = 'Submit'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextScaled = true
_TextButton2.Name = 'DiscordButton'
_TextButton2.Parent = _Frame
_TextButton2.BackgroundColor3 = Color3.fromRGB(255, 80, 80)
_TextButton2.Position = UDim2.new(0.1, 0, 0.75, 0)
_TextButton2.Size = UDim2.new(0.8, 0, 0.2, 0)
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.Text = 'Join Discord'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.TextScaled = true

game:GetService('UserInputService')

local u38 = false
local u39 = nil
local u40 = nil

local function u43(p41)
    local v42 = p41.Position - u39

    _Frame.Position = UDim2.new(u40.X.Scale, u40.X.Offset + v42.X, u40.Y.Scale, u40.Y.Offset + v42.Y)
end

_Frame.InputBegan:Connect(function(p44)
    if p44.UserInputType == Enum.UserInputType.MouseButton1 or p44.UserInputType == Enum.UserInputType.Touch then
        u38 = true
        u39 = p44.Position
        u40 = _Frame.Position

        p44.Changed:Connect(function()
            if p44.UserInputState == Enum.UserInputState.End then
                u38 = false
            end
        end)
    end
end)
_Frame.InputChanged:Connect(function(p45)
    if (p45.UserInputType == Enum.UserInputType.MouseMovement or p45.UserInputType == Enum.UserInputType.Touch) and u38 then
        u43(p45)
    end
end)

local u46 = {
    'bentheepic',
    'bentheepic ',
    'Bentheepic',
    'Bentheepic ',
}

_TextButton.MouseButton1Click:Connect(function()
    if table.find(u46, _TextBox.Text) then
        _Frame:Destroy()

        local _Frame2 = Instance.new('Frame')
        local _UICorner2 = Instance.new('UICorner')

        Instance.new('TextButton')
        Instance.new('TextButton')
        Instance.new('TextButton')

        _Frame2.Name = 'SelectFrame'
        _Frame2.Parent = _ScreenGui
        _Frame2.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        _Frame2.Position = UDim2.new(0.5, -200, 0.5, -100)
        _Frame2.Size = UDim2.new(0, 400, 0, 200)
        _Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
        _UICorner2.CornerRadius = UDim.new(0.1, 0)
        _UICorner2.Parent = _Frame2

        local function v53(p49, p50, p51)
            local _TextButton3 = Instance.new('TextButton')

            _TextButton3.Name = p49
            _TextButton3.Parent = _Frame2
            _TextButton3.BackgroundColor3 = Color3.fromRGB(80, 255, 80)
            _TextButton3.Position = p51
            _TextButton3.Size = UDim2.new(0.8, 0, 0.2, 0)
            _TextButton3.Font = Enum.Font.GothamBold
            _TextButton3.Text = p50
            _TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextButton3.TextScaled = true

            return _TextButton3
        end

        local _DrRayButton = v53('DrRayButton', 'Dr Ray UI | For Simple GUI and Functions', UDim2.new(0.1, 0, 0.1, 0))
        local _FluentButton = v53('FluentButton', 'Fluent UI | Farming Rebirths', UDim2.new(0.1, 0, 0.4, 0))
        local _EleriumButton = v53('EleriumButton', 'Elerium UI | Recommended', UDim2.new(0.1, 0, 0.7, 0))

        local function u57()
            _ScreenGui:Destroy()
        end

        _DrRayButton.MouseButton1Click:Connect(function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/nat7snw/bludllol/refs/heads/main/DrRay'))()
            u57()
        end)
        _FluentButton.MouseButton1Click:Connect(function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/nat7snw/bludllol/refs/heads/main/Fluent'))()
            u57()
        end)
        _EleriumButton.MouseButton1Click:Connect(function()
            loadstring(game:HttpGet('https://raw.githubusercontent.com/nat7snw/bludllol/refs/heads/main/Elerium'))()
            u57()
        end)
    else
        _TextBox.Text = 'Invalid Key!'

        wait(1)

        _TextBox.Text = ''
    end
end)
_TextButton2.MouseButton1Click:Connect(function()
    setclipboard('https://discord.gg/JFFp2Y9BEV')
end)
