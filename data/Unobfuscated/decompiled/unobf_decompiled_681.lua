
getgenv().KebabFarm.Webhook = {
    Enabled = false,
    URL = '',
}

if (function()
    local v1, v2 = pcall(function()
        return game:HttpGet('https://raw.githubusercontent.com/essyyyyy/keys/refs/heads/main/kebab')
    end)

    if not v1 then
        game:GetService('Players').LocalPlayer:Kick('Failed to verify key. Join gg/freakydhc for key.')

        return false
    end
    if v2:gsub('%s+', '') == getgenv().KebabFarm.scriptKey:gsub('%s+', '') then
        return true
    end

    game:GetService('Players').LocalPlayer:Kick('Invalid key. Join gg/freakydhc for key.')

    return false
end)() then
    if not game:GetService('Players').LocalPlayer then
        error('LocalPlayer not found. Ensure the script is executed properly.')
    end
    if getgenv().KebabFarmExecuted then
        print('KebabFarm is already running!')
    else
        getgenv().KebabFarmExecuted = true

        setfpscap(getgenv().KebabFarm.Visual.FPS)

        local function u13()
            local _HttpService = game:GetService('HttpService')
            local _TeleportService = game:GetService('TeleportService')

            local function u7()
                local v5, v6 = pcall(function()
                    return _HttpService:JSONDecode(game:HttpGet('https://games.roblox.com/v1/games/' .. game.PlaceId .. '/servers/Public?sortOrder=Asc&limit=100'))
                end)

                if v5 and (v6 and v6.data) then
                    return v6.data
                else
                    return nil
                end
            end

            (function()
                local v8 = u7()

                if not v8 then
                    _TeleportService:Teleport(game.PlaceId)

                    return true
                end

                local v9, v10, v11 = ipairs(v8)

                while true do
                    local v12

                    v11, v12 = v9(v10, v11)

                    if v11 == nil then
                        break
                    end
                    if v12.playing < v12.maxPlayers and v12.playing >= getgenv().KebabFarm.Settings.MinPlayers then
                        _TeleportService:TeleportToPlaceInstance(game.PlaceId, v12.id)

                        return true
                    end
                end

                _TeleportService:Teleport(game.PlaceId)

                return true
            end)()
        end

        spawn(function()
            while wait(10) do
                local v14 = #game:GetService('Players'):GetPlayers()

                if v14 < getgenv().KebabFarm.Settings.MinPlayers then
                    print('Server too empty (' .. v14 .. ' players), hopping to a better server...')

                    StatusLabel.Text = 'Status: Server too empty, hopping...'
                    isAtTarget = false
                    hasClicked = false
                    isWaitingForE = false
                    lastAttackTime = 0
                    teleportStartTime = 0
                    retryCount = 0
                    lastSuccessfulBodyCount = 0

                    u13()

                    break
                end
            end
        end)

        if not game:IsLoaded() then
            game.Loaded:Wait()
        end

        local _ = game:service('Players').LocalPlayer
        local _ = workspace
        local u15

        if getgenv().KebabFarm.Visual.Optimize then
            settings().Physics.PhysicsEnvironmentalThrottle = 1
            settings().Rendering.QualityLevel = 'Level01'
            UserSettings():GetService('UserGameSettings').MasterVolume = 0

            local v16, v17, v18 = pairs(game:GetDescendants())

            u15 = u13

            while true do
                local v19

                v18, v19 = v16(v17, v18)

                if v18 == nil then
                    break
                end
                if v19:IsA('Part') then
                    v19.Material = Enum.Material.Pavement
                    v19.Transparency = getgenv().KebabFarm.Visual.Transparency
                elseif v19:IsA('Decal') then
                    v19:Destroy()
                elseif v19:IsA('Texture') then
                    v19:Destroy()
                elseif v19:IsA('MeshPart') then
                    v19.TextureID = 0
                    v19.Transparency = getgenv().KebabFarm.Visual.Transparency
                elseif v19.Name ~= 'Terrian' then
                    if v19:IsA('SpotLight') then
                        v19.Range = 0
                        v19.Enabled = false
                    elseif v19:IsA('WedgePart') then
                        v19.Transparency = getgenv().KebabFarm.Visual.Transparency
                    elseif v19:IsA('UnionOperation') then
                        v19.Transparency = getgenv().KebabFarm.Visual.Transparency
                    end
                else
                    v19.WaterReflectace = 1
                    v19.WaterTransparency = 1
                end
            end
        else
            u15 = u13
        end

        local _Players = game:GetService('Players')
        local _LocalPlayer = _Players.LocalPlayer
        local _UserInputService = game:GetService('UserInputService')
        local _RunService = game:GetService('RunService')
        local _VirtualUser = game:GetService('VirtualUser')

        game:GetService('ReplicatedStorage')

        local _ = game:GetService('HttpService')
        local _ = getgenv().KebabFarm.Webhook.Enabled and getgenv().KebabFarm.Webhook.URL

        os.time()

        local _ = 0
        local _ScreenGui = Instance.new('ScreenGui')

        _ScreenGui.Name = 'AutoFarmOverlay'
        _ScreenGui.ResetOnSpawn = false
        _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _ScreenGui.DisplayOrder = 999999
        _ScreenGui.Parent = _LocalPlayer:WaitForChild('PlayerGui')

        local _Frame = Instance.new('Frame')

        _Frame.Size = UDim2.new(1, 0, 1, 0)
        _Frame.Position = UDim2.new(0, 0, 0, -72)
        _Frame.Size = UDim2.new(1, 0, 1, 72)
        _Frame.BackgroundColor3 = Color3.new(0, 0, 0)
        _Frame.BackgroundTransparency = getgenv().KebabFarm.Visual.Transparency
        _Frame.BorderSizePixel = 0
        _Frame.Parent = _ScreenGui

        local _UIGradient = Instance.new('UIGradient')

        _UIGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 0, 0)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(10, 10, 10)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(0, 0, 0)),
        })
        _UIGradient.Rotation = 45
        _UIGradient.Parent = _Frame

        local _Frame2 = Instance.new('Frame')

        _Frame2.Size = UDim2.new(1, 0, 1, 0)
        _Frame2.BackgroundTransparency = 1
        _Frame2.BorderSizePixel = 1
        _Frame2.BorderColor3 = Color3.fromRGB(40, 40, 40)
        _Frame2.BorderMode = Enum.BorderMode.Inset
        _Frame2.Parent = _Frame

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Size = UDim2.new(0, 400, 0, 50)
        _TextLabel.Position = UDim2.new(0.5, -200, 0.1, 0)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.Text = 'Debrainers Kebab Autofarm'
        _TextLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.TextSize = 36
        _TextLabel.Font = Enum.Font.GothamBold
        _TextLabel.TextStrokeTransparency = 0.7
        _TextLabel.TextStrokeColor3 = Color3.new(0, 0, 0)
        _TextLabel.Parent = _Frame

        local _Frame3 = Instance.new('Frame')

        _Frame3.Size = UDim2.new(0, 300, 0, 1)
        _Frame3.Position = UDim2.new(0.5, -150, 0.18, 0)
        _Frame3.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        _Frame3.BorderSizePixel = 0
        _Frame3.Parent = _Frame

        local _TextLabel2 = Instance.new('TextLabel')

        _TextLabel2.Size = UDim2.new(0, 400, 0, 30)
        _TextLabel2.Position = UDim2.new(0.5, -200, 0.25, 0)
        _TextLabel2.BackgroundTransparency = 1
        _TextLabel2.Text = 'Current Bodies: 0'
        _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel2.TextSize = 24
        _TextLabel2.Font = Enum.Font.Gotham
        _TextLabel2.TextStrokeTransparency = 0.7
        _TextLabel2.TextStrokeColor3 = Color3.new(0, 0, 0)
        _TextLabel2.Parent = _Frame

        local _TextLabel3 = Instance.new('TextLabel')

        _TextLabel3.Size = UDim2.new(0, 400, 0, 30)
        _TextLabel3.Position = UDim2.new(0.5, -200, 0.35, 0)
        _TextLabel3.BackgroundTransparency = 1
        _TextLabel3.Text = 'Runtime: 0:00:00'
        _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel3.TextSize = 24
        _TextLabel3.Font = Enum.Font.Gotham
        _TextLabel3.TextStrokeTransparency = 0.7
        _TextLabel3.TextStrokeColor3 = Color3.new(0, 0, 0)
        _TextLabel3.Parent = _Frame

        local _TextLabel4 = Instance.new('TextLabel')

        _TextLabel4.Size = UDim2.new(0, 400, 0, 30)
        _TextLabel4.Position = UDim2.new(0.5, -200, 0.45, 0)
        _TextLabel4.BackgroundTransparency = 1
        _TextLabel4.Text = 'Status: Initializing...'
        _TextLabel4.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel4.TextSize = 24
        _TextLabel4.Font = Enum.Font.Gotham
        _TextLabel4.TextStrokeTransparency = 0.7
        _TextLabel4.TextStrokeColor3 = Color3.new(0, 0, 0)
        _TextLabel4.Parent = _Frame

        local _Frame4 = Instance.new('Frame')

        _Frame4.Size = UDim2.new(0, 300, 0, 1)
        _Frame4.Position = UDim2.new(0.5, -150, 0.52, 0)
        _Frame4.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        _Frame4.BorderSizePixel = 0
        _Frame4.Parent = _Frame

        local _TextLabel5 = Instance.new('TextLabel')

        _TextLabel5.Size = UDim2.new(0, 400, 0, 30)
        _TextLabel5.Position = UDim2.new(0.5, -200, 0.55, 0)
        _TextLabel5.BackgroundTransparency = 1
        _TextLabel5.Text = 'Players in Server: 0'
        _TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel5.TextSize = 24
        _TextLabel5.Font = Enum.Font.Gotham
        _TextLabel5.TextStrokeTransparency = 0.7
        _TextLabel5.TextStrokeColor3 = Color3.new(0, 0, 0)
        _TextLabel5.Parent = _Frame

        local u36 = {
            PRE_ATTACK_WAIT = 0.2,
            POST_ATTACK_WAIT = 0.1,
            SPAWN_WAIT = 1.4,
            ATTACK_COOLDOWN = 0.1,
            BODY_CHECK_TIME = 30,
            STUCK_CHECK_TIME = 10,
            SERVER_HOP_WAIT = 1,
            TELEPORT_WAIT = 0.1,
            E_PRESS_WAIT = 0.1,
            CLICK_WAIT = 0.1,
        }
        local _ = false
        local u37 = nil
        local _SpawnArea = workspace:FindFirstChild('SpawnArea')
        local u39 = 0
        local u40 = Vector3.new(27.893268585205078, 47.9106559753418, 340.536865234375)
        local u41 = false
        local u42 = false
        local u43 = false
        local u44 = 0
        local u45 = os.time()
        local u46 = nil
        local u47 = 0
        local u48 = 0
        local u49 = 0
        local u50 = false
        local u51 = nil
        local u52 = 0
        local u53 = 0

        (function()
            local v54 = Vector3.new(27.893268585205078, 37.9106559753418, 340.536865234375)
            local v55 = Vector3.new(40, 1, 40)
            local v56 = 1
            local v57 = 20
            local _Part = Instance.new('Part')

            _Part.Size = v55
            _Part.Position = v54
            _Part.Anchored = true
            _Part.BrickColor = BrickColor.new('Institutional white')
            _Part.Material = Enum.Material.SmoothPlastic
            _Part.Name = 'Floor'
            _Part.Parent = workspace

            local function v63(p59, p60, p61)
                local _Part2 = Instance.new('Part')

                _Part2.Size = p60
                _Part2.Position = p59
                _Part2.Anchored = true
                _Part2.BrickColor = BrickColor.new('Institutional white')
                _Part2.Material = Enum.Material.SmoothPlastic
                _Part2.Name = p61
                _Part2.Parent = workspace
            end

            local v64 = v55.X / 2
            local v65 = v55.Z / 2
            local v66 = v54.Y + v55.Y / 2 + v57 / 2

            v63(Vector3.new(v54.X, v66, v54.Z + v65), Vector3.new(v55.X, v57, v56), 'WallFront')
            v63(Vector3.new(v54.X, v66, v54.Z - v65), Vector3.new(v55.X, v57, v56), 'WallBack')
            v63(Vector3.new(v54.X - v64, v66, v54.Z), Vector3.new(v56, v57, v55.Z), 'WallLeft')
            v63(Vector3.new(v54.X + v64, v66, v54.Z), Vector3.new(v56, v57, v55.Z), 'WallRight')
        end)()

        local function u67()
            if getgenv().KebabFarm.Settings.AntiVotekick then
                game:GetService('TeleportService'):Teleport(game.PlaceId, game:GetService('Players').LocalPlayer)
            end
        end
        local function u69(_, p68)
            if p68:lower() == '/votekick ' .. _LocalPlayer.Name:lower() then
                u67()
            end
        end

        local v70, v71, v72 = ipairs(game:GetService('Players'):GetPlayers())

        while true do
            local u73

            v72, u73 = v70(v71, v72)

            if v72 == nil then
                break
            end

            u73.Chatted:Connect(function(p74)
                u69(u73, p74)
            end)
        end

        game:GetService('Players').PlayerAdded:Connect(function(p75)
            p75.Chatted:Connect(function(p76)
                u69(p75, p76)
            end)
        end)

        local function u83(p77)
            if not _SpawnArea then
                return false
            end

            local _Character = p77.Character

            if not _Character then
                return false
            end

            local _HumanoidRootPart = _Character:FindFirstChild('HumanoidRootPart')

            if not _HumanoidRootPart then
                return false
            end

            local _Position = _HumanoidRootPart.Position
            local _Size = _SpawnArea.Size
            local _Position2 = _SpawnArea.Position

            return math.abs(_Position.X - _Position2.X) <= _Size.X / 2 and (math.abs(_Position.Y - _Position2.Y) <= _Size.Y / 2 and math.abs(_Position.Z - _Position2.Z) <= _Size.Z / 2)
        end
        local function u87(p84)
            if not (p84 and p84.Character) then
                return false
            end

            local _HumanoidRootPart2 = p84.Character:FindFirstChild('HumanoidRootPart')

            if not _HumanoidRootPart2 then
                return false
            end

            local _Position3 = _HumanoidRootPart2.Position

            return _Position3.X >= -251.667236328125 and (_Position3.X <= 170.11148071289063 and (_Position3.Z >= -204.44935607910156 and _Position3.Z <= 133.97195434570313))
        end
        local function u91(p88)
            if not (p88 and p88.Character) then
                return false
            end

            local _HumanoidRootPart3 = p88.Character:FindFirstChild('HumanoidRootPart')

            if not _HumanoidRootPart3 then
                return false
            end

            local _Position4 = _HumanoidRootPart3.Position

            return _Position4.X >= -8.183537483215332 and (_Position4.X <= 8.171869277954102 and (_Position4.Z >= -117.20735168457031 and _Position4.Z <= -93.62956237792969))
        end
        local function u98()
            local v92 = _Players:GetPlayers()
            local v93, v94, v95 = ipairs(v92)
            local v96 = {}

            while true do
                local v97

                v95, v97 = v93(v94, v95)

                if v95 == nil then
                    break
                end
                if v97 ~= _LocalPlayer and (v97.Character and (not u83(v97) and (u87(v97) and not u91(v97)))) then
                    table.insert(v96, v97)
                end
            end

            if #v96 <= 0 then
                return nil
            else
                return v96[math.random(1, #v96)]
            end
        end
        local function v102(p99)
            if p99 then
                local _Humanoid = p99:FindFirstChild('Humanoid')

                if _Humanoid then
                    _Humanoid.PlatformStand = true
                end

                local _HumanoidRootPart4 = p99:FindFirstChild('HumanoidRootPart')

                if _HumanoidRootPart4 then
                    _HumanoidRootPart4.Velocity = Vector3.new(0, 0, 0)
                end
            end
        end
        local function u105(p103, p104)
            if p103 then
                p103.CFrame = CFrame.new(p104)
            end
        end
        local function u109(p106, p107)
            if p106 and p107 then
                local v108 = p107:FindFirstChild('Handle') or p107:FindFirstChildOfClass('BasePart')

                if v108 then
                    p106.CFrame = v108.CFrame
                    p106.Size = v108.Size * 1.5
                end
            end
        end
        local function u114(p110)
            if p110 and p110.Character then
                local _HumanoidRootPart5 = p110.Character:FindFirstChild('HumanoidRootPart')
                local _HumanoidRootPart6 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

                if not (_HumanoidRootPart5 and _HumanoidRootPart6) then
                    return nil
                end

                local v113 = _HumanoidRootPart5.Position + Vector3.new(0, -6, 0)

                _HumanoidRootPart6.CFrame = CFrame.new(v113)
                _HumanoidRootPart6.Velocity = Vector3.new(0, 0, 0)

                return v113
            end
        end
        local function u116()
            local _HumanoidRootPart7 = _LocalPlayer.Character:FindFirstChild('HumanoidRootPart')

            if _HumanoidRootPart7 then
                _HumanoidRootPart7.CFrame = CFrame.new(u40)
                _HumanoidRootPart7.Velocity = Vector3.new(0, 0, 0)
            end
        end
        local function u117()
            _VirtualUser:Button1Down(Vector2.new(0, 0))
            wait(0.1)
            _VirtualUser:Button1Up(Vector2.new(0, 0))
            game:GetService('VirtualInputManager'):SendMouseButtonEvent(0, 0, 0, true, game, 0)
            wait(0.1)
            game:GetService('VirtualInputManager'):SendMouseButtonEvent(0, 0, 0, false, game, 0)

            u39 = tick()
            u42 = true
        end
        local function u118()
            game:GetService('VirtualInputManager'):SendKeyEvent(true, Enum.KeyCode.E, false, game)
            wait(0.1)
            game:GetService('VirtualInputManager'):SendKeyEvent(false, Enum.KeyCode.E, false, game)
        end
        local function u122()
            local _Backpack = _LocalPlayer:FindFirstChild('Backpack')
            local v120 = _Backpack and _Backpack:FindFirstChild('Wooden Skewer')

            if v120 then
                v120.Parent = _LocalPlayer.Character

                return v120
            else
                local _Character2 = _LocalPlayer.Character

                return _Character2 and _Character2:FindFirstChild('Wooden Skewer') or nil
            end
        end
        local function u127()
            local v123 = 0
            local v124 = workspace:FindFirstChild(_LocalPlayer.Name)

            if v124 then
                local _WoodenSkewer = v124:FindFirstChild('Wooden Skewer')

                if _WoodenSkewer then
                    local _Bodies = _WoodenSkewer:FindFirstChild('Bodies')

                    v123 = _Bodies and #_Bodies:GetChildren() or v123
                end
            end

            return v123
        end

        _LocalPlayer.CharacterAdded:Connect(v102)

        if _LocalPlayer.Character then
            v102(_LocalPlayer.Character)
        end

        _RunService.Heartbeat:Connect(function()
            local v128 = tick()

            u46 = u122()

            local v129 = u127()
            local v130 = os.time() - u45
            local v131 = math.floor(v130 / 3600)
            local v132 = math.floor(v130 % 3600 / 60)
            local v133 = v130 % 60

            _TextLabel5.Text = 'Players in Server: ' .. #game:GetService('Players'):GetPlayers()
            _TextLabel2.Text = string.format('Current Bodies: %d', v129)
            _TextLabel3.Text = string.format('Runtime: %02d:%02d:%02d', v131, v132, v133)

            if v128 - u49 >= u36.BODY_CHECK_TIME then
                if v129 > u47 then
                    u48 = 0
                    u53 = v129
                    u50 = false
                else
                    u48 = u48 + 1
                    _TextLabel4.Text = 'Status: No progress, retry ' .. u48 .. '/' .. getgenv().KebabFarm.Failsafe.MaxRetries

                    if u48 >= getgenv().KebabFarm.Failsafe.MaxRetries then
                        _TextLabel4.Text = 'Status: Server hop after ' .. u48 .. ' failed attempts...'
                        u41 = false
                        u42 = false
                        u43 = false
                        u39 = 0
                        u44 = 0

                        u15()

                        u48 = 0
                        u53 = 0

                        wait(u36.SERVER_HOP_WAIT)
                    end
                end

                u47 = v129
                u49 = v128
            end
            if u41 and (not u43 and _LocalPlayer.Character) and _LocalPlayer.Character:FindFirstChild('HumanoidRootPart') then
                local _Position5 = _LocalPlayer.Character.HumanoidRootPart.Position

                if u51 then
                    if (_Position5 - u51).Magnitude >= 0.1 then
                        u51 = _Position5
                        u52 = v128
                    elseif v128 - u52 > u36.STUCK_CHECK_TIME and not u42 then
                        _TextLabel4.Text = 'Status: Position stuck, resetting...'
                        u41 = false
                        u42 = false
                        u39 = 0
                        u44 = 0

                        u116()
                        wait(u36.TELEPORT_WAIT)
                    end
                else
                    u51 = _Position5
                    u52 = v128
                end
            else
                u51 = nil
            end
            if getgenv().KebabFarm.Settings.MaxBodies > v129 or u43 then
                if u43 then
                    if v128 - u39 >= 2.5 then
                        u43 = false
                        _TextLabel4.Text = 'Status: Ready...'
                    end
                elseif u41 then
                    if u37 and u37.Character then
                        if not u87(u37) or u91(u37) then
                            _TextLabel4.Text = 'Status: Target in safe zone...'
                            u41 = false
                            u42 = false
                            u37 = u98()

                            if u37 then
                                u41 = true
                                u44 = tick()
                                hitbox.Transparency = 0.5
                                toolHitbox.Transparency = 0.5
                                _TextLabel4.Text = 'Status: Found target...'
                            else
                                _TextLabel4.Text = 'Status: No targets...'

                                u116()
                            end

                            return
                        end

                        local v135 = u114(u37)

                        if v135 then
                            u105(hitbox, v135)

                            if u46 then
                                u109(toolHitbox, u46)
                            end
                        end
                        if u42 then
                            if u42 and v128 - u39 >= u36.POST_ATTACK_WAIT then
                                _TextLabel4.Text = 'Status: Attack complete...'

                                wait(u36.TELEPORT_WAIT)

                                _TextLabel4.Text = 'Status: Returning to spawn...'

                                u116()

                                u41 = false
                                u42 = false
                                hitbox.Transparency = 1
                                toolHitbox.Transparency = 1
                            end
                        elseif v128 - u44 >= u36.PRE_ATTACK_WAIT then
                            _TextLabel4.Text = 'Status: Attacking...'

                            u117()
                        end
                    end
                elseif v128 - u39 >= u36.SPAWN_WAIT then
                    _TextLabel4.Text = 'Status: Searching...'
                    u37 = u98()

                    if u37 then
                        u41 = true
                        u44 = tick()
                        hitbox.Transparency = 0.5
                        toolHitbox.Transparency = 0.5
                        _TextLabel4.Text = 'Status: Found target...'
                    else
                        _TextLabel4.Text = 'Status: No targets...'
                    end
                end
            else
                u41 = false
                u42 = false
                _TextLabel4.Text = 'Status: Teleporting to spawn...'

                u116()
                wait(0.5)

                _TextLabel4.Text = 'Status: Eating bodies...'

                u118()

                u43 = true
                u39 = v128
                _TextLabel4.Text = 'Status: Waiting...'
                hitbox.Transparency = 1
                toolHitbox.Transparency = 1

                return
            end
        end)
        game:BindToClose(function()
            if hitbox then
                hitbox:Destroy()
            end
            if toolHitbox then
                toolHitbox:Destroy()
            end
        end)

        local u136 = nil
        local u137 = nil
        local u138 = nil
        local u139 = nil

        local function u142(p140)
            local v141 = p140.Position - u138

            _Frame.Position = UDim2.new(u139.X.Scale, u139.X.Offset + v141.X, u139.Y.Scale, u139.Y.Offset + v141.Y)
        end

        _Frame.InputBegan:Connect(function(p143)
            if p143.UserInputType == Enum.UserInputType.MouseButton1 then
                u136 = true
                u138 = p143.Position
                u139 = _Frame.Position

                p143.Changed:Connect(function()
                    if p143.UserInputState == Enum.UserInputState.End then
                        u136 = false
                    end
                end)
            end
        end)
        _Frame.InputChanged:Connect(function(p144)
            if p144.UserInputType == Enum.UserInputType.MouseMovement then
                u137 = p144
            end
        end)
        _UserInputService.InputChanged:Connect(function(p145)
            if p145 == u137 and u136 then
                u142(p145)
            end
        end)
    end
else
    return
end
