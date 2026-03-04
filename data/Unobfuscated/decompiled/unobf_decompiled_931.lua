
local v1 = require(93654114191318)
local _Value = script.KEY.Value

if v1.sha3_256(_Value) == 'ca7dfaee518f618a6ea2d7638c47e5198cdf9c5457ed939f2b4ca570bb162334' then
    script.KEY:Destroy()

    _G.Actor = script
    script.AnimSaves.Parent = script.Parent

    local _Parent = script.Parent
    local v4 = script.Animator:Clone()

    script.Animator:Destroy()

    local u5 = require(script.Modules.ShinsLightning)
    local v6 = require(v4)
    local _AnimSaves = _Parent.AnimSaves
    local _Assets = v6.Assets
    local u9 = script.fly:Clone()
    local _Value2 = script.Configuration.Tag.Value
    local _Value3 = script.Configuration.Aura.Value
    local _Value4 = script.Configuration.Lighting.Value
    local _Value5 = script.Configuration.AccuratePunch.Value

    script.fly:Destroy()
    script.Configuration:Destroy()

    local u14 = false

    function debugprint(p15)
        if u14 == true then
            print(p15)
        end
    end

    task.wait()

    local u16 = {
        start = v6:LoadAnimation(_Parent, _AnimSaves['chaos emeralds']),
        idle = v6:LoadAnimation(_Parent, _AnimSaves['chaos idle']),
        idle_left = v6:LoadAnimation(_Parent, _AnimSaves['chaos idle left']),
        idle_right = v6:LoadAnimation(_Parent, _AnimSaves['chaos idle right']),
        idle_back = v6:LoadAnimation(_Parent, _AnimSaves['chaos idle back']),
        forward = v6:LoadAnimation(_Parent, _AnimSaves['chaos fly forward']),
        forward2 = v6:LoadAnimation(_Parent, _AnimSaves['chaos fly forward2']),
        forward_left = v6:LoadAnimation(_Parent, _AnimSaves['chaos fly forward left']),
        forward_right = v6:LoadAnimation(_Parent, _AnimSaves['chaos fly forward right']),
        forward_to_idle = v6:LoadAnimation(_Parent, _AnimSaves['chaos fly forward to idle']),
        punch = v6:LoadAnimation(_Parent, _AnimSaves['chaos punch']),
    }

    if _Value2 == true then
        _Parent.Humanoid.DisplayName = _Parent.Name .. ' [SUPER SKID FORM]'
    end

    local v17, v18, v19 = pairs(_Parent:GetDescendants())

    while true do
        local v20, v21 = v17(v18, v19)

        if v20 == nil then
            break
        end

        v19 = v20

        if v21:IsA('Motor6D') then
            local v22 = v21:Clone()

            v22.Part1 = nil
            v22.Part0 = nil
            v22.Parent = script.original_motors
        end
    end

    function ResetMotors()
        local v23 = _Parent
        local v24, v25, v26 = pairs(v23:GetDescendants())

        while true do
            local v27

            v26, v27 = v24(v25, v26)

            if v26 == nil then
                break
            end
            if v27:IsA('Motor6D') and not v27:IsDescendantOf(script.original_motors) then
                local v28, v29, v30 = pairs(script.original_motors:GetChildren())

                while true do
                    local v31

                    v30, v31 = v28(v29, v30)

                    if v30 == nil then
                        break
                    end
                    if v27.Name == v31.Name then
                        v27.C1 = v31.C1
                        v27.C0 = v31.C0
                    end
                end
            end
        end
    end
    function StopAllAnims()
        local v32 = u16
        local v33 = nil
        local v34 = nil

        while true do
            local v35

            v34, v35 = v32(v33, v34)

            if v34 == nil then
                break
            end
            if v35.IsPlaying == true then
                v35:Stop()
            end
        end
    end
    function DisableAllAnims()
        for _ = 1, 5 do
            StopAllAnims()
            task.wait()
        end

        task.wait()

        for _ = 1, 5 do
            ResetMotors()
            task.wait()
        end
    end
    function emitAll(p36, p37, p38)
        if p36:IsA('ParticleEmitter') then
            local v39 = p37 or 1
            local u40 = p38 and v39 and v39 or (p36:GetAttribute('EmitCount') or v39)

            spawn(function()
                p36:Emit(u40)
            end)
        else
            local v41, v42, v43 = pairs(p36:GetDescendants())

            while true do
                local u44

                v43, u44 = v41(v42, v43)

                if v43 == nil then
                    break
                end
                if u44:IsA('ParticleEmitter') then
                    local v45 = p37 or 1
                    local u46 = p38 and v45 and v45 or (u44:GetAttribute('EmitCount') or v45)

                    spawn(function()
                        u44:Emit(u46)
                    end)
                end
            end
        end
    end

    local v47 = next
    local v48, v49 = game:GetChildren()

    repeat
        local v50

        v49, v50 = v47(v48, v49)
    until v49 == nil

    function Form(p51)
        local _HumanoidRootPart = p51:FindFirstChild('HumanoidRootPart')
        local _TweenService = game:GetService('TweenService')

        if _HumanoidRootPart then
            local v54 = TweenInfo.new(1.2, Enum.EasingStyle.Exponential, Enum.EasingDirection.Out)
            local u55 = TweenInfo.new(0.8, Enum.EasingStyle.Exponential, Enum.EasingDirection.In)

            if p51 then
                p51 = p51:WaitForChild('Humanoid', 1)
            end
            if p51 then
                p51:WaitForChild('Animator', 1)
            end

            local v56 = _Assets.Assets.C:Clone()
            local v57 = next
            local v58, v59 = v56:GetChildren()

            while true do
                local u60

                v59, u60 = v57(v58, v59)

                if v59 == nil then
                    break
                end

                u60.Weld.Part0 = _HumanoidRootPart

                local _Weld = u60.Weld
                local _C0 = _Weld.C0
                local _Angles = CFrame.Angles
                local v64 = 51.42857142857143 * v59

                _Weld.C0 = _C0 * _Angles(0, math.rad(v64), 0)

                _TweenService:Create(u60.Weld, v54, {
                    C1 = CFrame.new(0, 0, -8),
                }):Play()
                task.delay(1.2, function()
                    _TweenService:Create(u60.Weld, u55, {
                        C1 = CFrame.new(0, 0, 0),
                    }):Play()
                end)
            end

            v56.Parent = workspace

            local v65 = tick() + 2

            while true do
                task.wait()

                local v66 = next
                local v67, v68 = v56:GetChildren()

                while true do
                    local v69

                    v68, v69 = v66(v67, v68)

                    if v68 == nil then
                        break
                    end

                    local _Weld2 = v69.Weld

                    _Weld2.C0 = _Weld2.C0 * CFrame.Angles(0, 0.08726646259971647, 0)
                end

                if v65 < tick() then
                    v56:Destroy()

                    local _ = (workspace.CurrentCamera.CFrame.Position - _HumanoidRootPart.Position).Magnitude >= 100

                    return
                end
            end
        else
            return
        end
    end
    function SetCooldown(p71, p72)
        coroutine.wrap(function()
            p71.Value = true

            task.wait(p72)

            p71.Value = false
        end)()
    end

    local function u94()
        coroutine.wrap(function()
            local v73 = _Assets.Assets.Boost:Clone()
            local v74 = _Assets.Sounds.Dash:Clone()
            local _Weld3 = Instance.new('Weld', v73)
            local v76, v77, v78 = pairs(v73:GetDescendants())

            while true do
                local v79

                v78, v79 = v76(v77, v78)

                if v78 == nil then
                    break
                end
                if v79:IsA('Beam') then
                    v79.Width0 = 0
                end
            end

            v73.Wind2.Enabled = false
            v73.Anchored = false
            v73.Parent = _Parent
            _Weld3.Part0 = _Parent.HumanoidRootPart
            _Weld3.Part1 = v73
            _Weld3.C0 = CFrame.Angles(0.6, 3.1, 0)

            local v80, v81, v82 = pairs(v73:GetDescendants())

            while true do
                local v83

                v82, v83 = v80(v81, v82)

                if v82 == nil then
                    break
                end
                if v83:IsA('Beam') then
                    game:GetService('TweenService'):Create(v83, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {Width0 = 15}):Play()
                end
            end

            v73.Wind2.Enabled = true
            v74.Parent = workspace

            v74:Play()
            game.Debris:AddItem(v74, 5)
            game.Debris:AddItem(v73, 5)
            spawn(function()
                for _ = 1, 60 do
                    local u84 = _Assets.Assets['Wind' .. math.random(1, 5)]:Clone()
                    local v85 = CFrame.lookAlong(_Parent.HumanoidRootPart.Position, _Parent.HumanoidRootPart.Velocity)
                    local _Angles2 = CFrame.Angles
                    local v87 = math.random(0, 360)

                    u84.CFrame = v85 * _Angles2(1.5707963267948966, math.rad(v87), 0)
                    u84.Transparency = 0.5
                    u84.Size = Vector3.new(6, 6, 20)

                    game:GetService('TweenService'):Create(u84, TweenInfo.new(0.3, Enum.EasingStyle.Quad), {
                        CFrame = u84.CFrame + _Parent.HumanoidRootPart.CFrame.LookVector * 3,
                        Size = Vector3.new(40, 0, 40),
                    }):Play()
                    game.Debris:AddItem(u84, 0.2)

                    u84.Parent = _Parent

                    game:GetService('TweenService'):Create(u84, TweenInfo.new(0.15), {Transparency = 0.5}):Play()
                    task.delay(0.15, function()
                        game:GetService('TweenService'):Create(u84, TweenInfo.new(0.15), {Transparency = 1}):Play()
                    end)
                    task.wait(0.03)
                end
            end)

            for v88 = 1, 2 do
                if v88 == 2 then
                    v73.Wind2.Enabled = false

                    local v89, v90, v91 = pairs(v73:GetDescendants())

                    while true do
                        local v92

                        v91, v92 = v89(v90, v91)

                        if v91 == nil then
                            break
                        end
                        if v92:IsA('Beam') then
                            game:GetService('TweenService'):Create(v92, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {Width0 = 0}):Play()
                        end
                    end
                end

                for v93 = 1, 100 do
                    _Weld3.C0 = CFrame.Angles(0.6, 3.1, v93)

                    task.wait(0.01)
                end

                task.wait()
            end
        end)()
    end
    local function u106(p95)
        local _HumanoidRootPart2 = _Parent:FindFirstChild('HumanoidRootPart')

        if _HumanoidRootPart2 then
            if p95 then
                local v97 = u9:Clone()
                local v98 = _Assets.Sounds.Dash2:Clone()

                v98.PlaybackSpeed = math.random(100, 200) / 100
                v98.Parent = workspace

                v98:Play()
                game.Debris:AddItem(v98, 2)
                script.Communication:FireClient(game.Players:GetPlayerFromCharacter(_Parent), 'Delete')
                u9:Destroy()

                local v99 = tick() + 0.3

                while p95 do
                    local v100 = task.wait()
                    local v101 = p95.HumanoidRootPart.Position - _HumanoidRootPart2.CFrame.LookVector * 3
                    local v102 = _HumanoidRootPart2.CFrame - _HumanoidRootPart2.Position + _HumanoidRootPart2.Position:Lerp(v101, 20 * v100)
                    local v103 = math.random(-20, 20) / 10
                    local v104 = math.random(-20, 20) / 10
                    local v105 = math.random(-20, 20) / 10

                    _HumanoidRootPart2.CFrame = v102 + Vector3.new(v103, v104, v105)

                    if v99 < tick() then
                        break
                    end
                end

                v97.Parent = _Parent.HumanoidRootPart
                v97.Disabled = false
                u9 = v97
            end
        end
    end
    local function u116(p107)
        local v108 = _Assets.Assets.HeavyHit:Clone()
        local v109 = _Assets.Assets.CombatTrail:Clone()
        local v110 = u9:Clone()
        local _Weld4 = Instance.new('Weld', v109)
        local _Weld5 = Instance.new('Weld', v108)

        v109.Parent = _Parent
        v109.Anchored = false
        _Weld4.Part0 = _Parent['Right Arm']
        _Weld4.Part1 = v109

        if _Value4 == true then
            u5.new('box', ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 126)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 255, 186)),
            }), 3, false, _Parent.HumanoidRootPart, p107.HumanoidRootPart, true, math.random(1, 3), 25, math.random(2, 5), nil, 0.6, 2.5, 5)
        end
        if _Value5 then
            u106(p107)
        end

        u16.punch:Play(0.1, 99, 1.8)

        if p107:FindFirstChild('_Runner_') then
            local _Stunned = p107:FindFirstChild('_Runner_'):FindFirstChild('Stunned')

            SetCooldown(_Stunned, 1.7)
        else
            require(script.Modules.ragdoll).Enable(p107, 5)
        end

        v108.Anchored = false
        v108.Parent = workspace
        _Weld5.Part0 = p107.HumanoidRootPart
        _Weld5.Part1 = v108

        game:GetService('TweenService'):Create(v108.PointLight, TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {Brightness = 0}):Play()
        game.Debris:AddItem(v108, 1.5)
        game.Debris:AddItem(v109, 0.5)
        emitAll(v108)
        game:GetService('TweenService'):Create(v109, TweenInfo.new(0.3, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {Transparency = 1}):Play()
        p107:WaitForChild('Humanoid'):TakeDamage(5)

        if _Value5 == false then
            script.Communication:FireClient(game.Players:GetPlayerFromCharacter(_Parent), 'Delete')
            u9:Destroy()
        end
        if _Value5 == false then
            _Parent:PivotTo(p107:FindFirstChild('HumanoidRootPart', true):GetPivot())
        end

        task.wait(0.001)

        local v114 = math.random(1, 5)

        if v114 ~= 1 then
            local _ = v114 == 3
        end

        local _BodyVelocity = Instance.new('BodyVelocity', p107.HumanoidRootPart)

        _BodyVelocity.Name = 'Knockback3000'
        _BodyVelocity.MaxForce = Vector3.new(1, 1, 2) * 10000
        _BodyVelocity.Velocity = Vector3.new(1, 1, 2) * _Parent.HumanoidRootPart.CFrame.LookVector * 1300 + _Parent.HumanoidRootPart.CFrame.UpVector * 10000

        game.Debris:AddItem(_BodyVelocity, 0.2)

        if _Value5 == false then
            task.wait()

            v110.Parent = _Parent.HumanoidRootPart
            v110.Disabled = false
            u9 = v110
        end
    end

    local u117 = false
    local u118 = true
    local u119 = false
    local u120 = nil
    local u121 = false

    script.Stunned.Value = false

    script.Stunned:GetPropertyChangedSignal('Value'):Connect(function()
        local v122 = u9:Clone()

        u121 = script.Stunned.Value

        if u121 ~= true then
            require(script.Modules.ragdoll).Disable(_Parent)

            local v123, v124, v125 = pairs(script.flythingyhere:GetChildren())

            while true do
                local v126

                v125, v126 = v123(v124, v125)

                if v125 == nil then
                    break
                end

                v126:Clone().Parent = v122
            end

            v122.Parent = _Parent.HumanoidRootPart
            v122.Disabled = false
            u9 = v122
        else
            script.Communication:FireClient(game.Players:GetPlayerFromCharacter(_Parent), 'Delete_2')
            task.wait(0.05)
            u9:Destroy()
        end
    end)
    script.Communication.OnServerEvent:Connect(function(_, p127, p128)
        if not u121 then
            if p127 == 'SpeedBoost' then
                if u118 == false or u119 == true then
                    return
                end

                u119 = true

                u94()

                u9.Speed.Value = 7.5

                wait(2)

                u9.Speed.Value = 1.5
                u119 = false
            elseif p127 == 'W' then
                if u118 == false then
                    return
                end
                if p128 == true then
                    u117 = true

                    u16.forward:Play(0.1, 99, 1.5)
                    u16.idle:Stop(0.1)
                else
                    u117 = false

                    u16.forward:Stop(0.1)
                    u16.forward_to_idle:Play(0.1)
                end
            elseif p127 == 'A' then
                if u118 == false then
                    return
                end
                if u117 ~= false then
                    if p128 == true then
                        u16.forward_left:Play(0.1)
                        u16.forward:Stop(0.1)
                    else
                        u16.forward_left:Stop(0.1)
                        u16.forward2:Play(0.1)
                    end
                elseif p128 == true then
                    u16.idle_left:Play(0.1)
                    u16.idle:Stop(0.1)
                else
                    u16.idle_left:Stop(0.1)
                    u16.idle:Play(0.1)
                end
            elseif p127 == 'S' then
                if u118 == false then
                    return
                end
                if p128 == true then
                    u16.idle_back:Play(0.1)
                    u16.idle:Stop(0.1)
                else
                    u16.idle_back:Stop(0.1)
                    u16.idle:Play(0.1)
                end
            elseif p127 == 'D' then
                if u118 == false then
                    return
                end
                if u117 ~= false then
                    if p128 == true then
                        u16.forward_right:Play(0.1)
                        u16.forward:Stop(0.1)
                    else
                        u16.forward_right:Stop(0.1)
                        u16.forward2:Play(0.1)
                    end
                elseif p128 == true then
                    u16.idle_right:Play(0.1)
                    u16.idle:Stop(0.1)
                else
                    u16.idle_right:Stop(0.1)
                    u16.idle:Play(0.1)
                end
            elseif p127 == 'Toggle' then
                if u118 ~= true then
                    if u118 == false then
                        u16.idle:Play(0.1)

                        u118 = true
                    end
                else
                    DisableAllAnims()

                    u118 = false
                end
            elseif p127 == 'SuperPunch' then
                if u118 == false then
                    return
                end
                if u120 and u120:FindFirstChild('HumanoidRootPart') then
                    u116(u120)
                end
            elseif p127 == 'ChangeTarget' then
                u120 = p128
            elseif p127 == 'TEST_' then
                SetCooldown(script.Stunned, 1.2)
            end
        end
    end);
    (function()
        debugprint('start')
        u16.start:Play(0.1, 99, 1)
        debugprint('anim')
        coroutine.wrap(function()
            Form(_Parent)
        end)()
        game:GetService('TweenService'):Create(_Parent.Humanoid, TweenInfo.new(0.7, Enum.EasingStyle.Quad, Enum.EasingDirection.InOut), {HipHeight = 5}):Play()
        wait(2)

        local v129 = _Parent
        local v130, v131, v132 = pairs(v129:GetChildren())

        while true do
            local v133

            v132, v133 = v130(v131, v132)

            if v132 == nil then
                break
            end
            if v133:IsA('BasePart') then
                if _Value3 ~= false then
                    local _chaosaura = _Assets.Assets.AuraParticles2.chaosaura
                    local _chaosspark = _Assets.Assets.AuraParticles2.chaosspark

                    _chaosaura:Clone().Parent = v133
                    _chaosspark:Clone().Parent = v133
                else
                    local _chaosaura2 = _Assets.Assets.AuraParticles.chaosaura
                    local _chaosspark2 = _Assets.Assets.AuraParticles.chaosspark

                    _chaosaura2:Clone().Parent = v133
                    _chaosspark2:Clone().Parent = v133
                end
            end
        end

        debugprint('waiting for anim to complete')
        task.wait(1)
        debugprint('anim ended')
        wait(0.3)
        u16.start:Stop()

        u9.Parent = _Parent.HumanoidRootPart
        u9.Disabled = false

        u16.idle:Play(0.1)

        _Parent.Humanoid.HipHeight = 0
    end)()
else
    print('GET OUT U LITTLE SKID-')
end
