
local _Name = game.Players.LocalPlayer.Name
local v2 = loadstring(game:HttpGet('https://raw.githubusercontent.com/deeeity/mercury-lib/master/src.lua'))()
local v3 = v2:Create({
    Name = 'The Group Hub',
    Size = UDim2.fromOffset(600, 400),
    Theme = v2.Themes.Dark,
    Link = 'https://github.com/deeeity/mercury-lib',
})

v3:Notification({
    Title = 'Alert',
    Text = 'You are logged in as' .. _Name .. '!',
    Duration = 3,
    Callback = function() end,
})

local v4 = v3:Tab({
    Name = 'Main',
    Icon = 'rbxassetid://8569322835',
})

v4:Button({
    Name = 'Fly {X}',
    Description = nil,
    Callback = function()
        local _LocalPlayer = game.Players.LocalPlayer
        local v6 = _LocalPlayer:GetMouse()
        local u7 = game.Players.LocalPlayer.Character.Humanoid or game.Players.LocalPlayer.Character.humanoid

        localplayer = _LocalPlayer

        if workspace:FindFirstChild('Core') then
            workspace.Core:Destroy()
        end

        local _Part = Instance.new('Part')

        _Part.Name = 'Core'
        _Part.Size = Vector3.new(0.05, 0.05, 0.05)

        spawn(function()
            _Part.Parent = workspace

            local _Weld = Instance.new('Weld', _Part)

            _Weld.Part0 = _Part
            _Weld.Part1 = localplayer.Character.LowerTorso
            _Weld.C0 = CFrame.new(0, 0, 0)
        end)
        workspace:WaitForChild('Core')

        local _Core = workspace.Core

        flying = true

        local u11 = 10
        local u12 = {
            a = false,
            d = false,
            w = false,
            s = false,
        }
        local u13 = nil
        local u14 = nil

        local function u18()
            local _BodyPosition = Instance.new('BodyPosition', _Core)
            local _BodyGyro = Instance.new('BodyGyro', _Core)

            _BodyPosition.Name = 'EPIXPOS'
            _BodyPosition.maxForce = Vector3.new(math.huge, math.huge, math.huge)
            _BodyPosition.position = _Core.Position
            _BodyGyro.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
            _BodyGyro.cframe = _Core.CFrame

            while true do
                wait()

                u7.PlatformStand = true

                local v17 = _BodyGyro.cframe - _BodyGyro.cframe.p + _BodyPosition.position

                if not (u12.w or (u12.s or (u12.a or u12.d))) then
                    u11 = 5
                end
                if u12.w then
                    v17 = v17 + workspace.CurrentCamera.CoordinateFrame.lookVector * u11
                    u11 = u11 + 0
                end
                if u12.s then
                    v17 = v17 - workspace.CurrentCamera.CoordinateFrame.lookVector * u11
                    u11 = u11 + 0
                end
                if u12.d then
                    v17 = v17 * CFrame.new(u11, 0, 0)
                    u11 = u11 + 0
                end
                if u12.a then
                    v17 = v17 * CFrame.new(-u11, 0, 0)
                    u11 = u11 + 0
                end
                if u11 > 10 then
                    u11 = 5
                end

                _BodyPosition.position = v17.p

                if u12.w then
                    _BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame * CFrame.Angles(-math.rad(u11 * 0), 0, 0)
                elseif u12.s then
                    _BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame * CFrame.Angles(math.rad(u11 * 0), 0, 0)
                else
                    _BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame
                end
                if flying == false then
                    if _BodyGyro then
                        _BodyGyro:Destroy()
                    end
                    if _BodyPosition then
                        _BodyPosition:Destroy()
                    end

                    flying = false
                    u7.PlatformStand = false
                    u11 = 10

                    return
                end
            end
        end

        u13 = v6.KeyDown:connect(function(p19)
            if _Core and _Core.Parent then
                if p19 == 'w' then
                    u12.w = true
                elseif p19 == 's' then
                    u12.s = true
                elseif p19 == 'a' then
                    u12.a = true
                elseif p19 == 'd' then
                    u12.d = true
                elseif p19 == 'x' then
                    if flying ~= true then
                        flying = true

                        u18()
                    else
                        flying = false
                    end
                end
            else
                flying = false

                u13:disconnect()
                u14:disconnect()
            end
        end)
        u14 = v6.KeyUp:connect(function(p20)
            if p20 == 'w' then
                u12.w = false
            elseif p20 == 's' then
                u12.s = false
            elseif p20 == 'a' then
                u12.a = false
            elseif p20 == 'd' then
                u12.d = false
            end
        end)

        u18()
    end,
})
v4:Button({
    Name = 'Aimlock {Q}',
    Description = nil,
    Callback = function()
        local _CurrentCamera = game:GetService('Workspace').CurrentCamera
        local u22 = falseWD
        local u23 = game.Players.LocalPlayer:GetMouse()
        local _Part2 = Instance.new('Part', game.Workspace)

        function makemarker(p25, p26, p27, p28, p29)
            local _BillboardGui = Instance.new('BillboardGui', p25)

            _BillboardGui.Name = 'PP'
            _BillboardGui.Adornee = p26
            _BillboardGui.Size = UDim2.new(p28, p29, p28, p29)
            _BillboardGui.AlwaysOnTop = true

            local _Frame = Instance.new('Frame', _BillboardGui)

            _Frame.Size = UDim2.new(1, 0, 1, 0)
            _Frame.BackgroundTransparency = 0
            _Frame.BackgroundColor3 = p27
            Instance.new('UICorner', _Frame).CornerRadius = UDim.new(50, 50)

            return _BillboardGui
        end

        local v32 = game.Players:GetPlayers()

        function noob(p33)
            repeat
                wait()
            until p33.Character

            local u34 = makemarker(guimain, p33.Character:WaitForChild('HumanoidRootPart'), Color3.fromRGB(107, 184, 255), 0.3, 3)

            u34.Name = p33.Name

            p33.CharacterAdded:connect(function(p35)
                u34.Adornee = p35:WaitForChild('HumanoidRootPart')
            end)
            spawn(function()
                while wait() do
                    if p33.Character then
                        local v36 = p33

                        TextLabel.Text = p33.Name .. tostring(v36:WaitForChild('leaderstats').Wanted.Value) .. ' | ' .. tostring(math.floor(p33.Character:WaitForChild('Humanoid').Health))
                    end
                end
            end)
        end

        local u37 = nil
        local u38 = 0.1377

        for v39 = 1, #v32 do
            if v32[v39] ~= game.Players.LocalPlayer then
                noob(v32[v39])
            end
        end

        game.Players.PlayerAdded:connect(function(p40)
            noob(p40)
        end)
        spawn(function()
            _Part2.Anchored = true
            _Part2.CanCollide = false
            _Part2.Size = Vector3.new(8, 8, 8)
            _Part2.Transparency = 0.75

            makemarker(_Part2, _Part2, Color3.fromRGB(255, 0, 0), 0.4, 0)
        end)
        u23.KeyDown:Connect(function(p41)
            if p41 == 'q' then
                if u22 then
                    u22 = false
                    guimain[u37.Name].Frame.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                else
                    u22 = true
                    u37 = getClosestPlayerToCursor()
                    guimain[u37.Name].Frame.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
                end
            end
        end)

        function getClosestPlayerToCursor()
            local _huge = math.huge
            local v43, v44, v45 = pairs(game.Players:GetPlayers())
            local v46 = nil

            while true do
                local v47

                v45, v47 = v43(v44, v45)

                if v45 == nil then
                    break
                end
                if v47 ~= game.Players.LocalPlayer and v47.Character and (v47.Character:FindFirstChild('Humanoid') and v47.Character.Humanoid.Health ~= 0 and v47.Character:FindFirstChild('HumanoidRootPart')) then
                    local v48 = _CurrentCamera:WorldToViewportPoint(v47.Character.PrimaryPart.Position)
                    local _magnitude = (Vector2.new(v48.X, v48.Y) - Vector2.new(u23.X, u23.Y)).magnitude

                    if _magnitude < _huge then
                        v46 = v47
                        _huge = _magnitude
                    end
                end
            end

            return v46
        end

        game:GetService('RunService').Stepped:connect(function()
            if u22 and u37.Character and u37.Character:FindFirstChild('HumanoidRootPart') then
                _Part2.CFrame = CFrame.new(u37.Character.HumanoidRootPart.Position + u37.Character.HumanoidRootPart.Velocity * u38)
            else
                _Part2.CFrame = CFrame.new(0, 9999, 0)
            end
        end)

        local v50 = getrawmetatable(game)
        local ___namecall = v50.__namecall

        setreadonly(v50, false)

        v50.__namecall = newcclosure(function(...)
            local v52 = {...}

            if not u22 or (getnamecallmethod() ~= 'FireServer' or v52[2] ~= 'UpdateMousePos') then
                return ___namecall(...)
            end

            v52[3] = u37.Character.HumanoidRootPart.Position + u37.Character.HumanoidRootPart.Velocity * u38

            return ___namecall(unpack(v52))
        end)
    end,
})
v4:Button({
    Name = 'Trash talk {J}',
    Description = nil,
    Callback = function()
        local u53 = {
            'You play like your paralysed',
            'Sleep Well',
            'im not locking ur just bad',
            'kid im not locking ur just bad',
            'sad',
            'sonned',
            'you looked tired',
            'Imagine dying',
            'ezzz',
            'Im getting bored this is too easy',
            'The Group Hub On Top',
        }
        local _LocalPlayer2 = game.Players.LocalPlayer
        local u55 = 'j'
        local _SayMessageRequest = game.ReplicatedStorage.DefaultChatSystemChatEvents.SayMessageRequest

        _LocalPlayer2:GetMouse().KeyDown:connect(function(p57)
            if p57 == u55 then
                _SayMessageRequest:FireServer(u53[math.random(#u53)], 'All')
            end
        end)
    end,
})
v4:Button({
    Name = 'Teleport to Revolver',
    Description = nil,
    Callback = function()
        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(-673.597778, 47.2757416, -146.78067, 0.0163797997, 1.94381027e-8, -0.99986583, 2.94266851e-8, 1, 1.9922778099999998e-8, 0.99986583, -2.9749069e-8, 0.0163797997)
    end,
})
v4:Button({
    Name = 'Animation Pack',
    Description = nil,
    Callback = function()
        local v58 = next
        local v59, v60 = game:GetService('CoreGui'):GetChildren()

        while true do
            local v61, v62 = v58(v59, v60)

            if v61 == nil then
                break
            end

            v60 = v61

            if v62.Name:match('Animation') then
                v62:Destroy()
            end
        end

        local _Folder = Instance.new('Folder', game:GetService('Workspace'))

        _Folder.Name = 'Animation'

        local _Animation = Instance.new('Animation', _Folder)

        _Animation.Name = 'LeanAnimation'
        _Animation.AnimationId = 'rbxassetid://3152375249'

        local _Animation2 = Instance.new('Animation', _Folder)

        _Animation2.Name = 'LayAnimation'
        _Animation2.AnimationId = 'rbxassetid://3152378852'

        local _Animation3 = Instance.new('Animation', _Folder)

        _Animation3.Name = 'Dance1Animation'
        _Animation3.AnimationId = 'rbxassetid://3189773368'

        local _Animation4 = Instance.new('Animation', _Folder)

        _Animation4.Name = 'Dance2Animation'
        _Animation4.AnimationId = 'rbxassetid://3189776546'

        local _Animation5 = Instance.new('Animation', _Folder)

        _Animation5.Name = 'GreetAnimation'
        _Animation5.AnimationId = 'rbxassetid://3189777795'

        local _Animation6 = Instance.new('Animation', _Folder)

        _Animation6.Name = 'ChestPumpAnimation'
        _Animation6.AnimationId = 'rbxassetid://3189779152'

        local _Animation7 = Instance.new('Animation', _Folder)

        _Animation7.Name = 'PrayingAnimation'
        _Animation7.AnimationId = 'rbxassetid://3487719500'

        if game.PlaceId == 2788229376 then
            function AnimationPack(p71)
                p71:WaitForChild('HumanoidRootPart')

                local _ScreenGui = Instance.new('ScreenGui')
                local _TextButton = Instance.new('TextButton')
                local _TextButton2 = Instance.new('TextButton')
                local _ScrollingFrame = Instance.new('ScrollingFrame')
                local _TextButton3 = Instance.new('TextButton')
                local _TextButton4 = Instance.new('TextButton')
                local _TextButton5 = Instance.new('TextButton')
                local _TextButton6 = Instance.new('TextButton')
                local _TextButton7 = Instance.new('TextButton')
                local _TextButton8 = Instance.new('TextButton')
                local _TextButton9 = Instance.new('TextButton')

                _ScreenGui.Name = 'Animation'
                _ScreenGui.Parent = game.CoreGui
                _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                _TextButton.Name = 'AnimationPack'
                _TextButton.Parent = _ScreenGui
                _TextButton.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton.BorderSizePixel = 0
                _TextButton.Position = UDim2.new(0, 0, 0.5, 0)
                _TextButton.Size = UDim2.new(0, 100, 0, 20)
                _TextButton.Visible = false
                _TextButton.Font = Enum.Font.SourceSansBold
                _TextButton.Text = 'Animations'
                _TextButton.TextColor3 = Color3.fromRGB(0, 0, 0)
                _TextButton.TextSize = 18
                _TextButton2.Name = 'CloseButton'
                _TextButton2.Parent = _TextButton
                _TextButton2.BackgroundColor3 = Color3.fromRGB(255, 112, 112)
                _TextButton2.Position = UDim2.new(0, 0, 0, 97)
                _TextButton2.Size = UDim2.new(0, 120, 0, 25)
                _TextButton2.Visible = false
                _TextButton2.Font = Enum.Font.SourceSansBold
                _TextButton2.Text = 'CLOSE'
                _TextButton2.TextColor3 = Color3.fromRGB(0, 0, 0)
                _TextButton2.TextSize = 30
                _ScrollingFrame.Parent = _TextButton
                _ScrollingFrame.Active = true
                _ScrollingFrame.AnchorPoint = Vector2.new(0.5, 0.5)
                _ScrollingFrame.BackgroundColor3 = Color3.fromRGB(102, 102, 102)
                _ScrollingFrame.Position = UDim2.new(0, 60, 0, 0)
                _ScrollingFrame.Size = UDim2.new(0, 120, 0, 195)
                _ScrollingFrame.Visible = false
                _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 1, 200)
                _TextButton3.Name = 'ChestPumpButton'
                _TextButton3.Parent = _ScrollingFrame
                _TextButton3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton3.Position = UDim2.new(0, 0, 0.727272749, 0)
                _TextButton3.Size = UDim2.new(1, 0, 0, 30)
                _TextButton3.Font = Enum.Font.GothamBlack
                _TextButton3.Text = 'Chest Pump'
                _TextButton3.TextColor3 = Color3.fromRGB(0, 0, 0)
                _TextButton3.TextSize = 12
                _TextButton3.TextWrapped = true
                _TextButton4.Name = 'Dance1Button'
                _TextButton4.Parent = _ScrollingFrame
                _TextButton4.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton4.Position = UDim2.new(0, 0, 0.290909111, 0)
                _TextButton4.Size = UDim2.new(1, 0, 0, 30)
                _TextButton4.Font = Enum.Font.GothamBlack
                _TextButton4.Text = 'Dance1'
                _TextButton4.TextColor3 = Color3.fromRGB(0, 0, 0)
                _TextButton4.TextSize = 12
                _TextButton4.TextWrapped = true
                _TextButton5.Name = 'Dance2Button'
                _TextButton5.Parent = _ScrollingFrame
                _TextButton5.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton5.Position = UDim2.new(0, 0, 0.436363667, 0)
                _TextButton5.Size = UDim2.new(1, 0, 0, 30)
                _TextButton5.Font = Enum.Font.GothamBlack
                _TextButton5.Text = 'Dance2'
                _TextButton5.TextColor3 = Color3.fromRGB(0, 0, 0)
                _TextButton5.TextSize = 12
                _TextButton5.TextWrapped = true
                _TextButton6.Name = 'LayButton'
                _TextButton6.Parent = _ScrollingFrame
                _TextButton6.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton6.Position = UDim2.new(0, 0, 0.145454556, 0)
                _TextButton6.Size = UDim2.new(1, 0, 0, 30)
                _TextButton6.Font = Enum.Font.GothamBlack
                _TextButton6.Text = 'Lay'
                _TextButton6.TextColor3 = Color3.fromRGB(0, 0, 0)
                _TextButton6.TextSize = 12
                _TextButton6.TextWrapped = true
                _TextButton7.Name = 'GreetButton'
                _TextButton7.Parent = _ScrollingFrame
                _TextButton7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton7.Position = UDim2.new(0, 0, 0.581818223, 0)
                _TextButton7.Size = UDim2.new(1, 0, 0, 30)
                _TextButton7.Font = Enum.Font.GothamBlack
                _TextButton7.Text = 'Greet'
                _TextButton7.TextColor3 = Color3.fromRGB(0, 0, 0)
                _TextButton7.TextSize = 12
                _TextButton7.TextWrapped = true
                _TextButton8.Name = 'LeanButton'
                _TextButton8.Parent = _ScrollingFrame
                _TextButton8.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton8.Size = UDim2.new(1, 0, 0, 30)
                _TextButton8.Font = Enum.Font.GothamBlack
                _TextButton8.Text = 'Lean'
                _TextButton8.TextColor3 = Color3.fromRGB(0, 0, 0)
                _TextButton8.TextSize = 12
                _TextButton8.TextWrapped = true
                _TextButton9.Name = 'PrayingButton'
                _TextButton9.Parent = _ScrollingFrame
                _TextButton9.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton9.Position = UDim2.new(5.96046448e-8, 0, 0.872727275, 0)
                _TextButton9.Size = UDim2.new(1, 0, 0, 30)
                _TextButton9.Font = Enum.Font.GothamBlack
                _TextButton9.Text = 'Praying'
                _TextButton9.TextColor3 = Color3.fromRGB(0, 0, 0)
                _TextButton9.TextSize = 12
                _TextButton9.TextWrapped = true

                wait(1)

                local _AnimationPack = game:GetService('CoreGui').Animation.AnimationPack
                local _ScrollingFrame2 = _AnimationPack.ScrollingFrame
                local _CloseButton = _AnimationPack.CloseButton

                _AnimationPack.Visible = true

                local u86 = game:GetService('Players').LocalPlayer.Character.Humanoid:LoadAnimation(_Animation)
                local u87 = game:GetService('Players').LocalPlayer.Character.Humanoid:LoadAnimation(_Animation2)
                local u88 = game:GetService('Players').LocalPlayer.Character.Humanoid:LoadAnimation(_Animation3)
                local u89 = game:GetService('Players').LocalPlayer.Character.Humanoid:LoadAnimation(_Animation4)
                local u90 = game:GetService('Players').LocalPlayer.Character.Humanoid:LoadAnimation(_Animation5)
                local u91 = game:GetService('Players').LocalPlayer.Character.Humanoid:LoadAnimation(_Animation6)
                local u92 = game:GetService('Players').LocalPlayer.Character.Humanoid:LoadAnimation(_Animation7)

                function Stop()
                    u87:Stop()
                    u86:Stop()
                    u88:Stop()
                    u89:Stop()
                    u90:Stop()
                    u91:Stop()
                    u92:Stop()
                end

                local _LeanButton = _ScrollingFrame2.LeanButton
                local _LayButton = _ScrollingFrame2.LayButton
                local _Dance1Button = _ScrollingFrame2.Dance1Button
                local _Dance2Button = _ScrollingFrame2.Dance2Button
                local _GreetButton = _ScrollingFrame2.GreetButton
                local _ChestPumpButton = _ScrollingFrame2.ChestPumpButton
                local _PrayingButton = _ScrollingFrame2.PrayingButton

                _AnimationPack.MouseButton1Click:Connect(function()
                    if _ScrollingFrame2.Visible == false then
                        _ScrollingFrame2.Visible = true
                        _CloseButton.Visible = true
                    end
                end)
                _CloseButton.MouseButton1Click:Connect(function()
                    if _ScrollingFrame2.Visible == true then
                        _ScrollingFrame2.Visible = false
                        _CloseButton.Visible = false
                    end
                end)
                _LeanButton.MouseButton1Click:Connect(function()
                    Stop()
                    u86:Play()
                end)
                _LayButton.MouseButton1Click:Connect(function()
                    Stop()
                    u87:Play()
                end)
                _Dance1Button.MouseButton1Click:Connect(function()
                    Stop()
                    u88:Play()
                end)
                _Dance2Button.MouseButton1Click:Connect(function()
                    Stop()
                    u89:Play()
                end)
                _GreetButton.MouseButton1Click:Connect(function()
                    Stop()
                    u90:Play()
                end)
                _ChestPumpButton.MouseButton1Click:Connect(function()
                    Stop()
                    u91:Play()
                end)
                _PrayingButton.MouseButton1Click:Connect(function()
                    Stop()
                    u92:Play()
                end)
                game:GetService('Players').LocalPlayer.Character.Humanoid.Running:Connect(function()
                    Stop()
                end)
                game:GetService('Players').LocalPlayer.CharacterAdded:Connect(function()
                    game.CoreGui.Animation:Destroy()
                end)
            end

            AnimationPack(game.Players.LocalPlayer.Character)
            game.Players.LocalPlayer.CharacterAdded:Connect(AnimationPack)
        end
    end,
})
v4:Button({
    Name = 'Headless',
    Description = nil,
    Callback = function()
        game.Players.LocalPlayer.Character.Head.Size = Vector3.new(0, 0, 0)
        game.Players.LocalPlayer.Character.Head.Size = Vector3.new(0, 0, 0)
        game.Players.LocalPlayer.Character.Head.Massless = true
        game.Players.LocalPlayer.Character.Head.Massless = true
    end,
})
v4:Button({
    Name = 'Korblox',
    Description = nil,
    Callback = function()
        local _Character = game.Players.LocalPlayer.Character

        _Character.RightLowerLeg.MeshId = '902942093'
        _Character.RightLowerLeg.Transparency = '1'
        _Character.RightUpperLeg.MeshId = 'http://www.roblox.com/asset/?id=902942096'
        _Character.RightUpperLeg.TextureID = 'http://roblox.com/asset/?id=902843398'
        _Character.RightFoot.MeshId = '902942089'
        _Character.RightFoot.Transparency = '1'
    end,
})
v4:Button({
    Name = 'Zombie Animation',
    Description = nil,
    Callback = function()
        while true do
            game.Players.LocalPlayer.Character.Animate.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=616163682'
            game.Players.LocalPlayer.Character.Humanoid.Jump = false

            wait(1)
        end
    end,
})
v4:Button({
    Name = 'Cartoony Animation',
    Description = nil,
    Callback = function()
        while true do
            game.Players.LocalPlayer.Character.Animate.run.RunAnim.AnimationId = 'http://www.roblox.com/asset/?id=837009922'
            game.Players.LocalPlayer.Character.Humanoid.Jump = false

            wait(1)
        end
    end,
})
v4:Button({
    Name = 'Face Changer',
    Description = nil,
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Fuz1on1/FL-Hub-Scripts/main/Face%20Changer'))()
    end,
})
v4:Button({
    Name = 'Target GUI',
    Description = nil,
    Callback = function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/GS21Official/DH-VictimMenu-Script/main/Dh%20VictimMenu%3A%20Script'))()
    end,
})
v4:Button({
    Name = 'Fps boost',
    Description = nil,
    Callback = function()
        local v101 = {
            Players = {
                ['Ignore Me'] = true,
                ['Ignore Others'] = true,
            },
            Meshes = {
                Destroy = false,
                LowDetail = true,
            },
            Images = {
                Invisible = true,
                LowDetail = false,
                Destroy = false,
            },
            ['No Particles'] = true,
            ['No Camera Effects'] = true,
            ['No Explosions'] = true,
            ['No Clothes'] = true,
            ['Low Water Graphics'] = true,
            ['No Shadows'] = true,
            ['Low Rendering'] = true,
            ['Low Quality Parts'] = true,
        }

        _G.Settings = v101

        loadstring(game:HttpGet('https://raw.githubusercontent.com/CasperFlyModz/discord.gg-rips/main/FPSBooster.lua'))()
    end,
})
v4:Button({
    Name = 'Chat Bypass',
    Description = nil,
    Callback = function()
        loadstring(game:HttpGet('https://the-shed.xyz/roblox/scripts/ChatBypass', true))()
    end,
})
