
local _Main = loadstring(game:HttpGet('https://raw.githubusercontent.com/bloodball/-back-ups-for-libs/main/lime'))():Window('Main')

_Main:Button('Auto Parry', function()
    local _RunService = game:GetService('RunService')
    local _Players = game:GetService('Players')
    local _Workspace = game:GetService('Workspace')
    local _VirtualInputManager = game:GetService('VirtualInputManager')
    local _Balls = _Workspace:WaitForChild('Balls')
    local _LocalPlayer = _Players.LocalPlayer
    local u8 = true

    local function u17(p9, p10)
        local _Character = p10.Character
        local v12 = _Character and _Character:FindFirstChild('HumanoidRootPart')

        if not v12 then
            return math.huge
        end

        local v13 = p9.Position - v12.Position
        local v14 = p9.Velocity - v12.Velocity
        local v15 = p9.Size.Magnitude / 1
        local _Magnitude = v13.Magnitude

        return (math.sqrt(v15 * v15 + _Magnitude * _Magnitude) - v15) / v14.Magnitude
    end
    local function u18()
        if u8 then
            u8 = false

            _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
            _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
            task.delay(0.1, function()
                u8 = true
            end)
        end
    end
    local function u24(p19, p20)
        local v21 = u17(p19, p20)
        local _realBall = p19:GetAttribute('realBall')
        local _target = p19:GetAttribute('target')

        if v21 and (_realBall and (_target and (v21 <= math.max(0.4, 0.6 - p19.Velocity.Magnitude * 0.03) and (_realBall and _target == p20.Name)))) then
            u18()
        end
    end
    local function v30()
        if _LocalPlayer and _LocalPlayer.Character then
            local v25 = _Balls
            local v26, v27, v28 = ipairs(v25:GetChildren())

            while true do
                local v29

                v28, v29 = v26(v27, v28)

                if v28 == nil then
                    break
                end
                if v29:IsA('BasePart') then
                    u24(v29, _LocalPlayer)
                end
            end
        end
    end

    _RunService.Heartbeat:Connect(v30)
    print('Printed')
end)
_Main:Button('Manual Spam', function()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/DenDenZYT/DenDenZ-s-Open-Source-Collection/main/Manual%20Spam'))()
    print('Printed')
end)
