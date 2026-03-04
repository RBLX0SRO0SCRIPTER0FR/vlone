
local _TweenService = game:GetService('TweenService')
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')
local _LocalPlayer = _Players.LocalPlayer
local v6 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local _HumanoidRootPart = v6:WaitForChild('HumanoidRootPart')
local _Humanoid = v6:WaitForChild('Humanoid')
local v9 = 1500
local v10 = v9 / 1500
local _Position = _HumanoidRootPart.Position

while not (workspace:FindFirstChild('RuntimeItems') and workspace.RuntimeItems:FindFirstChild('Cannon')) do
    _Position = _Position + Vector3.new(0, 0, -v9)

    local v12 = _TweenService:Create(_HumanoidRootPart, TweenInfo.new(v10, Enum.EasingStyle.Linear), {
        CFrame = CFrame.new(_Position),
    })

    v12:Play()
    v12.Completed:Wait()
    task.wait(0.05)
end

local _RuntimeItems = workspace:WaitForChild('RuntimeItems')

while true do
    task.wait(0.1)

    local _Cannon = _RuntimeItems:FindFirstChild('Cannon')

    if _Cannon then
        _Cannon = _Cannon:FindFirstChildWhichIsA('VehicleSeat')
    end
    if _Cannon then
        repeat
            _Cannon:Sit(_Humanoid)
            task.wait(0.1)
        until _Humanoid.Sit == true and _Humanoid.SeatPart == _Cannon

        local _SeatWeld = _Cannon:FindFirstChild('SeatWeld')

        if _SeatWeld then
            _SeatWeld:Destroy()
        end

        local _Weld = Instance.new('Weld')

        _Weld.Name = 'SeatWeld'
        _Weld.Part0 = _Cannon
        _Weld.Part1 = _HumanoidRootPart
        _Weld.C0 = _Cannon.CFrame:ToObjectSpace(_HumanoidRootPart.CFrame)
        _Weld.C1 = CFrame.new()
        _Weld.Parent = _Cannon

        local u17 = 100
        local u18 = false
        local u19 = nil
        local u20 = nil
        local u21 = nil

        local function u26()
            if not _LocalPlayer.Character then
                return nil
            end

            local v22, v23, v24 = ipairs(workspace:GetDescendants())

            while true do
                local v25

                v24, v25 = v22(v23, v24)

                if v24 == nil then
                    break
                end
                if v25:IsA('VehicleSeat') and (v25.Occupant and v25.Occupant.Parent == _LocalPlayer.Character) then
                    return v25
                end
            end
        end

        _Cannon:GetPropertyChangedSignal('Occupant'):Connect(function()
            if _Cannon.Occupant == nil then
                if u20 then
                    u20:Destroy()
                end
                if u21 then
                    u21:Destroy()
                end

                u21 = nil
                u20 = nil
                u18 = false
            end
        end)
        _RunService.Heartbeat:Connect(function()
            if _Cannon.Occupant == _Humanoid then
                if not u18 then
                    u18 = true
                    u19 = u26()

                    if u19 then
                        u20 = Instance.new('BodyVelocity')
                        u20.MaxForce = Vector3.new(1000000000, 1000000000, 1000000000)
                        u20.Velocity = Vector3.zero
                        u20.Parent = u19
                        u21 = Instance.new('BodyGyro')
                        u21.MaxTorque = Vector3.new(1000000000, 1000000000, 1000000000)
                        u21.P = 10000
                        u21.Parent = u19
                    end
                end

                local _CurrentCamera = workspace.CurrentCamera
                local v28 = Vector3.new(0, 0, 0)
                local _MoveDirection = _Humanoid.MoveDirection

                if _MoveDirection.Magnitude > 0 then
                    v28 = _CurrentCamera.CFrame:VectorToWorldSpace(_MoveDirection) * u17
                end
                if _UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                    v28 = v28 + _CurrentCamera.CFrame.UpVector * u17
                elseif _UserInputService:IsKeyDown(Enum.KeyCode.LeftShift) then
                    v28 = v28 - _CurrentCamera.CFrame.UpVector * u17
                end

                u20.Velocity = v28
            end
        end)

        return
    end
end
