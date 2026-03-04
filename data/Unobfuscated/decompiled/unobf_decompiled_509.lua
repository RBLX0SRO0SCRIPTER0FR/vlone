
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local _UserInputService = game:GetService('UserInputService')
local _CurrentCamera = workspace.CurrentCamera
local _RunService = game:GetService('RunService')
local u6 = false
local u7 = nil
local u8 = nil
local u9 = nil

local function u11(p10)
    if p10 == u7 then
        u7 = nil

        if u8 then
            u8:Disconnect()

            u8 = nil
        end
    end
end
local function u21()
    local _huge = math.huge
    local v13 = _Players
    local v14, v15, v16 = ipairs(v13:GetPlayers())
    local v17 = nil

    while true do
        local v18

        v16, v18 = v14(v15, v16)

        if v16 == nil then
            break
        end
        if v18 ~= _LocalPlayer and v18.Character and (v18.Character:FindFirstChild('HumanoidRootPart') and (v18.Character:FindFirstChild('Humanoid') and v18.Character.Humanoid.Health > 0)) then
            local v19 = _CurrentCamera:WorldToScreenPoint(v18.Character.HumanoidRootPart.Position)

            if v19.Z > 0 and (v19.X >= 0 and (v19.X <= _CurrentCamera.ViewportSize.X and (v19.Y >= 0 and v19.Y <= _CurrentCamera.ViewportSize.Y))) then
                local _magnitude = (_UserInputService:GetMouseLocation() - Vector2.new(v19.X, v19.Y)).magnitude

                if _magnitude < _huge then
                    v17 = v18
                    _huge = _magnitude
                end
            end
        end
    end

    return v17
end
local function u31()
    if u7 and u7.Character and u7.Character:FindFirstChild('HumanoidRootPart') then
        local _Position = u7.Character.HumanoidRootPart.Position
        local v23 = _CurrentCamera:WorldToScreenPoint(_Position)

        if v23.Z > 0 and (v23.X >= 0 and (v23.X <= _CurrentCamera.ViewportSize.X and (v23.Y >= 0 and v23.Y <= _CurrentCamera.ViewportSize.Y))) then
            local v24 = _UserInputService:GetMouseLocation()
            local v25 = v23.X - v24.X
            local v26 = v23.Y - v24.Y
            local v27 = (_CurrentCamera.CFrame.Position - _Position).magnitude / 8
            local v28 = 0.8
            local v29 = v25 * v28
            local v30 = v26 * v28 + v27 * v28

            mousemoverel(v29, v30)
        end
    end
end
local function v33(p32)
    if p32.KeyCode == Enum.KeyCode.Q then
        u6 = not u6

        if u6 then
            delay(0.1, function()
                u7 = u21()

                if u7 and u7.Character and u7.Character:FindFirstChild('Humanoid') then
                    if u9 then
                        u9:Disconnect()
                    end

                    u9 = u7.Character.Humanoid.Died:Connect(function()
                        u11(u7)
                    end)
                end
                if not u8 then
                    u8 = _RunService.Heartbeat:Connect(function()
                        if u6 and (u7 and u7 ~= _LocalPlayer) then
                            u31()
                        end
                    end)
                end
            end)
        else
            u7 = nil

            if u8 then
                u8:Disconnect()

                u8 = nil
            end
            if u9 then
                u9:Disconnect()

                u9 = nil
            end
        end
    end
end
local function v34()
    if _UserInputService.MouseBehavior == Enum.MouseBehavior.LockCenter then
        if u8 then
            u8:Disconnect()

            u8 = nil
        end
    elseif u6 and (u7 and not u8) then
        u8 = _RunService.Heartbeat:Connect(function()
            if u6 and (u7 and u7 ~= _LocalPlayer) then
                u31()
            end
        end)
    end
end

_UserInputService.InputBegan:Connect(v33)
_UserInputService.MouseBehaviorChanged:Connect(v34)
