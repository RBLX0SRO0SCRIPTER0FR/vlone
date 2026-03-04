
if game.PlaceId ~= 9874911474 then
    print('Game Not Supported')
else
    local u1 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Qjtpd3JlKL4ajf5abqxGj/sssssss/main/ssssssssssss'))()
    local v2 = u1
    local _New = u1.New
    local v4 = {
        Name = 'Vanity | ' .. game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name,
        FolderToSave = 'Vantity',
    }
    local v5 = _New(v2, v4)
    local _Main = v5:Tab('Main')
    local _Server = v5:Tab('Server')
    local _Autofarm = v5:Tab('Autofarm')
    local _Premium = v5:Tab('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}Premium')
    local _Credits = v5:Tab('Credits')
    local _Client = _Main:Section('Client')

    _Client:Toggle('Walkspeed', false, 'Toggle', function(p12)
        if p12 == true then
            _G.SPEEDER = true

            local _ = game:GetService('Players').LocalPlayer
            local _UserInputService = game:GetService('UserInputService')

            _UserInputService.InputBegan:connect(function(p14)
                if p14.UserInputType == Enum.UserInputType.Keyboard and p14.KeyCode == Enum.KeyCode.LeftShift then
                    _G.Running = true

                    while wait(0.005) and (_G.Running == true and _G.SPEEDER == true) do
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame + game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.lookVector * 1
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame + game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.lookVector * 1
                        game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame + game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame.lookVector * 1
                    end
                end
            end)
            _UserInputService.InputEnded:connect(function(p15)
                if p15.UserInputType == Enum.UserInputType.Keyboard and p15.KeyCode == Enum.KeyCode.LeftShift then
                    _G.Running = false
                end
            end)
        else
            _G.SPEEDER = false
        end
    end)
    _Client:Button('Mod Detector', function()
        u1:Notification('Vanity', 'Vanity will now notify you if a staff member is in your server.')

        local v16, v17, v18 = pairs(game.Players:GetPlayers())
        local u19 = {
            98002074,
            2248489384,
            3602117253,
            2200404072,
            3602123223,
            1802035610,
            2035599475,
            97728999,
            210638700,
            3705304959,
        }

        while true do
            local v20

            v18, v20 = v16(v17, v18)

            if v18 == nil then
                break
            end
            if table.find(u19, v20.UserId) then
                u1:Notification('Vanity', 'A Staff member is in your server. Exit quickly.')

                local _Sound = Instance.new('Sound', game.Workspace)

                _Sound.Name = 'ALERT'
                _Sound.SoundId = 'rbxassetid://130841492'
                _Sound.Volume = 5

                _Sound:Play()
            end
        end

        game.Players.PlayerAdded:Connect(function(p22)
            if table.find(u19, p22.UserId) then
                u1:Notification('Vanity', 'A Staff member is in ur server. Exit quickly.')

                local _Sound2 = Instance.new('Sound', game.Workspace)

                _Sound2.Name = 'ALERT'
                _Sound2.SoundId = 'rbxassetid://130841492'
                _Sound2.Volume = 5

                _Sound2:Play()
            end
        end)
    end)
    _Client:Button('Fly', function()
        plr = game.Players.LocalPlayer

        local v24 = plr:GetMouse()

        localplayer = plr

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

        local u28 = 10
        local u29 = {
            a = false,
            d = false,
            w = false,
            s = false,
        }
        local u30 = nil
        local u31 = nil

        local function u35()
            local _BodyPosition = Instance.new('BodyPosition', _Core)
            local _BodyGyro = Instance.new('BodyGyro', _Core)

            _BodyPosition.Name = 'EPIXPOS'
            _BodyPosition.maxForce = Vector3.new(math.huge, math.huge, math.huge)
            _BodyPosition.position = _Core.Position
            _BodyGyro.maxTorque = Vector3.new(9000000000, 9000000000, 9000000000)
            _BodyGyro.cframe = _Core.CFrame

            while true do
                wait()

                localplayer.Character.Humanoid.PlatformStand = true

                local v34 = _BodyGyro.cframe - _BodyGyro.cframe.p + _BodyPosition.position

                if not (u29.w or (u29.s or (u29.a or u29.d))) then
                    u28 = 5
                end
                if u29.w then
                    v34 = v34 + workspace.CurrentCamera.CoordinateFrame.lookVector * u28
                    u28 = u28 + 0
                end
                if u29.s then
                    v34 = v34 - workspace.CurrentCamera.CoordinateFrame.lookVector * u28
                    u28 = u28 + 0
                end
                if u29.d then
                    v34 = v34 * CFrame.new(u28, 0, 0)
                    u28 = u28 + 0
                end
                if u29.a then
                    v34 = v34 * CFrame.new(-u28, 0, 0)
                    u28 = u28 + 0
                end
                if u28 > 10 then
                    u28 = 5
                end

                _BodyPosition.position = v34.p

                if u29.w then
                    _BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame * CFrame.Angles(-math.rad(u28 * 0), 0, 0)
                elseif u29.s then
                    _BodyGyro.cframe = workspace.CurrentCamera.CoordinateFrame * CFrame.Angles(math.rad(u28 * 0), 0, 0)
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
                    localplayer.Character.Humanoid.PlatformStand = false
                    u28 = 10

                    return
                end
            end
        end

        u30 = v24.KeyDown:connect(function(p36)
            if _Core and _Core.Parent then
                if p36 == 'w' then
                    u29.w = true
                elseif p36 == 's' then
                    u29.s = true
                elseif p36 == 'a' then
                    u29.a = true
                elseif p36 == 'd' then
                    u29.d = true
                elseif p36 == 'x' then
                    if flying ~= true then
                        flying = true

                        u35()
                    else
                        flying = false
                    end
                end
            else
                flying = false

                u30:disconnect()
                u31:disconnect()
            end
        end)
        u31 = v24.KeyUp:connect(function(p37)
            if p37 == 'w' then
                u29.w = false
            elseif p37 == 's' then
                u29.s = false
            elseif p37 == 'a' then
                u29.a = false
            elseif p37 == 'd' then
                u29.d = false
            end
        end)

        u35()
        u1:Notification('Notification', 'Press X to unfly.')
    end)
    _Client:Button('Infinite Stamina', function()
        game.Players.LocalPlayer.PlayerGui.Run.Backgrund.bar.StaminaBarScript:Destroy()
    end)
    _Client:Button('Infinite Hunger', function()
        game.Players.LocalPlayer.PlayerGui.Hunger.Backgrund.bar.HungerBarScript:Destroy()
    end)
    _Client:Slider('Field Of View', 70, 120, 70, 2.5, 'Slider', function(p38)
        game.Workspace.Camera.FieldOfView = p38
    end)
    _Client:Button('Teleport Tool', function()
        mouse = game.Players.LocalPlayer:GetMouse()
        tool = Instance.new('Tool')
        tool.RequiresHandle = false
        tool.Name = 'Click To Teleport'

        tool.Activated:connect(function()
            local v39 = mouse.Hit + Vector3.new(0, 2.5, 0)
            local v40 = CFrame.new(v39.X, v39.Y, v39.Z)

            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v40
        end)

        tool.Parent = game.Players.LocalPlayer.Backpack
    end)
    _Client:Button('Shop GUI', function()
        firetouchinterest(game:GetService('Workspace').Shop.GunShopPART, game.Players.LocalPlayer.Character.HumanoidRootPart, 0)
        task.wait(0.02)
        firetouchinterest(game:GetService('Workspace').Shop.GunShopPART, game.Players.LocalPlayer.Character.HumanoidRootPart, 1)
    end)
    _Client:Toggle('Chat Logs', false, 'chat_toggle', function(p41)
        local _Frame = game.Players.LocalPlayer.PlayerGui.Chat.Frame

        _Frame.ChatChannelParentFrame.Visible = p41
        _Frame.ChatBarParentFrame.Position = _Frame.ChatChannelParentFrame.Position + UDim2.new(UDim.new(), _Frame.ChatChannelParentFrame.Size.Y)
    end)

    local _Visuals = _Main:Section('Visuals')
    local u44 = loadstring(game:HttpGet('https://raw.githubusercontent.com/Qjtpd3JlKL4ajf5abqxGj/sssssss/main/v7sIrn2GuVvPiQU'))()
    local v45 = u44

    u44.Toggle(v45, true)
    _Visuals:Toggle('Enable ESP', false, 'Player_toggle', function(p46)
        u44.Players = p46
    end)
    _Visuals:Toggle('Text ESP', false, 'Nametoggle', function(p47)
        u44.Names = p47
    end)
    _Visuals:Toggle('Box ESP', false, 'Box_toggle', function(p48)
        u44.Boxes = p48
    end)

    local _Actions = _Main:Section('Actions')

    _Actions:Textbox('Withdraw', true, function(p50)
        game:GetService('ReplicatedStorage').BankAction:FireServer(unpack({
            'with',
            p50,
        }))
    end)
    _Actions:Textbox('Deposit', true, function(p51)
        game:GetService('ReplicatedStorage').BankAction:FireServer(unpack({
            'depo',
            p51,
        }))
    end)

    local _GunMods = _Main:Section('Gun Mods')

    _GunMods:Button('Infinite Ammo', function()
        u1:Notification('Notification', 'Press R for infinite ammo.')

        local v53, v54, v55 = pairs(getgc(true))

        while true do
            local v56

            v55, v56 = v53(v54, v55)

            if v55 == nil then
                break
            end
            if type(v56) == 'table' and (rawget(v56, 'RecoilRedution') and rawget(v56, 'FireRate')) then
                rawset(v56, 'LimitedAmmoEnabled', false)
                rawset(v56, 'Ammo', 30000)
                rawset(v56, 'MaxAmmo', 30000)
                rawset(v56, 'AmmoPerMag', 30000)
            end
        end
    end)
    _GunMods:Button('Instant Reload', function()
        local v57, v58, v59 = pairs(getgc(true))

        while true do
            local v60

            v59, v60 = v57(v58, v59)

            if v59 == nil then
                break
            end
            if type(v60) == 'table' and (rawget(v60, 'RecoilRedution') and rawget(v60, 'FireRate')) then
                rawset(v60, 'ReloadAnimationSpeed', 99)
                rawset(v60, 'ReloadTime', 0.01)
            end
        end
    end)
    _GunMods:Button('Rapid Fire', function()
        local v61, v62, v63 = pairs(getgc(true))

        while true do
            local v64

            v63, v64 = v61(v62, v63)

            if v63 == nil then
                break
            end
            if type(v64) == 'table' and (rawget(v64, 'RecoilRedution') and rawget(v64, 'FireRate')) then
                rawset(v64, 'Auto', true)
            end
        end
    end)
    _Server:Section('Server Trolling'):Button('Remove Safezone', function()
        game.Workspace.Safezone:Destroy()
    end)

    local _Autofarm2 = _Autofarm:Section('Autofarm')

    _G.BoxFarm = false

    game:GetService('RunService')

    local _CurrentCamera = workspace.CurrentCamera
    local _LocalPlayer = game.Players.LocalPlayer
    local _TweenService = game:GetService('TweenService')
    local _Text = Drawing.new('Text')
    local _Text2 = Drawing.new('Text')

    _Text.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 9, _CurrentCamera.ViewportSize.Y / 2)
    _Text.Visible = false
    _Text.Text = 'Status: Nil'
    _Text.Size = 15
    _Text.Center = true
    _Text.Color = Color3.fromRGB(188, 125, 255)
    _Text.Font = 2
    _Text2.Position = Vector2.new(_CurrentCamera.ViewportSize.X / 9, _CurrentCamera.ViewportSize.Y / 1.9)
    _Text2.Text = 'Earned: $0'
    _Text2.Visible = false
    _Text2.Size = 13
    _Text2.Center = true
    _Text2.Color = Color3.fromRGB(188, 125, 255)
    _Text2.Font = 2

    _Autofarm2:Toggle('Auto Farm', false, 'autofarm_tog', function(p71)
        if p71 ~= true then
            _G.BoxFarm = false
            _Text.Visible = false
            _Text2.Visible = false

            return
        end

        _Text.Visible = true
        _Text2.Visible = true

        local v72 = CFrame.new(-178, 3, -436)
        local _ClickDetector = game:GetService('Workspace')['Lower Garage Boxes'].ClickDetector

        CFrame.new(-806.4376831054688, 3.1579079627990723, -198.67430114746094)

        local v74 = CFrame.new(-904.542542, 4.04652786, -211.467514, -0.856985748, 5.43204426e-10, -0.51534009, 1.26542921e-9, 1, -1.05027809e-9, 0.51534009, -1.5521997e-9, -0.856985748)

        _G.BoxFarm = true
        debounce = false
        _G.cash = 0

        local v75 = 0

        debounce = true
        v75 = v75 + 1
        _Text.Text = 'Status: Going to safezone'

        _TweenService:Create(_LocalPlayer.Character.HumanoidRootPart, TweenInfo.new(0.5), {CFrame = v72}):Play()
        task.wait(0.06)

        _Text.Text = 'Status: Cooldown'

        task.wait(5)

        _Text.Text = 'Status: Grabbing box'

        local v76 = false

        fireclickdetector(_ClickDetector)
        task.wait(1)

        local v77, v78, v79 = pairs(_LocalPlayer.Character:GetChildren())

        while true do
            local v80

            v79, v80 = v77(v78, v79)

            if v79 == nil then
                break
            end
            if v80.Name == 'Box' then
                v76 = true

                break
            end
        end

        local v81, v82, v83 = pairs(_LocalPlayer.Backpack:GetChildren())

        while true do
            local v84

            v83, v84 = v81(v82, v83)

            if v83 == nil then
                break
            end
            if v84.Name == 'Box' then
                v76 = true

                break
            end
        end

        if not v76 then
        end

        _Text.Text = 'Status: Cooldown'

        task.wait(5)

        _Text.Text = 'Status: Selling box'

        _TweenService:Create(_LocalPlayer.Character.HumanoidRootPart, TweenInfo.new(0.5), {CFrame = v74}):Play()
        task.wait(0.8)
        _TweenService:Create(_LocalPlayer.Character.HumanoidRootPart, TweenInfo.new(0.5), {CFrame = v72}):Play()
        task.wait(0.5)

        _G.cash = _G.cash + 55
        debounce = false
        _Text2.Text = 'Earned: $' .. _G.cash

        if not _G.BoxFarm then
        end

        task.wait(1)

        if debounce == true then
        else
        end
    end)
    _Autofarm2:Button('Get Job', function()
        fireclickdetector(game:GetService('Workspace').MafiaMember.ClickDetector)
    end)
    _Premium:Section('Vanity Premium'):Label('\u{2728}Purchase Vanity to gain access to premium features.')

    local _VanityCredits = _Credits:Section('Vanity Credits')

    _VanityCredits:Label('Ava - Scripting/ UI ')
    _VanityCredits:Label('Zy - Scripting')
    _VanityCredits:Label('\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}Thank you for 1k+ members!\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd}\u{fffd} .gg/vanitty')
end
