
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _VirtualInputManager = game:GetService('VirtualInputManager')
local _LocalPlayer = _Players.LocalPlayer
local _Character = _LocalPlayer.Character
local v6

if _Character then
    v6 = _Character:FindFirstChild('HumanoidRootPart')
else
    v6 = _Character
end

local u7 = _Character or _LocalPlayer.CharacterAdded:Wait()
local u8 = v6 or u7:WaitForChild('HumanoidRootPart')

_RunService.RenderStepped:Connect(function()
    if not (u7 and u7.Parent) then
        u7 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
        u8 = u7:WaitForChild('HumanoidRootPart')
    end

    local v9 = _Players
    local v10, v11, v12 = ipairs(v9:GetPlayers())
    local v13 = false

    while true do
        local v14

        v12, v14 = v10(v11, v12)

        if v12 == nil then
            break
        end
        if v14 ~= _LocalPlayer and v14.Character then
            local _Character2 = v14.Character
            local _HumanoidRootPart = _Character2:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart and (u8.Position - _HumanoidRootPart.Position).Magnitude <= 12.8 then
                local v17, v18, v19 = ipairs(_Character2:GetChildren())

                while true do
                    local v20

                    v19, v20 = v17(v18, v19)

                    if v19 == nil then
                        break
                    end
                    if v20:IsA('Tool') and v20:GetAttribute('Parry') then
                        v13 = true

                        break
                    end
                end

                if v13 then
                    break
                end
            end
        end
    end

    if v13 then
        _VirtualInputManager:SendMouseButtonEvent(0, 0, 1, true, game, 1)
        task.wait(0.5)
        _VirtualInputManager:SendMouseButtonEvent(0, 0, 1, false, game, 1)
    end
end)
