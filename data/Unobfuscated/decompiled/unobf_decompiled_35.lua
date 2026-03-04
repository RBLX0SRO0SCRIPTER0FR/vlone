
local _Players = game:GetService('Players')
local _TweenService = game:GetService('TweenService')
local _RunService = game:GetService('RunService')
local _Lighting = game:GetService('Lighting')
local _PlayerGui = _Players.LocalPlayer:WaitForChild('PlayerGui')
local v6 = {
    Primary = Color3.fromRGB(255, 0, 0),
    CardColor = Color3.fromRGB(15, 15, 15),
    TextColor = Color3.fromRGB(255, 255, 255),
    DotColor = Color3.fromRGB(255, 0, 0),
}
local v7, v8, v9 = ipairs(_PlayerGui:GetChildren())
local v10 = 40
local v11 = 12
local u12 = 12
local u13 = 5

while true do
    local v14, v15 = v7(v8, v9)

    if v14 == nil then
        break
    end

    v9 = v14

    if v15.Name == 'ModernIntroUI' then
        v15:Destroy()
    end
end

local _BlurEffect = Instance.new('BlurEffect')

_BlurEffect.Name = 'IntroBlur'
_BlurEffect.Size = 0
_BlurEffect.Parent = _Lighting

_TweenService:Create(_BlurEffect, TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Size = v10}):Play()

local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'ModernIntroUI'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.IgnoreGuiInset = true
_ScreenGui.Parent = _PlayerGui

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(1, 0, 1, 0)
_Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BackgroundTransparency = 0.45
_Frame.Parent = _ScreenGui

for _ = 1, v11 do
    local _Frame2 = Instance.new('Frame')

    _Frame2.Size = UDim2.new(0, math.random(4, 6), 0, math.random(4, 6))
    _Frame2.Position = UDim2.new(math.random(), 0, math.random(), 0)
    _Frame2.BackgroundColor3 = v6.DotColor
    _Frame2.BackgroundTransparency = 0.1
    _Frame2.BorderSizePixel = 0
    _Frame2.AnchorPoint = Vector2.new(0.5, 0.5)
    _Frame2.ZIndex = 1
    _Frame2.Parent = _Frame
    Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(1, 0)

    task.spawn(function()
        while _ScreenGui.Parent do
            local v20 = math.random()
            local v21 = math.random()
            local v22 = math.random(4, 8) / (u12 / 10)

            _TweenService:Create(_Frame2, TweenInfo.new(v22, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut), {
                Position = UDim2.new(v20, 0, v21, 0),
            }):Play()
            task.wait(v22)
        end
    end)
end

local _Frame3 = Instance.new('Frame')

_Frame3.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame3.Position = UDim2.new(0.5, 0, 0.5, 0)
_Frame3.Size = UDim2.new(0, 0, 0, 0)
_Frame3.BackgroundColor3 = v6.CardColor
_Frame3.BorderSizePixel = 0
_Frame3.ZIndex = 5
_Frame3.Parent = _ScreenGui
Instance.new('UICorner', _Frame3).CornerRadius = UDim.new(0, 16)

local _UIStroke = Instance.new('UIStroke', _Frame3)

_UIStroke.Thickness = 3
_UIStroke.Color = v6.Primary

local _ImageLabel = Instance.new('ImageLabel')

_ImageLabel.Parent = _Frame3
_ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageLabel.Position = UDim2.new(0.5, 0, 0.38, 0)
_ImageLabel.Size = UDim2.new(0, 100, 0, 60)
_ImageLabel.BackgroundColor3 = v6.CardColor
_ImageLabel.BackgroundTransparency = 0
_ImageLabel.Image = 'rbxassetid://102695534400228'
_ImageLabel.ZIndex = 6
Instance.new('UICorner', _ImageLabel).CornerRadius = UDim.new(0, 16)

local _UIStroke2 = Instance.new('UIStroke', _ImageLabel)

_UIStroke2.Thickness = 2
_UIStroke2.Color = v6.Primary

local _TextLabel = Instance.new('TextLabel')

_TextLabel.Parent = _Frame3
_TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
_TextLabel.Position = UDim2.new(0.5, 0, 0.75, 0)
_TextLabel.Size = UDim2.new(0.9, 0, 0, 25)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'AcxFlick - AcxScripter'
_TextLabel.Font = Enum.Font.GothamBlack
_TextLabel.TextScaled = true
_TextLabel.TextColor3 = v6.TextColor
_TextLabel.ZIndex = 6

task.spawn(function()
    local v28 = 0

    while _Frame3.Parent do
        v28 = v28 + _RunService.RenderStepped:Wait()

        local v29 = (math.sin(v28 * 3) + 1) / 2

        _TextLabel.TextColor3 = Color3.new(1, 1 - v29, 1 - v29)
    end
end)

local _Frame4 = Instance.new('Frame')

_Frame4.Parent = _Frame3
_Frame4.AnchorPoint = Vector2.new(0.5, 1)
_Frame4.Position = UDim2.new(0.5, 0, 0.95, -6)
_Frame4.Size = UDim2.new(0.75, 0, 0, 12)
_Frame4.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
_Frame4.BorderSizePixel = 0
Instance.new('UICorner', _Frame4).CornerRadius = UDim.new(1, 0)

local _Frame5 = Instance.new('Frame')

_Frame5.Parent = _Frame4
_Frame5.Size = UDim2.new(0, 0, 1, 0)
_Frame5.BackgroundColor3 = v6.Primary
_Frame5.BorderSizePixel = 0
_Frame5.ZIndex = 6
Instance.new('UICorner', _Frame5).CornerRadius = UDim.new(1, 0)

local _TextLabel2 = Instance.new('TextLabel')

_TextLabel2.Parent = _Frame4
_TextLabel2.AnchorPoint = Vector2.new(1, 0.5)
_TextLabel2.Position = UDim2.new(1, -5, 0.5, 0)
_TextLabel2.Size = UDim2.new(0, 50, 1, 0)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.TextScaled = true
_TextLabel2.TextColor3 = v6.TextColor
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Right
_TextLabel2.ZIndex = 7

_TweenService:Create(_Frame3, TweenInfo.new(0.6, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Size = UDim2.new(0, 380, 0, 180),
}):Play()

local u33 = 0

task.spawn(function()
    local v34 = tick()

    while tick() - v34 < u13 do
        u33 = (tick() - v34) / u13
        _Frame5.Size = UDim2.new(u33, 0, 1, 0)
        _TextLabel2.Text = math.floor(u33 * 100) .. '%'

        _RunService.RenderStepped:Wait()
    end

    u33 = 1
    _Frame5.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel2.Text = '100%'
end)
task.delay(u13 + 0.8, function()
    _TweenService:Create(_Frame3, TweenInfo.new(0.6), {
        Size = UDim2.new(0, 0, 0, 0),
        BackgroundTransparency = 1,
    }):Play()
    _TweenService:Create(_BlurEffect, TweenInfo.new(0.8), {Size = 0}):Play()
    task.wait(0.8)
    _ScreenGui:Destroy()
    _BlurEffect:Destroy()

    local u35 = request and request or syn and syn.request or (http_request or httpget or nil)

    local function u37(p36)
        if u35 then
            return u35({
                Url = p36,
                Method = 'GET',
            }).Body
        else
            return game:HttpGet(p36)
        end
    end

    local v38, v39 = pcall(function()
        loadstring(u37('https://raw.githubusercontent.com/AsiiXacx/AcxScripter/refs/heads/main/Flick-Loader'))()
    end)

    if not v38 then
        warn('[ERROR LOADING MAIN GUI]:', v39)
    end
end)
