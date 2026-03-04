
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _LocalPlayer = _Players.LocalPlayer
local _CurrentCamera = workspace.CurrentCamera
local u5 = {
    Enabled = false,
    TeamCheck = false,
    WallCheck = false,
    UseRandomPart = false,
    BodyParts = {
        'Head',
    },
    Prediction = {
        Enabled = false,
        Amount = 0.145,
    },
    Fov = 1000,
    FovSettings = {
        Visible = false,
        Color = Color3.new(1, 0, 0),
        Thickness = 2,
        Filled = false,
    },
}
local _Circle = Drawing.new('Circle')

_Circle.Visible = u5.FovSettings.Visible
_Circle.Radius = u5.Fov
_Circle.Color = u5.FovSettings.Color
_Circle.Thickness = u5.FovSettings.Thickness
_Circle.Filled = u5.FovSettings.Filled
_Circle.Position = _CurrentCamera.ViewportSize / 2

local function u43()
    local _Fov = u5.Fov
    local v8 = _CurrentCamera.ViewportSize / 2
    local v9 = _Players
    local v10, v11, v12 = pairs(v9:GetPlayers())
    local v13 = nil

    while true do
        local v14

        v12, v14 = v10(v11, v12)

        if v12 == nil then
            return v13
        end
        if (not u5.TeamCheck or v14.Team ~= _LocalPlayer.Team) and (v14 ~= _LocalPlayer and (v14.Character and (v14:FindFirstChild('NRPBS') and v14.NRPBS.Health.Value > 0))) then
            local _BodyParts = u5.BodyParts

            if u5.UseRandomPart then
                local v16, v17, v18 = ipairs(u5.BodyParts)
                local v19 = {}

                while true do
                    local v20

                    v18, v20 = v16(v17, v18)

                    if v18 == nil then
                        break
                    end

                    local v21 = v14.Character:FindFirstChild(v20)

                    if v21 then
                        local v22 = _CurrentCamera:WorldToViewportPoint(v21.Position)

                        if v22.Z > 0 then
                            v19[v20] = (Vector2.new(v22.X, v22.Y) - v8).Magnitude
                        end
                    end
                end

                local _huge = math.huge
                local v24, v25, v26 = pairs(v19)

                while true do
                    local v27

                    v26, v27 = v24(v25, v26)

                    if v26 == nil then
                        break
                    end
                    if v27 < _huge then
                        _huge = v27
                    end
                end

                local v28, v29, v30 = pairs(v19)
                local v31 = {}

                while true do
                    local v32

                    v30, v32 = v28(v29, v30)

                    if v30 == nil then
                        break
                    end
                    if v32 <= _huge * 1.25 then
                        table.insert(v31, v30)
                    end
                end

                if #v31 == 0 then
                    v31 = u5.BodyParts
                end

                _BodyParts = {
                    v31[math.random(#v31)],
                }
            end

            local v33, v34, v35 = ipairs(_BodyParts)

            while true do
                local v36

                v35, v36 = v33(v34, v35)

                if v35 == nil then
                    break
                end

                local v37 = v14.Character:FindFirstChild(v36)

                if not v37 then
                    break
                end

                local _Position = v37.Position

                if u5.Prediction.Enabled then
                    local _HumanoidRootPart = v14.Character:FindFirstChild('HumanoidRootPart')

                    if _HumanoidRootPart then
                        _Position = _Position + _HumanoidRootPart.Velocity * u5.Prediction.Amount
                    end
                end

                local v40 = _CurrentCamera:WorldToViewportPoint(_Position)

                if v40.Z < 0 then
                    break
                end
                if u5.WallCheck then
                    local v41 = RaycastParams.new()

                    v41.FilterType = Enum.RaycastFilterType.Blacklist
                    v41.FilterDescendantsInstances = {
                        _LocalPlayer.Character,
                        v14.Character,
                    }

                    if workspace:Raycast(_CurrentCamera.CFrame.Position, _Position - _CurrentCamera.CFrame.Position, v41) then
                        break
                    end
                end

                local _Magnitude = (Vector2.new(v40.X, v40.Y) - v8).Magnitude

                if _Magnitude < _Fov then
                    v13 = _Position
                    _Fov = _Magnitude
                end
            end
        end
    end
end

local u44 = nil

if not pcall(function()
    u44 = hookmetamethod(game, '__index', newcclosure(function(p45, p46)
        local v47 = u5.Enabled and (p45 == _CurrentCamera and (p46 == 'CoordinateFrame' and (string.match(debug.info(3, 's'), 'Client.Functions.Weapons') and debug.info(debug.info(3, 'f'), 'n') ~= 'RotCamera'))) and u43()

        if v47 then
            return CFrame.new(_CurrentCamera.CFrame.Position, v47)
        else
            return u44(p45, p46)
        end
    end))
end) then
    pcall(function()
        game:GetService('StarterGui'):SetCore('SendNotification', {
            Title = 'Error',
            Text = "Failed to hook '__index'. Your executor might not support this.",
            Duration = 8,
        })
    end)
end

_RunService.RenderStepped:Connect(function()
    _Circle.Visible = u5.FovSettings.Visible
    _Circle.Radius = u5.Fov
    _Circle.Position = _CurrentCamera.ViewportSize / 2
    _Circle.Color = u5.FovSettings.Color
    _Circle.Thickness = u5.FovSettings.Thickness
    _Circle.Filled = u5.FovSettings.Filled
end)
print('Silent Aim - Arsenal')

return u5
