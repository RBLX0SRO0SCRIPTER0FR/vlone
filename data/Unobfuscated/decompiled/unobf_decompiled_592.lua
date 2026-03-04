
if game.PlaceId == 10449761463 then
    local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/AZYsGithub/DrRay-UI-Library/main/DrRay.lua'))()

    v1:Load('YQANTG V3.1', 'Default')

    local _Local = v1.newTab('Local', 'ImageIdHere')

    _Local.newLabel('Aimbot')
    _Local.newButton('Slient Aim', 'Slient Aim + Slide Dash', function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV2/YQANTGV2/refs/heads/main/MMM'))()
    end)
    _Local.newButton('Slient Aim + Bot Follow', 'Slient + Bot', function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV2/YQANTGV2/refs/heads/main/Bot'))()
    end)
    _Local.newLabel('Auto Block')
    _Local.newButton('Auto Block ( Notpaki )', 'Auto Block By Notpaki', function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Cyborg883/TSB/refs/heads/main/CombatGui'))()
    end)
    _Local.newButton('Auto Block V3 ( YQANTG )', 'Auto Block By YQANTG', function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV2/YQANTGV2/refs/heads/main/ATBL'))()
    end)
    _Local.newLabel('Yourself')
    _Local.newToggle('Auto Respawn', 'Revive On The Spot', false, function(p3)
        if p3 then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/refs/heads/main/RP'))()
        else
            loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/refs/heads/main/Hb'))()
        end
    end)
    _Local.newToggle('Auto Fake Out', 'When You Are Below 35 Health You Will Be Void.', false, function(p4)
        if p4 then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV2/YQANTGV2/refs/heads/main/L1(FO)'))()
        else
            loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV2/YQANTGV2/refs/heads/main/L2(FO)'))()
        end
    end)
    _Local.newToggle('Invisible Block', 'When Block The Animation Will Remove', false, function(p5)
        if p5 then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/refs/heads/main/IVB(L1)'))()
        else
            loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/refs/heads/main/IVB(L2)'))()
        end
    end)
    _Local.newToggle('No Stun', 'Prevents Being Stunned When Combo', false, function(p6)
        if p6 then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/refs/heads/main/NST(L1)'))()
        else
            loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/refs/heads/main/NST(L2)'))()
        end
    end)
    _Local.newToggle('No Slowed', 'Avoid Stalling When Moving.', false, function(p7)
        if p7 then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/refs/heads/main/NSL(L1)'))()
        else
            loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/refs/heads/main/NSL(L2)'))()
        end
    end)

    local u8 = {
        ['rbxassetid://10480793962'] = true,
        ['rbxassetid://10480796021'] = true,
        ['rbxassetid://10470104242'] = true,
    }

    local function u13(p9)
        local _Humanoid = p9:WaitForChild('Humanoid')
        local _HumanoidRootPart = p9:WaitForChild('HumanoidRootPart')

        _Humanoid.AnimationPlayed:Connect(function(p12)
            if getgenv().AntiDelayEnabled and u8[p12.Animation.AnimationId] then
                task.wait(0.21)
                p12:Stop()
            end
        end)
        task.spawn(function()
            while p9 and p9.Parent == workspace do
                task.wait(100)

                if _HumanoidRootPart and _HumanoidRootPart.PlatformStand then
                    _HumanoidRootPart.PlatformStand = true
                end
            end
        end)
    end

    local _LocalPlayer = game:GetService('Players').LocalPlayer

    _LocalPlayer.CharacterAdded:Connect(function(p15)
        task.defer(function()
            u13(p15)
        end)
    end)
    u13(_LocalPlayer.Character or _LocalPlayer.CharacterAdded:Wait())
    _Local.newToggle('No Slide Dash Endlag', 'Remove Delay When Dash', false, function(p16)
        getgenv().AntiDelayEnabled = p16
    end)
    _Local.newToggle('Free Rotate Ult', 'When Using Ult You Can Rotate Freely', false, function(p17)
        if p17 then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/refs/heads/main/FRU(L1)'))()
        else
            loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/refs/heads/main/FLU(L2)'))()
        end
    end)

    local _Players = game:GetService('Players')
    local _Live = game:GetService('Workspace'):WaitForChild('Live')
    local u20 = false
    local u21 = {}
    local _ScreenGui = Instance.new('ScreenGui', game.CoreGui)

    _ScreenGui.Name = 'AlertNotify'

    local _TextLabel = Instance.new('TextLabel', _ScreenGui)

    _TextLabel.Size = UDim2.new(0.4, 0, 0.08, 0)
    _TextLabel.Position = UDim2.new(0.5, 0, 0.03, 0)
    _TextLabel.AnchorPoint = Vector2.new(0.5, 0)
    _TextLabel.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    _TextLabel.BackgroundTransparency = 0.2
    _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextLabel.Font = Enum.Font.Gotham
    _TextLabel.TextSize = 20
    _TextLabel.Text = ''
    _TextLabel.Visible = false
    _TextLabel.BorderSizePixel = 0
    _TextLabel.TextStrokeTransparency = 1
    _TextLabel.TextWrapped = true

    local function u26(p24, p25)
        if u20 then
            _TextLabel.Text = p24
            _TextLabel.TextColor3 = p25 or Color3.new(1, 1, 1)
            _TextLabel.Visible = true

            task.delay(2.5, function()
                _TextLabel.Visible = false
            end)
        end
    end
    local function u31(p27, p28)
        if u20 then
            local _AlertHighlight = p27:FindFirstChild('AlertHighlight')

            if _AlertHighlight then
                _AlertHighlight:Destroy()
            end

            local _Highlight = Instance.new('Highlight')

            _Highlight.Name = 'AlertHighlight'
            _Highlight.FillTransparency = 0.25
            _Highlight.OutlineTransparency = 0
            _Highlight.Adornee = p27

            if p28 == 'blue' then
                _Highlight.FillColor = Color3.fromRGB(0, 200, 255)
                _Highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
            elseif p28 == 'red' then
                _Highlight.FillColor = Color3.fromRGB(255, 0, 0)
                _Highlight.OutlineColor = Color3.fromRGB(0, 0, 0)
            end

            _Highlight.Parent = p27

            if p28 == 'red' then
                task.delay(11, function()
                    if _Highlight and _Highlight.Parent then
                        _Highlight:Destroy()
                    end
                end)
            end
        end
    end
    local function u43(p32)
        if u20 and not u21[p32] then
            u21[p32] = true

            local u33 = _Players:GetPlayerFromCharacter(p32)
            local v34

            if u33 then
                v34 = u33:FindFirstChild('Backpack')
            else
                v34 = u33
            end
            if v34 then
                local v35, v36, v37 = ipairs(v34:GetChildren())

                while true do
                    local v38

                    v37, v38 = v35(v36, v37)

                    if v37 == nil then
                        break
                    end
                    if v38:IsA('Tool') and v38.Name == 'Death Counter' then
                        u31(p32, 'blue')
                    end
                end

                v34.ChildAdded:Connect(function(p39)
                    if u20 and (p39:IsA('Tool') and p39.Name == 'Death Counter') then
                        u31(p32, 'blue')
                        u26(u33.Name .. ' Using Ultimate', Color3.fromRGB(0, 200, 255))
                    end
                end)
            end

            p32.ChildAdded:Connect(function(p40)
                if u20 and (p40:IsA('Tool') and p40.Name == 'Death Counter') then
                    task.defer(function()
                        u31(p32, 'red')
                        u26((u33 and u33.Name or p32.Name) .. ' Death Counter Activated', Color3.fromRGB(255, 80, 80))
                    end)
                end
            end)

            local v41 = p32
            local v42 = p32.FindFirstChild(v41, 'Death Counter')

            if v42 and v42:IsA('Tool') then
                u31(p32, 'red')
                u26((u33 and u33.Name or p32.Name) .. ' Death Counter Activated', Color3.fromRGB(255, 80, 80))
            end
        end
    end
    local function u57(p44)
        u20 = p44
        u21 = {}

        if u20 then
            local v45 = _Live
            local v46, v47, v48 = ipairs(v45:GetChildren())

            while true do
                local v49

                v48, v49 = v46(v47, v48)

                if v48 == nil then
                    break
                end

                u43(v49)
            end

            _Live.ChildAdded:Connect(function(p50)
                if u20 then
                    task.delay(0.1, function()
                        u43(p50)
                    end)
                end
            end)
        else
            local v51 = _Live
            local v52, v53, v54 = ipairs(v51:GetChildren())

            while true do
                local v55

                v54, v55 = v52(v53, v54)

                if v54 == nil then
                    break
                end

                local _AlertHighlight2 = v55:FindFirstChild('AlertHighlight')

                if _AlertHighlight2 then
                    _AlertHighlight2:Destroy()
                end
            end
        end
    end

    _Local.newToggle('Death Counter Indicator', 'Highlight Death Counter', false, function(p58)
        u57(p58)
    end)
    _Local.newToggle('Ultra Shader', 'Make Better Graphics', false, function(p59)
        if p59 then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/refs/heads/main/US(L1)'))()
        else
            loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/refs/heads/main/US(L2)'))()
        end
    end)
    _Local.newLabel('Other')
    _Local.newButton('Orbit Gui', 'Under repair', function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/Orbit%20by%20YQANTG'))()
    end)
    _Local.newToggle('M1 Reach', 'M1 = Tween To Player Near (Not Support Pc)', false, function(p60)
        if p60 then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/refs/heads/main/MR(L1)'))()
        else
            _G.TweenReachHold = false
            _G.TweenReachLooping = false
        end
    end)
    _Local.newToggle('Auto WallCombo Under', 'Auto WallCombo + AnyWhere : M1 X4', false, function(p61)
        if p61 then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/refs/heads/main/ATWC(L1)'))()
        else
            _G.AutoWallCombo = false
            _G.BurrowRunning = false

            local _PlayerGui = game:GetService('Players').LocalPlayer:FindFirstChild('PlayerGui')

            if _PlayerGui then
                local v63, v64, v65 = pairs(_PlayerGui:GetChildren())

                while true do
                    local v66

                    v65, v66 = v63(v64, v65)

                    if v65 == nil then
                        break
                    end
                    if v66.Name == 'StickGui' then
                        v66:Destroy()
                    end
                end
            end
        end
    end)

    local _Players2 = game:GetService('Players')
    local _RunService = game:GetService('RunService')

    game:GetService('ReplicatedStorage')

    local _LocalPlayer2 = _Players2.LocalPlayer
    local u70 = _LocalPlayer2.Character or _LocalPlayer2.CharacterAdded:Wait()
    local v71 = u70
    local u72 = u70.WaitForChild(v71, 'Humanoid')
    local v73 = u70
    local u74 = u70.WaitForChild(v73, 'HumanoidRootPart')
    local u75 = {
        ['13294471966'] = true,
        ['10469643643'] = true,
        ['13295936866'] = true,
        ['13378708199'] = true,
        ['14136436157'] = true,
        ['15162694192'] = true,
        ['16552234590'] = true,
        ['17889290569'] = true,
        ['134775406437626'] = true,
        ['10470104242'] = true,
    }
    local u76 = nil
    local u77 = nil
    local u78 = nil
    local u79 = nil
    local u80 = false
    local u81 = 10
    local u82 = false

    _LocalPlayer2.CharacterAdded:Connect(function(p83)
        u70 = p83
        u72 = p83:WaitForChild('Humanoid')
        u74 = p83:WaitForChild('HumanoidRootPart')

        setupAnimEvent()
    end)

    local _ScreenGui2 = Instance.new('ScreenGui', _LocalPlayer2:WaitForChild('PlayerGui'))

    _ScreenGui2.Name = 'WallcomboCooldownUI'
    _ScreenGui2.ResetOnSpawn = false

    local _Frame = Instance.new('Frame')

    _Frame.Size = UDim2.new(0, 300, 0, 20)
    _Frame.Position = UDim2.new(0.5, -150, 0.5, 40)
    _Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    _Frame.Visible = false
    _Frame.Parent = _ScreenGui2
    Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 12)

    local _Frame2 = Instance.new('Frame', _Frame)

    _Frame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    _Frame2.Size = UDim2.new(0, 0, 1, 0)
    _Frame2.Position = UDim2.new(0, 0, 0, 0)
    Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(0, 12)

    local _TextLabel2 = Instance.new('TextLabel', _Frame)

    _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
    _TextLabel2.BackgroundTransparency = 0.7
    _TextLabel2.TextColor3 = Color3.new(1, 0, 0)
    _TextLabel2.Font = Enum.Font.GothamBold
    _TextLabel2.TextScaled = true
    _TextLabel2.Text = 'Cooldown'

    local function u93()
        if u76 then
            u76:Destroy()
        end
        if u77 then
            u77:Destroy()
        end
        if u78 then
            u78:Disconnect()
        end
        if u79 then
            u79:Destroy()
        end

        local v88 = u74
        local v89, v90, v91 = ipairs(v88:GetChildren())

        while true do
            local v92

            v91, v92 = v89(v90, v91)

            if v91 == nil then
                break
            end
            if v92:IsA('Attachment') or v92.Name == 'HasSnapped' then
                v92:Destroy()
            end
        end
    end
    local function u101(p94)
        u93()

        u79 = Instance.new('Part')
        u79.Size = Vector3.new(0.5, 0.5, 0.5)
        u79.Transparency = 1
        u79.Anchored = true
        u79.CanCollide = false
        u79.Name = 'FollowPart'
        u79.Parent = workspace

        local _Attachment = Instance.new('Attachment', u74)
        local _Attachment2 = Instance.new('Attachment', u79)
        local _Attachment3 = Instance.new('Attachment', u74)
        local _Attachment4 = Instance.new('Attachment', u79)

        u76 = Instance.new('AlignPosition')
        u76.Attachment0 = _Attachment
        u76.Attachment1 = _Attachment2
        u76.RigidityEnabled = true
        u76.Responsiveness = 200
        u76.MaxForce = math.huge
        u76.Parent = u74
        u77 = Instance.new('AlignOrientation')
        u77.Attachment0 = _Attachment3
        u77.Attachment1 = _Attachment4
        u77.RigidityEnabled = true
        u77.Responsiveness = 200
        u77.MaxTorque = math.huge
        u77.Parent = u74
        u78 = _RunService.RenderStepped:Connect(function()
            if p94 and p94.Parent then
                local v99 = p94.CFrame * CFrame.new(0, 5, 0) * CFrame.Angles(math.rad(-90), 0, 0)

                u79.CFrame = v99

                if not u74:FindFirstChild('HasSnapped') then
                    u74.CFrame = v99

                    local _BoolValue = Instance.new('BoolValue')

                    _BoolValue.Name = 'HasSnapped'
                    _BoolValue.Parent = u74
                end
            end
        end)
    end
    local function u111()
        local v102 = u81
        local v103, v104, v105 = pairs(workspace.Live:GetChildren())
        local v106 = nil

        while true do
            local v107

            v105, v107 = v103(v104, v105)

            if v105 == nil then
                break
            end
            if v107:IsA('Model') and v107 ~= u70 then
                local _HumanoidRootPart2 = v107:FindFirstChild('HumanoidRootPart')
                local _Humanoid2 = v107:FindFirstChildOfClass('Humanoid')

                if _HumanoidRootPart2 and (_Humanoid2 and _Humanoid2.Health > 0) then
                    local _Magnitude = (_HumanoidRootPart2.Position - u74.Position).Magnitude

                    if _Magnitude <= v102 then
                        if v107.Name == 'Weakest Dummy' then
                            v106 = _HumanoidRootPart2
                            v102 = _Magnitude
                        elseif _Players2:GetPlayerFromCharacter(v107) then
                            v106 = _HumanoidRootPart2
                            v102 = _Magnitude
                        end
                    end
                end
            end
        end

        return v106
    end
    local function u115(p112)
        u82 = true
        _Frame.Visible = true
        _Frame2.Size = UDim2.new(0, 0, 1, 0)

        for v113 = 0, p112 * 10 do
            local v114 = v113 / (p112 * 10)

            _Frame2.Size = UDim2.new(v114, 0, 1, 0)
            _TextLabel2.Text = string.format('Cooldown: %.2f', p112 - v113 / 10)

            task.wait(0.1)
        end

        _Frame.Visible = false
        u82 = false
    end

    function setupAnimEvent()
        u72.AnimationPlayed:Connect(function(p116)
            if u80 and not u82 then
                local _Animation = p116.Animation

                if _Animation then
                    _Animation = string.match(p116.Animation.AnimationId, '%d+')
                end
                if _Animation and u75[_Animation] then
                    u82 = true

                    task.delay(0.00001, function()
                        local v118 = u111()

                        if v118 then
                            u101(v118)
                            task.delay(0.15, function()
                                u70.Communicate:FireServer({
                                    Goal = 'LeftClick',
                                    Mobile = true,
                                })
                                task.delay(0.1, function()
                                    for _ = 1, 2 do
                                        u70.Communicate:FireServer({
                                            Goal = 'Wall Combo',
                                        })
                                        task.wait(0.05)
                                    end
                                end)
                                task.delay(0.3, function()
                                    u70.Communicate:FireServer({
                                        Goal = 'LeftClickRelease',
                                        Mobile = true,
                                    })
                                end)
                            end)
                            task.delay(0.8, u93)
                            task.spawn(u115, 10)
                        end
                    end)
                end
            else
                return
            end
        end)
    end

    setupAnimEvent()
    _Local.newToggle('Auto WallCombo Upper', 'Auto WallCombo + Anywhere : M1 X4 Or M1 X3 + Downslam', false, function(p119)
        u80 = p119
    end)
    _Local.newLabel('Admin')
    _Local.newButton('Infinite Yield', 'Executes Infinite Yield script', function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source'))()
    end)
    _Local.newButton('Nameless', 'Executes Nameless Admin script', function()
        loadstring(game:HttpGet('https://github.com/FilteringEnabled/NamelessAdmin/blob/main/Source?raw=true'))()
    end)

    local _Farm = v1.newTab('Farm', 'ImageIdHere')

    _Farm.newLabel('Farm')
    _Farm.newToggle('Auto Farm Near', 'Auto Farm Player Near', false, function(p121)
        if p121 then
            loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/refs/heads/main/ATFN'))()
        else
            _G.StickFarmOn = false

            if _G.StickFarmCleanup then
                _G.StickFarmCleanup()

                _G.StickFarmCleanup = nil
            end
        end
    end)

    local _LocalPlayer3 = game.Players.LocalPlayer
    local u123 = _LocalPlayer3.Character or _LocalPlayer3.CharacterAdded:Wait()
    local v124 = u123
    local u125 = u123.WaitForChild(v124, 'HumanoidRootPart')
    local _CurrentCamera = workspace.CurrentCamera
    local _RunService2 = game:GetService('RunService')
    local _ScreenGui3 = Instance.new('ScreenGui')

    _ScreenGui3.Name = 'StickGui'
    _ScreenGui3.ResetOnSpawn = false
    _ScreenGui3.Parent = _LocalPlayer3:WaitForChild('PlayerGui')

    local _TextButton = Instance.new('TextButton')

    _TextButton.Size = UDim2.new(0, 120, 0, 50)
    _TextButton.Position = UDim2.new(0, 20, 0, 120)
    _TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _TextButton.Text = 'Under'
    _TextButton.TextColor3 = Color3.new(1, 1, 1)
    _TextButton.Font = Enum.Font.GothamBold
    _TextButton.TextScaled = true
    _TextButton.BorderSizePixel = 0
    _TextButton.Name = 'StickButton'
    _TextButton.Visible = false
    _TextButton.Parent = _ScreenGui3

    local _UICorner = Instance.new('UICorner')

    _UICorner.CornerRadius = UDim.new(0, 12)
    _UICorner.Parent = _TextButton
    _TextButton.Active = true
    _TextButton.Draggable = true

    local u131 = false
    local u132 = nil
    local u133 = nil
    local u134 = nil
    local u135 = nil
    local u136 = nil

    local function u144()
        local _huge = math.huge
        local v138, v139, v140 = pairs(game.Players:GetPlayers())
        local v141 = nil

        while true do
            local v142

            v140, v142 = v138(v139, v140)

            if v140 == nil then
                break
            end
            if v142 ~= _LocalPlayer3 and v142.Character and (v142.Character:FindFirstChild('HumanoidRootPart') and v142.Character:FindFirstChild('Humanoid')) then
                local _Magnitude2 = (v142.Character.HumanoidRootPart.Position - u125.Position).Magnitude

                if _Magnitude2 < 10000 and v142.Character.Humanoid.Health > 0 then
                    if _Magnitude2 < _huge then
                        v141 = v142
                        _huge = _Magnitude2
                    end
                end
            end
        end

        return v141
    end
    local function u150()
        u134 = _RunService2.Stepped:Connect(function()
            local v145 = u123
            local v146, v147, v148 = ipairs(v145:GetDescendants())

            while true do
                local v149

                v148, v149 = v146(v147, v148)

                if v148 == nil then
                    break
                end
                if v149:IsA('BasePart') then
                    v149.CanCollide = false
                end
            end
        end)
    end
    local function u156()
        if u134 then
            u134:Disconnect()

            u134 = nil
        end

        local v151 = u123
        local v152, v153, v154 = ipairs(v151:GetDescendants())

        while true do
            local v155

            v154, v155 = v152(v153, v154)

            if v154 == nil then
                break
            end
            if v155:IsA('BasePart') then
                v155.CanCollide = true
            end
        end
    end
    local function u162()
        u135 = u125.CFrame
        u136 = _CurrentCamera.CameraType

        u150()

        _CurrentCamera.CameraType = Enum.CameraType.Scriptable
        u133 = _RunService2.RenderStepped:Connect(function()
            if u131 then
                if not (u132 and u132.Character) or (not u132.Character:FindFirstChild('HumanoidRootPart') or u132.Character:FindFirstChild('Humanoid').Health <= 0) then
                    u132 = u144()
                end
                if u132 and u132.Character and u132.Character:FindFirstChild('HumanoidRootPart') then
                    local _Position = u132.Character.HumanoidRootPart.Position
                    local _Unit = (_Position - u125.Position).Unit
                    local v159 = _Position - Vector3.new(0, 5, 0)
                    local _Humanoid3 = u123:FindFirstChildOfClass('Humanoid')

                    if _Humanoid3 then
                        _Humanoid3.PlatformStand = true
                        _Humanoid3.Sit = false
                    end

                    u125.Velocity = Vector3.zero
                    u125.AssemblyLinearVelocity = Vector3.zero
                    u125.RotVelocity = Vector3.zero
                    u125.AssemblyAngularVelocity = Vector3.zero
                    u125.CFrame = CFrame.new(v159, v159 + _Unit)

                    local v161 = _Position + Vector3.new(0, 14, 20)

                    _CurrentCamera.CFrame = CFrame.new(v161, _Position)
                end
            end
        end)
    end
    local function u164()
        if u133 then
            u133:Disconnect()

            u133 = nil
        end

        u156()

        local _Humanoid4 = u123:FindFirstChildOfClass('Humanoid')

        if _Humanoid4 then
            _Humanoid4.PlatformStand = false
        end
        if u135 then
            u125.CFrame = u135
        end
        if u136 then
            _CurrentCamera.CameraType = u136
        end

        u132 = nil
    end

    _TextButton.MouseButton1Click:Connect(function()
        u131 = not u131
        _TextButton.Text = u131 and 'Under (On)' or 'Under'

        if u131 then
            u162()
        else
            u164()
        end
    end)
    _Farm.newToggle('Under', 'Attach On Under Near', false, function(p165)
        _TextButton.Visible = p165
    end)

    local _Players3 = game:GetService('Players')
    local _RunService3 = game:GetService('RunService')
    local _TweenService = game:GetService('TweenService')
    local _LocalPlayer4 = _Players3.LocalPlayer
    local u170 = _LocalPlayer4.Character or _LocalPlayer4.CharacterAdded:Wait()
    local v171 = u170
    local u172 = u170.WaitForChild(v171, 'HumanoidRootPart')
    local _ScreenGui4 = Instance.new('ScreenGui', _LocalPlayer4:WaitForChild('PlayerGui'))

    _ScreenGui4.Name = 'FollowGui'
    _ScreenGui4.ResetOnSpawn = false

    local _Frame3 = Instance.new('Frame')

    _Frame3.Size = UDim2.new(0, 50, 0, 50)
    _Frame3.Position = UDim2.new(0, 10, 0.4, 0)
    _Frame3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
    _Frame3.BackgroundTransparency = 0
    _Frame3.BorderSizePixel = 0
    _Frame3.Name = 'FollowFrame'
    _Frame3.Parent = _ScreenGui4
    _Frame3.Active = true
    _Frame3.Draggable = true
    _Frame3.Visible = false
    Instance.new('UICorner', _Frame3).CornerRadius = UDim.new(1, 0)

    local _TextButton2 = Instance.new('TextButton')

    _TextButton2.Size = UDim2.new(1, 0, 1, 0)
    _TextButton2.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    _TextButton2.Text = 'OFF'
    _TextButton2.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton2.TextScaled = true
    _TextButton2.Font = Enum.Font.GothamBold
    _TextButton2.BorderSizePixel = 0
    _TextButton2.Active = true
    _TextButton2.Draggable = true
    _TextButton2.Parent = _Frame3
    Instance.new('UICorner', _TextButton2).CornerRadius = UDim.new(1, 0)

    local u176 = false
    local u177 = nil
    local u178 = nil
    local u179 = nil

    local function u189()
        local v180, v181, v182 = ipairs(workspace:GetDescendants())
        local v183 = 300
        local v184 = nil

        while true do
            local v185

            v182, v185 = v180(v181, v182)

            if v182 == nil then
                break
            end
            if v185:IsA('Model') and v185 ~= u170 then
                local _HumanoidRootPart3 = v185:FindFirstChild('HumanoidRootPart')
                local _Humanoid5 = v185:FindFirstChildOfClass('Humanoid')

                if _HumanoidRootPart3 and (_Humanoid5 and _Humanoid5.Health > 0) then
                    local _Magnitude3 = (_HumanoidRootPart3.Position - u172.Position).Magnitude

                    if _Magnitude3 < v183 then
                        v184 = _HumanoidRootPart3
                        v183 = _Magnitude3
                    end
                end
            end
        end

        return v184
    end
    local function u194()
        if u177 then
            u177:Disconnect()
        end

        u178 = u172.CFrame
        u179 = u189()
        u177 = _RunService3.RenderStepped:Connect(function()
            if u179 and u179.Parent and u179:IsDescendantOf(workspace) then
                local v190 = u179
                local v191 = v190.CFrame.LookVector * -4.8
                local v192 = v190.Position + v191
                local _Position2 = u172.Position

                u172.CFrame = CFrame.new(_Position2:Lerp(v192, 0.2), v190.Position)
            end
        end)
    end
    local function u196()
        if u178 then
            local v195 = {CFrame = u178}

            _TweenService:Create(u172, TweenInfo.new(0.2, Enum.EasingStyle.Sine), v195):Play()
        end
    end

    _TextButton2.MouseButton1Click:Connect(function()
        u176 = not u176
        _TextButton2.Text = u176 and 'ON' or 'OFF'
        _TextButton2.BackgroundColor3 = u176 and Color3.fromRGB(0, 0, 0) or Color3.fromRGB(60, 60, 60)

        if u176 then
            u194()
        else
            if u177 then
                u177:Disconnect()
            end

            u196()

            u179 = nil
        end
    end)
    _Farm.newToggle('Behind', 'Attach On Behind', false, function(p197)
        _Frame3.Visible = p197
    end)

    local _Players4 = game:GetService('Players')
    local _TweenService2 = game:GetService('TweenService')
    local _RunService4 = game:GetService('RunService')
    local _LocalPlayer5 = _Players4.LocalPlayer
    local u202 = _LocalPlayer5.Character or _LocalPlayer5.CharacterAdded:Wait()
    local v203 = u202
    local u204 = u202.WaitForChild(v203, 'HumanoidRootPart')
    local _ScreenGui5 = Instance.new('ScreenGui', _LocalPlayer5:WaitForChild('PlayerGui'))

    _ScreenGui5.Name = 'FollowGui'
    _ScreenGui5.ResetOnSpawn = false

    local _Frame4 = Instance.new('Frame')

    _Frame4.Size = UDim2.new(0, 50, 0, 50)
    _Frame4.Position = UDim2.new(0, 10, 0.1, 0)
    _Frame4.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    _Frame4.BorderSizePixel = 0
    _Frame4.Name = 'FollowFrame'
    _Frame4.Parent = _ScreenGui5
    _Frame4.Active = true
    _Frame4.Draggable = true
    _Frame4.Visible = false
    Instance.new('UICorner', _Frame4).CornerRadius = UDim.new(1, 0)

    local _TextButton3 = Instance.new('TextButton')

    _TextButton3.Size = UDim2.new(1, 0, 1, 0)
    _TextButton3.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    _TextButton3.Text = 'OFF'
    _TextButton3.TextColor3 = Color3.fromRGB(255, 255, 255)
    _TextButton3.TextScaled = true
    _TextButton3.Font = Enum.Font.GothamBold
    _TextButton3.BorderSizePixel = 0
    _TextButton3.Active = true
    _TextButton3.Draggable = true
    _TextButton3.Parent = _Frame4
    Instance.new('UICorner', _TextButton3).CornerRadius = UDim.new(1, 0)

    local u208 = false
    local u209 = nil
    local u210 = nil
    local u211 = nil
    local u212 = nil
    local u213 = nil
    local u214 = nil

    local function u224()
        local v215, v216, v217 = ipairs(workspace:GetDescendants())
        local v218 = 300
        local v219 = nil

        while true do
            local v220

            v217, v220 = v215(v216, v217)

            if v217 == nil then
                break
            end
            if v220:IsA('Model') and v220 ~= u202 then
                local _HumanoidRootPart4 = v220:FindFirstChild('HumanoidRootPart')
                local _Humanoid6 = v220:FindFirstChildOfClass('Humanoid')

                if _HumanoidRootPart4 and (_Humanoid6 and _Humanoid6.Health > 0) then
                    local _Magnitude4 = (_HumanoidRootPart4.Position - u204.Position).Magnitude

                    if _Magnitude4 < v218 then
                        v219 = _HumanoidRootPart4
                        v218 = _Magnitude4
                    end
                end
            end
        end

        return v219
    end
    local function u234(p225)
        u213 = u204.CFrame

        if u209 then
            u209:Destroy()
        end
        if u210 then
            u210:Destroy()
        end
        if u211 then
            u211:Disconnect()
        end
        if u212 then
            u212:Destroy()
        end

        local v226, v227, v228 = u204:GetChildren()

        while true do
            local v229

            v228, v229 = v226(v227, v228)

            if v228 == nil then
                break
            end
            if v229:IsA('Attachment') then
                v229:Destroy()
            end
        end

        u212 = Instance.new('Part')
        u212.Size = Vector3.new(0.5, 0.5, 0.5)
        u212.Transparency = 1
        u212.Anchored = true
        u212.CanCollide = false
        u212.Name = 'FollowAttachPart'
        u212.Parent = workspace

        local _Attachment5 = Instance.new('Attachment', u204)
        local _Attachment6 = Instance.new('Attachment', u212)
        local _Attachment7 = Instance.new('Attachment', u204)
        local _Attachment8 = Instance.new('Attachment', u212)

        u209 = Instance.new('AlignPosition')
        u209.Attachment0 = _Attachment5
        u209.Attachment1 = _Attachment6
        u209.RigidityEnabled = true
        u209.Responsiveness = 200
        u209.MaxForce = math.huge
        u209.Parent = u204
        u210 = Instance.new('AlignOrientation')
        u210.Attachment0 = _Attachment7
        u210.Attachment1 = _Attachment8
        u210.RigidityEnabled = true
        u210.Responsiveness = 200
        u210.MaxTorque = math.huge
        u210.Parent = u204
        u211 = _RunService4.RenderStepped:Connect(function()
            if u208 then
                if p225 and p225.Parent and p225:IsDescendantOf(workspace) then
                    u212.CFrame = p225.CFrame * CFrame.new(0, 5, 0) * CFrame.Angles(math.rad(-90), 0, 0)
                end
            end
        end)
    end
    local function u240()
        u208 = false

        if u209 then
            u209:Destroy()
        end
        if u210 then
            u210:Destroy()
        end
        if u211 then
            u211:Disconnect()
        end
        if u212 then
            u212:Destroy()
        end

        local v235, v236, v237 = u204:GetChildren()

        while true do
            local v238

            v237, v238 = v235(v236, v237)

            if v237 == nil then
                break
            end
            if v238:IsA('Attachment') then
                v238:Destroy()
            end
        end

        if u213 then
            local v239 = {CFrame = u213}

            _TweenService2:Create(u204, TweenInfo.new(0.001, Enum.EasingStyle.Sine), v239):Play()
        end
    end

    _TextButton3.MouseButton1Click:Connect(function()
        u208 = not u208
        _TextButton3.Text = u208 and 'ON' or 'OFF'
        _TextButton3.BackgroundColor3 = u208 and Color3.fromRGB(0, 170, 0) or Color3.fromRGB(60, 60, 60)

        if u208 then
            u214 = u224()

            if u214 then
                u234(u214)
            else
                _TextButton3.Text = 'NO TARGET'
                u208 = false
            end
        else
            u240()

            u214 = nil
        end
    end)
    _Farm.newToggle('Upper', 'Attach Upper Near', false, function(p241)
        _Frame4.Visible = p241
    end)

    local _Tech = v1.newTab('Tech', 'ImageIdHere')

    _Tech.newLabel('Tech + Auto')
    _Tech.newButton('M1 Reset', 'R: M1 Reset | T: Emote Dash | H: Rotation', function()
        getgenv().keybinds = {
            m1reset = Enum.KeyCode.R,
            emotedash = Enum.KeyCode.T,
            rotation = Enum.KeyCode.H,
        }

        loadstring(game:HttpGet('https://raw.githubusercontent.com/Slaphello/M1-Reset-And-Emote-Dash-TSB-OLD-/refs/heads/main/M1R%26ED%20TSB'))()
    end)
    _Tech.newButton('Loop Dash', 'Upper Punch + Turn Off Shiftlock, Reset Or Die = Off Script', function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/Loop%20Dash%20Rework%20Script'))()
    end)
    _Tech.newButton('Kai Tech', 'M1 X3 Time', function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV2/YQANTGV2/refs/heads/main/Kai'))()
    end)
    _Tech.newButton('BackDash (Mobile)', 'By YQANTG', function()
        print('Clicked: BackDash (Mobile)')
        loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/main/backdash%20mobile'))()
    end)
    _Tech.newButton('BackDash (PC)', 'By YQANTG', function()
        print('Clicked: BackDash (PC)')
        loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/main/backdashpc'))()
    end)
    _Tech.newButton('Tornado Tech', 'Upper Punch + Turn Off Shiftlock, Reset Or Die = Off Script', function()
        print('Clicked: Tornado Tech')
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/Tornado%20Tech%20script'))()
    end)
    _Tech.newButton('Kiba Tech V1', 'M1 X3 + Upper Punch', function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTG/YQANTG/refs/heads/main/kiba.txt'))()
    end)
    _Tech.newButton('Kiba Tech V2.1', 'M1 X3 + Upper Punch ( Fix Too High )', function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/refs/heads/main/FixTooHighh.txt'))()
    end)
    _Tech.newButton('Freeze Tech', 'M1 x3', function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/refs/heads/main/hahahajjws.txt'))()
    end)
    _Tech.newButton('Tornado Twisted', 'M1 X4', function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTGV3/YQANTGV3/refs/heads/main/tornadotwisted.txt'))()
    end)
    _Tech.newButton('All In One', 'All tech', function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/YQANTG/YQANTG/refs/heads/main/alltechsceiot.txt'))()
    end)

    local _Server = v1.newTab('Server', 'ImageIdHere')

    _Server.newLabel('Server')
    _Server.newButton('Rejoin', 'Auto Rejoin', function()
        local _TeleportService = game:GetService('TeleportService')
        local _LocalPlayer6 = game.Players.LocalPlayer
        local _ScreenGui6 = Instance.new('ScreenGui')

        _ScreenGui6.Name = 'RejoinGui'
        _ScreenGui6.ResetOnSpawn = false
        _ScreenGui6.Parent = _LocalPlayer6:WaitForChild('PlayerGui')

        local _TextLabel3 = Instance.new('TextLabel')

        _TextLabel3.Size = UDim2.new(0.3, 0, 0.2, 0)
        _TextLabel3.Position = UDim2.new(0.35, 0, 0.4, 0)
        _TextLabel3.BackgroundTransparency = 1
        _TextLabel3.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel3.Font = Enum.Font.GothamBold
        _TextLabel3.TextScaled = true
        _TextLabel3.Parent = _ScreenGui6

        for v248 = 1, 1, -1 do
            _TextLabel3.Text = 'Rejoining in ' .. v248 .. '...'

            task.wait(1)
        end

        _ScreenGui6:Destroy()
        _TeleportService:Teleport(game.PlaceId, _LocalPlayer6)
    end)
    _Server.newButton('Server Hop', 'Next Server', function()
        local _TeleportService2 = game:GetService('TeleportService')
        local _HttpService = game:GetService('HttpService')
        local _LocalPlayer7 = game.Players.LocalPlayer
        local _PlaceId = game.PlaceId
        local _ScreenGui7 = Instance.new('ScreenGui', _LocalPlayer7:WaitForChild('PlayerGui'))

        _ScreenGui7.Name = 'ServerHopGui'
        _ScreenGui7.ResetOnSpawn = false

        local _TextLabel4 = Instance.new('TextLabel', _ScreenGui7)

        _TextLabel4.Size = UDim2.new(0.3, 0, 0.2, 0)
        _TextLabel4.Position = UDim2.new(0.35, 0, 0.4, 0)
        _TextLabel4.BackgroundTransparency = 1
        _TextLabel4.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel4.Font = Enum.Font.GothamBold
        _TextLabel4.TextScaled = true

        for v255 = 5, 1, -1 do
            _TextLabel4.Text = 'Hopping in ' .. v255 .. '...'

            task.wait(1)
        end

        _ScreenGui7:Destroy()

        local v263 = (function()
            local v256 = {}
            local v257, v258 = pcall(function()
                return _HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. _PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'))
            end)

            if v257 and (v258 and v258.data) then
                local v259, v260, v261 = pairs(v258.data)

                while true do
                    local v262

                    v261, v262 = v259(v260, v261)

                    if v261 == nil then
                        break
                    end
                    if v262.playing < v262.maxPlayers and v262.id ~= game.JobId then
                        table.insert(v256, v262.id)
                    end
                end
            end

            return #v256 > 0 and v256[math.random(1, #v256)] or nil
        end)()

        if v263 then
            _TeleportService2:TeleportToPlaceInstance(_PlaceId, v263, _LocalPlayer7)
        else
            warn('\u{fffd}\u{fffd}\u{fe0f} Kh\u{f4}ng t\u{ec}m \u{111}\u{1b0}\u{1ee3}c server kh\u{e1}c.')
        end
    end)
    _Server.newButton('Small Server', 'Find Small Server <5 Player', function()
        local _TeleportService3 = game:GetService('TeleportService')
        local _HttpService2 = game:GetService('HttpService')
        local _LocalPlayer8 = game.Players.LocalPlayer
        local _PlaceId2 = game.PlaceId
        local _ScreenGui8 = Instance.new('ScreenGui', _LocalPlayer8:WaitForChild('PlayerGui'))

        _ScreenGui8.Name = 'SmallServerGui'
        _ScreenGui8.ResetOnSpawn = false

        local _TextLabel5 = Instance.new('TextLabel', _ScreenGui8)

        _TextLabel5.Size = UDim2.new(0.3, 0, 0.2, 0)
        _TextLabel5.Position = UDim2.new(0.35, 0, 0.4, 0)
        _TextLabel5.BackgroundTransparency = 1
        _TextLabel5.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel5.Font = Enum.Font.GothamBold
        _TextLabel5.TextScaled = true

        for v270 = 5, 1, -1 do
            _TextLabel5.Text = 'T\u{ec}m server < 5 ng\u{1b0}\u{1edd}i trong ' .. v270 .. '...'

            task.wait(1)
        end

        _ScreenGui8:Destroy()

        local v280 = (function()
            local v271 = ''
            local v272 = {}

            for _ = 1, 5 do
                local u273 = 'https://games.roblox.com/v1/games/' .. _PlaceId2 .. '/servers/Public?sortOrder=Asc&limit=100'

                if v271 ~= '' then
                    u273 = u273 .. '&cursor=' .. v271
                end

                local v274, v275 = pcall(function()
                    return _HttpService2:JSONDecode(game:HttpGet(u273))
                end)

                if not (v274 and (v275 and v275.data)) then
                    break
                end

                local v276, v277, v278 = pairs(v275.data)

                while true do
                    local v279

                    v278, v279 = v276(v277, v278)

                    if v278 == nil then
                        break
                    end
                    if v279.playing < 5 and v279.id ~= game.JobId then
                        table.insert(v272, v279.id)
                    end
                end

                if not v275.nextPageCursor then
                    break
                end

                v271 = v275.nextPageCursor
            end

            return #v272 > 0 and v272[math.random(1, #v272)] or nil
        end)()

        if v280 then
            _TeleportService3:TeleportToPlaceInstance(_PlaceId2, v280, _LocalPlayer8)
        else
            warn('\u{fffd}\u{fffd}\u{fe0f} Kh\u{f4}ng t\u{ec}m \u{111}\u{1b0}\u{1ee3}c server < 5 ng\u{1b0}\u{1edd}i.')
        end
    end)
    _Server.newButton('Check Ping', 'Show Ping', function()
        local _LocalPlayer9 = game:GetService('Players').LocalPlayer
        local _ScreenGui9 = Instance.new('ScreenGui')

        _ScreenGui9.Name = 'PingDisplay'
        _ScreenGui9.ResetOnSpawn = false

        local v283 = _LocalPlayer9

        _ScreenGui9.Parent = _LocalPlayer9.WaitForChild(v283, 'PlayerGui')

        local _TextLabel6 = Instance.new('TextLabel')

        _TextLabel6.Size = UDim2.new(0, 150, 0, 40)
        _TextLabel6.Position = UDim2.new(1, -160, 0, 10)
        _TextLabel6.BackgroundTransparency = 0.4
        _TextLabel6.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        _TextLabel6.TextColor3 = Color3.new(1, 1, 1)
        _TextLabel6.Font = Enum.Font.GothamBold
        _TextLabel6.TextSize = 20
        _TextLabel6.Text = 'PING: -- ms'
        _TextLabel6.Parent = _ScreenGui9
        _G.PingLoop = true

        task.spawn(function()
            while _G.PingLoop do
                local v285 = _LocalPlayer9
                local v286 = math.floor(v285:GetNetworkPing() * 1000)

                _TextLabel6.Text = 'PING: ' .. v286 .. ' ms'

                if v286 <= 80 then
                    _TextLabel6.TextColor3 = Color3.fromRGB(0, 255, 0)
                elseif v286 <= 150 then
                    _TextLabel6.TextColor3 = Color3.fromRGB(255, 170, 0)
                else
                    _TextLabel6.TextColor3 = Color3.fromRGB(255, 0, 0)
                end

                task.wait(1)
            end

            _ScreenGui9:Destroy()
        end)
    end)
    _Server.newButton('Anti Lag', 'Anti Lag Script', function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/Kietba/Kietba/refs/heads/main/Antilag%20script'))()
    end)
    _Server.newToggle('Anti Afk', 'Prevents you from being kicked for inactivity', false, function(p287)
        if p287 then
            getgenv().AntiAFK_Connection = game:GetService('Players').LocalPlayer.Idled:Connect(function()
                local _VirtualUser = game:GetService('VirtualUser')

                _VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
                task.wait(1)
                _VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            end)

            warn('[\u{2705} AntiAFK]: Enabled')
        else
            if getgenv().AntiAFK_Connection then
                getgenv().AntiAFK_Connection:Disconnect()

                getgenv().AntiAFK_Connection = nil
            end

            warn('[\u{2705} AntiAFK]: Disabled')
        end
    end)

    local _Setting = v1.newTab('Setting', 'ImageIdHere')

    _Setting.newLabel('Setting')

    local _LocalPlayer10 = game:GetService('Players').LocalPlayer
    local u291 = _LocalPlayer10.Character or _LocalPlayer10.CharacterAdded:Wait()
    local u292 = {
        red = Color3.fromRGB(255, 0, 0),
        green = Color3.fromRGB(0, 255, 0),
        blue = Color3.fromRGB(0, 0, 255),
        yellow = Color3.fromRGB(255, 255, 0),
        orange = Color3.fromRGB(255, 165, 0),
        pink = Color3.fromRGB(255, 105, 180),
        purple = Color3.fromRGB(128, 0, 128),
        brown = Color3.fromRGB(139, 69, 19),
        gray = Color3.fromRGB(128, 128, 128),
        black = Color3.fromRGB(0, 0, 0),
        white = Color3.fromRGB(255, 255, 255),
        cyan = Color3.fromRGB(0, 255, 255),
        magenta = Color3.fromRGB(255, 0, 255),
        lime = Color3.fromRGB(191, 255, 0),
        indigo = Color3.fromRGB(75, 0, 130),
        violet = Color3.fromRGB(238, 130, 238),
        gold = Color3.fromRGB(255, 215, 0),
        silver = Color3.fromRGB(192, 192, 192),
        navy = Color3.fromRGB(0, 0, 128),
        teal = Color3.fromRGB(0, 128, 128),
        maroon = Color3.fromRGB(128, 0, 0),
        olive = Color3.fromRGB(128, 128, 0),
        aqua = Color3.fromRGB(0, 255, 255),
        coral = Color3.fromRGB(255, 127, 80),
        chocolate = Color3.fromRGB(210, 105, 30),
        khaki = Color3.fromRGB(240, 230, 140),
        lavender = Color3.fromRGB(230, 230, 250),
        beige = Color3.fromRGB(245, 245, 220),
        crimson = Color3.fromRGB(220, 20, 60),
        slate = Color3.fromRGB(112, 128, 144),
    }
    local u293 = nil
    local u294 = false
    local u295 = nil

    local function u298(p296, p297)
        if p296:IsA('ParticleEmitter') or (p296:IsA('Trail') or p296:IsA('Beam')) then
            p296.Color = ColorSequence.new(p297)
        end
    end
    local function u306(p299, p300)
        if u295 then
            u295:Disconnect()

            u295 = nil
        end

        local v301, v302, v303 = ipairs(p299:GetDescendants())

        while true do
            local v304

            v303, v304 = v301(v302, v303)

            if v303 == nil then
                break
            end

            u298(v304, p300)
        end

        u295 = p299.DescendantAdded:Connect(function(p305)
            if u294 then
                u298(p305, p300)
            end
        end)
    end
    local function u312(p307)
        local v308, v309, v310 = ipairs(p307:GetDescendants())

        while true do
            local v311

            v310, v311 = v308(v309, v310)

            if v310 == nil then
                break
            end
            if v311:IsA('ParticleEmitter') or (v311:IsA('Trail') or v311:IsA('Beam')) then
                v311:Destroy()
            end
        end

        u294 = false

        if u295 then
            u295:Disconnect()

            u295 = nil
        end
    end

    _LocalPlayer10.CharacterAdded:Connect(function(p313)
        u291 = p313

        if u294 and u293 then
            u306(p313, u293)
        end
    end)

    local v314, v315, v316 = pairs(u292)
    local u317 = u291
    local u318 = u306
    local u319 = u294
    local u320 = u293
    local v321 = {}

    while true do
        local v322

        v316, v322 = v314(v315, v316)

        if v316 == nil then
            break
        end

        table.insert(v321, v316)
    end

    table.sort(v321)
    _Setting.newDropdown('Select Color', 'Script By Dovi', v321, function(p323)
        if u292[p323] then
            u320 = u292[p323]
        end
    end)
    _Setting.newButton('Change Color', 'Apply Color', function()
        if u320 then
            u319 = true

            u318(u317, u320)
            print('VFX color changed to ' .. tostring(u320))
        else
            print('Please select a color first!')
        end
    end)
    _Setting.newButton('Reset Color', 'Normal Color', function()
        u312(u317)
    end)
end
