
local _HairyBalls = getgenv().HairyBalls
local u2 = false

game:GetService('TweenService')

local _CoreGui = game:GetService('CoreGui')

game:GetService('ReplicatedStorage')
game:GetService('Lighting')
game:GetService('SoundService')

local _RunService = game:GetService('RunService')
local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer
local v7 = _LocalPlayer

_LocalPlayer.WaitForChild(v7, 'PlayerGui')

local _CurrentCamera = workspace.CurrentCamera

local function u19()
    local _huge = math.huge
    local v10 = _Players
    local v11, v12, v13 = ipairs(v10:GetPlayers())
    local v14 = nil

    while true do
        local v15

        v13, v15 = v11(v12, v13)

        if v13 == nil then
            break
        end
        if v15 ~= _LocalPlayer and v15.Character and v15.Character:FindFirstChild('HumanoidRootPart') then
            local v16, v17 = _CurrentCamera:WorldToViewportPoint(v15.Character.HumanoidRootPart.Position)

            if v17 then
                local _Magnitude = (Vector2.new(v16.X, v16.Y) - _CurrentCamera.ViewportSize / 2).Magnitude

                if _Magnitude < _huge then
                    v14 = v15
                    _huge = _Magnitude
                end
            end
        end
    end

    return v14
end

local _ScreenGui = Instance.new('ScreenGui')
local _ImageButton = Instance.new('ImageButton')

_ScreenGui.Parent = _CoreGui
_ScreenGui.ResetOnSpawn = false
_ImageButton.Parent = _ScreenGui
_ImageButton.Size = UDim2.new(0, 100, 0, 100)
_ImageButton.AnchorPoint = Vector2.new(0.5, 0.5)
_ImageButton.Position = UDim2.new(0.5, 0, 0.5, 0)
_ImageButton.BackgroundTransparency = 1
_ImageButton.Image = 'rbxassetid://103669584908598'
_ImageButton.Active = true
_ImageButton.Draggable = true

_ImageButton.MouseButton1Click:Connect(function()
    local _HairyBalls2 = getgenv().HairyBalls

    if _HairyBalls2.Camlock.Enabled or _HairyBalls2.Target.Enabled then
        if u2 then
            _HairyBalls2.Camlock.target = nil
            _HairyBalls2.Target.target = nil
            u2 = false

            return
        else
            local v23 = u19()

            if v23 then
                if _HairyBalls2.Camlock.Enabled then
                    _HairyBalls2.Camlock.target = v23
                end
                if _HairyBalls2.Target.Enabled then
                    _HairyBalls2.Target.target = v23
                end

                u2 = true
            end
        end
    else
        return
    end
end)
_RunService.Heartbeat:Connect(function()
    if _HairyBalls.Camlock.Enabled then
        local _target = _HairyBalls.Camlock.target
        local v25 = _target and _target.Character and _target.Character:FindFirstChild(_HairyBalls.Camlock.Hitpart)

        if v25 then
            local v26 = v25.Position + v25.Velocity * _HairyBalls.Camlock.Prediction
            local v27 = CFrame.new(_CurrentCamera.CFrame.Position, v26)

            _CurrentCamera.CFrame = _CurrentCamera.CFrame:Lerp(v27, _HairyBalls.Camlock.Smoothness, _HairyBalls.Camlock.Easing_Style, _HairyBalls.Camlock.Easing_Direction)
        end
    end
    if _HairyBalls.AA.Enabled then
        local _target2 = _HairyBalls.Target.target

        if _target2 and _target2.Character then
            local v29 = _target2.Character:FindFirstChild(_HairyBalls.AA.part)

            if v29 and v29.Velocity.Y > 25 then
                local _Character = _LocalPlayer.Character
                local v31 = _Character and _Character:FindFirstChildOfClass('Tool')

                if v31 then
                    task.wait(_HairyBalls.AA.delay)
                    v31:Activate()
                end
            end
        end
    end
end)

local _HairyBalls3 = getgenv().HairyBalls
local v33 = getrawmetatable(game)
local ___namecall = v33.__namecall

setreadonly(v33, false)

v33.__namecall = newcclosure(function(p35, ...)
    if getnamecallmethod() == 'FireServer' and _HairyBalls3.Target.Enabled then
        local _target3 = _HairyBalls3.Target.target
        local v37 = _target3 and _target3.Character and _target3.Character[_HairyBalls3.Target.Hitpart]

        if v37 then
            local v38 = {...}

            for v39 = 1, #v38 do
                if typeof(v38[v39]) == 'Vector3' then
                    v38[v39] = v37.Position + v37.Velocity * _HairyBalls3.Target.HorizontalPrediction + Vector3.new(0, _HairyBalls3.Target.VerticalPrediction, 0) + Vector3.new(0, _HairyBalls3.AA.jump_offset + _HairyBalls3.AA.fall_offset, 0)

                    break
                end
            end

            return ___namecall(p35, unpack(v38))
        end
    end

    return ___namecall(p35, ...)
end)

setreadonly(v33, true)
