
local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/liebertsx/Tora-Library/main/src/librarynew', true))()
local _Babft = v1:CreateWindow('Babft')
local u3 = false
local _LocalPlayer = game.Players.LocalPlayer
local u5 = 150
local u6 = nil
local u7 = false
local u8 = Vector3.new(-52, 80, 8299)
local u9 = Vector3.new(-57, -360, 9488)

local function u12(p10)
    local _HumanoidRootPart = p10:WaitForChild('HumanoidRootPart')

    if u6 then
        u6:Destroy()
    end

    u6 = Instance.new('BodyVelocity')
    u6.MaxForce = Vector3.new(100000, 100000, 100000)
    u6.Velocity = Vector3.zero
    u6.Parent = _HumanoidRootPart
end
local function u13()
    if u6 then
        u6:Destroy()

        u6 = nil
    end
end
local function u23(p14, p15)
    local _Character = _LocalPlayer.Character

    if not (_Character and _Character:FindFirstChild('HumanoidRootPart')) then
        return
    end

    local _HumanoidRootPart2 = _Character.HumanoidRootPart

    u12(_Character)

    local v18 = (p14.Position - _HumanoidRootPart2.Position).Magnitude / p15
    local v19 = math.max(math.floor(v18 / 0.05), 1)
    local _CFrame = _HumanoidRootPart2.CFrame

    for v21 = 1, v19 do
        if not u3 then
            break
        end

        local v22 = v21 / v19

        _HumanoidRootPart2.CFrame = _CFrame:Lerp(p14 + Vector3.new(0, 11, 0), v22)

        task.wait(0.05)
    end
end
local function u28()
    if not u7 then
        u7 = true

        task.spawn(function()
            while true do
                if not (u3 and u7) then
                    u7 = false

                    return
                end

                (_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):WaitForChild('HumanoidRootPart')

                for v24 = 1, 10 do
                    if not u3 then
                        break
                    end

                    local _BoatStages = workspace:FindFirstChild('BoatStages')

                    if _BoatStages then
                        local _NormalStages = _BoatStages:FindFirstChild('NormalStages')

                        if _NormalStages then
                            local v27 = _NormalStages:FindFirstChild('CaveStage' .. v24)

                            if v27 and v27:FindFirstChild('DarknessPart') then
                                u23(v27.DarknessPart.CFrame, u5)
                                task.wait(0.5)
                            elseif v24 == 10 then
                                u23(CFrame.new(u8), u5)
                                task.wait(1)
                            end
                        end
                    end
                end

                u23(CFrame.new(u9), u5 + 50)
                task.wait(0.5)
                u13()
                _LocalPlayer.CharacterAdded:Wait()
                task.wait(2)
            end
        end)
    end
end

_Babft:AddToggle({
    text = 'Start Auto Farm',
    flag = 'AutoFarmToggle',
    callback = function(p29)
        u3 = p29

        if p29 then
            u28()
        else
            u13()

            u7 = false
        end
    end,
})
_Babft:AddSlider({
    text = 'Flight Speed',
    min = 50,
    max = 500,
    value = 150,
    callback = function(p30)
        u5 = p30
    end,
})
_Babft:AddLabel({
    text = 'YouTube: R Scripter',
})
v1:Init()
