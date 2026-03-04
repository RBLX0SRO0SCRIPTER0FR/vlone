
if not game:IsLoaded() then
    game.Loaded:Wait()
end
if not _G.Rejoined then
    local _Players = game:GetService('Players')
    local _TeleportService = game:GetService('TeleportService')
    local _TweenService = game:GetService('TweenService')
    local _ReplicatedStorage = game:GetService('ReplicatedStorage')
    local _Workspace = game:GetService('Workspace')
    local _CollectionService = game:GetService('CollectionService')

    _Players.LocalPlayer.CharacterAdded:Connect(function(p7)
        p7:WaitForChild('Humanoid').Died:Connect(function()
            queueonteleport('_G.Rejoined = true')
            _TeleportService:Teleport(game.PlaceId)
        end)
    end)

    repeat
        task.wait()
    until _Players.LocalPlayer.Character and not _Players.LocalPlayer.PlayerGui:FindFirstChild('LoadingScreenPrefab')

    _ReplicatedStorage:WaitForChild('Remotes'):WaitForChild('EndDecision'):FireServer(false)

    local u8 = {}
    local _PlayerGui = _Players.LocalPlayer:WaitForChild('PlayerGui')

    u8.BondFarm_1 = Instance.new('ScreenGui', _PlayerGui)
    u8.BondFarm_1.Name = 'BondFarm'
    u8.BondFarm_1.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

    _CollectionService:AddTag(u8.BondFarm_1, 'main')

    u8.mainFrame_2 = Instance.new('Frame', u8.BondFarm_1)
    u8.mainFrame_2.BorderSizePixel = 0
    u8.mainFrame_2.BackgroundColor3 = Color3.fromRGB(135, 135, 135)
    u8.mainFrame_2.Size = UDim2.new(0, 146, 0, 150)
    u8.mainFrame_2.Position = UDim2.new(0, 190, 0, 8)
    u8.mainFrame_2.Name = 'mainFrame'
    u8.UICorner_3 = Instance.new('UICorner', u8.mainFrame_2)
    u8.TextLabel_4 = Instance.new('TextLabel', u8.mainFrame_2)
    u8.TextLabel_4.BorderSizePixel = 0
    u8.TextLabel_4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    u8.TextLabel_4.Size = UDim2.new(0, 138, 0, 16)
    u8.TextLabel_4.Text = 'autobond by spyrebelexware'
    u8.TextLabel_4.Position = UDim2.new(0, 4, 0, 2)
    u8.UICorner_5 = Instance.new('UICorner', u8.TextLabel_4)
    u8.TextLabel_6 = Instance.new('TextLabel', u8.mainFrame_2)
    u8.TextLabel_6.BorderSizePixel = 0
    u8.TextLabel_6.TextSize = 24
    u8.TextLabel_6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    u8.TextLabel_6.Size = UDim2.new(0, 138, 0, 40)
    u8.TextLabel_6.Text = 'Bonds'
    u8.TextLabel_6.Position = UDim2.new(0, 2, 0, 32)
    u8.UICorner_7 = Instance.new('UICorner', u8.TextLabel_6)
    u8.bondCount_8 = Instance.new('TextLabel', u8.mainFrame_2)
    u8.bondCount_8.BorderSizePixel = 0
    u8.bondCount_8.TextXAlignment = Enum.TextXAlignment.Left
    u8.bondCount_8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    u8.bondCount_8.Size = UDim2.new(0, 142, 0, 48)
    u8.bondCount_8.Position = UDim2.new(0, 2, 0, 86)
    u8.bondCount_8.Text = 'Collected Bonds: 0'
    u8.bondCount_8.Name = 'bondCount'
    u8.UICorner_9 = Instance.new('UICorner', u8.bondCount_8)
    u8.LocalScript_a = Instance.new('LocalScript', u8.bondCount_8)
    u8.LocalScript_b = Instance.new('LocalScript', u8.mainFrame_2)
    u8.UIDragDetector_c = Instance.new('UIDragDetector', u8.mainFrame_2)

    local function v12()
        local _ = u8.LocalScript_a

        _G.Bond = 0

        _Workspace.RuntimeItems.ChildAdded:Connect(function(p10)
            if p10.Name:find('Bond') and p10:FindFirstChild('Part') then
                p10.Destroying:Connect(function()
                    _G.Bond = _G.Bond + 1
                end)
            end
        end)
        task.spawn(function()
            while true do
                local _BondFarm = _PlayerGui:FindFirstChild('BondFarm')

                if _BondFarm and _BondFarm:FindFirstChild('mainFrame') and _BondFarm.mainFrame:FindFirstChild('bondCount') then
                    _BondFarm.mainFrame.bondCount.Text = 'Collected Bonds: ' .. tostring(_G.Bond)
                end

                task.wait(0.1)
            end
        end)
    end

    task.spawn(v12)

    local function v43()
        local _ = u8.LocalScript_b
        local _LocalPlayer = _Players.LocalPlayer

        _LocalPlayer.CameraMode = 'Classic'
        _LocalPlayer.CameraMaxZoomDistance = math.huge
        _LocalPlayer.CameraMinZoomDistance = 30

        local v14 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
        local _HumanoidRootPart = v14:WaitForChild('HumanoidRootPart')
        local _Humanoid = v14:WaitForChild('Humanoid')

        workspace.CurrentCamera.CameraSubject = _Humanoid
        _HumanoidRootPart.Anchored = true

        task.wait(0.2)

        _HumanoidRootPart.CFrame = CFrame.new(80, 3, -9000)

        repeat
            task.wait()
        until _Workspace.RuntimeItems:FindFirstChild('MaximGun')

        task.wait(0.2)

        local v17, v18, v19 = pairs(_Workspace.RuntimeItems:GetChildren())
        local v20

        v19, v20 = v17(v18, v19)

        if v19 ~= nil then
            if v20.Name == 'MaximGun' and v20:FindFirstChild('VehicleSeat') then
                v20.VehicleSeat.Disabled = false

                v20.VehicleSeat:SetAttribute('Disabled', false)
                v20.VehicleSeat:Sit(_Humanoid)
            end
        end

        task.wait(0.2)

        local v21, v22, v23 = pairs(_Workspace.RuntimeItems:GetChildren())
        local v24

        v23, v24 = v21(v22, v23)

        if v23 ~= nil then
            if v24.Name == 'MaximGun' and (v24:FindFirstChild('VehicleSeat') and (_HumanoidRootPart.Position - v24.VehicleSeat.Position).Magnitude < 400) then
                _HumanoidRootPart.CFrame = v24.VehicleSeat.CFrame
            end
        end

        task.wait(0.5)

        _HumanoidRootPart.Anchored = false

        repeat
            task.wait(0.1)
        until _Humanoid.Sit

        task.wait(0.3)

        _Humanoid.Sit = false

        task.wait(0.2)

        local v25, v26, v27 = pairs(_Workspace.RuntimeItems:GetChildren())

        while true do
            local v28

            v27, v28 = v25(v26, v27)

            if v27 == nil then
                break
            end
            if v28.Name == 'MaximGun' and (v28:FindFirstChild('VehicleSeat') and (_HumanoidRootPart.Position - v28.VehicleSeat.Position).Magnitude < 400) then
                _HumanoidRootPart.CFrame = v28.VehicleSeat.CFrame
            end
        end

        task.wait(0.2)

        if not _Humanoid.Sit then
        end

        task.wait(0.4)

        local v29 = _Workspace
        local v30, v31, v32 = pairs(v29:GetChildren())
        local v33

        v32, v33 = v30(v31, v32)

        if v32 ~= nil then
            if v33:IsA('Model') and v33:FindFirstChild('RequiredComponents') then
                local v34 = v33.RequiredComponents:FindFirstChild('Controls') and v33.RequiredComponents.Controls:FindFirstChild('ConductorSeat')

                if v34 then
                    v34 = v33.RequiredComponents.Controls.ConductorSeat:FindFirstChild('VehicleSeat')
                end
                if v34 then
                    local v35 = _TweenService:Create(_HumanoidRootPart, TweenInfo.new(15, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
                        CFrame = v34.CFrame * CFrame.new(0, 20, 0),
                    })

                    v35:Play()

                    if not _HumanoidRootPart:FindFirstChild('VelocityHandler') then
                        local _BodyVelocity = Instance.new('BodyVelocity', _HumanoidRootPart)

                        _BodyVelocity.Name = 'VelocityHandler'
                        _BodyVelocity.MaxForce = Vector3.new(100000, 100000, 100000)
                        _BodyVelocity.Velocity = Vector3.zero
                    end

                    v35.Completed:Wait()
                end
            end
        end

        task.wait(0.5)

        if not _Humanoid.Sit then
        end

        local v37 = _TweenService:Create(_HumanoidRootPart, TweenInfo.new(10, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {
            CFrame = CFrame.new(0.5, -78, -49429),
        })

        v37:Play()

        if not _HumanoidRootPart:FindFirstChild('VelocityHandler') then
            local _BodyVelocity2 = Instance.new('BodyVelocity', _HumanoidRootPart)

            _BodyVelocity2.Name = 'VelocityHandler'
            _BodyVelocity2.MaxForce = Vector3.new(100000, 100000, 100000)
            _BodyVelocity2.Velocity = Vector3.zero
        end

        repeat
            task.wait()
        until _Workspace.RuntimeItems:FindFirstChild('Bond')

        v37:Cancel()

        local v39, v40, v41 = pairs(_Workspace.RuntimeItems:GetChildren())

        while true do
            local v42

            v41, v42 = v39(v40, v41)

            if v41 == nil then
            end
            if v42.Name:find('Bond') and v42:FindFirstChild('Part') then
                while true do
                    if v42:FindFirstChild('Part') then
                        _HumanoidRootPart.CFrame = v42.Part.CFrame

                        _ReplicatedStorage.Shared.Network.RemotePromise.Remotes.C_ActivateObject:FireServer(v42)
                    end

                    task.wait(0.1)

                    if not v42:FindFirstChild('Part') then
                    end
                end
            end
        end

        task.wait(0.1)
    end

    task.spawn(v43)

    return u8.BondFarm_1, require
end
