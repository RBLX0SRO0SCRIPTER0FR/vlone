
local _GameFeatures = loadstring(game:HttpGet('https://raw.githubusercontent.com/Hosvile/Refinement/main/InfinitiveUI', true))():CreateWindow('Game Features', 1, nil, nil)
local v2, v3, v4 = ipairs({
    'Aimbot',
    'ESP',
    'ESP V2',
    'Fullbright',
})

while true do
    local v5

    v4, v5 = v2(v3, v4)

    if v4 == nil then
        break
    end

    local v6 = _GameFeatures:CreateTab(v5)

    if v5 == 'Aimbot' then
        v6:CreateButton('Aimbot', function() end)
    end
    if v5 == 'Aimbot' then
        v6:CreateButton('Aimbot V2', function()
            local u7 = 40
            local u8 = 0.5
            local _RunService = game:GetService('RunService')

            game:GetService('UserInputService')

            local _Players = game:GetService('Players')
            local _CurrentCamera = game.Workspace.CurrentCamera
            local _Circle = Drawing.new('Circle')

            _Circle.Visible = true
            _Circle.Thickness = 2
            _Circle.Color = Color3.fromRGB(255, 255, 255)
            _Circle.Filled = false
            _Circle.Radius = u7
            _Circle.Position = _CurrentCamera.ViewportSize / 2

            local function u13()
                _Circle.Position = _CurrentCamera.ViewportSize / 2
            end
            local function u18(p14)
                local _Position = _CurrentCamera.CFrame.Position
                local _unit = (p14 - _Position).unit
                local v17 = _CurrentCamera.CFrame.LookVector:Lerp(_unit, u8)

                _CurrentCamera.CFrame = CFrame.new(_Position, _Position + v17)
            end
            local function u33(p19)
                local _huge = math.huge
                local v21 = _CurrentCamera.ViewportSize / 2
                local v22 = _Players
                local v23, v24, v25 = ipairs(v22:GetPlayers())
                local v26 = nil

                while true do
                    local v27

                    v25, v27 = v23(v24, v25)

                    if v25 == nil then
                        break
                    end
                    if v27 ~= _Players.LocalPlayer and v27.Team ~= _Players.LocalPlayer.Team then
                        local _Character = v27.Character
                        local v29

                        if _Character then
                            v29 = _Character:FindFirstChild(p19)
                        else
                            v29 = _Character
                        end
                        if _Character then
                            _Character = _Character:FindFirstChild('Humanoid')
                        end
                        if v29 and (_Character and _Character.Health > 0) then
                            local v30, v31 = _CurrentCamera:WorldToViewportPoint(v29.Position)
                            local _Magnitude = (Vector2.new(v30.x, v30.y) - v21).Magnitude

                            if _Magnitude < _huge and v31 then
                                if _Magnitude < u7 then
                                    v26 = v27
                                    _huge = _Magnitude
                                end
                            end
                        end
                    end
                end

                return v26
            end

            _RunService.RenderStepped:Connect(function()
                u13()

                local _Head = u33('Head')

                if _Head and _Head.Character:FindFirstChild('Head') then
                    u18(_Head.Character.Head.Position)
                end
            end)
        end)
    end
    if v5 == 'ESP' then
        v6:CreateButton('ESP', function()
            _G.FriendColor = Color3.fromRGB(0, 255, 0)
            _G.EnemyColor = Color3.fromRGB(255, 0, 0)
            _G.UseTeamColor = true

            local _Players2 = game:GetService('Players')
            local _LocalPlayer = _Players2.LocalPlayer

            local function v40(p37, p38)
                if p37.Character then
                    if p37.Character:FindFirstChild('HighlightESP') then
                        p37.Character.HighlightESP.FillColor = p38
                        p37.Character.HighlightESP.OutlineColor = Color3.fromRGB(255, 255, 255)
                        p37.Character.HighlightESP.OutlineTransparency = 0.5
                        p37.Character.HighlightESP.FillTransparency = 0.5
                    else
                        local _Highlight = Instance.new('Highlight')

                        _Highlight.Name = 'HighlightESP'
                        _Highlight.Adornee = p37.Character
                        _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                        _Highlight.FillColor = p38
                        _Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                        _Highlight.OutlineTransparency = 0.5
                        _Highlight.FillTransparency = 0.5
                        _Highlight.Parent = p37.Character
                    end
                end
            end

            while task.wait(0.1) do
                local v41, v42, v43 = pairs(_Players2:GetPlayers())

                while true do
                    local v44

                    v43, v44 = v41(v42, v43)

                    if v43 == nil then
                        break
                    end
                    if v44 ~= _LocalPlayer then
                        v40(v44, _G.UseTeamColor and v44.TeamColor.Color or (_LocalPlayer.TeamColor == v44.TeamColor and _G.FriendColor or _G.EnemyColor))
                    end
                end
            end
        end)
    end
    if v5 == 'ESP V2' then
        v6:CreateButton('ESP V2', function() end)
    end
    if v5 == 'Fullbright' then
        v6:CreateButton('Fullbright', function()
            local _Lighting = game:GetService('Lighting')

            _Lighting.Brightness = 2
            _Lighting.Ambient = Color3.fromRGB(255, 255, 255)
            _Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
        end)
    end
end
