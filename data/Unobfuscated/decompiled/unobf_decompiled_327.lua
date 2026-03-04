
function sexyspawn()
    local _TweenService = game:GetService('TweenService')
    local v2 = TweenInfo.new(2)
    local _ColorCorrectionEffect = Instance.new('ColorCorrectionEffect')

    _ColorCorrectionEffect.Parent = game.Lighting
    _ColorCorrectionEffect.Brightness = 0.05
    _ColorCorrectionEffect.Contrast = 0
    _ColorCorrectionEffect.Name = 'Jen'
    _ColorCorrectionEffect.Enabled = true
    _ColorCorrectionEffect.TintColor = Color3.fromRGB(255, 255, 255)
    _ColorCorrectionEffect.Saturation = 0

    _TweenService:Create(_ColorCorrectionEffect, v2, {
        Contrast = 1,
        Saturation = 1,
        TintColor = Color3.fromRGB(255, 0, 0),
    }):Play()
    wait(2)
    _TweenService:Create(_ColorCorrectionEffect, v2, {
        Contrast = 0,
        Saturation = 0,
        TintColor = Color3.fromRGB(255, 255, 255),
        Brightness = 0,
    }):Play()
    wait(4)
    _ColorCorrectionEffect:Destroy()
end

local _Players = game:GetService('Players')
local _ReplicatedStorage = game:GetService('ReplicatedStorage')
local _RunService = game:GetService('RunService')
local _TweenService2 = game:GetService('TweenService')
local _CoreGui = game:GetService('CoreGui')
local _LocalPlayer = _Players.LocalPlayer
local u10 = _LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait()
local v11 = u10
local u12 = u10.WaitForChild(v11, 'Humanoid')
local _CurrentCamera = workspace.CurrentCamera
local u14 = 60
local _FindPartOnRayWithIgnoreList = workspace.FindPartOnRayWithIgnoreList
local _WorldToViewportPoint = _CurrentCamera.WorldToViewportPoint
local u17 = {
    DefaultConfig = loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors%20Entity%20Spawner/DefaultConfig.lua'))(),
    Functions = loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Functions.lua'))(),
}
local u18 = {
    ModuleEvents = require(_ReplicatedStorage.ClientModules.Module_Events),
    MainGame = require(_LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game),
}
local u19 = {}
local u20 = {}

function getPlayerRoot()
    return u10:FindFirstChild('HumanoidRootPart') or u10:FindFirstChild('Head')
end
function dragEntity(p21, p22, p23)
    local u24 = u19[p21]

    if u24.movementNode then
        u24.movementNode:Disconnect()
    end

    u24.movementNode = _RunService.Stepped:Connect(function(_, p25)
        if p21.Parent and not p21:GetAttribute('NoAI') then
            local _Position = p21.PrimaryPart.Position
            local v27 = Vector3.new(p22.X, p22.Y, p22.Z) - _Position

            if v27.Magnitude <= 0.1 then
                u24.movementNode:Disconnect()
            else
                p21:SetPrimaryPartCFrame(CFrame.new(_Position + v27.Unit * math.min(p25 * p23, v27.Magnitude)))
            end
        end
    end)

    repeat
        task.wait()
    until not u24.movementNode.Connected
end
function loadSound(p28)
    local _Sound = Instance.new('Sound')
    local v30 = tostring(p28[1])
    local v31 = p28[2]
    local v32 = next
    local v33 = nil

    while true do
        local v34

        v33, v34 = v32(v31, v33)

        if v33 == nil then
            break
        end
        if v33 ~= 'SoundId' and v33 ~= 'Parent' then
            _Sound[v33] = v34
        end
    end

    if v30:find('rbxasset://') then
        _Sound.SoundId = v30
    else
        _Sound.SoundId = 'rbxassetid://' .. v30:gsub('%D', '')
    end

    _Sound.Parent = workspace

    return _Sound
end
function u20.createEntity(p35)
    local v36 = next
    local _DefaultConfig = u17.DefaultConfig
    local v38 = nil

    while true do
        local v39

        v38, v39 = v36(_DefaultConfig, v38)

        if v38 == nil then
            break
        end
        if p35[v38] == nil then
            p35[v38] = v39
        end
    end

    p35.Speed = u14 / 100 * p35.Speed

    local v40 = LoadCustomInstance(p35.Model)

    if typeof(v40) == 'Instance' and v40.ClassName == 'Model' then
        v40.PrimaryPart = v40.PrimaryPart or v40:FindFirstChildWhichIsA('BasePart')

        if v40.PrimaryPart then
            v40.PrimaryPart.Anchored = true

            if p35.CustomName then
                v40.Name = p35.CustomName
            end

            v40:SetAttribute('IsCustomEntity', true)
            v40:SetAttribute('NoAI', false)

            return {
                Model = v40,
                Config = p35,
                Debug = {
                    OnEntitySpawned = function() end,
                    OnEntityDespawned = function() end,
                    OnEntityStartMoving = function() end,
                    OnEntityFinishedRebound = function() end,
                    OnEntityEnteredRoom = function() end,
                    OnLookAtEntity = function() end,
                    OnDeath = function() end,
                },
            }
        end
    end
end
function u20.runEntity(p41)
    local v42 = next
    local v43, v44 = workspace.CurrentRooms:GetChildren()
    local v45 = {}

    while true do
        local v46

        v44, v46 = v42(v43, v44)

        if v44 == nil then
            break
        end

        local _Nodes = v46:WaitForChild('Nodes', 1)

        if _Nodes then
            local v48 = _Nodes:GetChildren()

            table.sort(v48, function(p49, p50)
                return p49.Name < p50.Name
            end)

            local v51 = next
            local v52 = nil

            while true do
                local v53

                v52, v53 = v51(v48, v52)

                if v52 == nil then
                    break
                end

                v45[#v45 + 1] = v53
            end
        end
    end

    local u54 = p41.Model:Clone()
    local v55 = p41.Config.BackwardsMovement and (#v45 or 1) or 1
    local v56 = p41.Config.BackwardsMovement and -50 or 50

    u19[u54] = {}

    local v57 = u19[u54]

    u54:SetPrimaryPartCFrame(v45[v55].CFrame * CFrame.new(0, 0, v56) + Vector3.new(0, 3.5 + p41.Config.HeightOffset, 0))

    u54.Parent = workspace

    task.spawn(p41.Debug.OnEntitySpawned)

    if _CoreGui:FindFirstChild('JumpscareGui') or _LocalPlayer.PlayerGui.MainUI.Death.HelpfulDialogue.Visible and not _LocalPlayer.PlayerGui.MainUI.DeathPanelDead.Visible then
        warn('on death screen, mute entity')

        local v58 = next
        local v59, v60 = u54:GetDescendants()

        while true do
            local v61

            v60, v61 = v58(v59, v60)

            if v60 == nil then
                break
            end
            if v61.ClassName == 'Sound' and v61.Playing then
                v61:Stop()
            end
        end
    end
    if p41.Config.FlickerLights[1] then
        firesignal(game.ReplicatedStorage.EntityInfo.UseEventModule.OnClientEvent, 'flicker', _ReplicatedStorage.GameData.LatestRoom.Value, p41.Config.FlickerLights[2])
    end

    task.wait(p41.Config.DelayTime)

    local u62 = {}

    v57.movementTick = _RunService.Stepped:Connect(function()
        if u54.Parent and not u54:GetAttribute('NoAI') then
            local _Position2 = u54.PrimaryPart.Position
            local _Position3 = getPlayerRoot().Position
            local v65 = {u54, u10}
            local v66 = _FindPartOnRayWithIgnoreList(workspace, Ray.new(_Position2, Vector3.new(0, -10, 0)), v65)
            local v67 = {u54, u10}
            local v68 = _FindPartOnRayWithIgnoreList(workspace, Ray.new(_Position2, _Position3 - _Position2), v67) == nil

            if v66 ~= nil and v66.Name == 'Floor' then
                local v69 = next
                local v70, v71 = workspace.CurrentRooms:GetChildren()

                while true do
                    local v72

                    v71, v72 = v69(v70, v71)

                    if v71 == nil then
                        break
                    end
                    if v66:IsDescendantOf(v72) and not table.find(u62, v72) then
                        u62[#u62 + 1] = v72

                        task.spawn(p41.Debug.OnEntityEnteredRoom, v72)

                        if p41.Config.BreakLights then
                            firesignal(game.ReplicatedStorage.EntityInfo.UseEventModule.OnClientEvent, 'shatter', v72)
                        end

                        break
                    end
                end
            end

            local _CamShake = p41.Config.CamShake
            local _Magnitude = (getPlayerRoot().Position - u54.PrimaryPart.Position).Magnitude

            if _CamShake[1] and _Magnitude <= _CamShake[3] then
                local v75 = next
                local v76 = _CamShake[2]
                local v77 = nil
                local v78 = {}

                while true do
                    local v79

                    v77, v79 = v75(v76, v77)

                    if v77 == nil then
                        break
                    end

                    v78[v77] = v79
                end

                v78[1] = _CamShake[2][1] / _CamShake[3] * (_CamShake[3] - _Magnitude)

                u18.MainGame.camShaker.ShakeOnce(u18.MainGame.camShaker, table.unpack(v78))
            end
            if v68 then
                if game.Players.LocalPlayer.Character:FindFirstChild('Crucifix') then
                    local _TweenService3 = game:GetService('TweenService')

                    u54:SetAttribute('NoAI', true)

                    local v81 = game.Players.LocalPlayer.Character.Crucifix.Handle:Clone()

                    game.Players.LocalPlayer.Character.Crucifix:Destroy()

                    v81.Parent = game.Workspace
                    v81.Name = 'cruxy'
                    v81.Anchored = true
                    v81.Color = Color3.fromRGB(86, 86, 255)
                    v81.Material = Enum.Material.Neon

                    _TweenService3:Create(v81, TweenInfo.new(5), {Transparency = 1}):Play()

                    game:GetService('Players').LocalPlayer.PlayerGui.MainUI.Unused.Music.Music_Stress.Volume = 0
                    game:GetService('Players').LocalPlayer.PlayerGui.MainUI.Unused.Music.Music_Stress.Playing = true
                    game:GetService('Players').LocalPlayer.PlayerGui.MainUI.Unused.Music.Music_Stress.TimePosition = 0

                    _TweenService3:Create(game:GetService('Players').LocalPlayer.PlayerGui.MainUI.Unused.Music.Music_Stress, TweenInfo.new(4), {Volume = 1}):Play()

                    local v82 = {
                        DefaultConfig = loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors%20Entity%20Spawner/DefaultConfig.lua'))(),
                        Functions = loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Functions.lua'))(),
                    }
                    local _Main_Game = game.Players.LocalPlayer.PlayerGui.MainUI.Initiator.Main_Game

                    require(_Main_Game).camShaker:ShakeOnce(200, 5, 0.1, 0.15)

                    local _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue = v82.Functions.LoadCustomInstance('https://github.com/PABMAXICHAC/doors-monsters-models/blob/main/pentafix.rbxm?raw=true')

                    _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue.Parent = game.Workspace

                    local _WH1T3 = game.Workspace.WH1T3

                    if typeof(_httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue) == 'Instance' and _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue.ClassName == 'Model' then
                        _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue:MoveTo(_WH1T3.WH1T3_MODEL.CFrame.Position - Vector3.new(0, p41.Config.HeightOffset, 0) - Vector3.new(0, 3, 0))

                        local v86 = game.Workspace.WH1T3:Clone()

                        v86.Parent = game.Workspace
                        v86.Name = 'Wh1t3Clone'
                        _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue.Entity.CFrame = v86.WH1T3_MODEL.CFrame

                        u54:Destroy()
                        _WH1T3:Destroy()
                        Color3.fromRGB(0, 0, 255)

                        local v87 = ColorSequence.new({
                            ColorSequenceKeypoint.new(0, Color3.new(0, 0, 1)),
                            ColorSequenceKeypoint.new(1, Color3.new(0, 0, 1)),
                        })

                        if true == true then
                            local v88 = next
                            local v89, v90 = _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue:GetDescendants()

                            while true do
                                local v91

                                v90, v91 = v88(v89, v90)

                                if v90 == nil then
                                    break
                                end
                                if v91.ClassName == 'Beam' then
                                    v91.Color = v87
                                end
                            end

                            _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue.Circle.Lines.Color = v87
                            _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue.Circle.Spark.Color = v87
                        end

                        local v92 = {
                            Position = v86.WH1T3_MODEL.CFrame.Position + Vector3.new(0, 3, 0),
                        }
                        local v93 = {
                            Position = v86.WH1T3_MODEL.CFrame.Position - Vector3.new(0, 18, 0),
                        }
                        local v94 = _TweenService3:Create(v86.WH1T3_MODEL, TweenInfo.new(2), v92)
                        local v95 = _TweenService3:Create(_httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue.Entity, TweenInfo.new(2), v92)

                        v94:Play()
                        v95:Play()
                        wait(2)

                        local v96 = next
                        local v97, v98 = v86.WH1T3_MODEL:GetDescendants()

                        while true do
                            local v99

                            v98, v99 = v96(v97, v98)

                            if v98 == nil then
                                break
                            end
                            if v99.ClassName == 'Sound' then
                                _TweenService3:Create(v99, TweenInfo.new(3), {Volume = 0}):Play()
                            end
                        end

                        local v100 = _TweenService3:Create(v86.WH1T3_MODEL, TweenInfo.new(3), v93)
                        local v101 = _TweenService3:Create(_httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue.Entity, TweenInfo.new(3), v93)

                        v100:Play()
                        v101:Play()
                        wait(4)
                        v86:Destroy()
                        v81:Destroy()
                        _httpsgithubcomPABMAXICHACdoorsmonstersmodelsblobmainpentafixrbxmrawtrue:Destroy()
                        loadstring(game:HttpGet('https://raw.githubusercontent.com/RegularVynixu/Utilities/main/Doors/Custom%20Achievements/Source.lua'))().Get({
                            Title = 'Who kills who now',
                            Desc = 'You wont crash my game today.',
                            Reason = "Used Crucifix on ''WH1T3''",
                            Image = 'rbxassetid://11678973001',
                        })
                        _TweenService3:Create(game:GetService('Players').LocalPlayer.PlayerGui.MainUI.Unused.Music.Music_Stress, TweenInfo.new(10), {Volume = 0}):Play()
                        wait(10)

                        game:GetService('Players').LocalPlayer.PlayerGui.MainUI.Unused.Music.Music_Stress.Playing = false
                    end
                end

                local _, v102 = _WorldToViewportPoint(_CurrentCamera, u54.PrimaryPart.Position)

                if v102 then
                    task.spawn(p41.Debug.OnLookAtEntity)
                end
                if p41.Config.CanKill and (not u10:GetAttribute('IsDead') and (not u10:GetAttribute('Invincible') and (not u10:GetAttribute('Hiding') and (getPlayerRoot().Position - u54.PrimaryPart.Position).Magnitude <= p41.Config.KillRange))) then
                    task.spawn(function()
                        u10:SetAttribute('IsDead', true)
                        warn('mute entity')

                        local v103 = next
                        local v104, v105 = u54:GetDescendants()

                        while true do
                            local v106

                            v105, v106 = v103(v104, v105)

                            if v105 == nil then
                                break
                            end
                            if v106.ClassName == 'Sound' and v106.Playing then
                                v106:Stop()
                            end
                        end

                        if p41.Config.Jumpscare[1] then
                            u20.runJumpscare(p41.Config.Jumpscare[2])
                        end

                        task.spawn(p41.Debug.OnDeath)

                        u12.Health = 0
                        _ReplicatedStorage.GameStats['Player_' .. _LocalPlayer.Name].Total.DeathCause.Value = u54.Name

                        if #p41.Config.CustomDialog > 0 then
                            print('Guiding light is currently broken. Message: ' .. p41.Config.CustomDialog .. " didn't load.")
                        end

                        task.spawn(function()
                            repeat
                                task.wait()
                            until _LocalPlayer.PlayerGui.MainUI.DeathPanelDead.Visible

                            warn('unmute entity:', u54)

                            local v107 = next
                            local v108, v109 = u54:GetDescendants()

                            while true do
                                local v110

                                v109, v110 = v107(v108, v109)

                                if v109 == nil then
                                    break
                                end
                                if v110.ClassName == 'Sound' then
                                    local _Volume = v110.Volume

                                    v110.Volume = 0

                                    v110:Play()
                                    _TweenService2:Create(v110, TweenInfo.new(2), {Volume = _Volume}):Play()
                                end
                            end
                        end)
                    end)
                end
            end
        end
    end)

    task.spawn(p41.Debug.OnEntityStartMoving)

    local _Cycles = p41.Config.Cycles
    local v113

    if p41.Config.BackwardsMovement then
        v113 = {}

        for v114 = #v45, 1, -1 do
            v113[#v113 + 1] = v45[v114]
        end
    else
        v113 = v45
    end

    for v115 = 1, math.max(math.random(_Cycles.Min, _Cycles.Max), 1)do
        local _ = v115

        for v116 = 1, #v113 do
            dragEntity(u54, v113[v116].Position + Vector3.new(0, 3.5 + p41.Config.HeightOffset, 0), p41.Config.Speed)
        end

        if _Cycles.Max > 1 then
            for v117 = #v113, 1, -1 do
                dragEntity(u54, v113[v117].Position + Vector3.new(0, 3.5 + p41.Config.HeightOffset, 0), p41.Config.Speed)
            end
        end

        task.spawn(p41.Debug.OnEntityFinishedRebound)

        if v115 < _Cycles.Max then
            task.wait(_Cycles.WaitTime)
        end
    end

    if not u54:GetAttribute('NoAI') then
        local v118 = next
        local v119 = nil

        while true do
            local v120

            v119, v120 = v118(v57, v119)

            if v119 == nil then
                break
            end

            v120:Disconnect()
        end

        u54:Destroy()
        task.spawn(p41.Debug.OnEntityDespawned)
    end
end
function u20.runJumpscare(p121)
    local v122 = LoadCustomAsset(p121.Image1)
    local v123 = LoadCustomAsset(p121.Image2)
    local v124 = nil
    local v125

    if p121.Sound1 then
        v125 = loadSound(p121.Sound1)
    else
        v125 = nil
    end
    if p121.Sound2 then
        v124 = loadSound(p121.Sound2)
    end

    local _ScreenGui = Instance.new('ScreenGui')
    local _Frame = Instance.new('Frame')
    local _ImageLabel = Instance.new('ImageLabel')

    _ScreenGui.Name = 'JumpscareGui'
    _ScreenGui.IgnoreGuiInset = true
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _Frame.Name = 'Background'
    _Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _Frame.BorderSizePixel = 0
    _Frame.Size = UDim2.new(1, 0, 1, 0)
    _Frame.ZIndex = 999
    _ImageLabel.Name = 'Face'
    _ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
    _ImageLabel.BackgroundTransparency = 1
    _ImageLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
    _ImageLabel.ResampleMode = Enum.ResamplerMode.Pixelated
    _ImageLabel.Size = UDim2.new(0, 150, 0, 150)
    _ImageLabel.Image = v122
    _ImageLabel.Parent = _Frame
    _Frame.Parent = _ScreenGui
    _ScreenGui.Parent = _CoreGui

    local _Tease = p121.Tease
    local _Y = _ScreenGui.AbsoluteSize.Y
    local v131 = _Y / 5
    local v132 = _Y / 2.5

    if _Tease[1] then
        local v133 = math.random(_Tease.Min, _Tease.Max)

        v125:Play()

        for _ = _Tease.Min, v133 do
            task.wait(math.random(100, 200) / 100)

            local v134 = (v132 - v131) / v133

            _ImageLabel.Size = UDim2.new(0, _ImageLabel.AbsoluteSize.X + v134, 0, _ImageLabel.AbsoluteSize.Y + v134)
        end

        task.wait(math.random(100, 200) / 100)
    end
    if p121.Flashing[1] then
        task.spawn(function()
            while _ScreenGui.Parent do
                _Frame.BackgroundColor3 = p121.Flashing[2]

                task.wait(math.random(25, 100) / 1000)

                _Frame.BackgroundColor3 = Color3.new(0, 0, 0)

                task.wait(math.random(25, 100) / 1000)
            end
        end)
    end
    if p121.Shake then
        task.spawn(function()
            local _Position4 = _ImageLabel.Position

            while _ScreenGui.Parent do
                _ImageLabel.Position = _Position4 + UDim2.new(0, math.random(-10, 10), 0, math.random(-10, 10))
                _ImageLabel.Rotation = math.random(-5, 5)

                task.wait()
            end
        end)
    end

    _ImageLabel.Image = v123
    _ImageLabel.Size = UDim2.new(0, v132, 0, v132)

    v124:Play()
    _TweenService2:Create(_ImageLabel, TweenInfo.new(0.75), {
        Size = UDim2.new(0, _Y * 3, 0, _Y * 3),
        ImageTransparency = 0.5,
    }):Play()
    task.wait(0.75)
    _ScreenGui:Destroy()

    if v125 then
        v125:Destroy()
    end
    if v124 then
        v124:Destroy()
    end
end

task.spawn(function()
    while true do
        local v136 = next
        local v137, v138 = workspace:GetChildren()
        local v139 = false

        while true do
            local v140

            v138, v140 = v136(v137, v138)

            if v138 == nil then
                break
            end
            if v140.Name == 'RushMoving' or (v140.Name == 'AmbushMoving' or v140:GetAttribute('IsCustomEntity')) then
                v139 = true
            end
        end

        _ReplicatedStorage.GameData.ChaseInSession.Value = v139

        task.wait(0.5)
    end
end)

local u141 = u20.createEntity({
    CustomName = 'WH1T3',
    Model = 'https://github.com/PABMAXICHAC/doors-monsters-models/blob/main/white_part2.rbxm?raw=true',
    Speed = 350,
    DelayTime = 6.5,
    HeightOffset = 0,
    CanKill = true,
    KillRange = 74,
    BackwardsMovement = false,
    BreakLights = true,
    FlickerLights = {false, 1},
    Cycles = {
        Min = 2,
        Max = 2,
        WaitTime = 0,
    },
    CamShake = {
        true,
        {
            10.5,
            30,
            1.1,
            5,
        },
        100,
    },
    Jumpscare = {
        true,
        {
            Image1 = 'rbxassetid://11678966779',
            Image2 = 'rbxassetid://11678966779',
            Shake = true,
            Sound1 = {
                5263560896,
                {Volume = 0.5},
                {PlaybackSpeed = 0.5},
            },
            Sound2 = {
                5263560896,
                {Volume = 0.5},
                {PlaybackSpeed = 0.5},
            },
            Flashing = {
                true,
                Color3.fromRGB(0, 0, 255),
            },
            Tease = {
                Min = 1,
                Max = 3,
                false,
            },
        },
    },
    CustomDialog = {
        'H\u{337}\u{306}\u{350}\u{321}\u{33b}\u{33c}\u{33a}\u{316}\u{32b}\u{321}\u{330}\u{327}\u{325}\u{35a}\u{333}\u{34e}\u{323}\u{353}\u{355}\u{33c}\u{31c}\u{345}0\u{337}\u{344}\u{30c}\u{341}\u{344}\u{313}\u{340}\u{33f}\u{30d}\u{347}\u{326}\u{32c}\u{31f}\u{331}\u{323}\u{320}\u{33c}\u{33b}\u{331}\u{329}\u{332}\u{347}\u{325}\u{32a}\u{319}\u{35c}\u{34e}\u{329}W\u{335}\u{341}\u{31b}\u{30f}\u{351}\u{314}\u{30f}\u{33f}\u{34a}\u{350}\u{358}\u{306}\u{30b}\u{31b}\u{308}\u{350}\u{310}\u{35c}',
    },
})

function u141.Debug.OnEntitySpawned()
    print('Entity has spawned:', u141)

    local _Sound2 = Instance.new('Sound')

    _Sound2.SoundId = 'rbxassetid://' .. 131489490
    _Sound2.Looped = false
    _Sound2.Parent = workspace
    _Sound2.Volume = 3.1

    _Sound2:Play()
    loadstring(game:HttpGet('https://pastebin.com/raw/9nJDJFgu'))()
    sexyspawn()
end
function u141.Debug.OnEntityDespawned()
    print('Entity has despawned:', u141)

    if game.Players.LocalPlayer.Character.Humanoid.Health == 1 or game.Players.LocalPlayer.Character.Humanoid.Health >= 1 then
        loadstring(game:HttpGet('https://github.com/PABMAXICHAC/doors-monsters-scripts/raw/main/achievement_survive_wh1t3.lua'))()
    end

    loadstring(game:HttpGet('https://pastebin.com/raw/G2eHuVJi'))()
end
function u141.Debug.OnEntityStartMoving()
    print('Entity has started moving:', u141)
end
function u141.Debug.OnEntityFinishedRebound()
    print('Entity has finished rebound:', u141)
end
function u141.Debug.OnEntityEnteredRoom(p143)
    print('Entity:', u141, 'has entered room:', p143)
end
function u141.Debug.OnLookAtEntity()
    print('Player has looked at entity:', u141)

    local v144 = tick()
    local v145 = 5

    while v144 + 1 / v145 > tick() do end

    wait()
    tick()
end
function u141.Debug.OnDeath()
    warn('P\u{334}\u{351}\u{30d}\u{316}\u{33a}\u{319}l\u{338}\u{314}\u{344}\u{326}\u{318}a\u{338}\u{34b}\u{352}\u{30b}\u{332}\u{330}\u{32f}\u{319}y\u{337}\u{351}\u{34b}\u{35a}\u{356}e\u{334}\u{34a}\u{34e}\u{324}\u{33a}\u{317}r\u{334}\u{311}\u{312}\u{314}\u{333}\u{359}\u{331} \u{335}\u{344}\u{348}\u{35c}h\u{336}\u{341}\u{350}\u{342}\u{307}\u{353}a\u{336}\u{31b}\u{31e}\u{32a}\u{32f}\u{32b}s\u{338}\u{35d}\u{325} \u{337}\u{314}\u{306}\u{313}\u{323}\u{332}d\u{335}\u{308}\u{34b}\u{30a}\u{321}\u{345}\u{316}i\u{336}\u{301}\u{35d}\u{35a}e\u{334}\u{305}\u{306}\u{307}\u{34e}d\u{338}\u{34a}\u{314}\u{343}\u{35d}\u{32e}\u{34d}.\u{335}\u{33e}\u{303}\u{322}\u{34e}\u{339}')
    wait(13)
    game:Shutdown()
end

u20.runEntity(u141)
