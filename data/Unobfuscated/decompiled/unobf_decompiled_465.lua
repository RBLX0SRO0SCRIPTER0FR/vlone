
local u1 = {
    Enabled = true,
    AimKey = Enum.KeyCode.E,
    Prediction = 0.12,
    predictionEnabled = false,
    TargetPart = 'HumanoidRootPart',
    WallCheck = true,
    FOV = {
        Radius = 150,
        Visible = true,
        Color = Color3.fromRGB(230, 230, 250),
        Thickness = 1.6,
        Transparency = 0.5,
        NumSides = 60,
    },
    Sensitivity = 1,
    SmoothnessEnabled = false,
    SmoothnessPower = 10,
}

local function u8(p2, p3)
    local v4, v5, v6 = pairs(p3)

    while true do
        local v7

        v6, v7 = v4(v5, v6)

        if v6 == nil then
            break
        end
        if type(v7) ~= 'table' or type(p2[v6]) ~= 'table' then
            p2[v6] = v7
        else
            u8(p2[v6], v7)
        end
    end

    return p2
end

local v9, v10, v11 = pairs(u1)
local u12 = u8
local v13 = {}

while true do
    local v14

    v11, v14 = v9(v10, v11)

    if v11 == nil then
        break
    end
    if type(v14) ~= 'table' then
        v13[v11] = v14
    else
        v13[v11] = {}

        u12(v13[v11], v14)
    end
end

if getgenv().MyAimbotConfig and type(getgenv().MyAimbotConfig) == 'table' then
    u12(v13, getgenv().MyAimbotConfig)
end

getgenv().MyAimbotConfig = v13

local _MyAimbotConfig = getgenv().MyAimbotConfig

if not getgenv()._MyAimbotInternalState then
    getgenv()._MyAimbotInternalState = {
        isActive = false,
        lockedTarget = nil,
        waitingForTargetBehindWall = nil,
    }
end

local __MyAimbotInternalState = getgenv()._MyAimbotInternalState
local _UserInputService = game:GetService('UserInputService')
local _RunService = game:GetService('RunService')
local _Y = game:GetService('GuiService'):GetGuiInset().Y
local _LocalPlayer = game.Players.LocalPlayer
local u21 = _LocalPlayer:GetMouse()
local _CurrentCamera = workspace.CurrentCamera
local u23 = 60
local u24 = {}

for _ = 1, u23 do
    local _Line = Drawing.new('Line')

    _Line.Visible = false
    _Line.Thickness = _MyAimbotConfig.FOV.Thickness
    _Line.Color = _MyAimbotConfig.FOV.Color
    _Line.Transparency = _MyAimbotConfig.FOV.Transparency

    table.insert(u24, _Line)
end

local function u39(p26, p27, p28, p29)
    local v30 = tonumber(p29) or 24
    local v31 = math.max(3, v30)
    local v32 = math.min(v31, u23)
    local v33 = 2 * math.pi / v32
    local v34 = {}

    for v35 = 0, v32 - 1 do
        local v36 = v35 * v33
        local v37 = p26 + p28 * math.cos(v36)
        local v38 = p27 + p28 * math.sin(v36)

        table.insert(v34, Vector2.new(v37, v38))
    end

    return v34
end
local function u49()
    local _FOV = _MyAimbotConfig.FOV
    local v41 = math.max(3, tonumber(_FOV.NumSides) or 24)
    local v42 = math.min(v41, u23)

    if _MyAimbotConfig.Enabled and _FOV.Visible then
        local v43 = u39(u21.X, u21.Y + _Y, _FOV.Radius, v42)

        if #v43 < 2 then
            for v44 = 1, u23 do
                if u24[v44] then
                    u24[v44].Visible = false
                end
            end

            return
        end

        for v45 = 1, v42 do
            local v46 = u24[v45]

            if v46 then
                v46.From = v43[v45]
                v46.To = v43[v45 % #v43 + 1]
                v46.Color = _FOV.Color
                v46.Thickness = _FOV.Thickness
                v46.Transparency = _FOV.Transparency
                v46.Visible = true
            end
        end
        for v47 = v42 + 1, u23 do
            if u24[v47] then
                u24[v47].Visible = false
            end
        end
    else
        for v48 = 1, u23 do
            if u24[v48] then
                u24[v48].Visible = false
            end
        end
    end
end
local function u60(p50)
    if not _MyAimbotConfig.WallCheck then
        return true
    end
    if not (p50 and p50:IsA('BasePart')) then
        return false
    end

    local _Position = _CurrentCamera.CFrame.Position
    local v52 = p50.Position - _Position

    if v52.Magnitude < 0.001 then
        return false
    end

    local v53 = Ray.new(_Position, v52.Unit * (v52.Magnitude + 0.1))
    local v54 = {
        _LocalPlayer.Character,
    }

    if p50.Parent and p50.Parent:IsA('Model') then
        table.insert(v54, p50.Parent)
    end
    if _LocalPlayer.Character then
        local v55, v56, v57 = pairs(_LocalPlayer.Character:GetChildren())

        while true do
            local v58

            v57, v58 = v55(v56, v57)

            if v57 == nil then
                break
            end
            if v58:IsA('Accessory') then
                table.insert(v54, v58)
            end
        end
    end

    local v59, _ = workspace:FindPartOnRayWithIgnoreList(v53, v54)

    return not v59 and true or (p50.Parent and v59:IsDescendantOf(p50.Parent) and true or v59 == p50)
end
local function u72()
    local _Radius = _MyAimbotConfig.FOV.Radius
    local v62, v63, v64 = pairs(game.Players:GetPlayers())
    local v65 = nil

    while true do
        local v66

        v64, v66 = v62(v63, v64)

        if v64 == nil then
            break
        end
        if v66 ~= _LocalPlayer and v66.Character and (v66.Character:FindFirstChild('Humanoid') and v66.Character.Humanoid.Health > 0) then
            local _TargetPart = _MyAimbotConfig.TargetPart
            local v68 = v66.Character:FindFirstChild(_TargetPart)

            if v68 and v68:IsA('BasePart') then
                local v69, v70 = _CurrentCamera:WorldToScreenPoint(v68.Position)

                if v70 then
                    local _Magnitude = (Vector2.new(u21.X, u21.Y) - Vector2.new(v69.X, v69.Y)).Magnitude

                    if _Magnitude < _Radius then
                        if u60(v68) then
                            v65 = v66
                            _Radius = _Magnitude
                        end
                    end
                end
            end
        end
    end

    return v65
end
local function u91()
    local v73 = __MyAimbotInternalState

    if _MyAimbotConfig.Enabled then
        if v73.isActive then
            if v73.waitingForTargetBehindWall then
                local _waitingForTargetBehindWall = v73.waitingForTargetBehindWall
                local _Character = _waitingForTargetBehindWall.Character

                if not _Character or (not _Character:FindFirstChild('Humanoid') or (_Character.Humanoid.Health <= 0 or not _waitingForTargetBehindWall.Parent)) then
                    v73.waitingForTargetBehindWall = nil
                    v73.lockedTarget = nil

                    return
                end

                local v76 = _Character:FindFirstChild(_MyAimbotConfig.TargetPart)

                if not (v76 and (v76:IsA('BasePart') and u60(v76))) then
                    return
                end

                v73.lockedTarget = _waitingForTargetBehindWall
                v73.waitingForTargetBehindWall = nil
            end
            if v73.lockedTarget then
                local _lockedTarget = v73.lockedTarget
                local _Character2 = _lockedTarget.Character

                if _Character2 and (_Character2:FindFirstChild('Humanoid') and (_Character2.Humanoid.Health > 0 and _lockedTarget.Parent)) then
                    local v79 = _Character2:FindFirstChild(_MyAimbotConfig.TargetPart)

                    if v79 and v79:IsA('BasePart') then
                        if _MyAimbotConfig.WallCheck and not u60(v79) then
                            v73.waitingForTargetBehindWall = v73.lockedTarget
                            v73.lockedTarget = nil
                        else
                            local _Position2 = v79.Position

                            if _MyAimbotConfig.predictionEnabled then
                                local _Prediction = _MyAimbotConfig.Prediction

                                _Position2 = _Position2 + v79.AssemblyLinearVelocity * _Prediction
                            end

                            local v82, v83 = _CurrentCamera:WorldToScreenPoint(_Position2)

                            if v83 then
                                local v84 = Vector2.new(u21.X, u21.Y)
                                local v85 = Vector2.new(v82.X, v82.Y)
                                local v86 = v85.X - v84.X
                                local v87 = v85.Y - v84.Y

                                if _MyAimbotConfig.SmoothnessEnabled then
                                    local v88 = tonumber(_MyAimbotConfig.SmoothnessPower) or 1
                                    local v89 = v88 < 1 and 1 or v88

                                    v86 = v86 / v89
                                    v87 = v87 / v89
                                end

                                local _Sensitivity = _MyAimbotConfig.Sensitivity

                                if typeof(mousemoverel) == 'function' then
                                    mousemoverel(v86 * _Sensitivity, v87 * _Sensitivity)
                                end
                            else
                                v73.lockedTarget = nil
                            end
                        end
                    else
                        v73.lockedTarget = nil
                        v73.waitingForTargetBehindWall = nil

                        return
                    end
                else
                    v73.lockedTarget = nil
                    v73.waitingForTargetBehindWall = nil

                    return
                end
            else
                return
            end
        else
            if v73.waitingForTargetBehindWall then
                v73.waitingForTargetBehindWall = nil
            end
            if v73.lockedTarget then
                v73.lockedTarget = nil
            end

            return
        end
    else
        if v73.isActive then
            v73.isActive = false
            v73.lockedTarget = nil
            v73.waitingForTargetBehindWall = nil
        end

        return
    end
end

_UserInputService.InputBegan:Connect(function(p92, p93)
    if not p93 then
        local v94 = __MyAimbotInternalState

        if p92.KeyCode == _MyAimbotConfig.AimKey then
            v94.isActive = not v94.isActive

            if v94.isActive then
                if not v94.waitingForTargetBehindWall then
                    v94.lockedTarget = u72()
                end
            else
                v94.lockedTarget = nil
                v94.waitingForTargetBehindWall = nil
            end
        end
    end
end)
_RunService.RenderStepped:Connect(function()
    if type(_MyAimbotConfig) == 'table' then
        u49()
        u91()
    else
        warn('Aimbot config is not a table! Re-initializing.')

        local v95, v96, v97 = pairs(u1)
        local v98 = {}

        while true do
            local v99

            v97, v99 = v95(v96, v97)

            if v97 == nil then
                break
            end
            if type(v99) ~= 'table' then
                v98[v97] = v99
            else
                v98[v97] = {}

                u12(v98[v97], v99)
            end
        end

        if getgenv().MyAimbotConfig and type(getgenv().MyAimbotConfig) == 'table' then
            u12(v98, getgenv().MyAimbotConfig)
        end

        getgenv().MyAimbotConfig = v98
        _MyAimbotConfig = getgenv().MyAimbotConfig

        if type(__MyAimbotInternalState) ~= 'table' then
            getgenv()._MyAimbotInternalState = {
                isActive = false,
                lockedTarget = nil,
                waitingForTargetBehindWall = nil,
            }
            __MyAimbotInternalState = getgenv()._MyAimbotInternalState
        end
    end
end)
