
setfpscap(math.huge)

repeat
    task.wait()
until game:IsLoaded()

local _Players = game:GetService('Players')
local _LocalPlayer = _Players.LocalPlayer

game:GetService('RunService')
game:GetService('UserInputService');
(_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()):FindFirstChildOfClass('Humanoid')

local _Workspace = game:GetService('Workspace')
local _LocalPlayer2 = _Players.LocalPlayer
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local u6 = false
local u7 = tick()
local _UserInputService = game:GetService('UserInputService')
local _VirtualInputManager = game:GetService('VirtualInputManager')
local u10 = _UserInputService:GetLastInputType()
local _Debris = game:GetService('Debris')
local _RunService = game:GetService('RunService')
local _Alive = workspace.Alive
local u14 = nil
local u15 = nil
local u16 = {}
local u17 = nil

task.spawn(function()
    local v18, v19, v20 = pairs(getgc())

    while true do
        local v21

        v20, v21 = v18(v19, v20)

        if v20 == nil then
            break
        end
        if type(v21) == 'function' and (islclosure(v21) and debug.getupvalues(v21)) then
            local v22 = debug.getprotos(v21)
            local v23 = debug.getupvalues(v21)
            local v24 = debug.getconstants(v21)

            if #v22 == 4 and (#v23 == 24 and #v24 == 102) then
                u16[debug.getupvalue(v21, 16)] = debug.getconstant(v21, 60)
                u17 = debug.getupvalue(v21, 17)
                u16[debug.getupvalue(v21, 18)] = debug.getconstant(v21, 62)
                u16[debug.getupvalue(v21, 19)] = debug.getconstant(v21, 63)

                break
            end
        end
    end
end)

local u25 = u17

function create_animation(p26, p27, p28)
    local v29 = game:GetService('TweenService'):Create(p26, p27, p28)

    v29:Play()
    task.wait(p27.Time)
    _Debris:AddItem(v29, 0)
    v29:Destroy()
end

local v30, v31, v32 = pairs(game:GetService('ReplicatedStorage').Misc.Emotes:GetChildren())
local u33 = _Debris
local u34 = u16
local u35 = {
    storage = {},
    current = nil,
    track = nil,
}
local u36 = 0

while true do
    local v37

    v32, v37 = v30(v31, v32)

    if v32 == nil then
        break
    end
    if v37:IsA('Animation') and v37:GetAttribute('EmoteName') then
        local _EmoteName = v37:GetAttribute('EmoteName')

        u35.storage[_EmoteName] = v37
    end
end

local v39, v40, v41 = pairs(u35.storage)
local v42 = {}

while true do
    v41 = v39(v40, v41)

    if v41 == nil then
        break
    end

    table.insert(v42, v41)
end

table.sort(v42)

local v43 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Egor-Skriptunoff/pure_lua_SHA/master/sha2.lua'))()
local v44 = game:GetService('RbxAnalyticsService'):GetClientId()
local _ = {
    protected = v43.sha3_384(v44, 'sha3-256'),
    Remilia = v43.sha3_384(v44 .. 'Remilia', 'sha3-256'),
    Junko = v43.sha3_384(v44 .. 'Junko', 'sha3-256'),
    Juyuko = v43.sha3_384(v44 .. 'Juyuko', 'sha3-256'),
}
local u72 = {
    Parry_Animation = function()
        local _GrabParry = game:GetService('ReplicatedStorage').Shared.SwordAPI.Collection.Default:FindFirstChild('GrabParry')
        local _CurrentlyEquippedSword = _LocalPlayer2.Character:GetAttribute('CurrentlyEquippedSword')

        if _CurrentlyEquippedSword then
            if _GrabParry then
                local v47 = game:GetService('ReplicatedStorage').Shared.ReplicatedInstances.Swords.GetSword:Invoke(_CurrentlyEquippedSword)

                if v47 and v47.AnimationType then
                    local v48, v49, v50 = pairs(game:GetService('ReplicatedStorage').Shared.SwordAPI.Collection:GetChildren())

                    while true do
                        local v51

                        v50, v51 = v48(v49, v50)

                        if v50 == nil then
                            break
                        end
                        if v51.Name == v47.AnimationType and (v51:FindFirstChild('GrabParry') or v51:FindFirstChild('Grab')) then
                            _GrabParry = v51[v51:FindFirstChild('Grab') and 'Grab' or 'GrabParry']
                        end
                    end

                    u15 = _LocalPlayer2.Character.Humanoid.Animator:LoadAnimation(_GrabParry)

                    u15:Play()
                end
            else
                return
            end
        else
            return
        end
    end,
    Play_Animation = function(p52)
        local v53 = u35.storage[p52]

        if not v53 then
            return false
        end

        local _Animator = _LocalPlayer2.Character.Humanoid.Animator

        if u35.track then
            u35.track:Stop()
        end

        u35.track = _Animator:LoadAnimation(v53)

        u35.track:Play()

        u35.current = p52
    end,
    Get_Balls = function()
        local v55, v56, v57 = pairs(workspace.Balls:GetChildren())
        local v58 = {}

        while true do
            local v59

            v57, v59 = v55(v56, v57)

            if v57 == nil then
                break
            end
            if v59:GetAttribute('realBall') then
                v59.CanCollide = false

                table.insert(v58, v59)
            end
        end

        return v58
    end,
    Get_Ball = function()
        local v60, v61, v62 = pairs(workspace.Balls:GetChildren())

        while true do
            local v63

            v62, v63 = v60(v61, v62)

            if v62 == nil then
                break
            end
            if v63:GetAttribute('realBall') then
                v63.CanCollide = false

                return v63
            end
        end
    end,
    Parry_Data = function(p64)
        local v65 = {}
        local _CurrentCamera = workspace.CurrentCamera

        if u10 == Enum.UserInputType.MouseButton1 or (Enum.UserInputType.MouseButton2 or u10 == Enum.UserInputType.Keyboard) then
            local v67 = _UserInputService:GetMouseLocation()

            u14 = {
                v67.X,
                v67.Y,
            }
        else
            u14 = {
                _CurrentCamera.ViewportSize.X / 2,
                _CurrentCamera.ViewportSize.Y / 2,
            }
        end

        local v68, v69, v70 = pairs(workspace.Alive:GetChildren())

        while true do
            local v71

            v70, v71 = v68(v69, v70)

            if v70 == nil then
                break
            end

            v65[tostring(v71)] = _CurrentCamera:WorldToScreenPoint(v71.PrimaryPart.Position)
        end

        return p64 == 'Custom' and {
            0,
            _CurrentCamera.CFrame,
            v65,
            u14,
        } or (p64 == 'Backwards' and {
            0,
            CFrame.new(_CurrentCamera.CFrame.Position, _CurrentCamera.CFrame.Position - _CurrentCamera.CFrame.LookVector * 1000),
            v65,
            u14,
        } or (p64 == 'Random' and {
            0,
            CFrame.new(_CurrentCamera.CFrame.Position, Vector3.new(math.random(-3000, 3000), math.random(-3000, 3000), math.random(-3000, 3000))),
            v65,
            u14,
        } or (p64 == 'Straight' and {
            0,
            CFrame.new(_CurrentCamera.CFrame.Position, _CurrentCamera.CFrame.Position + _CurrentCamera.CFrame.LookVector * 1000),
            v65,
            u14,
        } or (p64 == 'Up' and {
            0,
            CFrame.new(_CurrentCamera.CFrame.Position, _CurrentCamera.CFrame.Position + _CurrentCamera.CFrame.UpVector * 1000),
            v65,
            u14,
        } or (p64 == 'Right' and {
            0,
            CFrame.new(_CurrentCamera.CFrame.Position, _CurrentCamera.CFrame.Position + _CurrentCamera.CFrame.RightVector * 1000),
            v65,
            u14,
        } or (p64 == 'Left' and {
            0,
            CFrame.new(_CurrentCamera.CFrame.Position, _CurrentCamera.CFrame.Position - _CurrentCamera.CFrame.RightVector * 1000),
            v65,
            u14,
        } or p64))))))
    end,
}
local u73 = 'Remote'

function u72.Parry(p74)
    local v75 = u72.Parry_Data(p74)

    if u73 ~= 'Remote' then
        if u73 ~= 'Keypress' then
            if u73 == 'VirtualInput' then
                _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
                task.wait(0.1)
                _VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
            end
        else
            _VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
            task.wait(0.1)
            _VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
        end
    else
        local v76, v77, v78 = pairs(u34)

        while true do
            local v79

            v78, v79 = v76(v77, v78)

            if v78 == nil then
                break
            end

            v78:FireServer(v79, u25, v75[1], v75[2], v75[3], v75[4])
        end
    end
    if u36 > 7 then
        return false
    end

    u36 = u36 + 1

    task.delay(0.5, function()
        if u36 > 0 then
            u36 = u36 - 1
        end
    end)
end

local u80 = 0
local u81 = tick()

function u72.Linear_Interpolation(p82, p83, p84)
    return p82 + (p83 - p82) * p84
end

local u85 = {}
local u86 = tick()
local _Runtime = workspace.Runtime

function u72.Is_Curved()
    local v88 = u72.Get_Ball()

    if not v88 then
        return false
    end

    local _zoomies = v88:FindFirstChild('zoomies')

    if not _zoomies then
        return false
    end

    local v90 = game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValue()
    local _VectorVelocity = _zoomies.VectorVelocity
    local _Unit = _VectorVelocity.Unit
    local _Unit2 = (_LocalPlayer2.Character.PrimaryPart.Position - v88.Position).Unit
    local v94 = _Unit2:Dot(_Unit)
    local _Magnitude = _VectorVelocity.Magnitude
    local v96 = math.min(_Magnitude / 50, 50)
    local v97 = 50 * math.max(v94, 0)
    local v98 = v94 - _Unit2:Dot((_Unit - _VectorVelocity).Unit)
    local v99 = 0.3 - v90 / 1000
    local _Magnitude2 = (_LocalPlayer2.Character.PrimaryPart.Position - v88.Position).Magnitude
    local v101 = _Magnitude2 / _Magnitude - v90 / 1000
    local v102 = _Magnitude > 150
    local v103 = 12 - math.min(_Magnitude2 / 1000, 12) + v97 + v96

    table.insert(u85, _VectorVelocity)

    if #u85 > 4 then
        table.remove(u85, 1)
    end
    if v102 and v90 / 15 < v101 then
        v103 = math.max(v103 - 12, 12)
    end
    if _Magnitude2 < v103 then
        return false
    end
    if tick() - u86 < v101 / 1.2 then
        return true
    end
    if v98 < v99 then
        return true
    end

    local v104 = math.rad(math.asin(v94))

    u80 = u72.Linear_Interpolation(u80, v104, 0.9)

    if u80 < 0.015 then
        u81 = tick()
    end
    if tick() - u81 < v101 / 1.2 then
        return true
    end
    if #u85 == 4 then
        local v105 = v94 - _Unit2:Dot((_Unit - u85[1].Unit).Unit)
        local v106 = v94 - _Unit2:Dot((_Unit - u85[2].Unit).Unit)

        if v105 < v99 or v106 < v99 then
            return true
        end
    end

    return tick() - u81 < v101 / 1.2 and true or v94 < v99
end

local u107 = nil

function u72.Closest_Player()
    local _huge = math.huge
    local v109, v110, v111 = pairs(workspace.Alive:GetChildren())

    while true do
        local v112

        v111, v112 = v109(v110, v111)

        if v111 == nil then
            break
        end
        if tostring(v112) ~= tostring(_LocalPlayer2) then
            local v113 = _LocalPlayer2:DistanceFromCharacter(v112.PrimaryPart.Position)

            if v113 < _huge then
                u107 = v112
                _huge = v113
            end
        end
    end

    return u107
end
function u72.Get_Entity_Properties(_)
    u72.Closest_Player()

    return u107 and {
        Velocity = u107.PrimaryPart.Velocity,
        Direction = (_LocalPlayer2.Character.PrimaryPart.Position - u107.PrimaryPart.Position).Unit,
        Distance = (_LocalPlayer2.Character.PrimaryPart.Position - u107.PrimaryPart.Position).Magnitude,
    } or false
end
function u72.Get_Ball_Properties(_)
    local v114 = u72.Get_Ball()
    local _zero = Vector3.zero
    local _Unit3 = (_LocalPlayer2.Character.PrimaryPart.Position - v114.Position).Unit

    return {
        Velocity = _zero,
        Direction = _Unit3,
        Distance = (_LocalPlayer2.Character.PrimaryPart.Position - v114.Position).Magnitude,
        Dot = _Unit3:Dot(_zero.Unit),
    }
end
function u72.Spam_Service(p117)
    local v118 = u72.Get_Ball()

    if not v118 then
        return false
    end

    u72.Closest_Player()

    local v119 = 0
    local _AssemblyLinearVelocity = v118.AssemblyLinearVelocity
    local _Magnitude3 = _AssemblyLinearVelocity.Magnitude
    local v122 = (_LocalPlayer2.Character.PrimaryPart.Position - v118.Position).Unit:Dot(_AssemblyLinearVelocity.Unit)
    local v123 = _LocalPlayer2:DistanceFromCharacter(u107.PrimaryPart.Position)
    local v124 = p117.Ping + math.min(_Magnitude3 / 6.5, 95)

    if v124 < p117.Entity_Properties.Distance then
        return v119
    end
    if v124 < p117.Ball_Properties.Distance then
        return v119
    end
    if v124 < v123 then
        return v119
    end

    local v125 = 5 - math.min(_Magnitude3 / 5, 5)

    return v124 - math.clamp(v122, -1, 0) * v125
end

local u126 = false

local function u128()
    local v127 = _LocalPlayer

    if v127 then
        v127 = _LocalPlayer.Character
    end

    return v127
end
local function u130()
    local v129 = u128()

    if v129 then
        v129 = v129.PrimaryPart
    end

    return v129
end
local function u136()
    local _Balls = _Workspace:FindFirstChild('Balls')

    if _Balls then
        local v132, v133, v134 = ipairs(_Balls:GetChildren())

        while true do
            local v135

            v134, v135 = v132(v133, v134)

            if v134 == nil then
                break
            end
            if not v135.Anchored then
                return v135
            end
        end
    end

    return nil
end
local function u139()
    local v137 = u136()

    if not v137 then
        return 15
    end

    local _Magnitude4 = v137.Velocity.Magnitude

    return math.clamp(_Magnitude4 / 2.4 + 10, 15, 200)
end

local _Part = Instance.new('Part')

_Part.Shape = Enum.PartType.Ball
_Part.Anchored = true
_Part.CanCollide = false
_Part.Material = Enum.Material.ForceField
_Part.Transparency = 0.5
_Part.Parent = _Workspace
_Part.Size = Vector3.new(0, 0, 0)

local function u142(p141)
    u126 = p141

    if not p141 then
        _Part.Size = Vector3.new(0, 0, 0)
    end
end

_RunService.RenderStepped:Connect(function()
    if u126 then
        local v143 = u130()

        if v143 and u136() then
            local v144 = u139()
            local _Highlight = v143:FindFirstChild('Highlight')

            _Part.Size = Vector3.new(v144, v144, v144)
            _Part.CFrame = v143.CFrame
            _Part.Color = _Highlight and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(255, 255, 255)
        else
            _Part.Size = Vector3.new(0, 0, 0)
        end
    end
end)

local u146 = {}
local u147 = nil
local u148 = false
local u149 = nil

function ManualSpam()
    if u149 then
        u149:Destroy()

        u149 = nil
    else
        u149 = Instance.new('ScreenGui')
        u149.Name = 'MauaulSpam'
        u149.Parent = game.CoreGui
        u149.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        u149.ResetOnSpawn = false

        local _Frame = Instance.new('Frame')

        _Frame.Name = 'Main'
        _Frame.Parent = u149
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
        u149.Name = 'MauaulSpam'
        u149.Parent = game.CoreGui
        u149.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        u149.ResetOnSpawn = false
        _Frame.Name = 'Main'
        _Frame.Parent = u149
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

        local function v188()
            local _LocalScript = Instance.new('LocalScript', _TextButton)
            local _Parent = _LocalScript.Parent
            local _UIGradient2 = _Parent.UIGradient
            local _IndercantorBlahblah = _LocalScript.Parent.Parent.IndercantorBlahblah
            local _UserInputService2 = game:GetService('UserInputService')
            local _RunService2 = game:GetService('RunService')
            local u169 = {
                ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
                ColorSequenceKeypoint.new(0.75, Color3.fromRGB(0, 255, 0)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
            }
            local u170 = {
                ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
                ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 0, 0)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
            }
            local u171 = u170
            local u172 = u169
            local u173 = false
            local u174 = false
            local u175 = 1
            local u176 = nil

            local function u177()
                u174 = true
                u176 = tick()
            end

            _RunService2.Heartbeat:Connect(function()
                if u174 then
                    local v178 = tick() - u176
                    local v179 = math.clamp(v178 / u175, 0, 1)
                    local v180 = {}

                    for v181 = 1, #u171 do
                        local _Value = u171[v181].Value
                        local _Value2 = u172[v181].Value

                        v180[v181] = ColorSequenceKeypoint.new(u171[v181].Time, _Value:Lerp(_Value2, v179))
                    end

                    _UIGradient2.Color = ColorSequence.new(v180)

                    if v179 >= 1 then
                        u174 = false

                        local v184 = u172

                        u172 = u171
                        u171 = v184
                    end
                end
            end)

            local function u185()
                if not u174 then
                    u173 = not u173

                    if u173 then
                        u172 = u169
                        _IndercantorBlahblah.BackgroundColor3 = Color3.new(0, 1, 0)
                    else
                        u172 = u170
                        _IndercantorBlahblah.BackgroundColor3 = Color3.new(1, 0, 0)
                    end

                    u177()
                end
            end

            _Parent.MouseButton1Click:Connect(u185)
            _UserInputService2.InputBegan:Connect(function(p186, p187)
                if not p187 then
                    if p186.KeyCode == Enum.KeyCode.E then
                        u185()
                    end
                end
            end)
            _RunService2.PreSimulation:Connect(function()
                if u173 then
                    for _ = 1, 1 do
                        u72.Parry('Custom')
                    end
                end
            end)
        end

        coroutine.wrap(v188)()

        local function v203()
            local _LocalScript2 = Instance.new('LocalScript', _Frame)
            local _UserInputService3 = game:GetService('UserInputService')
            local _Parent2 = _LocalScript2.Parent
            local u192 = nil
            local u193 = nil
            local u194 = nil
            local u195 = nil

            local function u199(p196)
                local v197 = p196.Position - u194
                local v198 = UDim2.new(u195.X.Scale, u195.X.Offset + v197.X, u195.Y.Scale, u195.Y.Offset + v197.Y)

                game:GetService('TweenService'):Create(_Parent2, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = v198}):Play()
            end

            _Parent2.InputBegan:Connect(function(p200)
                if p200.UserInputType == Enum.UserInputType.MouseButton1 or p200.UserInputType == Enum.UserInputType.Touch then
                    u192 = true
                    u194 = p200.Position
                    u195 = _Parent2.Position

                    p200.Changed:Connect(function()
                        if p200.UserInputState == Enum.UserInputState.End then
                            u192 = false
                        end
                    end)
                end
            end)
            _Parent2.InputChanged:Connect(function(p201)
                if p201.UserInputType == Enum.UserInputType.MouseMovement or p201.UserInputType == Enum.UserInputType.Touch then
                    u193 = p201
                end
            end)
            _UserInputService3.InputChanged:Connect(function(p202)
                if u192 and p202 == u193 then
                    u199(p202)
                end
            end)
        end

        coroutine.wrap(v203)()
    end
end

ManualSpam()

local v207 = (function(p204)
    local v205, v206 = pcall(function()
        return loadstring(game:HttpGet(p204))()
    end)

    if v205 then
        return v206
    end

    warn('Failed to load library from ' .. p204)

    return nil
end)('https://pastebin.com/raw/xQYJBXsf').__init()
local _Home = v207.create_tab('Home')
local _Main = v207.create_tab('Main')
local _Misc = v207.create_tab('Misc')
local _Credits = v207.create_tab('Credits')

_Home.create_title({
    name = 'Blade Ball',
    section = 'left',
})
_Home.create_image({
    image = 'rbxassetid://124408123120792',
    section = 'left',
})
_Home.create_paragraph({
    name = 'Blade Ball',
    title = 'This utility script is made for Blade Ball ',
    section = 'left',
})
_Home.create_title({
    name = 'Frostware',
    section = 'right',
})
_Home.create_image({
    image = 'rbxassetid://82426319116750',
    section = 'right',
})
_Home.create_paragraph({
    name = 'Frostware',
    title = 'Frosware Blade Ball made by Fsploit',
    section = 'right',
})
_Home.create_button({
    name = 'Discord Server',
    section = 'right',
    callback = function()
        setclipboard('https://discord.gg/GetFrost')
    end,
})
_Main.create_title({
    name = ' Combat',
    section = 'left',
})

local v229 = {
    name = 'Auto Parry',
    description = 'Automatically parries the ball',
    flag = 'pr',
    enabled = false,
    section = 'left',
    callback = function(p212)
        if p212 then
            u146['Auto Parry'] = _RunService.PreSimulation:Connect(function()
                local v213 = u72.Get_Ball()
                local v214 = u72.Get_Balls()
                local v215, v216, v217 = pairs(v214)

                while true do
                    local v218

                    v217, v218 = v215(v216, v217)

                    if v217 == nil then
                        break
                    end
                    if not v218 then
                        repeat
                            task.wait()
                        until u72.Get_Balls()

                        return
                    end

                    local _zoomies2 = v218:FindFirstChild('zoomies')

                    if not _zoomies2 then
                        return
                    end

                    v218:GetAttributeChangedSignal('target'):Once(function()
                        u148 = false
                    end)

                    if u148 then
                        return
                    end

                    local _target = v218:GetAttribute('target')
                    local _target2 = v213:GetAttribute('target')
                    local _VectorVelocity2 = _zoomies2.VectorVelocity
                    local _Magnitude5 = (_LocalPlayer2.Character.PrimaryPart.Position - v218.Position).Magnitude
                    local _Magnitude6 = _VectorVelocity2.Magnitude
                    local v225 = game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValue() / 10
                    local v226 = _Magnitude6 / 3.25 + v225
                    local v227 = u72.Is_Curved()

                    if _target == tostring(_LocalPlayer2) and u6 then
                        if tick() - u7 > 0.6 then
                            u7 = tick()
                            u6 = false
                        end

                        return
                    end
                    if _target2 == tostring(_LocalPlayer2) and v227 then
                        return
                    end
                    if _target == tostring(_LocalPlayer2) and _Magnitude5 <= v226 then
                        u72.Parry(u147)

                        u148 = true
                    end

                    local v228 = tick()

                    repeat
                        _RunService.PreSimulation:Wait()
                    until tick() - v228 >= 1 or not u148

                    u148 = false
                end
            end)
        elseif u146['Auto Parry'] then
            u146['Auto Parry']:Disconnect()

            u146['Auto Parry'] = nil
        end
    end,
}

_Main.create_description_toggle(v229)

local v241 = {
    name = 'Auto Spam',
    description = 'Automatically Spams the ball',
    flag = 'Spams',
    enabled = false,
    section = 'left',
    callback = function(p230)
        if p230 then
            u146['Auto Spam'] = _RunService.PreSimulation:Connect(function()
                local v231 = u72.Get_Ball()

                if v231 then
                    local _zoomies3 = v231:FindFirstChild('zoomies')

                    if _zoomies3 then
                        u72.Closest_Player()

                        local v233 = game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValue()
                        local v234 = math.clamp(v233 / 10, 10, 16)
                        local v235 = u72
                        local v236 = {
                            Ball_Properties = u72:Get_Ball_Properties(),
                            Entity_Properties = v235:Get_Entity_Properties(),
                            Ping = v234,
                        }
                        local v237 = u72.Spam_Service(v236)
                        local v238 = _LocalPlayer2:DistanceFromCharacter(v231.Position)
                        local v239 = _LocalPlayer2:DistanceFromCharacter(u107.PrimaryPart.Position);

                        (_LocalPlayer2.Character.PrimaryPart.Position - v231.Position).Unit:Dot(_zoomies3.VectorVelocity.Unit)

                        local v240 = _Alive:FindFirstChild(v231:GetAttribute('target'))

                        if v240 then
                            if v237 >= v239 and v237 >= v238 then
                                _LocalPlayer2:DistanceFromCharacter(v240.PrimaryPart.Position)

                                if v238 <= v237 and u36 > 1 then
                                    u72.Parry(u147)
                                end
                            end
                        else
                            return
                        end
                    else
                        return
                    end
                else
                    return
                end
            end)
        elseif u146['Auto Spam'] then
            u146['Auto Spam']:Disconnect()

            u146['Auto Spam'] = nil
        end
    end,
}

_Main.create_description_toggle(v241)

local v243 = {
    name = 'Curve Position',
    flag = 'po',
    section = 'left',
    option = 'Custom',
    options = {
        'Custom',
        'Random',
        'Backwards',
        'Straight',
        'Up',
        'Right',
        'Left',
    },
    callback = function(p242)
        u147 = p242
    end,
}

_Main.create_dropdown(v243)
_Main.create_title({
    name = ' Frame',
    section = 'left',
})
_Main.create_slider({
    name = 'Customise Fps',
    flag = 'fps',
    section = 'left',
    value = 150,
    minimum_value = 0,
    maximum_value = 500,
    callback = function(p244)
        setfpscap(p244)
    end,
})
_Main.create_title({
    name = ' Parry Settings',
    section = 'right',
})

local v246 = {
    name = 'Parry Method',
    flag = 'meyh',
    section = 'right',
    option = 'Remote',
    options = {
        'Remote',
        'Keypress',
    },
    callback = function(p245)
        u73 = p245
    end,
}

_Main.create_dropdown(v246)

u73 = 'Remote'

_Main.create_slider({
    name = 'Parry Accuracy',
    flag = 'sli',
    section = 'right',
    value = 50,
    minimum_value = 0,
    maximum_value = 100,
    callback = function(p247)
        local v248 = p247 / 5.5

        getgenv().Parry_Accuracy = v248
    end,
})
_Main.create_title({
    name = ' Spam Settings',
    section = 'right',
})
_Main.create_description_toggle({
    name = 'Manual Spam',
    description = 'An Gui that lets you spam manually',
    flag = 'zp',
    enabled = false,
    section = 'right',
    callback = function(_)
        ManualSpam()
    end,
})
_Main.create_title({
    name = 'Visualizer',
    section = 'left',
})

local v250 = {
    name = 'Enebled',
    description = "Views the auto parry's range",
    flag = 'visualis',
    enabled = false,
    section = 'left',
    callback = function(p249)
        u142(p249)
    end,
}

_Main.create_description_toggle(v250)
_Main.create_title({
    name = 'Debug Mode',
    section = 'left',
})
_Main.create_button({
    name = 'Pressed',
    section = 'left',
    callback = function()
        local v251 = loadstring(game:HttpGet('https://pastebin.com/raw/XbALfs0V', true))():Init()
        local _RunService3 = game:GetService('RunService')
        local _LocalPlayer3 = game:GetService('Players').LocalPlayer
        local _FPSNil = v251:AddDebugLabel('FPS: Nil')
        local _PingNil = v251:AddDebugLabel('Ping: Nil')
        local _BallSpeedNil = v251:AddDebugLabel('Ball Speed: Nil')

        local function u262()
            local _Balls2 = game.Workspace:FindFirstChild('Balls')

            if _Balls2 then
                local v258, v259, v260 = ipairs(_Balls2:GetChildren())

                while true do
                    local v261

                    v260, v261 = v258(v259, v260)

                    if v260 == nil then
                        break
                    end
                    if not v261.Anchored then
                        return v261
                    end
                end
            end

            return nil
        end

        _RunService3.Heartbeat:Connect(function()
            _FPSNil:UpdateLabel('FPS: ' .. math.floor(1 / _RunService3.Heartbeat:Wait()))

            local v263 = _LocalPlayer3

            _PingNil:UpdateLabel('Ping: ' .. math.floor(v263:GetNetworkPing() * 1000) .. 'ms')

            local v264 = u262()

            if v264 then
                local _Magnitude7 = v264.Velocity.Magnitude

                _BallSpeedNil:UpdateLabel('Ball Speed: ' .. math.floor(_Magnitude7))
            else
                _BallSpeedNil:UpdateLabel('Ball Speed: Nil')
            end
        end)
    end,
})
_Misc.create_title({
    name = ' Emotes',
    section = 'right',
})

local v267 = {
    name = 'Enebled',
    description = 'Makes your character do the emotes',
    flag = 'Animations_Toggle',
    enabled = false,
    section = 'right',
    callback = function(p266)
        getgenv().Animations = p266

        if getgenv().Animations then
            u146.Animations = _RunService.Heartbeat:Connect(function()
                if _LocalPlayer2.Character.PrimaryPart then
                    if _LocalPlayer2.Character.PrimaryPart.AssemblyLinearVelocity.Magnitude <= 30 then
                        if not u35.track and u35.current then
                            u72.Play_Animation(u35.current)
                        end
                    elseif u35.track then
                        u35.track:Stop()
                        u35.track:Destroy()

                        u35.track = nil
                    end
                end
            end)
        else
            if u35.track then
                u35.track:Stop()
                u35.track:Destroy()

                u35.track = nil
            end
            if u146.Animations then
                u146.Animations:Disconnect()

                u146.Animations = nil
            end
        end
    end,
}

_Misc.create_description_toggle(v267)

local v269 = {
    name = 'Animation',
    flag = 'Selected_Animation',
    section = 'right',
    option = '',
    options = v42,
    callback = function(p268)
        u72.Play_Animation(p268)
    end,
}

_Misc.create_dropdown(v269)
_Misc.create_title({
    name = ' Strafe',
    section = 'left',
})

local v275 = {
    name = 'Enebled',
    description = 'Makes you walk fast',
    flag = 'strafe',
    enabled = false,
    section = 'left',
    callback = function(p270)
        if p270 then
            u146.Strafe = _RunService.Heartbeat:Connect(function(p271)
                if _LocalPlayer2.Character and _LocalPlayer2.Character.PrimaryPart then
                    local _Humanoid = _LocalPlayer2.Character:FindFirstChild('Humanoid')

                    if _Humanoid and _Humanoid.MoveDirection.Magnitude ~= 0 then
                        local v273 = strafe_speed * 2
                        local v274 = _Humanoid.MoveDirection * v273 * p271

                        _LocalPlayer2.Character:TranslateBy(v274)
                    end
                else
                    return
                end
            end)
        elseif u146.Strafe then
            u146.Strafe:Disconnect()

            u146.Strafe = nil
        end
    end,
}

_Misc.create_description_toggle(v275)
_Misc.create_slider({
    name = 'Speed',
    flag = 'strafespeed',
    section = 'left',
    value = 2,
    minimum_value = 1,
    maximum_value = 40,
    callback = function(p276)
        strafe_speed = tonumber(p276)
    end,
})
_Misc.create_title({
    name = ' BHop',
    section = 'right',
})

local v279 = {
    name = 'Enebled',
    description = 'Automatically parries the opponent',
    flag = 'BHop_Toggle',
    enabled = false,
    section = 'right',
    callback = function(p277)
        if p277 then
            u146.BHop = _RunService.PostSimulation:Connect(function()
                if _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('Humanoid') then
                    local _Humanoid2 = _LocalPlayer2.Character.Humanoid

                    if _Humanoid2 and _Humanoid2:GetState() ~= Enum.HumanoidStateType.Freefall then
                        if _Humanoid2.MoveDirection.Magnitude > 0 and _Humanoid2.FloorMaterial ~= Enum.Material.Air then
                            _Humanoid2:ChangeState(Enum.HumanoidStateType.Jumping)
                        end
                    end
                else
                    return
                end
            end)
        elseif u146.BHop then
            u146.BHop:Disconnect()

            u146.BHop = nil
        end
    end,
}

_Misc.create_description_toggle(v279)
_Misc.create_title({
    name = ' No Render',
    section = 'left',
})
_Misc.create_description_toggle({
    name = 'Enebled',
    description = 'Removes every sfx amd optimise the fps',
    flag = 'No_Render_Toggle',
    enabled = false,
    section = 'left',
    callback = function(p280)
        _LocalPlayer2.PlayerScripts.EffectScripts.ClientFX.Disabled = p280

        if p280 then
            Norender = workspace.Runtime.ChildAdded:Connect(function(p281)
                u33:AddItem(p281, 0)
            end)
        elseif Norender then
            Norender:Disconnect()

            Norender = nil
        end
    end,
})
_Credits.create_paragraph({
    name = 'Fsploit',
    title = 'Creator of the utility script',
    section = 'left',
})
_Credits.create_paragraph({
    name = 'Tevfn',
    title = 'Creator of the Ui in this script',
    section = 'left',
})
_Credits.create_paragraph({
    name = 'Vsty',
    title = 'Created The bypass method',
    section = 'left',
})
_Credits.create_paragraph({
    name = 'Lunar',
    title = 'Obfuscated the code using luraph',
    section = 'left',
})
_Credits.create_image({
    image = 'rbxassetid://82426319116750',
    section = 'right',
})
_Credits.create_paragraph({
    name = 'Credits',
    title = 'People that are mentioned in this tab contrubuted om our script',
    section = 'right',
})
_ReplicatedStorage.Remotes.ParrySuccessAll.OnClientEvent:Connect(function(_, p282)
    if p282.Parent and (p282.Parent ~= _LocalPlayer2.Character and p282.Parent.Parent ~= workspace.Alive) then
        return
    else
        u72.Closest_Player()

        if u72.Get_Ball() then
            if u15 then
                u15:Stop()
            end
        else
            return
        end
    end
end)
_ReplicatedStorage.Remotes.ParrySuccess.OnClientEvent:Connect(function()
    if _LocalPlayer2.Character.Parent == workspace.Alive then
        if u15 then
            u15:Stop()
        end
    else
        return
    end
end)
_Runtime.ChildAdded:Connect(function(p283)
    if p283.Name == 'Tornado' then
        u7 = tick()
        u6 = true
    end
end)
workspace.Balls.ChildAdded:Connect(function()
    u148 = false
end)
workspace.Balls.ChildRemoved:Connect(function()
    u36 = 0
    u148 = false

    if u146['Target Change'] then
        u146['Target Change']:Disconnect()

        u146['Target Change'] = nil
    end
end)
