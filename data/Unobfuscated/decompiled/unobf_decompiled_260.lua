
loadstring(game:HttpGet('https://sirius.menu/rayfield'))():CreateWindow({
    Name = 'Dollar Hub Auto bonds',
    LoadingTitle = 'Dollar Hub made with love \u{2764}',
    LoadingSubtitle = 'BONDS DEAD RAILS',
    ConfigurationSaving = {
        Enabled = true,
        FolderName = 'NovaZHub',
        FileName = 'AutoFarmBonde',
    },
    Discord = {
        Enabled = true,
        Invite = 'guwwnSRn53',
        RememberJoins = true,
    },
    KeySystem = false,
}):CreateTab('Main', 4483362458):CreateToggle({
    Name = 'Auto Farm',
    CurrentValue = false,
    Flag = 'AutoFarmBonde',
    Callback = function(p1)
        getgenv().autoFarmBond = p1
        getgenv().CollectBond = p1
    end,
})

local _Players = game:GetService('Players')
local _Workspace = game:GetService('Workspace')
local _TweenService = game:GetService('TweenService')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _RunService = game:GetService('RunService')
local _EndDecision = _ReplicatedStorage:WaitForChild('Remotes'):WaitForChild('EndDecision')
local _LocalPlayer = _Players.LocalPlayer
local u9 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local v10 = u9
local u11 = u9.WaitForChild(v10, 'HumanoidRootPart')
local u12 = false
local u13 = 1000
local u14 = 1
local u15 = 0.01
local u16 = 0
local u17 = CFrame.new(350.5, 50.89, -9100.78)
local u18 = 200
local u19 = {
    CFrame.new(-475.66, 200.77, 21969.36),
    CFrame.new(-319.9, 200.77, 14036.94),
    CFrame.new(-15.96, 200.77, 6099.45),
    CFrame.new(-615.17, 200.77, -1836.15),
    CFrame.new(249.76, 200.77, -9067.68),
    CFrame.new(-138.72, 200.77, -17713.91),
    CFrame.new(249.76, 200.77, -9067.68),
    CFrame.new(228.52, 200.77, 5163.45),
    CFrame.new(-860.02, 200.77, -27428.81),
    CFrame.new(10.24, 200.77, -33604.3),
    CFrame.new(-322.95, 200.77, -41545.23),
    CFrame.new(-384.79, 40, -48746.83),
    CFrame.new(-379.98, 3, -49471.26),
    CFrame.new(-380.45, -23, -49332.89),
}

local function u21(p20)
    u11.Anchored = true
    u11.CFrame = p20

    task.wait(3)

    u11.Anchored = false
end
local function u27(p22)
    local u23 = (u11.Position - p22.Position).Magnitude / u13
    local u24 = _TweenService:Create(u11, TweenInfo.new(u23, Enum.EasingStyle.Linear), {CFrame = p22})
    local v25, v26 = pcall(function()
        u24:Play()
        task.wait(u23)
    end)

    if not v25 then
        warn('Tween error:', v26)
    end
end
local function u33()
    local _RuntimeItems = _Workspace:FindFirstChild('RuntimeItems')

    if not _RuntimeItems then
        return nil
    end

    local v29, v30, v31 = ipairs(_RuntimeItems:GetChildren())

    while true do
        local v32

        v31, v32 = v29(v30, v31)

        if v31 == nil then
            break
        end
        if v32:IsA('Model') and (v32.Name == 'MaximGun' and (v32:GetPivot().Position - u17.Position).Magnitude <= u18) then
            return v32
        end
    end

    return nil
end
local function u35()
    local v34 = u33()

    if v34 then
        v34 = v34:FindFirstChild('VehicleSeat')
    end
    if not (v34 and v34:IsA('VehicleSeat')) then
        return false
    end
    if v34.Disabled then
        v34.Disabled = false
    end

    u21(v34.CFrame)

    return true
end
local function u37()
    local _Humanoid = u9:FindFirstChildOfClass('Humanoid')

    if _Humanoid then
        _Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end
local function u39()
    local v38 = u11.Position + Vector3.new(0, 5, 0)

    u11.Anchored = true
    u11.CFrame = CFrame.new(v38)

    task.wait(1)

    u11.Anchored = false
end
local function u46()
    local _RuntimeItems2 = _Workspace:FindFirstChild('RuntimeItems')

    if _RuntimeItems2 then
        local v41, v42, v43 = ipairs(_RuntimeItems2:GetChildren())

        while true do
            local v44

            v43, v44 = v41(v42, v43)

            if v43 == nil then
                break
            end
            if v44:IsA('Model') and v44.Name == 'Bond' then
                local _Position = v44:GetPivot().Position

                if (u11.Position - _Position).Magnitude <= 100000 then
                    u27(CFrame.new(_Position + Vector3.new(0, 4, 0)))

                    return true
                end
            end
        end
    end

    return false
end
local function u47()
    u21(u17)

    if u35() then
        task.wait(0.6)
        u37()
        u39()
        task.wait(0.5)
        u35()
        task.wait(0.1)
    end
end
local function u49()
    getgenv().autoFarmBond = false
    getgenv().CollectBond = false
    u12 = false

    local _Humanoid2 = u9:FindFirstChildOfClass('Humanoid')

    if _Humanoid2 then
        _Humanoid2:ChangeState(Enum.HumanoidStateType.Jumping)
    end
end
local function u51()
    if u14 <= #u19 then
        local v50 = u19[u14]

        if not u46() then
            u21(v50)

            u14 = u14 + 1
        end
    else
        u49()

        return
    end
end

_RunService.Heartbeat:Connect(function()
    if getgenv().CollectBond and u15 <= tick() - u16 then
        u16 = tick()

        local v52 = _Workspace
        local v53, v54, v55 = ipairs(v52:GetDescendants())

        while true do
            local v56

            v55, v56 = v53(v54, v55)

            if v55 == nil then
                break
            end
            if v56:IsA('Model') and v56.Name == 'Bond' then
                local u57 = {v56}

                pcall(function()
                    _ReplicatedStorage:WaitForChild('Shared'):WaitForChild('Network'):WaitForChild('RemotePromise'):WaitForChild('Remotes'):WaitForChild('C_ActivateObject'):FireServer(unpack(u57))
                end)
            end
        end
    end
end)
task.spawn(function()
    while task.wait(0.3) do
        if getgenv().autoFarmBond and not u12 then
            u47()

            u12 = true
        elseif getgenv().autoFarmBond and u12 then
            u51()
        end
    end
end)
task.spawn(function()
    while task.wait(0.5) do
        if getgenv().autoFarmBond then
            pcall(function()
                _EndDecision:FireServer(false)
            end)
        end
    end
end)
