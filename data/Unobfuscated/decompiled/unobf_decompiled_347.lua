
local _Players = game:GetService('Players')
local _TweenService = game:GetService('TweenService')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local u5 = setclipboard or toclipboard
local _LocalPlayer = _Players.LocalPlayer
local _ScreenGui = Instance.new('ScreenGui')

_ScreenGui.Name = 'InviteNotifier'
_ScreenGui.ResetOnSpawn = false
_ScreenGui.Parent = _LocalPlayer:WaitForChild('PlayerGui')

local u8 = {}
local u9 = {}
local u10 = {}
local _Frame = Instance.new('Frame')

_Frame.Name = 'NotifyFrame'
_Frame.Size = UDim2.new(0, 420, 0, 160)
_Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.BackgroundColor3 = Color3.fromRGB(25, 15, 5)
_Frame.BackgroundTransparency = 0
_Frame.BorderSizePixel = 0
_Frame.Parent = _ScreenGui

table.insert(u8, _Frame)

local _UIScale = Instance.new('UIScale', _Frame)

_UIScale.Scale = 0.5
Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 20)

local _Frame2 = Instance.new('Frame', _ScreenGui)

_Frame2.Size = _Frame.Size
_Frame2.Position = _Frame.Position + UDim2.new(0, 6, 0, 6)
_Frame2.AnchorPoint = _Frame.AnchorPoint
_Frame2.BackgroundColor3 = Color3.fromRGB(15, 8, 0)
_Frame2.BackgroundTransparency = 0.8
_Frame2.ZIndex = _Frame.ZIndex - 1
Instance.new('UIScale', _Frame2).Scale = 0.5
Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(0, 20)

table.insert(u8, _Frame2)

local _UIStroke = Instance.new('UIStroke', _Frame)

_UIStroke.Thickness = 4
_UIStroke.Color = Color3.fromRGB(255, 80, 0)
_UIStroke.Transparency = 0.3
_UIStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

table.insert(u8, _UIStroke)

local _ImageLabel = Instance.new('ImageLabel', _Frame)

_ImageLabel.Size = UDim2.new(0, 40, 0, 40)
_ImageLabel.Position = UDim2.new(0, 10, 0.5, -20)
_ImageLabel.BackgroundTransparency = 1
_ImageLabel.Image = 'rbxassetid://118412042626887'
_ImageLabel.ScaleType = Enum.ScaleType.Fit
_ImageLabel.ImageTransparency = 1

table.insert(u8, _ImageLabel)

local _TextLabel = Instance.new('TextLabel', _Frame)

_TextLabel.Size = UDim2.new(1, -70, 1, -40)
_TextLabel.Position = UDim2.new(0, 60, 0, 10)
_TextLabel.BackgroundTransparency = 1
_TextLabel.Text = 'Join our Discord server for key!'
_TextLabel.TextColor3 = Color3.fromRGB(255, 150, 50)
_TextLabel.TextScaled = true
_TextLabel.RichText = true
_TextLabel.TextStrokeTransparency = 1
_TextLabel.TextTransparency = 1
_TextLabel.Font = Enum.Font.GothamBold
_TextLabel.TextXAlignment = Enum.TextXAlignment.Left

table.insert(u8, _TextLabel)

local _TextButton = Instance.new('TextButton', _Frame)

_TextButton.Size = UDim2.new(0, 140, 0, 36)
_TextButton.Position = UDim2.new(0.5, -70, 0.75, 0)
_TextButton.BackgroundColor3 = Color3.fromRGB(200, 80, 0)
_TextButton.Text = 'Press W to copy'
_TextButton.TextColor3 = Color3.new(1, 1, 1)
_TextButton.Font = Enum.Font.GothamBold
_TextButton.TextSize = 18
_TextButton.BackgroundTransparency = 1
_TextButton.TextTransparency = 1
Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 10)

table.insert(u8, _TextButton)

local _UIStroke2 = Instance.new('UIStroke', _TextButton)

_UIStroke2.Thickness = 3
_UIStroke2.Color = Color3.fromRGB(255, 120, 0)
_UIStroke2.Transparency = 1
_UIStroke2.ApplyStrokeMode = Enum.ApplyStrokeMode.Border

table.insert(u8, _UIStroke2)

local u19 = nil

local function v25()
    local u20 = 3
    local u21 = 0.8
    local u22 = 1.2

    u19 = _RunService.Heartbeat:Connect(function()
        local v23 = tick() % u20 / u20
        local v24 = u21 + (u22 - u21) * (0.5 - 0.5 * math.cos(2 * math.pi * v23))

        _UIStroke.Color = Color3.fromRGB(255 * v24, 80 * v24, 0)
        _UIStroke2.Color = Color3.fromRGB(255 * v24, 120 * v24, 0)
    end)

    table.insert(u10, u19)
end
local function u30(p26, p27, p28)
    local v29 = _TweenService:Create(p26, p27, p28)

    v29:Play()
    table.insert(u9, v29)

    return v29
end
local function v32()
    local v31 = TweenInfo.new(1, Enum.EasingStyle.Sine, Enum.EasingDirection.Out)

    u30(_UIScale, v31, {Scale = 1})
    u30(_Frame2:FindFirstChild('UIScale'), v31, {Scale = 1})
    u30(_TextLabel, v31, {
        TextTransparency = 0,
        TextStrokeTransparency = 0.7,
    })
    u30(_ImageLabel, v31, {ImageTransparency = 0})
    u30(_TextButton, v31, {
        BackgroundTransparency = 0,
        TextTransparency = 0,
    })
    u30(_UIStroke2, v31, {Transparency = 0.3})
end
local function u42()
    local v33, v34, v35 = ipairs(u10)

    while true do
        local v36

        v35, v36 = v33(v34, v35)

        if v35 == nil then
            break
        end

        pcall(v36.Disconnect, v36)
    end

    u10 = {}

    local v37 = TweenInfo.new(2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)

    u30(_Frame, v37, {BackgroundTransparency = 1})
    u30(_Frame2, v37, {BackgroundTransparency = 1})
    u30(_TextLabel, v37, {TextTransparency = 1})
    u30(_ImageLabel, v37, {ImageTransparency = 1})
    u30(_TextButton, v37, {
        BackgroundTransparency = 1,
        TextTransparency = 1,
    })
    u30(_UIStroke2, v37, {Transparency = 1})
    u30(_UIStroke, v37, {Transparency = 1})
    task.delay(2.1, function()
        local v38, v39, v40 = ipairs(u8)

        while true do
            local u41

            v40, u41 = v38(v39, v40)

            if v40 == nil then
                break
            end

            pcall(function()
                u41:Destroy()
            end)
        end

        pcall(function()
            _ScreenGui:Destroy()
        end)
    end)
end
local function v46(p43, p44)
    if p43.KeyCode == Enum.KeyCode.W and not p44 then
        local v45 = 'https://discord.gg/rc3TDqKmjN'

        if u5 then
            u5(v45)
        end

        pcall(function()
            game.StarterGui:SetCore('SendNotification', {
                Title = 'Invite Copied!',
                Text = 'Paste it in your browser to join the server.',
                Duration = 5,
                Button1 = 'Okk!',
            })
        end)
        u30(_TextButton, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            BackgroundColor3 = Color3.fromRGB(100, 200, 100),
        })
        u30(_UIStroke2, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            Color = Color3.fromRGB(100, 255, 100),
        })

        _TextButton.Text = '\u{fffd}\u{fffd} Copied!'

        task.delay(0.3, u42)
    end
end

local v47 = _UserInputService.InputBegan:Connect(v46)

table.insert(u10, v47)
v32()
v25()
task.wait(4)

local u48 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local _RunService2 = game:GetService('RunService')
local _Players2 = game:GetService('Players')
local _UserInputService2 = game:GetService('UserInputService')
local _CurrentCamera = workspace.CurrentCamera
local v53 = u48
local v54 = {
    Name = 'AimReaper V2',
    Icon = 118412042626887,
    LoadingTitle = 'AimReaper V2',
    LoadingSubtitle = 'Made by imploses\u{2764}\u{fe0f}',
    Theme = {
        TextColor = Color3.fromRGB(240, 240, 240),
        GlowAccent = Color3.fromRGB(255, 165, 0),
        Background = Color3.fromRGB(15, 15, 15),
        Topbar = Color3.fromRGB(20, 20, 20),
        TopbarAccent = Color3.fromRGB(255, 165, 0),
        Shadow = Color3.fromRGB(255, 165, 0),
        NotificationBackground = Color3.fromRGB(255, 165, 0),
        NotificationStroke = Color3.fromRGB(255, 165, 0),
        NotificationActionsBackground = Color3.fromRGB(255, 165, 0),
        TabBackground = Color3.fromRGB(25, 25, 25),
        TabStroke = Color3.fromRGB(255, 165, 0),
        TabBackgroundSelected = Color3.fromRGB(30, 30, 30),
        TabTextColor = Color3.fromRGB(200, 200, 200),
        SelectedTabTextColor = Color3.fromRGB(255, 165, 0),
        ElementBackground = Color3.fromRGB(25, 25, 25),
        ElementBackgroundHover = Color3.fromRGB(265, 165, 0),
        SecondaryElementBackground = Color3.fromRGB(20, 20, 20),
        ElementStroke = Color3.fromRGB(0, 0, 0),
        SecondaryElementStroke = Color3.fromRGB(50, 50, 50),
        SliderBackground = Color3.fromRGB(40, 40, 40),
        SliderProgress = Color3.fromRGB(0, 0, 0),
        SliderStroke = Color3.fromRGB(255, 165, 0),
        ToggleBackground = Color3.fromRGB(30, 30, 30),
        ToggleEnabled = Color3.fromRGB(255, 165, 0),
        ToggleDisabled = Color3.fromRGB(100, 100, 100),
        ToggleEnabledStroke = Color3.fromRGB(255, 180, 50),
        ToggleDisabledStroke = Color3.fromRGB(125, 125, 125),
        ToggleEnabledOuterStroke = Color3.fromRGB(255, 140, 0),
        ToggleDisabledOuterStroke = Color3.fromRGB(65, 65, 65),
        DropdownSelected = Color3.fromRGB(35, 35, 35),
        DropdownUnselected = Color3.fromRGB(25, 25, 25),
        InputBackground = Color3.fromRGB(25, 25, 25),
        InputStroke = Color3.fromRGB(255, 165, 0),
        PlaceholderColor = Color3.fromRGB(150, 150, 150),
    },
    ConfigurationSaving = {
        Enabled = true,
        FolderName = 'AimReaperConfig',
        FileName = 'Settings',
    },
    Discord = {
        Enabled = true,
        Invite = 'ud7qhFq9vs',
        RememberJoins = false,
    },
    KeySystem = true,
    KeySettings = {
        Title = 'AimReaperOnTop',
        Subtitle = 'Key System',
        Note = 'Join discord for key (no ads) dsc.gg/aimreaper',
        FileName = 'sybaulilbro',
        SaveKey = true,
        GrabKeyFromSite = true,
        Key = {
            'https://pastebin.com/raw/qnRfU5sd',
        },
    },
}
local v55 = u48.CreateWindow(v53, v54)
local _Aimbot = v55:CreateTab('Aimbot', 118412042626887)
local _ESP = v55:CreateTab('ESP', 118412042626887)
local _Discord = v55:CreateTab('Discord', 118412042626887)

local function u68()
    local v59, v60, v61 = ipairs(workspace.Players:GetChildren())
    local v62 = {}

    while true do
        local v63

        v61, v63 = v59(v60, v61)

        if v61 == nil then
            break
        end

        local v64, v65, v66 = ipairs(v63:GetChildren())

        while true do
            local v67

            v66, v67 = v64(v65, v66)

            if v66 == nil then
                break
            end
            if v67:IsA('Model') then
                table.insert(v62, v67)
            end
        end
    end

    return v62
end
local function u73(p69)
    local _Team = _Players2.LocalPlayer.Team
    local _Folder = p69:FindFirstChildWhichIsA('Folder')

    if _Folder then
        _Folder = _Folder:FindFirstChildOfClass('MeshPart')
    end
    if not _Folder then
        return false
    end

    local _Name = _Folder.BrickColor.Name

    return (_Name ~= 'Black' or _Team.Name ~= 'Phantoms') and (_Name == 'Black' or _Team.Name ~= 'Ghosts')
end

local u74 = {
    enabled = false,
    connections = {},
    holding = false,
    target = nil,
    last_pos = nil,
    last_time = nil,
    velocity = Vector3.new(),
    deadzone = 2,
    min_speed = 10,
    max_speed = 50,
    speed_factor = 0.5,
    prediction_time = 0.05,
    fov = 100,
    show_fov = true,
    fov_color = Color3.fromRGB(255, 255, 255),
    wall_check = true,
    fov_circle = nil,
    fov_circle = Drawing.new('Circle'),
}

u74.fov_circle.Visible = false
u74.fov_circle.Color = u74.fov_color
u74.fov_circle.Thickness = 1
u74.fov_circle.Filled = false
u74.fov_circle.Transparency = 1
u74.fov_circle.Radius = u74.fov
u74.fov_circle.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)

local v75 = _CurrentCamera

_CurrentCamera.GetPropertyChangedSignal(v75, 'ViewportSize'):Connect(function()
    u74.fov_circle.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
end)

function u74.get_head(_, p76)
    local v77, v78, v79 = ipairs(p76:GetChildren())

    while true do
        local v80

        v79, v80 = v77(v78, v79)

        if v79 == nil then
            break
        end
        if v80:IsA('BasePart') then
            local _SpecialMesh = v80:FindFirstChildOfClass('SpecialMesh')

            if _SpecialMesh and _SpecialMesh.MeshId == 'rbxassetid://6179256256' then
                return v80
            end
        end
    end
end
function u74.is_visible(p82, p83)
    if not p82.wall_check then
        return true
    end

    local _Position = _CurrentCamera.CFrame.Position
    local v85 = p83.Position - _Position
    local v86 = Ray.new(_Position, v85.Unit * v85.Magnitude)
    local v87, _ = workspace:FindPartOnRayWithIgnoreList(v86, {
        _CurrentCamera,
        _Players2.LocalPlayer.Character,
    })

    return v87 == p83
end
function u74.get_closest_player(p88)
    local _huge = math.huge
    local v90 = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
    local v91, v92, v93 = ipairs(u68())
    local v94 = nil

    while true do
        local v95

        v93, v95 = v91(v92, v93)

        if v93 == nil then
            break
        end
        if not v95:IsDescendantOf(workspace.Ignore.DeadBody) and u73(v95) then
            local v96 = p88:get_head(v95)

            if v96 and p88:is_visible(v96) then
                local v97, v98 = _CurrentCamera:WorldToViewportPoint(v96.Position)

                if v98 then
                    local _Magnitude = (Vector2.new(v97.X, v97.Y) - v90).Magnitude

                    if _Magnitude < p88.fov then
                        if _Magnitude < _huge then
                            v94 = v96
                            _huge = _Magnitude
                        end
                    end
                end
            end
        end
    end

    return v94
end
function u74.update_fov(p100)
    if p100.fov_circle then
        p100.fov_circle.Visible = p100.show_fov
        p100.fov_circle.Color = p100.fov_color
        p100.fov_circle.Radius = p100.fov
    end
end
function u74.Enable(p101)
    if not p101.enabled then
        p101.enabled = true

        local v105 = _UserInputService2.InputBegan:Connect(function(p102)
            if p102.UserInputType == Enum.UserInputType.MouseButton2 then
                p101.holding = true
                p101.target = p101:get_closest_player()

                local v103 = p101
                local _target = p101.target

                if _target then
                    _target = p101.target.Position
                end

                v103.last_pos = _target
                p101.last_time = tick()
                p101.velocity = Vector3.new()
            end
        end)
        local v107 = _UserInputService2.InputEnded:Connect(function(p106)
            if p106.UserInputType == Enum.UserInputType.MouseButton2 then
                p101.holding = false
                p101.target = nil
                p101.last_pos = nil
                p101.last_time = nil
                p101.velocity = Vector3.new()
            end
        end)
        local v114 = _RunService2.RenderStepped:Connect(function()
            if p101.enabled then
                p101:update_fov()

                if p101.holding and (p101.target and p101.target.Parent) then
                    if p101.last_pos then
                        local v108 = tick() - p101.last_time

                        if v108 > 0 then
                            p101.velocity = (p101.target.Position - p101.last_pos) / v108
                        end
                    end

                    p101.last_pos = p101.target.Position
                    p101.last_time = tick()

                    local v109, v110 = _CurrentCamera:WorldToViewportPoint(p101.target.Position + p101.velocity * p101.prediction_time)

                    if v110 then
                        local v111 = _UserInputService2:GetMouseLocation()
                        local v112 = Vector2.new(v109.X, v109.Y) - v111

                        if v112.Magnitude > p101.deadzone then
                            local v113 = math.clamp(v112.Magnitude * p101.speed_factor, p101.min_speed, p101.max_speed)

                            if v113 < v112.Magnitude then
                                v112 = v112.Unit * v113 or v112
                            end

                            mousemoverel(v112.X, v112.Y)
                        end
                    end
                end
            end
        end)

        table.insert(p101.connections, v105)
        table.insert(p101.connections, v107)
        table.insert(p101.connections, v114)
    end
end
function u74.Disable(p115)
    if p115.enabled then
        p115.enabled = false

        if p115.fov_circle then
            p115.fov_circle.Visible = false
        end

        local v116, v117, v118 = ipairs(p115.connections)

        while true do
            local v119

            v118, v119 = v116(v117, v118)

            if v118 == nil then
                break
            end

            v119:Disconnect()
        end

        p115.connections = {}
        p115.holding = false
        p115.target = nil
        p115.last_pos = nil
        p115.last_time = nil
        p115.velocity = Vector3.new()
    end
end

local v121 = _Aimbot:CreateToggle({
    Name = 'Enable Aimbot',
    CurrentValue = false,
    Flag = 'AimbotEnabled',
    Callback = function(p120)
        if p120 then
            u74:Enable()
            u48:Notify({
                Title = 'AimReaper',
                Content = 'Aimbot enabled',
                Duration = 4.5,
                Image = 118412042626887,
            })
        else
            u74:Disable()
            u48:Notify({
                Title = 'AimReaper',
                Content = 'Aimbot disabled',
                Duration = 4.5,
                Image = 118412042626887,
            })
        end
    end,
})

if v121.UIElement then
    v121.UIElement.BorderSizePixel = 0

    local v122, v123, v124 = pairs(v121.UIElement:GetChildren())

    while true do
        local v125

        v124, v125 = v122(v123, v124)

        if v124 == nil then
            break
        end
        if v125:IsA('Frame') or v125:IsA('TextButton') then
            v125.BorderSizePixel = 0
        end
    end
end

local v127 = _Aimbot:CreateToggle({
    Name = 'Wall Check',
    CurrentValue = u74.wall_check,
    Flag = 'WallCheck',
    Callback = function(p126)
        u74.wall_check = p126
    end,
})

if v127.UIElement then
    v127.UIElement.BorderSizePixel = 0

    local v128, v129, v130 = pairs(v127.UIElement:GetChildren())

    while true do
        local v131, v132 = v128(v129, v130)

        if v131 == nil then
            break
        end

        v130 = v131

        if v132:IsA('Frame') or v132:IsA('TextButton') then
            v132.BorderSizePixel = 0
        end
    end
end

local v134 = _Aimbot:CreateToggle({
    Name = 'Show FOV',
    CurrentValue = u74.show_fov,
    Flag = 'ShowFOV',
    Callback = function(p133)
        u74.show_fov = p133

        u74:update_fov()
    end,
})

if v134.UIElement then
    v134.UIElement.BorderSizePixel = 0

    local v135, v136, v137 = pairs(v134.UIElement:GetChildren())

    while true do
        local v138, v139 = v135(v136, v137)

        if v138 == nil then
            break
        end

        v137 = v138

        if v139:IsA('Frame') or v139:IsA('TextButton') then
            v139.BorderSizePixel = 0
        end
    end
end

local v141 = _Aimbot:CreateColorPicker({
    Name = 'FOV Color',
    Color = u74.fov_color,
    Flag = 'FOVColor',
    Callback = function(p140)
        u74.fov_color = p140

        u74:update_fov()
    end,
})

if v141.UIElement then
    v141.UIElement.BorderSizePixel = 0

    local v142, v143, v144 = pairs(v141.UIElement:GetChildren())

    while true do
        local v145

        v144, v145 = v142(v143, v144)

        if v144 == nil then
            break
        end
        if v145:IsA('Frame') or v145:IsA('TextButton') then
            v145.BorderSizePixel = 0
        end
    end
end

local v147 = _Aimbot:CreateSlider({
    Name = 'FOV Radius',
    Range = {50, 500},
    Increment = 10,
    Suffix = 'px',
    CurrentValue = u74.fov,
    Flag = 'FOVRadius',
    Callback = function(p146)
        u74.fov = p146

        u74:update_fov()
    end,
})

if v147.UIElement then
    v147.UIElement.BorderSizePixel = 0

    local v148, v149, v150 = pairs(v147.UIElement:GetChildren())

    while true do
        local v151

        v150, v151 = v148(v149, v150)

        if v150 == nil then
            break
        end
        if v151:IsA('Frame') or v151:IsA('TextButton') then
            v151.BorderSizePixel = 0
        end
    end
end

local u189 = {
    enabled = false,
    show_box = true,
    box_color = Color3.fromRGB(255, 255, 255),
    storage = {esp_cache = {}},
    connection = nil,
    get_torso = function(_, p152)
        local v153, v154, v155 = ipairs(p152:GetChildren())

        while true do
            local v156

            v155, v156 = v153(v154, v155)

            if v155 == nil then
                break
            end
            if v156:IsA('BasePart') then
                local _SpecialMesh2 = v156:FindFirstChildOfClass('SpecialMesh')

                if _SpecialMesh2 and _SpecialMesh2.MeshId == 'rbxassetid://4049240078' then
                    return v156
                end
            end
        end

        return nil
    end,
    cache_object = function(p158, p159)
        if not p158.storage.esp_cache[p159] then
            p158.storage.esp_cache[p159] = {
                box_square = Drawing.new('Square'),
                box_outline = Drawing.new('Square'),
            }
        end
    end,
    uncache_object = function(p160, p161)
        local v162 = p160.storage.esp_cache[p161]

        if v162 then
            if v162.box_square then
                v162.box_square:Remove()
            end
            if v162.box_outline then
                v162.box_outline:Remove()
            end

            p160.storage.esp_cache[p161] = nil
        end
    end,
    hide_all_boxes = function(p163)
        local v164, v165, v166 = pairs(p163.storage.esp_cache)

        while true do
            local v167

            v166, v167 = v164(v165, v166)

            if v166 == nil then
                break
            end
            if v167.box_square then
                v167.box_square.Visible = false
            end
            if v167.box_outline then
                v167.box_outline.Visible = false
            end
        end
    end,
    Enable = function(p168)
        if not p168.connection then
            p168.connection = _RunService2.RenderStepped:Connect(function()
                p168:Update()
            end)
        end
    end,
    Disable = function(p169)
        if p169.connection then
            p169.connection:Disconnect()

            p169.connection = nil
        end

        p169:hide_all_boxes()

        local v170, v171, v172 = pairs(p169.storage.esp_cache)

        while true do
            v172 = v170(v171, v172)

            if v172 == nil then
                break
            end

            p169:uncache_object(v172)
        end
    end,
    Update = function(p173)
        if p173.enabled then
            local v174, v175, v176 = ipairs(u68())

            while true do
                local v177

                v176, v177 = v174(v175, v176)

                if v176 == nil then
                    break
                end
                if u73(v177) then
                    p173:cache_object(v177)
                else
                    p173:uncache_object(v177)
                end
            end

            local v178, v179, v180 = pairs(p173.storage.esp_cache)

            while true do
                local v181

                v180, v181 = v178(v179, v180)

                if v180 == nil then
                    break
                end
                if v180:IsDescendantOf(workspace) then
                    local v182 = p173:get_torso(v180)

                    if v182 then
                        local v183, v184 = _CurrentCamera:WorldToViewportPoint(v182.Position)

                        if v184 then
                            local _Magnitude2 = (v182.Position - _CurrentCamera.CFrame.Position).Magnitude
                            local v186 = Vector2.new(v183.X, v183.Y)
                            local v187 = 1000 / _Magnitude2 * 80 / _CurrentCamera.FieldOfView
                            local v188 = Vector2.new(math.round(3 * v187), math.round(4 * v187))

                            if p173.show_box then
                                v181.box_square.Visible = true
                                v181.box_square.Color = p173.box_color
                                v181.box_square.Thickness = 1
                                v181.box_square.Position = v186 - v188 / 2
                                v181.box_square.Size = v188
                                v181.box_square.Filled = false
                                v181.box_outline.Visible = true
                                v181.box_outline.Color = Color3.new(0, 0, 0)
                                v181.box_outline.Thickness = 1
                                v181.box_outline.Position = v186 - v188 / 2 - Vector2.new(1, 1)
                                v181.box_outline.Size = v188 + Vector2.new(2, 2)
                                v181.box_outline.Filled = false
                            else
                                v181.box_square.Visible = false
                                v181.box_outline.Visible = false
                            end
                        else
                            p173:uncache_object(v180)
                        end
                    else
                        p173:uncache_object(v180)
                    end
                else
                    p173:uncache_object(v180)
                end
            end
        end
    end,
}
local v191 = _ESP:CreateToggle({
    Name = 'Enable ESP',
    CurrentValue = u189.enabled,
    Flag = 'ESPEnabled',
    Callback = function(p190)
        u189.enabled = p190

        if p190 then
            u189:Enable()
            u48:Notify({
                Title = 'ESP',
                Content = 'Box ESP enabled',
                Duration = 2,
                Image = 118412042626887,
            })
        else
            u189:Disable()
            u48:Notify({
                Title = 'ESP',
                Content = 'Box ESP disabled',
                Duration = 2,
                Image = 118412042626887,
            })
        end
    end,
})

if v191.UIElement then
    v191.UIElement.BorderSizePixel = 0

    local v192, v193, v194 = pairs(v191.UIElement:GetChildren())

    while true do
        local v195

        v194, v195 = v192(v193, v194)

        if v194 == nil then
            break
        end
        if v195:IsA('Frame') or v195:IsA('TextButton') then
            v195.BorderSizePixel = 0
        end
    end
end

local v197 = _ESP:CreateToggle({
    Name = 'Show Boxes',
    CurrentValue = u189.show_box,
    Flag = 'ESPShowBox',
    Callback = function(p196)
        u189.show_box = p196

        if not p196 then
            u189:hide_all_boxes()
        end
    end,
})

if v197.UIElement then
    v197.UIElement.BorderSizePixel = 0

    local v198, v199, v200 = pairs(v197.UIElement:GetChildren())

    while true do
        local v201

        v200, v201 = v198(v199, v200)

        if v200 == nil then
            break
        end
        if v201:IsA('Frame') or v201:IsA('TextButton') then
            v201.BorderSizePixel = 0
        end
    end
end

local v203 = _ESP:CreateColorPicker({
    Name = 'Box Color',
    Color = u189.box_color,
    Flag = 'ESPBoxColor',
    Callback = function(p202)
        u189.box_color = p202
    end,
})

if v203.UIElement then
    v203.UIElement.BorderSizePixel = 0

    local v204, v205, v206 = pairs(v203.UIElement:GetChildren())

    while true do
        local v207

        v206, v207 = v204(v205, v206)

        if v206 == nil then
            break
        end
        if v207:IsA('Frame') or v207:IsA('TextButton') then
            v207.BorderSizePixel = 0
        end
    end
end

local v208 = _Discord:CreateParagraph({
    Title = 'Join our Discord!',
    Content = 'Join our Discord server for updates, support, and to connect with the community. Use the invite code: ud7qhFq9vs',
})

if v208.UIElement then
    v208.UIElement.BorderSizePixel = 0

    local v209, v210, v211 = pairs(v208.UIElement:GetChildren())

    while true do
        local v212

        v211, v212 = v209(v210, v211)

        if v211 == nil then
            break
        end
        if v212:IsA('Frame') or v212:IsA('TextButton') then
            v212.BorderSizePixel = 0
        end
    end
end

local v213 = _Discord:CreateButton({
    Name = 'Copy Discord Invite',
    Callback = function()
        if setclipboard then
            setclipboard('https://discord.gg/ud7qhFq9vs')
            u48:Notify({
                Title = 'Discord',
                Content = 'Invite link copied to clipboard!',
                Duration = 3,
                Image = 118412042626887,
            })
        else
            u48:Notify({
                Title = 'Discord',
                Content = 'Your executor does not support clipboard functions.',
                Duration = 3,
                Image = 118412042626887,
            })
        end
    end,
})

if v213.UIElement then
    v213.UIElement.BorderSizePixel = 0

    local v214, v215, v216 = pairs(v213.UIElement:GetChildren())

    while true do
        local v217

        v216, v217 = v214(v215, v216)

        if v216 == nil then
            break
        end
        if v217:IsA('Frame') or v217:IsA('TextButton') then
            v217.BorderSizePixel = 0
        end
    end
end

local v218 = u48

u48.LoadConfiguration(v218)
