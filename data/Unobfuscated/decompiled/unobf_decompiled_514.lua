
repeat
    task.wait()
until game:IsLoaded()

getgenv().GameName = 'Grace'

print('[Space Hub]: Game -', getgenv().GameName)

local v1 = 'https://raw.githubusercontent.com/ago106/SpaceHub/refs/heads/main/LuaCore/Webhook/Attempts.lua'
local v2 = 'https://raw.githubusercontent.com/ago106/SpaceHub/refs/heads/main/LuaCore/Key%20Systems/Free'
local v3 = 'https://raw.githubusercontent.com/ago106/SpaceHub/refs/heads/main/LuaCore/Key%20Systems/Default'
local v4 = 'https://raw.githubusercontent.com/ago106/SpaceHub/refs/heads/main/LuaCore/Holiday/Freemium.lua'
local _LocalPlayer = game:GetService('Players').LocalPlayer
local v6 = (function()
    return identifyexecutor and identifyexecutor() or (getexecutorname and getexecutorname() or 'Unknown')
end)()

print('[Space Hub]: Executor - ' .. v6)

if getgenv().Skipped then
    print('[Space Hub]: Key found')

    if getgenv().Key and (getgenv().Status ~= 'Premium' and (getgenv().Status ~= 'Booster' and (getgenv().Status ~= 'Tester' and getgenv().Status ~= 'Free-Premium'))) then
        loadstring(game:HttpGet(v1))()
        _LocalPlayer:Kick('Suspicious activity detected.')

        return
    elseif not getgenv().Activated ~= true then
        if loadstring(game:HttpGet(v4))() == true then
            getgenv().bStatus = true
        end

        game.Players.LocalPlayer.Idled:Connect(function()
            pcall(function()
                local _VirtualUser = game:GetService('VirtualUser')

                _VirtualUser:CaptureController()
                _VirtualUser:ClickButton2(Vector2.new())
                print('[Space Hub]: Prevented AFK kick')
            end)
        end)

        local v8 = getgenv().bStatus ~= true and 'Free' or 'Premium \u{2b50}'

        if v8 == 'Free' then
            SubInfo = 'Free | ' .. getgenv().DiscordShort
        elseif v8 == 'Premium \u{2b50}' then
            SubInfo = 'Premium \u{2b50}'
        end

        print('[Space Hub]: Loading game script')

        local _Players = game:GetService('Players')
        local _ReplicatedStorage = game:GetService('ReplicatedStorage')
        local _Lighting = game:GetService('Lighting')
        local _TweenService = game:GetService('TweenService')
        local _UserInputService = game:GetService('UserInputService')
        local _RunService = game:GetService('RunService')
        local _CurrentCamera = game:GetService('Workspace').CurrentCamera
        local _Stats = game:GetService('Stats')

        game:GetService('StarterGui')

        local _TeleportService = game:GetService('TeleportService')

        game:GetService('HttpService')

        local _MarketplaceService = game:GetService('MarketplaceService')
        local _LocalPlayer2 = _Players.LocalPlayer
        local u20 = {
            Ambient = _Lighting.Ambient,
            Brightness = _Lighting.Brightness,
            GlobalShadows = _Lighting.GlobalShadows,
            Technology = _Lighting.Technology,
            FogColor = _Lighting.FogColor,
            FogEnd = _Lighting.FogEnd,
            FogStart = _Lighting.FogStart,
        }
        local v21 = SubInfo

        if math.random(1, 100) == 1 then
            v21 = SubInfo .. '| Send screenshot with this text to discord for free month premium'
        end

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
        local u32 = false
        local u33 = {}
        local u34 = {}
        local u35 = 0
        local u36 = 0
        local u37 = {}
        local u38 = 1
        local u39 = Color3.fromRGB(0, 255, 0)
        local u40 = 0.5
        local u41 = 1
        local u42 = nil
        local u43 = 16
        local u44 = 50
        local u45 = nil
        local u46 = nil
        local u47 = nil
        local u48 = {}
        local u49 = 300
        local u50 = false
        local u51 = nil
        local u52 = false
        local u53 = {}
        local u54 = false
        local u55 = ''
        local u56 = nil
        local u57 = {
            [Enum.KeyCode.G] = true,
        }
        local u58 = {}
        local u59 = {}
        local u60 = 50
        local u61 = 5
        local u62 = 5
        local u63 = {
            main = Color3.fromRGB(147, 51, 234),
            secondary = Color3.fromRGB(109, 40, 217),
            bg = Color3.fromRGB(17, 17, 23),
            text = Color3.new(1, 1, 1),
            accent = Color3.fromRGB(196, 139, 255),
            glow = Color3.fromRGB(147, 51, 234),
            button = Color3.fromRGB(40, 40, 50),
            buttonHover = Color3.fromRGB(60, 60, 70),
            outline = Color3.fromRGB(70, 70, 90),
        }
        local _ = _CurrentCamera.CameraType
        local u64 = {
            'SendDoppel',
            'SendPulse',
            'SendDozer',
            'SendDrain',
            'SendGoatman',
            'SendLitany',
            'SendMemory',
            'SendMime',
            'SendRue',
            'SendRush',
            'SendSorrow',
            'SendWorm',
        }
        local _ScreenGui = Instance.new('ScreenGui', game.CoreGui)

        _ScreenGui.Name = 'ScriptUI'
        _ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        _ScreenGui.ResetOnSpawn = false

        local function u70()
            local v66, v67, v68 = ipairs(u59)

            while true do
                local v69

                v68, v69 = v66(v67, v68)

                if v68 == nil then
                    break
                end

                v69.Position = UDim2.new(1, -260, 1, -(v68 * (u60 + u61) + 10))
            end
        end
        local function u82(p71)
            local _Frame = Instance.new('Frame', _ScreenGui)

            _Frame.Size = UDim2.new(0, 250, 0, u60)
            _Frame.Position = UDim2.new(1, -260, 1, -u60 - 10)
            _Frame.BackgroundColor3 = u63.bg
            _Frame.BorderSizePixel = 0
            Instance.new('UICorner', _Frame).CornerRadius = UDim.new(0, 8)

            local _UIStroke = Instance.new('UIStroke', _Frame)

            _UIStroke.Color = u63.outline
            _UIStroke.Thickness = 2

            local _TextLabel = Instance.new('TextLabel', _Frame)

            _TextLabel.Size = UDim2.new(1, -10, 1, -5)
            _TextLabel.Position = UDim2.new(0, 5, 0, 0)
            _TextLabel.BackgroundTransparency = 1
            _TextLabel.Font = Enum.Font.Code
            _TextLabel.Text = p71
            _TextLabel.TextColor3 = u63.text
            _TextLabel.TextSize = 12
            _TextLabel.TextXAlignment = Enum.TextXAlignment.Left
            _TextLabel.TextYAlignment = Enum.TextYAlignment.Center
            _TextLabel.TextWrapped = true

            local _Frame2 = Instance.new('Frame', _Frame)

            _Frame2.Size = UDim2.new(1, 0, 0, 3)
            _Frame2.Position = UDim2.new(0, 0, 1, -3)
            _Frame2.BackgroundColor3 = u63.main
            _Frame2.BorderSizePixel = 0
            Instance.new('UICorner', _Frame2).CornerRadius = UDim.new(0, 2)

            table.insert(u59, 1, _Frame)
            u70()
            task.spawn(function()
                local v76 = tick()

                while _Frame.Parent and tick() - v76 < u62 do
                    local v77 = 1 - (tick() - v76) / u62

                    _Frame2.Size = UDim2.new(v77, 0, 0, 3)

                    task.wait()
                end

                local v78, v79, v80 = ipairs(u59)

                while true do
                    local v81

                    v80, v81 = v78(v79, v80)

                    if v80 == nil then
                        break
                    end
                    if v81 == _Frame then
                        table.remove(u59, v80)

                        break
                    end
                end

                _Frame:Destroy()
                u70()
            end)
        end

        local _Frame3 = Instance.new('Frame', _ScreenGui)

        _Frame3.BackgroundTransparency = 1
        _Frame3.Position = UDim2.new(0, 10, 1, -140)
        _Frame3.Size = UDim2.new(0, 190, 0, 130)
        _Frame3.Visible = false

        local function v88(p84, p85, p86)
            local _TextLabel2 = Instance.new('TextLabel', p84)

            _TextLabel2.BackgroundTransparency = 1
            _TextLabel2.Position = p86
            _TextLabel2.Size = UDim2.new(1, 0, 0, 18)
            _TextLabel2.Font = Enum.Font.Code
            _TextLabel2.Text = p85
            _TextLabel2.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel2.TextSize = 14
            _TextLabel2.TextStrokeTransparency = 0
            _TextLabel2.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
            _TextLabel2.TextXAlignment = Enum.TextXAlignment.Left

            return _TextLabel2
        end

        local u89 = v88(_Frame3, 'Room: 0', UDim2.new(0, 0, 0, 0))
        local u90 = v88(_Frame3, 'Speed: 0', UDim2.new(0, 0, 0, 20))
        local u91 = v88(_Frame3, 'FPS: 0', UDim2.new(0, 0, 0, 40))
        local u92 = v88(_Frame3, 'Ping: 0ms', UDim2.new(0, 0, 0, 60))
        local u93 = v88(_Frame3, 'Position: 0, 0, 0', UDim2.new(0, 0, 0, 80))
        local u94 = v88(_Frame3, 'Looking: North', UDim2.new(0, 0, 0, 100))
        local _Frame4 = Instance.new('Frame', _ScreenGui)

        _Frame4.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
        _Frame4.BorderSizePixel = 0
        _Frame4.Position = UDim2.new(0.5, -150, 0.5, -50)
        _Frame4.Size = UDim2.new(0, 300, 0, 100)
        _Frame4.Visible = false
        Instance.new('UICorner', _Frame4).CornerRadius = UDim.new(0, 8)

        local _UIStroke2 = Instance.new('UIStroke', _Frame4)

        _UIStroke2.Color = u63.outline
        _UIStroke2.Thickness = 2

        local _TextLabel3 = Instance.new('TextLabel', _Frame4)

        _TextLabel3.BackgroundTransparency = 1
        _TextLabel3.Position = UDim2.new(0, 0, 0, 10)
        _TextLabel3.Size = UDim2.new(1, 0, 0, 30)
        _TextLabel3.Font = Enum.Font.Code
        _TextLabel3.Text = 'Press any key to bind...'
        _TextLabel3.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel3.TextSize = 16
        _TextLabel3.TextXAlignment = Enum.TextXAlignment.Center

        local _TextButton = Instance.new('TextButton', _Frame4)

        _TextButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        _TextButton.BorderSizePixel = 0
        _TextButton.Position = UDim2.new(0.5, -40, 0, 60)
        _TextButton.Size = UDim2.new(0, 80, 0, 25)
        _TextButton.Font = Enum.Font.Code
        _TextButton.Text = 'Cancel'
        _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
        _TextButton.TextSize = 12
        Instance.new('UICorner', _TextButton).CornerRadius = UDim.new(0, 4)

        _TextButton.MouseButton1Click:Connect(function()
            u54 = false
            _Frame4.Visible = false
        end)

        local _Frame5 = Instance.new('Frame', _ScreenGui)

        _Frame5.BackgroundColor3 = u63.bg
        _Frame5.BorderSizePixel = 0
        _Frame5.Position = UDim2.new(0.1, 0, 0.1, 0)
        _Frame5.Size = UDim2.new(0, 600, 0, 450)
        _Frame5.Active = true
        _Frame5.Draggable = true
        Instance.new('UICorner', _Frame5).CornerRadius = UDim.new(0, 12)

        local _UIStroke3 = Instance.new('UIStroke', _Frame5)

        _UIStroke3.Color = u63.outline
        _UIStroke3.Thickness = 2

        local _ImageLabel = Instance.new('ImageLabel', _Frame5)

        _ImageLabel.BackgroundTransparency = 1
        _ImageLabel.Image = 'rbxassetid://8992230671'
        _ImageLabel.ImageColor3 = u63.glow
        _ImageLabel.ImageTransparency = 0.7
        _ImageLabel.ScaleType = Enum.ScaleType.Slice
        _ImageLabel.SliceCenter = Rect.new(100, 100, 100, 100)
        _ImageLabel.Size = UDim2.new(1, 40, 1, 40)
        _ImageLabel.Position = UDim2.new(0, -20, 0, -20)
        _ImageLabel.ZIndex = -1

        local _Frame6 = Instance.new('Frame', _Frame5)

        _Frame6.BackgroundColor3 = Color3.fromRGB(13, 13, 17)
        _Frame6.BorderSizePixel = 0
        _Frame6.Size = UDim2.new(1, 0, 0, 50)
        _Frame6.Position = UDim2.new(0, 0, 0, 0)
        Instance.new('UICorner', _Frame6).CornerRadius = UDim.new(0, 12)

        local _UIStroke4 = Instance.new('UIStroke', _Frame6)

        _UIStroke4.Color = u63.outline
        _UIStroke4.Thickness = 1

        local _TextLabel4 = Instance.new('TextLabel', _Frame6)

        _TextLabel4.BackgroundTransparency = 1
        _TextLabel4.Position = UDim2.new(0, 0, 0, -5)
        _TextLabel4.Size = UDim2.new(1, 0, 0.7, 0)
        _TextLabel4.Font = Enum.Font.Code
        _TextLabel4.Text = 'Space Hub'
        _TextLabel4.TextColor3 = u63.accent
        _TextLabel4.TextSize = 24
        _TextLabel4.TextXAlignment = Enum.TextXAlignment.Center

        local _TextLabel5 = Instance.new('TextLabel', _Frame6)

        _TextLabel5.BackgroundTransparency = 1
        _TextLabel5.Position = UDim2.new(0, 0, 0.6, 0)
        _TextLabel5.Size = UDim2.new(1, 0, 0.4, 0)
        _TextLabel5.Font = Enum.Font.Code
        _TextLabel5.Text = v21
        _TextLabel5.TextColor3 = Color3.fromRGB(150, 150, 150)
        _TextLabel5.TextSize = 10
        _TextLabel5.TextXAlignment = Enum.TextXAlignment.Center

        local _TextButton2 = Instance.new('TextButton', _Frame6)

        _TextButton2.BackgroundTransparency = 1
        _TextButton2.Position = UDim2.new(1, -35, 0, 10)
        _TextButton2.Size = UDim2.new(0, 25, 0, 25)
        _TextButton2.Font = Enum.Font.Code
        _TextButton2.Text = '\u{d7}'
        _TextButton2.TextColor3 = Color3.fromRGB(200, 200, 200)
        _TextButton2.TextSize = 18

        local _Frame7 = Instance.new('Frame', _Frame5)

        _Frame7.BackgroundTransparency = 1
        _Frame7.Position = UDim2.new(0, 10, 0, 60)
        _Frame7.Size = UDim2.new(1, -20, 0, 30)

        local v108 = {
            'Main',
            'Visuals',
            'Player',
            'Grace',
        }
        local u109 = _ScreenGui
        local u110 = u54
        local u111 = _Frame4
        local u112 = u63
        local u113 = {}
        local u114 = {}

        for v115 = 1, #v108 do
            local v116 = v115
            local _ScrollingFrame = Instance.new('ScrollingFrame', _Frame5)

            _ScrollingFrame.BackgroundTransparency = 1
            _ScrollingFrame.Position = UDim2.new(0, 0, 0, 100)
            _ScrollingFrame.Size = UDim2.new(1, 0, 1, -100)
            _ScrollingFrame.CanvasSize = UDim2.new(0, 0, 4, 0)
            _ScrollingFrame.ScrollBarThickness = 6
            _ScrollingFrame.Visible = v116 == 1
            u113[v116] = _ScrollingFrame
        end

        local v118, v119, u120 = ipairs(v108)

        while true do
            local v121

            u120, v121 = v118(v119, u120)

            if u120 == nil then
                break
            end

            local _TextButton3 = Instance.new('TextButton', _Frame7)

            _TextButton3.BackgroundColor3 = u38 == u120 and u112.main or u112.button
            _TextButton3.BorderSizePixel = 0
            _TextButton3.Position = UDim2.new((u120 - 1) * 0.25, 5, 0, 0)
            _TextButton3.Size = UDim2.new(0.25, -10, 1, 0)
            _TextButton3.Font = Enum.Font.Code
            _TextButton3.Text = v121
            _TextButton3.TextColor3 = u112.text
            _TextButton3.TextSize = 14
            Instance.new('UICorner', _TextButton3).CornerRadius = UDim.new(0, 6)

            local _UIStroke5 = Instance.new('UIStroke', _TextButton3)

            _UIStroke5.Color = u112.outline
            _UIStroke5.Thickness = 1
            u114[u120] = _TextButton3

            _TextButton3.MouseEnter:Connect(function()
                if u38 ~= u120 then
                    _TweenService:Create(_TextButton3, TweenInfo.new(0.2), {
                        BackgroundColor3 = u112.buttonHover,
                    }):Play()
                end
            end)
            _TextButton3.MouseLeave:Connect(function()
                if u38 ~= u120 then
                    _TweenService:Create(_TextButton3, TweenInfo.new(0.2), {
                        BackgroundColor3 = u112.button,
                    }):Play()
                end
            end)
            _TextButton3.MouseButton1Click:Connect(function()
                u38 = u120

                local v124, v125, v126 = ipairs(u114)

                while true do
                    local v127

                    v126, v127 = v124(v125, v126)

                    if v126 == nil then
                        break
                    end

                    _TweenService:Create(v127, TweenInfo.new(0.2), {
                        BackgroundColor3 = v126 == u120 and u112.main or u112.button,
                    }):Play()
                end

                local v128, v129, v130 = ipairs(u113)

                while true do
                    local v131

                    v130, v131 = v128(v129, v130)

                    if v130 == nil then
                        break
                    end

                    v131.Visible = v130 == u120
                end
            end)
        end

        local function u134(p132)
            local _Character = _LocalPlayer2.Character

            if _Character then
                _Character = _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart')
            end
            if _Character and (p132 and p132:IsA('BasePart')) then
                _Character.CFrame = p132.CFrame + Vector3.new(0, 3, 0)
            end
        end
        local function u142()
            local _Rooms = workspace:FindFirstChild('Rooms')

            if _Rooms then
                local v136 = _Rooms:GetChildren()

                table.sort(v136, function(p137, p138)
                    return tonumber(p137.Name) < tonumber(p138.Name)
                end)

                local v139 = #v136 - 1

                if v139 >= 1 then
                    local v140 = v136[v139]
                    local v141 = v140:FindFirstChild('Entrance') or v140:FindFirstChildWhichIsA('BasePart')

                    if v141 then
                        u134(v141)
                    end
                end
            end
        end
        local function u143()
            if u45 then
                u45:Disconnect()
            end

            u45 = task.spawn(function()
                while u22 do
                    pcall(u142)
                    task.wait(0.1)
                end
            end)
        end
        local function u144()
            if u45 then
                task.cancel(u45)

                u45 = nil
            end
        end
        local function u148()
            local _Rooms2 = workspace:FindFirstChild('Rooms')

            if _Rooms2 then
                local v146 = _Rooms2:FindFirstChild('Saferoom') or _Rooms2:FindFirstChild('SafeRoom')
                local v147 = v146 and (v146:FindFirstChild('Entrance') or v146:FindFirstChildWhichIsA('BasePart'))

                if v147 then
                    u134(v147)
                end
            end
        end
        local function u149()
            if u46 then
                u46:Disconnect()
            end

            u46 = task.spawn(function()
                while u28 do
                    pcall(u148)
                    task.wait(0.1)
                end
            end)
        end
        local function u150()
            if u46 then
                task.cancel(u46)

                u46 = nil
            end
        end
        local function u157()
            local _Beacons = workspace:FindFirstChild('Beacons')

            if _Beacons then
                local v152, v153, v154 = ipairs(_Beacons:GetDescendants())
                local v155 = {}

                while true do
                    local v156

                    v154, v156 = v152(v153, v154)

                    if v154 == nil then
                        break
                    end
                    if v156:IsA('BasePart') and v156.Name == 'Part' then
                        table.insert(v155, v156)
                    end
                end

                if #v155 > 0 then
                    u134(v155[math.random(1, #v155)])
                end
            end
        end
        local function u158()
            if u47 then
                u47:Disconnect()
            end

            u47 = task.spawn(function()
                while u27 do
                    pcall(u157)
                    task.wait(0.1)
                end
            end)
        end
        local function u159()
            if u47 then
                task.cancel(u47)

                u47 = nil
            end
        end
        local function u164()
            u37 = {}

            if _LocalPlayer2.Character then
                local v160, v161, v162 = ipairs(_LocalPlayer2.Character:GetDescendants())

                while true do
                    local v163

                    v162, v163 = v160(v161, v162)

                    if v162 == nil then
                        break
                    end
                    if v163:IsA('BasePart') then
                        u37[v163] = v163.CanCollide
                    end
                end
            end
        end
        local function u169()
            if _LocalPlayer2.Character then
                local v165, v166, v167 = pairs(u37)

                while true do
                    local v168

                    v167, v168 = v165(v166, v167)

                    if v167 == nil then
                        break
                    end
                    if v167 and v167.Parent then
                        v167.CanCollide = v168
                    end
                end
            end

            u37 = {}
        end
        local function u182(p170)
            if _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('Humanoid') then
                local v171, v172, v173 = pairs(_LocalPlayer2.Character:GetChildren())

                while true do
                    local v174

                    v173, v174 = v171(v172, v173)

                    if v173 == nil then
                        break
                    end
                    if v174:IsA('BasePart') and v174.Name ~= 'HumanoidRootPart' then
                        local _SpecialMesh = v174:FindFirstChildOfClass('SpecialMesh')

                        if _SpecialMesh then
                            _SpecialMesh.Scale = Vector3.new(p170, p170, p170)
                        else
                            v174.Size = v174.Size * (p170 / u41)
                        end
                    end
                end

                local v176, v177, v178 = pairs(_LocalPlayer2.Character:GetChildren())

                while true do
                    local v179

                    v178, v179 = v176(v177, v178)

                    if v178 == nil then
                        break
                    end
                    if v179:IsA('Accessory') then
                        local _Handle = v179:FindFirstChild('Handle')

                        if _Handle then
                            local _SpecialMesh2 = _Handle:FindFirstChildOfClass('SpecialMesh')

                            if _SpecialMesh2 then
                                _SpecialMesh2.Scale = Vector3.new(p170, p170, p170)
                            end
                        end
                    end
                end

                u41 = p170

                if u42 then
                    u42.updateValue(p170)
                end
            end
        end
        local function u185()
            if _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart') then
                u52 = true

                local _HumanoidRootPart = _LocalPlayer2.Character.HumanoidRootPart
                local _Humanoid = _LocalPlayer2.Character:FindFirstChild('Humanoid')

                u51 = Instance.new('BodyVelocity')
                u51.MaxForce = Vector3.new(9000000000, 9000000000, 9000000000)
                u51.Velocity = Vector3.new(0, 0, 0)
                u51.Parent = _HumanoidRootPart

                if _Humanoid then
                    _Humanoid.PlatformStand = true
                end

                u82('Admin Fly enabled - Use WASD + Space/Shift to fly')
            end
        end
        local function u186()
            u52 = false

            if u51 then
                u51:Destroy()

                u51 = nil
            end
            if _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('Humanoid') then
                _LocalPlayer2.Character.Humanoid.PlatformStand = false
            end

            u82('Admin Fly disabled')
        end
        local function u187()
            u50 = true
            u48 = {}

            u82('Started recording positions for flashback')
        end
        local function u188()
            u50 = false

            u82('Stopped recording - ' .. #u48 .. ' positions saved')
        end
        local function u191()
            if #u48 ~= 0 then
                u82('Executing flashback with ' .. #u48 .. ' positions...')

                local _Character2 = _LocalPlayer2.Character

                if _Character2 then
                    _Character2 = _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart')
                end
                if _Character2 then
                    task.spawn(function()
                        for v190 = #u48, 1, -1 do
                            if not (_LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart')) then
                                break
                            end

                            _LocalPlayer2.Character.HumanoidRootPart.CFrame = u48[v190]

                            task.wait(0.03)
                        end

                        u82('Flashback completed!')
                    end)
                else
                    u82('Character not found')
                end
            else
                u82('No positions recorded for flashback')

                return
            end
        end
        local function u206(p192)
            if p192 and p192 ~= '' then
                local u193 = tonumber(p192)

                if u193 then
                    if not pcall(function()
                        local v194 = _ReplicatedStorage:FindFirstChild('GiveItem') or (_ReplicatedStorage:FindFirstChild('SpawnItem') or _ReplicatedStorage:FindFirstChild('AddItem'))

                        if v194 and v194:IsA('RemoteEvent') then
                            v194:FireServer(u193)
                            u82('Item requested: ' .. u193)
                        else
                            local v195 = _ReplicatedStorage
                            local v196, v197, v198 = ipairs(v195:GetDescendants())

                            while true do
                                local v199

                                v198, v199 = v196(v197, v198)

                                if v198 == nil then
                                    break
                                end
                                if v199:IsA('Tool') and v199.Name:find(tostring(u193)) then
                                    local v200 = v199:Clone()

                                    v200.Parent = _LocalPlayer2.Backpack

                                    u82('Given: ' .. v200.Name)

                                    return
                                end
                            end

                            local v201 = _MarketplaceService:GetProductInfo(u193)

                            if v201 then
                                local _Tool = Instance.new('Tool')

                                _Tool.Name = v201.Name or 'Item_' .. p192
                                _Tool.RequiresHandle = true

                                local _Part = Instance.new('Part')

                                _Part.Name = 'Handle'
                                _Part.Size = Vector3.new(1, 1, 1)
                                _Part.Material = Enum.Material.Plastic
                                _Part.BrickColor = BrickColor.new('Bright blue')
                                _Part.Shape = Enum.PartType.Block
                                _Part.TopSurface = Enum.SurfaceType.Smooth
                                _Part.BottomSurface = Enum.SurfaceType.Smooth
                                _Part.CanCollide = false
                                _Part.Parent = _Tool

                                local _SpecialMesh3 = Instance.new('SpecialMesh')

                                _SpecialMesh3.MeshType = Enum.MeshType.FileMesh
                                _SpecialMesh3.MeshId = 'rbxassetid://' .. p192
                                _SpecialMesh3.TextureId = 'rbxassetid://' .. p192
                                _SpecialMesh3.Scale = Vector3.new(1, 1, 1)
                                _SpecialMesh3.Parent = _Part

                                local function v205()
                                    u82('Used: ' .. _Tool.Name)
                                end

                                _Tool.Activated:Connect(v205)

                                _Tool.Parent = _LocalPlayer2.Backpack

                                u82('Given: ' .. _Tool.Name)
                            else
                                u82('Item not found')
                            end
                        end
                    end) then
                        u82('Error creating item')
                    end
                else
                    u82('Invalid ID format')
                end
            else
                u82('Please enter a valid item ID')

                return
            end
        end
        local function v214(p207, p208, p209, p210, p211)
            local _TextButton4 = Instance.new('TextButton', p207)

            _TextButton4.BackgroundColor3 = u112.button
            _TextButton4.BorderSizePixel = 0
            _TextButton4.Position = p209
            _TextButton4.Size = p210 or UDim2.new(0, 120, 0, 30)
            _TextButton4.Font = Enum.Font.Code
            _TextButton4.Text = p208
            _TextButton4.TextColor3 = u112.text
            _TextButton4.TextSize = 12
            Instance.new('UICorner', _TextButton4).CornerRadius = UDim.new(0, 6)

            local _UIStroke6 = Instance.new('UIStroke', _TextButton4)

            _UIStroke6.Color = u112.outline
            _UIStroke6.Thickness = 1

            _TextButton4.MouseEnter:Connect(function()
                _TweenService:Create(_TextButton4, TweenInfo.new(0.2), {
                    BackgroundColor3 = u112.buttonHover,
                }):Play()
            end)
            _TextButton4.MouseLeave:Connect(function()
                _TweenService:Create(_TextButton4, TweenInfo.new(0.2), {
                    BackgroundColor3 = u112.button,
                }):Play()
            end)
            _TextButton4.MouseButton1Click:Connect(p211 or function() end)

            return _TextButton4
        end
        local function u216(p215)
            return not p215 and '...' or tostring(p215):gsub('Enum.KeyCode.', '')
        end
        local function v232(p217, p218, p219, p220)
            local _Frame8 = Instance.new('Frame', p217)

            _Frame8.BackgroundTransparency = 1
            _Frame8.Position = p219
            _Frame8.Size = UDim2.new(0, 350, 0, 25)

            local _TextLabel6 = Instance.new('TextLabel', _Frame8)

            _TextLabel6.BackgroundTransparency = 1
            _TextLabel6.Position = UDim2.new(0, 0, 0, 0)
            _TextLabel6.Size = UDim2.new(1, -100, 1, 0)
            _TextLabel6.Font = Enum.Font.Code
            _TextLabel6.Text = p218
            _TextLabel6.TextColor3 = u112.text
            _TextLabel6.TextSize = 12
            _TextLabel6.TextXAlignment = Enum.TextXAlignment.Left

            local _TextButton5 = Instance.new('TextButton', _Frame8)

            _TextButton5.BackgroundColor3 = u112.button
            _TextButton5.BorderSizePixel = 0
            _TextButton5.Position = UDim2.new(1, -90, 0, 3)
            _TextButton5.Size = UDim2.new(0, 55, 0, 19)
            _TextButton5.Font = Enum.Font.Code
            _TextButton5.Text = '...'
            _TextButton5.TextColor3 = u112.text
            _TextButton5.TextSize = 10
            Instance.new('UICorner', _TextButton5).CornerRadius = UDim.new(0, 4)

            local _UIStroke7 = Instance.new('UIStroke', _TextButton5)

            _UIStroke7.Color = u112.outline
            _UIStroke7.Thickness = 1

            local _TextButton6 = Instance.new('TextButton', _Frame8)

            _TextButton6.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
            _TextButton6.BorderSizePixel = 0
            _TextButton6.Position = UDim2.new(1, -30, 0, 3)
            _TextButton6.Size = UDim2.new(0, 25, 0, 19)
            _TextButton6.AutoButtonColor = false
            _TextButton6.Text = ''
            Instance.new('UICorner', _TextButton6).CornerRadius = UDim.new(0, 10)

            local _UIStroke8 = Instance.new('UIStroke', _TextButton6)

            _UIStroke8.Color = u112.outline
            _UIStroke8.Thickness = 1

            local _Frame9 = Instance.new('Frame', _TextButton6)

            _Frame9.BackgroundColor3 = Color3.fromRGB(200, 200, 200)
            _Frame9.BorderSizePixel = 0
            _Frame9.Position = UDim2.new(0, 2, 0, 2)
            _Frame9.Size = UDim2.new(0, 15, 0, 15)
            Instance.new('UICorner', _Frame9).CornerRadius = UDim.new(1, 0)

            local u228 = false
            local u229 = nil

            local function v230()
                u228 = not u228

                if u228 then
                    _TweenService:Create(_TextButton6, TweenInfo.new(0.2), {
                        BackgroundColor3 = u112.main,
                    }):Play()
                    _TweenService:Create(_Frame9, TweenInfo.new(0.2), {
                        Position = UDim2.new(0, 8, 0, 2),
                        BackgroundColor3 = Color3.fromRGB(255, 255, 255),
                    }):Play()
                else
                    _TweenService:Create(_TextButton6, TweenInfo.new(0.2), {
                        BackgroundColor3 = Color3.fromRGB(60, 60, 60),
                    }):Play()
                    _TweenService:Create(_Frame9, TweenInfo.new(0.2), {
                        Position = UDim2.new(0, 2, 0, 2),
                        BackgroundColor3 = Color3.fromRGB(200, 200, 200),
                    }):Play()
                end

                u82(p218 .. ' ' .. (u228 and 'enabled' or 'disabled'))

                if p220 then
                    p220(u228)
                end
            end

            _TextButton6.MouseButton1Click:Connect(v230)

            u58[p218:lower():gsub(' ', '')] = v230

            _TextButton5.MouseButton1Click:Connect(function()
                u110 = true
                u55 = p218
                u56 = function(p231)
                    if p231 == Enum.KeyCode.G then
                        u82('Cannot bind to G key (reserved)')

                        return false
                    end
                    if u57[p231] then
                        u82('Key already in use')

                        return false
                    end
                    if u229 then
                        u57[u229] = nil
                        u53[p218:lower():gsub(' ', '')] = nil
                    end

                    u57[p231] = true
                    u229 = p231
                    _TextButton5.Text = u216(p231)
                    u53[p218:lower():gsub(' ', '')] = p231

                    return true
                end
                u111.Visible = true
                _TextLabel3.Text = 'Press any key to bind ' .. p218 .. '...'
            end)

            return _Frame8, function()
                return u228
            end, v230
        end
        local function v255(p233, p234, p235, p236, p237, p238, p239)
            local _Frame10 = Instance.new('Frame', p233)

            _Frame10.BackgroundTransparency = 1
            _Frame10.Position = p235
            _Frame10.Size = UDim2.new(0, 200, 0, 40)

            local _TextLabel7 = Instance.new('TextLabel', _Frame10)

            _TextLabel7.BackgroundTransparency = 1
            _TextLabel7.Position = UDim2.new(0, 0, 0, 0)
            _TextLabel7.Size = UDim2.new(1, 0, 0.5, 0)
            _TextLabel7.Font = Enum.Font.Code
            _TextLabel7.Text = p234 .. ': ' .. math.floor(p238 * 10) / 10
            _TextLabel7.TextColor3 = u112.text
            _TextLabel7.TextSize = 12
            _TextLabel7.TextXAlignment = Enum.TextXAlignment.Left

            local _Frame11 = Instance.new('Frame', _Frame10)

            _Frame11.BackgroundColor3 = u112.button
            _Frame11.BorderSizePixel = 0
            _Frame11.Position = UDim2.new(0, 0, 0.5, 5)
            _Frame11.Size = UDim2.new(1, 0, 0, 4)
            Instance.new('UICorner', _Frame11).CornerRadius = UDim.new(1, 0)

            local _UIStroke9 = Instance.new('UIStroke', _Frame11)

            _UIStroke9.Color = u112.outline
            _UIStroke9.Thickness = 1

            local _Frame12 = Instance.new('Frame', _Frame11)

            _Frame12.BackgroundColor3 = u112.main
            _Frame12.BorderSizePixel = 0
            _Frame12.Size = UDim2.new((p238 - p236) / (p237 - p236), 0, 1, 0)
            Instance.new('UICorner', _Frame12).CornerRadius = UDim.new(1, 0)

            local _TextButton7 = Instance.new('TextButton', _Frame11)

            _TextButton7.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
            _TextButton7.BorderSizePixel = 0
            _TextButton7.Position = UDim2.new((p238 - p236) / (p237 - p236), -6, 0, -4)
            _TextButton7.Size = UDim2.new(0, 12, 0, 12)
            _TextButton7.Text = ''
            Instance.new('UICorner', _TextButton7).CornerRadius = UDim.new(1, 0)

            local _UIStroke10 = Instance.new('UIStroke', _TextButton7)

            _UIStroke10.Color = u112.outline
            _UIStroke10.Thickness = 1

            local u247 = false
            local u248 = p238

            _TextButton7.MouseButton1Down:Connect(function()
                u247 = true
            end)
            _UserInputService.InputEnded:Connect(function(p249)
                if p249.UserInputType == Enum.UserInputType.MouseButton1 then
                    u247 = false
                end
            end)
            _UserInputService.InputChanged:Connect(function(p250)
                if u247 and p250.UserInputType == Enum.UserInputType.MouseMovement then
                    local v251 = _LocalPlayer2:GetMouse()
                    local v252 = math.clamp((v251.X - _Frame11.AbsolutePosition.X) / _Frame11.AbsoluteSize.X, 0, 1)

                    u248 = p236 + (p237 - p236) * v252
                    _TextButton7.Position = UDim2.new(v252, -6, 0, -4)
                    _Frame12.Size = UDim2.new(v252, 0, 1, 0)
                    _TextLabel7.Text = p234 .. ': ' .. math.floor(u248 * 10) / 10

                    if p239 then
                        p239(u248)
                    end
                end
            end)

            return {
                slider = _Frame10,
                updateValue = function(p253)
                    u248 = p253

                    local v254 = (p253 - p236) / (p237 - p236)

                    _TextButton7.Position = UDim2.new(v254, -6, 0, -4)
                    _Frame12.Size = UDim2.new(v254, 0, 1, 0)
                    _TextLabel7.Text = p234 .. ': ' .. math.floor(p253 * 10) / 10
                end,
                getValue = function()
                    return u248
                end,
            }
        end

        local v256 = u113[1]

        v214(v256, 'Delete Entities', UDim2.new(0, 20, 0, 20), UDim2.new(0, 150, 0, 30), function()
            local v257, v258, v259 = ipairs(u64)

            while true do
                local v260

                v259, v260 = v257(v258, v259)

                if v259 == nil then
                    break
                end

                local v261 = _ReplicatedStorage:FindFirstChild(v260)

                if v261 and v261:IsA('RemoteEvent') then
                    v261:Destroy()
                end
            end

            u82('Deleted entity remotes')
        end)

        local _TextLabel8 = Instance.new('TextLabel', v256)

        _TextLabel8.BackgroundTransparency = 1
        _TextLabel8.Position = UDim2.new(0, 20, 0, 70)
        _TextLabel8.Size = UDim2.new(0, 200, 0, 20)
        _TextLabel8.Font = Enum.Font.Code
        _TextLabel8.Text = 'Rooms: 0'
        _TextLabel8.TextColor3 = u112.accent
        _TextLabel8.TextSize = 12
        _TextLabel8.TextXAlignment = Enum.TextXAlignment.Left

        v232(v256, 'Notify', UDim2.new(0, 20, 0, 110), function(p263)
            u26 = p263
            _Frame3.Visible = p263
        end)
        v232(v256, 'Autofarm', UDim2.new(0, 20, 0, 150), function(p264)
            u22 = p264

            if u22 then
                u143()
            else
                u144()
            end
        end)
        v232(v256, 'AutoMod', UDim2.new(0, 20, 0, 190), function(p265)
            u28 = p265

            if u28 then
                u149()
            else
                u150()
            end
        end)
        v232(v256, 'Beacons', UDim2.new(0, 20, 0, 230), function(p266)
            u27 = p266

            if u27 then
                u158()
            else
                u159()
            end
        end)

        local v267 = u113[2]

        v232(v267, 'FullBright', UDim2.new(0, 20, 0, 20), function(p268)
            u23 = p268

            if u23 then
                _Lighting.Ambient = Color3.new(1, 1, 1)
                _Lighting.Brightness = 3
                _Lighting.GlobalShadows = false
                _Lighting.Technology = Enum.Technology.Compatibility
                _Lighting.FogEnd = 9000000000
            else
                _Lighting.Ambient = u20.Ambient
                _Lighting.Brightness = u20.Brightness
                _Lighting.GlobalShadows = u20.GlobalShadows
                _Lighting.Technology = u20.Technology
                _Lighting.FogColor = u20.FogColor
                _Lighting.FogEnd = u20.FogEnd
                _Lighting.FogStart = u20.FogStart
            end
        end)
        v232(v267, 'ESP', UDim2.new(0, 20, 0, 60), function(p269)
            u24 = p269

            if not u24 then
                local v270, v271, v272 = ipairs(u33)

                while true do
                    local v273

                    v272, v273 = v270(v271, v272)

                    if v272 == nil then
                        break
                    end
                    if v273 and v273.Parent then
                        v273:Destroy()
                    end
                end

                u33 = {}
            end
        end)
        v232(v267, 'Player ESP', UDim2.new(0, 20, 0, 100), function(p274)
            u30 = p274

            if not u30 then
                local v275, v276, v277 = ipairs(u34)

                while true do
                    local v278

                    v277, v278 = v275(v276, v277)

                    if v277 == nil then
                        break
                    end
                    if v278 and v278.Parent then
                        v278:Destroy()
                    end
                end

                u34 = {}
            end
        end)

        local _Frame13 = Instance.new('Frame', v267)

        _Frame13.BackgroundColor3 = u39
        _Frame13.BorderSizePixel = 0
        _Frame13.Position = UDim2.new(0, 350, 0, 140)
        _Frame13.Size = UDim2.new(0, 50, 0, 50)
        Instance.new('UICorner', _Frame13).CornerRadius = UDim.new(0, 8)

        v255(v267, 'Red', UDim2.new(0, 20, 0, 140), 0, 255, u39.R * 255, function(p280)
            u39 = Color3.fromRGB(p280, u39.G * 255, u39.B * 255)
            _Frame13.BackgroundColor3 = u39
        end)
        v255(v267, 'Green', UDim2.new(0, 20, 0, 190), 0, 255, u39.G * 255, function(p281)
            u39 = Color3.fromRGB(u39.R * 255, p281, u39.B * 255)
            _Frame13.BackgroundColor3 = u39
        end)
        v255(v267, 'Blue', UDim2.new(0, 20, 0, 240), 0, 255, u39.B * 255, function(p282)
            u39 = Color3.fromRGB(u39.R * 255, u39.G * 255, p282)
            _Frame13.BackgroundColor3 = u39
        end)

        local v283 = u113[3]

        v232(v283, 'Third Person', UDim2.new(0, 20, 0, 20), function(p284)
            u25 = p284

            if u25 then
                _LocalPlayer2.CameraMaxZoomDistance = 20
                _LocalPlayer2.CameraMinZoomDistance = 5
                _LocalPlayer2.CameraMode = Enum.CameraMode.Classic
            else
                _LocalPlayer2.CameraMaxZoomDistance = 0.5
                _LocalPlayer2.CameraMinZoomDistance = 0.5
                _LocalPlayer2.CameraMode = Enum.CameraMode.LockFirstPerson
            end
        end)
        v232(v283, 'No Clip', UDim2.new(0, 20, 0, 60), function(p285)
            u29 = p285

            if u29 then
                u164()
            else
                u169()
            end
        end)
        v214(v283, 'Size +', UDim2.new(0, 20, 0, 110), UDim2.new(0, 70, 0, 30), function()
            u182(math.min(u41 + 0.2, 3))
        end)
        v214(v283, 'Size -', UDim2.new(0, 100, 0, 110), UDim2.new(0, 70, 0, 30), function()
            u182(math.max(u41 - 0.2, 0.2))
        end)
        v214(v283, 'Reset Size', UDim2.new(0, 180, 0, 110), UDim2.new(0, 80, 0, 30), function()
            u182(1)
        end)

        local _ = v255(v283, 'Scale', UDim2.new(0, 20, 0, 160), 0.2, 3, u41, function(p286)
            u182(p286)
        end)
        local v287 = u113[4]
        local _TextLabel9 = Instance.new('TextLabel', v287)

        _TextLabel9.BackgroundTransparency = 1
        _TextLabel9.Position = UDim2.new(0, 20, 0, 20)
        _TextLabel9.Size = UDim2.new(1, -40, 0, 30)
        _TextLabel9.Font = Enum.Font.Code
        _TextLabel9.Text = '\u{26a0}\u{fe0f} WARNING: These are test features and some options may not work correctly!'
        _TextLabel9.TextColor3 = Color3.fromRGB(255, 200, 0)
        _TextLabel9.TextSize = 11
        _TextLabel9.TextWrapped = true
        _TextLabel9.TextXAlignment = Enum.TextXAlignment.Left

        v214(v287, 'Item Giver (ID)', UDim2.new(0, 20, 0, 60), UDim2.new(0, 130, 0, 30), function()
            u82('Enter item ID in the text box below')
        end)
        v232(v287, 'Fly Mode', UDim2.new(0, 20, 0, 100), function(p289)
            u31 = p289

            if u31 then
                u185()
            else
                u186()
            end
        end)
        v232(v287, 'Speed Hack', UDim2.new(0, 20, 0, 140), function(p290)
            u32 = p290
        end)
        v214(v287, 'Start Recording', UDim2.new(0, 20, 0, 180), UDim2.new(0, 120, 0, 30), function()
            u187()
        end)
        v214(v287, 'Stop Recording', UDim2.new(0, 150, 0, 180), UDim2.new(0, 120, 0, 30), function()
            u188()
        end)
        v214(v287, 'Flashback', UDim2.new(0, 280, 0, 180), UDim2.new(0, 120, 0, 30), function()
            u191()
        end)
        v214(v287, 'Server Hop', UDim2.new(0, 20, 0, 220), UDim2.new(0, 120, 0, 30), function()
            u82('Attempting to server hop...')
            pcall(function()
                _TeleportService:Teleport(game.PlaceId, _LocalPlayer2)
            end)
        end)
        v214(v287, 'Rejoin Server', UDim2.new(0, 150, 0, 220), UDim2.new(0, 120, 0, 30), function()
            _TeleportService:Teleport(game.PlaceId, _LocalPlayer2)
        end);
        (function(p291, p292, p293, p294, p295)
            local _Frame14 = Instance.new('Frame', p291)

            _Frame14.BackgroundColor3 = u112.button
            _Frame14.BorderSizePixel = 0
            _Frame14.Position = p293
            _Frame14.Size = p294 or UDim2.new(0, 150, 0, 30)
            Instance.new('UICorner', _Frame14).CornerRadius = UDim.new(0, 6)

            local _UIStroke11 = Instance.new('UIStroke', _Frame14)

            _UIStroke11.Color = u112.outline
            _UIStroke11.Thickness = 1

            local _TextBox = Instance.new('TextBox', _Frame14)

            _TextBox.BackgroundTransparency = 1
            _TextBox.Position = UDim2.new(0, 5, 0, 0)
            _TextBox.Size = UDim2.new(1, -10, 1, 0)
            _TextBox.Font = Enum.Font.Code
            _TextBox.PlaceholderText = p292
            _TextBox.Text = ''
            _TextBox.TextColor3 = u112.text
            _TextBox.TextSize = 12
            _TextBox.TextXAlignment = Enum.TextXAlignment.Left

            if p295 then
                _TextBox.FocusLost:Connect(function(p299)
                    if p299 then
                        p295(_TextBox.Text)
                    end
                end)
            end

            return _TextBox
        end)(v287, 'Item ID (numbers only)', UDim2.new(0, 170, 0, 60), UDim2.new(0, 150, 0, 30), function(p300)
            u206(p300)
        end)
        v255(v287, 'Walk Speed', UDim2.new(0, 20, 0, 260), 16, 100, u43, function(p301)
            u43 = p301
        end)
        v255(v287, 'Jump Power', UDim2.new(0, 250, 0, 260), 50, 200, u44, function(p302)
            u44 = p302
        end)

        local _TextButton8 = Instance.new('TextButton', game.CoreGui)

        _TextButton8.BackgroundColor3 = u112.bg
        _TextButton8.BorderSizePixel = 0
        _TextButton8.Position = UDim2.new(0.05, 0, 0.05, 0)
        _TextButton8.Size = UDim2.new(0, 40, 0, 40)
        _TextButton8.Font = Enum.Font.Code
        _TextButton8.Text = 'UI2'
        _TextButton8.TextColor3 = u112.accent
        _TextButton8.TextSize = 16
        Instance.new('UICorner', _TextButton8).CornerRadius = UDim.new(1, 0)

        task.spawn(function()
            local v304 = 0

            while u109.Parent do
                local v305 = v304 + 1

                _TextButton8.Rotation = v305
                v304 = v305 >= 360 and 0 or v305

                task.wait(0.05)
            end
        end)

        local u306 = true

        _TextButton8.MouseButton1Click:Connect(function()
            u306 = not u306
            _Frame5.Visible = u306
        end)
        _TextButton2.MouseButton1Click:Connect(function()
            local v307 = _LocalPlayer2
            local _ScreenGui2 = Instance.new('ScreenGui', v307:WaitForChild('PlayerGui'))

            _ScreenGui2.Name = 'KickMessage'

            local _Frame15 = Instance.new('Frame', _ScreenGui2)

            _Frame15.Size = UDim2.new(1, 0, 1, 0)
            _Frame15.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
            _Frame15.BackgroundTransparency = 0.5

            local _TextLabel10 = Instance.new('TextLabel', _Frame15)

            _TextLabel10.Size = UDim2.new(0, 400, 0, 100)
            _TextLabel10.Position = UDim2.new(0.5, -200, 0.5, -50)
            _TextLabel10.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
            _TextLabel10.BorderSizePixel = 0
            _TextLabel10.Font = Enum.Font.Code
            _TextLabel10.Text = 'So we can play legit?'
            _TextLabel10.TextColor3 = Color3.fromRGB(255, 255, 255)
            _TextLabel10.TextSize = 24
            _TextLabel10.TextXAlignment = Enum.TextXAlignment.Center
            _TextLabel10.TextYAlignment = Enum.TextYAlignment.Center
            Instance.new('UICorner', _TextLabel10).CornerRadius = UDim.new(0, 12)

            task.wait(2)
            _LocalPlayer2:Kick('So we can play legit?')
        end)
        _UserInputService.InputBegan:Connect(function(p311, p312)
            if p312 then
                return
            end
            if u110 then
                if u56 and u56(p311.KeyCode) then
                    u110 = false
                    u111.Visible = false

                    u82('Keybind set successfully!')
                end

                return
            end
            if p311.KeyCode == Enum.KeyCode.G then
                u306 = not u306
                _Frame5.Visible = u306

                return
            end

            local v313, v314, v315 = pairs(u53)

            while true do
                local v316

                v315, v316 = v313(v314, v315)

                if v315 == nil then
                    break
                end
                if p311.KeyCode == v316 and u58[v315] then
                    u58[v315]()

                    break
                end
            end

            if u52 and u51 then
                local v317 = 50
                local _Character3 = _LocalPlayer2.Character

                if _Character3 then
                    _Character3 = _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart')
                end
                if _Character3 then
                    local _CurrentCamera2 = workspace.CurrentCamera
                    local _LookVector = _CurrentCamera2.CFrame.LookVector
                    local _RightVector = _CurrentCamera2.CFrame.RightVector

                    if p311.KeyCode ~= Enum.KeyCode.W then
                        if p311.KeyCode ~= Enum.KeyCode.S then
                            if p311.KeyCode ~= Enum.KeyCode.A then
                                if p311.KeyCode ~= Enum.KeyCode.D then
                                    if p311.KeyCode ~= Enum.KeyCode.Space then
                                        if p311.KeyCode == Enum.KeyCode.LeftShift then
                                            u51.Velocity = Vector3.new(0, -v317, 0)
                                        end
                                    else
                                        u51.Velocity = Vector3.new(0, v317, 0)
                                    end
                                else
                                    u51.Velocity = _RightVector * v317
                                end
                            else
                                u51.Velocity = _RightVector * -v317
                            end
                        else
                            u51.Velocity = _LookVector * -v317
                        end
                    else
                        u51.Velocity = _LookVector * v317
                    end
                end
            end
        end)
        _UserInputService.InputEnded:Connect(function(p322, p323)
            if not p323 then
                if u52 and (u51 and (p322.KeyCode == Enum.KeyCode.W or (p322.KeyCode == Enum.KeyCode.S or (p322.KeyCode == Enum.KeyCode.A or (p322.KeyCode == Enum.KeyCode.D or (p322.KeyCode == Enum.KeyCode.Space or p322.KeyCode == Enum.KeyCode.LeftShift)))))) then
                    u51.Velocity = Vector3.new(0, 0, 0)
                end
            end
        end)

        local function u339()
            local v324 = _LocalPlayer2.Character and (_LocalPlayer2.Character:FindFirstChild('HumanoidRootPart') and workspace:FindFirstChild('Rooms'))

            if not v324 then
                return 0
            end

            local _Position = _LocalPlayer2.Character.HumanoidRootPart.Position
            local _huge = math.huge
            local v327, v328, v329 = ipairs(v324:GetChildren())
            local v330 = 0

            while true do
                local v331

                v329, v331 = v327(v328, v329)

                if v329 == nil then
                    break
                end

                local v332 = tonumber(v331.Name)

                if v332 then
                    local v333 = v331:GetDescendants()
                    local v334, v335, v336 = ipairs(v333)

                    while true do
                        local v337

                        v336, v337 = v334(v335, v336)

                        if v336 == nil then
                            break
                        end
                        if v337:IsA('BasePart') then
                            local _Magnitude = (v337.Position - _Position).Magnitude

                            if _Magnitude < _huge then
                                v330 = v332
                                _huge = _Magnitude
                            end
                        end
                    end
                end
            end

            return v330
        end
        local function u353()
            local v340, v341, v342 = ipairs(u33)

            while true do
                local v343

                v342, v343 = v340(v341, v342)

                if v342 == nil then
                    break
                end
                if v343 and v343.Parent then
                    v343:Destroy()
                end
            end

            u33 = {}

            local _Rooms3 = workspace:FindFirstChild('Rooms')

            if _Rooms3 then
                local v345, v346, v347 = ipairs(_Rooms3:GetChildren())

                while true do
                    local v348

                    v347, v348 = v345(v346, v347)

                    if v347 == nil then
                        break
                    end
                    if tonumber(v348.Name) then
                        local _elkman = v348:FindFirstChild('elkman', true)

                        if _elkman and _elkman:IsA('Model') then
                            local _Highlight = Instance.new('Highlight')

                            _Highlight.Adornee = _elkman
                            _Highlight.FillColor = u39
                            _Highlight.FillTransparency = u40
                            _Highlight.OutlineColor = u39:lerp(Color3.new(0, 0, 0), 0.3)
                            _Highlight.Parent = _elkman

                            table.insert(u33, _Highlight)
                        end

                        local _Door = v348:FindFirstChild('Door', true)

                        if _Door and _Door:IsA('Model') then
                            local _Highlight2 = Instance.new('Highlight')

                            _Highlight2.Adornee = _Door
                            _Highlight2.FillColor = u39
                            _Highlight2.FillTransparency = u40
                            _Highlight2.OutlineColor = u39:lerp(Color3.new(0, 0, 0), 0.3)
                            _Highlight2.Parent = _Door

                            table.insert(u33, _Highlight2)
                        end
                    end
                end
            end
        end
        local function u368()
            local v354, v355, v356 = ipairs(u34)

            while true do
                local v357

                v356, v357 = v354(v355, v356)

                if v356 == nil then
                    break
                end
                if v357 and v357.Parent then
                    v357:Destroy()
                end
            end

            u34 = {}

            local v358 = _Players
            local v359, v360, v361 = ipairs(v358:GetPlayers())

            while true do
                local v362

                v361, v362 = v359(v360, v361)

                if v361 == nil then
                    break
                end
                if v362 ~= _LocalPlayer2 and v362.Character then
                    local _Character4 = v362.Character
                    local _HumanoidRootPart2 = _Character4:FindFirstChild('HumanoidRootPart')

                    if _HumanoidRootPart2 then
                        local _Highlight3 = Instance.new('Highlight')

                        _Highlight3.Adornee = _Character4
                        _Highlight3.FillColor = Color3.fromRGB(255, 100, 100)
                        _Highlight3.FillTransparency = 0.3
                        _Highlight3.OutlineColor = Color3.fromRGB(200, 0, 0)
                        _Highlight3.Parent = _Character4

                        table.insert(u34, _Highlight3)

                        local _BillboardGui = Instance.new('BillboardGui', _HumanoidRootPart2)

                        _BillboardGui.Name = 'PlayerNameTag'
                        _BillboardGui.Size = UDim2.new(0, 100, 0, 50)
                        _BillboardGui.StudsOffset = Vector3.new(0, 3, 0)

                        local _TextLabel11 = Instance.new('TextLabel', _BillboardGui)

                        _TextLabel11.BackgroundTransparency = 1
                        _TextLabel11.Size = UDim2.new(1, 0, 1, 0)
                        _TextLabel11.Font = Enum.Font.Code
                        _TextLabel11.Text = v362.Name
                        _TextLabel11.TextColor3 = Color3.fromRGB(255, 255, 255)
                        _TextLabel11.TextSize = 14
                        _TextLabel11.TextStrokeTransparency = 0
                        _TextLabel11.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)

                        table.insert(u34, _BillboardGui)
                    end
                end
            end
        end
        local function u374()
            if u26 then
                u36 = u339()
                u89.Text = 'Room: ' .. u36

                if _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart') then
                    local _HumanoidRootPart3 = _LocalPlayer2.Character.HumanoidRootPart
                    local _Humanoid2 = _LocalPlayer2.Character:FindFirstChild('Humanoid')

                    if _Humanoid2 then
                        u90.Text = 'Speed: ' .. math.floor(_Humanoid2.WalkSpeed)
                    end

                    u91.Text = 'FPS: ' .. math.floor(1 / _RunService.RenderStepped:Wait())
                    u92.Text = 'Ping: ' .. math.floor(_Stats.Network.ServerStatsItem['Data Ping']:GetValue()) .. 'ms'

                    local _Position2 = _HumanoidRootPart3.Position

                    u93.Text = 'Position: ' .. math.floor(_Position2.X) .. ', ' .. math.floor(_Position2.Y) .. ', ' .. math.floor(_Position2.Z)

                    local _LookVector2 = _HumanoidRootPart3.CFrame.LookVector
                    local v373

                    if math.abs(_LookVector2.X) <= math.abs(_LookVector2.Z) then
                        v373 = _LookVector2.Z > 0 and 'South' or 'North'
                    else
                        v373 = _LookVector2.X > 0 and 'East' or 'West'
                    end

                    u94.Text = 'Looking: ' .. v373
                end
            end
        end

        task.spawn(function()
            while u109.Parent do
                if u50 and _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('HumanoidRootPart') then
                    table.insert(u48, _LocalPlayer2.Character.HumanoidRootPart.CFrame)

                    if u49 < #u48 then
                        table.remove(u48, 1)
                    end
                end

                task.wait(0.05)
            end
        end)
        task.spawn(function()
            while u109.Parent do
                if u24 then
                    pcall(u353)
                end

                task.wait(0.5)
            end
        end)
        task.spawn(function()
            while u109.Parent do
                if u30 then
                    pcall(u368)
                end

                task.wait(1)
            end
        end)
        task.spawn(function()
            while u109.Parent do
                if _LocalPlayer2.Character and _LocalPlayer2.Character:FindFirstChild('Humanoid') then
                    local _Humanoid3 = _LocalPlayer2.Character.Humanoid

                    if u32 or _Humanoid3.WalkSpeed ~= u43 then
                        _Humanoid3.WalkSpeed = u43
                    end
                    if _Humanoid3.JumpPower ~= u44 then
                        _Humanoid3.JumpPower = u44
                    end
                end

                task.wait(0.1)
            end
        end)
        task.spawn(function()
            while u109.Parent do
                if u29 and _LocalPlayer2.Character then
                    local v376, v377, v378 = ipairs(_LocalPlayer2.Character:GetDescendants())

                    while true do
                        local v379

                        v378, v379 = v376(v377, v378)

                        if v378 == nil then
                            break
                        end
                        if v379:IsA('BasePart') then
                            v379.CanCollide = false
                        end
                    end
                end

                task.wait()
            end
        end)
        task.spawn(function()
            while u109.Parent do
                if u26 then
                    u374()
                end

                task.wait(0.1)
            end
        end)
        task.spawn(function()
            while u109.Parent do
                local _Rooms4 = workspace:FindFirstChild('Rooms')

                if _Rooms4 then
                    local v381, v382, v383 = ipairs(_Rooms4:GetChildren())
                    local v384 = 0

                    while true do
                        local v385

                        v383, v385 = v381(v382, v383)

                        if v383 == nil then
                            break
                        end
                        if tonumber(v385.Name) then
                            v384 = v384 + 1
                        end
                    end

                    u35 = v384
                    _TextLabel8.Text = 'Rooms: ' .. u35
                end

                task.wait(0.5)
            end
        end)
        u82('Space Hub script loaded successfully!')
        pcall(function()
            loadstring(game:HttpGet('https://gist.githubusercontent.com/ago106/dd9c5798f07222b57436630c78e02e15/raw/', true))()
        end)
    else
        loadstring(game:HttpGet(v1))()
        _LocalPlayer:Kick('Suspicious activity detected.')
    end
else
    print('[Space Hub]: Key not found')
    wait(0.3)
    print('[Space Hub]: Loading Key System...')

    if v6 == 'Solara' or (v6 == 'Xeno' or (v6 == 'Velocity' or (v6 == 'JJSploit x Xeno' or (v6 == 'Zeno' or v6 == 'Luna')))) then
        loadstring(game:HttpGet(v2))()
    else
        loadstring(game:HttpGet(v3))()
    end

    return
end
