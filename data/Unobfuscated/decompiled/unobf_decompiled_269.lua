
repeat
    task.wait()
until game:IsLoaded()
repeat
    task.wait()
until game.Players
repeat
    task.wait()
until game.Players.LocalPlayer
repeat
    task.wait()
until game.Players.LocalPlayer:FindFirstChild('PlayerGui')
repeat
    task.wait()
until game.Players.LocalPlayer.PlayerGui:FindFirstChild('Main')

if game:GetService('Players').LocalPlayer.PlayerGui.Main:FindFirstChild('ChooseTeam') then
    while true do
        wait()

        if game:GetService('Players').LocalPlayer.PlayerGui:WaitForChild('Main').ChooseTeam.Visible == true then
            if getgenv().Setting.Hunt.Team ~= 'Marines' then
                game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('SetTeam', 'Pirates')
            else
                game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('SetTeam', 'Marines')
            end
        end
        if game.Players.LocalPlayer.Team ~= nil and game:IsLoaded() then
        end
    end
else
    if game.PlaceId ~= 7449423635 then
        game.Players.LocalPlayer:Kick('Only Support BF Sea 3')
    else
        World3 = true
    end
    if World3 then
        distbyp = 5000
        island = {
            ['Port Town'] = CFrame.new(-290.7376708984375, 6.729952812194824, 5343.5537109375),
            ['Hydra Island'] = CFrame.new(5799.7861328125, 611.9736938476563, -276.2497863769531),
            Mansion = CFrame.new(-12421.169921875, 374.94024658203, -7551.677734375),
            ['Castle On The Sea'] = CFrame.new(-5035.23681640625, 316.5072021484375, -3156.202880859375),
            ['Haunted Island'] = CFrame.new(-9547.5703125, 141.0137481689453, 5535.16162109375),
            ['Great Tree'] = CFrame.new(2681.2736816406, 1682.8092041016, -7190.9853515625),
            ['Candy Island'] = CFrame.new(-1106.076416015625, 13.016114234924316, -14231.9990234375),
            ['Cake Island'] = CFrame.new(-1903.6856689453125, 36.70722579956055, -11857.265625),
            ['Loaf Island'] = CFrame.new(-889.8325805664063, 64.72842407226563, -10895.8876953125),
            ['Peanut Island'] = CFrame.new(-1943.59716796875, 37.012996673583984, -10288.01171875),
            ['Cocoa Island'] = CFrame.new(147.35205078125, 23.642955780029297, -12030.5498046875),
            ['Tiki Outpost'] = CFrame.new(-16234, 9, 416),
        }
    elseif World2 then
        distbyp = 3500
        island = {
            a = CFrame.new(753.14288330078, 408.23559570313, -5274.6147460938),
            b = CFrame.new(-5622.033203125, 492.19604492188, -781.78552246094),
            c = CFrame.new(-11.311455726624, 29.276733398438, 2771.5224609375),
            d = CFrame.new(-2448.5300292969, 73.016105651855, -3210.6306152344),
            e = CFrame.new(-380.47927856445, 77.220390319824, 255.82550048828),
            f = CFrame.new(-3032.7641601563, 317.89672851563, -10075.373046875),
            g = CFrame.new(6148.4116210938, 294.38687133789, -6741.1166992188),
            h = CFrame.new(923.40197753906, 125.05712890625, 32885.875),
            i = CFrame.new(-6127.654296875, 15.951762199402, -5040.2861328125),
        }
    elseif World1 then
        distbyp = 1500
        island = {
            a = CFrame.new(979.79895019531, 16.516613006592, 1429.0466308594),
            b = CFrame.new(-2566.4296875, 6.8556680679321, 2045.2561035156),
            c = CFrame.new(944.15789794922, 20.919729232788, 4373.3002929688),
            d = CFrame.new(-1181.3093261719, 4.7514905929565, 3803.5456542969),
            e = CFrame.new(-1612.7957763672, 36.852081298828, 149.12843322754),
            f = CFrame.new(-690.33081054688, 15.09425163269, 1582.2380371094),
            g = CFrame.new(-4607.82275, 872.54248, -1667.55688),
            h = CFrame.new(-7952.31006, 5545.52832, -320.704956),
            i = CFrame.new(-4914.8212890625, 50.963626861572, 4281.0278320313),
            j = CFrame.new(-1427.6203613281, 7.2881078720093, -2792.7722167969),
            k = CFrame.new(1347.8067626953, 104.66806030273, -1319.7370605469),
            l = CFrame.new(5127.1284179688, 59.501365661621, 4105.4458007813),
            m = CFrame.new(61163.8515625, 11.6796875, 1819.7841796875),
            n = CFrame.new(-5247.7163085938, 12.883934020996, 8504.96875),
            o = CFrame.new(4875.330078125, 5.6519818305969, 734.85021972656),
            p = CFrame.new(-4813.0249, 903.708557, -1912.69055),
            q = CFrame.new(-4970.21875, 717.707275, -2622.35449),
        }
    end

    local _Players = game.Players
    local _LocalPlayer = _Players.LocalPlayer
    local _RunService = game.RunService
    local _ = _RunService.Heartbeat
    local _ = _RunService.RenderStepped

    getgenv().weapon = nil
    getgenv().targ = nil
    getgenv().lasttarrget = nil
    getgenv().checked = {}
    getgenv().pl = _Players:GetPlayers()

    wait(1)

    function bypass(p4)
        if _LocalPlayer.Character:FindFirstChild('Head') and (_LocalPlayer.Character:FindFirstChild('HumanoidRootPart') and _LocalPlayer.Character:FindFirstChild('Humanoid')) then
            dist = math.huge
            is = nil

            local v5, v6, v7 = pairs(island)

            while true do
                local v8

                v7, v8 = v5(v6, v7)

                if v7 == nil then
                    break
                end
                if (p4.Position - v8.Position).magnitude < dist then
                    is = v8
                    dist = (p4.Position - v8.Position).magnitude
                end
            end

            if is == nil then
                return
            end
            if _LocalPlayer:DistanceFromCharacter(p4.Position) > distbyp and (_LocalPlayer.Character.Head.Position - p4.Position).magnitude > (is.Position - p4.Position).magnitude then
                if tween then
                    tween:Destroy()
                end
                if (is.X ~= 61163.8515625 or (is.Y ~= 11.6796875 or is.Z ~= 1819.7841796875)) and (is ~= CFrame.new(-12421.169921875, 374.94024658203, -7551.677734375) and (is ~= CFrame.new(-5035.23681640625, 316.5072021484375, -3156.202880859375) and is ~= CFrame.new(5799.7861328125, 611.9736938476563, -276.2497863769531))) then
                    if not stopbypass then
                        if tween then
                            tween:Cancel()
                        end

                        repeat
                            task.wait()

                            _LocalPlayer.Character.HumanoidRootPart.CFrame = is
                        until _LocalPlayer.Character.PrimaryPart.CFrame == is

                        game:GetService('Players').LocalPlayer.Character:WaitForChild('Humanoid'):ChangeState(15)
                        _LocalPlayer.Character:SetPrimaryPartCFrame(is)
                        wait(0.1)
                        _LocalPlayer.Character.Head:Destroy()
                        wait(0.5)

                        repeat
                            task.wait()

                            _LocalPlayer.Character.PrimaryPart.CFrame = is
                        until _LocalPlayer.Character:FindFirstChild('Humanoid').Health > 0

                        task.wait(0.5)
                    end
                else
                    if tween then
                        tween:Cancel()
                    end

                    repeat
                        task.wait()

                        _LocalPlayer.Character.HumanoidRootPart.CFrame = is
                    until _LocalPlayer.Character.PrimaryPart.CFrame == is

                    task.wait(0.1)
                    game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('SetSpawnPoint')
                end
            end
        end
    end
    function to(p9)
        pcall(function()
            if _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') and _LocalPlayer.Character:FindFirstChild('Humanoid').Health > 0 then
                Distance = (p9.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.Position).Magnitude

                if not game.Players.LocalPlayer.Character.PrimaryPart:FindFirstChild('Hold') then
                    local _BodyVelocity = Instance.new('BodyVelocity', game.Players.LocalPlayer.Character.PrimaryPart)

                    _BodyVelocity.Name = 'Hold'
                    _BodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                    _BodyVelocity.Velocity = Vector3.new(0, 0, 0)
                end
                if game.Players.LocalPlayer.Character.Humanoid.Sit == true then
                    game.Players.LocalPlayer.Character.Humanoid.Sit = false
                end
                if Distance >= 250 then
                    if Distance >= 1000 then
                        if Distance >= 1000 then
                            Speed = 350
                        end
                    else
                        Speed = 375
                    end
                else
                    Speed = 400
                end

                pcall(function()
                    local v11 = {CFrame = p9}

                    tween = game:GetService('TweenService'):Create(game.Players.LocalPlayer.Character.HumanoidRootPart, TweenInfo.new(Distance / Speed, Enum.EasingStyle.Linear), v11)

                    tween:Play()
                end)

                if game:GetService('Players').LocalPlayer.PlayerGui.Main.InCombat.Visible then
                    if string.find(string.lower(game:GetService('Players').LocalPlayer.PlayerGui.Main.InCombat.Text), 'risk') then
                        dist = math.huge
                        is = nil

                        local v12, v13, v14 = pairs(island)

                        while true do
                            local v15

                            v14, v15 = v12(v13, v14)

                            if v14 == nil then
                                break
                            end
                            if (p9.Position - v15.Position).magnitude < dist then
                                is = v15
                                dist = (p9.Position - v15.Position).magnitude
                            end
                        end

                        if is == nil then
                            return
                        end
                        if _LocalPlayer:DistanceFromCharacter(p9.Position) > distbyp and (_LocalPlayer.Character.Head.Position - p9.Position).magnitude > (is.Position - p9.Position).magnitude then
                            if tween then
                                tween:Destroy()
                            end
                            if is.X == 61163.8515625 and (is.Y == 11.6796875 and is.Z == 1819.7841796875) or (is == CFrame.new(-12421.169921875, 374.94024658203, -7551.677734375) or (is == CFrame.new(-5035.23681640625, 316.5072021484375, -3156.202880859375) or is == CFrame.new(5799.7861328125, 611.9736938476563, -276.2497863769531))) then
                                if tween then
                                    tween:Cancel()
                                end

                                repeat
                                    task.wait()

                                    _LocalPlayer.Character.HumanoidRootPart.CFrame = is
                                until _LocalPlayer.Character.PrimaryPart.CFrame == is

                                task.wait(0.1)
                                game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('SetSpawnPoint')
                            end
                        end
                    else
                        bypass(p9)
                    end
                else
                    bypass(p9)
                end
                if game.Players.LocalPlayer.Character.Humanoid.Sit == true then
                    game.Players.LocalPlayer.Character.Humanoid.Sit = false
                end

                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.X, p9.Y, game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.Z)
            end
        end)
    end
    function buso()
        if not game.Players.LocalPlayer.Character:FindFirstChild('HasBuso') then
            game.ReplicatedStorage.Remotes.CommF_:InvokeServer('Buso')
        end
    end
    function Ken()
        if game:GetService('Players').LocalPlayer:FindFirstChild('PlayerGui') and (game.Players.LocalPlayer.PlayerGui:FindFirstChild('ScreenGui') and game.Players.LocalPlayer.PlayerGui.ScreenGui:FindFirstChild('ImageLabel')) then
            buoi = true
        else
            game:service('VirtualUser'):CaptureController()
            game:service('VirtualUser'):SetKeyDown('0x65')
            game:service('VirtualUser'):SetKeyUp('0x65')
        end
    end
    function down(p16)
        pcall(function()
            game:GetService('VirtualInputManager'):SendKeyEvent(true, p16, false, game.Players.LocalPlayer.Character.HumanoidRootPart)
            task.wait(l)
            game:GetService('VirtualInputManager'):SendKeyEvent(false, p16, false, game.Players.LocalPlayer.Character.HumanoidRootPart)
        end)
    end
    function equip(p17)
        local _LocalPlayer2 = game.Players.LocalPlayer
        local v19 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:wait()
        local v20, v21, v22 = pairs(_LocalPlayer2.Backpack:GetChildren())

        while true do
            local v23

            v22, v23 = v20(v21, v22)

            if v22 == nil then
                break
            end
            if v23:IsA('Tool') and v23.ToolTip == p17 then
                local _Humanoid = v19:FindFirstChildOfClass('Humanoid')

                if _Humanoid and not _Humanoid:IsDescendantOf(v23) then
                    game.Players.LocalPlayer.Character.Humanoid:EquipTool(v23)

                    return true
                end
            end
        end

        return false
    end
    function EquipWeapon(p25)
        pcall(function()
            if game.Players.LocalPlayer.Backpack:FindFirstChild(p25) then
                game.Players.LocalPlayer.Backpack:FindFirstChild(p25).Parent = game.Players.LocalPlayer.Character
            end
        end)
    end
    function Click()
        game:GetService('VirtualUser'):CaptureController()
        game:GetService('VirtualUser'):Button1Down(Vector2.new(0, 1, 0, 1))
    end

    spawn(function()
        while game:GetService('RunService').Stepped:wait() do
            pcall(function()
                local _Character = game.Players.LocalPlayer.Character
                local v27, v28, v29 = pairs(_Character:GetChildren())

                while true do
                    local v30

                    v29, v30 = v27(v28, v29)

                    if v29 == nil then
                        break
                    end
                    if v30:IsA('BasePart') then
                        v30.CanCollide = false
                    end
                end
            end)
        end
    end)

    local u31

    if getgenv().Setting.Another.FPSBoots then
        local v32 = game
        local _Workspace = v32.Workspace
        local _Lighting = v32.Lighting
        local _Terrain = _Workspace.Terrain

        _Terrain.WaterWaveSize = 0
        _Terrain.WaterWaveSpeed = 0
        _Terrain.WaterReflectance = 0
        _Terrain.WaterTransparency = 0
        _Lighting.GlobalShadows = false
        _Lighting.FogEnd = 9000000000
        _Lighting.Brightness = 0
        settings().Rendering.QualityLevel = 'Level01'

        local v36, v37, v38 = pairs(v32:GetDescendants())

        u31 = _LocalPlayer

        local v39 = false

        while true do
            local v40

            v38, v40 = v36(v37, v38)

            if v38 == nil then
                break
            end
            if v40:IsA('Part') or (v40:IsA('Union') or (v40:IsA('CornerWedgePart') or v40:IsA('TrussPart'))) then
                v40.Material = 'Plastic'
                v40.Reflectance = 0
            elseif v40:IsA('Decal') or v40:IsA('Texture') and v39 then
                v40.Transparency = 1
            elseif v40:IsA('ParticleEmitter') or v40:IsA('Trail') then
                v40.Lifetime = NumberRange.new(0)
            elseif v40:IsA('Explosion') then
                v40.BlastPressure = 1
                v40.BlastRadius = 1
            elseif v40:IsA('Fire') or (v40:IsA('SpotLight') or (v40:IsA('Smoke') or v40:IsA('Sparkles'))) then
                v40.Enabled = false
            elseif v40:IsA('MeshPart') then
                v40.Material = 'Plastic'
                v40.Reflectance = 0
                v40.TextureID = 1.0385902758728955e16
            end
        end

        local v41, v42, v43 = pairs(_Lighting:GetChildren())

        while true do
            local v44

            v43, v44 = v41(v42, v43)

            if v43 == nil then
                break
            end
            if v44:IsA('BlurEffect') or (v44:IsA('SunRaysEffect') or (v44:IsA('ColorCorrectionEffect') or (v44:IsA('BloomEffect') or v44:IsA('DepthOfFieldEffect')))) then
                v44.Enabled = false
            end
        end
    else
        u31 = _LocalPlayer
    end

    function ObjectRemvoe()
        local v45, v46, v47 = pairs(workspace:GetDescendants())

        while true do
            local v48

            v47, v48 = v45(v46, v47)

            if v47 == nil then
                break
            end
            if string.find(v48.Name, 'Tree') or string.find(v48.Name, 'House') then
                v48:Destroy()
            end
        end
    end
    function InvisibleObject()
        local v49, v50, v51 = pairs(game:GetService('Workspace'):GetDescendants())

        while true do
            local v52

            v51, v52 = v49(v50, v51)

            if v51 == nil then
                break
            end
            if (v52:IsA('Part') or (v52:IsA('MeshPart') or v52:IsA('BasePart'))) and v52.Transparency then
                v52.Transparency = 1
            end
        end

        spawn(function()
            pcall(function()
                game.ReplicatedStorage.Effect.Container.Death:Destroy()
                game.ReplicatedStorage.Effect.Container.Respawn:Destroy()
                game.ReplicatedStorage.Effect.Container.Hit:Destroy()
            end)
        end)
        ObjectRemvoe()
        InvisibleObject()
    end

    if getgenv().Setting.Another.WhiteScreen then
        game.RunService:Set3dRenderingEnabled(false)
    end

    function hasValue(p53, p54)
        local v55, v56, v57 = ipairs(p53)

        while true do
            local v58

            v57, v58 = v55(v56, v57)

            if v57 == nil then
                break
            end
            if v58 == p54 then
                return true
            end
        end

        return false
    end

    if getgenv().Setting.Click.FastClick then
        require(game.ReplicatedStorage.Util.CameraShaker):Stop()

        fastattack = true
        CombatFrameworkR = require(game:GetService('Players').LocalPlayer.PlayerScripts.CombatFramework)
        y = debug.getupvalues(CombatFrameworkR)[2]

        spawn(function()
            game:GetService('RunService').RenderStepped:Connect(function()
                if fastattack and typeof(y) == 'table' then
                    pcall(function()
                        y.activeController.timeToNextAttack = 0
                        y.activeController.hitboxMagnitude = 60
                        y.activeController.active = false
                        y.activeController.timeToNextBlock = 0
                        y.activeController.focusStart = 1655503339.0980349
                        y.activeController.increment = 1
                        y.activeController.blocking = false
                        y.activeController.attacking = false
                        y.activeController.humanoid.AutoRotate = true
                    end)
                end
            end)
        end)
        spawn(function()
            game:GetService('RunService').RenderStepped:Connect(function()
                if fastattack == true and game.Players.LocalPlayer.Character:FindFirstChild('Stun') then
                    game.Players.LocalPlayer.Character.Stun.Value = 0
                    game.Players.LocalPlayer.Character.Busy.Value = false
                end
            end)
        end)
    else
        CombatFrameworkR = require(game:GetService('Players').LocalPlayer.PlayerScripts.CombatFramework)
        y = debug.getupvalues(CombatFrameworkR)[2]

        spawn(function()
            game:GetService('RunService').RenderStepped:Connect(function()
                if typeof(y) == 'table' then
                    pcall(function()
                        y.activeController.hitboxMagnitude = 60
                        y.activeController.active = false
                        y.activeController.timeToNextBlock = 0
                        y.activeController.focusStart = 1655503339.0980349
                        y.activeController.increment = 1
                        y.activeController.blocking = false
                        y.activeController.attacking = false
                        y.activeController.humanoid.AutoRotate = true
                    end)
                end
            end)
        end)
    end

    local _ = 25
    local _ = 30
    local _ = 0
    local u59 = 5

    spawn(function()
        while task.wait() do
            if hopserver then
                stopbypass = true
                starthop = true
            end
        end
    end)
    spawn(function()
        while task.wait() do
            if starthop and getgenv().targ == nil then
                repeat
                    task.wait()
                    to(u31.Character.HumanoidRootPart.CFrame * CFrame.new(0, math.random(500, 10000), 0))
                until game:GetService('Players').LocalPlayer.PlayerGui.Main.InCombat.Visible and not string.find(string.lower(game:GetService('Players').LocalPlayer.PlayerGui.Main.InCombat.Text), 'risk') or not game:GetService('Players').LocalPlayer.PlayerGui.Main.InCombat.Visible

                to(CFrame.new(0, 10000, 0))
                HopServer()
                to(u31.Character.HumanoidRootPart.CFrame * CFrame.new(0, math.random(500, 10000), 0))
            end
        end
    end)

    function HopServer(p60)
        pcall(function()
            if not p60 then
                p60 = 10
            end

            ticklon = tick()

            repeat
                task.wait()
            until tick() - ticklon >= 1

            local function v67()
                for v61 = 1, math.huge do
                    if ChooseRegion == nil or ChooseRegion == '' then
                        ChooseRegion = 'Singapore'
                    else
                        game:GetService('Players').LocalPlayer.PlayerGui.ServerBrowser.Frame.Filters.SearchRegion.TextBox.Text = ChooseRegion
                    end

                    local v62 = game:GetService('ReplicatedStorage').__ServerBrowser:InvokeServer(v61)
                    local v63, v64, v65 = pairs(v62)

                    while true do
                        local v66

                        v65, v66 = v63(v64, v65)

                        if v65 == nil then
                            break
                        end
                        if v65 ~= game.JobId and v66.Count < p60 then
                            game:GetService('ReplicatedStorage').__ServerBrowser:InvokeServer('teleport', v65)
                        end
                    end
                end

                return false
            end

            if not getgenv().Loaded then
                local v68, v69, v70 = pairs(game.CoreGui.RobloxPromptGui.promptOverlay:GetChildren())

                local function v72(p71)
                    if p71.Name == 'ErrorPrompt' then
                        if p71.Visible and p71.TitleFrame.ErrorTitle.Text == 'Teleport Failed' then
                            HopServer()

                            p71.Visible = false
                        end

                        p71:GetPropertyChangedSignal('Visible'):Connect(function()
                            if p71.Visible and p71.TitleFrame.ErrorTitle.Text == 'Teleport Failed' then
                                HopServer()

                                p71.Visible = false
                            end
                        end)
                    end
                end

                while true do
                    local v73

                    v70, v73 = v68(v69, v70)

                    if v70 == nil then
                        break
                    end

                    v72(v73)
                end

                game.CoreGui.RobloxPromptGui.promptOverlay.ChildAdded:Connect(v72)

                getgenv().Loaded = true
            end

            while not v67() do
                wait()
            end
        end)
    end
    function SkipPlayer()
        getgenv().killed = getgenv().targ

        table.insert(getgenv().checked, getgenv().targ)

        getgenv().targ = nil

        target()
    end
    function target()
        pcall(function()
            d = math.huge
            _Players = nil
            getgenv().targ = nil

            local v74, v75, v76 = pairs(game.Players:GetPlayers())

            while true do
                local v77

                v76, v77 = v74(v75, v76)

                if v76 == nil then
                    break
                end
                if v77.Team ~= nil and (tostring(u31.Team) == 'Pirates' or tostring(v77.Team) == 'Pirates' and tostring(u31.Team) ~= 'Pirates') and (v77 and v77:FindFirstChild('Data') and (getgenv().Setting.Skip.Fruit and hasValue(getgenv().Setting.Skip.FruitList, v77.Data.DevilFruit.Value) == false or not getgenv().Setting.Skip.Fruit)) and (v77 ~= u31 and v77 ~= getgenv().targ) and ((v77.Character:FindFirstChild('HumanoidRootPart').CFrame.Position - game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart').CFrame.Position).Magnitude < d and (hasValue(getgenv().checked, v77) == false and (v77.Character.HumanoidRootPart.CFrame.Y <= 12000 and (tonumber(game.Players.LocalPlayer.Data.Level.Value) - 250 < v77.Data.Level.Value and (v77.leaderstats['Bounty/Honor'].Value >= getgenv().Setting.Hunt.Min and (v77.leaderstats['Bounty/Honor'].Value <= getgenv().Setting.Hunt.Max and not hopserver)))))) and (getgenv().Setting.Skip.V4 and not v77.Character:FindFirstChild('RaceTransformed') or not getgenv().Setting.Skip.V4) then
                    _Players = v77
                    d = (v77.Character.HumanoidRootPart.CFrame.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.Position).Magnitude

                    if getgenv().Setting.Chat.Enabled then
                        game:GetService('ReplicatedStorage'):WaitForChild('DefaultChatSystemChatEvents'):FindFirstChild('SayMessageRequest'):FireServer(getgenv().Setting.Chat.List[math.random(0, #getgenv().Setting.Chat.List)], 'All')
                    end
                end
            end

            if _Players == nil then
                hopserver = true
            end

            getgenv().targ = _Players
        end)
    end

    spawn(function()
        while wait() do
            pcall(function()
                if (getgenv().targ.Character.HumanoidRootPart.CFrame.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.Position).Magnitude < 40 then
                    Ken()
                end
            end)
        end
    end)

    gunmethod = getgenv().Setting.Gun.GunMode

    spawn(function()
        while task.wait() do
            pcall(function()
                if getgenv().targ.Character:FindFirstChild('HumanoidRootPart') and (game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') and (getgenv().targ.Character:WaitForChild('HumanoidRootPart').CFrame.Position - game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart').CFrame.Position).Magnitude < 40) then
                    if gunmethod then
                        EquipWeapon('Melee')
                        EquipWeapon('Gun')
                    else
                        if getgenv().Setting.Melee.Enable then
                            getgenv().weapon = 'Melee'

                            wait(getgenv().Setting.Melee.Delay)
                        end
                        if getgenv().Setting.Fruit.Enable then
                            getgenv().weapon = 'Blox Fruit'

                            wait(getgenv().Setting.Fruit.Delay)
                        end
                        if getgenv().Setting.Sword.Enable then
                            getgenv().weapon = 'Sword'

                            wait(getgenv().Setting.Sword.Delay)
                        end
                        if getgenv().Setting.Gun.Enable then
                            getgenv().weapon = 'Gun'

                            wait(getgenv().Setting.Gun.Delay)
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        while task.wait() do
            pcall(function()
                if game:GetService('Players').LocalPlayer.PlayerGui.Main.PvpDisabled.Visible == true then
                    game:GetService('ReplicatedStorage').Remotes.CommF_:InvokeServer('EnablePvp')
                end
                if getgenv().targ ~= nil and (getgenv().targ.Character and (getgenv().targ.Character.HumanoidRootPart.CFrame.Position - game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.Position).Magnitude < 50) then
                    buso()

                    if getgenv().Setting.Another.V3 and (getgenv().Setting.Another.CustomHealth and u31.Character.Humanoid.Health <= getgenv().Setting.Another.Health) then
                        l = 0.1

                        down('T')
                    end
                    if getgenv().Setting.Another.V4 then
                        l = 0.1

                        down('Y')
                    end
                end
            end)
        end
    end)
    spawn(function()
        while task.wait() do
            if getgenv().targ == nil or not (getgenv().targ and getgenv().targ.Character) then
                target()
            end
            if getgenv().targ == nil then
                hopserver = true
            end

            pcall(function()
                if getgenv().targ.Character:FindFirstChild('HumanoidRootPart') and (game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') and (getgenv().targ.Character:WaitForChild('HumanoidRootPart').CFrame.Position - game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart').CFrame.Position).Magnitude < 40) then
                    spawn(function()
                        if gunmethod then
                            if getgenv().Setting.Melee.Enable then
                                if getgenv().Setting.Melee.Z.Enable then
                                    l = getgenv().Setting.Melee.Z.HoldTime

                                    down('Z')
                                elseif getgenv().Setting.Melee.X.Enable then
                                    l = getgenv().Setting.Melee.X.HoldTime

                                    down('X')
                                elseif getgenv().Setting.Melee.C.Enable then
                                    l = getgenv().Setting.Melee.C.HoldTime

                                    down('C')
                                elseif getgenv().Setting.Melee.V.Enable then
                                    l = getgenv().Setting.Melee.V.HoldTime

                                    down('V')
                                end
                            end

                            Click()
                        else
                            EquipWeapon('Summon Sea Beast')
                            equip(getgenv().weapon)

                            local v78, v79, v80 = pairs(game.Players.LocalPlayer.Character:GetChildren())

                            while true do
                                local v81

                                v80, v81 = v78(v79, v80)

                                if v80 == nil then
                                    break
                                end
                                if v81:IsA('Tool') and v81.ToolTip == 'Melee' then
                                    if getgenv().Setting.Melee.Enable then
                                        if game.Players.LocalPlayer.PlayerGui.Main.Skills[v81.Name]:FindFirstChild('Z').Cooldown.AbsoluteSize.X > 0 or not getgenv().Setting.Melee.Z.Enable then
                                            if game.Players.LocalPlayer.PlayerGui.Main.Skills[v81.Name]:FindFirstChild('X').Cooldown.AbsoluteSize.X > 0 or not getgenv().Setting.Melee.X.Enable then
                                                if game.Players.LocalPlayer.PlayerGui.Main.Skills[v81.Name]:FindFirstChild('C').Cooldown.AbsoluteSize.X > 0 or not getgenv().Setting.Melee.C.Enable then
                                                    if getgenv().Setting.Melee.V.Enable then
                                                        if game.Players.LocalPlayer.PlayerGui.Main.Skills[v81.Name]:FindFirstChild('V').Cooldown.AbsoluteSize.X <= 0 then
                                                            l = getgenv().Setting.Melee.V.HoldTime

                                                            down('V')
                                                        end
                                                    else
                                                        Click()
                                                    end
                                                else
                                                    l = getgenv().Setting.Melee.C.HoldTime

                                                    down('C')
                                                end
                                            else
                                                l = getgenv().Setting.Melee.X.HoldTime

                                                down('X')
                                            end
                                        else
                                            l = getgenv().Setting.Melee.Z.HoldTime

                                            down('Z')
                                        end
                                    end
                                elseif v81:IsA('Tool') and v81.ToolTip == 'Gun' then
                                    if getgenv().Setting.Gun.Enable then
                                        if game.Players.LocalPlayer.PlayerGui.Main.Skills[v81.Name]:FindFirstChild('Z').Cooldown.AbsoluteSize.X > 0 or not getgenv().Setting.Gun.Z.Enable then
                                            if game.Players.LocalPlayer.PlayerGui.Main.Skills[v81.Name]:FindFirstChild('X').Cooldown.AbsoluteSize.X > 0 or not getgenv().Setting.Gun.X.Enable then
                                                Click()
                                            else
                                                l = getgenv().Setting.Gun.X.HoldTime

                                                down('X')
                                            end
                                        else
                                            l = getgenv().Setting.Gun.Z.HoldTime

                                            down('Z')
                                        end
                                    end
                                elseif v81:IsA('Tool') and v81.ToolTip == 'Sword' then
                                    if getgenv().Setting.Sword.Enable then
                                        if game.Players.LocalPlayer.PlayerGui.Main.Skills[v81.Name]:FindFirstChild('Z').Cooldown.AbsoluteSize.X > 0 or not getgenv().Setting.Sword.Z.Enable then
                                            if game.Players.LocalPlayer.PlayerGui.Main.Skills[v81.Name]:FindFirstChild('X').Cooldown.AbsoluteSize.X > 0 or not getgenv().Setting.Sword.X.Enable then
                                                Click()
                                            else
                                                l = getgenv().Setting.Sword.X.HoldTime

                                                down('X')
                                            end
                                        else
                                            l = getgenv().Setting.Sword.Z.HoldTime

                                            down('Z')
                                        end
                                    end
                                elseif v81:IsA('Tool') and (v81.ToolTip == 'Blox Fruit' and getgenv().Setting.Fruit.Enable) then
                                    if game.Players.LocalPlayer.PlayerGui.Main.Skills[v81.Name]:FindFirstChild('Z').Cooldown.AbsoluteSize.X > 0 or not getgenv().Setting.Fruit.Z.Enable then
                                        if game.Players.LocalPlayer.PlayerGui.Main.Skills[v81.Name]:FindFirstChild('X').Cooldown.AbsoluteSize.X > 0 or not getgenv().Setting.Fruit.X.Enable then
                                            if game.Players.LocalPlayer.PlayerGui.Main.Skills[v81.Name]:FindFirstChild('C').Cooldown.AbsoluteSize.X > 0 or not getgenv().Setting.Fruit.C.Enable then
                                                if game.Players.LocalPlayer.PlayerGui.Main.Skills[v81.Name]:FindFirstChild('V').Cooldown.AbsoluteSize.X > 0 or not getgenv().Setting.Fruit.V.Enable then
                                                    if getgenv().Setting.Fruit.F.Enable then
                                                        if game.Players.LocalPlayer.PlayerGui.Main.Skills[v81.Name]:FindFirstChild('F').Cooldown.AbsoluteSize.X <= 0 then
                                                            l = getgenv().Setting.Fruit.F.HoldTime

                                                            down('F')
                                                        end
                                                    else
                                                        Click()
                                                    end
                                                else
                                                    l = getgenv().Setting.Fruit.V.HoldTime

                                                    down('V')
                                                end
                                            else
                                                l = getgenv().Setting.Fruit.C.HoldTime

                                                down('C')
                                            end
                                        else
                                            l = getgenv().Setting.Fruit.X.HoldTime

                                            down('X')
                                        end
                                    else
                                        l = getgenv().Setting.Fruit.Z.HoldTime

                                        down('Z')
                                    end
                                end
                            end
                        end

                        local v82, v83, v84 = pairs(game.Players.LocalPlayer.PlayerGui.Notifications:GetChildren())

                        while true do
                            local v85

                            v84, v85 = v82(v83, v84)

                            if v84 == nil then
                                break
                            end

                            v85:GetChildren()

                            if v85:IsA('TextLabel') and (string.find(string.lower(v85.Text), 'player') or string.find(string.lower(v85.Text), 'ng\u{1b0}\u{1edd}i ch\u{1a1}i')) then
                                SkipPlayer()
                                v85:Destroy()
                            end
                        end
                    end)
                end
            end)
        end
    end)

    local u86 = nil
    local u87 = nil
    local u88 = 5

    spawn(function()
        while task.wait(0.05) do
            if getgenv().targ == nil then
                target()
            end
            if getgenv().targ == nil then
                hopserver = true
            end

            pcall(function()
                if getgenv().targ.Character:FindFirstChild('HumanoidRootPart') and game.Players.LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                    if game.Players.LocalPlayer.Character:FindFirstChild('Humanoid').Health <= getgenv().Setting.SafeHealth.Health then
                        safehealth = true

                        to(getgenv().targ.Character.HumanoidRootPart.CFrame * CFrame.new(0, math.random(5000, 100000), 0))
                    else
                        pcall(function()
                            if game:GetService('Workspace')._WorldOrigin.Locations:FindFirstChild('Island 1') and getgenv().targ:DistanceFromCharacter(game:GetService('Workspace')._WorldOrigin.Locations:FindFirstChild('Island 1').Position) < 10000 then
                                print('Raid')
                                SkipPlayer()
                            elseif (getgenv().targ.Character:WaitForChild('HumanoidRootPart').CFrame.Position - game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart').CFrame.Position).Magnitude >= 40 then
                                if getgenv().targ.Character.Humanoid.Health <= 0 then
                                    print('Player Died')
                                    SkipPlayer()
                                else
                                    to(getgenv().targ.Character.HumanoidRootPart.CFrame * CFrame.new(0, 10, 0))
                                end
                            else
                                if game:GetService('Players').LocalPlayer.PlayerGui.Main.SafeZone.Visible == true then
                                    print('Safe Zone')
                                    SkipPlayer()
                                end
                                if getgenv().targ.Character.Humanoid.Health <= 0 then
                                    print('Player Died')
                                    SkipPlayer()
                                else
                                    if getgenv().Setting.Click.AlwaysClick then
                                        Click()
                                    end
                                    if helloae then
                                        nguvl = CFrame.new(getgenv().targ.Character.HumanoidRootPart.Position + getgenv().targ.Character.HumanoidRootPart.CFrame.LookVector * u88, getgenv().targ.Character.HumanoidRootPart.Position) * CFrame.new(0, u59, 0)

                                        to(nguvl * CFrame.new(getgenv().targ.Character.HumanoidRootPart.Position.Unit))
                                    else
                                        nguvl = CFrame.new(getgenv().targ.Character.HumanoidRootPart.Position + getgenv().targ.Character.HumanoidRootPart.CFrame.LookVector * 5, getgenv().targ.Character.HumanoidRootPart.Position) * CFrame.new(0, 5, 0)

                                        to(nguvl)
                                    end
                                end
                            end
                        end)

                        u86 = getgenv().targ.Character.HumanoidRootPart.Position

                        if u86 == u87 then
                            u59 = 5

                            if getgenv().Setting.Gun.Enable and getgenv().Setting.Gun.GunMode then
                                u88 = 3
                            else
                                u88 = 5
                            end
                        else
                            u59 = 0
                            u87 = u86

                            if getgenv().Setting.Gun.Enable and getgenv().Setting.Gun.GunMode then
                                u88 = 14
                            else
                                u88 = 15
                            end
                        end
                        if getgenv().targ.Character.HumanoidRootPart.CFrame.Y < 10 then
                            helloae = false
                        else
                            helloae = true
                        end
                    end
                end
            end)
        end
    end)
    spawn(function()
        while task.wait() do
            if getgenv().targ == nil or (getgenv().targ.Character:WaitForChild('HumanoidRootPart').CFrame.Position - game.Players.LocalPlayer.Character:WaitForChild('HumanoidRootPart').CFrame.Position).Magnitude >= 40 then
                aim = false
            else
                aim = true

                if getgenv().Setting.Gun.Enable and getgenv().Setting.Gun.GunMode then
                    CFrameHunt = CFrame.new(getgenv().targ.Character.HumanoidRootPart.Position + getgenv().targ.Character.HumanoidRootPart.CFrame.LookVector * 2, getgenv().targ.Character.HumanoidRootPart.Position)
                else
                    CFrameHunt = CFrame.new(getgenv().targ.Character.HumanoidRootPart.Position + getgenv().targ.Character.HumanoidRootPart.CFrame.LookVector * 5, getgenv().targ.Character.HumanoidRootPart.Position)
                end
            end
        end
    end)
    spawn(function()
        local v89 = getrawmetatable(game)
        local ___namecall = v89.__namecall

        setreadonly(v89, false)

        v89.__namecall = newcclosure(function(...)
            local v91 = getnamecallmethod()
            local v92 = {...}

            if tostring(v91) ~= 'FireServer' or (tostring(v92[1]) ~= 'RemoteEvent' or (tostring(v92[2]) == 'true' or (tostring(v92[2]) == 'false' or not aim))) then
                return ___namecall(...)
            end

            v92[2] = CFrameHunt.Position

            return ___namecall(unpack(v92))
        end)
    end)
    u31:GetMouse().Button1Down:Connect(function()
        pcall(function()
            if getgenv().targ ~= nil and aim then
                local v93 = {
                    CFrameHunt.Position,
                    getgenv().targ.Character.HumanoidRootPart,
                }

                game:GetService('Players').LocalPlayer.Character[game.Players.LocalPlayer.Character:FindFirstChildOfClass('Tool').Name].RemoteFunctionShoot:InvokeServer(unpack(v93))
            end
        end)
    end)
    spawn(function()
        while task.wait() do
            if getgenv().Setting.Another.LockCamera then
                local _targ = getgenv().targ

                if _targ ~= nil then
                    local _Character2 = _targ.Character
                    local _CurrentCamera = game.Workspace.CurrentCamera

                    if _Character2 then
                        local _Position = _Character2.HumanoidRootPart.Position
                        local _Position2 = _CurrentCamera.CFrame.Position

                        _CurrentCamera.CFrame = CFrame.new(_Position2, _Position)
                    end
                end
            end
        end
    end)
    game:GetService('CoreGui').RobloxPromptGui.promptOverlay.ChildAdded:Connect(function(p99)
        if not hopserver and (p99.Name == 'ErrorPrompt' and p99:FindFirstChild('MessageArea')) and p99.MessageArea:FindFirstChild('ErrorFrame') then
            print('Infinite Auto Bounty | Rejoin!')
            game:GetService('TeleportService'):Teleport(game.PlaceId)
        end
    end)

    Urlsent = getgenv().Setting.Webhook.Url

    function wSend(p100)
        spawn(function()
            local v101 = game:GetService('HttpService'):JSONEncode(p100)

            Send = http_request or request or (HttpPost or syn.request)

            Send({
                Url = Urlsent,
                Body = v101,
                Method = 'POST',
                Headers = {
                    ['content-type'] = 'application/json',
                },
            })
        end)
    end
    function wEarn(p102, p103, p104)
        if getgenv().Setting.Webhook.Enabled and getgenv().killed ~= nil then
            local v105 = {
                content = '',
            }
            local v106 = {}
            local v107 = {
                title = '**Infinite Hub  | Auto Bounty**',
                color = 0,
                fields = {
                    {
                        name = 'Account: ',
                        value = '||' .. game.Players.LocalPlayer.Name .. '||',
                        inline = false,
                    },
                    {
                        name = 'Target: ',
                        value = '```' .. p102.Name .. '```',
                        inline = false,
                    },
                    {
                        name = 'Server Bounty Count: ',
                        value = '```Earned: ' .. p103 .. '```',
                        inline = false,
                    },
                    {
                        name = 'Account Total: ',
                        value = '```Earned: ' .. p104 .. '```',
                        inline = false,
                    },
                    {
                        name = 'Current Bounty: ',
                        value = '```' .. math.round(game.Players.LocalPlayer.leaderstats['Bounty/Honor'].Value / 1000000 * 100) / 100 .. 'M```',
                        inline = false,
                    },
                },
                thumbnail = {
                    url = 'https://cdn.discordapp.com/attachments/1211171037253734442/1232331591745798154/Infinitehub.png?ex=662911bb&is=6627c03b&hm=ef332e35847802b926f1e46f673311a33ffe031b58947e4aca08ded103a82d29&',
                },
                footer = {
                    text = 'Infinite Hub- .gg/baokhanh',
                },
                timestamp = os.date('!%Y-%m-%dT%H:%M:%SZ'),
            }

            __set_list(v106, 1, {v107})

            v105.embeds = v106

            wSend(v105)
        end
    end

    local u108 = 'Infinite Hub Auto Bounty'
    local u109 = u108 .. '/Settings.json'

    function saveSettings()
        local v110 = game:GetService('HttpService'):JSONEncode(_G)

        if isfolder(u108) then
            if isfile(u109) then
                writefile(u109, v110)
            else
                writefile(u109, v110)
            end
        else
            makefolder(u108)
        end
    end
    function loadSettings()
        local _HttpService = game:GetService('HttpService')

        if isfolder(u108) and isfile(u109) then
            _G = _HttpService:JSONDecode(readfile(u109))
        end
    end

    InfiniteScreen = Instance.new('ScreenGui')
    DropShadowHolder = Instance.new('Frame')
    DropShadow = Instance.new('ImageLabel')
    Main = Instance.new('Frame')
    UICorner = Instance.new('UICorner')
    Layers = Instance.new('Frame')
    UICorner1 = Instance.new('UICorner')
    RealLayer = Instance.new('Frame')
    UIListLayout = Instance.new('UIListLayout')
    EarnedFrame = Instance.new('Frame')
    UICorner2 = Instance.new('UICorner')
    EarnedText = Instance.new('TextLabel')
    EarnedNumber = Instance.new('TextLabel')
    TimeEslapedFrame = Instance.new('Frame')
    UICorner3 = Instance.new('UICorner')
    EslapedText = Instance.new('TextLabel')
    EslapedNumber = Instance.new('TextLabel')
    TotalEarnedFrame = Instance.new('Frame')
    UICorner4 = Instance.new('UICorner')
    TotalEarnedText = Instance.new('TextLabel')
    TotalEarnedNumber = Instance.new('TextLabel')
    CurrentBountyFrame = Instance.new('Frame')
    UICorner5 = Instance.new('UICorner')
    CurrentBountyText = Instance.new('TextLabel')
    CurrentBountyNumber = Instance.new('TextLabel')
    SkipDisFrame = Instance.new('Frame')
    UICorner6 = Instance.new('UICorner')
    SkipFrame = Instance.new('Frame')
    UICorner7 = Instance.new('UICorner')
    SkipButton = Instance.new('TextButton')
    DisFrame = Instance.new('Frame')
    UICorner8 = Instance.new('UICorner')
    DisButton = Instance.new('TextButton')
    Top = Instance.new('Frame')
    UICorner9 = Instance.new('UICorner')
    ImageHub = Instance.new('ImageLabel')
    Ver = Instance.new('TextLabel')
    NameHub = Instance.new('TextLabel')
    InfiniteScreen.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    InfiniteScreen.Name = 'InfiniteScreen'
    InfiniteScreen.Parent = game:GetService('CoreGui')
    DropShadowHolder.AnchorPoint = Vector2.new(0.5, 0.5)
    DropShadowHolder.BackgroundTransparency = 1
    DropShadowHolder.BorderSizePixel = 0
    DropShadowHolder.Position = UDim2.new(0.5, 0, 0.5, 0)
    DropShadowHolder.Size = UDim2.new(0, 336, 0, 258)
    DropShadowHolder.ZIndex = 0
    DropShadowHolder.Name = 'DropShadowHolder'
    DropShadowHolder.Parent = InfiniteScreen
    DropShadow.Image = 'rbxassetid://791987067'
    DropShadow.ImageColor3 = Color3.fromRGB(131.00000739097595, 181.0000044107437, 255)
    DropShadow.ImageTransparency = 0.5
    DropShadow.ScaleType = Enum.ScaleType.Slice
    DropShadow.SliceCenter = Rect.new(49, 49, 450, 450)
    DropShadow.AnchorPoint = Vector2.new(0.5, 0.5)
    DropShadow.BackgroundTransparency = 1
    DropShadow.BorderSizePixel = 0
    DropShadow.Position = UDim2.new(0.5, 0, 0.5, 0)
    DropShadow.Size = UDim2.new(1, 47, 1, 47)
    DropShadow.ZIndex = 0
    DropShadow.Name = 'DropShadow'
    DropShadow.Parent = DropShadowHolder
    Main.AnchorPoint = Vector2.new(0.5, 0.5)
    Main.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    Main.BackgroundTransparency = 0.10000000149011612
    Main.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Main.BorderSizePixel = 0
    Main.Position = UDim2.new(0.5, 0, 0.5, 0)
    Main.Size = UDim2.new(0, 336, 0, 258)
    Main.Name = 'Main'
    Main.Parent = DropShadow
    UICorner.CornerRadius = UDim.new(0, 2)
    UICorner.Parent = Main
    Layers.AnchorPoint = Vector2.new(0.5, 0.5)
    Layers.BackgroundColor3 = Color3.fromRGB(131.00000739097595, 181.0000044107437, 255)
    Layers.BackgroundTransparency = 0.8999999761581421
    Layers.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Layers.BorderSizePixel = 0
    Layers.Position = UDim2.new(0.499404728, 0, 0.62465781, 0)
    Layers.Size = UDim2.new(0, 324, 0, 182)
    Layers.Name = 'Layers'
    Layers.Parent = Main
    UICorner1.CornerRadius = UDim.new(0, 1)
    UICorner1.Parent = Layers
    RealLayer.AnchorPoint = Vector2.new(0.5, 0.5)
    RealLayer.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    RealLayer.BackgroundTransparency = 0.9900000095367432
    RealLayer.BorderColor3 = Color3.fromRGB(0, 0, 0)
    RealLayer.BorderSizePixel = 0
    RealLayer.Position = UDim2.new(0.500385821, 0, 0.495769292, 0)
    RealLayer.Size = UDim2.new(0, 312, 0, 169)
    RealLayer.Name = 'RealLayer'
    RealLayer.Parent = Layers
    UIListLayout.Padding = UDim.new(0, 2)
    UIListLayout.SortOrder = Enum.SortOrder.LayoutOrder
    UIListLayout.Parent = RealLayer
    EarnedFrame.AnchorPoint = Vector2.new(0.5, 0)
    EarnedFrame.BackgroundColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
    EarnedFrame.BackgroundTransparency = 0.8999999761581421
    EarnedFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    EarnedFrame.BorderSizePixel = 0
    EarnedFrame.Position = UDim2.new(0.5, 0, 0, 0)
    EarnedFrame.Size = UDim2.new(0, 312, 0, 30)
    EarnedFrame.Name = 'EarnedFrame'
    EarnedFrame.Parent = RealLayer
    UICorner2.CornerRadius = UDim.new(0, 1)
    UICorner2.Parent = EarnedFrame
    EarnedText.Font = Enum.Font.GothamBold
    EarnedText.Text = 'Earned:'
    EarnedText.TextColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
    EarnedText.TextSize = 16
    EarnedText.TextXAlignment = Enum.TextXAlignment.Left
    EarnedText.AnchorPoint = Vector2.new(0, 0.5)
    EarnedText.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    EarnedText.BackgroundTransparency = 0.9900000095367432
    EarnedText.BorderColor3 = Color3.fromRGB(0, 0, 0)
    EarnedText.BorderSizePixel = 0
    EarnedText.Position = UDim2.new(0.0204153825, 0, 0.5, 0)
    EarnedText.Size = UDim2.new(0, 94, 0, 12)
    EarnedText.Name = 'EarnedText'
    EarnedText.Parent = EarnedFrame
    EarnedNumber.Font = Enum.Font.GothamBold
    EarnedNumber.Text = '0'
    EarnedNumber.TextColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
    EarnedNumber.TextSize = 16
    EarnedNumber.TextTransparency = 0.10000000149011612
    EarnedNumber.TextXAlignment = Enum.TextXAlignment.Right
    EarnedNumber.AnchorPoint = Vector2.new(0, 0.5)
    EarnedNumber.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    EarnedNumber.BackgroundTransparency = 0.9900000095367432
    EarnedNumber.BorderColor3 = Color3.fromRGB(0, 0, 0)
    EarnedNumber.BorderSizePixel = 0
    EarnedNumber.Position = UDim2.new(0.578738093, 0, 0.5, 0)
    EarnedNumber.Size = UDim2.new(0, 123, 0, 12)
    EarnedNumber.Name = 'EarnedNumber'
    EarnedNumber.Parent = EarnedFrame
    TimeEslapedFrame.AnchorPoint = Vector2.new(0.5, 0)
    TimeEslapedFrame.BackgroundColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
    TimeEslapedFrame.BackgroundTransparency = 0.8999999761581421
    TimeEslapedFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    TimeEslapedFrame.BorderSizePixel = 0
    TimeEslapedFrame.Position = UDim2.new(0.5, 0, 0, 0)
    TimeEslapedFrame.Size = UDim2.new(0, 312, 0, 30)
    TimeEslapedFrame.Name = 'TimeEslapedFrame'
    TimeEslapedFrame.Parent = RealLayer
    UICorner3.CornerRadius = UDim.new(0, 1)
    UICorner3.Parent = TimeEslapedFrame
    EslapedText.Font = Enum.Font.GothamBold
    EslapedText.Text = 'Time Eslaped:'
    EslapedText.TextColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
    EslapedText.TextSize = 16
    EslapedText.TextXAlignment = Enum.TextXAlignment.Left
    EslapedText.AnchorPoint = Vector2.new(0, 0.5)
    EslapedText.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    EslapedText.BackgroundTransparency = 0.9900000095367432
    EslapedText.BorderColor3 = Color3.fromRGB(0, 0, 0)
    EslapedText.BorderSizePixel = 0
    EslapedText.Position = UDim2.new(0.0204153825, 0, 0.5, 0)
    EslapedText.Size = UDim2.new(0, 94, 0, 12)
    EslapedText.Name = 'EslapedText'
    EslapedText.Parent = TimeEslapedFrame
    EslapedNumber.Font = Enum.Font.GothamBold
    EslapedNumber.Text = '00:00'
    EslapedNumber.TextColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
    EslapedNumber.TextSize = 16
    EslapedNumber.TextTransparency = 0.10000000149011612
    EslapedNumber.TextXAlignment = Enum.TextXAlignment.Right
    EslapedNumber.AnchorPoint = Vector2.new(0, 0.5)
    EslapedNumber.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    EslapedNumber.BackgroundTransparency = 0.9900000095367432
    EslapedNumber.BorderColor3 = Color3.fromRGB(0, 0, 0)
    EslapedNumber.BorderSizePixel = 0
    EslapedNumber.Position = UDim2.new(0.578738093, 0, 0.5, 0)
    EslapedNumber.Size = UDim2.new(0, 123, 0, 12)
    EslapedNumber.Name = 'EslapedNumber'
    EslapedNumber.Parent = TimeEslapedFrame
    TotalEarnedFrame.AnchorPoint = Vector2.new(0.5, 0)
    TotalEarnedFrame.BackgroundColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
    TotalEarnedFrame.BackgroundTransparency = 0.8999999761581421
    TotalEarnedFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    TotalEarnedFrame.BorderSizePixel = 0
    TotalEarnedFrame.Position = UDim2.new(0.5, 0, 0, 0)
    TotalEarnedFrame.Size = UDim2.new(0, 312, 0, 30)
    TotalEarnedFrame.Name = 'TotalEarnedFrame'
    TotalEarnedFrame.Parent = RealLayer
    UICorner4.CornerRadius = UDim.new(0, 1)
    UICorner4.Parent = TotalEarnedFrame
    TotalEarnedText.Font = Enum.Font.GothamBold
    TotalEarnedText.Text = 'Total Earned:'
    TotalEarnedText.TextColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
    TotalEarnedText.TextSize = 16
    TotalEarnedText.TextXAlignment = Enum.TextXAlignment.Left
    TotalEarnedText.AnchorPoint = Vector2.new(0, 0.5)
    TotalEarnedText.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    TotalEarnedText.BackgroundTransparency = 0.9900000095367432
    TotalEarnedText.BorderColor3 = Color3.fromRGB(0, 0, 0)
    TotalEarnedText.BorderSizePixel = 0
    TotalEarnedText.Position = UDim2.new(0.0204153825, 0, 0.5, 0)
    TotalEarnedText.Size = UDim2.new(0, 94, 0, 12)
    TotalEarnedText.Name = 'TotalEarnedText'
    TotalEarnedText.Parent = TotalEarnedFrame
    TotalEarnedNumber.Font = Enum.Font.GothamBold
    TotalEarnedNumber.Text = '0'
    TotalEarnedNumber.TextColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
    TotalEarnedNumber.TextSize = 16
    TotalEarnedNumber.TextTransparency = 0.10000000149011612
    TotalEarnedNumber.TextXAlignment = Enum.TextXAlignment.Right
    TotalEarnedNumber.AnchorPoint = Vector2.new(0, 0.5)
    TotalEarnedNumber.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    TotalEarnedNumber.BackgroundTransparency = 0.9900000095367432
    TotalEarnedNumber.BorderColor3 = Color3.fromRGB(0, 0, 0)
    TotalEarnedNumber.BorderSizePixel = 0
    TotalEarnedNumber.Position = UDim2.new(0.578738093, 0, 0.5, 0)
    TotalEarnedNumber.Size = UDim2.new(0, 123, 0, 12)
    TotalEarnedNumber.Name = 'TotalEarnedNumber'
    TotalEarnedNumber.Parent = TotalEarnedFrame
    CurrentBountyFrame.AnchorPoint = Vector2.new(0.5, 0)
    CurrentBountyFrame.BackgroundColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
    CurrentBountyFrame.BackgroundTransparency = 0.8999999761581421
    CurrentBountyFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    CurrentBountyFrame.BorderSizePixel = 0
    CurrentBountyFrame.Position = UDim2.new(0.5, 0, 0, 0)
    CurrentBountyFrame.Size = UDim2.new(0, 312, 0, 30)
    CurrentBountyFrame.Name = 'CurrentBountyFrame'
    CurrentBountyFrame.Parent = RealLayer
    UICorner5.CornerRadius = UDim.new(0, 1)
    UICorner5.Parent = CurrentBountyFrame
    CurrentBountyText.Font = Enum.Font.GothamBold
    CurrentBountyText.Text = 'Current Bounty:'
    CurrentBountyText.TextColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
    CurrentBountyText.TextSize = 16
    CurrentBountyText.TextXAlignment = Enum.TextXAlignment.Left
    CurrentBountyText.AnchorPoint = Vector2.new(0, 0.5)
    CurrentBountyText.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    CurrentBountyText.BackgroundTransparency = 0.9900000095367432
    CurrentBountyText.BorderColor3 = Color3.fromRGB(0, 0, 0)
    CurrentBountyText.BorderSizePixel = 0
    CurrentBountyText.Position = UDim2.new(0.0204153825, 0, 0.5, 0)
    CurrentBountyText.Size = UDim2.new(0, 94, 0, 12)
    CurrentBountyText.Name = 'CurrentBountyText'
    CurrentBountyText.Parent = CurrentBountyFrame
    CurrentBountyNumber.Font = Enum.Font.GothamBold
    CurrentBountyNumber.Text = '0'
    CurrentBountyNumber.TextColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
    CurrentBountyNumber.TextSize = 16
    CurrentBountyNumber.TextTransparency = 0.10000000149011612
    CurrentBountyNumber.TextXAlignment = Enum.TextXAlignment.Right
    CurrentBountyNumber.AnchorPoint = Vector2.new(0, 0.5)
    CurrentBountyNumber.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    CurrentBountyNumber.BackgroundTransparency = 0.9900000095367432
    CurrentBountyNumber.BorderColor3 = Color3.fromRGB(0, 0, 0)
    CurrentBountyNumber.BorderSizePixel = 0
    CurrentBountyNumber.Position = UDim2.new(0.578738093, 0, 0.5, 0)
    CurrentBountyNumber.Size = UDim2.new(0, 123, 0, 12)
    CurrentBountyNumber.Name = 'CurrentBountyNumber'
    CurrentBountyNumber.Parent = CurrentBountyFrame
    SkipDisFrame.AnchorPoint = Vector2.new(0.5, 0)
    SkipDisFrame.BackgroundColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
    SkipDisFrame.BackgroundTransparency = 0.8999999761581421
    SkipDisFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    SkipDisFrame.BorderSizePixel = 0
    SkipDisFrame.Position = UDim2.new(0.5, 0, 0.75739646, 0)
    SkipDisFrame.Size = UDim2.new(0, 312, 0, 41)
    SkipDisFrame.Name = 'SkipDisFrame'
    SkipDisFrame.Parent = RealLayer
    UICorner6.CornerRadius = UDim.new(0, 1)
    UICorner6.Parent = SkipDisFrame
    SkipFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    SkipFrame.BackgroundColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
    SkipFrame.BackgroundTransparency = 0.8999999761581421
    SkipFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    SkipFrame.BorderSizePixel = 0
    SkipFrame.Position = UDim2.new(0.253205121, 0, 0.5, 0)
    SkipFrame.Size = UDim2.new(0, 150, 0, 32)
    SkipFrame.Name = 'SkipFrame'
    SkipFrame.Parent = SkipDisFrame
    UICorner7.CornerRadius = UDim.new(0, 1)
    UICorner7.Parent = SkipFrame
    SkipButton.Font = Enum.Font.GothamBold
    SkipButton.Text = 'Skip Player'
    SkipButton.TextColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
    SkipButton.TextSize = 16
    SkipButton.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
    SkipButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    SkipButton.BackgroundTransparency = 0.9900000095367432
    SkipButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
    SkipButton.BorderSizePixel = 0
    SkipButton.Size = UDim2.new(0, 150, 0, 32)
    SkipButton.Name = 'SkipButton'
    SkipButton.Parent = SkipFrame
    DisFrame.AnchorPoint = Vector2.new(0.5, 0.5)
    DisFrame.BackgroundColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
    DisFrame.BackgroundTransparency = 0.8999999761581421
    DisFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
    DisFrame.BorderSizePixel = 0
    DisFrame.Position = UDim2.new(0.745192289, 0, 0.5, 0)
    DisFrame.Size = UDim2.new(0, 150, 0, 32)
    DisFrame.Name = 'DisFrame'
    DisFrame.Parent = SkipDisFrame
    UICorner8.CornerRadius = UDim.new(0, 1)
    UICorner8.Parent = DisFrame
    DisButton.Font = Enum.Font.GothamBold
    DisButton.Text = 'Copy Link '
    DisButton.TextColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
    DisButton.TextSize = 16
    DisButton.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
    DisButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    DisButton.BackgroundTransparency = 0.9900000095367432
    DisButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
    DisButton.BorderSizePixel = 0
    DisButton.Size = UDim2.new(0, 150, 0, 32)
    DisButton.Name = 'DisButton'
    DisButton.Parent = DisFrame
    Top.AnchorPoint = Vector2.new(0.5, 0.5)
    Top.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    Top.BackgroundTransparency = 0.9900000095367432
    Top.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Top.BorderSizePixel = 0
    Top.Position = UDim2.new(0.500237703, 0, 0.132554695, 0)
    Top.Size = UDim2.new(0, 335, 0, 68)
    Top.Name = 'Top'
    Top.Parent = Main
    UICorner9.CornerRadius = UDim.new(0, 2)
    UICorner9.Parent = Top
    ImageHub.Image = 'rbxassetid://716334809'
    ImageHub.AnchorPoint = Vector2.new(0, 0.5)
    ImageHub.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    ImageHub.BackgroundTransparency = 0.9900000095367432
    ImageHub.BorderColor3 = Color3.fromRGB(0, 0, 0)
    ImageHub.BorderSizePixel = 0
    ImageHub.Position = UDim2.new(0.00999999978, 0, 0.550000012, 0)
    ImageHub.Size = UDim2.new(0, 65, 0, 65)
    ImageHub.Name = 'ImageHub'
    ImageHub.Parent = Top
    Ver.Font = Enum.Font.GothamBold
    Ver.Text = 'Version: Auto Bounty'
    Ver.TextColor3 = Color3.fromRGB(131.00000739097595, 181.0000044107437, 255)
    Ver.TextSize = 17
    Ver.TextTransparency = 0.10000000149011612
    Ver.TextXAlignment = Enum.TextXAlignment.Left
    Ver.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    Ver.BackgroundTransparency = 1
    Ver.BorderColor3 = Color3.fromRGB(0, 0, 0)
    Ver.BorderSizePixel = 0
    Ver.Position = UDim2.new(0.223913297, 0, 0.601351321, 0)
    Ver.Size = UDim2.new(0, 217, 0, 18)
    Ver.Name = 'Ver'
    Ver.Parent = Top
    NameHub.Font = Enum.Font.GothamBold
    NameHub.Text = 'Infinite Hub | Blox Fruits'
    NameHub.TextColor3 = Color3.fromRGB(230.00000149011612, 230.00000149011612, 230.00000149011612)
    NameHub.TextSize = 23
    NameHub.TextXAlignment = Enum.TextXAlignment.Left
    NameHub.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    NameHub.BackgroundTransparency = 1
    NameHub.BorderColor3 = Color3.fromRGB(0, 0, 0)
    NameHub.BorderSizePixel = 0
    NameHub.Position = UDim2.new(0.223913297, 0, 0.217029572, 0)
    NameHub.Size = UDim2.new(0, 246, 0, 20)
    NameHub.Name = 'NameHub'
    NameHub.Parent = Top
    _G.TotalEarn = 0
    _G.Time = 0

    loadSettings()

    Bounty = game:GetService('Players').LocalPlayer.leaderstats['Bounty/Honor'].value
    Earned = game:GetService('Players').LocalPlayer.leaderstats['Bounty/Honor'].value - Bounty
    Earned2 = game:GetService('Players').LocalPlayer.leaderstats['Bounty/Honor'].value - Bounty
    startTime = tick() - _G.Time
    OldTotalEarned = _G.TotalEarn
    TotalEarned = _G.TotalEarn

    function GetElapsedTime(p112)
        local v113 = tick() - p112
        local v114 = math.floor(v113 / 3600)
        local v115 = math.floor(v113 % 3600 / 60)
        local v116 = math.floor(v113 % 60)

        _G.Time = v113

        return string.format('%02d:%02d:%02d', v114, v115, v116)
    end

    game:GetService('UserInputService')

    local _UserInputService = game:GetService('UserInputService')

    game:GetService('VirtualInputManager')

    local _TweenService = game:GetService('TweenService')

    game:service('TweenService')
    game:GetService('RunService')
    game:GetService('Players').LocalPlayer:GetMouse()
    game:GetService('GuiService')

    function MakeDraggable(p119, p120)
        local u121 = nil
        local u122 = nil
        local u123 = nil
        local u124 = nil

        local function u129(p125)
            local v126 = p125.Position - u121
            local v127 = _TweenService
            local v128 = {
                Position = UDim2.new(u122.X.Scale, u122.X.Offset + v126.X, u122.Y.Scale, u122.Y.Offset + v126.Y),
            }

            v127:Create(p120, TweenInfo.new(0.2), v128):Play()
        end

        p119.InputBegan:Connect(function(p130)
            if p130.UserInputType == Enum.UserInputType.MouseButton1 or p130.UserInputType == Enum.UserInputType.Touch then
                u123 = true
                u121 = p130.Position
                u122 = p120.Position

                p130.Changed:Connect(function()
                    if p130.UserInputState == Enum.UserInputState.End then
                        u123 = false
                    end
                end)
            end
        end)
        p119.InputChanged:Connect(function(p131)
            if p131.UserInputType == Enum.UserInputType.MouseMovement or p131.UserInputType == Enum.UserInputType.Touch then
                u124 = p131
            end
        end)
        _UserInputService.InputChanged:Connect(function(p132)
            if p132 == u124 and u123 then
                u129(p132)
            end
        end)
    end

    MakeDraggable(DropShadowHolder, DropShadowHolder)
    DisButton.MouseButton1Down:Connect(function()
        setclipboard('https://discord.gg/baokhanh')
    end)
    SkipButton.MouseButton1Down:Connect(function()
        SkipPlayer()
    end)
    spawn(function()
        while task.wait() do
            Earned = game:GetService('Players').LocalPlayer.leaderstats['Bounty/Honor'].value - Bounty

            if Earned ~= Earned2 then
                TotalEarned = OldTotalEarned + Earned
                Earned2 = Earned

                saveSettings()
                wEarn(getgenv().killed, Earned, TotalEarned)
            end

            EarnedNumber.Text = tostring(Earned)
            TotalEarnedNumber.Text = tostring(TotalEarned)
            CurrentBountyNumber.Text = game:GetService('Players').LocalPlayer.leaderstats['Bounty/Honor'].value
            _G.TotalEarn = TotalEarned
        end
    end)
    spawn(function()
        while task.wait(1) do
            EslapedNumber.Text = GetElapsedTime(startTime)

            saveSettings()
        end
    end)

    return
end
