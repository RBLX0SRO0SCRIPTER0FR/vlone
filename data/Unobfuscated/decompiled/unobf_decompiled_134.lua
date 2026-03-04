
local _Workspace = game:GetService('Workspace')
local _RunService = game:GetService('RunService')
local _Players = game:GetService('Players')
local _UserInputService = game:GetService('UserInputService')
local u5 = false
local u6 = nil
local u7 = 32
local u8 = 25
local u9 = Color3.fromRGB(255, 0, 0)
local u10 = -5.824523091316223
local u11 = 196.2
local u12 = 0.995
local u13 = 0.3
local u14 = true
local u15 = true
local u16 = 2.5
local u17 = 1.5
local u18 = 15
local u19 = 0.5
local u20 = 0.8
local u21 = true
local u22 = 25
local u23 = 20
local u24 = 16
local u25 = 500
local u26 = false
local u27 = false
local u28 = {}
local u29 = 50
local u30 = false
local u31 = false
local u32 = 1
local u33 = {
    lines = {},
    availableLines = {},
}
local u34 = {}
local u35 = {}
local u36 = nil
local u37 = {}
local u38 = 0.1
local u39 = {}

tick()

local u40 = {}
local u41 = {}
local u42 = {}
local u43 = {
    Color3.fromRGB(255, 0, 0),
    Color3.fromRGB(0, 255, 0),
    Color3.fromRGB(0, 100, 255),
    Color3.fromRGB(255, 255, 0),
    Color3.fromRGB(255, 0, 255),
    Color3.fromRGB(0, 255, 255),
    Color3.fromRGB(255, 128, 0),
    Color3.fromRGB(128, 0, 255),
    Color3.fromRGB(255, 192, 203),
    Color3.fromRGB(128, 255, 0),
}
local u44 = 1
local u45 = {}
local u46 = {}
local u47 = 1
local u48 = 0
local u49 = 0
local u50 = 0
local u51 = 0.033
local u52 = nil
local u53 = nil

local function u61(p54, p55, p56)
    if u27 then
        local v57 = p56 or 'INFO'
        local _HMS = os.date('%H:%M:%S')
        local _ssss = string.format('[%s][%s] %s: %s', _HMS, v57, tostring(p54), tostring(p55))

        table.insert(u28, _ssss)

        if u29 < #u28 then
            table.remove(u28, 1)
        end

        local v60 = v57 == 'ERROR' and '[ERROR]' or (v57 == 'WARN' and '[WARN]' or (v57 == 'SUCCESS' and '[OK]' or '[LOG]'))

        print(v60 .. ' ' .. _ssss)
    end
end
local function u66()
    print('\n=== DEBUG LOG HISTORY ===')

    local v62, v63, v64 = ipairs(u28)

    while true do
        local v65

        v64, v65 = v62(v63, v64)

        if v64 == nil then
            break
        end

        print(v65)
    end

    print('=========================\n')
end
local function u72(p67)
    local v68, v69, v70 = pairs(p67)
    local v71 = 0

    while true do
        v70 = v68(v69, v70)

        if v70 == nil then
            break
        end

        v71 = v71 + 1
    end

    return v71
end
local function u73()
    return _Players.LocalPlayer
end
local function u79(p74)
    local v75, v76, v77 = ipairs(p74:GetChildren())

    while true do
        local v78

        v77, v78 = v75(v76, v77)

        if v77 == nil then
            break
        end
        if v78:IsA('MeshPart') and v78.Name ~= 'ExpandedHitbox' then
            return v78
        end
    end

    return nil
end

local u80 = nil

u80 = hookmetamethod(game, '__namecall', function(p81, ...)
    local v82 = getnamecallmethod()
    local v83 = {...}

    if v82 == 'InvokeServer' and (tostring(p81) == 'Interact' and (u5 and (v83[1] and type(v83[1]) == 'table'))) then
        local v84 = v83[1]
        local v85 = v84.Move and v84.LookVector and workspace.CurrentCamera

        if v85 then
            local _LookVector = v85.CFrame.LookVector
            local _Y = v84.LookVector.Y
            local v88 = Vector3.new(_LookVector.X, _Y, _LookVector.Z)

            if v88.Magnitude > 0 then
                local _Unit = v88.Unit

                v84.LookVector = _Unit
                u6 = _Unit

                u61('DirectionalHit', 'LookVector modificado: ' .. tostring(_Unit), 'SUCCESS')
                print('[DIRECTIONAL HIT] Spike to | Remate hacia: ' .. string.format('(%.2f, %.2f, %.2f)', _Unit.X, _Unit.Y, _Unit.Z))
            end
        end
    end
    if v82 == 'InvokeServer' and (tostring(p81) == 'Serve' and (u31 and (v83[1] and v83[2]))) then
        local v90 = v83[2]

        v83[2] = u32
        u31 = false

        u61('PowerServe', string.format('Potencia: %.2f -> %.2f', v90, u32), 'SUCCESS')
        print('[POWER SERVE] Max power serve executed | Servicio con maxima potencia ejecutado')
        print('[POWER SERVE] Boost deactivated - Press Z for next serve | Boost desactivado - Presiona Z para el proximo')
    end

    return u80(p81, unpack(v83))
end)

local function u93()
    if #u33.availableLines > 0 then
        local v91 = table.remove(u33.availableLines)

        v91.Visible = false

        return v91
    end

    local _Line = Drawing.new('Line')

    _Line.Thickness = 2
    _Line.Transparency = 0.8
    _Line.ZIndex = 1
    _Line.Visible = false

    table.insert(u33.lines, _Line)

    return _Line
end
local function u95(p94)
    if p94 then
        p94.Visible = false

        table.insert(u33.availableLines, p94)
    end
end
local function u97()
    if #u34 > 0 then
        return u34
    end

    for _ = 1, u7 do
        local v96 = u93()

        v96.Thickness = 2
        v96.Color = u9

        table.insert(u34, v96)
    end

    u61('Predictor', 'Circulo de prediccion creado', 'SUCCESS')

    return u34
end
local function u99(p98)
    if not u42[p98] then
        u42[p98] = u43[u44]
        u44 = u44 + 1

        if u44 > #u43 then
            u44 = 1
        end
    end

    return u42[p98]
end
local function u104()
    local v100, v101, v102 = pairs(u39)

    while true do
        local v103

        v102, v103 = v100(v101, v102)

        if v102 == nil then
            break
        end
        if v103.hitbox and (v103.hitbox.Parent and (v103.meshPart and v103.meshPart.Parent)) then
            v103.hitbox.Size = v103.meshPart.Size * u16
        end
    end
end
local function u112(p105, p106)
    local _ExpandedHitbox = p105:FindFirstChild('ExpandedHitbox')

    if _ExpandedHitbox then
        pcall(function()
            _ExpandedHitbox:Destroy()
        end)
    end
    if not (p106 and p106.Parent) then
        return nil
    end

    local v110, v111 = pcall(function()
        local _Part = Instance.new('Part')

        _Part.Name = 'Handle'
        _Part.Size = p106.Size * u16
        _Part.Shape = Enum.PartType.Ball
        _Part.Material = Enum.Material.ForceField
        _Part.BrickColor = BrickColor.new('Bright red')
        _Part.Transparency = u20
        _Part.CanCollide = false
        _Part.Massless = true
        _Part.Anchored = false
        _Part.CastShadow = false
        _Part.CFrame = p106.CFrame
        _Part.Parent = p105

        local _WeldConstraint = Instance.new('WeldConstraint')

        _WeldConstraint.Part0 = p106
        _WeldConstraint.Part1 = _Part
        _WeldConstraint.Parent = _Part

        return _Part
    end)

    if v110 then
        u61('Hitbox', 'Created for | Creado para ' .. p105.Name, 'SUCCESS')
    end

    return v110 and v111 and v111 or nil
end
local function u116(p113)
    if p113:IsA('Model') and string.find(p113.Name, 'CLIENT_BALL_') then
        task.wait(0.1)

        local u114 = u79(p113)
        local v115 = u114 and (u15 and u112(p113, u114))

        if v115 then
            u39[p113] = {
                meshPart = u114,
                hitbox = v115,
                timestamp = tick(),
            }

            pcall(function()
                u114.CanCollide = false
            end)
            u61('BallDetection', 'Ball detected | Bola detectada: ' .. p113.Name, 'SUCCESS')
        end
    end
end
local function u119(p117)
    if u39[p117] then
        local u118 = u39[p117]

        if u118.hitbox then
            pcall(function()
                u118.hitbox:Destroy()
            end)
        end

        u39[p117] = nil
    end
end
local function u125()
    if u52 then
        u52:Disconnect()
    end
    if u53 then
        u53:Disconnect()
    end

    u52 = _Workspace.ChildAdded:Connect(u116)
    u53 = _Workspace.ChildRemoved:Connect(u119)

    local v120 = _Workspace
    local v121, v122, v123 = ipairs(v120:GetChildren())

    while true do
        local v124

        v123, v124 = v121(v122, v123)

        if v123 == nil then
            break
        end

        u116(v124)
    end

    u61('BallDetection', 'Detection system initialized | Sistema de deteccion inicializado', 'SUCCESS')
end
local function u134()
    if u15 then
        local v126, v127, v128 = pairs(u39)

        while true do
            local v129

            v128, v129 = v126(v127, v128)

            if v128 == nil then
                break
            end
            if v128.Parent and (v129.meshPart and (v129.meshPart.Parent and not (v129.hitbox and v129.hitbox.Parent))) then
                v129.hitbox = u112(v128, v129.meshPart)
            end
        end
    else
        local v130, v131, v132 = pairs(u39)

        while true do
            local u133

            v132, u133 = v130(v131, v132)

            if v132 == nil then
                break
            end
            if u133.hitbox then
                pcall(function()
                    u133.hitbox:Destroy()
                end)
            end
        end

        u39 = {}
    end
end
local function u142(p135, p136, p137)
    local v138 = tick()

    if u37[p135] then
        local v139 = u37[p135]

        if v138 - v139.time < u38 then
            local _Magnitude = (p136 - v139.position).Magnitude
            local _Magnitude2 = (p137 - v139.velocity).Magnitude

            if _Magnitude < 2 and _Magnitude2 < 5 then
                return v139.landing
            end
        end
    end

    return nil
end
local function u147(p143, p144, p145, p146)
    u37[p143] = {
        position = p144,
        velocity = p145,
        landing = p146,
        time = tick(),
    }
end
local function u151(p148, p149)
    if not p149 or p149.Magnitude < 0.5 then
        return nil
    end

    local v150 = 0.033

    for _ = 1, 150 do
        p149 = (p149 - Vector3.new(0, u11 * v150, 0)) * u12
        p148 = p148 + p149 * v150

        if p148.Y <= u10 then
            return Vector3.new(p148.X, u10, p148.Z)
        end
    end

    return nil
end
local function u188()
    if u26 or not u14 then
        local v152, v153, v154 = ipairs(u34)

        while true do
            local v155

            v154, v155 = v152(v153, v154)

            if v154 == nil then
                break
            end

            v155.Visible = false
        end

        return
    end

    local _CurrentCamera = _Workspace.CurrentCamera

    if not _CurrentCamera then
        return
    end

    local v157 = u97()
    local v158 = tick()
    local v159 = _Workspace
    local v160, v161, v162 = ipairs(v159:GetChildren())
    local v163 = false

    while true do
        local v164

        v162, v164 = v160(v161, v162)

        if v162 == nil then
            break
        end
        if v164:IsA('Model') and string.find(v164.Name, 'CLIENT_BALL_') then
            local v165 = u79(v164)

            if v165 then
                local _Position = v165.Position
                local _Name = v164.Name
                local v168 = Vector3.new(0, 0, 0)

                if u35[_Name] then
                    local _position = u35[_Name].position
                    local v170 = v158 - u35[_Name].time

                    if 0 < v170 and v170 < 0.1 then
                        v168 = (_Position - _position) / v170
                    end
                end

                u35[_Name] = {
                    position = _Position,
                    time = v158,
                    velocity = v168,
                }

                if v168.Magnitude <= 1 then
                    u36 = nil
                else
                    local v171 = not u142(_Name, _Position, v168) and u151(_Position, v168)

                    if v171 then
                        u147(_Name, _Position, v168, v171)
                    end
                    if v171 then
                        if u36 then
                            if (u36 - v171).Magnitude <= 50 then
                                u36 = u36:Lerp(v171, u13)
                            else
                                u36 = v171
                            end
                        else
                            u36 = v171
                        end

                        local v172, v173 = _CurrentCamera:WorldToViewportPoint(u36)

                        if v173 then
                            local v174, v175, v176 = ipairs(v157)

                            v163 = true

                            while true do
                                local v177

                                v176, v177 = v174(v175, v176)

                                if v176 == nil then
                                    break
                                end

                                local v178 = (v176 - 1) / u7 * math.pi * 2
                                local v179 = v176 / u7 * math.pi * 2
                                local v180 = v172.X + math.cos(v178) * u8
                                local v181 = v172.Y + math.sin(v178) * u8
                                local v182 = v172.X + math.cos(v179) * u8
                                local v183 = v172.Y + math.sin(v179) * u8

                                v177.From = Vector2.new(v180, v181)
                                v177.To = Vector2.new(v182, v183)
                                v177.Visible = true
                            end

                            break
                        end
                    end
                end
            end
        end
    end

    if not v163 then
        u36 = nil

        local v184, v185, v186 = ipairs(v157)

        while true do
            local v187

            v186, v187 = v184(v185, v186)

            if v186 == nil then
                break
            end

            v187.Visible = false
        end
    end
end
local function u191()
    local v189 = {}

    for _ = 1, u24 do
        local v190 = u93()

        v190.Thickness = 1
        v190.Transparency = 0.8

        table.insert(v189, v190)
    end

    return v189
end
local function u198(p192)
    local v193 = u73()

    if not (v193 and p192) then
        return false
    end

    local v194 = tick()
    local v195 = u46[p192.Name] or 0

    if u45[p192.Name] ~= nil and v194 - v195 < u47 then
        return u45[p192.Name]
    end

    local _Team = v193.Team
    local _Team2 = p192.Team

    if _Team then
        if _Team2 then
            _Team2 = _Team == _Team2
        end
    else
        _Team2 = _Team
    end

    u45[p192.Name] = _Team2
    u46[p192.Name] = v194

    return _Team2
end
local function u269()
    if u21 and not u26 then
        local v199 = u73()

        if v199 and v199.Character then
            local _HumanoidRootPart = v199.Character:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart then
                local _CurrentCamera2 = _Workspace.CurrentCamera

                if _CurrentCamera2 then
                    local v202 = _Players
                    local v203, v204, v205 = ipairs(v202:GetPlayers())
                    local v206 = {}

                    while true do
                        local v207

                        v205, v207 = v203(v204, v205)

                        if v205 == nil then
                            break
                        end
                        if v207 ~= v199 and v207.Character then
                            local _Character = v207.Character
                            local _Head = _Character:FindFirstChild('Head')
                            local _HumanoidRootPart2 = _Character:FindFirstChild('HumanoidRootPart')
                            local _Humanoid = _Character:FindFirstChildWhichIsA('Humanoid')

                            if _Head and (_HumanoidRootPart2 and (_Humanoid and (_Humanoid.Health > 0 and ((_HumanoidRootPart2.Position - _HumanoidRootPart.Position).Magnitude <= u25 and not u198(v207))))) then
                                local _Name2 = v207.Name
                                local v213 = u99(_Name2)

                                if not u40[_Name2] then
                                    u40[_Name2] = u93()
                                    u40[_Name2].Thickness = 2
                                    u40[_Name2].Transparency = 0.8
                                    u40[_Name2].ZIndex = 1
                                end
                                if not u41[_Name2] then
                                    u41[_Name2] = u191()
                                end

                                local v214 = u40[_Name2]
                                local v215 = u41[_Name2]

                                v214.Color = v213

                                local _LookVector2 = _HumanoidRootPart2.CFrame.LookVector
                                local v217 = Vector3.new(_LookVector2.X, 0, _LookVector2.Z)
                                local v218

                                if v217.Magnitude <= 0 then
                                    v218 = Vector3.new(0, 0, -1)
                                else
                                    v218 = v217.Unit
                                end

                                local _Position2 = _Head.Position
                                local v220, v221 = _CurrentCamera2:WorldToViewportPoint(_Position2)

                                if v221 then
                                    local v222 = _Position2 + v218 * u22
                                    local v223 = _CurrentCamera2:WorldToViewportPoint(v222)

                                    v214.From = Vector2.new(v220.X, v220.Y)
                                    v214.To = Vector2.new(v223.X, v223.Y)
                                    v214.Visible = true

                                    local v224, v225 = _CurrentCamera2:WorldToViewportPoint((Vector3.new(v222.X, u10, v222.Z)))

                                    if v225 then
                                        local v226, v227, v228 = ipairs(v215)

                                        while true do
                                            local v229

                                            v228, v229 = v226(v227, v228)

                                            if v228 == nil then
                                                break
                                            end

                                            local v230 = (v228 - 1) / u24 * math.pi * 2
                                            local v231 = v228 / u24 * math.pi * 2
                                            local v232 = v224.X + math.cos(v230) * u23
                                            local v233 = v224.Y + math.sin(v230) * u23
                                            local v234 = v224.X + math.cos(v231) * u23
                                            local v235 = v224.Y + math.sin(v231) * u23

                                            v229.From = Vector2.new(v232, v233)
                                            v229.To = Vector2.new(v234, v235)
                                            v229.Color = v213
                                            v229.Visible = true
                                        end
                                    else
                                        local v236, v237, v238 = ipairs(v215)

                                        while true do
                                            local v239

                                            v238, v239 = v236(v237, v238)

                                            if v238 == nil then
                                                break
                                            end

                                            v239.Visible = false
                                        end
                                    end
                                else
                                    v214.Visible = false

                                    if v215 then
                                        local v240, v241, v242 = ipairs(v215)

                                        while true do
                                            local v243

                                            v242, v243 = v240(v241, v242)

                                            if v242 == nil then
                                                break
                                            end

                                            v243.Visible = false
                                        end
                                    end
                                end

                                v206[_Name2] = true
                            end
                        end
                    end

                    local v244, v245, v246 = pairs(u40)

                    while true do
                        local v247

                        v246, v247 = v244(v245, v246)

                        if v246 == nil then
                            break
                        end
                        if not v206[v246] then
                            u95(v247)

                            u40[v246] = nil
                        end
                    end

                    local v248, v249, v250 = pairs(u41)

                    while true do
                        local v251, v252 = v248(v249, v250)

                        if v251 == nil then
                            break
                        end
                        if v206[v251] then
                            v250 = v251
                        else
                            if v252 then
                                local v253, v254, v255 = ipairs(v252)

                                v250 = v251

                                while true do
                                    local v256

                                    v255, v256 = v253(v254, v255)

                                    if v255 == nil then
                                        break
                                    end

                                    u95(v256)
                                end
                            else
                                v250 = v251
                            end

                            u41[v251] = nil
                        end
                    end
                end
            else
                return
            end
        else
            return
        end
    else
        local v257, v258, v259 = pairs(u40)

        while true do
            local v260

            v259, v260 = v257(v258, v259)

            if v259 == nil then
                break
            end
            if v260 then
                v260.Visible = false
            end
        end

        local v261, v262, v263 = pairs(u41)

        while true do
            local v264

            v263, v264 = v261(v262, v263)

            if v263 == nil then
                break
            end
            if v264 then
                local v265, v266, v267 = ipairs(v264)

                while true do
                    local v268

                    v267, v268 = v265(v266, v267)

                    if v267 == nil then
                        break
                    end

                    v268.Visible = false
                end
            end
        end

        return
    end
end
local function u277(p270)
    local v271 = u73()

    if not v271 or v271.Character ~= p270 then
        pcall(function()
            local v272 = p270
            local v273, v274, v275 = ipairs(v272:GetDescendants())

            while true do
                local v276

                v275, v276 = v273(v274, v275)

                if v275 == nil then
                    break
                end
                if v276:IsA('BasePart') then
                    v276.CanCollide = false
                end
            end
        end)
    end
end
local function u288()
    local v278 = u73()
    local v279 = _Players
    local v280, v281, v282 = ipairs(v279:GetPlayers())

    while true do
        local u283

        v282, u283 = v280(v281, v282)

        if v282 == nil then
            break
        end
        if u283 ~= v278 and u283.Character then
            pcall(function()
                local v284, v285, v286 = ipairs(u283.Character:GetDescendants())

                while true do
                    local v287

                    v286, v287 = v284(v285, v286)

                    if v286 == nil then
                        break
                    end
                    if v287:IsA('BasePart') then
                        v287.CanCollide = false
                    end
                end
            end)
        end
    end
end
local function u294()
    if u30 then
        local _Character2 = u73().Character

        if _Character2 then
            local _HumanoidRootPart3 = _Character2:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart3 then
                local _CurrentCamera3 = workspace.CurrentCamera

                if _CurrentCamera3 then
                    local _LookVector3 = _CurrentCamera3.CFrame.LookVector
                    local v293 = Vector3.new(_LookVector3.X, 0, _LookVector3.Z)

                    if v293.Magnitude > 0 then
                        _HumanoidRootPart3.CFrame = CFrame.lookAt(_HumanoidRootPart3.Position, _HumanoidRootPart3.Position + v293.Unit)

                        u61('CameraJump', 'Character rotated to camera direction | Personaje rotado hacia la camara', 'SUCCESS')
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
end
local function u296()
    local v295 = u73()

    _UserInputService.JumpRequest:Connect(u294)
    v295.CharacterAdded:Connect(function(_)
        wait(1)
        u61('CameraJump', 'Character respawned - Camera Jump ready | Personaje reapareci\u{f3} - Camera Jump listo', 'INFO')
    end)
    u61('CameraJump', 'Camera Jump system initialized | Sistema de Camera Jump inicializado', 'SUCCESS')
end
local function u319(p297, p298)
    if not p298 then
        if p297.KeyCode ~= Enum.KeyCode.G then
            if p297.KeyCode ~= Enum.KeyCode.T then
                if p297.KeyCode ~= Enum.KeyCode.P then
                    if p297.KeyCode ~= Enum.KeyCode.H then
                        if p297.KeyCode ~= Enum.KeyCode.M then
                            if p297.KeyCode ~= Enum.KeyCode.N then
                                if p297.KeyCode ~= Enum.KeyCode.L then
                                    if p297.KeyCode ~= Enum.KeyCode.J then
                                        if p297.KeyCode ~= Enum.KeyCode.K then
                                            if p297.KeyCode ~= Enum.KeyCode.O then
                                                if p297.KeyCode ~= Enum.KeyCode.RightShift then
                                                    if p297.KeyCode ~= Enum.KeyCode.B then
                                                        if p297.KeyCode == Enum.KeyCode.Z then
                                                            u31 = true

                                                            print('\n[POWER SERVE] BOOST ACTIVATED | BOOST ACTIVADO')
                                                            print('Your next serve will be max power | Tu proximo servicio saldra con maxima potencia')
                                                        end
                                                    else
                                                        u30 = not u30

                                                        print('\n[CAMERA JUMP] ' .. (u30 and 'ENABLED | ACTIVADO' or 'DISABLED | DESACTIVADO'))

                                                        if u30 then
                                                            print('Character will instantly rotate to camera direction when jumping')
                                                            print('El personaje rotara instantaneamente hacia la camara al saltar')
                                                        end
                                                    end
                                                elseif u27 then
                                                    u66()
                                                end
                                            else
                                                u27 = not u27

                                                print('[DEBUG MODE | MODO DEBUG] ' .. (u27 and 'ENABLED | ACTIVADO' or 'DISABLED | DESACTIVADO'))

                                                if u27 then
                                                    print('Press RightShift to see logs | Presiona RightShift para ver logs')
                                                end
                                            end
                                        else
                                            print('\n[SYSTEM STATUS | ESTADO DEL SISTEMA]')
                                            print('DIRECTIONAL HIT: ' .. (u5 and 'ENABLED | ACTIVADO' or 'DISABLED | DESACTIVADO'))
                                            print('CAMERA JUMP: ' .. (u30 and 'ENABLED | ACTIVADO' or 'DISABLED | DESACTIVADO'))
                                            print('POWER SERVE: ' .. (u31 and 'READY | LISTO' or 'NOT READY | NO LISTO'))
                                            print('Predictor: ' .. (u14 and 'ON' or 'OFF'))
                                            print('Tracers: ' .. (u21 and 'ON' or 'OFF'))
                                            print('Hitbox: ' .. (u15 and 'ON' or 'OFF'))
                                            print('Hitbox Scale | Escala: ' .. u16 .. 'x')
                                            print('Stealth Mode | Modo Sigilo: ' .. (u26 and 'ON' or 'OFF'))
                                            print('Active Balls | Bolas activas: ' .. u72(u39))
                                            print('Tracked Players | Jugadores rastreados: ' .. u72(u40))
                                        end
                                    else
                                        local v299, v300, v301 = ipairs(u34)

                                        while true do
                                            local v302

                                            v301, v302 = v299(v300, v301)

                                            if v301 == nil then
                                                break
                                            end

                                            v302.Visible = false
                                        end

                                        local v303, v304, v305 = pairs(u40)

                                        while true do
                                            local v306

                                            v305, v306 = v303(v304, v305)

                                            if v305 == nil then
                                                break
                                            end
                                            if v306 then
                                                v306.Visible = false
                                            end
                                        end

                                        local v307, v308, v309 = pairs(u41)

                                        while true do
                                            local v310

                                            v309, v310 = v307(v308, v309)

                                            if v309 == nil then
                                                break
                                            end
                                            if v310 then
                                                local v311, v312, v313 = ipairs(v310)

                                                while true do
                                                    local v314

                                                    v313, v314 = v311(v312, v313)

                                                    if v313 == nil then
                                                        break
                                                    end

                                                    v314.Visible = false
                                                end
                                            end
                                        end

                                        print('[VISUALS | VISUALES] Hidden temporarily | Ocultados temporalmente')
                                    end
                                else
                                    u26 = not u26

                                    print('[STEALTH MODE | MODO SIGILO] ' .. (u26 and 'ENABLED | ACTIVADO' or 'DISABLED | DESACTIVADO'))
                                end
                            elseif u17 >= u16 then
                                print('[HITBOX] Minimum size | Tama\u{f1}o minimo (' .. u17 .. 'x)')
                            else
                                u16 = u16 - u19

                                u104()
                                print('[HITBOX] Decreased to | Reducido a ' .. u16 .. 'x')
                            end
                        elseif u16 >= u18 then
                            print('[HITBOX] Maximum size | Tama\u{f1}o maximo (' .. u18 .. 'x)')
                        else
                            u16 = u16 + u19

                            u104()
                            print('[HITBOX] Increased to | Aumentado a ' .. u16 .. 'x')
                        end
                    else
                        u15 = not u15

                        print('[EXPANDED HITBOX | HITBOX EXPANDIDO] ' .. (u15 and 'ENABLED | ACTIVADO' or 'DISABLED | DESACTIVADO'))
                    end
                else
                    u14 = not u14

                    if not u14 then
                        local v315, v316, v317 = ipairs(u34)

                        while true do
                            local v318

                            v317, v318 = v315(v316, v317)

                            if v317 == nil then
                                break
                            end

                            v318.Visible = false
                        end
                    end

                    print('[PREDICTOR] ' .. (u14 and 'ENABLED | ACTIVADO' or 'DISABLED | DESACTIVADO'))
                end
            else
                u21 = not u21

                print('[TRACERS] ' .. (u21 and 'ENABLED | ACTIVADO' or 'DISABLED | DESACTIVADO'))
            end
        else
            u5 = not u5

            print('[DIRECTIONAL HIT] ' .. (u5 and 'ENABLED | ACTIVADO - Spike to camera | Remate hacia la camara' or 'DISABLED | DESACTIVADO - Normal behavior | Comportamiento normal'))
            u61('Input', 'Directional Hit ' .. (u5 and 'activado' or 'desactivado'), 'INFO')
        end
    end
end
local function v327()
    local v320 = u73()
    local v321 = _Players
    local v322, v323, v324 = ipairs(v321:GetPlayers())

    while true do
        local v325

        v324, v325 = v322(v323, v324)

        if v324 == nil then
            break
        end
        if v325 ~= v320 and v325.Character then
            u277(v325.Character)
        end

        v325.CharacterAdded:Connect(u277)
    end

    _Players.PlayerAdded:Connect(function(p326)
        p326.CharacterAdded:Connect(u277)
    end)
    _UserInputService.InputBegan:Connect(u319)
    u125()
    u296()
    u61('System', 'Complete system initialized | Sistema completo inicializado', 'SUCCESS')
    print('\n[INTEGRATED SYSTEM | SISTEMA INTEGRADO v5.0 STARTED | INICIADO]')
    print('\n--- DIRECTIONAL HIT ---')
    print('G - Enable/Disable | Activar/Desactivar')
    print('Spike goes to camera | El remate va hacia tu camara')
    print('\n--- CAMERA JUMP ---')
    print('B - Enable/Disable | Activar/Desactivar')
    print('Character rotates to camera when jumping | Personaje rota hacia la camara al saltar')
    print('\n--- POWER SERVE ---')
    print('Z - Activate boost for next serve | Activar boost para proximo servicio')
    print('Serve will be max power | El servicio saldra con maxima potencia')
    print('\n--- PREDICTOR & HITBOX ---')
    print('T - Enemy tracers | Tracers enemigos')
    print('P - Ball predictor | Predictor de bola')
    print('H - Expanded hitbox | Hitbox expandido')
    print('M - Increase hitbox | Aumentar hitbox')
    print('N - Decrease hitbox | Reducir hitbox')
    print('\n--- UTILITIES | UTILIDADES ---')
    print('L - Stealth Mode | Modo Sigilo')
    print('J - Hide All | Ocultar Todo')
    print('K - System Status | Estado del Sistema')
    print('O - Debug Mode | Modo Debug')
    print('RightShift - View Logs (debug) | Ver Logs (debug)')
    print('\nSYSTEM RUNNING | SISTEMA EN EJECUCION\n')
end

_RunService.Heartbeat:Connect(function(p328)
    u48 = u48 + p328
    u49 = u49 + p328
    u50 = u50 + p328

    u188()
    u134()

    if u51 <= u50 then
        u50 = 0

        u269()
    end
    if u48 >= 0.5 then
        u48 = 0

        u288()
    end
    if u49 >= 3 then
        u49 = 0

        local v329, v330, v331 = pairs(u35)

        while true do
            local v332

            v331, v332 = v329(v330, v331)

            if v331 == nil then
                break
            end
            if tick() - v332.time > 15 then
                u35[v331] = nil

                u61('Cleanup', 'Removed ball tracking | Eliminado rastreo de bola: ' .. v331, 'INFO')
            end
        end

        local v333, v334, v335 = pairs(u46)

        while true do
            local v336

            v335, v336 = v333(v334, v335)

            if v335 == nil then
                break
            end
            if tick() - v336 > 60 then
                u45[v335] = nil
                u46[v335] = nil

                u61('Cleanup', 'Removed team cache | Eliminado cache de equipo: ' .. v335, 'INFO')
            end
        end

        local v337, v338, v339 = pairs(u37)

        while true do
            local v340

            v339, v340 = v337(v338, v339)

            if v339 == nil then
                break
            end
            if tick() - v340.time > 5 then
                u37[v339] = nil

                u61('Cleanup', 'Removed prediction cache | Eliminado cache de prediccion: ' .. v339, 'INFO')
            end
        end
    end
end)
v327()
print('SYSTEM FULLY ACTIVATED | SISTEMA COMPLETAMENTE ACTIVADO')
