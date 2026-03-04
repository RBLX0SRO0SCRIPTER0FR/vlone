
repeat
    task.wait()
until game:IsLoaded()

loadstring(game:HttpGet('https://raw.githubusercontent.com/Pixeluted/adoniscries/main/Source.lua', true))()

local _Workspace = game:GetService('Workspace')
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')

game:GetService('Stats')

local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = _Workspace.CurrentCamera
local u6 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local u7 = nil
local u8 = nil
local u9 = nil
local u10 = nil
local u11 = nil
local u12 = nil
local _ = nil
local _ = Vector3.new()

local function u13()
    while Silent.Settings.AutoShoot do
        if u11 and (u7 and u9) then
            u11:Activate()
        else
            task.wait(0.2)
        end

        task.wait()
    end
end
local function u19(p14, p15)
    local v16 = Vector3.new(0, -1, 0) * 1000
    local v17 = RaycastParams.new()

    v17.FilterDescendantsInstances = {_Workspace}
    v17.FilterType = Enum.RaycastFilterType.Blacklist

    local v18 = _Workspace:Raycast(p14, v16, v17)

    if v18 and p14.Y - v18.Position.Y < math.huge then
        return p14 + Vector3.new(p15.X, math.max(p15.Y * 0.75, 2), p15.Z)
    else
        return p14 + p15
    end
end
local function u23(p20, p21)
    local v22

    if Silent.Settings.AntiGroundShots then
        v22 = u19(p20, p21)
    else
        v22 = p20 + p21
    end

    return v22
end
local function u27()
    if u11 and (Silent.Settings.BulletTp and (u7 and u9)) then
        local _HumanoidRootPart = u6:FindFirstChild('HumanoidRootPart')
        local v25 = u9

        if _HumanoidRootPart and v25 then
            local v26 = _HumanoidRootPart.CFrame:PointToObjectSpace(v25.Position)

            u11.GripPos = Vector3.new(-v26.Z, 0, v26.X)
        end
    elseif u11 and u12 then
        u11.GripPos = u12
    end
end

_RunService.RenderStepped:Connect(function()
    u27()
end)

local function u30()
    u11 = nil
    u12 = nil

    u6.ChildAdded:Connect(function(p28)
        if p28:IsA('Tool') then
            u11 = p28
            u12 = nil
        end
    end)
    u6.ChildRemoved:Connect(function(p29)
        if p29 == u11 then
            u11 = nil
            u12 = nil
        end
    end)
    task.spawn(u13)
end

u30()
_LocalPlayer.CharacterAdded:Connect(function(p31)
    u6 = p31

    u30()
end)

local function u34()
    if Silent.Settings.Prediction.AutoPred then
        local v32 = game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValueString()
        local v33 = tonumber((v32:match('%d+')))

        if v33 then
            if v33 > 310 then
                Silent.Settings.Prediction.Value = 0.1678
            elseif v33 > 260 then
                Silent.Settings.Prediction.Value = 0.1651
            elseif v33 > 210 then
                Silent.Settings.Prediction.Value = 0.16942
            elseif v33 > 200 then
                Silent.Settings.Prediction.Value = 0.19284
            elseif v33 > 180 then
                Silent.Settings.Prediction.Value = 0.192311
            elseif v33 > 170 then
                Silent.Settings.Prediction.Value = 0.1626
            elseif v33 > 150 then
                Silent.Settings.Prediction.Value = 0.1223333
            elseif v33 > 140 then
                Silent.Settings.Prediction.Value = 0.156692
            elseif v33 > 130 then
                Silent.Settings.Prediction.Value = 0.143765
            elseif v33 > 120 then
                Silent.Settings.Prediction.Value = 0.1455
            elseif v33 > 110 then
                Silent.Settings.Prediction.Value = 0.13334
            elseif v33 > 100 then
                Silent.Settings.Prediction.Value = 0.1357
            elseif v33 > 90 then
                Silent.Settings.Prediction.Value = 0.1318
            elseif v33 > 80 then
                Silent.Settings.Prediction.Value = 0.12951
            elseif v33 > 70 then
                Silent.Settings.Prediction.Value = 0.12731
            elseif v33 > 60 then
                Silent.Settings.Prediction.Value = 0.127668
            elseif v33 > 50 then
                Silent.Settings.Prediction.Value = 0.1247
            elseif v33 > 40 then
                Silent.Settings.Prediction.Value = 0.119
            elseif v33 > 30 then
                Silent.Settings.Prediction.Value = 0.12588
            else
                Silent.Settings.Prediction.Value = 0.12588
            end
        end
    end
end

task.spawn(function()
    while true do
        u34()
        task.wait(0.1)
    end
end)

local _Circle = Drawing.new('Circle')

_Circle.Visible = Silent.Settings.Circle.Visible
_Circle.Transparency = Silent.Settings.Circle.Transparency
_Circle.Thickness = Silent.Settings.Circle.Thickness
_Circle.NumSides = Silent.Settings.Circle.NumSides
_Circle.Radius = Silent.Settings.Circle.Radius
_Circle.Filled = Silent.Settings.Circle.Filled

local function v37()
    local v36 = 0

    while true do
        for _ = 0, 1, 0.01 do
            v36 = (v36 + 0.01) % 1
            _Circle.Color = Color3.fromHSV(v36, 1, 1)

            task.wait(0.01)
        end
    end
end

task.spawn(v37)
_RunService.RenderStepped:Connect(function()
    _Circle.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)

    u27()
end)

local function u42(p38)
    local _Position = _CurrentCamera.CFrame.Position
    local v40 = (p38.Position - _Position).Unit * (p38.Position - _Position).Magnitude
    local v41 = RaycastParams.new()

    v41.FilterDescendantsInstances = {
        _LocalPlayer.Character,
        p38.Parent,
    }
    v41.FilterType = Enum.RaycastFilterType.Blacklist

    return _Workspace:Raycast(_Position, v40, v41) ~= nil
end
local function u44(p43)
    return _CurrentCamera.CFrame.LookVector:Dot((p43.Position - _CurrentCamera.CFrame.Position).Unit) > 0
end
local function u46(p45)
    return _LocalPlayer:IsFriendsWith(p45.UserId)
end
local function u57()
    local _huge = math.huge
    local v48 = _Players
    local v49, v50, v51 = ipairs(v48:GetPlayers())
    local v52 = nil

    while true do
        local v53

        v51, v53 = v49(v50, v51)

        if v51 == nil then
            break
        end
        if v53 ~= _LocalPlayer and (v53.Character and not (Silent.Settings.FriendCheck and u46(v53))) then
            local v54 = v53.Character:FindFirstChild(Silent.Settings.AimPart)

            if v54 and v54:IsA('BasePart') then
                local v55 = _CurrentCamera:WorldToViewportPoint(v54.Position)
                local _Magnitude = (Vector2.new(v55.X, v55.Y) - Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)).Magnitude

                if _Magnitude <= _Circle.Radius and (_Magnitude < _huge and u44(v54)) then
                    if Silent.Settings.WallCheck then
                        if not u42(v54) then
                            v52 = v53
                            _huge = _Magnitude
                        end
                    else
                        v52 = v53
                        _huge = _Magnitude
                    end
                end
            end
        end
    end

    return v52
end

_RunService.RenderStepped:Connect(function()
    u7 = u57()

    if u7 and u7.Character and u7.Character:FindFirstChild(Silent.Settings.AimPart) then
        u8 = u7.Character
        u9 = u8:FindFirstChild(Silent.Settings.AimPart)

        if Silent.Settings.RainbowTarget then
            if not u10 or u10 ~= u7 then
                local v58 = u10 and u10.Character and u10.Character:FindFirstChild('Highlight')

                if v58 then
                    v58:Destroy()
                end

                u10 = u7

                local _Highlight = Instance.new('Highlight', u7.Character)

                _Highlight.FillColor = Color3.new(1, 0, 0)
                _Highlight.OutlineColor = Color3.new(1, 1, 1)
                _Highlight.OutlineTransparency = 0.5
                _Highlight.FillTransparency = 0.5
                _Highlight.Adornee = u7.Character
            end
        elseif u10 and u10 ~= u7 then
            local _Highlight2 = u10.Character:FindFirstChild('Highlight')

            if _Highlight2 then
                _Highlight2:Destroy()
            end

            u10 = nil
        end
    elseif u10 then
        local _Highlight3 = u10.Character:FindFirstChild('Highlight')

        if _Highlight3 then
            _Highlight3:Destroy()
        end

        u10 = nil
    end

    _Circle.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 2)
end)

local v62 = getrawmetatable(game)
local ___namecall = v62.__namecall

setreadonly(v62, false)
math.randomseed(os.time())

v62.__namecall = newcclosure(function(...)
    local v64 = {...}

    if not Silent.Settings.Toggled or (getnamecallmethod() ~= 'FireServer' or not (u7 and u9)) then
        return ___namecall(...)
    end

    local v65 = u9.Velocity * Silent.Settings.Prediction.Value
    local v66 = Vector3.new(0, Silent.Settings.Prediction.JumpOffset, 0)
    local v67 = math.random(100) <= Silent.Settings.HitChance
    local v68, v69, v70 = ipairs(v64)

    while true do
        local v71

        v70, v71 = v68(v69, v70)

        if v70 == nil then
            break
        end
        if typeof(v71) ~= 'Vector3' then
            if typeof(v71) == 'table' then
                local v72, v73, v74 = pairs(v71)

                while true do
                    local v75

                    v74, v75 = v72(v73, v74)

                    if v74 == nil then
                        break
                    end
                    if typeof(v75) == 'Vector3' and v67 then
                        local v76 = u23(u9.Position, v65)

                        if Silent.Settings.Prediction.Toggled then
                            v71[v74] = v76 + v66
                        else
                            v71[v74] = u9.Position + v66
                        end
                    end
                end
            end
        elseif v67 then
            local v77 = u23(u9.Position, v65)

            if Silent.Settings.Prediction.Toggled then
                v64[v70] = v77 + v66
            else
                v64[v70] = u9.Position + v66
            end
        end
    end

    return ___namecall(unpack(v64))
end)

task.spawn(function()
    while true do
        while Silent.Settings.Prediction.AutoPred do
            u34()
            task.wait(0.1)
        end

        task.wait(1)
    end
end)

local u78 = nil
local u79 = nil

game:GetService('RunService').RenderStepped:Connect(function(p80)
    if Silent.Settings.Resolve and (Silent.Settings.Resolve.Enabled and (u7 and (u7.Character and u9))) then
        if not u78 then
            u78 = u9.Position
        end

        u79 = (u9.Position - u78) / p80
        u78 = u9.Position
    else
        u78 = nil
    end
end)
