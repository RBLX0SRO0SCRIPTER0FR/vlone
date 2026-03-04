
local _RunService = game:GetService('RunService')
local _TweenService = game:GetService('TweenService')
local u3 = 0
local u4 = tick()
local u5 = 0.25
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'FPSGui'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.IgnoreGuiInset = true
_ScreenGui.DisplayOrder = 1000
_ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

pcall(function()
    _ScreenGui.Parent = game:GetService('CoreGui')
end)

if not _ScreenGui.Parent then
    _ScreenGui.Parent = game:GetService('Players').LocalPlayer:WaitForChild('PlayerGui')
end

local _Frame = Instance.new('Frame')

_Frame.Size = UDim2.new(0, 240, 0, 32)
_Frame.Position = UDim2.new(0.5, -120, 0, 10)
_Frame.BackgroundTransparency = 1
_Frame.Parent = _ScreenGui

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(0, 105, 1, 0)
_TextLabel.Position = UDim2.new(0, 0, 0, 0)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'FPS: ...'
_TextLabel.TextSize = 22
_TextLabel.Font = Enum.Font.Code
_TextLabel.ZIndex = 1000
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.Active = false
_TextLabel.Selectable = false

local _UIStroke = Instance.new('UIStroke', _TextLabel)

_UIStroke.Thickness = 1.5
_UIStroke.Transparency = 0.2
_UIStroke.Color = _TextLabel.TextColor3

local v10 = ' |  TrgPhz'
local v11 = 105
local u12 = {}

for v13 = 1, #v10 do
    local v14 = v13
    local v15 = v10:sub(v14, v14)
    local _TextLabel2 = Instance.new('TextLabel', _Frame)

    _TextLabel2.Size = UDim2.new(0, 14, 1, 0)
    _TextLabel2.Position = UDim2.new(0, v11 + (v14 - 1) * 14, 0, 0)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Text = v15
    _TextLabel2.TextSize = 22
    _TextLabel2.Font = Enum.Font.Code
    _TextLabel2.ZIndex = 1000
    _TextLabel2.TextColor3 = Color3.new(1, 1, 1)
    _TextLabel2.TextTransparency = 0
    _TextLabel2.Active = false
    _TextLabel2.Selectable = false

    local _UIStroke2 = Instance.new('UIStroke', _TextLabel2)

    _UIStroke2.Thickness = 1.5
    _UIStroke2.Transparency = 0.2
    _UIStroke2.Color = Color3.new(1, 1, 1)

    table.insert(u12, {
        Label = _TextLabel2,
        Stroke = _UIStroke2,
    })
end

local function u27(p18, p19, p20)
    local v21 = math.floor(p18 * 6)
    local v22 = p18 * 6 - v21
    local v23 = p20 * (1 - p19)
    local v24 = p20 * (1 - v22 * p19)
    local v25 = p20 * (1 - (1 - v22) * p19)
    local v26 = v21 % 6

    if v26 == 0 then
        return Color3.new(p20, v25, v23)
    elseif v26 == 1 then
        return Color3.new(v24, p20, v23)
    elseif v26 == 2 then
        return Color3.new(v23, p20, v25)
    elseif v26 == 3 then
        return Color3.new(v23, v24, p20)
    elseif v26 == 4 then
        return Color3.new(v25, v23, p20)
    else
        return Color3.new(p20, v23, v24)
    end
end

task.spawn(function()
    task.wait(math.random(4, 6))

    local v28, v29, v30 = ipairs(u12)

    _TweenService:Create(v31.Label, TweenInfo.new(0.35), {TextTransparency = 1}):Play()

    local v31

    v30, v31 = v28(v29, v30)

    if v30 ~= nil then
    else
    end

    task.wait(0.35)

    local v32, v33, v34 = ipairs(u12)

    while true do
        local v35

        v34, v35 = v32(v33, v34)

        if v34 == nil then
            break
        end

        _TweenService:Create(v35.Label, TweenInfo.new(0.35), {TextTransparency = 0}):Play()
    end
end)

local u36 = 0.3333333333333333

_RunService.RenderStepped:Connect(function()
    u3 = u3 + 1

    local v37 = tick()

    if u36 <= v37 - u4 then
        local v38 = math.floor(u3 / (v37 - u4) + 0.5)

        u4 = v37
        u3 = 0
        _TextLabel.Text = 'FPS: ' .. v38

        local v39

        if v38 >= 50 then
            v39 = Color3.fromRGB(0, 255, 0)
        elseif v38 >= 30 then
            v39 = Color3.fromRGB(255, 200, 0)
        else
            v39 = Color3.fromRGB(255, 0, 0)
        end

        _TextLabel.TextColor3 = v39
        _UIStroke.Color = v39
    end

    local v40 = tick() * u5 % 1
    local v41, v42, v43 = ipairs(u12)

    while true do
        local v44

        v43, v44 = v41(v42, v43)

        if v43 == nil then
            break
        end

        local v45 = u27((v40 + v43 * 0.06) % 1, 1, 1)

        v44.Label.TextColor3 = v45
        v44.Stroke.Color = v45
    end
end)
