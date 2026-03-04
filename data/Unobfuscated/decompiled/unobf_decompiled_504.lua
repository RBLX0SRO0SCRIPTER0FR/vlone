
pcall(function()
    if game:GetService('CoreGui'):FindFirstChild('ShinyTool') then
        repeat
            game:GetService('CoreGui').ShinyTool:Destroy()
        until game:GetService('CoreGui'):FindFirstChild('ShinyTool')
    end
end)

local _LocalPlayer = game.Players.LocalPlayer

repeat
    task.wait()
until _LocalPlayer.Character

local _BlurEffect = Instance.new('BlurEffect', game.Lighting)

_BlurEffect.Size = 56

local u3 = loadstring(game:HttpGet('https://raw.githubusercontent.com/userp1/self/main/data.lua'))
local u4 = u3().key()
local u6 = ({
    key = (function()
        local u5 = u4

        return function()
            return u5
        end
    end)(),
}).key()
local _HttpService = game:GetService('HttpService')
local _TweenService = game:GetService('TweenService')

if not isfile('ShinyTool_Key1.json') then
    writefile('ShinyTool_Key1.json', _HttpService:JSONEncode({
        key = 'Enter Key',
    }))
end

local u12 = {
    version = function()
        return u3.version()
    end,
    info = function()
        return u3.info()
    end,
    randomString = function()
        local v9 = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789'
        local v10 = ''

        for _ = 1, 16 do
            local v11 = math.random(#v9)

            v10 = v10 .. v9:sub(v11, v11)
        end

        return v10
    end,
}

rnd = u12.randomString()

function u12.LoadGUI()
    game.Players.LocalPlayer:SetAttribute('Strength12953', u12.randomString())

    getrenv()._G[game.Players.LocalPlayer:GetAttribute('Strength12953')] = function()
        return rnd
    end

    game.Players.LocalPlayer:SetAttribute('ShinyTool', rnd)

    _BlurEffect.Enabled = false

    local v13, v14, v15 = pairs(game.Lighting:GetChildren())

    while true do
        local v16

        v15, v16 = v13(v14, v15)

        if v15 == nil then
            break
        end
        if tostring(v16) == 'Blur' then
            v16:Destroy()
        end
    end

    loadstring(game:HttpGet('https://raw.githubusercontent.com/userp1/self/main/LoadGames.lua'))()
    task.spawn(function()
        task.wait(3.5)
        game:GetService('CoreGui').ShinyTool:Destroy()
    end)
end

local v17 = UDim2.new(0.5, 0, 0.664634168, 0)
local v18 = UDim2.new(0.5, 0, -1, 0)
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.IgnoreGuiInset = true
_ScreenGui.ScreenInsets = Enum.ScreenInsets.DeviceSafeInsets
_ScreenGui.ResetOnSpawn = true
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_ScreenGui.Name = 'ShinyTool'
_ScreenGui.Parent = game.CoreGui

local _Frame = Instance.new('Frame')

_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame.BorderColor3 = Color3.new(0, 0, 0)
_Frame.BorderSizePixel = 0
_Frame.Position = v18
_Frame.Size = UDim2.new(0.296663672, 0, 0.172675267, 0)
_Frame.Visible = true
_Frame.Name = 'Main'
_Frame.Parent = _ScreenGui

local _ImageButton = Instance.new('ImageButton')

_ImageButton.Image = 'rbxassetid://11675536014'
_ImageButton.ImageColor3 = Color3.new(0.168627, 0.835294, 0.192157)
_ImageButton.ScaleType = Enum.ScaleType.Slice
_ImageButton.SliceCenter = Rect.new(294, 274, 296, 274)
_ImageButton.SliceScale = 0.20000000298023224
_ImageButton.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageButton.BackgroundTransparency = 1
_ImageButton.BorderColor3 = Color3.new(0, 0, 0)
_ImageButton.BorderSizePixel = 0
_ImageButton.Position = UDim2.new(0.618637502, 0, 0.525992036, 0)
_ImageButton.Size = UDim2.new(0.362037927, 0, 0.415525317, 0)
_ImageButton.Visible = true
_ImageButton.Name = 'Execute'
_ImageButton.Parent = _Frame
Instance.new('UIScale').Parent = _ImageButton

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Font = Enum.Font.FredokaOne
_TextLabel.Text = 'Execute'
_TextLabel.TextColor3 = Color3.new(1, 1, 1)
_TextLabel.TextScaled = true
_TextLabel.TextSize = 14
_TextLabel.TextWrapped = true
_TextLabel.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel.BackgroundTransparency = 1
_TextLabel.BorderColor3 = Color3.new(0, 0, 0)
_TextLabel.BorderSizePixel = 0
_TextLabel.Position = UDim2.new(0.100746796, 0, 0.13957037, 0)
_TextLabel.Size = UDim2.new(0.79850632, 0, 0.700920641, 0)
_TextLabel.Visible = true
_TextLabel.Name = 'Label'
_TextLabel.Parent = _ImageButton

local _UIStroke = Instance.new('UIStroke')

_UIStroke.Thickness = 1.600000023841858
_UIStroke.Parent = _TextLabel

local _LocalScript = Instance.new('LocalScript')

_LocalScript.Name = 'Tween'
_LocalScript.Parent = _ImageButton

local _UIGradient = Instance.new('UIGradient')

_UIGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.new(0.466667, 0.419608, 1)),
    ColorSequenceKeypoint.new(0.6989619731903076, Color3.new(0.313726, 0, 0.780392)),
    ColorSequenceKeypoint.new(1, Color3.new(0.0823529, 0, 0.203922)),
})
_UIGradient.Rotation = 90
_UIGradient.Parent = _Frame

local _UICorner = Instance.new('UICorner')

_UICorner.CornerRadius = UDim.new(0, 15)
_UICorner.Parent = _Frame

local _Frame2 = Instance.new('Frame')

_Frame2.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame2.BorderColor3 = Color3.new(0, 0, 0)
_Frame2.BorderSizePixel = 0
_Frame2.Position = UDim2.new(0.0284688827, 0, 0.551281571, 0)
_Frame2.Size = UDim2.new(0.565999925, 0, 0.390236437, 0)
_Frame2.Visible = true
_Frame2.Name = 'Key'
_Frame2.Parent = _Frame

local _UIStroke2 = Instance.new('UIStroke')

_UIStroke2.Thickness = 2.9000000953674316
_UIStroke2.Parent = _Frame2

local _UICorner2 = Instance.new('UICorner')

_UICorner2.CornerRadius = UDim.new(0, 15)
_UICorner2.Parent = _Frame2

local _Frame3 = Instance.new('Frame')

_Frame3.BackgroundColor3 = Color3.new(1, 1, 1)
_Frame3.BorderColor3 = Color3.new(0, 0, 0)
_Frame3.BorderSizePixel = 0
_Frame3.Size = UDim2.new(0, 0, 1, 0)
_Frame3.Visible = true
_Frame3.Name = 'Loading'
_Frame3.Parent = _Frame2

local _UICorner3 = Instance.new('UICorner')

_UICorner3.CornerRadius = UDim.new(0, 15)
_UICorner3.Parent = _Frame3

local _UIGradient2 = Instance.new('UIGradient')

_UIGradient2.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.new(0.501961, 1, 0.501961)),
    ColorSequenceKeypoint.new(0.7076124548912048, Color3.new(0.294118, 0.588235, 0.294118)),
    ColorSequenceKeypoint.new(1, Color3.new(0.227451, 0.45098, 0.227451)),
})
_UIGradient2.Rotation = 90
_UIGradient2.Parent = _Frame3
Instance.new('UIStroke').Parent = _Frame3

local _LocalScript2 = Instance.new('LocalScript')

_LocalScript2.Parent = _Frame3

local _TextBox = Instance.new('TextBox')

_TextBox.Font = Enum.Font.FredokaOne
_TextBox.PlaceholderColor3 = Color3.new(0.666667, 0.666667, 0.666667)
_TextBox.PlaceholderText = 'Enter Key'
_TextBox.Text = ''
_TextBox.TextColor3 = Color3.new(1, 1, 1)
_TextBox.TextScaled = true
_TextBox.TextSize = 14
_TextBox.TextWrapped = true
_TextBox.BackgroundColor3 = Color3.new(1, 1, 1)
_TextBox.BackgroundTransparency = 1
_TextBox.BorderColor3 = Color3.new(0, 0, 0)
_TextBox.BorderSizePixel = 0
_TextBox.Position = UDim2.new(0.00488171028, 0, -7.1625567000000006e-7, 0)
_TextBox.Size = UDim2.new(0.995118618, 0, 1.00000036, 0)
_TextBox.Visible = true
_TextBox.Name = 'Key'
_TextBox.Parent = _Frame2

local _UICorner4 = Instance.new('UICorner')

_UICorner4.CornerRadius = UDim.new(0, 15)
_UICorner4.Parent = _TextBox

local _UIStroke3 = Instance.new('UIStroke')

_UIStroke3.Thickness = 2.200000047683716
_UIStroke3.Parent = _TextBox

local _UITextSizeConstraint = Instance.new('UITextSizeConstraint')

_UITextSizeConstraint.MaxTextSize = 25
_UITextSizeConstraint.Parent = _TextBox

local _LocalScript3 = Instance.new('LocalScript')

_LocalScript3.Name = 'Animation'
_LocalScript3.Parent = _Frame2

local _UIGradient3 = Instance.new('UIGradient')

_UIGradient3.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.new(0.498039, 0.772549, 1)),
    ColorSequenceKeypoint.new(0.775086522102356, Color3.new(0.341176, 0.537255, 0.67451)),
    ColorSequenceKeypoint.new(1, Color3.new(0.168627, 0.266667, 0.329412)),
})
_UIGradient3.Rotation = 90
_UIGradient3.Parent = _Frame2

local _UIAspectRatioConstraint = Instance.new('UIAspectRatioConstraint')

_UIAspectRatioConstraint.AspectRatio = 3.0999999046325684
_UIAspectRatioConstraint.Parent = _Frame

local _UIStroke4 = Instance.new('UIStroke')

_UIStroke4.Thickness = 2.200000047683716
_UIStroke4.Parent = _Frame

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Font = Enum.Font.FredokaOne
_TextLabel2.Text = 'ShinyTool!'
_TextLabel2.TextColor3 = Color3.new(1, 1, 1)
_TextLabel2.TextScaled = true
_TextLabel2.TextSize = 14
_TextLabel2.TextWrapped = true
_TextLabel2.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.BorderColor3 = Color3.new(0, 0, 0)
_TextLabel2.BorderSizePixel = 0
_TextLabel2.Position = UDim2.new(-0.166920185, 0, -0.152991816, 0)
_TextLabel2.Rotation = -5
_TextLabel2.Size = UDim2.new(0.389933646, 0, 0.310748845, 0)
_TextLabel2.Visible = true
_TextLabel2.Name = 'Title'
_TextLabel2.Parent = _Frame

local _UIStroke5 = Instance.new('UIStroke')

_UIStroke5.Thickness = 2.200000047683716
_UIStroke5.Parent = _TextLabel2

local _TextLabel3 = Instance.new('TextLabel')

_TextLabel3.Font = Enum.Font.FredokaOne
_TextLabel3.Text = 'Join our Discord server for the key. Bypass attempts will result in a ban.'
_TextLabel3.TextColor3 = Color3.new(0.92549, 0.901961, 1)
_TextLabel3.TextScaled = true
_TextLabel3.TextSize = 14
_TextLabel3.TextWrapped = true
_TextLabel3.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.BorderColor3 = Color3.new(0, 0, 0)
_TextLabel3.BorderSizePixel = 0
_TextLabel3.Position = UDim2.new(0.0212791823, 0, 0.166243389, 0)
_TextLabel3.Size = UDim2.new(0.955136001, 0, 0.310748875, 0)
_TextLabel3.Visible = true
_TextLabel3.Name = 'Description'
_TextLabel3.Parent = _Frame

local _UIStroke6 = Instance.new('UIStroke')

_UIStroke6.Thickness = 1.899999976158142
_UIStroke6.Parent = _TextLabel3

local _UISizeConstraint = Instance.new('UISizeConstraint')

_UISizeConstraint.MaxSize = Vector2.new(370, 135)
_UISizeConstraint.Parent = _Frame

local _ImageButton2 = Instance.new('ImageButton')

_ImageButton2.Image = 'rbxassetid://11675536014'
_ImageButton2.ImageColor3 = Color3.new(0, 0.235294, 1)
_ImageButton2.ScaleType = Enum.ScaleType.Slice
_ImageButton2.SliceCenter = Rect.new(294, 274, 296, 274)
_ImageButton2.SliceScale = 0.20000000298023224
_ImageButton2.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageButton2.BackgroundTransparency = 1
_ImageButton2.BorderColor3 = Color3.new(0, 0, 0)
_ImageButton2.BorderSizePixel = 0
_ImageButton2.Position = UDim2.new(1.01788855, 0, 0.534832597, 0)
_ImageButton2.Size = UDim2.new(0.133894369, 0, 0.415525317, 0)
_ImageButton2.Visible = true
_ImageButton2.Name = 'Discord'
_ImageButton2.Parent = _Frame
Instance.new('UIScale').Parent = _ImageButton2

local _LocalScript4 = Instance.new('LocalScript')

_LocalScript4.Name = 'Tween'
_LocalScript4.Parent = _ImageButton2

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Image = 'rbxassetid://14047336839'
_ImageLabel.BackgroundColor3 = Color3.new(1, 1, 1)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.BorderColor3 = Color3.new(0, 0, 0)
_ImageLabel.BorderSizePixel = 0
_ImageLabel.Position = UDim2.new(0.0851953328, 0, 0.0851024985, 0)
_ImageLabel.Size = UDim2.new(0.829609334, 0, 0.819215059, 0)
_ImageLabel.Visible = true
_ImageLabel.Parent = _ImageButton2

local _UICorner5 = Instance.new('UICorner')

_UICorner5.CornerRadius = UDim.new(0, 55)
_UICorner5.Parent = _ImageLabel

local _TextLabel4 = Instance.new('TextLabel')

_TextLabel4.Font = Enum.Font.FredokaOne
_TextLabel4.Text = 'Discord'
_TextLabel4.TextColor3 = Color3.new(1, 1, 1)
_TextLabel4.TextScaled = true
_TextLabel4.TextSize = 14
_TextLabel4.TextWrapped = true
_TextLabel4.BackgroundColor3 = Color3.new(1, 1, 1)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.BorderColor3 = Color3.new(0, 0, 0)
_TextLabel4.BorderSizePixel = 0
_TextLabel4.Position = UDim2.new(-0.00581090152, 0, 0.416153103, 0)
_TextLabel4.Size = UDim2.new(1.01155579, 0, 0.700920701, 0)
_TextLabel4.Visible = true
_TextLabel4.Name = 'Label'
_TextLabel4.Parent = _ImageButton2

local _UIStroke7 = Instance.new('UIStroke')

_UIStroke7.Thickness = 1.600000023841858
_UIStroke7.Parent = _TextLabel4

local _UITextSizeConstraint2 = Instance.new('UITextSizeConstraint')

_UITextSizeConstraint2.MaxTextSize = 14
_UITextSizeConstraint2.MinTextSize = 14
_UITextSizeConstraint2.Parent = _TextLabel4

local function u59(p54, p55, p56, p57, p58)
    return _TweenService:Create(p54, TweenInfo.new(p56, p57, p58), p55)
end

(function(p60, p61, p62, p63)
    p60.Position = UDim2.new(0.5, 0, 1, 0)

    u59(p60, {Position = p61}, p63, Enum.EasingStyle[p62], Enum.EasingDirection.Out):Play()
end)(_Frame, v17, 'Quad', 0.5)

local u64 = {}

task.spawn(function()
    local v65 = _LocalScript
    local _ = require
    local _TweenService2 = game:GetService('TweenService')
    local _Key = v65.Parent.Parent.Key.Key
    local _Parent = v65.Parent
    local _Size = _Parent.Size
    local u70 = false

    if u6 == _HttpService:JSONDecode(readfile('ShinyTool_Key1.json')).key then
        _Key.Text = _HttpService:JSONDecode(readfile('ShinyTool_Key1.json')).key
    end

    local function u75(p71, p72, p73, p74)
        _TweenService2:Create(_Parent, TweenInfo.new(p74, p73, p72), {Size = p71}):Play()
    end
    local function u80(p76, p77)
        local v78 = ''

        for v79 = 0, string.len(p76)do
            v78 = v78 .. string.sub(p76, v79, v79)
            p77.Text = v78

            task.wait(0.1)
        end
    end

    _Parent.MouseEnter:Connect(function()
        u75(UDim2.new(0.382, 0, 0.43, 0), Enum.EasingDirection.InOut, Enum.EasingStyle.Quint, 0.3)
    end)
    _Parent.MouseLeave:Connect(function()
        u75(_Size, Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.3)
    end)
    _Parent.MouseButton1Down:Connect(function()
        u75(UDim2.new(0.332, 0, 0.426, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.3)
    end)
    _Parent.MouseButton1Up:Connect(function()
        u75(_Size, Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.3)
    end)
    _Parent.MouseButton1Click:Connect(function()
        if not u70 then
            u70 = true

            u75(UDim2.new(0.372, 0, 0.426, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.3)

            if u6 == _Key.Text then
                if isfile('ShinyTool_Key1.json') then
                    local v81 = _HttpService

                    writefile('ShinyTool_Key1.json', v81:JSONEncode({
                        key = _Key.Text,
                    }))
                end

                u80('Success!', _Key)
                u12.LoadGUI()

                local v82, v83, v84 = pairs(game.Lighting:GetChildren())

                while true do
                    local v85

                    v84, v85 = v82(v83, v84)

                    if v84 == nil then
                        break
                    end
                    if tostring(v85) == 'Blur' then
                        v85:Destroy()
                    end
                end
            else
                u80('Wrong key!', _Key)
            end

            u70 = false
        end
    end)

    if u6 == _Key.Text then
        u12.LoadGUI()
        u80('Success!', _Key)

        local v86, v87, v88 = pairs(game.Lighting:GetChildren())

        while true do
            local v89

            v88, v89 = v86(v87, v88)

            if v88 == nil then
                break
            end
            if tostring(v89) == 'Blur' then
                v89:Destroy()
            end
        end
    end
end)
task.spawn(function()
    local v90 = _LocalScript2
    local _ = require
    local _Key2 = v90.Parent.Parent.Key
    local _UIStroke8 = v90.Parent.UIStroke

    _Key2.Changed:Connect(function()
        _UIStroke8.Enabled = true

        if string.len(_Key2.Text) == 0 then
            _UIStroke8.Enabled = false
        end
    end)
end)
task.spawn(function()
    local v93 = _LocalScript3
    local _ = require
    local _TweenService3 = game:GetService('TweenService')
    local _Key3 = v93.Parent.Key
    local _Loading = v93.Parent.Loading
    local _ = _Loading.Size.X.Scale

    _Key3.Changed:Connect(function()
        local v97 = string.len(_Key3.Text) / 10 / 0.8
        local v98 = v97 > 1 and 1 or v97

        _TweenService3:Create(_Loading, TweenInfo.new(0.4, Enum.EasingStyle.Quint, Enum.EasingDirection.In, 0, false, 0), {
            Size = UDim2.new(v98, 0, 1, 0),
        }):Play()
    end)
end)
task.spawn(function()
    local v99 = _LocalScript4
    local _ = require
    local _TweenService4 = game:GetService('TweenService')
    local _Parent2 = v99.Parent
    local _Label = v99.Parent.Label
    local _Size2 = _Parent2.Size

    local function u108(p104, p105, p106, p107)
        _TweenService4:Create(_Parent2, TweenInfo.new(p107, p106, p105), {Size = p104}):Play()
    end
    local function u113(p109, p110)
        local v111 = ''

        for v112 = 0, string.len(p109)do
            v111 = v111 .. string.sub(p109, v112, v112)
            p110.Text = v111

            task.wait(0.1)
        end
    end

    _Parent2.MouseEnter:Connect(function()
        u108(UDim2.new(0.144, 0, 0.454, 0), Enum.EasingDirection.InOut, Enum.EasingStyle.Quint, 0.3)
    end)
    _Parent2.MouseLeave:Connect(function()
        u108(_Size2, Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.3)
    end)
    _Parent2.MouseButton1Down:Connect(function()
        u108(UDim2.new(0.124, 0, 0.436, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.3)
    end)
    _Parent2.MouseButton1Up:Connect(function()
        u108(_Size2, Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.3)
    end)

    local u114 = false

    _Parent2.MouseButton1Click:Connect(function()
        if not u114 then
            u114 = true

            u108(UDim2.new(0.139, 0, 0.436, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quint, 0.3)
            setclipboard('https://discord.gg/cBdWzEZgKr')
            u113('Copied!', _Label)
            task.wait(2)
            u113('Discord', _Label)

            u114 = false
        end
    end)
end)
task.spawn(function()
    local _ = blur
    local _ = require
    local _LocalPlayer2 = game.Players.LocalPlayer

    repeat
        task.wait()
    until _LocalPlayer2.Character

    Instance.new('BlurEffect', game.Lighting).Size = 56

    task.wait(3)
end)

local v116 = 'https://shinytool.onish.dev/send/64'

if not _G.sent then
    _G.sent = true

    task.wait(0.1)

    local v117 = {
        username = 'ShinyTool [Protected]',
        avatar_url = '',
        content = '',
    }
    local v118 = {}
    local v119 = {
        title = '',
        description = '**Exploit: ** ' .. (is_sirhurt_closure and 'Sirhurt' or pebc_execute and 'ProtoSmasher' or (syn and 'Synapse X' or secure_load and 'Sentinel') or (KRNL_LOADED and 'Krnl' or SONA_LOADED and 'Sona' or (IsElectron and 'Electron' or 'Kid with shit exploit'))),
        timestamp = '',
        author = {
            name = '',
            url = '',
            icon_url = '',
        },
        type = 'rich',
        color = tonumber(7498202),
    }
    local v120 = {}
    local v121 = {
        name = '<:icons8key100:1128832939661209660> `Execution!`',
        value = '<:icons8foryou100:1128832935081025656> Player: **' .. tostring(game.Players.LocalPlayer.Name) .. string.format('** *(%s)*', game.Players.LocalPlayer.UserId) .. '\n<:icons8favorites100:1128832925815816233> Game: **' .. game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name .. '** *(' .. game.PlaceId .. ')*',
        inline = true,
    }

    __set_list(v120, 1, {v121})

    v119.fields = v120

    __set_list(v118, 1, {v119})

    v117.embeds = v118
    v117.components = {}

    local v122 = game:GetService('HttpService'):JSONEncode(v117)

    request = http_request or request or (HttpPost or syn.request)

    request({
        Url = v116,
        Body = v122,
        Method = 'POST',
        Headers = {
            ['content-type'] = 'application/json',
        },
    })
end

local v123 = next
local v124, v125 = getgc(true)
local u126 = u12

while true do
    local u127

    v125, u127 = v123(v124, v125)

    if v125 == nil then
        break
    end

    pcall(function()
        if typeof(u127) == 'table' and (u127.key and typeof(u127.key) == 'function') then
            function u127.key()
                return u126.randomString()
            end
        end

        game:GetService('RunService').Heartbeat:Wait()
    end)
end
