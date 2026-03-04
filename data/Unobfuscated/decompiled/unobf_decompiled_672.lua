
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/discoart/FluentPlus/refs/heads/main/Beta.lua'))()
local v2 = v1:CreateWindow({
    Title = 'The Lost Front ',
    SubTitle = 'by Bac0nH1ckOff',
    Search = false,
    Icon = 'home',
    TabWidth = 160,
    Size = UDim2.fromOffset(480, 360),
    Acrylic = true,
    Theme = 'Dark',
    MinimizeKey = Enum.KeyCode.LeftControl,
    UserInfo = false,
    UserInfoTop = false,
    UserInfoTitle = game:GetService('Players').LocalPlayer.DisplayName,
    UserInfoSubtitle = 'User',
    UserInfoSubtitleColor = Color3.fromRGB(71, 123, 255),
})
local v3 = {
    Main = v2:AddTab({
        Title = 'Main',
        Icon = '',
    }),
}
local _Options = v1.Options
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer

if Drawing then
    local _CurrentCamera = game:GetService('Workspace').CurrentCamera
    local _CurrentCamera2 = game:GetService('Workspace').CurrentCamera
    local _worldToViewportPoint = _CurrentCamera2.worldToViewportPoint
    local u10 = Vector3.new(0, 0.5, 0)
    local u11 = Vector3.new(0, 3, 0)
    local _leaderboard = _LocalPlayer:FindFirstChild('PlayerGui'):FindFirstChild('leaderboard')
    local u13

    if _leaderboard:FindFirstChild('Frame') then
        u13 = _leaderboard:FindFirstChild('Frame'):FindFirstChild('attackers') or nil
    else
        u13 = nil
    end

    local u14

    if _leaderboard:FindFirstChild('Frame') then
        u14 = _leaderboard:FindFirstChild('Frame'):FindFirstChild('defenders') or nil
    else
        u14 = nil
    end

    local function u26(p15)
        _leaderboard = _LocalPlayer:FindFirstChild('PlayerGui') and _LocalPlayer.PlayerGui:FindFirstChild('leaderboard') or _leaderboard
        u13 = _leaderboard and (_leaderboard:FindFirstChild('Frame') and _leaderboard.Frame:FindFirstChild('attackers')) or u13
        u14 = _leaderboard and (_leaderboard:FindFirstChild('Frame') and _leaderboard.Frame:FindFirstChild('defenders')) or u14

        if u13 then
            local v16 = u13
            local v17, v18, v19 = pairs(v16:GetDescendants())

            while true do
                local v20

                v19, v20 = v17(v18, v19)

                if v19 == nil then
                    break
                end
                if v20.Name == 'username' and v20.Text == p15 then
                    return 'attackers'
                end
            end
        end
        if u14 then
            local v21 = u14
            local v22, v23, v24 = pairs(v21:GetDescendants())

            while true do
                local v25

                v24, v25 = v22(v23, v24)

                if v24 == nil then
                    break
                end
                if v25.Name == 'username' and v25.Text == p15 then
                    return 'defenders'
                end
            end
        end

        return 'unknown'
    end

    local u27 = u26(_LocalPlayer.Name)

    v3.Main:AddSection('ESP', '')
    v3.Main:AddToggle('players', {
        Title = 'Players',
        Default = false,
    })
    v3.Main:AddToggle('drones', {
        Title = 'Enemies Drones',
        Default = false,
    })
    v3.Main:AddSection('Settings', '')
    v3.Main:AddToggle('healthBar', {
        Title = 'Health Bar',
        Default = false,
    })
    v3.Main:AddToggle('heads', {
        Title = 'Heads',
        Default = false,
    })
    v3.Main:AddToggle('teamCheck', {
        Title = 'Team Check',
        Default = true,
    })
    v2:SelectTab(1)

    local function u41(p28)
        local _Square = Drawing.new('Square')

        _Square.Color = Color3.new(1, 1, 1)
        _Square.Thickness = 1
        _Square.Transparency = 1
        _Square.Filled = false

        local _Square2 = Drawing.new('Square')

        _Square2.Thickness = 1
        _Square2.Filled = false
        _Square2.Color = Color3.new(0, 1, 0)
        _Square2.Transparency = 1
        _Square2.Visible = false

        local _Circle = Drawing.new('Circle')

        _Circle.Radius = 13
        _Circle.Color = Color3.new(1, 1, 1)
        _Circle.Filled = false
        _Circle.Thickness = 2
        _Circle.NumSides = 360
        _Circle.Visible = false

        function boxesp()
            game:GetService('RunService').RenderStepped:Connect(function()
                if p28.Character == nil or (p28.Character:FindFirstChild('Humanoid') == nil or (p28.Character:FindFirstChild('HumanoidRootPart') == nil or (p28 == _LocalPlayer or p28.Character.Humanoid.Health <= 0))) then
                    _Square.Visible = false
                    _Square2.Visible = false
                    _Circle.Visible = false
                else
                    local v32 = u26(p28.Name)

                    if _Options.teamCheck.Value and (u27 == v32 and u27 ~= 'unknown') then
                        _Square.Visible = false
                        _Square2.Visible = false
                        _Circle.Visible = false

                        return
                    end

                    local _, v33 = _CurrentCamera:worldToViewportPoint(p28.Character.HumanoidRootPart.Position)
                    local _HumanoidRootPart = p28.Character.HumanoidRootPart
                    local _Head = p28.Character.Head
                    local v36, _ = _worldToViewportPoint(_CurrentCamera2, _HumanoidRootPart.Position)
                    local v37 = _worldToViewportPoint(_CurrentCamera2, _Head.Position + u10)
                    local v38 = _worldToViewportPoint(_CurrentCamera2, _HumanoidRootPart.Position - u11)

                    if v33 and _Options.players.Value then
                        if v32 == 'attackers' then
                            _Square.Color = Color3.new(1, 0, 0)
                        elseif v32 == 'defenders' then
                            _Square.Color = Color3.new(0, 0, 1)
                        else
                            _Square.Color = Color3.new(1, 1, 1)
                        end

                        _Square.Size = Vector2.new(1000 / v36.Z * 2, v37.Y - v38.Y)
                        _Square.Position = Vector2.new(v36.X - _Square.Size.X / 2, v36.Y - _Square.Size.Y / 2)
                        _Square.Visible = true

                        if _Options.healthBar.Value then
                            _Square2.Size = Vector2.new(2, (v37.Y - v38.Y) * math.clamp(p28.Character.Humanoid.Health / p28.Character.Humanoid.MaxHealth, 0, 1))
                            _Square2.Position = Vector2.new(_Square.Position.X - 4, _Square.Position.Y + 1 / _Square2.Size.Y)
                            _Square2.Visible = true
                        else
                            _Square2.Visible = false
                        end
                        if _Options.heads.Value then
                            local _Z = v37.Z
                            local v40 = math.clamp(1000 / math.max(_Z, 0.0001) * 0.5, 2, 25)

                            _Circle.Radius = v40
                            _Circle.Thickness = math.clamp(math.floor(v40 / 4), 1, 6)
                            _Circle.Position = Vector2.new(v37.X, v37.Y)
                            _Circle.Visible = true
                        else
                            _Circle.Visible = false
                        end
                    else
                        _Square.Visible = false
                        _Square2.Visible = false
                        _Circle.Visible = false
                    end
                end
            end)
        end

        coroutine.wrap(boxesp)()
    end
    local function u47(p42)
        local _Line = Drawing.new('Line')

        _Line.Visible = false
        _Line.Color = Color3.new(1, 0, 0)
        _Line.Thickness = 1
        _Line.Transparency = 1

        p42.AncestryChanged:Connect(function(_, p44)
            if not p44 then
                _Line.Visible = false

                _Line:Remove()
            end
        end)

        function dronebox()
            game:GetService('RunService').RenderStepped:Connect(function()
                if p42 == nil then
                    _Line.Visible = false
                else
                    local v45, v46 = _CurrentCamera:worldToViewportPoint(p42.Position)

                    if v46 and _Options.drones.Value then
                        _Line.From = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 1)
                        _Line.To = Vector2.new(v45.X, v45.Y)
                        _Line.Visible = true
                    else
                        _Line.Visible = false
                    end
                end
            end)
        end

        coroutine.wrap(dronebox)()
    end

    game:GetService('Workspace').DescendantAdded:Connect(function(p48)
        if p48:IsA('BasePart') and (p48.Name == 'FPV' and (p48.Parent.Parent.Name ~= 'dropped' and (p48.Parent.Parent.Name ~= 'placeables' and p48.Parent.Parent.Name ~= 'ItemFolder'))) then
            local _Team = p48:FindFirstChild('Team')

            if _Team and _Team.Value ~= u27 then
                u47(p48)
            end
        end
    end)

    local v50, v51, v52 = pairs(_Players:GetChildren())

    while true do
        local v53

        v52, v53 = v50(v51, v52)

        if v52 == nil then
            break
        end

        u41(v53)
    end

    _Players.PlayerAdded:Connect(function(p54)
        u41(p54)
    end)
else
    _LocalPlayer:Kick("Your exploit doesn't support Drawing API")
end
