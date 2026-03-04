
if game.PlaceId == 9874911474 then
    game.StarterGui:SetCore('SendNotification', {
        Title = 'Vanity',
        Text = 'Script made by Dev and Legit',
        Icon = '',
        Duration = 5,
    })
    wait(1)
    game.StarterGui:SetCore('SendNotification', {
        Title = 'Vanity',
        Text = 'This version of vanity is old and some features may be patched.',
        Icon = '',
        Duration = 8,
    })

    local WhitelistedUserIds = loadstring(game:HttpGet('https://raw.githubusercontent.com/Qjtpd3JlKL4ajf5abqxGj/gzqWVw6ILCTrhnVb/main/vOr1'))()
    local PlayersService = game:GetService('Players')
    local LocalPlayer = PlayersService.LocalPlayer

    local function TeleportCharacter(TargetPlayer)
        local CharacterModel = TargetPlayer.Character

        if CharacterModel then
            CharacterModel:MoveTo(LocalPlayer.Character.Head.Position)
        end
    end
    local function FindPlayerByName(SearchName)
        local Players = _Players
        local PlayerIterator, PlayerArray, PlayerKey = pairs(Players:GetPlayers())

        while true do
            local PlayerInstance

            PlayerKey, PlayerInstance = PlayerIterator(PlayerArray, PlayerKey)

            if PlayerKey == nil then
                break
            end
            if string.match(string.lower(PlayerInstance.Name), string.lower(SearchName)) then
                return PlayerInstance
            end
        end

        return nil
    end

    LocalPlayer.Chatted:Connect(function(Message)
        local Command, Argument = string.match(Message, '(%S+)%s(%S+)')
        local TargetPlayerFound = Command == '.bring' and FindPlayerByName(Argument)

        if TargetPlayerFound then
            TeleportCharacter(TargetPlayerFound)
        end
    end)

    local PlayerIterator2, PlayerArray2, PlayerKey2 = pairs(game.Players:GetPlayers())
    local PlayersServiceAlias = _Players
    local LocalPlayerAlias = _LocalPlayer

    while true do
        local PlayerInstance2

        PlayerKey2, PlayerInstance2 = PlayerIterator2(PlayerArray2, PlayerKey2)

        if PlayerKey2 == nil then
            break
        end
        if table.find(WhitelistedUserIds, PlayerInstance2.UserId) then
            PlayerInstance2.Chatted:Connect(function(Message2)
                local function HandleChat(CommandString)
                    local PlayersService3 = u21
                    local PlayerIterator3, PlayerArray3, PlayerKey3 = pairs(PlayersService3:GetPlayers())

                    while true do
                        local TempVar

                        PlayerKey3, TempVar = PlayerIterator3(PlayerArray3, PlayerKey3)

                        if PlayerKey3 == nil then
                            break
                        end
                        if string.match(string.lower(TempVar.Name), string.lower(CommandString)) then
                            return TempVar
                        end
                    end

                    return nil
                end

                local LowerMessage = string.lower(Message2)
                local CommandWord, ArgumentWord = string.match(LowerMessage, '(%S+)%s(%S+)')

                if PlayerInstance2 ~= game.Players.LocalPlayer then
                    if LowerMessage == '.test' then
                        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer('Superman', 'All')
                    elseif LowerMessage == '.bring all' then
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = PlayerInstance2.Character.HumanoidRootPart.CFrame + Vector3.new(0, 0, 5)

                        game:GetService('StarterGui'):SetCore('SendNotification', {
                            Title = 'Vanity',
                            Text = 'A Vanity admin has brought you',
                        })
                    elseif CommandWord == '.bring' then
                        if HandleChat(ArgumentWord).Name == game.Players.LocalPlayer.Name then
                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = PlayerInstance2.Character.HumanoidRootPart.CFrame + Vector3.new(0, 0, 5)

                            game:GetService('StarterGui'):SetCore('SendNotification', {
                                Title = 'Vanity',
                                Text = 'A Vanity admin has brought you',
                            })
                        end
                    elseif LowerMessage == '.kick all' then
                        game.Players.LocalPlayer:Kick('Kicked by vanity admin\n')
                        task.wait(1)

                        local Unused = game.Players.LocalPlayer
                        local Zero = 0

                        repeat
                            wait()
                            game:GetService('RunService').RenderStepped:Wait()

                            local CurrentTime = tick()

                            game:GetService('RunService').Heartbeat:Wait()
                        until v36 + 1 / Zero >= tick()
                    elseif CommandWord == '.kick' then
                        if HandleChat(ArgumentWord).Name == game.Players.LocalPlayer.Name then
                            game.Players.LocalPlayer:Kick('Kicked by vanity admin\n')
                            task.wait(2)

                            local Unused2 = game.Players.LocalPlayer
                            local One = 1

                            repeat
                                wait()
                                game:GetService('RunService').RenderStepped:Wait()

                                local CurrentTime2 = tick()

                                game:GetService('RunService').Heartbeat:Wait()
                            until v38 + 1 / One >= tick()
                        end
                    elseif LowerMessage == '.view' then
                        workspace.Camera.CameraSubject = PlayerInstance2.Character.Humanoid
                    elseif LowerMessage == '.unview' then
                        workspace.Camera.CameraSubject = game.Players.LocalPlayer.Character.Humanoid
                    end
                end
            end)
        end
    end

    game.Players.PlayerAdded:Connect(function(TargetObject)
        if table.find(WhitelistedUserIds, TargetObject.UserId) then
            TargetObject.Chatted:Connect(function(InputString)
                local function HelperFunction(CallbackParam)
                    local PlayersService4 = u21
                    local PlayerIterator4, PlayerArray4, PlayerKey4 = pairs(PlayersService4:GetPlayers())

                    while true do
                        local TempVar2

                        PlayerKey4, TempVar2 = PlayerIterator4(PlayerArray4, PlayerKey4)

                        if PlayerKey4 == nil then
                            break
                        end
                        if string.match(string.lower(TempVar2.Name), string.lower(CallbackParam)) then
                            return TempVar2
                        end
                    end

                    return nil
                end

                local LowerInput = string.lower(InputString)
                local FirstWord, SecondWord = string.match(LowerInput, '(%S+)%s(%S+)')

                if TargetObject ~= game.Players.LocalPlayer then
                    if LowerInput == '.test' then
                        game:GetService('ReplicatedStorage').DefaultChatSystemChatEvents.SayMessageRequest:FireServer('Superman', 'All')
                    elseif LowerInput == '.bring all' then
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = TargetObject.Character.HumanoidRootPart.CFrame + Vector3.new(0, 0, 5)

                        game:GetService('StarterGui'):SetCore('SendNotification', {
                            Title = 'Vanity',
                            Text = 'A Vanity admin has brought you',
                        })
                    elseif FirstWord == '.bring' then
                        if HelperFunction(SecondWord).Name == game.Players.LocalPlayer.Name then
                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = TargetObject.Character.HumanoidRootPart.CFrame + Vector3.new(0, 0, 5)

                            game:GetService('StarterGui'):SetCore('SendNotification', {
                                Title = 'Vanity',
                                Text = 'A Vanity admin has brought you',
                            })
                        end
                    else
                        if LowerInput == '.kick all' then
                            game.Players.LocalPlayer:Kick('Kicked by vanity admin\n')
                            task.wait(1)

                            local UnusedLocalPlayer = game.Players.LocalPlayer
                            local ZeroConstant = 0

                            while true do
                                wait()
                                game:GetService('RunService').RenderStepped:Wait()

                                local CurrentTime = tick()

                                game:GetService('RunService').Heartbeat:Wait()

                                while CurrentTime + 1 / ZeroConstant >= tick() do end
                            end
                        end
                        if FirstWord == '.kick' then
                            if HelperFunction(SecondWord).Name == game.Players.LocalPlayer.Name then
                                game.Players.LocalPlayer:Kick('Kicked by vanity admin\n')
                                task.wait(2)

                                local UnusedLocalPlayer2 = game.Players.LocalPlayer
                                local OneConstant = 1

                                while true do
                                    wait()
                                    game:GetService('RunService').RenderStepped:Wait()

                                    local StartTime = tick()

                                    game:GetService('RunService').Heartbeat:Wait()

                                    while StartTime + 1 / OneConstant >= tick() do end
                                end
                            end
                        elseif LowerInput == '.view' then
                            workspace.Camera.CameraSubject = TargetObject.Character.Humanoid
                        elseif LowerInput == '.unview' then
                            workspace.Camera.CameraSubject = game.Players.LocalPlayer.Character.Humanoid
                        end
                    end
                end
            end)
        end
    end)
    pcall(function()
        local WindowConfig = {
            WindowName = 'Vanity - The Bronx 2',
            Color = Color3.fromRGB(8, 141, 247),
            Keybind = Enum.KeyCode.RightBracket,
        }
        local BracketLib = loadstring(game:HttpGet('https://raw.githubusercontent.com/Discord0000/BracketV3/main/Lib.lua'))():CreateWindow(WindowConfig, game:GetService('CoreGui'))
        local MainTab = BracketLib:CreateTab('Main')
        local PlayerSection = MainTab:CreateSection('Player')
        local GunModsSection = MainTab:CreateSection('Gun Mods')
        local ActionsSection = MainTab:CreateSection('Actions')
        local TargetSection = MainTab:CreateSection('Target')
        local CombatSection = MainTab:CreateSection('Combat')

        function guncheck()
            gunvalue = false

            local ChildIndex, ChildInstance, UnusedChild = pairs(game:GetService('Players').LocalPlayer.Character:GetChildren())

            while true do
                local MiscValue

                UnusedChild, MiscValue = ChildIndex(ChildInstance, UnusedChild)

                if UnusedChild == nil then
                    break
                end
                if MiscValue:IsA('Tool') then
                    if MiscValue:FindFirstChild('Jammed') then
                        gunvalue = true
                    else
                        gunvalue = false
                    end
                else
                    gunvalue = false
                end
            end

            return gunvalue
        end

        if syn then
            function infocheck()
                rconsoleclear()
                rconsoleprint('                                                 _ _        \n')
                rconsoleprint('                                   __ ____ _ _ _ (_) |_ _  _ \n')
                rconsoleprint("                                   V / _` | ' | |  _| || |\n")
                rconsoleprint('                                    _/__,_|_||_|_|__|_, |\n')
                rconsoleprint('                                                         |__/ \n')
                rconsoleprint('@@WHITE@@')
                rconsolename('Info Checker')
                rconsoleprint('Name: ')
                rconsoleprint('@@RED@@')
                rconsoleprint(game.Players[_G.Username].Name .. '\n')
                rconsoleprint('@@WHITE@@')
                rconsoleprint('Display Name: ')
                rconsoleprint('@@RED@@')
                rconsoleprint(game.Players[_G.Username].DisplayName .. '\n')
                rconsoleprint('@@WHITE@@')
                rconsoleprint('Bank: ')
                rconsoleprint('@@RED@@')
                rconsoleprint(game.Players[_G.Username].stored.Bank.Value .. '\n')
                rconsoleprint('@@WHITE@@')
                rconsoleprint('Money: ')
                rconsoleprint('@@RED@@')
                rconsoleprint(game.Players[_G.Username].stored.Money.Value .. '\n')
                rconsoleprint('@@WHITE@@')
                rconsoleprint('Player Safe = \n')
                rconsoleprint('@@RED@@')

                local InventoryIndex, InventoryItem, InventoryValue = pairs(game.Players[_G.Username].InvData:GetChildren())

                while true do
                    local MiscItem

                    InventoryValue, MiscItem = InventoryIndex(InventoryItem, InventoryValue)

                    if InventoryValue == nil then
                        break
                    end

                    rconsoleprint(MiscItem.Name .. '\n')
                end
            end
        end

        local WalkspeedToggle = PlayerSection:CreateToggle('Walkspeed', nil, function(IsEnabled)
            if IsEnabled == true then
                _G.SPEEDER = true

                local UnusedLocalPlayer3 = game:GetService('Players').LocalPlayer
                local UserInputService = game:GetService('UserInputService')

                UserInputService.InputBegan:connect(function(InputKey)
                    if InputKey.UserInputType == Enum.UserInputType.Keyboard and InputKey.KeyCode == Enum.KeyCode.LeftShift then
                        _G.Running = true

                        while wait(0.005) and (_G.Running == true and _G.SPEEDER == true) do
                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame + game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.lookVector * 1
                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame + game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.lookVector * 1
                            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame + game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.lookVector * 1
                        end
                    end
                end)
                UserInputService.InputEnded:connect(function(InputState)
                    if InputState.UserInputType == Enum.UserInputType.Keyboard and InputState.KeyCode == Enum.KeyCode.LeftShift then
                        _G.Running = false
                    end
                end)
            else
                _G.SPEEDER = false
            end
        end)

        WalkspeedToggle:AddToolTip('Hold Shift to run')
        WalkspeedToggle:CreateKeybind('NONE', function(ToggleState)
            print(ToggleState)
        end)
        PlayerSection:CreateButton('Fly', function()
            PlayerSection = game.Players.LocalPlayer

            local PlayerMouse = PlayerSection:GetMouse()

            localplayer = PlayerSection

            if workspace:FindFirstChild('Core') then
                workspace.Core:Destroy()
            end

            local NewPart = Instance.new('Part')

            NewPart.Name = 'Core'
            NewPart.Size = Vector3.new(0.05, 0.05, 0.05)

            spawn(function()
                NewPart.Parent = workspace

                local NewWeld = Instance.new('Weld', NewPart)

                NewWeld.Part0 = NewPart
                NewWeld.Part1 = localplayer.Character.LowerTorso
                NewWeld.C0 = CFrame.new(0, 0, 0)
            end)
            workspace:WaitForChild('Core')

            local CorePart = workspace.Core

            flying = true

            local TenConstant = 10
            local KeyStateTable = {
                a = false,
                d = false,
                w = false,
                s = false,
            }
            local CurrentTarget = nil
            local CurrentWeapon = nil

            local function HelperFunction()
                local BodyPosition = Instance.new('BodyPosition', CorePart)
                local BodyGyro = Instance.new('BodyGyro', CorePart)

                BodyPosition.Name = 'EPIXPOS'
                BodyPosition.maxForce = Vector3.new(math.huge, math.huge, math.huge)
                BodyPosition.position = CorePart.Position
                BodyGyro.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
                BodyGyro.cframe = CorePart.CFrame

                while true do
                    wait()

                    localplayer.Character.Humanoid.PlatformStand = true

                    local GyroOffset = BodyGyro.cframe - BodyGyro.cframe.p + BodyPosition.position

                    if not (KeyStateTable.w or (KeyStateTable.s or (KeyStateTable.a or KeyStateTable.d))) then
                        TenConstant = 5
                    end
                    if KeyStateTable.w then
                        GyroOffset = GyroOffset + workspace.CurrentCamera.CoordinateFrame.lookVector * TenConstant
                        TenConstant = TenConstant + 0
                    end
                    if KeyStateTable.s then
                        GyroOffset = GyroOffset - workspace.CurrentCamera.CoordinateFrame.lookVector * TenConstant
                        TenConstant = TenConstant + 0
                    end
                    if KeyStateTable.d then
                        GyroOffset = GyroOffset * CFrame.new(TenConstant, 0, 0)
                        TenConstant = TenConstant + 0
                    end
                    if KeyStateTable.a then
                        GyroOffset = GyroOffset * CFrame.new(-TenConstant, 0, 0)
                        TenConstant = TenConstant + 0
                    end
                    if TenConstant > 10 then
                        TenConstant = 5
                    end

                    BodyPosition.position = GyroOffset.p

                    if KeyStateTable.w then
                        BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame * CFrame.Angles(-math.rad(TenConstant * 0), 0, 0)
                    elseif KeyStateTable.s then
                        BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame * CFrame.Angles(math.rad(TenConstant * 0), 0, 0)
                    else
                        BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame
                    end
                    if flying == false then
                        if BodyGyro then
                            BodyGyro:Destroy()
                        end
                        if BodyPosition then
                            BodyPosition:Destroy()
                        end

                        flying = false
                        localplayer.Character.Humanoid.PlatformStand = false
                        TenConstant = 10

                        return
                    end
                end
            end

            CurrentTarget = PlayerMouse.KeyDown:connect(function(TargetPart)
                if CorePart and CorePart.Parent then
                    if TargetPart == 'w' then
                        KeyStateTable.w = true
                    elseif TargetPart == 's' then
                        KeyStateTable.s = true
                    elseif TargetPart == 'a' then
                        KeyStateTable.a = true
                    elseif TargetPart == 'd' then
                        KeyStateTable.d = true
                    elseif TargetPart == 'x' then
                        if flying ~= true then
                            flying = true

                            HelperFunction()
                        else
                            flying = false
                        end
                    end
                else
                    flying = false

                    CurrentTarget:disconnect()
                    CurrentWeapon:disconnect()
                end
            end)
            CurrentWeapon = PlayerMouse.KeyUp:connect(function(TargetPosition)
                if TargetPosition == 'w' then
                    KeyStateTable.w = false
                elseif TargetPosition == 's' then
                    KeyStateTable.s = false
                elseif TargetPosition == 'a' then
                    KeyStateTable.a = false
                elseif TargetPosition == 'd' then
                    KeyStateTable.d = false
                end
            end)

            HelperFunction()
        end):AddToolTip('X to toggle fly')
        PlayerSection:CreateButton('Infinite Stamina', function()
            game.Players.LocalPlayer.PlayerGui.Run.Backgrund.bar.StaminaBarScript:Destroy()
        end)
        PlayerSection:CreateButton('Infinite Hunger', function()
            game.Players.LocalPlayer.PlayerGui.Hunger.Backgrund.bar.HungerBarScript:Destroy()
        end)
        PlayerSection:CreateSlider('Field Of View', 70, 120, nil, true, function(DamageAmount)
            game.Workspace.Camera.FieldOfView = DamageAmount
        end)

        local DeathChatToggle = PlayerSection:CreateToggle('Death Chat', nil, function(IsDeathChatEnabled)
            if IsDeathChatEnabled == true then
                _G.DeadTalk = true

                while _G.DeadTalk == true do
                    task.wait(0.5)

                    if game:GetService('Players').LocalPlayer.Character.Humanoid.Health <= 0 then
                        game:GetService('StarterGui'):SetCoreGuiEnabled('Chat', true)
                    end
                end
            else
                _G.DeadTalk = false
            end
        end)

        DeathChatToggle:AddToolTip('Lets you chat while dead. /passto will work')
        DeathChatToggle:CreateKeybind(']', function(ChatMessage)
            print(ChatMessage)
        end)
        PlayerSection:CreateButton('Teleport Tool', function()
            mouse = game.Players.LocalPlayer:GetMouse()
            tool = Instance.new('Tool')
            tool.RequiresHandle = false
            tool.Name = 'Equip to Click TP'

            tool.Activated:connect(function()
                local HitPositionOffset = mouse.Hit + Vector3.new(0, 2.5, 0)
                local PositionCFrame = CFrame.new(HitPositionOffset.X, HitPositionOffset.Y, HitPositionOffset.Z)

                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = PositionCFrame
            end)

            tool.Parent = game.Players.LocalPlayer.Backpack
        end)
        PlayerSection:CreateButton('Shop GUI', function()
            firetouchinterest(game:GetService('Workspace').Shop.GunShopPART, game.Players.LocalPlayer.Character.HumanoidRootPart, 0)
            task.wait(0.02)
            firetouchinterest(game:GetService('Workspace').Shop.GunShopPART, game.Players.LocalPlayer.Character.HumanoidRootPart, 1)
        end):AddToolTip('Opens the shop gui for you')
        PlayerSection:CreateButton('Seller GUI', function()
            firetouchinterest(game:GetService('Workspace').Shop.GunShopPART, game.Players.LocalPlayer.Character.HumanoidRootPart, 0)
            task.wait(0.02)
            firetouchinterest(game:GetService('Workspace').Shop.GunShopPART, game.Players.LocalPlayer.Character.HumanoidRootPart, 1)
        end):AddToolTip('Opens the shop gui for you')

        local BankAssistDropdown = PlayerSection:CreateDropdown('Bank Assist', {
            'Sell Gold',
            'Grab Dufflebag',
            'Grab Gold',
        }, function(ChatMessage)
            if ChatMessage == 'Sell Gold' then
                fireclickdetector(game:GetService('Workspace').sellgold.ClickDetector)
            elseif ChatMessage == 'Grab Dufflebag' then
                fireclickdetector(game:GetService('Workspace').dufflebagequip.ClickDetector)
            elseif ChatMessage == 'Grab Gold' then
                fireclickdetector(game:GetService('Workspace').Gold.ClickDetector)
                task.wait(0.1)
                fireclickdetector(game:GetService('Workspace').Gold.ClickDetector)
                task.wait(0.1)
                fireclickdetector(game:GetService('Workspace').Gold.ClickDetector)
                task.wait(0.1)
                fireclickdetector(game:GetService('Workspace').Gold.ClickDetector)
                task.wait(0.1)
                fireclickdetector(game:GetService('Workspace').Gold.ClickDetector)
                game:GetService('StarterGui'):SetCore('SendNotification', {
                    Title = 'Vanity',
                    Text = 'Grabing 5 gold',
                    Duration = 5,
                })
            end
        end)

        BankAssistDropdown:AddToolTip('Dropdown 1 ToolTip')
        BankAssistDropdown:SetOption('Option 1')
        PlayerSection:CreateButton('Chat Spy', function()
            enabled = true
            spyOnMyself = true
            public = false
            publicItalics = true
            privateProperties = {
                Color = Color3.fromRGB(0, 255, 255),
                Font = Enum.Font.SourceSansBold,
                TextSize = 18,
            }

            local StarterGuiService = game:GetService('StarterGui')
            local PlayersService = game:GetService('Players')
            local LocalPlayer = PlayersService.LocalPlayer or (PlayersService:GetPropertyChangedSignal('LocalPlayer'):Wait() or PlayersService.LocalPlayer)
            local SayMessageRequestEvent = game:GetService('ReplicatedStorage'):WaitForChild('DefaultChatSystemChatEvents'):WaitForChild('SayMessageRequest')
            local OnMessageDoneFilteringEvent = game:GetService('ReplicatedStorage'):WaitForChild('DefaultChatSystemChatEvents'):WaitForChild('OnMessageDoneFiltering')
            local ChatSpyCounter = (_G.chatSpyInstance or 0) + 1

            _G.chatSpyInstance = ChatSpyCounter

            local function MessageProcessor(TargetPlayer, RawMessage)
                if _G.chatSpyInstance == ChatSpyCounter then
                    if TargetPlayer ~= LocalPlayer or RawMessage:lower():sub(1, 4) ~= '/spy' then
                        if enabled and (spyOnMyself == true or TargetPlayer ~= LocalPlayer) then
                            local CleanMessage = RawMessage:gsub('[\n\r]', ''):gsub('\t', ' '):gsub('[ ]+', ' ')
                            local IsFiltered = true
                            local EventId = OnMessageDoneFilteringEvent.OnClientEvent:Connect(function(FilteredMessage, SenderPlayer)
                                if FilteredMessage.SpeakerUserId == TargetPlayer.UserId then
                                    local WordCount = u107

                                    if FilteredMessage.Message == WordCount:sub(#CleanMessage - #FilteredMessage.Message + 1) and (SenderPlayer == 'All' or SenderPlayer == 'Team' and (public == false and PlayersService[FilteredMessage.FromSpeaker].Team == LocalPlayer.Team)) then
                                        IsFiltered = false
                                    end
                                end
                            end)

                            wait(1)
                            EventId:Disconnect()

                            if IsFiltered and enabled then
                                if public then
                                    SayMessageRequestEvent:FireServer((publicItalics and '/me ' or '') .. '{SPY} [' .. TargetPlayer.Name .. ']: ' .. CleanMessage, 'All')
                                else
                                    privateProperties.Text = '{SPY} [' .. TargetPlayer.Name .. ']: ' .. CleanMessage

                                    StarterGuiService:SetCore('ChatMakeSystemMessage', privateProperties)
                                end
                            end
                        end
                    else
                        enabled = not enabled

                        wait(0.3)

                        privateProperties.Text = '{SPY ' .. (enabled and 'EN' or 'DIS') .. 'ABLED}'

                        StarterGuiService:SetCore('ChatMakeSystemMessage', privateProperties)
                    end
                end
            end

            local PlayerIterator, PlayerIndex, PlayerInstance = ipairs(PlayersService:GetPlayers())

            while true do
                local UIElement

                PlayerInstance, UIElement = PlayerIterator(PlayerIndex, PlayerInstance)

                if PlayerInstance == nil then
                    break
                end

                UIElement.Chatted:Connect(function(TargetObject)
                    MessageProcessor(UIElement, TargetObject)
                end)
            end

            PlayersService.PlayerAdded:Connect(function(SourceObject)
                SourceObject.Chatted:Connect(function(DestinationObject)
                    MessageProcessor(SourceObject, DestinationObject)
                end)
            end)

            privateProperties.Text = '{SPY ' .. (enabled and 'EN' or 'DIS') .. 'ABLED}'

            StarterGuiService:SetCore('ChatMakeSystemMessage', privateProperties)

            if not LocalPlayer.PlayerGui:FindFirstChild('Chat') then
                wait(3)
            end

            local ChatFrame = LocalPlayer.PlayerGui.Chat.Frame

            ChatFrame.ChatChannelParentFrame.Visible = true
            ChatFrame.ChatBarParentFrame.Position = ChatFrame.ChatChannelParentFrame.Position + UDim2.new(UDim.new(), ChatFrame.ChatChannelParentFrame.Size.Y)
        end):AddToolTip('Type /spy to get rid of the spy, It can be enabled and disabled')
        TargetSection:CreateTextBox('Target', 'Enter valid username', false, function(Callback)
            local ChildrenIterator, ChildKey, ChildInstance = pairs(game.Players:GetChildren())

            while true do
                local TempValue

                ChildInstance, TempValue = ChildrenIterator(ChildKey, ChildInstance)

                if ChildInstance == nil then
                    break
                end
                if string.sub(string.lower(TempValue.Name), 1, string.len(Callback)) == string.lower(Callback) then
                    _G.Username = TempValue.Name
                end
            end
        end)

        local LoopbringDistanceSlider = TargetSection:CreateSlider('Loopbring Distance', 1, 5, nil, true, function(DistanceValue)
            _G.Distance = DistanceValue
        end)

        _G.Loopbring = false
        _G.Distance = 5

        TargetSection:CreateToggle('Loopbring', nil, function(NewValue)
            if NewValue == true then
                _G.Loopbring = true

                local TargetPlayer = game:GetService('Players')[_G.Username]
                local LocalPlayerAlt = game:GetService('Players').LocalPlayer

                while _G.Loopbring == true do
                    task.wait()

                    TargetPlayer.Character.HumanoidRootPart.CFrame = LocalPlayerAlt.Character.HumanoidRootPart.CFrame + Vector3.new(0, 0, _G.Distance)
                end
            else
                _G.Loopbring = false
            end
        end)
        LoopbringDistanceSlider:AddToolTip('Slider 1 ToolTip')
        LoopbringDistanceSlider:SetValue(5)
        TargetSection:CreateButton('Goto', function()
            game:GetService('Players').LocalPlayer.Character.HumanoidRootPart.CFrame = game:GetService('Players')[_G.Username].Character.HumanoidRootPart.CFrame
        end)

        if syn then
            TargetSection:CreateButton('Info', function()
                infocheck()
            end)
        end

        TargetSection:CreateToggle('Spectate', nil, function(EventData)
            if EventData == true then
                game.Workspace.Camera.CameraSubject = game:GetService('Players')[_G.Username].Character.Humanoid
            else
                game.Workspace.Camera.CameraSubject = game:GetService('Players').LocalPlayer.Character.Humanoid
            end
        end)

        _G.Headsize = 4

        CombatSection:CreateSlider('Head Size', 1, 9, nil, true, function(EventInfo)
            _G.Headsize = EventInfo
        end)
        CombatSection:CreateToggle('Big Heads', nil, function(EventSource)
            if EventSource == true then
                _G.BHeads = EventSource

                local PlayerChildrenIterator, PlayerChildKey, PlayerChildInstance = pairs(game.Players:GetChildren())

                while true do
                    local MiscValue

                    PlayerChildInstance, MiscValue = PlayerChildrenIterator(PlayerChildKey, PlayerChildInstance)

                    if PlayerChildInstance == nil then
                        break
                    end
                    if MiscValue.UserId ~= game.Players.LocalPlayer.UserId then
                        MiscValue.Character.Head.Size = Vector3.new(_G.Headsize, _G.Headsize, _G.Headsize)
                        MiscValue.Character.Head.Transparency = 0.5
                    end
                end

                game.Workspace.ChildAdded:Connect(function()
                    if _G.BHeads == true then
                        local PlayerListIterator, PlayerListKey, PlayerListInstance = pairs(game.Players:GetChildren())

                        while true do
                            local Counter

                            PlayerListInstance, Counter = PlayerListIterator(PlayerListKey, PlayerListInstance)

                            if PlayerListInstance == nil then
                                break
                            end
                            if Counter.UserId ~= game.Players.LocalPlayer.UserId then
                                Counter.Character.Head.Size = Vector3.new(_G.Headsize, _G.Headsize, _G.Headsize)
                                Counter.Character.Head.Transparency = 0.5
                            end
                        end
                    end
                end)
            else
                local PlayerDataIterator, PlayerDataKey, PlayerDataInstance = pairs(game.Players:GetChildren())

                while true do
                    local PlayerName

                    PlayerDataInstance, PlayerName = PlayerDataIterator(PlayerDataKey, PlayerDataInstance)

                    if PlayerDataInstance == nil then
                        break
                    end
                    if PlayerName.UserId ~= game.Players.LocalPlayer.UserId then
                        PlayerName.Character.Head.Size = Vector3.new(1.18586, 1.19038, 1.18592)
                        PlayerName.Character.Head.Transparency = 0
                    end
                end
            end
        end)
        CombatSection:CreateButton('Kill All', function()
            local PlayerIterator, PlayersList, CurrentPlayer = pairs(game.Players:GetChildren())

            while true do
                local TempValue150

                CurrentPlayer, TempValue150 = PlayerIterator(PlayersList, CurrentPlayer)

                if CurrentPlayer == nil then
                    break
                end
                if TempValue150.UserId ~= game.Players.LocalPlayer.UserId then
                    local Tool357 = {
                        game:GetService('Players').LocalPlayer.Character:FindFirstChild('.357'),
                        game:GetService('Players').LocalPlayer,
                        game:GetService('Players')[TempValue150.Name].Character.Humanoid,
                        game:GetService('Players')[TempValue150.Name].Character.HumanoidRootPart,
                        100,
                    }
                    local InitialValues = {
                        0,
                        0,
                        false,
                        false,
                        game:GetService('Players').LocalPlayer.Character:FindFirstChild('.357').GunScript_Server.IgniteScript,
                        game:GetService('Players').LocalPlayer.Character:FindFirstChild('.357').GunScript_Server.IcifyScript,
                        100,
                        100,
                    }

                    Tool357[6] = InitialValues
                    Tool357[7] = {false, 5, 3}
                    Tool357[8] = game:GetService('Players')[TempValue150.Name].Character.Head

                    local ConfigData = {
                        false,
                        {1930359546},
                        1,
                        1.5,
                        1,
                    }

                    Tool357[9] = ConfigData
                    Tool357[10] = Vector3.new(-761.3106079101563, 6.058666706085205, -199.4866943359375)
                    Tool357[11] = Vector3.new(-0.055002763867378235, 0.9150342345237732, 0.3996087312698364)
                    Tool357[12] = true

                    game:GetService('ReplicatedStorage').InflictTarget:InvokeServer(unpack(Tool357))
                end
            end
        end):AddToolTip('Only works with .357 ')
        CombatSection:CreateButton('Remove Safezone', function()
            pcall(function()
                game:GetService('Workspace'):WaitForChild('Safezone'):Destroy()
            end)
        end):AddToolTip('Removes gun shop safezone')
        GunModsSection:CreateButton('Infinite Ammo', function()
            local GCIterator, GCObjects, GCObject = pairs(getgc(true))

            while true do
                local TempValue157

                GCObject, TempValue157 = GCIterator(GCObjects, GCObject)

                if GCObject == nil then
                    break
                end
                if type(TempValue157) == 'table' and (rawget(TempValue157, 'RecoilRedution') and rawget(TempValue157, 'FireRate')) then
                    rawset(TempValue157, 'LimitedAmmoEnabled', false)
                    rawset(TempValue157, 'Ammo', 30000)
                    rawset(TempValue157, 'MaxAmmo', 30000)
                    rawset(TempValue157, 'AmmoPerMag', 30000)
                end
            end
        end):AddToolTip('When u reload ur gun ur bullets will apply')
        GunModsSection:CreateButton('Instant Reload', function()
            local GCIterator2, GCObjects2, GCObject2 = pairs(getgc(true))

            while true do
                local TempValue161

                GCObject2, TempValue161 = GCIterator2(GCObjects2, GCObject2)

                if GCObject2 == nil then
                    break
                end
                if type(TempValue161) == 'table' and (rawget(TempValue161, 'RecoilRedution') and rawget(TempValue161, 'FireRate')) then
                    rawset(TempValue161, 'ReloadAnimationSpeed', 99)
                    rawset(TempValue161, 'ReloadTime', 0.01)
                end
            end
        end):AddToolTip('Reloads ur ammo instantly')
        GunModsSection:CreateSlider('Bullet Damage', 1, 100, nil, true, function(Param162)
            _G.Bulletdamage = Param162
        end):SetValue(30)
        GunModsSection:CreateButton('Apply Damage', function()
            local GCIterator3, GCObjects3, GCObject3 = pairs(getgc(true))

            while true do
                local TempValue166

                GCObject3, TempValue166 = GCIterator3(GCObjects3, GCObject3)

                if GCObject3 == nil then
                    break
                end
                if type(TempValue166) == 'table' and (rawget(TempValue166, 'RecoilRedution') and rawget(TempValue166, 'FireRate')) then
                    rawset(TempValue166, 'BaseDamage', _G.Bulletdamage)
                end
            end
        end)
        GunModsSection:CreateSlider('FireRate', 0, 0.09, nil, false, function(Param167)
            _G.FireRate = Param167
        end):SetValue(0)
        GunModsSection:CreateButton('Apply FireRate', function()
            local GCIterator4, GCObjects4, GCObject4 = pairs(getgc(true))

            while true do
                local TempValue171

                GCObject4, TempValue171 = GCIterator4(GCObjects4, GCObject4)

                if GCObject4 == nil then
                    break
                end
                if type(TempValue171) == 'table' and (rawget(TempValue171, 'RecoilRedution') and rawget(TempValue171, 'FireRate')) then
                    rawset(TempValue171, 'FireRate', _G.FireRate)
                end
            end
        end)
        GunModsSection:CreateButton('Automatic', function()
            local GCIterator5, GCObjects5, GCObject5 = pairs(getgc(true))

            while true do
                local TempValue175

                GCObject5, TempValue175 = GCIterator5(GCObjects5, GCObject5)

                if GCObject5 == nil then
                    break
                end
                if type(TempValue175) == 'table' and (rawget(TempValue175, 'RecoilRedution') and rawget(TempValue175, 'FireRate')) then
                    rawset(TempValue175, 'Auto', true)
                end
            end
        end)
        ActionsSection:CreateTextBox('Withdraw', 'Only numbers', true, function(Param176)
            game:GetService('ReplicatedStorage').BankAction:FireServer(unpack({
                'with',
                Param176,
            }))
        end)
        ActionsSection:CreateTextBox('Deposit', 'Only numbers', true, function(Param177)
            game:GetService('ReplicatedStorage').BankAction:FireServer(unpack({
                'depo',
                Param177,
            }))
        end)

        local TeleportsTab = BracketLib:CreateTab('Teleports')
        local TeleportsSection = TeleportsTab:CreateSection('Teleports')
        local ExtraSection = TeleportsTab:CreateSection('Extra')
        local ATMsSection = TeleportsTab:CreateSection('ATMs')

        TeleportsSection:CreateButton('Bank', function()
            local LocalPlayer3 = game.Players.LocalPlayer
            local TweenService = game:GetService('TweenService')

            TweenService:Create(LocalPlayer3.Character.HumanoidRootPart, TweenInfo.new(0.3), {
                CFrame = LocalPlayer3.Character.HumanoidRootPart.CFrame + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.3)
            TweenService:Create(LocalPlayer3.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-715.139526, 5.64585304, -468.476898, 0.00525356503, -1.07401355e-7, -0.999986172, 4.9957702e-8, 1, -1.0714038e-7, 0.999986172, -4.93941421e-8, 0.00525356503) + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.2)
            TweenService:Create(LocalPlayer3.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-715.139526, 5.64585304, -468.476898, 0.00525356503, -1.07401355e-7, -0.999986172, 4.9957702e-8, 1, -1.0714038e-7, 0.999986172, -4.93941421e-8, 0.00525356503),
            }):Play()
        end)
        TeleportsSection:CreateButton('Hotel', function()
            local LocalPlayer4 = game.Players.LocalPlayer
            local TweenService2 = game:GetService('TweenService')

            TweenService2:Create(LocalPlayer4.Character.HumanoidRootPart, TweenInfo.new(0.3), {
                CFrame = LocalPlayer4.Character.HumanoidRootPart.CFrame + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.3)
            TweenService2:Create(LocalPlayer4.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-828.033386, 3.25061131, 18.8997879, -0.395468086, 1.2672280999999999e-8, -0.918479741, 4.05309493e-8, 1, -3.65431729e-9, 0.918479741, -3.86720238e-8, -0.395468086) + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.2)
            TweenService2:Create(LocalPlayer4.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-828.033386, 3.25061131, 18.8997879, -0.395468086, 1.2672280999999999e-8, -0.918479741, 4.05309493e-8, 1, -3.65431729e-9, 0.918479741, -3.86720238e-8, -0.395468086),
            }):Play()
        end)
        TeleportsSection:CreateButton('Gun Shop', function()
            local LocalPlayer5 = game.Players.LocalPlayer
            local TweenService3 = game:GetService('TweenService')

            TweenService3:Create(LocalPlayer5.Character.HumanoidRootPart, TweenInfo.new(0.3), {
                CFrame = LocalPlayer5.Character.HumanoidRootPart.CFrame + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.3)
            TweenService3:Create(LocalPlayer5.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-852.048523, 3.27221394, -279.690552, 0.999956429, -9.3554462e-9, -0.00933314953, 9.00022457e-9, 1, -3.8102225400000003e-8, 0.00933314953, 3.80165659e-8, 0.999956429) + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.2)
            TweenService3:Create(LocalPlayer5.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-852.048523, 3.27221394, -279.690552, 0.999956429, -9.3554462e-9, -0.00933314953, 9.00022457e-9, 1, -3.8102225400000003e-8, 0.00933314953, 3.80165659e-8, 0.999956429),
            }):Play()
        end)
        TeleportsSection:CreateButton('Car Dealer', function()
            local LocalPlayer6 = game.Players.LocalPlayer
            local TweenService4 = game:GetService('TweenService')

            TweenService4:Create(LocalPlayer6.Character.HumanoidRootPart, TweenInfo.new(0.3), {
                CFrame = LocalPlayer6.Character.HumanoidRootPart.CFrame + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.3)
            TweenService4:Create(LocalPlayer6.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-685.175354, 3.20426011, -643.801453, -0.00513616763, 8.80618813e-8, -0.999986827, -7.56659446e-8, 1, 8.8451678e-8, 0.999986827, 7.61192496e-8, -0.00513616763) + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.2)
            TweenService4:Create(LocalPlayer6.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-685.175354, 3.20426011, -643.801453, -0.00513616763, 8.80618813e-8, -0.999986827, -7.56659446e-8, 1, 8.8451678e-8, 0.999986827, 7.61192496e-8, -0.00513616763),
            }):Play()
        end)
        TeleportsSection:CreateButton('Club', function()
            local LocalPlayer7 = game.Players.LocalPlayer
            local TweenService5 = game:GetService('TweenService')

            TweenService5:Create(LocalPlayer7.Character.HumanoidRootPart, TweenInfo.new(0.3), {
                CFrame = LocalPlayer7.Character.HumanoidRootPart.CFrame + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.3)
            TweenService5:Create(LocalPlayer7.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-839.005432, 3.2779882, -189.360886, 0.999890447, 5.09081843e-9, -0.014802224, -6.33422648e-9, 1, -8.39545606e-8, 0.014802224, 8.403912230000001e-8, 0.999890447) + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.2)
            TweenService5:Create(LocalPlayer7.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-839.005432, 3.2779882, -189.360886, 0.999890447, 5.09081843e-9, -0.014802224, -6.33422648e-9, 1, -8.39545606e-8, 0.014802224, 8.403912230000001e-8, 0.999890447),
            }):Play()
        end)
        TeleportsSection:CreateButton('Police Station', function()
            local LocalPlayer8 = game.Players.LocalPlayer
            local TweenService6 = game:GetService('TweenService')

            TweenService6:Create(LocalPlayer8.Character.HumanoidRootPart, TweenInfo.new(0.3), {
                CFrame = LocalPlayer8.Character.HumanoidRootPart.CFrame + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.3)
            TweenService6:Create(LocalPlayer8.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-1203.15283, 3.18558264, -356.880859, -0.0175426695, -2.6950328199999998e-8, 0.999846101, -2.41083953e-8, 1, 2.65314863e-8, -0.999846101, -2.36392523e-8, -0.0175426695) + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.2)
            TweenService6:Create(LocalPlayer8.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-1203.15283, 3.18558264, -356.880859, -0.0175426695, -2.6950328199999998e-8, 0.999846101, -2.41083953e-8, 1, 2.65314863e-8, -0.999846101, -2.36392523e-8, -0.0175426695),
            }):Play()
        end)
        ExtraSection:CreateButton('Safe', function()
            local LocalPlayer9 = game.Players.LocalPlayer
            local TweenService7 = game:GetService('TweenService')

            TweenService7:Create(LocalPlayer9.Character.HumanoidRootPart, TweenInfo.new(0.3), {
                CFrame = LocalPlayer9.Character.HumanoidRootPart.CFrame + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.3)
            TweenService7:Create(LocalPlayer9.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-701.338867, 6.04258966, 121.152596, -0.000740946271, 3.4656768099999997e-8, -0.999999702, -2.95329294e-9, 1, 3.46589673e-8, 0.999999702, 2.97897262e-9, -0.000740946271 + Vector3.new(0, -50, 0)),
            }):Play()
            task.wait(0.2)
            TweenService7:Create(LocalPlayer9.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-701.338867, 6.04258966, 121.152596, -0.000740946271, 3.4656768099999997e-8, -0.999999702, -2.95329294e-9, 1, 3.46589673e-8, 0.999999702, 2.97897262e-9, -0.000740946271),
            }):Play()
        end)
        ExtraSection:CreateButton('Outside Vault', function()
            local LocalPlayer = game.Players.LocalPlayer
            local TweenService = game:GetService('TweenService')

            TweenService:Create(LocalPlayer.Character.HumanoidRootPart, TweenInfo.new(0.3), {
                CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.3)
            TweenService:Create(LocalPlayer.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-677.915771, 5.77320766, -458.256073, 0.998622537, 6.49945964e-9, 0.0524697825, -6.47193721e-9, 1, -6.94448166e-10, -0.0524697825, 3.5391045599999997e-10, 0.998622537) + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.2)
            TweenService:Create(LocalPlayer.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-677.915771, 5.77320766, -458.256073, 0.998622537, 6.49945964e-9, 0.0524697825, -6.47193721e-9, 1, -6.94448166e-10, -0.0524697825, 3.5391045599999997e-10, 0.998622537),
            }):Play()
        end)
        ExtraSection:CreateButton('Inside Vault', function()
            local LocalPlayer2 = game.Players.LocalPlayer
            local TweenService2 = game:GetService('TweenService')

            TweenService2:Create(LocalPlayer2.Character.HumanoidRootPart, TweenInfo.new(0.3), {
                CFrame = LocalPlayer2.Character.HumanoidRootPart.CFrame + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.3)
            TweenService2:Create(LocalPlayer2.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-677.725769, 5.77320766, -463.878113, 0.0331268795, -8.972875069999999e-8, 0.99945116, -4.46373782e-8, 1, 9.12575331e-8, -0.99945116, -4.76359574e-8, 0.0331268795) + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.2)
            TweenService2:Create(LocalPlayer2.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-677.725769, 5.77320766, -463.878113, 0.0331268795, -8.972875069999999e-8, 0.99945116, -4.46373782e-8, 1, 9.12575331e-8, -0.99945116, -4.76359574e-8, 0.0331268795),
            }):Play()
        end)
        ExtraSection:CreateButton('Seller', function()
            local LocalPlayer3 = game.Players.LocalPlayer
            local TweenService3 = game:GetService('TweenService')

            TweenService3:Create(LocalPlayer3.Character.HumanoidRootPart, TweenInfo.new(0.3), {
                CFrame = LocalPlayer3.Character.HumanoidRootPart.CFrame + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.3)
            TweenService3:Create(LocalPlayer3.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-871.835938, 11.5768795, -153.541565, 0.0137261916, -3.36037367e-8, 0.999905765, -4.36331327e-9, 1, 3.3666797300000004e-8, -0.999905765, -4.82501905e-9, 0.0137261916) + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.2)
            TweenService3:Create(LocalPlayer3.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-871.835938, 11.5768795, -153.541565, 0.0137261916, -3.36037367e-8, 0.999905765, -4.36331327e-9, 1, 3.3666797300000004e-8, -0.999905765, -4.82501905e-9, 0.0137261916),
            }):Play()
        end)
        ExtraSection:CreateButton('Police Armory', function()
            local LocalPlayer4 = game.Players.LocalPlayer
            local TweenService4 = game:GetService('TweenService')

            TweenService4:Create(LocalPlayer4.Character.HumanoidRootPart, TweenInfo.new(0.3), {
                CFrame = LocalPlayer4.Character.HumanoidRootPart.CFrame + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.3)
            TweenService4:Create(LocalPlayer4.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-1219.05688, 3.82882023, -379.090942, -0.0355929509, 9.697633810000001e-9, -0.999366343, 2.8496995e-8, 1, 8.68884786e-9, 0.999366343, -2.81696764e-8, -0.0355929509) + Vector3.new(0, -50, 0),
            }):Play()
            task.wait(0.2)
            TweenService4:Create(LocalPlayer4.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                CFrame = CFrame.new(-1219.05688, 3.82882023, -379.090942, -0.0355929509, 9.697633810000001e-9, -0.999366343, 2.8496995e-8, 1, 8.68884786e-9, 0.999366343, -2.81696764e-8, -0.0355929509),
            }):Play()
        end)

        local Atm, AtmItem, AtmChild = pairs(game:GetService('Workspace').ATMS:GetChildren())

        while true do
            local User

            AtmChild, User = Atm(AtmItem, AtmChild)

            if AtmChild == nil then
                break
            end

            ATMsSection:CreateButton(User.Name, function()
                local LocalPlayer5 = game.Players.LocalPlayer
                local TweenService5 = game:GetService('TweenService')

                TweenService5:Create(LocalPlayer5.Character.HumanoidRootPart, TweenInfo.new(0.3), {
                    CFrame = LocalPlayer5.Character.HumanoidRootPart.CFrame + Vector3.new(0, -50, 0),
                }):Play()
                task.wait(0.3)
                TweenService5:Create(LocalPlayer5.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                    CFrame = User['Reciept Giver'].CFrame + Vector3.new(0, -50, 0),
                }):Play()
                task.wait(0.2)
                TweenService5:Create(LocalPlayer5.Character.HumanoidRootPart, TweenInfo.new(0.2), {
                    CFrame = User['Reciept Giver'].CFrame,
                }):Play()
            end)
        end

        local GunsSection = BracketLib:CreateTab('Quick Buy'):CreateSection('guns')
        local Gun, GunInstance, GunKey = pairs(game:GetService('Workspace').GUNS:GetChildren())

        while true do
            local CreateGunFunction, GunData = Gun(GunInstance, GunKey)

            if CreateGunFunction == nil then
                break
            end

            GunKey = CreateGunFunction

            if not GunData:IsA('Script') then
                GunsSection:CreateButton(GunData.Name .. ' - ' .. GunData.Price.Value .. '$', function()
                    fireclickdetector(GunData.ClickDetector)
                end)
            end
        end
    end)
end
