
if _G.InjectedGui then
    local _RunService = game:GetService('RunService')
    local _Workspace = game:GetService('Workspace')
    local _Players = game:GetService('Players')
    local _ReplicatedStorage = game:GetService('ReplicatedStorage')
    local _LocalPlayer = _Players.LocalPlayer
    local _CurrentCamera = _Workspace.CurrentCamera
    local u7 = {}
    local u13 = {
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
        Disconnect = function(p8)
            local v9, v10, v11 = pairs(p8.EspConnections or {})

            while true do
                local v12

                v11, v12 = v9(v10, v11)

                if v11 == nil then
                    break
                end

                v12:Disconnect()
            end
        end,
    }
    local u14 = {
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

    local function u22(p15, p16)
        local v17 = Drawing.new(p15)
        local v18, v19, v20 = pairs(p16)

        while true do
            local v21

            v20, v21 = v18(v19, v20)

            if v20 == nil then
                break
            end

            v17[v20] = v21
        end

        return v17
    end
    local function u25(p23)
        local v24 = {
            BoxOutline = u22('Square', {
                Color = u13.BoxOutlineColor,
                Thickness = 3,
                Filled = false,
            }),
            Box = u22('Square', {
                Color = u13.BoxColor,
                Thickness = 1,
                Filled = false,
            }),
            Name = u22('Text', {
                Color = u13.NameColor,
                Outline = true,
                Center = true,
                Size = 13,
            }),
            HealthOutline = u22('Line', {
                Thickness = 3,
                Color = u13.HealthOutlineColor,
            }),
            Health = u22('Line', {Thickness = 1}),
            Distance = u22('Text', {
                Color = u13.DistanceColor,
                Size = 12,
                Outline = true,
                Center = true,
            }),
            ActiveGun = u22('Text', {
                Color = u13.ActiveGunColor,
                Size = 12,
                Outline = true,
                Center = true,
            }),
            BoxLines = {},
            SkeletonLines = {},
        }

        u7[p23] = v24
    end
    local function v61()
        _ReplicatedStorage = game:GetService('ReplicatedStorage')

        local v26, v27, v28 = pairs(u7)

        while true do
            local v29

            v28, v29 = v26(v27, v28)

            if v28 == nil then
                break
            end

            local _Character = v28.Character

            if _Character and (not u13.TeamCheck or _LocalPlayer.Team and v28.Team ~= _LocalPlayer.Team) then
                local _HumanoidRootPart = _Character:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart then
                    local v32, v33 = _CurrentCamera:WorldToViewportPoint(_HumanoidRootPart.Position)

                    if v33 then
                        local v34 = _CurrentCamera
                        local v35 = (_CurrentCamera:WorldToViewportPoint(_HumanoidRootPart.Position - Vector3.new(0, 3, 0)).Y - v34:WorldToViewportPoint(_HumanoidRootPart.Position + Vector3.new(0, 2.6, 0)).Y) / 2
                        local v36 = Vector2.new(math.floor(v35 * 1.8), math.floor(v35 * 1.9))
                        local v37 = Vector2.new(math.floor(v32.X - v36.X / 2), math.floor(v32.Y - v35 * 1.6 / 2))
                        local _Humanoid = _Character:FindFirstChild('Humanoid')
                        local v39 = _Humanoid and _Humanoid.Health / _Humanoid.MaxHealth or 0
                        local _Magnitude = (_CurrentCamera.CFrame.Position - _HumanoidRootPart.Position).Magnitude
                        local v41 = u13.StudsToMeters and math.floor(_Magnitude / 4) .. ' Meters' or math.floor(_Magnitude) .. ' Studs'
                        local v42 = 'None'
                        local _Players2 = _ReplicatedStorage:FindFirstChild('Players')

                        if _Players2 then
                            local v44 = _Players2:FindFirstChild(v28.Name)

                            if v44 and v44:FindFirstChild('Status') then
                                v42 = v44.Status:FindFirstChild('GameplayVariables') and (v44.Status.GameplayVariables.EquippedTool.Value or 'None') or v42
                            end
                        end

                        v29.Data = {
                            HRP2D = v32,
                            BoxSize = v36,
                            BoxPos = v37,
                            OnScreen = (_CurrentCamera.CFrame.Position - _HumanoidRootPart.Position).Magnitude < u13.MaxDistance,
                            HealthPercentage = v39,
                            Distance = v41,
                            Weapon = v42,
                        }

                        if u13.ShowSkeletons and #v29.SkeletonLines == 0 then
                            local v45, v46, v47 = ipairs(u14)

                            while true do
                                local v48

                                v47, v48 = v45(v46, v47)

                                if v47 == nil then
                                    break
                                end

                                local v49 = v48[1]
                                local v50 = v48[2]

                                if _Character:FindFirstChild(v49) and _Character:FindFirstChild(v50) then
                                    local v51 = {
                                        u22('Line', {
                                            Thickness = u13.SkeletonThickness,
                                            Color = u13.SkeletonsColor,
                                            Transparency = 1,
                                        }),
                                        v49,
                                        v50,
                                    }

                                    table.insert(v29.SkeletonLines, v51)
                                end
                            end
                        end

                        for v52 = #v29.SkeletonLines, 1, -1 do
                            local v53 = v29.SkeletonLines[v52]
                            local v54 = v53[1]
                            local v55 = v53[2]
                            local v56 = v53[3]
                            local v57 = _Character:FindFirstChild(v55)
                            local v58 = _Character:FindFirstChild(v56)

                            if v57 and v58 then
                                local v59 = _CurrentCamera:WorldToViewportPoint(v57.Position)
                                local v60 = _CurrentCamera:WorldToViewportPoint(v58.Position)

                                v54.From = Vector2.new(v59.X, v59.Y)
                                v54.To = Vector2.new(v60.X, v60.Y)
                                v54.Visible = u13.ShowSkeletons
                            else
                                v54:Remove()
                                table.remove(v29.SkeletonLines, v52)
                            end
                        end
                    else
                        v29.Data = {OnScreen = false}
                    end
                else
                    v29.Data = {OnScreen = false}
                end
            else
                v29.Data = {OnScreen = false}
            end
        end
    end
    local function v86()
        _Players = game:GetService('Players')

        local v62, v63, v64 = pairs(u7)

        while true do
            local v65

            v64, v65 = v62(v63, v64)

            if v64 == nil then
                break
            end

            local _Data = v65.Data

            if _Data and (_Data.OnScreen and u13.Enabled) then
                local _BoxPos = _Data.BoxPos
                local _BoxSize = _Data.BoxSize

                if u13.ShowBox then
                    v65.Box.Size = _BoxSize
                    v65.Box.Position = _BoxPos
                    v65.Box.Color = u13.BoxColor
                    v65.Box.Visible = true
                    v65.BoxOutline.Size = _BoxSize
                    v65.BoxOutline.Position = _BoxPos
                    v65.BoxOutline.Color = u13.BoxOutlineColor
                    v65.BoxOutline.Visible = true
                else
                    v65.Box.Visible = false
                    v65.BoxOutline.Visible = false
                end
                if u13.ShowHealth then
                    local _HealthPercentage = _Data.HealthPercentage

                    v65.HealthOutline.From = Vector2.new(_BoxPos.X - 6, _BoxPos.Y + _BoxSize.Y)
                    v65.HealthOutline.To = Vector2.new(v65.HealthOutline.From.X, v65.HealthOutline.From.Y - _BoxSize.Y)
                    v65.Health.From = Vector2.new(_BoxPos.X - 5, _BoxPos.Y + _BoxSize.Y)
                    v65.Health.To = Vector2.new(v65.Health.From.X, v65.Health.From.Y - _HealthPercentage * _BoxSize.Y)
                    v65.Health.Color = u13.HealthLowColor:Lerp(u13.HealthHighColor, _HealthPercentage)
                    v65.HealthOutline.Visible = true
                    v65.Health.Visible = true
                else
                    v65.HealthOutline.Visible = false
                    v65.Health.Visible = false
                end
                if u13.ShowDistance then
                    v65.Distance.Text = _Data.Distance
                    v65.Distance.Color = u13.DistanceColor
                    v65.Distance.Position = Vector2.new(_BoxPos.X + _BoxSize.X / 2, _BoxPos.Y + _BoxSize.Y + 5)
                    v65.Distance.Visible = true
                else
                    v65.Distance.Visible = false
                end
                if u13.ActiveGun then
                    v65.ActiveGun.Text = tostring(_Data.Weapon)
                    v65.ActiveGun.Color = u13.ActiveGunColor
                    v65.ActiveGun.Position = Vector2.new(_BoxPos.X + _BoxSize.X / 2, _BoxPos.Y + _BoxSize.Y + 15)
                    v65.ActiveGun.Visible = true
                else
                    v65.ActiveGun.Visible = false
                end
                if u13.ShowName then
                    v65.Name.Text = string.lower(v64.Name)
                    v65.Name.Visible = true

                    if u13.Special[v64.Name] then
                        v65.Name.Text = string.lower(v64.Name .. ' | Special')
                        v65.Name.Color = Color3.new(0, 0, 1)
                    elseif u13.Cheaters[v64.Name] then
                        v65.Name.Text = string.lower(v64.Name .. ' | Cheater')
                        v65.Name.Color = Color3.new(1, 0, 0)
                    elseif u13.Moderators[v64.Name] then
                        v65.Name.Text = string.lower(v64.Name .. ' | Moderator')
                        v65.Name.Color = Color3.new(1, 0.6, 0)
                    else
                        v65.Name.Color = u13.NameColor
                    end

                    v65.Name.Position = Vector2.new(_BoxSize.X / 2 + _BoxPos.X, _BoxPos.Y - 16)
                else
                    v65.Name.Visible = false
                end

                local v70, v71, v72 = ipairs(v65.SkeletonLines)

                while true do
                    local v73

                    v72, v73 = v70(v71, v72)

                    if v72 == nil then
                        break
                    end

                    v73[1].Visible = u13.ShowSkeletons
                end
            else
                local v74, v75, v76 = pairs(v65)

                while true do
                    local v77

                    v76, v77 = v74(v75, v76)

                    if v76 == nil then
                        break
                    end
                    if typeof(v77) ~= 'table' or v77.Remove ~= nil then
                        v77.Visible = false
                    end
                end

                local v78, v79, v80 = ipairs(v65.SkeletonLines)

                while true do
                    local v81

                    v80, v81 = v78(v79, v80)

                    if v80 == nil then
                        break
                    end

                    v81[1]:Remove()
                end

                v65.SkeletonLines = {}

                local v82, v83, v84 = ipairs(v65.BoxLines)

                while true do
                    local v85

                    v84, v85 = v82(v83, v84)

                    if v84 == nil then
                        break
                    end

                    v85:Remove()
                end

                v65.BoxLines = {}
            end
        end
    end

    local v87 = _Players
    local v88, v89, v90 = ipairs(_Players.GetPlayers(v87))
    local u91 = u7
    local v92 = u13
    local v93 = _Players
    local u94 = _LocalPlayer

    while true do
        local v95

        v90, v95 = v88(v89, v90)

        if v90 == nil then
            break
        end
        if v95 ~= u94 then
            u25(v95)
        end
    end

    v93.PlayerAdded:Connect(function(p96)
        if p96 ~= u94 then
            u25(p96)
        end
    end)

    v92.EspConnections.HeartBeat = _RunService.Heartbeat:Connect(v61)
    v92.EspConnections.RenderStepped = _RunService.RenderStepped:Connect(v86)
    v92.EspConnections.RemoveEsp = v93.PlayerRemoving:Connect(function(p97)
        local v98 = u91[p97]

        if v98 then
            local function v100(p99)
                if p99 and (typeof(p99) == 'userdata' or typeof(p99) == 'table') and p99.Remove then
                    p99:Remove()
                end
            end

            v100(v98.Box)
            v100(v98.BoxOutline)
            v100(v98.Name)
            v100(v98.Health)
            v100(v98.HealthOutline)
            v100(v98.Distance)
            v100(v98.ActiveGun)

            local v101, v102, v103 = ipairs(v98.SkeletonLines)

            while true do
                local v104

                v103, v104 = v101(v102, v103)

                if v103 == nil then
                    break
                end

                v100(v104[1])
            end

            v98.SkeletonLines = {}

            local v105, v106, v107 = ipairs(v98.BoxLines)

            while true do
                local v108

                v107, v108 = v105(v106, v107)

                if v107 == nil then
                    break
                end

                v100(v108)
            end

            v98.BoxLines = {}
            u91[p97] = nil
        end
    end)

    return v92
end
