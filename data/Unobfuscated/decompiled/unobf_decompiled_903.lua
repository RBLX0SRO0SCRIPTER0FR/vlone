
local _HttpService = game:GetService('HttpService')
local _RunService = game:GetService('RunService')
local _Players = game:GetService('Players')
local _UserInputService = game:GetService('UserInputService')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _Debris = game:GetService('Debris')
local _GrabEvents = _ReplicatedStorage:WaitForChild('GrabEvents')
local _MenuToys = _ReplicatedStorage:WaitForChild('MenuToys')
local _CharacterEvents = _ReplicatedStorage:WaitForChild('CharacterEvents')
local _SetNetworkOwner = _GrabEvents:WaitForChild('SetNetworkOwner')
local _Struggle = _CharacterEvents:WaitForChild('Struggle')

_GrabEvents:WaitForChild('CreateGrabLine')
_GrabEvents:WaitForChild('DestroyGrabLine')

local _DestroyToy = _MenuToys:WaitForChild('DestroyToy')
local _LocalPlayer = _Players.LocalPlayer
local u14 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()

_LocalPlayer.CharacterAdded:Connect(function(p15)
    u14 = p15
end)

local u16 = nil
local u17 = nil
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
local u28 = {}
local u29 = {}
local u30 = {}
local u31 = nil
local u32 = nil
local u33 = {}
local u34 = {}
local u35 = nil
local u36 = nil
local u37 = nil
local u38 = nil
local u39 = nil
local u40 = nil
local u41 = nil
local u42 = nil
local u43 = nil
local u44 = nil
local u45 = {}
local u46 = nil
local u47 = 15
local u48 = 5
local u49 = 10
local u50 = 1
local u51 = 50
local u52 = 50
local u53 = 1
local u54 = 20
local u55 = loadstring(game:HttpGet('https://raw.githubusercontent.com/shlexware/Orion/main/source'))()
local u56 = true
local u57 = workspace:FindFirstChild(_LocalPlayer.Name .. 'SpawnedInToys')
local u58 = {}

_G.ToyToLoad = 'BombMissile'
_G.MaxMissiles = 9
_G.BlobmanDelay = 0.005

local function u60(p59)
    _DestroyToy:FireServer(p59 or u57:FindFirstChildWhichIsA('Model'))
end
local function v67(p61)
    local v62, v63, v64 = ipairs(workspace.Map:GetDescendants())
    local v65 = {}

    while true do
        local v66

        v64, v66 = v62(v63, v64)

        if v64 == nil then
            break
        end
        if v66:IsA('Part') and v66.Name == p61 then
            table.insert(v65, v66)
        end
    end

    return v65
end

local _PoisonHurtPart = v67('PoisonHurtPart')
local _PaintPlayerPart = v67('PaintPlayerPart')

local function v71(p70)
    table.insert(u58, p70.Name)
end
local function v77(p72)
    local v73, v74, v75 = ipairs(u58)

    while true do
        local v76

        v75, v76 = v73(v74, v75)

        if v75 == nil then
            break
        end
        if v76 == p72.Name then
            table.remove(u58, v75)

            break
        end
    end
end

_Players.PlayerAdded:Connect(v71)
_Players.PlayerRemoving:Connect(v77)

local v78, v79, v80 = pairs(_LocalPlayer:WaitForChild('PlayerGui'):WaitForChild('MenuGui'):WaitForChild('Menu'):WaitForChild('TabContents'):WaitForChild('Toys'):WaitForChild('Contents'):GetChildren())
local u81 = u57
local u82 = u14
local u83 = {}
local u84 = {}

local function u88(p85, p86)
    local _Parent = p85.Parent

    while _Parent do
        if _Parent == p86 then
            return true
        end

        _Parent = _Parent.Parent
    end

    return false
end

local u89 = {}
local u90 = nil

while true do
    local v91, v92 = v78(v79, v80)

    if v91 == nil then
        break
    end

    v80 = v91

    if v92.Name ~= 'UIGridLayout' then
        u83[v92.Name] = true
    end
end

local function u101()
    local _huge = math.huge
    local v94 = _Players
    local v95, v96, v97 = pairs(v94:GetPlayers())
    local v98 = nil

    while true do
        local v99

        v97, v99 = v95(v96, v97)

        if v97 == nil then
            break
        end
        if v99 ~= _LocalPlayer and v99.Character and v99.Character:FindFirstChild('HumanoidRootPart') then
            local _Magnitude = (u82.HumanoidRootPart.Position - v99.Character.HumanoidRootPart.Position).Magnitude

            if _Magnitude < _huge then
                v98 = v99
                _huge = _Magnitude
            end
        end
    end

    return v98
end
local function u107(p102)
    local v103, v104, v105 = ipairs(p102)

    while true do
        local v106

        v105, v106 = v103(v104, v105)

        if v105 == nil then
            break
        end

        v106:Disconnect()
    end
end
local function u112(p108, p109, _)
    task.spawn(function()
        local v110 = CFrame.new(p109)
        local v111 = Vector3.new(0, 90, 0)

        _ReplicatedStorage.MenuToys.SpawnToyRemoteFunction:InvokeServer(p108, v110, v111)
    end)
end
local function u115(p113)
    if not u81:FindFirstChild('Campfire') then
        u112('Campfire', Vector3.new(-72.9304581, -5.96906614, -265.543732))
    end

    local _Campfire = u81:FindFirstChild('Campfire')

    u41 = _Campfire:FindFirstChild('FirePlayerPart') or _Campfire.FirePlayerPart
    u41.Size = Vector3.new(7, 7, 7)
    u41.Position = p113.Position

    task.wait(0.3)

    u41.Position = Vector3.new(0, -50, 0)
end
local function u120(p116)
    local v119 = p116.CharacterAdded:Connect(function(p117)
        local _FirePlayerPart = p117:WaitForChild('HumanoidRootPart'):WaitForChild('FirePlayerPart')

        _FirePlayerPart.Size = Vector3.new(4.5, 5, 4.5)
        _FirePlayerPart.CollisionGroup = '1'
        _FirePlayerPart.CanQuery = true
    end)

    table.insert(u45, v119)
end
local function u129()
    local v121 = _Players
    local v122, v123, v124 = pairs(v121:GetPlayers())

    while true do
        local v125

        v124, v125 = v122(v123, v124)

        if v124 == nil then
            break
        end
        if v125.Character and v125.Character:FindFirstChild('HumanoidRootPart') then
            local _HumanoidRootPart = v125.Character.HumanoidRootPart

            if _HumanoidRootPart:FindFirstChild('FirePlayerPart') then
                local _FirePlayerPart2 = _HumanoidRootPart.FirePlayerPart

                _FirePlayerPart2.Size = Vector3.new(4.5, 5.5, 4.5)
                _FirePlayerPart2.CollisionGroup = '1'
                _FirePlayerPart2.CanQuery = true
            end
        end

        u120(v125)
    end

    local v128 = _Players.PlayerAdded:Connect(u120)

    table.insert(u45, v128)
end
local function u146(p130)
    while true do
        local _, _ = pcall(function()
            local _GrabParts = workspace:FindFirstChild('GrabParts')
            local v132 = _GrabParts and _GrabParts.Name == 'GrabParts' and _GrabParts:FindFirstChild('GrabPart'):FindFirstChild('WeldConstraint').Part1.Parent:FindFirstChild('Head')

            if v132 then
                while workspace:FindFirstChild('GrabParts') do
                    local v133 = p130 == 'poison' and _PoisonHurtPart or _PaintPlayerPart
                    local v134, v135, v136 = pairs(v133)

                    while true do
                        local v137

                        v136, v137 = v134(v135, v136)

                        if v136 == nil then
                            break
                        end

                        v137.Size = Vector3.new(2, 2, 2)
                        v137.Transparency = 1
                        v137.Position = v132.Position
                    end

                    wait()

                    local v138, v139, v140 = pairs(v133)

                    while true do
                        local v141

                        v140, v141 = v138(v139, v140)

                        if v140 == nil then
                            break
                        end

                        v141.Position = Vector3.new(0, -200, 0)
                    end
                end

                local v142, v143, v144 = pairs(partsTable)

                while true do
                    local v145

                    v144, v145 = v142(v143, v144)

                    if v144 == nil then
                        break
                    end

                    v145.Position = Vector3.new(0, -200, 0)
                end
            end
        end)

        wait()
    end
end
local function u149()
    while true do
        local _, _ = pcall(function()
            local _GrabParts2 = workspace:FindFirstChild('GrabParts')
            local v148 = _GrabParts2 and _GrabParts2.Name == 'GrabParts' and _GrabParts2:FindFirstChild('GrabPart'):FindFirstChild('WeldConstraint').Part1.Parent:FindFirstChild('Head')

            if v148 then
                u115(v148)
            end
        end)

        wait()
    end
end
local function u160()
    while true do
        local _, _ = pcall(function()
            local _GrabParts3 = workspace:FindFirstChild('GrabParts')

            if _GrabParts3 and _GrabParts3.Name == 'GrabParts' then
                local _Parent2 = _GrabParts3:FindFirstChild('GrabPart'):FindFirstChild('WeldConstraint').Part1.Parent

                if _Parent2.HumanoidRootPart then
                    while workspace:FindFirstChild('GrabParts') do
                        local v152, v153, v154 = pairs(_Parent2:GetChildren())

                        while true do
                            local v155

                            v154, v155 = v152(v153, v154)

                            if v154 == nil then
                                break
                            end
                            if v155:IsA('BasePart') then
                                v155.CanCollide = false
                            end
                        end

                        wait()
                    end

                    local v156, v157, v158 = pairs(_Parent2:GetChildren())

                    while true do
                        local v159

                        v158, v159 = v156(v157, v158)

                        if v158 == nil then
                            break
                        end
                        if v159:IsA('BasePart') then
                            v159.CanCollide = true
                        end
                    end
                end
            end
        end)

        wait()
    end
end
local function u164(p161, p162)
    task.spawn(function()
        local v163 = Vector3.new(0, 0, 0)

        _ReplicatedStorage.MenuToys.SpawnToyRemoteFunction:InvokeServer(p161, p162, v163)
    end)
end
local function u180()
    while true do
        local v178, v179 = pcall(function()
            if u81:FindFirstChild('Campfire') then
                u60(u81:FindFirstChild('Campfire'))
                wait(0.5)
            end

            u164('Campfire', u82.Head.CFrame)

            local _Campfire2 = u81:WaitForChild('Campfire')
            local v166, v167, v168 = pairs(_Campfire2:GetChildren())
            local v169 = nil

            while true do
                v168, u170 = v166(v167, v168)

                if v168 == nil then
                    break
                end
                if u170.Name == 'FirePlayerPart' then
                    u170.Size = Vector3.new(10, 10, 10)
                end
            end

            local u170 = v169
            local _Position = u82.Torso.Position

            _SetNetworkOwner:FireServer(u170, u170.CFrame)
            u82:MoveTo(u170.Position)
            wait(0.3)
            u82:MoveTo(_Position)

            local _BodyPosition = Instance.new('BodyPosition')

            _BodyPosition.P = 20000
            _BodyPosition.Position = u82.Head.Position + Vector3.new(0, 600, 0)
            _BodyPosition.Parent = _Campfire2.Main

            local v173 = _Players
            local v174, v175, v176 = pairs(v173:GetChildren())

            pcall(function()
                _BodyPosition.Position = u82.Head.Position + Vector3.new(0, 600, 0)

                if u177.Character and (u177.Character.HumanoidRootPart and u177.Character ~= u82) then
                    u170.Position = u177.Character.HumanoidRootPart.Position or u177.Character.Head.Position

                    wait()
                end
            end)

            local u177

            v176, u177 = v174(v175, v176)

            if v176 ~= nil then
            else
            end

            wait()
        end)

        if not v178 then
            warn('Error in fireAll: ' .. tostring(v179))
        end

        wait()
    end
end
local function u183(p181)
    local _Highlight = Instance.new('Highlight')

    _Highlight.DepthMode = Enum.HighlightDepthMode.Occluded
    _Highlight.FillTransparency = 1
    _Highlight.Name = 'Highlight'
    _Highlight.OutlineColor = Color3.new(0, 0, 1)
    _Highlight.OutlineTransparency = 0.5
    _Highlight.Parent = p181

    return _Highlight
end
local function u187(p184, p185)
    local v186 = p184.Name == 'PartOwner' and p185.Parent:FindFirstChild('Highlight')

    if v186 then
        if p184.Value == _LocalPlayer.Name then
            v186.OutlineColor = Color3.new(0, 0, 1)
        else
            v186.OutlineColor = Color3.new(1, 0, 0)
        end
    end
end
local function u193(p188, p189, p190)
    local _BodyPosition2 = Instance.new('BodyPosition')
    local _BodyGyro = Instance.new('BodyGyro')

    _BodyPosition2.P = 15000
    _BodyPosition2.D = 200
    _BodyPosition2.MaxForce = Vector3.new(5000000, 5000000, 5000000)
    _BodyPosition2.Position = p189
    _BodyPosition2.Parent = p188
    _BodyGyro.P = 15000
    _BodyGyro.D = 200
    _BodyGyro.MaxTorque = Vector3.new(5000000, 5000000, 5000000)
    _BodyGyro.CFrame = p190
    _BodyGyro.Parent = p188
end
local function u215()
    while true do
        pcall(function()
            local _GrabParts4 = workspace:FindFirstChild('GrabParts')

            if _GrabParts4 then
                local _GrabPart = _GrabParts4:FindFirstChild('GrabPart')

                if _GrabPart then
                    local _WeldConstraint = _GrabPart:FindFirstChild('WeldConstraint')

                    if _WeldConstraint and _WeldConstraint.Part1 then
                        local _Part1 = _WeldConstraint.Part1

                        if _Part1 then
                            if not u88(_Part1, workspace.Map) then
                                local v198 = _Players
                                local v199, v200, v201 = pairs(v198:GetChildren())

                                while true do
                                    local v202

                                    v201, v202 = v199(v200, v201)

                                    if v201 == nil then
                                        break
                                    end
                                    if u88(_Part1, v202.Character) then
                                        return
                                    end
                                end

                                if not table.find(u27, _Part1) then
                                    local v203 = u183
                                    local v204

                                    if _Part1.Parent:IsA('Model') then
                                        v204 = _Part1.Parent or _Part1
                                    else
                                        v204 = _Part1
                                    end

                                    v203(v204)
                                    table.insert(u27, _Part1)

                                    local v206 = _Part1.Parent.DescendantAdded:Connect(function(p205)
                                        u187(p205, _Part1)
                                    end)

                                    table.insert(u28, v206)
                                end

                                local v207, v208, v209 = ipairs(_Part1:GetChildren())

                                while true do
                                    local v210

                                    v209, v210 = v207(v208, v209)

                                    if v209 == nil then
                                        break
                                    end
                                    if v210:IsA('BodyPosition') or v210:IsA('BodyGyro') then
                                        v210:Destroy()
                                        print(true)
                                    end
                                end

                                if _Part1.Parent:IsA('Model') then
                                    local v211, v212, v213 = ipairs(_Part1.Parent:GetDescendants())

                                    while true do
                                        local v214

                                        v213, v214 = v211(v212, v213)

                                        if v213 == nil then
                                            break
                                        end
                                        if v214:IsA('BodyPosition') or v214:IsA('BodyGyro') then
                                            v214:Destroy()
                                        end
                                    end
                                end

                                while workspace:FindFirstChild('GrabParts') do
                                    wait()
                                end

                                u193(_Part1, _Part1.Position, _Part1.CFrame)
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
        wait()
    end
end
local function u224()
    while true do
        pcall(function()
            local _GrabParts5 = workspace:FindFirstChild('GrabParts')

            if _GrabParts5 then
                local _GrabPart2 = _GrabParts5:FindFirstChild('GrabPart')

                if _GrabPart2 then
                    local _WeldConstraint2 = _GrabPart2:FindFirstChild('WeldConstraint')

                    if _WeldConstraint2 and _WeldConstraint2.Part1 then
                        local _Part12 = _WeldConstraint2.Part1

                        if _Part12 then
                            if u88(_Part12, workspace.Map) then
                                return
                            elseif _Part12.Name == 'FirePlayerPart' then
                                local v220, v221, v222 = ipairs(_Part12:GetChildren())

                                while true do
                                    local v223

                                    v222, v223 = v220(v221, v222)

                                    if v222 == nil then
                                        break
                                    end
                                    if v223:IsA('BodyPosition') or v223:IsA('BodyGyro') then
                                        v223:Destroy()
                                    end
                                end
                                while workspace:FindFirstChild('GrabParts') do
                                    wait()
                                end

                                u193(_Part12, _Part12.Position, _Part12.CFrame)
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
        wait()
    end
end
local function u229()
    local v225, v226, v227 = ipairs(u27)

    while true do
        local v228

        v227, v228 = v225(v226, v227)

        if v227 == nil then
            break
        end
        if v228 then
            if v228:FindFirstChild('BodyPosition') then
                v228.BodyPosition:Destroy()
            end
            if v228:FindFirstChild('BodyGyro') then
                v228.BodyGyro:Destroy()
            end
            if v228.Parent and v228.Parent:FindFirstChild('Highlight') then
                v228.Parent.Highlight:Destroy()
            end
        end
    end

    u107(u28)

    u27 = {}
end
local function u241(p230)
    local v231, v232, v233 = ipairs(u29)

    while true do
        local v234

        v233, v234 = v231(v232, v233)

        if v233 == nil then
            break
        end
        if v234.primaryPart and v234.primaryPart == p230 then
            local v235, v236, v237 = ipairs(v234.group)

            while true do
                local v238

                v237, v238 = v235(v236, v237)

                if v237 == nil then
                    break
                end

                local _BodyPosition3 = v238.part:FindFirstChild('BodyPosition')
                local _BodyGyro2 = v238.part:FindFirstChild('BodyGyro')

                if _BodyPosition3 then
                    _BodyPosition3.Position = (p230.CFrame * v238.offset).Position
                end
                if _BodyGyro2 then
                    _BodyGyro2.CFrame = p230.CFrame * v238.offset
                end
            end
        end
    end
end
local function u254()
    if #u27 == 0 then
        u55:MakeNotification({
            Name = 'Error',
            Content = 'No anchored parts found',
            Image = 'rbxassetid://4483345998',
            Time = 5,
        })
    end

    local u242 = u27[1]

    if u242 then
        local v243 = u242.Parent:FindFirstChild('Highlight') or u242:FindFirstChild('Highlight')

        if not v243 then
            local v244 = u183
            local v245

            if u242.Parent:IsA('Model') then
                v245 = u242.Parent or u242
            else
                v245 = u242
            end

            v243 = v244(v245)
        end

        v243.OutlineColor = Color3.new(0, 1, 0)

        local v246, v247, v248 = ipairs(u27)
        local v249 = {}

        while true do
            local v250

            v248, v250 = v246(v247, v248)

            if v248 == nil then
                break
            end
            if v250 ~= u242 then
                local v251 = {
                    part = v250,
                    offset = u242.CFrame:toObjectSpace(v250.CFrame),
                }

                table.insert(v249, v251)
            end
        end

        table.insert(u29, {
            primaryPart = u242,
            group = v249,
        })

        local v252 = u242:GetPropertyChangedSignal('CFrame'):Connect(function()
            u241(u242)
        end)

        table.insert(u30, v252)

        local v253 = _RunService.RenderStepped:Connect(function()
            u241(u242)
        end)

        table.insert(u34, v253)
    end
end
local function u264()
    local v255, v256, v257 = ipairs(u29)

    while true do
        local v258

        v257, v258 = v255(v256, v257)

        if v257 == nil then
            break
        end

        local v259, v260, v261 = ipairs(v258.group)

        while true do
            local v262

            v261, v262 = v259(v260, v261)

            if v261 == nil then
                break
            end
            if v262.part then
                if v262.part:FindFirstChild('BodyPosition') then
                    v262.part.BodyPosition:Destroy()
                end
                if v262.part:FindFirstChild('BodyGyro') then
                    v262.part.BodyGyro:Destroy()
                end
            end
        end

        if v258.primaryPart and v258.primaryPart.Parent then
            local v263 = v258.primaryPart.Parent:FindFirstChild('Highlight') or v258.primaryPart:FindFirstChild('Highlight')

            if v263 then
                v263:Destroy()
            end
        end
    end

    u107(u30)
    u107(u34)

    u29 = {}
end
local function u269()
    while true do
        pcall(function()
            local v265, v266, v267 = ipairs(u29)

            while true do
                local v268

                v267, v268 = v265(v266, v267)

                if v267 == nil then
                    break
                end

                u241(v268.primaryPart)
            end
        end)
        wait()
    end
end
local function v272()
    local v270 = u27[1]

    if v270 then
        if v270:FindFirstChild('BodyPosition') then
            v270.BodyPosition:Destroy()
        end
        if v270:FindFirstChild('BodyGyro') then
            v270.BodyGyro:Destroy()
        end

        local v271 = v270.Parent:FindFirstChild('Highlight') or v270:FindFirstChild('Highlight')

        if v271 then
            v271:Destroy()
        end
    end
end
local function u280()
    while true do
        local _, _ = pcall(function()
            local _Character = _LocalPlayer.Character

            if _Character and (_Character:FindFirstChild('Head') and _Character:FindFirstChild('HumanoidRootPart')) then
                local _ = _Character.Head
                local _HumanoidRootPart2 = _Character.HumanoidRootPart
                local v275, v276, v277 = pairs(u27)

                while true do
                    local u278

                    v277, u278 = v275(v276, v277)

                    if v277 == nil then
                        break
                    end

                    coroutine.wrap(function()
                        if u278 and (u278.Position - _HumanoidRootPart2.Position).Magnitude <= 40 then
                            local v279 = u278.Parent:FindFirstChild('Highlight') or u278:FindFirstChild('Highlight')

                            if v279 and v279.OutlineColor == Color3.new(1, 0, 0) then
                                _SetNetworkOwner:FireServer(u278, u278.CFrame)

                                if u278:WaitForChild('PartOwner') and u278.PartOwner.Value == _LocalPlayer.Name then
                                    print('yoyoyo set and r eady')
                                end

                                v279.OutlineColor = Color3.new(0, 0, 1)

                                task.wait(0.1)
                            end
                        end
                    end)()
                end
            end
        end)

        wait(0.02)
    end
end
local function u295()
    while true do
        local v293, v294 = pcall(function()
            if not u81:FindFirstChild('FoodBanana') then
                u112('FoodBanana', Vector3.new(-72.9304581, -5.96906614, -265.543732))
            end

            local _FoodBanana = u81:WaitForChild('FoodBanana')
            local v282, v283, v284 = pairs(_FoodBanana:GetChildren())
            local v285 = nil

            while true do
                v284, u286 = v282(v283, v284)

                if v284 == nil then
                    break
                end
                if u286.Name == 'BananaPeel' and u286:FindFirstChild('TouchInterest') then
                    u286.Size = Vector3.new(10, 10, 10)
                    u286.Transparency = 1
                end
            end

            local u286 = v285
            local _BodyPosition4 = Instance.new('BodyPosition')

            _BodyPosition4.P = 20000
            _BodyPosition4.Parent = _FoodBanana.Main

            local v288 = _Players
            local v289, v290, v291 = pairs(v288:GetChildren())

            pcall(function()
                if u292.Character and u292.Character ~= u82 then
                    u286.Position = u292.Character.HumanoidRootPart.Position or u292.Character.Head.Position
                    _BodyPosition4.Position = u82.Head.Position + Vector3.new(0, 600, 0)

                    wait()
                end
            end)

            local u292

            v291, u292 = v289(v290, v291)

            if v291 ~= nil then
            else
            end

            wait()
        end)

        if not v293 then
            warn('Error in ragdollAll: ' .. tostring(v294))
        end

        wait()
    end
end
local function u315(p296)
    if p296 then
        if not u83[_G.ToyToLoad] then
            u55:MakeNotification({
                Name = 'Missing toy',
                Content = 'You do not own the ' .. _G.ToyToLoad .. ' toy.',
                Image = 'rbxassetid://4483345998',
                Time = 3,
            })

            return
        end
        if not u20 then
            u20 = coroutine.create(function()
                u17 = u81.ChildAdded:Connect(function(p297)
                    if p297.Name == _G.ToyToLoad and (p297:WaitForChild('ThisToysNumber', 1) and p297.ThisToysNumber.Value == u81.ToyNumber.Value - 1) then
                        local u298 = nil

                        u298 = u81.ChildRemoved:Connect(function(p299)
                            if p299 == p297 then
                                u298:Disconnect()
                            end
                        end)

                        _SetNetworkOwner:FireServer(p297.Body, p297.Body.CFrame)

                        local _PartOwner = p297.Body:WaitForChild('PartOwner', 0.5)

                        p297.DescendantAdded:Connect(function(p301)
                            if p301.Name == 'PartOwner' and p301.Value ~= _LocalPlayer.Name then
                                u60(p297)
                                connection:Disconnect()
                            end
                        end)
                        _Debris:AddItem(connectio, 60)

                        if _PartOwner and _PartOwner.Value == _LocalPlayer.Name then
                            local v302, v303, v304 = pairs(p297:GetChildren())
                            local v305 = u298

                            while true do
                                local v306

                                v304, v306 = v302(v303, v304)

                                if v304 == nil then
                                    break
                                end
                                if v306:IsA('BasePart') then
                                    v306.CanCollide = false
                                end
                            end

                            p297:SetPrimaryPartCFrame(CFrame.new(-72.9304581, -3.96906614, -265.543732))
                            wait(0.2)

                            local v307, v308, v309 = pairs(p297:GetChildren())

                            while true do
                                local v310

                                v309, v310 = v307(v308, v309)

                                if v309 == nil then
                                    break
                                end
                                if v310:IsA('BasePart') then
                                    v310.Anchored = true
                                end
                            end

                            table.insert(u84, p297)
                            p297.AncestryChanged:Connect(function()
                                if not p297.Parent then
                                    local v311, v312, v313 = ipairs(u84)

                                    while true do
                                        local v314

                                        v313, v314 = v311(v312, v313)

                                        if v313 == nil then
                                            break
                                        end
                                        if v314 == p297 then
                                            table.remove(u84, v313)

                                            break
                                        end
                                    end
                                end
                            end)
                            v305:Disconnect()
                        else
                            u60(p297)
                        end
                    end
                end)

                while true do
                    if _LocalPlayer.CanSpawnToy and (_LocalPlayer.CanSpawnToy.Value and #u84 < _G.MaxMissiles) and u82:FindFirstChild('Head') then
                        u164(_G.ToyToLoad, u82.Head.CFrame or u82.HumanoidRootPart.CFrame)
                    end

                    _RunService.Heartbeat:Wait()
                end
            end)

            coroutine.resume(u20)
        end
    else
        if u20 then
            coroutine.close(u20)

            u20 = nil
        end
        if u17 then
            u17:Disconnect()
        end
    end
end
local function u328(p316)
    local _Ragdolled = p316:WaitForChild('Humanoid'):FindFirstChild('Ragdolled')

    if _Ragdolled then
        u18 = _Ragdolled:GetPropertyChangedSignal('Value'):Connect(function()
            if _Ragdolled.Value then
                local v318 = p316
                local v319, v320, v321 = ipairs(v318:GetChildren())

                while true do
                    local v322

                    v321, v322 = v319(v320, v321)

                    if v321 == nil then
                        break
                    end
                    if v322:IsA('BasePart') then
                        v322.Anchored = true
                    end
                end
            else
                local v323 = p316
                local v324, v325, v326 = ipairs(v323:GetChildren())

                while true do
                    local v327

                    v326, v327 = v324(v325, v326)

                    if v326 == nil then
                        break
                    end
                    if v327:IsA('BasePart') then
                        v327.Anchored = false
                    end
                end
            end
        end)
    end
end

local u329 = 1

local function u334(p330, p331)
    if u329 ~= 1 then
        if p330.Character and p330.Character:FindFirstChild('HumanoidRootPart') then
            local v332 = {
                p331:FindFirstChild('RightDetector'),
                p330.Character:FindFirstChild('HumanoidRootPart'),
                p331:FindFirstChild('RightDetector'):FindFirstChild('RightWeld'),
            }

            p331:WaitForChild('BlobmanSeatAndOwnerScript'):WaitForChild('CreatureGrab'):FireServer(unpack(v332))

            u329 = 1
        end
    elseif p330.Character and p330.Character:FindFirstChild('HumanoidRootPart') then
        local v333 = {
            p331:FindFirstChild('LeftDetector'),
            p330.Character:FindFirstChild('HumanoidRootPart'),
            p331:FindFirstChild('LeftDetector'):FindFirstChild('LeftWeld'),
        }

        p331:WaitForChild('BlobmanSeatAndOwnerScript'):WaitForChild('CreatureGrab'):FireServer(unpack(v333))

        u329 = 2
    end
end

local v338 = (function()
    local u335 = 'https://raw.githubusercontent.com/Undebolted/FTAP/main/VERSION.json'
    local v336, v337 = pcall(function()
        return game:HttpGet(u335)
    end)

    if v336 then
        return _HttpService:JSONDecode(v337).version
    end

    warn('Failed to get version: ' .. v337)

    return 'Unknown'
end)()
local v339 = _HttpService:JSONDecode((game:HttpGet('https://raw.githubusercontent.com/Undebolted/FTAP/main/WhitelistedUserId.txt')))
local v340, v341, v342 = pairs(v339)
local u343 = u112
local u344 = u115
local v345 = u107
local u346 = u164
local v347 = {}

while true do
    local v348

    v342, v348 = v340(v341, v342)

    if v342 == nil then
        break
    end
    if tonumber(v342) then
        table.insert(v347, tonumber(v342))
        print(v342)
    end
end

local v349, v350, v351 = pairs(v347)
local v352 = false

while true do
    local v353

    v351, v353 = v349(v350, v351)

    if v351 == nil then
        break
    end
    if v353 == _LocalPlayer.UserId then
        v352 = true

        break
    end
end

if v338 ~= '8.2-stable' then
    u55:MakeNotification({
        Name = 'Script version mismatch!',
        Content = 'You seem to have an older version of RageByte. Original Loadstring has been copied',
        Image = 'rbxassetid://4483345998',
        Time = 8,
    })
    setclipboard('loadstring(game:HttpGet("https://raw.githubusercontent.com/Undebolted/FTAP/main/Script.lua",true))()')
    wait(12)
    u55:Destroy()
    wait(9000000000)
end
if v352 then
    u55:MakeNotification({
        Name = "You're whitelisted!",
        Content = 'Enjoy your stay! (https://discord.gg/Ga8GnkDdrh)',
        Image = 'rbxassetid://4483345998',
        Time = 5,
    })
else
    u55:MakeNotification({
        Name = "You're not whitelisted!",
        Content = 'Please purchase the script in our discord server! Invite has been copied (https://discord.gg/Ga8GnkDdrh)',
        Image = 'rbxassetid://4483345998',
        Time = 8,
    })
    setclipboard('https://discord.gg/Ga8GnkDdrh')
    wait(12)
    u55:Destroy()
    wait(9000000000)
end

local v354 = u55:MakeWindow({
    Name = 'RageByte - Latest: ' .. v338,
    HidePremium = false,
    SaveConfig = true,
    ConfigFolder = 'RageByte HUB',
    IntroEnabled = true,
    IntroText = 'RageByte' .. v338,
    IntroIcon = 'https://i.ibb.co/hM1SrzQ/glitched-dark-image.png',
    Icon = 'https://i.ibb.co/hM1SrzQ/glitched-dark-image.png',
})
local v355 = v354:MakeTab({
    Name = 'Grab',
    Icon = 'rbxassetid://4483362458',
    PremiumOnly = false,
})
local v356 = v354:MakeTab({
    Name = 'Object Grab',
    Icon = 'rbxassetid://4483362458',
    PremiumOnly = false,
})
local v357 = v354:MakeTab({
    Name = 'Defense',
    Icon = 'rbxassetid://4483362458',
    PremiumOnly = false,
})
local v358 = v354:MakeTab({
    Name = 'Blob-man Grab',
    Icon = 'rbxassetid://4483362458',
    PremiumOnly = false,
})
local v359 = v354:MakeTab({
    Name = 'Fun',
    Icon = 'rbxassetid://4483362458',
    PremiumOnly = false,
})
local v360 = v354:MakeTab({
    Name = 'Auras',
    Icon = 'rbxassetid://4483362458',
    PremiumOnly = false,
})
local v361 = v354:MakeTab({
    Name = 'Character',
    Icon = 'rbxassetid://4483362458',
    PremiumOnly = false,
})
local v362 = v354:MakeTab({
    Name = 'Explosions',
    Icon = 'rbxassetid://4483362458',
    PremiumOnly = false,
})
local v363 = v354:MakeTab({
    Name = 'Keybinds',
    Icon = 'rbxassetid://4483362458',
    PremiumOnly = false,
})
local v364 = v354:MakeTab({
    Name = 'Dev Testing',
    Icon = 'rbxassetid://4483362458',
    PremiumOnly = false,
})

_G.strength = 400

v355:AddSlider({
    Name = 'Strength',
    Min = 300,
    Max = 4000,
    Color = Color3.fromRGB(255, 255, 255),
    ValueName = '.',
    Increment = 1,
    Default = _G.strength,
    Save = true,
    Flag = 'StrengthSlider',
    Callback = function(p365)
        _G.strength = p365
    end,
})
v355:AddToggle({
    Name = 'Strength',
    Default = false,
    Save = true,
    Flag = 'StrengthToggle',
    Callback = function(p366)
        if p366 then
            u21 = workspace.ChildAdded:Connect(function(p367)
                local v368 = p367.Name == 'GrabParts' and p367.GrabPart.WeldConstraint.Part1

                if v368 then
                    local _BodyVelocity = Instance.new('BodyVelocity', v368)

                    p367:GetPropertyChangedSignal('Parent'):Connect(function()
                        if not p367.Parent then
                            if _UserInputService:GetLastInputType() ~= Enum.UserInputType.MouseButton2 then
                                _BodyVelocity:Destroy()
                            else
                                _BodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                                _BodyVelocity.Velocity = workspace.CurrentCamera.CFrame.LookVector * _G.strength

                                _Debris:AddItem(_BodyVelocity, 1)
                            end
                        end
                    end)
                end
            end)
        elseif u21 then
            u21:Disconnect()
        end
    end,
})
v355:AddParagraph('Grab stuff', 'These effects apply when you grab someone')
v355:AddToggle({
    Name = 'Poison Grab',
    Default = false,
    Save = true,
    Flag = 'PoisonGrab',
    Callback = function(p370)
        if p370 then
            u39 = coroutine.create(function()
                u146('poison')
            end)

            coroutine.resume(u39)
        elseif u39 then
            coroutine.close(u39)

            u39 = nil

            local v371, v372, v373 = pairs(_PoisonHurtPart)

            while true do
                local v374

                v373, v374 = v371(v372, v373)

                if v373 == nil then
                    break
                end

                v374.Position = Vector3.new(0, -200, 0)
            end
        end
    end,
})
v355:AddToggle({
    Name = 'Radioactive Grab',
    Default = false,
    Save = true,
    Flag = 'RadioactiveGrab',
    Callback = function(p375)
        if p375 then
            u40 = coroutine.create(function()
                u146('radioactive')
            end)

            coroutine.resume(u40)
        elseif u40 then
            coroutine.close(u40)

            u40 = nil

            local v376, v377, v378 = pairs(_PaintPlayerPart)

            while true do
                local v379

                v378, v379 = v376(v377, v378)

                if v378 == nil then
                    break
                end

                v379.Position = Vector3.new(0, -200, 0)
            end
        end
    end,
})
v355:AddToggle({
    Name = 'Fire Grab',
    Default = false,
    Save = true,
    Flag = 'FireGrab',
    Callback = function(p380)
        if p380 then
            u42 = coroutine.create(u149)

            coroutine.resume(u42)
        elseif u42 then
            coroutine.close(u42)

            u42 = nil
        end
    end,
})
v355:AddToggle({
    Name = 'No-clip Grab',
    Default = false,
    Save = true,
    Flag = 'NoclipGrab',
    Callback = function(p381)
        if p381 then
            u43 = coroutine.create(u160)

            coroutine.resume(u43)
        elseif u43 then
            coroutine.close(u43)

            u43 = nil
        end
    end,
})
v355:AddToggle({
    Name = 'Kick Grab',
    Default = false,
    Save = true,
    Flag = 'KickGrab',
    Callback = function(p382)
        if p382 then
            u129()
        else
            local v383, v384, v385 = pairs(u45)

            while true do
                local v386

                v385, v386 = v383(v384, v385)

                if v385 == nil then
                    break
                end

                v386:Disconnect()
            end

            local v387 = _Players
            local v388, v389, v390 = pairs(v387:GetPlayers())

            while true do
                local v391

                v390, v391 = v388(v389, v390)

                if v390 == nil then
                    break
                end
                if v391.Character and v391.Character:FindFirstChild('HumanoidRootPart') then
                    local _HumanoidRootPart3 = v391.Character.HumanoidRootPart

                    if _HumanoidRootPart3:FindFirstChild('FirePlayerPart') then
                        local _FirePlayerPart3 = _HumanoidRootPart3.FirePlayerPart

                        _FirePlayerPart3.Size = Vector3.new(2.5, 5.5, 2.5)
                        _FirePlayerPart3.CollisionGroup = 'Default'
                        _FirePlayerPart3.CanQuery = false
                    end
                end
            end

            u45 = {}
        end
    end,
})
v355:AddToggle({
    Name = 'Kick Grab Anchor (works with Kick Grab)',
    Default = false,
    Save = true,
    Flag = 'AnchorKickGrab',
    Callback = function(p394)
        if p394 then
            if not anchorKickCoroutine or coroutine.status(anchorKickCoroutine) == 'dead' then
                anchorKickCoroutine = coroutine.create(u224)

                coroutine.resume(anchorKickCoroutine)
            end
        elseif anchorKickCoroutine and coroutine.status(anchorKickCoroutine) ~= 'dead' then
            coroutine.close(anchorKickCoroutine)

            anchorKickCoroutine = nil
        end
    end,
})
v355:AddParagraph('All-Features', 'Make sure there are no campfires spawned by you BEFORE using this')
v355:AddToggle({
    Name = 'Fire All',
    Default = false,
    Save = true,
    Callback = function(p395)
        if p395 then
            u32 = coroutine.create(u180)

            coroutine.resume(u32)
        elseif u32 then
            coroutine.close(u32)

            u32 = nil
        end
    end,
})
v356:AddParagraph('Object-Only', 'These effects only apply on objects.')
v356:AddToggle({
    Name = 'Anchor Grab',
    Default = false,
    Save = true,
    Flag = 'AnchorGrab',
    Callback = function(p396)
        if p396 then
            if not u38 or coroutine.status(u38) == 'dead' then
                u38 = coroutine.create(u215)

                coroutine.resume(u38)
            end
        elseif u38 and coroutine.status(u38) ~= 'dead' then
            coroutine.close(u38)

            u38 = nil
        end
    end,
})
v356:AddParagraph('Anchor grab information', 'If someone grabs your anchored parts, they will fall and you will need to position them again!')
v356:AddButton({
    Name = 'Unanchor parts',
    Callback = u229,
})
v356:AddParagraph('Compile?', "(New) This option allows you to compile all the anchored parts into one. To control this 'Build', you need to move the header part. The first part you grabbed will be the header and will be highlighted green")
v356:AddButton({
    Name = 'Compile Parts',
    Callback = function()
        u254()

        if not u31 or coroutine.status(u31) == 'dead' then
            u31 = coroutine.create(u269)

            coroutine.resume(u31)
        end
    end,
})
v356:AddParagraph('Disassemble', 'De-compiles the build')
v356:AddButton({
    Name = 'Disassemble Parts',
    Callback = function()
        u264()
        u229()

        if u31 and coroutine.status(u31) ~= 'dead' then
            coroutine.close(u31)

            u31 = nil
        end
    end,
})
v356:AddToggle({
    Name = 'Auto Recover Dropped Parts',
    Default = false,
    Save = true,
    Flag = 'AutoRecoverDroppedParts',
    Callback = function(p397)
        if p397 then
            if not u16 or coroutine.status(u16) == 'dead' then
                u16 = coroutine.create(u280)

                coroutine.resume(u16)
            end
        elseif u16 and coroutine.status(u16) ~= 'dead' then
            coroutine.close(u16)

            u16 = nil
        end
    end,
})
v356:AddButton({
    Name = 'Unanchor Header Part',
    Callback = v272,
})
v357:AddLabel('Anti-Grab')
v357:AddToggle({
    Name = 'Auto-Struggle',
    Default = false,
    Save = true,
    Flag = 'AutoStruggle',
    Callback = function(p398)
        if p398 then
            u22 = _RunService.Heartbeat:Connect(function()
                local _Character2 = _LocalPlayer.Character

                if _Character2 and _Character2:FindFirstChild('Head') and _Character2.Head:FindFirstChild('PartOwner') then
                    _Struggle:FireServer()

                    local v400, v401, v402 = pairs(_Character2:GetChildren())

                    while true do
                        local v403

                        v402, v403 = v400(v401, v402)

                        if v402 == nil then
                            break
                        end
                        if v403:IsA('BasePart') then
                            v403.Anchored = true
                        end
                    end
                    while _LocalPlayer.IsHeld.Value do
                        wait()
                    end

                    local v404, v405, v406 = pairs(_Character2:GetChildren())

                    while true do
                        local v407

                        v406, v407 = v404(v405, v406)

                        if v406 == nil then
                            break
                        end
                        if v407:IsA('BasePart') then
                            v407.Anchored = false
                        end
                    end
                end
            end)
        elseif u22 then
            u22:Disconnect()

            u22 = nil
        end
    end,
})
v357:AddToggle({
    Name = 'Anti-Kick',
    Default = false,
    Save = true,
    Flag = 'AntiKick',
    Callback = function(p408)
        if p408 then
            local _ = _LocalPlayer.Character

            u44 = _RunService.Heartbeat:Connect(function()
                local _Character3 = _LocalPlayer.Character

                if _Character3 and _Character3:FindFirstChild('HumanoidRootPart') and _Character3:FindFirstChild('HumanoidRootPart'):FindFirstChild('FirePlayerPart') then
                    local _PartOwner2 = _Character3:FindFirstChild('HumanoidRootPart'):FindFirstChild('FirePlayerPart'):FindFirstChild('PartOwner')

                    if _PartOwner2 and _PartOwner2.Value ~= _LocalPlayer.Name then
                        _SetNetworkOwner:FireServer(_Character3.HumanoidRootPart.FirePlayerPart, _Character3.HumanoidRootPart.FirePlayerPart.CFrame)
                        _SetNetworkOwner:FireServer(_Character3.HumanoidRootPart, _Character3.HumanoidRootPart.CFrame)
                        _SetNetworkOwner:FireServer(_Character3.Head, _Character3.Head.CFrame)
                        print('grabbity shap!')
                        wait(0.1)
                        _Struggle:FireServer()
                    end
                end
            end)
        elseif u44 then
            u44:Disconnect()

            u44 = nil
        end
    end,
})
v357:AddToggle({
    Name = 'Anti-Explosion',
    Default = false,
    Save = true,
    Flag = 'AntiExplosion',
    Callback = function(p411)
        local _LocalPlayer2 = game.Players.LocalPlayer

        if p411 then
            if _LocalPlayer2.Character then
                u328(_LocalPlayer2.Character)
            end

            characterAddedConn = _LocalPlayer2.CharacterAdded:Connect(function(p413)
                if u18 then
                    u18:Disconnect()
                end

                u328(p413)
            end)
        else
            if u18 then
                u18:Disconnect()

                u18 = nil
            end
            if characterAddedConn then
                characterAddedConn:Disconnect()

                characterAddedConn = nil
            end
        end
    end,
})
v357:AddLabel('Self-Defense')
v357:AddToggle({
    Name = 'Self-Defense - Air Suspend',
    Default = false,
    Save = true,
    Flag = 'SelfDefenseAirSuspend',
    Callback = function(p414)
        if p414 then
            u23 = coroutine.create(function()
                while wait(0.02) do
                    local _Character4 = _LocalPlayer.Character
                    local v416 = _Character4 and _Character4:FindFirstChild('Head') and _Character4.Head:FindFirstChild('PartOwner')

                    if v416 then
                        local v417 = _Players:FindFirstChild(v416.Value)

                        if v417 and v417.Character then
                            _Struggle:FireServer()
                            _SetNetworkOwner:FireServer(v417.Character.Head or v417.Character.Torso, v417.Character.HumanoidRootPart.FirePlayerPart.CFrame)
                            task.wait(0.1)

                            local _Torso = v417.Character:FindFirstChild('Torso')

                            if _Torso then
                                local v419 = _Torso:FindFirstChild('l') or Instance.new('BodyVelocity')

                                v419.Name = 'l'
                                v419.Parent = _Torso
                                v419.Velocity = Vector3.new(0, 50, 0)
                                v419.MaxForce = Vector3.new(0, math.huge, 0)

                                _Debris:AddItem(v419, 100)
                            end
                        end
                    end
                end
            end)

            coroutine.resume(u23)
        elseif u23 then
            coroutine.close(u23)

            u23 = nil
        end
    end,
})
v357:AddToggle({
    Name = 'Self-Defense Kick - Silent',
    Default = false,
    Save = true,
    Flag = 'SelfDefenseKick',
    Callback = function(p420)
        if p420 then
            autoDefendKickCoroutine = coroutine.create(function()
                while p420 do
                    local _Character5 = _LocalPlayer.Character

                    if _Character5 and _Character5:FindFirstChild('HumanoidRootPart') then
                        local _ = _Character5.HumanoidRootPart
                        local _Head = _Character5:FindFirstChild('Head')
                        local v423 = _Head and _Head:FindFirstChild('PartOwner')

                        if v423 then
                            local v424 = _Players:FindFirstChild(v423.Value)

                            if v424 and v424.Character then
                                _Struggle:FireServer()
                                _SetNetworkOwner:FireServer(v424.Character.HumanoidRootPart.FirePlayerPart, v424.Character.HumanoidRootPart.FirePlayerPart.CFrame)
                                task.wait(0.1)

                                if not v424.Character.HumanoidRootPart.FirePlayerPart:FindFirstChild('BodyVelocity') then
                                    local _BodyVelocity2 = Instance.new('BodyVelocity')

                                    _BodyVelocity2.Name = 'BodyVelocity'
                                    _BodyVelocity2.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                                    _BodyVelocity2.Velocity = Vector3.new(0, 20, 0)
                                    _BodyVelocity2.Parent = v424.Character.HumanoidRootPart.FirePlayerPart
                                end
                            end
                        end
                    end

                    wait(0.02)
                end
            end)

            coroutine.resume(autoDefendKickCoroutine)
        elseif autoDefendKickCoroutine then
            coroutine.close(autoDefendKickCoroutine)

            autoDefendKickCoroutine = nil
        end
    end,
})

local u426 = nil

u426 = v358:AddToggle({
    Name = 'Loop Grab All',
    Default = false,
    Callback = function(p427)
        if p427 then
            print('Toggle enabled')

            u46 = coroutine.create(function()
                local v428, v429, v430 = pairs(game.Workspace:GetDescendants())
                local v431 = false

                while true do
                    local v432

                    v430, v432 = v428(v429, v430)

                    if v430 == nil then
                        break
                    end
                    if v432.Name == 'CreatureBlobman' then
                        print('Found CreatureBlobman')

                        if v432:FindFirstChild('VehicleSeat') and (v432.VehicleSeat:FindFirstChild('SeatWeld') and u88(v432.VehicleSeat.SeatWeld.Part1, _LocalPlayer.Character)) then
                            print('Mounted on blobman')

                            u90 = v432
                            v431 = true

                            break
                        end
                    end
                end

                print('Out of the loop!')

                if v431 then
                    while true do
                        pcall(function()
                            while wait() do
                                local v433 = _Players
                                local v434, v435, v436 = pairs(v433:GetChildren())

                                while true do
                                    local v437

                                    v436, v437 = v434(v435, v436)

                                    if v436 == nil then
                                        break
                                    end
                                    if u90 and v437 ~= _LocalPlayer then
                                        u334(v437, u90)
                                        print(v437.Name)
                                        wait(_G.BlobmanDelay)
                                    end
                                end
                            end
                        end)
                        wait(0.02)
                    end
                else
                    print('No mount found')
                    u55:MakeNotification({
                        Name = 'Error',
                        Content = 'You must be mounted upon a blobman to begin this process. Please mount one and toggle this again!',
                        Image = 'rbxassetid://4483345998',
                        Time = 5,
                    })
                    u426:Set(false)

                    u90 = nil

                    coroutine.close(u46)

                    u46 = nil

                    return
                end
            end)

            coroutine.resume(u46)
        elseif u46 then
            coroutine.close(u46)

            u46 = nil
            u90 = nil
        end
    end,
})

v358:AddSlider({
    Name = 'Delay',
    Min = 0.0005,
    Max = 1,
    Color = Color3.fromRGB(255, 255, 255),
    ValueName = '.',
    Increment = 0.001,
    Default = _G.BlobmanDelay,
    Callback = function(p438)
        _G.BlobmanDelay = p438
    end,
})
v360:AddLabel('Auras')
v360:AddSlider({
    Name = 'Radius',
    Min = 5,
    Max = 40,
    Color = Color3.fromRGB(255, 255, 255),
    ValueName = '.',
    Increment = 1,
    Default = u54,
    Callback = function(p439)
        u54 = p439
    end,
})
v360:AddToggle({
    Name = 'Air Suspend Aura',
    Default = false,
    Save = true,
    Callback = function(p440)
        if p440 then
            u24 = coroutine.create(function()
                while true do
                    local v451, v452 = pcall(function()
                        local _Character6 = _LocalPlayer.Character

                        if _Character6 and (_Character6:FindFirstChild('Head') and _Character6:FindFirstChild('HumanoidRootPart')) then
                            local _ = _Character6.Head
                            local _HumanoidRootPart4 = _Character6.HumanoidRootPart
                            local v443 = _Players
                            local v444, v445, v446 = pairs(v443:GetPlayers())

                            while true do
                                local u447

                                v446, u447 = v444(v445, v446)

                                if v446 == nil then
                                    break
                                end

                                coroutine.wrap(function()
                                    if u447 ~= _LocalPlayer and u447.Character then
                                        local _Character7 = u447.Character
                                        local _Torso2 = _Character7:FindFirstChild('Torso')

                                        if _Torso2 and (_Torso2.Position - _HumanoidRootPart4.Position).Magnitude <= u54 then
                                            _SetNetworkOwner:FireServer(_Torso2, _Character7.HumanoidRootPart.FirePlayerPart.CFrame)
                                            task.wait(0.1)

                                            local v450 = _Torso2:FindFirstChild('l') or Instance.new('BodyVelocity', _Torso2)

                                            v450.Name = 'l'
                                            v450.Velocity = Vector3.new(0, 50, 0)
                                            v450.MaxForce = Vector3.new(0, math.huge, 0)

                                            _Debris:AddItem(v450, 100)
                                        end
                                    end
                                end)()
                            end
                        end
                    end)

                    if not v451 then
                        warn('Error in Air Suspend Aura: ' .. tostring(v452))
                    end

                    wait(0.02)
                end
            end)

            coroutine.resume(u24)
        elseif u24 then
            coroutine.close(u24)

            u24 = nil
        end
    end,
})
v360:AddToggle({
    Name = 'Hell send Aura',
    Default = false,
    Save = true,
    Callback = function(p453)
        if p453 then
            u25 = coroutine.create(function()
                while p453 do
                    local v468, v469 = pcall(function()
                        local _Character8 = _LocalPlayer.Character

                        if _Character8 and _Character8:FindFirstChild('HumanoidRootPart') then
                            local _HumanoidRootPart5 = _Character8.HumanoidRootPart
                            local v456 = _Players
                            local v457, v458, v459 = pairs(v456:GetPlayers())

                            while true do
                                local v460

                                v459, v460 = v457(v458, v459)

                                if v459 == nil then
                                    break
                                end
                                if v460 ~= _LocalPlayer and v460.Character then
                                    local _Character9 = v460.Character
                                    local v462 = _Character9:FindFirstChild('Torso') or _Character9:FindFirstChild('UpperTorso')

                                    if v462 and (v462.Position - _HumanoidRootPart5.Position).Magnitude <= u54 then
                                        _SetNetworkOwner:FireServer(v462, _HumanoidRootPart5.FirePlayerPart.CFrame)
                                        task.wait(0.1)

                                        local v463 = v462:FindFirstChild('GravityForce') or Instance.new('BodyForce')

                                        v463.Parent = v462
                                        v463.Name = 'GravityForce'

                                        local v464, v465, v466 = ipairs(_Character9:GetDescendants())

                                        while true do
                                            local v467

                                            v466, v467 = v464(v465, v466)

                                            if v466 == nil then
                                                break
                                            end
                                            if v467:IsA('BasePart') then
                                                v467.CanCollide = false
                                            end
                                        end

                                        v463.Force = Vector3.new(0, 1200, 0)
                                    end
                                end
                            end
                        end
                    end)

                    if not v468 then
                        warn('Error in Hell send Aura: ' .. tostring(v469))
                    end

                    wait(0.02)
                end
            end)

            coroutine.resume(u25)
        elseif u25 then
            coroutine.close(u25)

            u25 = nil
        end
    end,
})
v360:AddToggle({
    Name = 'Kick Aura',
    Default = false,
    Save = true,
    Callback = function(p470)
        if u50 ~= 1 then
            if u50 == 2 then
                if p470 then
                    u26 = coroutine.create(function()
                        while p470 do
                            local v481, v482 = pcall(function()
                                local _Character10 = _LocalPlayer.Character

                                if _Character10 and _Character10:FindFirstChild('HumanoidRootPart') then
                                    local _HumanoidRootPart6 = _Character10.HumanoidRootPart
                                    local v473 = _Players
                                    local v474, v475, v476 = pairs(v473:GetPlayers())

                                    while true do
                                        local v477

                                        v476, v477 = v474(v475, v476)

                                        if v476 == nil then
                                            break
                                        end
                                        if v477 ~= _LocalPlayer and v477.Character then
                                            local _Character11 = v477.Character
                                            local _Head2 = _Character11:FindFirstChild('Head')

                                            if _Head2 and (_Head2.Position - _HumanoidRootPart6.Position).Magnitude <= u54 then
                                                _SetNetworkOwner:FireServer(_Character11:WaitForChild('HumanoidRootPart').FirePlayerPart, _Character11.HumanoidRootPart.FirePlayerPart.CFrame)

                                                if not _Character11.HumanoidRootPart.FirePlayerPart:FindFirstChild('BodyVelocity') then
                                                    local _BodyVelocity3 = Instance.new('BodyVelocity')

                                                    _BodyVelocity3.Name = 'BodyVelocity'
                                                    _BodyVelocity3.Velocity = Vector3.new(0, 20, 0)
                                                    _BodyVelocity3.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                                                    _BodyVelocity3.Parent = _Character11.HumanoidRootPart.FirePlayerPart
                                                end
                                            end
                                        end
                                    end
                                end
                            end)

                            if not v481 then
                                warn('Error in Kick Aura (Sky mode): ' .. tostring(v482))
                            end

                            wait(0.02)
                        end
                    end)

                    coroutine.resume(u26)
                elseif u26 then
                    coroutine.close(u26)

                    u26 = nil
                end
            end
        elseif p470 then
            u26 = coroutine.create(function()
                while p470 do
                    local v497, v498 = pcall(function()
                        local _Character12 = _LocalPlayer.Character

                        if _Character12 and _Character12:FindFirstChild('HumanoidRootPart') then
                            local _HumanoidRootPart7 = _Character12.HumanoidRootPart
                            local v485 = _Players
                            local v486, v487, v488 = pairs(v485:GetPlayers())

                            while true do
                                local v489

                                v488, v489 = v486(v487, v488)

                                if v488 == nil then
                                    break
                                end
                                if v489 ~= _LocalPlayer and v489.Character then
                                    local _Character13 = v489.Character
                                    local _Head3 = _Character13:FindFirstChild('Head')

                                    if _Head3 and (_Head3.Position - _HumanoidRootPart7.Position).Magnitude <= u54 then
                                        _SetNetworkOwner:FireServer(_Character13:WaitForChild('HumanoidRootPart').FirePlayerPart, _Character13.HumanoidRootPart.FirePlayerPart.CFrame)

                                        if not u89[v489] then
                                            local v492 = _Character13:FindFirstChild('FloatingPlatform') or Instance.new('Part')

                                            v492.Name = 'FloatingPlatform'
                                            v492.Size = Vector3.new(5, 2, 5)
                                            v492.Anchored = true
                                            v492.Transparency = 1
                                            v492.CanCollide = true
                                            v492.Parent = _Character13
                                            u89[v489] = v492
                                        end
                                    end
                                end
                            end

                            local v493, v494, v495 = pairs(u89)

                            while true do
                                local v496

                                v495, v496 = v493(v494, v495)

                                if v495 == nil then
                                    break
                                end
                                if v495.Character and (v495.Character.Humanoid and v495.Character.Humanoid.Health > 1) then
                                    v496.Position = v495.Character.HumanoidRootPart.Position - Vector3.new(0, 3.994, 0)
                                else
                                    u89[v495] = nil
                                end
                            end
                        end
                    end)

                    if not v497 then
                        warn('Error in Kick Aura: ' .. tostring(v498))
                    end

                    wait(0.02)
                end
            end)

            coroutine.resume(u26)
        elseif u26 then
            coroutine.close(u26)

            u26 = nil

            local v499, v500, v501 = pairs(u89)

            while true do
                local v502

                v501, v502 = v499(v500, v501)

                if v501 == nil then
                    break
                end
                if v502 then
                    v502:Destroy()
                end
            end

            u89 = {}
        end
    end,
})
v360:AddDropdown({
    Name = 'Select Kick Mode',
    Options = {
        'Sky',
        'Silent',
    },
    Default = '',
    Callback = function(p503)
        if p503 == 'Sky' then
            u50 = 2
        else
            u50 = 1
        end
    end,
})
v360:AddToggle({
    Name = 'Poison Aura',
    Default = false,
    Save = true,
    Callback = function(p504)
        if p504 then
            u19 = coroutine.create(function()
                while p504 do
                    local v528, v529 = pcall(function()
                        local _Character14 = _LocalPlayer.Character

                        if _Character14 and _Character14:FindFirstChild('HumanoidRootPart') then
                            local _HumanoidRootPart8 = _Character14.HumanoidRootPart
                            local v507 = _Players
                            local v508, v509, v510 = pairs(v507:GetPlayers())

                            while true do
                                local v511

                                v510, v511 = v508(v509, v510)

                                if v510 == nil then
                                    break
                                end
                                if v511 ~= _LocalPlayer and v511.Character then
                                    local _Character15 = v511.Character
                                    local v513 = _Character15:FindFirstChild('Torso') or _Character15:FindFirstChild('UpperTorso')

                                    if v513 then
                                        local _Magnitude2 = (v513.Position - _HumanoidRootPart8.Position).Magnitude

                                        if _Magnitude2 <= u54 then
                                            local _Head4 = _Character15:FindFirstChild('Head')

                                            while _Magnitude2 <= u54 do
                                                _SetNetworkOwner:FireServer(v513, _Character15.HumanoidRootPart.CFrame)

                                                _Magnitude2 = (v513.Position - _HumanoidRootPart8.Position).Magnitude

                                                local v516, v517, v518 = pairs(_PoisonHurtPart)

                                                while true do
                                                    local v519

                                                    v518, v519 = v516(v517, v518)

                                                    if v518 == nil then
                                                        break
                                                    end

                                                    v519.Size = Vector3.new(1, 3, 1)
                                                    v519.Transparency = 1
                                                    v519.Position = _Head4.Position
                                                end

                                                wait()

                                                local v520, v521, v522 = pairs(_PoisonHurtPart)

                                                while true do
                                                    local v523

                                                    v522, v523 = v520(v521, v522)

                                                    if v522 == nil then
                                                        break
                                                    end

                                                    v523.Position = Vector3.new(0, -200, 0)
                                                end
                                            end

                                            local v524, v525, v526 = pairs(_PoisonHurtPart)

                                            while true do
                                                local v527

                                                v526, v527 = v524(v525, v526)

                                                if v526 == nil then
                                                    break
                                                end

                                                v527.Position = Vector3.new(0, -200, 0)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end)

                    if not v528 then
                        warn('Error in Poison Aura: ' .. tostring(v529))
                    end

                    wait(0.02)
                end
            end)

            coroutine.resume(u19)
        elseif u19 then
            coroutine.close(u19)

            local v530, v531, v532 = pairs(_PoisonHurtPart)

            while true do
                local v533

                v532, v533 = v530(v531, v532)

                if v532 == nil then
                    break
                end

                v533.Position = Vector3.new(0, -200, 0)
            end

            u19 = nil
        end
    end,
})
v361:AddToggle({
    Name = 'Crouch Speed',
    Default = false,
    Save = true,
    Flag = 'CrouchSpeed',
    Callback = function(p534)
        if p534 then
            u37 = coroutine.create(function()
                while true do
                    pcall(function()
                        if u82.Humanoid then
                            if u82.Humanoid.WalkSpeed == 5 then
                                u82.Humanoid.WalkSpeed = u51
                            end
                        end
                    end)
                    wait()
                end
            end)

            coroutine.resume(u37)
        elseif u37 then
            coroutine.close(u37)

            u37 = nil

            if u82.Humanoid then
                u82.Humanoid.WalkSpeed = 16
            end
        end
    end,
})
v361:AddSlider({
    Name = 'Set Crouch Speed',
    Min = 6,
    Max = 1000,
    Color = Color3.fromRGB(255, 255, 255),
    ValueName = '.',
    Increment = 1,
    Default = u51,
    Save = true,
    Flag = 'SetCrouchSpeed',
    Callback = function(p535)
        u51 = p535
    end,
})
v361:AddToggle({
    Name = 'Crouch Jump Power',
    Default = false,
    Save = true,
    Flag = 'CrouchJumpPower',
    Callback = function(p536)
        if p536 then
            u36 = coroutine.create(function()
                while true do
                    pcall(function()
                        if u82.Humanoid then
                            if u82.Humanoid.JumpPower == 12 then
                                u82.Humanoid.JumpPower = u52
                            end
                        end
                    end)
                    wait()
                end
            end)

            coroutine.resume(u36)
        elseif u36 then
            coroutine.close(u36)

            u36 = nil

            if u82.Humanoid then
                u82.Humanoid.JumpPower = 24
            end
        end
    end,
})
v361:AddSlider({
    Name = 'Set Crouch Jump Power',
    Min = 6,
    Max = 1000,
    Color = Color3.fromRGB(255, 255, 255),
    ValueName = '.',
    Increment = 1,
    Default = u52,
    Save = true,
    Flag = 'SetCrouchJumpPower',
    Callback = function(p537)
        u52 = p537
    end,
})
v359:AddLabel('Clone Manipulation (grab them to keep their NetworkOwnership)')
v359:AddSlider({
    Name = 'Offset',
    Min = 1,
    Max = 10,
    Color = Color3.fromRGB(255, 255, 255),
    ValueName = '.',
    Increment = 1,
    Default = u47,
    Callback = function(p538)
        u47 = p538
    end,
})
v359:AddTextbox({
    Name = 'Circle Radius',
    Default = 'Radius for Surround Mode (Adjust based on clones)',
    TextDisappear = false,
    Callback = function(p539)
        u49 = tonumber(p539) or 10
    end,
})
v359:AddButton({
    Name = 'Decoy Follow',
    Callback = function()
        local v540, v541, v542 = pairs(workspace:GetDescendants())
        local u543 = {}

        while true do
            local v544, v545 = v540(v541, v542)

            if v544 == nil then
                break
            end

            v542 = v544

            if v545:IsA('Model') and v545.Name == 'YouDecoy' then
                table.insert(u543, v545)
            end
        end

        local u546 = #u543
        local u547 = math.ceil(u546 / 2)

        local function u562()
            local v548, v549, v550 = pairs(u543)

            while true do
                local v551

                v550, v551 = v548(v549, v550)

                if v550 == nil then
                    break
                end

                local _Torso3 = v551:FindFirstChild('Torso')

                if _Torso3 then
                    local _BodyPosition5 = _Torso3:FindFirstChild('BodyPosition')
                    local _BodyGyro3 = _Torso3:FindFirstChild('BodyGyro')

                    if _BodyPosition5 and _BodyGyro3 then
                        local v555 = nil

                        if u56 then
                            if u82 and u82:FindFirstChild('HumanoidRootPart') then
                                local _Position2 = u82.HumanoidRootPart.Position
                                local v557 = (v550 - u547) * u47
                                local _LookVector = u82.HumanoidRootPart.CFrame.LookVector
                                local _RightVector = u82.HumanoidRootPart.CFrame.RightVector

                                v555 = _Position2 - _LookVector * u47 + _RightVector * v557
                            end
                        else
                            local v560 = u101()

                            if v560 and v560.Character and v560.Character:FindFirstChild('HumanoidRootPart') then
                                local v561 = math.rad((v550 - 1) * (360 / u546))

                                v555 = v560.Character.HumanoidRootPart.Position + Vector3.new(math.cos(v561) * u49, 0, math.sin(v561) * u49)
                                _BodyGyro3.CFrame = CFrame.new(_Torso3.Position, v560.Character.HumanoidRootPart.Position)
                            end
                        end
                        if v555 then
                            if u48 >= (v555 - _Torso3.Position).Magnitude then
                                _BodyPosition5.Position = _Torso3.Position
                                _BodyGyro3.CFrame = _Torso3.CFrame
                            else
                                _BodyPosition5.Position = v555

                                if u56 then
                                    _BodyGyro3.CFrame = CFrame.new(_Torso3.Position, v555)
                                end
                            end
                        end
                    end
                end
            end
        end
        local function v568(p563)
            local _Torso4 = p563:FindFirstChild('Torso')

            if _Torso4 then
                local _BodyPosition6 = Instance.new('BodyPosition')
                local _BodyGyro4 = Instance.new('BodyGyro')

                _BodyPosition6.Parent = _Torso4
                _BodyGyro4.Parent = _Torso4
                _BodyPosition6.MaxForce = Vector3.new(40000, 40000, 40000)
                _BodyPosition6.D = 100
                _BodyPosition6.P = 100
                _BodyGyro4.MaxTorque = Vector3.new(40000, 40000, 40000)
                _BodyGyro4.D = 100
                _BodyGyro4.P = 20000

                local v567 = _RunService.Heartbeat:Connect(function()
                    u562()
                end)

                table.insert(u33, v567)
                _SetNetworkOwner:FireServer(_Torso4, u82.Head.CFrame)
            end
        end

        local v569, v570, v571 = pairs(u543)
        local v572 = u546

        while true do
            local v573

            v571, v573 = v569(v570, v571)

            if v571 == nil then
                break
            end

            v568(v573)
        end

        u55:MakeNotification({
            Name = 'Notification',
            Content = 'Got ' .. v572 .. " units. Manually click each unit if they don't move",
            Image = 'rbxassetid://4483345998',
            Time = 5,
        })
    end,
})
v359:AddButton({
    Name = 'Toggle Mode',
    Callback = function()
        u56 = not u56
    end,
})
v359:AddButton({
    Name = 'Disconnect Clones',
    Callback = v345(u33),
})

local v574 = v363:AddSection({
    Name = 'Player Keybinds',
})

v574:AddParagraph('Tip', 'Press while looking at a player')
v574:AddBind({
    Name = 'Send To Hell',
    Default = 'Z',
    Hold = false,
    Save = true,
    Flag = 'SendToHellKeybind',
    Callback = function()
        local _Target = _LocalPlayer:GetMouse().Target

        if _Target and _Target:IsA('BasePart') then
            local _Parent3 = _Target.Parent

            if _Target.Name == 'FirePlayerPart' then
                _Parent3 = _Target.Parent.Parent
            end
            if _Parent3:IsA('Model') and _Parent3:FindFirstChildOfClass('Humanoid') then
                _SetNetworkOwner:FireServer(_Parent3.HumanoidRootPart, _Parent3.HumanoidRootPart.CFrame)

                local v577, v578, v579 = ipairs(_Parent3:GetDescendants())

                while true do
                    local v580

                    v579, v580 = v577(v578, v579)

                    if v579 == nil then
                        break
                    end
                    if v580:IsA('BasePart') or v580:IsA('Part') then
                        v580.CanCollide = false
                    end
                end

                local _BodyVelocity4 = Instance.new('BodyVelocity')

                _BodyVelocity4.Parent = _Parent3.Torso
                _BodyVelocity4.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                _BodyVelocity4.Velocity = Vector3.new(0, -4, 0)
                _Parent3.Torso.CanCollide = false

                task.wait(1)

                _Parent3.Torso.CanCollide = false
            end
        end
    end,
})
v574:AddBind({
    Name = 'Kick',
    Default = 'X',
    Hold = false,
    Save = true,
    Flag = 'KickKeybind',
    Callback = function()
        local _Target2 = _LocalPlayer:GetMouse().Target

        if _Target2 and _Target2:IsA('BasePart') then
            local _Parent4 = _Target2.Parent

            if _Target2.Name == 'FirePlayerPart' then
                _Parent4 = _Target2.Parent.Parent
            end
            if _Parent4:IsA('Model') and _Parent4:FindFirstChildOfClass('Humanoid') then
                if u53 ~= 1 then
                    if u53 == 2 then
                        _SetNetworkOwner:FireServer(_Parent4.HumanoidRootPart.FirePlayerPart, _Parent4.HumanoidRootPart.FirePlayerPart.CFrame)

                        local _Part = Instance.new('Part')

                        _Part.Name = 'FloatingPlatform'
                        _Part.Size = Vector3.new(5, 2, 5)
                        _Part.Anchored = true
                        _Part.Transparency = 1
                        _Part.CanCollide = true
                        _Part.Parent = _Parent4

                        while _Parent4 do
                            wait()

                            _Part.Position = _Parent4.HumanoidRootPart.Position - Vector3.new(0, 3.994, 0)
                        end
                    end
                else
                    _SetNetworkOwner:FireServer(_Parent4.HumanoidRootPart.FirePlayerPart, _Parent4.HumanoidRootPart.FirePlayerPart.CFrame)

                    local _BodyVelocity5 = Instance.new('BodyVelocity')

                    _BodyVelocity5.Parent = _Parent4.HumanoidRootPart.FirePlayerPart
                    _BodyVelocity5.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                    _BodyVelocity5.Velocity = Vector3.new(0, 20, 0)
                end
            end
        end
    end,
})
v574:AddDropdown({
    Name = 'Select Kick Mode',
    Options = {
        'Sky',
        'Silent',
    },
    Default = 'Silent',
    Callback = function(p586)
        if p586 == 'Sky' then
            u53 = 1
        else
            u53 = 2
        end
    end,
})
v574:AddBind({
    Name = 'Kill (Unstable)',
    Default = 'C',
    Hold = false,
    Save = true,
    Flag = 'KillKeybind',
    Callback = function()
        local _Target3 = _LocalPlayer:GetMouse().Target

        if _Target3 and _Target3:IsA('BasePart') then
            local _Parent5 = _Target3.Parent

            if _Target3.Name == 'FirePlayerPart' then
                _Parent5 = _Target3.Parent.Parent
            end
            if _Parent5:IsA('Model') and _Parent5:FindFirstChildOfClass('Humanoid') then
                _SetNetworkOwner:FireServer(_Parent5.HumanoidRootPart, _Parent5.HumanoidRootPart.CFrame)
                _SetNetworkOwner:FireServer(_Parent5.Head, _Parent5.Head.CFrame)

                local v589, v590, v591 = pairs(_Parent5.Torso:GetChildren())

                while true do
                    local v592

                    v591, v592 = v589(v590, v591)

                    if v591 == nil then
                        break
                    end

                    _SetNetworkOwner:FireServer(_Parent5.Head, _Parent5.Head.CFrame)

                    if v592:IsA('Motor6D') then
                        v592:Destroy()
                    end
                end

                task.wait(0.5)
                _SetNetworkOwner:FireServer(_Parent5.Head, _Parent5.Head.CFrame)
            end
        end
    end,
})
v574:AddBind({
    Name = 'Burn',
    Default = 'V',
    Hold = false,
    Save = true,
    Flag = 'BurnKeybind',
    Callback = function()
        local _Target4 = _LocalPlayer:GetMouse().Target

        if not u83.Campfire then
            u55:MakeNotification({
                Name = 'Missing toy',
                Content = 'You do not own the Campfire toy. ',
                Image = 'rbxassetid://4483345998',
                Time = 3,
            })

            return
        end
        if _Target4 and _Target4:IsA('BasePart') then
            local _Parent6 = _Target4.Parent

            if _Target4.Name == 'FirePlayerPart' then
                _Parent6 = _Target4.Parent.Parent
            end
            if _Parent6:IsA('Model') and _Parent6:FindFirstChildOfClass('Humanoid') then
                if not u81:FindFirstChild('Campfire') then
                    u343('Campfire', Vector3.new(-72.9304581, -5.96906614, -265.543732))
                end

                local _Campfire3 = u81.Campfire

                _SetNetworkOwner:FireServer(_Parent6.HumanoidRootPart, _Parent6.HumanoidRootPart.CFrame)

                local v596, v597, v598 = pairs(_Campfire3:GetChildren())
                local v599 = nil

                while true do
                    local v600

                    v598, v600 = v596(v597, v598)

                    if v598 == nil then
                        v600 = v599

                        break
                    end
                    if v600.Name == 'FirePlayerPart' then
                        v600.Size = Vector3.new(9, 9, 9)

                        break
                    end
                end

                v600.Position = _Parent6.Head.Position or _Parent6.HumanoidRootPart.Position

                task.wait(0.5)

                v600.Position = Vector3.new(0, -50, 0)
            end
        end
    end,
})

local v601 = v363:AddSection({
    Name = 'Missilea Keybinds',
})

v601:AddParagraph('Tip', 'Press anywhere')
v601:AddBind({
    Name = 'Explode Bomb',
    Default = 'B',
    Hold = false,
    Save = true,
    Flag = 'ExplodeBombKeybind',
    Callback = function()
        if u83.BombMissile then
            local u602 = nil

            u602 = u81.ChildAdded:Connect(function(p603)
                if p603.Name == 'BombMissile' and (p603:WaitForChild('ThisToysNumber', 1) and p603.ThisToysNumber.Value == u81.ToyNumber.Value - 1) then
                    u602:Disconnect()
                    _SetNetworkOwner:FireServer(p603.PartHitDetector, p603.PartHitDetector.CFrame)

                    local v604 = {
                        {
                            Radius = 17.5,
                            TimeLength = 2,
                            Hitbox = p603.PartHitDetector,
                            ExplodesByFire = false,
                            MaxForcePerStudSquared = 225,
                            Model = p603,
                            ImpactSpeed = 100,
                            ExplodesByPointy = false,
                            DestroysModel = false,
                            PositionPart = p603.Body,
                        },
                        p603.Body.Position,
                    }

                    _ReplicatedStorage:WaitForChild('BombEvents'):WaitForChild('BombExplode'):FireServer(unpack(v604))
                end
            end)

            u346('BombMissile', u82.Head.CFrame or u82.HumanoidRootPart.CFrame)
            wait(1)

            local v605 = u602

            u602.Disconnect(v605)
        else
            u55:MakeNotification({
                Name = 'Missing toy',
                Content = 'You do not own the BombMissile toy. ',
                Image = 'rbxassetid://4483345998',
                Time = 3,
            })
        end
    end,
})
v601:AddBind({
    Name = 'Throw Bomb',
    Default = 'M',
    Hold = true,
    Save = true,
    Flag = 'ThrowBombKeybind',
    Callback = function()
        if u83.BombMissile then
            local u606 = nil

            u606 = u81.ChildAdded:Connect(function(p607)
                if p607.Name == 'BombMissile' and (p607:WaitForChild('ThisToysNumber', 1) and p607.ThisToysNumber.Value == u81.ToyNumber.Value - 1) then
                    u606:Disconnect()
                    _SetNetworkOwner:FireServer(p607.PartHitDetector, p607.PartHitDetector.CFrame)

                    local _BodyVelocity6 = Instance.new('BodyVelocity', p607.PartHitDetector)

                    _BodyVelocity6.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                    _BodyVelocity6.Velocity = workspace.CurrentCamera.CFrame.lookVector * 500

                    _Debris:AddItem(_BodyVelocity6, 10)
                end
            end)

            u346('BombMissile', u82.Head.CFrame or u82.HumanoidRootPart.CFrame)
        else
            u55:MakeNotification({
                Name = 'Missing toy',
                Content = 'You do not own the BombMissile toy. ',
                Image = 'rbxassetid://4483345998',
                Time = 3,
            })
        end
    end,
})
v601:AddBind({
    Name = 'Explode Firework',
    Default = 'N',
    Hold = false,
    Save = true,
    Flag = 'ExplodeFireworkKeybind',
    Callback = function()
        if u83.FireworkMissile then
            u346('FireworkMissile', u82.Head.CFrame or u82.HumanoidRootPart.CFrame)

            local _FireworkMissile = u81:WaitForChild('FireworkMissile')

            while _FireworkMissile ~= nil do
                u344(_FireworkMissile.Main)
            end
        else
            u55:MakeNotification({
                Name = 'Missing toy',
                Content = 'You do not own the FireworkMissile toy. ',
                Image = 'rbxassetid://4483345998',
                Time = 3,
            })
        end
    end,
})
v601:AddParagraph('Tip', 'Hold to reload bombs')
v601:AddBind({
    Name = 'Missile Cache Reload',
    Default = 'R',
    Hold = true,
    Save = true,
    Flag = 'BombCacheReload',
    Callback = function(p610)
        u315(p610)
    end,
})
v601:AddBind({
    Name = 'Explode Cached Missile',
    Default = 'T',
    Hold = false,
    Save = true,
    Flag = 'ExplodeCachedBombKeybind',
    Callback = function()
        if #u84 ~= 0 then
            local v611 = table.remove(u84, 1)
            local v612 = {
                {
                    Radius = 17.5,
                    TimeLength = 2,
                    Hitbox = v611.PartHitDetector,
                    ExplodesByFire = false,
                    MaxForcePerStudSquared = 225,
                    Model = v611,
                    ImpactSpeed = 100,
                    ExplodesByPointy = false,
                    DestroysModel = false,
                    PositionPart = _LocalPlayer.Character.HumanoidRootPart or _LocalPlayer.Character.PrimaryPart,
                },
                _LocalPlayer.Character.HumanoidRootPart.Position or _LocalPlayer.Character.PrimaryPart.Position,
            }

            _ReplicatedStorage:WaitForChild('BombEvents'):WaitForChild('BombExplode'):FireServer(unpack(v612))
        else
            u55:MakeNotification({
                Name = 'No bombs',
                Content = 'There are no cached bombs to explode',
                Image = 'rbxassetid://4483345998',
                Time = 2,
            })
        end
    end,
})
v601:AddBind({
    Name = 'Explode All Cached Missiles',
    Default = 'Y',
    Hold = false,
    Save = true,
    Flag = 'ExplodeAllCachedBombsKeybind',
    Callback = function()
        if #u84 ~= 0 then
            for v613 = #u84, 1, -1 do
                local v614 = table.remove(u84, v613)
                local v615 = {
                    {
                        Radius = 17.5,
                        TimeLength = 2,
                        Hitbox = v614.PartHitDetector,
                        ExplodesByFire = false,
                        MaxForcePerStudSquared = 225,
                        Model = v614,
                        ImpactSpeed = 100,
                        ExplodesByPointy = false,
                        DestroysModel = false,
                        PositionPart = _LocalPlayer.Character.HumanoidRootPart or _LocalPlayer.Character.PrimaryPart,
                    },
                    _LocalPlayer.Character.HumanoidRootPart.Position or _LocalPlayer.Character.PrimaryPart.Position,
                }

                _ReplicatedStorage:WaitForChild('BombEvents'):WaitForChild('BombExplode'):FireServer(unpack(v615))
            end
        else
            u55:MakeNotification({
                Name = 'No bombs',
                Content = 'There are no cached bombs to explode',
                Image = 'rbxassetid://4483345998',
                Time = 2,
            })
        end
    end,
})
v601:AddBind({
    Name = 'Explode All Cached Missiles On Nearest Player',
    Default = 'U',
    Hold = false,
    Save = true,
    Flag = 'ExplodeAllCachedBombsOnNearestPlayerKeybind',
    Callback = function()
        if #u84 ~= 0 then
            local _Character16 = u101().Character

            for v617 = #u84, 1, -1 do
                local v618 = table.remove(u84, v617)
                local v619 = {
                    {
                        Radius = 17.5,
                        TimeLength = 2,
                        Hitbox = v618.PartHitDetector,
                        ExplodesByFire = false,
                        MaxForcePerStudSquared = 225,
                        Model = v618,
                        ImpactSpeed = 100,
                        ExplodesByPointy = false,
                        DestroysModel = false,
                        PositionPart = _Character16.HumanoidRootPart or (_Character16.Torso or _Character16.PrimaryPart),
                    },
                    _Character16.HumanoidRootPart.Position or (_Character16.Torso.Position or _Character16.PrimaryPart.Position),
                }

                _ReplicatedStorage:WaitForChild('BombEvents'):WaitForChild('BombExplode'):FireServer(unpack(v619))
            end
        else
            u55:MakeNotification({
                Name = 'No bombs',
                Content = 'There are no cached bombs to explode',
                Image = 'rbxassetid://4483345998',
                Time = 2,
            })
        end
    end,
})
v362:AddDropdown({
    Name = 'Toy to load',
    Default = 'BombMissile',
    Options = {
        'BombMissile',
        'FireworkMissile',
    },
    Callback = function(p620)
        _G.ToyToLoad = p620
    end,
})
v362:AddSlider({
    Name = 'Max amount of missiles',
    Min = 1,
    Max = _LocalPlayer.ToysLimitCap.Value / 10,
    Color = Color3.fromRGB(255, 255, 255),
    ValueName = 'Missiles',
    Increment = 1,
    Default = _G.MaxMissiles,
    Save = true,
    Flag = 'NaxMissilesSlider',
    Callback = function(p621)
        _G.MaxMissiles = p621
    end,
})
v362:AddToggle({
    Name = 'Auto Reload Cache',
    Default = false,
    Save = true,
    Flag = 'AutoReloadBombs',
    Callback = function(p622)
        u315(p622)
    end,
})
v364:AddLabel('Spawn and eat a banana first!')
v364:AddToggle({
    Name = 'Ragdoll All',
    Default = false,
    Save = true,
    Callback = function(p623)
        if p623 then
            u35 = coroutine.create(u295)

            coroutine.resume(u35)
        elseif u35 then
            coroutine.close(u35)

            u35 = nil
        end
    end,
})
u55:MakeNotification({
    Name = 'Welcome',
    Content = 'Welcome to RageByte',
    Image = 'rbxassetid://4483345998',
    Time = 5,
})
u55:Init()
