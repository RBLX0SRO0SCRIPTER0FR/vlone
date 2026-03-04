
local _Players = game:GetService('Players')
local _RunService = game:GetService('RunService')
local _UserInputService = game:GetService('UserInputService')

game:GetService('TweenService')

local _Workspace = game:GetService('Workspace')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _VirtualInputManager = game:GetService('VirtualInputManager')
local _Debris = game:GetService('Debris')
local _Stats = game:GetService('Stats')
local _LocalPlayer = _Players.LocalPlayer;

(_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):FindFirstChildOfClass('Humanoid')

local _Alive = _Workspace:FindFirstChild('Alive')
local u11 = _UserInputService:GetLastInputType()
local u12 = nil
local u13 = nil
local u14 = {}
local u15 = nil

task.spawn(function()
    local v16, v17, v18 = pairs(getgc())

    while true do
        local v19

        v18, v19 = v16(v17, v18)

        if v18 == nil then
            break
        end
        if type(v19) == 'function' and (islclosure(v19) and debug.getupvalues(v19)) then
            local v20 = debug.getprotos(v19)
            local v21 = debug.getupvalues(v19)
            local v22 = debug.getconstants(v19)

            if #v20 == 4 and (#v21 == 24 and #v22 == 104) then
                u14[debug.getupvalue(v19, 16)] = debug.getconstant(v19, 62)
                u15 = debug.getupvalue(v19, 17)
                u14[debug.getupvalue(v19, 18)] = debug.getconstant(v19, 64)
                u14[debug.getupvalue(v19, 19)] = debug.getconstant(v19, 65)

                break
            end
        end
    end
end)

local u23 = {}
local u24 = 'Remote'
local u25 = 0
local u26 = 0.15
local u27 = 0.03
local u28 = 1.6
local u29 = {}
local u30 = 0
local u31 = 0
local u32 = 0
local u33 = 0.25

function u23.playParryAnimation()
    local _GrabParry = _ReplicatedStorage.Shared.SwordAPI.Collection.Default:FindFirstChild('GrabParry')
    local _CurrentlyEquippedSword = _LocalPlayer.Character:GetAttribute('CurrentlyEquippedSword')

    if _CurrentlyEquippedSword and _GrabParry then
        local v36 = _ReplicatedStorage.Shared.ReplicatedInstances.Swords.GetSword:Invoke(_CurrentlyEquippedSword)

        if v36 and v36.AnimationType then
            local v37, v38, v39 = pairs(_ReplicatedStorage.Shared.SwordAPI.Collection:GetChildren())

            while true do
                local v40

                v39, v40 = v37(v38, v39)

                if v39 == nil then
                    break
                end
                if v40.Name == v36.AnimationType then
                    local v41 = v40:FindFirstChild('Grab') and 'Grab' or 'GrabParry'

                    if v40:FindFirstChild(v41) then
                        _GrabParry = v40[v41]
                    end
                end
            end

            u13 = _LocalPlayer.Character.Humanoid.Animator:LoadAnimation(_GrabParry)

            u13:Play()
        end
    else
        return
    end
end
function u23.fetchBalls()
    local v42, v43, v44 = pairs(_Workspace.Balls:GetChildren())
    local v45 = {}

    while true do
        local v46

        v44, v46 = v42(v43, v44)

        if v44 == nil then
            break
        end
        if v46:GetAttribute('realBall') then
            v46.CanCollide = false

            table.insert(v45, v46)
        end
    end

    return v45
end
function u23.fetchBall()
    local v47, v48, v49 = pairs(_Workspace.Balls:GetChildren())

    while true do
        local v50

        v49, v50 = v47(v48, v49)

        if v49 == nil then
            break
        end
        if v50:GetAttribute('realBall') then
            v50.CanCollide = false

            return v50
        end
    end
end
function u23.computeParryData(p51)
    local v52 = {}
    local _CurrentCamera = _Workspace.CurrentCamera

    if u11 == Enum.UserInputType.MouseButton1 or (u11 == Enum.UserInputType.MouseButton2 or u11 == Enum.UserInputType.Keyboard) then
        local v54 = _UserInputService:GetMouseLocation()

        u12 = {
            v54.X,
            v54.Y,
        }
    else
        u12 = {
            _CurrentCamera.ViewportSize.X / 2,
            _CurrentCamera.ViewportSize.Y / 2,
        }
    end

    local v55 = _Alive
    local v56, v57, v58 = ipairs(v55:GetChildren())

    while true do
        local v59

        v58, v59 = v56(v57, v58)

        if v58 == nil then
            break
        end

        v52[tostring(v59)] = _CurrentCamera:WorldToScreenPoint(v59.PrimaryPart.Position)
    end

    local _Position = _CurrentCamera.CFrame.Position

    if p51 == 'Custom' then
        return {
            0,
            _CurrentCamera.CFrame,
            v52,
            u12,
        }
    end
    if p51 == 'Backwards' then
        return {
            0,
            CFrame.new(_Position, _Position - _CurrentCamera.CFrame.LookVector * 1000),
            v52,
            u12,
        }
    end
    if p51 == 'Random' then
        return {
            0,
            CFrame.new(_Position, Vector3.new(math.random(-3000, 3000), math.random(-3000, 3000), math.random(-3000, 3000))),
            v52,
            u12,
        }
    end
    if p51 == 'Straight' then
        return {
            0,
            CFrame.new(_Position, _Position + _CurrentCamera.CFrame.LookVector * 1000),
            v52,
            u12,
        }
    end
    if p51 == 'Up' then
        return {
            0,
            CFrame.new(_Position, _Position + _CurrentCamera.CFrame.UpVector * 1000),
            v52,
            u12,
        }
    end
    if p51 == 'Right' then
        return {
            0,
            CFrame.new(_Position, _Position + _CurrentCamera.CFrame.RightVector * 1000),
            v52,
            u12,
        }
    end
    if p51 == 'Left' then
        return {
            0,
            CFrame.new(_Position, _Position - _CurrentCamera.CFrame.RightVector * 1000),
            v52,
            u12,
        }
    end
    if p51 ~= 'Dot' then
        return p51
    end

    local v61 = u23.fetchBall()

    return v61 and {
        0,
        CFrame.new(_Position, v61.Position),
        v52,
        u12,
    } or {
        0,
        _CurrentCamera.CFrame,
        v52,
        u12,
    }
end

local function u63()
    local _HumanoidRootPart = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

    return not (_HumanoidRootPart and _HumanoidRootPart:FindFirstChild('SingularityCape'))
end

function u23.triggerParry(p64)
    if u63() then
        local v65 = u23.detectDot()
        local v66 = u23.computeParryData(p64)
        local v67 = u23.fetchBall()

        if v67 and (v67.AssemblyLinearVelocity.Magnitude / 2.2 + _Stats.Network.ServerStatsItem['Data Ping']:GetValue() / 7) * (1 + _LocalPlayer.Character.PrimaryPart.Velocity.Magnitude / 100) * u28 >= (_LocalPlayer.Character.PrimaryPart.Position - v67.Position).Magnitude then
            if u24 ~= 'Remote' then
                if u24 ~= 'Keypress' then
                    if u24 == 'VirtualInput' then
                        _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
                        task.wait(u27)
                        _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
                    end
                else
                    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
                    task.wait(u27)
                    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
                end
            else
                local v68, v69, v70 = pairs(u14)

                while true do
                    local v71

                    v70, v71 = v68(v69, v70)

                    if v70 == nil then
                        break
                    end

                    v70:FireServer(v71, u15, v66[1], v66[2], v66[3], v66[4])
                end
            end
            if not v65 and u25 < 15 then
                u25 = u25 + 1

                task.delay(u26, function()
                    u25 = math.max(u25 - 1, 0)
                end)
            end
        else
            if u24 ~= 'Remote' then
                if u24 ~= 'Keypress' then
                    if u24 == 'VirtualInput' then
                        _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
                        task.wait(u27)
                        _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
                    end
                else
                    _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
                    task.wait(u27)
                    _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
                end
            else
                local v72, v73, v74 = pairs(u14)

                while true do
                    local v75

                    v74, v75 = v72(v73, v74)

                    if v74 == nil then
                        break
                    end

                    v74:FireServer(v75, u15, v66[1], v66[2], v66[3], v66[4])
                end
            end
            if not v65 and u25 < 15 then
                u25 = u25 + 1

                task.delay(u26, function()
                    u25 = math.max(u25 - 1, 0)
                end)
            end
        end
    else
        return
    end
end

local function u79(p76, p77, p78)
    return p76 + (p77 - p76) * p78
end

function u23.detectCurve()
    local v80 = u23.fetchBall()

    if not v80 then
        return false
    end

    local _zoomies = v80:FindFirstChild('zoomies')

    if not _zoomies then
        return false
    end

    local _VectorVelocity = _zoomies.VectorVelocity

    table.insert(u29, _VectorVelocity)

    if #u29 > 10 then
        table.remove(u29, 1)
    end

    local v83 = Vector3.new(0, 0, 0)
    local v84, v85, v86 = ipairs(u29)

    while true do
        local v87

        v86, v87 = v84(v85, v86)

        if v86 == nil then
            break
        end

        v83 = v83 + v87
    end

    local _Unit = (v83 / #u29).Unit
    local _Unit2 = (_LocalPlayer.Character.PrimaryPart.Position - v80.Position).Unit
    local v90 = _Unit2:Dot(_Unit)
    local _Magnitude = _VectorVelocity.Magnitude
    local v92 = math.min(_Magnitude / 60, 70)
    local v93 = 65 * math.max(v90, 0)
    local v94 = v90 - _Unit2:Dot((_Unit - _VectorVelocity.Unit).Unit)
    local v95 = _Stats.Network.ServerStatsItem['Data Ping']:GetValue()
    local v96 = u33 - v95 / 1400
    local _Magnitude2 = (_LocalPlayer.Character.PrimaryPart.Position - v80.Position).Magnitude
    local v98 = _Magnitude2 / _Magnitude - v95 / 1400
    local v99 = _Magnitude > 120
    local v100 = 23 - math.min(_Magnitude2 / 800, 23) + v93 + v92

    if v99 and v95 / 12 < v98 then
        v100 = math.max(v100 - 23, 23)
    end
    if _Magnitude2 < v100 then
        return false
    end
    if tick() - u30 < v98 / 1.9 then
        return true
    end
    if v94 < v96 then
        return true
    end

    u32 = u79(u32, math.rad(math.asin(v90)), 0.92)

    if u32 < 0.012 then
        u31 = tick()
    end
    if tick() - u31 < v98 / 1.9 then
        return true
    end
    if #u29 >= 6 then
        local v101 = v90 - _Unit2:Dot((_Unit - u29[1].Unit).Unit)
        local v102 = v90 - _Unit2:Dot((_Unit - u29[2].Unit).Unit)

        if v101 < v96 or v102 < v96 then
            return true
        end
    end

    return tick() - u31 < v98 / 1.9 and true or v90 < v96
end
function u23.detectDot()
    local v103 = u23.fetchBall()

    if not v103 then
        return false
    end

    local _CurrentCamera2 = _Workspace.CurrentCamera
    local v105 = _CurrentCamera2:WorldToScreenPoint(v103.Position)
    local v106 = Vector2.new(_CurrentCamera2.ViewportSize.X / 2, _CurrentCamera2.ViewportSize.Y / 2)

    return (Vector2.new(v105.X, v105.Y) - v106).Magnitude < 40 + _Stats.Network.ServerStatsItem['Data Ping']:GetValue() / 2
end

local u107 = nil

function u23.findNearestEntity()
    local _huge = math.huge
    local v109 = _Alive
    local v110, v111, v112 = ipairs(v109:GetChildren())

    while true do
        local v113

        v112, v113 = v110(v111, v112)

        if v112 == nil then
            break
        end
        if tostring(v113) ~= tostring(_LocalPlayer) then
            local v114 = _LocalPlayer:DistanceFromCharacter(v113.PrimaryPart.Position)

            if v114 < _huge then
                u107 = v113
                _huge = v114
            end
        end
    end

    return u107
end
function u23.getEntityProperties()
    u23.findNearestEntity()

    return u107 and {
        Velocity = u107.PrimaryPart.Velocity,
        Direction = (_LocalPlayer.Character.PrimaryPart.Position - u107.PrimaryPart.Position).Unit,
        Distance = (_LocalPlayer.Character.PrimaryPart.Position - u107.PrimaryPart.Position).Magnitude,
    } or false
end
function u23.getBallProperties()
    local v115 = u23.fetchBall()

    if not v115 then
        return nil
    end

    local _AssemblyLinearVelocity = v115.AssemblyLinearVelocity
    local v117 = Vector3.new(0, 0, 0)
    local v118, v119, v120 = ipairs(u29)
    local v121 = 0

    while true do
        local v122

        v120, v122 = v118(v119, v120)

        if v120 == nil then
            break
        end

        v117 = v117 + v122
        v121 = v121 + 1
    end

    if v121 > 0 then
        _AssemblyLinearVelocity = v117 / v121
    end

    local _Unit3 = _AssemblyLinearVelocity.Unit

    return {
        Velocity = _AssemblyLinearVelocity,
        Direction = _Unit3,
        Distance = (_LocalPlayer.Character.PrimaryPart.Position - v115.Position).Magnitude,
        Dot = (_LocalPlayer.Character.PrimaryPart.Position - v115.Position).Unit:Dot(_Unit3),
    }
end
function u23.computeSpamAccuracy(p124)
    local v125 = u23.fetchBall()

    if not v125 then
        return 0
    end

    u23.findNearestEntity()

    local v126 = 0
    local _AssemblyLinearVelocity2 = v125.AssemblyLinearVelocity
    local _Magnitude3 = _AssemblyLinearVelocity2.Magnitude
    local v129 = (_LocalPlayer.Character.PrimaryPart.Position - v125.Position).Unit:Dot(_AssemblyLinearVelocity2.Unit)
    local v130 = _LocalPlayer:DistanceFromCharacter(u107 and u107.PrimaryPart.Position or Vector3.new())
    local v131 = p124.Ping + math.min(_Magnitude3 / 6.5, 95)

    if v131 < p124.EntityProps.Distance then
        return v126
    end
    if v131 < p124.BallProps.Distance then
        return v126
    end
    if v131 < v130 then
        return v126
    end

    local v132 = 5 - math.min(_Magnitude3 / 5, 5)

    return v131 - math.clamp(v129, -1, 0) * v132
end
function u23.adaptiveCooldown()
    local v133 = _Stats.Network.ServerStatsItem['Data Ping']:GetValue()

    return math.clamp(0.5 - v133 / 2000, 0.2, 0.5)
end
function u23.unbeatableShield()
    if u23.fetchBall() then
        return (u23.detectDot() or u23.detectCurve()) and true or false
    else
        return false
    end
end

local u134 = false

local function u136()
    local v135 = _LocalPlayer

    if v135 then
        v135 = _LocalPlayer.Character
    end

    return v135
end
local function u138()
    local v137 = u136()

    if v137 then
        v137 = v137.PrimaryPart
    end

    return v137
end
local function u144()
    local _Balls = _Workspace:FindFirstChild('Balls')

    if _Balls then
        local v140, v141, v142 = ipairs(_Balls:GetChildren())

        while true do
            local v143

            v142, v143 = v140(v141, v142)

            if v142 == nil then
                break
            end
            if not v143.Anchored then
                return v143
            end
        end
    end

    return nil
end
local function u147()
    local v145 = u144()

    if not v145 then
        return 19
    end

    local _Magnitude4 = v145.Velocity.Magnitude

    return math.clamp(_Magnitude4 / 2.1 + 13, 19, 250)
end

local _Part = Instance.new('Part')

_Part.Shape = Enum.PartType.Ball
_Part.Anchored = true
_Part.CanCollide = false
_Part.Material = Enum.Material.ForceField
_Part.Transparency = 0.5
_Part.Parent = _Workspace
_Part.Size = Vector3.new(0, 0, 0)

_RunService.RenderStepped:Connect(function()
    if u134 then
        local v149 = u138()

        if v149 and u144() then
            local v150 = u147()

            _Part.Size = Vector3.new(v150, v150, v150)
            _Part.CFrame = v149.CFrame
            _Part.Color = Color3.fromRGB(255, 255, 255)
        else
            _Part.Size = Vector3.new(0, 0, 0)
        end
    end
end)

local u151 = {}
local u152 = nil
local u153 = false
local u154 = nil

function ManualSpam()
    if u154 then
        u154:Destroy()

        u154 = nil
    else
        u154 = Instance.new('ScreenGui')
        u154.Name = 'MauaulSpam'
        u154.Parent = game.CoreGui
        u154.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        u154.ResetOnSpawn = false

        local _Frame = Instance.new('Frame')

        _Frame.Name = 'Main'
        _Frame.Parent = u154
        _Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        _Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame.BorderSizePixel = 0
        _Frame.Position = UDim2.new(0.41414836, 0, 0.404336721, 0)
        _Frame.Size = UDim2.new(0.227479532, 0, 0.191326529, 0)

        local _UICorner = Instance.new('UICorner')

        _UICorner.Parent = _Frame

        local _Frame2 = Instance.new('Frame')

        _Frame2.Name = 'IndercantorBlahblah'
        _Frame2.Parent = _Frame
        _Frame2.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        _Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame2.BorderSizePixel = 0
        _Frame2.Position = UDim2.new(0.0280000009, 0, 0.0733333305, 0)
        _Frame2.Size = UDim2.new(0.0719999969, 0, 0.119999997, 0)

        local _UICorner2 = Instance.new('UICorner')

        _UICorner2.CornerRadius = UDim.new(1, 0)
        _UICorner2.Parent = _Frame2

        local _UIAspectRatioConstraint = Instance.new('UIAspectRatioConstraint')

        _UIAspectRatioConstraint.Parent = _Frame2

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Name = 'PC'
        _TextLabel.Parent = _Frame
        _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _TextLabel.BorderSizePixel = 0
        _TextLabel.Position = UDim2.new(0.547999978, 0, 0.826666653, 0)
        _TextLabel.Size = UDim2.new(0.451999992, 0, 0.173333332, 0)
        _TextLabel.Font = Enum.Font.Unknown
        _TextLabel.Text = 'PC: E to spam'
        _TextLabel.TextColor3 = Color3.fromRGB(57, 57, 57)
        _TextLabel.TextScaled = true
        _TextLabel.TextSize = 16
        _TextLabel.TextWrapped = true

        local _UITextSizeConstraint = Instance.new('UITextSizeConstraint')

        _UITextSizeConstraint.Parent = _TextLabel
        _UITextSizeConstraint.MaxTextSize = 16

        local _UIAspectRatioConstraint2 = Instance.new('UIAspectRatioConstraint')

        _UIAspectRatioConstraint2.Parent = _TextLabel
        _UIAspectRatioConstraint2.AspectRatio = 4.346

        local _TextButton = Instance.new('TextButton')

        _TextButton.Name = 'IndercanotTextBlah'
        _TextButton.Parent = _Frame
        _TextButton.Active = false
        _TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton.BackgroundTransparency = 1
        _TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton.BorderSizePixel = 0
        _TextButton.Position = UDim2.new(0.164000005, 0, 0.326666653, 0)
        _TextButton.Selectable = false
        _TextButton.Size = UDim2.new(0.667999983, 0, 0.346666664, 0)
        _TextButton.Font = Enum.Font.GothamBold
        _TextButton.Text = 'Spam'
        _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton.TextScaled = true
        _TextButton.TextSize = 24
        _TextButton.TextWrapped = true

        local _UIGradient = Instance.new('UIGradient')

        _UIGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
            ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 0, 4)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
        })
        _UIGradient.Parent = _TextButton

        local _UITextSizeConstraint2 = Instance.new('UITextSizeConstraint')

        _UITextSizeConstraint2.Parent = _TextButton
        _UITextSizeConstraint2.MaxTextSize = 52

        local _UIAspectRatioConstraint3 = Instance.new('UIAspectRatioConstraint')

        _UIAspectRatioConstraint3.Parent = _TextButton
        _UIAspectRatioConstraint3.AspectRatio = 3.212

        local _UIAspectRatioConstraint4 = Instance.new('UIAspectRatioConstraint')

        _UIAspectRatioConstraint4.Parent = _Frame
        _UIAspectRatioConstraint4.AspectRatio = 1.667
        u154.Name = 'MauaulSpam'
        u154.Parent = game.CoreGui
        u154.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        u154.ResetOnSpawn = false
        _Frame.Name = 'Main'
        _Frame.Parent = u154
        _Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        _Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame.BorderSizePixel = 0
        _Frame.Position = UDim2.new(0.41414836, 0, 0.404336721, 0)
        _Frame.Size = UDim2.new(0.227479532, 0, 0.191326529, 0)
        _UICorner.Parent = _Frame
        _Frame2.Name = 'IndercantorBlahblah'
        _Frame2.Parent = _Frame
        _Frame2.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
        _Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame2.BorderSizePixel = 0
        _Frame2.Position = UDim2.new(0.0280000009, 0, 0.0733333305, 0)
        _Frame2.Size = UDim2.new(0.0719999969, 0, 0.119999997, 0)
        _UICorner2.CornerRadius = UDim.new(1, 0)
        _UICorner2.Parent = _Frame2
        _UIAspectRatioConstraint.Parent = _Frame2
        _TextLabel.Name = 'PC'
        _TextLabel.Parent = _Frame
        _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _TextLabel.BorderSizePixel = 0
        _TextLabel.Position = UDim2.new(0.547999978, 0, 0.826666653, 0)
        _TextLabel.Size = UDim2.new(0.451999992, 0, 0.173333332, 0)
        _TextLabel.Font = Enum.Font.Unknown
        _TextLabel.Text = 'PC: E to spam'
        _TextLabel.TextColor3 = Color3.fromRGB(57, 57, 57)
        _TextLabel.TextScaled = true
        _TextLabel.TextSize = 16
        _TextLabel.TextWrapped = true
        _UITextSizeConstraint.Parent = _TextLabel
        _UITextSizeConstraint.MaxTextSize = 16
        _UIAspectRatioConstraint2.Parent = _TextLabel
        _UIAspectRatioConstraint2.AspectRatio = 4.346
        _TextButton.Name = 'IndercanotTextBlah'
        _TextButton.Parent = _Frame
        _TextButton.Active = false
        _TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton.BackgroundTransparency = 1
        _TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton.BorderSizePixel = 0
        _TextButton.Position = UDim2.new(0.164000005, 0, 0.326666653, 0)
        _TextButton.Selectable = false
        _TextButton.Size = UDim2.new(0.667999983, 0, 0.346666664, 0)
        _TextButton.Font = Enum.Font.GothamBold
        _TextButton.Text = 'Spam'
        _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton.TextScaled = true
        _TextButton.TextSize = 24
        _TextButton.TextWrapped = true
        _UIGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
            ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 0, 4)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
        })
        _UIGradient.Parent = _TextButton
        _UITextSizeConstraint2.Parent = _TextButton
        _UITextSizeConstraint2.MaxTextSize = 52
        _UIAspectRatioConstraint3.Parent = _TextButton
        _UIAspectRatioConstraint3.AspectRatio = 3.212
        _UIAspectRatioConstraint4.Parent = _Frame
        _UIAspectRatioConstraint4.AspectRatio = 1.667

        local function v193()
            local _LocalScript = Instance.new('LocalScript', _TextButton)
            local _Parent = _LocalScript.Parent
            local _UIGradient2 = _Parent.UIGradient
            local _IndercantorBlahblah = _LocalScript.Parent.Parent.IndercantorBlahblah
            local _UserInputService2 = game:GetService('UserInputService')
            local _RunService2 = game:GetService('RunService')
            local u174 = {
                ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
                ColorSequenceKeypoint.new(0.75, Color3.fromRGB(0, 255, 0)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
            }
            local u175 = {
                ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
                ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 0, 0)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
            }
            local u176 = u175
            local u177 = u174
            local u178 = false
            local u179 = false
            local u180 = 1
            local u181 = nil

            local function u182()
                u179 = true
                u181 = tick()
            end

            _RunService2.Heartbeat:Connect(function()
                if u179 then
                    local v183 = tick() - u181
                    local v184 = math.clamp(v183 / u180, 0, 1)
                    local v185 = {}

                    for v186 = 1, #u176 do
                        local _Value = u176[v186].Value
                        local _Value2 = u177[v186].Value

                        v185[v186] = ColorSequenceKeypoint.new(u176[v186].Time, _Value:Lerp(_Value2, v184))
                    end

                    _UIGradient2.Color = ColorSequence.new(v185)

                    if v184 >= 1 then
                        u179 = false

                        local v189 = u177

                        u177 = u176
                        u176 = v189
                    end
                end
            end)

            local function u190()
                if not u179 then
                    u178 = not u178

                    if u178 then
                        u177 = u174
                        _IndercantorBlahblah.BackgroundColor3 = Color3.new(0, 1, 0)
                    else
                        u177 = u175
                        _IndercantorBlahblah.BackgroundColor3 = Color3.new(1, 0, 0)
                    end

                    u182()
                end
            end

            _Parent.MouseButton1Click:Connect(u190)
            _UserInputService2.InputBegan:Connect(function(p191, p192)
                if not p192 then
                    if p191.KeyCode == Enum.KeyCode.E then
                        u190()
                    end
                end
            end)
            _RunService2.PreSimulation:Connect(function()
                if u178 then
                    for _ = 1, 1 do
                        u23.triggerParry('Custom')
                    end
                end
            end)
        end

        coroutine.wrap(v193)()

        local function v208()
            local _LocalScript2 = Instance.new('LocalScript', _Frame)
            local _UserInputService3 = game:GetService('UserInputService')
            local _Parent2 = _LocalScript2.Parent
            local u197 = nil
            local u198 = nil
            local u199 = nil
            local u200 = nil

            local function u204(p201)
                local v202 = p201.Position - u199
                local v203 = UDim2.new(u200.X.Scale, u200.X.Offset + v202.X, u200.Y.Scale, u200.Y.Offset + v202.Y)

                game:GetService('TweenService'):Create(_Parent2, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = v203}):Play()
            end

            _Parent2.InputBegan:Connect(function(p205)
                if p205.UserInputType == Enum.UserInputType.MouseButton1 or p205.UserInputType == Enum.UserInputType.Touch then
                    u197 = true
                    u199 = p205.Position
                    u200 = _Parent2.Position

                    p205.Changed:Connect(function()
                        if p205.UserInputState == Enum.UserInputState.End then
                            u197 = false
                        end
                    end)
                end
            end)
            _Parent2.InputChanged:Connect(function(p206)
                if p206.UserInputType == Enum.UserInputType.MouseMovement or p206.UserInputType == Enum.UserInputType.Touch then
                    u198 = p206
                end
            end)
            _UserInputService3.InputChanged:Connect(function(p207)
                if u197 and p207 == u198 then
                    u204(p207)
                end
            end)
        end

        coroutine.wrap(v208)()
    end
end

local v209 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Nebula-Softworks/Luna-Interface-Suite/refs/heads/main/source.lua', true))():CreateWindow({
    Name = 'Visual Free [NEW]',
    Subtitle = nil,
    LogoID = '131570964791815',
    LoadingEnabled = false,
    LoadingTitle = 'Visual Blade Ball',
    LoadingSubtitle = 'by Lunar',
    ConfigSettings = {
        RootFolder = nil,
        ConfigFolder = 'Big Hub',
    },
    KeySystem = false,
    KeySettings = {
        Title = 'Luna Example Key',
        Subtitle = 'Key System',
        Note = 'Best Key System Ever! Also, Please Use A HWID Keysystem like Pelican, Luarmor etc.',
        SaveInRoot = false,
        SaveKey = true,
        Key = {
            'Example Key',
        },
        SecondAction = {
            Enabled = true,
            Type = 'Link',
            Parameter = '',
        },
    },
})
local v210 = v209:CreateTab({
    Name = 'Global Controls',
    Icon = 'settings',
    ImageSource = 'Material',
    ShowTitle = true,
})

v210:CreateToggle({
    Name = 'Auto Parry',
    Description = nil,
    CurrentValue = false,
    Flag = 'global_autoparry',
    Callback = function(p211)
        if p211 then
            u151['Auto Parry'] = _RunService.PreSimulation:Connect(function()
                local v212 = u23.fetchBall()

                if v212 then
                    local v213 = u23.fetchBalls()
                    local v214, v215, v216 = ipairs(v213)

                    while true do
                        local v217

                        v216, v217 = v214(v215, v216)

                        if v216 == nil then
                            break
                        end
                        if not v217 then
                            repeat
                                task.wait()
                            until v217
                        end

                        local _zoomies2 = v217:FindFirstChild('zoomies')

                        if not _zoomies2 then
                            return
                        end

                        v217:GetAttributeChangedSignal('target'):Once(function()
                            u153 = false
                        end)

                        if u153 then
                            return
                        end

                        local _target = v217:GetAttribute('target')
                        local v220

                        if v212 then
                            v220 = v212:GetAttribute('target')
                        else
                            v220 = v212
                        end

                        local _VectorVelocity2 = _zoomies2.VectorVelocity
                        local _Magnitude5 = (_LocalPlayer.Character.PrimaryPart.Position - v217.Position).Magnitude
                        local _Magnitude6 = _VectorVelocity2.Magnitude
                        local v224 = _Stats.Network.ServerStatsItem['Data Ping']:GetValue() / 9.7
                        local v225 = (_Magnitude6 / 2.65 + v224) * u28
                        local v226 = u23.detectCurve()

                        if _target == tostring(_LocalPlayer) and getgenv().Aerodynamic then
                            if tick() - (getgenv().AerodynamicTime or 0) > 0.6 then
                                getgenv().AerodynamicTime = tick()
                                getgenv().Aerodynamic = false
                            end

                            return
                        end
                        if v220 == tostring(_LocalPlayer) and v226 then
                            return
                        end
                        if _target == tostring(_LocalPlayer) and _Magnitude5 <= v225 then
                            u23.triggerParry(u152)

                            u153 = true
                        end

                        local v227 = tick()

                        repeat
                            _RunService.PreSimulation:Wait()
                        until tick() - v227 >= 0.7 or not u153

                        u153 = false
                    end
                end
            end)
        elseif u151['Auto Parry'] then
            u151['Auto Parry']:Disconnect()

            u151['Auto Parry'] = nil
        end
    end,
})
v210:CreateToggle({
    Name = 'Auto Spam',
    Description = nil,
    CurrentValue = false,
    Flag = 'global_autospam',
    Callback = function(p228)
        if p228 then
            u151['Auto Spam'] = _RunService.PreSimulation:Connect(function()
                local v229 = u23.fetchBall()

                if v229 then
                    if v229:FindFirstChild('zoomies') then
                        u23.findNearestEntity()

                        local v230 = _Stats.Network.ServerStatsItem['Data Ping']:GetValue()
                        local v231 = math.clamp(v230 / 9.7, 9, 13)
                        local v232 = {
                            BallProps = u23.getBallProperties(),
                            EntityProps = u23.getEntityProperties(),
                            Ping = v231,
                        }

                        if u23.computeSpamAccuracy(v232) >= _LocalPlayer:DistanceFromCharacter(v229.Position) and u25 > 1 then
                            u23.triggerParry(u152)
                        end
                    end
                else
                    return
                end
            end)
        elseif u151['Auto Spam'] then
            u151['Auto Spam']:Disconnect()

            u151['Auto Spam'] = nil
        end
    end,
})
v210:CreateDropdown({
    Name = 'Curve Position',
    Description = nil,
    Options = {
        'Custom',
        'Random',
        'Backwards',
        'Straight',
        'Up',
        'Right',
        'Left',
        'Dot',
    },
    CurrentOption = 'Custom',
    MultipleOptions = false,
    Flag = 'global_curve',
    Callback = function(p233)
        u152 = p233
    end,
})

local v234 = v209:CreateTab({
    Name = 'Tab Example',
    Icon = 'view_in_ar',
    ImageSource = 'Material',
    ShowTitle = true,
})
local _Left = v234:CreateSection('Left')
local _Right = v234:CreateSection('Right')

_Left:CreateLabel({
    Text = 'No Render',
    Style = 1,
})
_Left:CreateToggle({
    Name = 'Enebled',
    Description = 'Removes every sfx and optimises the fps',
    CurrentValue = false,
    Flag = 'No_Render_Toggle',
    Callback = function(p237)
        _LocalPlayer.PlayerScripts.EffectScripts.ClientFX.Disabled = p237

        if p237 then
            Norender = _Workspace.Runtime.ChildAdded:Connect(function(p238)
                _Debris:AddItem(p238, 0)
            end)
        elseif Norender then
            Norender:Disconnect()

            Norender = nil
        end
    end,
})
_Left:CreateLabel({
    Text = 'Frame',
    Style = 1,
})
_Left:CreateSlider({
    Name = 'Customise Fps',
    Range = {0, 500},
    Increment = 1,
    CurrentValue = 150,
    Flag = 'fps',
    Callback = function(p239)
        setfpscap(p239)
    end,
})
_Right:CreateLabel({
    Text = 'Parry Settings',
    Style = 1,
})
_Right:CreateDropdown({
    Name = 'Parry Method',
    Description = nil,
    Options = {
        'Remote',
        'Keypress',
    },
    CurrentOption = 'Remote',
    MultipleOptions = false,
    Flag = 'meyh',
    Callback = function(p240)
        u24 = p240
    end,
})
_Right:CreateSlider({
    Name = 'Parry Accuracy',
    Range = {0, 100},
    Increment = 1,
    CurrentValue = 100,
    Flag = 'sli',
    Callback = function(p241)
        local v242 = math.clamp(p241 / 3, 0, 30)

        getgenv().Parry_Accuracy = v242
    end,
})
_Right:CreateLabel({
    Text = 'Ping Settings',
    Style = 1,
})
_Right:CreateToggle({
    Name = 'Ping-based Parry',
    Description = "Adjust parry thresholds based on player's ping",
    CurrentValue = getgenv().PingBasedParry or false,
    Flag = 'ping_parry',
    Callback = function(p243)
        getgenv().PingBasedParry = p243
    end,
})
_Right:CreateLabel({
    Text = 'Spam Settings',
    Style = 1,
})
_Right:CreateToggle({
    Name = 'Manual Spam',
    Description = 'A GUI for manual spam control',
    CurrentValue = false,
    Flag = 'zp',
    Callback = function(_)
        ManualSpam()
    end,
})
_Right:CreateSlider({
    Name = 'Spam Threshold',
    Range = {0.1, 5},
    Increment = 0.1,
    CurrentValue = 1,
    Flag = 'spam_threshold',
    Callback = function(p244)
        u26 = p244
    end,
})
_ReplicatedStorage.Remotes.ParrySuccessAll.OnClientEvent:Connect(function(_, p245)
    if p245.Parent and (p245.Parent ~= _LocalPlayer.Character and p245.Parent.Parent ~= _Alive) then
        return
    else
        u23.findNearestEntity()

        if u23.fetchBall() then
            if u13 then
                u13:Stop()
            end
        else
            return
        end
    end
end)
_ReplicatedStorage.Remotes.ParrySuccess.OnClientEvent:Connect(function()
    if _LocalPlayer.Character.Parent == _Alive then
        if u13 then
            u13:Stop()
        end
    else
        return
    end
end)
_Workspace.Runtime.ChildAdded:Connect(function(p246)
    if p246.Name == 'Tornado' then
        getgenv().AerodynamicTime = tick()
        getgenv().Aerodynamic = true
    end
end)
_Workspace.Balls.ChildAdded:Connect(function()
    u153 = false
end)
_Workspace.Balls.ChildRemoved:Connect(function()
    u25 = 0
    u153 = false

    if u151['Target Change'] then
        u151['Target Change']:Disconnect()

        u151['Target Change'] = nil
    end
end)
