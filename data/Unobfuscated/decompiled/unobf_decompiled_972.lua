
ignore = '\ngetgenv().ControlType = "Controller"\ngetgenv().ControlType = "Tester"\ngetgenv().ControlType = "Controlled"\n'

if getgenv().ControlType == 'Controller' or (getgenv().ControlType == 'Tester' or getgenv().ControlType == 'Controlled') then
    loadstring(game:HttpGet('https://raw.githubusercontent.com/yes1nt/yes/refs/heads/main/Resources2'))()

    local function u16(p1)
        local v2 = (p1 == nil and 0 or p1) + 0
        local _RunService = game:GetService('RunService')
        local u4 = {}
        local _BindableEvent = Instance.new('BindableEvent')
        local u6 = _RunService.Stepped:Connect(function()
            _BindableEvent:Fire()
        end)
        local v7 = _RunService.RenderStepped:Connect(function()
            _BindableEvent:Fire()
        end)

        table.insert(u4, v7)

        local v8 = _RunService.Heartbeat:Connect(function(_)
            _BindableEvent:Fire()
        end)

        table.insert(u4, v8)
        task.spawn(function()
            while u6.Connected and task.wait() do
                _BindableEvent:Fire()
            end
        end)
        task.spawn(function()
            while u6.Connected and wait() do
                _BindableEvent:Fire()
            end
        end)
        task.spawn(function()
            repeat
                task.wait()
            until not u6.Connected

            _BindableEvent:Destroy()

            local v9, v10, v11 = pairs(u4)

            while true do
                local v12

                v11, v12 = v9(v10, v11)

                if v11 == nil then
                    break
                end

                v12:Disconnect()
            end
        end)

        if v2 == 0 then
            _BindableEvent.Event:Wait()

            local v13 = u6

            u6.Disconnect(v13)

            return true
        end

        local v14 = tick()
        local v15 = u6

        repeat
            _BindableEvent.Event:Wait()
        until v2 < tick() - v14

        v15:Disconnect()

        return true
    end

    local u17 = {
        {
            position = Vector3.new(100, 69000, 69000),
            action = 'Death',
        },
        {
            position = Vector3.new(200, 69000, 69000),
            action = 'Freeze',
        },
        {
            position = Vector3.new(300, 69000, 69000),
            action = 'Moonwalk',
        },
        {
            position = Vector3.new(400, 69000, 69000),
            action = 'Lay',
        },
        {
            position = Vector3.new(500, 69000, 69000),
            action = 'Self Mock',
        },
        {
            position = Vector3.new(600, 69000, 69000),
            action = 'Fake Ban',
        },
    }

    local function u23(p18)
        local v19, v20, v21 = pairs(u17)

        while true do
            local v22

            v21, v22 = v19(v20, v21)

            if v21 == nil then
                break
            end
            if v22.action == p18 then
                return v22.position
            end
        end
    end

    local _Part = Instance.new('Part')

    local function u27(p25, p26)
        return (p25 - p26).Magnitude
    end

    local _Players = game:GetService('Players')
    local _LocalPlayer = _Players.LocalPlayer
    local u30 = _LocalPlayer.Character or _Players.LocalPlayer.CharacterAdded:Wait()

    _Players.LocalPlayer.CharacterAdded:Connect(function(p31)
        u30 = p31
    end)
    task.spawn(function()
        if (getgenv().ControlType == 'Tester' or getgenv().ControlType == 'Controlled') and not getgenv().Controlled then
            getgenv().Controlled = true

            while task.wait() do
                pcall(function()
                    u30 = _LocalPlayer.Character or _Players.LocalPlayer.CharacterAdded:Wait()

                    while task.wait() do
                        local function v74(p32)
                            if getgenv().ControlType ~= 'Tester' then
                                if getgenv().ControlType == 'Controlled' then
                                    local function u35()
                                        local _Humanoid = u30.Humanoid
                                        local v34 = Vector3.new(_Humanoid.MoveDirection.X, 0, _Humanoid.MoveDirection.Z)

                                        if v34.Magnitude <= 0 then
                                            return Vector3.new(0, 0, 0)
                                        else
                                            return v34.Unit
                                        end
                                    end
                                    local function u41(p36)
                                        local v37, v38, v39 = pairs(u30.Humanoid:GetPlayingAnimationTracks())

                                        while true do
                                            local v40

                                            v39, v40 = v37(v38, v39)

                                            if v39 == nil then
                                                break
                                            end
                                            if v40.Animation.AnimationId ~= p36 then
                                                v40:Stop()
                                            end
                                        end
                                    end
                                    local function v53()
                                        task.spawn(function()
                                            local _CFrame = u30.HumanoidRootPart.CFrame
                                            local u43 = false
                                            local u44 = false

                                            local function u46()
                                                local _Part2 = Instance.new('Part', workspace)

                                                _Part2.CFrame = _CFrame
                                                game.Workspace.CurrentCamera.CameraSubject = _Part2

                                                _Part2:destroy()
                                            end

                                            u30.Humanoid.Died:Connect(function()
                                                u43 = true
                                                u44 = true

                                                task.wait()
                                                u46()
                                            end)

                                            local v47 = u46

                                            while not u44 do
                                                u43 = false

                                                local u48 = true

                                                task.spawn(function()
                                                    task.wait(0.5)

                                                    u48 = false
                                                end)

                                                local u49 = u43
                                                local v50 = u48

                                                while u16() and v50 do
                                                    v47()

                                                    local v51 = CFrame.new(0, 0, 0)

                                                    local function v52()
                                                        return math.random(-100000, 100000)
                                                    end

                                                    u30.HumanoidRootPart.CFrame = v51 + Vector3.new(v52(), 69000, v52())
                                                end

                                                task.spawn(function()
                                                    task.wait(0.5)

                                                    u49 = true
                                                end)

                                                while u16() and not u49 do
                                                    v47()

                                                    u30.HumanoidRootPart.CFrame = CFrame.new(Vector3.new(0, 0, 0).Unit)
                                                end
                                            end
                                        end)
                                    end
                                    local function v58(p54)
                                        task.spawn(function()
                                            local u55 = false

                                            task.spawn(function()
                                                task.wait(p54)

                                                u55 = true
                                            end)

                                            local v56 = u55
                                            local v57 = nil

                                            while u16() and not v56 do
                                                if u30:FindFirstChild('HumanoidRootPart') then
                                                    if v57 == nil then
                                                        v57 = u30.HumanoidRootPart.CFrame
                                                    end

                                                    u30.HumanoidRootPart.CFrame = v57
                                                end
                                            end
                                        end)
                                    end
                                    local function v62(p59)
                                        task.spawn(function()
                                            local u60 = false

                                            task.spawn(function()
                                                task.wait(p59)

                                                u60 = true
                                            end)

                                            local v61 = u60

                                            while u16() and not v61 do
                                                if u30:FindFirstChild('HumanoidRootPart') then
                                                    u30.HumanoidRootPart.CFrame = u30.HumanoidRootPart.CFrame - u35() * 0.8
                                                end
                                            end
                                        end)
                                    end
                                    local function v69(p63)
                                        task.spawn(function()
                                            local u64 = false

                                            task.spawn(function()
                                                task.wait(p63)

                                                u64 = true
                                            end)
                                            u41()

                                            local v66 = u30.Humanoid.Animator.AnimationPlayed:Connect(function(p65)
                                                p65:Stop()
                                            end)
                                            local v67 = u64
                                            local v68 = nil

                                            while u16() and not v67 do
                                                if u30:FindFirstChild('HumanoidRootPart') then
                                                    if v68 == nil then
                                                        v68 = u30.HumanoidRootPart.Position
                                                    end

                                                    u30.HumanoidRootPart.CFrame = CFrame.lookAt(v68 - Vector3.new(0, 2, 0), v68 + Vector3.new(0, 1, 0))
                                                    u30.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
                                                end
                                            end

                                            v66:Disconnect()
                                        end)
                                    end
                                    local function v72()
                                        local v70 = {
                                            'I like men.',
                                            'I am stupid.',
                                            'I have no life.',
                                            'I am a walking L.',
                                            'I belong in the trash.',
                                            'My skill issue is terminal.',
                                        }
                                        local v71 = v70[math.random(1, #v70)]

                                        if game:GetService('TextChatService').ChatVersion ~= Enum.ChatVersion.LegacyChatService then
                                            game:GetService('TextChatService').ChatInputBarConfiguration.TargetTextChannel:SendAsync(v71)
                                        else
                                            game:GetService('ReplicatedStorage'):FindFirstChild('DefaultChatSystemChatEvents').SayMessageRequest:FireServer(v71, 'All')
                                        end
                                    end
                                    local function v73()
                                        task.spawn(function()
                                            pcall(function() end)
                                            task.wait(0.5)
                                            _LocalPlayer:Kick('You have been banned from the game.')
                                        end)
                                    end

                                    if p32.action ~= 'Death' then
                                        if p32.action ~= 'Freeze' then
                                            if p32.action ~= 'Moonwalk' then
                                                if p32.action ~= 'Lay' then
                                                    if p32.action ~= 'Self Mock' then
                                                        if p32.action == 'Fake Ban' then
                                                            v73()
                                                            task.wait()
                                                        end
                                                    else
                                                        v72()
                                                        task.wait()
                                                    end
                                                else
                                                    v69(7)
                                                    task.wait(7)
                                                end
                                            else
                                                v62(10)
                                                task.wait(10)
                                            end
                                        else
                                            v58(10)
                                            task.wait(10)
                                        end
                                    else
                                        v53()
                                        task.wait()
                                    end
                                end
                            else
                                print('Ran ' .. p32.action)

                                _Part.CFrame = CFrame.new(0, 0, 0)

                                task.wait(2)
                            end
                        end

                        local v75, v76, v77 = pairs(game:GetService('Players'):GetPlayers())

                        while true do
                            local v78

                            v77, v78 = v75(v76, v77)

                            if v77 == nil then
                                break
                            end
                            if v78 ~= game:GetService('Players').LocalPlayer and v78.Character and v78.Character:FindFirstChild('HumanoidRootPart') then
                                local v79, v80, v81 = pairs(u17)

                                while true do
                                    local v82

                                    v81, v82 = v79(v80, v81)

                                    if v81 == nil then
                                        break
                                    end
                                    if u27(v78.Character.HumanoidRootPart.Position, u23(v82.action)) < 5 then
                                        v74(v82)
                                    end
                                end
                            end
                        end

                        if getgenv().ControlType == 'Tester' then
                            local v83, v84, v85 = pairs(u17)

                            while true do
                                local v86

                                v85, v86 = v83(v84, v85)

                                if v85 == nil then
                                    break
                                end
                                if u27(_Part.Position, u23(v86.action)) < 5 then
                                    v74(v86)
                                end
                            end
                        end
                    end
                end)
            end
        end
    end)

    function createSimpleUILibrary(p87)
        local _ScreenGui = Instance.new('ScreenGui')

        _ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

        local _Frame = Instance.new('Frame')

        _Frame.Size = UDim2.new(0, 220, 0, 150)
        _Frame.Position = UDim2.new(0.5, -110, 0.5, -75)
        _Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        _Frame.BorderSizePixel = 1
        _Frame.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _Frame.Parent = _ScreenGui

        local _ScrollingFrame = Instance.new('ScrollingFrame')

        _ScrollingFrame.Size = UDim2.new(1, 0, 1, -30)
        _ScrollingFrame.Position = UDim2.new(0, 0, 0, 30)
        _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 1, 0)
        _ScrollingFrame.ScrollBarThickness = 6
        _ScrollingFrame.BackgroundTransparency = 1
        _ScrollingFrame.BorderSizePixel = 1
        _ScrollingFrame.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _ScrollingFrame.Parent = _Frame

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Size = UDim2.new(1, 0, 0, 25)
        _TextLabel.Text = p87 or ''
        _TextLabel.Font = Enum.Font.SourceSansBold
        _TextLabel.TextSize = 20
        _TextLabel.BackgroundTransparency = 0.5
        _TextLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.BorderSizePixel = 1
        _TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
        _TextLabel.Parent = _Frame

        local _UserInputService = game:GetService('UserInputService')
        local u93 = nil
        local u94 = nil
        local u95 = nil
        local u96 = nil

        local function u99(p97)
            local v98 = p97.Position - u95

            _Frame.Position = UDim2.new(u96.X.Scale, u96.X.Offset + v98.X, u96.Y.Scale, u96.Y.Offset + v98.Y)
        end

        _TextLabel.InputBegan:Connect(function(p100)
            if p100.UserInputType == Enum.UserInputType.MouseButton1 or p100.UserInputType == Enum.UserInputType.Touch then
                u93 = true
                u95 = p100.Position
                u96 = _Frame.Position

                p100.Changed:Connect(function()
                    if p100.UserInputState == Enum.UserInputState.End then
                        u93 = false
                    end
                end)
            end
        end)
        _TextLabel.InputChanged:Connect(function(p101)
            if p101.UserInputType == Enum.UserInputType.MouseMovement or p101.UserInputType == Enum.UserInputType.Touch then
                u94 = p101
            end
        end)
        _UserInputService.InputChanged:Connect(function(p102)
            if p102 == u94 and u93 then
                u99(p102)
            end
        end)

        local _UIListLayout = Instance.new('UIListLayout')

        _UIListLayout.Padding = UDim.new(0, 0)
        _UIListLayout.Parent = _ScrollingFrame

        game.Players.LocalPlayer.Character.Humanoid.Died:Once(function()
            _ScreenGui:Destroy()
        end)

        return {
            mainFrame = _ScreenGui,
            createTitle = createTitle,
            createButton = function(p104, p105)
                local _TextButton = Instance.new('TextButton')

                _TextButton.Size = UDim2.new(1, 0, 0, 30)
                _TextButton.Text = p104
                _TextButton.Font = Enum.Font.SourceSansBold
                _TextButton.TextSize = 18
                _TextButton.BackgroundColor3 = Color3.fromRGB(128, 128, 128)
                _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton.BorderSizePixel = 1
                _TextButton.BorderColor3 = Color3.fromRGB(0, 0, 0)

                _TextButton.MouseButton1Click:Connect(p105)

                _TextButton.Parent = _ScrollingFrame
                _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _ScrollingFrame.UIListLayout.AbsoluteContentSize.Y)

                _TextButton.AncestryChanged:Once(function()
                    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _ScrollingFrame.UIListLayout.AbsoluteContentSize.Y)
                end)

                return _TextButton, {
                    Click = function()
                        if p105 then
                            p105()
                        end
                    end,
                }
            end,
            createToggle = function(p107, p108)
                local _TextButton2 = Instance.new('TextButton')

                _TextButton2.Size = UDim2.new(1, 0, 0, 30)
                _TextButton2.BackgroundColor3 = Color3.fromRGB(128, 128, 128)
                _TextButton2.BorderSizePixel = 1
                _TextButton2.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _TextButton2.AutoButtonColor = false
                _TextButton2.Text = ''
                _TextButton2.Parent = _ScrollingFrame
                _TextButton2.Parent = _ScrollingFrame
                _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _ScrollingFrame.UIListLayout.AbsoluteContentSize.Y)

                _TextButton2.AncestryChanged:Once(function()
                    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _ScrollingFrame.UIListLayout.AbsoluteContentSize.Y)
                end)

                local _TextLabel2 = Instance.new('TextLabel')

                _TextLabel2.Size = UDim2.new(0.8, 0, 1, 0)
                _TextLabel2.Position = UDim2.new(0, 5, 0, 0)
                _TextLabel2.Text = p107
                _TextLabel2.Font = Enum.Font.SourceSansBold
                _TextLabel2.TextSize = 18
                _TextLabel2.BackgroundTransparency = 1
                _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel2.Parent = _TextButton2

                local _Frame2 = Instance.new('Frame')

                _Frame2.Size = UDim2.new(0, 44, 0, 22)
                _Frame2.Position = UDim2.new(0.7, 10, 0.5, -10)
                _Frame2.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
                _Frame2.BorderSizePixel = 1
                _Frame2.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _Frame2.Parent = _TextButton2

                local _Frame3 = Instance.new('Frame')

                _Frame3.Size = UDim2.new(0, 20, 0, 20)
                _Frame3.Position = UDim2.new(0, 2, 0.5, -10)
                _Frame3.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                _Frame3.BorderSizePixel = 1
                _Frame3.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _Frame3.Parent = _Frame2

                local u113 = false

                _TextButton2.MouseButton1Click:Connect(function()
                    u113 = not u113
                    _Frame3.BackgroundColor3 = u113 and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)

                    if u113 then
                        game:GetService('TweenService'):Create(_Frame3, TweenInfo.new(0.2), {
                            Position = UDim2.new(0, 22, 0.5, -10),
                        }):Play()
                    else
                        game:GetService('TweenService'):Create(_Frame3, TweenInfo.new(0.2), {
                            Position = UDim2.new(0, 2, 0.5, -10),
                        }):Play()
                    end
                    if p108 then
                        p108(u113)
                    end
                end)

                return _TextButton2, {
                    On = function()
                        if not u113 then
                            u113 = true
                            _Frame3.BackgroundColor3 = Color3.fromRGB(0, 255, 0)

                            game:GetService('TweenService'):Create(_Frame3, TweenInfo.new(0.2), {
                                Position = UDim2.new(0, 22, 0.5, -10),
                            }):Play()

                            if p108 then
                                p108(u113)
                            end
                        end
                    end,
                    Off = function()
                        if u113 then
                            u113 = false
                            _Frame3.BackgroundColor3 = Color3.fromRGB(255, 0, 0)

                            game:GetService('TweenService'):Create(_Frame3, TweenInfo.new(0.2), {
                                Position = UDim2.new(0, 2, 0.5, -10),
                            }):Play()

                            if p108 then
                                p108(u113)
                            end
                        end
                    end,
                    State = function()
                        return u113
                    end,
                }
            end,
            createTextBox = function(p114, p115)
                local _TextButton3 = Instance.new('TextButton')

                _TextButton3.Size = UDim2.new(1, 0, 0, 30)
                _TextButton3.Text = ' '
                _TextButton3.BackgroundColor3 = Color3.fromRGB(128, 128, 128)
                _TextButton3.BorderSizePixel = 1
                _TextButton3.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _TextButton3.Parent = _ScrollingFrame
                _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _ScrollingFrame.UIListLayout.AbsoluteContentSize.Y)

                _TextButton3.AncestryChanged:Once(function()
                    _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 0, _ScrollingFrame.UIListLayout.AbsoluteContentSize.Y)
                end)

                local _TextBox = Instance.new('TextBox')

                _TextBox.Size = UDim2.new(1, 0, 1, 0)
                _TextBox.Position = UDim2.new(0, 2, 0, 2)
                _TextBox.PlaceholderText = p114 or 'Enter text'
                _TextBox.Text = p114 or 'Enter text'
                _TextBox.Font = Enum.Font.SourceSansBold
                _TextBox.TextSize = 18
                _TextBox.BackgroundColor3 = Color3.fromRGB(128, 128, 128)
                _TextBox.BorderSizePixel = 0
                _TextBox.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextBox.TextTransparency = 0
                _TextBox.Parent = _TextButton3

                _TextBox.FocusLost:Connect(function(p118)
                    if p118 and p115 then
                        p115(_TextBox.Text)
                    end
                end)

                return _TextButton3
            end,
        }
    end

    if getgenv().ControlType == 'Tester' or getgenv().ControlType == 'Controller' then
        local _TesterAdminUI = createSimpleUILibrary('Tester Admin UI')
        local v120, v121, v122 = pairs(u17)
        local u123 = u30

        while true do
            local u124

            v122, u124 = v120(v121, v122)

            if v122 == nil then
                break
            end

            _TesterAdminUI.createButton(u124.action, function()
                if getgenv().ControlType ~= 'Tester' then
                    if getgenv().ControlType == 'Controller' then
                        local v125 = tick()
                        local _CFrame2 = u123.HumanoidRootPart.CFrame

                        while task.wait() and tick() - v125 < 0.5 do
                            u123.HumanoidRootPart.CFrame = CFrame.new(u23(u124.action))
                        end

                        u123.HumanoidRootPart.CFrame = _CFrame2
                    end
                else
                    _Part.CFrame = CFrame.new(u23(u124.action))

                    print(tostring(_Part.Position))
                end
            end)
        end
    end
end
