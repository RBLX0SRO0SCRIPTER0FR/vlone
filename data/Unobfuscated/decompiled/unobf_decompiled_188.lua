
if _G.InjectedGui then
    local _Players = game:GetService('Players')
    local _LocalPlayer = _Players.LocalPlayer
    local _RunService = game:GetService('RunService')
    local _CurrentCamera = workspace.CurrentCamera
    local u5 = {}
    local u11 = {
        TeamCheck = false,
        WallCheck = false,
        Enabled = false,
        ShowBox = false,
        BoxType = '2D',
        ShowName = false,
        ShowHealth = false,
        ShowDistance = false,
        ShowSkeletons = false,
        ActiveGun = false,
        StudsToMeters = false,
        MaxDistance = 5000,
        CharSize = Vector2.new(4, 6),
        SkeletonThickness = 2,
        BoxOutlineColor = Color3.new(0, 0, 0),
        BoxColor = Color3.new(1, 1, 1),
        NameColor = Color3.new(1, 1, 1),
        HealthOutlineColor = Color3.new(0, 0, 0),
        HealthHighColor = Color3.new(0, 1, 0),
        HealthLowColor = Color3.new(1, 0, 0),
        DistanceColor = Color3.new(1, 1, 1),
        SkeletonsColor = Color3.new(1, 1, 1),
        ActiveGunColor = Color3.new(10, 15, 30),
        Moderators = {},
        Cheaters = {},
        Special = {},
        EspConnections = {},
        Disconnect = function(p6)
            local v7, v8, v9 = pairs(p6.EspConnections or {})

            while true do
                local v10

                v9, v10 = v7(v8, v9)

                if v9 == nil then
                    break
                end

                v10:Disconnect()
            end
        end,
    }
    local u12 = {
        {
            'Head',
            'UpperTorso',
        },
        {
            'UpperTorso',
            'LowerTorso',
        },
        {
            'UpperTorso',
            'LeftUpperArm',
        },
        {
            'UpperTorso',
            'RightUpperArm',
        },
        {
            'LeftUpperArm',
            'LeftLowerArm',
        },
        {
            'RightUpperArm',
            'RightLowerArm',
        },
        {
            'LeftLowerArm',
            'LeftHand',
        },
        {
            'RightLowerArm',
            'RightHand',
        },
        {
            'LowerTorso',
            'LeftUpperLeg',
        },
        {
            'LowerTorso',
            'RightUpperLeg',
        },
        {
            'LeftUpperLeg',
            'LeftLowerLeg',
        },
        {
            'RightUpperLeg',
            'RightLowerLeg',
        },
        {
            'LeftLowerLeg',
            'LeftFoot',
        },
        {
            'RightLowerLeg',
            'RightFoot',
        },
    }

    local function u20(p13, p14)
        local v15 = Drawing.new(p13)
        local v16, v17, v18 = pairs(p14)

        while true do
            local v19

            v18, v19 = v16(v17, v18)

            if v18 == nil then
                break
            end

            v15[v18] = v19
        end

        return v15
    end
    local function u23(p21)
        local v22 = {
            BoxOutline = u20('Square', {
                Color = u11.BoxOutlineColor,
                Thickness = 3,
                Filled = false,
            }),
            Box = u20('Square', {
                Color = u11.BoxColor,
                Thickness = 1,
                Filled = false,
            }),
            Name = u20('Text', {
                Color = u11.NameColor,
                Outline = true,
                Center = true,
                Size = 13,
            }),
            HealthOutline = u20('Line', {
                Thickness = 3,
                Color = u11.HealthOutlineColor,
            }),
            Health = u20('Line', {Thickness = 1}),
            Distance = u20('Text', {
                Color = u11.DistanceColor,
                Size = 12,
                Outline = true,
                Center = true,
            }),
            ActiveGun = u20('Text', {
                Color = u11.ActiveGunColor,
                Size = 12,
                Outline = true,
                Center = true,
            }),
            BoxLines = {},
            SkeletonLines = {},
        }

        u5[p21] = v22
    end
    local function v59()
        local v24, v25, v26 = pairs(u5)

        while true do
            local v27

            v26, v27 = v24(v25, v26)

            if v26 == nil then
                break
            end

            local _Character = v26.Character

            if _Character and (not u11.TeamCheck or _LocalPlayer.Team and v26.Team ~= _LocalPlayer.Team) then
                local _HumanoidRootPart = _Character:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart then
                    local v30, v31 = _CurrentCamera:WorldToViewportPoint(_HumanoidRootPart.Position)

                    if v31 then
                        local v32 = _CurrentCamera
                        local v33 = (_CurrentCamera:WorldToViewportPoint(_HumanoidRootPart.Position - Vector3.new(0, 3, 0)).Y - v32:WorldToViewportPoint(_HumanoidRootPart.Position + Vector3.new(0, 2.6, 0)).Y) / 2
                        local v34 = Vector2.new(math.floor(v33 * 1.8), math.floor(v33 * 1.9))
                        local v35 = Vector2.new(math.floor(v30.X - v34.X / 2), math.floor(v30.Y - v33 * 1.6 / 2))
                        local _Humanoid = _Character:FindFirstChild('Humanoid')
                        local v37 = _Humanoid and _Humanoid.Health / _Humanoid.MaxHealth or 0
                        local _Magnitude = (_CurrentCamera.CFrame.Position - _HumanoidRootPart.Position).Magnitude
                        local v39 = u11.StudsToMeters and math.floor(_Magnitude / 4) .. ' Meters' or math.floor(_Magnitude) .. ' Studs'
                        local v40 = 'None'
                        local _Players2 = game.ReplicatedStorage:FindFirstChild('Players')

                        if _Players2 then
                            local v42 = _Players2:FindFirstChild(v26.Name)

                            if v42 and v42:FindFirstChild('Status') then
                                v40 = v42.Status:FindFirstChild('GameplayVariables') and (v42.Status.GameplayVariables.EquippedTool.Value or 'None') or v40
                            end
                        end

                        v27.Data = {
                            HRP2D = v30,
                            BoxSize = v34,
                            BoxPos = v35,
                            OnScreen = (_CurrentCamera.CFrame.Position - _HumanoidRootPart.Position).Magnitude < u11.MaxDistance,
                            HealthPercentage = v37,
                            Distance = v39,
                            Weapon = v40,
                        }

                        if u11.ShowSkeletons and #v27.SkeletonLines == 0 then
                            local v43, v44, v45 = ipairs(u12)

                            while true do
                                local v46

                                v45, v46 = v43(v44, v45)

                                if v45 == nil then
                                    break
                                end

                                local v47 = v46[1]
                                local v48 = v46[2]

                                if _Character:FindFirstChild(v47) and _Character:FindFirstChild(v48) then
                                    local v49 = {
                                        u20('Line', {
                                            Thickness = u11.SkeletonThickness,
                                            Color = u11.SkeletonsColor,
                                            Transparency = 1,
                                        }),
                                        v47,
                                        v48,
                                    }

                                    table.insert(v27.SkeletonLines, v49)
                                end
                            end
                        end

                        for v50 = #v27.SkeletonLines, 1, -1 do
                            local v51 = v27.SkeletonLines[v50]
                            local v52 = v51[1]
                            local v53 = v51[2]
                            local v54 = v51[3]
                            local v55 = _Character:FindFirstChild(v53)
                            local v56 = _Character:FindFirstChild(v54)

                            if v55 and v56 then
                                local v57 = _CurrentCamera:WorldToViewportPoint(v55.Position)
                                local v58 = _CurrentCamera:WorldToViewportPoint(v56.Position)

                                v52.From = Vector2.new(v57.X, v57.Y)
                                v52.To = Vector2.new(v58.X, v58.Y)
                                v52.Visible = u11.ShowSkeletons
                            else
                                v52:Remove()
                                table.remove(v27.SkeletonLines, v50)
                            end
                        end
                    else
                        v27.Data = {OnScreen = false}
                    end
                else
                    v27.Data = {OnScreen = false}
                end
            else
                v27.Data = {OnScreen = false}
            end
        end
    end
    local function v84()
        local v60, v61, v62 = pairs(u5)

        while true do
            local v63

            v62, v63 = v60(v61, v62)

            if v62 == nil then
                break
            end

            local _Data = v63.Data

            if _Data and (_Data.OnScreen and u11.Enabled) then
                local _BoxPos = _Data.BoxPos
                local _BoxSize = _Data.BoxSize

                if u11.ShowBox then
                    v63.Box.Size = _BoxSize
                    v63.Box.Position = _BoxPos
                    v63.Box.Color = u11.BoxColor
                    v63.Box.Visible = true
                    v63.BoxOutline.Size = _BoxSize
                    v63.BoxOutline.Position = _BoxPos
                    v63.BoxOutline.Color = u11.BoxOutlineColor
                    v63.BoxOutline.Visible = true
                else
                    v63.Box.Visible = false
                    v63.BoxOutline.Visible = false
                end
                if u11.ShowHealth then
                    local _HealthPercentage = _Data.HealthPercentage

                    v63.HealthOutline.From = Vector2.new(_BoxPos.X - 6, _BoxPos.Y + _BoxSize.Y)
                    v63.HealthOutline.To = Vector2.new(v63.HealthOutline.From.X, v63.HealthOutline.From.Y - _BoxSize.Y)
                    v63.Health.From = Vector2.new(_BoxPos.X - 5, _BoxPos.Y + _BoxSize.Y)
                    v63.Health.To = Vector2.new(v63.Health.From.X, v63.Health.From.Y - _HealthPercentage * _BoxSize.Y)
                    v63.Health.Color = u11.HealthLowColor:Lerp(u11.HealthHighColor, _HealthPercentage)
                    v63.HealthOutline.Visible = true
                    v63.Health.Visible = true
                else
                    v63.HealthOutline.Visible = false
                    v63.Health.Visible = false
                end
                if u11.ShowDistance then
                    v63.Distance.Text = _Data.Distance
                    v63.Distance.Color = u11.DistanceColor
                    v63.Distance.Position = Vector2.new(_BoxPos.X + _BoxSize.X / 2, _BoxPos.Y + _BoxSize.Y + 5)
                    v63.Distance.Visible = true
                else
                    v63.Distance.Visible = false
                end
                if u11.ActiveGun then
                    v63.ActiveGun.Text = tostring(_Data.Weapon)
                    v63.ActiveGun.Color = u11.ActiveGunColor
                    v63.ActiveGun.Position = Vector2.new(_BoxPos.X + _BoxSize.X / 2, _BoxPos.Y + _BoxSize.Y + 15)
                    v63.ActiveGun.Visible = true
                else
                    v63.ActiveGun.Visible = false
                end
                if u11.ShowName then
                    v63.Name.Text = string.lower(v62.Name)
                    v63.Name.Visible = true

                    if u11.Special[v62.Name] then
                        v63.Name.Text = string.lower(v62.Name .. ' | Special')
                        v63.Name.Color = Color3.new(0, 0, 1)
                    elseif u11.Cheaters[v62.Name] then
                        v63.Name.Text = string.lower(v62.Name .. ' | Cheater')
                        v63.Name.Color = Color3.new(1, 0, 0)
                    elseif u11.Moderators[v62.Name] then
                        v63.Name.Text = string.lower(v62.Name .. ' | Moderator')
                        v63.Name.Color = Color3.new(1, 0.6, 0)
                    else
                        v63.Name.Color = u11.NameColor
                    end

                    v63.Name.Position = Vector2.new(_BoxSize.X / 2 + _BoxPos.X, _BoxPos.Y - 16)
                else
                    v63.Name.Visible = false
                end

                local v68, v69, v70 = ipairs(v63.SkeletonLines)

                while true do
                    local v71

                    v70, v71 = v68(v69, v70)

                    if v70 == nil then
                        break
                    end

                    v71[1].Visible = u11.ShowSkeletons
                end
            else
                local v72, v73, v74 = pairs(v63)

                while true do
                    local v75

                    v74, v75 = v72(v73, v74)

                    if v74 == nil then
                        break
                    end
                    if typeof(v75) ~= 'table' or v75.Remove ~= nil then
                        v75.Visible = false
                    end
                end

                local v76, v77, v78 = ipairs(v63.SkeletonLines)

                while true do
                    local v79

                    v78, v79 = v76(v77, v78)

                    if v78 == nil then
                        break
                    end

                    v79[1]:Remove()
                end

                v63.SkeletonLines = {}

                local v80, v81, v82 = ipairs(v63.BoxLines)

                while true do
                    local v83

                    v82, v83 = v80(v81, v82)

                    if v82 == nil then
                        break
                    end

                    v83:Remove()
                end

                v63.BoxLines = {}
            end
        end
    end

    local v85, v86, v87 = ipairs(_Players:GetPlayers())
    local u88 = u5
    local v89 = u11
    local u90 = _LocalPlayer

    while true do
        local v91

        v87, v91 = v85(v86, v87)

        if v87 == nil then
            break
        end
        if v91 ~= u90 then
            u23(v91)
        end
    end

    _Players.PlayerAdded:Connect(function(p92)
        if p92 ~= u90 then
            u23(p92)
        end
    end)

    v89.EspConnections.HeartBeat = _RunService.Heartbeat:Connect(v59)
    v89.EspConnections.RenderStepped = _RunService.RenderStepped:Connect(v84)
    v89.EspConnections.RemoveEsp = _Players.PlayerRemoving:Connect(function(p93)
        local v94 = u88[p93]

        if v94 then
            local function v96(p95)
                if p95 and (typeof(p95) == 'userdata' or typeof(p95) == 'table') and p95.Remove then
                    p95:Remove()
                end
            end

            v96(v94.Box)
            v96(v94.BoxOutline)
            v96(v94.Name)
            v96(v94.Health)
            v96(v94.HealthOutline)
            v96(v94.Distance)
            v96(v94.ActiveGun)

            local v97, v98, v99 = ipairs(v94.SkeletonLines)

            while true do
                local v100

                v99, v100 = v97(v98, v99)

                if v99 == nil then
                    break
                end

                v96(v100[1])
            end

            v94.SkeletonLines = {}

            local v101, v102, v103 = ipairs(v94.BoxLines)

            while true do
                local v104

                v103, v104 = v101(v102, v103)

                if v103 == nil then
                    break
                end

                v96(v104)
            end

            v94.BoxLines = {}
            u88[p93] = nil
        end
    end)

    return v89
end
