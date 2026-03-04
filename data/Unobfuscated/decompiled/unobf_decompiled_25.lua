
if shdwkcvhtf ~= true then
    game.Players.LocalPlayer:Kick('paradox disgusts from you.')
else
    local v1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/paradoxroblox/paradox/discord.gg/paradoxroblox/library'))()

    v1:window()
    v1:tab({
        name = 'main',
        image = 'rbxassetid://10723407389',
    })
    v1:tab({
        name = 'visuals',
        image = 'rbxassetid://10723346959',
    })
    v1:tab({
        name = 'miscellaneous',
        image = 'rbxassetid://10723387563',
    })
    v1:tab({
        name = 'teleports',
        image = 'rbxassetid://18752306352',
    })
    v1:tab({
        name = 'information',
        image = 'rbxassetid://10723415903',
    })

    if not game:GetService('UserInputService').KeyboardEnabled then
        v1:corebutton({
            name = 'stamina',
            callback = function(p2)
                if p2 == true then
                    _G.infstam = true
                else
                    _G.infstam = false
                end
            end,
        })
    end

    local _VirtualUser = game:GetService('VirtualUser')

    if not workspace:FindFirstChild('tpart') then
        local _Part = Instance.new('Part')

        _Part.Name = 'tpart'
        _Part.Parent = workspace
        _Part.Anchored = true
        _Part.CFrame = CFrame.new(-97.7795105, 106.606934, 101.301941, 1, 0, 0, 0, 1, 0, 0, 0, 1)
    end

    game:GetService('RunService').RenderStepped:Connect(function()
        if autofarmrtl == true then
            if game:GetService('Players').LocalPlayer.PlayerGui.ScreenGui.Menu.Decoding.Value ~= false then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.tpart.CFrame
            else
                local v5, v6, v7 = pairs(workspace.CurrentRoom:GetChildren())

                while true do
                    local v8

                    v7, v8 = v5(v6, v7)

                    if v7 == nil then
                        break
                    end

                    local v9, v10, v11 = pairs(v8:GetChildren())

                    while true do
                        local v12

                        v11, v12 = v9(v10, v11)

                        if v11 == nil then
                            break
                        end
                        if v12.Name == 'Generators' then
                            local v13, v14, v15 = pairs(v12:GetChildren())

                            while true do
                                local v16

                                v15, v16 = v13(v14, v15)

                                if v15 == nil then
                                    break
                                end
                                if workspace.Info.RequiredGenerators.Value ~= workspace.Info.GeneratorsCompleted.Value then
                                    if v16.Stats.Completed.Value == false then
                                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v16.WorldPivot
                                        workspace.CurrentCamera.CFrame = CFrame.new(workspace.CurrentCamera.CFrame.Position, v16.Prompt.Position)

                                        fireproximityprompt(v16.Prompt.ProximityPrompt)
                                    end
                                else
                                    game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.Elevators.Elevator.Base.CFrame
                                end
                            end
                        end
                    end
                end
            end
        end
    end)
    game:GetService('RunService').RenderStepped:Connect(function()
        if game:GetService('Players').LocalPlayer.PlayerGui.ScreenGui.Menu.SkillCheckFrame.Visible == true then
            local _Marker = game:GetService('Players').LocalPlayer.PlayerGui.ScreenGui.Menu.SkillCheckFrame.Marker
            local _GoldArea = game:GetService('Players').LocalPlayer.PlayerGui.ScreenGui.Menu.SkillCheckFrame.GoldArea

            if _Marker.AbsolutePosition.X < _GoldArea.AbsolutePosition.X + _GoldArea.AbsoluteSize.X and _Marker.AbsolutePosition.X + _Marker.AbsoluteSize.X > _GoldArea.AbsolutePosition.X then
                wait(0.04)
                game:GetService('VirtualInputManager'):SendKeyEvent(true, Enum.KeyCode.Space, false, game)
            end
        end
    end)
    game:GetService('Players').LocalPlayer.Idled:connect(function()
        _VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        wait(5)
        _VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    end)
    v1:slider({
        name = 'field of view',
        starting = '70',
        max = 1.2,
        min = 0.7,
        parent = 'main',
        callback = function(p19)
            fovvalue = p19
        end,
    })
    v1:slider({
        name = 'walkspeed',
        starting = '15',
        max = 1,
        min = 0.15,
        parent = 'main',
        callback = function(p20)
            wsvalue = p20
            game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = p20
        end,
    })
    v1:toggle({
        name = 'set fov',
        description = 'changes your field of view',
        parent = 'main',
        callback = function(p21)
            if p21 == true then
                setfov = true

                game:GetService('RunService').RenderStepped:Connect(function()
                    if setfov == true then
                        workspace.CurrentCamera.FieldOfView = fovvalue
                    end
                end)
            else
                setfov = false
            end
        end,
    })
    v1:toggle({
        name = 'loop walkspeed',
        description = 'loops your walkspeed to make it constant',
        parent = 'main',
        callback = function(p22)
            if p22 == true then
                setws = true

                game.Players.LocalPlayer.Character.Humanoid:GetPropertyChangedSignal('WalkSpeed'):Connect(function()
                    if setws == true then
                        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = wsvalue
                    end
                end)

                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = wsvalue
            else
                setws = false
            end
        end,
    })
    v1:toggle({
        name = 'player esp',
        description = 'shows where the players are',
        parent = 'visuals',
        callback = function(p23)
            if p23 == true then
                local v24, v25, v26 = pairs(game:GetService('Players'):GetPlayers())

                while true do
                    local v27, v28 = v24(v25, v26)

                    if v27 == nil then
                        break
                    end

                    v26 = v27

                    if v28.Character.HumanoidRootPart:FindFirstChild('playeresp') then
                        v28.Character.HumanoidRootPart.playeresp.Enabled = true
                    end
                end

                local _RunService = game:GetService('RunService')
                local _Players = game:GetService('Players')
                local _BillboardGui = Instance.new('BillboardGui')
                local _Frame = Instance.new('Frame')
                local _UIStroke = Instance.new('UIStroke')

                _BillboardGui.Parent = v
                _BillboardGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                _BillboardGui.Active = true
                _BillboardGui.AlwaysOnTop = true
                _BillboardGui.LightInfluence = 1
                _BillboardGui.Size = UDim2.new(3, 0, 5, 0)
                _Frame.Parent = _BillboardGui
                _Frame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _Frame.Size = UDim2.new(1, 0, 1, 0)
                _Frame.Name = 'playershow'
                _Frame.BackgroundTransparency = 1
                _UIStroke.Parent = _Frame
                _UIStroke.Color = Color3.fromRGB(255, 255, 255)

                _RunService.RenderStepped:Connect(function()
                    local v34 = _Players
                    local v35, v36, v37 = pairs(v34:GetChildren())

                    while true do
                        local v38

                        v37, v38 = v35(v36, v37)

                        if v37 == nil then
                            break
                        end
                        if v38.Character:FindFirstChild('HumanoidRootPart') and ((not v38.Character.HumanoidRootPart:FindFirstChild('playeresp') or v38 == game.Players.LocalPlayer) and v38 ~= game.Players.LocalPlayer) then
                            local v39 = _BillboardGui:Clone()

                            v39.Name = 'playeresp'
                            v39.Parent = v38.Character:FindFirstChild('HumanoidRootPart')
                        end
                    end
                end)
                _Players.PlayerAdded:Connect(function(p40)
                    if p40.Character:FindFirstChild('HumanoidRootPart') and (not p40.Character.HumanoidRootPart:FindFirstChild('playeresp') and p40 ~= game.Players.LocalPlayer) then
                        local v41 = _BillboardGui:Clone()

                        v41.Name = 'playeresp'
                        v41:FindFirstChild('playershow').Text = p40.Name
                        v41.Parent = v.Character:FindFirstChild('HumanoidRootPart')
                    end
                end)
            else
                local v42, v43, v44 = pairs(game:GetService('Players'):GetPlayers())

                while true do
                    local v45, v46 = v42(v43, v44)

                    if v45 == nil then
                        break
                    end

                    v44 = v45

                    if v46.Character.HumanoidRootPart:FindFirstChild('playeresp') then
                        v46.Character.HumanoidRootPart.playeresp.Enabled = false
                    end
                end
            end
        end,
    })
    v1:toggle({
        name = 'name esp',
        description = 'shows the players name',
        parent = 'visuals',
        callback = function(p47)
            if p47 == true then
                local v48, v49, v50 = pairs(game:GetService('Players'):GetPlayers())

                while true do
                    local v51, v52 = v48(v49, v50)

                    if v51 == nil then
                        break
                    end

                    v50 = v51

                    if v52.Character.Head:FindFirstChild('nameesp') then
                        v52.Character.Head.nameesp.Enabled = true
                    end
                end

                local _RunService2 = game:GetService('RunService')
                local _Players2 = game:GetService('Players')
                local _BillboardGui2 = Instance.new('BillboardGui')
                local _TextLabel = Instance.new('TextLabel')

                _BillboardGui2.Parent = v
                _BillboardGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                _BillboardGui2.Active = true
                _BillboardGui2.AlwaysOnTop = true
                _BillboardGui2.LightInfluence = 1
                _BillboardGui2.Size = UDim2.new(5, 0, 1, 0)
                _BillboardGui2.StudsOffset = Vector3.new(0, 1, 0)
                _TextLabel.Parent = _BillboardGui2
                _TextLabel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel.BackgroundTransparency = 1
                _TextLabel.BorderColor3 = Color3.fromRGB(0, 0, 0)
                _TextLabel.Size = UDim2.new(1, 0, 1, 0)
                _TextLabel.Font = Enum.Font.DenkOne
                _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel.TextSize = 14
                _TextLabel.TextStrokeTransparency = 0
                _TextLabel.Name = 'nametext'

                _RunService2.RenderStepped:Connect(function()
                    local v57 = _Players2
                    local v58, v59, v60 = pairs(v57:GetChildren())

                    while true do
                        local v61

                        v60, v61 = v58(v59, v60)

                        if v60 == nil then
                            break
                        end
                        if v61.Character:FindFirstChild('Head') and ((not v61.Character.Head:FindFirstChild('nameesp') or v61 == game.Players.LocalPlayer) and v61 ~= game.Players.LocalPlayer) then
                            local v62 = _BillboardGui2:Clone()

                            v62.Name = 'nameesp'
                            v62:FindFirstChild('nametext').Text = v61.Name
                            v62.Parent = v61.Character:FindFirstChild('Head')
                        end
                    end
                end)
                _Players2.PlayerAdded:Connect(function(p63)
                    if p63.Character:FindFirstChild('Head') and (not p63.Character.Head:FindFirstChild('nameesp') and p63 ~= game.Players.LocalPlayer) then
                        local v64 = _BillboardGui2:Clone()

                        v64.Name = 'nameesp'
                        v64:FindFirstChild('nametext').Text = p63.Name
                        v64.Parent = v.Character:FindFirstChild('Head')
                    end
                end)
            else
                local v65, v66, v67 = pairs(game:GetService('Players'):GetPlayers())

                while true do
                    local v68, v69 = v65(v66, v67)

                    if v68 == nil then
                        break
                    end

                    v67 = v68

                    if v69.Character.Head:FindFirstChild('nameesp') then
                        v69.Character.Head.nameesp.Enabled = false
                    end
                end
            end
        end,
    })
    v1:toggle({
        name = 'monster esp',
        description = 'shows where the monsters are',
        parent = 'visuals',
        callback = function(p70)
            if p70 == true then
                local v71, v72, v73 = pairs(workspace:GetDescendants())

                while true do
                    local v74, v75 = v71(v72, v73)

                    if v74 == nil then
                        break
                    end

                    v73 = v74

                    if v75.Name == 'monsteresp' then
                        v75.Enabled = true
                    end
                end

                local _RunService3 = game:GetService('RunService')
                local u77 = 0
                local u78 = 1

                local function v95()
                    if p70 == true then
                        local v79 = tick()

                        if u78 <= v79 - u77 then
                            u77 = v79

                            local _CurrentRoom = workspace:FindFirstChild('CurrentRoom')

                            if _CurrentRoom then
                                local v81, v82, v83 = ipairs(_CurrentRoom:GetChildren())

                                while true do
                                    local v84

                                    v83, v84 = v81(v82, v83)

                                    if v83 == nil then
                                        break
                                    end

                                    local _Monsters = v84:FindFirstChild('Monsters')

                                    if _Monsters then
                                        local v86, v87, v88 = ipairs(_Monsters:GetChildren())

                                        while true do
                                            local v89

                                            v88, v89 = v86(v87, v88)

                                            if v88 == nil then
                                                break
                                            end

                                            local _HumanoidRootPart = v89:FindFirstChild('HumanoidRootPart')

                                            if _HumanoidRootPart and not _HumanoidRootPart:FindFirstChild('monsteresp') then
                                                local _BillboardGui3 = Instance.new('BillboardGui')
                                                local _Frame2 = Instance.new('Frame')
                                                local _TextLabel2 = Instance.new('TextLabel')
                                                local _UIStroke2 = Instance.new('UIStroke')

                                                _BillboardGui3.Name = 'monsteresp'
                                                _BillboardGui3.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                                                _BillboardGui3.Active = true
                                                _BillboardGui3.AlwaysOnTop = true
                                                _BillboardGui3.LightInfluence = 1
                                                _BillboardGui3.Size = UDim2.new(3, 0, 5, 0)
                                                _Frame2.Parent = _BillboardGui3
                                                _Frame2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                                _Frame2.Size = UDim2.new(1, 0, 1, 0)
                                                _Frame2.Name = 'monstershow'
                                                _Frame2.BackgroundTransparency = 1
                                                _TextLabel2.Parent = _BillboardGui3
                                                _TextLabel2.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                                                _TextLabel2.BackgroundTransparency = 1
                                                _TextLabel2.BorderColor3 = Color3.fromRGB(0, 0, 0)
                                                _TextLabel2.Size = UDim2.new(1, 0, 1, 0)
                                                _TextLabel2.Font = Enum.Font.DenkOne
                                                _TextLabel2.TextColor3 = Color3.fromRGB(255, 0, 0)
                                                _TextLabel2.TextSize = 14
                                                _TextLabel2.TextStrokeTransparency = 0
                                                _TextLabel2.Text = string.lower(v89.Name)
                                                _TextLabel2.Name = 'monsternameesp'
                                                _UIStroke2.Parent = _Frame2
                                                _UIStroke2.Color = Color3.fromRGB(255, 0, 0)
                                                _BillboardGui3.Parent = _HumanoidRootPart
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end

                _RunService3.Heartbeat:Connect(v95)
            else
                local v96, v97, v98 = pairs(workspace:GetDescendants())

                while true do
                    local v99, v100 = v96(v97, v98)

                    if v99 == nil then
                        break
                    end

                    v98 = v99

                    if v100.Name == 'monsteresp' then
                        v100.Enabled = false
                    end
                end
            end
        end,
    })
    v1:toggle({
        name = 'machine esp',
        description = 'shows where the machines are',
        parent = 'visuals',
        callback = function(_)
            local _RunService4 = game:GetService('RunService')

            local function u105(p102)
                local _BillboardGui4 = Instance.new('BillboardGui')
                local _TextLabel3 = Instance.new('TextLabel')

                _BillboardGui4.Name = 'generatoresp'
                _BillboardGui4.Parent = p102
                _BillboardGui4.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                _BillboardGui4.Active = true
                _BillboardGui4.AlwaysOnTop = true
                _BillboardGui4.Size = UDim2.new(3, 0, 1, 0)
                _TextLabel3.Name = 'generatortext'
                _TextLabel3.Parent = _BillboardGui4
                _TextLabel3.BackgroundTransparency = 1
                _TextLabel3.Size = UDim2.new(1, 0, 1, 0)
                _TextLabel3.Font = Enum.Font.DenkOne
                _TextLabel3.Text = 'machine'
                _TextLabel3.TextColor3 = Color3.fromRGB(165, 165, 165)
                _TextLabel3.TextSize = 14
            end
            local function u120()
                local _CurrentRoom2 = workspace:FindFirstChild('CurrentRoom')

                if _CurrentRoom2 then
                    local v107, v108, v109 = pairs(_CurrentRoom2:GetChildren())

                    while true do
                        local v110

                        v109, v110 = v107(v108, v109)

                        if v109 == nil then
                            break
                        end

                        local _Generators = v110:FindFirstChild('Generators')

                        if _Generators then
                            local v112, v113, v114 = pairs(_Generators:GetChildren())

                            while true do
                                local v115

                                v114, v115 = v112(v113, v114)

                                if v114 == nil then
                                    break
                                end

                                local _IchorFull = v115:FindFirstChild('IchorFull')

                                if _IchorFull then
                                    if not _IchorFull:FindFirstChild('generatoresp') then
                                        u105(_IchorFull)
                                    end

                                    local _Prompt = v115:FindFirstChild('Prompt')

                                    if _Prompt then
                                        local _ProximityPrompt = _Prompt:FindFirstChild('ProximityPrompt')

                                        if _ProximityPrompt then
                                            local _generatoresp = _IchorFull:FindFirstChild('generatoresp')

                                            if _generatoresp then
                                                _generatoresp.Enabled = _ProximityPrompt.Enabled
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end

            local u121 = tick()

            _RunService4.RenderStepped:Connect(function()
                if tick() - u121 >= 1 then
                    u120()

                    u121 = tick()
                end
            end)
        end,
    })
    v1:toggle({
        name = 'item esp',
        description = 'shows where the items are',
        parent = 'visuals',
        callback = function(p122)
            if p122 == true then
                local v123, v124, v125 = pairs(workspace:GetDescendants())

                while true do
                    local v126, v127 = v123(v124, v125)

                    if v126 == nil then
                        break
                    end

                    v125 = v126

                    if v127.Name == 'itemesp' then
                        v127.Enabled = true
                    end
                end

                local _RunService5 = game:GetService('RunService')
                local _BillboardGui5 = Instance.new('BillboardGui')

                _BillboardGui5.Name = 'itemesp'
                _BillboardGui5.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
                _BillboardGui5.Active = true
                _BillboardGui5.AlwaysOnTop = true
                _BillboardGui5.LightInfluence = 1
                _BillboardGui5.Size = UDim2.new(3, 0, 1, 0)

                local _TextLabel4 = Instance.new('TextLabel')

                _TextLabel4.BackgroundTransparency = 1
                _TextLabel4.Size = UDim2.new(1, 0, 1, 0)
                _TextLabel4.Font = Enum.Font.DenkOne
                _TextLabel4.TextColor3 = Color3.fromRGB(5, 250, 148)
                _TextLabel4.TextSize = 14
                _TextLabel4.Parent = _BillboardGui5

                local function u144()
                    local _CurrentRoom3 = workspace:FindFirstChild('CurrentRoom')

                    if _CurrentRoom3 then
                        local v132, v133, v134 = pairs(_CurrentRoom3:GetChildren())

                        while true do
                            local v135

                            v134, v135 = v132(v133, v134)

                            if v134 == nil then
                                break
                            end
                            if v135:FindFirstChild('Items') then
                                local _Items = v135.Items
                                local v137, v138, v139 = pairs(_Items:GetChildren())

                                while true do
                                    local v140

                                    v139, v140 = v137(v138, v139)

                                    if v139 == nil then
                                        break
                                    end

                                    local _Prompt2 = v140:FindFirstChild('Prompt')

                                    if _Prompt2 and not _Prompt2:FindFirstChild('itemesp') then
                                        local v142 = _BillboardGui5:Clone()

                                        v142.Parent = _Prompt2

                                        local _Name = v140.Name

                                        v142:FindFirstChild('TextLabel').Text = string.lower(_Name)
                                    end
                                end
                            end
                        end
                    end
                end

                _RunService5.RenderStepped:Connect(function()
                    u144()
                end)
            else
                local v145, v146, v147 = pairs(workspace:GetDescendants())

                while true do
                    local v148, v149 = v145(v146, v147)

                    if v148 == nil then
                        break
                    end

                    v147 = v148

                    if v149.Name == 'itemesp' then
                        v149.Enabled = false
                    end
                end
            end
        end,
    })
    v1:toggle({
        name = 'auto farm',
        description = 'automatically finishes the game',
        parent = 'miscellaneous',
        callback = function(p150)
            if p150 == true then
                autofarmrtl = true
            else
                autofarmrtl = false
            end
        end,
    })
    v1:toggle({
        name = 'auto pick up items',
        description = 'automatically picks up items',
        parent = 'miscellaneous',
        callback = function(p151)
            if p151 == true then
                autopickupitems = true

                local _RunService6 = game:GetService('RunService')

                local function u168()
                    if autopickupitems == true then
                        local v153, v154, v155 = pairs(workspace.CurrentRoom:GetChildren())
                        local v156 = false

                        while true do
                            local v157

                            v155, v157 = v153(v154, v155)

                            if v155 == nil then
                                break
                            end

                            local v158, v159, v160 = pairs(v157:GetChildren())

                            while true do
                                local v161

                                v160, v161 = v158(v159, v160)

                                if v160 == nil then
                                    break
                                end
                                if v161.Name == 'Items' then
                                    local v162, v163, v164 = pairs(v161:GetChildren())

                                    while true do
                                        local v165

                                        v164, v165 = v162(v163, v164)

                                        if v164 == nil then
                                            break
                                        end
                                        if v165:FindFirstChild('Prompt') and v165.Prompt:FindFirstChild('ProximityPrompt') then
                                            local v166 = v165.Prompt.CFrame + Vector3.new(0, 5, 0)

                                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v166

                                            wait(0.5)

                                            local _ProximityPrompt2 = v165.Prompt.ProximityPrompt

                                            _ProximityPrompt2:InputHoldBegin()
                                            wait(0.1)
                                            _ProximityPrompt2:InputHoldEnd()

                                            v156 = true

                                            while v165 and v165.Parent do
                                                wait(0.1)
                                            end

                                            break
                                        end
                                    end
                                end
                                if v156 then
                                    break
                                end
                            end

                            if v156 then
                                break
                            end
                        end
                    end
                end

                local u169 = nil

                u169 = _RunService6.Heartbeat:Connect(function()
                    if autopickupitems then
                        u168()
                    else
                        u169:Disconnect()
                    end
                end)
            else
                autopickupitems = false
            end
        end,
    })
    v1:button({
        name = 'infinite stamina',
        description = 'makes you have infinite stamina',
        parent = 'miscellaneous',
        callback = function()
            game.Players.LocalPlayer.Character.Humanoid:GetPropertyChangedSignal('WalkSpeed'):Connect(function()
                if _G.infstam ~= true then
                    if workspace:FindFirstChild('InGamePlayers') and workspace.InGamePlayers:FindFirstChild(game.Players.LocalPlayer.Name) then
                        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = workspace.InGamePlayers[game.Players.LocalPlayer.Name].Stats.WalkSpeed.Value
                    end
                elseif workspace:FindFirstChild('InGamePlayers') and workspace.InGamePlayers:FindFirstChild(game.Players.LocalPlayer.Name) then
                    game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = workspace.InGamePlayers[game.Players.LocalPlayer.Name].Stats.RunSpeed.Value
                end
            end)
            game.UserInputService.InputBegan:Connect(function(p170)
                if p170.KeyCode == Enum.KeyCode.LeftShift then
                    _G.infstam = true
                end
            end)
            game.UserInputService.InputEnded:Connect(function(p171)
                if p171.KeyCode == Enum.KeyCode.LeftShift then
                    _G.infstam = false
                end
            end)

            if workspace:FindFirstChild('InGamePlayers') and workspace.InGamePlayers:FindFirstChild(game.Players.LocalPlayer.Name) then
                game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = workspace.InGamePlayers[game.Players.LocalPlayer.Name].Stats.WalkSpeed.Value
            end
            if not game:GetService('UserInputService').KeyboardEnabled then
                game.CoreGui.paradox.stamina.Visible = true
            end
        end,
    })
    v1:button({
        name = 'auto skillcheck',
        description = 'automatically passes skillchecks',
        parent = 'miscellaneous',
        callback = function()
            game:GetService('RunService').RenderStepped:Connect(function()
                if game:GetService('Players').LocalPlayer.PlayerGui.ScreenGui.Menu.SkillCheckFrame.Visible == true then
                    local _Marker2 = game:GetService('Players').LocalPlayer.PlayerGui.ScreenGui.Menu.SkillCheckFrame.Marker
                    local _GoldArea2 = game:GetService('Players').LocalPlayer.PlayerGui.ScreenGui.Menu.SkillCheckFrame.GoldArea

                    if _Marker2.AbsolutePosition.X < _GoldArea2.AbsolutePosition.X + _GoldArea2.AbsoluteSize.X and _Marker2.AbsolutePosition.X + _Marker2.AbsoluteSize.X > _GoldArea2.AbsolutePosition.X then
                        wait(0.04)
                        game:GetService('VirtualInputManager'):SendKeyEvent(true, Enum.KeyCode.Space, false, game)
                    end
                end
            end)
        end,
    })
    v1:button({
        name = 'machine',
        description = 'teleports you to a machine',
        parent = 'teleports',
        callback = function()
            local v174, v175, v176 = pairs(workspace:GetDescendants())

            while true do
                local v177

                v176, v177 = v174(v175, v176)

                if v176 == nil then
                    break
                end
                if v177.Name == 'Generators' then
                    local v178, v179, v180 = pairs(v177:GetChildren())

                    while true do
                        local v181

                        v180, v181 = v178(v179, v180)

                        if v180 == nil then
                            break
                        end
                        if v181.Prompt:FindFirstChild('ProximityPrompt') then
                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v181.IchorFull.CFrame
                        end
                    end
                end
            end
        end,
    })
    v1:button({
        name = 'item',
        description = 'teleports you to an item',
        parent = 'teleports',
        callback = function()
            local v182, v183, v184 = pairs(workspace:GetDescendants())

            while true do
                local v185

                v184, v185 = v182(v183, v184)

                if v184 == nil then
                    break
                end
                if v185.Name == 'Items' then
                    local v186, v187, v188 = pairs(v185:GetChildren())

                    while true do
                        local v189

                        v188, v189 = v186(v187, v188)

                        if v188 == nil then
                            break
                        end
                        if v189.Prompt:FindFirstChild('ProximityPrompt') then
                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v189.Prompt.CFrame
                        end
                    end
                end
            end
        end,
    })
    v1:button({
        name = 'monster',
        description = 'teleports you to a monster',
        parent = 'teleports',
        callback = function()
            local v190, v191, v192 = pairs(workspace:GetDescendants())

            while true do
                local v193

                v192, v193 = v190(v191, v192)

                if v192 == nil then
                    break
                end
                if v193.Name == 'Monsters' then
                    local v194, v195, v196 = pairs(v193:GetChildren())

                    while true do
                        local v197

                        v196, v197 = v194(v195, v196)

                        if v196 == nil then
                            break
                        end

                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v197.HumanoidRootPart.CFrame
                    end
                end
            end
        end,
    })
    v1:button({
        name = 'elevator',
        description = 'teleports you to elevator',
        parent = 'teleports',
        callback = function()
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = workspace.Info.ElevatorPrompt.CFrame
        end,
    })
    v1:label({
        name = 'game',
        message = "game: dandy's world",
        parent = 'information',
        color = Color3.fromRGB(166, 166, 166),
    })
    v1:label({
        name = 'discord',
        message = 'discord.gg/paradoxroblox',
        parent = 'information',
        color = Color3.fromRGB(115, 138, 219),
    })
end
