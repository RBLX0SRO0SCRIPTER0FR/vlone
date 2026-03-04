
repeat
    task.wait()
until game:IsLoaded()

local _LocalPlayer = game:GetService('Players').LocalPlayer
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local u3 = false
local u4 = tick()
local _UserInputService = game:GetService('UserInputService')
local u6 = _UserInputService:GetLastInputType()
local _Debris = game:GetService('Debris')
local _RunService = game:GetService('RunService')
local _Alive = workspace.Alive
local u10 = nil
local u11 = nil
local u12 = {}
local u13 = nil

task.spawn(function()
    local v14, v15, v16 = pairs(getgc())

    while true do
        local v17

        v16, v17 = v14(v15, v16)

        if v16 == nil then
            break
        end
        if type(v17) == 'function' and (islclosure(v17) and debug.getupvalues(v17)) then
            local v18 = debug.getprotos(v17)
            local v19 = debug.getupvalues(v17)
            local v20 = debug.getconstants(v17)

            if #v18 == 4 and (#v19 == 24 and #v20 == 104) then
                u12[debug.getupvalue(v17, 16)] = debug.getconstant(v17, 62)
                u13 = debug.getupvalue(v17, 17)
                u12[debug.getupvalue(v17, 18)] = debug.getconstant(v17, 64)
                u12[debug.getupvalue(v17, 19)] = debug.getconstant(v17, 65)

                break
            end
        end
    end
end)

local u21 = u13

function create_animation(p22, p23, p24)
    local v25 = game:GetService('TweenService'):Create(p22, p23, p24)

    v25:Play()
    task.wait(p23.Time)
    _Debris:AddItem(v25, 0)
    v25:Destroy()
end

local v26, v27, v28 = pairs(game:GetService('ReplicatedStorage').Misc.Emotes:GetChildren())
local u29 = u12
local u30 = _Debris
local u31 = {
    storage = {},
    current = nil,
    track = nil,
}
local u32 = 0

while true do
    local v33, v34 = v26(v27, v28)

    if v33 == nil then
        break
    end

    v28 = v33

    if v34:IsA('Animation') and v34:GetAttribute('EmoteName') then
        local _EmoteName = v34:GetAttribute('EmoteName')

        u31.storage[_EmoteName] = v34
    end
end

local v36, v37, v38 = pairs(u31.storage)
local v39 = {}

while true do
    v38 = v36(v37, v38)

    if v38 == nil then
        break
    end

    table.insert(v39, v38)
end

table.sort(v39)
game:GetService('RbxAnalyticsService'):GetClientId()

local u73 = {
    Parry_Animation = function()
        local _GrabParry = game:GetService('ReplicatedStorage').Shared.SwordAPI.Collection.Default:FindFirstChild('GrabParry')
        local _CurrentlyEquippedSword = _LocalPlayer.Character:GetAttribute('CurrentlyEquippedSword')

        if _CurrentlyEquippedSword then
            if _GrabParry then
                local v42 = game:GetService('ReplicatedStorage').Shared.ReplicatedInstances.Swords.GetSword:Invoke(_CurrentlyEquippedSword)

                if v42 and v42.AnimationType then
                    local v43, v44, v45 = pairs(game:GetService('ReplicatedStorage').Shared.SwordAPI.Collection:GetChildren())

                    while true do
                        local v46

                        v45, v46 = v43(v44, v45)

                        if v45 == nil then
                            break
                        end
                        if v46.Name == v42.AnimationType and (v46:FindFirstChild('GrabParry') or v46:FindFirstChild('Grab')) then
                            _GrabParry = v46[v46:FindFirstChild('Grab') and 'Grab' or 'GrabParry']
                        end
                    end

                    u11 = _LocalPlayer.Character.Humanoid.Animator:LoadAnimation(_GrabParry)

                    u11:Play()
                end
            else
                return
            end
        else
            return
        end
    end,
    Play_Animation = function(p47)
        local v48 = u31.storage[p47]

        if not v48 then
            return false
        end

        local _Animator = _LocalPlayer.Character.Humanoid.Animator

        if u31.track then
            u31.track:Stop()
        end

        u31.track = _Animator:LoadAnimation(v48)

        u31.track:Play()

        u31.current = p47
    end,
    Get_Balls = function()
        local v50, v51, v52 = pairs(workspace.Balls:GetChildren())
        local v53 = {}

        while true do
            local v54

            v52, v54 = v50(v51, v52)

            if v52 == nil then
                break
            end
            if v54:GetAttribute('realBall') then
                v54.CanCollide = false

                table.insert(v53, v54)
            end
        end

        return v53
    end,
    Get_Ball = function()
        local v55, v56, v57 = pairs(workspace.Balls:GetChildren())

        while true do
            local v58

            v57, v58 = v55(v56, v57)

            if v57 == nil then
                break
            end
            if v58:GetAttribute('realBall') then
                v58.CanCollide = false

                return v58
            end
        end
    end,
    Parry_Data = function(p59)
        local v60 = {}
        local _CurrentCamera = workspace.CurrentCamera

        if u6 == Enum.UserInputType.MouseButton1 or (Enum.UserInputType.MouseButton2 or u6 == Enum.UserInputType.Keyboard) then
            local v62 = _UserInputService:GetMouseLocation()

            u10 = {
                v62.X,
                v62.Y,
            }
        else
            u10 = {
                _CurrentCamera.ViewportSize.X / 2,
                _CurrentCamera.ViewportSize.Y / 2,
            }
        end

        local v63, v64, v65 = pairs(workspace.Alive:GetChildren())

        while true do
            local v66

            v65, v66 = v63(v64, v65)

            if v65 == nil then
                break
            end

            v60[tostring(v66)] = _CurrentCamera:WorldToScreenPoint(v66.PrimaryPart.Position)
        end

        return p59 == 'Custom' and {
            0,
            _CurrentCamera.CFrame,
            v60,
            u10,
        } or (p59 == 'Backwards' and {
            0,
            CFrame.new(_CurrentCamera.CFrame.Position, _CurrentCamera.CFrame.Position + -_CurrentCamera.CFrame.LookVector * 1000),
            v60,
            u10,
        } or (p59 == 'Random' and {
            0,
            CFrame.new(_CurrentCamera.CFrame.Position, Vector3.new(math.random(-3000, 3000), math.random(-3000, 3000), math.random(-3000, 3000))),
            v60,
            u10,
        } or p59))
    end,
    Parry = function(p67)
        local v68 = u73.Parry_Data(p67)
        local v69, v70, v71 = pairs(u29)

        while true do
            local v72

            v71, v72 = v69(v70, v71)

            if v71 == nil then
                break
            end

            v71:FireServer(v72, u21, v68[1], v68[2], v68[3], v68[4])
        end

        if u32 > 7 then
            return false
        end

        u32 = u32 + 1

        task.delay(0.5, function()
            if u32 > 0 then
                u32 = u32 - 1
            end
        end)
    end,
}
local u74 = 0
local u75 = tick()

function u73.Linear_Interpolation(p76, p77, p78)
    return p76 + (p77 - p76) * p78
end

local u79 = {}
local u80 = tick()
local _Runtime = workspace.Runtime

function u73.Is_Curved()
    local v82 = u73.Get_Ball()

    if not v82 then
        return false
    end

    local _zoomies = v82:FindFirstChild('zoomies')

    if not _zoomies then
        return false
    end

    local v84 = game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValue()
    local _VectorVelocity = _zoomies.VectorVelocity
    local _Unit = _VectorVelocity.Unit
    local _Unit2 = (_LocalPlayer.Character.PrimaryPart.Position - v82.Position).Unit
    local v88 = _Unit2:Dot(_Unit)
    local _Magnitude = _VectorVelocity.Magnitude
    local v90 = math.min(_Magnitude / 100, 40)
    local v91 = 40 * math.max(v88, 0)
    local v92 = v88 - _Unit2:Dot((_Unit - _VectorVelocity).Unit)
    local v93 = 0.5 - v84 / 1000
    local _Magnitude2 = (_LocalPlayer.Character.PrimaryPart.Position - v82.Position).Magnitude
    local v95 = _Magnitude2 / _Magnitude - v84 / 1000
    local v96 = _Magnitude > 100
    local v97 = 15 - math.min(_Magnitude2 / 1000, 15) + v91 + v90

    table.insert(u79, _VectorVelocity)

    if #u79 > 4 then
        table.remove(u79, 1)
    end
    if v96 and v84 / 10 < v95 then
        v97 = math.max(v97 - 15, 15)
    end
    if _Magnitude2 < v97 then
        return false
    end
    if tick() - u80 < v95 / 1.5 then
        return true
    end
    if v92 < v93 then
        return true
    end

    local v98 = math.rad(math.asin(v88))

    u74 = u73.Linear_Interpolation(u74, v98, 0.8)

    if u74 < 0.018 then
        u75 = tick()
    end
    if tick() - u75 < v95 / 1.5 then
        return true
    end
    if #u79 == 4 then
        local v99 = v88 - _Unit2:Dot((_Unit - u79[1].Unit).Unit)
        local v100 = v88 - _Unit2:Dot((_Unit - u79[2].Unit).Unit)

        if v99 < v93 or v100 < v93 then
            return true
        end
    end

    return tick() - u75 < v95 / 1.5 and true or v88 < v93
end

local u101 = nil

function u73.Closest_Player()
    local _huge = math.huge
    local v103, v104, v105 = pairs(workspace.Alive:GetChildren())

    while true do
        local v106

        v105, v106 = v103(v104, v105)

        if v105 == nil then
            break
        end
        if tostring(v106) ~= tostring(_LocalPlayer) then
            local v107 = _LocalPlayer:DistanceFromCharacter(v106.PrimaryPart.Position)

            if v107 < _huge then
                u101 = v106
                _huge = v107
            end
        end
    end

    return u101
end
function u73.Get_Entity_Properties(_)
    u73.Closest_Player()

    return u101 and {
        Velocity = u101.PrimaryPart.Velocity,
        Direction = (_LocalPlayer.Character.PrimaryPart.Position - u101.PrimaryPart.Position).Unit,
        Distance = (_LocalPlayer.Character.PrimaryPart.Position - u101.PrimaryPart.Position).Magnitude,
    } or false
end
function u73.Get_Ball_Properties(_)
    local v108 = u73.Get_Ball()
    local _zero = Vector3.zero
    local _Unit3 = (_LocalPlayer.Character.PrimaryPart.Position - v108.Position).Unit

    return {
        Velocity = _zero,
        Direction = _Unit3,
        Distance = (_LocalPlayer.Character.PrimaryPart.Position - v108.Position).Magnitude,
        Dot = _Unit3:Dot(_zero.Unit),
    }
end
function u73.Spam_Service(p111)
    local v112 = u73.Get_Ball()

    if not v112 then
        return false
    end

    u73.Closest_Player()

    local v113 = 0
    local _AssemblyLinearVelocity = v112.AssemblyLinearVelocity
    local _Magnitude3 = _AssemblyLinearVelocity.Magnitude
    local v116 = (_LocalPlayer.Character.PrimaryPart.Position - v112.Position).Unit:Dot(_AssemblyLinearVelocity.Unit)
    local v117 = _LocalPlayer:DistanceFromCharacter(u101.PrimaryPart.Position)
    local v118 = p111.Ping + math.min(_Magnitude3 / 6.5, 95)

    if v118 < p111.Entity_Properties.Distance then
        return v113
    end
    if v118 < p111.Ball_Properties.Distance then
        return v113
    end
    if v118 < v117 then
        return v113
    end

    local v119 = 5 - math.min(_Magnitude3 / 5, 5)

    return v118 - math.clamp(v116, -1, 0) * v119
end

local u120 = {}
local u121 = nil
local u122 = false
local v123 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()

loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()

local v124 = {
    Main = v123:CreateWindow({
        Title = 'Ass V2',
        SubTitle = '\u{fffd}\u{fffd}',
        TabWidth = 160,
        Size = UDim2.fromOffset(500, 250),
        Acrylic = true,
        Theme = 'Dark',
        MinimizeKey = Enum.KeyCode.LeftControl,
    }):AddTab({
        Title = 'Auto Parry',
        Icon = 'sword',
    }),
}

v124.Main:AddToggle('MyToggle', {
    Title = 'Auto Parry',
    Default = false,
    Callback = function(p125)
        if p125 then
            u120['Auto Parry'] = _RunService.PreSimulation:Connect(function()
                local v126 = u73.Get_Ball()
                local v127 = u73.Get_Balls()
                local v128, v129, v130 = pairs(v127)

                while true do
                    local v131

                    v130, v131 = v128(v129, v130)

                    if v130 == nil then
                        break
                    end
                    if not v131 then
                        repeat
                            task.wait()
                        until u73.Get_Balls()

                        return
                    end

                    local _zoomies2 = v131:FindFirstChild('zoomies')

                    if not _zoomies2 then
                        return
                    end

                    v131:GetAttributeChangedSignal('target'):Once(function()
                        u122 = false
                    end)

                    if u122 then
                        return
                    end

                    local _target = v131:GetAttribute('target')
                    local _target2 = v126:GetAttribute('target')
                    local _VectorVelocity2 = _zoomies2.VectorVelocity
                    local _Magnitude4 = (_LocalPlayer.Character.PrimaryPart.Position - v131.Position).Magnitude
                    local _Magnitude5 = _VectorVelocity2.Magnitude
                    local v138 = game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValue() / 10
                    local v139 = _Magnitude5 / 3.25 + v138
                    local v140 = u73.Is_Curved()

                    if _target == tostring(_LocalPlayer) and u3 then
                        if tick() - u4 > 0.6 then
                            u4 = tick()
                            u3 = false
                        end

                        return
                    end
                    if _target2 == tostring(_LocalPlayer) and v140 then
                        return
                    end
                    if _target == tostring(_LocalPlayer) and _Magnitude4 <= v139 then
                        u73.Parry(u121)

                        u122 = true
                    end

                    local v141 = tick()

                    repeat
                        _RunService.PreSimulation:Wait()
                    until tick() - v141 >= 1 or not u122

                    u122 = false
                end
            end)
        elseif u120['Auto Parry'] then
            u120['Auto Parry']:Disconnect()

            u120['Auto Parry'] = nil
        end
    end,
})
v124.Main:AddDropdown('Dropdown', {
    Title = 'Curve Position',
    Values = {
        'Custom',
        'Backwards',
        'Random',
    },
    Multi = false,
    Default = 1,
}):OnChanged(function(p142)
    u121 = p142
end)
v124.Main:AddSlider('Slider', {
    Title = 'Parry Accuracy',
    Default = 50,
    Min = 0,
    Max = 100,
    Rounding = 1,
    Callback = function(p143)
        local v144 = p143 / 5.5

        getgenv().Parry_Accuracy = v144
    end,
})
v124.Main:AddToggle('MyToggle', {
    Title = 'Auto Spam',
    Default = false,
    Callback = function(p145)
        if p145 then
            u120['Auto Spam'] = _RunService.PreSimulation:Connect(function()
                local v146 = u73.Get_Ball()

                if v146 then
                    local _zoomies3 = v146:FindFirstChild('zoomies')

                    if _zoomies3 then
                        u73.Closest_Player()

                        local v148 = game:GetService('Stats').Network.ServerStatsItem['Data Ping']:GetValue()
                        local v149 = math.clamp(v148 / 10, 10, 16)
                        local v150 = u73
                        local v151 = {
                            Ball_Properties = u73:Get_Ball_Properties(),
                            Entity_Properties = v150:Get_Entity_Properties(),
                            Ping = v149,
                        }
                        local v152 = u73.Spam_Service(v151)
                        local v153 = _LocalPlayer:DistanceFromCharacter(v146.Position)
                        local v154 = _LocalPlayer:DistanceFromCharacter(u101.PrimaryPart.Position);

                        (_LocalPlayer.Character.PrimaryPart.Position - v146.Position).Unit:Dot(_zoomies3.VectorVelocity.Unit)

                        local v155 = _Alive:FindFirstChild(v146:GetAttribute('target'))

                        if v155 then
                            if v152 >= v154 and v152 >= v153 then
                                _LocalPlayer:DistanceFromCharacter(v155.PrimaryPart.Position)

                                if v153 <= v152 and u32 > 1 then
                                    u73.Parry(u121)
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
        elseif u120['Auto Spam'] then
            u120['Auto Spam']:Disconnect()

            u120['Auto Spam'] = nil
        end
    end,
})
v124.Main:AddToggle('MyToggle', {
    Title = 'No Render',
    Default = false,
    Callback = function(p156)
        _LocalPlayer.PlayerScripts.EffectScripts.ClientFX.Disabled = p156

        if p156 then
            u120['No Render'] = workspace.Runtime.ChildAdded:Connect(function(p157)
                u30:AddItem(p157, 0)
            end)
        elseif u120['No Render'] then
            u120['No Render']:Disconnect()

            u120['No Render'] = nil
        end
    end,
})
_ReplicatedStorage.Remotes.ParrySuccessAll.OnClientEvent:Connect(function(_, p158)
    if p158.Parent and (p158.Parent ~= _LocalPlayer.Character and p158.Parent.Parent ~= workspace.Alive) then
        return
    else
        u73.Closest_Player()

        if u73.Get_Ball() then
            if u11 then
                u11:Stop()
            end
        else
            return
        end
    end
end)
_ReplicatedStorage.Remotes.ParrySuccess.OnClientEvent:Connect(function()
    if _LocalPlayer.Character.Parent == workspace.Alive then
        if u11 then
            u11:Stop()
        end
    else
        return
    end
end)
_Runtime.ChildAdded:Connect(function(p159)
    if p159.Name == 'Tornado' then
        u4 = tick()
        u3 = true
    end
end)
workspace.Balls.ChildAdded:Connect(function()
    u122 = false
end)
workspace.Balls.ChildRemoved:Connect(function()
    u32 = 0
    u122 = false

    if u120['Target Change'] then
        u120['Target Change']:Disconnect()

        u120['Target Change'] = nil
    end
end)
