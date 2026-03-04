
local u1 = 0.2
local _LocalPlayer = game:GetService('Players').LocalPlayer
local u3 = false
local u4 = false
local u5 = nil
local _UserInputService = game:GetService('UserInputService')

local function u14()
    local _huge = math.huge
    local v8, v9, v10 = pairs(game.Players:GetPlayers())
    local v11 = nil

    while true do
        local v12

        v10, v12 = v8(v9, v10)

        if v10 == nil then
            break
        end
        if v12 ~= _LocalPlayer and v12.Character and v12.Character:FindFirstChild('HumanoidRootPart') then
            local _magnitude = (_LocalPlayer.Character.HumanoidRootPart.Position - v12.Character.HumanoidRootPart.Position).magnitude

            if _magnitude < _huge then
                v11 = v12
                _huge = _magnitude
            end
        end
    end

    return v11
end
local function u18()
    u4 = not u4

    if u4 then
        local u15 = u14()

        if u15 and _LocalPlayer.Character.Humanoid.PlatformStand == false then
            _LocalPlayer.Character.Humanoid.PlatformStand = true

            local _CFrame = _LocalPlayer.Character.HumanoidRootPart.CFrame

            spawn(function()
                repeat
                    task.wait()
                until _LocalPlayer.Character.Humanoid.PlatformStand == false

                u3 = false
                _LocalPlayer.Character.HumanoidRootPart.CFrame = u5 and CFrame.new(u5) or _CFrame
            end)

            u3 = true

            spawn(function()
                local v17 = 0

                while u3 do
                    v17 = v17 + 1

                    game:GetService('RunService').Stepped:wait()

                    if u3 then
                        _LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
                        _LocalPlayer.Character.HumanoidRootPart.CFrame = u15.Character.Head.CFrame * CFrame.new(0, 1, -0.5 + math.sin(0 + v17 * u1) * 0.5) * CFrame.Angles(0, math.rad(180), 0)
                        u5 = u15.Character.HumanoidRootPart.Position
                    end
                end
            end)
        end
    else
        _LocalPlayer.Character.Humanoid.PlatformStand = false
    end
end

_UserInputService.InputBegan:Connect(function(p19)
    if p19.KeyCode == Enum.KeyCode.Z and not _UserInputService:GetFocusedTextBox() then
        u18()
    end
end)
