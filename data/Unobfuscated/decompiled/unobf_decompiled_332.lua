
if game.PlaceId ~= 7213786345 and (game.PlaceId ~= 16033173781 and game.PlaceId ~= 2788229376) then
    loadstring(game:HttpGet('https://raw.githubusercontent.com/orizoncc/Orizon-Anti-Cheat-Bypass/refs/heads/main/orizonacb'))()

    local u1 = false

    if game:IsLoaded() then
        local _TweenService = game:GetService('TweenService')
        local _BlurEffect = Instance.new('BlurEffect', game.Lighting)
        local _ScreenGui = Instance.new('ScreenGui')
        local _TextLabel = Instance.new('TextLabel')
        local _ImageLabel = Instance.new('ImageLabel')

        _BlurEffect.Size = 0

        if false then
            u1 = true
        else
            _ScreenGui.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')
            _TextLabel.Parent = _ScreenGui
            _TextLabel.BackgroundTransparency = 1
            _TextLabel.BorderSizePixel = 0
            _TextLabel.Position = UDim2.new(0.5, 0, 0.5, 0)
            _TextLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            _TextLabel.Size = UDim2.new(0, 800, 0, 200)
            _TextLabel.Text = 'Orizon.cc is loading'
            _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel.TextTransparency = 1
            _TextLabel.TextScaled = true
            _TextLabel.Font = Enum.Font.Arcade
            _ImageLabel.Parent = _ScreenGui
            _ImageLabel.BackgroundTransparency = 1
            _ImageLabel.Size = UDim2.new(0, 400, 0, 400)
            _ImageLabel.Position = UDim2.new(0.5, 0, 0.6, 0)
            _ImageLabel.AnchorPoint = Vector2.new(0.5, 0.5)
            _ImageLabel.Image = 'rbxassetid://123836155130308'
            _ImageLabel.ImageTransparency = 1

            local v7 = _TweenService:Create(_BlurEffect, TweenInfo.new(0.7), {Size = 24})
            local v8 = _TweenService:Create(_TextLabel, TweenInfo.new(0.7), {TextTransparency = 0})
            local u9 = _TweenService:Create(_TextLabel, TweenInfo.new(0.8), {TextTransparency = 1})
            local u10 = _TweenService:Create(_ImageLabel, TweenInfo.new(0.7), {ImageTransparency = 0})
            local u11 = _TweenService:Create(_ImageLabel, TweenInfo.new(6, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut), {
                Size = UDim2.new(0, 800, 0, 800),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                ImageTransparency = 1,
            })

            v7:Play()
            v8:Play()
            v8.Completed:Connect(function()
                task.wait(1)
                u9:Play()
            end)
            u9.Completed:Connect(function()
                u10:Play()
            end)
            u10.Completed:Connect(function()
                u11:Play()
                u11.Completed:Connect(function()
                    _BlurEffect:Destroy()
                    _ScreenGui:Destroy()

                    u1 = true
                end)
            end)
        end

        while not u1 do
            task.wait(0.1)
        end
    end

    wait(0.8)

    local _OrizonccWhitelisted = loadstring(game:HttpGet('https://pastebin.com/raw/6HMp1NDn'))():CreateWindow('Orizon.cc | Whitelisted', Vector2.new(430, 310), Enum.KeyCode.P)
    local _Main = _OrizonccWhitelisted:CreateTab('Main')
    local _Legit = _Main:CreateSector('Legit ', 'left')

    _Legit:AddButton('Camlock', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/orizoncc/Orizon-Camlock/refs/heads/main/orzionb'))()
    end)
    _Legit:AddButton('Silent Aim', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/orizoncc/Orizon-SilentAim/refs/heads/main/orizone'))()
    end)
    _Legit:AddButton('Target Aim', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/orizoncc/Orizon-TargetAim/refs/heads/main/orizonta', true))()
    end)
    _Legit:AddButton('Trigger Bot', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/orizoncc/Orizon-Triggerbot/refs/heads/main/orizontb'))()
    end)
    _Legit:AddButton('Hitbox Expander', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/orizoncc/Orizon-HitboxExpand/refs/heads/main/orizonhe', true))()
    end)

    local _AutoBuy = _Main:CreateSector('Auto Buy', 'left')

    _AutoBuy:AddButton('Buy Armor', function(_)
        while wait() do
            fireclickdetector(workspace.MAP.Pads['[Medium Armor]'].ClickDetector)
        end
    end)
    _AutoBuy:AddButton('Buy Pizza', function(_)
        while wait() do
            fireclickdetector(workspace.MAP.Pads['[Pizza]'].ClickDetector)
        end
    end)

    local _HVH = _Main:CreateSector('HVH', 'right')

    _HVH:AddButton('Target Strafe', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/orizoncc/Orizon-TargetStrafe/refs/heads/main/orizona'))()
    end)
    _HVH:AddButton('Cframe', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/orizoncc/Orizon-Cframe/refs/heads/main/orizoncf'))()
    end)
    _HVH:AddButton('Bullet TP', function(_) end)

    local _Visuals = _OrizonccWhitelisted:CreateTab('Visuals')
    local _ESP = _Visuals:CreateSector('ESP', 'left')

    _ESP:AddButton('Name Esp', function(_)
        local u19 = {
            textsize = 8,
            colour = {255, 255, 255},
        }
        local _Players = game:GetService('Players')
        local _RunService = game:GetService('RunService')

        game:GetService('StarterGui')

        local u22 = true

        _RunService.RenderStepped:Connect(function()
            if u22 then
                local v23 = _Players
                local v24, v25, v26 = pairs(v23:GetPlayers())

                while true do
                    local v27

                    v26, v27 = v24(v25, v26)

                    if v26 == nil then
                        break
                    end
                    if v27 ~= _Players.LocalPlayer and v27.Character and (v27.Character:FindFirstChild('Head') and not v27.Character.Head:FindFirstChild('Orizon esp')) then
                        local _BillboardGui = Instance.new('BillboardGui')

                        _BillboardGui.Name = 'Orizon esp'
                        _BillboardGui.ResetOnSpawn = true
                        _BillboardGui.AlwaysOnTop = true
                        _BillboardGui.LightInfluence = 0
                        _BillboardGui.Size = UDim2.new(1.75, 0, 1.75, 0)

                        local _TextLabel2 = Instance.new('TextLabel', _BillboardGui)

                        _TextLabel2.BackgroundTransparency = 1
                        _TextLabel2.Text = string.format('%s (@%s)', v27.DisplayName, v27.Name)
                        _TextLabel2.Size = UDim2.new(0.0001, 0.00001, 0.0001, 0.00001)
                        _TextLabel2.BorderSizePixel = 0
                        _TextLabel2.Font = 'GothamSemibold'
                        _TextLabel2.TextSize = u19.textsize
                        _TextLabel2.TextColor3 = Color3.fromRGB(u19.colour[1], u19.colour[2], u19.colour[3])
                        _BillboardGui.Parent = v27.Character.Head
                    end
                end
            else
                local v30 = _Players
                local v31, v32, v33 = pairs(v30:GetPlayers())

                while true do
                    local v34

                    v33, v34 = v31(v32, v33)

                    if v33 == nil then
                        break
                    end
                    if v34 ~= _Players.LocalPlayer and v34.Character and v34.Character:FindFirstChild('Head') then
                        local _Orizonesp = v34.Character.Head:FindFirstChild('Orizon esp')

                        if _Orizonesp then
                            _Orizonesp:Destroy()
                        end
                    end
                end
            end
        end)
    end)
    _ESP:AddButton('Tracer ESP', function()
        local _LocalPlayer = game.Players.LocalPlayer
        local _CurrentCamera = game:GetService('Workspace').CurrentCamera
        local _ = workspace.CurrentCamera.worldToViewportPoint

        _G.TeamCheck = false

        local function u43(p38)
            local _Line = Drawing.new('Line')

            _Line.Visible = false
            _Line.Color = Color3.new(1, 1, 1)
            _Line.Thickness = 1
            _Line.Transparency = 1

            local function v42()
                game:GetService('RunService').RenderStepped:Connect(function()
                    if p38.Character and (p38.Character:FindFirstChild('Humanoid') and (p38.Character:FindFirstChild('HumanoidRootPart') and (p38 ~= _LocalPlayer and p38.Character.Humanoid.Health > 0))) then
                        local v40, v41 = _CurrentCamera:worldToViewportPoint(p38.Character.HumanoidRootPart.Position)

                        if v41 then
                            _Line.From = Vector2.new(_CurrentCamera.ViewportSize.X / 2, _CurrentCamera.ViewportSize.Y / 1)
                            _Line.To = Vector2.new(v40.X, v40.Y)

                            if _G.TeamCheck and p38.TeamColor == _LocalPlayer.TeamColor then
                                _Line.Visible = false
                            else
                                _Line.Visible = true
                            end
                        else
                            _Line.Visible = false
                        end
                    else
                        _Line.Visible = false
                    end
                end)
            end

            coroutine.wrap(v42)()
        end

        local v44, v45, v46 = pairs(game.Players:GetChildren())

        while true do
            local v47

            v46, v47 = v44(v45, v46)

            if v46 == nil then
                break
            end

            u43(v47)
        end

        game.Players.PlayerAdded:Connect(function(p48)
            u43(p48)
        end)
    end)
    _ESP:AddButton('Box ESP', function()
        local u49 = {
            defaultcolor = Color3.fromRGB(255, 0, 0),
            teamcheck = false,
            teamcolor = true,
        }
        local _RunService2 = game:GetService('RunService')
        local _Players2 = game:GetService('Players')
        local _LocalPlayer2 = _Players2.LocalPlayer
        local _CurrentCamera2 = workspace.CurrentCamera
        local _new = Vector2.new
        local _new2 = Color3.new
        local _new3 = Drawing.new
        local _tan = math.tan
        local _rad = math.rad

        local function u64(...)
            local v59 = next
            local v60, v61 = table.pack(...)
            local v62 = {}

            while true do
                local v63

                v61, v63 = v59(v60, v61)

                if v61 == nil then
                    break
                end

                v62[v61] = math.round(v63)
            end

            return unpack(v62)
        end
        local function u67(...)
            local v65, v66 = _CurrentCamera2:WorldToViewportPoint(...)

            return _new(v65.X, v65.Y), v66, v65.Z
        end

        local u68 = {}

        local function u71(p69)
            local v70 = {
                box = _new3('Square'),
            }

            v70.box.Thickness = 1
            v70.box.Filled = false
            v70.box.Color = u49.defaultcolor
            v70.box.Visible = false
            v70.box.ZIndex = 2
            v70.boxoutline = _new3('Square')
            v70.boxoutline.Thickness = 3
            v70.boxoutline.Filled = false
            v70.boxoutline.Color = _new2()
            v70.boxoutline.Visible = false
            v70.boxoutline.ZIndex = 1
            u68[p69] = v70
        end
        local function u77(p72)
            if rawget(u68, p72) then
                local v73 = next
                local v74 = u68[p72]
                local v75 = nil

                while true do
                    local v76

                    v75, v76 = v73(v74, v75)

                    if v75 == nil then
                        break
                    end

                    v76:Remove()
                end

                u68[p72] = nil
            end
        end
        local function u90(p78, p79)
            local v80

            if p78 then
                v80 = p78.Character
            else
                v80 = p78
            end
            if v80 then
                local v81 = v80:GetModelCFrame()
                local v82, v83, v84 = u67(v81.Position)

                p79.box.Visible = v83
                p79.boxoutline.Visible = v83

                if v81 and v83 then
                    local v85 = 1 / (v84 * _tan(_rad(_CurrentCamera2.FieldOfView / 2)) * 2) * 1000
                    local v86, v87 = u64(4 * v85, 5 * v85)
                    local v88, v89 = u64(v82.X, v82.Y)

                    p79.box.Size = _new(v86, v87)
                    p79.box.Position = _new(u64(v88 - v86 / 2, v89 - v87 / 2))
                    p79.box.Color = u49.teamcolor and p78.TeamColor.Color or u49.defaultcolor
                    p79.boxoutline.Size = p79.box.Size
                    p79.boxoutline.Position = p79.box.Position
                end
            else
                p79.box.Visible = false
                p79.boxoutline.Visible = false
            end
        end

        local v91 = next
        local v92, v93 = _Players2:GetPlayers()
        local u94 = u49
        local u95 = u68

        while true do
            local v96

            v93, v96 = v91(v92, v93)

            if v93 == nil then
                break
            end
            if v96 ~= _LocalPlayer2 then
                u71(v96)
            end
        end

        _Players2.PlayerAdded:Connect(function(p97)
            u71(p97)
        end)
        _Players2.PlayerRemoving:Connect(function(p98)
            u77(p98)
        end)
        _RunService2:BindToRenderStep('esp', Enum.RenderPriority.Camera.Value, function()
            local v99 = next
            local v100 = u95
            local v101 = nil

            while true do
                local v102

                v101, v102 = v99(v100, v101)

                if v101 == nil then
                    break
                end
                if (not u94.teamcheck or v101.Team ~= _LocalPlayer2.Team) and (v102 and v101 ~= _LocalPlayer2) then
                    u90(v101, v102)
                end
            end
        end)
    end)

    local _Visuals2 = _Visuals:CreateSector('Visuals', 'right')

    _Visuals2:AddButton('Shaders', function()
        local v104, v105, v106 = pairs(workspace:GetDescendants())

        while true do
            local v107

            v106, v107 = v104(v105, v106)

            if v106 == nil then
                break
            end
            if v107:IsA('BasePart') then
                v107.Material = Enum.Material.SmoothPlastic
                v107.Reflectance = 0.5
            end
        end
    end)
    _Visuals2:AddButton('Remove Shadows', function(_)
        local v108, v109, v110 = pairs(workspace:GetDescendants())

        while true do
            local v111

            v110, v111 = v108(v109, v110)

            if v110 == nil then
                break
            end
            if v111:IsA('BasePart') then
                v111.CastShadow = false
            end
        end
    end)
    _Visuals2:AddButton('Remove Fog', function(_)
        local function v113()
            local _Lighting = game:GetService('Lighting')

            _Lighting.FogEnd = 10000000000
            _Lighting.FogStart = 10000000000
            _Lighting.FogColor = Color3.new(1, 1, 1)
        end

        v113()
        game:GetService('Lighting'):GetPropertyChangedSignal('FogEnd'):Connect(v113)
        game:GetService('Lighting'):GetPropertyChangedSignal('FogStart'):Connect(v113)
        game:GetService('Lighting'):GetPropertyChangedSignal('FogColor'):Connect(v113)
        game:GetService('Lighting').Changed:Connect(v113)
    end)
    _Visuals2:AddButton('Color Correction', function(_)
        local _ColorCorrectionEffect = Instance.new('ColorCorrectionEffect')

        _ColorCorrectionEffect.Saturation = 0.3
        _ColorCorrectionEffect.TintColor = Color3.fromRGB(255, 255, 255)
        _ColorCorrectionEffect.Parent = game.Lighting
    end)
    _Visuals2:AddButton('Fps Boost', function(_)
        local v115 = tick()

        if not game:IsLoaded() then
            game.Loaded:Wait()
        end

        wait(0.1)
        sethiddenproperty(game.Lighting, 'Technology', 2)
        sethiddenproperty(workspace:FindFirstChildOfClass('Terrain'), 'Decoration', false)

        settings().Rendering.QualityLevel = 1

        setsimulationradius(0, 0)

        game.Lighting.GlobalShadows = false
        game.Lighting.FogEnd = 9000000000
        workspace:FindFirstChildOfClass('Terrain').Elasticity = 0

        local v116, v117, v118 = pairs(game:GetDescendants())

        while true do
            local u119

            v118, u119 = v116(v117, v118)

            if v118 == nil then
                break
            end

            task.spawn(function()
                wait()

                if u119:IsA('DataModelMesh') then
                    sethiddenproperty(u119, 'LODX', Enum.LevelOfDetailSetting.Low)
                    sethiddenproperty(u119, 'LODY', Enum.LevelOfDetailSetting.Low)

                    u119.CollisionFidelity = 'Hull'
                elseif u119:IsA('UnionOperation') then
                    u119.CollisionFidelity = 'Hull'
                elseif u119:IsA('Model') then
                    sethiddenproperty(u119, 'LevelOfDetail', 1)
                elseif u119:IsA('BasePart') then
                    u119.Reflectance = 0
                    u119.CastShadow = false
                end
            end)
        end

        local v120, v121, v122 = pairs(game.Lighting:GetChildren())

        while true do
            local v123

            v122, v123 = v120(v121, v122)

            if v122 == nil then
                break
            end
            if v123:IsA('PostEffect') then
                v123.Enabled = false
            end
        end

        warn('Low graphics loaded! (' .. math.floor(tick() - v115) .. 's)')
    end)

    local _Miscs = _OrizonccWhitelisted:CreateTab('Miscs')
    local _UsefulMiscs = _Miscs:CreateSector('Useful Miscs', 'left')

    _UsefulMiscs:AddButton('Teleport To Player GUI', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/orizoncc/Orizon-Teleport/refs/heads/main/orizontp'))()
    end)
    _UsefulMiscs:AddButton('Fling', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/orizoncc/Orizon-Fling/refs/heads/main/orizonfl'))()
    end)
    _UsefulMiscs:AddButton('Fly', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/orizoncc/Orizon-Flyui/refs/heads/main/orizonfu'))()
    end)
    _UsefulMiscs:AddButton('Macro', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/orizoncc/Orizon-Macro/refs/heads/main/orizonm'))()
    end)

    local _ExtraMiscs = _Miscs:CreateSector('Extra Miscs', 'right')

    _ExtraMiscs:AddButton('Fov Changer', function()
        loadstring(game:HttpGet('https://raw.githubusercontent.com/orizoncc/Orizon-Fov/refs/heads/main/orizonfov'))()
    end)
    _ExtraMiscs:AddButton('Trash Talk', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/orizoncc/Orizon-Trashtalk/refs/heads/main/orizontr'))()
    end)
    _ExtraMiscs:AddButton('No Slowdown', function(_)
        local v127 = getrawmetatable(game)
        local u128 = nil

        u128 = hookfunction(v127.__newindex, newcclosure(function(p129, p130, p131)
            return u128(p129, p130, p130 == 'WalkSpeed' and p131 < 16 and 16 or p131)
        end))
    end)
    _ExtraMiscs:AddButton('No Jump Cooldown', function(_)
        if not game.IsLoaded(game) then
            game.Loaded.Wait(game.Loaded)
        end

        local _IsA = game.IsA
        local u133 = nil

        u133 = hookmetamethod(game, '__newindex', function(p134, p135, p136)
            if checkcaller() or (not _IsA(p134, 'Humanoid') or p135 ~= 'JumpPower') then
                return u133(p134, p135, p136)
            end
        end)
    end)

    local _LockMiscs = _Miscs:CreateSector('Lock Miscs', 'left')

    _LockMiscs:AddButton('Anti Lock', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/orizoncc/Orizon-AntiLock/refs/heads/main/orizonc'))()
    end)
    _LockMiscs:AddButton('Resolver', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/orizoncc/Orizon-Resolver/refs/heads/main/orizond'))()
    end)
    _LockMiscs:AddButton('Anti Aim Viewer', function(_)
        loadstring(game:HttpGet('https://raw.githubusercontent.com/orizoncc/Orizon-AntiAim/refs/heads/main/orizonaav'))()
    end)

    local _PVPMiscs = _Miscs:CreateSector('PVP Miscs', 'right')

    _PVPMiscs:AddButton('Rapid Fire', function(_)
        local v139 = true
        local v140 = 0.0001

        while v139 do
            local _LocalPlayer3 = game:GetService('Players').LocalPlayer
            local v142, v143, v144 = pairs(_LocalPlayer3.Backpack:GetChildren())

            while true do
                local v145

                v144, v145 = v142(v143, v144)

                if v144 == nil then
                    break
                end
                if v145:FindFirstChild('GunData') then
                    local _GunData = v145:FindFirstChild('GunData')

                    if _GunData and _GunData:IsA('ModuleScript') then
                        local v147 = require(_GunData)

                        if v147.cooldown and v147.slowdown_time then
                            v147.cooldown = v140
                            v147.slowdown_time = v140
                        end
                    end
                end
            end

            wait(2)
        end
    end)
    _PVPMiscs:AddButton('Auto Reload', function(_)
        while true do
            repeat
                wait(0.1)

                local _Tool = game:GetService('Players').LocalPlayer.Character:FindFirstChildWhichIsA('Tool')
            until _Tool

            local _Ammo = _Tool:FindFirstChild('Ammo')

            if _Ammo and _Ammo.Value <= 0 then
                game:GetService('ReplicatedStorage').MainEvent:FireServer('Reload', _Tool)
            end
        end
    end)
    _PVPMiscs:AddButton('Auto Stomp', function(_)
        while true do
            wait(0.1)
            game:GetService('ReplicatedStorage').MainEvent:FireServer('Stomp')
        end
    end)

    local _Miscs2 = _OrizonccWhitelisted:CreateTab('Extra Miscs'):CreateSector('Miscs', 'left')

    _Miscs2:AddButton('Spinbot', function(_)
        local _RunService3 = game:GetService('RunService')
        local _LocalPlayer4 = game:GetService('Players').LocalPlayer
        local u153 = 45
        local u154 = false
        local _ScreenGui2 = Instance.new('ScreenGui')

        _ScreenGui2.Name = 'OrizonSpinbot'
        _ScreenGui2.Parent = game:GetService('CoreGui')

        local _Frame = Instance.new('Frame')

        _Frame.Parent = _ScreenGui2
        _Frame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        _Frame.BorderSizePixel = 0
        _Frame.Position = UDim2.new(0.5, -55, 0.5, -25)
        _Frame.Size = UDim2.new(0, 110, 0, 50)
        _Frame.Active = true
        _Frame.Draggable = true
        Instance.new('UICorner').Parent = _Frame

        local _TextButton = Instance.new('TextButton')

        _TextButton.Parent = _Frame
        _TextButton.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        _TextButton.BorderSizePixel = 0
        _TextButton.Position = UDim2.new(0, 5, 0, 5)
        _TextButton.Size = UDim2.new(0, 100, 0, 40)
        _TextButton.Font = Enum.Font.GothamBlack
        _TextButton.Text = 'Toggle Spinbot'
        _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton.TextScaled = true
        Instance.new('UICorner').Parent = _TextButton

        _TextButton.MouseButton1Click:Connect(function()
            u154 = not u154
            _TextButton.Text = u154 and 'Spinbot ON' or 'Spinbot OFF'
        end)
        _LocalPlayer4.Chatted:Connect(function(p158)
            if p158:sub(1, 9) == '/spinbot ' then
                local v159 = tonumber(p158:sub(10))

                if v159 and 0 < v159 then
                    u153 = v159

                    game:GetService('StarterGui'):SetCore('SendNotification', {
                        Title = 'Spinbot Speed Updated',
                        Text = 'New Speed: ' .. u153,
                        Duration = 2,
                    })
                else
                    game:GetService('StarterGui'):SetCore('SendNotification', {
                        Title = 'Error',
                        Text = 'Invalid speed value.',
                        Duration = 2,
                    })
                end
            end
        end)
        _RunService3.RenderStepped:Connect(function(p160)
            if u154 and _LocalPlayer4.Character and _LocalPlayer4.Character:FindFirstChild('HumanoidRootPart') then
                _LocalPlayer4.Character.HumanoidRootPart.CFrame = _LocalPlayer4.Character.HumanoidRootPart.CFrame * CFrame.Angles(0, math.rad(u153) * p160, 0)
                _LocalPlayer4.Character:FindFirstChild('Humanoid').AutoRotate = false
            elseif _LocalPlayer4.Character and _LocalPlayer4.Character:FindFirstChild('Humanoid') then
                _LocalPlayer4.Character:FindFirstChild('Humanoid').AutoRotate = true
            end
        end)
    end)
    _Miscs2:AddButton('Invis Desync', function(_)
        local u161 = 16384
        local v162 = 0.015
        local u163 = sethiddenproperty
        local v164 = wait
        local _rad2 = math.rad
        local _random = math.random
        local _ceil = math.ceil
        local _Angles = CFrame.Angles
        local _new4 = Vector3.new
        local _GetService = game.GetService
        local v171 = _GetService(game, 'RunService')
        local _Ping = _GetService(game, 'Stats').PerformanceStats.Ping
        local _HumanoidRootPart = _GetService(game, 'Players').LocalPlayer.Character.HumanoidRootPart
        local _RenderStepped = v171.RenderStepped
        local _Heartbeat = v171.Heartbeat
        local _Wait = _RenderStepped.Wait
        local _Connect = _RenderStepped.Connect
        local _Connect2 = _Heartbeat.Connect
        local _GetValue = _Ping.GetValue

        local function v180()
            return u163(_HumanoidRootPart, 'NetworkIsSleeping', true)
        end

        _Connect2(_Heartbeat, function()
            local _Velocity = _HumanoidRootPart.Velocity
            local v182 = _random(-180, 180)
            local v183 = _random(-u161, u161)
            local v184 = _random(0, u161)
            local v185 = _random(-u161, u161)
            local v186 = _new4(v183, -v184, v185)

            _HumanoidRootPart.CFrame = _HumanoidRootPart.CFrame * _Angles(0, _rad2(v182), 0)
            _HumanoidRootPart.Velocity = v186

            _Wait(_RenderStepped)

            _HumanoidRootPart.CFrame = _HumanoidRootPart.CFrame * _Angles(0, _rad2(-v182), 0)
            _HumanoidRootPart.Velocity = _Velocity
        end)

        local v187 = _RenderStepped

        while v164(v162) do
            local v188 = _Connect2(_Heartbeat, v180)
            local v189 = _Connect(v187, v180)

            v164(_ceil(_GetValue(_Ping)) / 1000)
            v188:Disconnect()
            v189:Disconnect()
        end
    end)
    _Miscs2:AddButton('Anti Fling', function(_)
        if PrimaryPart.AssemblyLinearVelocity.Magnitude < 50 or PrimaryPart.AssemblyAngularVelocity.Magnitude > 50 then
            LastPosition = PrimaryPart.CFrame
        end
    end)

    local _Credits = _OrizonccWhitelisted:CreateTab('Credits'):CreateSector('Credits', 'left')

    _Credits:AddButton('@ccashout', function(_)
        setclipboard('@ccashout')
    end)
    _Credits:AddButton('discord.gg/7ypUFNSPAp', function(_)
        setclipboard('discord.gg/7ypUFNSPAp')
    end)

    return
end

local u191 = {
    'BANREMOTE',
    'PERMAIDBAN',
    'KICKREMOTE',
    'BR_KICKPC',
    'BR_KICKMOBILE',
    'OneMoreTime',
    'CHECKER_1',
    'TeleportDetect',
    'CHECKER',
    'GUI_CHECK',
    'checkingSPEED',
    'CHECKER_1',
    'TeleportDetect',
    'OneMoreTime',
    'PERMA-BAN',
    'PERMABAN',
    'BreathingHAMON',
    'JJARC',
    'TakePoisonDamage',
    'FORCEFIELD',
    'Christmas_Sock',
    'VirusCough',
    'Symbiote',
    'Symbioted',
    'RequestAFKDisplay',
}
local u192 = nil
local u193 = nil

u193 = hookmetamethod(game, '__namecall', function(...)
    local v194 = {...}
    local v195 = v194[1]
    local v196 = getnamecallmethod()

    getcallingscript()

    if v196 ~= 'FireServer' or (v195 ~= u192 or not table.find(u191, v194[2])) then
        return u193(...)
    end
end)

local v197, v198, v199 = pairs(game.ReplicatedStorage:GetDescendants())
local v200 = {
    'MainEvent',
    'Bullets',
    'Remote',
    'MAINEVENT',
}

while true do
    local v201

    v199, v201 = v197(v198, v199)

    if v199 == nil then
        break
    end
    if table.find(v200, v201.Name) and v201:IsA('RemoteEvent') then
        u192 = v201

        break
    end
end

return u192
