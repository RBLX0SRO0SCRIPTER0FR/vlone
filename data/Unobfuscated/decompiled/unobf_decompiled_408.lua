
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _CurrentCamera = workspace.CurrentCamera
local _LocalPlayer = _Players.LocalPlayer
local u5 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local v6 = u5:CreateWindow({
    Name = 'clon.hub ll da hood',
    Icon = 0,
    LoadingTitle = 'clon scripts',
    LoadingSubtitle = 'by clon',
    ShowText = 'Rayfield',
    Theme = {
        TextColor = Color3.fromRGB(240, 240, 240),
        Background = Color3.fromRGB(50, 0, 100),
        Topbar = Color3.fromRGB(80, 0, 150),
        Shadow = Color3.fromRGB(30, 0, 60),
        NotificationBackground = Color3.fromRGB(40, 0, 120),
        NotificationActionsBackground = Color3.fromRGB(230, 230, 230),
        TabBackground = Color3.fromRGB(100, 0, 180),
        TabStroke = Color3.fromRGB(110, 0, 200),
        TabBackgroundSelected = Color3.fromRGB(180, 0, 255),
        TabTextColor = Color3.fromRGB(240, 240, 240),
        SelectedTabTextColor = Color3.fromRGB(50, 50, 50),
        ElementBackground = Color3.fromRGB(80, 0, 180),
        ElementBackgroundHover = Color3.fromRGB(100, 0, 200),
        SecondaryElementBackground = Color3.fromRGB(50, 0, 100),
        ElementStroke = Color3.fromRGB(120, 0, 220),
        SecondaryElementStroke = Color3.fromRGB(90, 0, 150),
        SliderBackground = Color3.fromRGB(150, 0, 255),
        SliderProgress = Color3.fromRGB(180, 0, 255),
        SliderStroke = Color3.fromRGB(200, 0, 255),
        ToggleBackground = Color3.fromRGB(60, 0, 120),
        ToggleEnabled = Color3.fromRGB(180, 0, 255),
        ToggleDisabled = Color3.fromRGB(100, 100, 100),
        ToggleEnabledStroke = Color3.fromRGB(200, 0, 255),
        ToggleDisabledStroke = Color3.fromRGB(125, 125, 125),
        ToggleEnabledOuterStroke = Color3.fromRGB(150, 0, 255),
        ToggleDisabledOuterStroke = Color3.fromRGB(65, 65, 65),
        DropdownSelected = Color3.fromRGB(120, 0, 200),
        DropdownUnselected = Color3.fromRGB(80, 0, 150),
        InputBackground = Color3.fromRGB(80, 0, 180),
        InputStroke = Color3.fromRGB(110, 0, 220),
        PlaceholderColor = Color3.fromRGB(178, 178, 178),
    },
    ToggleUIKeybind = 'K',
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = 'Big Hub',
    },
    Discord = {
        Enabled = true,
        Invite = 'NPcPzR6sn6',
        RememberJoins = false,
    },
    KeySystem = false,
})
local _Main = v6:CreateTab('Main', 4483362458)
local _Visuals = v6:CreateTab('Visuals', 4483362458)
local _Teleport = v6:CreateTab('Teleport', 4483362458)
local _Settings = v6:CreateTab('Settings', 4483362458)
local u11 = false
local u12 = false
local u13 = false
local u14 = false
local u15 = false
local u16 = true
local u17 = 50
local u18 = 200
local u19 = 1000
local u20 = {}

local function u34()
    local _huge = math.huge
    local v22 = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
    local v23 = _Players
    local v24, v25, v26 = ipairs(v23:GetPlayers())
    local v27 = nil

    while true do
        local v28

        v26, v28 = v24(v25, v26)

        if v26 == nil then
            break
        end
        if v28 ~= _LocalPlayer and v28.Character and v28.Character:FindFirstChild('HumanoidRootPart') then
            local _Humanoid = v28.Character:FindFirstChildOfClass('Humanoid')
            local _Head = v28.Character:FindFirstChild('Head')

            if _Humanoid and (_Humanoid.Health > 0 and (_Head and (_LocalPlayer.Character.HumanoidRootPart.Position - v28.Character.HumanoidRootPart.Position).Magnitude <= u19)) then
                local v31, v32 = _CurrentCamera:WorldToViewportPoint(_Head.Position)

                if v32 then
                    local _Magnitude = (Vector2.new(v31.X, v31.Y) - v22).Magnitude

                    if _Magnitude < _huge then
                        if _Magnitude <= u18 then
                            v27 = v28
                            _huge = _Magnitude
                        end
                    end
                end
            end
        end
    end

    return v27
end
local function v39(p35)
    if not u20[p35] then
        local _Square = Drawing.new('Square')

        _Square.Color = Color3.fromRGB(180, 0, 255)
        _Square.Thickness = 2
        _Square.Filled = false
        _Square.Visible = false

        local _Text = Drawing.new('Text')

        _Text.Size = 16
        _Text.Center = true
        _Text.Outline = true
        _Text.Color = Color3.fromRGB(180, 0, 255)
        _Text.Visible = false

        local _Line = Drawing.new('Line')

        _Line.Color = Color3.fromRGB(180, 0, 255)
        _Line.Thickness = 1.5
        _Line.Visible = false
        u20[p35] = {_Square, _Text, _Line}
    end
end
local function u48()
    local v40, v41, v42 = pairs(u20)

    while true do
        local v43

        v42, v43 = v40(v41, v42)

        if v42 == nil then
            break
        end

        local v44, v45, v46 = pairs(v43)

        while true do
            local v47

            v46, v47 = v44(v45, v46)

            if v46 == nil then
                break
            end

            v47.Visible = false
        end
    end
end

local v49 = _Players
local v50, v51, v52 = pairs(_Players.GetPlayers(v49))
local u53 = u20
local u54 = _Players
local u55 = _LocalPlayer
local u56 = u18
local u57 = _CurrentCamera
local u58 = u19

while true do
    local v59

    v52, v59 = v50(v51, v52)

    if v52 == nil then
        break
    end

    v39(v59)
end

u54.PlayerAdded:Connect(v39)
u54.PlayerRemoving:Connect(function(p60)
    if u53[p60] then
        local v61, v62, v63 = pairs(u53[p60])

        while true do
            local v64

            v63, v64 = v61(v62, v63)

            if v63 == nil then
                break
            end

            v64:Remove()
        end

        u53[p60] = nil
    end
end)

local _Circle = Drawing.new('Circle')

_Circle.Radius = u56
_Circle.Color = Color3.fromRGB(180, 0, 255)
_Circle.Thickness = 1
_Circle.NumSides = 64
_Circle.Filled = false
_Circle.Visible = true

_Main:CreateToggle({
    Name = 'Aimbot',
    CurrentValue = false,
    Callback = function(p66)
        u11 = p66
    end,
})
_Main:CreateToggle({
    Name = 'Noclip',
    CurrentValue = false,
    Callback = function(p67)
        u14 = p67
    end,
})
_Main:CreateToggle({
    Name = 'Speed Changer',
    CurrentValue = false,
    Callback = function(p68)
        u15 = p68
    end,
})
_Main:CreateToggle({
    Name = 'Show FOV Circle',
    CurrentValue = true,
    Callback = function(p69)
        u16 = p69
    end,
})
_Main:CreateSlider({
    Name = 'Speed Value',
    Range = {16, 500},
    Increment = 5,
    Suffix = ' WS',
    CurrentValue = u17,
    Callback = function(p70)
        u17 = p70
    end,
})
_Main:CreateSlider({
    Name = 'Aimbot FOV',
    Range = {50, 500},
    Increment = 5,
    Suffix = ' px',
    CurrentValue = u56,
    Callback = function(p71)
        u56 = p71
        _Circle.Radius = p71
    end,
})
_Main:CreateSlider({
    Name = 'Aimbot Distance',
    Range = {0, 5000},
    Increment = 50,
    Suffix = ' studs',
    CurrentValue = u58,
    Callback = function(p72)
        u58 = p72
    end,
})
_Main:CreateToggle({
    Name = 'Hitbox Expander',
    CurrentValue = false,
    Callback = function(p73)
        if p73 then
            _G.HeadSize = 20
            _G.HitboxTransparencyValue = 0.5
            _G.HitboxColor = 'Really black'

            loadstring(game:HttpGet('https://gist.githubusercontent.com/vejuxas/bdd5d826525d1ad5984b0d85557393ac/raw/98ba5cca53317dd3613f0c9d46283d916de4e33f/hitbox%20expander'))()
        end
    end,
})
_Main:CreateButton({
    Name = 'Spawn Mini Aimbot GUI',
    Callback = function()
        if not game:GetService('CoreGui'):FindFirstChild('MiniAimbotGUI') then
            local _ScreenGui = Instance.new('ScreenGui')

            _ScreenGui.Name = 'MiniAimbotGUI'
            _ScreenGui.Parent = game:GetService('CoreGui')
            _ScreenGui.ResetOnSpawn = false

            local _TextButton = Instance.new('TextButton')

            _TextButton.Parent = _ScreenGui
            _TextButton.Size = UDim2.new(0, 150, 0, 40)
            _TextButton.Position = UDim2.new(0.5, -75, 0, 10)
            _TextButton.BackgroundColor3 = Color3.fromRGB(80, 0, 150)
            _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextButton.TextSize = 18
            _TextButton.Font = Enum.Font.SourceSansBold
            _TextButton.Text = 'Aimbot: OFF'

            local u76 = false
            local u77 = nil
            local u78 = 1000
            local _UserInputService = game:GetService('UserInputService')
            local u80 = nil
            local u81 = nil
            local u82 = nil
            local u83 = nil

            local function u86(p84)
                local v85 = p84.Position - u82

                _TextButton.Position = UDim2.new(u83.X.Scale, u83.X.Offset + v85.X, u83.Y.Scale, u83.Y.Offset + v85.Y)
            end

            _TextButton.InputBegan:Connect(function(p87)
                if p87.UserInputType == Enum.UserInputType.MouseButton1 then
                    u80 = true
                    u82 = p87.Position
                    u83 = _TextButton.Position

                    p87.Changed:Connect(function()
                        if p87.UserInputState == Enum.UserInputState.End then
                            u80 = false
                        end
                    end)
                end
            end)
            _TextButton.InputChanged:Connect(function(p88)
                if p88.UserInputType == Enum.UserInputType.MouseMovement then
                    u81 = p88
                end
            end)
            _UserInputService.InputChanged:Connect(function(p89)
                if p89 == u81 and u80 then
                    u86(p89)
                end
            end)
            _TextButton.MouseButton1Click:Connect(function()
                if u76 then
                    u76 = false
                    u77 = nil
                    _TextButton.Text = 'Aimbot: OFF'
                    _TextButton.BackgroundColor3 = Color3.fromRGB(80, 0, 150)
                else
                    local _huge2 = math.huge
                    local v91 = u54
                    local v92, v93, v94 = ipairs(v91:GetPlayers())
                    local v95 = nil

                    while true do
                        local v96

                        v94, v96 = v92(v93, v94)

                        if v94 == nil then
                            break
                        end
                        if v96 ~= u55 and v96.Character and v96.Character:FindFirstChild('Head') then
                            local _Humanoid2 = v96.Character:FindFirstChildOfClass('Humanoid')

                            if _Humanoid2 and _Humanoid2.Health > 0 then
                                local _Head2 = v96.Character.Head
                                local _Magnitude2 = (u55.Character.HumanoidRootPart.Position - _Head2.Position).Magnitude

                                if _Magnitude2 < _huge2 then
                                    if _Magnitude2 <= u78 then
                                        v95 = _Head2
                                        _huge2 = _Magnitude2
                                    end
                                end
                            end
                        end
                    end

                    u77 = v95

                    if u77 then
                        u76 = true
                        _TextButton.Text = 'Aimbot: ON'
                        _TextButton.BackgroundColor3 = Color3.fromRGB(0, 200, 0)
                    end
                end
            end)
            _RunService.RenderStepped:Connect(function()
                if u76 and (u77 and u77.Parent) then
                    u57.CFrame = CFrame.new(u57.CFrame.Position, u77.Position)
                end
            end)
        end
    end,
})
_Visuals:CreateToggle({
    Name = 'ESP Boxes',
    CurrentValue = false,
    Callback = function(p100)
        u12 = p100
    end,
})
_Visuals:CreateToggle({
    Name = 'Tracers',
    CurrentValue = false,
    Callback = function(p101)
        u13 = p101
    end,
})

local v102 = {
    ['Military Base'] = Vector3.new(38.3, 25.3, -874.8),
    ['Downhill Gun'] = Vector3.new(-563, 8.1, -742.8),
    ['Uphill Guns'] = Vector3.new(481.7, 48, -612.7),
    Food = Vector3.new(-353.4, 21.7, -293.7),
    Armour = Vector3.new(410.9, 48, -56.3),
    ['Armour No.2'] = Vector3.new(-264.6, 21.8, -78.1),
    Revolver = Vector3.new(-639.4, 21.7, -124.6),
    ['Double Barrel'] = Vector3.new(-1043.4, 21.7, -263.6),
    ['Grenade Launcher'] = Vector3.new(-962.9, -1, 469.6),
}
local v103, v104, v105 = pairs(v102)
local u106 = _Circle

while true do
    local u107

    v105, u107 = v103(v104, v105)

    if v105 == nil then
        break
    end

    _Teleport:CreateButton({
        Name = v105,
        Callback = function()
            if u55.Character and u55.Character:FindFirstChild('HumanoidRootPart') then
                u55.Character.HumanoidRootPart.CFrame = CFrame.new(u107)
            end
        end,
    })
end

_Settings:CreateButton({
    Name = 'Join Discord',
    Callback = function()
        setclipboard('https://discord.gg/NPcPzR6sn6')
        u5:Notify({
            Title = 'Copied!',
            Content = 'Discord link copied to clipboard. Join to get the key!',
            Duration = 3,
            Image = 4483362458,
        })
    end,
})
_RunService.RenderStepped:Connect(function()
    u106.Position = Vector2.new(u57.ViewportSize.X / 2, u57.ViewportSize.Y / 2)
    u106.Radius = u56
    u106.Visible = u16

    if u11 then
        local v108 = u34()

        if v108 and v108.Character and v108.Character:FindFirstChild('Head') then
            u57.CFrame = CFrame.new(u57.CFrame.Position, v108.Character.Head.Position)
        end
    end

    u48()

    if u12 or u13 then
        local v109 = u54
        local v110, v111, v112 = pairs(v109:GetPlayers())

        while true do
            local v113

            v112, v113 = v110(v111, v112)

            if v112 == nil then
                break
            end
            if v113 ~= u55 and v113.Character and v113.Character:FindFirstChild('HumanoidRootPart') then
                local _HumanoidRootPart = v113.Character.HumanoidRootPart
                local _Head3 = v113.Character:FindFirstChild('Head')
                local _Humanoid3 = v113.Character:FindFirstChildOfClass('Humanoid')

                if _Humanoid3 and _Humanoid3.Health > 0 then
                    local v117, v118, v119 = table.unpack(u53[v113])
                    local v120, v121 = u57:WorldToViewportPoint(_HumanoidRootPart.Position)
                    local v122, v123 = u57:WorldToViewportPoint(_Head3.Position)

                    if v121 and v123 then
                        local v124 = math.abs(v122.Y - v120.Y)
                        local v125 = v124 / 2

                        v117.Size = Vector2.new(v125, v124)
                        v117.Position = Vector2.new(v120.X - v125 / 2, v120.Y - v124 / 2)
                        v117.Visible = u12
                        v118.Position = Vector2.new(v120.X, v120.Y - v124 / 2 - 15)
                        v118.Text = v113.Name .. ' | HP:' .. math.floor(_Humanoid3.Health) .. ' | ' .. math.floor((_HumanoidRootPart.Position - u55.Character.HumanoidRootPart.Position).Magnitude) .. ' studs'
                        v118.Visible = u12
                        v119.From = Vector2.new(u57.ViewportSize.X / 2, u57.ViewportSize.Y)
                        v119.To = Vector2.new(v120.X, v120.Y)
                        v119.Visible = u13
                    else
                        v117.Visible = false
                        v118.Visible = false
                        v119.Visible = false
                    end
                end
            end
        end
    end
    if u14 and u55.Character then
        local v126, v127, v128 = pairs(u55.Character:GetDescendants())

        while true do
            local v129

            v128, v129 = v126(v127, v128)

            if v128 == nil then
                break
            end
            if v129:IsA('BasePart') then
                v129.CanCollide = false
            end
        end
    end
    if u15 and u55.Character then
        local _Humanoid4 = u55.Character:FindFirstChildOfClass('Humanoid')
        local _HumanoidRootPart2 = u55.Character:FindFirstChild('HumanoidRootPart')

        if _Humanoid4 then
            _Humanoid4.WalkSpeed = u17
        end
        if _Humanoid4 and _HumanoidRootPart2 then
            local _MoveDirection = _Humanoid4.MoveDirection

            if _MoveDirection.Magnitude > 0 then
                _HumanoidRootPart2.Velocity = Vector3.new(_MoveDirection.X * u17, _HumanoidRootPart2.Velocity.Y, _MoveDirection.Z * u17)
            end
        end
    end
end)
