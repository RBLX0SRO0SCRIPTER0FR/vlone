
loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()

local _ReplicatedStorage = game:GetService('ReplicatedStorage')

game:GetService('HttpService')

local _RunService = game:GetService('RunService')
local _Players = game:GetService('Players')
local _UserInputService = game:GetService('UserInputService')
local _Debris = game:GetService('Debris')

game:GetService('Lighting')

local _GrabEvents = _ReplicatedStorage:WaitForChild('GrabEvents')
local _MenuToys = _ReplicatedStorage:WaitForChild('MenuToys')
local _CharacterEvents = _ReplicatedStorage:WaitForChild('CharacterEvents')
local _SetNetworkOwner = _GrabEvents:WaitForChild('SetNetworkOwner')
local _Struggle = _CharacterEvents:WaitForChild('Struggle')
local _DestroyToy = _MenuToys:WaitForChild('DestroyToy')

_GrabEvents:WaitForChild('CreateGrabLine')

local _DestroyGrabLine = _GrabEvents:WaitForChild('DestroyGrabLine')
local u13 = _GrabEvents:FindFirstChild('CreatureGrab') or _GrabEvents:WaitForChild('CreatureGrab', 1)
local u14 = _GrabEvents:FindFirstChild('CreatureDrop') or _GrabEvents:WaitForChild('CreatureDrop', 1)
local _LocalPlayer = _Players.LocalPlayer
local u16 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()

_LocalPlayer.CharacterAdded:Connect(function(p17)
    u16 = p17
end)

local u18 = nil
local u19 = nil
local u20 = nil
local u21 = nil
local u22 = nil
local u23 = nil
local u24 = nil
local u25 = nil
local u26 = nil
local u27 = {}
local u28 = nil
local u29 = nil
local u30 = nil
local u31 = nil
local u32 = nil
local u33 = nil
local u34 = nil
local u35 = nil
local u36 = {}
local u37 = {}
local u38 = {}
local u39 = {}
local u40 = {}
local u41 = nil
local u42 = nil
local u43 = nil
local u44 = {}
local u45 = {}
local u46 = nil
local u47 = false
local u48 = nil
local u49 = 70
local u50 = false
local u51 = nil
local u52 = false
local u53 = {}
local u54 = {}

_G.ToyToLoad = 'BombMissile'
_G.MaxMissiles = 9
_G.BlobmanDelay = 0.005
_G.strength = 400

local u55 = 50
local u56 = 50
local u57 = 15
local u58 = 5
local u59 = 10
local u60 = true
local u61 = ''
local u62 = workspace:FindFirstChild(_LocalPlayer.Name .. 'SpawnedInToys')
local u63 = nil
local u64 = nil
local u65 = loadstring(game:HttpGet('https://paste.ee/r/7X7NLEPB', true))()

local function u69(p66, p67)
    local _Parent = p66.Parent

    while _Parent do
        if _Parent == p67 then
            return true
        end

        _Parent = _Parent.Parent
    end

    return false
end
local function u72(p70)
    local v71 = p70 or u62:FindFirstChildWhichIsA('Model')

    if v71 then
        _DestroyToy:FireServer(v71)
    end
end
local function v79(p73)
    local v74 = {}

    if workspace:FindFirstChild('Map') then
        local v75, v76, v77 = ipairs(workspace.Map:GetDescendants())

        while true do
            local v78

            v77, v78 = v75(v76, v77)

            if v77 == nil then
                break
            end
            if v78:IsA('Part') and v78.Name == p73 then
                table.insert(v74, v78)
            end
        end
    end

    return v74
end

local _PoisonHurtPart = v79('PoisonHurtPart')
local _PaintPlayerPart = v79('PaintPlayerPart')

task.spawn(function()
    pcall(function()
        local _Contents = _LocalPlayer:WaitForChild('PlayerGui'):WaitForChild('MenuGui'):WaitForChild('Menu'):WaitForChild('TabContents'):WaitForChild('Toys'):WaitForChild('Contents', 5)

        if _Contents then
            local v83, v84, v85 = pairs(_Contents:GetChildren())

            while true do
                local v86

                v85, v86 = v83(v84, v85)

                if v85 == nil then
                    break
                end
                if v86.Name ~= 'UIGridLayout' then
                    u45[v86.Name] = true
                end
            end
        end
    end)
end)

local function u95()
    local _huge = math.huge
    local v88 = _Players
    local v89, v90, v91 = pairs(v88:GetPlayers())
    local v92 = nil

    while true do
        local v93

        v91, v93 = v89(v90, v91)

        if v91 == nil then
            break
        end
        if v93 ~= _LocalPlayer and v93.Character and v93.Character:FindFirstChild('HumanoidRootPart') then
            local _Magnitude = (u16.HumanoidRootPart.Position - v93.Character.HumanoidRootPart.Position).Magnitude

            if _Magnitude < _huge then
                v92 = v93
                _huge = _Magnitude
            end
        end
    end

    return v92
end
local function u104(p96)
    local v97, v98, v99 = ipairs(p96)

    while true do
        local v100

        v99, v100 = v97(v98, v99)

        if v99 == nil then
            break
        end

        v100:Disconnect()
    end

    local v101, v102, v103 = pairs(p96)

    while true do
        v103 = v101(v102, v103)

        if v103 == nil then
            break
        end

        p96[v103] = nil
    end
end
local function u108(p105, p106)
    task.spawn(function()
        local v107 = Vector3.new(0, 0, 0)

        _ReplicatedStorage.MenuToys.SpawnToyRemoteFunction:InvokeServer(p105, p106, v107)
    end)
end
local function u113(p109, p110)
    task.spawn(function()
        local v111 = CFrame.new(p110)
        local v112 = Vector3.new(0, 90, 0)

        _ReplicatedStorage.MenuToys.SpawnToyRemoteFunction:InvokeServer(p109, v111, v112)
    end)
end
local function u116(p114)
    if not u62:FindFirstChild('Campfire') then
        u113('Campfire', Vector3.new(-72.9304581, -5.96906614, -265.543732))
    end

    local _Campfire = u62:FindFirstChild('Campfire')

    if _Campfire then
        u63 = _Campfire:FindFirstChild('FirePlayerPart') or _Campfire.FirePlayerPart

        if u63 then
            u63.Size = Vector3.new(7, 7, 7)
            u63.Position = p114.Position

            task.wait(0.3)

            u63.Position = Vector3.new(0, -50, 0)
        end
    end
end
local function u118()
    return (function(p117)
        if _G.CheckPlotInventory then
            return _G.CheckPlotInventory(p117)
        else
            return false
        end
    end)('AntiKickShuriken') or _LocalPlayer:FindFirstChild('MyToys') and _LocalPlayer.MyToys:FindFirstChild('AntiKickShuriken') or (workspace:FindFirstChild('AntiKickShuriken') or u46)
end
local function u133()
    if u46 and u46.Parent then
        u46:Destroy()
    end

    local v119, v120, v121 = pairs(workspace:GetChildren())

    while true do
        local v122

        v121, v122 = v119(v120, v121)

        if v121 == nil then
            break
        end
        if v122.Name == 'AntiKickShuriken' then
            v122:Destroy()
        end
    end

    local _Character = _LocalPlayer.Character

    if _Character then
        _Character = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')
    end
    if _Character then
        u46 = (_G.SpawnToy or function(p124, p125)
            u108(p124, p125)
            task.wait(0.5)

            return u62:FindFirstChild(p124) or workspace:FindFirstChild(p124)
        end)('NinjaShuriken', _Character.CFrame)

        if u46 then
            u46.Name = 'AntiKickShuriken'

            task.wait(0.05)

            local v126 = u46
            local v127, v128, v129 = pairs(v126:GetDescendants())

            while true do
                local v130

                v129, v130 = v127(v128, v129)

                if v129 == nil then
                    break
                end
                if v130:IsA('TouchTransmitter') or v130.Name == 'TouchInterest' then
                    v130:Destroy()
                end
                if v130:IsA('BodyVelocity') or (v130:IsA('BodyGyro') or v130:IsA('BodyPosition')) then
                    v130:Destroy()
                end
                if v130:IsA('BasePart') then
                    v130.CanCollide = false
                    v130.CanTouch = false
                    v130.CanQuery = false
                    v130.Massless = true
                    v130.Anchored = false
                end
            end

            if u46:IsA('Model') and u46.PrimaryPart then
                u46:SetPrimaryPartCFrame(_Character.CFrame)
            elseif u46:IsA('BasePart') then
                u46.CFrame = _Character.CFrame
            end

            local _Weld = Instance.new('Weld')

            _Weld.Name = 'AntiKickWeld'
            _Weld.Part0 = _Character

            local v132 = u46:IsA('Model') and (u46.PrimaryPart or u46:FindFirstChildWhichIsA('BasePart')) or u46

            if v132 then
                _Weld.Part1 = v132
                _Weld.C0 = CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(90), math.rad(90))
                _Weld.Parent = v132
            end
        end
    end
end
local function u143()
    while u47 and task.wait(0.5) do
        local v134 = u118()
        local _Character2 = _LocalPlayer.Character

        if _Character2 then
            _Character2 = _Character2:FindFirstChild('HumanoidRootPart')
        end
        if v134 and v134.Parent then
            if v134 ~= u46 then
                u46 = v134
            end
        else
            u133()
        end
        if u46 then
            local v136 = u46
            local v137, v138, v139 = pairs(v136:GetDescendants())

            while true do
                local v140

                v139, v140 = v137(v138, v139)

                if v139 == nil then
                    break
                end
                if v140:IsA('TouchTransmitter') then
                    v140:Destroy()
                end
                if v140:IsA('BasePart') then
                    v140.CanCollide = false
                    v140.CanTouch = false
                    v140.CanQuery = false
                    v140.Massless = true
                end
            end

            local v141 = u46:IsA('Model') and u46.PrimaryPart or u46

            if v141 and _Character2 then
                local _AntiKickWeld = v141:FindFirstChild('AntiKickWeld')

                if not _AntiKickWeld then
                    _AntiKickWeld = Instance.new('Weld')
                    _AntiKickWeld.Name = 'AntiKickWeld'
                    _AntiKickWeld.Part0 = _Character2
                    _AntiKickWeld.Part1 = v141
                    _AntiKickWeld.Parent = v141
                end

                _AntiKickWeld.C0 = CFrame.new(0, 0, 0) * CFrame.Angles(0, math.rad(90), math.rad(90))
            end
        end
    end
end

_LocalPlayer.CharacterAdded:Connect(function()
    u46 = nil
end)

local function u144()
    while u50 do
        if workspace.CurrentCamera then
            workspace.CurrentCamera.FieldOfView = u49
        end

        task.wait()
    end

    if workspace.CurrentCamera then
        workspace.CurrentCamera.FieldOfView = 70
    end
end
local function u147(p145)
    if p145 then
        if p145 ~= _LocalPlayer.Character then
            if p145:FindFirstChild('PCLD_Highlight') then
                p145.PCLD_Highlight:Destroy()
            end

            local _Highlight = Instance.new('Highlight')

            _Highlight.Name = 'PCLD_Highlight'
            _Highlight.Adornee = p145
            _Highlight.Parent = p145
            _Highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
            _Highlight.FillTransparency = 1
            _Highlight.OutlineColor = Color3.new(1, 1, 1)
            _Highlight.OutlineTransparency = 0

            table.insert(u53, _Highlight)
        end
    else
        return
    end
end
local function u159()
    local v148 = _Players
    local v149, v150, v151 = pairs(v148:GetPlayers())

    while true do
        local v152

        v151, v152 = v149(v150, v151)

        if v151 == nil then
            break
        end
        if v152 ~= _LocalPlayer and v152.Character then
            u147(v152.Character)
        end

        local v154 = v152.CharacterAdded:Connect(function(p153)
            task.wait(0.2)

            if u52 then
                u147(p153)
            end
        end)

        table.insert(u54, v154)
    end

    local v158 = _Players.PlayerAdded:Connect(function(p155)
        local v157 = p155.CharacterAdded:Connect(function(p156)
            task.wait(0.2)

            if u52 then
                u147(p156)
            end
        end)

        table.insert(u54, v157)
    end)

    table.insert(u54, v158)
end
local function u169()
    local v160, v161, v162 = pairs(u53)

    while true do
        local v163

        v162, v163 = v160(v161, v162)

        if v162 == nil then
            break
        end
        if v163 then
            v163:Destroy()
        end
    end

    u53 = {}

    u104(u54)

    local v164 = _Players
    local v165, v166, v167 = pairs(v164:GetPlayers())

    while true do
        local v168

        v167, v168 = v165(v166, v167)

        if v167 == nil then
            break
        end
        if v168.Character and v168.Character:FindFirstChild('PCLD_Highlight') then
            v168.Character.PCLD_Highlight:Destroy()
        end
    end
end
local function u174(p170)
    local v173 = p170.CharacterAdded:Connect(function(p171)
        local _FirePlayerPart = p171:WaitForChild('HumanoidRootPart'):WaitForChild('FirePlayerPart')

        _FirePlayerPart.Size = Vector3.new(4.5, 5, 4.5)
        _FirePlayerPart.CollisionGroup = '1'
        _FirePlayerPart.CanQuery = true
    end)

    table.insert(u27, v173)
end
local function u183()
    local v175 = _Players
    local v176, v177, v178 = pairs(v175:GetPlayers())

    while true do
        local v179

        v178, v179 = v176(v177, v178)

        if v178 == nil then
            break
        end
        if v179.Character and v179.Character:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart = v179.Character.HumanoidRootPart

            if _HumanoidRootPart:FindFirstChild('FirePlayerPart') then
                local _FirePlayerPart2 = _HumanoidRootPart.FirePlayerPart

                _FirePlayerPart2.Size = Vector3.new(4.5, 5.5, 4.5)
                _FirePlayerPart2.CollisionGroup = '1'
                _FirePlayerPart2.CanQuery = true
            end
        end

        u174(v179)
    end

    local v182 = _Players.PlayerAdded:Connect(u174)

    table.insert(u27, v182)
end
local function u201(p184)
    while true do
        local _, _ = pcall(function()
            local _GrabParts = workspace:FindFirstChild('GrabParts')

            if _GrabParts and _GrabParts.Name == 'GrabParts' then
                local _WeldConstraint = _GrabParts:FindFirstChild('GrabPart'):FindFirstChild('WeldConstraint')
                local v187 = _WeldConstraint and _WeldConstraint.Part1 and _WeldConstraint.Part1.Parent:FindFirstChild('Head')

                if v187 then
                    while workspace:FindFirstChild('GrabParts') do
                        local v188 = p184 == 'poison' and _PoisonHurtPart or _PaintPlayerPart
                        local v189, v190, v191 = pairs(v188)

                        while true do
                            local v192

                            v191, v192 = v189(v190, v191)

                            if v191 == nil then
                                break
                            end

                            v192.Size = Vector3.new(2, 2, 2)
                            v192.Transparency = 1
                            v192.Position = v187.Position
                        end

                        task.wait()

                        local v193, v194, v195 = pairs(v188)

                        while true do
                            local v196

                            v195, v196 = v193(v194, v195)

                            if v195 == nil then
                                break
                            end

                            v196.Position = Vector3.new(0, -200, 0)
                        end
                    end

                    local v197, v198, v199 = pairs(partsTable)

                    while true do
                        local v200

                        v199, v200 = v197(v198, v199)

                        if v199 == nil then
                            break
                        end

                        v200.Position = Vector3.new(0, -200, 0)
                    end
                end
            end
        end)

        task.wait()
    end
end
local function u205()
    while true do
        pcall(function()
            local _GrabParts2 = workspace:FindFirstChild('GrabParts')

            if _GrabParts2 and _GrabParts2.Name == 'GrabParts' then
                local _WeldConstraint2 = _GrabParts2:FindFirstChild('GrabPart'):FindFirstChild('WeldConstraint')
                local v204 = _WeldConstraint2 and _WeldConstraint2.Part1 and _WeldConstraint2.Part1.Parent:FindFirstChild('Head')

                if v204 then
                    u116(v204)
                end
            end
        end)
        task.wait()
    end
end
local function u217()
    while true do
        pcall(function()
            local _GrabParts3 = workspace:FindFirstChild('GrabParts')

            if _GrabParts3 and _GrabParts3.Name == 'GrabParts' then
                local _WeldConstraint3 = _GrabParts3:FindFirstChild('GrabPart'):FindFirstChild('WeldConstraint')

                if _WeldConstraint3 and _WeldConstraint3.Part1 then
                    local _Parent2 = _WeldConstraint3.Part1.Parent

                    if _Parent2:FindFirstChild('HumanoidRootPart') then
                        while workspace:FindFirstChild('GrabParts') do
                            local v209, v210, v211 = pairs(_Parent2:GetChildren())

                            while true do
                                local v212

                                v211, v212 = v209(v210, v211)

                                if v211 == nil then
                                    break
                                end
                                if v212:IsA('BasePart') then
                                    v212.CanCollide = false
                                end
                            end

                            task.wait()
                        end

                        local v213, v214, v215 = pairs(_Parent2:GetChildren())

                        while true do
                            local v216

                            v215, v216 = v213(v214, v215)

                            if v215 == nil then
                                break
                            end
                            if v216:IsA('BasePart') then
                                v216.CanCollide = true
                            end
                        end
                    end
                end
            end
        end)
        task.wait()
    end
end
local function u231()
    while true do
        pcall(function()
            if u62:FindFirstChild('Campfire') then
                u72(u62:FindFirstChild('Campfire'))
                task.wait(0.5)
            end
            if not u16:FindFirstChild('Head') then
                return
            end

            u108('Campfire', u16.Head.CFrame)

            local _Campfire2 = u62:WaitForChild('Campfire')
            local v219, v220, v221 = pairs(_Campfire2:GetChildren())
            local v222 = nil

            while true do
                local u223

                v221, u223 = v219(v220, v221)

                if v221 == nil then
                    u223 = v222

                    break
                end
                if u223.Name == 'FirePlayerPart' then
                    u223.Size = Vector3.new(10, 10, 10)

                    break
                end
            end

            if not u223 then
            end

            local _Position = u16.Torso.Position

            _SetNetworkOwner:FireServer(u223, u223.CFrame)
            u16:MoveTo(u223.Position)
            task.wait(0.3)
            u16:MoveTo(_Position)

            local _BodyPosition = Instance.new('BodyPosition')

            _BodyPosition.P = 20000
            _BodyPosition.Position = u16.Head.Position + Vector3.new(0, 600, 0)
            _BodyPosition.Parent = _Campfire2.Main

            pcall(function()
                _BodyPosition.Position = u16.Head.Position + Vector3.new(0, 600, 0)

                if u227.Character and (u227.Character.HumanoidRootPart and u227.Character ~= u16) then
                    u223.Position = u227.Character.HumanoidRootPart.Position or u227.Character.Head.Position

                    task.wait()
                end
            end)

            local v226, u227 = v229(v230, v226)

            if v226 ~= nil then
            else
            end

            task.wait()

            local v228 = _Players
            local v229, v230

            v229, v230, v226 = pairs(v228:GetChildren())
        end)
        task.wait()
    end
end
local function u234(p232)
    local _Highlight2 = Instance.new('Highlight')

    _Highlight2.DepthMode = Enum.HighlightDepthMode.Occluded
    _Highlight2.FillTransparency = 1
    _Highlight2.Name = 'Highlight'
    _Highlight2.OutlineColor = Color3.new(0, 0, 1)
    _Highlight2.OutlineTransparency = 0.5
    _Highlight2.Parent = p232

    return _Highlight2
end
local function u238(p235, p236)
    local v237 = p235.Name == 'PartOwner' and p235.Value ~= _LocalPlayer.Name and (p236:FindFirstChild('Highlight') or u65.GetDescendant(u65.FindFirstAncestorOfType(p236, 'Model'), 'Highlight', 'Highlight'))

    if v237 then
        if p235.Value == _LocalPlayer.Name then
            v237.OutlineColor = Color3.new(0, 0, 1)
        else
            v237.OutlineColor = Color3.new(1, 0, 0)
        end
    end
end
local function u244(p239, p240, p241)
    local _BodyPosition2 = Instance.new('BodyPosition')
    local _BodyGyro = Instance.new('BodyGyro')

    _BodyPosition2.P = 15000
    _BodyPosition2.D = 200
    _BodyPosition2.MaxForce = Vector3.new(5000000, 5000000, 5000000)
    _BodyPosition2.Position = p240
    _BodyPosition2.Parent = p239
    _BodyGyro.P = 15000
    _BodyGyro.D = 200
    _BodyGyro.MaxTorque = Vector3.new(5000000, 5000000, 5000000)
    _BodyGyro.CFrame = p241
    _BodyGyro.Parent = p239
end
local function u270()
    while true do
        pcall(function()
            local _GrabParts4 = workspace:FindFirstChild('GrabParts')

            if _GrabParts4 then
                local _GrabPart = _GrabParts4:FindFirstChild('GrabPart')

                if _GrabPart then
                    local _WeldConstraint4 = _GrabPart:FindFirstChild('WeldConstraint')

                    if _WeldConstraint4 and _WeldConstraint4.Part1 then
                        local u248 = _WeldConstraint4.Part1.Name == 'SoundPart' and _WeldConstraint4.Part1 or (_WeldConstraint4.Part1.Parent.SoundPart or (_WeldConstraint4.Part1.Parent.PrimaryPart or _WeldConstraint4.Part1))

                        if u248 then
                            if u248.Anchored then
                                return
                            elseif not u69(u248, workspace.Map) then
                                local v249 = _Players
                                local v250, v251, v252 = pairs(v249:GetChildren())

                                while true do
                                    local v253

                                    v252, v253 = v250(v251, v252)

                                    if v252 == nil then
                                        break
                                    end
                                    if u69(u248, v253.Character) then
                                        return
                                    end
                                end

                                local v254, v255, v256 = pairs(u248:GetDescendants())
                                local v257 = true

                                while true do
                                    local v258

                                    v256, v258 = v254(v255, v256)

                                    if v256 == nil then
                                        break
                                    end
                                    if table.find(u36, v258) then
                                        v257 = false
                                    end
                                end

                                if v257 and not table.find(u36, u248) then
                                    local v259

                                    if u65.FindFirstAncestorOfType(u248, 'Model') and u65.FindFirstAncestorOfType(u248, 'Model') ~= workspace then
                                        v259 = u65.FindFirstAncestorOfType(u248, 'Model') or u248
                                    else
                                        v259 = u248
                                    end

                                    u234(v259)
                                    table.insert(u36, u248)

                                    local v261 = v259.DescendantAdded:Connect(function(p260)
                                        u238(p260, u248)
                                    end)

                                    table.insert(u37, v261)
                                end
                                if u65.FindFirstAncestorOfType(u248, 'Model') and u65.FindFirstAncestorOfType(u248, 'Model') ~= workspace then
                                    local v262, v263, v264 = ipairs(u65.FindFirstAncestorOfType(u248, 'Model'):GetDescendants())

                                    while true do
                                        local v265

                                        v264, v265 = v262(v263, v264)

                                        if v264 == nil then
                                            break
                                        end
                                        if v265:IsA('BodyPosition') or v265:IsA('BodyGyro') then
                                            v265:Destroy()
                                        end
                                    end
                                else
                                    local v266, v267, v268 = ipairs(u248:GetChildren())

                                    while true do
                                        local v269

                                        v268, v269 = v266(v267, v268)

                                        if v268 == nil then
                                            break
                                        end
                                        if v269:IsA('BodyPosition') or v269:IsA('BodyGyro') then
                                            v269:Destroy()
                                        end
                                    end
                                end

                                while workspace:FindFirstChild('GrabParts') do
                                    task.wait()
                                end

                                u244(u248, u248.Position, u248.CFrame)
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
            else
                return
            end
        end)
        task.wait()
    end
end
local function u279()
    while true do
        pcall(function()
            local _GrabParts5 = workspace:FindFirstChild('GrabParts')

            if _GrabParts5 then
                local _GrabPart2 = _GrabParts5:FindFirstChild('GrabPart')

                if _GrabPart2 then
                    local _WeldConstraint5 = _GrabPart2:FindFirstChild('WeldConstraint')

                    if _WeldConstraint5 and _WeldConstraint5.Part1 then
                        local _Part1 = _WeldConstraint5.Part1

                        if _Part1 then
                            if u69(_Part1, workspace.Map) then
                                return
                            elseif _Part1.Name == 'FirePlayerPart' then
                                local v275, v276, v277 = ipairs(_Part1:GetChildren())

                                while true do
                                    local v278

                                    v277, v278 = v275(v276, v277)

                                    if v277 == nil then
                                        break
                                    end
                                    if v278:IsA('BodyPosition') or v278:IsA('BodyGyro') then
                                        v278:Destroy()
                                    end
                                end
                                while workspace:FindFirstChild('GrabParts') do
                                    task.wait()
                                end

                                u244(_Part1, _Part1.Position, _Part1.CFrame)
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
            else
                return
            end
        end)
        task.wait()
    end
end
local function u285()
    local v280, v281, v282 = ipairs(u36)

    while true do
        local v283

        v282, v283 = v280(v281, v282)

        if v282 == nil then
            break
        end
        if v283 then
            if v283:FindFirstChild('BodyPosition') then
                v283.BodyPosition:Destroy()
            end
            if v283:FindFirstChild('BodyGyro') then
                v283.BodyGyro:Destroy()
            end

            local v284 = not v283:FindFirstChild('Highlight') and v283.Parent

            if v284 then
                v284 = v283.Parent:FindFirstChild('Highlight')
            end
            if v284 then
                v284:Destroy()
            end
        end
    end

    u104(u37)

    u36 = {}
end
local function _(p286)
    local v287, v288, v289 = ipairs(u38)

    while true do
        local v290

        v289, v290 = v287(v288, v289)

        if v289 == nil then
            break
        end
        if v290.primaryPart and v290.primaryPart == p286 then
            local v291, v292, v293 = ipairs(v290.group)

            while true do
                local v294

                v293, v294 = v291(v292, v293)

                if v293 == nil then
                    break
                end

                local _BodyPosition3 = v294.part:FindFirstChild('BodyPosition')
                local _BodyGyro2 = v294.part:FindFirstChild('BodyGyro')

                if _BodyPosition3 then
                    _BodyPosition3.Position = (p286.CFrame * v294.offset).Position
                end
                if _BodyGyro2 then
                    _BodyGyro2.CFrame = p286.CFrame * v294.offset
                end
            end
        end
    end
end
local function u306()
    local v297, v298, v299 = ipairs(u38)

    while true do
        local v300

        v299, v300 = v297(v298, v299)

        if v299 == nil then
            break
        end

        local v301, v302, v303 = ipairs(v300.group)

        while true do
            local v304

            v303, v304 = v301(v302, v303)

            if v303 == nil then
                break
            end
            if v304.part then
                if v304.part:FindFirstChild('BodyPosition') then
                    v304.part.BodyPosition:Destroy()
                end
                if v304.part:FindFirstChild('BodyGyro') then
                    v304.part.BodyGyro:Destroy()
                end
            end
        end

        if v300.primaryPart and v300.primaryPart.Parent then
            local v305 = v300.primaryPart:FindFirstChild('Highlight') or v300.primaryPart.Parent:FindFirstChild('Highlight')

            if v305 then
                v305:Destroy()
            end
        end
    end

    u104(u39)
    u104(u40)

    u38 = {}
end
local function u309()
    local v307 = u36[1]

    if v307 then
        if v307:FindFirstChild('BodyPosition') then
            v307.BodyPosition:Destroy()
        end
        if v307:FindFirstChild('BodyGyro') then
            v307.BodyGyro:Destroy()
        end

        local v308 = v307.Parent:FindFirstChild('Highlight') or v307:FindFirstChild('Highlight')

        if v308 then
            v308:Destroy()
        end
    end
end
local function u317()
    while true do
        pcall(function()
            local _Character3 = _LocalPlayer.Character

            if _Character3 and (_Character3:FindFirstChild('Head') and _Character3:FindFirstChild('HumanoidRootPart')) then
                local _ = _Character3.Head
                local _HumanoidRootPart2 = _Character3.HumanoidRootPart
                local v312, v313, v314 = pairs(u36)

                while true do
                    local u315

                    v314, u315 = v312(v313, v314)

                    if v314 == nil then
                        break
                    end

                    coroutine.wrap(function()
                        if u315 and (u315.Position - _HumanoidRootPart2.Position).Magnitude <= 30 then
                            local v316 = u315:FindFirstChild('Highlight') or u315.Parent:FindFirstChild('Highlight')

                            if v316 and v316.OutlineColor == Color3.new(1, 0, 0) then
                                _SetNetworkOwner:FireServer(u315, u315.CFrame)

                                if u315:WaitForChild('PartOwner') and u315.PartOwner.Value == _LocalPlayer.Name then
                                    v316.OutlineColor = Color3.new(0, 0, 1)
                                end
                            end
                        end
                    end)()
                end
            end
        end)
        task.wait(0.02)
    end
end
local function u330(p318)
    local _Ragdolled = p318:WaitForChild('Humanoid'):FindFirstChild('Ragdolled')

    if _Ragdolled then
        antiExplosionConnection = _Ragdolled:GetPropertyChangedSignal('Value'):Connect(function()
            if _Ragdolled.Value then
                local v320 = p318
                local v321, v322, v323 = ipairs(v320:GetChildren())

                while true do
                    local v324

                    v323, v324 = v321(v322, v323)

                    if v323 == nil then
                        break
                    end
                    if v324:IsA('BasePart') then
                        v324.Anchored = true
                    end
                end
            else
                local v325 = p318
                local v326, v327, v328 = ipairs(v325:GetChildren())

                while true do
                    local v329

                    v328, v329 = v326(v327, v328)

                    if v328 == nil then
                        break
                    end
                    if v329:IsA('BasePart') then
                        v329.Anchored = false
                    end
                end
            end
        end)
    end
end

local u331 = 1

local function u337(p332, p333)
    if p332.Character and (p332.Character:FindFirstChild('HumanoidRootPart') and p333) then
        local v334 = u331 == 1 and 'LeftDetector' or 'RightDetector'
        local v335 = u331 == 1 and 'LeftWeld' or 'RightWeld'
        local v336 = {
            p333:FindFirstChild(v334),
            p332.Character:FindFirstChild('HumanoidRootPart'),
            p333:FindFirstChild(v334):FindFirstChild(v335),
        }

        blobman:WaitForChild('BlobmanSeatAndOwnerScript'):WaitForChild('CreatureGrab'):FireServer(unpack(v336))

        u331 = u331 == 1 and 2 or 1
    end
end

local v338 = 'https://raw.githubusercontent.com/deividcomsono/Obsidian/main/'
local u339 = loadstring(game:HttpGet(v338 .. 'Library.lua'))()
local v340 = loadstring(game:HttpGet(v338 .. 'addons/ThemeManager.lua'))()
local v341 = loadstring(game:HttpGet(v338 .. 'addons/SaveManager.lua'))()
local _Options = u339.Options
local _Toggles = u339.Toggles

u339.ForceCheckbox = false

local v344 = u339
local v345 = u339.CreateWindow(v344, {
    Title = 'Phoenix Hub',
    Center = true,
    AutoShow = true,
    TabPadding = 8,
    MenuFadeTime = 0.2,
})
local v346 = {
    Main = v345:AddTab('Main'),
    Target = v345:AddTab('Target'),
    Combat = v345:AddTab('Combat'),
    Visuals = v345:AddTab('Visuals'),
    LocalPlayer = v345:AddTab('LocalPlayer'),
    ObjectGrab = v345:AddTab('Object Grab'),
    BlobMan = v345:AddTab('BlobMan'),
    Fun = v345:AddTab('Fun / Troll'),
    Settings = v345:AddTab('Settings'),
}
local _Information = v346.Main:AddLeftGroupbox('Information')

_Information:AddLabel('Welcome to Phoenix Hub!')
_Information:AddLabel('User: ' .. _LocalPlayer.Name)
_Information:AddButton('Join Discord Server', function()
    setclipboard('https://discord.gg/C79QAfZC')
    u339:Notify('Discord Link Copied!', 3)
end)

local _Defense = v346.Main:AddLeftGroupbox('Defense')

_Defense:AddToggle('AntiGrab', {
    Text = 'Anti Grab',
    Default = false,
    Callback = function(p349)
        if p349 then
            u20 = _RunService.Heartbeat:Connect(function()
                local _Character4 = _LocalPlayer.Character

                if _Character4 and _Character4:FindFirstChild('Head') and _LocalPlayer.Character.Head:FindFirstChild('PartOwner') then
                    _Struggle:FireServer()
                    _ReplicatedStorage.GameCorrectionEvents.StopAllVelocity:FireServer()

                    local v351, v352, v353 = pairs(_LocalPlayer.Character:GetChildren())

                    while true do
                        local v354

                        v353, v354 = v351(v352, v353)

                        if v353 == nil then
                            break
                        end
                        if v354:IsA('BasePart') then
                            v354.Anchored = true
                        end
                    end
                    while _LocalPlayer.IsHeld.Value do
                        task.wait()
                    end

                    local v355, v356, v357 = pairs(_LocalPlayer.Character:GetChildren())

                    while true do
                        local v358

                        v357, v358 = v355(v356, v357)

                        if v357 == nil then
                            break
                        end
                        if v358:IsA('BasePart') then
                            v358.Anchored = false
                        end
                    end
                end
            end)
        elseif u20 then
            u20:Disconnect()

            u20 = nil
        end
    end,
})
_Defense:AddToggle('AntiKickGrab', {
    Text = 'Anti Kick Grab',
    Default = false,
    Callback = function(p359)
        if p359 then
            u26 = _RunService.Heartbeat:Connect(function()
                local _Character5 = _LocalPlayer.Character

                if _Character5 and _Character5:FindFirstChild('HumanoidRootPart') and _Character5:FindFirstChild('HumanoidRootPart'):FindFirstChild('FirePlayerPart') then
                    local _PartOwner = _Character5:FindFirstChild('HumanoidRootPart'):FindFirstChild('FirePlayerPart'):FindFirstChild('PartOwner')

                    if _PartOwner and _PartOwner.Value ~= _LocalPlayer.Name then
                        local v362 = {
                            _Character5:WaitForChild('HumanoidRootPart'),
                            0,
                        }

                        _ReplicatedStorage:WaitForChild('CharacterEvents'):WaitForChild('RagdollRemote'):FireServer(unpack(v362))
                        print('grabbity shap!')
                        task.wait(0.1)
                        _Struggle:FireServer()
                    end
                end
            end)
        elseif u26 then
            u26:Disconnect()

            u26 = nil
        end
    end,
})
_Defense:AddToggle('AntiKickShuriken', {
    Text = 'anti kick',
    Default = false,
    Callback = function(p363)
        u47 = p363

        if p363 then
            u133()

            u48 = task.spawn(u143)
        else
            if u46 and u46.Parent then
                u46:Destroy()
            end

            u46 = nil
        end
    end,
})
_Defense:AddToggle('AntiExplosion', {
    Text = 'Anti Explosion',
    Default = false,
    Callback = function(p364)
        if p364 then
            if _LocalPlayer.Character then
                u330(_LocalPlayer.Character)
            end

            antiExplosionConnection = _LocalPlayer.CharacterAdded:Connect(function(p365)
                if antiExplosionConnection and type(antiExplosionConnection) ~= 'function' then
                    antiExplosionConnection:Disconnect()
                end

                u330(p365)
            end)
        elseif antiExplosionConnection and type(antiExplosionConnection) ~= 'function' then
            antiExplosionConnection:Disconnect()

            antiExplosionConnection = nil
        end
    end,
})
_Defense:AddToggle('BurgerFix', {
    Text = 'Anti Input Lag',
    Default = false,
    Callback = function(p366)
        if p366 then
            u35 = task.spawn(function()
                while true do
                    pcall(function()
                        local _Character6 = _LocalPlayer.Character
                        local _Backpack = _LocalPlayer.Backpack
                        local v369 = _Character6 and _Backpack and (_Character6:FindFirstChild('Burger') or _Backpack:FindFirstChild('Burger') or (_Character6:FindFirstChildWhichIsA('Tool') or _Backpack:FindFirstChildWhichIsA('Tool')))

                        if v369 then
                            v369.Parent = _Character6
                            v369.Parent = _Backpack
                        end
                    end)
                    task.wait()
                end
            end)
        elseif u35 then
            task.cancel(u35)

            u35 = nil
        end
    end,
})
v346.Main:AddRightGroupbox('Self Defense'):AddToggle('AirSuspend', {
    Text = 'Self Defense / Air Suspend',
    Default = false,
    Callback = function(p370)
        if p370 then
            u21 = coroutine.create(function()
                while task.wait(0.02) do
                    local _Character7 = _LocalPlayer.Character
                    local v372 = _Character7 and _Character7:FindFirstChild('Head') and _Character7.Head:FindFirstChild('PartOwner')

                    if v372 then
                        local v373 = _Players:FindFirstChild(v372.Value)

                        if v373 and v373.Character then
                            _Struggle:FireServer()
                            _SetNetworkOwner:FireServer(v373.Character.Head or v373.Character.Torso, v373.Character.HumanoidRootPart.FirePlayerPart.CFrame)
                            task.wait(0.1)

                            local _Torso = v373.Character:FindFirstChild('Torso')

                            if _Torso then
                                local v375 = _Torso:FindFirstChild('l') or Instance.new('BodyVelocity')

                                v375.Name = 'l'
                                v375.Parent = _Torso
                                v375.Velocity = Vector3.new(0, 50, 0)
                                v375.MaxForce = Vector3.new(0, math.huge, 0)

                                _Debris:AddItem(v375, 100)
                            end
                        end
                    end
                end
            end)

            coroutine.resume(u21)
        elseif u21 then
            coroutine.close(u21)

            u21 = nil
        end
    end,
})
v346.Visuals:AddLeftGroupbox('ESP Features'):AddToggle('PCLD_Toggle', {
    Text = 'PCLD (White Highlight)',
    Default = false,
    Callback = function(p376)
        u52 = p376

        if p376 then
            u159()
        else
            u169()
        end
    end,
})

local _CameraFOV = v346.Visuals:AddRightGroupbox('Camera & FOV')

_CameraFOV:AddToggle('EnableFOV', {
    Text = 'Enable Field of View',
    Default = false,
    Callback = function(p378)
        u50 = p378

        if p378 then
            u51 = task.spawn(u144)
        elseif workspace.CurrentCamera then
            workspace.CurrentCamera.FieldOfView = 70
        end
    end,
})
_CameraFOV:AddSlider('FOVValue', {
    Text = 'Field of View',
    Default = 70,
    Min = 30,
    Max = 120,
    Rounding = 0,
    Callback = function(p379)
        u49 = p379
    end,
})

local _TargetInteraction = v346.Target:AddLeftGroupbox('Target Interaction')

local function u387()
    local v381 = _Players
    local v382, v383, v384 = pairs(v381:GetPlayers())
    local v385 = {}

    while true do
        local v386

        v384, v386 = v382(v383, v384)

        if v384 == nil then
            break
        end
        if v386 ~= _LocalPlayer then
            table.insert(v385, v386.DisplayName .. ' (@' .. v386.Name .. ')')
        end
    end

    return v385
end
local function u390(p388)
    local v389 = p388:match('@(.*)%)')

    if v389 then
        return _Players:FindFirstChild(v389)
    else
        return nil
    end
end

_TargetInteraction:AddDropdown('TargetSelector', {
    Values = u387(),
    Default = 1,
    Multi = false,
    Text = 'select player for kick',
    Callback = function(p391)
        u64 = u390(p391)
    end,
})
_TargetInteraction:AddButton('refresh player list', function()
    _Options.TargetSelector:SetValues(u387())
    _Options.TargetSelector:SetValue(nil)
end)
_TargetInteraction:AddToggle('KickSpamGrab', {
    Text = 'kick (spam grab)',
    Default = false,
    Callback = function(p392)
        if p392 then
            if not u64 then
                u339:Notify('No target selected!', 3)
                _Toggles.KickSpamGrab:SetValue(false)

                return
            end

            local v393, v394, v395 = pairs(game.Workspace:GetDescendants())
            local v396 = nil

            while true do
                local u397

                v395, u397 = v393(v394, v395)

                if v395 == nil then
                    u397 = v396

                    break
                end
                if u397.Name == 'CreatureBlobman' and u397:FindFirstChild('VehicleSeat') and (u397.VehicleSeat:FindFirstChild('SeatWeld') and u69(u397.VehicleSeat.SeatWeld.Part1, _LocalPlayer.Character)) then
                    break
                end
            end

            u31 = coroutine.create(function()
                while _Toggles.KickSpamGrab.Value do
                    if u64 and u64.Character and u64.Character:FindFirstChild('HumanoidRootPart') then
                        local _HumanoidRootPart3 = u64.Character.HumanoidRootPart

                        _SetNetworkOwner:FireServer(_HumanoidRootPart3, _HumanoidRootPart3.CFrame)

                        if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                            _HumanoidRootPart3.CFrame = _LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 15, 0)
                            _HumanoidRootPart3.AssemblyLinearVelocity = Vector3.zero
                            _HumanoidRootPart3.AssemblyAngularVelocity = Vector3.zero
                        end

                        _DestroyGrabLine:FireServer(_HumanoidRootPart3)

                        if u397 then
                            for _ = 1, 5 do
                                u337(u64, u397)
                            end
                        end
                        if u13 and u14 then
                            for _ = 1, 5 do
                                u13:FireServer(_HumanoidRootPart3)
                                u13:FireServer(_HumanoidRootPart3)
                                u14:FireServer(_HumanoidRootPart3)
                            end

                            if _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                                _HumanoidRootPart3.CFrame = _LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.new(0, 15, 0)
                                _HumanoidRootPart3.AssemblyLinearVelocity = Vector3.zero
                            end
                        end
                    end

                    task.wait()
                end
            end)

            coroutine.resume(u31)
        elseif u31 then
            coroutine.close(u31)

            u31 = nil
        end
    end,
})
_TargetInteraction:AddToggle('LoopKillState', {
    Text = 'Loop Kill (ChangeState)',
    Default = false,
    Callback = function(p399)
        if p399 then
            if not u64 then
                u339:Notify('No target selected!', 3)
                _Toggles.LoopKillState:SetValue(false)

                return
            end
            if u32 then
                task.cancel(u32)
            end

            u32 = task.spawn(function()
                while _Toggles.LoopKillState.Value do
                    pcall(function()
                        if u64 and u64.Character and u64.Character:FindFirstChild('Humanoid') then
                            local _Character8 = u64.Character
                            local _HumanoidRootPart4 = _Character8:FindFirstChild('HumanoidRootPart')
                            local _Humanoid = _Character8:FindFirstChild('Humanoid')
                            local _Character9 = _LocalPlayer.Character

                            if _Character9 then
                                _Character9 = _Character9:FindFirstChild('HumanoidRootPart')
                            end
                            if _HumanoidRootPart4 and (_Humanoid and (_Character9 and _Humanoid.Health > 0)) then
                                local _CFrame = _Character9.CFrame

                                _Character9.CFrame = _HumanoidRootPart4.CFrame * CFrame.new(0, -2, 1)

                                _SetNetworkOwner:FireServer(_HumanoidRootPart4, _HumanoidRootPart4.CFrame)
                                _Humanoid:ChangeState(Enum.HumanoidStateType.Dead)

                                _Humanoid.Health = 0

                                task.wait(0.05)

                                _Character9.CFrame = _CFrame
                            end
                        end
                    end)
                    task.wait(0.15)
                end
            end)
        elseif u32 then
            task.cancel(u32)

            u32 = nil
        end
    end,
})
_TargetInteraction:AddToggle('LoopKickUniversal', {
    Text = 'Loop Kick (blobman)',
    Default = false,
    Callback = function(p405)
        if p405 then
            if not u64 then
                u339:Notify('No target selected!', 3)
                _Toggles.LoopKickUniversal:SetValue(false)

                return
            end

            local function v411()
                local v406 = u62 and u62:FindFirstChild('CreatureBlobman')

                if v406 then
                    return v406
                end

                local v407, v408, v409 = pairs(workspace:GetDescendants())

                while true do
                    local v410

                    v409, v410 = v407(v408, v409)

                    if v409 == nil then
                        break
                    end
                    if v410.Name == 'CreatureBlobman' and (v410:FindFirstChild('VehicleSeat') and v410.VehicleSeat.Occupant == _LocalPlayer.Character.Humanoid) then
                        return v410
                    end
                end

                return nil
            end

            local v412 = v411()

            if not v412 then
                u339:Notify('Spawn a Blobman first!', 4)
                _Toggles.LoopKickUniversal:SetValue(false)

                return
            end

            local _VehicleSeat = v412:FindFirstChild('VehicleSeat')

            if _VehicleSeat and _LocalPlayer.Character and (_LocalPlayer.Character:FindFirstChild('Humanoid') and _LocalPlayer.Character.Humanoid.SeatPart ~= _VehicleSeat) then
                u339:Notify('Auto-Sitting in Blobman...', 2)

                _LocalPlayer.Character.HumanoidRootPart.CFrame = _VehicleSeat.CFrame

                task.wait(0.5)
            end

            local v414 = _LocalPlayer.Character.Humanoid.SeatPart and _LocalPlayer.Character.Humanoid.SeatPart.Parent == v412 or v411()

            if not v414 then
                u339:Notify('FAILED TO SIT! Aborting.', 3)
                _Toggles.LoopKickUniversal:SetValue(false)

                return
            end

            local _BlobmanSeatAndOwnerScript = v414:FindFirstChild('BlobmanSeatAndOwnerScript')

            if not _BlobmanSeatAndOwnerScript then
                return
            end

            local _CreatureGrab = _BlobmanSeatAndOwnerScript:WaitForChild('CreatureGrab')
            local _CreatureDrop = _BlobmanSeatAndOwnerScript:WaitForChild('CreatureDrop')
            local _RightDetector = v414:FindFirstChild('RightDetector')

            if _RightDetector then
                _RightDetector = _RightDetector:FindFirstChild('RightWeld')
            end

            local u419 = not _RightDetector and v414:FindFirstChild('LeftDetector')

            if u419 then
                u419 = u419:FindFirstChild('LeftWeld')
            end
            if u33 then
                task.cancel(u33)
            end

            u33 = task.spawn(function()
                local u420 = false
                local u421 = nil
                local u422 = CFrame.new(-2.8, 0, 0)

                if u419 and u419.Name == 'LeftWeld' then
                    u422 = CFrame.new(2.8, 0, 0)
                end

                pcall(function()
                    local _HumanoidRootPart5 = _LocalPlayer.Character.HumanoidRootPart
                    local _HumanoidRootPart6 = u64.Character.HumanoidRootPart

                    u421 = _HumanoidRootPart5.CFrame
                    _HumanoidRootPart5.CFrame = _HumanoidRootPart6.CFrame * u422

                    task.wait(0.15)
                    _CreatureGrab:FireServer(nil, _HumanoidRootPart6, u419)
                    task.wait(0.05)

                    _HumanoidRootPart5.CFrame = u421

                    task.wait(0.1)

                    u420 = true
                end)

                while _Toggles.LoopKickUniversal.Value do
                    pcall(function()
                        if u64 and u64.Character and (u64.Character:FindFirstChild('HumanoidRootPart') and _LocalPlayer.Character and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')) then
                            local _HumanoidRootPart7 = _LocalPlayer.Character.HumanoidRootPart
                            local _HumanoidRootPart8 = u64.Character.HumanoidRootPart

                            if u421 then
                                _HumanoidRootPart7.CFrame = u421
                            end

                            _CreatureDrop:FireServer(u419)
                            task.wait()
                            _CreatureGrab:FireServer(nil, _HumanoidRootPart8, u419)

                            if (_HumanoidRootPart7.Position - _HumanoidRootPart8.Position).Magnitude > 50 then
                                _HumanoidRootPart7.CFrame = _HumanoidRootPart8.CFrame * u422

                                task.wait(0.1)
                                _CreatureGrab:FireServer(nil, _HumanoidRootPart8, u419)

                                _HumanoidRootPart7.CFrame = u421
                            end
                        end
                    end)
                    task.wait(0.05)
                end
            end)
        elseif u33 then
            task.cancel(u33)

            u33 = nil
        end
    end,
})
_TargetInteraction:AddToggle('DestroyGucciLoop', {
    Text = 'Destroy Gucci (Seat) Loop',
    Default = false,
    Callback = function(p427)
        if p427 then
            if not u34 then
                u34 = task.spawn(function()
                    while _Toggles.DestroyGucciLoop.Value do
                        pcall(function()
                            if u64 then
                                local _Name = u64.Name
                                local v429 = workspace:FindFirstChild(_Name .. 'SpawnedInToys')

                                if v429 then
                                    local _CreatureBlobman = v429:FindFirstChild('CreatureBlobman')
                                    local v431 = _CreatureBlobman and _CreatureBlobman:FindFirstChild('VehicleSeat')

                                    if v431 then
                                        local _Character10 = _LocalPlayer.Character

                                        if _Character10 then
                                            _Character10 = _Character10:FindFirstChild('HumanoidRootPart')
                                        end
                                        if _Character10 then
                                            _Character10.CFrame = v431.CFrame
                                        end
                                    end
                                end
                            end
                        end)
                        task.wait(0.1)
                    end
                end)
            end
        elseif u34 then
            task.cancel(u34)

            u34 = nil
        end
    end,
})

local _StrengthSettings = v346.Combat:AddLeftGroupbox('Strength Settings')

_StrengthSettings:AddSlider('StrengthPower', {
    Text = 'Strength Power',
    Default = 300,
    Min = 300,
    Max = 10000,
    Rounding = 0,
    Compact = false,
    Callback = function(p434)
        _G.strength = p434
    end,
})
_StrengthSettings:AddToggle('EnableStrength', {
    Text = 'Enable Strength',
    Default = false,
    Callback = function(p435)
        if p435 then
            u19 = workspace.ChildAdded:Connect(function(p436)
                local v437 = p436.Name == 'GrabParts' and p436.GrabPart.WeldConstraint.Part1

                if v437 then
                    local _BodyVelocity = Instance.new('BodyVelocity', v437)
                    local u439 = nil

                    u439 = p436:GetPropertyChangedSignal('Parent'):Connect(function()
                        if not p436.Parent then
                            if _UserInputService:GetLastInputType() ~= Enum.UserInputType.MouseButton2 then
                                _BodyVelocity:Destroy()
                            else
                                _BodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                                _BodyVelocity.Velocity = workspace.CurrentCamera.CFrame.LookVector * _G.strength

                                _Debris:AddItem(_BodyVelocity, 1)
                            end

                            u439:Disconnect()
                        end
                    end)
                end
            end)
        elseif u19 then
            u19:Disconnect()
        end
    end,
})

local _GrabEffects = v346.Combat:AddRightGroupbox('Grab Effects')

_GrabEffects:AddToggle('PoisonGrab', {
    Text = 'Poison Grab',
    Default = false,
    Callback = function(p441)
        if p441 then
            u22 = coroutine.create(function()
                u201('poison')
            end)

            coroutine.resume(u22)
        else
            if u22 then
                coroutine.close(u22)

                u22 = nil
            end

            local v442, v443, v444 = pairs(_PoisonHurtPart)

            while true do
                local v445

                v444, v445 = v442(v443, v444)

                if v444 == nil then
                    break
                end

                v445.Position = Vector3.new(0, -200, 0)
            end
        end
    end,
})
_GrabEffects:AddToggle('RadioactiveGrab', {
    Text = 'Radioactive Grab',
    Default = false,
    Callback = function(p446)
        if p446 then
            u23 = coroutine.create(function()
                u201('radioactive')
            end)

            coroutine.resume(u23)
        else
            if u23 then
                coroutine.close(u23)

                u23 = nil
            end

            local v447, v448, v449 = pairs(_PaintPlayerPart)

            while true do
                local v450

                v449, v450 = v447(v448, v449)

                if v449 == nil then
                    break
                end

                v450.Position = Vector3.new(0, -200, 0)
            end
        end
    end,
})
_GrabEffects:AddToggle('FireGrab', {
    Text = 'Fire Grab',
    Default = false,
    Callback = function(p451)
        if p451 then
            u24 = coroutine.create(u205)

            coroutine.resume(u24)
        elseif u24 then
            coroutine.close(u24)

            u24 = nil
        end
    end,
})
_GrabEffects:AddToggle('NoclipGrab', {
    Text = 'Noclip Grab',
    Default = false,
    Callback = function(p452)
        if p452 then
            u25 = coroutine.create(u217)

            coroutine.resume(u25)
        elseif u25 then
            coroutine.close(u25)

            u25 = nil
        end
    end,
})

local _KickFeatures = v346.Combat:AddLeftGroupbox('Kick Features')

_KickFeatures:AddToggle('KickGrab', {
    Text = 'Kick Grab',
    Default = false,
    Callback = function(p454)
        if p454 then
            u183()
        else
            local v455, v456, v457 = pairs(u27)

            while true do
                local v458

                v457, v458 = v455(v456, v457)

                if v457 == nil then
                    break
                end

                v458:Disconnect()
            end

            u27 = {}
        end
    end,
})
_KickFeatures:AddToggle('KickGrabAnchor', {
    Text = 'Kick Grab Anchor',
    Default = false,
    Callback = function(p459)
        if p459 then
            if not anchorKickCoroutine or coroutine.status(anchorKickCoroutine) == 'dead' then
                anchorKickCoroutine = coroutine.create(u279)

                coroutine.resume(anchorKickCoroutine)
            end
        elseif anchorKickCoroutine then
            coroutine.close(anchorKickCoroutine)

            anchorKickCoroutine = nil
        end
    end,
})
v346.Combat:AddRightGroupbox('Dangerous'):AddToggle('FireAll', {
    Text = 'Fire All (Spam)',
    Default = false,
    Callback = function(p460)
        if p460 then
            u29 = coroutine.create(u231)

            coroutine.resume(u29)
        elseif u29 then
            coroutine.close(u29)

            u29 = nil
        end
    end,
})

local _Movement = v346.LocalPlayer:AddLeftGroupbox('Movement')

_Movement:AddToggle('CrouchSpeed', {
    Text = 'Crouch Speed',
    Default = false,
    Callback = function(p462)
        if p462 then
            u42 = coroutine.create(function()
                while true do
                    pcall(function()
                        if u16.Humanoid then
                            if u16.Humanoid.WalkSpeed == 5 then
                                u16.Humanoid.WalkSpeed = u55
                            end
                        end
                    end)
                    task.wait()
                end
            end)

            coroutine.resume(u42)
        elseif u42 then
            coroutine.close(u42)

            u42 = nil

            if u16.Humanoid then
                u16.Humanoid.WalkSpeed = 16
            end
        end
    end,
})
_Movement:AddSlider('SetCrouchSpeed', {
    Text = 'Set Crouch Speed',
    Default = 50,
    Min = 6,
    Max = 1000,
    Rounding = 0,
    Callback = function(p463)
        u55 = p463
    end,
})
_Movement:AddToggle('CrouchJumpPower', {
    Text = 'Crouch Jump Power',
    Default = false,
    Callback = function(p464)
        if p464 then
            u43 = coroutine.create(function()
                while true do
                    pcall(function()
                        if u16.Humanoid then
                            if u16.Humanoid.JumpPower == 12 then
                                u16.Humanoid.JumpPower = u56
                            end
                        end
                    end)
                    task.wait()
                end
            end)

            coroutine.resume(u43)
        elseif u43 then
            coroutine.close(u43)

            u43 = nil

            if u16.Humanoid then
                u16.Humanoid.JumpPower = 24
            end
        end
    end,
})
_Movement:AddSlider('SetCrouchJump', {
    Text = 'Set Crouch Jump Power',
    Default = 50,
    Min = 6,
    Max = 1000,
    Rounding = 0,
    Callback = function(p465)
        u56 = p465
    end,
})

local _Anchoring = v346.ObjectGrab:AddLeftGroupbox('Anchoring')

_Anchoring:AddToggle('AnchorGrab', {
    Text = 'Anchor Grab',
    Default = false,
    Callback = function(p467)
        if p467 then
            if not u30 or coroutine.status(u30) == 'dead' then
                u30 = coroutine.create(u270)

                coroutine.resume(u30)
            end
        elseif u30 then
            coroutine.close(u30)

            u30 = nil
        end
    end,
})
_Anchoring:AddButton('Unanchor Parts', function()
    u285()
end)
_Anchoring:AddButton('Disassemble Parts', function()
    u306()
    u285()

    if u41 then
        coroutine.close(u41)

        u41 = nil
    end
end)
_Anchoring:AddButton('Unanchor Header Part', function()
    u309()
end)
v346.ObjectGrab:AddRightGroupbox('Recovery'):AddToggle('AutoRecover', {
    Text = 'Auto Recover Dropped Parts',
    Default = false,
    Callback = function(p468)
        if p468 then
            if not u18 or coroutine.status(u18) == 'dead' then
                u18 = coroutine.create(u317)

                coroutine.resume(u18)
            end
        elseif u18 then
            coroutine.close(u18)

            u18 = nil
        end
    end,
})

local _ServerDestroyer = v346.BlobMan:AddLeftGroupbox('Server Destroyer')

_ServerDestroyer:AddToggle('DestroyServer', {
    Text = 'Destroy Server (Blobman)',
    Default = false,
    Callback = function(p470)
        if p470 then
            print('Toggle enabled')

            u28 = coroutine.create(function()
                local v471, v472, v473 = pairs(game.Workspace:GetDescendants())
                local v474 = false

                while true do
                    local v475

                    v473, v475 = v471(v472, v473)

                    if v473 == nil then
                        break
                    end
                    if v475.Name == 'CreatureBlobman' and v475:FindFirstChild('VehicleSeat') and (v475.VehicleSeat:FindFirstChild('SeatWeld') and u69(v475.VehicleSeat.SeatWeld.Part1, _LocalPlayer.Character)) then
                        blobman = v475
                        v474 = true

                        break
                    end
                end

                if v474 then
                    while true do
                        pcall(function()
                            while task.wait() do
                                local v476 = _Players
                                local v477, v478, v479 = pairs(v476:GetChildren())

                                while true do
                                    local v480

                                    v479, v480 = v477(v478, v479)

                                    if v479 == nil then
                                        break
                                    end
                                    if blobman and v480 ~= _LocalPlayer then
                                        u337(v480, blobman)
                                        task.wait(_G.BlobmanDelay)
                                    end
                                end
                            end
                        end)
                        task.wait(0.02)
                    end
                else
                    u339:Notify('You must be mounted on a blobman!', 3)

                    blobman = nil

                    coroutine.close(u28)

                    u28 = nil

                    return
                end
            end)

            coroutine.resume(u28)
        elseif u28 then
            coroutine.close(u28)

            u28 = nil
            blobman = nil
        end
    end,
})
_ServerDestroyer:AddSlider('DestroySpeed', {
    Text = 'Destroy Speed',
    Default = 0.5,
    Min = 0.05,
    Max = 1,
    Rounding = 2,
    Callback = function(p481)
        _G.BlobmanDelay = p481
    end,
})

local _CoinVisual = v346.Fun:AddLeftGroupbox('Coin Visual')

_CoinVisual:AddInput('CoinCount', {
    Default = '',
    Numeric = true,
    Finished = false,
    Text = 'Number of Coins',
    Callback = function(p483)
        u61 = p483
    end,
})
_CoinVisual:AddButton('Get Coin (Visual)', function()
    local v484 = tonumber(u61) or 0

    game.Players.LocalPlayer:WaitForChild('PlayerGui'):WaitForChild('MenuGui').TopRight.CoinsFrame.CoinsDisplay.Coins.Text = tostring(v484)
end)

local _DecoyControl = v346.Fun:AddRightGroupbox('Decoy Control')

_DecoyControl:AddSlider('DecoyOffset', {
    Text = 'Decoy Offset',
    Default = 10,
    Min = 1,
    Max = 50,
    Rounding = 0,
    Callback = function(p486)
        u57 = p486
    end,
})
_DecoyControl:AddInput('CircleRadius', {
    Default = '10',
    Numeric = true,
    Finished = true,
    Text = 'Circle Radius',
    Callback = function(p487)
        u59 = tonumber(p487) or 10
    end,
})
_DecoyControl:AddButton('Decoy Follow', function()
    local v488, v489, v490 = pairs(workspace:GetDescendants())
    local u491 = {}

    while true do
        local v492, v493 = v488(v489, v490)

        if v492 == nil then
            break
        end

        v490 = v492

        if v493:IsA('Model') and v493.Name == 'YouDecoy' then
            table.insert(u491, v493)
        end
    end

    local u494 = #u491
    local u495 = math.ceil(u494 / 2)

    local function u510()
        local v496, v497, v498 = pairs(u491)

        while true do
            local v499

            v498, v499 = v496(v497, v498)

            if v498 == nil then
                break
            end

            local _Torso2 = v499:FindFirstChild('Torso')

            if _Torso2 then
                local _BodyPosition4 = _Torso2:FindFirstChild('BodyPosition')
                local _BodyGyro3 = _Torso2:FindFirstChild('BodyGyro')

                if _BodyPosition4 and _BodyGyro3 then
                    local v503 = nil

                    if u60 then
                        if u16 and u16:FindFirstChild('HumanoidRootPart') then
                            local _Position2 = u16.HumanoidRootPart.Position
                            local v505 = (v498 - u495) * u57
                            local _LookVector = u16.HumanoidRootPart.CFrame.LookVector
                            local _RightVector = u16.HumanoidRootPart.CFrame.RightVector

                            v503 = _Position2 - _LookVector * u57 + _RightVector * v505
                        end
                    else
                        local v508 = u95()

                        if v508 and v508.Character and v508.Character:FindFirstChild('HumanoidRootPart') then
                            local v509 = math.rad((v498 - 1) * (360 / u494))

                            v503 = v508.Character.HumanoidRootPart.Position + Vector3.new(math.cos(v509) * u59, 0, math.sin(v509) * u59)
                            _BodyGyro3.CFrame = CFrame.new(_Torso2.Position, v508.Character.HumanoidRootPart.Position)
                        end
                    end
                    if v503 then
                        if u58 >= (v503 - _Torso2.Position).Magnitude then
                            _BodyPosition4.Position = _Torso2.Position
                            _BodyGyro3.CFrame = _Torso2.CFrame
                        else
                            _BodyPosition4.Position = v503

                            if u60 then
                                _BodyGyro3.CFrame = CFrame.new(_Torso2.Position, v503)
                            end
                        end
                    end
                end
            end
        end
    end
    local function v516(p511)
        local _Torso3 = p511:FindFirstChild('Torso')

        if _Torso3 then
            local _BodyPosition5 = Instance.new('BodyPosition')
            local _BodyGyro4 = Instance.new('BodyGyro')

            _BodyPosition5.Parent = _Torso3
            _BodyGyro4.Parent = _Torso3
            _BodyPosition5.MaxForce = Vector3.new(40000, 40000, 40000)
            _BodyPosition5.D = 100
            _BodyPosition5.P = 100
            _BodyGyro4.MaxTorque = Vector3.new(40000, 40000, 40000)
            _BodyGyro4.D = 100
            _BodyGyro4.P = 20000

            local v515 = _RunService.Heartbeat:Connect(u510)

            table.insert(u44, v515)
            _SetNetworkOwner:FireServer(_Torso3, u16.Head.CFrame)
        end
    end

    local v517, v518, v519 = pairs(u491)
    local v520 = u494

    while true do
        local v521

        v519, v521 = v517(v518, v519)

        if v519 == nil then
            break
        end

        v516(v521)
    end

    u339:Notify('Decoys connected: ' .. v520, 3)
end)
_DecoyControl:AddButton('Toggle Follow Mode', function()
    u60 = not u60
end)
_DecoyControl:AddButton('Disconnect Clones', function()
    u104(u44)
end)
v340:SetLibrary(u339)
v341:SetLibrary(u339)
v341:IgnoreThemeSettings()
v341:SetIgnoreIndexes({
    'MenuKeybindFix4',
})
v340:SetFolder('PhoenixHub')
v341:SetFolder('PhoenixHub/Configs')

local _Menu = v346.Settings:AddRightGroupbox('Menu')

_Menu:AddButton('Unload', function()
    u339:Unload()
end)
_Menu:AddLabel('Menu Keybind'):AddKeyPicker('MenuKeybindFix4', {
    Default = 'RightControl',
    NoUI = true,
    Text = 'Menu Keybind',
})
v340:ApplyToTab(v346.Settings)
v341:BuildConfigSection(v346.Settings)

u339.ToggleKeybind = _Options.MenuKeybindFix4

v341:LoadAutoloadConfig()
