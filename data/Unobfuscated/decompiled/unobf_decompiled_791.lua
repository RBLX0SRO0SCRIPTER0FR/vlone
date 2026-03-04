
function execute()
    getgenv().ControlType = 'Controlled'

    setfenv(loadstring(game:HttpGet('https://raw.githubusercontent.com/yes1nt/yes/refs/heads/main/Resources')), getgenv())()

    ignore = '\r\ntask.spawn(function()\r\nif getgenv().AlreadyHasJumpscareWaiting == nil then\r\ngetgenv().AlreadyHasJumpscareWaiting = true\r\nlocal function LoadModel(ID)\r\n    return game:GetObjects("rbxassetid://"..tostring(ID))[1]\r\nend\r\nlocal creepyguy = LoadModel(85939355706499)\r\ntask.wait(math.random(60, 60*5))\r\ngame:GetService("StarterGui"):SetCore("SendNotification", {\r\n    Title = "Happy April Fools!";\r\n    Text = "Uhh hi.";\r\n    Duration = 5;\r\n})\r\ntask.wait(20)\r\nPlayers = game:GetService("Players")\r\nLocalPlayer = Players.LocalPlayer\r\nCharacter = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()\r\nfunction JumpScare()\r\n    local defaults = {}\r\n    local todisconnect = {}\r\n    local guis = {}\r\n    local todelete = {}\r\n    local function Horror()\r\n        \r\n        table.insert(todelete, creepyguy)\r\n        local function MoveModel(model, position)\r\n            position = Vector3.new(position.X, position.Y, position.Z)\r\n            local parts = {}\r\n            for _, v in pairs(model:GetDescendants()) do\r\n                if v:IsA("BasePart") then\r\n                    table.insert(parts, v)\r\n                end\r\n            end\r\n            if #parts == 0 then return end\r\n            local PosReference = parts[1].Position\r\n            for _, part in pairs(parts) do\r\n                part.CFrame = part.CFrame - PosReference + position\r\n            end\r\n            return parts[1]\r\n        end\r\n        for _, v in pairs(creepyguy:GetDescendants()) do\r\n            if v:IsA("BasePart") then\r\n                v.Anchored = true\r\n            end\r\n        end\r\n        local function CameraOrigin()\r\n            local Camera = workspace.CurrentCamera\r\n            return Camera.CFrame - Camera.CFrame.Position + Camera.Focus.Position\r\n        end\r\n        local creepyguypos = Character.HumanoidRootPart.Position + Vector3.new(CameraOrigin().LookVector.X, 0, CameraOrigin().LookVector.Z).Unit * 10\r\n        local creepyguypart = MoveModel(creepyguy, creepyguypos)\r\n        creepyguy.Parent = workspace\r\n        task.spawn(function()\r\n            task.wait(2)\r\n            while task.wait() and creepyguy.Parent == workspace do\r\n                MoveModel(creepyguy, creepyguypart.CFrame + creepyguypart.CFrame.LookVector * 0.3)\r\n            end\r\n        end)\r\n        local function PlaySound(ID, Speed, Volume, Position, Start)\r\n            local sound = Instance.new("Sound")\r\n            sound.SoundId = ID\r\n            sound.PlaybackSpeed = Speed or 1\r\n            sound.Volume = Volume or 1\r\n            local pos = Instance.new("Part")\r\n            pos.Anchored = true\r\n            pos.CanCollide = false\r\n            pos.Transparency = 1\r\n            local Parent = workspace\r\n            if Position then\r\n                pos.CFrame = Position\r\n                pos.Parent = workspace\r\n                Parent = pos\r\n            end\r\n            sound.TimePosition = Start or 0\r\n            sound.Parent = Parent\r\n            sound:Play()\r\n            sound.Ended:Connect(function()\r\n                sound:Destroy()\r\n                pos:Destroy()\r\n            end)\r\n            return sound\r\n        end\r\n        local Lighting = game:GetService("Lighting")\r\n        local SoundService = game:GetService("SoundService")\r\n        local StarterGui = game:GetService("StarterGui")\r\n        local Players = game:GetService("Players")\r\n        local ContentProvider = game:GetService("ContentProvider")\r\n        local RunService = game:GetService("RunService")\r\n        local HttpService = game:GetService("HttpService")\r\n        local UserSettings = UserSettings():GetService("UserGameSettings")\r\n        defaults.Lighting = {\r\n            Ambient = Lighting.Ambient,\r\n            Brightness = Lighting.Brightness,\r\n            ClockTime = Lighting.ClockTime,\r\n            GlobalShadows = Lighting.GlobalShadows\r\n        }\r\n        defaults.OriginalEffects = {}\r\n        for _, v in ipairs(Lighting:GetChildren()) do\r\n            if v:IsA("BloomEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("Atmosphere") or v:IsA("Sky") then\r\n                table.insert(defaults.OriginalEffects, v:Clone())\r\n            end\r\n        end\r\n        defaults.Player = {\r\n            CameraMode = LocalPlayer.CameraMode,\r\n            CameraMinZoomDistance = LocalPlayer.CameraMinZoomDistance,\r\n            CameraMaxZoomDistance = LocalPlayer.CameraMaxZoomDistance,\r\n            DevEnableMouseLock = LocalPlayer.DevEnableMouseLock\r\n        }\r\n        defaults.CoreGui = {}\r\n        for _, v in ipairs(Enum.CoreGuiType:GetEnumItems()) do\r\n            defaults.CoreGui[v.Name] = StarterGui:GetCoreGuiEnabled(v)\r\n        end\r\n        defaults.UserSettings = {\r\n            MasterVolume = pcall(function() return UserSettings.MasterVolume end) and UserSettings.MasterVolume,\r\n            GraphicsQualityLevel = pcall(function() return UserSettings.GraphicsQualityLevel end) and UserSettings.GraphicsQualityLevel\r\n        }\r\n        for _, gui in pairs(LocalPlayer:GetDescendants()) do\r\n            if gui:IsA("GuiObject") and gui.Visible then\r\n                gui.Visible = false\r\n                table.insert(guis, gui)\r\n            end\r\n        end\r\n        local Camera = workspace.CurrentCamera\r\n        Lighting.Ambient = Color3.fromRGB(70, 0, 0)\r\n        Lighting.Brightness = 100\r\n        Lighting.ClockTime = 3\r\n        Lighting.GlobalShadows = false\r\n        local Lighting = game:GetService("Lighting")\r\n        local ClockTimeChanger = Lighting:GetPropertyChangedSignal("ClockTime"):Connect(function()\r\n            if Lighting.ClockTime ~= 3 then\r\n                Lighting.ClockTime = 3\r\n            end\r\n        end)\r\n        table.insert(todisconnect, ClockTimeChanger)\r\n        for _, v in ipairs(Lighting:GetChildren()) do\r\n            if v:IsA("BloomEffect") or v:IsA("ColorCorrectionEffect") then\r\n                v:Destroy()\r\n            end\r\n        end\r\n        local bloom = Instance.new("BloomEffect")\r\n        bloom.Intensity = 30\r\n        bloom.Size = 56\r\n        bloom.Threshold = 3.606\r\n        bloom.Parent = Lighting\r\n        local colorCorrection = Instance.new("ColorCorrectionEffect")\r\n        colorCorrection.Brightness = 1\r\n        colorCorrection.Contrast = 2\r\n        colorCorrection.Saturation = 0.1\r\n        colorCorrection.TintColor = Color3.fromRGB(25, 25, 25)\r\n        colorCorrection.Parent = Lighting\r\n        local atmosphere = Lighting:FindFirstChildWhichIsA("Atmosphere") or Instance.new("Atmosphere")\r\n        atmosphere.Density = 0.65\r\n        atmosphere.Color = Color3.fromRGB(100, 1, 1)\r\n        atmosphere.Offset = 0.25\r\n        atmosphere.Parent = Lighting\r\n        local sky = Lighting:FindFirstChildWhichIsA("Sky") or Instance.new("Sky")\r\n        sky.SkyboxBk = "rbxassetid://130183496"\r\n        sky.SkyboxDn = "rbxassetid://130183496"\r\n        sky.SkyboxFt = "rbxassetid://130183496"\r\n        sky.SkyboxLf = "rbxassetid://130183496"\r\n        sky.SkyboxRt = "rbxassetid://130183496"\r\n        sky.SkyboxUp = "rbxassetid://130183496"\r\n        sky.MoonTextureId = "0"\r\n        sky.SunTextureId = "0"\r\n        sky.Parent = Lighting\r\n        PlaySound("rbxassetid://1592934514", 1, 7)\r\n        local ambience = Instance.new("Sound")\r\n        ambience.SoundId = "rbxassetid://1427189017"\r\n        ambience.Volume = 0.1\r\n        ambience.Looped = true\r\n        ambience.Parent = SoundService\r\n        ambience:Play()\r\n        local heartBeat = Instance.new("Sound")\r\n        heartBeat.SoundId = "rbxassetid://1839088414"\r\n        heartBeat.Volume = 3\r\n        heartBeat.Looped = true\r\n        heartBeat.Parent = SoundService\r\n        heartBeat:Play()\r\n        pcall(function()\r\n            UserSettings.MasterVolume = 10\r\n            UserSettings.GraphicsQualityLevel = 10\r\n        end)\r\n        LocalPlayer.CameraMode = Enum.CameraMode.LockFirstPerson\r\n        LocalPlayer.CameraMinZoomDistance = 0\r\n        LocalPlayer.CameraMaxZoomDistance = 0\r\n        LocalPlayer.DevEnableMouseLock = false\r\n        local SoundRemover = workspace.DescendantAdded:Connect(function(sound)\r\n            if sound:IsA("Sound") then\r\n                if sound.SoundId ~= "rbxassetid://1839088414" and sound.SoundId ~= "rbxassetid://1427189017" then\r\n                    sound.Volume = 0\r\n                    task.wait()\r\n                    sound:Destroy()\r\n                end\r\n            end\r\n        end)\r\n        table.insert(todisconnect, SoundRemover)\r\n    end\r\n    local function RemoveHorror()\r\n        local Lighting = game:GetService("Lighting")\r\n        local SoundService = game:GetService("SoundService")\r\n        local StarterGui = game:GetService("StarterGui")\r\n        local Players = game:GetService("Players")\r\n        local UserSettings = UserSettings():GetService("UserGameSettings")\r\n        for _, gui in pairs(guis) do\r\n            gui.Visible = true\r\n        end\r\n        for _, connection in ipairs(todisconnect) do\r\n            if connection.Connected then\r\n                connection:Disconnect()\r\n            end\r\n        end\r\n        todisconnect = {}\r\n        for property, value in pairs(defaults.Lighting or {}) do\r\n            Lighting[property] = value\r\n        end\r\n        for _, v in ipairs(Lighting:GetChildren()) do\r\n            if v:IsA("BloomEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("Atmosphere") or v:IsA("Sky") then\r\n                v:Destroy()\r\n            end\r\n        end\r\n        for _, v in pairs(todelete) do\r\n            v:Destroy()\r\n        end\r\n        if defaults.OriginalEffects then\r\n            for _, effect in ipairs(defaults.OriginalEffects) do\r\n                effect:Clone().Parent = Lighting\r\n            end\r\n        end\r\n        for _, sound in ipairs(SoundService:GetChildren()) do\r\n            if sound:IsA("Sound") and (sound.SoundId == "rbxassetid://1427189017" or sound.SoundId == "rbxassetid://1839088414") then\r\n                sound:Stop()\r\n                sound:Destroy()\r\n            end\r\n        end\r\n        pcall(function()\r\n            UserSettings.MasterVolume = defaults.UserSettings.MasterVolume or 10\r\n            UserSettings.GraphicsQualityLevel = defaults.UserSettings.GraphicsQualityLevel or 10\r\n        end)\r\n        LocalPlayer.CameraMode = defaults.Player.CameraMode or Enum.CameraMode.Classic\r\n        LocalPlayer.CameraMinZoomDistance = defaults.Player.CameraMinZoomDistance or 0.5\r\n        LocalPlayer.CameraMaxZoomDistance = defaults.Player.CameraMaxZoomDistance or 400\r\n        LocalPlayer.DevEnableMouseLock = defaults.Player.DevEnableMouseLock or true\r\n    end\r\n    Horror()\r\n    task.wait(10)\r\n    RemoveHorror()\r\nend\r\nJumpScare()\r\nend\r\nend)\r\n'

    game:GetService('StarterGui'):SetCore('ChatMakeSystemMessage', {
        Text = '\u{fffd}\u{fffd}\u{5f61} Made by friedpotatomatoe \u{5f61}\u{2605}. \n\n Just find me on Discord, I can make you your own private moveset for some $',
        Color = Color3.fromRGB(0, 255, 127),
        Font = Enum.Font.GothamBlack,
        FontSize = Enum.FontSize.Size48,
    })

    Players = game:GetService('Players')
    LocalPlayer = Players.LocalPlayer

    task.spawn(function()
        while task.wait() do
            local v1, v2, v3 = pairs(Players:GetChildren())

            while true do
                local v4

                v3, v4 = v1(v2, v3)

                if v3 == nil then
                    break
                end

                v4.HealthDisplayDistance = math.huge
                v4.NameDisplayDistance = math.huge
            end
        end
    end)

    Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    Backpack = LocalPlayer:WaitForChild('Backpack')
    Dead = false

    Character.Humanoid.Died:Once(function()
        Dead = true
    end)

    function GetClosestPlayer()
        local _huge = math.huge
        local v6 = next
        local v7, v8 = game.Workspace.Live:GetChildren()
        local v9 = nil

        while true do
            local v10

            v8, v10 = v6(v7, v8)

            if v8 == nil then
                break
            end
            if v10.Name ~= LocalPlayer.Name and (v10:FindFirstChild('HumanoidRootPart') ~= nil and (v10:FindFirstChild('Humanoid') ~= nil and v10:FindFirstChild('Humanoid').Health > 0)) then
                local _magnitude = (v10.HumanoidRootPart.Position - LocalPlayer.Character.HumanoidRootPart.Position).magnitude

                if _magnitude < _huge then
                    v9 = v10
                    _huge = _magnitude
                end
            end
        end

        return v9
    end
    function ChangePos(p12, p13)
        p12.CFrame = p12.CFrame - p12.CFrame.Position + Vector3.new(p13.X, p13.Y, p13.Z)
    end
    function FreezeCam(p14)
        local _Part = Instance.new('Part')

        _Part.Parent = workspace
        _Part.CFrame = p14 or Character.Head.CFrame
        game.Workspace.CurrentCamera.CameraSubject = _Part

        _Part:destroy()
    end
    function UnfreezeCam()
        game.Workspace.CurrentCamera.CameraSubject = Character.Humanoid
    end
    function TaskDestroy(p16)
        pcall(function()
            p16:destroy()
        end)
    end
    function M1()
        pcall(function()
            local function v19(p17)
                local v18 = {
                    {
                        Goal = p17,
                        Mobile = true,
                    },
                }

                game:GetService('Players').LocalPlayer.Character.Communicate:FireServer(unpack(v18))
            end

            v19('LeftClick')
            v19('LeftClickRelease')
        end)
    end
    function CubicleParticle(p20, p21, p22, p23, p24, p25, p26)
        local u27 = ({
            'Spin',
            'Orbital',
            'Float',
            'Fall',
            'Freeze',
        })[p25]
        local _Part2 = Instance.new('Part')

        _Part2.Anchored = true
        _Part2.Material = Enum.Material.Neon
        _Part2.CanCollide = false
        _Part2.CFrame = p20 * CFrame.Angles(math.random(0, 100), math.random(0, 100), math.random(0, 100))
        _Part2.Color = p21
        _Part2.Size = Vector3.new(p22, p22, p22)
        _Part2.Transparency = p23
        _Part2.Parent = workspace

        local _PointLight = Instance.new('PointLight')

        _PointLight.Brightness = p24
        _PointLight.Color = p21
        _PointLight.Range = p22 * 5
        _PointLight.Parent = _Part2

        local u30 = true

        task.spawn(function()
            local u31 = p22 / 100
            local u32 = p22 / 100
            local u33 = p22 / 100

            task.spawn(function()
                pcall(function()
                    while u30 do
                        for _ = 1, 20 do
                            _Part2.CFrame = _Part2.CFrame * CFrame.Angles(u31, u32, u33)

                            task.wait()
                        end

                        u31 = math.random(1, 2) == 1 and p22 / 100 or -1 * p22 / 50
                        u32 = math.random(1, 2) == 1 and p22 / 100 or -1 * p22 / 50
                        u33 = math.random(1, 2) == 1 and p22 / 100 or -1 * p22 / 50
                    end
                end)
            end)

            if u27 ~= 'Spin' then
                if u27 ~= 'Orbital' then
                    if u27 ~= 'Float' then
                        if u27 ~= 'Fall' then
                            if u27 == 'Freeze' then
                                u30 = false
                                _Part2.CFrame = p20
                            end
                        else
                            task.spawn(function()
                                pcall(function()
                                    while task.wait() do
                                        _Part2.Position = _Part2.Position - Vector3.new(0, p22 / 20, 0)
                                    end
                                end)
                            end)
                        end
                    else
                        task.spawn(function()
                            pcall(function()
                                while task.wait() do
                                    _Part2.Position = _Part2.Position + Vector3.new(0, p22 / 20, 0)
                                end
                            end)
                        end)
                    end
                else
                    task.spawn(function()
                        pcall(function()
                            local v34 = 0

                            while task.wait() do
                                v34 = v34 + math.rad(5)

                                local v35 = p22 * 3 * math.cos(v34)
                                local v36 = p22 * 3 * math.sin(v34)

                                _Part2.Position = p20.Position + Vector3.new(v35, 0, v36)
                            end
                        end)
                    end)
                end
            end
        end)

        if p26 > 0.2 then
            task.spawn(function()
                task.wait(p26 - 0.2)

                _Part2.Size = Vector3.new(p22, p22, p22)

                game:GetService('TweenService'):Create(_Part2, TweenInfo.new(0.2, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                    Size = Vector3.new(0.1, 0.1, 0.1),
                }):Play()
            end)
        else
            _Part2.Size = Vector3.new(p22, p22, p22)

            game:GetService('TweenService'):Create(_Part2, TweenInfo.new(p26, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                Size = Vector3.new(0.1, 0.1, 0.1),
            }):Play()
        end

        task.spawn(function()
            task.wait(p26)
            _Part2:destroy()

            _Part2 = nil

            _PointLight:destroy()

            _PointLight = nil
        end)

        return _Part2
    end
    function PlayAnimation(p37, p38, p39, p40)
        local u41 = p40 or false
        local _Animation = Instance.new('Animation')

        _Animation.AnimationId = p37

        local u43 = Character.Humanoid.Animator:LoadAnimation(_Animation)

        u43:Play()

        u43.TimePosition = p39 or 0

        u43:AdjustSpeed(p38 or 1)

        if u41 then
            task.spawn(function()
                task.wait(u41)
                u43:Stop()
            end)
        end

        return u43
    end
    function StopAnimation(p44)
        local v45, v46, v47 = ipairs(Character.Humanoid:FindFirstChildOfClass('Animator'):GetPlayingAnimationTracks())

        while true do
            local v48

            v47, v48 = v45(v46, v47)

            if v47 == nil then
                break
            end
            if v48.Animation.AnimationId == p44 then
                v48:Stop()
            end
        end
    end
    function StopAllAnimation()
        local v49, v50, v51 = pairs(Character.Humanoid:GetPlayingAnimationTracks())

        while true do
            local v52

            v51, v52 = v49(v50, v51)

            if v51 == nil then
                break
            end

            v52:Stop()
        end
    end
    function PlaySound(p53, p54)
        local _Sound = Instance.new('Sound')

        _Sound.Parent = workspace
        _Sound.SoundId = p53
        _Sound.PlaybackSpeed = p54 or 1

        local v56 = _Sound

        _Sound.Play(v56)
        _Sound.Ended:Connect(function()
            _Sound:Destroy()
        end)
    end
    function Skill(p57, p58, p59)
        local _Tool = Instance.new('Tool')

        _Tool.Name = p57
        _Tool.RequiresHandle = false
        _Tool.Parent = Backpack

        _Tool:SetAttribute('Cooldown', p59)

        local u61 = nil
        local u62 = p59 or 0
        local u63 = LocalPlayer.PlayerGui.Hotbar.Backpack.LocalScript.Cooldown:Clone()

        if Backpack:GetAttribute('CustomSkills') == nil then
            Backpack:SetAttribute('CustomSkills', -1)
        end

        Backpack:SetAttribute('CustomSkills', Backpack:GetAttribute('CustomSkills') + 1)

        for v64 = 1, 13 do
            local v65 = v64
            local _Text = LocalPlayer.PlayerGui.Hotbar.Backpack.Hotbar[tostring(v65)].Base.ToolName.Text

            if _Text == _Tool.Name then
                u61 = LocalPlayer.PlayerGui.Hotbar.Backpack.Hotbar[tostring(v65)].Base
                _Tool.Name = _Tool.Name .. 'ID:' .. tostring(Backpack:GetAttribute('CustomSkills'))
                LocalPlayer.PlayerGui.Hotbar.Backpack.Hotbar[tostring(v65)].Base.ToolName.Text = _Text
            end
        end

        u63.Parent = u61.Parent
        u63.Size = UDim2.new(1, 0, 0, 0)

        if Backpack:GetAttribute('CustomSkills') == nil then
            Backpack:SetAttribute('CustomSkills', -1)
        end

        Backpack:SetAttribute('CustomSkills', Backpack:GetAttribute('CustomSkills') + 1)

        local u67 = u61.Activated:Connect(function()
            if u63.Size == UDim2.new(1, 0, 0, 0) then
                u61.Overlay.Visible = false
                u63.Size = UDim2.new(1, 0, -1, 0)

                game:GetService('TweenService'):Create(u63, TweenInfo.new(u62, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = UDim2.new(1, 0, 0, 0),
                }):Play()
                p58()
            end
        end)

        function IntToKey(p68)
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
            })[p68 + 1]
        end

        local u70 = game:GetService('UserInputService').InputBegan:Connect(function(p69)
            if p69.KeyCode == IntToKey(tostring(u61.Parent)) and u63.Size == UDim2.new(1, 0, 0, 0) then
                u61.Overlay.Visible = false
                u63.Size = UDim2.new(1, 0, -1, 0)

                game:GetService('TweenService'):Create(u63, TweenInfo.new(u62, Enum.EasingStyle.Linear, Enum.EasingDirection.Out), {
                    Size = UDim2.new(1, 0, 0, 0),
                }):Play()
                p58()
            end
        end)
        local u72 = _Tool.AncestryChanged:Connect(function(_, p71)
            if p71 == nil then
                u67:Disconnect()
                u70:Disconnect()
                PlayerDied:Disconnect()
            elseif p71 == workspace.Live:FindFirstChild(LocalPlayer.Name) then
                task.wait()

                _Tool.Parent = Backpack
            end
        end)

        Character.Humanoid.Died:Once(function()
            u67:Disconnect()
            u70:Disconnect()
            u72:Disconnect()
        end)

        return _Tool
    end

    Character.Humanoid.Animator.AnimationPlayed:Connect(function(p73)
        local _AnimationId = p73.Animation.AnimationId

        if _AnimationId == 'rbxassetid://10466974800' then
            StopAnimation('rbxassetid://10466974800')
            PlayAnimation('rbxassetid://18897695481', 3, 0, 1.7)
            PlayAnimation('rbxassetid://17363256069', 0, 7, 1.5)
        elseif _AnimationId == 'rbxassetid://10469639222' then
            BackTP = true

            task.wait(0.3)

            BackTP = false
        elseif _AnimationId == 'rbxassetid://10470104242' then
            StopAnimation('rbxassetid://10470104242')
            StopAnimation('rbxassetid://15957361339')
            PlayAnimation('rbxassetid://17859015788', 2)
        elseif _AnimationId == 'rbxassetid://11365563255' then
            StopAnimation('rbxassetid://11365563255')
            PlayAnimation('rbxassetid://13071982935', 0.7)

            TableFlipStart = tick()

            while task.wait() and tick() - TableFlipStart < 8 do
                local _LookVector = workspace.CurrentCamera.CFrame.LookVector
                local _Unit = Vector3.new(_LookVector.X, 0, _LookVector.Z).Unit

                Character.HumanoidRootPart.CFrame = CFrame.lookAt(Character.HumanoidRootPart.Position, Character.HumanoidRootPart.Position + _Unit)
            end
        elseif _AnimationId == 'rbxassetid://12983333733' then
            StopAnimation('rbxassetid://12983333733')
            task.wait(0.5)
            PlayAnimation('rbxassetid://13073745835', 0.15)
        end
    end)

    function MakeGetTrashcanSkill()
        TrashcanSkill = Skill('Trashcan', function()
            if not (UsingTrashcanSkill or Character:FindFirstChild('Trash Can')) then
                UsingTrashcanSkill = true

                local function v81()
                    local v77, v78, v79 = pairs(workspace.Map.Trash:GetChildren())

                    while true do
                        local v80

                        v79, v80 = v77(v78, v79)

                        if v79 == nil then
                            break
                        end
                        if not v80:GetAttribute('Broken') then
                            return v80.Trashcan
                        end
                    end
                end

                if v81() then
                    local _CFrame = Character.HumanoidRootPart.CFrame

                    while task.wait() and not Dead and not Character:FindFirstChild('Trash Can') do
                        local v83 = Invisible and 3 or 1

                        FreezeCam(_CFrame)

                        _CFrame = _CFrame + Character.Humanoid.MoveDirection * v83

                        ChangePos(Character.HumanoidRootPart, v81().CFrame - Character.HumanoidRootPart.CFrame.LookVector * 5)

                        Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)

                        M1()
                    end

                    UnfreezeCam()
                    ChangePos(Character.HumanoidRootPart, _CFrame)

                    Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)

                    task.spawn(function()
                        while task.wait() and not Dead and Character:FindFirstChild('Trash Can') do
                            if not Invisible then
                                ChangePos(Character.HumanoidRootPart, Character.HumanoidRootPart.CFrame + Character.Humanoid.MoveDirection)
                            end
                        end
                    end)
                end

                UsingTrashcanSkill = false
            end
        end, 0.7)
    end
    function MakePhantomBlinkSkill()
        PhantomBlinkSkill = Skill('Phantom Blink', function()
            PlaySound('rbxassetid://5066021887')
            PlayAnimation('rbxassetid://15957361339', 0.5, 0, 0.5)

            if Character.Humanoid.MoveDirection.Magnitude ~= 0 then
                local v84 = Character.HumanoidRootPart.CFrame + Character.Humanoid.MoveDirection * 50

                game:GetService('TweenService'):Create(Character.HumanoidRootPart, TweenInfo.new(0.3), {CFrame = v84}):Play()
                task.wait(0.3)

                Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
            elseif BackTP then
                StopAnimation('rbxassetid://15957361339')

                local v85 = Character.HumanoidRootPart.CFrame - Character.HumanoidRootPart.CFrame.LookVector * 25

                game:GetService('TweenService'):Create(Character.HumanoidRootPart, TweenInfo.new(0.3), {CFrame = v85}):Play()
                task.wait(0.3)

                Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
            else
                local _HumanoidRootPart = Character.HumanoidRootPart

                if GetClosestPlayer() then
                    _HumanoidRootPart = GetClosestPlayer().HumanoidRootPart
                end

                local v87 = os.clock()

                while os.clock() - v87 < 0.3 do
                    local v88 = game:GetService('TweenService'):Create(Character.HumanoidRootPart, TweenInfo.new(0.3 - (os.clock() - v87)), {
                        CFrame = CFrame.new(0, 0, 0) + _HumanoidRootPart.Position + _HumanoidRootPart.Parent.Humanoid.MoveDirection * 5,
                    })

                    v88:Play()
                    task.wait()
                    v88:Cancel()
                end

                Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
            end
        end, 0.1)
    end
    function MakeVibralShiftSkill()
        Invisible = false
        VibralShiftSkill = Skill('Vibral Shift', function()
            if Invisible then
                Invisible = false
            else
                Invisible = true
            end

            local function u89()
                if Invisible then
                    StopAllAnimation()
                    PlayAnimation('rbxassetid://136370737633649', 0, 4).Stopped:Once(function()
                        if Invisible then
                            task.wait()
                            u89()
                        end
                    end)
                end
            end

            if Invisible then
                local u90 = Character.Head.Position - Character.HumanoidRootPart.Position

                u89()

                local v93 = Character.Humanoid.Animator.AnimationPlayed:Connect(function(p91)
                    local _AnimationId2 = p91.Animation.AnimationId

                    if _AnimationId2 ~= 'rbxassetid://136370737633649' and Invisible then
                        StopAnimation(_AnimationId2)
                    end
                end)
                local v94, v95, v96 = pairs(Character:GetDescendants())

                while true do
                    local v97

                    v96, v97 = v94(v95, v96)

                    if v96 == nil then
                        break
                    end
                    if v97:IsA('BasePart') then
                        v97.Massless = true

                        if v97.Name ~= 'Trash Can' then
                            v97:SetAttribute('OldTransparency', v97.Transparency)

                            v97.Transparency = 1
                        end
                    end
                end

                local v99 = Character.DescendantAdded:Connect(function(p98)
                    if p98:IsA('BasePart') then
                        p98.Massless = true

                        if p98.Name ~= 'Trash Can' then
                            p98:SetAttribute('OldTransparency', p98.Transparency)

                            p98.Transparency = 1
                        end
                    end
                end)

                while task.wait() and Invisible do
                    local _LookVector2 = workspace.CurrentCamera.CFrame.LookVector
                    local v101 = Vector3.new(_LookVector2.X, 0, _LookVector2.Z).Unit * 100

                    FreezeCam(Character.HumanoidRootPart.CFrame + u90)

                    Character.HumanoidRootPart.CFrame = CFrame.lookAt(Character.HumanoidRootPart.Position, Character.HumanoidRootPart.Position + v101) + Character.Humanoid.MoveDirection * 3

                    CubicleParticle(Character.HumanoidRootPart.CFrame + Vector3.new(math.random(-20, 20) / 5, math.random(-20, 40) / 5, math.random(-20, 20) / 5), Color3.fromRGB(50, 0, math.random(100, 130)), math.random(100, 200) / 120, 0.7, 1, 1, 1)
                end

                v93:Disconnect()
                StopAnimation('rbxassetid://136370737633649')
                task.spawn(function()
                    for _ = 1, 50 do
                        local _LookVector3 = workspace.CurrentCamera.CFrame.LookVector
                        local v103 = Vector3.new(_LookVector3.X, 0, _LookVector3.Z).Unit * 100

                        FreezeCam(Character.HumanoidRootPart.CFrame + u90)

                        Character.HumanoidRootPart.CFrame = CFrame.lookAt(Character.HumanoidRootPart.Position, Character.HumanoidRootPart.Position + v103)

                        if Invisible then
                            break
                        end

                        task.wait()
                    end

                    UnfreezeCam()
                end)

                local v104, v105, v106 = pairs(Character:GetDescendants())

                while true do
                    local v107

                    v106, v107 = v104(v105, v106)

                    if v106 == nil then
                        break
                    end
                    if v107:IsA('BasePart') then
                        v107.Transparency = v107:GetAttribute('OldTransparency') or v107.Transparency

                        v107:SetAttribute('OldTransparency', nil)
                    end
                end

                local v108 = tick()

                repeat
                    task.wait(0.5)
                until tick() - v108 < 10 or Invisible

                if not Invisible then
                    v99:Disconnect()

                    local v109, v110, v111 = pairs(Character:GetDescendants())

                    while true do
                        local v112

                        v111, v112 = v109(v110, v111)

                        if v111 == nil then
                            break
                        end
                        if v112:IsA('BasePart') then
                            v112.Massless = false
                        end
                    end
                end
            end
        end, 0.3)
    end

    ToolExemption = {
        'Consecutive Punches',
        'Death Counter',
        'Table Flip',
        'Serious Punch',
        'Omni Directional Punch',
    }

    if Backpack:FindFirstChild('Consecutive Punches') then
        Backpack:FindFirstChild('Consecutive Punches'):destroy()
    end

    local v113, v114, v115 = pairs(Backpack:GetChildren())

    while true do
        local v116

        v115, v116 = v113(v114, v115)

        if v115 == nil then
            break
        end
        if not table.find(ToolExemption, v116.Name) then
            v116:destroy()
        end
    end

    MakeGetTrashcanSkill()
    MakePhantomBlinkSkill()
    MakeVibralShiftSkill()

    local v117, v118, v119 = pairs(Backpack:GetChildren())

    while true do
        local v120

        v119, v120 = v117(v118, v119)

        if v119 == nil then
            break
        end

        table.insert(ToolExemption, v120.Name)
    end

    Backpack.ChildAdded:Connect(function(p121)
        task.wait()

        if not table.find(ToolExemption, p121.Name) then
            print(p121.Name)
            p121:destroy()
        end
    end)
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
