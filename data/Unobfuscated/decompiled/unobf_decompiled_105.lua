
if shared.Eps1llonHub then
    return warn('Cheat already loaded')
end

shared.Eps1llonHub = true

pcall(function()
    loadstring(game:HttpGet(''))()
end)

local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _TweenService = game:GetService('TweenService')
local _StarterGui = game:GetService('StarterGui')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')

game:GetService('HttpService')

local _ = workspace.CurrentCamera
local _LocalPlayer = _Players.LocalPlayer
local _Animals = workspace.Map.Resources.Animals

local function u11(p9, p10)
    pcall(function()
        _StarterGui:SetCore('SendNotification', {
            Title = p9,
            Text = p10,
            Duration = 3,
        })
    end)
end

local u12 = loadstring(game:HttpGet('https://raw.githubusercontent.com/JustClips/Eps1llonUI/refs/heads/main/UILibrary.lua'))()
local v13 = loadstring(game:HttpGet('https://raw.githubusercontent.com/JustClips/csgscript/refs/heads/main/module/Utility.lua'))()
local u14 = {
    toggleOn = TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out),
    toggleOff = TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
    sliderMove = TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
    buttonHover = TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
    buttonClick = TweenInfo.new(0.1, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut),
    guiResize = TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out),
    colorShift = TweenInfo.new(0.3, Enum.EasingStyle.Sine, Enum.EasingDirection.InOut),
}
local v15 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 170, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(74, 255, 230)),
})
local v16 = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 170, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(74, 200, 255)),
})
local v17, v18, v19 = ipairs({
    'Configuration',
    'Combat',
    'ESP',
    'Inventory',
    'Misc',
    'Script Chat',
    'UI Settings',
})
local v20 = {}

while true do
    local v21

    v19, v21 = v17(v18, v19)

    if v19 == nil then
        break
    end

    v20[v21] = u12:GetSection(v21)
end

local v22, v23, v24 = pairs(v20)

while true do
    local v25, v26 = v22(v23, v24)

    if v25 == nil then
        break
    end

    local v27, v28, v29 = ipairs(v26:GetChildren())

    v24 = v25

    while true do
        local v30, v31 = v27(v28, v29)

        if v30 == nil then
            break
        end

        v29 = v30

        if v31:IsA('TextLabel') and v31.Name == '__SectionTitle' or (v31:IsA('ImageLabel') and v31.Name == '__SectionIcon' or v31:IsA('Frame') and v31.Name == '__SectionHeaderContainer') then
            v31:Destroy()
        end
    end

    local _Frame = Instance.new('Frame')

    _Frame.Name = '__SectionHeaderContainer'
    _Frame.Size = UDim2.new(1, -40, 0, 38)
    _Frame.Position = UDim2.new(0, 20, 0, 10)
    _Frame.BackgroundTransparency = 1
    _Frame.Parent = v26

    local _UIListLayout = Instance.new('UIListLayout', _Frame)

    _UIListLayout.FillDirection = Enum.FillDirection.Horizontal
    _UIListLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
    _UIListLayout.VerticalAlignment = Enum.VerticalAlignment.Center
    _UIListLayout.Padding = UDim.new(0, 6)

    local _TextLabel = Instance.new('TextLabel', _Frame)

    _TextLabel.Name = '__SectionTitle'
    _TextLabel.Size = UDim2.new(0, 200, 1, 0)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Text = v25
    _TextLabel.TextColor3 = Color3.fromRGB(215, 235, 255)
    _TextLabel.Font = Enum.Font.GothamBold
    _TextLabel.TextSize = 24
    _TextLabel.TextXAlignment = Enum.TextXAlignment.Center
    _TextLabel.TextYAlignment = Enum.TextYAlignment.Center

    local v35 = _TextLabel:Clone()

    v35.Name = '__TitleGlow'
    v35.ZIndex = _TextLabel.ZIndex - 1
    v35.TextColor3 = Color3.fromRGB(74, 177, 255)
    v35.TextTransparency = 0.8
    v35.Parent = _Frame
end

local v36 = 60
local v37 = 35
local v38 = 32
local v39 = 140
local v40 = 30
local v41 = 280
local _Configuration = v20.Configuration
local u43 = false
local u44 = 12
local _Frame2 = Instance.new('Frame')

_Frame2.Size = UDim2.new(1, -40, 0, v38)
_Frame2.Position = UDim2.new(0, 20, 0, v36)
_Frame2.BackgroundColor3 = Color3.fromRGB(26, 28, 33)
_Frame2.BackgroundTransparency = 0.08
_Frame2.BorderSizePixel = 0
Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(0, 13)
_Frame2.Parent = _Configuration

local _Frame3 = Instance.new('Frame', _Frame2)

_Frame3.Size = UDim2.new(1, 4, 1, 4)
_Frame3.Position = UDim2.new(0, -2, 0, -2)
_Frame3.BackgroundColor3 = Color3.fromRGB(74, 177, 255)
_Frame3.BackgroundTransparency = 0.95
_Frame3.BorderSizePixel = 0
_Frame3.ZIndex = _Frame2.ZIndex - 1
Instance.new('UICorner', _Frame3).CornerRadius = UDim.new(0, 15)

local _TextLabel2 = Instance.new('TextLabel', _Frame2)

_TextLabel2.Size = UDim2.new(0, 100, 1, 0)
_TextLabel2.Position = UDim2.new(0, 13, 0, 0)
_TextLabel2.Text = 'Walkspeed'
_TextLabel2.TextColor3 = Color3.fromRGB(230, 230, 240)
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Font = Enum.Font.GothamBold
_TextLabel2.TextSize = 16
_TextLabel2.TextXAlignment = Enum.TextXAlignment.Left

local v48 = 4
local v49 = 15
local v50 = 12
local _Frame4 = Instance.new('Frame', _Frame2)

_Frame4.Size = UDim2.new(0, v39, 0, v40)
_Frame4.Position = UDim2.new(0, 115, 0.5, -v40 / 2)
_Frame4.BackgroundColor3 = Color3.fromRGB(33, 41, 57)
_Frame4.BorderSizePixel = 0
Instance.new('UICorner', _Frame4).CornerRadius = UDim.new(1, 999)

local _Frame5 = Instance.new('Frame', _Frame4)

_Frame5.Size = UDim2.new((v50 - v48) / (v49 - v48), 0, 1, 0)
_Frame5.BackgroundColor3 = Color3.fromRGB(80, 170, 255)
_Frame5.BorderSizePixel = 0
_Frame5.ZIndex = 2
Instance.new('UICorner', _Frame5).CornerRadius = UDim.new(1, 999)
Instance.new('UIGradient', _Frame5).Color = v15

local _TextLabel3 = Instance.new('TextLabel', _Frame4)

_TextLabel3.Size = UDim2.new(0, 48, 1, 0)
_TextLabel3.Position = UDim2.new(1, -50, 0, 0)
_TextLabel3.BackgroundTransparency = 1
_TextLabel3.Text = tostring(v50)
_TextLabel3.TextColor3 = Color3.fromRGB(220, 240, 255)
_TextLabel3.Font = Enum.Font.GothamBold
_TextLabel3.TextSize = 16
_TextLabel3.TextXAlignment = Enum.TextXAlignment.Right
_TextLabel3.ZIndex = 3

v13:setupEnhancedSliderDrag(_Frame5, _Frame4, v48, v49, function(p54, _)
    u44 = p54

    _TweenService:Create(_TextLabel3, u14.colorShift, {
        TextColor3 = Color3.fromRGB(74, 177, 255),
    }):Play()

    _TextLabel3.Text = tostring(p54)

    wait(0.1)
    _TweenService:Create(_TextLabel3, u14.colorShift, {
        TextColor3 = Color3.fromRGB(220, 240, 255),
    }):Play()
end)
v13:createEnhancedToggle(_Frame2, UDim2.new(0, v41, 0.5, -10), function(p55)
    u43 = p55

    _TweenService:Create(_Frame3, u14.colorShift, {
        BackgroundTransparency = p55 and 0.85 or 0.95,
    }):Play()
end)
_RunService.RenderStepped:Connect(function(p56)
    local v57 = u43 and _LocalPlayer.Character

    if v57 then
        local _Humanoid = v57:FindFirstChildOfClass('Humanoid')
        local _HumanoidRootPart = v57:FindFirstChild('HumanoidRootPart')

        if _Humanoid and _HumanoidRootPart then
            local _MoveDirection = _Humanoid.MoveDirection

            if _MoveDirection.Magnitude > 0.1 then
                _HumanoidRootPart.CFrame = _HumanoidRootPart.CFrame + _MoveDirection.Unit * u44 * p56
            end
        end
    end
end)

local u61 = false
local u62 = 50
local u63 = 0
local _Frame6 = Instance.new('Frame')

_Frame6.Size = UDim2.new(1, -40, 0, v38)
_Frame6.Position = UDim2.new(0, 20, 0, v36 + v37)
_Frame6.BackgroundColor3 = Color3.fromRGB(26, 28, 33)
_Frame6.BackgroundTransparency = 0.08
_Frame6.BorderSizePixel = 0
Instance.new('UICorner', _Frame6).CornerRadius = UDim.new(0, 13)
_Frame6.Parent = v20.Configuration

local _Frame7 = Instance.new('Frame', _Frame6)

_Frame7.Size = UDim2.new(1, 4, 1, 4)
_Frame7.Position = UDim2.new(0, -2, 0, -2)
_Frame7.BackgroundColor3 = Color3.fromRGB(74, 177, 255)
_Frame7.BackgroundTransparency = 0.95
_Frame7.BorderSizePixel = 0
_Frame7.ZIndex = _Frame6.ZIndex - 1
Instance.new('UICorner', _Frame7).CornerRadius = UDim.new(0, 15)

local _TextLabel4 = Instance.new('TextLabel', _Frame6)

_TextLabel4.Size = UDim2.new(0, 100, 1, 0)
_TextLabel4.Position = UDim2.new(0, 13, 0, 0)
_TextLabel4.Text = 'JumpPower'
_TextLabel4.TextColor3 = Color3.fromRGB(230, 230, 240)
_TextLabel4.BackgroundTransparency = 1
_TextLabel4.Font = Enum.Font.GothamBold
_TextLabel4.TextSize = 16
_TextLabel4.TextXAlignment = Enum.TextXAlignment.Left

local v67 = 5
local v68 = 100
local v69 = 50
local _Frame8 = Instance.new('Frame', _Frame6)

_Frame8.Size = UDim2.new(0, v39, 0, v40)
_Frame8.Position = UDim2.new(0, 115, 0.5, -v40 / 2)
_Frame8.BackgroundColor3 = Color3.fromRGB(33, 41, 57)
_Frame8.BorderSizePixel = 0
Instance.new('UICorner', _Frame8).CornerRadius = UDim.new(1, 999)

local _Frame9 = Instance.new('Frame', _Frame8)

_Frame9.Size = UDim2.new((v69 - v67) / (v68 - v67), 0, 1, 0)
_Frame9.BackgroundColor3 = Color3.fromRGB(80, 170, 255)
_Frame9.BorderSizePixel = 0
_Frame9.ZIndex = 2
Instance.new('UICorner', _Frame9).CornerRadius = UDim.new(1, 999)
Instance.new('UIGradient', _Frame9).Color = v15

local _TextLabel5 = Instance.new('TextLabel', _Frame8)

_TextLabel5.Size = UDim2.new(0, 48, 1, 0)
_TextLabel5.Position = UDim2.new(1, -50, 0, 0)
_TextLabel5.BackgroundTransparency = 1
_TextLabel5.Text = tostring(v69)
_TextLabel5.TextColor3 = Color3.fromRGB(220, 240, 255)
_TextLabel5.Font = Enum.Font.GothamBold
_TextLabel5.TextSize = 16
_TextLabel5.TextXAlignment = Enum.TextXAlignment.Right
_TextLabel5.ZIndex = 3

v13:setupEnhancedSliderDrag(_Frame9, _Frame8, v67, v68, function(p73)
    u62 = p73

    _TweenService:Create(_TextLabel5, u14.colorShift, {
        TextColor3 = Color3.fromRGB(74, 177, 255),
    }):Play()

    _TextLabel5.Text = tostring(p73)

    wait(0.1)
    _TweenService:Create(_TextLabel5, u14.colorShift, {
        TextColor3 = Color3.fromRGB(220, 240, 255),
    }):Play()
end)
v13:createEnhancedToggle(_Frame6, UDim2.new(0, v41, 0.5, -10), function(p74)
    u61 = p74

    _TweenService:Create(_Frame7, u14.colorShift, {
        BackgroundTransparency = p74 and 0.85 or 0.95,
    }):Play()
end)
_RunService.RenderStepped:Connect(function()
    local v75 = u61 and _LocalPlayer.Character

    if v75 then
        local _Humanoid2 = v75:FindFirstChildOfClass('Humanoid')
        local _HumanoidRootPart2 = v75:FindFirstChild('HumanoidRootPart')

        if _Humanoid2 and (_HumanoidRootPart2 and (_Humanoid2:GetState() == Enum.HumanoidStateType.Jumping and tick() - u63 > 0.15)) then
            _HumanoidRootPart2.Velocity = Vector3.new(_HumanoidRootPart2.Velocity.X, u62, _HumanoidRootPart2.Velocity.Z)
            u63 = tick()
        end
    end
end)

local u78 = false
local u79 = nil
local _Frame10 = Instance.new('Frame')

_Frame10.Size = UDim2.new(1, -40, 0, v38)
_Frame10.Position = UDim2.new(0, 20, 0, v36 + v37 * 2)
_Frame10.BackgroundColor3 = Color3.fromRGB(26, 28, 33)
_Frame10.BackgroundTransparency = 0.08
_Frame10.BorderSizePixel = 0
Instance.new('UICorner', _Frame10).CornerRadius = UDim.new(0, 13)
_Frame10.Parent = v20.Configuration

local _Frame11 = Instance.new('Frame', _Frame10)

_Frame11.Size = UDim2.new(1, 4, 1, 4)
_Frame11.Position = UDim2.new(0, -2, 0, -2)
_Frame11.BackgroundColor3 = Color3.fromRGB(30, 144, 255)
_Frame11.BackgroundTransparency = 0.95
_Frame11.BorderSizePixel = 0
_Frame11.ZIndex = _Frame10.ZIndex - 1
Instance.new('UICorner', _Frame11).CornerRadius = UDim.new(0, 15)

local _TextLabel6 = Instance.new('TextLabel', _Frame10)

_TextLabel6.Size = UDim2.new(0, 160, 1, 0)
_TextLabel6.Position = UDim2.new(0, 13, 0, 0)
_TextLabel6.Text = 'Inf Water'
_TextLabel6.TextColor3 = Color3.fromRGB(230, 230, 240)
_TextLabel6.BackgroundTransparency = 1
_TextLabel6.Font = Enum.Font.GothamBold
_TextLabel6.TextSize = 16
_TextLabel6.TextXAlignment = Enum.TextXAlignment.Left

v13:createEnhancedToggle(_Frame10, UDim2.new(0, 177, 0.5, -10), function(p83)
    u78 = p83

    _TweenService:Create(_Frame11, u14.colorShift, {
        BackgroundTransparency = p83 and 0.85 or 0.95,
    }):Play()
    _TweenService:Create(_TextLabel6, u14.colorShift, {
        TextColor3 = p83 and Color3.fromRGB(30, 144, 255) or Color3.fromRGB(230, 230, 240),
    }):Play()

    if p83 then
        if u79 then
            u79:Disconnect()
        end

        u79 = _RunService.Heartbeat:Connect(function()
            pcall(function()
                local _WaterSource = _ReplicatedStorage:FindFirstChild('WaterSource')

                if _WaterSource then
                    _WaterSource:FireServer('Drank')
                end
            end)
        end)

        u11('Eps1llon Hub', '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Infinite Water enabled!')
    else
        if u79 then
            u79:Disconnect()

            u79 = nil
        end

        u11('Eps1llon Hub', '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Infinite Water disabled!')
    end
end)

local u85 = false
local u86 = 12
local u87 = false
local _Combat = v20.Combat
local _Frame12 = Instance.new('Frame')

_Frame12.Size = UDim2.new(1, -40, 0, v38)
_Frame12.Position = UDim2.new(0, 20, 0, v36)
_Frame12.BackgroundColor3 = Color3.fromRGB(26, 28, 33)
_Frame12.BackgroundTransparency = 0.08
_Frame12.BorderSizePixel = 0
Instance.new('UICorner', _Frame12).CornerRadius = UDim.new(0, 13)
_Frame12.Parent = _Combat

local _Frame13 = Instance.new('Frame', _Frame12)

_Frame13.Size = UDim2.new(1, 4, 1, 4)
_Frame13.Position = UDim2.new(0, -2, 0, -2)
_Frame13.BackgroundColor3 = Color3.fromRGB(74, 177, 255)
_Frame13.BackgroundTransparency = 0.95
_Frame13.BorderSizePixel = 0
_Frame13.ZIndex = _Frame12.ZIndex - 1
Instance.new('UICorner', _Frame13).CornerRadius = UDim.new(0, 15)

local _TextLabel7 = Instance.new('TextLabel', _Frame12)

_TextLabel7.Size = UDim2.new(0, 115, 1, 0)
_TextLabel7.Position = UDim2.new(0, 13, 0, 0)
_TextLabel7.Text = 'Reach Radius'
_TextLabel7.TextColor3 = Color3.fromRGB(230, 230, 240)
_TextLabel7.BackgroundTransparency = 1
_TextLabel7.Font = Enum.Font.GothamBold
_TextLabel7.TextSize = 16
_TextLabel7.TextXAlignment = Enum.TextXAlignment.Left

local v92 = 5
local v93 = 15
local v94 = 12
local _Frame14 = Instance.new('Frame', _Frame12)

_Frame14.Size = UDim2.new(0, v39, 0, v40)
_Frame14.Position = UDim2.new(0, 130, 0.5, -v40 / 2)
_Frame14.BackgroundColor3 = Color3.fromRGB(33, 41, 57)
_Frame14.BorderSizePixel = 0
Instance.new('UICorner', _Frame14).CornerRadius = UDim.new(1, 999)

local _Frame15 = Instance.new('Frame', _Frame14)

_Frame15.Size = UDim2.new((v94 - v92) / (v93 - v92), 0, 1, 0)
_Frame15.BackgroundColor3 = Color3.fromRGB(80, 170, 255)
_Frame15.BorderSizePixel = 0
_Frame15.ZIndex = 2
Instance.new('UICorner', _Frame15).CornerRadius = UDim.new(1, 999)
Instance.new('UIGradient', _Frame15).Color = v16

local _TextLabel8 = Instance.new('TextLabel', _Frame14)

_TextLabel8.Size = UDim2.new(0, 48, 1, 0)
_TextLabel8.Position = UDim2.new(1, -50, 0, 0)
_TextLabel8.BackgroundTransparency = 1
_TextLabel8.Text = tostring(v94)
_TextLabel8.TextColor3 = Color3.fromRGB(220, 240, 255)
_TextLabel8.Font = Enum.Font.GothamBold
_TextLabel8.TextSize = 16
_TextLabel8.TextXAlignment = Enum.TextXAlignment.Right
_TextLabel8.ZIndex = 3

v13:setupEnhancedSliderDrag(_Frame15, _Frame14, v92, v93, function(p98)
    u86 = p98

    _TweenService:Create(_TextLabel8, u14.colorShift, {
        TextColor3 = Color3.fromRGB(74, 177, 255),
    }):Play()

    _TextLabel8.Text = tostring(p98)

    wait(0.1)
    _TweenService:Create(_TextLabel8, u14.colorShift, {
        TextColor3 = Color3.fromRGB(220, 240, 255),
    }):Play()
end)
v13:createEnhancedToggle(_Frame12, UDim2.new(0, v41 + 10, 0.5, -10), function(p99)
    u85 = p99

    _TweenService:Create(_Frame13, u14.colorShift, {
        BackgroundTransparency = p99 and 0.85 or 0.95,
    }):Play()
end)

local _Frame16 = Instance.new('Frame')

_Frame16.Size = UDim2.new(1, -40, 0, v38)
_Frame16.Position = UDim2.new(0, 20, 0, v36 + v37)
_Frame16.BackgroundColor3 = Color3.fromRGB(26, 28, 33)
_Frame16.BackgroundTransparency = 0.08
_Frame16.BorderSizePixel = 0
Instance.new('UICorner', _Frame16).CornerRadius = UDim.new(0, 13)
_Frame16.Parent = _Combat

local _Frame17 = Instance.new('Frame', _Frame16)

_Frame17.Size = UDim2.new(1, 4, 1, 4)
_Frame17.Position = UDim2.new(0, -2, 0, -2)
_Frame17.BackgroundColor3 = Color3.fromRGB(255, 200, 50)
_Frame17.BackgroundTransparency = 0.95
_Frame17.BorderSizePixel = 0
_Frame17.ZIndex = _Frame16.ZIndex - 1
Instance.new('UICorner', _Frame17).CornerRadius = UDim.new(0, 15)

local _TextLabel9 = Instance.new('TextLabel', _Frame16)

_TextLabel9.Size = UDim2.new(0, 145, 1, 0)
_TextLabel9.Position = UDim2.new(0, 13, 0, 0)
_TextLabel9.Text = 'Auto Hit'
_TextLabel9.TextColor3 = Color3.fromRGB(230, 230, 240)
_TextLabel9.BackgroundTransparency = 1
_TextLabel9.Font = Enum.Font.GothamBold
_TextLabel9.TextSize = 16
_TextLabel9.TextXAlignment = Enum.TextXAlignment.Left

v13:createEnhancedToggle(_Frame16, UDim2.new(0, 149, 0.5, -10), function(p103)
    u87 = p103

    _TweenService:Create(_Frame17, u14.colorShift, {
        BackgroundTransparency = p103 and 0.85 or 0.95,
    }):Play()
end)

local function u112(p104)
    local _Hitbox = p104:FindFirstChild('Hitbox', true)
    local _Handle = p104:FindFirstChild('Handle')

    if _Hitbox and (_Handle and (_Hitbox:IsA('BasePart') and _Handle:IsA('BasePart'))) then
        _Hitbox.Size = Vector3.new(u86 * 2, u86 * 2, u86 * 2)
        _Hitbox.Massless = true
        _Hitbox.CanCollide = false
        _Hitbox.Transparency = 1

        local v107, v108, v109 = ipairs(_Hitbox:GetChildren())

        while true do
            local v110

            v109, v110 = v107(v108, v109)

            if v109 == nil then
                break
            end
            if v110:IsA('SpecialMesh') or (v110:IsA('Weld') or (v110:IsA('WeldConstraint') or v110:IsA('BoxHandleAdornment'))) then
                v110:Destroy()
            end
        end

        local _WeldConstraint = Instance.new('WeldConstraint', _Hitbox)

        _WeldConstraint.Part0 = _Handle
        _WeldConstraint.Part1 = _Hitbox
    end
end
local function u114(p113)
    u112(p113)

    if p113:IsA('Tool') then
        p113.Equipped:Connect(function()
            u112(p113)
        end)
        p113.Unequipped:Connect(function()
            u112(p113)
        end)
    end
end
local function u119()
    if _LocalPlayer.Character then
        local v115, v116, v117 = ipairs(_LocalPlayer.Character:GetChildren())

        while true do
            local v118

            v117, v118 = v115(v116, v117)

            if v117 == nil then
                break
            end
            if v118:IsA('Tool') then
                u112(v118)
            end
        end
    end
end
local function u125()
    if _LocalPlayer.Character then
        local v120, v121, v122 = ipairs(_LocalPlayer.Character:GetChildren())

        while true do
            local v123

            v122, v123 = v120(v121, v122)

            if v122 == nil then
                break
            end
            if v123:IsA('Tool') then
                u114(v123)
            end
        end

        _LocalPlayer.Character.ChildAdded:Connect(function(p124)
            if p124:IsA('Tool') then
                wait(0.1)
                u114(p124)
            end
        end)
    end
end

local u126 = nil

coroutine.wrap(function()
    local v127 = false

    while true do
        if u85 ~= v127 then
            if u85 then
                if not u126 then
                    u126 = _RunService.RenderStepped:Connect(u119)
                end

                u125()
            elseif u126 then
                u126:Disconnect()

                u126 = nil
            end

            v127 = u85
        end

        wait(0.22)
    end
end)()
coroutine.wrap(function()
    while true do
        if u87 and _LocalPlayer.Character then
            local v128, v129, v130 = ipairs(_LocalPlayer.Character:GetChildren())
            local v131 = nil
            local u132

            v130, u132 = v128(v129, v130)

            if v130 ~= nil then
                if u132:IsA('Tool') and u132:FindFirstChild('Handle') then
                else
                    continue
                end
            else
                u132 = v131
            end
            if u132 and u132.Activate then
                pcall(function()
                    u132:Activate()
                end)
            end
        end

        wait(0.12)
    end
end)()
loadstring(game:HttpGet('https://raw.githubusercontent.com/JustClips/csgscript/refs/heads/main/module/Esp.lua'))(v20)

local u133 = {}
local u134 = nil
local u135 = nil
local u136 = {}

local function u142(p137)
    if #u133 == 0 then
        return false
    end

    local v138, v139, v140 = ipairs(u133)

    while true do
        local v141

        v140, v141 = v138(v139, v140)

        if v140 == nil then
            break
        end
        if string.find(string.lower(p137), string.lower(v141)) then
            return true
        end
    end

    return false
end
local function u149(p143)
    local v144, v145, v146 = string.gmatch(p143, '([^,]+)')
    local v147 = {}

    while true do
        v146 = v144(v145, v146)

        if v146 == nil then
            break
        end

        local v148 = string.match(v146, '^%s*(.-)%s*$')

        if v148 ~= '' then
            table.insert(v147, v148)
        end
    end

    return v147
end
local function u156()
    local v150, v151, v152 = ipairs(workspace:GetChildren())
    local v153 = {}
    local v154 = 0

    while true do
        local v155

        v152, v155 = v150(v151, v152)

        if v152 == nil then
            break
        end
        if v155:IsA('Tool') and v155:FindFirstChild('Handle') then
            v153[v155.Name] = (v153[v155.Name] or 0) + 1
            v154 = v154 + 1
        end
    end

    return v153, v154
end
local function u163(p157)
    if not _LocalPlayer.Character then
        return false
    end

    local _Humanoid3 = _LocalPlayer.Character:FindFirstChildOfClass('Humanoid')

    if not _Humanoid3 then
        return false
    end

    local v159, v160, v161 = ipairs(workspace:GetChildren())

    while true do
        local v162

        v161, v162 = v159(v160, v161)

        if v161 == nil then
            break
        end
        if v162:IsA('Tool') and (v162:FindFirstChild('Handle') and v162.Name == p157) then
            _Humanoid3:EquipTool(v162)
            u11('Eps1llon Hub', '\u{fffd}\u{fffd} Grabbed ' .. p157)

            return true
        end
    end

    return false
end
local function u169()
    if #u133 == 0 or not _LocalPlayer.Character then
        return
    else
        local _Humanoid4 = _LocalPlayer.Character:FindFirstChildOfClass('Humanoid')

        if _Humanoid4 then
            local v165, v166, v167 = ipairs(workspace:GetChildren())

            while true do
                local v168

                v167, v168 = v165(v166, v167)

                if v167 == nil then
                    break
                end
                if v168:IsA('Tool') and (v168:FindFirstChild('Handle') and u142(v168.Name)) then
                    _Humanoid4:EquipTool(v168)
                    wait(0.05)
                end
            end
        end
    end
end
local function u171()
    if u134 then
        local _, v170 = u156()

        if v170 > 0 then
            u134.Text = 'Tools Available: ' .. v170 .. (#u133 > 0 and ' (Targeting: ' .. #u133 .. ')' or '')
            u134.TextColor3 = Color3.fromRGB(74, 177, 255)
        else
            u134.Text = 'No Tools Available'
            u134.TextColor3 = Color3.fromRGB(120, 120, 120)
        end
    end
end
local function u194()
    if u135 then
        local v172, v173, v174 = ipairs(u136)

        while true do
            local v175

            v174, v175 = v172(v173, v174)

            if v174 == nil then
                break
            end
            if v175 then
                v175:Destroy()
            end
        end

        u136 = {}

        local v176, v177 = u156()

        if v177 == 0 then
            local _TextLabel10 = Instance.new('TextLabel')

            _TextLabel10.Size = UDim2.new(1, -10, 0, 20)
            _TextLabel10.Position = UDim2.new(0, 5, 0, 5)
            _TextLabel10.Text = 'No tools found in workspace'
            _TextLabel10.TextColor3 = Color3.fromRGB(120, 120, 120)
            _TextLabel10.BackgroundTransparency = 1
            _TextLabel10.Font = Enum.Font.Gotham
            _TextLabel10.TextSize = 12
            _TextLabel10.TextXAlignment = Enum.TextXAlignment.Center
            _TextLabel10.Parent = u135

            table.insert(u136, _TextLabel10)
        else
            local v179, v180, v181 = pairs(v176)
            local v182 = {}

            while true do
                local v183

                v181, v183 = v179(v180, v181)

                if v181 == nil then
                    break
                end

                table.insert(v182, {
                    name = v181,
                    count = v183,
                })
            end

            table.sort(v182, function(p184, p185)
                return p184.name < p185.name
            end)

            local v186 = 5
            local v187 = 5

            for v188 = 1, math.min(#v182, v186)do
                local u189 = v182[v188]
                local _TextButton = Instance.new('TextButton')

                _TextButton.Size = UDim2.new(1, -10, 0, 16)
                _TextButton.Position = UDim2.new(0, 5, 0, v187)
                _TextButton.BackgroundColor3 = Color3.fromRGB(20, 22, 26)
                _TextButton.BackgroundTransparency = 0.3
                _TextButton.BorderSizePixel = 0
                Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 4)
                _TextButton.Parent = u135

                local _TextLabel11 = Instance.new('TextLabel', _TextButton)

                _TextLabel11.Size = UDim2.new(1, -35, 1, 0)
                _TextLabel11.Position = UDim2.new(0, 5, 0, 0)
                _TextLabel11.Text = u189.name
                _TextLabel11.TextColor3 = u142(u189.name) and Color3.fromRGB(74, 177, 255) or Color3.fromRGB(200, 200, 200)
                _TextLabel11.BackgroundTransparency = 1
                _TextLabel11.Font = Enum.Font.Gotham
                _TextLabel11.TextSize = 9
                _TextLabel11.TextTruncate = Enum.TextTruncate.AtEnd

                local _TextLabel12 = Instance.new('TextLabel', _TextButton)

                _TextLabel12.Size = UDim2.new(0, 30, 1, 0)
                _TextLabel12.Position = UDim2.new(1, -30, 0, 0)
                _TextLabel12.Text = 'x' .. u189.count
                _TextLabel12.TextColor3 = Color3.fromRGB(150, 150, 150)
                _TextLabel12.BackgroundTransparency = 1
                _TextLabel12.Font = Enum.Font.GothamBold
                _TextLabel12.TextSize = 8

                _TextButton.MouseEnter:Connect(function()
                    _TweenService:Create(_TextButton, TweenInfo.new(0.15), {BackgroundTransparency = 0.1}):Play()
                    _TweenService:Create(_TextLabel11, TweenInfo.new(0.15), {TextSize = 10}):Play()
                end)
                _TextButton.MouseLeave:Connect(function()
                    _TweenService:Create(_TextButton, TweenInfo.new(0.15), {BackgroundTransparency = 0.3}):Play()
                    _TweenService:Create(_TextLabel11, TweenInfo.new(0.15), {TextSize = 9}):Play()
                end)
                _TextButton.MouseButton1Click:Connect(function()
                    if u163(u189.name) then
                        _TweenService:Create(_TextButton, TweenInfo.new(0.1), {
                            BackgroundColor3 = Color3.fromRGB(74, 177, 255),
                        }):Play()
                        wait(0.1)
                        _TweenService:Create(_TextButton, TweenInfo.new(0.2), {
                            BackgroundColor3 = Color3.fromRGB(20, 22, 26),
                        }):Play()
                        u194()
                    end
                end)
                table.insert(u136, _TextButton)

                v187 = v187 + 18
            end

            if v186 < #v182 then
                local _TextLabel13 = Instance.new('TextLabel')

                _TextLabel13.Size = UDim2.new(1, -10, 0, 16)
                _TextLabel13.Position = UDim2.new(0, 5, 0, v187)
                _TextLabel13.Text = '... and ' .. #v182 - v186 .. ' more tools'
                _TextLabel13.TextColor3 = Color3.fromRGB(120, 120, 120)
                _TextLabel13.BackgroundTransparency = 1
                _TextLabel13.Font = Enum.Font.Gotham
                _TextLabel13.TextSize = 9
                _TextLabel13.TextXAlignment = Enum.TextXAlignment.Center
                _TextLabel13.Parent = u135

                table.insert(u136, _TextLabel13)

                v187 = v187 + 16
            end

            u135.CanvasSize = UDim2.new(0, 0, 0, v187 + 5)
        end
    else
        return
    end
end

local _Inventory = v20.Inventory
local _Frame18 = Instance.new('Frame')

_Frame18.Size = UDim2.new(1, -40, 0, 48)
_Frame18.Position = UDim2.new(0, 20, 0, v36)
_Frame18.BackgroundColor3 = Color3.fromRGB(26, 28, 33)
_Frame18.BackgroundTransparency = 0.08
_Frame18.BorderSizePixel = 0
Instance.new('UICorner', _Frame18).CornerRadius = UDim.new(0, 13)
_Frame18.Parent = _Inventory

local _Frame19 = Instance.new('Frame', _Frame18)

_Frame19.Size = UDim2.new(1, 4, 1, 4)
_Frame19.Position = UDim2.new(0, -2, 0, -2)
_Frame19.BackgroundColor3 = Color3.fromRGB(255, 200, 50)
_Frame19.BackgroundTransparency = 0.95
_Frame19.BorderSizePixel = 0
_Frame19.ZIndex = _Frame18.ZIndex - 1
Instance.new('UICorner', _Frame19).CornerRadius = UDim.new(0, 15)

local _TextLabel14 = Instance.new('TextLabel', _Frame18)

_TextLabel14.Size = UDim2.new(1, -20, 0, 20)
_TextLabel14.Position = UDim2.new(0, 13, 0, 2)
_TextLabel14.Text = 'Target Tools (comma separated)'
_TextLabel14.TextColor3 = Color3.fromRGB(200, 200, 200)
_TextLabel14.BackgroundTransparency = 1
_TextLabel14.Font = Enum.Font.Gotham
_TextLabel14.TextSize = 12
_TextLabel14.TextXAlignment = Enum.TextXAlignment.Left

local _TextBox = Instance.new('TextBox', _Frame18)

_TextBox.Size = UDim2.new(1, -86, 0, 24)
_TextBox.Position = UDim2.new(0, 13, 0, 22)
_TextBox.PlaceholderText = 'e.g: Spear, Stick'
_TextBox.Text = ''
_TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextBox.BackgroundColor3 = Color3.fromRGB(33, 41, 57)
_TextBox.BorderSizePixel = 0
_TextBox.Font = Enum.Font.Gotham
_TextBox.TextSize = 14
_TextBox.TextXAlignment = Enum.TextXAlignment.Left
Instance.new('UICorner', _TextBox).CornerRadius = UDim.new(0, 8)

local _TextButton2 = Instance.new('TextButton', _Frame18)

_TextButton2.Size = UDim2.new(0, 60, 0, 24)
_TextButton2.Position = UDim2.new(1, -73, 0, 22)
_TextButton2.Text = 'Update'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.BackgroundColor3 = Color3.fromRGB(80, 170, 255)
_TextButton2.BorderSizePixel = 0
_TextButton2.Font = Enum.Font.GothamBold
_TextButton2.TextSize = 14
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0, 8)
Instance.new('UIGradient', _TextButton2).Color = v15

local _Frame20 = Instance.new('Frame')

_Frame20.Size = UDim2.new(1, -40, 0, 36)
_Frame20.Position = UDim2.new(0, 20, 0, 115)
_Frame20.BackgroundColor3 = Color3.fromRGB(26, 28, 33)
_Frame20.BackgroundTransparency = 0.08
_Frame20.BorderSizePixel = 0
Instance.new('UICorner', _Frame20).CornerRadius = UDim.new(0, 13)
_Frame20.Parent = _Inventory
u134 = Instance.new('TextLabel', _Frame20)
u134.Size = UDim2.new(1, -90, 1, 0)
u134.Position = UDim2.new(0, 13, 0, 0)
u134.Text = 'Tools Available: 0'
u134.TextColor3 = Color3.fromRGB(120, 120, 120)
u134.BackgroundTransparency = 1
u134.Font = Enum.Font.GothamBold
u134.TextSize = 14
u134.TextXAlignment = Enum.TextXAlignment.Left

local _TextButton3 = Instance.new('TextButton', _Frame20)

_TextButton3.Size = UDim2.new(0, 68, 0, 28)
_TextButton3.Position = UDim2.new(1, -78, 0.5, -14)
_TextButton3.Text = 'Refresh'
_TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton3.BackgroundColor3 = Color3.fromRGB(80, 170, 255)
_TextButton3.BorderSizePixel = 0
_TextButton3.Font = Enum.Font.GothamBold
_TextButton3.TextSize = 14
Instance.new('UICorner', _TextButton3).CornerRadius = UDim.new(0, 8)
Instance.new('UIGradient', _TextButton3).Color = v15
u135 = Instance.new('ScrollingFrame')
u135.Size = UDim2.new(1, -40, 0, 110)
u135.Position = UDim2.new(0, 20, 0, 160)
u135.BackgroundColor3 = Color3.fromRGB(20, 22, 26)
u135.BackgroundTransparency = 0.1
u135.BorderSizePixel = 0
u135.ScrollBarThickness = 6
u135.ScrollBarImageColor3 = Color3.fromRGB(80, 170, 255)
u135.ScrollBarImageTransparency = 0.3
u135.CanvasSize = UDim2.new(0, 0, 0, 0)
u135.Visible = true
u135.ScrollingDirection = Enum.ScrollingDirection.Y
u135.VerticalScrollBarInset = Enum.ScrollBarInset.ScrollBar
u135.Parent = _Inventory
Instance.new('UICorner', u135).CornerRadius = UDim.new(0, 13)

_TextButton2.MouseEnter:Connect(function()
    _TweenService:Create(_TextButton2, u14.buttonHover, {
        BackgroundColor3 = Color3.fromRGB(100, 190, 255),
    }):Play()
end)
_TextButton2.MouseLeave:Connect(function()
    _TweenService:Create(_TextButton2, u14.buttonHover, {
        BackgroundColor3 = Color3.fromRGB(80, 170, 255),
    }):Play()
end)
_TextButton3.MouseEnter:Connect(function()
    _TweenService:Create(_TextButton3, u14.buttonHover, {
        BackgroundColor3 = Color3.fromRGB(100, 190, 255),
    }):Play()
end)
_TextButton3.MouseLeave:Connect(function()
    _TweenService:Create(_TextButton3, u14.buttonHover, {
        BackgroundColor3 = Color3.fromRGB(80, 170, 255),
    }):Play()
end)
_TextButton2.MouseButton1Click:Connect(function()
    u133 = u149(_TextBox.Text)

    u11('Eps1llon Hub', '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Target updated: ' .. (#u133 > 0 and table.concat(u133, ', ') or 'none (auto-grab disabled)'))
    _TweenService:Create(_Frame19, u14.buttonClick, {BackgroundTransparency = 0.7}):Play()
    wait(0.2)
    _TweenService:Create(_Frame19, u14.buttonClick, {BackgroundTransparency = 0.95}):Play()
    u171()
    u194()
end)
_TextBox.FocusLost:Connect(function(p203)
    if p203 then
        u133 = u149(_TextBox.Text)

        u171()
        u194()
    end
end)
_TextButton3.MouseButton1Click:Connect(function()
    u171()
    u194()
    u11('Eps1llon Hub', '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Tool list refreshed!')
end)
u194()
coroutine.wrap(function()
    while true do
        u171()
        u194()
        wait(3)
    end
end)()
workspace.ChildAdded:Connect(function(p204)
    if p204:IsA('Tool') and (p204:FindFirstChild('Handle') and u142(p204.Name)) then
        wait(0.1)

        local _Character = _LocalPlayer.Character

        if _Character then
            _Character = _LocalPlayer.Character:FindFirstChildOfClass('Humanoid')
        end
        if _Character then
            _Character:EquipTool(p204)
        end
    end
end)
_LocalPlayer.CharacterAdded:Connect(function()
    wait(1)
    u169()
end)

local u206 = false
local u207 = false

local function u214(p208)
    u206 = p208

    local v209, v210, v211 = ipairs(workspace:GetDescendants())

    while true do
        local v212

        v211, v212 = v209(v210, v211)

        if v211 == nil then
            break
        end
        if v212:IsA('ProximityPrompt') then
            v212.HoldDuration = p208 and 0.01 or 0.5
        end
    end

    u11('Eps1llon Hub', p208 and '\u{fffd}\u{fffd} Instant Pickup enabled!' or '\u{fffd}\u{fffd} Instant Pickup disabled!')

    if p208 then
        workspace.DescendantAdded:Connect(function(p213)
            if p213:IsA('ProximityPrompt') and u206 then
                p213.HoldDuration = 0.01
            end
        end)
    end
end
local function u216(p215)
    u207 = p215
end

_RunService.RenderStepped:Connect(function()
    local _Character2 = _LocalPlayer.Character

    if _Character2 then
        _Character2 = _Character2:FindFirstChild('HumanoidRootPart')
    end
    if u207 and _Character2 then
        local v218 = _Animals
        local v219, v220, v221 = ipairs(v218:GetChildren())
        local v222 = {}

        while true do
            local v223

            v221, v223 = v219(v220, v221)

            if v221 == nil then
                break
            end
            if string.lower(v223.Name) == 'cow' then
                table.insert(v222, v223)
            end
        end

        local v224, v225, v226 = ipairs(workspace:GetChildren())

        while true do
            local v227

            v226, v227 = v224(v225, v226)

            if v226 == nil then
                break
            end
            if string.lower(v227.Name) == 'cow' then
                table.insert(v222, v227)
            end
        end

        local v228 = #v222
        local v229, v230, v231 = ipairs(v222)

        while true do
            local v232

            v231, v232 = v229(v230, v231)

            if v231 == nil then
                break
            end

            local _HumanoidRootPart3 = v232:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart3 and isnetworkowner(_HumanoidRootPart3) then
                local v234 = tick() * 3 + 2 * math.pi / v228 * (v231 - 1)

                _HumanoidRootPart3.CFrame = CFrame.new(Vector3.new(_Character2.Position.X + math.cos(v234) * 10, _Character2.Position.Y, _Character2.Position.Z + math.sin(v234) * 10), _Character2.Position)
            end
        end
    end
end)

local function u238()
    local _LocalPlayer2 = game.Players.LocalPlayer
    local v236 = _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart')

    if v236 then
        v236 = _LocalPlayer2.Character.HumanoidRootPart.CFrame
    end

    local _Character3 = _LocalPlayer2.Character

    if _Character3 then
        _Character3 = _LocalPlayer2.Character:FindFirstChildWhichIsA('Humanoid')
    end
    if replicatesignal then
        replicatesignal(_LocalPlayer2.Kill)
    elseif _Character3 then
        _Character3:ChangeState(Enum.HumanoidStateType.Dead)
    else
        _LocalPlayer2.Character:BreakJoints()
    end

    _LocalPlayer2.CharacterAdded:Wait()

    for _ = 1, 20 do
        game:GetService('RunService').Heartbeat:Wait()

        if _LocalPlayer2.Character then
            if _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart') then
                _LocalPlayer2.Character.HumanoidRootPart.CFrame = v236
            end
        end
    end
end
local function u247()
    if not _LocalPlayer.Character then
        return u11('Eps1llon Hub', '\u{fffd}\u{fffd} Character not found!')
    end

    local _HumanoidRootPart4 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

    if not _HumanoidRootPart4 then
        return u11('Eps1llon Hub', '\u{fffd}\u{fffd} HumanoidRootPart not found!')
    end

    local v240, v241, v242 = ipairs(_LocalPlayer.Character:GetChildren())
    local v243 = nil

    while true do
        local u244

        v242, u244 = v240(v241, v242)

        if v242 == nil then
            u244 = v243

            break
        end
        if u244:IsA('Tool') and string.find(string.lower(u244.Name), 'seed') then
            break
        end
    end

    if not u244 then
        return u11('Eps1llon Hub', '\u{fffd}\u{fffd} No seed found! Hold a seed first.')
    end

    local u245 = _HumanoidRootPart4.CFrame - Vector3.new(0, 3, 0)
    local u246 = u245 - Vector3.new(0, 0.736, 0)

    pcall(function()
        _ReplicatedStorage:WaitForChild('Deploy'):InvokeServer(u244.Name, u245, u246)
        u11('Eps1llon Hub', '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Tree planted with ' .. u244.Name .. '!')
    end)
end

local _Misc = v20.Misc
local v249 = v36
local _Frame21 = Instance.new('Frame', _Misc)

_Frame21.Size = UDim2.new(1, -40, 0, v38)
_Frame21.Position = UDim2.new(0, 20, 0, v249)
_Frame21.BackgroundColor3 = Color3.fromRGB(26, 28, 33)
_Frame21.BackgroundTransparency = 0.08
_Frame21.BorderSizePixel = 0
Instance.new('UICorner', _Frame21).CornerRadius = UDim.new(0, 13)

local _Frame22 = Instance.new('Frame', _Frame21)

_Frame22.Size = UDim2.new(1, 4, 1, 4)
_Frame22.Position = UDim2.new(0, -2, 0, -2)
_Frame22.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
_Frame22.BackgroundTransparency = 0.95
_Frame22.BorderSizePixel = 0
_Frame22.ZIndex = _Frame21.ZIndex - 1
Instance.new('UICorner', _Frame22).CornerRadius = UDim.new(0, 15)

local _TextLabel15 = Instance.new('TextLabel', _Frame21)

_TextLabel15.Size = UDim2.new(0, 160, 1, 0)
_TextLabel15.Position = UDim2.new(0, 13, 0, 0)
_TextLabel15.Text = 'Instant Pickup'
_TextLabel15.TextColor3 = Color3.fromRGB(230, 230, 240)
_TextLabel15.BackgroundTransparency = 1
_TextLabel15.Font = Enum.Font.GothamBold
_TextLabel15.TextSize = 16
_TextLabel15.TextXAlignment = Enum.TextXAlignment.Left

v13:createEnhancedToggle(_Frame21, UDim2.new(0, 177, 0.5, -10), function(p253)
    u214(p253)
    _TweenService:Create(_Frame22, u14.colorShift, {
        BackgroundTransparency = p253 and 0.85 or 0.95,
    }):Play()
    _TweenService:Create(_TextLabel15, u14.colorShift, {
        TextColor3 = p253 and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(230, 230, 240),
    }):Play()
end)

local v254 = v249 + v37
local _Frame23 = Instance.new('Frame', _Misc)

_Frame23.Size = UDim2.new(1, -40, 0, v38)
_Frame23.Position = UDim2.new(0, 20, 0, v254)
_Frame23.BackgroundColor3 = Color3.fromRGB(26, 28, 33)
_Frame23.BackgroundTransparency = 0.08
_Frame23.BorderSizePixel = 0
Instance.new('UICorner', _Frame23).CornerRadius = UDim.new(0, 13)

local _Frame24 = Instance.new('Frame', _Frame23)

_Frame24.Size = UDim2.new(1, 4, 1, 4)
_Frame24.Position = UDim2.new(0, -2, 0, -2)
_Frame24.BackgroundColor3 = Color3.fromRGB(100, 255, 100)
_Frame24.BackgroundTransparency = 0.95
_Frame24.BorderSizePixel = 0
_Frame24.ZIndex = _Frame23.ZIndex - 1
Instance.new('UICorner', _Frame24).CornerRadius = UDim.new(0, 15)

local _TextLabel16 = Instance.new('TextLabel', _Frame23)

_TextLabel16.Size = UDim2.new(0, 160, 1, 0)
_TextLabel16.Position = UDim2.new(0, 13, 0, 0)
_TextLabel16.Text = 'Cow Orbit'
_TextLabel16.TextColor3 = Color3.fromRGB(230, 230, 240)
_TextLabel16.BackgroundTransparency = 1
_TextLabel16.Font = Enum.Font.GothamBold
_TextLabel16.TextSize = 16
_TextLabel16.TextXAlignment = Enum.TextXAlignment.Left

v13:createEnhancedToggle(_Frame23, UDim2.new(0, 177, 0.5, -10), function(p258)
    u216(p258)
    _TweenService:Create(_Frame24, u14.colorShift, {
        BackgroundTransparency = p258 and 0.85 or 0.95,
    }):Play()
    _TweenService:Create(_TextLabel16, u14.colorShift, {
        TextColor3 = p258 and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(230, 230, 240),
    }):Play()
end)

local v259 = v254 + v37
local _Frame25 = Instance.new('Frame', _Misc)

_Frame25.Size = UDim2.new(1, -40, 0, v38)
_Frame25.Position = UDim2.new(0, 20, 0, v259)
_Frame25.BackgroundColor3 = Color3.fromRGB(26, 28, 33)
_Frame25.BackgroundTransparency = 0.08
_Frame25.BorderSizePixel = 0
Instance.new('UICorner', _Frame25).CornerRadius = UDim.new(0, 13)

local _Frame26 = Instance.new('Frame', _Frame25)

_Frame26.Size = UDim2.new(1, 4, 1, 4)
_Frame26.Position = UDim2.new(0, -2, 0, -2)
_Frame26.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
_Frame26.BackgroundTransparency = 0.95
_Frame26.BorderSizePixel = 0
_Frame26.ZIndex = _Frame25.ZIndex - 1
Instance.new('UICorner', _Frame26).CornerRadius = UDim.new(0, 15)

local _TextLabel17 = Instance.new('TextLabel', _Frame25)

_TextLabel17.Size = UDim2.new(0, 160, 1, 0)
_TextLabel17.Position = UDim2.new(0, 13, 0, 0)
_TextLabel17.Text = 'Kill the Carrier'
_TextLabel17.TextColor3 = Color3.fromRGB(230, 230, 240)
_TextLabel17.BackgroundTransparency = 1
_TextLabel17.Font = Enum.Font.GothamBold
_TextLabel17.TextSize = 16
_TextLabel17.TextXAlignment = Enum.TextXAlignment.Left

local _TextButton4 = Instance.new('TextButton', _Frame25)

_TextButton4.Size = UDim2.new(0, 80, 0, 24)
_TextButton4.Position = UDim2.new(0, 190, 0.5, -12)
_TextButton4.BackgroundColor3 = Color3.fromRGB(255, 100, 100)
_TextButton4.BorderSizePixel = 0
_TextButton4.Text = 'EXECUTE'
_TextButton4.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton4.Font = Enum.Font.GothamBold
_TextButton4.TextSize = 14
Instance.new('UICorner', _TextButton4).CornerRadius = UDim.new(0, 8)

_TextButton4.MouseEnter:Connect(function()
    _TweenService:Create(_TextButton4, u14.buttonHover, {
        Size = UDim2.new(0, 84, 0, 28),
        BackgroundColor3 = Color3.fromRGB(255, 120, 120),
    }):Play()
end)
_TextButton4.MouseLeave:Connect(function()
    _TweenService:Create(_TextButton4, u14.buttonHover, {
        Size = UDim2.new(0, 80, 0, 24),
        BackgroundColor3 = Color3.fromRGB(255, 100, 100),
    }):Play()
end)
_TextButton4.MouseButton1Click:Connect(function()
    _TweenService:Create(_TextButton4, u14.buttonClick, {
        BackgroundColor3 = Color3.fromRGB(200, 50, 50),
    }):Play()
    _TweenService:Create(_Frame26, u14.buttonClick, {BackgroundTransparency = 0.7}):Play()
    u11('Eps1llon Hub', '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Executing Kill the Carrier...')
    u238()
    wait(0.2)
    _TweenService:Create(_TextButton4, u14.buttonClick, {
        BackgroundColor3 = Color3.fromRGB(255, 100, 100),
    }):Play()
    _TweenService:Create(_Frame26, u14.buttonClick, {BackgroundTransparency = 0.95}):Play()
end)

local v264 = v259 + v37
local _Frame27 = Instance.new('Frame', _Misc)

_Frame27.Size = UDim2.new(1, -40, 0, v38)
_Frame27.Position = UDim2.new(0, 20, 0, v264)
_Frame27.BackgroundColor3 = Color3.fromRGB(26, 28, 33)
_Frame27.BackgroundTransparency = 0.08
_Frame27.BorderSizePixel = 0
Instance.new('UICorner', _Frame27).CornerRadius = UDim.new(0, 13)

local _Frame28 = Instance.new('Frame', _Frame27)

_Frame28.Size = UDim2.new(1, 4, 1, 4)
_Frame28.Position = UDim2.new(0, -2, 0, -2)
_Frame28.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
_Frame28.BackgroundTransparency = 0.95
_Frame28.BorderSizePixel = 0
_Frame28.ZIndex = _Frame27.ZIndex - 1
Instance.new('UICorner', _Frame28).CornerRadius = UDim.new(0, 15)

local _TextLabel18 = Instance.new('TextLabel', _Frame27)

_TextLabel18.Size = UDim2.new(0, 160, 1, 0)
_TextLabel18.Position = UDim2.new(0, 13, 0, 0)
_TextLabel18.Text = 'Plant Tree'
_TextLabel18.TextColor3 = Color3.fromRGB(230, 230, 240)
_TextLabel18.BackgroundTransparency = 1
_TextLabel18.Font = Enum.Font.GothamBold
_TextLabel18.TextSize = 16
_TextLabel18.TextXAlignment = Enum.TextXAlignment.Left

local _TextButton5 = Instance.new('TextButton', _Frame27)

_TextButton5.Size = UDim2.new(0, 80, 0, 24)
_TextButton5.Position = UDim2.new(0, 190, 0.5, -12)
_TextButton5.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
_TextButton5.BorderSizePixel = 0
_TextButton5.Text = 'PLANT'
_TextButton5.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton5.Font = Enum.Font.GothamBold
_TextButton5.TextSize = 14
Instance.new('UICorner', _TextButton5).CornerRadius = UDim.new(0, 8)

_TextButton5.MouseEnter:Connect(function()
    _TweenService:Create(_TextButton5, u14.buttonHover, {
        Size = UDim2.new(0, 84, 0, 28),
        BackgroundColor3 = Color3.fromRGB(70, 220, 70),
    }):Play()
end)
_TextButton5.MouseLeave:Connect(function()
    _TweenService:Create(_TextButton5, u14.buttonHover, {
        Size = UDim2.new(0, 80, 0, 24),
        BackgroundColor3 = Color3.fromRGB(50, 200, 50),
    }):Play()
end)
_TextButton5.MouseButton1Click:Connect(function()
    _TweenService:Create(_TextButton5, u14.buttonClick, {
        BackgroundColor3 = Color3.fromRGB(30, 150, 30),
    }):Play()
    _TweenService:Create(_Frame28, u14.buttonClick, {BackgroundTransparency = 0.7}):Play()
    u247()
    wait(0.2)
    _TweenService:Create(_TextButton5, u14.buttonClick, {
        BackgroundColor3 = Color3.fromRGB(50, 200, 50),
    }):Play()
    _TweenService:Create(_Frame28, u14.buttonClick, {BackgroundTransparency = 0.95}):Play()
end)

local v269 = v264 + v37
local _Frame29 = Instance.new('Frame', _Misc)

_Frame29.Size = UDim2.new(1, -40, 0, 40)
_Frame29.Position = UDim2.new(0, 20, 0, v269)
_Frame29.BackgroundColor3 = Color3.fromRGB(26, 28, 33)
_Frame29.BackgroundTransparency = 0.08
_Frame29.BorderSizePixel = 0
Instance.new('UICorner', _Frame29).CornerRadius = UDim.new(0, 13)

local _Frame30 = Instance.new('Frame', _Frame29)

_Frame30.Size = UDim2.new(1, 4, 1, 4)
_Frame30.Position = UDim2.new(0, -2, 0, -2)
_Frame30.BackgroundColor3 = Color3.fromRGB(255, 165, 0)
_Frame30.BackgroundTransparency = 0.95
_Frame30.BorderSizePixel = 0
_Frame30.ZIndex = _Frame29.ZIndex - 1
Instance.new('UICorner', _Frame30).CornerRadius = UDim.new(0, 15)

local _TextLabel19 = Instance.new('TextLabel', _Frame29)

_TextLabel19.Size = UDim2.new(1, -20, 0, 20)
_TextLabel19.Position = UDim2.new(0, 13, 0, 3)
_TextLabel19.Text = 'Job GUI'
_TextLabel19.TextColor3 = Color3.fromRGB(230, 230, 240)
_TextLabel19.BackgroundTransparency = 1
_TextLabel19.Font = Enum.Font.GothamBold
_TextLabel19.TextSize = 16
_TextLabel19.TextXAlignment = Enum.TextXAlignment.Left

local function u275(p273)
    pcall(function()
        local v274 = {
            _ReplicatedStorage:WaitForChild('Jobs'):WaitForChild(p273),
        }

        _ReplicatedStorage:WaitForChild('ChangeJob'):FireServer(unpack(v274))
        u11('Eps1llon Hub', '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Changed job to ' .. p273 .. '!')
    end)
end

v13:createEnhancedDropdown(_Frame29, UDim2.new(0, 13, 0, 25), {
    'Harvester',
    'Hunter',
    'Warrior',
    'Engineer',
}, function(p276)
    u275(p276)
    _TweenService:Create(_Frame30, u14.buttonClick, {BackgroundTransparency = 0.7}):Play()
    wait(0.2)
    _TweenService:Create(_Frame30, u14.buttonClick, {BackgroundTransparency = 0.95}):Play()
end)

local u277 = true

local function u280()
    if u12 and u12.MainFrame then
        u277 = not u277

        local v278 = u277 and 0 or 1

        if u277 then
            u12.MainFrame.Visible = true
        end

        local v279 = _TweenService:Create(u12.MainFrame, TweenInfo.new(0.5, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {BackgroundTransparency = v278})

        v279:Play()

        if not u277 then
            v279.Completed:Connect(function()
                if not u277 then
                    u12.MainFrame.Visible = false
                end
            end)
        end
    end
end

_UserInputService.InputBegan:Connect(function(p281, p282)
    if not p282 then
        if p281.KeyCode == Enum.KeyCode.Insert then
            u280()
        end
    end
end)

local function v295(p283)
    local _Frame31 = Instance.new('Frame', p283)

    _Frame31.Size = UDim2.new(0, 20, 0, 20)
    _Frame31.Position = UDim2.new(1, -20, 1, -20)
    _Frame31.BackgroundColor3 = Color3.fromRGB(80, 170, 255)
    _Frame31.BackgroundTransparency = 0.3
    _Frame31.BorderSizePixel = 0
    _Frame31.ZIndex = 1000
    Instance.new('UICorner', _Frame31).CornerRadius = UDim.new(0, 5)

    local _TextLabel20 = Instance.new('TextLabel', _Frame31)

    _TextLabel20.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel20.BackgroundTransparency = 1
    _TextLabel20.Text = '\u{fffd}\u{fffd}'
    _TextLabel20.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel20.TextScaled = true
    _TextLabel20.Font = Enum.Font.SourceSansBold

    _Frame31.MouseEnter:Connect(function()
        _TweenService:Create(_Frame31, u14.buttonHover, {
            BackgroundTransparency = 0.1,
            Size = UDim2.new(0, 25, 0, 25),
            Position = UDim2.new(1, -25, 1, -25),
        }):Play()
    end)
    _Frame31.MouseLeave:Connect(function()
        _TweenService:Create(_Frame31, u14.buttonHover, {
            BackgroundTransparency = 0.3,
            Size = UDim2.new(0, 20, 0, 20),
            Position = UDim2.new(1, -20, 1, -20),
        }):Play()
    end)

    local u286 = false
    local u287 = nil
    local u288 = nil

    _Frame31.InputBegan:Connect(function(p289)
        if p289.UserInputType == Enum.UserInputType.MouseButton1 then
            u286 = true
            u287 = p289.Position
            u288 = p283.Size
        end
    end)
    _UserInputService.InputChanged:Connect(function(p290)
        if u286 and p290.UserInputType == Enum.UserInputType.MouseMovement then
            local v291 = p290.Position - u287
            local v292 = _TweenService
            local v293 = {
                Size = UDim2.new(u288.X.Scale, math.max(400, u288.X.Offset + v291.X), u288.Y.Scale, math.max(300, u288.Y.Offset + v291.Y)),
            }

            v292:Create(p283, TweenInfo.new(0.1, Enum.EasingStyle.Quad), v293):Play()
        end
    end)
    _UserInputService.InputEnded:Connect(function(p294)
        if u286 and p294.UserInputType == Enum.UserInputType.MouseButton1 then
            u286 = false

            _TweenService:Create(_Frame31, u14.buttonHover, {
                BackgroundTransparency = 0.3,
                Size = UDim2.new(0, 20, 0, 20),
                Position = UDim2.new(1, -20, 1, -20),
            }):Play()
        end
    end)
end

if u12 and u12.MainFrame then
    local _MainFrame = u12.MainFrame

    if syn and syn.protect_gui then
        syn.protect_gui(_MainFrame)
    end

    _MainFrame.Parent = _LocalPlayer:WaitForChild('PlayerGui')

    v295(_MainFrame)
end

task.delay(1, u11, 'Eps1llon Hub', '\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} Hub with External Chat loaded successfully! Press Insert to toggle.')
