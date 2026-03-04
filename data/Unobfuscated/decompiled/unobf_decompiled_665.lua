
local _TweenService = game:GetService('TweenService')
local _RunService = game:GetService('RunService')
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local u5 = {
    MaxVisible = 3,
    Spacing = 10,
    Width = 350,
    Padding = 12,
    Corner = 12,
    FadeTime = 0.22,
    SlideTime = 0.28,
    DefaultDuration = 4,
    Styles = {
        info = {
            Accent = Color3.fromRGB(255, 0, 0),
            Bg = Color3.fromRGB(0, 0, 0),
            Text = Color3.fromRGB(255, 0, 0),
        },
        success = {
            Accent = Color3.fromRGB(16, 185, 129),
            Bg = Color3.fromRGB(240, 255, 244),
            Text = Color3.fromRGB(18, 18, 18),
        },
        warn = {
            Accent = Color3.fromRGB(245, 158, 11),
            Bg = Color3.fromRGB(255, 250, 240),
            Text = Color3.fromRGB(18, 18, 18),
        },
        error = {
            Accent = Color3.fromRGB(239, 68, 68),
            Bg = Color3.fromRGB(255, 244, 244),
            Text = Color3.fromRGB(18, 18, 18),
        },
    },
}
local u6 = {}
local u7 = {}
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'CoolNotificationGUI'
_ScreenGui.ResetOnSpawn = false

local v9 = _LocalPlayer

_ScreenGui.Parent = _LocalPlayer.WaitForChild(v9, 'PlayerGui')

local _Frame = Instance.new('Frame')

_Frame.BackgroundTransparency = 1
_Frame.Size = UDim2.new(0, u5.Width, 0, 0)
_Frame.Position = UDim2.new(0.98, 0, 0.05, 0)
_Frame.AnchorPoint = Vector2.new(1, 0)
_Frame.Parent = _ScreenGui

local function u24(p11, p12, p13)
    local v14 = u5.Styles[p13] or u5.Styles.info
    local _Frame2 = Instance.new('Frame')

    _Frame2.Size = UDim2.new(1, 0, 0, 72)
    _Frame2.BackgroundColor3 = v14.Bg
    _Frame2.BorderSizePixel = 0

    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, u5.Corner)
    _UICorner.Parent = _Frame2

    local _UIPadding = Instance.new('UIPadding')

    _UIPadding.PaddingLeft = UDim.new(0, u5.Padding)
    _UIPadding.PaddingRight = UDim.new(0, u5.Padding)
    _UIPadding.PaddingTop = UDim.new(0, 10)
    _UIPadding.PaddingBottom = UDim.new(0, 10)
    _UIPadding.Parent = _Frame2

    local _Frame3 = Instance.new('Frame')

    _Frame3.Size = UDim2.new(0, 6, 1, 0)
    _Frame3.BackgroundColor3 = v14.Accent
    _Frame3.BorderSizePixel = 0
    _Frame3.Parent = _Frame2

    local _Frame4 = Instance.new('Frame')

    _Frame4.BackgroundTransparency = 1
    _Frame4.Size = UDim2.new(1, -u5.Padding * 2 - 6, 1, 0)
    _Frame4.Position = UDim2.new(0, 6 + u5.Padding, 0, 0)
    _Frame4.Parent = _Frame2

    local _TextLabel = Instance.new('TextLabel')

    _TextLabel.Size = UDim2.new(1, 0, 0, 22)
    _TextLabel.BackgroundTransparency = 1
    _TextLabel.Font = Enum.Font.SourceSansBold
    _TextLabel.TextSize = 16
    _TextLabel.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel.Text = p11
    _TextLabel.TextColor3 = v14.Text
    _TextLabel.Parent = _Frame4

    local _TextLabel2 = Instance.new('TextLabel')

    _TextLabel2.Size = UDim2.new(1, 0, 0, 36)
    _TextLabel2.Position = UDim2.new(0, 0, 0, 22)
    _TextLabel2.BackgroundTransparency = 1
    _TextLabel2.Font = Enum.Font.SourceSans
    _TextLabel2.TextSize = 14
    _TextLabel2.TextWrapped = true
    _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left
    _TextLabel2.Text = p12
    _TextLabel2.TextColor3 = v14.Text
    _TextLabel2.Parent = _Frame4

    local _Frame5 = Instance.new('Frame')

    _Frame5.Size = UDim2.new(1, 0, 0, 6)
    _Frame5.Position = UDim2.new(0, 0, 1, -6)
    _Frame5.BackgroundTransparency = 0.85
    _Frame5.BorderSizePixel = 0
    _Frame5.Parent = _Frame2

    local _Frame6 = Instance.new('Frame')

    _Frame6.Size = UDim2.new(1, 0, 1, 0)
    _Frame6.BackgroundColor3 = v14.Accent
    _Frame6.BorderSizePixel = 0
    _Frame6.Parent = _Frame5

    return _Frame2, _Frame6
end
local function u32()
    local v25, v26, v27 = ipairs(u6)
    local v28 = 0

    while true do
        local v29

        v27, v29 = v25(v26, v27)

        if v27 == nil then
            break
        end

        local _Instance = v29.Instance
        local v31 = (v27 - 1) * (_Instance.Size.Y.Offset + u5.Spacing)

        _TweenService:Create(_Instance, TweenInfo.new(u5.SlideTime, Enum.EasingStyle.Quart), {
            Position = UDim2.new(0, 0, 0, v31),
        }):Play()

        v28 = v28 + _Instance.Size.Y.Offset
    end

    _Frame.Size = UDim2.new(0, u5.Width, 0, v28 + u5.Spacing * (#u6 - 1))
end
local function u56(p33)
    local u34, u35 = u24(p33.title, p33.message, p33.style)

    u34.Parent = _Frame

    table.insert(u6, {Instance = u34})
    u32()

    u34.BackgroundTransparency = 1

    local v36, v37, v38 = ipairs(u34:GetDescendants())

    while true do
        local v39

        v38, v39 = v36(v37, v38)

        if v38 == nil then
            break
        end
        if v39:IsA('TextLabel') then
            v39.TextTransparency = 1
        end
    end

    _TweenService:Create(u34, TweenInfo.new(u5.FadeTime), {BackgroundTransparency = 0}):Play()

    local v40, v41, v42 = ipairs(u34:GetDescendants())

    while true do
        local v43

        v42, v43 = v40(v41, v42)

        if v42 == nil then
            break
        end
        if v43:IsA('TextLabel') then
            _TweenService:Create(v43, TweenInfo.new(u5.FadeTime), {TextTransparency = 0}):Play()
        end
    end

    local u44 = tick()

    spawn(function()
        while true do
            local v45 = 1 - (tick() - u44) / p33.duration
            local v46 = math.clamp(v45, 0, 1)

            u35.Size = UDim2.new(v46, 0, 1, 0)

            if v46 <= 0 then
                break
            end

            _RunService.Heartbeat:Wait()
        end

        _TweenService:Create(u34, TweenInfo.new(u5.FadeTime), {BackgroundTransparency = 1}):Play()

        local v47 = u34
        local v48, v49, v50 = ipairs(v47:GetDescendants())

        while true do
            local v51

            v50, v51 = v48(v49, v50)

            if v50 == nil then
                break
            end
            if v51:IsA('TextLabel') then
                _TweenService:Create(v51, TweenInfo.new(u5.FadeTime), {TextTransparency = 1}):Play()
            end
        end

        wait(u5.FadeTime + 0.05)

        local v52, v53, v54 = ipairs(u6)

        while true do
            local v55

            v54, v55 = v52(v53, v54)

            if v54 == nil then
                break
            end
            if v55.Instance == u34 then
                table.remove(u6, v54)

                break
            end
        end

        u34:Destroy()
        u32()

        if #u7 > 0 then
            u56((table.remove(u7, 1)))
        end
    end)
end

function _G.Notify(p57, p58, p59, p60)
    local v61 = {
        title = p57 or 'Title',
        message = p58 or 'Message',
        duration = p59 or u5.DefaultDuration,
        style = p60 or 'info',
    }

    if #u6 < u5.MaxVisible then
        u56(v61)
    else
        table.insert(u7, v61)
    end
end

local function u68()
    local v62 = _Players
    local v63, v64, v65 = pairs(v62:GetPlayers())

    while true do
        local v66

        v65, v66 = v63(v64, v65)

        if v65 == nil then
            break
        end
        if v66 ~= game.Players.LocalPlayer and v66.Character and v66.Character:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart = v66.Character.HumanoidRootPart

            _HumanoidRootPart.Size = Vector3.new(75, 75, 75)
            _HumanoidRootPart.Transparency = getgenv().Setting.HITBOX_VISIBLE and 0.9 or 1
            _HumanoidRootPart.BrickColor = BrickColor.new('Really red')
            _HumanoidRootPart.Material = Enum.Material.Neon
            _HumanoidRootPart.CanCollide = false
        end
    end
end

task.spawn(function()
    while task.wait(0.1) do
        u68()
    end
end)

local _ScreenGui2 = Instance.new('ScreenGui')

_ScreenGui2.Name = 'TiltFlyButtonGUI'
_ScreenGui2.ResetOnSpawn = false
_ScreenGui2.Parent = _LocalPlayer.PlayerGui

local _TextButton = Instance.new('TextButton')

_TextButton.Size = UDim2.new(0, 100, 0, 40)
_TextButton.Position = UDim2.new(0, 25, 0.2, 0)
_TextButton.Text = 'glitch jump' .. '(' .. getgenv().Setting.JumpKey .. ')'
_TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.TextColor3 = Color3.new(1, 0, 0)
_TextButton.Font = Enum.Font.SourceSansBold
_TextButton.TextSize = 16
_TextButton.Parent = _ScreenGui2
_TextButton.Draggable = true
_TextButton.Active = true
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0.5, 0)

local function u72()
    local _HumanoidRootPart2 = (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):FindFirstChild('HumanoidRootPart')

    if _HumanoidRootPart2 then
        _HumanoidRootPart2.Velocity = Vector3.new(0, 360, 0)
    end
end

_TextButton.MouseButton1Click:Connect(function()
    u72()
end)

local u73 = Enum.KeyCode[string.upper(getgenv().Setting.JumpKey)]

game:GetService('UserInputService').InputBegan:Connect(function(p74, p75)
    if p74.KeyCode == u73 and not p75 then
        u72()
    end
end)

local _TextButton2 = Instance.new('TextButton')

_TextButton2.Size = UDim2.new(0, 100, 0, 40)
_TextButton2.Position = UDim2.new(0, 25, 0.35, 0)
_TextButton2.Text = 'speed boost:off'
_TextButton2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.TextColor3 = Color3.new(1, 0, 0)
_TextButton2.Font = Enum.Font.SourceSansBold
_TextButton2.TextSize = 16
_TextButton2.Parent = _ScreenGui2
_TextButton2.Draggable = true
_TextButton2.Active = true
Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(0.5, 0)

local u77 = false
local u78 = nil

local function u80()
    if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('Humanoid') then
        local _Humanoid = _LocalPlayer.Character.Humanoid

        if u77 then
            if u78 then
                u78:Disconnect()
            end

            _Humanoid.WalkSpeed = 350
            u78 = _Humanoid:GetPropertyChangedSignal('WalkSpeed'):Connect(function()
                _Humanoid.WalkSpeed = 350
            end)
        elseif u78 then
            u78:Disconnect()
        end
    end
end

_TextButton2.MouseButton1Click:Connect(function()
    u77 = not u77
    _TextButton2.Text = u77 and 'speed boost:on' or 'speed boost:off'

    u80()
end)

local u81 = {}

local function u87(p82)
    if p82.Character and p82.Character:FindFirstChild('Head') then
        if not p82.Character.Head:FindFirstChild('ESP') then
            local _BillboardGui = Instance.new('BillboardGui')

            _BillboardGui.Name = 'ESP'
            _BillboardGui.Size = UDim2.new(0, 160, 0, 30)
            _BillboardGui.StudsOffset = Vector3.new(0, 3, 0)
            _BillboardGui.AlwaysOnTop = true
            _BillboardGui.Adornee = p82.Character.Head

            local _TextLabel3 = Instance.new('TextLabel', _BillboardGui)

            _TextLabel3.AnchorPoint = Vector2.new(0.5, 0.5)
            _TextLabel3.Position = UDim2.new(0.5, 0, 0.5, 0)
            _TextLabel3.Size = UDim2.new(1, 0, 1, 0)
            _TextLabel3.BackgroundTransparency = 1
            _TextLabel3.TextColor3 = Color3.new(1, 0, 0)
            _TextLabel3.TextStrokeTransparency = 0.5
            _TextLabel3.Font = Enum.Font.Michroma
            _TextLabel3.TextScaled = true
            _TextLabel3.RichText = true
            _BillboardGui.Parent = p82.Character.Head

            local _Humanoid2 = p82.Character:FindFirstChild('Humanoid')

            local function v86()
                if p82.Character and p82.Character:FindFirstChild('Humanoid') then
                    _TextLabel3.Text = string.format("<font color='rgb(255,0,0)'>%s</font>\n<font color='rgb(85,255,255)'>[%d / %d]</font>", p82.Name, math.floor(_Humanoid2.Health), _Humanoid2.MaxHealth)
                end
            end

            v86()
            Color3.fromRGB()

            u81[p82] = {}

            table.insert(u81[p82], _Humanoid2.HealthChanged:Connect(v86))
            table.insert(u81[p82], _RunService.RenderStepped:Connect(v86))
        end
    else
        return
    end
end

task.spawn(function()
    while task.wait(0.1) do
        local v88 = _Players
        local v89, v90, v91 = ipairs(v88:GetPlayers())

        while true do
            local v92

            v91, v92 = v89(v90, v91)

            if v91 == nil then
                break
            end
            if v92 ~= _LocalPlayer then
                u87(v92)
            end
        end
    end
end)

local v93 = _Players
local v94, v95, v96 = ipairs(_Players.GetPlayers(v93))
local v97 = _Players

while true do
    local v98

    v96, v98 = v94(v95, v96)

    if v96 == nil then
        break
    end

    local _BountyHonor = v98:WaitForChild('leaderstats', 10):WaitForChild('Bounty/Honor', 10)

    if _BountyHonor and _BountyHonor.Value >= 10000000 then
        _G.Notify('There is 10M+! ' .. v98.Name, 'by krovyn hub', 3, 'info')
    end
end

v97.PlayerAdded:Connect(function(p100)
    local _BountyHonor2 = p100:WaitForChild('leaderstats', 10):WaitForChild('Bounty/Honor', 10)

    if _BountyHonor2 and _BountyHonor2.Value >= 10000000 then
        _G.Notify('Join 10M+! ' .. p100.Name, 'by krovyn hub', 3, 'info')
    end
end)
_G.Notify('Set up complete!', 'by krovyn hub', 5, 'info')
