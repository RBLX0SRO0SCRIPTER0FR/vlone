
if _G.Ran ~= true then
    wait()

    _G.Ran = true

    repeat
        wait()
    until game:IsLoaded()

    local _Stats = game:GetService('Stats')
    local _Players = game:GetService('Players')
    local _RunService = game:GetService('RunService')
    local _ReplicatedStorage = game:GetService('ReplicatedStorage')

    game:GetService('TweenService')

    local u5 = loadstring(game:HttpGet('https://raw.githubusercontent.com/flezzpe/Nurysium/main/nurysium_helper.lua'))()

    local function u10()
        local v6, v7, v8 = workspace:WaitForChild('TrainingBalls'):GetChildren()

        while true do
            local v9

            v8, v9 = v6(v7, v8)

            if v8 == nil then
                break
            end
            if v9:IsA('BasePart') and v9:GetAttribute('realBall') then
                return v9
            end
        end
    end

    local _LocalPlayer = _Players.LocalPlayer
    local _CurrentCamera = workspace.CurrentCamera

    print('Modules By Synthia')

    local u13 = nil
    local u14 = nil
    local u15 = nil
    local u16 = nil
    local u17 = 20
    local u18 = false
    local u19 = false
    local u20 = false
    local u21 = false
    local u22 = false
    local u23 = false
    local u24 = false
    local u25 = false
    local u26 = false
    local u27 = false
    local u28 = false
    local u29 = false
    local u30 = false
    local u31 = false
    local u32 = _G.Spectate or false
    local u33 = {
        game:GetService('AdService'),
        game:GetService('SocialService'),
    }

    function SwordCrateManual()
        game:GetService('ReplicatedStorage').Remote.RemoteFunction:InvokeServer('PromptPurchaseCrate', workspace.Spawn.Crates.NormalSwordCrate)
    end
    function ExplosionCrateManual()
        game:GetService('ReplicatedStorage').Remote.RemoteFunction:InvokeServer('PromptPurchaseCrate', workspace.Spawn.Crates.NormalExplosionCrate)
    end
    function SwordCrateAuto()
        while _G.AutoSword do
            game:GetService('ReplicatedStorage').Remote.RemoteFunction:InvokeServer('PromptPurchaseCrate', workspace.Spawn.Crates.NormalSwordCrate)
            wait(1)
        end
    end
    function ExplosionCrateAuto()
        while _G.AutoBoom do
            game:GetService('ReplicatedStorage').Remote.RemoteFunction:InvokeServer('PromptPurchaseCrate', workspace.Spawn.Crates.NormalExplosionCrate)
            wait(1)
        end
    end
    function initializate(p34)
        u14 = Instance.new('Folder', game:GetService('CoreGui'))
        u14.Name = p34
        u15 = Instance.new('Sound', u14)
        u15.SoundId = 'rbxassetid://8632670510'
        u15.Volume = 5
    end

    local function u42(p35)
        task.spawn(function()
            local _huge = math.huge
            local v37, v38, v39 = workspace.Alive:GetChildren()

            while true do
                local v40

                v39, v40 = v37(v38, v39)

                if v39 == nil then
                    break
                end
                if v40.Name ~= _Players.LocalPlayer.Name then
                    local _Magnitude = (p35.Position - v40.HumanoidRootPart.Position).Magnitude

                    if _Magnitude < _huge then
                        u16 = v40
                        _huge = _Magnitude
                    end
                end
            end

            return u16
        end)
    end

    function resolve_parry_Remote()
        local v43, v44, v45 = pairs(u33)

        while true do
            local v46

            v45, v46 = v43(v44, v45)

            if v45 == nil then
                break
            end

            local _RemoteEvent = v46:FindFirstChildOfClass('RemoteEvent')

            if _RemoteEvent and _RemoteEvent.Name:find('\n') then
                u13 = _RemoteEvent
            end
        end
    end

    resolve_parry_Remote()

    function walk_to(p48)
        _LocalPlayer.Character.Humanoid:MoveTo(p48)
    end

    local u49 = {
        canParry = true,
        is_Spamming = false,
        parry_Range = 30,
        spam_Range = 0,
        hit_Count = 0,
        hit_Time = tick(),
        ball_Warping = tick(),
        is_ball_Warping = false,
        last_target = nil,
    }

    _ReplicatedStorage.Remotes.ParrySuccess.OnClientEvent:Connect(function()
        if u24 then
            u15:Play()
        end
        if u25 then
            local u50 = game:GetObjects('rbxassetid://17407244385')[1]

            u50.Parent = u5.getBall()

            local v51 = u50

            u50.Emit(v51, 3)
            task.delay(5, function()
                u50:Destroy()
            end)
        end
    end)
    workspace:WaitForChild('Balls').ChildRemoved:Connect(function(_)
        u49.hit_Count = 0
        u49.is_ball_Warping = false
        u49.is_Spamming = false
        u49.canParry = true
        u49.last_target = nil
    end)
    _ReplicatedStorage.Remotes.ParrySuccessAll.OnClientEvent:Connect(function()
        u49.hit_Count = u49.hit_Count + 1

        task.delay(0.185, function()
            u49.hit_Count = u49.hit_Count - 1
        end)
    end)

    local u52 = nil

    function ManualSpam()
        if u52 then
            u52:Destroy()

            u52 = nil
        else
            u52 = Instance.new('ScreenGui')
            u52.Name = 'MauaulSpam'
            u52.Parent = game.CoreGui
            u52.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            u52.ResetOnSpawn = false

            local _Frame = Instance.new('Frame')

            _Frame.Name = 'Main'
            _Frame.Parent = u52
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
            _TextButton.Text = 'OFF'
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
            u52.Name = 'MauaulSpam'
            u52.Parent = game.CoreGui
            u52.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
            u52.ResetOnSpawn = false
            _Frame.Name = 'Main'
            _Frame.Parent = u52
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
            _TextButton.Text = 'OFF'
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

            local function v122()
                local _LocalScript = Instance.new('LocalScript', _TextButton)
                local _Parent = _LocalScript.Parent
                local _UIGradient2 = _Parent.UIGradient
                local _IndercantorBlahblah = _LocalScript.Parent.Parent.IndercantorBlahblah
                local _UserInputService = game:GetService('UserInputService')
                local _RunService2 = game:GetService('RunService')
                local u72 = {
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
                    ColorSequenceKeypoint.new(0.75, Color3.fromRGB(0, 255, 0)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
                }
                local u73 = {
                    ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
                    ColorSequenceKeypoint.new(0.75, Color3.fromRGB(255, 0, 0)),
                    ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
                }
                local u74 = u73
                local u75 = u72
                local u76 = false
                local u77 = false
                local u78 = 1
                local u79 = nil

                local function u80()
                    u77 = true
                    u79 = tick()
                end

                _RunService2.Heartbeat:Connect(function()
                    if u77 then
                        local v81 = tick() - u79
                        local v82 = math.clamp(v81 / u78, 0, 1)
                        local v83 = {}

                        for v84 = 1, #u74 do
                            local _Value = u74[v84].Value
                            local _Value2 = u75[v84].Value

                            v83[v84] = ColorSequenceKeypoint.new(u74[v84].Time, _Value:Lerp(_Value2, v82))
                        end

                        _UIGradient2.Color = ColorSequence.new(v83)

                        if v82 >= 1 then
                            u77 = false

                            local v87 = u75

                            u75 = u74
                            u74 = v87
                        end
                    end
                end)

                local function u88()
                    if not u77 then
                        u76 = not u76

                        if u76 then
                            u75 = u72
                            _IndercantorBlahblah.BackgroundColor3 = Color3.new(0, 1, 0)
                        else
                            u75 = u73
                            _IndercantorBlahblah.BackgroundColor3 = Color3.new(1, 0, 0)
                        end

                        u80()
                    end
                end

                _Parent.MouseButton1Click:Connect(u88)
                _UserInputService.InputBegan:Connect(function(p89, p90)
                    if not p90 then
                        if p89.KeyCode == Enum.KeyCode.E then
                            u88()
                        end
                    end
                end)

                local u91 = {
                    game:GetService('AdService'),
                    game:GetService('SocialService'),
                }
                local u92 = nil

                function resolve_parry_Remote()
                    local v93 = u91
                    local v94 = nil
                    local v95 = nil

                    while true do
                        local v96

                        v95, v96 = v93(v94, v95)

                        if v95 == nil then
                            break
                        end

                        local _RemoteEvent2 = v96:FindFirstChildOfClass('RemoteEvent')

                        if _RemoteEvent2 and _RemoteEvent2.Name:find('\n') then
                            u92 = _RemoteEvent2

                            break
                        end
                    end
                end

                resolve_parry_Remote()

                local _CurrentCamera2 = workspace.CurrentCamera
                local u99 = game.Players.LocalPlayer:GetMouse()

                local function u108()
                    local _huge2 = math.huge
                    local v101, v102, v103 = pairs(workspace.Alive:GetChildren())
                    local v104 = nil

                    while true do
                        local v105

                        v103, v105 = v101(v102, v103)

                        if v103 == nil then
                            break
                        end
                        if v105:IsA('Model') and v105:FindFirstChild('HumanoidRootPart') then
                            local v106 = _CurrentCamera2:WorldToViewportPoint(v105.HumanoidRootPart.Position)
                            local _Magnitude2 = (Vector2.new(v106.X, v106.Y) - Vector2.new(u99.X, u99.Y)).Magnitude

                            if _Magnitude2 < _huge2 then
                                v104 = v105
                                _huge2 = _Magnitude2
                            end
                        end
                    end

                    return v104
                end

                _RunService2.RenderStepped:Connect(function()
                    local v109 = u76 and (u92 and u108())

                    if v109 then
                        local v110, v111, v112, v113, v114, v115, v116, v117, v118, v119, v120, v121 = _CurrentCamera2.CFrame:GetComponents()

                        u92:FireServer(0, CFrame.new(v110, v111, v112, v113, v114, v115, v116, v117, v118, v119, v120, v121), {
                            [v109.Name] = v109.HumanoidRootPart.Position,
                        }, {
                            v109.HumanoidRootPart.Position.X,
                            v109.HumanoidRootPart.Position.Y,
                        }, false)
                    end
                end)
            end

            coroutine.wrap(v122)()

            local function v137()
                local _LocalScript2 = Instance.new('LocalScript', _Frame)
                local _UserInputService2 = game:GetService('UserInputService')
                local _Parent2 = _LocalScript2.Parent
                local u126 = nil
                local u127 = nil
                local u128 = nil
                local u129 = nil

                local function u133(p130)
                    local v131 = p130.Position - u128
                    local v132 = UDim2.new(u129.X.Scale, u129.X.Offset + v131.X, u129.Y.Scale, u129.Y.Offset + v131.Y)

                    game:GetService('TweenService'):Create(_Parent2, TweenInfo.new(0.15, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {Position = v132}):Play()
                end

                _Parent2.InputBegan:Connect(function(p134)
                    if p134.UserInputType == Enum.UserInputType.MouseButton1 or p134.UserInputType == Enum.UserInputType.Touch then
                        u126 = true
                        u128 = p134.Position
                        u129 = _Parent2.Position

                        p134.Changed:Connect(function()
                            if p134.UserInputState == Enum.UserInputState.End then
                                u126 = false
                            end
                        end)
                    end
                end)
                _Parent2.InputChanged:Connect(function(p135)
                    if p135.UserInputType == Enum.UserInputType.MouseMovement or p135.UserInputType == Enum.UserInputType.Touch then
                        u127 = p135
                    end
                end)
                _UserInputService2.InputChanged:Connect(function(p136)
                    if u126 and p136 == u127 then
                        u133(p136)
                    end
                end)
            end

            coroutine.wrap(v137)()
        end
    end

    task.spawn(function()
        local u138 = u5.getBall()

        wait(0.1)

        local _Part = Instance.new('Part', workspace)

        wait(0.5)

        _Part.Color = Color3.new(0, 1, 0)
        _Part.Material = Enum.Material.ForceField
        _Part.Transparency = 0.5
        _Part.Anchored = true
        _Part.CanCollide = false
        _Part.CastShadow = false
        _Part.Shape = Enum.PartType.Ball
        _Part.Size = Vector3.new(30, 30, 30)

        local _Highlight = Instance.new('Highlight')

        _Highlight.Parent = _Part
        _Highlight.Enabled = true
        _Highlight.FillTransparency = 0
        _Highlight.OutlineColor = Color3.new(1, 1, 1)

        _RunService.RenderStepped:Connect(function()
            if u23 and u138 then
                _Part.Transparency = 0
                _Part.Material = Enum.Material.ForceField
                _Part.Size = Vector3.new(u49.parry_Range, u49.parry_Range, u49.parry_Range)
                _Part.CFrame = CFrame.new(_LocalPlayer.Character.PrimaryPart.Position)
            else
                _Part.Material = Enum.Material.ForceField
                _Part.Transparency = 1
            end
        end)
    end)
    task.defer(function()
        game:GetService('RunService').Heartbeat:Connect(function()
            if _LocalPlayer.Character then
                if u27 then
                    local v141 = game:GetObjects('rbxassetid://17483658369')[1]

                    v141.Name = 'nurysium_fx'

                    if _LocalPlayer.Character.PrimaryPart:FindFirstChild('nurysium_fx') then
                        return
                    end

                    local _Attachment = Instance.new('Attachment', _LocalPlayer.Character.PrimaryPart)
                    local _Attachment2 = Instance.new('Attachment', _LocalPlayer.Character.PrimaryPart)

                    _Attachment.Position = Vector3.new(0, -2.411, 0)
                    _Attachment2.Position = Vector3.new(0, 2.504, 0)
                    v141.Parent = _LocalPlayer.Character.PrimaryPart
                    v141.Attachment0 = _Attachment
                    v141.Attachment1 = _Attachment2
                elseif _LocalPlayer.Character.PrimaryPart:FindFirstChild('nurysium_fx') then
                    _LocalPlayer.Character.PrimaryPart.nurysium_fx:Destroy()
                end
            end
        end)
    end)
    task.defer(function()
        _RunService.RenderStepped:Connect(function()
            if u32 then
                local v144 = u5.getBall()

                if not v144 then
                    return
                end

                workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame:Lerp(CFrame.new(workspace.CurrentCamera.CFrame.Position, v144.Position), 1.5)
            end
        end)
    end)
    task.defer(function()
        while task.wait(1) do
            if u26 then
                game:GetService('TweenService'):Create(game:GetService('Lighting'), TweenInfo.new(3), {ClockTime = 3.9}):Play()
            else
                game:GetService('TweenService'):Create(game:GetService('Lighting'), TweenInfo.new(3), {ClockTime = 13.5}):Play()
            end
        end
    end)
    task.defer(function()
        local u145 = nil

        local function u149()
            local _Trail = u145:FindFirstChild('Trail')

            if not _Trail then
                _Trail = Instance.new('Trail')
                _Trail.Name = 'Trail'
                _Trail.FaceCamera = true
                _Trail.Parent = u145
            end

            local _at1 = u145:FindFirstChild('at1')
            local _at2 = u145:FindFirstChild('at2')

            if _at1 and _at2 then
                _Trail.Attachment0 = _at1
                _Trail.Attachment1 = _at2
                _Trail.Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.new(1, 0, 0.02)),
                    ColorSequenceKeypoint.new(0.14, Color3.new(0.98, 1, 0)),
                    ColorSequenceKeypoint.new(0.3, Color3.new(0.07, 1, 0)),
                    ColorSequenceKeypoint.new(0.48, Color3.new(0, 0.98, 1)),
                    ColorSequenceKeypoint.new(0.69, Color3.new(0.03, 0, 1)),
                    ColorSequenceKeypoint.new(0.88, Color3.new(1, 0, 0.98)),
                    ColorSequenceKeypoint.new(1, Color3.new(1, 0, 0.02)),
                })
                _Trail.WidthScale = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0.5, 0),
                    NumberSequenceKeypoint.new(1, 0, 0),
                })
                _Trail.Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 0, 0),
                    NumberSequenceKeypoint.new(1, 1, 0),
                })
                _Trail.Enabled = true
            end
        end
        local function u152()
            local _Trail2 = u145:FindFirstChild('Trail')

            if not _Trail2 then
                u149()

                _Trail2 = u145:FindFirstChild('Trail')
            end
            if _Trail2 then
                _Trail2.Enabled = true
            end

            local _ff = u145:FindFirstChild('ff')

            if _ff then
                _ff.Enabled = false
            end
        end
        local function u155()
            local _Trail3 = u145:FindFirstChild('Trail')

            if _Trail3 then
                _Trail3.Enabled = false
            end

            local _ff2 = u145:FindFirstChild('ff')

            if _ff2 then
                _ff2.Enabled = true
            end
        end

        _RunService.RenderStepped:Connect(function()
            u145 = u5.getBall()

            if u145 then
                if u28 then
                    u152()
                else
                    u155()
                end
            end
        end)
    end)

    function getClosestEntityToMouse()
        local v156 = nil
        local _huge3 = math.huge
        local v158 = game.Players.LocalPlayer:GetMouse()

        if not workspace:FindFirstChild('Alive') then
            return nil
        end

        local v159, v160, v161 = pairs(workspace.Alive:GetChildren())

        while true do
            local v162

            v161, v162 = v159(v160, v161)

            if v161 == nil then
                break
            end
            if v162:IsA('Model') then
                local _HumanoidRootPart = v162:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart then
                    local v164 = _CurrentCamera:WorldToViewportPoint(_HumanoidRootPart.Position)
                    local _Magnitude3 = (Vector2.new(v164.X, v164.Y) - Vector2.new(v158.X, v158.Y)).Magnitude

                    if _Magnitude3 < _huge3 then
                        v156 = v162
                        _huge3 = _Magnitude3
                    end
                end
            end
        end

        return v156
    end

    task.defer(function()
        local _RunService3 = game:GetService('RunService')
        local _Players2 = game:GetService('Players')

        local function u174(p168, p169)
            local _Unit = (p169 - p168).Unit
            local v171 = Ray.new(p168, _Unit * 10)
            local v172, v173 = workspace:FindPartOnRay(v171, _LocalPlayer.Character)

            if v172 then
                return p168 + ((p169 - v173).Unit + Vector3.new(0, 0, 0.5)) * 10
            else
                return p169
            end
        end

        _RunService3.Heartbeat:Connect(function()
            if u29 and workspace.Alive:FindFirstChild(_LocalPlayer.Name) then
                local v175 = u5.getBall()

                if v175 and u16 then
                    local _HumanoidRootPart2 = u16:FindFirstChild('HumanoidRootPart')

                    if _HumanoidRootPart2 then
                        local v177 = tick()
                        local v178 = v177 % 4
                        local _Position = v175.Position
                        local v180 = _LocalPlayer:DistanceFromCharacter(_Position)
                        local _Position2 = _LocalPlayer.Character.PrimaryPart.Position
                        local _Position3 = _HumanoidRootPart2.Position
                        local v183 = _LocalPlayer:DistanceFromCharacter(_Position3)
                        local _LookVector = _HumanoidRootPart2.CFrame.LookVector
                        local _ = Vector3.zero
                        local _Humanoid = u16:FindFirstChildOfClass('Humanoid')

                        if _Humanoid and (_Humanoid:GetState() == Enum.HumanoidStateType.Jumping and _LocalPlayer.Character.Humanoid.FloorMaterial ~= Enum.Material.Air) then
                            _LocalPlayer.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
                        end
                        if (_Position - _Position2):Dot(_LocalPlayer.Character.PrimaryPart.CFrame.LookVector) >= -0.2 or v178 > 2 then
                            local v186

                            if u49.is_Spamming then
                                if v178 <= 2 then
                                    v186 = _Position3 + (_Position2 - _Position3).Unit * 8
                                else
                                    v186 = _Position3 - _LookVector * (math.random(8.5, 13.5) + v180 / math.random(8, 20))
                                end
                            else
                                local v187 = _Players2
                                local v188, v189, v190 = pairs(v187:GetPlayers())

                                while true do
                                    local v191

                                    v190, v191 = v188(v189, v190)

                                    if v190 == nil then
                                        break
                                    end
                                    if v191 ~= _LocalPlayer and workspace.Alive:FindFirstChild(v191.Name) then
                                        local _Character = v191.Character

                                        if _Character then
                                            _Character = v191.Character.PrimaryPart.Position
                                        end
                                        if _Character and (_Position2 - _Character).Magnitude < 10 then
                                            _Position2 = _Position2 + (_Position2 - _Character).Unit * 15
                                        end
                                    end
                                end

                                if v178 <= 2 then
                                    if v183 > 10 then
                                        v186 = _Position3 + (_Position2 - _Position3).Unit * 25
                                    else
                                        v186 = false
                                    end
                                else
                                    v186 = _Position3 - _LookVector * (math.random(8.5, 13.5) + v180 / math.random(8, 20))
                                end
                            end
                            if (_Position2 - _Position3).Magnitude < 8 then
                                v186 = _Position3 + (_Position2 - _Position3).Unit * 35
                            end
                            if v180 < 8 then
                                v186 = _Position2 + (_Position2 - _Position).Unit * 10
                            end

                            local v193 = u174(_Position2, v186)

                            walk_to(v193 + Vector3.new(math.sin(v177) * 10, 0, math.cos(v177) * 10))
                        end
                    else
                        walk_to(_LocalPlayer.Character.HumanoidRootPart.Position + Vector3.new(math.sin(tick()) * math.random(35, 50), 0, math.cos(tick()) * math.random(35, 50)))

                        return
                    end
                else
                    return
                end
            else
                return
            end
        end)
    end)
    task.defer(function()
        _RunService.Stepped:Connect(function()
            if u30 and workspace.Alive:FindFirstChild(_LocalPlayer.Name) then
                local v194 = u5.getBall()

                if not v194 then
                    return
                end

                local _Character2 = _LocalPlayer.Character
                local _Position4 = v194.Position
                local _ = (_Character2.HumanoidRootPart.Position - _Position4).Magnitude
                local v197 = game:GetService('Stats'):FindFirstChild('PerformanceStats'):FindFirstChild('Ping'):GetValue() or 0
                local v198 = math.clamp(15 + v197 / 50, 15, 50)
                local v199 = tick() * 2
                local v200 = _Position4 + Vector3.new(math.cos(v199) * v198, math.sin(v199) * 5, math.sin(v199) * v198)

                _Character2.HumanoidRootPart.CFrame = CFrame.new(v200, _Position4)
            end
        end)
    end)
    task.defer(function()
        _RunService.Heartbeat:Connect(function()
            local v201 = u5.getBall()

            if v201 and u31 then
                local _Character3 = _LocalPlayer.Character
                local _Position5 = v201.Position

                if u31 and v201:GetAttribute('target') == _LocalPlayer.Name and workspace.Alive:FindFirstChild(_LocalPlayer.Name) then
                    local v204 = _Position5 - (_Position5 - _Character3.HumanoidRootPart.Position).Unit * 10

                    _Character3.HumanoidRootPart.CFrame = CFrame.new(v204)
                end
            end
        end)
    end)

    local u205 = nil

    _RunService.Heartbeat:Connect(function()
        task.spawn(function()
            u205 = getClosestEntityToMouse()
        end)
    end)

    local u206 = tick() - u49.hit_Time

    _RunService.Heartbeat:Connect(function()
        u206 = tick() - u49.hit_Time
    end)
    task.spawn(function()
        _RunService.RenderStepped:Connect(function()
            if u20 and (workspace.Alive:FindFirstChild(_LocalPlayer.Name) and not u21) then
                if u16 and (workspace.Alive:FindFirstChild(u16.Name) and (u49.is_Spamming and (u49.hit_Count >= 1 and (_LocalPlayer.Character.PrimaryPart.Position - u16.HumanoidRootPart.Position).Magnitude <= u49.spam_Range)) and workspace.Alive:FindFirstChild(_LocalPlayer.Name)) then
                    task.spawn(function()
                        for _ = 1, u17 do
                            if u19 then
                                u13:FireServer(0, CFrame.new(_CurrentCamera.CFrame.Position, Vector3.new(math.random(-1000, 1000), math.random(0, 1000), math.random(100, 1000))), {
                                    [u205.Name] = u205.HumanoidRootPart.Position,
                                }, {
                                    u205.HumanoidRootPart.Position.X,
                                    u205.HumanoidRootPart.Position.Y,
                                }, false)
                            else
                                local v207, v208, v209, v210, v211, v212, v213, v214, v215, v216, v217, v218 = _CurrentCamera.CFrame:GetComponents()

                                u13:FireServer(0, CFrame.new(v207, v208, v209, v210, v211, v212, v213, v214, v215, v216, v217, v218), {
                                    [u205.Name] = u205.HumanoidRootPart.Position,
                                }, {
                                    u205.HumanoidRootPart.Position.X,
                                    u205.HumanoidRootPart.Position.Y,
                                }, false)
                            end
                        end
                    end)
                end
            else
                u49.hit_Count = 0
                u49.is_Spamming = false
                u49.last_target = nil
            end
        end)
        _RunService.Heartbeat:Connect(function()
            if u18 and (workspace.Alive:FindFirstChild(_LocalPlayer.Name) or u21) then
                local v219 = _Stats.Network.ServerStatsItem['Data Ping']:GetValue() / 10
                local u220

                if u21 then
                    u220 = u10()
                else
                    u220 = u5.getBall()
                end
                if u220 then
                    u220:GetAttributeChangedSignal('target'):Once(function()
                        u49.canParry = true
                    end)

                    if u220:GetAttribute('target') == _LocalPlayer.Name and u49.canParry then
                        u220:GetAttributeChangedSignal('from'):Once(function()
                            u49.last_target = workspace.Alive:FindFirstChild(u220:GetAttribute('from'))
                        end)
                        u42(_LocalPlayer.Character.PrimaryPart)

                        local _ = _LocalPlayer.Character.PrimaryPart.Position
                        local _Position6 = u220.Position
                        local _AssemblyLinearVelocity = u220.AssemblyLinearVelocity

                        if u220:FindFirstChild('zoomies') then
                            _AssemblyLinearVelocity = u220.zoomies.VectorVelocity
                        end

                        local _Unit2 = (_LocalPlayer.Character.PrimaryPart.Position - _Position6).Unit
                        local _Magnitude4 = (_LocalPlayer.Character.PrimaryPart.Position - _Position6).Magnitude
                        local v225 = _Unit2:Dot(_AssemblyLinearVelocity.Unit)
                        local _Magnitude5 = _AssemblyLinearVelocity.Magnitude

                        if _Magnitude5 < 25 then
                            u49.hit_Time = tick() * 10
                            u49.hit_Count = 0
                            u49.is_ball_Warping = false
                            u49.is_Spamming = false
                            u49.can_parry = true
                            u49.last_target = nil
                        end

                        local _ = _LocalPlayer.Character.PrimaryPart.Position
                        local _ = _LocalPlayer.Character.HumanoidRootPart.AssemblyLinearVelocity.Magnitude > 0
                        local u227 = math.min(_Magnitude5 / 1000, 0.1)
                        local _ = _Magnitude4 - v219 / 15.5 - _Magnitude5 / 3.5
                        local u228 = _LocalPlayer:DistanceFromCharacter(u16.HumanoidRootPart.Position)

                        _LocalPlayer:DistanceFromCharacter(u16.HumanoidRootPart.Position)

                        local u229 = math.min(u228 / 10000, 0.1)
                        local _Unit3 = (_LocalPlayer.Character.PrimaryPart.Position - u16.HumanoidRootPart.Position).Unit
                        local _AssemblyLinearVelocity2 = u16.HumanoidRootPart.AssemblyLinearVelocity
                        local v232 = _AssemblyLinearVelocity2.Magnitude > 0

                        if v232 then
                            math.max(_Unit3:Dot(_AssemblyLinearVelocity2.Unit), 0)
                        end

                        u49.spam_Range = math.clamp(math.max(math.max(v219 / 10, 15) + _Magnitude5 / 7.5, 8.4), 30, 1000)

                        local v233 = 3.3 - v219 / 100
                        local v234 = 5.3 - v219 / 100

                        u49.parry_Range = math.max(math.max(v219, 3.5) + _Magnitude5 / v233, v234)

                        if v232 then
                            u49.is_Spamming = u49.hit_Count > 1 or u228 <= u49.spam_Range and (_Magnitude4 < 10 and (10 < _Magnitude5 and (_AssemblyLinearVelocity.Y > -50 and v225 > 0.2)))
                        else
                            u49.is_Spamming = u49.hit_Count > 1 or u228 <= u49.spam_Range and (_Magnitude4 < 10 and (10 < _Magnitude5 and (_AssemblyLinearVelocity.Y > -50 and v225 > 0.2)))
                        end

                        math.abs(math.acos(_Unit2:Dot(_AssemblyLinearVelocity.Unit)))

                        if v225 < -0.2 then
                            u49.ball_Warping = tick()
                        end

                        task.spawn(function()
                            if tick() - u49.ball_Warping >= 0.15 + u229 - u227 or _Magnitude4 <= 10 then
                                u49.is_ball_Warping = false
                            else
                                if u49.last_target and ((_Position6 - u49.last_target.HumanoidRootPart.Position).Magnitude > 35.5 or u228 <= 12) then
                                    u49.is_ball_Warping = false
                                end

                                u49.is_ball_Warping = true
                            end
                        end)

                        if _AssemblyLinearVelocity.Y < -150 and u220:FindFirstChild('AeroDynamicSlash') then
                            task.wait(0.1)
                        end
                        if _Magnitude4 <= u49.parry_Range and (not u49.is_ball_Warping and (0 < _Magnitude5 and 0.1 < v225)) then
                            if u19 then
                                u13:FireServer(0, CFrame.new(_CurrentCamera.CFrame.Position, Vector3.new(math.random(-1000, 1000), math.random(0, 1000), math.random(100, 1000))), {
                                    [u205.Name] = u205.HumanoidRootPart.Position,
                                }, {
                                    u205.HumanoidRootPart.Position.X,
                                    u205.HumanoidRootPart.Position.Y,
                                }, false)
                            else
                                local v235, v236, v237, v238, v239, v240, v241, v242, v243, v244, v245, v246 = _CurrentCamera.CFrame:GetComponents()

                                u13:FireServer(0, CFrame.new(v235, v236, v237, v238, v239, v240, v241, v242, v243, v244, v245, v246), {
                                    [u205.Name] = u205.HumanoidRootPart.Position,
                                }, {
                                    u205.HumanoidRootPart.Position.X,
                                    u205.HumanoidRootPart.Position.Y,
                                }, false)
                            end

                            u49.hit_Count = u49.hit_Count + 1

                            task.delay(0.55 + v219 / 100, function()
                                u49.hit_Count = u49.hit_Count - 1
                            end)

                            u49.hit_Time = tick()
                            u49.canParry = false
                        end

                        task.spawn(function()
                            repeat
                                _RunService.PreRender:Wait()
                            until tick() - u49.hit_Time >= 1

                            u49.canParry = true
                        end)
                    end
                else
                    u49.hit_Time = tick() * 10
                    u49.hit_Count = 0
                    u49.is_ball_Warping = false
                    u49.is_Spamming = false
                    u49.canParry = true
                    u49.last_target = nil

                    return
                end
            else
                u49.hit_Time = tick() * 10
                u49.hit_Count = 0
                u49.is_ball_Warping = false
                u49.is_Spamming = false
                u49.canParry = true
                u49.last_target = nil

                return
            end
        end)
    end)

    local v247 = loadstring(game:HttpGet('https://github.com/dawid-scripts/Fluent/releases/latest/download/main.lua'))()

    loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/SaveManager.lua'))()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/dawid-scripts/Fluent/master/Addons/InterfaceManager.lua'))()

    local v248 = v247:CreateWindow({
        Title = 'Triple V1',
        SubTitle = 'By Triple',
        TabWidth = 160,
        Size = UDim2.fromOffset(500, 320),
        Acrylic = true,
        Theme = 'Amethyst',
        MinimizeKey = Enum.KeyCode.End,
    })
    local v249 = {
        Main = v248:AddTab({
            Title = 'Main',
            Icon = 'home',
        }),
        Discord = v248:AddTab({
            Title = 'Discord',
            Icon = 'clock',
        }),
        Credits = v248:AddTab({
            Title = 'Credits',
            Icon = 'user',
        }),
    }
    local _ = v247.Options
    local _Main = v249.Main

    _Main:AddToggle('Auto Parry', {
        Title = 'Auto Parry',
        Description = '\u{fffd}\u{fffd} Main Parry',
        Default = false,
        Callback = function(p251)
            u18 = p251
            u20 = p251
        end,
    })
    _Main:AddToggle('Visualizer', {
        Title = 'Visualizer',
        Description = '\u{fffd}\u{fffd} View Part',
        Default = false,
        Callback = function(p252)
            u23 = p252
        end,
    })
    ManualSpam()
    _Main:AddToggle('Manual Spam', {
        Title = 'Manual Spam',
        Description = '\u{fffd}\u{fffd} Manual Spam',
        Default = false,
        Callback = function(p253)
            if p253 then
                ManualSpam()
            else
                ManualSpam()
            end
        end,
    })
    _Main:AddToggle('Auto Curve', {
        Title = 'Auto Curve',
        Description = '\u{fffd}\u{fffd} Turn on this to hit the ball curve',
        Default = false,
        Callback = function(p254)
            u19 = p254
        end,
    })
    _Main:AddToggle('Anti Spam Curve', {
        Title = 'Anti Spam Curve',
        Description = '\u{fffd}\u{fffd} Might Not Work',
        Default = false,
        Callback = function(p255)
            u22 = p255
        end,
    })
    _Main:AddToggle('Auto Farm', {
        Title = 'Auto Farm',
        Description = '\u{fffd}\u{fffd} Not 100% win',
        Default = false,
        Callback = function(p256)
            u30 = p256
        end,
    })
    _Main:AddToggle('AI', {
        Title = 'AI (May Work)',
        Description = '\u{fffd}\u{fffd} Automatic play it for you',
        Default = false,
        Callback = function(p257)
            u29 = p257
        end,
    })
    _Main:AddToggle('Tp Hit', {
        Title = 'Tp Hit',
        Description = '\u{fffd}\u{fffd} Tp when ball coming towards you',
        Default = false,
        Callback = function(p258)
            u31 = p258
        end,
    })
    v249.Main:AddSlider('Slider', {
        Title = 'Spam Speed',
        Description = '\u{fffd}\u{fffd} This adjust your Spam speeds',
        Default = 20,
        Min = 0,
        Max = 100,
        Rounding = 1,
        Callback = function(p259)
            u17 = p259
        end,
    })

    local _ = v249.Discord

    v249.Discord:AddParagraph({
        Title = 'Join Discord For Update Informatiom',
        Content = 'https://discord.com/invite/7suqb45QZk',
    })

    local _ = v249.Credits

    v249.Credits:AddParagraph({
        Title = 'Owner',
        Content = 'Triple',
    })
    v249.Credits:AddParagraph({
        Title = 'Auto Parry And Other',
        Content = 'Kia_Ainsleyy',
    })
    v249.Credits:AddParagraph({
        Title = 'helper',
        Content = 'Fade and Kia_Ainsleyy',
    })

    local _ScreenGui = Instance.new('ScreenGui')
    local _ImageButton = Instance.new('ImageButton')
    local _UICorner3 = Instance.new('UICorner')

    _ScreenGui.Parent = game.CoreGui
    _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    _ImageButton.Parent = _ScreenGui
    _ImageButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _ImageButton.BorderSizePixel = 0
    _ImageButton.Position = UDim2.new(0.120833337, 0, 0.0952890813, 0)
    _ImageButton.Size = UDim2.new(0, 50, 0, 50)
    _ImageButton.Image = 'rbxassetid://18884550848'
    _ImageButton.Draggable = true
    _UICorner3.Parent = _ImageButton

    _ImageButton.MouseButton1Click:Connect(function()
        game:GetService('VirtualInputManager'):SendKeyEvent(true, Enum.KeyCode.End, false, game)
    end)
    print('loading succesfull by Triple')
end
