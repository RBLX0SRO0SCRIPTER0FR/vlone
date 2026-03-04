
local _Players = game:GetService('Players')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _UserInputService = game:GetService('UserInputService')

game:GetService('RunService')

local _Debris = game:GetService('Debris')
local _LocalPlayer = _Players.LocalPlayer
local u6 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local _Humanoid = u6:WaitForChild('Humanoid')
local _Animator = _Humanoid:WaitForChild('Animator')
local _HumanoidRootPart = u6:WaitForChild('HumanoidRootPart')
local u10 = {
    DODGE_SOUND_ID = 'rbxassetid://7129427798',
    PARTICLE_EFFECTS_FOLDER_PATH = 'Resources/Brother',
    PARTICLE_EFFECT_DURATION = 0.07,
    PARTICLE_DEBRIS_DELAY = 0.07,
}
local u11 = nil
local u12 = _ReplicatedStorage:WaitForChild(u10.PARTICLE_EFFECTS_FOLDER_PATH:match('([^/]+)'), 10)

if u12 then
    u12 = u12:WaitForChild(u10.PARTICLE_EFFECTS_FOLDER_PATH:match('/(.*)'), 10)
end

local u13 = {
    RADIUS = 10,
    DISK_THICKNESS = 0.2,
    CYLINDER_TRANSPARENCY = 0.75,
    CYLINDER_COLOR = Color3.fromRGB(0, 200, 100),
}
local u14 = {
    TARGET_BEHIND_DISTANCE = 10,
    MAX_TARGET_Y_DIFFERENCE = 10,
    RAYCAST_VERTICAL_OFFSET = 50,
    RAYCAST_FALL_DISTANCE = 100,
}
local u15 = {
    {
        Name = 'DodgeLeft1',
        Id = 'rbxassetid://133094662049155',
    },
    {
        Name = 'DodgeLeft2',
        Id = 'rbxassetid://134711731729986',
    },
    {
        Name = 'DodgeLeft3',
        Id = 'rbxassetid://128188725134114',
    },
    {
        Name = 'DodgeLeft4',
        Id = 'rbxassetid://109088632860488',
    },
    {
        Name = 'DodgeRight',
        Id = 'rbxassetid://78339272602733',
    },
    {
        Name = 'DodgeRight4',
        Id = 'rbxassetid://127015697036075',
    },
}
local u16 = {COOLDOWN = 0.04}
local u17 = nil
local u18 = nil
local u19 = 0
local u20 = nil
local u21 = nil
local u22 = false

local function u24()
    if u6 and (_HumanoidRootPart and _Humanoid) then
        u21 = _HumanoidRootPart.Position

        if not u20 then
            u20 = Instance.new('Part')
            u20.Name = 'TeleportSelectionArea'
            u20.Shape = Enum.PartType.Cylinder
            u20.Material = Enum.Material.ForceField
            u20.Anchored = true
            u20.CanCollide = false
            u20.CanTouch = false
            u20.CanQuery = false
            u20.CastShadow = false
            u20.Parent = workspace
        end

        u20.Color = u13.CYLINDER_COLOR
        u20.Transparency = u13.CYLINDER_TRANSPARENCY
        u20.Size = Vector3.new(u13.RADIUS * 2, u13.DISK_THICKNESS, u13.RADIUS * 2)

        local v23 = _HumanoidRootPart.Position.Y - _Humanoid.HipHeight + u13.DISK_THICKNESS / 2

        u20.CFrame = CFrame.new(u21.X, v23, u21.Z)
        u22 = true
    end
end
local function u25()
    if u20 then
        u20:Destroy()

        u20 = nil
    end

    u22 = false
    u21 = nil
end
local function u41(p26, p27)
    local _huge = math.huge
    local v29 = _Players
    local v30, v31, v32 = ipairs(v29:GetPlayers())
    local v33 = nil

    while true do
        local v34

        v32, v34 = v30(v31, v32)

        if v32 == nil then
            break
        end
        if v34 ~= _LocalPlayer then
            local _Character = v34.Character

            if _Character then
                local _Humanoid2 = _Character:FindFirstChildOfClass('Humanoid')
                local _HumanoidRootPart2 = _Character:FindFirstChild('HumanoidRootPart')

                if _Humanoid2 and (_Humanoid2.Health > 0 and _HumanoidRootPart2) then
                    local _Position = _HumanoidRootPart2.Position
                    local v39 = (_Position.X - p26.X) ^ 2 + (_Position.Z - p26.Z) ^ 2
                    local v40 = math.abs(_Position.Y - p26.Y)

                    if v39 <= p27 ^ 2 and v40 <= u14.MAX_TARGET_Y_DIFFERENCE then
                        if v39 < _huge then
                            v33 = _Character
                            _huge = v39
                        end
                    end
                end
            end
        end
    end

    return v33
end
local function u49()
    if u11 and u11.Parent then
        u11:Play()
    end

    local v42 = u6:FindFirstChild('Torso') or u6:FindFirstChild('UpperTorso')

    if v42 then
        if u12 then
            local v43 = u12
            local v44, v45, v46 = ipairs(v43:GetChildren())

            while true do
                local v47

                v46, v47 = v44(v45, v46)

                if v46 == nil then
                    break
                end
                if v47:IsA('ParticleEmitter') then
                    local u48 = v47:Clone()

                    u48.Parent = v42
                    u48.Enabled = true

                    task.delay(u10.PARTICLE_EFFECT_DURATION, function()
                        if u48 and u48.Parent then
                            u48.Enabled = false

                            _Debris:AddItem(u48, u10.PARTICLE_DEBRIS_DELAY)
                        end
                    end)
                end
            end
        end
    else
        return
    end
end
local function u72()
    if u22 and u21 then
        if os.clock() - u19 >= u16.COOLDOWN then
            if u6 and (_Humanoid and (_Animator and (_HumanoidRootPart and _Humanoid.Health > 0))) then
                if #u15 ~= 0 then
                    u19 = os.clock()

                    local v50 = u17
                    local v51

                    if v50 then
                        v51 = v50.Animation
                    else
                        v51 = v50
                    end

                    local v52 = u18
                    local v53 = u15[math.random(1, #u15)]
                    local _Animation = Instance.new('Animation')

                    _Animation.Name = v53.Name
                    _Animation.AnimationId = v53.Id

                    local _Animator2 = _Humanoid:FindFirstChildOfClass('Animator')

                    if _Animator2 then
                        local v56, v57 = pcall(function()
                            return _Animator2:LoadAnimation(_Animation)
                        end)

                        if v56 and v57 then
                            u17 = v57
                            u18 = v57.Stopped:Connect(function()
                                if _Animation then
                                    _Animation:Destroy()
                                end
                                if u17 and u17.Animation == _Animation then
                                    u17 = nil
                                end
                                if u18 then
                                    u18:Disconnect()

                                    u18 = nil
                                end
                            end)

                            if v50 then
                                v50:Stop()

                                if v52 then
                                    v52:Disconnect()
                                end
                                if v51 and (v51.Parent == _Animator2 or (v51.Parent == nil or not v51.Parent)) then
                                    v51:Destroy()
                                end
                            end

                            v57:Play()
                            u49()

                            local v58 = nil
                            local v59 = false
                            local v60 = u41(u21, u13.RADIUS)

                            if v60 then
                                local _HumanoidRootPart3 = v60:FindFirstChild('HumanoidRootPart')

                                if _HumanoidRootPart3 then
                                    local _LookVector = _HumanoidRootPart3.CFrame.LookVector

                                    v58 = _HumanoidRootPart3.Position - _LookVector * u14.TARGET_BEHIND_DISTANCE
                                    v59 = true
                                end
                            end
                            if not v59 then
                                local v63 = math.random() * 2 * math.pi
                                local v64 = math.random() * u13.RADIUS
                                local v65 = math.cos(v63) * v64
                                local v66 = math.sin(v63) * v64

                                v58 = u21 + Vector3.new(v65, 0, v66)
                            end

                            local v67 = v58 + Vector3.new(0, u14.RAYCAST_VERTICAL_OFFSET, 0)
                            local v68 = Vector3.new(0, -u14.RAYCAST_FALL_DISTANCE, 0)
                            local v69 = RaycastParams.new()

                            v69.FilterDescendantsInstances = {u6, u20}

                            if v60 then
                                table.insert(v69.FilterDescendantsInstances, v60)
                            end

                            v69.FilterType = Enum.RaycastFilterType.Exclude

                            local v70 = workspace:Raycast(v67, v68, v69)
                            local v71

                            if v70 and v70.Position then
                                v71 = v70.Position + Vector3.new(0, _Humanoid.HipHeight + 0.1, 0)
                            else
                                v71 = Vector3.new(v58.X, _HumanoidRootPart.Position.Y, v58.Z)
                            end

                            _HumanoidRootPart.CFrame = CFrame.new(v71) * (_HumanoidRootPart.CFrame - _HumanoidRootPart.CFrame.Position)
                        else
                            _Animation:Destroy()
                        end
                    else
                        _Animation:Destroy()

                        return
                    end
                else
                    return
                end
            else
                return
            end
        else
            return
        end
    else
        return
    end
end
local function v74(p73)
    u6 = p73
    _Humanoid = u6:WaitForChild('Humanoid', 10)
    _HumanoidRootPart = u6:WaitForChild('HumanoidRootPart', 10)

    if _Humanoid and _HumanoidRootPart then
        _Animator = _Humanoid:WaitForChild('Animator', 10)

        if not _Animator then
            _Animator = Instance.new('Animator')
            _Animator.Parent = _Humanoid
        end
        if u11 then
            u11:Destroy()
        end

        u11 = Instance.new('Sound')
        u11.SoundId = u10.DODGE_SOUND_ID
        u11.Parent = _HumanoidRootPart

        if u17 then
            u17:Stop()

            if u18 then
                u18:Disconnect()

                u18 = nil
            end
            if u17.Animation then
                u17.Animation:Destroy()
            end

            u17 = nil
        end

        u19 = 0
    end
end

_UserInputService.InputBegan:Connect(function(p75, p76)
    if p76 then
        return
    elseif u6 and (_Humanoid and _Humanoid.Health > 0) then
        if p75.KeyCode == Enum.KeyCode.E then
            if u22 then
                u25()
            else
                u24()
            end
        end
        if p75.KeyCode == Enum.KeyCode.R then
            u72()
        end
    end
end)
_LocalPlayer.CharacterAdded:Connect(v74)

if _LocalPlayer.Character then
    task.wait()
    v74(_LocalPlayer.Character)
end

_Players.PlayerRemoving:Connect(function(p77)
    if p77 == _LocalPlayer then
        u25()

        if u17 then
            u17:Stop()

            if u18 then
                u18:Disconnect()
            end
            if u17.Animation then
                u17.Animation:Destroy()
            end

            u17 = nil
            u18 = nil
        end
        if u11 then
            u11:Destroy()

            u11 = nil
        end
    end
end)
script.Destroying:Connect(function()
    u25()

    if u17 then
        u17:Stop()

        if u18 then
            u18:Disconnect()
        end
        if u17.Animation then
            u17.Animation:Destroy()
        end
    end
    if u11 then
        u11:Destroy()
    end
end)
