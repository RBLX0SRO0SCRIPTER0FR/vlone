
game:GetService('Players')

local _Workspace = game:GetService('Workspace')

game:GetService('ReplicatedStorage')

local _RunService = game:GetService('RunService')
local u3 = {
    Settings = {
        EnabledBulletTracer = true,
        BulletTracerColor = Color3.fromRGB(255, 0, 0),
        BulletTracerLifetime = 5,
        BulletTracerThickness = 2,
        FadeStartDelay = 0.8,
        MaxTracers = 50,
        RateLimit = 0.02,
    },
    TracerTypes = {
        ['Lightning Bolt'] = 'rbxassetid://12781806168',
        ['Lightning Bolt2'] = 'rbxassetid://7151778302',
        Laser = 'rbxassetid://5864341017',
        ['Red Laser'] = 'rbxassetid://6333823534',
        DNA = 'rbxassetid://6511613786',
    },
    CurrentTracerType = 'Lightning Bolt2',
}
local u4 = {}
local u5 = {}
local u6 = 0
local u7 = {}

local function u27(p8)
    if u3.Settings.EnabledBulletTracer then
        local v9 = os.clock()

        if v9 - u6 >= u3.Settings.RateLimit then
            u6 = v9

            local _Attachment0 = p8.Attachment0
            local _Attachment1 = p8.Attachment1

            if _Attachment0 and _Attachment1 then
                local _WorldPosition = _Attachment0.WorldPosition
                local _WorldPosition2 = _Attachment1.WorldPosition

                if #u5 >= u3.Settings.MaxTracers then
                    local v14 = table.remove(u5, 1)

                    if v14 and v14.Parent then
                        v14:Destroy()
                    end
                end

                local _Part = Instance.new('Part')

                _Part.Size = Vector3.new(1, 1, 1)
                _Part.Transparency = 1
                _Part.CanCollide = false
                _Part.Anchored = true
                _Part.CastShadow = false
                _Part.Parent = workspace.CurrentCamera

                local _Attachment = Instance.new('Attachment')

                _Attachment.WorldPosition = _WorldPosition
                _Attachment.Parent = _Part

                local _Attachment2 = Instance.new('Attachment')

                _Attachment2.WorldPosition = _WorldPosition2
                _Attachment2.Parent = _Part

                local _Beam = Instance.new('Beam')

                _Beam.Attachment0 = _Attachment
                _Beam.Attachment1 = _Attachment2
                _Beam.Width0 = u3.Settings.BulletTracerThickness
                _Beam.Width1 = u3.Settings.BulletTracerThickness
                _Beam.LightEmission = 0.8
                _Beam.LightInfluence = 0
                _Beam.Texture = u3.TracerTypes[u3.CurrentTracerType] or u3.TracerTypes['Lightning Bolt']
                _Beam.TextureSpeed = 0
                _Beam.TextureLength = 1
                _Beam.Color = ColorSequence.new(u3.Settings.BulletTracerColor)
                _Beam.Transparency = NumberSequence.new(0)
                _Beam.Parent = _Part

                local _PointLight = Instance.new('PointLight')

                _PointLight.Color = u3.Settings.BulletTracerColor
                _PointLight.Range = 4
                _PointLight.Brightness = 1
                _PointLight.Parent = _Part

                table.insert(u5, _Part)
                task.spawn(function()
                    local v20 = os.clock()
                    local _ = v20 + u3.Settings.FadeStartDelay
                    local v21 = v20 + u3.Settings.BulletTracerLifetime

                    task.wait(u3.Settings.FadeStartDelay)

                    while os.clock() < v21 and (_Part and _Part.Parent) do
                        local v22 = 1 - (v21 - os.clock()) / (u3.Settings.BulletTracerLifetime - u3.Settings.FadeStartDelay)

                        if _Beam and _Beam.Parent then
                            _Beam.Transparency = NumberSequence.new(v22)
                        end
                        if _PointLight and _PointLight.Parent then
                            _PointLight.Brightness = 1 - v22
                        end

                        _RunService.Heartbeat:Wait()
                    end

                    if _Part and _Part.Parent then
                        local v23, v24, v25 = ipairs(u5)

                        while true do
                            local v26

                            v25, v26 = v23(v24, v25)

                            if v25 == nil then
                                break
                            end
                            if v26 == _Part then
                                table.remove(u5, v25)

                                break
                            end
                        end

                        _Part:Destroy()
                    end
                end)

                p8.Transparency = NumberSequence.new(1)
            end
        else
            return
        end
    else
        return
    end
end

function u3.Enable(p28)
    p28.Settings.EnabledBulletTracer = true

    return p28
end
function u3.Disable(p29)
    p29.Settings.EnabledBulletTracer = false

    return p29
end
function u3.Toggle(p30)
    p30.Settings.EnabledBulletTracer = not p30.Settings.EnabledBulletTracer

    return p30
end
function u3.IsEnabled(p31)
    return p31.Settings.EnabledBulletTracer
end
function u3.SetColor(p32, p33)
    if typeof(p33) == 'Color3' then
        p32.Settings.BulletTracerColor = p33
    end

    return p32
end
function u3.GetColor(p34)
    return p34.Settings.BulletTracerColor
end
function u3.SetLifetime(p35, p36)
    if type(p36) == 'number' and 0 < p36 then
        p35.Settings.BulletTracerLifetime = p36
    end

    return p35
end
function u3.GetLifetime(p37)
    return p37.Settings.BulletTracerLifetime
end
function u3.SetThickness(p38, p39)
    if type(p39) == 'number' and 0 < p39 then
        p38.Settings.BulletTracerThickness = p39
    end

    return p38
end
function u3.GetThickness(p40)
    return p40.Settings.BulletTracerThickness
end
function u3.SetFadeDelay(p41, p42)
    if type(p42) == 'number' and 0 <= p42 then
        p41.Settings.FadeStartDelay = p42
    end

    return p41
end
function u3.GetFadeDelay(p43)
    return p43.Settings.FadeStartDelay
end
function u3.SetMaxTracers(p44, p45)
    if type(p45) == 'number' and 0 < p45 then
        p44.Settings.MaxTracers = p45
    end

    return p44
end
function u3.GetMaxTracers(p46)
    return p46.Settings.MaxTracers
end
function u3.SetRateLimit(p47, p48)
    if type(p48) == 'number' and 0 <= p48 then
        p47.Settings.RateLimit = p48
    end

    return p47
end
function u3.GetRateLimit(p49)
    return p49.Settings.RateLimit
end
function u3.SetTracerType(p50, p51)
    if p50.TracerTypes[p51] then
        p50.CurrentTracerType = p51
    end

    return p50
end
function u3.GetTracerType(p52)
    return p52.CurrentTracerType
end
function u3.GetAvailableTracerTypes(p53)
    local v54, v55, v56 = pairs(p53.TracerTypes)
    local v57 = {}

    while true do
        local v58

        v56, v58 = v54(v55, v56)

        if v56 == nil then
            break
        end

        table.insert(v57, v56)
    end

    return v57
end
function u3.AddTracerType(p59, p60, p61)
    if type(p60) == 'string' and type(p61) == 'string' then
        p59.TracerTypes[p60] = p61
    end

    return p59
end
function u3.RemoveTracerType(p62, p63)
    if p62.TracerTypes[p63] and p63 ~= 'Lightning Bolt' then
        p62.TracerTypes[p63] = nil

        if p62.CurrentTracerType == p63 then
            p62.CurrentTracerType = 'Lightning Bolt'
        end
    end

    return p62
end
function u3.ClearTracers(p64)
    local v65, v66, v67 = ipairs(u5)

    while true do
        local v68

        v67, v68 = v65(v66, v67)

        if v67 == nil then
            break
        end
        if v68 and v68.Parent then
            v68:Destroy()
        end
    end

    u5 = {}

    return p64
end
function u3.Initialize(p69)
    local v71 = _Workspace.DescendantAdded:Connect(function(p70)
        if p70:IsA('Beam') and not u4[p70] then
            u4[p70] = true

            if p70.Attachment0 and p70.Attachment1 then
                task.defer(function()
                    u27(p70)
                end)
            end
        end
    end)
    local v73 = _Workspace.DescendantRemoving:Connect(function(p72)
        if p72:IsA('Beam') then
            u4[p72] = nil
        end
    end)
    local v78 = task.spawn(function()
        while task.wait(10) do
            local v74, v75, v76 = pairs(u4)

            while true do
                local v77

                v76, v77 = v74(v75, v76)

                if v76 == nil then
                    break
                end
                if not (v76 and v76.Parent) then
                    u4[v76] = nil
                end
            end
        end
    end)

    table.insert(u7, v71)
    table.insert(u7, v73)
    table.insert(u7, v78)

    return p69
end
function u3.Dispose(p79)
    local v80, v81, v82 = ipairs(u7)

    while true do
        local v83

        v82, v83 = v80(v81, v82)

        if v82 == nil then
            break
        end
        if typeof(v83) ~= 'RBXScriptConnection' then
            if typeof(v83) == 'thread' then
                task.cancel(v83)
            end
        else
            v83:Disconnect()
        end
    end

    u7 = {}

    p79:ClearTracers()

    u4 = {}
    u5 = {}
    u6 = 0

    return p79
end

return u3
