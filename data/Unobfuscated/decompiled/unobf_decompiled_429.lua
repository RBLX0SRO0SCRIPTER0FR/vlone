
function execute()
    game:GetService('StarterGui'):SetCore('ChatMakeSystemMessage', {
        Text = '\u{fffd}\u{fffd}\u{5f61} Made by friedpotatomatoe \u{5f61}\u{2605}. \n\n Just find me on Discord, I can make you your own private moveset for some $',
        Color = Color3.fromRGB(0, 255, 127),
        Font = Enum.Font.GothamBlack,
        FontSize = Enum.FontSize.Size48,
    })

    Players = game:GetService('Players')
    LocalPlayer = Players.LocalPlayer
    Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    Backpack = LocalPlayer:WaitForChild('Backpack')

    function ChangePos(p1, p2)
        p1.CFrame = p1.CFrame - p1.CFrame.Position + Vector3.new(p2.X, p2.Y, p2.Z)
    end
    function taskproperty(p3, p4, p5)
        if p3 and (typeof(p3) == 'Instance' and p3[p4] ~= nil) then
            p3[p4] = p5
        end

        return p3
    end
    function GetClosestPlayer()
        local _huge = math.huge
        local v7 = next
        local v8, v9 = game.Workspace.Live:GetChildren()
        local v10 = nil

        while true do
            local v11

            v9, v11 = v7(v8, v9)

            if v9 == nil then
                break
            end
            if v11.Name ~= LocalPlayer.Name and (v11:FindFirstChild('HumanoidRootPart') ~= nil and (v11:FindFirstChild('Humanoid') ~= nil and v11:FindFirstChild('Humanoid').Health > 0)) then
                local _magnitude = (v11.HumanoidRootPart.Position - LocalPlayer.Character.HumanoidRootPart.Position).magnitude

                if _magnitude < _huge then
                    v10 = v11
                    _huge = _magnitude
                end
            end
        end

        return v10
    end
    function FreezeCam(p13)
        local v14 = CFrame.new(p13.X, p13.Y, p13.Z)
        local _Part = Instance.new('Part')

        _Part.Parent = workspace
        _Part.CFrame = v14 or Character.Head.CFrame
        game.Workspace.CurrentCamera.CameraSubject = _Part

        _Part:destroy()
    end
    function UnfreezeCam()
        game.Workspace.CurrentCamera.CameraSubject = Character.Humanoid
    end
    function Collusion(p16, p17)
        if p16:IsA('Basepart') then
            if p16:GetAttribute('OldCollusion') ~= nil then
                p16:SetAttribute('OldCollusion', p16.CanCollide)
            end

            p16.CanCollide = false
        end

        local v18, v19, v20 = pairs(p16:GetDescendants())

        while true do
            local v21

            v20, v21 = v18(v19, v20)

            if v20 == nil then
                break
            end
            if v21:IsA('Basepart') then
                if v21:GetAttribute('OldCollusion') ~= nil then
                    v21:SetAttribute('OldCollusion', v21.CanCollide)
                end

                v21.CanCollide = p17
            end
        end

        return p16
    end
    function UndoCollusion(p22)
        if p22:IsA('Basepart') and p22:GetAttribute('OldCollusion') ~= nil then
            p22.CanCollide = p22:GetAttribute('OldCollusion')

            p22:SetAttribute('OldCollusion', nil)
        end

        local v23, v24, v25 = pairs(p22:GetDescendants())

        while true do
            local v26

            v25, v26 = v23(v24, v25)

            if v25 == nil then
                break
            end
            if v26:IsA('Basepart') and v26:GetAttribute('OldCollusion') ~= nil then
                v26.CanCollide = p22:GetAttribute('OldCollusion')

                v26:SetAttribute('OldCollusion', nil)
            end
        end

        return p22
    end
    function PlayAnimation(p27, p28, p29, p30)
        local u31 = p30 or false
        local _Animation = Instance.new('Animation')

        _Animation.AnimationId = p27

        local u33 = Character.Humanoid.Animator:LoadAnimation(_Animation)

        u33:Play()

        u33.TimePosition = p29 or 0

        u33:AdjustSpeed(p28 or 1)

        if u31 then
            task.spawn(function()
                task.wait(u31)
                u33:Stop()
            end)
        end

        return u33
    end
    function StopAnimation(p34)
        local v35, v36, v37 = ipairs(Character.Humanoid:FindFirstChildOfClass('Animator'):GetPlayingAnimationTracks())

        while true do
            local v38

            v37, v38 = v35(v36, v37)

            if v37 == nil then
                break
            end
            if v38.Animation.AnimationId == p34 then
                v38:Stop()
            end
        end
    end
    function StopAllAnimation()
        local v39, v40, v41 = pairs(Character.Humanoid:GetPlayingAnimationTracks())

        while true do
            local v42

            v41, v42 = v39(v40, v41)

            if v41 == nil then
                break
            end

            v42:Stop()
        end
    end
    function ChangeSkillName(p43, p44)
        pcall(function()
            local v45, v46, v47 = pairs(LocalPlayer.PlayerGui.Hotbar.Backpack.Hotbar:GetDescendants())

            while true do
                local v48

                v47, v48 = v45(v46, v47)

                if v47 == nil then
                    break
                end
                if v48:IsA('TextLabel') and v48.Text == p43 then
                    v48.Text = p44
                end
            end
        end)
    end
    function PlaySound(p49, p50, p51, p52)
        local _Sound = Instance.new('Sound')

        _Sound.SoundId = p49
        _Sound.PlaybackSpeed = p50 or 1
        _Sound.Volume = p51 or 1

        local _Part2 = Instance.new('Part')

        _Part2.Anchored = true
        _Part2.CanCollide = false
        _Part2.Transparency = 1

        local v55 = workspace

        if p52 then
            _Part2.CFrame = p52
            _Part2.Parent = workspace
            v55 = _Part2
        end

        _Sound.Parent = v55

        _Sound:Play()
        _Sound.Ended:Connect(function()
            _Sound:Destroy()
            _Part2:Destroy()
        end)

        return _Sound
    end
    function CubicleParticle(p56, p57, p58, p59, p60, p61, p62)
        local u63 = ({
            'Spin',
            'Orbital',
            'Float',
            'Fall',
            'Freeze',
        })[p61]
        local _Part3 = Instance.new('Part')

        _Part3.Anchored = true
        _Part3.Material = Enum.Material.Neon
        _Part3.CanCollide = false
        _Part3.CFrame = p56 * CFrame.Angles(math.random(0, 100), math.random(0, 100), math.random(0, 100))
        _Part3.Color = p57
        _Part3.Size = Vector3.new(p58, p58, p58)
        _Part3.Transparency = p59
        _Part3.Parent = workspace

        local _PointLight = Instance.new('PointLight')

        _PointLight.Brightness = p60
        _PointLight.Color = p57
        _PointLight.Range = p58 * 5
        _PointLight.Parent = _Part3

        local u66 = true

        task.spawn(function()
            local u67 = p58 / 100
            local u68 = p58 / 100
            local u69 = p58 / 100

            task.spawn(function()
                pcall(function()
                    while u66 do
                        for _ = 1, 20 do
                            _Part3.CFrame = _Part3.CFrame * CFrame.Angles(u67, u68, u69)

                            task.wait()
                        end

                        u67 = math.random(1, 2) == 1 and p58 / 100 or -1 * p58 / 50
                        u68 = math.random(1, 2) == 1 and p58 / 100 or -1 * p58 / 50
                        u69 = math.random(1, 2) == 1 and p58 / 100 or -1 * p58 / 50
                    end
                end)
            end)

            if u63 ~= 'Spin' then
                if u63 ~= 'Orbital' then
                    if u63 ~= 'Float' then
                        if u63 ~= 'Fall' then
                            if u63 == 'Freeze' then
                                u66 = false
                                _Part3.CFrame = p56
                            end
                        else
                            task.spawn(function()
                                pcall(function()
                                    while task.wait() do
                                        _Part3.Position = _Part3.Position - Vector3.new(0, p58 / 20, 0)
                                    end
                                end)
                            end)
                        end
                    else
                        task.spawn(function()
                            pcall(function()
                                while task.wait() do
                                    _Part3.Position = _Part3.Position + Vector3.new(0, p58 / 20, 0)
                                end
                            end)
                        end)
                    end
                else
                    task.spawn(function()
                        pcall(function()
                            local v70 = 0

                            while task.wait() do
                                v70 = v70 + math.rad(5)

                                local v71 = p58 * 3 * math.cos(v70)
                                local v72 = p58 * 3 * math.sin(v70)

                                _Part3.Position = p56.Position + Vector3.new(v71, 0, v72)
                            end
                        end)
                    end)
                end
            end
        end)

        if p62 > 0.2 then
            task.spawn(function()
                task.wait(p62 - 0.2)

                _Part3.Size = Vector3.new(p58, p58, p58)

                game:GetService('TweenService'):Create(_Part3, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                    Size = Vector3.new(0.1, 0.1, 0.1),
                }):Play()
            end)
        else
            _Part3.Size = Vector3.new(p58, p58, p58)

            game:GetService('TweenService'):Create(_Part3, TweenInfo.new(p62, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                Size = Vector3.new(0.1, 0.1, 0.1),
            }):Play()
        end

        task.spawn(function()
            task.wait(p62)
            _Part3:destroy()

            _Part3 = nil

            _PointLight:destroy()

            _PointLight = nil
        end)

        return _Part3
    end
    function Skill(p73, p74, p75)
        local _Tool = Instance.new('Tool')

        _Tool.Name = p73
        _Tool.RequiresHandle = false
        _Tool.Parent = Backpack

        _Tool:SetAttribute('Cooldown', p75)

        local u77 = nil
        local u78 = nil
        local u79 = p75 or 0
        local u80 = LocalPlayer.PlayerGui.Hotbar.Backpack.LocalScript.Cooldown:Clone()

        if Backpack:GetAttribute('CustomSkills') == nil then
            Backpack:SetAttribute('CustomSkills', -1)
        end

        Backpack:SetAttribute('CustomSkills', Backpack:GetAttribute('CustomSkills') + 1)

        for v81 = 1, 13 do
            local v82 = v81
            local _Text = LocalPlayer.PlayerGui.Hotbar.Backpack.Hotbar[tostring(v82)].Base.ToolName.Text

            if _Text == _Tool.Name then
                u77 = LocalPlayer.PlayerGui.Hotbar.Backpack.Hotbar[tostring(v82)].Base
                _Tool.Name = _Tool.Name .. 'ID:' .. tostring(Backpack:GetAttribute('CustomSkills'))
                LocalPlayer.PlayerGui.Hotbar.Backpack.Hotbar[tostring(v82)].Base.ToolName.Text = _Text
            end
        end

        u80.Parent = u77.Parent
        u80.Size = UDim2.new(1, 0, 0, 0)

        if Backpack:GetAttribute('CustomSkills') == nil then
            Backpack:SetAttribute('CustomSkills', -1)
        end

        Backpack:SetAttribute('CustomSkills', Backpack:GetAttribute('CustomSkills') + 1)

        local u84 = u77.Activated:Connect(function()
            if not IPlacedThisForSpacing then
                u77.Overlay.Visible = false

                if u79 == 1234 or u80.Size ~= UDim2.new(1, 0, 0, 0) then
                    if u79 == 1234 then
                        u78 = not u78

                        if u78 then
                            u80.Size = UDim2.new(1, 0, -1, 0)
                        else
                            u80.Size = UDim2.new(1, 0, 0, 0)
                        end

                        p74()
                    end
                else
                    u80.Size = UDim2.new(1, 0, -1, 0)

                    game:GetService('TweenService'):Create(u80, TweenInfo.new(u79, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                        Size = UDim2.new(1, 0, 0, 0),
                    }):Play()
                    p74()
                end
            end
        end)

        local function u86(p85)
            return ({
                Enum.KeyCode.Zero,
                Enum.KeyCode.One,
                Enum.KeyCode.Two,
                Enum.KeyCode.Three,
                Enum.KeyCode.Four,
                Enum.KeyCode.Five,
                Enum.KeyCode.Six,
                Enum.KeyCode.Seven,
                Enum.KeyCode.Eight,
                Enum.KeyCode.Nine,
            })[p85 + 1]
        end

        local u88 = game:GetService('UserInputService').InputBegan:Connect(function(p87)
            if p87.KeyCode == u86(tostring(u77.Parent)) then
                u77.Overlay.Visible = false

                if u79 == 1234 or u80.Size ~= UDim2.new(1, 0, 0, 0) then
                    if u79 == 1234 then
                        u78 = not u78

                        if u78 then
                            u80.Size = UDim2.new(1, 0, -1, 0)
                        else
                            u80.Size = UDim2.new(1, 0, 0, 0)
                        end

                        p74()
                    end
                else
                    u80.Size = UDim2.new(1, 0, -1, 0)

                    game:GetService('TweenService'):Create(u80, TweenInfo.new(u79, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                        Size = UDim2.new(1, 0, 0, 0),
                    }):Play()
                    p74()
                end
            end
        end)
        local u90 = _Tool.AncestryChanged:Connect(function(_, p89)
            if p89 == nil then
                u84:Disconnect()
                u88:Disconnect()
                PlayerDied:Disconnect()
            elseif p89 == workspace.Live:FindFirstChild(LocalPlayer.Name) then
                task.wait()

                _Tool.Parent = Backpack
            end
        end)

        Character.Humanoid.Died:Once(function()
            u84:Disconnect()
            u88:Disconnect()
            u90:Disconnect()
        end)

        return _Tool
    end
    function MakePhantomBlinkSkill()
        PhantomBlinkSkill = Skill('Phantom Blink', function()
            PlaySound('rbxassetid://5066021887')
            PlayAnimation('rbxassetid://15957361339', 1, 0, 1)

            if Character.Humanoid.MoveDirection.Magnitude ~= 0 then
                local v91 = Character.HumanoidRootPart.CFrame + Character.Humanoid.MoveDirection * 50

                game:GetService('TweenService'):Create(Character.HumanoidRootPart, TweenInfo.new(0.3), {CFrame = v91}):Play()
                task.wait(0.3)

                Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
            elseif BackTP then
                StopAnimation('rbxassetid://15957361339')

                local v92 = Character.HumanoidRootPart.CFrame - Character.HumanoidRootPart.CFrame.LookVector * 25

                game:GetService('TweenService'):Create(Character.HumanoidRootPart, TweenInfo.new(0.3), {CFrame = v92}):Play()
                task.wait(0.3)

                Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
            else
                local _HumanoidRootPart = Character.HumanoidRootPart

                if GetClosestPlayer() then
                    _HumanoidRootPart = GetClosestPlayer().HumanoidRootPart
                end

                local v94 = os.clock()

                while os.clock() - v94 < 0.3 do
                    local v95 = game:GetService('TweenService'):Create(Character.HumanoidRootPart, TweenInfo.new(0.3 - (os.clock() - v94)), {
                        CFrame = CFrame.new(0, 0, 0) + _HumanoidRootPart.Position + _HumanoidRootPart.Parent.Humanoid.MoveDirection * 5,
                    })

                    v95:Play()
                    task.wait()
                    v95:Cancel()
                end

                Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
            end
        end, 0.1)
    end

    HeadOffset = Character.Head.Position - Character.HumanoidRootPart.Position

    function MakeVibralShiftSkill()
        Invisible = false
        VibralShiftSkill = Skill('Vibral Shift', function()
            if Invisible then
                Invisible = false
            else
                Invisible = true
            end

            local function u96()
                if Invisible then
                    StopAllAnimation()
                    PlayAnimation('rbxassetid://136370737633649', 0, 4).Stopped:Once(function()
                        if Invisible then
                            task.wait()
                            u96()
                        end
                    end)
                end
            end

            if Invisible then
                u96()

                local v99 = Character.Humanoid.Animator.AnimationPlayed:Connect(function(p97)
                    local _AnimationId = p97.Animation.AnimationId

                    if _AnimationId ~= 'rbxassetid://136370737633649' and Invisible then
                        StopAnimation(_AnimationId)
                    end
                end)
                local v100, v101, v102 = pairs(Character:GetDescendants())

                while true do
                    local v103

                    v102, v103 = v100(v101, v102)

                    if v102 == nil then
                        break
                    end
                    if v103:IsA('BasePart') then
                        v103.Massless = true

                        if v103.Name ~= 'Trash Can' then
                            v103:SetAttribute('OldTransparency', v103.Transparency)

                            v103.Transparency = 1
                        end
                    end
                end

                local v105 = Character.DescendantAdded:Connect(function(p104)
                    if p104:IsA('BasePart') then
                        p104.Massless = true

                        if p104.Name ~= 'Trash Can' then
                            p104:SetAttribute('OldTransparency', p104.Transparency)

                            p104.Transparency = 1
                        end
                    end
                end)

                while task.wait() and Invisible do
                    local _LookVector = workspace.CurrentCamera.CFrame.LookVector
                    local v107 = Vector3.new(_LookVector.X, 0, _LookVector.Z).Unit * 100

                    if not UsingTrashcanSkill then
                        FreezeCam(Character.HumanoidRootPart.CFrame + HeadOffset)
                    end

                    Character.HumanoidRootPart.CFrame = CFrame.lookAt(Character.HumanoidRootPart.Position, Character.HumanoidRootPart.Position + v107) + Character.Humanoid.MoveDirection * 3

                    CubicleParticle(Character.HumanoidRootPart.CFrame + Vector3.new(math.random(-20, 20) / 5, math.random(-20, 40) / 5, math.random(-20, 20) / 5), Color3.fromRGB(50, 0, math.random(100, 130)), math.random(100, 200) / 120, 0.7, 1, 1, 1)
                end

                v99:Disconnect()
                StopAnimation('rbxassetid://136370737633649')
                task.spawn(function()
                    for _ = 1, 50 do
                        local _LookVector2 = workspace.CurrentCamera.CFrame.LookVector
                        local v109 = Vector3.new(_LookVector2.X, 0, _LookVector2.Z).Unit * 100

                        if not UsingTrashcanSkill then
                            FreezeCam(Character.HumanoidRootPart.CFrame + HeadOffset)
                        end

                        Character.HumanoidRootPart.CFrame = CFrame.lookAt(Character.HumanoidRootPart.Position, Character.HumanoidRootPart.Position + v109)

                        if Invisible then
                            break
                        end

                        task.wait()
                    end

                    UnfreezeCam()
                end)

                local v110, v111, v112 = pairs(Character:GetDescendants())

                while true do
                    local v113

                    v112, v113 = v110(v111, v112)

                    if v112 == nil then
                        break
                    end
                    if v113:IsA('BasePart') then
                        v113.Transparency = v113:GetAttribute('OldTransparency') or v113.Transparency

                        v113:SetAttribute('OldTransparency', nil)
                    end
                end

                local v114 = tick()

                repeat
                    task.wait(0.5)
                until tick() - v114 < 10 or Invisible

                if not Invisible then
                    v105:Disconnect()

                    local v115, v116, v117 = pairs(Character:GetDescendants())

                    while true do
                        local v118

                        v117, v118 = v115(v116, v117)

                        if v117 == nil then
                            break
                        end
                        if v118:IsA('BasePart') then
                            v118.Massless = false
                        end
                    end
                end
            end
        end, 1234)
    end

    Character.Humanoid.Animator.AnimationPlayed:Connect(function(p119)
        if not AnimDebounce then
            local _AnimationId2 = p119.Animation.AnimationId

            if _AnimationId2 == 'rbxassetid://13532562418' then
                StopAnimation('rbxassetid://13532562418')
                PlayAnimation('rbxassetid://14001963401', 2)
                task.wait()
            elseif _AnimationId2 == 'rbxassetid://13532600125' then
                StopAnimation('rbxassetid://13532600125')
                StopAnimation('rbxassetid://14001963401')
                PlayAnimation('rbxassetid://13390230973', 2)
                task.wait()
            elseif _AnimationId2 == 'rbxassetid://13532604085' then
                StopAnimation('rbxassetid://13532604085')
                StopAnimation('rbxassetid://13390230973')

                AnimDebounce = true

                PlayAnimation('rbxassetid://13532604085', 1.3)

                AnimDebounce = false

                task.wait()
            elseif _AnimationId2 == 'rbxassetid://13294471966' then
                StopAnimation('rbxassetid://13294471966')
                PlayAnimation('rbxassetid://10468665991', 1.7)
                task.wait()
            elseif _AnimationId2 == 'rbxassetid://12272894215' then
                StopAnimation('rbxassetid://12272894215')
                PlayAnimation('rbxassetid://13643152947', 1.5)
                task.wait(1)
                StopAnimation('rbxassetid://13643152947')
            elseif _AnimationId2 == 'rbxassetid://12273188754' then
                StopAnimation('rbxassetid://12273188754')
                StopAnimation('rbxassetid://13643152947')
                task.spawn(function()
                    PlayAnimation('rbxassetid://13643152947', 1.5)
                    task.wait(1)
                    StopAnimation('rbxassetid://13643152947')
                    PlayAnimation('rbxassetid://13876406148', 0.5)
                    task.wait(0.9)
                    StopAnimation('rbxassetid://13876406148')
                end)

                local v121 = GetClosestPlayer()

                Collusion(v121, false)

                local v122 = tick()
                local _rbxassetid9120053530 = PlaySound('rbxassetid://9120053530', 5, 3)
                local v124 = 5

                while task.wait() and tick() - v122 < 0.8 do
                    if v124 > 0.5 then
                        v124 = v124 - 0.05
                    end

                    ChangePos(Character.HumanoidRootPart, Character.HumanoidRootPart.CFrame + Character.HumanoidRootPart.CFrame.LookVector * v124)

                    Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
                    workspace.CurrentCamera.FieldOfView = workspace.CurrentCamera.FieldOfView + 1.5
                end

                _rbxassetid9120053530:Stop()

                local _CFrame = Character.HumanoidRootPart.CFrame

                FreezeCam(_CFrame)
                PlaySound('rbxassetid://9126102254', 1, 10, _CFrame)
                game:GetService('TweenService'):Create(workspace.CurrentCamera, TweenInfo.new(0.5, Enum.EasingStyle.Linear, Enum.EasingDirection.In), {FieldOfView = 62}):Play()

                local v126 = tick()

                UndoCollusion(v121)

                while task.wait() and tick() - v126 < 2 do
                    Vector3.new(69000000, -500, 69000000)

                    local v127 = Vector3.new(69000000, -500, 69000000)

                    Character.HumanoidRootPart.CFrame = CFrame.lookAt(v127, v127 - Vector3.new(0, 1, 0))
                    Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
                end

                ChangePos(Character.HumanoidRootPart, _CFrame)

                Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)

                UnfreezeCam()
                PlaySound('rbxassetid://5066021887')
                PlayAnimation('rbxassetid://15957361339', 1, 0, 1)
            elseif _AnimationId2 == 'rbxassetid://12296882427' then
                PlayAnimation('rbxassetid://14809836765', 0.5)
                task.wait(0.2)
                StopAnimation('rbxassetid://14809836765')
                task.wait(0.2)
                PlayAnimation('rbxassetid://13497875049', 2)
            elseif _AnimationId2 == 'rbxassetid://12296113986' then
                local u128 = nil
                local u129 = nil

                StopAnimation('rbxassetid://13497875049')
                PlayAnimation('rbxassetid://13497875049', 2.5)
                task.wait(0.5)
                PlayAnimation('rbxassetid://13497875049', 0.75)

                local u130 = true

                task.spawn(function()
                    task.wait(0.1)

                    u128 = true

                    StopAnimation('rbxassetid://12296113986')
                    StopAnimation('rbxassetid://14809836765')
                    task.wait(0.9)

                    u130 = false
                end)

                local v131 = 6

                u128 = false

                PlayAnimation('rbxassetid://14809836765', 2)

                while not u128 do
                    task.wait()
                end

                local v132 = 10

                while u130 do
                    for v133 = 1, v132 do
                        task.wait()

                        if v131 > 0 then
                            v131 = v131 - 0.1
                        end

                        local v134 = math.sin(v133 / v132 * math.pi)

                        Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
                        Character.HumanoidRootPart.CFrame = CFrame.new(Character.HumanoidRootPart.Position + Character.HumanoidRootPart.CFrame.RightVector * v131 * v134, Character.HumanoidRootPart.Position + Character.HumanoidRootPart.CFrame.RightVector * v131 * v134 + Character.HumanoidRootPart.CFrame.LookVector)
                        Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
                        Character.HumanoidRootPart.CFrame = CFrame.new(Character.HumanoidRootPart.Position + Character.HumanoidRootPart.CFrame.LookVector * v131, Character.HumanoidRootPart.Position + Character.HumanoidRootPart.CFrame.LookVector * v131 + Character.HumanoidRootPart.CFrame.LookVector) + Vector3.new(0, 1, 0)

                        if not u130 then
                            break
                        end
                    end

                    v132 = 20

                    for v135 = 1, v132 do
                        task.wait()

                        if v131 > 0 then
                            v131 = v131 - 0.1
                        end

                        local v136 = math.sin(v135 / v132 * math.pi)

                        Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
                        Character.HumanoidRootPart.CFrame = CFrame.new(Character.HumanoidRootPart.Position - Character.HumanoidRootPart.CFrame.RightVector * v131 * v136, Character.HumanoidRootPart.Position - Character.HumanoidRootPart.CFrame.RightVector * v131 * v136 + Character.HumanoidRootPart.CFrame.LookVector)
                        Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
                        Character.HumanoidRootPart.CFrame = CFrame.new(Character.HumanoidRootPart.Position + Character.HumanoidRootPart.CFrame.LookVector * v131, Character.HumanoidRootPart.Position + Character.HumanoidRootPart.CFrame.LookVector * v131 + Character.HumanoidRootPart.CFrame.LookVector) + Vector3.new(0, 1, 0)

                        if not u130 then
                            break
                        end
                    end
                end

                task.spawn(function()
                    task.wait(1)

                    u129 = false
                end)

                local u137 = Character.HumanoidRootPart.CFrame + Vector3.new(0, 5, 0)

                while u137 and task.wait() do
                    Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)

                    pcall(function()
                        Character.HumanoidRootPart.CFrame = u137
                    end)
                end

                Character.HumanoidRootPart.Velocity = Vector3.new(0, -50, 0)
            end
        end
    end)
    MakePhantomBlinkSkill()
    MakeVibralShiftSkill()

    while true do
        repeat
            task.wait()
        until Backpack:FindFirstChild('Flowing Water')

        ChangeSkillName('Flowing Water', 'Warp Rush')
        ChangeSkillName('Lethal Whirlwind Stream', 'Apex Slam')

        repeat
            task.wait()
        until not Backpack:FindFirstChild('Flowing Water')
    end
end

local _ScreenGui = Instance.new('ScreenGui')
local _Frame = Instance.new('Frame')
local _TextLabel = Instance.new('TextLabel')
local _TextLabel2 = Instance.new('TextLabel')
local _TextButton = Instance.new('TextButton')
local _TextButton2 = Instance.new('TextButton')

_ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
_Frame.Name = 'Base'
_Frame.Parent = _ScreenGui
_Frame.BackgroundColor3 = Color3.fromRGB(98, 98, 98)
_Frame.BackgroundTransparency = 0.35
_Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
_Frame.BorderSizePixel = 0
_Frame.AnchorPoint = Vector2.new(0.5, 0.5)
_Frame.Position = UDim2.new(0.5, 0, 0.5, 0)
_Frame.Size = UDim2.new(0, 328, 0, 97)
_TextLabel.Name = 'Title'
_TextLabel.Parent = _Frame
_TextLabel.BackgroundColor3 = Color3.fromRGB(95, 95, 95)
_TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextLabel.Size = UDim2.new(0, 328, 0, 19)
_TextLabel.Font = Enum.Font.Highway
_TextLabel.Text = 'Join Discord'
_TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel.TextSize = 19
_TextLabel2.Name = 'Text'
_TextLabel2.Parent = _Frame
_TextLabel2.BackgroundTransparency = 1
_TextLabel2.Position = UDim2.new(0, 0, 0.268041223, 0)
_TextLabel2.Size = UDim2.new(0, 328, 0, 38)
_TextLabel2.Font = Enum.Font.Cartoon
_TextLabel2.Text = "For more awesome scripts, Join friedpotato's server."
_TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextLabel2.TextSize = 19
_TextLabel2.TextWrapped = true
_TextButton.Name = 'Button'
_TextButton.Parent = _Frame
_TextButton.BackgroundColor3 = Color3.fromRGB(111, 111, 111)
_TextButton.BackgroundTransparency = 0.5
_TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton.Position = UDim2.new(0.195121944, 0, 0.659793794, 0)
_TextButton.Size = UDim2.new(0, 104, 0, 33)
_TextButton.Font = Enum.Font.Cartoon
_TextButton.Text = 'Copy Link'
_TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton.TextSize = 14

_TextButton.MouseButton1Click:Connect(function()
    setclipboard('https://discord.gg/mhFwYE4aG4')
end)

_TextButton2.Name = 'Button'
_TextButton2.Parent = _Frame
_TextButton2.BackgroundColor3 = Color3.fromRGB(111, 111, 111)
_TextButton2.BackgroundTransparency = 0.5
_TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
_TextButton2.Position = UDim2.new(0.51219511, 0, 0.659793794, 0)
_TextButton2.Size = UDim2.new(0, 96, 0, 33)
_TextButton2.Font = Enum.Font.Cartoon
_TextButton2.Text = 'Close'
_TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
_TextButton2.TextSize = 14

_TextButton2.MouseButton1Click:Connect(function()
    _ScreenGui:Destroy()
    execute()
end)
