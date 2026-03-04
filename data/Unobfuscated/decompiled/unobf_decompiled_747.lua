
local _Players = game:GetService('Players')

game:GetService('ReplicatedStorage')

local _RunService = game:GetService('RunService')
local _LocalPlayer = _Players.LocalPlayer
local _TextService = game:GetService('TextService')
local u5 = {
    enabled = false,
    enabledElements = {
        playerName = true,
        healthValue = true,
        weaponName = true,
    },
    maxDisplayDistance = 1000,
    updateFrequency = 0.1,
    tagHeight = 2.5,
    minWidth = 50,
    maxWidth = 200,
    height = 24,
    padding = 10,
    minScale = 0.5,
    splitterSymbol = '  \u{2020}  ',
    textSize = 14,
    font = Enum.Font.SourceSansBold,
}
local u6 = {
    background = Color3.fromRGB(10, 10, 15),
    text = Color3.fromRGB(225, 225, 240),
    border = Color3.fromRGB(40, 40, 60),
    healthHigh = Color3.fromRGB(40, 200, 80),
    healthMed = Color3.fromRGB(230, 180, 40),
    healthLow = Color3.fromRGB(230, 60, 60),
}
local u7 = {}
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'NametagSystem'
_ScreenGui.ResetOnSpawn = false

local v9 = _LocalPlayer

_ScreenGui.Parent = _LocalPlayer.WaitForChild(v9, 'PlayerGui')

function GetEquippedWeapon(p10)
    local v11, v12, v13 = pairs(workspace.ViewModels:GetChildren())

    while true do
        local v14

        v13, v14 = v11(v12, v13)

        if v13 == nil then
            break
        end
        if string.match(v14.Name, '^' .. p10.Name .. ' -') then
            local v15, v16, v17 = string.gmatch(v14.Name, '[^%-]+')
            local v18 = {}

            while true do
                v17 = v15(v16, v17)

                if v17 == nil then
                    break
                end

                table.insert(v18, v17)
            end

            return v18[2]
        end
    end

    return 'Hand'
end

local function u22(p19)
    local v20 = p19:gsub('<[^>]+>', '')
    local _GetTextBoundsParams = Instance.new('GetTextBoundsParams')

    _GetTextBoundsParams.Text = v20
    _GetTextBoundsParams.Font = Font.fromEnum(u5.font)
    _GetTextBoundsParams.Size = u5.textSize
    _GetTextBoundsParams.Width = 10000

    return _TextService:GetTextBoundsAsync(_GetTextBoundsParams).X + u5.padding
end
local function u25(p23)
    if p23 <= 30 then
        return 1
    end

    local v24 = 1 - (math.clamp(p23, 30, u5.maxDisplayDistance) - 30) / (u5.maxDisplayDistance - 30) * (1 - u5.minScale)

    return math.max(v24, u5.minScale)
end
local function u33(p26)
    if p26 ~= _LocalPlayer then
        local _BillboardGui = Instance.new('BillboardGui')

        _BillboardGui.Name = 'NameTag'
        _BillboardGui.Size = UDim2.new(0, u5.minWidth, 0, u5.height)
        _BillboardGui.StudsOffset = Vector3.new(0, u5.tagHeight, 0)
        _BillboardGui.AlwaysOnTop = true
        _BillboardGui.MaxDistance = u5.maxDisplayDistance
        _BillboardGui.Adornee = nil
        _BillboardGui.Parent = _ScreenGui

        local _Frame = Instance.new('Frame')

        _Frame.Name = 'TagFrame'
        _Frame.Size = UDim2.new(1, 0, 1, 0)
        _Frame.BackgroundColor3 = u6.background
        _Frame.BackgroundTransparency = 0.2
        _Frame.BorderSizePixel = 0
        _Frame.Parent = _BillboardGui

        local _UICorner = Instance.new('UICorner')

        _UICorner.CornerRadius = UDim.new(0, 4)
        _UICorner.Parent = _Frame

        local _Frame2 = Instance.new('Frame')

        _Frame2.Name = 'Border'
        _Frame2.Size = UDim2.new(1, 2, 1, 2)
        _Frame2.Position = UDim2.new(0, -1, 0, -1)
        _Frame2.BackgroundColor3 = u6.border
        _Frame2.BackgroundTransparency = 0.7
        _Frame2.BorderSizePixel = 0
        _Frame2.ZIndex = 0
        _Frame2.Parent = _Frame

        local _UICorner2 = Instance.new('UICorner')

        _UICorner2.CornerRadius = UDim.new(0, 5)
        _UICorner2.Parent = _Frame2

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Name = 'InfoText'
        _TextLabel.Size = UDim2.new(1, 0, 1, 0)
        _TextLabel.Position = UDim2.new(0, 0, 0, 0)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.TextColor3 = u6.text
        _TextLabel.TextSize = u5.textSize
        _TextLabel.Font = u5.font
        _TextLabel.TextXAlignment = Enum.TextXAlignment.Center
        _TextLabel.RichText = true
        _TextLabel.TextScaled = false
        _TextLabel.Parent = _Frame
        u7[p26] = {
            billboard = _BillboardGui,
            infoText = _TextLabel,
            frame = _Frame,
        }

        return _BillboardGui
    end
end
local function u51(p34)
    if u7[p34] then
        local v35 = {}

        if u5.enabledElements.playerName then
            table.insert(v35, p34.Name)
        end
        if u5.enabledElements.healthValue and p34.Character and p34.Character:FindFirstChild('Humanoid') then
            local v36 = math.floor(p34.Character.Humanoid.Health)
            local v37 = v36 / math.floor(p34.Character.Humanoid.MaxHealth)
            local v38

            if v37 > 0.6 then
                v38 = u6.healthHigh
            elseif v37 > 0.3 then
                v38 = u6.healthMed
            else
                v38 = u6.healthLow
            end

            local v39 = math.floor(v38.R * 255)
            local v40 = math.floor(v38.G * 255)
            local v41 = math.floor(v38.B * 255)
            local __02X02X02X = string.format('#%02X%02X%02X', v39, v40, v41)
            local _HPfontcolorsdfont = string.format('HP: <font color="%s">%d</font>', __02X02X02X, v36)

            table.insert(v35, _HPfontcolorsdfont)
        end
        if u5.enabledElements.weaponName then
            local v44 = GetEquippedWeapon(p34)

            table.insert(v35, v44)
        end

        local v45 = table.concat(v35, u5.splitterSymbol)

        u7[p34].infoText.Text = v45
        u7[p34].billboard.Enabled = u5.enabled

        local v46 = math.clamp(u22(v45), u5.minWidth, u5.maxWidth)

        if p34.Character and p34.Character:FindFirstChild('Head') then
            local _Head = p34.Character.Head
            local v48 = _LocalPlayer.Character and (_LocalPlayer.Character:FindFirstChild('Head') and (_Head.Position - _LocalPlayer.Character.Head.Position).Magnitude or 0) or 0
            local v49 = u25(v48)

            u7[p34].billboard.Size = UDim2.new(0, v46 * v49, 0, u5.height * v49)

            local v50 = math.clamp((v48 - 50) / (u5.maxDisplayDistance - 50), 0, 0.6)

            u7[p34].frame.BackgroundTransparency = 0.2 + v50
            u7[p34].frame.Border.BackgroundTransparency = 0.7 + v50 * 0.3
        else
            u7[p34].billboard.Size = UDim2.new(0, v46, 0, u5.height)
        end
    end
end
local function u56(p52)
    if u7[p52] then
        local function v55(p53)
            local _Head2 = p53:WaitForChild('Head', 5)

            if _Head2 then
                u7[p52].billboard.Adornee = _Head2

                u51(p52)
            end
        end

        if p52.Character then
            v55(p52.Character)
        end

        p52.CharacterAdded:Connect(v55)
    end
end
local function u61(p57)
    if p57 ~= _LocalPlayer then
        local function v60(p58)
            local _Humanoid = p58:WaitForChild('Humanoid', 5)

            if _Humanoid then
                _Humanoid.HealthChanged:Connect(function()
                    u51(p57)
                end)
            end
        end

        if p57.Character then
            v60(p57.Character)
        end

        p57.CharacterAdded:Connect(v60)
    end
end

local v62, v63, v64 = ipairs(_Players:GetPlayers())
local u65 = u5
local u66 = u7
local u67 = u51
local u68 = _LocalPlayer

while true do
    local v69

    v64, v69 = v62(v63, v64)

    if v64 == nil then
        break
    end
    if v69 ~= u68 then
        u33(v69)
        u56(v69)
        u61(v69)
    end
end

_Players.PlayerAdded:Connect(function(p70)
    if p70 ~= u68 then
        u33(p70)
        u56(p70)
        u61(p70)
    end
end)
_Players.PlayerRemoving:Connect(function(p71)
    if u66[p71] and u66[p71].billboard then
        u66[p71].billboard:Destroy()
    end

    u66[p71] = nil
end)

local u72 = 0

_RunService.Heartbeat:Connect(function()
    local v73 = tick()

    if v73 - u72 >= u65.updateFrequency then
        local v74, v75, v76 = pairs(u66)

        while true do
            local v77

            v76, v77 = v74(v75, v76)

            if v76 == nil then
                break
            end
            if v76.Parent == _Players then
                u67(v76)
            end
        end

        u72 = v73
    end
end)

getgenv().ConfigureBillboardTags = function(p78)
    if p78.enabled ~= nil then
        u65.enabled = p78.enabled
    end
    if p78.enabledElements then
        local v79, v80, v81 = pairs(p78.enabledElements)

        while true do
            local v82

            v81, v82 = v79(v80, v81)

            if v81 == nil then
                break
            end

            u65.enabledElements[v81] = v82
        end
    end
    if p78.maxDisplayDistance then
        u65.maxDisplayDistance = p78.maxDisplayDistance
    end
    if p78.tagHeight then
        u65.tagHeight = p78.tagHeight

        local v83, v84, v85 = pairs(u66)

        while true do
            local v86

            v85, v86 = v83(v84, v85)

            if v85 == nil then
                break
            end
            if v86.billboard then
                v86.billboard.StudsOffset = Vector3.new(0, u65.tagHeight, 0)
            end
        end
    end
    if p78.minWidth then
        u65.minWidth = p78.minWidth
    end
    if p78.maxWidth then
        u65.maxWidth = p78.maxWidth
    end
    if p78.height then
        u65.height = p78.height
    end
    if p78.padding then
        u65.padding = p78.padding
    end
    if p78.minScale then
        u65.minScale = p78.minScale
    end
    if p78.splitterSymbol then
        u65.splitterSymbol = p78.splitterSymbol
    end
    if p78.textSize then
        u65.textSize = p78.textSize

        local v87, v88, v89 = pairs(u66)

        while true do
            local v90

            v89, v90 = v87(v88, v89)

            if v89 == nil then
                break
            end
            if v90.infoText then
                v90.infoText.TextSize = u65.textSize
            end
        end
    end
    if p78.font then
        u65.font = p78.font

        local v91, v92, v93 = pairs(u66)

        while true do
            local v94

            v93, v94 = v91(v92, v93)

            if v93 == nil then
                break
            end
            if v94.infoText then
                v94.infoText.Font = u65.font
            end
        end
    end

    local v95, v96, v97 = pairs(u66)

    while true do
        local v98

        v97, v98 = v95(v96, v97)

        if v97 == nil then
            break
        end

        u67(v97)
    end
end
