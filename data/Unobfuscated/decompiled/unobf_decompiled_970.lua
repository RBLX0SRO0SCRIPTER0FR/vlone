
local v1 = loadstring(game:HttpGet('https://sirius.menu/rayfield'))():CreateWindow({
    Name = 'Esp',
    Icon = 0,
    LoadingTitle = 'Beta',
    LoadingSubtitle = 'by VietHoangIOS',
    ShowText = 'Rayfield',
    Theme = 'Default',
    ToggleUIKeybind = 'K',
    DisableRayfieldPrompts = false,
    DisableBuildWarnings = false,
    ConfigurationSaving = {
        Enabled = true,
        FolderName = nil,
        FileName = 'Big Hub',
    },
    Discord = {
        Enabled = false,
        Invite = 'noinvitelink',
        RememberJoins = true,
    },
    KeySystem = false,
    KeySettings = {
        Title = 'Untitled',
        Subtitle = 'Key System',
        Note = 'No method of obtaining the key is provided',
        FileName = 'Key',
        SaveKey = true,
        GrabKeyFromSite = false,
        Key = {
            'Hello',
        },
    },
})

v1:CreateTab('Tab info', 'rewind'):CreateParagraph({
    Title = 'Info',
    Content = '\nDiscord: haha\nTiktok: viet.hoang.lm\nInfo Script: here is the aimbot and esp script\nbut the game does not support: Rivals\n',
})

local _TabEsp = v1:CreateTab('Tab Esp', 'rewind')

_G.EspPlayer = false

local u3 = {}

_TabEsp:CreateToggle({
    Name = 'Esp Player',
    CurrentValue = false,
    Flag = 'Esp',
    Callback = function(p4)
        _G.EspPlayer = p4

        if p4 then
            local _Players = game:GetService('Players')
            local _LocalPlayer = _Players.LocalPlayer
            local _CurrentCamera = workspace.CurrentCamera
            local _RunService = game:GetService('RunService')

            local function u11(p9)
                if p9 ~= _LocalPlayer and not u3[p9] then
                    local _Text = Drawing.new('Text')

                    _Text.Visible = false
                    _Text.Center = true
                    _Text.Outline = true
                    _Text.Size = 14
                    _Text.Color = Color3.fromRGB(255, 0, 0)
                    u3[p9] = {Text = _Text}
                end
            end
            local function v13(p12)
                if u3[p12] then
                    u3[p12].Text:Remove()

                    u3[p12] = nil
                end
            end

            _Players.PlayerAdded:Connect(u11)
            _Players.PlayerRemoving:Connect(v13)

            local v14, v15, v16 = pairs(_Players:GetPlayers())
            local u17 = _LocalPlayer

            while true do
                local v18

                v16, v18 = v14(v15, v16)

                if v16 == nil then
                    break
                end

                u11(v18)
            end

            _G.espConnection = _RunService.RenderStepped:Connect(function()
                if _G.EspPlayer then
                    local v19 = _Players
                    local v20, v21, v22 = pairs(v19:GetPlayers())

                    while true do
                        local v23

                        v22, v23 = v20(v21, v22)

                        if v22 == nil then
                            break
                        end
                        if v23 == u17 or not v23.Character or not v23.Character:FindFirstChild('HumanoidRootPart') then
                            if u3[v23] then
                                u3[v23].Text.Visible = false
                            end
                        else
                            local _HumanoidRootPart = v23.Character.HumanoidRootPart
                            local v25, v26 = _CurrentCamera:WorldToViewportPoint(_HumanoidRootPart.Position)
                            local v27 = u3[v23]

                            if not v27 then
                                u11(v23)

                                v27 = u3[v23]
                            end
                            if v26 then
                                local _Magnitude = (_CurrentCamera.CFrame.Position - _HumanoidRootPart.Position).Magnitude

                                v27.Text.Text = string.format('%s <%.1f studs>', v23.Name, _Magnitude)
                                v27.Text.Position = Vector2.new(v25.X, v25.Y - 15)
                                v27.Text.Visible = true
                            else
                                v27.Text.Visible = false
                            end
                        end
                    end
                end
            end)
        else
            if _G.espConnection then
                _G.espConnection:Disconnect()

                _G.espConnection = nil
            end

            local v29, v30, v31 = pairs(u3)

            while true do
                local v32

                v31, v32 = v29(v30, v31)

                if v31 == nil then
                    break
                end

                v32.Text:Remove()
            end

            u3 = {}
        end
    end,
})

_G.EspPlayerLine = false

local u33 = {}

_TabEsp:CreateToggle({
    Name = 'Esp Player Line',
    CurrentValue = false,
    Flag = 'EspPlayerLine',
    Callback = function(p34)
        _G.EspPlayerLine = p34

        if p34 then
            local _Players2 = game:GetService('Players')
            local _LocalPlayer2 = _Players2.LocalPlayer
            local _CurrentCamera2 = workspace.CurrentCamera
            local _RunService2 = game:GetService('RunService')

            local function u42(p39)
                if p39 ~= _LocalPlayer2 and not u33[p39] then
                    local _Line = Drawing.new('Line')

                    _Line.Visible = false
                    _Line.Color = Color3.fromRGB(0, 255, 0)
                    _Line.Thickness = 1

                    local _Text2 = Drawing.new('Text')

                    _Text2.Visible = false
                    _Text2.Center = true
                    _Text2.Outline = true
                    _Text2.Size = 14
                    _Text2.Color = Color3.fromRGB(0, 255, 0)
                    u33[p39] = {
                        Line = _Line,
                        Text = _Text2,
                    }
                end
            end
            local function u44(p43)
                if u33[p43] then
                    u33[p43].Line:Remove()
                    u33[p43].Text:Remove()

                    u33[p43] = nil
                end
            end

            _Players2.PlayerAdded:Connect(function(p45)
                u42(p45)
            end)
            _Players2.PlayerRemoving:Connect(function(p46)
                u44(p46)
            end)

            local v47, v48, v49 = pairs(_Players2:GetPlayers())
            local u50 = _LocalPlayer2
            local u51 = u42

            while true do
                local v52

                v49, v52 = v47(v48, v49)

                if v49 == nil then
                    break
                end

                u51(v52)
            end

            _G.espConnection = _RunService2.RenderStepped:Connect(function()
                if _G.EspPlayerLine then
                    local v53 = _Players2
                    local v54, v55, v56 = pairs(v53:GetPlayers())

                    while true do
                        local v57

                        v56, v57 = v54(v55, v56)

                        if v56 == nil then
                            break
                        end
                        if v57 == u50 or not v57.Character or not v57.Character:FindFirstChild('HumanoidRootPart') then
                            if u33[v57] then
                                u33[v57].Line.Visible = false
                                u33[v57].Text.Visible = false
                            end
                        else
                            local _HumanoidRootPart2 = v57.Character.HumanoidRootPart
                            local v59, v60 = _CurrentCamera2:WorldToViewportPoint(_HumanoidRootPart2.Position)
                            local v61 = u33[v57]

                            if not v61 then
                                u51(v57)

                                v61 = u33[v57]
                            end
                            if v60 then
                                local _Magnitude2 = (_CurrentCamera2.CFrame.Position - _HumanoidRootPart2.Position).Magnitude

                                v61.Line.From = Vector2.new(_CurrentCamera2.ViewportSize.X / 2, _CurrentCamera2.ViewportSize.Y / 2)
                                v61.Line.To = Vector2.new(v59.X, v59.Y)
                                v61.Line.Visible = true
                                v61.Text.Position = Vector2.new(v59.X, v59.Y - 15)
                                v61.Text.Text = string.format('%s <%.1f studs>', v57.Name, _Magnitude2)
                                v61.Text.Visible = true
                            else
                                v61.Line.Visible = false
                                v61.Text.Visible = false
                            end
                        end
                    end
                end
            end)
        else
            if _G.espConnection then
                _G.espConnection:Disconnect()

                _G.espConnection = nil
            end

            local v63, v64, v65 = pairs(u33)

            while true do
                local v66

                v65, v66 = v63(v64, v65)

                if v65 == nil then
                    break
                end

                v66.Line:Remove()
                v66.Text:Remove()
            end

            u33 = {}
        end
    end,
})

local _TabAimbot = v1:CreateTab('Tab Aimbot', 'rewind')
local _RunService3 = game:GetService('RunService')
local _Players3 = game:GetService('Players')
local _CurrentCamera3 = workspace.CurrentCamera
local _LocalPlayer3 = _Players3.LocalPlayer
local u72 = 100

_G.Aimbot = false
_G.CheckTeam = false

local u73 = false
local u74 = nil
local u75 = nil

local function u76()
    if not u74 then
        u74 = Drawing.new('Circle')
        u74.Visible = true
        u74.Thickness = 2
        u74.Color = Color3.fromRGB(255, 255, 255)
        u74.Filled = false
        u74.Radius = u72
        u74.Position = _CurrentCamera3.ViewportSize / 2
    end
end
local function u77()
    if u74 then
        u74:Remove()

        u74 = nil
    end
end
local function u78()
    if u74 then
        u74.Position = _CurrentCamera3.ViewportSize / 2
    end
end
local function u80(p79)
    if _G.CheckTeam then
        if p79.Team and _LocalPlayer3.Team then
            return p79.Team ~= _LocalPlayer3.Team
        elseif p79.TeamColor and _LocalPlayer3.TeamColor then
            return p79.TeamColor ~= _LocalPlayer3.TeamColor
        else
            return false
        end
    else
        return true
    end
end
local function u85(p81)
    if not u73 then
        return true
    end

    local _Position = _CurrentCamera3.CFrame.Position
    local v83 = p81.Position - _Position
    local v84 = RaycastParams.new()

    v84.FilterType = Enum.RaycastFilterType.Blacklist
    v84.FilterDescendantsInstances = {
        _LocalPlayer3.Character,
        p81.Parent,
    }
    v84.IgnoreWater = true

    return workspace:Raycast(_Position, v83, v84) == nil
end
local function u99(p86)
    local _huge = math.huge
    local v88 = _CurrentCamera3.ViewportSize / 2
    local v89 = _Players3
    local v90, v91, v92 = ipairs(v89:GetPlayers())
    local v93 = nil

    while true do
        local v94

        v92, v94 = v90(v91, v92)

        if v92 == nil then
            break
        end
        if v94 ~= _LocalPlayer3 and (v94.Character and u80(v94)) then
            local v95 = v94.Character:FindFirstChild(p86)

            if v95 and u85(v95) then
                local v96, v97 = _CurrentCamera3:WorldToViewportPoint(v95.Position)
                local _Magnitude3 = (Vector2.new(v96.X, v96.Y) - v88).Magnitude

                if v97 and _Magnitude3 < _huge then
                    if _Magnitude3 <= u72 then
                        v93 = v94
                        _huge = _Magnitude3
                    end
                end
            end
        end
    end

    return v93
end
local function u102()
    print('Aimbot started')

    _G.Aimbot = true

    u76()

    u75 = _RunService3:BindToRenderStep('Aimbot', Enum.RenderPriority.Camera.Value + 1, function()
        if _G.Aimbot then
            u78()

            local _Head = u99('Head')
            local v101 = _Head and _Head.Character and _Head.Character:FindFirstChild('Head')

            if v101 then
                _CurrentCamera3.CFrame = CFrame.new(_CurrentCamera3.CFrame.Position, v101.Position)
            end
        end
    end)
end
local function u103()
    print('Aimbot stopped')

    _G.Aimbot = false

    if u75 then
        _RunService3:UnbindFromRenderStep('Aimbot')

        u75 = nil
    end

    u77()
end

_TabAimbot:CreateToggle({
    Name = 'Aimbot Player',
    CurrentValue = false,
    Flag = 'Aimbot',
    Callback = function(p104)
        if p104 then
            u102()
        else
            u103()
        end
    end,
})
_TabAimbot:CreateToggle({
    Name = 'Wall Check',
    CurrentValue = false,
    Flag = 'WallCheck',
    Callback = function(p105)
        u73 = p105

        print('Wall Check is now:', p105)
    end,
})
_TabAimbot:CreateToggle({
    Name = 'Check Team',
    CurrentValue = false,
    Flag = 'CheckTeam',
    Callback = function(p106)
        _G.CheckTeam = p106
    end,
})

local _TabPlayer = v1:CreateTab('Tab Player', 'rewind')
local _Humanoid = game.Players.LocalPlayer.Character:WaitForChild('Humanoid')
local u109 = 16

_TabPlayer:CreateSlider({
    Name = 'Walk Speed',
    Range = {16, 300},
    Increment = 16,
    Suffix = '',
    CurrentValue = 16,
    Flag = 'WalkSpeed',
    Callback = function(p110)
        u109 = p110
    end,
})
game:GetService('RunService').RenderStepped:Connect(function()
    if _Humanoid and _Humanoid.WalkSpeed ~= u109 then
        _Humanoid.WalkSpeed = u109
    end
end)
_TabPlayer:CreateSlider({
    Name = 'Jump Power',
    Range = {50, 200},
    Increment = 5,
    Suffix = '',
    CurrentValue = 50,
    Flag = 'JumpPower',
    Callback = function(p111)
        local _Character = game.Players.LocalPlayer.Character

        if _Character and _Character:FindFirstChild('Humanoid') then
            _Character.Humanoid.JumpPower = p111
        end
    end,
})

local _TabSetting = v1:CreateTab('Tab Setting', 'rewind')

_TabSetting:CreateSlider({
    Name = 'Fov',
    Range = {100, 300},
    Increment = 10,
    Suffix = '',
    CurrentValue = 100,
    Flag = 'Fov',
    Callback = function(p114)
        u72 = p114

        if u74 then
            u74.Radius = u72
        end
    end,
})
_TabSetting:CreateColorPicker({
    Name = 'Aimbot Circle Color',
    Color = Color3.fromRGB(255, 255, 255),
    Flag = 'Circle',
    Callback = function(p115)
        if u74 then
            u74.Color = p115
        end
    end,
})
