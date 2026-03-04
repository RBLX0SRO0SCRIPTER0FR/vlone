
if (function()
    if game:GetService('CoreGui'):FindFirstChild('KJY_Team_AntiDup') then
        game:GetService('Players').LocalPlayer:Kick('Script already running! Please wait.')

        return false
    end

    local _ScreenGui = Instance.new('ScreenGui')

    _ScreenGui.Name = 'KJY_Team_AntiDup'
    _ScreenGui.Parent = game:GetService('CoreGui')

    game:GetService('Players').PlayerRemoving:Connect(function(p2)
        if p2 == game:GetService('Players').LocalPlayer then
            _ScreenGui:Destroy()
        end
    end)

    return true
end)() then
    (function()
        local u3 = 0
        local u4 = 1

        return function(p5)
            local v6 = u4

            if p5 then
                u4 = 1
                u3 = 0
            end

            u4 = u3 + u4
            u3 = v6

            return u3
        end
    end)()
    loadstring(game:HttpGet('https://raw.githubusercontent.com/iyoulin/iyoulin/refs/heads/main/ato'))()
    game:GetService('Players').LocalPlayer.Idled:Connect(function()
        game:GetService('VirtualUser'):Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        wait(1)
        game:GetService('VirtualUser'):Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
    end)

    local function u29(p7)
        local _ScreenGui2 = Instance.new('ScreenGui')

        _ScreenGui2.Name = 'WhitelistVerification'
        _ScreenGui2.Parent = game.CoreGui
        _ScreenGui2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

        local _Frame = Instance.new('Frame')

        _Frame.Size = UDim2.new(0, 480, 0, 360)
        _Frame.Position = UDim2.new(0.5, -240, 0.5, -180)
        _Frame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
        _Frame.BackgroundTransparency = 0.1
        _Frame.BorderSizePixel = 0
        _Frame.Parent = _ScreenGui2

        local _BlurEffect = Instance.new('BlurEffect')

        _BlurEffect.Size = 5
        _BlurEffect.Parent = _Frame

        local _UICorner = Instance.new('UICorner')

        _UICorner.CornerRadius = UDim.new(0, 20)
        _UICorner.Parent = _Frame

        local _UIStroke = Instance.new('UIStroke')

        _UIStroke.Color = p7 and Color3.fromRGB(0, 255, 255) or Color3.fromRGB(255, 50, 100)
        _UIStroke.Thickness = 2
        _UIStroke.Transparency = 0.3
        _UIStroke.Parent = _Frame

        local _UIStroke2 = Instance.new('UIStroke')

        _UIStroke2.Color = p7 and Color3.fromRGB(0, 200, 255) or Color3.fromRGB(255, 100, 150)
        _UIStroke2.Thickness = 1
        _UIStroke2.Transparency = 0.7
        _UIStroke2.Parent = _Frame

        local _Frame2 = Instance.new('Frame')

        _Frame2.Size = UDim2.new(1, 0, 0, 6)
        _Frame2.Position = UDim2.new(0, 0, 0, 0)
        _Frame2.BackgroundColor3 = p7 and Color3.fromRGB(0, 150, 255) or Color3.fromRGB(255, 80, 120)
        _Frame2.BorderSizePixel = 0
        _Frame2.Parent = _Frame

        local _UICorner2 = Instance.new('UICorner')

        _UICorner2.CornerRadius = UDim.new(0, 20)
        _UICorner2.Parent = _Frame2

        local _Frame3 = Instance.new('Frame')

        _Frame3.Size = UDim2.new(1, 0, 0, 2)
        _Frame3.Position = UDim2.new(0, 0, 0, 0)
        _Frame3.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        _Frame3.BackgroundTransparency = 0.8
        _Frame3.BorderSizePixel = 0
        _Frame3.Parent = _Frame2

        local _ImageLabel = Instance.new('ImageLabel')

        _ImageLabel.Size = UDim2.new(0, 80, 0, 80)
        _ImageLabel.Position = UDim2.new(0.5, -40, 0.15, 0)
        _ImageLabel.BackgroundTransparency = 1
        _ImageLabel.Image = 'rbxassetid://' .. (p7 and '11684537432' or '11684537654')
        _ImageLabel.ImageColor3 = p7 and Color3.fromRGB(0, 255, 255) or Color3.fromRGB(255, 50, 100)
        _ImageLabel.Parent = _Frame

        local _TextLabel = Instance.new('TextLabel')

        _TextLabel.Size = UDim2.new(0.8, 0, 0, 50)
        _TextLabel.Position = UDim2.new(0.1, 0, 0.4, 0)
        _TextLabel.BackgroundTransparency = 1
        _TextLabel.Text = p7 and 'Welcome KJY-Team ' or 'Get in touch with KJY-Team'
        _TextLabel.TextColor3 = p7 and Color3.fromRGB(0, 255, 255) or Color3.fromRGB(255, 50, 100)
        _TextLabel.TextSize = 24
        _TextLabel.Font = Enum.Font.GothamBlack
        _TextLabel.TextStrokeTransparency = 0.8
        _TextLabel.TextStrokeColor3 = Color3.fromRGB(255, 255, 255)
        _TextLabel.Parent = _Frame

        local _TextLabel2 = Instance.new('TextLabel')

        _TextLabel2.Size = UDim2.new(0.9, 0, 0, 60)
        _TextLabel2.Position = UDim2.new(0.05, 0, 0.55, 0)
        _TextLabel2.BackgroundTransparency = 1
        _TextLabel2.Text = p7 and 'Welcome KJY-Team\nUSER: ' .. game.Players.LocalPlayer.Name or 'Get in touch with KJY-Team\nCONTACT: SUPPORT KJY-Teamqq68848516'
        _TextLabel2.TextColor3 = Color3.fromRGB(200, 200, 220)
        _TextLabel2.TextSize = 16
        _TextLabel2.Font = Enum.Font.Gotham
        _TextLabel2.TextWrapped = true
        _TextLabel2.TextXAlignment = Enum.TextXAlignment.Center
        _TextLabel2.Parent = _Frame

        local _Frame4 = Instance.new('Frame')

        _Frame4.Size = UDim2.new(0.8, 0, 0, 12)
        _Frame4.Position = UDim2.new(0.1, 0, 0.75, 0)
        _Frame4.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
        _Frame4.BorderSizePixel = 0
        _Frame4.Parent = _Frame

        local _UICorner3 = Instance.new('UICorner')

        _UICorner3.CornerRadius = UDim.new(0, 6)
        _UICorner3.Parent = _Frame4

        local _Frame5 = Instance.new('Frame')

        _Frame5.Size = UDim2.new(0, 0, 1, 0)
        _Frame5.Position = UDim2.new(0, 0, 0, 0)
        _Frame5.BackgroundColor3 = p7 and Color3.fromRGB(0, 200, 255) or Color3.fromRGB(255, 80, 120)
        _Frame5.BorderSizePixel = 0
        _Frame5.Parent = _Frame4

        local _UICorner4 = Instance.new('UICorner')

        _UICorner4.CornerRadius = UDim.new(0, 6)
        _UICorner4.Parent = _Frame5

        local _UIStroke3 = Instance.new('UIStroke')

        _UIStroke3.Color = p7 and Color3.fromRGB(0, 150, 255) or Color3.fromRGB(255, 100, 150)
        _UIStroke3.Thickness = 1
        _UIStroke3.Transparency = 0.5
        _UIStroke3.Parent = _Frame5

        local _TextLabel3 = Instance.new('TextLabel')

        _TextLabel3.Size = UDim2.new(1, 0, 0, 30)
        _TextLabel3.Position = UDim2.new(0, 0, 0.85, 0)
        _TextLabel3.BackgroundTransparency = 1
        _TextLabel3.Text = 'INITIALIZING IN 3s'
        _TextLabel3.TextColor3 = Color3.fromRGB(150, 150, 180)
        _TextLabel3.TextSize = 14
        _TextLabel3.Font = Enum.Font.Gotham
        _TextLabel3.Parent = _Frame

        local _TextLabel4 = Instance.new('TextLabel')

        _TextLabel4.Size = UDim2.new(1, 0, 0, 20)
        _TextLabel4.Position = UDim2.new(0, 0, 0.95, 0)
        _TextLabel4.BackgroundTransparency = 1
        _TextLabel4.Text = 'BY KOLILXI WITH YSIA'
        _TextLabel4.TextColor3 = Color3.fromRGB(100, 100, 150)
        _TextLabel4.TextSize = 12
        _TextLabel4.Font = Enum.Font.Gotham
        _TextLabel4.TextTransparency = 0.3
        _TextLabel4.Parent = _Frame

        spawn(function()
            while _ScreenGui2.Parent do
                _Frame3.Position = UDim2.new(0, 0, 0, 0)

                _Frame3:TweenPosition(UDim2.new(0, 0, 1, 0), Enum.EasingDirection.InOut, Enum.EasingStyle.Linear, 2, true)
                wait(2.1)
            end
        end)
        spawn(function()
            while _ScreenGui2.Parent do
                _UIStroke2.Transparency = 0.3

                wait(0.5)

                _UIStroke2.Transparency = 0.7

                wait(0.5)
            end
        end)
        spawn(function()
            for v27 = 3, 1, -1 do
                _TextLabel3.Text = 'INITIALIZING IN ' .. v27 .. 's'

                local v28 = (3 - v27) / 3

                _Frame5:TweenSize(UDim2.new(v28, 0, 1, 0), Enum.EasingDirection.Out, Enum.EasingStyle.Quad, 0.8, true)

                for _ = 1, 3 do
                    _UIStroke3.Thickness = 2

                    wait(0.1)

                    _UIStroke3.Thickness = 1

                    wait(0.1)
                end

                wait(0.4)
            end
            for _ = 1, 5 do
                _Frame.BackgroundTransparency = 0.3

                wait(0.1)

                _Frame.BackgroundTransparency = 0.1

                wait(0.1)
            end

            _ScreenGui2:Destroy()
        end)

        return _ScreenGui2
    end

    if (function()
        local _Name = game.Players.LocalPlayer.Name
        local v35, v36 = pcall(function()
            local v31, v32, v33 = game:HttpGet('https://raw.githubusercontent.com/qiaoxxyxx/Roblox/refs/heads/main/whitelist60.txt'):gmatch('[^,]+')
            local v34 = {}

            while true do
                v33 = v31(v32, v33)

                if v33 == nil then
                    break
                end

                v34[v33:gsub('%s+', '')] = true
            end

            return v34[_Name]
        end)

        if v35 and v36 then
            u29(true)
            wait(3)

            return true
        end

        u29(false)
        wait(3)
        game.Players.LocalPlayer:Kick('\u{672a}\u{63a2}\u{6062}\u{7528}\u{6237}')

        return false
    end)() then
        local v37 = loadstring(game:HttpGet('https://raw.githubusercontent.com/157nb/qie/refs/heads/main/fuck157'))()
        local _VirtualUser = game:GetService('VirtualUser')
        local _Players = game:GetService('Players')
        local _RunService = game:GetService('RunService')

        game.Players.LocalPlayer.Idled:Connect(function()
            _VirtualUser:Button2Down(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
            wait(1)
            _VirtualUser:Button2Up(Vector2.new(0, 0), workspace.CurrentCamera.CFrame)
        end)

        local v41 = v37:CreateWindow({
            Title = 'Cr4zy_JoeyxLsia',
            Icon = 'rbxassetid://139743288604595',
            Author = 'Cr4zy_JoeyxLsia',
            Size = UDim2.fromOffset(290, 380),
            Theme = 'Dark',
            SideBarWidth = 130,
        })

        v41:EditOpenButton({
            Title = 'Cr4zy_JoeyxLsia',
            Icon = 'image-upscale',
        })

        local v42 = v41:Tab({
            Title = 'Main',
            Icon = '',
        })
        local v43 = v41:Tab({
            Title = 'Kill',
            Icon = '',
        })
        local v44 = v41:Tab({
            Title = 'FPS Boost',
            Icon = '',
        })
        local u45 = 0
        local u46 = tick()
        local u47 = 0
        local u48 = 0
        local u49 = true
        local u50 = nil

        _G.autoChest = false

        local u51 = 0

        _G.fpsBoost = false
        _G.airStrike = false

        local u52 = nil
        local u53 = 0

        _G.autoSell = false

        local u54 = 0

        _G.autoClone = false

        local u55 = 60

        _G.quantu = false
        _G.forceAttract = true
        _G.auto_tpjr = false
        _G.ge = false

        local function u65(p56)
            if p56 ~= _Players.LocalPlayer then
                local _Character = p56.Character

                if _Character and _Character:FindFirstChild('Head') then
                    local _Character2 = _Players.LocalPlayer.Character

                    if _Character2 then
                        local _Head = _Character.Head
                        local u60 = {
                            _Character2:FindFirstChild('LeftHand'),
                            _Character2:FindFirstChild('RightHand'),
                            _Character2:FindFirstChild('LeftFoot'),
                            _Character2:FindFirstChild('RightFoot'),
                            _Character2:FindFirstChild('Head'),
                        }

                        pcall(function()
                            local v61, v62, v63 = ipairs(u60)

                            while true do
                                local v64

                                v63, v64 = v61(v62, v63)

                                if v63 == nil then
                                    break
                                end
                                if v64 then
                                    firetouchinterest(_Head, v64, 0)
                                    firetouchinterest(_Head, v64, 1)
                                end
                            end
                        end)
                    end
                else
                    return
                end
            else
                return
            end
        end

        v43:Toggle({
            Title = 'Auto Kill',
            Desc = 'Super fast air strike',
            Value = false,
            Callback = function(p66)
                _G.airStrike = p66

                if u52 then
                    u52:Disconnect()

                    u52 = nil
                end
                if p66 then
                    u52 = game:GetService('RunService').Heartbeat:Connect(function()
                        local v67 = tick()

                        if v67 - u53 >= 0.01 then
                            u53 = v67

                            local v68 = _Players
                            local v69, v70, v71 = ipairs(v68:GetPlayers())

                            while true do
                                local v72

                                v71, v72 = v69(v70, v71)

                                if v71 == nil then
                                    break
                                end

                                u65(v72)
                            end
                        end
                    end)
                end
            end,
        })

        local function u80()
            local u73 = 0

            pcall(function()
                local _LocalPlayer = game.Players.LocalPlayer
                local v75 = _LocalPlayer:FindFirstChild('\u{5ba0}\u{7269}') or _LocalPlayer:FindFirstChild('petsFolder')

                if v75 and v75:FindFirstChild('Basic') then
                    local v76, v77, v78 = ipairs(v75.Basic:GetChildren())

                    while true do
                        local v79

                        v78, v79 = v76(v77, v78)

                        if v78 == nil then
                            break
                        end
                        if v79.Name == 'Red Kitty' then
                            u73 = u73 + 1
                        end
                    end
                end
            end)

            return u73
        end
        local function u88()
            local u81 = {}

            pcall(function()
                local _LocalPlayer2 = game.Players.LocalPlayer
                local v83 = _LocalPlayer2:FindFirstChild('\u{5ba0}\u{7269}') or _LocalPlayer2:FindFirstChild('petsFolder')

                if v83 and v83:FindFirstChild('Basic') then
                    local v84, v85, v86 = ipairs(v83.Basic:GetChildren())

                    while true do
                        local v87

                        v86, v87 = v84(v85, v86)

                        if v86 == nil then
                            break
                        end
                        if v87.Name == 'Red Kitty' then
                            table.insert(u81, v87)
                        end
                    end
                end
            end)

            return u81
        end

        v42:Toggle({
            Title = 'Auto Sell (1s)',
            Value = false,
            Callback = function(p89)
                _G.autoSell = p89

                if p89 then
                    u48 = u80()
                end
            end,
        })
        v42:Toggle({
            Title = 'Auto Clone (Limit 60)',
            Value = false,
            Callback = function(p90)
                _G.autoClone = p90
            end,
        })
        v42:Toggle({
            Title = 'Auto Open Chest',
            Desc = 'Open chest every 5s',
            Value = false,
            Callback = function(p91)
                _G.autoChest = p91
            end,
        })
        v42:Button({
            Title = 'Open Chest Now',
            Callback = function()
                pcall(function()
                    game:GetService('ReplicatedStorage').rEvents.checkChestRemote:InvokeServer(unpack({
                        'Light Karma Chest',
                    }))
                    print('Opened Light Karma Chest')
                end)
            end,
        })
        spawn(function()
            while wait() do
                local u92 = u80()
                local u93 = tick()

                if _G.autoSell then
                    pcall(function()
                        local v94 = u88()

                        if u49 and u92 < u48 then
                            local v95 = u48 - u92

                            u45 = u45 + v95
                            u47 = u47 + v95
                        end

                        u48 = u92

                        if u92 > 1 and u93 - u54 >= 1 then
                            if u92 - 1 > 0 then
                                for v96 = 2, #v94 do
                                    game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer('sellPet', v94[v96])
                                end
                            end

                            u54 = u93
                        end
                    end)
                end
                if _G.autoClone then
                    pcall(function()
                        local _RedKitty = game.Players.LocalPlayer.petsFolder.Basic:FindFirstChild('Red Kitty')

                        if _RedKitty then
                            if u55 > u92 then
                                if u92 < u55 then
                                    game:GetService('ReplicatedStorage').rEvents.petCloneEvent:FireServer('clonePet', _RedKitty)
                                end
                            else
                                local v98 = u88()

                                if #v98 > 1 then
                                    for v99 = 2, #v98 do
                                        game:GetService('ReplicatedStorage').rEvents.sellPetEvent:FireServer('sellPet', v98[v99])
                                    end

                                    print('Reached 60 limit, selling extras')
                                end
                            end
                        end
                    end)
                end
                if _G.autoChest then
                    pcall(function()
                        if u93 - u51 >= 5 then
                            game:GetService('ReplicatedStorage').rEvents.checkChestRemote:InvokeServer(unpack({
                                'Light Karma Chest',
                            }))

                            u51 = u93
                        end
                    end)
                end
            end
        end)
        v42:Toggle({
            Title = 'Player Attract',
            Value = false,
            Callback = function(p100)
                _G.quantu = p100
            end,
        })
        v42:Toggle({
            Title = 'Force Attract',
            Value = true,
            Callback = function(p101)
                _G.forceAttract = p101
            end,
        })
        spawn(function()
            while wait(0.1) do
                if _G.quantu then
                    pcall(function()
                        local _LocalPlayer3 = game.Players.LocalPlayer
                        local _Character3 = _LocalPlayer3.Character

                        if _Character3 then
                            _Character3 = _LocalPlayer3.Character:FindFirstChild('HumanoidRootPart')
                        end
                        if _Character3 then
                            local v104, v105, v106 = ipairs(game.Players:GetPlayers())

                            while true do
                                local v107

                                v106, v107 = v104(v105, v106)

                                if v106 == nil then
                                    break
                                end
                                if v107 ~= _LocalPlayer3 then
                                    local _Character4 = v107.Character

                                    if _Character4 then
                                        local _HumanoidRootPart = _Character4:FindFirstChild('HumanoidRootPart')
                                        local _Humanoid = _Character4:FindFirstChild('Humanoid')

                                        if _HumanoidRootPart then
                                            local v111 = _Character3.Position + _Character3.CFrame.lookVector * 2
                                            local v112 = CFrame.new(v111) * CFrame.Angles(0, math.rad(180), 0)

                                            _HumanoidRootPart.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                                            _HumanoidRootPart.AssemblyAngularVelocity = Vector3.new(0, 0, 0)
                                            _HumanoidRootPart.CFrame = v112

                                            if _Humanoid then
                                                _Humanoid.PlatformStand = true
                                                _Humanoid.AutoRotate = false

                                                if _Humanoid.Health <= 0 then
                                                    _Humanoid:ChangeState(Enum.HumanoidStateType.Physics)
                                                end
                                            end
                                            if _G.forceAttract then
                                                _HumanoidRootPart:SetNetworkOwner(nil)
                                            end
                                        end
                                    end
                                end
                            end
                        end
                    end)
                end
            end
        end)
        v42:Toggle({
            Title = 'Teleport',
            Value = false,
            Callback = function(p113)
                _G.auto_tpjr = p113
            end,
        })
        spawn(function()
            while wait(0.1) do
                if _G.auto_tpjr then
                    pcall(function()
                        local _Character5 = game.Players.LocalPlayer.Character

                        if _Character5 then
                            _Character5 = _Character5:FindFirstChild('HumanoidRootPart')
                        end
                        if _Character5 then
                            _Character5.CFrame = CFrame.new(239.56045532226563, 90.9494400024414, -284.1409606933594)
                        end
                    end)
                end
            end
        end)
        v42:Toggle({
            Title = 'Fast Punch (15/s)',
            Value = false,
            Callback = function(p115)
                _G.ge = p115
            end,
        })
        spawn(function()
            while wait(0.06666666666666667) do
                if _G.ge then
                    pcall(function()
                        game:GetService('Players').LocalPlayer.ninjaEvent:FireServer('swingKatana')
                    end)
                end
            end
        end)
        v44:Toggle({
            Title = 'Black Screen',
            Desc = 'Boost FPS - Screen turns black',
            Value = false,
            Callback = function(p116)
                _G.fpsBoost = p116

                if not _G.blackScreen then
                    _G.blackScreen = Instance.new('ScreenGui')

                    local _Frame6 = Instance.new('Frame')

                    _Frame6.Size = UDim2.new(1, 0, 1, 0)
                    _Frame6.BackgroundColor3 = Color3.new(0, 0, 0)
                    _Frame6.BorderSizePixel = 0
                    _Frame6.Parent = _G.blackScreen
                    _G.blackScreen.Parent = _Players.LocalPlayer.PlayerGui
                end

                _G.blackScreen.Enabled = p116

                if p116 then
                    _RunService:Set3dRenderingEnabled(false)
                    print('FPS Boost Enabled - Screen is black')
                else
                    _RunService:Set3dRenderingEnabled(true)
                    print('FPS Boost Disabled - Normal display')
                end
            end,
        })

        local function u128()
            if u50 then
                u50:Destroy()

                u50 = nil
            else
                u50 = Instance.new('ScreenGui')
                u50.Name = 'PetStatsUI'
                u50.Parent = game.Players.LocalPlayer:WaitForChild('PlayerGui')

                local _Frame7 = Instance.new('Frame')

                _Frame7.Size = UDim2.new(0, 300, 0, 200)
                _Frame7.Position = UDim2.new(0, 10, 0, 10)
                _Frame7.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                _Frame7.BorderSizePixel = 0
                _Frame7.Parent = u50

                local _UICorner5 = Instance.new('UICorner')

                _UICorner5.CornerRadius = UDim.new(0, 8)
                _UICorner5.Parent = _Frame7

                local _TextLabel5 = Instance.new('TextLabel')

                _TextLabel5.Size = UDim2.new(1, 0, 0, 40)
                _TextLabel5.Position = UDim2.new(0, 0, 0, 0)
                _TextLabel5.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
                _TextLabel5.Text = 'Pet Sell Stats'
                _TextLabel5.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel5.TextSize = 18
                _TextLabel5.Font = Enum.Font.GothamBold
                _TextLabel5.Parent = _Frame7

                local _TextLabel6 = Instance.new('TextLabel')

                _TextLabel6.Size = UDim2.new(1, -20, 0, 30)
                _TextLabel6.Position = UDim2.new(0, 10, 0, 50)
                _TextLabel6.BackgroundTransparency = 1
                _TextLabel6.Text = 'Total Sold: 0'
                _TextLabel6.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel6.TextSize = 14
                _TextLabel6.TextXAlignment = Enum.TextXAlignment.Left
                _TextLabel6.Font = Enum.Font.Gotham
                _TextLabel6.Parent = _Frame7

                local _TextLabel7 = Instance.new('TextLabel')

                _TextLabel7.Size = UDim2.new(1, -20, 0, 30)
                _TextLabel7.Position = UDim2.new(0, 10, 0, 80)
                _TextLabel7.BackgroundTransparency = 1
                _TextLabel7.Text = 'This Session: 0'
                _TextLabel7.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel7.TextSize = 14
                _TextLabel7.TextXAlignment = Enum.TextXAlignment.Left
                _TextLabel7.Font = Enum.Font.Gotham
                _TextLabel7.Parent = _Frame7

                local _TextLabel8 = Instance.new('TextLabel')

                _TextLabel8.Size = UDim2.new(1, -20, 0, 30)
                _TextLabel8.Position = UDim2.new(0, 10, 0, 110)
                _TextLabel8.BackgroundTransparency = 1
                _TextLabel8.Text = 'Run Time: 0h 0m'
                _TextLabel8.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextLabel8.TextSize = 14
                _TextLabel8.TextXAlignment = Enum.TextXAlignment.Left
                _TextLabel8.Font = Enum.Font.Gotham
                _TextLabel8.Parent = _Frame7

                local _TextButton = Instance.new('TextButton')

                _TextButton.Size = UDim2.new(0.8, 0, 0, 30)
                _TextButton.Position = UDim2.new(0.1, 0, 0, 150)
                _TextButton.BackgroundColor3 = Color3.fromRGB(70, 70, 70)
                _TextButton.Text = 'Close Stats UI'
                _TextButton.TextColor3 = Color3.fromRGB(255, 255, 255)
                _TextButton.TextSize = 14
                _TextButton.Font = Enum.Font.Gotham
                _TextButton.Parent = _Frame7

                _TextButton.MouseButton1Click:Connect(function()
                    u50:Destroy()

                    u50 = nil
                end)
                spawn(function()
                    while u50 and u50.Parent do
                        local v125 = tick() - u46
                        local v126 = math.floor(v125 / 3600)
                        local v127 = math.floor(v125 % 3600 / 60)

                        _TextLabel6.Text = 'Total Sold: ' .. u45
                        _TextLabel7.Text = 'This Session: ' .. u47
                        _TextLabel8.Text = 'Run Time: ' .. v126 .. 'h ' .. v127 .. 'm'

                        wait(0.5)
                    end
                end)
            end
        end

        v42:Button({
            Title = 'Show Sell Stats',
            Callback = function()
                u128()
            end,
        })
        print('Script loaded successfully!')
    end
else
    return
end
