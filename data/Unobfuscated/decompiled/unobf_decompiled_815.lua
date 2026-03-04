
local _Players = game:GetService('Players')

game:GetService('RunService')

local _LocalPlayer = _Players.LocalPlayer
local v3 = _LocalPlayer
local v4 = _LocalPlayer.GetMouse(v3)
local _CurrentCamera = workspace.CurrentCamera

getgenv().SilentAimEnabled = true

local u6 = nil
local u7 = CFrame.new(-119.64421099999998, -677.249939, 1139.98853)
local u8 = 350

local function u11(p9)
    local v10 = p9.Character and p9.Character:FindFirstChild('HumanoidRootPart')

    if v10 then
        v10 = p9.Character.HumanoidRootPart:FindFirstChild('TeammateLabel')
    end

    return v10
end
local function u12()
    if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
        return (_LocalPlayer.Character.HumanoidRootPart.Position - u7.Position).Magnitude < u8
    else
        return false
    end
end
local function u19(p13)
    if not (p13 and p13.Character and p13.Character:FindFirstChild('Head')) then
        return false
    end

    local _Head = p13.Character.Head
    local _Position = _CurrentCamera.CFrame.Position
    local v16 = (_Head.Position - _Position).Unit * 1000
    local v17 = Ray.new(_Position, v16)
    local v18, _ = workspace:FindPartOnRayWithIgnoreList(v17, {
        _LocalPlayer.Character,
    }, false, true)

    if v18 then
        v18 = v18:IsDescendantOf(p13.Character)
    end

    return v18
end
local function u28()
    local _huge = math.huge
    local v21 = _Players
    local v22, v23, v24 = pairs(v21:GetPlayers())
    local v25 = nil

    while true do
        local v26

        v24, v26 = v22(v23, v24)

        if v24 == nil then
            break
        end
        if v26 ~= _LocalPlayer and v26.Character and (v26.Character:FindFirstChild('Head') and (v26.Character:FindFirstChildOfClass('Humanoid').Health > 0 and not u11(v26))) then
            local _Magnitude = (v26.Character.Head.Position - _CurrentCamera.CFrame.Position).Magnitude

            if _Magnitude < _huge then
                if u19(v26) then
                    v25 = v26
                    _huge = _Magnitude
                end
            end
        end
    end

    return v25
end

v4.Button1Down:Connect(function()
    if getgenv().SilentAimEnabled and not u12() then
        local v29 = u28()

        if v29 and v29.Character and v29.Character:FindFirstChild('Head') then
            local _Head2 = v29.Character.Head

            u6 = _CurrentCamera.CFrame
            _CurrentCamera.CFrame = CFrame.new(_CurrentCamera.CFrame.Position, _Head2.Position)
        end
    end
end)
v4.Button1Up:Connect(function()
    if getgenv().SilentAimEnabled and u6 then
        _CurrentCamera.CFrame = u6
    end
end)
